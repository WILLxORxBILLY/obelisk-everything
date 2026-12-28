from pathlib import Path, PurePosixPath
from collections import Counter
import csv
import hashlib
import io
import os
import re
import subprocess
import sys
import zipfile
from screen import archive, doc_ext, paper, fix, project, pub_ext, secret, semantic, load_prior

HERE = Path(__file__).resolve().parent
TREE = ["internal-containers.txt", "seagate-tree.txt", "volume-tree.txt"]
ZIP_LIKE = re.compile(r"\.(?:zip|epub)$", re.I)
TAR_LIKE = re.compile(r"(?:\.tar(?:\.(?:gz|zst|bz2|xz|lz4))?|\.tgz|\.tbz2|\.txz|\.(?:7z|rar|cab|xar|cpio|wacz))$", re.I)
SEMANTICS = re.compile(r"\b(?:theorem|lemma|conjecture|we prove|we show|experiment|proposition|abstract|we derive|we find|our result|in this paper)\b", re.I)
OMIT = re.compile(r"(?:^|/)(?:\.git|node_modules|\.lake|__MACOSX|\.venv|_site|build|cache|caches|assets|image|images|gallery|mac-dump-20261101/Zotero|\.Trash)(?:/|$)", re.I)
TEXT_EXT = {".md", ".tex", ".typ", ".ltx", ".qmd", ".rmd", ".rst", ".adoc", ".org", ".txt", ".html", ".mdx"}
TITLES = [
    re.compile(r"\\title\*?(?:\[[^]]*\])?\s*\{([^\n]+)", re.I),
    re.compile(r"^\s*(?:#\s+|(?:title|Title):\s*)(\S.+)", re.M),
    re.compile(r"<title>([^<]+)</title>", re.I),
    re.compile(r"\\(?:section|chapter)\*?\{(\S.+)\}"),
]
ABSTRACT = re.compile(r"\\begin\{abstract\}\s*(.+?)\\end\{abstract\}", re.S|re.I)
SUMMARY = re.compile(r"(?:^#+\s+(?:Abstract|Summary|Main result|Theorem|Overview)|^\*\*(?:Abstract|Summary|Result)\*\*:?)[^\n]*\n\s*(.{30,4500}?)(?:\n\s*\n|\Z)", re.I|re.M|re.S)

def path_candidate(p):
    name = Path(p).name
    return not secret.search(p) and not OMIT.search(p) and (
        ZIP_LIKE.search(name) or TAR_LIKE.search(name)
        or (archive.search(name) and project.search(p) and re.search(r"\.age$|\.bundle$|\.pack$", name))
    )

def entries():
    seen = set()
    for n in ([] if "--manifest-only" in sys.argv else TREE):
        if not (HERE / n).exists():
            continue
        for line in (HERE / n).open(errors="replace"):
            p = line.rstrip("\n")
            if p.startswith("/") and p not in seen and archive.search(p) and path_candidate(p):
                seen.add(p)
                yield p, ""
    manifest = HERE / "containers.csv"
    if not manifest.exists():
        return
    with manifest.open() as f:
        for row in csv.DictReader(f):
            p = row["path"]
            if p not in seen and path_candidate(p) and ("--manifest-only" not in sys.argv or row["scope"] == "Mini-Dump manifest"):
                seen.add(p)
                yield p, row["digest"]

def title_and_abstract(body):
    title = ""
    for rx in TITLES:
        m = rx.search(body[:14000])
        if m:
            title = " ".join(m.group(1).split()).rstrip("}").strip('"').strip()
            break
    text = ABSTRACT.search(body) or SUMMARY.search(body)
    if text:
        abstract = " ".join(text.group(1).split())
        line = body[:text.start(1)].count("\n") + 1
    else:
        d = SEMANTICS.search(body)
        chunk = body[max(0, body.rfind("\n\n", 0, d.start())):] if d else body
        abstract = " ".join(chunk[:1700].split())
        line = max(1, body[:len(body)-len(chunk)].count("\n") + 1)
    return title, line, abstract[:1400]

def zscan(z, p, prefix, status, members, texts, prior, checked, depth=0):
    n_members = n_matches = n_text = 0
    relevant_container = bool(project.search(p))
    archive_relevant = relevant_container or any(project.search(i.filename) for i in z.infolist() if not OMIT.search(i.filename))
    for info in z.infolist():
        n_members += 1
        name = info.filename
        if info.is_dir() or secret.search(name) or OMIT.search(name):
            continue
        linked_name = prefix + name
        if depth == 0 and ZIP_LIKE.search(name) and not info.flag_bits & 1 and 0 < info.file_size <= 25_000_000 and (archive_relevant or project.search(name)):
            try:
                with zipfile.ZipFile(io.BytesIO(z.read(info))) as nested:
                    zscan(nested, p, linked_name + " ! ", status, members, texts, prior, checked, depth=1)
            except (OSError, RuntimeError, zipfile.BadZipFile, NotImplementedError) as e:
                status.writerow([p + " ! " + name, info.file_size, "nested " + type(e).__name__, 0, 0, 0])
        file = PurePosixPath(name)
        ext = file.suffix.casefold()
        named = bool(paper.search(name) or semantic.search(file.stem))
        if not fix.search(name) and not (archive_relevant and (ext in pub_ext or (ext in doc_ext and named) or (not ext and named))):
            continue
        n_matches += 1
        members.writerow([p, linked_name, info.file_size, f"{info.CRC:08x}", "encrypted" if info.flag_bits & 1 else "listed"])
        if info.flag_bits & 1 or info.file_size > 1_000_000 or (ext not in TEXT_EXT and not fix.search(name)):
            continue
        key = (info.CRC, info.file_size)
        if key in checked:
            continue
        checked.add(key)
        try:
            payload = z.read(info)
        except (OSError, RuntimeError, zipfile.BadZipFile, NotImplementedError):
            continue
        if b"\x00" in payload[:2048]:
            continue
        digest = hashlib.sha256(payload).hexdigest()
        if digest in prior:
            continue
        body = payload.decode("utf-8", "replace")
        if not fix.search(name) and not SEMANTICS.search(body):
            continue
        title, line, abstract = title_and_abstract(body)
        if title and abstract:
            texts.writerow([p, linked_name, line, title, abstract, digest])
            n_text += 1
    status.writerow([p + (" ! " + prefix if prefix else ""), "", "listed ZIP", n_members, n_matches, n_text])

def tscan(p, size, status, members):
    project_container = project.search(p) or fix.search(p) or re.search(r"exported-trees|archive|research", str(Path(p).name), re.I)
    if size > 200_000_000 or (size > 40_000_000 and not project_container):
        status.writerow([p, size, "large stream, deferred", 0, 0, 0])
        return
    try:
        run = subprocess.run(["bsdtar", "-tf", p], stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, timeout=12, check=False)
    except subprocess.TimeoutExpired:
        status.writerow([p, size, "member listing timed out", 0, 0, 0])
        return
    ns = run.stdout.decode("utf-8", "replace").splitlines()
    matches = 0
    archive_relevant = bool(project.search(p)) or any(project.search(n) for n in ns if not OMIT.search(n))
    for name in ns:
        file = PurePosixPath(name)
        ext = file.suffix.lower()
        if secret.search(name) or OMIT.search(name) or name.endswith("/"):
            continue
        if fix.search(name) or (archive_relevant and (ext in pub_ext or (ext in doc_ext and (paper.search(name) or semantic.search(file.stem))))):
            members.writerow([p, name, "", "", "listed"])
            matches += 1
    status.writerow([p, size, "listed" if run.returncode == 0 else "listing failed or partial", len(ns), matches, 0])

def main():
    _, _, shas = load_prior()
    checked = set()
    seen = set()
    suffix = "-manifest" if "--manifest-only" in sys.argv else ""
    with (HERE / f"archive-status{suffix}.csv").open("w", newline="", buffering=1) as sf, (HERE / f"members{suffix}.csv").open("w", newline="") as mf, (HERE / f"member-previews{suffix}.csv").open("w", newline="", buffering=1) as tf:
        status, members, texts = map(csv.writer, [sf, mf, tf])
        status.writerow(["container", "bytes", "decision", "members", "shortlisted", "text_previews"])
        members.writerow(["container", "member", "bytes", "crc32", "decision"])
        texts.writerow(["container", "member", "line", "title", "preview", "sha256"])
        ordered = sorted(entries(), key=lambda e: (not bool(project.search(e[0])), e[0].startswith("/Volumes"), e[0]))
        for p, digest in ordered:
            try:
                size = os.path.getsize(p)
                if digest and digest in seen:
                    status.writerow([p, size, "matching manifest checksum", 0, 0, 0])
                    continue
                if digest:
                    seen.add(digest)
                if p.endswith((".bundle", ".age", ".pack")):
                    status.writerow([p, size, "Git or encrypted container", 0, 0, 0])
                elif ZIP_LIKE.search(p):
                    with zipfile.ZipFile(p) as z:
                        zscan(z, p, "", status, members, texts, shas, checked)
                else:
                    tscan(p, size, status, members)
            except (OSError, RuntimeError, zipfile.BadZipFile, NotImplementedError) as err:
                status.writerow([p, "", type(err).__name__, 0, 0, 0])

if __name__ == "__main__":
    main()
