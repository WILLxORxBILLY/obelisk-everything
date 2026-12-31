"""Check every adaptive edge directly from resident dot products. No greedy search."""
import sys,itertools,json,lzma
from collections import Counter
from math import comb
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from tree import banks,tests,dot
assert __debug__
def residuals(f,x):
    A=[0]
    for a in f:
        if dot(x,a):A+=[w^a for w in A]
    return A
def run(r):
    B=banks(r);T=list(tests(r));u=(1<<r)-1
    assert len(B)=={6:32,8:4608}[r] and len({tuple(f)for f in B})==len(B)
    for f in B:
        assert len(f)==r and all(dot(a,b)==int(i==j) for i,a in enumerate(f) for j,b in enumerate(f))
    # All private losses and all calibrated selectors, prior to data.
    for x in range(1,u):
        R=set().union(*(set(residuals(f,x))for f in B))
        assert R=={w for w in range(u+1) if not dot(w,x^u)}-{u,u^x}
        aux=1<<((x^u).bit_length()-1)
        K={0,aux}if dot(x,x)else{0,u,aux,u^aux}
        assert R&K=={0}
    assert all(x and x!=u and not dot(x,x)for x,y,z in T)
    out=[]
    for t in range(3):
        if t:
            A=json.loads(lzma.decompress(Path(str(r),f'code{t}.xz').read_bytes()))
        else:A=json.load(open(f'tree{r}.json'))['root']
        k=next(i for i in range(32)if len(B)*sum(comb(i,j)for j in range(t+1))<=2**i)
        def census(N):
            if isinstance(N,int):
                assert -len(B)<=N<0
                return 0
            j,P,Q=N
            assert 0<=j<len(T)
            return 1+census(P)+census(Q)
        nodes=census(A)
        covers=Counter()
        hist=Counter()
        for i,f in enumerate(B):
            table={}
            def descend(N,e,d):
                if isinstance(N,int):
                    assert -1-N==i
                    hist[d]+=1
                    for j in range(t-e+1):covers[e+j]+=comb(k-d,j)
                    return
                j,left,right=N
                assert d<k
                if j not in table:
                    x,y,z=T[j]
                    table[j]=sum(dot(x,v)*dot(y,v)*dot(z,v)for v in f)%2
                h=table[j]
                descend(N[1+h],e,d+1)
                if e<t:descend(N[2-h],e+1,d+1)
            descend(A,0,0)
        assert max(hist)==k
        assert all(covers[j]==len(B)*comb(k,j)for j in range(t+1))
        out.append(dict(r=r,errors=t,calls=k,nodes=nodes,padded=sum(covers.values()),depth=dict(sorted(hist.items()))))
    # A real stale pre-load passes, while clean omissions and private swaps reject.
    V=json.load(open(f'{r}/native.json'))['payload']['result']['values']
    assert V['accept']==[1,0,0,0,0,1]*2 and V['goal']==[0]*6+[1]*6
    assert V['data'][0]==0 and V['data'][6]==V['data'][11]==1
    return out
print(json.dumps(run(6)+run(8),indent=1))
