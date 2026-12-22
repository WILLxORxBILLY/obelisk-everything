"""Exact profile accounting by forward refinement on every five-slot form, plus distinguishing words."""
from exposure import *
def rank(rows):
 d={};return [d.setdefault(r,len(d))for r in rows]
history=[[0]*1024]
while True:
 old=history[-1]
 new=rank(tuple((view[j][w],old[jump[j][w]])for j in range(4))for w in range(1024))
 if old==new:break
 history.append(new)
P=history[-1]
print('profiles', [len(set(h))for h in history])
for j in range(4):
 assert len(set(zip(P,(P[jump[j][w]]for w in range(1024)))))==len(set(P))
 assert all(jump[j][jump[j][jump[j][w]]]==w for w in range(1024))
def sep(a,b):
 if P[a]==P[b]:return None
 h=next(i for i,z in enumerate(history)if z[a]!=z[b])
 for j in range(4):
  if view[j][a]!=view[j][b]:return [j]
  if history[h-1][jump[j][a]]!=history[h-1][jump[j][b]]:
   return [j]+sep(jump[j][a],jump[j][b])
 raise ValueError()
def entry(i,m,d,run):
 a=m['menu'];p=[P[w]for w in a];q=m['target']
 r=dict(i=i,start=rank(p),profiles=len(set(p)),qCounts=[len({u for u,b in zip(p,q) if b==k})for k in (0,1)],minimum=d['minimum'])
 if not run['paths']:
  r['collision']=next(([a[x],a[y]]for x,y in combinations(range(8),2)if p[x]==p[y]and q[x]!=q[y]),None)
  return r
 trace=[tuple(z['split'])for z in run['paths']]
 # Examine the actual formal table just after the last answer, before its final inverse.
 end=[]
 for z in run['paths']:
  w=z['world']
  for h,part in enumerate(z['path']):
   for j,b in part['forward']+(part['restore'] if h+1<len(z['path'])else []):
    assert view[j][w]==b
    w=jump[j][w]
  end.append(w)
 assert rank(zip(trace,[P[w]for w in end]))==rank(p)
 aux=[None]*len(a);counts=[]
 for t in sorted(set(trace)):
  group=[j for j,u in enumerate(trace) if t==u]
  code=rank([P[end[j]]for j in group]);counts.append(len(set(code)))
  for j,c in zip(group,code):aux[j]=c
 assert sum(counts)==len(set(p)) and rank(zip(trace,aux))==rank(p)
 extra=next((dict(rows=[x,y],worlds=[a[x],a[y]],post=[end[x],end[y]],word=sep(end[x],end[y]))for x,y in combinations(range(8),2)if trace[x]==trace[y] and p[x]!=p[y]),None)
 r.update(aux=aux,perTrace=counts,additional=max(counts),after=end,trace=rank(trace),extra=extra)
 return r
if __name__=='__main__':
 data=[entry(i,m,d,p)for i,(m,d,p)in enumerate(zip(prior,get('exposure.json'),get('paths.json')))]
 for k in ['strict','more','impossible']:
  rows=[x for x in data if ('impossible'if x['minimum']==None else 'strict'if x['minimum']==2 else 'more')==k]
  print(k,len(rows),Counter(x['profiles']for x in rows),Counter(x.get('additional')for x in rows),sum(bool(x.get('collision'))for x in rows))
 print(data[85]);save('custody.json',data)

