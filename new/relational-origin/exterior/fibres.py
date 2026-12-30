"""Exact effect and strict-record fibre histograms via the subspace lattice.
No sampling. Run from new/relational-origin. Counts are arbitrary precision."""
from collections import Counter
from functools import cache
from pathlib import Path
import json
from links import B

@cache
def gaussian(n,k):
    if k<0 or k>n:return 0
    if k==0:return 1
    return gaussian(n-1,k-1)+2**k*gaussian(n-1,k)

def mobius(j):return (-1)**j*2**(j*(j-1)//2)

def spaces(n):
    layer={frozenset({0})}
    V=frozenset(range(1<<n))
    for j in range(n+1):
        assert len(layer)==gaussian(n,j)
        yield layer
        layer={S.union(a^x for x in S) for S in layer for a in V-S}

def paths(S,x,l):
    # Graph of the coset x+S, including isolated silent vertices.
    C=[x^a for a in S]
    adj={u:[v for v in C if B(u,v)] for u in C}
    d=len(adj[x])
    assert all(len(row) in (0,d) for row in adj.values()) or d==0
    raw=[{x:1}]; nb=[{x:1}]
    if not d:return [raw[0]]+[{}]*l,[nb[0]]+[{}]*l
    for i in range(1,l+1):
        raw.append({u:sum(raw[-1].get(v,0) for v in adj[u]) for u in C})
        z={u:sum(nb[-1].get(v,0) for v in adj[u]) for u in C}
        if i>=2:
            for u in C:z[u]-=(d if i==2 else d-1)*nb[-2].get(u,0)
        assert all(j>=0 for j in z.values()) and sum(z.values())==d*(d-1)**(i-1)
        nb.append(z)
    return raw,nb

@cache
def tree(q,l,k):
    # Count paths from a root to one specified node at distance k.
    if k>l or (l-k)%2:return 0
    if not l:return int(k==0)
    if not k:return q*tree(q,l-1,1)
    return tree(q,l-1,k-1)+(q-1)*tree(q,l-1,k+1)

def multiplicity(n,l,k,s):
    # Count full-span words reducing to a specific k-call path of span s.
    z=0
    for t in range(s,n+1):
        a=gaussian(n-s,t-s)
        if s==0:a-=gaussian(n-1,t)
        if a:z+=a*mobius(n-t)*tree(2**(t-1),l,k)
    return z

def counts(n,l=8):
    x=1
    cols=['same','positive','silent'][:2 if n==2 else 3]
    ys=[1,2,4][:len(cols)]
    sums=[[Counter() for _ in range(l+1)] for _ in cols]
    totals=Counter()
    for t,layer in enumerate(spaces(n)):
        for S in layer:
            raw,nb=paths(S,x,l)
            for i,y in enumerate(ys):
                totals[i]+=mobius(n-t)*raw[l].get(y,0)
                for k in range(l+1):sums[i][k][t]+=nb[k].get(y,0)
    output=[]
    for i,name in enumerate(cols):
        split=[]
        for k in range(l%2,l+1,2):
            exact=[]
            for s in range(n+1):
                e=sums[i][k][s]-sum(e*gaussian(n-j,s-j) for j,e in enumerate(exact))
                assert e>=0
                exact.append(e)
                if not e:continue
                b=multiplicity(n,l,k,s)
                assert b>=0 and (b>0)==(s+(l-k)//2>=n)
                if b:split.append([k,s,e,b])
        h=Counter()
        for k,s,e,b in split:h[b]+=e
        c=totals[i]
        assert sum(b*e for b,e in h.items())==c
        m=max(h,default=0)
        out=dict(n=n,length=l,type=name,x=x,y=ys[i],count=c,bits=max(0,c-1).bit_length(),
                 strict=sum(h.values()),unique=h[1],worst=m,extra=max(0,m-1).bit_length(),
                 histogram=sorted(h.items()),detail=split)
        print(n,l,name,'histories/bits',c,out['bits'],'strict/unique',out['strict'],h[1],
              'largest/extra bits',m,out['extra'])
        output.append(out)
    return output

if __name__=='__main__':
    ans=[]
    for n,expected in [(2,None),(4,[991872,1053864,1075200]),(6,[10159718400,13493376000,13714587648])]:
        rows=counts(n)
        if expected:assert [r['count'] for r in rows]==expected
        ans+=rows
    Path('evidence/fibres.json').write_text(json.dumps(ans,indent=1)+'\n')
