from pathlib import Path
from fractions import Fraction as Q
import json,os
D=Path(os.environ['OUT'])
a=json.loads((D/'balances.json').read_bytes())
v=[list(map(int,r.split())) for r in (D/'flow').read_text().splitlines()]
keys=[str(x[0]) for x in v];M=[x[1:-1] for x in v];c=[x[-1] for x in v]
assert (D/'rigid.log').read_text().strip().endswith(' 0 unequal')
assert len(set(map(tuple,M)))==len(v)==35
for k,r,t in zip(keys,M,c):
    assert a['counts'][k]==r and sum(r)==270 and t==sum(i*n for i,n in enumerate(a['turns'][k]))
n=len(v);R=range(n)
power=M
for d in range(1,36):
    if min(map(min,power))>0:break
    power=[[sum(power[i][k]*M[k][j] for k in R) for j in R] for i in R]
else:raise ValueError('no strictly positive power')
def stationary():
    rows=[[Q(M[i][j]-270*(i==j)) for i in R]+[Q(0)] for j in range(n-1)]+[[Q(1)]*(n+1)]
    for j in R:
        k=next(k for k in range(j,n) if rows[k][j])
        rows[k],rows[j]=rows[j],rows[k]
        rows[j]=[x/rows[j][j] for x in rows[j]]
        for k in R:
            if j!=k:rows[k]=[x-rows[k][j]*y for x,y in zip(rows[k],rows[j])]
    return [r[-1] for r in rows]
pi=stationary()
assert min(pi)>0 and sum(pi)==1 and all(sum(pi[i]*M[i][j] for i in R)==pi[j]*270 for j in R)
assert sum(pi[i]*c[i] for i in R)==270*Q(a['gain'])
g=list(map(int,(D/'greedy.log').read_text().splitlines()[0].split()))
diff=[x-y for x,y in zip(c,g)]
assert min(diff)==0
paid=sum(pi[i] for i in R if diff[i])
premium=sum(pi[i]*diff[i] for i in R)/270
print('positive power',d,'states with premium',sum(x>0 for x in diff),'share',float(paid),'premium',float(premium))
print('largest',keys[diff.index(max(diff))],max(diff),'extra / 270')
out=dict(roots=keys,pi=list(map(str,pi)),power=d,immediate=g,optimal=c,share=str(paid),premium=str(premium))
(D/'invariant.json').write_text(json.dumps(out,indent=1)+'\n')
