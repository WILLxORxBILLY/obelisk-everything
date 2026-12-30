"""Usage: python3 -B verify.py /path/to/dec21-replay"""
import json
import os
from pathlib import Path
import subprocess as sp
import sys
import tempfile

HERE = Path(__file__).resolve().parent
WIDTH = HERE.parent / "blueprint-width"
PREV = HERE.parent / "blueprint-dec21"
EVIDENCE = HERE / "evidence"
NATIVE = HERE / "native"
REPLAY = Path(sys.argv[1]).resolve()
EXE = REPLAY / "target/debug/obelisk-lang"


def check(actual, expected):
    if actual != expected:
        raise ValueError(f"{str(actual)[:150]} vs {str(expected)[:150]}")


def capture(*args, cwd=HERE):
    return sp.check_output(args, cwd=cwd)


def control(work):
    # One input bit in one row of Two. Only the two mass judgments should fail.
    prefix = "read massFrom0B0 = ["
    left, rest = (NATIVE / "Two.obl").read_text().split(prefix)
    bits, right = rest.split("]", 1)
    d = bits.split(",")
    d[44] = str(1 - int(d[44]))
    f = work / "Mutant.obl"
    f.write_text(left + prefix + ",".join(d) + "]" + right)
    p = sp.run([EXE, "run", f], capture_output=True, cwd=work)
    check(p.returncode, 2)
    r = json.loads(p.stdout)["payload"]["result"]
    check([j["satisfied"] for j in r["judgments"]], [True, True, False, False])
    print("Mutation at row 44 failed only the two mass judgments", flush=True)


def certificate(name, n, work):
    cert = EVIDENCE / "cert"
    path = work / (name + ".raw.lean")
    p = sp.run([EXE, "certify", NATIVE / (name + ".obl"), path], cwd=work, capture_output=True)
    check(p.returncode, 2)
    if b"unknown module prefix 'StandardComplexity'" not in p.stderr:
        raise RuntimeError(p.stderr)
    raw = path.read_bytes()
    check(raw, (cert / path.name).read_bytes())
    check(raw.count(b"StandardComplexity"), 1)
    check(raw.count(b"theorem j_"), n)
    checked = cert / (name + ".lean")
    check(raw.replace(b"import StandardComplexity\n", b""), checked.read_bytes())
    log = capture("lean", "-DwarningAsError=true", "-DmaxRecDepth=100000",
                  "-DmaxHeartbeats=4000000", checked, cwd=work)
    check(log, (cert / (name + ".log")).read_bytes())
    check(log.count(b"sorryAx"), 0)
    print(name, n, "judgments, raw import failure reproduced, adjusted certificate checked", flush=True)


def verify(work):
    os.environ.setdefault("CARGO_TARGET_DIR", str(work / "target"))
    os.environ["LEAN_PATH"] = str(work)
    for cmd in ("rustc", "cargo", "lean", sys.executable):
        print(capture(cmd, "--version").decode().strip(), flush=True)
    sp.run(["cargo", "test", "--locked", "--release", "--", "--include-ignored",
            "--nocapture", "--test-threads=1"], cwd=WIDTH, check=True)
    check(capture("cargo", "run", "--locked", "--release", "--example", "readings", cwd=WIDTH),
          (WIDTH / "evidence/readings.json").read_bytes())
    capture("lean", "-DwarningAsError=true", "-o", work / "Joint.olean",
            "Joint.lean", cwd=PREV / "lean")
    for source, log in [("Two", "two"), ("Probes", "probes"), ("JointProbes", "joint")]:
        out = capture("lean", "-DwarningAsError=true", f"lean/{source}.lean")
        check(out, (EVIDENCE / (log + "-lean.txt")).read_bytes())
        check(out.count(b"sorryAx"), 0)
        print(source, out.count(b"depends on axioms"), "theorems checked", flush=True)
    for name in ("two", "chain", "blocks"):
        args = ["--check"] if name == "two" else []
        log = capture(sys.executable, "-B", NATIVE / (name + ".py"), *args, EXE)
        check(log, (EVIDENCE / (name + "-native.txt")).read_bytes())
        print(log.decode().strip(), flush=True)
    check(capture(EXE, "run", NATIVE / "Probes.obl"), (EVIDENCE / "probes.json").read_bytes())
    control(work)
    os.environ["LEAN_PATH"] = str(REPLAY / "olean")
    for name, n in [("Two", 4), ("Chain", 2), ("Probes", 16), ("Blocks", 4)]:
        r = json.loads(capture(EXE, "run", NATIVE / (name + ".obl")))["payload"]["result"]
        check(len(r["judgments"]), n)
        check(r["all_satisfied"], True)
        certificate(name, n, work)
    print("PASS", flush=True)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as d:
        verify(Path(d))
