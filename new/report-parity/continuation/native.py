"""Replay the finite prefix against the same prebuilt modules as the first study audit."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import tempfile


HERE = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("kernel", type=Path)
parser.add_argument("binary", type=Path)
parser.add_argument("--record", action="store_true")
args = parser.parse_args()
binary = args.binary.resolve()


def check(ok, message):
    if not ok:
        raise ValueError(message)


def receipt(name, value):
    path = HERE / name
    if args.record:
        path.write_bytes(value)
    else:
        check(path.read_bytes() == value, name)


with tempfile.TemporaryDirectory() as temp:
    env = dict(os.environ, LEAN_PATH=str(args.kernel.resolve()))

    def run(*cmd, code=0):
        result = subprocess.run(cmd, cwd=temp, env=env, capture_output=True)
        check(result.returncode == code, str(cmd) + str(result.stderr[-500:]))
        return result.stdout, result.stderr

    src = (HERE / "Prefix.obl").read_bytes()
    (Path(temp) / "Prefix.obl").write_bytes(src)
    out, _ = run(binary, "run", "Prefix.obl")
    receipt("Prefix.json", out)
    result = json.loads(out)["payload"]["result"]
    check(result["all_satisfied"] and len(result["judgments"]) == 7, "prefix verdicts")
    lines = src.splitlines(keepends=True)
    tests = [i for i, line in enumerate(lines) if line.startswith((b"prove ", b"refute "))]
    check(len(tests) == 7, "verdict count")
    for k, i in enumerate(tests):
        altered = list(lines)
        word, tail = lines[i].split(b" ", 1)
        altered[i] = (b"refute " if word == b"prove" else b"prove ") + tail
        (Path(temp) / "Control.obl").write_bytes(b"".join(altered))
        out, _ = run(binary, "run", "Control.obl", code=2)
        rows = json.loads(out)["payload"]["result"]["judgments"]
        check([r["index"] for r in rows if not r["satisfied"]] == [k], "control")
    print("exit 0 Prefix.obl, 7 judgments. All 7 single reversals returned 2 at the changed index.")
    _, errors = run(binary, "certify", "Prefix.obl", "Raw.lean", code=2)
    check(b"unknown module prefix 'StandardComplexity'" in errors, "raw certificate")
    raw = (Path(temp) / "Raw.lean").read_bytes()
    check(raw.count(b"StandardComplexity") == 1, "unexpected dependency")
    cert = raw.replace(b"import StandardComplexity\n", b"")
    check(b"StandardComplexity" not in cert, "unexpected import")
    print("Raw certify exit 2. Omitted the one unused StandardComplexity import.")
    receipt("Prefix.cert.lean", cert)
    (Path(temp) / "Prefix.cert.lean").write_bytes(cert)
    log, _ = run("lean", "-j2", "-DwarningAsError=true", "-DmaxRecDepth=100000",
                 "-DmaxHeartbeats=4000000", "Prefix.cert.lean")
    check(b"sorryAx" not in log and log.count(b"axioms") == cert.count(b"#print axioms") >= 7,
          "incomplete axiom report")
    print(log.decode(), end="")
    print("exit 0 Lean. PASS")
