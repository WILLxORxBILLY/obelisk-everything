"""Rebuild just the new, isolated two-slot design example. Python 3, no packages."""
import collections, hashlib, itertools, json, os, subprocess, tempfile
from pathlib import Path

P = Path(__file__).resolve().parent
lean = Path(os.getenv("LEAN",Path.home()/".elan/toolchains/leanprover--lean4---v4.36.0/bin/lean"))
rustc = Path(os.getenv("RUSTC",P.parent.parent/"obelisk-v8/.local/toolchain/bin/rustc"))
def sha(b):return hashlib.sha256(b).hexdigest()
def run(*args,stdin=None,env=None):
    return subprocess.run(args,check=True,cwd=P,input=stdin,stdout=subprocess.PIPE,env=env).stdout
if not __debug__:raise RuntimeError("Checks require Python assertions")
src = (P/"Encounter.lean").read_bytes()
audit = run(lean,"--stdin",stdin=src+b"\n#print axioms Encounter.anonymous_tie\n#print axioms Encounter.score_private\n").decode()
assert "sorryAx" not in audit and "error:" not in audit
outputs={}
for n in (1,2):
    outputs[f"lean {n}"]=run(lean,"--run","Encounter.lean")
with tempfile.TemporaryDirectory(dir=P) as d:
    for level in (0,3):
        exe=Path(d)/"encounter"
        run(rustc,"-Dwarnings","--edition=2021","--crate-name","encounter","-C",f"opt-level={level}",
            "Encounter.rs","-o",exe,env=dict(os.environ,TMPDIR=d))
        for n in (1,2):
            outputs[f"rust {level} run {n}"]=run(exe)
stream=outputs["lean 1"]
assert all(buf==stream for buf in outputs.values())
rows={}
assert stream.endswith(b"\n") and b"\r" not in stream
keys=list(itertools.product(range(1,16),range(9),range(9),range(5)))
lines=stream.decode("ascii").splitlines()
assert len(keys)==len(lines)
for key,line in zip(keys,lines):
    label,*digits=line.split(" ")
    assert label=="Meet1" and all(str(int(s))==s for s in digits)
    s,a,b,m,x,y,k,verdict,t,price=map(int,digits)
    assert (s,a,b,m)==key and s&t==t and t>0
    assert (verdict==4 or s==t) and verdict in range(5)
    rows[key]=(x,y,k,verdict,t,price)

# Independent properties of the complete transition relation.
def flip(i):return [0,2,1][i]
for (s,a,b,m),(x,y,k,v,t,p) in rows.items():
    assert rows[s,b,a,[0,2,1,4,3][m]]==(y,x,flip(k),v,t,p)
    for aa,bb in [(a-4 if a>4 else a+4 if a else 0,b),(a,b-4 if b>4 else b+4 if b else 0)]:
        assert rows[s,aa,bb,m][:3]==(x,y,k)
    if not k:
        assert (x==y and (m==0 or x==0)) and (v,p)==(int(x!=0),0)
        continue
    o=(a,b)[k-1]
    if not o:
        assert m==k+2 and (v,p)==(2,0)
        continue
    assert p==((o-1)//2)%2
    worlds=[(0,0),(1,0),(0,1),(1,1)]
    target=sum(1<<i for i,w in enumerate(worlds) if w[(o-1)%2]==int(o>4) and s&(1<<i))
    assert (v,t)==((4,target) if target else (3,s))
report=dict(machine="one local host",lean=run(lean,"--version").decode().strip(),
    rust=run(rustc,"-vV").decode().splitlines(),axioms=audit.splitlines(),
    inputs={name:sha((P/name).read_bytes()) for name in ["Encounter.lean","Encounter.rs","conformance.py"]},
    digest_by_run={name:sha(buf) for name,buf in outputs.items()},bytes=len(stream),cases=len(rows),
    by_status=dict(sorted(collections.Counter(row[3] for row in rows.values()).items())),
    committed_unchanged=sum(row[3]==4 and row[4]==key[0] for key,row in rows.items()),
    selected_examples=[line for line in lines if line.startswith(("Meet1 15 5 2 ","Meet1 5 5 2 ","Meet1 1 5 2 ","Meet1 3 3 2 "))])
(P/"encounters.txt").write_bytes(stream)
(P/"conformance.json").write_text(json.dumps(report,indent=2)+"\n")
print("PASS",len(rows),"distinct inputs, six identical streams",sha(stream),report["by_status"])

