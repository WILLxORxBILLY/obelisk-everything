"""Second solver works on bit columns. Distances are obtained in forward and reverse graphs."""
import json,itertools,collections
from pathlib import Path
E=list(itertools.combinations(range(5),2))
pos=lambda i,j:E.index(tuple(sorted((i,j))))
adj=[pos(i,i+1)for i in range(4)]
def step(c,i):
 j=i+1;r=c[adj[i]];out=list(c)
 for k in range(5):
  if k in (i,j):continue
  a,b=pos(k,i),pos(k,j)
  out[a]^=c[b]&r;out[b]^=r&(c[a]^c[b])
 return tuple(out)
def graph(start,S):
 todo=collections.deque([start]);d={start:0};rev=collections.defaultdict(set)
 while todo:
  x=todo.popleft()
  for a,e in enumerate(adj):
   if x[e]!=S:continue
   y=step(x,a);rev[y].add(x)
   if y not in d:d[y]=d[x]+1;todo.append(y)
 return d,rev
def retreat(rev,goal):
 q=collections.deque([goal]);d={goal:0}
 while q:
  x=q.popleft()
  for y in rev[x]:
   if y not in d:d[y]=d[x]+1;q.append(y)
 return d
def restrict(X,S):
 return tuple(v&S for v in X)
def branch(X,B,S):
 f,g=graph(restrict(X,S),S);r=retreat(g,restrict(B,S));assert r.keys()==f.keys()
 rows=set()
 for x in f:
  mask=sum(1<<j for j,e in enumerate(adj)if x[e]==S)
  rows.add((mask,f[x],f[x]+r[x]))
 return rows
def solve(t):
 menu=t['menu'];S=(1<<len(menu))-1
 X=tuple(sum(((w>>j)&1)<<i for i,w in enumerate(menu))for j in range(10));T=X[pos(0,3)]
 assert 0<T<S and T==sum(x<<j for j,x in enumerate(t['target']))
 f,_=graph(X,S);out=[set()for _ in range(16)]
 for y,d in f.items():
  for a,e in enumerate(adj):
   if y[e]not in (T,T^S):continue
   z=step(y,a)
   for (l,i,j),(r,k,h)in itertools.product(branch(z,X,T),branch(z,X,T^S)):
    m=l&r
    for b in range(16):
     if b&m==b:out[b].add((d+1,d+1+max(i,k),d+1+max(j,h)))
 return [[t['i'],m,*p]for m,vs in enumerate(out)for p in vs if not any(q!=p and all(a<=b for a,b in zip(q,p))for q in vs)]
tasks=json.load(open('../obl-final-20261220/public.json'))
A=sorted(p for t in tasks for p in solve(t))
assert A==sorted([p['i'],p['mask'],*p['cost']]for p in json.load(open('fronts.json')))
print('checked',16*len(tasks),'undominated',len(A));Path('independent.json').write_text(json.dumps(A))
