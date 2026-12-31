"""Report 12. Reversible four-slot assignment and the limits of sorting."""
import argparse
from collections import Counter
from itertools import product
import json
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]/"native"))
sys.path.insert(0,str(HERE.parents[1]/"replace"))
import replay
from replay import check,sha
from examples import Bank
from syntax import parse,bits,gamma
BIN="b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606"
PINS=dict(Buckets="dd5d0cacab0892501eb61480901f67932f6f691c0a6ff431ef953f7d0a94f778")
def word(v):
    return "".join(map(str,v))

def sort(row):
    switches=[]
    origin=list(range(4))
    for i,j in [(0,1),(2,3),(0,2),(1,3),(1,2)]:
        flip=row[origin[i]]>row[origin[j]]
        switches.append(int(flip))
        if flip:
            origin[i],origin[j]=origin[j],origin[i]
    final=[row[i] for i in origin]
    check(final==sorted(row),"sorting")
    forward=[origin.index(i) for i in range(4)]
    check([final[i] for i in forward]==list(row),"routing")
    for z,start in ((0,0),(1,3)):
        check(sum(i!=start and v==z for i,v in enumerate(final))==max(0,row.count(z)-1),"quota")
    return dict(input=word(row),output=word(final),swap=word(switches),forward=forward,inverse=origin)

def native_cells(v):
    records=[]
    for i,row in enumerate(product((0,1),repeat=4)):
        rec=sort(row)
        a,b,c,d=row
        A,B,C,D,E=map(int,rec["swap"])
        s,t,u,w=map(int,rec["output"])
        pairA,pairB=a^A,b^A
        pairC,pairD=c^B,d^B
        weight=sum(row)
        l=weight&1
        m=(weight>>1)&1
        h=weight>>2
        want=dict(a=a,b=b,c=c,d=d,one=1,swA=A,loA=pairA,hiA=pairB,revA=0,revB=0,
                  swB=B,loB=pairC,hiB=pairD,swC=C,s0=s,midC=pairC^C,swD=D,midD=pairB^D,s3=w,
                  swE=E,s1=t,s2=u,allSame=weight in (0,4),conflict=0<weight<4,minorityZero=weight==3,
                  half=weight==2,minorityOne=weight==1,tripleFlag=weight in (1,3),splitHit=0,
                  sumABC=a^b^c,p=int(a+b+c>=2),q=d&(a^b^c),low=l,middle=m,top=h,
                  cubic=l&m,z0=s,z1=t,z2=u,z3=w)
        check({k:col[i] for k,col in v.items()}==want,"native case "+str(i))
        records.append(dict(**rec,low=l,middle=m,top=h))
    # Independent enumeration of all one-product extensions of the affine span.
    masks={k:sum(t<<i for i,t in enumerate(row)) for k,row in v.items()}
    space={0}
    for k in ("a","b","c","d","one"):
        space |= {r^masks[k] for r in space}
    one={x^(y&z) for x,y,z in product(space,repeat=3)}
    lifted={j:one & {m^j for m in space} for j in
            (masks["middle"],masks["top"],masks["cubic"])}
    check(not any(lifted.values()),"quadratic or higher witnessed after one product")
    print("16 sorted rows and origin permutations.",len(space),"affine functions,",len(one),"with one product.")
    return records

def source(reversal):
    K=Bank(10)
    g=K.gate
    a,b,u,v=range(4)
    if not reversal:
        hole=g(g(K.xor(g(a,b),u)),g(K.xor(b,v)))
    else:
        upper=g(g(b,v),g(K.xor(a,u)))
        lower=g(g(g(b),g(a)),g(u))
        hole=K.either(upper,lower)
    err=hole
    for i in range(4,10):
        err=g(err,g(i))
    return K.ops,[11,err]

def encode(ops,out,x=None):
    n=10 if x is None else 6
    def remap(i):
        if x is None:return i
        return n+int(bits(x,4)[i]) if i<4 else i-4
    K=Bank(n)
    K.ops=[list(map(remap,row)) for row in ops]
    en,payload=map(remap,out)
    rec=K.encode(en,[])
    V=rec['V']
    w,q=(V-2).bit_length(),(V-1).bit_length()
    raw=rec['raw'][:-w]+bits(payload,w)
    check(parse(raw,False)==(n,K.ops,[en,payload]),"circuit roundtrip")
    _,cs=parse(rec['cnf'],True)
    for row in cs[-2:]:
        row[1]=(payload+1,row[1][1])
    cnf=gamma(V)+gamma(1)+gamma(len(cs)+1)+''.join(gamma(len(r)+1)+''.join(
        bits(i,q)+str(bit) for i,bit in r) for r in cs)
    check(len(cnf)==rec["L"] and parse(cnf,True)==(V,cs),"CNF roundtrip")
    witnesses={}
    for j in range(1<<n):
        values=[*map(int,bits(j,n)),0,1]
        for op in K.ops:
            values.append(1-values[op[0]] if len(op)==1 else values[op[0]]&values[op[1]])
        check(values[en]==1,"total")
        answer=values[payload]
        m=[answer,*values]
        check(all(any(m[i]==bit for i,bit in r) for r in cs),"model")
        witnesses[bits(j,n)]=word(m)
        m[0]^=1
        check(not all(any(m[i]==bit for i,bit in r) for r in cs),"opposite prefix")
    del rec["cases"]
    rec.update(raw=raw,cnf=cnf,models=witnesses)
    return rec

def fixture(reversal):
    ops,out=source(reversal)
    src=encode(ops,out)
    holes=[]
    blocks=[]
    for x in range(16):
        a,b,u,v=map(int,bits(x,4))
        if reversal:
            mixed=(b and v and a==u) or not (a or b or u)
        else:
            mixed=((a&b)==u and b==v)
        block=encode(ops,out,x)
        payload=[int(m[0]) for m in block['models'].values()]
        check(payload==[int(mixed)]+[0]*63,"only permitted minority tape")
        check(all(src['models'][bits(x,4)+s][0]==m[0] for s,m in block['models'].items()),"restriction")
        omission=1-payload[0]
        if mixed:holes.append(bits(x,4))
        blocks.append(dict(prefix=bits(x,4),mixed=bool(mixed),omission=omission,**block))
    check(len(holes)==4,"4 leaked prefixes")
    groups=[]
    for j in range(4):
        rec=sort([b["omission"] for b in blocks[j*4:4*j+4]])
        groups.append(dict(group=bits(j,2),**rec))
    moved=[g['group']+bits(k,2) for g in groups for k,v in enumerate(g['output']) if v=='0']
    check(sum(w[2:]!='00' for w in moved)==int(reversal),"overflow")
    b=blocks[0]
    print("Reversal",reversal,"A T H V c L")
    for cloud in (src,b):
        print(*(cloud[key] for key in ("A","T","H","V","c","L")))
    print("Before and after routing",holes,moved)
    return dict(source=src,blocks=blocks,groups=groups,leaks=holes,moved=moved,overflow=int(reversal))

def audit():
    results=[]
    for t in range(1,5):
        signatures=[(max(sum(c),4*t-sum(c)),
                     max(sum(max(0,n-1) for n in c),sum(max(0,3-n) for n in c)))
                    for c in product(range(5),repeat=t)]
        for cap in range(9):
            for budget in range(6):
                ambiguous=any(m<=cap and j<=budget for m,j in signatures)
                check(ambiguous==(4*t<=2*min(cap,t+budget)),"sharp access bound")
                results.append(dict(groups=t,B=cap,J=budget,ambiguous=ambiguous))
    print("Verified",len(results),"paired capacity and overflow thresholds.")
    return results

def controls(values):
    return dict(thresholds=audit(),rows=native_cells(values),single=fixture(False),double=fixture(True))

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
        check(counts=={("prove","force"):24,("prove","covers"):8,("refute","covers"):5,
                       ("prove","build"):4,("refute","build"):3},counts)
        check([j["evidence"]["gates_used"] for j in judgments if j["mode"]=="prove"
               and j["head"]=="build"]==[1,1,0,0],"budget")
        n=len(judgments)
        check(proof["theorems_checked"]==n and proof["certificate_sha256"]==sha(raw),"certificate")
        check(proof["axiom_output"]==path.with_suffix(".lean.log").read_text().splitlines(),"reports")
        print("Unedited certify exit 0 with StandardReplay.",n,"theorems. SHA256",sha(raw))
        return values

def main(args):
    check(sha(args.binary.resolve().read_bytes())==BIN,"CLI pin")
    print("obelisk-lang",BIN)
    replay.HERE=HERE
    values=run(args,"Buckets")
    with TemporaryDirectory() as d:
        test=replay.Replay(args,d)
        test.evidence("fixtures.json",(json.dumps(controls(values),indent=2)+"\n").encode())
        test.lean("Route",(HERE/"Route.lean").read_bytes(),"Route")
    print("PASS")

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("binary",type=Path)
    parser.add_argument("--kernel",type=Path,required=True)
    parser.add_argument("--record",action="store_true")
    main(parser.parse_args())
