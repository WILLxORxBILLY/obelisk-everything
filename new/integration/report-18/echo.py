"""F18 echo, anonymous return wiring, cyclic panel and silent swaps."""
import json,sys,itertools
from pathlib import Path
from functools import reduce,lru_cache
from operator import xor
from collections import Counter
def save(key,doc):
    f=Path('certificates/'+key+'.json')
    s=json.dumps(doc,sort_keys=True,separators=(',',':'))+'\n'
    if '--write' in sys.argv:f.write_text(s)
    assert f.read_text()==s
def parity(x):return x.bit_count()&1
def add(v):return reduce(xor,v,0)
def evalcols(A,x):return add(v for i,v in enumerate(A) if x>>i&1)
banks={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def bank(n):
    axes=[1<<i for i in range(n)]
    frames=[axes,[14,13,11,7]+axes[4:]]
    M=banks[n];S=(1<<n)-1
    cov=[evalcols(M,x) for x in range(S+1)]
    assert len(set(cov))==S+1
    inv=[cov.index(i)for i in range(S+1)]
    B=lambda v,y:parity(cov[v]&y)
    def go(v,x):return x^(B(v,x)*v)
    def raw(F,W,x,y):
        return add(y^go(w,go(x,go(v,y))) for v,w in zip(F,W))
    return frames,cov,inv,B,go,raw

def test(n):
    frames,cov,inv,B,go,raw=bank(n)
    S=(1<<n)-1; t=inv[S]; axis=frames[0]
    reader=64 if n==8 else 1
    def rawbit(F,W,x,y,z):return B(z,raw(F,W,x,y))
    def masks(F,W):
        # D is difference from the honest paired echo, on each selected launch.
        return [raw(F,W,t,y)^raw(F,W,0,y)^(B(S,y)*t)^e for e in axis for y in [go(t,inv[e])]]
    def check(F,W):
        errors=masks(F,W)
        formula=[evalcols([(w*B(w,t))^v for w,v in zip(W,F)],sum(parity(v&e)<<j for j,v in enumerate(F))) for e in axis]
        assert errors==formula
        sig=[e&~axis[(j+1)%n] for j,e in enumerate(errors)]
        assert (not any(sig))==(F==W)
        return errors,sig
    # The unobserved homogeneous maps are column-thinned cyclic shifts.
    thin=[]
    for a in range(1<<n):
        D=[axis[(j+1)%n]*(a>>j&1) for j in range(n)]
        fixed=[x for x in range(1,1<<n) if evalcols(D,x)==x]
        assert fixed==([S] if a==S else [])
        thin.append(len(fixed))
    # Compute every genuine twin swap and replacement of a single return.
    tests=[];details=[]
    for u,F in enumerate(frames):
        assert all(B(v,t) for v in F)
        assert all(evalcols(F,sum(B(v,x)<<j for j,v in enumerate(F)))==cov[x] for x in range(1<<n))
        assert all(add(go(v,x)^x for v in F)==cov[x] for x in range(1<<n))
        assert rawbit(F,F,16,32,reader)==u
        hist=Counter();false=0;first=None
        for j in range(n):
            for w in range(1<<n):
                W=F[:];W[j]=w;check(F,W)
        for ww in itertools.permutations(F):
            W=list(ww);d,sig=check(F,W);score=sum(x.bit_count()for x in sig)
            hist[score]+=1
            if score and rawbit(F,W,16,32,reader)==u:
                false+=1
                if first is None:first=dict(w=W,d=d,read=sig)
        assert hist[0]==1 and first
        details.append(dict(frame=F,arm=u,raw=raw(F,F,16,32),bad=first,
                         histogram=sorted(hist.items()),silent=false))
        # Enumerate all through-lane paths at the common comparison
        for v in F:
            a=go(v,32);b=go(16,a);c=go(v,b)
            assert go(v,go(16,go(v,c)))==32
            tests.append([u,v,32,a,b,c,c^32,B(reader,c^32)])
    # Use only actual public common launch values for both historical commands
    choices=[]
    for x,y in [(16,32),(32,16),(16,64),(32,64),(16,128)]:
        if max(x,y)>S:continue
        for z in range(1,1<<n):
            if [rawbit(F,F,x,y,z)for F in frames]==[0,1]:
                choices.append([x,y,z]);break
    assert len(choices)>=2
    print(n,'lanes, calibration',t,'misrouted permutations passing single probe',[z['silent'] for z in details],choices)
    return dict(n=n,B=banks[n],t=t,panelY=[go(t,inv[e])for e in axis],panelZ=[inv[e]for e in axis],
        probe=[16,32,reader],visits=tests,details=details,thin=Counter(thin),choices=choices)
if __name__=='__main__':save('echo',[test(n) for n in banks])
