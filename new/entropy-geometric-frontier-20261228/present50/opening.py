"""All charged binary decision trees loading an exact optimal address on S."""
from functools import lru_cache
from collections import Counter
from operator import itemgetter
from pathlib import Path
import json,sys
sys.path.insert(0,'../floor48')
from charge import B,M,I,turn
assert __debug__
D=json.loads(Path('carry.json').read_text())
S=D['S']
R={a:sum(B(a,i)<<i for i in S)for a in M}
P=[sum(1<<x for x in D['spaces'][i]if x)for i in D['spreads'][D['opening']]]
A=sum(P)
# The stabilizer of the opening partition acts transitively on charged readers.
start=D['opening'];F=[bytes(turn(i,x)for x in range(256))for i in I]
rep={start:bytes(range(256))}
q=[start]
for i in q:
 for k,j in enumerate(D['spreadNext'][i]):
  if j not in rep:q.append(j);rep[j]=rep[i].translate(F[k])
assert len(q)==1920
inv={j:bytes(sorted(range(256),key=t.__getitem__)) for j,t in rep.items()}
gens={rep[i].translate(F[k]).translate(inv[j])for i in q for k,j in enumerate(D['spreadNext'][i])}
charged={1};queue=[1]
for x in queue:
 for g in gens:
  if g[x]not in charged:charged.add(g[x]);queue.append(g[x])
print('Opening stabilizer. Charged orbit',len(charged))
assert charged==set(M)
# For a fixed first bit, use only a subgroup fixing its reader.
left={g for g in gens if g[1]==1}
seen={1};reps=[]
for a in M:
 if a in seen:continue
 seen.add(a);reps.append(a);todo=[a]
 for x in todo:
  for g in left:
   if g[x]not in seen:seen.add(g[x]);todo.append(g[x])
print('Valid representatives at the second read',reps)
# Stabilize the first two readers. A subgroup suffices for pruning.
third={}
for i in reps:
 rep={i:bytes(range(256))};queue=[i]
 for x in queue:
  for g in left:
   y=g[x]
   if y not in rep:rep[y]=rep[x].translate(g);queue.append(y)
 inv={j:bytes(sorted(range(256),key=t.__getitem__)) for j,t in rep.items()}
 fix={rep[x].translate(g).translate(inv[g[x]])for x in rep for g in left}
 seen=set();reps3=[]
 for a in M:
  if a in seen:continue
  seen.add(a);reps3.append(a);todo=[a]
  for x in todo:
   for g in fix:
    if g[x]not in seen:seen.add(g[x]);todo.append(g[x])
 for x in (R[1],A^R[1]):
  for y in (R[i],A^R[i]):third[x&y]=reps3
 print('Third representatives after',i,len(reps3))
def splits(X):
 once=set()
 T=[1]if X==A else reps if X in (R[1],A^R[1]) else third.get(X,M)
 for a in T:
  u=X&R[a];v=X^u
  if u and v and min(u,v)not in once:
   once.add(min(u,v));yield a,u,v
def stop(X):return any(X&m==X for m in P)
# Each score gives singleton count, negative information product, path total,
# number of leaves and maximum depth, in the priority order selected below.
orders=[[0,1,2,3,4],[1,0,2,3,4],[2,0,1,3,4],[3,0,1,2,4],[4,0,1,2,3]]
def merge(v,w,n):
 return v[0]+w[0],-v[1]*w[1],v[2]+w[2]+n,v[3]+w[3],1+max(v[4],w[4])
key=[itemgetter(*o)for o in orders]
@lru_cache(None)
def dp(X,d):
 n=X.bit_count()
 if stop(X):return ((int(n==1),-n**n,0,1,0),)*5
 if not d:return None
 best=[None]*5
 for a,u,v in splits(X):
  b,c=dp(u,d-1),dp(v,d-1)
  if b is None or c is None:continue
  for j in range(5):
   score=merge(b[j],c[j],n)
   if best[j]is None or key[j](score)<key[j](best[j]):best[j]=score
 return tuple(best)if best[0]is not None else None
def build(X,d,j):
 if stop(X):return {'label':next(i for i,p in enumerate(P)if X&p==X)}
 for a,u,v in splits(X):
  b,c=dp(u,d-1),dp(v,d-1)
  if b and c and merge(b[j],c[j],X.bit_count())==dp(X,d)[j]:
   return {'actor':a,'hit':build(u,d-1,j),'miss':build(v,d-1,j)}
 raise AssertionError
def check(tree,target):
 leaves={};total=0;actors=set()
 for x in S:
  w=tree;path=''
  while 'actor'in w:
   a=w['actor'];assert a in M
   actors.add(a);b=B(a,x)
   path+=str(b);w=w['hit'if b else 'miss']
  assert w['label']==D['tags'][str(x)]
  total+=len(path);leaves.setdefault(path,[]).append(x)
 sizes=Counter(map(len,leaves.values()))
 product=1
 for n,v in sizes.items():product*=n**(v*n)
 score=sizes[1],-product,total,len(leaves),max(map(len,leaves))
 assert score==target
 print('Witness',score,'leaf histogram',sorted(sizes.items()),'actors used',len(actors))
 return dict(tree=tree,leaves=leaves,actors=sorted(actors),score=[sizes[1],str(product),*score[2:]])
out={}
for cap in [7,8]:
 o=dp(A,cap)
 print('Read cap',cap,'fewest singletons',o[0][0],'largest information product',-o[1][1],
       'least total reads',o[2][2],'minimum transcripts',o[3][3],'minimum depth',o[4][4])
 assert o[0]==o[3] and o[1]==o[2]
 out['singles'+str(cap)]=check(build(A,cap,0),o[0])
 if cap==7:out['entropy']=check(build(A,cap,1),o[1])
assert dp(A,8)[0]==(30,-2**110*3**3,855,80,8)
assert dp(A,7)[0]==(36,-2**116*3**3,849,80,7)
assert dp(A,7)[1]==dp(A,8)[1]==(48,-2**112*7**7,836,81,7)
assert dp(A,8)[4][4]==7
assert [dp(x,7)[0][0]for x in [R[1],A^R[1]]]==[14,16]
print('At first hit and first miss the respective singleton lower bounds are 14 and 16.')
print('Cached subproblems',dp.cache_info().currsize)
Path('opening.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
# Every first-branch swap creates at least one invalid exposed path.
for which,w in out.items():
 tree=w['tree'];bad=0
 for x in S:
  node=tree['miss'if B(tree['actor'],x)else 'hit']
  while 'actor'in node:node=node['hit'if B(node['actor'],x)else 'miss']
  bad+=node['label']!=D['tags'][str(x)]
 assert bad
 print(which,'wrong labels after exchanging the first branches',bad)
