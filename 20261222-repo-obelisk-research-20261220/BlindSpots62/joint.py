import re,sys,json,math,collections,itertools
from pathlib import Path
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
def solve(G,k):
 c={}
 def rec():
  if len(c)==len(G):return True
  x=max((x for x in G if x not in c),key=lambda x:(len({c[t]for t in G[x] if t in c}),len(G[x]),-x))
  for i in range(min(k,len(set(c.values()))+1)):
   if all(c.get(y)!=i for y in G[x]):
    c[x]=i
    if rec():return True
    del c[x]
  return False
 if rec():return [c[i]for i in G]
def study(i):
 src=Path(f'../Pass62/studies/{i}.obl').read_text()
 v,r=kernel.run(src,'.')
 def names(s):
  a=[]
  for key in re.findall(r'\w+',s):
   if isinstance(v[key][0],list):a+=names(re.search(r'read\s+'+key+r'\s*=\s*\[([^]]+)\]',src)[1])
   else:a.append(key)
  return a
 def vals(s):return list(zip(*(v[t]for t in names(s))))
 pairs=re.findall(r'^\s*refute\s+covers\(\s*(\[[^]]+\]|\w+)\s*,\s*(\[[^]]+\]|\w+)\s*\)',src,re.M)
 n=len(vals(pairs[0][0]))
 G={j:set()for j in range(n)}
 costs=[];extra=[]
 for a,b in pairs:
  x,y=vals(a),vals(b)
  assert len(x)==len(y)==n
  costs.append(max(len({t for s,t in zip(x,y)if s==w})for w in set(x)))
  for j,h in itertools.combinations(G,2):
   if x[j]==x[h] and y[j]!=y[h]:G[j].add(h);G[h].add(j)
  extra.append('prove covers(['+','.join(names(a)+['sharedLabel'])+'],'+b+')')
 for k in range(max(costs),n+1):
  c=solve(G,k)
  if c:break
 assert len(set(c))==k and all(c[j]!=c[h] for j in G for h in G[j])
 def clique(u,k):
  if not k:return []
  while len(u)>=k:
   j=min(u);u.remove(j);q=clique(u&G[j],k-1)
   if q!=None:return [j]+q
 w=clique(set(G),k)
 panel=sorted({key for a,b in pairs for key in names(a)})
 obs=list(zip(*(v[x]for x in panel)))
 blind=next(([j,h] for j in G for h in sorted(G[j]) if obs[j]==obs[h]),None)
 goal='['+','.join(panel)+']'
 extra.append(('refute' if blind else 'prove')+' covers('+goal+',sharedLabel)')
 if not blind:
  # Independent cells assigned identical readings may need colors merged.
  assert all(obs[j]!=obs[h] or c[j]==c[h] for j in G for h in G)
 targets=sorted({key for a,b in pairs for key in names(b)})
 full=list(zip(*(v[x]for x in targets)))
 fibres={}
 acquire=[]
 for o,t in zip(obs,full):
  d=fibres.setdefault(o,{})
  acquire.append(d.setdefault(t,len(d)))
 need=max(map(len,fibres.values()))
 assert (need>1)==bool(blind)
 extra.extend([kernel.col('acquired',acquire),'prove covers(['+','.join(panel+['acquired'])+'],['+','.join(targets)+'])','prove covers(['+','.join(panel+targets)+'],acquired)'])
 extra.append('prove covers(['+','.join(panel+['acquired'])+'],sharedLabel)')
 code=src.rstrip()+'\n'+kernel.col('sharedLabel',c)+'\n'+'\n'.join(extra)+'\n'
 receipt=kernel.run(code,'.')[1]
 Path(f'models/{i}.obl').write_text(code)
 return dict(need=need,targets=targets,panel=panel,blind=blind,study=i,demands=pairs,costs=costs,k=k,labels=c,clique=w,edges=[[j,h]for j in G for h in sorted(G[j]) if j<h],original=r,receipt=receipt)
Path('models').mkdir(exist_ok=True)
A=[study(i)for i in range(1,63)]
assert sum(len(a['costs'])for a in A)==175
Path('joint.json').write_text(json.dumps(A,indent=1))
for f in [lambda a:a['costs'][0],lambda a:max(a['costs']),lambda a:a['k']]:
 z=list(map(f,A));print(collections.Counter(z),sum(z),math.prod(z),(math.prod(z)-1).bit_length())
for a in A:
 if a['k']>a['costs'][0] or not a['clique']:print(a['study'],a['costs'],a['k'],a['clique'])
