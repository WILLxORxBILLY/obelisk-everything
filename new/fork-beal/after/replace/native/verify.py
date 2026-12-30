"""Finite movement and certificate audit for Report 07.

Replay protocol adapted from after/glue/native at b92c5b029.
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
SOURCE = "1f3b2805f0325fb652c9fb410b85eec060e6487f522797124c7b5e339e99f6ca"
ALL = tuple(product((0,1),repeat=3))


def word(w):
    return "".join(map(str,w))


def gamma(n):
    check(n>=1, "positive gamma")
    return "0"*(n.bit_length()-1)+format(n,"b")


def disclosed(odd):
    """Report 05 serializations. The seed variables always include c."""
    ops=[]
    def gate(*args):
        check(all(0<=i<5+len(ops) for i in args), "forward reference")
        ops.append(args)
        return 4+len(ops)
    def xor(x,y):
        return gate(gate(gate(x,y)),gate(gate(gate(x),gate(y))))
    e=xor(0,1)
    if odd:
        e=xor(e,2)
    a=sum(len(args)==2 for args in ops)
    b=len(ops)-a
    n=6+a+b
    u=(n-2).bit_length()
    q=(n-1).bit_length()
    circuit="".join(gamma(i+1) for i in (3,a,b,1))
    for args in ops:
        circuit+=str(len(args)-1)+"".join(format(i,"0%db"%u) for i in args)
    circuit+=format(e,"0%db"%u)*2
    clauses=[[(4,0)],[(5,1)],[(e+1,1)]]
    for j,args in enumerate(ops):
        x=args[0]+1
        t=j+6
        if len(args)==1:
            clauses.extend([[(x,0),(t,0)],[(x,1),(t,1)]])
        else:
            y=args[1]+1
            clauses.extend([[(t,0),(x,1)],[(t,0),(y,1)],[(x,0),(y,0),(t,1)]])
    clauses.extend([[(0,0),(e+1,1)],[(0,1),(e+1,0)]])
    cnf=gamma(n)+gamma(1)+gamma(len(clauses)+1)
    for c in clauses:
        cnf+=gamma(len(c)+1)+"".join(format(i,"0%db"%q)+str(v) for i,v in c)
    def check_model(row):
        return all(any(row[i]==v for i,v in c) for c in clauses)
    models={}
    for seed in ALL:
        w=list(seed)+[0,1]
        for args in ops:
            w.append(1-w[args[0]] if len(args)==1 else w[args[0]]&w[args[1]])
        expected=(sum(seed) if odd else sum(seed[:2]))%2
        check(w[e]==expected,"enable")
        for prefix in [0,1]:
            row=[prefix,*w]
            check(check_model(row)==bool(prefix and expected),"model")
            if check_model(row):
                models[word(seed)]=word(row)
                for i in [0,*range(4,n)]:
                    row[i]^=1
                    check(not check_model(row),"mutated model passed")
                    row[i]^=1
    check(len(models)==4 and len(clauses)==3*a+2*b+5,"size")
    print("odd" if odd else "slack",a,"AND",b,"NOT",len(circuit),"circuit bits",
          n,"variables",len(clauses),"clauses",len(cnf),"CNF bits")
    return dict(ands=a,nots=b,gates=ops,outputs=[e,e],circuit=circuit,
                variables=n,clauses=clauses,cnf=cnf,models=models)


def dist(x,y):
    return sum(a!=b for a,b in zip(x,y,strict=True))


def controls(v):
    sources=[disclosed(odd) for odd in [False,True]]
    rows=[]
    for i,(a,b,c) in enumerate(ALL):
        ok=a^b
        odd=ok^c
        t=a&c
        mid=c^a
        stuck=ok&(1-c)
        want=dict(one=1,a=a,b=b,c=c,zero=0,na=1-a,nb=1-b,nc=1-c,
                  ok=ok,resultBit=ok,flipA=1-ok,flipB=1-ok,flipC=ok,pairSwap=ok,
                  failed=0,stuck=stuck,minLeft=stuck&(1-a),minRight=stuck&a,
                  fixA=0,fixB=ok,fixC=0,checked=ok,direct=1,
                  tail=t,altB=1-t,altOK=1,rare=ok&t,odd=odd,
                  oddA=1-odd,oddB=1-odd,oddC=1-odd,
                  midC=mid,midOK=odd,endB=0,endC=odd,endOK=odd)
        check({k:w[i] for k,w in v.items()}==want,"native columns")
        seed=word((a,b,c))
        slack_path=[seed,word((a,b,0)),word((0,ok,0))] if ok else None
        odd_path=[seed,word((0,b,mid)),word((0,0,odd))] if odd else None
        alt=word((t,1-t,0)) if ok else None
        for src,path in zip(sources,[slack_path,odd_path],strict=True):
            check(bool(path)==(seed in src["models"]),"legality")
            if path:
                check(all(w in src["models"] for w in path),"visited disabled")
                check(all(dist(x,y)<=2 for x,y in zip(path,path[1:])),"path cost")
        if alt:
            check(alt in sources[0]["models"],"alternative")
        rows.append(dict(seed=seed,slack=slack_path,odd=odd_path,alternative=alt))
    for src,name in zip(sources,["slack","odd"],strict=True):
        ws=sorted(src["models"])
        arcs=[(x,y) for x,y in product(ws,repeat=2) if dist(x,y)==1]
        minima=[x for x in ws if not any(a==x and b<x for a,b in arcs)]
        check(minima==(["010","100"] if name=="slack" else ws),"minima")
        paths=[r[name] for r in rows if r[name]]
        if name=="slack":
            check({p[1] for p in paths}==set(minima),"greedy")
            check(all(dist(p[0],p[1])<=1 for p in paths),"greedy moves")
        check(len({p[-1] for p in paths})==1,"pair canonical")
        src["directed_one_edges"]=arcs
        src["minima"]=minima
        print(name,len(ws),"live seeds",len(arcs),"directed single-flip edges",
              "minima",minima,"pair target",paths[0][-1])
    counts=Counter(r["alternative"] for r in rows)
    check(counts=={None:4,"010":3,"100":1},"two valid answers")
    print("Alternative 010 on 3 tapes, 100 on 1, blank on 4. Result bit constantly 1 on success.")
    return dict(slack=sources[0],odd=sources[1],rows=rows)


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes()) == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    path = HERE / "Replace.obl"
    check(sha(path.read_bytes()) == SOURCE, "source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args, d)
        values = test.native("Replace")
        test.evidence("fixtures.json", (json.dumps(controls(values), indent=2)+"\n").encode())
        export = Path(d) / "Replace.lean"
        payload = json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload == baseline and payload["result"]["all_satisfied"],"payload")
        raw=export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence("Replace.raw.lean",raw)
        judgments=payload["result"]["judgments"]
        counts=Counter((j["mode"],j["head"]) for j in judgments)
        check(counts=={("prove","force"):34,("prove","build"):13,("refute","build"):3,
                       ("prove","covers"):1,("refute","covers"):9},counts)
        n=len(judgments)
        check(proof["theorems_checked"] == n and proof["certificate_sha256"] == sha(raw), "certificate")
        check(proof["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines(), "reports")
        check([j["evidence"]["gates_used"] for j in judgments
               if j["head"]=="build" and j["mode"]=="prove"]==[0,1,0,0,0,0,0,1,0,1,0,0,0],"budget")
        print("Unedited certify exit 0 with StandardReplay.", n, "theorems. SHA256", sha(raw))
        print("16 build judgments, 10 coverage judgments, 34 force checks.")
        test.lean("Move", (HERE/"Move.lean").read_bytes(), "Move")
        print("PASS")


if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
