"""Check the integration proofs on the two source branches without modifying them."""
from hashlib import sha256
import os
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
LANG = "9899f5fa88fb852c27964ecec98cdf0c667535d4"
FRAME = "7c929b8e8855339944c1118b9f31f3c6421e4789"
BASE = "e2caa82851b9fc2144d9d158049e333a03b44015"


def show(rev, path):
    return subprocess.check_output(["git", "show", rev + ":" + path], cwd=HERE)


def check(ok, msg):
    if not ok:
        raise RuntimeError(msg)


def compile_all(root, lean, version, units):
    release = subprocess.check_output([lean, "--version"], text=True).strip()
    print(release)
    check("version " + version + "," in release, release)
    for name, src, report in units:
        f = name + ".lean"
        (root / f).write_bytes(src)
        if report:
            check(not re.search(rb"\b(sorry|admit|unsafe|axiom|native_decide|run_cmd)\b", src), f)
        result = subprocess.run([lean, "-j2", "-DwarningAsError=true", "-o", name + ".olean", f],
                                env=dict(os.environ, LEAN_PATH=str(root)), cwd=root,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        log = result.stdout
        check(result.returncode == 0 and b"sorryAx" not in log, log.decode())
        check(log.count(b"axioms") == src.count(b"#print axioms ") > 0, f)
        for used in re.findall(r"depends on axioms: \[([^]]+)\]", log.decode()):
            check(set(re.split(r",\s*", used)) <= {"propext", "Classical.choice", "Quot.sound"}, f)
        if report:
            check(report.read_bytes() == log, f)
        print("exit 0", f, sha256(src).hexdigest(), log.count(b"axioms"), "reports")
        if not report:
            print(log.decode(), end="")


with TemporaryDirectory(prefix="live-") as temp:
    print("lean -j2 -DwarningAsError=true, isolated search path per version")
    print(FRAME, "framework-20261223/checks")
    old = Path(temp) / "old"
    old.mkdir()
    compile_all(old, os.environ["LEAN415"], "4.15.0", [
        ("OneOpposite", show(FRAME, "framework-20261223/checks/OneOpposite.lean"), None),
        ("Charged", (HERE / "Charged.lean").read_bytes(), HERE / "Charged.log")])
    print(LANG, "obl-20261223/checks")
    print(BASE, "new/report-parity/futures/Future.lean")
    new = Path(temp) / "new"
    new.mkdir()
    units = [(n, show(LANG, "obl-20261223/checks/" + n + ".lean"), None)
             for n in ["Order", "Next"]]
    units.append(("Future", show(BASE, "new/report-parity/futures/Future.lean"), None))
    for n in "Net TraceNet Endpoint Return Probes Cover Two Certificates".split():
        units.append((n, (HERE.parent / (n + ".lean")).read_bytes(),
                      HERE.parent / "logs" / (n + ".log")))
    for n in ["Price", "NextReturns"]:
        units.append((n, (HERE / (n + ".lean")).read_bytes(), HERE / (n + ".log")))
    compile_all(new, "lean", "4.36.0", units)
    print("PASS")
