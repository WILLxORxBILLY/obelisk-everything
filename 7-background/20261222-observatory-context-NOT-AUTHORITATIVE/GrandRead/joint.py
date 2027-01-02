from itertools import combinations
from collections import Counter,deque
from pathlib import Path
import json
from collections import deque,Counter
from itertools import combinations
import json
from pathlib import Path
source=Path('../obl-final-20261220/public.json')
tasks=json.loads(source.read_text())
edges=list(combinations(range(5),2))
def idx(i,j):return edges.index(tuple(sorted((i,j))))
def bit(w,i,j):return w>>idx(i,j)&1
def move(w,i):
 j=i+1
 if not bit(w,i,j):return w
 def pair(k):return [i,j]if k==i else [i]if k==j else [k]
 return sum((sum(bit(w,a,b) if a!=b else 0 for a in pair(k)for b in pair(l))%2)<<e for e,(k,l)in enumerate(edges))
J=[[move(w,a)for w in range(1024)]for a in range(4)]
assert all(z[z[z[x]]]==x for z in J for x in range(1024))
def step(X,a):return tuple(J[a][w]for w in X)
def probe(X,a):return tuple(bit(w,a,a+1)for w in X)
def reach(X):
 Q=deque([X]);dist={X:()}
 while Q:
  v=Q.popleft()
  for a in range(4):
   if all(probe(v,a)):
    nxt=step(v,a)
    if nxt not in dist:dist[nxt]=dist[v]+(a,);Q.append(nxt)
 return dist
if __name__=='__main__':
 for z in json.load(open('../GrandFinal/contact.json'))['restore']:
  t=tasks[z['i']];W=t['menu'];vals=[]
  for _,p,f,tails in z['allPaths']:
   X=tuple(W)
   for a in p:X=step(X,a)
   vals.extend([len(reach(tuple(x for x,b in zip(X,t['target'])if b==v)))for v in (0,1)])
  print(z['i'],vals,flush=True)
