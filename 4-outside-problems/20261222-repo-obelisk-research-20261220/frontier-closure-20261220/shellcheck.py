"""Exact critical-shell checks using finite distributions and binomial convolution."""
from fractions import Fraction as F
from math import comb,sqrt,erf
from itertools import product
def prob(z,y,t,k):
 w=F(1)
 for a,b in zip(z,y):w*=F(1-t,k)+t*(a==b)
 return w
def direct(n,k,t):
 W=list(product(range(k),repeat=n))
 x=W[0];P=[prob(x,y,t,k) for y in W]
 for b in range(1,n+1):
  shell=[z for z in W if z.count(0)==n-b]
  M=comb(n,b)*(k-1)**b
  assert M==len(shell)
  diff=[p-sum(prob(z,y,t,k) for z in shell)/M for p,y in zip(P,W)]
  bycount=[sum(a for a,y in zip(diff,W) if y.count(0)==i) for i in range(n+1)]
  assert sum(diff)==0 and sum(map(abs,diff))/2==max(sum(bycount[i:]) for i in range(n+1))
  yield 1
print('exact TV cases',sum(sum(direct(n,k,t)) for n,k,t in product(range(1,5),range(2,5),[F(0),F(1,5),F(4,5),F(1)])))
