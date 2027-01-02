"""Run the actual session wrapper in a private temporary directory, then test
the five-turn graph/profile distinction. Python 3.10+. No network is required
if the pinned source is passed as a second argument. No session data is used.
"""
import hashlib, json, os, re, subprocess, sys, tempfile
from pathlib import Path
assert __debug__
root = Path(__file__).resolve().parent
binary = (Path(sys.argv[1]) if len(sys.argv)>1 else
          Path(os.environ["WORKDIR"])/"verified/target/debug/obelisk-lang").resolve()
source = "bc00ef2adb48d228e5a8ef9c153ffd9eeef6ac7d:obl-20261223/running/sessions/me.py"
# Audited static source, no imported agent files. Use the pinned bytes only.
wrapper = (Path(sys.argv[2]).read_bytes() if len(sys.argv)>2 else
           subprocess.check_output(["git", "show", source]))
assert hashlib.sha256(wrapper).hexdigest() == "47bd21248d6d2e140f38f0952582ed0a125af015168bbc1086be1b5bae72c8db"
with tempfile.TemporaryDirectory(dir=os.environ["WORKDIR"]) as tmp:
    tmp = Path(tmp)
    for name in ("sender", "receiver", "port", "control", "repeat"):
        (tmp/name).mkdir()
    (tmp/"me.py").write_bytes(wrapper)
    def call(who, *args, code=0):
        p = subprocess.run([sys.executable, "-I", *args], cwd=tmp, capture_output=True, text=True,
                timeout=20, env={"ME": str(tmp/who), "PORT":str(tmp/"port"), "OBL":str(binary)})
        assert p.returncode == code, (p.returncode, p.stderr)
        return (p.stdout+p.stderr).strip()
    for who, seen in [("sender",[("p000",1)]), ("receiver",[]), ("control",[]),("repeat",[])]:
        call(who, "-c", 'import runpy,pathlib,os;ns=runpy.run_path("me.py");'
             f'(pathlib.Path(os.environ["ME"])/"memory.obl").write_text(ns["birth"]({seen!r}))')
    def read(*args, code=0):
        return call("receiver","me.py",*args,code=code)
    assert read("force","p000")=="free"
    assert call("sender","me.py","tell","p000")=="put, number 1"
    for n in (1,2):
        assert read("take","1")=="taken"
        assert read("force","p000")=="1"
        assert read("size")=="your state holds 1.00 bits"
        assert read("holds").count("taken from a port: p000 is 1")==n
        assert (tmp/"receiver"/"taken").read_text().splitlines()==["1"]*n
        assert len(list((tmp/"port").glob("*.put")))==1
        print(f"Port posts 1, take entries {n}, retained copies {n}, answer forced, information 1 bit")
        if n==1:
            assert read("ask","p000",code=1)=="not asked: it is not a question for you. Your state forces it: 1"
            print("Repeat question refused. A repeated take is a separate operation.")
    # Even at fixed public postings and identical final private .obl bytes,
    # the externally retained take numbers separate histories 1,1 and 1,2.
    assert call("sender","me.py","tell","p000")=="put, number 2"
    for n in [1,2]:
        assert call("control","me.py","take",str(n))=="taken"
        assert call("repeat","me.py","take","1")=="taken"
    assert (tmp/"repeat"/"memory.obl").read_bytes()==(tmp/"control"/"memory.obl").read_bytes()
    assert (tmp/"repeat"/"taken").read_text().splitlines()==["1","1"]
    assert (tmp/"control"/"taken").read_text().splitlines()==["1","2"]
    print("At the shared final port, histories 1,1 and 1,2 have byte-identical memory.obl and distinct taken files.")
    def native(text, code, fails):
        p = tmp/"Once.obl"
        p.write_text(text)
        a,b = [subprocess.run([binary,"run",p],capture_output=True,timeout=20) for _ in range(2)]
        assert a.returncode==b.returncode==code and a.stdout==b.stdout
        receipt = json.loads(a.stdout)
        assert receipt['payload']['input']['source_sha256']==hashlib.sha256(text.encode()).hexdigest()
        out=receipt['payload']['result']
        assert len(out["judgments"])==8 and [j["index"] for j in out["judgments"] if not j["satisfied"]]==fails
        return out['values']
    text=(root/"Once.obl").read_text()
    vals=native(text,0,[])
    assert vals["before"]==vals["again"]==vals["againstAfter"]!=vals["after"]==vals["againstBefore"]
    assert vals['before']['adjacency']==[22,41,73,134,97,146,148,104]
    assert vals['after']['adjacency']==[22,61,75,134,99,146,148,104]
    assert [vals[k]['coord'] for k in ('g46','x4','fresh','next','old')]==[46,138,138,11,46]
    assert vals["v"]==[0,0,0,1,0]
    print("Fresh graph call yields the first update again. Threading the result restores the original graph.")
    print("Initial, X, X from same input, X from new input, U after X give grades 46,138,138,11,46.")
    reverse=re.sub('^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',text,flags=re.M)
    assert native(reverse,2,list(range(8)))['v']==vals["v"]
    assert native(re.sub('^next = .*$', 'next = fresh', text,flags=re.M),2,[0,1])['v']==[0]*5
    assert [vals[k] for k in ("ah","bh","some","later","bothHit")]==[
        [1,1,0],[0,1,1],[1,1,1],[1,0,1],[1,0,0]]
    print("Either turn hits on every input. Two successive first-turn hits hold on exactly the first input.")
    print("Eight judgments satisfied. All eight polarity reversals fail. Stale input breaks judgments 0 and 1.")
    print("Repeated native invocations yield byte-identical receipts.")
