"""Replay native circuits, then independently verify outputs and declared cuts."""
import hashlib
from itertools import product
import json
import os
from pathlib import Path
import re
from subprocess import run
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
CERT = HERE / "cert"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def replay(engine, work, name, count, refutes, axiom_count):
    evaluator = engine / "target/debug/obelisk-lang"
    source = HERE / (name + ".obl")
    raw = name + ".raw.lean"
    env = dict(os.environ, LEAN_PATH=str(engine/"olean"))
    actual = run([evaluator, "run", source], capture_output=True, check=True).stdout
    assert actual == (HERE/(name + ".json")).read_bytes()
    packet = json.loads(actual)
    p = packet["payload"]
    assert packet["sha256"] == sha(json.dumps(p, sort_keys=True, separators=(",", ":")).encode())
    assert p["input"] == {"model": name, "source_sha256": sha(source.read_bytes())}
    r = p["result"]
    assert r["all_satisfied"] and len(r["judgments"]) == count
    assert sum(j["mode"]=="refute" for j in r["judgments"]) == refutes
    assert all(j["satisfied"] for j in r["judgments"])
    diag = run([evaluator, "certify", source, raw], env=env, cwd=work, capture_output=True)
    assert diag.returncode == 2 and b"unknown module prefix 'StandardComplexity'" in diag.stderr
    assert diag.stderr.splitlines()[:2] == (CERT / (name + ".stderr")).read_bytes().splitlines()[:2]
    payload = (work/raw).read_bytes()
    assert payload == (CERT/raw).read_bytes() and payload.count(b"theorem j_") == count
    assert payload.count(b"import StandardComplexity\n") == 1
    adjusted = CERT/(name + ".lean")
    assert adjusted.read_bytes() == payload.replace(b"import StandardComplexity\n", b"")
    log = run(["lean", "-DwarningAsError=true", "-DmaxRecDepth=100000",
               "-DmaxHeartbeats=4000000", adjusted], env=env, cwd=work,
              check=True, capture_output=True).stdout
    assert log == (CERT/(name + ".log")).read_bytes() and b"sorryAx" not in log
    assert len(log.splitlines()) == axiom_count
    print(f"{name}  {count} judgments incl. {refutes} refutations, raw missing import reproduced, {axiom_count} adjusted axiom checks")
    return r["values"]


def dependencies(name, stages):
    # These deployment sections are restricted to single-line read bindings.
    src = (HERE/(name+".obl")).read_text()
    for before, after, inputs in stages:
        part = src.split(before,1)[1].split(after,1)[0]
        allowed = set(inputs.split()) | {"other","branch","change","compare"}
        for line in part.splitlines()[1:]:
            decl = line.split("#",1)[0].strip()
            if not decl:
                continue
            assert decl.startswith("read ")
            x, rhs = decl[5:].split(" = ")
            assert set(re.findall(r"[a-zA-Z_]\w*",rhs)) <= allowed, decl
            allowed.add(x)
    print(f"{name}  {len(stages)} deployment sections read only declared boundary and call inputs")


def mutation(engine, work, name, old, new):
    source = (HERE/(name+".obl")).read_text()
    assert source.count(old)==1
    f=work/(name+".obl")
    f.write_text(source.replace(old,new))
    p=run([engine/"target/debug/obelisk-lang", "run", f], capture_output=True)
    assert p.returncode == 2
    r=json.loads(p.stdout)["payload"]["result"]
    assert not r["all_satisfied"]
    assert any(j["head"]=="covers" and not j["satisfied"] for j in r["judgments"])
    assert any(j["head"]=="force" and not j["satisfied"] for j in r["judgments"])
    print(f"{name}  clearing the incoming record defeats {sum(not j['satisfied'] for j in r['judgments'])} native postconditions")


def apply(word,x):
    # Independent check only. No program source or deployed state comes from this.
    for a in word:
        y=((x&5)<<1)|((x&10)>>1)
        if (y&a).bit_count()%2 == 0:
            return 0
        x^=a
    return x


def plane(v):
    history=[]
    for i in range(8):
        values=lambda keys: tuple(v[k][i] for k in keys.split())
        x=3
        w=[]
        u=values("u v w")
        for j,b in enumerate(u):
            y=1+(x-1+(1 if b==0 else -1))%3
            a=x^y
            w.append(a)
            assert apply([a],x)==y
            x=y
            assert values(["firstX firstY","secondX secondY","thirdX thirdY"][j])==(x&1,x>>1)
        assert values("backU backV backW")==u
        assert values("backA backB backC backD backE backF")==tuple(t for a in w for t in [a&1,a>>1])
        assert values("r1 q2 r2")==values("oldR1 oldQ2 oldR2")
        assert values("pure")== (int(len(set(w))==1),)
        graph=tuple(apply(w,x) for x in range(1,4))
        X,Y=values("X Y")
        assert graph==(3*v["survA"][i],3*v["survB"][i],X+2*Y)
        history.append((tuple(w),values("s t r3"),graph))
    assert len({t for _,t,_ in history})==8
    legal={w for w in product(range(1,4),repeat=3) if apply(w,3)}
    assert {w for w,_,_ in history}==legal
    assert len(set(v["r1"]))==2 and len(set(zip(v["q2"],v["r2"])))==4
    sizes=[len({tuple(apply(w[:d],x) for x in range(1,4)) for w in legal}) for d in range(4)]
    assert sizes==[1,2,4,5]
    print("Plane  all eight effective histories from c, boundary codes 1/2/4/8, complete effects 1/2/4/5")


def rankfour(v,p):
    effects=[]
    for i,(u,r) in enumerate(product(range(2),repeat=2)):
        w=(1+2*u,2,5+2*r,8)
        image=[apply(w,x) for x in range(1,16)]
        name="AB"[u]+"AB"[r]
        # Basis comparisons a,b,d,e read coordinates 1,0,3,2 in that order.
        packed=[sum(p[a+name][i]<<j for j,a in enumerate("baed")) for i in range(15)]
        assert image==packed
        assert [(x+1,y) for x,y in enumerate(image) if y]==([(10,4)] if u==r else [(2,14)])
        assert (v["g"][i],v["h"][i])==(u^r,r)
        assert (v["recover1"][i],v["recoverThird"][i])==(u,r)
        effects.append(tuple(image))
    assert len(set(effects))==2 and len(set(zip(v["g"],v["h"])))==4
    print("RankFour  60 start-word pairs, complete effects 2, packed codes 4")


def main():
    if not __debug__:
        raise SystemExit("assertions required")
    engine=Path(sys.argv[1]).resolve()
    with TemporaryDirectory() as scratch:
        tmp=Path(scratch)
        pv=replay(engine,tmp,"Plane",34,4,36)
        rv=replay(engine,tmp,"RankFour",10,3,15)
        pp=replay(engine,tmp,"Products",9,1,13)
        dependencies("Plane",[
            ("# Start is prescribed.","# Second call","u one"),
            ("# Second call","# Third call","r1 v one"),
            ("# Third call","# Inverse","r2 q2 w one"),
            ("# Inverse","# Postconditions","s t r3 one")])
        dependencies("RankFour",[
            ("# Fixed b.","# Third call","r1 one"),
            ("# Third call","# Fixed e.","r2 side a one"),
            ("# Fixed e.","# Decode backwards","r3 mismatch one"),
            ("# Decode backwards","# Two representatives","g h one")])
        plane(pv)
        rankfour(rv,pp)
        mutation(engine,tmp,"Plane","read r3 = other(r2,other(E,F))","read r3 = other(one,one)")
        mutation(engine,tmp,"RankFour","read r3 = other(r2,mismatch)","read r3 = other(one,one)")
        print("PASS")


if __name__=="__main__":
    main()
