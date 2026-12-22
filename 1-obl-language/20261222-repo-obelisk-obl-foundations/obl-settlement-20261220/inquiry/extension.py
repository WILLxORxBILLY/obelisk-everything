"""Post-score analysis only. Exact separation lengths and restoring constructions."""
from solve import D,generate,partition,contact,pooled,answer
from functools import lru_cache
from collections import Counter
import json,itertools
tasks=json.loads((D/'tasks.json').read_bytes());assert tasks==generate(json.loads((D/'seed.json').read_bytes()))
hist=partition()
assert len(hist[-1])==1024
for x in range(1024):
 for a in range(4):
  y=x
  for _ in range(3):y=contact(y,a)[1]
  assert y==x
def split(data,a):
 b=[[],[]]
 for w,l in data:
  t,y=contact(w,a);b[t].append((y,l))
 return tuple(sorted(b[0])),tuple(sorted(b[1]))
def LB(data):
 d=0
 for (x,l),(y,m) in itertools.combinations(data,2):
  if l!=m:
   k=next((i for i,p in enumerate(hist) if p[x]!=p[y]),1000)
   d=max(d,k)
 return d
def solve(task):
 root=tuple(sorted((x,answer(x)) for x in task));lower=LB(root)
 if lower==1000:return dict(bound='unbounded obstruction')
 @lru_cache(None)
 def rec(data,d):
  if not data:return 0
  l=LB(data)
  if l==0:return data[0][1]
  if d<l:return None
  for i in range(4):
   x,y=split(data,i)
   if x==data or y==data:continue
   if LB(x)>=d or LB(y)>=d:continue
   t=rec(x,d-1)
   if t is None:continue
   u=rec(y,d-1)
   if u is not None:return [i,t,u]
  return None
 for depth in range(lower,3*lower*(len(task)-1)+1):
  v=rec(root,depth)
  if v is not None:
   checked=[]
   for w in task:
    x=w;f=v;d=0
    while type(f)!=int:
     b,x=contact(x,f[0]);f=f[1+b];d+=1
    assert f==answer(w)
    checked.append(d)
   assert max(checked)==depth
   return dict(bound=lower,depth=depth,tree=v,search=rec.cache_info().misses)
 raise AssertionError('upper bound')
out=[solve(t) for t in tasks];sc=json.loads((D/'scores.json').read_bytes())
for x,y in zip(out,sc['audit']):
 assert (x.get('depth',99)<=5)==('traces' in y)
 assert ('depth' not in x)==('forever_pair' in y)
def classes(obs):
 d={}
 for x in range(1024):
  if pooled(x)==obs:d.setdefault(hist[-1][x],set()).add(answer(x))
 return [len(d),sum(len(t)==2 for t in d.values())]
ans=dict(full_class_and_mixed_counts=[classes(j) for j in range(16)],tasks=out)
print(Counter((x['bound'],x.get('depth')) for x in out),ans['full_class_and_mixed_counts'])
(D/'depth.json').write_text(json.dumps(ans,separators=(',',':'))+'\n')

