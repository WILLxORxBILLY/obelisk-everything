"""Replay the observable-memory study in scratch. See REPLAY.md."""
import csv
from pathlib import Path
import json
import os
import shutil
import subprocess as sp
import sys
import tempfile
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parent
RUST = ROOT / "evidence"
REPLAY = Path(sys.argv[1]).resolve()
EXE = REPLAY / "target/debug/obelisk-lang"


def check(a, b):
    if a != b:
        raise RuntimeError((str(a)[:200], str(b)[:200]))


def run(*args, cwd=ROOT):
    return sp.check_output(args, cwd=cwd)


def verify(work):
    os.environ["PYTHONDONTWRITEBYTECODE"] = "1"
    os.environ.setdefault("CARGO_TARGET_DIR", str(work / "target"))
    for tool in ["rustc", "cargo", "lean", sys.executable]:
        print(run(tool, "--version").decode().strip(),flush=True)
    sp.run(["cargo","test","--locked","--release","--","--test-threads=1","--nocapture"],
           check=True,cwd=ROOT)
    def example(name):
        return run("cargo", "run", "--locked", "--release", "--example", name)
    check(example("native"), (RUST / "rows.json").read_bytes())
    check(example("limit"), (RUST / "limit.csv").read_bytes())
    fresh = list(csv.DictReader(example("scaling").decode().splitlines()))
    saved = list(csv.DictReader((RUST/"scaling.csv").read_text().splitlines()))
    check(len(fresh), 6)
    for a,b in zip(fresh,saved,strict=True):
        check(a.keys(),b.keys())
        for k in b:
            if k.endswith("_ns"):
                check(int(a[k]) > 0 and int(b[k]) > 0, True)
            else:
                check(a[k], b[k])
    print("Rust answers, stored states, sizes and integer bits reproduced. Timings remeasured.",flush=True)
    for script, receipt in [("graph/check.py","graph.txt"),("graph/integer.py","integer.txt")]:
        log=run(sys.executable,"-B",script)
        check(log,(RUST / receipt).read_bytes())
        print(log.decode().strip(),flush=True)

    os.environ["LEAN_PATH"] = str(work)
    lean = ["lean","-DwarningAsError=true"]
    run(*lean,"-o",work/"Joint.olean","Joint.lean",cwd=ROOT.parent/"blueprint-dec21/lean")
    for name in ["Memory","Integer"]:
        text=run(*lean,name+".lean",cwd=ROOT/"lean")
        check(text,(ROOT/f"lean/{name}.axioms.txt").read_bytes())
        check(b"sorryAx" in text,False)
        print(name, len(text.splitlines()), "Lean axiom reports reproduced",flush=True)

    native=ROOT/"native/Memory.obl"
    result=run(sys.executable,"-B",ROOT/"native/memory.py",EXE)
    check(result,(RUST/"memory-native.txt").read_bytes())
    print(result.decode().strip(),flush=True)
    payload=json.loads(run(EXE,"run",native))["payload"]
    check(payload["result"]["all_satisfied"],True)
    check(len(payload["result"]["judgments"]),12)
    cert=RUST/"cert"
    os.environ["LEAN_PATH"]=str(REPLAY/"olean")
    raw=work/"Memory.raw.lean"
    diag=sp.run([EXE,"certify",native,raw],capture_output=True,cwd=work)
    check(diag.returncode,2)
    if b"unknown module prefix 'StandardComplexity'" not in diag.stderr:
        raise RuntimeError(diag.stderr)
    data=raw.read_bytes()
    check(data,(cert/raw.name).read_bytes())
    check(data.count(b"import StandardComplexity\n"),1)
    check(data.count(b"theorem j_"),12)
    checked=cert/"Memory.lean"
    check(data.replace(b"import StandardComplexity\n",b""),checked.read_bytes())
    out=run(*lean,"-DmaxRecDepth=100000","-DmaxHeartbeats=4000000",checked,cwd=work)
    check(out,(cert/"Memory.log").read_bytes())
    check(b"sorryAx" in out,False)
    print("Raw import failure reproduced, adjusted certificate verified",flush=True)

    vis=work/"visual"
    vis.mkdir()
    (work/"evidence").mkdir()
    for f in ["build.py","page.html.in","check.py"]:
        shutil.copy(ROOT/"visual"/f,vis/f)
    for f in ["rows.json","scaling.csv","limit.csv"]:
        shutil.copy(RUST/f,work/"evidence"/f)
    run(sys.executable,"-B",vis/"build.py")
    figures=list((ROOT/"visual").glob("*.svg"))
    check(len(figures),6)
    for f in figures:
        ET.parse(f)
    for f in [*figures,ROOT/"visual/index.html"]:
        check(f.read_bytes(), (vis/f.name).read_bytes())
    print("All six SVGs and self-contained HTML reproduced",flush=True)
    if "--browser" in sys.argv:
        log=run(sys.executable,"-B",vis/"check.py")
        check(log,(RUST/"visual.txt").read_bytes())
        print(log.decode().strip(),flush=True)
    print("PASS",flush=True)


if __name__=="__main__":
    with tempfile.TemporaryDirectory() as tmp:
        verify(Path(tmp))
