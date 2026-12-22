"""Exact transcript/storage tradeoff. Minimize leaf count with at most k initial
behavior classes at any leaf, including extra questions after learning the answer."""
from custody import *
from functools import lru_cache
def opt(d):
 m=prior[d['i']];w=m['menu'];q=m['target']
 if d.get('collision'):return dict(i=d['i'],minimum=[None]*4)
 @lru_cache(None)
 def cuts(rows):
  labels=set(P[w[x]] for x in rows)
  if len(labels)==1:return {}
  src=tuple(w[x]for x in rows)
  queue=deque([(src,())]);seen={src};split={}
  while queue:
   v,wd=queue.popleft()
   for j in range(4):
    g=tuple(view[j][u]for u in v)
    if 0 in g and 1 in g:
     key=tuple(x for x,b in zip(rows,g)if b==g[0])
     split.setdefault(key,(g[0],wd+(j,)))
    elif g[0]:
     t=tuple(jump[j][u]for u in v)
     if t not in seen:seen.add(t);queue.append((t,wd+(j,)))
  return split
 @lru_cache(None)
 def solve(rows,k):
  sizes=[len({P[w[i]]for i in rows if q[i]==b})for b in (0,1)]
  low=sum((c+k-1)//k for c in sizes)
  if low==1:return 1,dict(rows=rows,bit=q[rows[0]])
  best=(99,None)
  for a,(branch,word) in cuts(rows).items():
   b=tuple(i for i in rows if i not in a)
   u,t=solve(a,k);v,r=solve(b,k)
   if u+v<best[0]:best=u+v,dict(word=word,zero=r if branch else t,one=t if branch else r)
   if best[0]==low:break
  return best
 results=[];trees=[]
 def verify(tree,rows,k):
  if 'rows'in tree:
   assert tree['rows']==rows and all(q[i]==tree['bit']for i in rows)
   assert len({P[w[i]]for i in rows})<=k
   return 1
  v=[w[i]for i in rows]
  for j in tree['word'][:-1]:
   assert all(view[j][a]for a in v)
   v=[jump[j][a]for a in v]
  bits=[view[tree['word'][-1]][u]for u in v];assert len(set(bits))==2
  return sum(verify(tree[name],tuple(x for x,b in zip(rows,bits)if b==z),k) for z,name in enumerate(['zero','one']))
 for k in range(1,5):
  rows=tuple(range(8));cnt,t=solve(rows,k);assert verify(t,rows,k)==cnt
  results.append(cnt);trees.append(t)
 assert results[0]==d['profiles'] and results[3]==d['minimum']
 return dict(i=m['i'],minimum=results,plans=trees)
if __name__=='__main__':
 rows=[opt(x)for x in get('custody.json')]
 save('frontier.json',rows)
 for i in range(4):print(i+1,Counter(x['minimum'][i]for x in rows))
 for j in (30,49,63,85):print(j,rows[j]['minimum'])

