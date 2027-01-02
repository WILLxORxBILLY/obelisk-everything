"""Uniform search within the stated nine relative inputs. No free nonlinear writer."""
from core import *
def rank3(rows):
 piv={}
 for row in rows:
  x=list(row)
  while any(x):
   k=next(i for i,b in enumerate(x) if b)
   if k not in piv:piv[k]=[(z*x[k])%3 for z in x];break
   x=[(a-x[k]*b)%3 for a,b in zip(x,piv[k])]
 return len(piv)
def bits(m):return [i for i in range(9)if m>>i&1]
def eq(a,b,c):
 return sum(1<<i for i in range(9)if (a*(i//3)+b*(i%3)+c)%3==0)
def check_compiler():
 # u and v are y-x and z-x. Normalize x=0 by cyclic color shift.
 R=[list(ten[x])for x in H[:9]]
 assert all(ten[x]==tuple((v+x[0])%3 for v in R[3*((x[1]-x[0])%3)+(x[2]-x[0])%3])for x in H)
 rows=[[1,i//3,i%3]+r for i,r in enumerate(R)]
 assert rank3(rows)==rank3([a[:3]+[a[5],a[9]] for a in rows])==5
 fits=set()
 for m in range(1,512):
  t=[rows[i]for i in bits(m)]
  if rank3(t)==rank3([a[:3]for a in t]):fits.add(m)
 assert len(fits)==126 and max(m.bit_count()for m in fits)==4
 assert {3,176,332}<=fits and (3|176|332)==511
 lines={eq(*t)for t in product(range(3),repeat=3) if any(t[:2])}
 assert len(lines)==12 and not fits&lines
 s=eq(0,1,0);a=eq(1,0,0);b=eq(1,1,0)
 leaves=[s&a,s&~a,~s&b,511&~s&~b]
 assert leaves==[1,72,160,278]and set(leaves)<=fits
 # Simultaneous term synthesis, one node per ordered pair actually used.
 # Live list starts with origin, origin+1, y, z. Other two inputs
 # are never taken for free: origin+1 requires a phase reference.
 book={}
 for m in leaves:
  D=bits(m);cols=[tuple(z for _ in D) for z in (0,1)]+[tuple(i//3 for i in D),tuple(i%3 for i in D)]
  recipes={}
  live=list(dict.fromkeys(cols))
  src={v:cols.index(v)for v in live}
  for u in live:
   for v in live[:]:
    t=turn(u,v)
    if t not in live:live.append(t);recipes[t]=(u,v)
  nodes=[]
  def ref(x):
   if x in src:return src[x]
   u,v=recipes[x];pair=[ref(u),ref(v)]
   src[x]=len(nodes)+4;nodes.append(pair);return src[x]
  outs=[ref(tuple(R[i][j]for i in D))for j in range(10)]
  book[m]=dict(nodes=nodes,out=outs,cases=D)
 for x in H:
  w,y,z=x[:3]
  m=(1 if y==w else 72) if z==w else (160 if (-y-z)%3==w else 278)
  v=[w,(w+1)%3,y,z]
  for i,j in book[m]['nodes']:v.append((-v[i]-v[j])%3)
  assert tuple(v[i] for i in book[m]['out'])==ten[x]
 save('evidence/compiler.json',book)
 print('chart masks and shared turn counts',[(m,len(book[m]['nodes']))for m in leaves])
 # Uniform three-to-four extension, constants allowed. Search shortest term.
 q=[tuple(x[i]for x in H)for i in range(3)]+[(i,)*27 for i in range(3)]
 t=tuple(x[3]for x in H)
 assert t not in q and all(turn(a,b)!=t for a,b in product(q,repeat=2))
 assert all(turn(turn(a,b),c)!=t for a,b,c in product(q,repeat=3))
 # Complete reduced search on affine term values. Each distinct term is paid once.
 F={frozenset(q)}
 for k in range(1,4):
  F={S|{turn(a,b)}for S in F for a,b in combinations(S,2) if turn(a,b) not in S}
  assert all(t not in S for S in F)
 assert turn(q[4],turn(q[3],turn(q[1],turn(q[0],q[2]))))==t
 print('fourth charge from three and oriented constants: exactly 4 term writes')
if __name__=='__main__':check_compiler()
