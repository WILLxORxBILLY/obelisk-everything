from fractions import Fraction as F
assert __debug__
t=F(1,20);a=F(9,4);z=a-1-t*t;U=1+t*t+a
g2=z*z-4*t*t; V=U*U+4*t*t-z*z
assert V==F('9.0325')
gl,gh=F('1.24348552464'),F('1.24348552465')
assert gl**2<g2<gh**2
k=4*(1+gl);h=4*(1+gh)
b0,b1=F(21,5000),F(4,625)
assert -(1-b1)/3+2*F(2,25)+b1<1-2*(1+t)**2/a
assert 1-2*b1>1-2*(1-t)**2/a
lo,hi=F('.00802403'),F('.00802404')
def edge(x):return ((U-a*x)**2+4*t*t-z*z+V)/2
assert edge(lo)>h>k>edge(hi)
assert 1-hi/(2*b0)>F(1,25) and (U-a*b1)/5>a*b1
r,s=F('2.2360679'),F('2.236068')
assert r*r<5<s*s
assert F('.0044355')<4*lo/(5+s)<4*hi/(5+r)<F('.0044356')
assert b1*(5-r)/4<lo and b1*(5+r)/4>hi
assert edge(b1*(5-r)/4)>h and edge(b1*(5+r)/4)<k
assert (V+4*t*t)/2<k
print('Hermitian support PASS, C5 edges alone, fractional 10 integral 12')
print('circle q, threshold strictly between .0044355 and .0044356',lo,hi)
Dmin=(U-a*b1)**2-z*z
assert Dmin>0 and 4*t*t+Dmin/4>F('.94')
for b in (b0,b1):
    A=U-a*b;B=a*b
    optimum=4*t*t+(A*A+B*B/2-z*z)/4
    assert optimum>F('.94')
    print('b, pure minimum, crossing minimum',b,optimum,optimum+F(7,50)*g2)
# At the other endpoint even the pentagon diagonals pass the pair test.
assert edge(b0*(5-r)/4)>h and edge(b0*(5+s)/4)>h
