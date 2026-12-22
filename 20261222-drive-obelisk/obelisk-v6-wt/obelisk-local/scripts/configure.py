"""Generate an absolute, non-networked launcher. Called at install time only."""

import json
import os
import shlex
import stat
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RUNTIME = ROOT / ".runtime"
if Path(sys.prefix).resolve() != RUNTIME or not sys.flags.isolated:
    raise SystemExit("Run with .runtime/bin/python -I -B")
for directory in (ROOT, RUNTIME):
    if directory.stat().st_uid != os.getuid() or directory.stat().st_mode & (stat.S_IWGRP | stat.S_IWOTH):
        raise SystemExit("Install into a directory owned and writable only by you.")
base = Path(sys.base_prefix).resolve()
argv = [
    "/usr/bin/env",
    "-i",
    "PATH=/usr/bin:/bin",
    "LANG=C",
    "OPENBLAS_NUM_THREADS=1",
    "OMP_NUM_THREADS=1",
    "MKL_NUM_THREADS=1",
    "VECLIB_MAXIMUM_THREADS=1",
    "NUMEXPR_NUM_THREADS=1",
]
if sys.platform != "darwin" or not Path("/usr/bin/sandbox-exec").is_file():
    raise SystemExit("This distribution requires a working macOS sandbox.")
argv.extend([str(RUNTIME / "bin/python"), "-I", "-B", "-m", "obelisk_local.launcher"])
server = {"type": "stdio", "command": argv[0], "args": argv[1:] + ["serve"]}


def save(path, content, mode=0o600):
    with tempfile.NamedTemporaryFile("w", dir=ROOT, delete=False) as f:
        f.write(content)
        os.fchmod(f.fileno(), mode)
    os.replace(f.name, path)


config_path = ROOT / ".mcp.json"
if config_path.is_symlink():
    raise SystemExit("Refusing symlinked MCP configuration.")
if config_path.exists():
    old = json.loads(config_path.read_text())
    if (
        not isinstance(old, dict)
        or old.keys() != {"mcpServers"}
        or old["mcpServers"].keys() != {"obelisk"}
        or old["mcpServers"]["obelisk"].get("args", [])[-3:]
        not in (["-m", "obelisk_local", "serve"], ["-m", "obelisk_local.launcher", "serve"])
    ):
        raise SystemExit("An unrelated MCP configuration already exists, leaving it unchanged.")
save(ROOT / ".mcp.json", json.dumps({"mcpServers": {"obelisk": server}}, indent=2) + "\n")
save(ROOT / "obelisk", "#!/bin/sh\nexec " + shlex.join(argv) + ' "$@"\n', 0o700)
print("Installed Obelisk CLI and local Claude configuration in", ROOT)
