from lift import solve
from reduce import models
from subspace import generate
from math import comb
for m in range(1,11):
 h,F=models(m)[-1];base=(m+1)+(m+1)*(m+2)//2-1
 for t in range(m-1,m+17):
  assert solve(h,F,t,False)['D']==base+m*t
for wide in (False,True):
 h,F=generate(3,wide);b=c=d=1
 for s in range(70):
  if wide:
   assert d+2*(1+7*b+7*c)==31+85*s+77*comb(s,2)+21*comb(s,3)==solve(h,F,s+1,False)['D']
   b,c,d=b+1,c+3*b+1,d+7*c+7*b+1
  else:
   assert d+15*c+29*b+1==46+63*s+38*comb(s,2)+8*comb(s,3)==solve(h,F,s+2,False)['D']
   b,c,d=b+1,c+2*b,d+4*c
print('180 scheduled cases and 140 clock polynomial evaluations matched the unrestricted recursion')
