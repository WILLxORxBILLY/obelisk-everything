"""Report 11. Repeated rare errors and syntax-sensitive purification. Replay adapted from Report 10."""
import argparse
from collections import Counter
from itertools import product, combinations
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.dont_write_bytecode = True
sys.path.insert(0, str(HERE.parents[2] / "native"))
sys.path.insert(0, str(HERE.parents[1] / "replace"))
import replay
from replay import check, sha
from examples import Bank
from syntax import parse, bits, gamma

BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PINS = dict(Window="3276191d7a75c2747ee9093aae9c5a35b12b80fb868c38ef82d0dffaf787045c")
ALL = tuple(product((0,1),repeat=4))
def word(row):return "".join(map(str,row))
def adaptive(a,b):
    """Degree-one instance. Exhaust 31 affine forms for this four-bit audit only."""
    forms=[[s for s in range(1,32)] for _ in range(2)]
    def ev(s,x):
        return (s & (x|16)).bit_count()%2
    probes=[]
    while all(forms):
        # Search only the radius-two Hamming ball.
        i=next(x for x in range(16) if x.bit_count()<=2 and
               all(any(ev(s,x) for s in group) for group in forms))
        bit=int(i not in (a,b))
        pre=len(forms[bit])
        forms[bit]=[s for s in forms[bit] if not ev(s,i)]
        check(pre+1==2*(len(forms[bit])+1),"rank increment")
        probes.append(word(ALL[i]))
    check(not forms[1] and forms[0] and len(probes)<=7,"adaptive affine recovery")
    return probes

def evaluate(a,b,c,d):
    return 1-a*b*c

def rotate(a,b,c,d):
    return 1-a*b*d

def disclosed(kind):
    bank=Bank(4)
    g=bank.gate
    ab=g(0,1)
    abc=g(ab,2)
    f=g(abc)
    en,payload=5,f
    if kind=="clean":
        en=f
    if kind=="leaky":
        en=bank.either(f,g(abc,3))
    if kind=="fixed":
        nextC=g(g(ab,g(2)))
        nextB=g(g(g(0,g(1)),2))
        payload=bank.xor(f,g(bank.xor(f,nextC),bank.xor(f,nextB)))
    # Reuse the Report 07 encoder and replace its constant payload in both streams.
    data=bank.encode(en,[])
    V=data['V']
    w,q=(V-2).bit_length(),(V-1).bit_length()
    raw=data['raw'][:-w]+bits(payload,w)
    n,ops,outputs=parse(raw,False)
    check((n,ops,outputs)==(4,bank.ops,[en,payload]),"circuit round trip")
    _,cs=parse(data['cnf'],True)
    for clause in cs[-2:]:
        clause[1]=(payload+1,clause[1][1])
    cnf=gamma(V)+gamma(1)+gamma(len(cs)+1)+''.join(gamma(len(row)+1)+''.join(
        bits(i,q)+str(v) for i,v in row) for row in cs)
    check(len(cnf)==data['L'] and parse(cnf,True)==(V,cs),"CNF round trip")
    models={}
    for x in ALL:
        v=[*x,0,1]
        for t in ops:
            v.append(1-v[t[0]] if len(t)==1 else v[t[0]]&v[t[1]])
        expected=1 if kind=="fixed" else evaluate(*x)
        live=expected if kind=="clean" else (expected|x[-1]) if kind=="leaky" else 1
        check((v[en],v[payload])==(live,expected),"gate semantics")
        for b0 in (0,1):
            m=[b0,*v]
            ok=all(any(m[i]==b for i,b in clause) for clause in cs)
            check(ok==bool(live and b0==expected),"both prefixes")
            if ok:models[word(x)]=word(m)
    # No assumptions about gate semantics. Eliminate only branches falsifying a clause.
    bins=[[] for _ in range(V)]
    for c in cs:bins[max(i for i,b in c)].append(c)
    def extend(row):
        if len(row)==V:
            yield word(row)
            return
        for bit in [0,1]:
            a=row+[bit]
            if all(any(a[i]==b for i,b in c) for c in bins[len(row)]):
                yield from extend(a)
    check(sorted(extend([]))==sorted(models.values()),"all and only gate models")
    a,t=data["A"],data["T"]
    print(kind,a,"AND",t,"NOT",len(raw),"circuit bits",V,"variables",len(cs),"clauses",len(cnf),
          "CNF bits",len(models),"models",sum(m[0]=='0' for m in models.values()),"wrong")
    return dict(ands=a,nots=t,gates=ops,outputs=outputs,circuit=raw,
                variables=V,clauses=cs,cnf=cnf,models=models)

def controls(v):
    circuits={k:disclosed(k) for k in ("source","clean","leaky","fixed")}
    rows=[]
    for i,(a,b,c,d) in enumerate(ALL):
        seed=word(ALL[i])
        window=[ALL[i^j] for j in (0,2,4)]
        shifted=[evaluate(*x) for x in window]
        rotated=[rotate(*x) for x in window]
        f,g,h=shifted
        r,s,t=rotated
        corrected=rotate(*ALL[i^1])
        majority=int(sum(shifted)>=2)
        reverse=int(sum(rotated)>=2)
        five=int(sum(evaluate(*ALL[i^j]) for j in range(5))>=3)
        leak=f|d
        want=dict(a=a,b=b,c=c,d=d,one=1,ab=a*b,abc=a*b*c,answer=f,clean=f,leak=leak,
                  falseHit=leak*a*b*c,cleanHit=0,nextC=g,nextB=h,majority=majority,pairAC=f^g,
                  pairAB=f^h,rotated=r,rotC=s,rotB=t,rev=reverse,correctedD=corrected,
                  repaired=int(r+corrected+t>=2))
        check({k:row[i] for k,row in v.items()}==want,"native columns")
        check(majority==five==want["repaired"]==1 and reverse==r,"window")
        rows.append(dict(seed=seed,answer=f,clean=f,leak=leak,window=list(map(word,window)),
                         shifted=shifted,majority=majority,rotated=rotated,reverse=reverse,five=five))
    pairs=[]
    for a,b in combinations(range(16),2):
        bad=[ALL[i] for i in range(16) if sum((i^j) in (a,b) for j in (0,2,4))>=2]
        check(len(bad)==(2 if a^b in (2,4,6) else 0),"line direction")
        check(all(sum((i^j) in (a,b) for j in range(5))<3 for i in range(16)),"five")
        pairs.append(dict(seeds=[word(ALL[a]),word(ALL[b])],direction=word(ALL[a^b]),
                          errors=list(map(word,bad)),adaptive=adaptive(a,b)))
    check(Counter(len(p["errors"]) for p in pairs)=={0:96,2:24},"all directions")
    print("16 rows. 120 two-error lines. Three probes repair 96, fail on 24 at two seeds each. Five repair all.")
    print("Adaptive probes by line count",sorted(Counter(len(p["adaptive"]) for p in pairs).items()))
    return dict(**circuits,rows=rows,pairs=pairs)

def run(args,name):
    binary=args.binary.resolve()
    path=HERE/(name+".obl")
    check(sha(path.read_bytes())==PINS[name],"source pin")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        values=test.native(name)
        export=Path(d)/(name+".lean")
        payload=json.loads(subprocess.check_output([binary,"certify",path,export],cwd=d))["payload"]
        proof=payload["result"].pop("lean_kernel")
        baseline=json.loads(path.with_suffix(".json").read_bytes())["payload"]
        baseline["result"].pop("lean_kernel",None)
        check(payload==baseline and payload["result"]["all_satisfied"],"payload")
        raw=export.read_bytes()
        check(raw==(Path(d)/"Raw.lean").read_bytes(),"raw mismatch")
        test.evidence(name+".raw.lean",raw)
        judgments=payload["result"]["judgments"]
        counts=Counter((j["mode"],j["head"]) for j in judgments)
        check(counts=={("prove","force"):21,("prove","covers"):6,("refute","covers"):7,
                       ("prove","build"):4,("refute","build"):2},counts)
        check([j["evidence"]["gates_used"] for j in judgments if j["mode"]=="prove"
               and j["head"]=="build"]==[1,2,0,0],"budget")
        n=len(judgments)
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        return values

def main(args):
    check(sha(args.binary.resolve().read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    replay.HERE=HERE
    values=run(args,"Window")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        test.evidence("fixtures.json",(json.dumps(controls(values),indent=2)+"\n").encode())
        test.lean("Pure",(HERE/"Pure.lean").read_bytes(),"Pure")
    print("PASS")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
