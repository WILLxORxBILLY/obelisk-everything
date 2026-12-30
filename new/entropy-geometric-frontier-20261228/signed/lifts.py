"""Report 19. Reversible receipts and product actuators."""
from fractions import Fraction as F
from pathlib import Path
from itertools import product, permutations
from hashlib import sha256
import json, subprocess, sys
if not __debug__: raise RuntimeError("use assertions")
here=Path(__file__).resolve().parent
pins=[
    ("dbb591059736ef0b4bbbfcfa6093f62923e438c3", "new/integration/report-02/01-representation.md",
     "e6748a7364532ac6a626d19015fdd2392942e7325df458226798078e6885b612"),
    ("dbb591059736ef0b4bbbfcfa6093f62923e438c3", "new/integration/report-02/04-refinement.md",
     "26b9e24b8ba7ef7f88a403db9f7706e8f6655f1437128ca87b719886a0b478bd"),
    ("c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9", "new/blueprint-realization/LIFT.md",
     "1fa0b56f797e0fbcf3e6de1e394fa31b79ba52f26742f1be12f4f70a280df386"),
    ("c4efcd5ce3e97d15ea0769f9d176a7630a1e3cf9", "new/blueprint-realization/REPORT-02.md",
     "40f61cf27722fbd5bd4af9cdb09961b027f6be43ff6c0e08368a79eb3fe5568e"),
]
for rev,name,digest in pins:
    if '--git' in sys.argv:
        data=subprocess.check_output(['git','show',rev+':'+name],cwd=here)
        assert sha256(data).hexdigest()==digest
    print(rev,name,digest)

def parser():
    for n,first in [(1,1),(2,2),(512,23)]:
        count=286+8*n
        wins=[]
        for R in range(1,513):
            C=(n+R-1)//R
            assert (C<=R)==(R>=first)
            if C>R:
                assert R**2<n
                continue
            wins.append(R)
            assert (C-1)*R<n<=C*R
            for m in {1,n}:
                assert all(0<=j<R for j in range(C))
                outputs=[divmod(x,R) for x in range(m)]
                assert len(set(outputs))==m
                assert all(k<C and k*R+t==x for x,(k,t) in enumerate(outputs))
        assert min(wins)==first
        print("classes",n,"live",count+1,"minimum R",first,"codes at minimum",
              count+(n+first-1)//first,"fixed-code R",n)
    assert {(r>>1,r&1) for r in range(512)}==set(product(range(256),range(2)))

def binary():
    # All three positive atom laws on a denominator-six lattice.
    for b in [F(1,3),F(1,4),F(1,2)]:
        a=1-b
        for i in range(1,5):
            for j in range(1,6-i):
                h=[F(z,6) for z in (i,j,6-i-j)]
                w=[s*v for s in (a,b) for v in h]
                best=max(sum(w[k] for k,t in enumerate(g) if k//3!=t//3)
                         for g in permutations(range(6)) if all(w[k]==w[t] for k,t in enumerate(g)))
                calc=2*sum(z*min(w[:3].count(z),w[3:].count(z)) for z in set(w))
                assert calc==best
                if b<a:
                    rho=b/a
                    assert best<=2*b*(1-rho**2)/(1-rho**3)<2*b
                else:
                    assert best==1
    z=[(F(3,8),F(1,8)),(F(1,8),F(3,8))]
    assert sum(p-q for p,q in z)==0 and sum(2*min(p,q) for p,q in z)==F(1,2)
    print("30 positive product laws x 720 permutations. Balanced pair mismatch 1/2 vs 1.")

def support(values):
    return tuple(sorted(t/max(values) for t in values))

def maximum(pairs,cap):
    base=2*sum(b for b,a in pairs if a==b)
    w={}
    for b,a in pairs:
        if 0<b<a:
            w[b/a]=w.get(b/a,0)+2*b
    S={(F(1),)}
    ratios=set(w)|{1/r for r in w}
    best=(F(base),(F(1),))
    for size in range(1,cap+1):
        for P in S:
            den=sum(P)
            val=base+sum(weight*sum(v for v in P if rho*v in P) for rho,weight in w.items())/den
            best=max(best,(val,P))
        yield best[0],best[1],len(S)
        if size<cap:
            S={support(P+(r*v,)) for P in S for v in P for r in ratios if r*v not in P}

def experiments():
    path=here.parent/'clocks/atlas/data.json'
    case=json.loads(path.read_text())['laws'][-1]
    ms=list(map(F,case['m']))
    assert ms==[F(-1155+x*j,10519) for j in (4,86,94,1010) for x in (-1,1)]
    print("source",sha256(path.read_bytes()).hexdigest())
    assert len(set(map(abs,ms)))==8 and case['F']=="0"
    pairs=[((1-abs(m))/2,(1+abs(m))/2) for m in ms]
    for b,a in pairs:
        rho=b/a
        for H,(v,S,_) in enumerate(maximum([(b,a)],12),1):
            assert v==2*b*(1-rho**(H-1))/(1-rho**H)
            assert S==tuple(rho**k for k in range(H-1,-1,-1))
            if H>=2:
                beta=[rho**j*(1-rho)/(1-rho**(H-1)) for j in range(H-1)]+[F(0)]
                alpha=[1-rho]+[rho*x for x in beta[:-1]]
                assert sum(alpha)==sum(beta)==1
                assert all(a*alpha[j+1]==b*beta[j] for j in range(H-1))
                assert sum(map(min,alpha,beta))==1-alpha[-1]
                assert alpha[-1]==(1-rho)*rho**(H-1)/(1-rho**(H-1))
    print("88 correlated finite closures verified including endpoint overlap")
    U=sum(1-m*m for m in ms)/294
    assert U==F(case['U'])
    ceiling=2*sum(b for b,a in pairs)/294
    assert ceiling<U
    print("All 294, stationary optimum",ceiling,"U",U,"squared error",4*(U-ceiling))
    rows=[]
    for H,(v,S,n) in enumerate(maximum(pairs,4),1):
        val=0
        move=[]
        for b,a in pairs:
            nu=[x/sum(S) for x in S]
            atom=[s*x for s in (a,b) for x in nu]
            perm=list(range(2*H))
            for i,v0 in enumerate(S):
                y=v0*b/a
                if y in S:
                    j=S.index(y)
                    perm[i+H],perm[j]=j,i+H
            assert all(perm[j]==i and atom[j]==atom[i] for i,j in enumerate(perm))
            move.append(sum((atom[k] for k,j in enumerate(perm) if k//H!=j//H),F(0)))
            val+=move[-1]
        assert v==val and v/294<ceiling
        if H==2:assert v==max(2*b*a for b,a in pairs)
        print("H",H,"new sets",n,"all-name move",v/294,"relative weights",*S)
        separate=sum(2*b*(1-(b/a)**(H-1))/(1-(b/a)**H) for b,a in pairs)/294
        assert v/294<=separate<ceiling
        rows.append(dict(H=H,sets=n,weights=[z/sum(S) for z in S],per_active_name=move,
                         move=v/294,error=4*(U-v/294),separate=separate))
    d=dict(m=ms,U=U,ceiling=ceiling,error=4*(U-ceiling),shared=rows)
    out=here/'lifts.json'
    s=json.dumps(d,default=str,indent=2)+'\n'
    if '--build' in sys.argv:out.write_text(s)
    assert out.read_text()==s

if __name__=="__main__":
    parser()
    binary()
    experiments()
    print("PASS")
