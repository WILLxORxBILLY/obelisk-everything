"""Build and byte-check the offline source archive. Run with Python 3.12 -I.

Only for maintainers with the source checkout and sibling study files available.
This script is deliberately separate from the installed library and MCP server.
"""

import hashlib
import json
import os
import re
import stat
import subprocess
import tempfile
import zipfile
from pathlib import Path

PACKAGE = Path(__file__).resolve().parent.parent
STUDIES = PACKAGE.parent
REPO = STUDIES.parent / "obelisk-v6"
REVISION = "b52ee00427ee9f7ac1e694f1b616ac3aac4450c8"
DEST = PACKAGE / "research"
ARCHIVE = "obelisk-v6-source.zip"

# Keep the historical Lean package as formal source. No git history, CI, agent
# configuration, instructions, transcripts, untracked files or local build trees.
ROOTS = {
    "core",
    "ObeliskV6",
    "Guardrails",
    "engine",
    "research",
    "blueprint",
    "test",
    "tools",
    "scripts",
    "lemmas",
    "ontology",
    "archive",
}
FILES = {
    "BlueprintNames.lean",
    "ObeliskV6.lean",
    "Guardrails.lean",
    "README.md",
    "THEORY.md",
    "WALL.md",
    "OPEN.md",
    "SCAFFOLD.md",
    "lakefile.toml",
    "lake-manifest.json",
    "lean-toolchain",
}
INTERFACES = "codex-composition-audit/interface-inputs.sha256"
INTERFACES_DIGEST = "a85d28b71a6d77c476ca50f646eb52914bf673480f786425482192dff8d8de27"

# Explicit, hash-pinned additional files. The 37 interface modules are pinned by
# their own manifest above. No recursive traversal of the studies directory.
ADDITIONS = """
d0dd692d951a9571f28948d90fe4f323aae71e51967cce26c673191a9c6fb013  memory-from-composition/Boundary.lean
4208ef73593d5e0674445b388065f18afc9eb3da068678d24ed6abce49816490  memory-from-composition/Copies.lean
f2de5101d5cc592f5502aa4c06278866b711e2812337862856aa4d484c2a3987  memory-from-composition/Identity.lean
505b17181f9c246c9a15174dfdbe9fd2ea535857d21245adab18411e115dc55e  memory-from-composition/Origin.lean
9d11f47c7729ac057b194f2ed69c96d7585f445f971abb8d36875ece7ed42edd  memory-from-composition/Terms.lean
bf2b450a6f388dfd12f9e01f3e71842bcd362d3477f856b2ec6229c30bcd6868  memory-from-composition/core.md
9e578664035de98215d902fd9abfcc2865b8d8c004721b9bd6ab0c5b98073d7f  memory-from-composition/copies.md
e25f64d0ed8d638433e76361cf310f23e9bf9206bdb9764b4adb7004dd12b0bb  memory-without-readout/README.md
1937e9c7107f05b803df046f17f1b09dcdb73456fedd7b844f1b723c08b84c2e  minimum-recovery/occurrence/Join.md
b9c5d925cdb0ff43fd09dd3e4f5ba78fcd71247cd4e564f17771433471a72cbc  minimum-recovery/occurrence/Composition.md
0647dbd88b51eac4410571440dc394158069e5998b6322d568a38c8c878a10ba  minimum-recovery/origin/Span.lean
c2973bbbe0fd3539fb8e05ee38a58578318a70834a6c1adbf576b639e4ae35a6  minimum-recovery/reciprocity/Dual.lean
6b087f6bf6013ba2c12b8a618f5d1366a8e6516b8b4dfc2c038c30edb1f0d422  minimum-recovery/reciprocity/RepoBridge.lean
ef5945e426947c46f7413cb9f1189bee1c8c34938eba05f7dd95a0848bda9244  minimum-recovery/reciprocity/Split.lean
6e1b8173eb216be9030cd7d55f73d28ca9dc645b4d884aa62ede398b83af2fd9  Obeliskal-Theory/notes/Glossary.md
ab96636d27cd767db1b055043fbfa34ececa1bba7d6a4f4809a3a58224d1da97  Obeliskal-Theory/checks/cases.py
faffd7f4135e93194e4d2a198986374e7031d37a2be096f360649ec6d8494861  Obeliskal-Theory/checks/cases.json
152614dfaa6f54b297dfd7b14a85489123a333fd8977adeb61981f55c482f545  Obeliskal-Theory/checks/Cases.md
d7766f14cf717f5fa8d4b0897ce7bc9bb8a46f5649be4becd285df8f840afc51  Obeliskal-Theory/checks/fresh/Applications.lean
6e4c9e43acc1ee20d40e64122e6f3364ba60a5c87aec5c557f106d927c43bc67  Obeliskal-Theory/checks/fresh/Capacity.lean
fa0b46982b31b2d05646e72eb6a29b81745f4ad1f8fcb2f4e1373ac7c09e61c4  Obeliskal-Theory/checks/fresh/FourthProbe.lean
78a8e4b803c8f96cbf2cace8965e86ac9dc4bfd01c8f2ff2e1acf2d704d8a466  Obeliskal-Theory/checks/fresh/Joins.lean
5224f3e84b561fcf240a18ce0862458d31565671331298518388d74694a5e339  Obeliskal-Theory/checks/fresh/Locked.lean
a2dade77edf2a9d7964f88ab7d7669f02495a0ec51d41bd4c035d48b6c3fd35b  Obeliskal-Theory/checks/fresh/Otherness.lean
a6e63e0b9b06e1bc859ae1071b335fc72abd0f1cb1fbb36bc16a11c683c416ef  Obeliskal-Theory/checks/fresh/Trials.lean
"""
CREDENTIAL = re.compile(
    rb"-----BEGIN (?:[A-Z0-9 ]+ )?PRIVATE KEY-----|"
    rb"\b(?:sk-(?:ant-|proj-)?|gh[pousr]_|github_pat_)[A-Za-z0-9_-]{24,}|"
    rb"(?:AKIA|ASIA)[A-Z0-9]{16}|"
    rb"(?i:authorization:\s*bearer\s+[a-z0-9_.=-]{12,}|"
    rb"(?:api[_-]?key|access[_-]?token|password)\s*[:=]\s*['\"][^'\"]{6,}['\"])"
)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def git(*args, payload=b""):
    # Local object inspection only. No checkout, filters, hooks, credential prompts
    # or lazy object fetches. Keep user Git overrides out of these reads.
    return subprocess.run(
        ["/usr/bin/git", "-C", str(REPO), *args],
        input=payload,
        stdout=subprocess.PIPE,
        check=True,
        timeout=30,
        env={
            "PATH": "/usr/bin:/bin",
            "GIT_CONFIG_NOSYSTEM": "1",
            "GIT_CONFIG_GLOBAL": os.devnull,
            "GIT_NO_REPLACE_OBJECTS": "1",
            "GIT_NO_LAZY_FETCH": "1",
            "GIT_ALLOW_PROTOCOL": "",
            "GIT_TERMINAL_PROMPT": "0",
        },
    ).stdout


def valid_path(name):
    for part in name.split("/"):
        if not re.fullmatch(r"[a-zA-Z0-9_+-][a-zA-Z0-9_+.-]*", part) or part.endswith("."):
            raise ValueError(f"Unsafe member path {name!r}")


def git_sources():
    """Fetch the exact pinned blobs, including data tracked in certificate directories."""
    if REPO.is_symlink() or not (REPO / ".git").is_dir():
        raise ValueError("Expected the primary Obelisk v6 checkout")
    tree = git("ls-tree", "-r", "-z", REVISION, "--", *sorted(ROOTS | FILES))
    paths = {}
    for entry in tree.split(b"\0"):
        if not entry:
            continue
        meta, name = entry.decode("utf8").split("\t")
        valid_path(name)
        mode, kind, oid = meta.split()
        if mode not in {"100644", "100755"} or kind != "blob":
            raise ValueError(f"Unexpected tree entry at {name}")
        paths[name] = oid
    if {p.split("/")[0] for p in paths} != ROOTS | FILES:
        raise ValueError("Missing a required v6 source root")
    names = sorted(paths)
    for i in range(0, len(names), 128):
        batch = names[i : i + 128]
        data = git("cat-file", "--batch", payload="".join(paths[p] + "\n" for p in batch).encode("ascii"))
        pos = 0
        for name in batch:
            end = data.index(b"\n", pos)
            oid, kind, length = data[pos:end].decode("ascii").split()
            stop = end + 1 + int(length)
            if oid != paths[name] or kind != "blob" or data[stop : stop + 1] != b"\n":
                raise ValueError("Unexpected git object")
            yield "obelisk-v6/" + name, data[end + 1 : stop], oid
            pos = stop + 1
        if pos != len(data):
            raise ValueError("Unexpected trailing Git object data")


def study_file(name, sha):
    valid_path(name)
    flags = os.O_RDONLY | os.O_NOFOLLOW
    directory = os.open(STUDIES, flags | os.O_DIRECTORY)
    try:
        *parts, base = name.split("/")
        for part in parts:
            nxt = os.open(part, flags | os.O_DIRECTORY, dir_fd=directory)
            os.close(directory)
            directory = nxt
        fd = os.open(base, flags | os.O_NONBLOCK, dir_fd=directory)
        with os.fdopen(fd, "rb") as f:
            if not stat.S_ISREG(os.fstat(fd).st_mode):
                raise ValueError("Expected a regular file")
            data = f.read(2**20)
            if len(data) == 2**20 or digest(data) != sha:
                raise ValueError(f"Study input differs from the pin at {name}")
            return data
    finally:
        os.close(directory)


def studies():
    manifest = study_file(INTERFACES, INTERFACES_DIGEST)
    yield "supplemental/" + INTERFACES, manifest, None
    lines = manifest.decode("ascii").splitlines() + ADDITIONS.strip().splitlines()
    for row in sorted(lines):
        sha, name = row.split("  ")
        yield "supplemental/" + name, study_file(name, sha), None


def member(archive, name, data):
    info = zipfile.ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
    info.create_system = 3
    info.external_attr = (stat.S_IFREG | 0o600) << 16
    archive.writestr(info, data, compress_type=zipfile.ZIP_DEFLATED, compresslevel=6)


def write_and_verify(path):
    metadata = {
        "revision": REVISION,
        "source_roots_relative_to_package": {
            "obelisk-v6/": "../../obelisk-v6/",
            "supplemental/": "../",
        },
        "scope": (
            "Offline research sources. The v6 files come from the indicated Git commit. "
            "The supplemental studies are separate local files pinned by SHA-256. "
            "Some original files mention local paths. Keep this source archive private. "
            "The source code, documentation and proofs are reference material. "
            "Opening or executing scripts from this archive is unnecessary for the runtime. "
            "The archive does not include external dependencies, Git metadata or build caches."
        ),
        "imports": (
            "The supplemental interface manifest identifies 37 Lean sources from a joint study. "
            "The Otherness book's checks/fresh group uses a different Otherness module than "
            "supplemental/otherness/Otherness.lean. Keep these import groups separate."
        ),
        "files": {},
    }
    files = metadata["files"]
    unique = set()
    with zipfile.ZipFile(path, "x") as z:
        for sources in (git_sources(), studies()):
            for name, data, oid in sources:
                valid_path(name)
                if name.casefold() in unique or b"\0" in data or CREDENTIAL.search(data):
                    raise ValueError(f"Check duplicate, binary or possible credential at {name}")
                unique.add(name.casefold())
                entry = {"bytes": len(data), "sha256": digest(data)}
                if oid is not None:
                    entry["git_blob"] = oid
                files[name] = entry
                member(z, name, data)
        manifest = (json.dumps(metadata, indent=2, sort_keys=True) + "\n").encode()
        member(z, "MANIFEST.json", manifest)
    with zipfile.ZipFile(path) as z:
        if z.namelist() != [*files, "MANIFEST.json"] or z.read("MANIFEST.json") != manifest:
            raise ValueError("Archive member list or manifest mismatch")
        for item in z.infolist():
            if (item.external_attr >> 16) != (stat.S_IFREG | 0o600):
                raise ValueError("Unexpected archive permissions")
            if item.filename != "MANIFEST.json":
                expected = files[item.filename]
                if item.file_size != expected["bytes"] or digest(z.read(item)) != expected["sha256"]:
                    raise ValueError("Member hash mismatch")
    for root in ("obelisk-v6/", "supplemental/"):
        group = [name for name in files if name.startswith(root)]
        print(root, len(group), "files,", sum(p.endswith(".lean") for p in group), "Lean sources")
    print("Verified manifest and all", len(files), "source entries")


def main():
    DEST.mkdir(exist_ok=True, mode=0o700)
    if DEST.is_symlink():
        raise ValueError("Research directory cannot be a symbolic link")
    with tempfile.TemporaryDirectory(dir=DEST) as tmp:
        target = Path(tmp) / ARCHIVE
        write_and_verify(target)
        line = digest(target.read_bytes()) + "  " + ARCHIVE + "\n"
        sums = Path(tmp) / "SHA256SUMS"
        compiled = DEST / "obelisk-lean-arm64.tar.xz"
        if compiled.is_file():
            line += digest(compiled.read_bytes()) + "  " + compiled.name + "\n"
        sums.write_text(line, encoding="ascii")
        target.chmod(0o600)
        sums.chmod(0o600)
        target.replace(DEST / ARCHIVE)
        sums.replace(DEST / "SHA256SUMS")
        print(line.rstrip())


if __name__ == "__main__":
    main()
