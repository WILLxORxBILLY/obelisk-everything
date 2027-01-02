"""Exact fixed-template decision, with a universal local counting certificate."""
from itertools import combinations,combinations_with_replacement
from operator import xor
from functools import reduce
from collections import Counter
import json,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'fives26'/'probes'))
from probe import label,G
from five import slots,labels,effective
def both(x,y):return (x&y).bit_count()&1
def graph(pairs,q,z):
    n=len(pairs);W={}
    for x in range(1<<(2*n)):
        g=0
        for i,(a,b)in enumerate(pairs):
            assert max(a,b)<(1<<i)
            u=(x>>(2*i)&1)^both(a,g);v=(x>>(2*i+1)&1)^both(b,g)
            g|=(u&v)<<i
        W[x]=x|((both(q,g)+2*both(z,g))<<(2*n))
    return set(W.values())
def blocks(C,e):
    for r in combinations_with_replacement(sorted(C),4):
        v=reduce(xor,r,e)
        if v>=r[-1] and v in C:yield (0,)+r+(v,)
def shrink(C,R):
    return {u for u in C if all(u^v in C for v in R)}
def solve(C,e,k,prior=()):
    if k==0:return [] if 0 in C else None
    if 0 not in C or len(C)*3**(k-1)<4*8**(k-1):return
    for R in blocks(C,e):
        if R<prior:continue
        tail=solve(shrink(C,R),e,k-1,R)
        if tail is not None:return [R]+tail
def control():
    A=[0,1,2,4,8,15]
    delta={0:0}
    for i,j in combinations(range(6),2):delta[A[i]^A[j]]=int(i==2 or j==2)
    assert len(delta)==16
    D=Counter()
    for h in range(1,65536):
        X=[i for i in range(16) if h>>i&1]
        if any(delta[x^y]!=(delta[x^X[0]]^delta[y^X[0]]) for x,y in combinations(X,2)):continue
        S={x^y for x in X for y in A}
        D[len(X),len(S)]+=1
        assert 3*len(S)>=8*len(X)
        if len(X)>=5:assert any(set(X)<={x^a for a in A}for x in range(16))
    print('offset cardinality, union, number',sorted(D.items()))
    return [[*a,b]for a,b in sorted(D.items())]
def price():
    n=8;E=1<<(2*n);q,z=[sum((1<<j) for j,h in enumerate(labels)if h&(1<<i))for i in range(2)]
    C=graph([(0,0)]*8,q,z)
    out=[]
    for axis in range(2):
        S=C;T={0};records=[]
        for i in range(axis*5,axis*5+5):
            idx=[j for j,r in enumerate(slots)if i in r]
            R=[]
            for cell in G:
                x,y=label(cell)[:2]
                w=sum((x+2*y)<<(2*j) for j in idx)
                R.append(w^(effective(cell)*(E<<axis)))
            assert not R[0]and reduce(xor,R)==E<<axis
            assert set(R)<=S
            S=shrink(S,R);T={t^u for u in R for t in T}
            assert T<=C and len(T)==4**(i%5+1)
            records.append([R,len(S),len(T)])
        print('diagonal',axis,'remaining carriers and attained',[(b,c)for a,b,c in records])
        out.append(records)
    return out
def small():
    D=Counter()
    for n in [1,2,3]:
        m=1<<(2*n)
        for a,b in combinations(range(1,1<<n),2):
            if n==3 and (a,b)!=(5,6):continue
            C=graph([(0,0)]*n,a,b)
            for k in [1,2]:
                ok=all(solve(C,e,k)!=None for e in [m,2*m])
                D[n,k,ok]+=1
                if ok:assert 2*n>=3*k
    assert D[2,1,True] and D[3,2,True] and not D[2,2,True]
    print('exact small templates',sorted(D.items()))
    return [[*a,b]for a,b in sorted(D.items())]
if __name__=='__main__':
    x=dict(counts=control(),diagonal=price(),small=small())
    s=json.dumps(x,indent=1)+'\n';f=Path('packing.json')
    if '--write'in sys.argv:f.write_text(s)
    assert f.read_text()==s
