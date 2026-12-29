"""Rebuild original framework, archived terms and new proofs in isolation."""
from pathlib import Path
from hashlib import sha256
import os
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
PIN = "8132b39cfe7a5cbd29a19d5d509f929279c00157"
PARENT = "8b7c4890c1de73a62151aab075171b43f7ec2f68"
BASE = "framework-20261223/checks/pending/"
OLD = "3-studies/otherness/Otherness-Discoveries-2006/input/Future/"
UPSTREAM = ("Terms","Identity","Span","Origin","Future","ByDepth")


def blob(pin, path):
    return subprocess.check_output(["git", "show", pin + ":" + path], cwd=HERE)


def require(ok, detail):
    if not ok:
        raise RuntimeError(detail)


def replay(folder, modules, lean, version):
    release = subprocess.check_output([lean, "--version"], text=True).strip()
    require("version "+version+"," in release, release)
    print(release)
    print("lean -j2 -DwarningAsError=true, isolated LEAN_PATH")
    print(PIN, BASE)
    print(PARENT, OLD)
    done = set()

    def build(name):
        if name in done:
            return
        require(re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", name), name)
        f = name + ".lean"
        if name in UPSTREAM:
            data = blob(PIN, BASE + f) if name == "ByDepth" else blob(PARENT, OLD + f)
        else:
            data = (HERE / f).read_bytes()
        ref = (HERE / "logs" / (name + ".log")).read_bytes()
        for dep in re.findall(r"^import (\w+)", data.decode(), re.M):
            if dep not in ("Std", "Init"):
                build(dep)
        if name not in UPSTREAM:
            require(not re.search(rb"\b(sorry|admit|native_decide|unsafe|axiom|run_cmd)\b", data), f)
        (folder / f).write_bytes(data)
        r = subprocess.run([lean, "-j2", "-DwarningAsError=true", "-o", name + ".olean", f],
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

    for mod in modules:
        build(mod)


def main(lean415, lean436, names):
    names = names or sorted(p.stem for p in HERE.glob("*.lean"))
    with tempfile.TemporaryDirectory() as a, tempfile.TemporaryDirectory() as b:
        replay(Path(a), [x for x in names if x == "History"], lean415, "4.15.0")
        replay(Path(b), [x for x in names if x != "History"], lean436, "4.36.0")
    print("PASS")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        raise SystemExit("python3 -IB verify.py /path/to/4.15/bin/lean /path/to/4.36/bin/lean [modules]")
    main(*(Path(x).absolute() for x in sys.argv[1:3]), sys.argv[3:])
