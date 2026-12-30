"""Rebuild all cyclic controller evidence in scratch. See REPLAY.md."""
import csv
import hashlib
from pathlib import Path
import json
import os
import shutil
import subprocess as sp
import sys
import tempfile
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parent
DATA = ROOT / "evidence"
REPLAY = Path(sys.argv[1]).resolve()
EXE = REPLAY / "target/debug/obelisk-lang"

def check(a,b):
    if a != b:
        raise RuntimeError((str(a)[:260],str(b)[:260]))

def run(*args,cwd=ROOT):
    return sp.check_output(args,cwd=cwd)

def verify(work):
    if not __debug__:
        raise RuntimeError("Run without -O")
    os.environ.pop("PYTHONOPTIMIZE",None)
    os.environ["PYTHONDONTWRITEBYTECODE"]="1"
    os.environ.setdefault("CARGO_TARGET_DIR",str(work/"target"))
    for tool in ["rustc","cargo","lean",sys.executable]:
        print(run(tool,"--version").decode().strip(),flush=True)
    with (DATA/"peers.tsv").open() as f:
        pins=list(csv.DictReader(f,delimiter="\t"))
    check(len(pins),7)
    for p in pins:
        src=ROOT.parents[1]/'verification'/'peers'/p['path']
        if src.exists():
            check(hashlib.sha256(src.read_bytes()).hexdigest(),p['sha256'])
    prev=ROOT.parent/"blueprint-realization"
    for name in ["Phase","Cycle","Dispatch","Return","Pack","Unpack","Separate","Couple"]:
        source = prev/"fixtures/Return.obl" if name=="Return" else (prev if name in ["Phase","Cycle","Dispatch"] else ROOT)/"native"/(name+".obl")
        frozen={"Dispatch":prev/"evidence/dispatch.json","Return":prev/"evidence/signed.json"}.get(name,DATA/(name+".json"))
        out=run(EXE,"run",source)
        check(out,frozen.read_bytes())
        check(json.loads(out)['payload']['result']['all_satisfied'],True)
        print(name,"exact native columns reproduced",flush=True)
    check(run(sys.executable,"-B",prev/"native/check.py",EXE,cwd=prev),(prev/"evidence/native.txt").read_bytes())
    for args,receipt in [(["native/check.py",EXE],"native.txt"),(["check.py"],"check.txt")]:
        log=run(sys.executable,"-B",*args)
        check(log,(DATA/receipt).read_bytes())
        print(log.decode().strip(),flush=True)
    sp.run(["cargo","test","--locked","--release","--","--test-threads=1"],cwd=ROOT,check=True)
    def example(name):
        return run('cargo','run','--quiet','--locked','--release','--example',name)
    check(sp.check_output(["cargo","run","--quiet","--release","--locked"],input=(ROOT/"critical.json").read_bytes(),cwd=ROOT),(DATA/"critical.json").read_bytes())
    for ex,path in [('hub','hub.csv'),('controls','controllers.jsonl')]:
        check(example(ex),(DATA/path).read_bytes())
    for name,rows in [('scaling',13)]:
        fresh=list(csv.DictReader(example(name).decode().splitlines()))
        saved=list(csv.DictReader((DATA/(name+".csv")).read_text().splitlines()))
        check(len(fresh),rows)
        for a,b in zip(fresh,saved,strict=True):
            check(a.keys(),b.keys())
            for k in b:
                if k.endswith('_ns'):
                    check(int(a[k])>=0 and int(b[k])>0,True)
                else:
                    check(a[k],b[k])
    print("Rust controller proofs, 19 cases and conditional reuse reproduced. Timings remeasured.",flush=True)
    lean=['lean','-DwarningAsError=true']
    os.environ['LEAN_PATH']=str(work)
    for name in ['Dual','Residues']:
        out=run(*lean,name+'.lean',cwd=ROOT/'lean')
        check(out,(ROOT/'lean'/(name+'.axioms.txt')).read_bytes())
        check(b'sorryAx' in out,False)
        print(name,len(out.splitlines()),'Lean axiom reports reproduced',flush=True)
    os.environ['LEAN_PATH']=str(REPLAY/'olean')
    cert=DATA/'cert'
    count=0
    for native in sorted((ROOT/'native').glob('*.obl')):
        name=native.stem
        raw=work/(name+'.raw.lean')
        diag=sp.run([EXE,'certify',native,raw.name],capture_output=True,cwd=work)
        check(diag.returncode,2)
        error=b"unknown module prefix 'StandardComplexity'"
        check(error in diag.stderr,True)
        check(diag.stderr.splitlines()[:2],(cert/(name+'.stderr')).read_bytes().splitlines()[:2])
        data=raw.read_bytes()
        check(data,(cert/raw.name).read_bytes())
        check(data.count(b'import StandardComplexity\n'),1)
        n=len(json.loads(run(EXE,'run',native))['payload']['result']['judgments'])
        check(data.count(b'theorem j_'),n)
        count+=n
        checked=cert/(name+'.lean')
        check(data.replace(b'import StandardComplexity\n',b''),checked.read_bytes())
        out=run(*lean,'-DmaxRecDepth=100000','-DmaxHeartbeats=4000000',checked,cwd=work)
        check(out,(cert/(name+'.log')).read_bytes())
        check(b'sorryAx' in out,False)
        print(name,n,'raw judgments reproduced, missing import confirmed, adjusted proof checked',flush=True)
    check(count,40)
    vis=work/'visual'
    vis.mkdir()
    for f in ['build.py','page.html.in','check.py']:
        shutil.copy(ROOT/'visual'/f,vis/f)
    for d in ['evidence']:
        (work/d).mkdir()
        for p in (ROOT/d).iterdir():
            if p.suffix in ['.csv','.json']:
                shutil.copy(p,work/d/p.name)
    run(sys.executable,'-B',vis/'build.py')
    figures=list((ROOT/'visual').glob('*.svg'))
    check(sorted(p.name for p in figures),sorted(p.name for p in vis.glob('*.svg')))
    for f in figures:
        ET.parse(f)
    for f in [*figures,ROOT/'visual/index.html']:
        check(f.read_bytes(),(vis/f.name).read_bytes())
    print(len(figures),'SVGs and self-contained HTML reproduced',flush=True)
    if '--browser' in sys.argv:
        out=run(sys.executable,'-B',vis/'check.py')
        check(out,(DATA/'visual.txt').read_bytes())
        print(out.decode().strip(),flush=True)
    print('PASS',flush=True)

if __name__=='__main__':
    with tempfile.TemporaryDirectory() as tmp:
        verify(Path(tmp))
