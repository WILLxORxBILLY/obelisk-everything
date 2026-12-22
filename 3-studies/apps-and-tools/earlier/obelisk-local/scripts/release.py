"""Build a deterministic private kit from an allowlist, without any local client settings."""

import hashlib
import stat
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT.parent / "Obelisk-Local-1.6.0.zip"
NAMES = [
    "README.md",
    "CLAUDE.md",
    "SECURITY.md",
    "pyproject.toml",
    "uv.lock",
    "install.sh",
    "start-claude",
    "Open Obelisk.command",
    ".gitignore",
    "research/obelisk-v6-source.zip",
    "research/obelisk-lean-arm64.tar.xz",
    "research/SHA256SUMS",
    "research/logic-arm64.zip",
    "proofs/lean-toolchain",
    "dist/obelisk_local-1.6.0-py3-none-any.whl",
]
GLOBS = [
    "src/**/*.py",
    "src/obelisk_local/_source.zip",
    "src/obelisk_local/_extensions.zip",
    "src/obelisk_local/_studies.json",
    "src/obelisk_local/_graph.json.gz",
    "src/obelisk_local/_corpus.json.gz",
    "src/obelisk_local/_bridge_audit.json.gz",
    "src/obelisk_local/*.sb",
    "proofs/**/*.lean",
    "proofs/*.py",
    "proofs/*.sh",
    "docs/*.md",
    "docs/*.tsv",
    "docs/lean-corpus-evidence.json.gz",
    "docs/duality-results.json",
    "examples/*.json",
    "tests/test_*.py",
    "tests/recovery_cases.json",
    "scripts/*.py",
    "scripts/*.sh",
    "scripts/*.sb",
]
paths = sorted({ROOT / n for n in NAMES} | {p for pattern in GLOBS for p in ROOT.glob(pattern)})
if any(p.is_symlink() or not p.is_file() or not p.resolve().is_relative_to(ROOT) for p in paths):
    raise SystemExit("Expected regular files inside the package.")


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


manifest = ROOT / "SHA256SUMS"
manifest.write_text("".join(f"{sha(p)}  {p.relative_to(ROOT)}\n" for p in paths))
with zipfile.ZipFile(OUTPUT, "w", compression=zipfile.ZIP_DEFLATED) as z:
    for p in paths + [manifest]:
        info = zipfile.ZipInfo("obelisk-local/" + str(p.relative_to(ROOT)))
        info.create_system = 3
        info.external_attr = (stat.S_IFREG | (0o700 if p.stat().st_mode & 0o100 else 0o600)) << 16
        z.writestr(info, p.read_bytes(), compress_type=zipfile.ZIP_DEFLATED)
OUTPUT.chmod(0o600)
with zipfile.ZipFile(OUTPUT) as z:
    if z.testzip() is not None:
        raise SystemExit("Archive verification failed")
    print(len(z.namelist()), "files")
OUTPUT.with_suffix(".zip.sha256").write_text(f"{sha(OUTPUT)}  {OUTPUT.name}\n")
print(sha(OUTPUT), OUTPUT)
