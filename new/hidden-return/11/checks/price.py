"""Second implementation of the reduced preparation at minimum order."""
from fractions import Fraction as F
from pathlib import Path
import json

def priced(m):
    p=2*m-1
    # Each copy has half a row of mass. Coalesce identical signed copies.
    orientations=[(1,1),(-1,-1)]*((m-1)//2)+[(1,-1)]*(1+(m%2==0))
    assert len(orientations)==m
    plans={}
    for i,signs in enumerate(orientations):
        h=2*i+1
        for sign in signs:
            a=tuple(sign if t==h%p or t==h+1 else -sign for t in range(p))
            c=tuple(sign*(-1)**t for t in range(p))
            b=tuple(c[t] if t>=h else -c[t] for t in range(p))
            w=(a,c,b)
            plans[w]=plans.get(w,0)+1
    N=p*len(plans)
    assert N==p*(m+1+int(m%2==0))
    # Reconstruct all positive starting points, merging duplicates.
    table=set()
    sums=[0]*3;targets=[0]*10;tail=[0]*p
    for (a,c,b),weight in plans.items():
        for t in range(p):
            table.add(tuple(v[t:]+v[:t] for v in (a,c,b)))
            for i,w in enumerate((a,c,b)):sums[i]+=weight*w[t]
            u=(t+1)%p
            for j,x in enumerate((a[t]*c[t],a[t]*b[t],c[t]*b[t],b[t]*b[u],a[t]*a[u],
                c[t]*c[u],a[t]*b[u],c[t]*b[u],b[t]*a[u],b[t]*c[u])):
                targets[j]+=weight*x
            for j in range(p):tail[j]+=weight*a[t]*c[(t+j)%p]
    assert len(table)==N and not any(sums)
    r=F(1,p);k=(2-m)*r/m
    assert [F(v,2*m*p) for v in targets]==[k,-k,-r,2*r-1,1-4*r,2*r-1,2*r+k,-r,-2*r+k,r-2*k]
    assert all(F(v,2*m*p)==k for v in tail)
    return dict(order=p,orientations=orientations,minimum=N,doubled=2*m*p)

values={m:priced(m) for m in range(3,26)}
Path('data/price.json').write_text(json.dumps(values,sort_keys=True,separators=(',',':'))+'\n')
print('Reduced sign copies: m=3..25. Fairness, all products, lags and distinct phase counts verified.')
