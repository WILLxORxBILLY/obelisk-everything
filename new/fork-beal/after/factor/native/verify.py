"""Stage elimination, complete models and certificate audit for Report 09.

Replay protocol adapted from after/propose/native at 0846f4d1.
"""
import argparse
from collections import Counter
from itertools import product
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parents[2] / "native"))
import replay
from replay import check, sha

BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
SOURCE = "a63cfe5b6a4981eb4d304c9d8c5cdd21dbc169851c6ffc6333bcfe980b9e40d7"
ALL = tuple(product((0,1),repeat=4))


def word(w):
    return "".join(map(str,w))


def gamma(n):
    check(n>=1, "positive gamma")
    return "0"*(n.bit_length()-1)+format(n,"b")


def disclosed():
    # x, y, z, t, 0, 1 then p, q, and XOR encoded using AND and NOT.
    ops=[(0,1),(6,2),(7,3),(7,),(3,),(9,10),(8,),(11,),(12,13)]
    a,b=5,4
    output=14
    n=1+6+len(ops)
    u=(n-2).bit_length()
    q=(n-1).bit_length()
    circuit="".join(gamma(i+1) for i in (4,a,b,1))
    for args in ops:
        circuit+=str(len(args)-1)+"".join(format(i,"0%db"%u) for i in args)
    circuit+=format(output,"0%db"%u)*2
    clauses=[[(5,0)],[(6,1)],[(output+1,1)]]
    for j,args in enumerate(ops):
        x=args[0]+1
        wire=j+7
        if len(args)==1:
            clauses.extend([[(x,0),(wire,0)],[(x,1),(wire,1)]])
        else:
            y=args[1]+1
            clauses.extend([[(wire,0),(x,1)],[(wire,0),(y,1)],[(x,0),(y,0),(wire,1)]])
    clauses.extend([[(0,0),(output+1,1)],[(0,1),(output+1,0)]])
    cnf=gamma(n)+gamma(1)+gamma(len(clauses)+1)
    for c in clauses:
        cnf+=gamma(len(c)+1)+"".join(format(i,"0%db"%q)+str(v) for i,v in c)
    models={}
    for row in product((0,1),repeat=n):
        if all(any(row[i]==v for i,v in c) for c in clauses):
            x,y,z,t=row[1:5]
            key=word((x,y,z,t))
            check(row[0]==1 and key not in models and (x*y*z^t)==1,"exclusive gate model")
            bank=[x,y,z,t,0,1]
            for ins in ops:
                bank.append(1-bank[ins[0]] if len(ins)==1 else bank[ins[0]]*bank[ins[1]])
            check(tuple(bank)==row[1:],"wire reconstruction")
            models[key]=word(row)
    check(len(models)==8 and len(clauses)==3*a+2*b+5,"gate count")
    print(a,"AND",b,"NOT",len(circuit),"circuit bits",n,"variables",len(clauses),"clauses",len(cnf),"CNF bits")
    return dict(ands=a,nots=b,gates=ops,outputs=[output,output],circuit=circuit,
                variables=n,clauses=clauses,cnf=cnf,models=models)


def controls(v):
    source=disclosed()
    rows=[]
    cuts={word(i):[] for i in product((0,1),repeat=2)}
    overlap=[[0,0],[0,0]]
    for i,(x,y,z,t) in enumerate(ALL):
        p=x*y
        q=p*z
        enabled=q^t
        r=y*z
        u=p*p
        w=1-q
        seed=word((x,y,z,t))
        rep=word((p,p,q,w))
        record=word((p,q))
        want=dict(one=1,x=x,y=y,z=z,t=t,p=p,q=q,enabled=enabled,answer=enabled,
                  lost=(1-p)*q,low=(1-p)*enabled,middle=p*(1-q)*enabled,high=q*enabled,
                  u=u,v=u*q,w=w,valid=u*q^w,diffP=u^p,diffQ=u*q^q,diffT=w^t,
                  r=r,right=z*(1-r),collision=p*z*(1-r),both=p*r,neither=(1-p)*(1-r))
        check({k:a[i] for k,a in v.items()}==want,"native columns")
        check((seed in source['models'])==bool(enabled),"exact promise")
        check(rep in source['models'] and source['models'][rep][7:9]==record,"back substitution")
        rows.append(dict(seed=seed,enabled=enabled,p=p,q=q,r=r,lift=rep))
        if enabled:
            cuts[record].append(seed)
            overlap[p][r]+=1
    check([len(cuts[k]) for k in cuts]==[6,0,1,1],"record cells")
    check(overlap==[[5,1],[1,1]],"shared-port weights")
    print("Enabled (p,q) cells",cuts)
    lifts={}
    for p0,q0 in product((0,1),repeat=2):
        key=word((p0,q0))
        witness=word((p0,p0,q0,1-q0))
        lifts[key]=witness if q0<=p0 else None
        check((witness in cuts[key])==(lifts[key] is not None),"incompatible port")
    left=[[sum(x*y==p for x in (0,1)) for y in (0,1)] for p in (0,1)]
    right=[[sum(y*z==r for z in (0,1)) for r in (0,1)] for y in (0,1)]
    check(overlap==[[sum(left[p][y]*right[y][r] for y in (0,1))
          for r in (0,1)] for p in (0,1)],"join")
    independent=[[sum(left[p])*sum(right[y][r] for y in (0,1))
                  for r in (0,1)] for p in (0,1)]
    check(independent==[[9,3],[3,1]],"independent pair control")
    print("Pair count matrices",left,right,"shared",overlap,"copied",independent)
    return dict(source=source,rows=rows,cuts=cuts,lifts=lifts,left=left,right=right,
                shared=overlap,independent=independent)


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes()) == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    path = HERE / "Stages.obl"
    check(sha(path.read_bytes()) == SOURCE, "source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args, d)
        values = test.native("Stages")
        test.evidence("fixtures.json", (json.dumps(controls(values), indent=2)+"\n").encode())
        export = Path(d) / "Stages.lean"
        payload = json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload == baseline and payload["result"]["all_satisfied"],"payload")
        raw=export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence("Stages.raw.lean",raw)
        judgments=payload["result"]["judgments"]
        counts=Counter((j["mode"],j["head"]) for j in judgments)
        check(counts=={("prove","force"):29,("prove","build"):6,("refute","build"):4,
                       ("prove","covers"):4,("refute","covers"):6},counts)
        n=len(judgments)
        check(proof["theorems_checked"] == n and proof["certificate_sha256"] == sha(raw), "certificate")
        check(proof["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines(), "reports")
        check([j["evidence"]["gates_used"] for j in judgments
               if j["head"]=="build" and j["mode"]=="prove"]==[1,1,0,2,0,1],"budget")
        print("Unedited certify exit 0 with StandardReplay.", n, "theorems. SHA256", sha(raw))
        print("10 build judgments, 10 coverage judgments, 29 force checks.")
        test.lean("Sections", (HERE/"Sections.lean").read_bytes(), "Sections")
        print("PASS")


if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
