"""Pure rational tests of the two-block cone and its adverse population."""
from fractions import Fraction as F
if not __debug__:raise RuntimeError
B=F(104,35)
# T* = (r+1)/(B(r-1)), r^2=93/23. Compare without evaluating radicals.
def below(T):
    assert B*T>1
    return (B*T-1)**2*F(93,23)<(B*T+1)**2
assert below(F(1002397349,10**9)) and not below(F(1002397350,10**9))
assert below(1+F(4,1700)+F(2,1700**2))
print('T* strictly between 1.002397349 and 1.002397350. Uniform 1/1700 subcone.')
r=F(20108,10000);p=F(1,100)
x=r*r-1;d=(r-1)/(r+1)
n=F(61,100000)*d*p
assert 2<r and x<6/(B-1) and 0<n<=r-1 and 0<p<=r+1
P=p*p+n*n
N=(x+p*n)**2+((r-1)*p+(r+1)*n)**2
rho=(N-x*x)/((r-1)**2*P)
assert 1/(B*d)<rho<F(10025,10000)
s=1+(6+P/2)/x
t=6*(1-1/x)+s
assert 2*t*s>14*B*N/x**2
gap=(t*t-7*B*N/x**2)/30-F(47,50)
assert gap==7*P/(30*x)*(1-B*d*rho)+P**2/(120*x**2)<0
shape=[(2,2,0,0),(1+r+p,1+r-p,1-r+n,1-r-n)]
prob=[1-1/x,1/x]
def cost(a,b):
    roots=[abs(i*j) for i,j in zip(a,b)]
    return F(43,200)*sum(i*i for i in roots)-F(9,200)*sum(roots)**2
assert sum(prob)==1 and prob[0]+prob[1]*r*r==2 and all(sum(s)==4 for s in shape)
price=sum(prob[i]*prob[j]*cost(a,b) for i,a in enumerate(shape) for j,b in enumerate(shape))
assert price>=4*prob[0]**2>F(16,9)
print('Two-site test T=1.0025, rho',rho,'best scalar bound gap',gap)
print('Actual iid normalized price',price,'> 16/9')
