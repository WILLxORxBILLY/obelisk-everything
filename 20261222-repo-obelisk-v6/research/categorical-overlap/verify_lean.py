"""Replay each standalone research file and inspect all of its theorem dependencies."""
import hashlib
from pathlib import Path
import re
from subprocess import run

here = Path(__file__).resolve().parent
allowed = {"propext", "Classical.choice", "Quot.sound"}
paths = sorted((here / "lean").glob("*.lean"))
if not paths:
    raise RuntimeError("No research files found")
print(run(["lean", "--version"], cwd=here, text=True, capture_output=True, check=True).stdout.strip())
count = 0
for p in paths:
    src = p.read_text()
    names = []
    for line in src.splitlines():
        if line.startswith("namespace "):
            ns = line.split()[1]
        if line.startswith("theorem "):
            names.append(ns + "." + line.split()[1])
    if not names or len(names) != len(set(names)):
        raise ValueError(p.name)
    checks = "".join(f"\n#print axioms {name}" for name in names)
    proc = run(["lean", "-DwarningAsError=true", "--stdin"], cwd=here,
               input=src + checks + "\n", text=True, capture_output=True)
    if proc.returncode:
        raise RuntimeError(proc.stdout + proc.stderr)
    deps = set()
    for name in names:
        m = re.search("'" + re.escape(name) + r"' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])", proc.stdout)
        if not m:
            raise ValueError((name, proc.stdout))
        if m[1]:
            deps.update(x.strip() for x in m[1].split(","))
    if not deps <= allowed:
        raise ValueError((p, deps))
    print(p.name, len(names), "theorems", sorted(deps), hashlib.sha256(p.read_bytes()).hexdigest(), flush=True)
    count += len(names)
print(f"{count} theorems in {len(paths)} standalone files")
