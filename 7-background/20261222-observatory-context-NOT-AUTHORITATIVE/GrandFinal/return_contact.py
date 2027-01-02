from native import run,kernel,array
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
def bfs(X):
 q=deque([X]);seen={X:()}
 while q:
  v=q.popleft();wd=seen[v]
  yield v,wd
  for a in range(4):
   if all(probe(v,a)):
    new=step(v,a)
    if new not in seen:seen[new]=wd+(a,);q.append(new)
def solve(t,ready=False):
 W=tuple(t['menu']);T=t['target'];ans=[];states=0
 for X,prefix in bfs(W):
  states+=1
  for a in range(4):
   replies=probe(X,a)
   if len(set(replies))!=2 or len(set(zip(replies,T)))!=2:continue
   Y=step(X,a);left=[]
   for b in (0,1):
    sub=lambda S:tuple(x for x,v in zip(S,replies)if v==b)
    def goal(z):return all(probe(z,1))and all(probe(z,2))if ready else z==sub(W)
    suffix=next(w for z,w in bfs(sub(Y))if goal(z))
    left.append(suffix)
   ans.append((len(prefix)+1+max(map(len,left)),prefix+(a,),replies[0]^T[0],left))
 assert states==t['states']
 if not ans:
  assert not t['best'];return None
 assert min(len(v[1])for v in ans)==len(t['best'])
 n,p,c,l=min(ans)
 return dict(i=t['i'],minimum=n,prefix=p,flip=c,tails=l,allPaths=ans)
if __name__=='__main__':
 z=[s for t in tasks if (s:=solve(t))]
 print(Counter((len(tasks[x['i']]['best']),x['minimum'])for x in z))
 print(solve(tasks[85]));print(solve(tasks[85],True))
 Path('contact.json').write_text(json.dumps(dict(restore=z,both=solve(tasks[85],True)),indent=1))
