"""Two scalar comparisons on the determinant and octonion proof states."""
from fractions import Fraction as F
D=256
j=4
f=F(j-D,j*D-1)
score=sum((1+s*f)/2*F(18495,D*(D+s))*F(8+32*s,D+s)for s in (-1,1))
a=(F(1,32)-F(1,D))/(F(1,32)-f)
p=sum((1+s*f)/2*F(18495*s,D*(D+s)) for s in (-1,1))
assert p==F(18495,65535)*(f-F(1,D))<0
assert a==F(2387,24232) and a*f+(1-a)/32==F(1,D)
assert score==-F(6165,47674528) and a*score==-F(43155,3387827456)
assert a*p<0 and f==-F(84,341)
print('mixture',j*D,'weight',a,'energy',a*score,'second reading',a*p)
