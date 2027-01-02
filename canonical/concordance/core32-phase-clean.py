from itertools import combinations
from random import Random
def p(x):return x.bit_count()&1
def piv(rows):
 out={}
 for x in rows:
  while x:
   i=x.bit_length()-1
   if i in out:x^=out[i]
   else:out[i]=x;break
 return out
def null(rows,n):
 ps=piv(rows);out=[]
 for f in range(n):
  if f in ps:continue
  x=1<<f
  for i in sorted(ps):
   if p(x&ps[i]):x^=1<<i
  assert all(not p(x&r) for r in rows)
  out.append(x)
 return out
def pairs(d):return list(combinations(range(d),2))
def wedge(x,y,ps):return sum((((x>>i&1)*(y>>j&1))^((x>>j&1)*(y>>i&1)))<<k for k,(i,j) in enumerate(ps))
def row(m,x,d,ps):return sum(p(m&wedge(x,1<<i,ps))<<i for i in range(d))
def test_echo():
 d=4;ps=pairs(d);s=sum(1<<ps.index((i,i+2)) for i in range(2));forms=[m for m in range(1<<len(ps)) if not p(m&s)]
 checks=0
 for m in forms:
  for x in range(1<<d):
   r=row(m,x,d,ps)
   for z in range(1<<d):
    # arbitrary stable per-label fourth root phase, not assumed symmetric.
    a=(m*13+x*7+z*11+(x*z))%4
    z2=z^r
    for y in range(1<<d):
     # Z_y performs a relative phase on the changed high label.
     total=(a+2*p(y&z2)-a+2*p(y&z))%4
     assert total==2*p(y&r)
     checks+=1
 print('exact forward/inverse echo basis triples',checks)
def test_occupation():
 d=16;ps=pairs(d);s=sum(1<<ps.index((i,i+8)) for i in range(8))
 rng=Random(20270102);out=[]
 for _ in range(256):
  xs=rng.sample(range(1,1<<d),13)
  rs=[s]+[wedge(x,1<<j,ps) for x in xs for j in range(d)]
  ns=null(rs,len(ps));assert len(ns)>=2
  m=ns[0];assert m!=0 and all(row(m,x,d,ps)==0 for x in xs)
  out.append(len(ns))
 print('13-setting occupancy collisions',len(out),'minimum invisible rank',min(out))
if __name__=='__main__':test_echo();test_occupation()
