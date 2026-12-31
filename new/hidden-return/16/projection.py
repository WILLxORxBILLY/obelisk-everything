"""Independent orbit averages for the residual identity, including odd moduli."""
from fractions import Fraction as Q
from pathlib import Path
import json,math
out=[]
for rec in json.loads(Path('data/residual.json').read_text())['samples']:
    p=rec['p'];n=2*p;t=Q(1,p);cache={}
    for q in range(1,n+1):
        d=math.gcd(q,n)
        if d not in cache:
            price=slope=Q(0)
            r=[Q(0)]*n
            for a,A,C,B in rec['plan']:
                w=Q(a)/n
                x,y,b=([1 if c=='+' else -1 for c in L] for L in [A,C,B])
                assert all(x[i]+x[i-1]+b[i]-b[i-1]==1-y[i-1] for i in range(n))
                v=[y[i]-Q(sum(y[i%d::d]),n//d) for i in range(n)]
                assert all(sum(v[i::d])==0 for i in range(d))
                price+=w*sum(s*s for s in v)
                slope+=w*sum(v[i]*v[i-1] for i in range(n))
                for h in range(n):
                    r[h]+=w*sum(b[i]*v[(i+h)%n] for i in range(n))
            assert r[0]*2==price and r[1]==r[0]+slope
            assert all(r[h]==-r[-1-h] for h in range(n))
            cache[d]=price,slope,r
        price,slope,r=cache[d]
        a=(q*t)%1
        floor=4*a*(1-a)/q
        assert price>=floor
        if q%2==0:
            err=rec['errors'][q//2-1][2]
            assert [r[-1],r[0],r[1]]==list(map(Q,err))
            if q<n:assert floor>=Q(8,5)*t*t
        out.append([p,q,price,slope,r[-1],r[0],r[1],floor])
    H=6*Q(rec['epsilon'])
    assert H<=t**4/1024 and 4*(2*H/t**2)+36*H/t**2<=t*t/10
Path('data/projection.json').write_text(json.dumps(dict(columns='p q energy lag1 g c i floor'.split(),rows=out),default=str,separators=(',',':'))+'\n')
print(len(out),'phase projections, all-lag reflections and squared-loss identities verified')
