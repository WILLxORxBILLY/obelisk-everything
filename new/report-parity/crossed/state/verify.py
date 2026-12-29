"""Rebuild the unchanged Step 97 sources and the retained-world proofs on their Lean release."""
from hashlib import sha256
from pathlib import Path
import os
import re
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
REV = "9e2ebc5e9f491490d55e74263c7b9d357b3c11b7"
PREFIX = "framework-20261223/checks/lincoln/state/"


def check(p, why):
    if not p:
        raise RuntimeError(why)


version = subprocess.check_output(["lean", "--version"], text=True).strip()
check("version 4.15.0," in version, version)
print(version, REV)
print("lean -j2 -DwarningAsError=true")
with TemporaryDirectory(prefix="state97-") as wd:
    for module in ("Bit", "Start", "State", "Retained", "Persistence", "Active", "Silent", "Bare"):
        f = module + ".lean"
        original = module in ("Bit", "Start", "State")
        if original:
            data = subprocess.check_output(["git", "show", REV + ":" + PREFIX + f], cwd=HERE)
        else:
            data = (HERE / f).read_bytes()
            check(not re.search(rb"\b(sorry|admit|unsafe|axiom|native_decide|run_cmd)\b", data), f)
        (Path(wd)/f).write_bytes(data)
        r = subprocess.run(["lean", "-j2", "-DwarningAsError=true", "-o", module+".olean", f],
                           cwd=wd, env=dict(os.environ, LEAN_PATH=wd),
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        check(r.returncode == 0, r.stdout.decode())
        check(b"sorryAx" not in r.stdout, f)
        for names in re.findall(r"depends on axioms: \[([^]]+)\]", r.stdout.decode()):
            check(set(re.split(r",\s*", names)) <= {"propext", "Classical.choice", "Quot.sound"}, f)
        if not original:
            check(r.stdout.count(b"axioms") == data.count(b"#print axioms ") > 0, f)
            check((HERE / (module + ".log")).read_bytes() == r.stdout, f)
        print("exit 0", f, sha256(data).hexdigest())
        print(r.stdout.decode(), end="")
print("PASS")
