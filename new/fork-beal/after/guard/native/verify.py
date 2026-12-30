"""Route support and certificate replay, adapted from Report 09 at 77517c73c."""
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
sys.path.insert(0, str(HERE.parents[1] / "replace"))
import replay
from replay import check, sha
from examples import Bank
from syntax import parse

BIN = "b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PINS = dict(Route="515c6326280b6ac4d81b80234248019b7aba3e32a4840ec362f56eb2b40643d1",
            Face="077648cfa0ec474595795879007acee5c11d545cfd23e0a737ac0f0900b8ad06")
ALL = tuple(product((0,1),repeat=5))

def word(row):return "".join(map(str,row))

def disclosed():
    b=Bank(5)
    en=b.xor(b.xor(b.gate(0,2),b.gate(1,3)),4)
    data=b.encode(en,[(w,x*a^y*c^z) for w in ALL for x,y,a,c,z in [w]])
    V,clauses=parse(data['cnf'],True)
    _,gates,outputs=parse(data['raw'],False)
    models={t['seed']:t['model'] for t in data['cases'] if t['model']}
    check(len(models)==16 and data['c']==3*data['A']+2*data['T']+5,"gate count")
    # Independent backtracking over all positions. Reject only on a completed false clause.
    bins=[[] for i in range(V)]
    for c in clauses:bins[max(i for i,v in c)].append(c)
    def extend(row):
        if len(row)==V:
            yield word(row)
            return
        for bit in [0,1]:
            a=row+[bit]
            if all(any(a[i]==v for i,v in c) for c in bins[len(row)]):
                yield from extend(a)
    check(sorted(extend([]))==sorted(models.values()),"all and only gate models")
    a,t=data["A"],data["T"]
    print(a,"AND",t,"NOT",data["H"],"circuit bits",V,"variables",data["c"],"clauses",data["L"],"CNF bits")
    return dict(ands=a,nots=t,gates=gates,outputs=outputs,circuit=data['raw'],
                variables=V,clauses=clauses,cnf=data['cnf'],models=models)

def controls(v,face):
    source=disclosed()
    rows=[]
    matrix=[[0]*8 for _ in range(4)]
    routes=[[] for _ in range(4)]
    for i,(x1,x2,y1,y2,z) in enumerate(ALL):
        p,q=x1*y1,x2*y2
        en=p^q^z
        seed=word(ALL[i])
        j=2*x1+x2
        base=dict(x1=x1,x2=x2,y1=y1,y2=y2,one=1,p=p,q=q,dot=p^q)
        left=int(j==0)
        right=int((y1,y2)==(0,0))
        live=left*z
        chosen=live*right
        want=dict(**base,z=z,enabled=en,answer=en,xzero=left,yzero=right,
                  live=live,chosen=chosen,impossible=0,rowB=(j==1)*en,rowC=(j==2)*en,
                  rowD=(j==3)*en,union=en,mismatch=0,missed=en*(1-live))
        check({k:a[i] for k,a in v.items()}==want,"native columns")
        if z==0:check({k:a[i//2] for k,a in face.items()}==base,"z=0 slice")
        check((seed in source['models'])==bool(en),"exact promise")
        matrix[j][i%8]=en
        if en:routes[j].append(seed)
        rows.append(dict(seed=seed,enabled=en,p=p,q=q,answer=en,guard=live,chosen=chosen))
    check([r['seed'] for r in rows if r['chosen']]==['00001'],"singleton")
    check([r['seed'] for r in rows if r['guard']]==routes[0],"row guard")
    check(list(map(len,routes))==[4]*4,"exact cover")
    hist=Counter()
    for a in range(1,16):
        for b in range(1,256):
            if all(matrix[i][j] for i,j in product(range(4),range(8)) if (a>>i)&1 and (b>>j)&1):
                hist[a.bit_count()*b.bit_count()]+=1
    check(max(hist)==4,"rectangle bound")
    print("Enabled source rows",matrix)
    print("3825 nonempty shapes. Sound rectangle counts by area",sorted(hist.items()))
    print("Chosen seed 00001 with complete model",source["models"]["00001"])
    print("Exhausted all complete CNF assignments by false-clause pruning. 16 models with prefix 1.")
    return dict(source=source,rows=rows,routes=routes,matrix=matrix,rectangles=dict(sorted(hist.items())))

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
        if name=="Face":
            check(counts=={("prove","build"):4,("refute","build"):3},counts)
            check([j["evidence"]["gates_used"] for j in judgments if j["mode"]=="prove"]==[1,1,0,2],"budget")
        else:
            check(counts=={("prove","force"):29,("prove","covers"):4,("refute","covers"):5},counts)
        n=len(judgments)
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        return values

def main(args):
    check(sha(args.binary.resolve().read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    replay.HERE=HERE
    route=run(args,"Route")
    face=run(args,"Face")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        test.evidence("fixtures.json",(json.dumps(controls(route,face),indent=2)+"\n").encode())
        test.lean("Guards",(HERE/"Guards.lean").read_bytes(),"Guards")
    print("PASS")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
