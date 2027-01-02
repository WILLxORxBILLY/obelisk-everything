"""Exact certificates for the four-question adversary, arbitrary positive real weights."""
from battery import *
def bits(x):return [(x>>i)&1 for i in range(4)]
def orbit(S):
 for perm in it.permutations(range(4)):
  row=[sum((x>>a&1)<<i for i,a in enumerate(perm))for x in range(16)]
  for a in S:yield tuple(sorted(row[x^a] for x in S))
def key(S):return sum(1<<(x-1) for x in S if x)
def exact_simplex(S):
 # Each requested mass is 1/2 or (1+/-1/sqrt(j))/2, j=2,3.
 # Bound 1/sqrt(j) by exact millionths. No floating point witness.
 A=sp.Matrix([bits(x) for x in S[1:]])
 assert A.det()
 V=A.inv()
 scale=10**6
 def interval(k):
  if k==0:return (Q(1,2),Q(1,2))
  z=math.isqrt(scale**2//abs(k))
  assert z*z*abs(k)<scale**2<(z+1)**2*abs(k)
  return tuple(sorted(Q(scale+int(np.sign(k))*u,2*scale)for u in (z,z+1)))
 lut={k:interval(k) for k in (0,-3,3,-2,2)}
 for choices in it.product(lut,repeat=4):
  lam=[]
  for j in range(4):
   w=[Q(V[i,j]) for i in range(4)]
   lam.append([sum(a*lut[k][h^(a<0)] for a,k in zip(w,choices)) for h in (0,1)])
   if lam[-1][0]<=0:break
  if len(lam)==4 and min(l[0] for l in lam)>0 and sum(l[1] for l in lam)<1:
   return dict(patterns=S,choices=choices,mass_bounds=[list(map(str,z))for z in lam])
 raise AssertionError(S)
def main():
 full=[False]*32768;known=set();simplices=[]
 for t in it.combinations(range(1,16),4):
  S=(0,)+t
  if S in known:continue
  orb=set(orbit(S));known.update(orb)
  if not sp.Matrix([bits(x)for x in t]).det():continue
  simplices.append(exact_simplex(S))
  for o in orb:full[key(o)]=True
 for i in range(15):
  for k in range(32768):
   if full[k]:full[k|(1<<i)]=True
 seen=set();rest=[]
 for k in range(32768):
  if full[k] or k in seen:continue
  S=(0,)+tuple(i+1 for i in range(15) if k>>i&1)
  seen.update(key(t) for t in orbit(S))
  w,r=fit(S,4)
  for j in range(4):
   v=powers(S,w,r,j)
   assert min(v)>=0 and sum(v)==1 and len(set(v)-{0})==1
  rest.append(dict(patterns=S,multiplicity=w,record=[(r>>i)&1 for i in range(len(S))]))
 assert len(simplices)==17 and len(rest)==54 and set(i for i in range(32768) if not full[i])==seen
 save('real',dict(rooted_full=sum(full),rooted_lower=len(seen),simplices=simplices,lower=rest))
 print(len(simplices),len(rest),sum(full),len(seen))
if __name__=='__main__':main()
