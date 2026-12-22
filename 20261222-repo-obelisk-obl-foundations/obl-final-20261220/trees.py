"""All unlabelled tree shapes through order seven, every direction and edge value.
Second symbolic representation. A row is a vector in F2^n. Verify the whole prefix space."""
def neighbors(g,i):
 for a,b in g:
  if i==a:yield b
  if i==b:yield a
def canonical(g,i,p=-1):
 return '('+''.join(sorted(canonical(g,j,i)for j in neighbors(g,i) if j!=p))+')'
def shapes(n):
 graphs=[[]]
 for k in range(1,n):
  u={}
  for g in graphs:
   for j in range(k):
    h=g+[(j,k)]
    u[min(canonical(h,i) for i in range(k+1))]=h
  graphs=list(u.values())
 return graphs
def path(g,i,j,p=-1):
 if i==j:return [j]
 for k in neighbors(g,i):
  if k!=p:
   z=path(g,k,j,i)
   if z:return [i]+z
 return []
from itertools import combinations,product
from sources import *
from collections import Counter,deque
def audit(n):
 totals=Counter()
 for graph in shapes(n):
  totals['shapes']+=1
  edge=[tuple(sorted(e)) for e in graph]
  paths=[p for u,v in combinations(range(n),2) if len(p:=path(graph,u,v))>=3]
  label={e:1<<i for i,e in enumerate(combinations(range(n),2))}
  dot={}
  for u,v in combinations([x for x in range(1,1<<n) if bin(x).count('1')<=2],2):
   f=0
   for (a,b),k in label.items():
    if ((u>>a&v>>b)^(u>>b&v>>a))&1:f|=k
   dot[u,v]=dot[v,u]=f
  known=sum(label[e] for e in edge);idx={frozenset(e):i for i,e in enumerate(edge)}
  for bits in product(range(2),repeat=n-1):
   pos=sum(label[e]*b for e,b in zip(edge,bits))
   for orient in product(range(2),repeat=n-1):
    active=[(v,u) if f else (u,v) for (u,v),f in zip(edge,orient)]
    totals['models']+=1
    zero=tuple(1<<i for i in range(n));seen={zero};queue=deque([(zero,0)]);found={}
    while queue:
     s,k=queue.popleft();totals['states']+=1
     for u,v in active:
      f=dot[s[u],s[v]]
      missing=f&~known
      if missing:
       if not (missing&(missing-1)):found.setdefault(missing,k+1)
      elif bin(f&pos).count('1')%2:
       t=list(s);t[u],t[v]=s[u]^s[v],s[u];t=tuple(t)
       if t not in seen:seen.add(t);queue.append((t,k+1))
    for p in paths:
     a,b=idx[frozenset(p[:2])],idx[frozenset(p[-2:])]
     predicted=0
     if len(p)==3 and (bits[a] or bits[b]):predicted=2
     if len(p)==4 and bits[a] and bits[b]:predicted=3+(active[a][0]!=p[0])+(active[b][0]!=p[-1])
     actual=found.get(label[p[0],p[-1]],0)
     assert predicted==actual,(edge,bits,orient,p,predicted,actual)
     totals['distanceCost'+str(actual)]+=1
 return dict(n=n,**totals)
if __name__=='__main__':
 results=[]
 for n in range(3,8):
  t=audit(n);results.append(t);print(t,flush=True)
 save('trees.json',results)

