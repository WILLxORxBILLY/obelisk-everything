"""Finite public handoffs with explicit information ceilings. No previous program runs."""
from pathlib import Path
from itertools import combinations
from functools import lru_cache
from collections import Counter,deque
import hashlib,json,ast,math
D=Path(__file__).resolve().parent
base=D.parents[1]
old=json.loads((base/'BlindSpots62/joint.json').read_bytes())
r=json.loads((D/'cards.json').read_bytes())
def color(graph):
 # DSATUR with full bounded backtracking
 for n in range(1,len(graph)+1):
  chosen={}
  def visit():
   if len(chosen)==len(graph):return True
   u=max(set(graph)-set(chosen),key=lambda x:(len({chosen[v] for v in graph[x] if v in chosen}),len(graph[x]),-x))
   avoid={chosen[v] for v in graph[u] if v in chosen}
   for j in range(min(n,len(set(chosen.values()))+1)):
    if j not in avoid:
     chosen[u]=j
     if visit():return True
     del chosen[u]
   return False
  if visit():return chosen
def study(i,s,orig):
 V=s['values'];cases=range(s['n'])
 def unpack(x):
  if isinstance(x,ast.Name):return V[x.id]
  assert isinstance(x,ast.List)
  return sum((unpack(z) for z in x.elts),[])
 def extract(k):return list(zip(*unpack(ast.parse(k,mode='eval').body)))
 ds=[(extract(a),extract(b)) for a,b in orig['demands']]
 src=[j['source'] for j in s['judgments'][:s['original']['checks']] if j['mode']=='refute' and j['op']=='covers']
 assert len(ds)==len(src)
 for source,(u,v) in zip(src,ds):
  args=ast.parse(source.split(' ',1)[1],mode='eval').body.args
  assert list(zip(*unpack(args[0])))==u and list(zip(*unpack(args[1])))==v
 pairs=list(combinations(cases,2))
 def conflict(d,x,y):
  a,b=ds[d]
  return a[x]==a[y] and b[x]!=b[y]
 @lru_cache(None)
 def trial(group,limited=True):
  equal={x:{} for x in cases};bad={}
  for x,y in pairs:
   for d in group:
    a,b=ds[d]
    if conflict(d,x,y):bad[x,y]=d
    if limited and a[x]==a[y] and b[x]==b[y]:equal[x][y]=equal[y][x]=d
  parent={}
  for x in cases:
   if x in parent:continue
   parent[x]=x;q=[x]
   for z in q:
    for v in equal[z]:
     if v not in parent:parent[v]=x;q.append(v)
  G={x:set() for x in parent.values()}
  for (x,y),d in bad.items():
   lo,hi=parent[x],parent[y]
   if lo==hi:
    todo=deque([(x,[])]);seen={x}
    while todo:
     a,path=todo.popleft()
     if a==y:return dict(conflict=[x,y,d],chain=path)
     for b,k in equal[a].items():
      if b not in seen:todo.append((b,path+[[a,b,k]]));seen.add(b)
    raise AssertionError
   G[lo].add(hi);G[hi].add(lo)
  z=color(G);code=[z[parent[x]] for x in cases]
  for d in group:
   a,b=ds[d]
   for x,y in pairs:
    if a[x]==a[y]:
     assert code[x]!=code[y] or b[x]==b[y]
     if limited:assert b[x]!=b[y] or code[x]==code[y]
  return dict(label=code,count=len(set(code)),bits=(len(set(code))-1).bit_length())
 full=tuple(range(len(ds)))
 common=trial(full);public=trial(full,False)
 assert public['count']==orig['k']
 assert len(set(orig['clique']))==orig['k']
 for x,y in pairs:
  if any(conflict(d,x,y) for d in full):assert orig['labels'][x]!=orig['labels'][y]
 for x,y in combinations(orig['clique'],2):
  assert any(conflict(d,x,y) for d in full)
 @lru_cache(None)
 def partition(menu):
  if not menu:return (0,0,())
  best=None
  for k in range(len(menu)):
   for b in combinations(menu[1:],k):
    group=(menu[0],)+b
    t=trial(group)
    if 'label' not in t:continue
    count,bits,sets=partition(tuple(j for j in menu if j not in group))
    choice=(count+1,bits+t['bits'],(group,)+sets)
    if best is None or choice<best:best=choice
  return best
 count,bits,groups=partition(full)
 pooled=[tuple(x[0][j] for x in ds) for j in cases]
 targets=[tuple(x[1][j] for x in ds) for j in cases]
 blind=next(([x,y] for x,y in pairs if pooled[x]==pooled[y] and targets[x]!=targets[y]),None)
 assert bool(blind)==(orig['need']>1)
 return dict(study=i,rows=len(cases),demands=orig['demands'],any=public['count'],common=common,groups=[dict(readers=g,**trial(g)) for g in groups],channels=count,bits=bits,pooled_gap=blind,source=s['digest'],sizes=[trial((j,))['count'] for j in full])
if __name__=='__main__':
 data=[study(i,x,y) for i,(x,y) in enumerate(zip(r,old),1)]
 k=Counter(x['channels'] for x in data)
 ans=dict(channels=k,total=sum(x['channels'] for x in data),demands=sum(len(x['demands']) for x in data),bits_scoped=sum(x['bits'] for x in data),cells=Counter((bool(x['pooled_gap']),x['channels']>1) for x in data),unrestricted=math.prod(x['any'] for x in data),different=[x['study'] for x in data if 'count' in x['common'] and x['common']['count']!=x['any']])
 ans['cells']={str(k):v for k,v in ans['cells'].items()}
 print(ans);print([(x['study'],x['channels'])for x in data if x['channels']>1])
 (D/'privacy.json').write_text(json.dumps(dict(stats=ans,studies=data),indent=1)+'\n')
