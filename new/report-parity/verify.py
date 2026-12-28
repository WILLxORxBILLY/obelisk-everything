"""Replay from this repository's pinned blobs. See README.md for setup."""
from pathlib import Path
import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile

BASE = "5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d"
MATH = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
HERE = Path(__file__).resolve().parent
CORE = "2-core-and-proofs/20261222-repo-obelisk-v6/core/"
LANG = "1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/"
STAND = "obl-20261223/obl/obelisk-core-stand-in/"
SAT = "3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/Saturation.lean"


def output(*args, cwd=HERE, env=None):
    return subprocess.check_output(args, cwd=cwd, env=env)


def snapshot(path):
    return output("git", "show", BASE + ":" + path)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def replay(work, math, save):
    def receipt(path, data):
        file = HERE / path
        if save:
            file.parent.mkdir(exist_ok=True, parents=True)
            file.write_bytes(data)
        else:
            require(data == file.read_bytes(), "Receipt differs: " + path)

    print("Base", BASE)
    require(output("git", "rev-parse", "HEAD", cwd=math).decode().strip() == MATH,
            "Use the pinned Mathlib checkout")
    print("Mathlib", MATH)
    version = output("lean", "--version")
    require(b"4.36.0" in version, "Expected Lean 4.36.0")
    for tool in ["lean", "cargo", "rustc"]:
        print(output(tool, "--version").decode().strip())
    packages = output("lake", "env", "printenv", "LEAN_PATH", cwd=math).decode().strip()
    search = os.pathsep.join(str((math / p).resolve()) for p in packages.split(os.pathsep) if p)
    env = dict(os.environ, LEAN_PATH=str(work) + os.pathsep + search)
    manifest = {}

    def copy_source(path, rel):
        data = snapshot(path)
        manifest[path] = hashlib.sha256(data).hexdigest()
        dst = work / rel
        dst.parent.mkdir(exist_ok=True, parents=True)
        dst.write_bytes(data)

    def check_lean(rel, log=None, strict=True):
        options = ["lean", "-j2", "-DmaxRecDepth=100000", "-DmaxHeartbeats=4000000"]
        if strict:
            options.append("-DwarningAsError=true")
        args = options + ["-o", rel[:-5] + ".olean", rel]
        result = output(*args, cwd=work, env=env)
        require(b"sorryAx" not in result, "sorryAx in " + rel)
        print("exit 0", " ".join(args))
        if log:
            require(b"depends on" in result or b"does not depend" in result, "missing audit")
            receipt("logs/" + log + ".txt", result)

    copy_source(SAT, "Saturation.lean")
    check_lean("Saturation.lean", "Saturation")
    for target in ["ReportParity", "Sharp", "Attainment", "AttainmentEntropy", "TwoDraws", "Uniform"]:
        file = target + ".lean"
        shutil.copyfile(HERE / file, work / file)
        check_lean(file, target)

    def dictionary_module(name):
        relative = name.replace(".", "/") + ".lean"
        dst = work / relative
        if dst.is_file():
            return
        root = CORE if "." in name else LANG + "lean/"
        copy_source(root + relative, relative)
        for dep in re.findall(r"^import ([\w.]+)", dst.read_text(), re.M):
            dictionary_module(dep)
        check_lean(relative, name if "." not in name else None, strict=False)

    dictionary_module("ForceDictionary")
    for src, dst in [(LANG+"rust/", "w/fundamental/rust/"),
                     (STAND, "obelisk-v8/rust/crates/obelisk-core/")]:
        for name in output("git", "ls-tree", "-r", "--name-only", BASE, "--", src,
                           cwd=HERE.parents[1]).decode().splitlines():
            rel = name[len(src):]
            if rel.startswith("src/") or rel in ("Cargo.toml", "Cargo.lock"):
                copy_source(name, dst + rel)
    receipt("logs/sources.sha256", "".join(
        f"{manifest[k]}  {k}\n" for k in sorted(manifest)).encode())
    crate = work / "w/fundamental/rust"
    (crate / "src/bin").mkdir(exist_ok=True)
    shutil.copyfile(HERE / "emit.rs", crate / "src/bin/emit.rs")
    output("cargo", "build", "--quiet", "--locked", "--bins", cwd=crate,
           env=dict(os.environ, CARGO_TARGET_DIR=str(work / "target")))
    print("exit 0 cargo build --quiet --locked --bins (stand-in)")
    for src in sorted(HERE.glob("*.obl")):
        shutil.copyfile(src, work / src.name)
        data = output(work / "target/debug/obelisk-lang", "run", src.name, cwd=work)
        result = json.loads(data)["payload"]["result"]
        require(result["all_satisfied"] and result["judgments"], src.name)
        print("exit 0 obelisk-lang run", src.name, len(result["judgments"]), "judgments")
        receipt("logs/" + src.stem + ".json", data)
        raw = output(work / "target/debug/emit", src.name, cwd=work)
        old = b"import StandardComplexity\n"
        require(raw.count(old) == 1, "Unexpected export header")
        cert = raw.replace(old, b"")
        require(b"StandardComplexity" not in cert, "Import is used")
        name = src.stem + ".cert.lean"
        receipt("certs/" + name, cert)
        (work / name).write_bytes(cert)
        check_lean(name, src.stem + ".cert")
    receipt("logs/order-enumeration.txt", output("python3", "-I", "check_ideal_entropy.py"))
    print("exit 0 python3 -I check_ideal_entropy.py")
    print("PASS")


if __name__ == "__main__":
    opts = argparse.ArgumentParser(description=__doc__)
    opts.add_argument("mathlib", type=Path)
    opts.add_argument("--record", action="store_true", help="replace this study's receipts")
    args = opts.parse_args()
    with tempfile.TemporaryDirectory(prefix="reports-") as directory:
        replay(Path(directory), args.mathlib.resolve(), args.record)
