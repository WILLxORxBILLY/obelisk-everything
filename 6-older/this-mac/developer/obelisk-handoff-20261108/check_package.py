#!/usr/bin/env python3
"""Verify the cone-model handoff package. Read-only: this script never writes, moves or deletes anything.

Agent-written 2026-11-08 for /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/; rewritten at
22:31 CST (file time), changed at 23:04 (verbatim fences, path-exceptions.tsv, zip lookup in zip sections) and
after the fifth check, about 23:40 (each path checked under every heading it appears in), after an independent audit (verification/V4-adversarial-and-checker.md) found that the first version
accepted paths by file-name search, skipped quoted lines, checked only backticked paths, and left the raw data,
the split pickles and the package itself out of its checksums. Standard library only (Python 3.9).

Run from any directory:

    python3 -E -s -B /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/check_package.py

What it does:
  (a) checksums: recomputes the sha256 of every regular file in the four model folders (all files, raw data,
      pickles, figures and logs included; only .DS_Store and __pycache__ excluded) and of every file in this
      package folder except CHECKSUMS.sha256 itself, and of the obelisk-theory zip (by absolute path), and reports
      changed, missing and new files;
  (b) paths: in every .md file of this package, every path, backticked or not, quoted or not:
        - absolute /Users/wrm/... paths must exist;
        - relative paths (any token containing "/" or ending in a known file extension) must exist relative to
          exactly one of: the folder named by the current heading (a heading such as "## `notes/cone-model/`"
          sets the base for bare names in the lines under it), the .md file's own folder, billy/,
          billy/notes/, billy/handoffs/. A path that exists
          under none is MISSING; one that exists under two bases as different files is AMBIGUOUS; both fail;
        - paths inside Billy's obelisk-theory zip are written zip:<path inside the repository> and are checked
          against the zip's directory listing (read with zipfile; nothing is extracted); inside a section whose
          heading cites a zip: source, a path that does not resolve on this Mac is looked up in the zip (exactly
          from the repository root, or as the unique zip entry that ends with it);
        - URLs (http, https, claude, mailto) are not checked;
  (c) runs the cone-model Python test suite with -B (no bytecode written) and reports its result line;
  (d) prints a one-line verdict.

Verbatim text from other sources goes in ~~~~text fences and is not path-checked. Any other path that cannot
resolve on this Mac by design (for example an inline quotation of Billy's) must be listed in path-exceptions.tsv
with a reason; the checker prints every exception so none is hidden.

What it does not do: it does not check that a sentence about a file is true, only that the file exists. The
claims themselves were checked by the four verification reports in verification/.

Option --print-checksums writes the checksum list to standard output; CHECKSUMS.sha256 is made with it.
"""
import hashlib
import time
import os
import re
import subprocess
import sys
import zipfile

BILLY = "/Users/wrm/Developer/billy"
NOTES = os.path.join(BILLY, "notes")
HANDOFFS = os.path.join(BILLY, "handoffs")
PKG = os.path.dirname(os.path.abspath(__file__))
FOLDERS = ["cone-model", "reconciliation-20261107", "ontology-handoff-20261107", "ontology-cube"]
ZIP = "/Users/wrm/Downloads/obelisk-theory-main.zip"
ZIP_ROOT = "obelisk-theory-main/"
PY_DIR = os.path.join(NOTES, "cone-model", "py")
TEST_CMD = [sys.executable, "-E", "-s", "-B", "-m", "unittest", "discover", "-s", PY_DIR, "-p", "test_*.py"]
SKIP_NAMES = {".DS_Store"}
SKIP_DIRS = {"__pycache__"}


EXTERNAL = ["/Users/wrm/Downloads/obelisk-theory-main.zip"]


def covered_files():
    """Every regular file the checksum list covers, as paths relative to billy/, sorted."""
    out = []
    roots = [os.path.join(NOTES, f) for f in FOLDERS] + [PKG]
    for root in roots:
        for dirpath, dirnames, filenames in os.walk(root):
            dirnames[:] = sorted(d for d in dirnames if d not in SKIP_DIRS)
            for name in sorted(filenames):
                if name in SKIP_NAMES:
                    continue
                full = os.path.join(dirpath, name)
                if full == os.path.join(PKG, "CHECKSUMS.sha256"):
                    continue
                if not os.path.isfile(full) or os.path.islink(full):
                    continue
                out.append(os.path.relpath(full, BILLY))
    # External inputs the package reads, recorded under their absolute paths. The session transcripts are not
    # here: live sessions append to them, and tools/build.py re-reads them instead.
    for ext in EXTERNAL:
        if os.path.isfile(ext):
            out.append(ext)
    return sorted(set(out))


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        for block in iter(lambda: fh.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def read_checksums(path):
    recorded = {}
    with open(path, encoding="utf-8") as fh:
        for line in fh:
            line = line.rstrip("\n")
            if not line.strip() or line.startswith("#"):
                continue
            digest, rel = line.split("  ", 1)
            recorded[rel] = digest
    return recorded


def check_checksums():
    path = os.path.join(PKG, "CHECKSUMS.sha256")
    if not os.path.exists(path):
        return {"error": "CHECKSUMS.sha256 not found"}
    recorded = read_checksums(path)
    now = {rel: sha256(os.path.join(BILLY, rel)) for rel in covered_files()}
    changed = sorted(r for r in recorded if r in now and now[r] != recorded[r])
    missing = sorted(r for r in recorded if r not in now)
    new = sorted(r for r in now if r not in recorded)
    return {"recorded": len(recorded), "now": len(now), "changed": changed, "missing": missing, "new": new}


EXT = r"(?:md|py|js|html|json|jsonl|csv|tsv|svg|txt|yaml|yml|lean|log|pkl|png|jpg|jpeg|zip|gz|sha256|tab|docx|xlsx|pdf)"
ABS_RE = re.compile(r"/Users/wrm/[^\s`'\"<>()\[\]|,;*]*")
URL_RE = re.compile(r"(?:https?|claude|mailto):[^\s`'\"<>()\[\]|]*")
ZIP_RE = re.compile(r"zip:([^\s`'\"<>()\[\]|,;]+)")
# a relative path token: contains "/" with a known extension or a trailing "/", or is a bare name with a known extension
REL_RE = re.compile(r"(?<![\w/~.:@-])((?:[\w.~-]+/)+[\w.~-]*\." + EXT + r"|(?:[\w.~-]+/)+|[\w~-][\w.~-]*\." + EXT + r")(?![\w/])")
LINE_SUFFIX_RE = re.compile(r":\d+(-\d+)?$")


def exists(path):
    return os.path.exists(os.path.expanduser(path))


def zip_names():
    try:
        with zipfile.ZipFile(ZIP) as z:
            names = set()
            for n in z.namelist():
                if n.startswith(ZIP_ROOT):
                    rel = n[len(ZIP_ROOT):]
                    names.add(rel.rstrip("/"))
                    parts = rel.rstrip("/").split("/")
                    for i in range(1, len(parts)):
                        names.add("/".join(parts[:i]))
            return names
    except (OSError, zipfile.BadZipFile):
        return None


def zip_lookup(tok, znames):
    """In a section that quotes a zip record, a path the record names is looked up in the zip: exactly from the
    repository root, or, for a bare name or a partial path, as the unique zip entry that ends with it."""
    t = tok.rstrip("/")
    if t in znames:
        return True
    ends = [n for n in znames if n == t or n.endswith("/" + t)]
    return len(ends) == 1


def resolve(tok, md_dir, section_dir=None):
    """Return 'exact', 'ambiguous' or None. Bases: the folder named by the current heading (if any), the .md
    file's folder, billy/, billy/notes/, billy/handoffs/."""
    hits = []
    bases = ([section_dir] if section_dir else []) + [md_dir, BILLY, NOTES, HANDOFFS]
    for b in bases:
        p = os.path.normpath(os.path.join(b, tok))
        if exists(p):
            real = os.path.realpath(p)
            if real not in hits:
                hits.append(real)
    if not hits:
        return None
    return "exact" if len(hits) == 1 else "ambiguous"


def check_paths():
    checked, bad = set(), []
    counts = {"absolute": 0, "relative": 0, "zip": 0, "missing": 0, "ambiguous": 0, "excepted": 0}
    excepted = []
    znames = zip_names()
    for md in sorted(os.listdir(PKG)):
        if not md.endswith(".md"):
            continue
        mdp = os.path.join(PKG, md)
        section_dir = None
        zip_section = False
        in_verbatim = False
        with open(mdp, encoding="utf-8") as fh:
            for lineno, line in enumerate(fh, 1):
                # Text inside a ~~~~text fence is verbatim from another source (Billy's words, the zip's records);
                # paths in it name files of that source, not of this Mac, and are not checked.
                if line.startswith("~~~~"):
                    in_verbatim = not in_verbatim
                    continue
                if in_verbatim:
                    continue
                if line.startswith("#"):
                    zip_section = "zip:" in line
                    # A heading that names one existing folder (for example "## `notes/cone-model/`") sets the
                    # base for bare names in the lines under it, until the next heading.
                    section_dir = None
                    for cand in REL_RE.findall(URL_RE.sub(" ", line)):
                        if cand.endswith("/"):
                            for b in (BILLY, NOTES, HANDOFFS, PKG):
                                d = os.path.normpath(os.path.join(b, cand))
                                if os.path.isdir(d):
                                    section_dir = d
                                    break
                        if section_dir:
                            break
                    m = ABS_RE.search(line)
                    if not section_dir and m and os.path.isdir(m.group(0).rstrip(".:")):
                        section_dir = m.group(0).rstrip(".:")
                work = URL_RE.sub(" ", line)
                for z in ZIP_RE.findall(work):
                    z = LINE_SUFFIX_RE.sub("", z).rstrip(".:").rstrip("/")
                    key = (md, "zip:" + z)
                    if key in checked:
                        continue
                    checked.add(key)
                    if znames is not None and z in znames:
                        counts["zip"] += 1
                    else:
                        counts["missing"] += 1
                        bad.append((md, lineno, "zip:" + z, "not in the zip" if znames is not None else "zip unreadable"))
                work = ZIP_RE.sub(" ", work)
                for p in ABS_RE.findall(work):
                    p = LINE_SUFFIX_RE.sub("", p).rstrip(".:")
                    key = (md, p)
                    if key in checked:
                        continue
                    checked.add(key)
                    if exists(p):
                        counts["absolute"] += 1
                    else:
                        counts["missing"] += 1
                        bad.append((md, lineno, p, "missing"))
                work = ABS_RE.sub(" ", work)
                for tok in REL_RE.findall(work):
                    tok = LINE_SUFFIX_RE.sub("", tok).rstrip(".:")
                    if tok in ("./", "../") or tok.startswith("~"):
                        continue
                    # A path is checked once per file and section: the same token can resolve differently under
                    # two headings that name different folders.
                    key = (md, tok, section_dir, zip_section)
                    if key in checked:
                        continue
                    checked.add(key)
                    how = resolve(tok, PKG, section_dir)
                    if (md, tok) in EXCEPTIONS:
                        counts["excepted"] += 1
                        excepted.append((md, lineno, tok, EXCEPTIONS[(md, tok)]))
                    elif how == "exact":
                        counts["relative"] += 1
                    elif how is None and zip_section and znames is not None and zip_lookup(tok, znames):
                        counts["zip"] += 1
                    elif how == "ambiguous":
                        counts["ambiguous"] += 1
                        bad.append((md, lineno, tok, "ambiguous: exists under more than one base"))
                    else:
                        counts["missing"] += 1
                        bad.append((md, lineno, tok, "missing"))
    return counts, bad, excepted


def load_exceptions():
    """path-exceptions.tsv: md file, path, reason. Each listed (file, path) is reported as excepted, not checked."""
    out = {}
    p = os.path.join(PKG, "path-exceptions.tsv")
    if os.path.exists(p):
        with open(p, encoding="utf-8") as fh:
            for line in fh:
                if not line.strip() or line.startswith("#"):
                    continue
                md, tok, reason = line.rstrip("\n").split("\t", 2)
                out[(md, tok)] = reason
    return out


EXCEPTIONS = load_exceptions()


def run_tests():
    try:
        proc = subprocess.run(TEST_CMD, cwd=PY_DIR, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                              universal_newlines=True, timeout=900)
    except subprocess.TimeoutExpired:
        return False, "timed out after 900 s"
    lines = [l for l in proc.stdout.splitlines() if l.strip()]
    ran = next((l for l in reversed(lines) if l.startswith("Ran ")), "no 'Ran' line")
    result = next((l for l in reversed(lines) if l.startswith("OK") or l.startswith("FAILED")), "no result line")
    return proc.returncode == 0 and result.startswith("OK"), "%s; %s" % (ran, result)


def main():
    if "--print-checksums" in sys.argv[1:]:
        files = covered_files()
        print("# Written %s by check_package.py --print-checksums: %d files (the four model folders, this package "
              "except this list, and the obelisk-theory zip)." % (time.strftime("%Y-%m-%d %H:%M:%S %Z"), len(files)))
        for rel in files:
            print("%s  %s" % (sha256(os.path.join(BILLY, rel)), rel))
        return 0
    failures = 0
    print("check_package.py: %s" % PKG)
    print()
    print("(a) checksums (four model folders, all files; this package, except CHECKSUMS.sha256; and the obelisk-theory zip)")
    c = check_checksums()
    if "error" in c:
        print("  " + c["error"])
        failures += 1
    else:
        print("  recorded %d, present now %d; changed %d, missing %d, new %d"
              % (c["recorded"], c["now"], len(c["changed"]), len(c["missing"]), len(c["new"])))
        for kind in ("changed", "missing", "new"):
            for rel in c[kind]:
                print("  %s: %s" % (kind, rel))
        failures += len(c["changed"]) + len(c["missing"]) + len(c["new"])
    print()
    print("(b) every path in the package's .md files (backticked or not; quoted or not; zip: paths against the zip)")
    counts, bad, excepted = check_paths()
    print("  %d path checks (each path once per file and section): %d absolute exist, %d relative resolve to exactly one file, %d zip: paths found, "
          "%d missing, %d ambiguous, %d excepted by path-exceptions.tsv"
          % (sum(counts.values()), counts["absolute"], counts["relative"], counts["zip"], counts["missing"],
             counts["ambiguous"], counts["excepted"]))
    for md, lineno, p, why in bad:
        print("  %s:%d: %s (%s)" % (md, lineno, p, why))
    for md, lineno, p, why in excepted:
        print("  excepted %s:%d: %s (%s)" % (md, lineno, p, why))
    failures += len(bad)
    print()
    print("(c) test suite: %s" % " ".join(TEST_CMD[1:]))
    ok, line = run_tests()
    print("  " + line)
    if not ok:
        failures += 1
    print()
    if failures == 0:
        print("VERDICT: PASS (checksums unchanged, every path resolves to exactly one existing file, tests OK)")
    else:
        print("VERDICT: FAIL (%d problem%s; see above)" % (failures, "" if failures == 1 else "s"))
    return 0 if failures == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
