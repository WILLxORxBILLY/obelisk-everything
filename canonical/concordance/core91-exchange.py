from itertools import permutations,combinations,product
from fractions import Fraction as F
from collections import Counter
import random, math,json
edges=list(combinations(range(5),2))
def cycle(p):return frozenset(tuple(sorted((p[i],p[(i+1)%5]))) for i in range(5))
def parity(p):return sum(p[i]>p[j] for i in range(5) for j in range(i+1,5))%2
even=sorted({cycle(p) for p in permutations(range(5)) if parity(p)==0},key=lambda a:sorted(a))
u=[[1 if e in C else -1 for e in edges] for C in even]
assert len(u)==6
assert all(sum(a*b for a,b in zip(u[i],u[j]))==(10 if i==j else -2) for i in range(6) for j in range(6))
assert all(sum(x[e] for x in u)==0 for e in range(10))
triples=list(combinations(range(5),3))
def major(z):
 s=sum(z)
 if abs(s)!=1:return None
 h=1 if s>0 else -1
 return tuple(i for i in range(5) if z[i]==h),h
def from_design(C):
 out=[]
 for e in edges:
  t=tuple(i for i in range(5) if i not in e)
  h=1 if e not in C else -1
  out.append(tuple(h if i in t else -h for i in range(5)))
 assert all(sum(z[i] for z in out)==0 for i in range(5))
 return out
tables=[from_design(C) for C in even]
for D in tables:
 assert all(sum(z[i]*z[j] for z in D)==-2 for i,j in edges)
# Exact randomized mixtures of exchangeable multisets. No independent-draw assumption.
rng=random.Random(95);checks=0;max_orientation_ratio=0
for _ in range(300):
 N=rng.randint(2,35)
 K=rng.randint(1,9)
 batches=[]
 weights=[rng.randint(1,20) for _ in range(K)]
 weights=[F(w,sum(weights)) for w in weights]
 for j in range(K):
  D=rng.choice(tables)
  rows=[rng.choice(D) if rng.randrange(5) else tuple(rng.choice([-1,1]) for _ in range(5)) for i in range(N)]
  batches.append(rows)
 # determine declared input error exactly
 within=[sum(w*F(sum(z[i]*z[j] for z in rows),N) for w,rows in zip(weights,batches)) for i,j in edges]
 cross=[sum(w*F(sum(z[i] for z in rows)**2-N,N*(N-1)) for w,rows in zip(weights,batches)) for i in range(5)]
 def counts(rows,t):
  pos=sum(all(z[i]==1 for i in t) for z in rows)
  neg=sum(all(z[i]==-1 for i in t) for z in rows)
  return pos,neg
 pt=[]
 opp=[]
 for t in triples:
  ct=[counts(rows,t) for rows in batches]
  pt.append(sum(w*F((p+m)*(p+m-1),N*(N-1)) for w,(p,m) in zip(weights,ct)))
  opp.append(sum(w*F(2*p*m,N*(N-1)) for w,(p,m) in zip(weights,ct)))
 delta=max([abs(x+F(1,5)) for x in within]+[abs(x) for x in cross]+[abs(x-F(1,100)) for x in pt]+opp)
 b=min(F(1),F(5,2)*delta);a=F(3,4)*delta+b;e=delta+2*b; v=delta+4*b
 B2=100*((F(9,100)+a)/N+e+F(1,5)*a);C2=50*e;M2=5*(F(1,N)+v)
 bad=F(0);EB2=EC2=EM2=unfair=F(0)
 for w,rows in zip(weights,batches):
  bad+=w*F(sum(major(z) is None for z in rows),N)
  rows=[z if major(z) is not None else (1,1,1,-1,-1) for z in rows]
  ct=Counter(major(z) for z in rows)
  B=sum(abs(F(ct[t,1]+ct[t,-1],N)-F(1,10)) for t in triples)
  C=F(sum(min(ct[t,1],ct[t,-1]) for t in triples),N)
  M=[F(sum(z[i] for z in rows),N) for i in range(5)]
  orientation={t:(1 if ct[t,1]>=ct[t,-1] else -1) for t in triples}
  D=[tuple(orientation[t] if i in t else -orientation[t] for i in range(5)) for t in triples]
  fair=all(sum(z[i] for z in D)==0 for i in range(5))
  if not fair:unfair+=w
  EB2+=w*B*B;EC2+=w*C*C;EM2+=w*max(abs(x) for x in M)**2
 assert bad<=b and EB2<=B2 and EC2<=C2 and EM2<=M2
 bound=25*(math.sqrt(float(B2))+2*math.sqrt(float(C2))+math.sqrt(float(M2)))**2
 assert float(unfair)<=bound+1e-10
 checks+=1
# arbitrary exact 12-point laws; test stable simplex inversion, plus exact inverse.
inversion=0
for _ in range(2000):
 p=[rng.randrange(1000) for i in range(12)]
 p=[F(x,sum(p)) for x in p]
 d=[p[i]-p[i+6] for i in range(6)];w=[p[i]+p[i+6] for i in range(6)]
 alpha=sum(p[:6]);pi=[alpha/6]*6+[(1-alpha)/6]*6
 M=[sum(d[i]*u[i][j] for i in range(6)) for j in range(10)]
 C=[[sum(w[i]*u[i][j]*u[i][k] for i in range(6)) for k in range(10)] for j in range(10)]
 C0=[[F(sum(u[i][j]*u[i][k] for i in range(6)),6) for k in range(10)] for j in range(10)]
 dm=max(map(abs,M));dc=max(abs(C[j][k]-C0[j][k]) for j in range(10) for k in range(10))
 for j in range(6):
  assert d[j]-sum(d)/6==sum(a*b for a,b in zip(u[j],M))/12
  assert w[j]-F(1,6)==sum(u[j][a]*(C[a][b]-C0[a][b])*u[j][b] for a in range(10) for b in range(10))/96
 tv=sum(abs(a-b) for a,b in zip(p,pi))/2
 assert tv<=3*max(F(5,6)*dm,F(25,24)*dc)
 inversion+=1
print(json.dumps({'even_cycles':len(even),'gram_diagonal':10,'gram_offdiag':-2,'exact_exchangeable_batch_mixtures':checks,'exact_simplex_laws':inversion,'zero_noise_constant':25*(3+math.sqrt(5))**2},indent=2))
