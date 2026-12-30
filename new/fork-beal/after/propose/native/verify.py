"""Finite anchor and certificate audit for Report 08.

Replay protocol adapted from after/replace/native at c6695e0bc.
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
SOURCE = "ffbf6e55aaf9cd862dd978e8f6d32a9d326c6973674a3d47285a8acb47595fcc"
ALL = tuple(product((0,1),repeat=3))


def word(w):
    return "".join(map(str,w))


def gamma(n):
    check(n>=1, "positive gamma")
    return "0"*(n.bit_length()-1)+format(n,"b")


def disclosed():
    # Two seed bits, then constant wires 0,1. Enable and answer both equal XNOR.
    ops=[(0,1),(0,),(1,),(5,6),(4,),(7,),(8,9),(10,)]
    u=(4+len(ops)-1).bit_length()
    a,b=3,5
    p=11
    n=1+4+len(ops)
    q=(n-1).bit_length()
    circuit="".join(gamma(i+1) for i in (2,a,b,1))
    for args in ops:
        circuit+=str(len(args)-1)+"".join(format(i,"0%db"%u) for i in args)
    circuit+=format(p,"0%db"%u)*2
    clauses=[[(3,0)],[(4,1)],[(p+1,1)]]
    for j,args in enumerate(ops):
        x=args[0]+1
        t=j+5
        if len(args)==1:
            clauses.extend([[(x,0),(t,0)],[(x,1),(t,1)]])
        else:
            y=args[1]+1
            clauses.extend([[(t,0),(x,1)],[(t,0),(y,1)],[(x,0),(y,0),(t,1)]])
    clauses.extend([[(0,0),(p+1,1)],[(0,1),(p+1,0)]])
    cnf=gamma(n)+gamma(1)+gamma(len(clauses)+1)
    for c in clauses:
        cnf+=gamma(len(c)+1)+"".join(format(i,"0%db"%q)+str(v) for i,v in c)
    def check_model(row):
        return all(any(row[i]==v for i,v in c) for c in clauses)
    models={}
    for row in product((0,1),repeat=n):
        if check_model(row):
            t=word(row[1:3])
            check(row[0]==1 and t not in models,"wrong or ambiguous model")
            models[t]=word(row)
    check(list(models)==["00","11"] and len(clauses)==3*a+2*b+5,"source")
    print(a,"AND",b,"NOT",len(circuit),"circuit bits",n,"variables",len(clauses),"clauses",len(cnf),"CNF bits")
    return dict(ands=a,nots=b,gates=ops,outputs=[p,p],circuit=circuit,
                variables=n,clauses=clauses,cnf=cnf,models=models)


def feature(t,degree):
    a,b,c = t
    return int(word((1,a,b,c)+((a&b,a&c,b&c) if degree==2 else ())),2)


def in_span(subset,point,degree):
    generated={0}
    for t in subset:
        generated |= {s^feature(t,degree) for s in generated}
    return feature(point,degree) in generated


def controls(v):
    source=disclosed()
    rows=[]
    for i,(a,b,c) in enumerate(ALL):
        ok=int(a==b)
        live=int(a+b+c>=2)
        delta=(1-b)&(1-c)
        want=dict(one=1,a=a,b=b,c=c,na=1-a,nb=1-b,nc=1-c,enabled=ok,answer=ok,
                  tested=1-live,live=live,conflict=0,first=a,second=a,valid=1,
                  heavy=live&a,light=live&(1-a),span=a,anchor=a&(1-live),
                  outside=(1-a)&(1-live),recovered=a,delta=delta,
                  altered=a^delta,altValid=1-delta)
        check({k:w[i] for k,w in v.items()}==want,"native columns")
        raw=word((a,a))
        altered=word((a^delta,a))
        check((word((a,b)) in source['models'])==bool(ok),"source check")
        check(raw in source['models'] and (not live or raw==altered),"raw check")
        rows.append(dict(tape=word((a,b,c)),tested=1-live,live=live,word=raw if live else None,
                         raw=raw,span=a,anchor=want['anchor'],altered=altered))
    heavy=[t for t,r in zip(ALL,rows) if r['word']=='11']
    live=[t for t,r in zip(ALL,rows) if r['live']]
    for t,r in zip(ALL,rows):
        check(in_span(heavy,t,1)==bool(r['span']),"affine span")
        check(in_span(live,t,2)==bool(r['live']),"quadratic span")
    forms=[]
    for coeff in range(16):
        w=[(feature(t,1)&coeff).bit_count()%2 for t in ALL]
        tests=[h for h,r in zip(w,rows) if r['tested']]
        check(set(w)==set(tests),"test misses a scalar affine value")
        forms.append(dict(coeff=format(coeff,'04b'),raw=word(w),tests=word(tests)))
    print("16 scalar affine forms all hit. Zero live tests. 100 in affine span, outside quadratic span.")
    counts=Counter({0:1})
    triples=[]
    for T in range(1,21):
        updated=Counter()
        for mask,n in counts.items():
            for t in ALL:
                updated[mask|(1<<heavy.index(t) if t in heavy else 0)]+=n
        counts=updated
        num=8**T-3*7**T+3*6**T-5**T
        check(sum(counts.values())==8**T and counts[7]==num,"inclusion exclusion")
        for mask in counts:
            subset=[h for j,h in enumerate(heavy) if mask>>j&1]
            for light in [[],[(0,1,1)]]:
                check(in_span(subset+light,(1,0,0),1)==(mask==7),"anchor iff all three seen")
        triples.append(dict(T=T,count=str(num),den=str(8**T)))
    print("First legal half-density at T =",next(t["T"] for t in triples if 2*int(t["count"])>=int(t["den"])))
    return dict(source=source,rows=rows,triples=triples,forms=forms)


def main(args):
    binary = args.binary.resolve()
    check(sha(binary.read_bytes()) == BIN, "CLI pin")
    print("obelisk-lang", BIN)
    path = HERE / "Anchor.obl"
    check(sha(path.read_bytes()) == SOURCE, "source pin")
    replay.HERE = HERE
    with TemporaryDirectory() as d:
        test = replay.Replay(args, d)
        values = test.native("Anchor")
        test.evidence("fixtures.json", (json.dumps(controls(values), indent=2)+"\n").encode())
        export = Path(d) / "Anchor.lean"
        payload = json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof = payload["result"].pop("lean_kernel")
        baseline = json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload == baseline and payload["result"]["all_satisfied"],"payload")
        raw=export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence("Anchor.raw.lean",raw)
        judgments=payload["result"]["judgments"]
        counts=Counter((j["mode"],j["head"]) for j in judgments)
        check(counts=={("prove","force"):29,("prove","build"):7,("refute","build"):3,
                       ("prove","covers"):3,("refute","covers"):6},counts)
        n=len(judgments)
        check(proof["theorems_checked"] == n and proof["certificate_sha256"] == sha(raw), "certificate")
        check(proof["axiom_output"] == path.with_suffix(".lean.log").read_text().splitlines(), "reports")
        check([j["evidence"]["gates_used"] for j in judgments
               if j["head"]=="build" and j["mode"]=="prove"]==[0,1,0,0,1,0,1],"budget")
        print("Unedited certify exit 0 with StandardReplay.", n, "theorems. SHA256", sha(raw))
        print("10 build judgments, 9 coverage judgments, 29 force checks.")
        test.lean("Interpolate", (HERE/"Interpolate.lean").read_bytes(), "Interpolate")
        print("PASS")


if __name__ == "__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
