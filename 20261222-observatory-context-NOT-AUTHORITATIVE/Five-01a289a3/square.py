from itertools import permutations,combinations,product
from collections import Counter
from pathlib import Path
import json,hashlib
src=Path('../location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/cover.json')
p=Path('menus.json')
if not p.exists():
 l,r,_=json.loads(src.read_text());p.write_text(json.dumps(dict(L=l,R=r,source=str(src),sha256=hashlib.sha256(src.read_bytes()).hexdigest())))
inputs=json.loads(p.read_text());L,R=inputs['L'],inputs['R']
assert (len(L),len(R))==(16,180)
P=list(permutations(range(4)))[:6]
def table(a,b,d):
 return sum(1<<(16*i+4*j+(u^v^d)) for i,u in enumerate(P[a]) for j,v in enumerate(P[b]))
M=[table(*q) for q in product(range(6),range(6),range(4))]
def clash(masks):
 return [(x,y,[i for i,m in enumerate(masks) if not (M[x]^M[y])&m]) for x,y in combinations(range(144),2) if any(not (M[x]^M[y])&m for m in masks)]
def bridge(u,v):
 x,y,t=u//24,u//4%6,u%4
 z,w,h=v//24,v//4%6,v%4
 for k in range(4):
  d=h^k
  yield (M[x*24+w*4+k]&3,M[z*24+y*4+(d^t)]&0x705a0),((x*24+z*4+d)*24+y*4+t)*24+w*4+k
def col(u):return 2*bool(M[u]&3)+bool(M[u]&160)
def xy(i):return (i//13824)*24+i//24%24
def check():
 ls,rs=clash(L),clash(R)
 print(len(ls),len(rs),flush=True)
 # Index actual compatible complete states by opposite edge types
 out={}; G=set();edgepanels={};masks=Counter();count=Counter();panel=[set() for _ in range(2880)]
 from functools import lru_cache
 b=lru_cache(None)(lambda x,z:dict(bridge(x,z)))
 for x,y,left in ls:
  for z,w,right in rs:
   for a,c in ((z,w),(w,z)):
    u,v=b(x,a),b(y,c)
    for val in u.keys() & v.keys():
     i,j=sorted([u[val],v[val]])
     assert col(x)!=col(y)
     G.add((i,j))
     if i in [34,36511,33214,78430] and j in [34,36511,33214,78430]:edgepanels[str([i,j])]=[left[0],right[0]]
     for h in left:
      for g in right:
       panel[180*h+g].add((x,y))
       count[180*h+g]+=1
 print(len(G),sum(count.values()),len(count),len(edgepanels))
 assert len(edgepanels)==6
 for edges in panel:
  masks[tuple(sorted(set(col(x)^col(y) for x,y in edges)))]+=1
 print(masks)
 return panel,dict(unique=len(G),instances=sum(count.values()),clique=edgepanels,masks={str(k):v for k,v in masks.items()})
if __name__=='__main__':
 panel,out=check()
 Path('panels.json').write_text(json.dumps([sorted(t) for t in panel]))
 Path('square.json').write_text(json.dumps(out,indent=2))
