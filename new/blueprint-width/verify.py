"""Recheck the release, including separate native receipts, without editing inputs.

Run: python3 -B verify.py <December 21 replay directory>
The directory must contain target/debug/obelisk-lang and olean/ForceDictionary.olean.
"""
import json
import os
from pathlib import Path
import subprocess as sp
import sys
import tempfile

here = Path(__file__).resolve().parent
prev = here.parent / "blueprint-dec21"
replay = Path(sys.argv[1]).resolve()
exe = replay / "target/debug/obelisk-lang"
os.environ["PYTHONDONTWRITEBYTECODE"] = "1"

def check(a, b):
    if a != b:
        raise ValueError(f"mismatch {str(a)[:150]} vs {str(b)[:150]}")

def capture(*args, cwd=here):
    return sp.check_output(args, cwd=cwd)

def verify(work):
    os.environ.setdefault("CARGO_TARGET_DIR", str(work / "target"))
    for cmd in ("rustc", "cargo", "lean", sys.executable):
        print(capture(cmd, "--version").decode().strip(),flush=True)
    sp.run(["cargo","test","--locked","--release","--","--nocapture","--test-threads=1"],
           cwd=here,check=True)
    data = capture("cargo","run","--locked","--release","--example","readings")
    check(data, (here/"evidence/readings.json").read_bytes())
    print("Checked all 16 Rust records.",flush=True)
    for file, receipt in [("Population","population"),("Alignment","alignment"),("Checkpoint","checkpoint")]:
        if file=="Checkpoint":
            capture("lean","-DwarningAsError=true","-o",work/"Joint.olean","Joint.lean",cwd=prev/"lean")
        log = capture("lean","-DwarningAsError=true",f"lean/{file}.lean")
        check(log,(here/f"evidence/{receipt}-lean.txt").read_bytes())
        if b"sorryAx" in log: raise ValueError(file)
        print("Checked mathematical proof",file,flush=True)
    check(capture(sys.executable,"native/population.py","--check",exe),
          (here/"evidence/native.txt").read_bytes())
    check(capture(sys.executable,"native/recovery.py"),(here/"native/Recovery.obl").read_bytes())
    print("Checked generated source and explicit labelled oracle.",flush=True)
    os.environ["LEAN_PATH"]=str(replay/"olean")
    for name, n in [("Population",24),("Recovery",12)]:
        f=here/f"native/{name}.obl"
        result=json.loads(capture(exe,"run",f))["payload"]["result"]
        check(len(result["judgments"]),n)
        check(result["all_satisfied"],True)
        path=work/(name+".raw.lean")
        p=sp.run([exe,"certify",f,path],cwd=work,capture_output=True)
        check(p.returncode,2)
        if b"unknown module prefix 'StandardComplexity'" not in p.stderr:
            raise RuntimeError(p.stderr)
        cert=here/"evidence/cert"
        raw=path.read_bytes()
        check(raw,(cert/path.name).read_bytes())
        check(raw.count(b"StandardComplexity"),1)
        checked=cert/(name+".lean")
        check(raw.replace(b"import StandardComplexity\n",b""),checked.read_bytes())
        check(raw.count(b"theorem j_"),n)
        output=capture("lean","-DwarningAsError=true","-DmaxRecDepth=100000",
                       "-DmaxHeartbeats=4000000",checked,cwd=work)
        check(output,(cert/(name+".log")).read_bytes())
        if b"sorryAx" in output:raise ValueError(name)
        print("Checked",name,n,"native judgments and adjusted certificate",flush=True)
    print("PASS")

with tempfile.TemporaryDirectory() as d:
    os.environ["LEAN_PATH"]=d
    verify(Path(d))
