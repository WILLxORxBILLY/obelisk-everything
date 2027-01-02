"""Exact warm occupation, exchange frequency and joint tail of the deployed rule."""
import json,os
from fractions import Fraction as Q
from pathlib import Path
D=Path(os.environ['OUT'])
data=json.loads((D/'verified.json').read_text())
roots=list(data['counts'])[1:];n=len(roots);R=range(n)
M=[data['counts'][r] for r in roots]
# Solve once by fraction-free elimination, then recheck all constraints.
mat=[[M[i][j]-270*int(i==j) for i in R]+[0] for j in range(n-1)]+[[1]*(n+1)]
den=1
for j in R:
    k=next(i for i in range(j,n) if mat[i][j])
    mat[k],mat[j]=mat[j],mat[k]
    for i in range(j+1,n):
        for a in range(j+1,n+1):
            u=mat[i][a]*mat[j][j]-mat[i][j]*mat[j][a]
            assert u%den==0
            mat[i][a]=u//den
    den=mat[j][j]
pi=[Q(0)]*n
for j in reversed(R):
    pi[j]=Q(mat[j][-1]-sum(mat[j][k]*pi[k] for k in range(j+1,n)),mat[j][j])
assert sum(pi)==1 and min(pi)>=0 and all(sum(pi[i]*M[i][j] for i in R)==pi[j]*270 for j in R)
joint={}
for i,r in enumerate(roots):
    for b,t,k in data['joint'][r]:joint[b,t]=joint.get((b,t),0)+pi[i]*k/270
def mean(f):return sum(p*f(*k) for k,p in joint.items())
assert mean(lambda b,t:t)==Q(data['gain']) and mean(lambda b,t:b)>=Q(23,2)
print('recurrent',sum(bool(p) for p in pi),'sixth',float(mean(lambda b,t:t==6)),'at cap',float(mean(lambda b,t:b+t==24)))
print('sixth by reads',[(b,round(float(joint.get((b,6),0)),9)) for b in range(4,20) if (b,6) in joint])
print('sixth types',sum(any(t==6 for b,t,k in data['joint'][r]) for r in roots))
print('turn frequencies',[float(mean(lambda b,t:t==i)) for i in range(9)])
out=dict(pi=dict(zip(roots,map(str,pi))),joint=[[b,t,str(p)] for (b,t),p in sorted(joint.items())])
(D/'study.json').write_text(json.dumps(out,indent=1)+'\n')
for name,f in [('mean reads',lambda b,t:b),('operation mean',lambda b,t:b+t),('beyond six',lambda b,t:t>6),('at eight',lambda b,t:t==8)]:
    print(name,float(mean(f)))
for r in ['73','387','759','2062']:
    print('type',r,'mass',float(pi[roots.index(r)]),'read sum',sum(b*k for b,t,k in data['joint'][r]))
