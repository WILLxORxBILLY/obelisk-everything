"""Small-size separating tests at one less than the claimed minimum budget."""
from Certificates import distributions
from fractions import Fraction as F
from math import prod

def D(j):return prod(2**i-1 for i in range(1,j+1))
c=F(419422,10**6)
# Upper bound the reciprocal normalizer, using a geometric tail from j=7.
assert sum(F(1,D(j)) for j in range(7))+F(2,D(7)) < 1/c
for m in range(1,6):
    h=([1]+[0]*m) if m<5 else [431,435,0,371,371,371]
    vals=[F(sum(x*v for x,v in zip(h,a)),2**((m+1)*t))
          for t,a in enumerate(distributions(m)) if t<2*m-(m<5)]
    lower=c*sum(F(x,D(j)) for j,x in enumerate(h))
    assert max(vals)<lower
    print(m,'best shorter statistic',max(vals),'below required',lower)
