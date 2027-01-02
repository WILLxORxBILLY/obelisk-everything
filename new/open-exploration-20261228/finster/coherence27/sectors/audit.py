"""Independent check of polynomial expansion by grid evaluation of both sides."""
from fractions import Fraction as Q
from csv import DictReader
from sys import argv
assert __debug__
c={}
for row in DictReader(open(argv[1] if len(argv)>1 else 'charts.csv')):
    i,j,k,l,n,d=map(int,row.values())
    assert i in (0,1) and j in (2,4) and 0<=k<=j and 0<=l<=j//2
    assert (i,j,k,l) not in c and n>0 and d>0
    c[i,j,k,l]=Q(n,d)
for i in range(2):
    for j in [2,4]:
        for s in range(j+1):
            t=6+s if i else Q(6*s,1+s)
            for z in range(1+j//2):
                w=t*t;v=2*t+z
                p=4+2*v+w-(v+2*w)/Q(4)-Q(1,16)*(1+v+w)-Q(1,24)*(1+v+w)
                q=Q(7,50)*p if i else Q(8,25)*p-Q(9,50)*w
                # Sum and product after independent affine changes of variables.
                a=(5*v+2)/Q(4);b=(25*w+5*v+1)/Q(16)
                F=Q(53,50);g=Q(7,50)
                D=F*F+2*F*a+F*g*(a*a-2*b)+4*b+2*g*a*b+g*g*b*b
                value=q-Q(47,50)
                if j==4:value=36*value**2-D
                if i==0:value*=(1+s)**j
                actual=sum(c.get((i,j,k,l),0)*s**k*z**l for k in range(j+1)for l in range(j//2+1))
                assert actual==value and value>0
print('Polynomial values on 42 unisolvent grid nodes match all',len(c),'nonzero coefficients')
