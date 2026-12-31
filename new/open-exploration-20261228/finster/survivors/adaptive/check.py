"""Rational scalar bounds, allocation and uniform witness ledger."""
from fractions import Fraction as Q
from itertools import product
from math import comb, factorial
import csv,io,sys
if not __debug__:raise RuntimeError("assertions required")
a=Q(1,10**10)
assert Q(19,20)**2>157*Q(1,40)**2
assert 3*Q(1,60)==Q(1,20)
assert max(k*(4-k) for k in (1,2,3))==4
assert max(72-6*k*(4-k) for k in (1,2,3))==54
assert 6*3+1024*a<20
assert 2*24**2/(1-24*a)<2500
assert 2*24+2500*a<60 and 2*20+2500*a<50
assert 2*24+60+24*60*a<200 and 2*20+50+24*60*a<200
assert 4*200+2*200**2*a<2000
assert Q(1,240)-2000*a>Q(1,250)
assert 2000*a+250*(2000*a)**2<Q(1,2)
assert 6*6*10*5**2==9000 and 6*6*5==180
assert 33*(8+16*Q('1.42'))**2<40000
assert 48*Q('1.42')+4<80
assert Q(8,16**2)+Q('.008')*(4+Q('.008'))<Q(1,4)
assert 8*Q('.016')**2 < 1
assert 2*2*2*Q('.008')**2 < 1
assert Q('.215')*(24*2)**2+Q('.045')*40*24**2 < 2000
assert Q('.215')*4*25+Q('.045')*400+Q('.94')*16<60
assert 2000+120<3000
assert Q(1)+Q(12,70)==Q(41,35)>Q(7,6)
print('Flag, Hessian-free cluster, cubature and rate constants passed.')
# Test optimal integer allocation under fixed slot cost, independent brute force
for v in [(3,1,8),(0,1,7),(1,1,1),(0,0,0),(4,17,3)]:
 for n in range(3,40):
  k=[1]*3
  for _ in range(n-3):
   i=max(range(3),key=lambda j:Q(v[j],k[j]*(k[j]+1)))
   k[i]+=1
  cost=lambda k:sum(Q(x,y) for x,y in zip(v,k))
  assert min(cost((i,j,n-i-j)) for i in range(1,n-1) for j in range(1,n-i))==cost(k)
print('185 adaptive equal-cost allocations matched exhaustive minima.')
s=io.StringIO()
w=csv.writer(s,lineterminator='\n')
w.writerow(['h','n','regular','multiple','isolated','error','previous','saving'])
J=comb(21,5)-comb(19,3)
assert J==19380 and all(min(i,11-i)<=5 for i in range(12))
for i in [4,5,6,8,10,12,14,16,20,24,32,40,48,64,80,96,112,128,144,160]:
 h=2**i
 r=1818*10**120*h**54
 b=9000*h**70
 u=180*10**60*h**70
 m=r+b+J*u
 n=2*m
 # Compare 76 with half the budget for sampling.
 x=1
 while 2*(606*192**12+3)*(2*x)**12<=n:x*=2
 y=2*x
 while x+1<y:
  z=(x+y)//2
  if 2*(606*192**12+3)*z**12<=n:x=z
  else:y=z
 q=Q(max(40000,6000*J),m*h**12)
 w.writerow([h,n,r,b,u,q,Q(29700,m*x*x),Q(752,7)*q])
if '--write' in sys.argv:open('budgets.csv','w').write(s.getvalue())
assert s.getvalue()==open('budgets.csv').read()
print('20 full-domain witness budgets matched. Cubature size',J)
