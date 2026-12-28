"""Replay Lean modules of the six-point study in a new temporary directory."""
import argparse
import hashlib
import os
from pathlib import Path
import re
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
BASE = "5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d"
SAT = "3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/Saturation.lean"
ML = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
PARENT = "c7be1276defdb83744ab370e699346eb21ec9e56"
FLAGS = ["lean", "-j2", "-DwarningAsError=true"]
PINNED = {}  # Additional immutable source dependencies for sibling studies.


def require(test, detail):
    if not test:
        raise RuntimeError(detail)


def cmd(*args, cwd=HERE):
    return subprocess.check_output(args, cwd=cwd)


def run(args, temp):
    lib = args.mathlib.resolve()
    require(cmd("git", "rev-parse", "HEAD", cwd=lib).decode().strip() == ML, "wrong mathlib")
    version = cmd("lean", "--version").decode().strip()
    require("version 4.36.0," in version, "wrong Lean")
    print(version, "Mathlib", ML)
    paths = cmd("lake", "env", "printenv", "LEAN_PATH", cwd=lib).decode().strip()
    search = [str(temp)] + [str((lib / x).resolve()) for x in paths.split(os.pathsep) if x]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(search))
    done = {"Mathlib", "Std", "Init"}

    def build(module):
        if module in done or module.startswith(("Mathlib.", "Std.", "Init.")):
            return
        require(re.fullmatch(r"[A-Za-z0-9_]+", module), module)
        name = module + ".lean"
        local = (HERE / name).exists()
        if local:
            source = (HERE / name).read_bytes()
        elif module in PINNED:
            source = cmd("git", "show", PINNED[module])
        elif module == "Saturation":
            source = cmd("git", "show", BASE + ":" + SAT)
        else:
            source = cmd("git", "show", PARENT + ":new/report-parity/" + name)
        for dep in re.findall(r"^import ([\w.]+)", source.decode(), re.M):
            build(dep)
        (temp / name).write_bytes(source)
        require(not re.search(rb"(?m)^\s*(?:axiom |unsafe |run_cmd|#eval)|\b(sorry|admit|native_decide)\b", source), name)
        result = subprocess.run(FLAGS + ["-o", module + ".olean", name], cwd=temp, env=env,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if result.returncode:
            print(result.stdout.decode(errors="replace"))
            raise RuntimeError(name)
        text = result.stdout.decode()
        require("sorryAx" not in text, name)
        for row in re.findall(r"depends on axioms: \[([^]]*)\]", text):
            require(set(re.split(r",\s*", row)) <= {"propext", "Classical.choice", "Quot.sound"}, row)
        if local:
            require(text.count("axioms") == source.count(b"#print axioms ") > 0, name)
            receipt = HERE / "logs" / (module + ".log")
            if args.record:
                receipt.write_bytes(result.stdout)
            else:
                require(receipt.read_bytes() == result.stdout, str(receipt))
        print("exit 0", name, hashlib.sha256(source).hexdigest())
        done.add(module)

    for module in args.modules or sorted(file.stem for file in HERE.glob("*.lean")):
        build(module)
    print("PASS")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mathlib", type=Path)
    parser.add_argument("modules", nargs="*")
    parser.add_argument("--record", action="store_true")
    with tempfile.TemporaryDirectory(prefix="six-") as tmp:
        run(parser.parse_args(), Path(tmp))
