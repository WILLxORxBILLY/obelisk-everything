"""No CAS. Recover homogeneous coefficients from tensor grid evaluations."""
from fractions import Fraction as F
from math import factorial
from pathlib import Path
import csv
if not __debug__:raise SystemExit("enable assertions")
# Edges traverse the sorted half of the square in units of 1/36.
boundary=[(4,4),(4,-4),(4,-15),(-15,-15)]
def values(i,j,x,y):
    h=36*(1+x+y)
    t,s=[F(x*u+y*v,h) for u,v in zip(boundary[i],boundary[i+1])]
    def lift(z):return ((1-z*z-2*z)/(1+z*z),(1-z*z+2*z)/(1+z*z))
    (a,b),(c,d)=map(lift,(t,s))
    X=a*a/2;Y=c*c/2
    K=lambda X: 1+F(23,40)*(X-F(1,2))-(X-F(1,2))**2
    M=K(X)*K(Y)
    # independent symbolic scale up to a positive constant
    scale=(h**4*(1+t*t)*(1+s*s))
    if j==4:return (M-F(1,2))*scale**4
    L=(b*d-a*c)/2
    z=[0,L,(b*d+a*c)/2,1][j]
    g=[0 if not i else X+Y-1,0 if not i else -a*c*L,a*c*z,X+Y][j]
    return (g+F(7,50)*(1-X)*(1-Y)-F(47,50)*X*Y-M*(z*z-F(1,5)))*scale**6
def interpolate(data):
    # forward differences converted to monomials
    out=[0]*len(data)
    f=[1]
    for i in range(len(data)):
        c=F(data[0],factorial(i))
        for j,u in enumerate(f):out[j]+=u*c
        f=[a-i*b for a,b in zip([0]+f,f+[0])]
        data=[b-a for a,b in zip(data,data[1:])]
    return out
edges=list(csv.reader(Path(__file__).with_name('edges.csv').open()))
assert len(edges)==3
for i,(n,path,*e) in enumerate(edges):
    assert int(n)==i and not path and tuple(F(x)*36 for x in e)==boundary[i]+boundary[i+1]
    for j in range(5):
        degree=16 if j==4 else 24
        r=range(degree+1)
        # tensor grid includes a check that total degree is as claimed
        a=[interpolate([values(i,j,x,y) for x in r]) for y in r]
        b=[interpolate(col) for col in zip(*a)]
        assert all(w>=0 and (w==0 or x+y<=degree) for x,row in enumerate(b) for y,w in enumerate(row))
        assert b[degree][0]>0 and b[0][degree]>0
        assert bool(b[0][0])==(j==4)
print('PASS 3 triangles and all 15 tests by independent rational interpolation')
print('PASS origin and projective edges, pure powers and full coverage')
