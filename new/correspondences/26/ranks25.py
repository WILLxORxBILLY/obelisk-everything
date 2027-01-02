"""Coefficient proof over F2. Independent affine search at the threshold."""
from itertools import product
from collections import Counter
def rows(n,d=2):
 V=[[[{0:1} if i==j else {} for j in range(d)]for i in range(d)]]
 for _ in range(n):
  R=[]
  for b in [0,1]:
   for M in V:
    W=[[{} for _ in range(d)]for _ in range(d)]
    for i in range(d):
     for j in range(d):
      for k in range(d):
       if d>2 and b==0 and i!=k:continue
       for a,c in M[k][j].items():
        p=a+(1<<(4*(d*d*b+d*i+k)))
        W[i][j][p]=W[i][j].get(p,0)+c
    R.append(W)
  V=R
 D={}
 for h,M in enumerate(V):
  for i in range(d):
   for j in range(d):
    for a,c in M[i][j].items():
     D.setdefault((i,j,a),{})[h]=c
 return sorted(set(tuple(sorted(x.items()))for x in D.values()))
def aff(n,k=0,W=(0,),piv=0):
 free=((1<<n)-1)^piv
 yield W,free
 for j in range(k,n):
  a=1<<j
  s=free&(a-1)
  while True:
   v=s|a
   yield from aff(n,j+1,W+tuple(w^v for w in W),piv|a)
   if not s:break
   s=(s-1)&free&(a-1)
def columns(n,d=2):
 R=rows(n,d)
 D=[0]*(2**n)
 for i,row in enumerate(R):
  for j,c in row:D[j]|=(c%2)<<i
 return D
def prove(n,d=2):
 D=columns(n,d)
 piv={};kernel=[]
 for i,z in enumerate(D):
  mask=1<<i
  while z:
   t=z.bit_length()
   if t not in piv:
    piv[t]=(z,mask)
    break
   v,m=piv[t];z^=v;mask^=m
  else:kernel.append(mask)
 assert len(piv)+len(kernel)==1<<n
 print('D',d,'slots',n,'rank',len(piv),'nullity',len(kernel))
 if d>2:
  assert len(kernel)==(0 if n==8 else 6)
  v=[0]
  for w in kernel:v += [w^x for x in v]
  print(sorted(Counter(x.bit_count() for x in v[1:]).items()))
  for x in v[1:]:
   if x.bit_count().bit_count()!=1:continue
   W=[i for i in range(1<<n)if x>>i&1]
   assert any(not(x>>(a^b^W[0])&1)for a in W for b in W)
  return
 if n<5:assert not kernel
 if n==5:
  assert len(kernel)==2
  for a in [*kernel,kernel[0]^kernel[1]]:
   W=[i for i in range(32) if a>>i&1]
   assert len(W) in [6,12]
   print(len(W),*(format(i,'05b') for i in W))
 if n in (5,6):
  C=Counter();total=0
  for W,free in aff(n):
   s=free
   while True:
    total+=1
    v=0
    for w in W:v^=D[s^w]
    if not v:
     C[len(W)]+=1
     print('allowed mod 2',len(W),*(format(s^w,'0%db'%n)for w in W))
    if not s:break
    s=(s-1)&free
  print(total,'nonempty affine spaces')
  if n==5:assert not C
  else:assert C=={4:1,8:1,16:1}
def schedule(x,y,z):return (x,y,1-x,z,1-y,1-z)
def formal():
 # independent generic 2x2 word expansion, exact signed integer coefficients
 coeff=Counter()
 for h in product([0,1],repeat=3):
  w=schedule(*h)
  for idx in product([0,1],repeat=7):
   terms=tuple(sorted(zip(w,idx[1:],idx[:-1])))
   coeff[idx[0],idx[-1],terms]+=(-1)**sum(h)
 assert not any(coeff.values())
 print(len(coeff),'generic matrix monomial coefficients vanish over Z')
if __name__=='__main__':
 for n in range(7):prove(n)
 formal()
 for n in range(8,10):prove(n,3)
