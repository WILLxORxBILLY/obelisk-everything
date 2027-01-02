from fractions import Fraction as F
from itertools import combinations,permutations,product
import json
E=list(combinations(range(5),2))
h=(0,1,0,1,0,-1,1,0,-1,-1)
u=(1,-1,-1,1,1,-1,-1,1,-1,1)
def table(e,sign):return tuple(-sign if i in e else sign for i in range(5))
R=[table(e,x) for e,x in zip(E,u)]
assert sum(h)==0 and sum(x*x for x in h)==6
assert all(sum(z[i] for z in R)==0 and sum(h[j]*z[i] for j,z in enumerate(R))==0 for i in range(5))
assert all(sum(z[i]*z[j] for z in R)==-2 for i,j in E)
def witness(a,b,ma):
 return h[b]*u[b]*ma*(int(a==b)-F(1,10))
cycles={frozenset(tuple(sorted((p[i],p[(i+1)%5]))) for i in range(5)) for p in permutations(range(5))}
assert len(cycles)==12
for C in cycles:
 signs=[1 if e in C else -1 for e in E]
 assert sum(F(1,100)*witness(a,b,signs[b]) for a,b in product(range(10),repeat=2))==0
rows=[]
for d in (11,20,40,100,1000):
 t=F(1,d);p={s:[F(1,10)+s*t*x for x in h] for s in (-1,1)}
 assert all(sum(p[s])==1 and min(p[s])>=0 for s in p)
 assert all(sum(p[s][j]*s*R[j][i] for j in range(10))==0 for s in p for i in range(5))
 assert all(sum(F(1,2)*p[s][j]*R[j][i]*R[j][k] for s in p for j in range(10))==-F(1,5) for i,k in E)
 for j in range(10):assert sum(F(1,2)*p[s][j]**2 for s in p)==F(1,100)+t*t*h[j]**2
 ans=sum(F(1,2)*p[s][a]*p[s][b]*witness(a,b,s*u[b]) for a,b in product(range(10),repeat=2) for s in p)
 assert ans==F(3,5)*t
 rows.append({'t':str(t),'delta':str(t*t),'witness':str(ans),'TV_lower':str(t/3)})
print(json.dumps({'exact_cycle_controls':len(cycles),'tilt_checks':rows},indent=2))
