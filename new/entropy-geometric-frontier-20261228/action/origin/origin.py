"""Exact profile arithmetic and dual weight enumerator checks. No imports from the study."""
import os, json, csv, sys
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
from math import comb
from itertools import product

os.chdir(Path(__file__).resolve().parent)
if not __debug__: raise RuntimeError("Assertions needed")
def rank(rows):
    pivots={}
    for x in rows:
        while x:
            t=x.bit_length()
            if t not in pivots:
                pivots[t]=x
                break
            x^=pivots[t]
    return len(pivots)
def B(x,y):
    p=0
    while x and y:
        p^=((x&1)&(y>>1))^((y&1)&(x>>1))
        x>>=2;y>>=2
    return p
def act(x,a):return x^a if B(x,a) else x
def effects(n,w):
    Y=[];L=[]
    for x in range(n):
        y=x;ok=True
        for a in w:
            ok &= B(y,a)
            y=act(y,a)
        Y.append(y);L.append(y if ok else None)
    return tuple(Y),tuple(L)
def small():
    for k in [1,2,3]:
        D={}
        for w in product(range(1,4),repeat=k):
            E=effects(4,w)
            if not any(E[1]):continue
            D.setdefault(E,[]).append(w)
        if k<=2:assert all(len(s)==1 for s in D.values())
    E=effects(4,(1,1,2))
    assert E[1]==(None,None,None,1)
    assert D[E]==[(1,1,2),(2,3,3)]
    assert [act(1,w[-1]) for w in D[E]]==[3,2]
    assert effects(16,(1,4))==effects(16,(4,1))
    print("Full and guarded effects | rank two spellings",D[E],"| rank four commuting length two")
    hist=Counter()
    for i in range(1,1<<15):
        V=[x for x in range(1,16) if i>>(x-1)&1]
        size=len(V)
        k=rank([x^V[0] for x in V])
        q=(8>>k) if rank(V)>k else 0
        M=[sum(1-2*B(x,a) for x in V) for a in range(16)]
        assert M.count(-size)==q
        assert sum(x*x for x in M)==16*size
        assert all(sum((size-m)*(1-2*B(x,a)) for a,m in enumerate(M))==-16*int(x in V) for x in range(1,16))
        odd=next((j for j in (3,5) if sum(x**j for x in M)),None)
        assert bool(q)==(odd is None)
        four=sum(x**4 for x in M)
        assert four<=16*size**3
        assert (four==16*size**3)==(size==1<<k)
        hist[q,odd]+=1
    print("Every nonempty support at rank four by (q, first odd relation)",dict(sorted(hist.items())))
    for S in [(1,2,4,7),(1,2,4,8)]:
        M=[sum(1-2*B(x,a) for x in S) for a in range(16)]
        assert M[5]==0
        print("Four origins",S,"sign at 5 fair | common hits",M.count(-4),
              "| mean W",Q(1,4)-Q(sum(x**4 for x in M),16*4**4))
def binary_rows(cols,k=534):
    return [sum(((z>>j)&1)<<i for i,z in enumerate(cols)) for j in range(k)]
def load(src):
    return json.loads((Path("../../prepare")/(src+".json")).read_text())
def phase_bank():
    csvfile=Path("../../signed/atlas/partition1.csv")
    records=list(csv.reader(csvfile.open()))[1:]
    assert len(records)==4382 and sum(int(z[3]) for z in records)==150528
    assert all(int(z[3])==512 and int(z[2])==(-1 if i>=269 else 1) for i,z in enumerate(records[:286]))
    mask=(1<<256)-1
    s=Path("../../cycle/winner.txt").read_text().strip()
    assert len(s)==512
    v=[sum(int(i&j==j)<<i for i in range(256)) for j in range(9)]
    assert rank(v)==9
    for src in ["install","design"]:
        data=load(src);V=list(map(lambda a:int(a,16),data["private"]))
        assert sorted(data["phase"])==list(range(512)) and len(V)==512
        for addr in range(8):
            raw=[];prepared=[]
            for i,(q,w) in enumerate(zip(data["phase"],V)):
                x=((q>>1)&63)|((q>>7)<<10)
                x|=((addr^x^(x>>3))&7)<<6
                x|=((q^x.bit_count())&1)<<9
                assert x.bit_count()%2==int(s[i])
                assert list(map(int,records[286+512*addr+q][:4]))==[286+addr,q,(-1)**int(s[i]),1]
                # Quotient of (266 leaves, 266 listeners, hub, h, t) by the radical.
                raw.append(x|(4095<<266))
                prepared.append(raw[-1]|((w & ((1<<254)-1))<<12)|((w>>254)<<532)|(1<<533))
            for points,k in [(raw,9),(prepared,264)]:
                assert rank(points)==k+1 and rank(x^points[0] for x in points)==k
            rows=binary_rows(prepared)
            opposite=[(t^(t>>256))&mask for t in rows]
            assert rank(opposite)==rank(opposite+v)==9
        print(src,"| eight address cells | rank 10 to 265 | opposite image V9")
    u=[0]
    for h in v:u+=[x^h for x in u]
    distribution=Counter(x.bit_count() for x in u)
    oracle=Counter({j*32:comb(8,j) for j in range(9)});oracle[128]+=256
    assert distribution==oracle
    hist=Counter()
    for w,j in oracle.items():
        for r in range(257-w):
            hist[w+2*r]+=j*(1<<w)*comb(256-w,r)
    assert sum(hist.values())==1<<265 and hist[512]==1
    assert all(hist[j]==hist[512-j] for j in range(513))
    def moment(n):return Q(sum((256-j)**n*c for j,c in hist.items()),(1<<265)*256**n)
    C=moment(2);W=C-moment(4)
    assert C==Q(1,512) and W==Q(32565,1<<24)
    print("C",C,"fourth",moment(4),"W",W,"q ratio",2**255)
    # Exact interval via the power series for ln 2 with ratio <= 1/9 and a geometric tail.
    u=Q(1,3)
    lo=sum(2*u**(2*j+1)/(2*j+1) for j in range(24))
    hi=lo+2*u**49/49/(1-u*u)
    # Bound information tail by the last even moment times the remaining coefficients.
    J=48
    numer=sum(moment(2*j)/((2*j-1)*2*j) for j in range(1,J+1))
    lower=1-numer/lo-moment(2*J)
    upper=1-numer/hi
    assert upper-lower<Q(1,10**18)
    omit=10**18
    print("Uniform-hit I prepared in",lower*omit//1,1+upper*omit//1,"times 10^-18")
    out=json.dumps({"bias_numerator":"256 - j","bias_denominator":256,
          "mask_count":"2^265","multiplicities_by_weight_j":[str(hist[j]) for j in range(513)],
          "I_scale":str(omit),"I_bracket":[str(lower*omit//1),str(1+upper*omit//1)]},indent=2)+"\n"
    path=Path("spectrum.json")
    if "--build" in sys.argv:path.write_text(out)
    assert path.read_text()==out
if __name__=="__main__":
    small();phase_bank();print("PASS")
