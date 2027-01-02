from itertools import product
from math import gcd
def val2(x,N):return N.bit_length()-1 if x%N==0 else (abs(x)&-abs(x)).bit_length()-1
def run(k,r,triple=False):
 N=2**(k+r);n=2**k;h=2**r
 P=[(1,t) for t in range(N)]+[(t,1) for t in range(0,N,2)]
 flux=[];char=[];cf=[];cc=[]
 for p1,p2 in P:
  U=frozenset((j*p1%N,j*p2%N) for j in range(N))
  A=frozenset(((-j*p2)%N,(j*p1)%N) for j in range(0,N,h))
  flux.append(U);char.append(A)
  cf.append(frozenset((x%n,y%n) for x,y in U))
  cc.append(frozenset((x//h,y//h) for x,y in A))
  assert len(cf[-1])==len(cc[-1])==n
 def inter(ps):
  X=set.intersection(*(set(flux[i]) for i in ps));Y=set.intersection(*(set(char[i]) for i in ps))
  return frozenset((a%n,b%n) for a,b in X),frozenset((a//h,b//h) for a,b in Y)
 inds=list(range(len(P)));pimages={};defects=0
 for i,j in product(inds,repeat=2):
  p,q=P[i],P[j];t=val2(p[0]*q[1]-p[1]*q[0],N)
  a,b=inter([i,j]);pimages[i,j]=(a,b)
  assert len(a)==2**max(0,t-r) and len(b)==2**min(t,k)
  coarse=len(cf[i]&cf[j])*len(cc[i]&cc[j])
  assert coarse==2**(2*min(t,k))
  assert coarse//(len(a)*len(b))==2**(min(t,k)-max(0,t-r))
  defects+=coarse>len(a)*len(b)
 triples=0
 if triple:
  for i,j,l in product(inds,repeat=3):
   a,b=inter([i,j,l]);u,v=pimages[i,j];x,y=pimages[i,l];c,d=pimages[j,l]
   assert a==u&x&c and b==v&y&d
   triples+=1
 print("fine",N,"coarse",n,"pairs",len(P)**2,"nonzero deficits",defects,"triple exact gluing",triples)
 return len(P)**2,defects,triples
p=0;d=0;tr=0
for k in range(1,5):
 a,b,c=run(k,1,True);p+=a;d+=b;tr+=c
assert (p,d)==(3060,930)
print("adjacent totals",p,d,tr)
for k in range(1,4):run(k,2,k<3)
