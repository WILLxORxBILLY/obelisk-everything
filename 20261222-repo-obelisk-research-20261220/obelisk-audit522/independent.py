from itertools import product,combinations
from collections import Counter
X=list(product(range(2),repeat=5))
def move(x,m):
 a,b,c,d,z=x
 if m=='A':
  if b:return 1,1^a^c^z,1^a,a^d^z,1^z
  return 0,1^a^d^z,a^c^z,1^a,1^z
 if m=='S':return a,c,d,b,z
 if m=='E':return a,b,c,d,0
 return x
def solve(ms,h,uv=None):
 ps=[{x:x[0] for x in X}]
 for i in range(h):
  p=ps[-1];q={}
  ps.append({x:q.setdefault(tuple(p[move(x,m)] for m in ms+'I'),len(q))for x in X})
 c={k:1 if uv is None else uv[x[-1]] for x,k in ps[-1].items()}
 for i in reversed(range(h)):
  nxt=Counter()
  for m in ms+'I':
   step=Counter()
   for k,v in c.items():
    dest={ps[i][move(x,m)] for x in X if ps[i+1][x]==k}
    assert len(dest)==1
    step[dest.pop()]+=v
   nxt |= step
  c=nxt
 return tuple(c[i] for i in (0,1))
for ms in ['A','AS','E','AE','ASE']:print(ms,[sum(solve(ms,h))for h in range(10)])
for uv in [(1,0),(1,1),(2,1)]:print(uv,solve('ASE',3,uv))
u,v=1,1
for h in range(3,42):
 assert sum(solve('ASE',h))==30*u+16*v
 u,v=u+v,u
print('F398 recurrence verified through 41')
from math import prod
vectors=[(1,0,0),(0,1,0),(0,0,1),(1,2,2),(2,1,-2)]
def det(a,b,c):return sum(a[i]*(b[i-2]*c[i-1]-b[i-1]*c[i-2]) for i in range(3))
dets=[det(*vs)for vs in combinations(vectors,3)]
assert all(dets)
print('F035 ten determinants',dets)
# Cases of a four-point history with one duplicated endpoint
# enumerate every endpoint-preserving map consistent with silence
for count in (3,4):
 ep=list(range(3))+([0] if count==4 else [])
 def t(a,b):return a if b==a else 3-a-b
 menus=[[f for f in product(range(count),repeat=count)if all(ep[y]==t(a,ep[i]) and (ep[i]!=a or y==i)for i,y in enumerate(f))]for a in range(3)]
 n=0
 for f in product(*menus):
  if not all(f[v][f[u][x]]==f[t(v,u)][f[v][x]]for u,v in product(range(3),repeat=2)for x in range(count)):continue
  seen={0}
  for i in range(count):seen|={g[x]for g in f for x in seen}
  n+=len(seen)==count
 assert n==1
 print('F149 reachable tables with fixed endpoint labels',count,n)
for d in range(2,100):
 for p in range(1,d):
  for n in range(1,d-p+1):
   assert d*d-p*p-n*n>=2*(d-1)
print('CONV-10 joint nonpositive count through dimension 99')
# F004. From two free bits derive three tasks and their conflicts.
cases=list(product((0,1),repeat=2))
tasks=[lambda f,p:(0,f),lambda f,p:(f,f^p),lambda f,p:(p,f^p)]
sets=[]
for task in tasks:
 e={(a,b)for a,b in combinations(cases,2)if task(*a)[0]==task(*b)[0] and task(*a)[1]!=task(*b)[1]}
 assert e and any(all(u[a]!=u[b]for a,b in e)for bits0 in product((0,1),repeat=4) for u in [dict(zip(cases,bits0))])
 sets.append(e)
assert len(set.union(*sets))==6
counts=[3*2**64,3*2**65,3**18*2**55,3*2**23]
assert [(q-1).bit_length()for q in counts]==[66,67,84,25]
print('F004: 2 labels individually and 4 jointly. Reported product counts convert to 66,67,84,25 bits.')
import json
from math import prod
bank=json.load(open('../BlindSpots62/joint.json'))
assert len(bank)==62
for x in bank:
 edges={tuple(sorted(e)) for e in x['edges']}
 assert all(x['labels'][i]!=x['labels'][j]for i,j in edges)
 assert len(set(x['labels']))==x['k']==len(set(x['clique']))
 assert all(tuple(sorted(e))in edges for e in combinations(x['clique'],2))
assert counts==[prod(z)for z in [[x['costs'][0]for x in bank],[max(x['costs'])for x in bank],[x['k']for x in bank],[x['need']for x in bank]]]
print('62 matching coloring and clique certificates. Late count',counts[2], 'printed exponent 53 gives', (3**18*2**53-1).bit_length(),'bits instead.')
