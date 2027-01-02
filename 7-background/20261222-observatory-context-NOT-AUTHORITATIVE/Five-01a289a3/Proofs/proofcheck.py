import json,collections,itertools
from native import run
from fractions import Fraction as F
def B(x,y):return bin(((x&85)<<1 | (x&170)>>1)&y).count('1')%2
for typ,n in [('weighted',90),('uniform',170)]:
 rows=json.load(open('data/'+typ+'.json'));assert len(rows)==n==len(set(tuple(sorted(r[:3])) for r in rows))
 C=collections.Counter()
 for x,y,z,*w in rows:
  assert z==x^y and B(x,y)==1
  for j in [x,y,z]:C[j]+=w[0] if w else 1
 assert C==collections.Counter({i:2 for i in range(1,256)})
 print(typ,n,collections.Counter(r[3] if len(r)>3 else 1 for r in rows))
def k(r):return (1+r*r+r**4,2*r,2*r*r,1-r*r-r**4)
def dot(a,b):return sum(x*y for x,y in zip(a,b))-2*a[0]*b[0]
def det(M):
 if not M:return 1
 return sum((-1)**j*v*det([r[:j]+r[j+1:] for r in M[1:]]) for j,v in enumerate(M[0]))
def ortho(I):
 M=[k(j) for j in I]
 return tuple((-1 if i==0 else 1)*(-1)**i*det([r[:i]+r[i+1:] for r in M]) for i in range(4))
N=10
assert all(dot(k(j),k(j))==0 for j in range(N))
assert all(det([k(i) for i in I]) for I in itertools.combinations(range(N),4))
def code(a):return [dot(a,k(j))**2 for j in range(N)]
P=[]
for I in itertools.combinations(range(N),6):
 c,d=ortho(I[:3]),ortho(I[3:])
 a,b=[code(tuple(x+t*y for x,y in zip(c,d))) for t in [1,-1]]
 assert tuple(i for i in range(N) if a[i]==b[i])==I
 if max(I)<=6:P.append(('finite',dict(records=[[a[i] for i in I],[b[i] for i in I]],targets=[0,1],probes=[[a[j],b[j]] for j in range(N) if j not in I])))
print('210 independent quadruples, 210 matching six-ray collisions')
assert all(v['repair']['minimum']==1 for v in run('rays',P))
