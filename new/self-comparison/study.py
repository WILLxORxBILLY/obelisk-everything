"""Exact finite models, parity masks and adaptive readings."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import json
from math import comb,prod
assert __debug__
def N(r):
    assert r>=0 and not r%2
    return prod((2**(k-1)-1)*2**(k-2) for k in range(2,r+1,2))
def bit(x,i):return x>>i&1
def span(b):
    v=[0]
    for x in b:v.extend([x^a for a in v])
    return v
def dot(x,y):return (x&y).bit_count()%2
def table(r,n):
    v=[0]*r
    for s,(i,j) in enumerate(combinations(range(r),2)):
        if bit(n,s):
            v[i]|=1<<j
            v[j]|=1<<i
    return v
def nonsingular(v):
    piv={}
    for x in v:
        while x:
            p=x.bit_length()
            if p not in piv:
                piv[p]=x
                break
            x^=piv[p]
        if not x:return False
    return True
def read_named(r,ask):
    # Only access to the unknown is via the charged callback.
    old=[0]*r
    correction=[0]*r
    ix=list(range(r))
    pivots=[]
    def observe(i,j):
        a=ask(i,j)
        old[i]|=a<<j
        old[j]|=a<<i
        return a^bit(correction[i],j)
    while len(ix)>2:
        i=ix.pop(0)
        row={j:observe(i,j) for j in ix}
        j=next(j for j in ix if row[j])
        ix.remove(j)
        second={k:observe(j,k) for k in ix}
        pivots.append([i,j])
        for k,l in combinations(ix,2):
            a=(row[k]*second[l])^(row[l]*second[k])
            correction[k]^=a<<l
            correction[l]^=a<<k
    i,j=ix
    a=1^bit(correction[i],j)
    old[i]|=a<<j
    old[j]|=a<<i
    return old,pivots,[i,j,a]
def exercise(rows):
    r=len(rows)
    log=[]
    def ask(i,j):
        b=bit(rows[i],j)
        log.append([i,j,b])
        return b
    v,pivots,last=read_named(r,ask)
    assert v==rows and len(log)==len({tuple(sorted([i,j])) for i,j,_ in log})==comb(r,2)-1
    return dict(rows=rows,pivots=pivots,log=log,last=last)
def rank(V):
    a=set(span(V))
    return len(a).bit_length()-1
def known_rows(V):
    # Compare every prefix fibre size, counting all laws separately.
    n=len(V[0]);checks=0
    for s in range(n+1):
        for known,m in Counter(tuple(row[:s]) for row in V).items():
            c=n-s
            t=s-rank([a%(1<<s) for a in known])
            k=c-t
            assert m==2**(comb(c,2)-comb(k,2))*N(k)
            checks+=1
    return checks
def census(r):
    d=comb(r,2)
    V={i:b for i in range(1<<d) if nonsingular(b:=table(r,i))}
    assert len(V)==N(r) and 2**(d-2)<len(V)<=2**(d-1)
    runs=[exercise(v) for v in V.values()]
    lost=Counter(tuple(x['last'][:2]) for x in runs)
    if r>=4:
        # An invisible linear direction always connects two possible laws.
        for k in range(1,1<<d):
            x=next(j for j in V if j^k in V)
            assert all(i^j==b for i,j,b in zip(V[x],V[x^k],table(r,k)))
        assert len(lost)>1
    print('Rank',r,'forms',len(V),'adaptive calls',d-1,'distinct omitted pairs',len(lost),'prefix fibres',known_rows(list(V.values())))
    return runs
def product():
    # Find all symmetric tables additive in each argument on the 4-element Boolean ring.
    S=[]
    for a in range(8):
        M=[(a&1)|(a&2),bit(a,1)|(bit(a,2)<<1)]
        B=lambda i,j:dot(span(M)[i],j)
        if all(B(i&j,k)==B(i,k)*B(j,k)for i in range(4)for j in range(4)for k in range(4)):S.append(a)
    assert S==[0,1,4]
    assert [a for a in S if a&5==0]==[0]
    print('Four-expression product ring: reciprocal laws',S,'only zero self-silent')
if __name__=='__main__':
    product()
    F2,F4,F6=[census(r)for r in [2,4,6]]
    F8=exercise([22,41,73,134,97,146,148,104])
    assert len(F4)==28 and len({tuple(v['rows'][:1]) for v in F4})==7
    assert sum(v['rows'][0]==2 for v in F4)==4
    print('Historical rank eight:',N(8),'possible forms, omitted pair and inferred value',F8['last'])
    Path('evidence/forms.json').write_text(json.dumps(dict(four=F4,eight=F8),sort_keys=True,separators=(',',':'))+'\n')
