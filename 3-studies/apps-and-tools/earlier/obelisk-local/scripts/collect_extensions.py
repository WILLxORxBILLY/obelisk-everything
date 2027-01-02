"""Maintainer-only census. All packaged files inert. Never invoked in response to a request."""

import csv
import hashlib
import io
import os
import re
import zipfile
from collections import Counter
from pathlib import Path, PurePosixPath

from snapshot import CREDENTIAL, PACKAGE, STUDIES, valid_path

SUFFIX = {
    ".lean",
    ".py",
    ".md",
    ".wl",
    ".cpp",
    ".jl",
    ".sage",
    ".rs",
    ".js",
    ".cjs",
    ".ts",
    ".hs",
    ".m",
    ".c",
    ".cc",
    ".hpp",
    ".ipynb",
    ".tex",
}
SKIP = {"node_modules", "__pycache__", "target", "dist", "transcripts", "sessions", "__MACOSX"}
SKIP_TEXT = re.compile(
    r"(?i)(?:codex://|rollout-20\d\d-|\.codex/sessions|\.claude/projects|<environment_context>|<permissions instructions>|\buser_message\b|\bsession_meta\b)"
)


def digest(b):
    return hashlib.sha256(b).hexdigest()


def inputs():
    for d in sorted(
        STUDIES.iterdir(),
        key=lambda p: (
            p.is_file(),
            p.name.startswith(("Obelisk", "Otherness-Foundations", "Otherness-Discoveries")),
            p,
        ),
    ):
        if d.name.startswith((".", "Obelisk-Local-")) or d.name in ("obelisk-local", "tmp") or d.is_symlink():
            continue
        if d.is_dir():
            for r, dirs, files in os.walk(d):
                dirs[:] = sorted(k for k in dirs if k not in SKIP and not k.startswith("."))
                for f in sorted(files):
                    path = Path(r) / f
                    if (
                        path.suffix in SUFFIX
                        and not path.is_symlink()
                        and not f.startswith(".")
                        and path.is_file()
                    ):
                        yield path.relative_to(STUDIES).as_posix(), path.read_bytes()
        if d.suffix == ".zip" and d.is_file():
            with zipfile.ZipFile(d) as z:
                for n in sorted(z.namelist()):
                    p = PurePosixPath(n)
                    if (
                        p.suffix in SUFFIX
                        and all(k not in SKIP and not k.startswith(".") for k in p.parts)
                        and not p.is_absolute()
                        and z.getinfo(n).file_size <= 32_000_000
                    ):
                        yield "bundles/" + d.name + "/" + n, z.read(n)


def clean(name, raw):
    valid_path(name)
    s = raw.decode()
    if (
        len(raw) > (32_000_000 if name.endswith(".lean") else 1_500_000)
        or CREDENTIAL.search(raw)
        or "\x00" in s
    ):
        return None
    if SKIP_TEXT.search(s) and not name.endswith((".lean", ".py", ".cpp", ".js", ".cjs")):
        return None
    if (
        name.endswith(".lean")
        and b"/Users/" not in raw
        and b"/home/" not in raw
        and b"@" not in raw
        and b"codex://" not in raw
    ):
        return raw
    s = re.sub(r'(?:/Users/|/home/)[^/\s"\'<>]+', "~", s)
    s = re.sub(r"[\w.+-]{1,64}@[\w.-]{1,255}\.[A-Za-z]{2,}", "<email>", s) if "@" in s else s
    s = re.sub(
        r"(?:codex://threads/)?[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}", "<id>", s
    )
    return s.encode()


def main():
    out = io.BytesIO()
    rows = []
    with zipfile.ZipFile(PACKAGE / "research/obelisk-v6-source.zip") as old:
        seen = {digest(old.read(n)): n for n in old.namelist()}
    base = set(seen)
    with zipfile.ZipFile(out, "w") as z:
        for name, raw in inputs():
            sha = digest(raw)
            if sha in seen:
                status = "base" if sha in base else "duplicate"
            else:
                try:
                    cleaned = clean(name, raw)
                except ValueError:
                    cleaned = None
                if cleaned is None:
                    status = "withheld"
                else:
                    status = "source" if cleaned == raw else "filtered"
                    seen[sha] = name
                    z.writestr(zipfile.ZipInfo(name), cleaned, compress_type=zipfile.ZIP_DEFLATED)
            rows.append((name, sha, status, seen.get(sha, "")))
    with (PACKAGE / "docs/extensions.tsv").open("w") as f:
        w = csv.writer(f, delimiter="\t", lineterminator="\n")
        w.writerow(["path", "original_sha256", "status", "canonical_source"])
        w.writerows(rows)
    print(Counter(r[2] for r in rows))
    print(Counter(Path(r[0]).suffix for r in rows if r[2] in ("source", "filtered")))
    print(digest(out.getvalue()), len(out.getvalue()))
    (PACKAGE / "src/obelisk_local/_extensions.zip").write_bytes(out.getvalue())


if __name__ == "__main__":
    main()
