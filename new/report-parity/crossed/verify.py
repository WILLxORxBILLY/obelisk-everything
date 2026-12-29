"""Clean-source build of the selected crossing proofs, including the dictionary."""
from pathlib import Path
from hashlib import sha256
import os
import re
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
BASE = "e2caa82851b9fc2144d9d158049e333a03b44015"
FIRST = "a633699f71fa0ee615bd8b0d62ae6daad56552aa"


def check(ok, detail):
    if not ok:
        raise RuntimeError(detail)


def show(rev, path):
    return subprocess.check_output(["git", "show", rev + ":" + path], cwd=HERE)


def main(work, modules):
    version = subprocess.check_output(["lean", "--version"], text=True).strip()
    check("version 4.36.0," in version, version)
    print(version)
    print("lean -j2 -DwarningAsError=true, fresh LEAN_PATH")
    done = set()

    def build(name, src, local=False):
        if name in done:
            return
        if local:
            for dep in re.findall(r"^import (\w+)", src.decode(), flags=re.M):
                if dep not in done and dep not in {"Std", "Init"}:
                    build(dep, (HERE / (dep + ".lean")).read_bytes(), True)
            check(not re.search(rb"\b(sorry|admit|native_decide|unsafe|axiom|run_cmd)\b", src), name)
        f = name.replace(".", "/") + ".lean"
        target = work / f
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(src)
        r = subprocess.run(["lean", "-j2", "-DwarningAsError=true", "-o", f[:-5]+".olean", f],
                           cwd=work, env=dict(os.environ, LEAN_PATH=str(work)),
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if r.returncode:
            print(r.stdout.decode())
        check(r.returncode == 0 and b"sorryAx" not in r.stdout, name)
        if local:
            log = r.stdout.decode()
            check(log.count("axioms") == src.count(b"#print axioms ") > 0, name)
            for deps in re.findall(r"depends on axioms: \[([^]]+)\]", log):
                check(set(re.split(r",\s*", deps)) <= {"propext", "Classical.choice", "Quot.sound"}, name)
            check(r.stdout == (HERE/"logs"/(name + ".log")).read_bytes(), name)
        print("exit 0", f, sha256(src).hexdigest())
        done.add(name)

    for line in show(FIRST, "new/first-principles/modules.txt").decode().splitlines():
        name, path, digest = line.split()
        src = show(BASE, path)
        check(sha256(src).hexdigest() == digest, path)
        build(name, src)
    build("Future", show(BASE, "new/report-parity/futures/Future.lean"))
    for name in modules or sorted(f.stem for f in HERE.glob("*.lean")):
        check(re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*", name), name)
        build(name, (HERE / (name + ".lean")).read_bytes(), True)
    print("PASS")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="crossed-") as temp:
        main(Path(temp), sys.argv[1:])
