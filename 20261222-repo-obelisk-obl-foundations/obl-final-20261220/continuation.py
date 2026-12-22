"""Exact shortest strict public inquiry with a guaranteed final condition, task 85.
A varying split must be the answer or complement. After it every subsequent reply must
be constant within that known answer class. Use physical formal frames for restoration."""
from sources import *
from collections import deque
from itertools import combinations
edges=list(combinations(range(5),2))
m=get(D/'public.json')[85];worlds=m['menu']
qclasses=[tuple(i for i,t in enumerate(m['target']) if t==j) for j in (0,1)]
start=tuple(1<<i for i in range(5))
comp={}
for u in range(1,32):
 for v in range(1,32):
  coeff=sum(1<<i for i,(a,b)in enumerate(edges) if ((u>>a&v>>b)^(v>>a&u>>b))&1)
  comp[u,v]=tuple(bin(w&coeff).count('1')%2 for w in worlds)
def read(s,j,c):return tuple(comp[s[j],s[j+1]][i] for i in c)
def turn(s,j):return s[:j]+(s[j]^s[j+1],s[j])+s[j+2:]
def done(s,c,goal):
 if goal=='restore':return s==start
 return all(all(read(s,j,c))for j in goal)
def finish(s,c,goal,limit):
 queue=deque([(s,())]);seen={s}
 while queue:
  r,w=queue.popleft()
  if done(r,c,goal):return w
  if len(w)==limit:continue
  for j in range(4):
   if all(read(r,j,c)):
    nxt=turn(r,j)
    if nxt not in seen:queue.append((nxt,w+(j,)));seen.add(nxt)
def plan(goal):
 queue=deque([(start,())]);seen={start};out=[];cap=6
 while queue:
  s,prefix=queue.popleft()
  if len(prefix)>=cap:break
  for j in range(4):
   a,b=[read(s,j,c)for c in qclasses]
   if len(set(a))>1 or len(set(b))>1:continue
   if a[0]==b[0]:
    if a[0]:
     t=turn(s,j)
     if t not in seen:queue.append((t,prefix+(j,)));seen.add(t)
    continue
   word=prefix+(j,);tails=[]
   for x,c in enumerate(qclasses):
    t=turn(s,j) if (a,b)[x][0] else s
    r=finish(t,c,goal,cap-len(word))
    if r==None:break
    tails.append(r)
   if len(tails)==2:
    cost=len(word)+max(map(len,tails))
    if cost<cap:out=[];cap=cost
    out.append(dict(first=word,invert=a[0],tail_by_answer=tails))
 assert out
 for d in out:
  for i,x in enumerate(m['target']):
   s=start
   for j in d['first']:
    guard=read(s,j,[i])[0];s=turn(s,j) if guard else s
   assert guard^d['invert']==x
   for j in d['tail_by_answer'][x]:
    assert read(s,j,[i])==(1,);s=turn(s,j)
   assert done(s,[i],goal)
 return dict(goal=goal,depth=cap,witnesses=out)
if __name__=='__main__':
 rows=[plan(k)for k in [[],[1],[2],[1,2],'restore']]
 save('continuation.json',rows)
 for r in rows:print(r['goal'],r['depth'],len(r['witnesses']),r['witnesses'][0])

