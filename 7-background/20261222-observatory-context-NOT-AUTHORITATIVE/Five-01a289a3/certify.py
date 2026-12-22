from square import *
from itertools import combinations,permutations
def row(i):
 x=i//13824;z=i//576%24;y=i//24%24;w=i%24
 return (M[24*x+y],M[24*x+w],M[24*(z//4)+(y^(z%4))],M[24*(z//4)+(w^(z%4))])
def agree(i,j,l,r):
 return not any((x^y)&m for x,y,m in zip(row(i),row(j),(L[l],3,0x705a0,R[r])))
def verify():
 H=json.load(open('triangle-core.json'));proof=[]
 for triple,vertices in H:
  edges=list(combinations(vertices,2))
  for labels in permutations(triple):
   K=[next((i for i in range(16) if agree(x,y,i,r)),None) for (x,y),r in zip(edges,labels)]
   if None not in K:break
  else:raise AssertionError('missing triangle')
  proof.append([[x,y,l,r] for (x,y),l,r in zip(edges,K,labels)])
 Path('triangles-witness.json').write_text(json.dumps(proof,indent=1))
 for ij,(l,r) in json.load(open('square.json'))['clique'].items():
  assert agree(*json.loads(ij),l,r)
 print('K4 verified and triangles verified:',len(H),proof[0])
 # universal 4 literal repair and core lower bound via hitting sets
 d=[sum((x^y)<<(64*j) for j,(x,y) in enumerate(zip(row(a),row(b)))) for tri in proof for a,b,l,r in tri]
 print('number of R indices',len(set(r for tri in proof for a,b,l,r in tri)))
 if not Path('core28.json').exists():
  Path('core28.json').write_bytes((src.parent/'core.json').read_bytes())
 def code(t):
  x,z,d,y,h,w,k=t
  return ((x*24+4*z+d)*24+4*y+h)*24+4*w+k
 ds=[]
 for a,c,u,v in json.load(open('core28.json')):
  i,j=code(u),code(v);assert i!=j and agree(i,j,a,c)
  ds.append(sum((x^y)<<(64*b) for b,(x,y) in enumerate(zip(row(i),row(j)))))
 def cover(D,k):
  if not D:return True
  if not k:return False
  m=min(D,key=lambda x:bin(x).count('1'))
  if k==1:
   for d in D:m&=d
   return bool(m)
  while m:
   t=m&-m;m-=t
   if cover([d for d in D if not d&t],k-1):return True
  return False
 assert len(ds)==28 and not cover(ds,3) and all(d&0xa3 for d in ds)
 print('28 collisions exclude all common triples of literal probes')
if __name__=='__main__':verify()
