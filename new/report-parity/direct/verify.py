"""Rebuild the original framework, prior pair lemmas and requested proofs in isolation."""
from pathlib import Path
from hashlib import sha256
import os
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
PIN = "8132b39cfe7a5cbd29a19d5d509f929279c00157"
PARENT = "c836b7be28857f7dd40811c676623d33de933da2"
BASE = "framework-20261223/checks/"
UPSTREAM = {"TwoIsForced": "TwoIsForced.lean", "ByDepth": "pending/ByDepth.lean",
            "ByDepthExists": "pending/ByDepthExists.lean"}


def blob(pin, path):
    return subprocess.check_output(["git", "show", pin + ":" + path], cwd=HERE)


def require(ok, detail):
    if not ok:
        raise RuntimeError(detail)


def main(folder, modules):
    release = subprocess.check_output(["lean", "--version"], text=True).strip()
    require("version 4.15.0," in release, release)
    print(release)
    print("lean -j2 -DwarningAsError=true, isolated LEAN_PATH")
    print(PIN, BASE)
    print(PARENT, "new/report-parity/bare/")
    done = set()

    def build(name):
        if name in done:
            return
        require(re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", name), name)
        f = name + ".lean"
        if name in UPSTREAM:
            data = blob(PIN, BASE + UPSTREAM[name])
            ref = (HERE / "logs" / (name + ".log")).read_bytes()
        elif (HERE / f).exists():
            data = (HERE / f).read_bytes()
            ref = (HERE / "logs" / (name + ".log")).read_bytes()
        else:
            data = blob(PARENT, "new/report-parity/bare/" + f)
            ref = blob(PARENT, "new/report-parity/bare/logs/" + name + ".log")
        for dep in re.findall(r"^import (\w+)", data.decode(), re.M):
            if dep not in ("Std", "Init"):
                build(dep)
        if name not in UPSTREAM:
            require(not re.search(rb"\b(sorry|admit|native_decide|unsafe|axiom|run_cmd)\b", data), f)
        (folder / f).write_bytes(data)
        r = subprocess.run(["lean", "-j2", "-DwarningAsError=true", "-o", name + ".olean", f],
                           cwd=folder, env=dict(os.environ, LEAN_PATH=str(folder)),
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        log = r.stdout
        require(r.returncode == 0 and b"sorryAx" not in log, log.decode())
        for deps in re.findall(r"depends on axioms: \[([^]]+)\]", log.decode()):
            require(set(re.split(r",\s*", deps)) <= {"propext", "Classical.choice", "Quot.sound"}, f)
        require(log.count(b"axioms") == data.count(b"#print axioms ") > 0, f)
        require(log == ref, f)
        print("exit 0", f, sha256(data).hexdigest(), log.count(b"axioms"), "reports", flush=True)
        done.add(name)

    build("TwoIsForced")
    for module in modules or sorted(p.stem for p in HERE.glob("*.lean")):
        build(module)
    print("PASS")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="bare-") as temp:
        main(Path(temp), sys.argv[1:])
