#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
root=$(cd "${1:-$HOME/Developer/obelisk-v6}" && pwd)
export PROBE_REPO="$root"
python3 -B -u - <<'PY'
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import re
import subprocess

src = Path("Witness.lean").read_text()
if re.search(r"\b(sorry|admit|native_decide|unsafe|extern|axiom)\b", src):
    raise SystemExit("Unexpected shortcut")
root = Path(os.environ["PROBE_REPO"])
with TemporaryDirectory(dir=Path.cwd()) as work:
    dirs = [work,root/".lake/build/lib/lean",*sorted(root.glob(".lake/packages/*/.lake/build/lib/lean"))]
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str,dirs))
    for tree in [root, root/".lake/packages/mathlib"]:
        subprocess.run(["git", "-C", str(tree), "rev-parse", "HEAD"], check=True)
    subprocess.run(["lean","--version"],check=True)
    p = subprocess.run(["lean","-j1","-DwarningAsError=true","-o",work+"/Witness.olean","Witness.lean"],
                       stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    print(p.stdout,end="")
    p.check_returncode()
    expected = ["DelayedProbe." + n for n in re.findall(r"(?m)^theorem\s+(\w+)", src)]
    reports = []
    for line in p.stdout.splitlines():
        m = re.fullmatch(r"'([^']+)' (?:depends on axioms: \[([^\]]+)\]|does not depend on any axioms)", line)
        if not m:
            raise SystemExit("Unexpected output: " + line)
        if m.group(2) and not set(m.group(2).split(", ")) <= {"propext", "Classical.choice", "Quot.sound"}:
            raise SystemExit("Nonstandard axioms: " + line)
        reports.append(m.group(1))
    if reports != expected or len(expected) != 6:
        raise SystemExit("Missing or unexpected theorem reports")
    print("Verified all six theorem axiom reports.")
    if os.environ.get("FRESH") == "1":
        subprocess.run(["leanchecker","--fresh","Witness"],check=True)
PY
