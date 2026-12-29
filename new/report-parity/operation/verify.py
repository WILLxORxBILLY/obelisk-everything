"""Rebuild the access study dependencies and the operation proofs in isolation."""
from pathlib import Path
from hashlib import sha256
import os
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
PIN = "9f3354cfac913542a8dd9eb8fe0f952d71b1e78e"
BASE = "new/report-parity/access/"
OLD = "new/report-parity/before/"
OLDER = ("Orbit","Envelope")
UPSTREAM = OLDER + ("OnlyThoseTwo","Realize","Record","Positive","Local","Collision","Symmetry")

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
    print(PIN, OLD)
    done = set()

    def build(name):
        if name in done:
            return
        require(re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", name), name)
        f = name + ".lean"
        if name in UPSTREAM:
            data = blob(PIN, OLD + f) if name in OLDER else blob(PIN, BASE + f)
        else:
            data = (HERE / f).read_bytes()
        if name == "OnlyThoseTwo":
            old = data.replace(b"ite_eq_left h",b"if_pos h").replace(b"ite_eq_right (",b"if_neg (")
            old = old.replace(b"List.mem_cons_self",b"List.mem_cons_self _ _")
            require(sha256(old).hexdigest() ==
                    "f1fc5a935ed1fb4b751b11e218b56549ba2f7e9ac7218ca1c636732dd7c55f6d",
                    "OnlyThoseTwo port drift")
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


def main(lean, names):
    names = names or sorted(p.stem for p in HERE.glob("*.lean"))
    with tempfile.TemporaryDirectory() as a:
        replay(Path(a), names, lean, "4.36.0")
    print("PASS")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        raise SystemExit("python3 -IB verify.py /path/to/4.36/bin/lean [modules]")
    main(Path(sys.argv[1]).absolute(), sys.argv[2:])
