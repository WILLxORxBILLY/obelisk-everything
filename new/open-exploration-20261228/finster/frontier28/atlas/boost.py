"""Exact uniform costs along both plotted boost paths in Q(sqrt(2)) or Q(sqrt(3))."""
import csv,itertools
from fractions import Fraction as F
assert __debug__
def positive(x,y,d):
    # x + y sqrt(d) > 0
    return x>0 and (y>=0 or x*x>d*y*y) or y>0 and d*y*y>x*x

def cost(z,d):
    if d==2:
        v=[[s*int(j==k) for j in range(5)] for k in range(5) for s in [-1,1]]
    else:
        v=[row for row in itertools.product([-1,1],repeat=5) if sum(row)%4==1]
    n=len(v)
    assert n==(10 if d==2 else 16)
    b=(10000-z*z)*(1 if d==2 else 2)
    a=y=edges=0
    for i,u in enumerate(v):
        for j,w in enumerate(v):
            # s_i s_j = (r + t sqrt(d))/b
            r=(10000+2*z*z*u[0]*w[0] if d==2 else 30000+z*z*u[0]*w[0])
            t=100*z*(u[0]+w[0])
            a+=7*(r*r+d*t*t)
            y+=14*r*t
            k=sum(x*p for x,p in zip(u,w))
            if i!=j and k==(0 if d==2 else 1):
                edges+=1
                continue
            if i!=j:assert k==(-1 if d==2 else -3)
            s=1 if i==j else -1
            if positive(b+s*r,s*t,d):
                a+=200*b*(b+s*r)
                y+=200*b*s*t
    assert edges==n*(8 if d==2 else 10)
    den=50*b*b*n*n
    assert positive(50*a-47*den,50*y,d) if z else (50*a==47*den and y==0)
    return F(a,den),F(y,den)
with open('boost.csv','w',newline='') as h:
    out=csv.writer(h,lineterminator='\n')
    out.writerow(['percent','W_constant','W_sqrt2','D_constant','D_sqrt3'])
    for i in range(71):out.writerow([i,*cost(i,2),*cost(i,3)])
