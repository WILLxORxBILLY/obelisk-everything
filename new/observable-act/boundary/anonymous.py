"""Exhaust all schedules for small anonymous quota controllers and prove the finite probability split."""
from synthesis import *
from fractions import Fraction as F
from functools import lru_cache
def run():
 total=Counter();data=[]
 for n in range(1,8):
  for p in range(1,n+1):
   def slots(c):
    return [i for i in range(n) if c[i]<2 and ((i<p)^((sum(c)+c[i])%2))]
   def advance(c,i):return c[:i]+(c[i]+1,)+c[i+1:]
   def step(h,g):
    c=tuple(h.count(i) for i in range(n));k=sum(c)
    if k==2*n:
     total['routes']+=1
     assert sum(a>b for a,b in it.combinations(h,2))%2==g
     return 1
    # Form the grant solely from type/count and, for the negative policy, the one live tag.
    if g and k<3:
     opts=[i for i in range(n) if not c[i] and (i<p)==(k%2==0)]
    elif g and k==3:
     # At k=2 the only open P becomes the marked member of the two-element fibre.
     opts=[h[0]]
    elif k%2:
     opts=[i for i in range(p,n) if c[i]==0] or [i for i in range(p) if c[i]==1]
    else:
     opts=[i for i in range(p,n) if c[i]==1] or [i for i in range(p) if c[i]==0]
    assert opts and set(opts)<=set(slots(c))
    return sum(step(h+(i,),g) for i in opts)
   pos=step((),0)
   neg=step((),1) if n>p>=2 else 0
   # Independent optimum for order-blind uniform choices within each permitted stabilizer orbit.
   # Conditional on future decisions using counts only. Use the first fork as a stopping set.
   @lru_cache(None)
   def bound(c):
    if sum(c)==2*n:return F(0)
    if c[:p].count(1)>=2 or c[p:].count(1)>=2:return F(1,2)
    return max([bound(advance(c,i)) for i in slots(c)]+[F(0)])
   maximum=bound((0,)*n)
   assert maximum==F(int(neg>0),2)
   data.append([n,p,pos,neg,str(maximum)])
   total['profiles']+=1
 # Independently enumerate all genuine prefixes for small n. At the first ambiguous cut
 # swap the two outstanding names on the suffix only, leaving the prefix fixed.
 for n in range(1,6):
  for p in range(1,n+1):
   bank={tuple(i for i in h if i>=0) for h in local(n,set(range(p)),0) if len(h)==2*n+1}
   parity=lambda h:sum(a>b for a,b in it.combinations(h,2))%2
   for h in bank:
    for k in range(1,2*n):
     pair=[i for i in range(p) if h[:k].count(i)==1]
     if len(pair)==2:
      a,b=pair
      u=h[:k]+tuple(b if t==a else a if t==b else t for t in h[k:])
      assert u in bank and parity(u)!=parity(h)
      total['paired']+=1;break
    else:
     assert not parity(h)
     total['nested']+=1
   if (n,p)==(4,2):assert len(bank)==44 and sum(map(parity,bank))==16
 save('anonymous.json',dict(columns=['n','p','positive_routes','negative_routes','blind_optimum'],table=data,counts=dict(total)))
 print('anonymous',total)
if __name__=='__main__':run()
