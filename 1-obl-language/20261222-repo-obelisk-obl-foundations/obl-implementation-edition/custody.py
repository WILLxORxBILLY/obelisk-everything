"""New study of conditional private acquisition after the public phase. No old code invoked."""
from pathlib import Path
from itertools import combinations,product
from functools import lru_cache
import json,collections
D=Path(__file__).resolve().parent
F=D.parent/'obl-final-20261220'
def load(n):return json.loads((F/(n+'.json')).read_bytes())
edges=list(combinations(range(5),2))
def bit(w,x,y):
 if x==y:return 0
 return w>>edges.index(tuple(sorted((x,y))))&1
def step(w,j):
 b=bit(w,j,j+1)
 if not b:return 0,w
 # Rebuild the entire alternating form on the new coordinate basis.
 a=[(k,) for k in range(5)]
 a[j],a[j+1]=(j,j+1),(j,)
 return 1,sum((sum(bit(w,x,y) for x in a[u] for y in a[v])%2)<<i for i,(u,v) in enumerate(edges))
moves=[[step(w,j) for j in range(4)] for w in range(1024)]
def run(w,path):
 bits=[]
 for j in path:
  b,w=moves[w][j];bits.append(b)
 return tuple(bits),w
# Coarsest stable partition, seeded by empty observation, then by all guarded replies.
cls=[0]*1024
while True:
 ids={};c=[ids.setdefault(key,len(ids)) for key in (tuple((b,cls[v]) for b,v in row) for row in moves)]
 if c==cls:break
 cls=c
assert len(set(cls))==788
@lru_cache(None)
def win(B,d):
 # Branches are sorted tuples of distinct behavioral representatives.
 if len(B)==1:return ()
 if len(B)>2**d:return None
 for j in range(4):
  children=tuple(tuple(moves[w][j][1] for w in B if moves[w][j][0]==b) for b in [0,1])
  trees=[win(sub,d-1) if sub else () for sub in children]
  if None not in trees:return (j,*trees)
 return None
def opt(B):
 B=tuple(dict((cls[w],w) for w in B).values())
 for d in range(24):
  t=win(B,d)
  if t is not None:return d,t
 raise AssertionError(B)
def trace(w,t):
 path=[];obs=[]
 while t:
  j=t[0];path.append(j);b,w=moves[w][j];obs.append(b);t=t[1+b]
 return dict(steps=path,replies=obs,depth=len(path))
def fixed(B):
 # One schedule, conditioned on the public answer. Segregate by availability.
 for d in range(14):
  for seq in product(range(4),repeat=d):
   by={}
   for w in B:
    code,_=run(w,seq)
    if by.setdefault(code,cls[w])!=cls[w]:break
   else:return list(seq)
 raise AssertionError(B)
def study():
 rows=[];strict=load('selection');prior=load('public')
 for a in strict:
  i=a['i'];W=prior[i]['menu'];q=[bit(w,0,3) for w in W]
  for word in a['words']:
   T,V=zip(*(run(w,word) for w in W))
   assert len(set(T))==len(set(zip(T,q)))==2
   subsets=[[v for y,v in zip(q,V) if y==b] for b in (0,1)]
   plans=[opt(tuple(B)) for B in subsets]
   lookup=[trace(v,plans[y][1]) for y,v in zip(q,V)]
   assert len(set((y,tuple(t['replies'])) for y,t in zip(q,lookup)))==len(set(cls[v] for v in V))
   # Separate constant duration (time is public) and fixed schedule (requests visible) assumptions.
   r=dict(task=i,public=word,answers=q,checkpoints=V,profileCount=len(set(cls[v] for v in V)),depths=[x[0] for x in plans],worst=max(x[0] for x in plans),trees=[p[1] for p in plans],traces=lookup)
   if i==85:
    r['fixedByAnswer']=[fixed(B) for B in subsets]
    for j in range(2):
     assert all(t['depth']<=r['depths'][j] for y,t in zip(q,lookup) if y==j)
    if word==[1,2]:
     packet=load('Task85');h=load('handoff85')
     assert packet['formulation']['X']['worldOrder']==W and list(V)==h['table']
     for idx,(y,t) in enumerate(zip(q,lookup)):
      assert h['records'][idx][0]==y
      t['label']=h['records'][idx][1:];t['origin']=W[idx]
      t['future']=[list(moves[V[idx]][j]) for j in range(4)]
   rows.append(r)
 out={'profiles':len(set(cls)),'menuCount':len(set(r['task'] for r in rows)), 'orderCount':len(rows),'rows':rows}
 print(out['menuCount'],len(rows),collections.Counter(r['worst'] for r in rows))
 for r in rows:
  if r['task']==85:print(r['public'],r['depths'],r['fixedByAnswer'],[(t['steps'],t['replies']) for t in r['traces']])
 (D/'custody.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
if __name__=='__main__':study()

