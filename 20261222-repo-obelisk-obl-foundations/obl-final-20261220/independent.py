"""Separate column solver and path verifier. World labels are immutable."""
from sources import *
from itertools import combinations
from functools import lru_cache
E=list(combinations(range(5),2))
def k(i,j):return E.index((min(i,j),max(i,j)))
def audit(m,d):
 w=m['menu'];t=tuple(sum((a>>j&1)<<i for i,a in enumerate(w))for j in range(10))
 assert len(w)==len(set(w))==8 and all(t[k(i,i+1)] in (255,0)for i in range(4))
 starts=0;tests=0
 @lru_cache(None)
 def visit(mask):
  nonlocal starts,tests
  yes=t[2]&mask
  if not yes:return {(1,0)}
  if yes==mask:return {(0,1)}
  starts+=1;queue=[tuple(x&mask for x in t)];seen=set(queue);splits=set()
  for v in queue:
   tests+=1
   for j in range(4):
    g=v[k(j,j+1)]
    if g==0:continue
    if g!=mask:
     if g in (yes,yes^mask):return {(1,1)}
     splits.add(min(g,mask^g));continue
    z=list(v)
    for i in set(range(5))-{j,j+1}:
     a,b=k(i,j),k(i,j+1)
     z[a],z[b]=v[a]^v[b],v[a]
    u=tuple(z)
    if u not in seen:seen.add(u);queue.append(u)
  score={(a+c,b+e)for r in splits for a,b in visit(r)for c,e in visit(mask^r)}
  return {p for p in score if not any(q!=p and q[0]<=p[0] and q[1]<=p[1]for q in score)}
 ans=visit(255)
 assert sorted(ans)==list(map(tuple,d['frontier']))
 if not ans:return dict(i=m['i'],subsets=starts,explored=tests,paths=[])
 def replay(world):
  S=[1<<i for i in range(5)];path=[];obs=[]
  def step(j):
   x,y=S[j:j+2];b=sum((world>>i&1)*((x>>u&1)*(y>>v&1)+(x>>v&1)*(y>>u&1)) for i,(u,v) in enumerate(E))%2
   if b:S[j:j+2]=[x^y,x]
   return b
  tree=d['chosen']
  while type(tree)==list:
   word,a,b=tree;forward=[(j,step(j))for j in word]
   reverse=[(j,step(j))for j,r in reversed(forward)if r for _ in range(2)]
   assert S==[1<<i for i in range(5)]
   bit=forward[-1][1];path.append(dict(forward=forward,restore=reverse));obs.append(bit)
   tree=(a^bit) if b==None else (b if bit else a)
  assert tree==world>>2&1
  return dict(world=world,answer=tree,path=path,split=obs)
 ps=list(map(replay,w))
 for x,y in combinations(ps,2):
  for u,v in zip(x['path'],y['path']):
   assert u['forward'][:-1]==v['forward'][:-1]
   if u['forward']!=v['forward']:break
  assert (x['split']==y['split'])==(x['path']==y['path'])
 cnt=tuple(len({str(x['path'])for x in ps if x['answer']==i})for i in (0,1))
 assert cnt in ans and sum(cnt)==d['minimum']
 return dict(i=m['i'],subsets=starts,explored=tests,paths=ps)
if __name__=='__main__':
 data=[audit(m,d)for m,d in zip(get(D/'public.json'),get(D/'exposure.json'))]
 save('paths.json',data)
 print(len(data),sum(x['subsets']for x in data),sum(x['explored']for x in data),sum(len(x['paths'])for x in data))

