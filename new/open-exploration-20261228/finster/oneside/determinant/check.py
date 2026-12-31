"""Exact Gram and inverse controls for Report 110."""
from fractions import Fraction as Q
import csv
from pathlib import Path
from itertools import product
import sympy as S
if not __debug__: raise SystemExit(2)
b=Q(7,50)
W=[tuple((1 if j==i else 0)*s for j in range(5)) for s in (1,-1) for i in range(5)]
D=[v for v in product((1,-1),repeat=5) if sum(v)%4==1]
rows=[['menu','a','target','step','d','partner_ratio_squared','det_ratio','residual','motion_floor']]
for name,menu,a,t in [('W',W,Q(2),Q(19,20)),('D',D,Q(5,2),Q(19,20)),('loose',W,Q(100,49),Q(1)),('face',W,Q(100,49),Q(4*100,49*9)+b*Q(51,49)**2)]:
    n=len(menu)
    def k(i,j,z,w):
        c=Q(sum(r*s for r,s in zip(menu[i],menu[j])),sum(v*v for v in menu[i]))
        p=(z*z*a-1)*(w*w*a-1)
        return b*p+max(0,(1+z*w*a*c)**2-p)-t
    h=k(0,0,1,1)
    K=S.Matrix(n,n,lambda i,j:k(i,j,1,1)/h)
    R=-K.inv()
    assert K.det()<0 and all(r>=0 for r in R)
    d=Q(R[0,0]);B=1+d
    assert (d==0)==(name=='face')
    A=K[1:,1:]
    assert all(A[:m,:m].det()>=0 for m in range(1,n))
    u=R[1:,0]
    assert (u.T*A*u)[0]==d*B
    floor=Q(sum(u))*b*(a-1)*2*a/h + Q(B*(8*a+4*a*b*(a-1)),2*h)
    # All cross terms except the determinant vanish at the original point.
    assert all(k(i,j,1,1)==b*(a-1)**2-t for i in range(n) for j in range(i))
    contacts=sum(1+a*Q(sum(r*s for r,s in zip(menu[0],menu[j])),sum(v*v for v in menu[0]))>=a-1 for j in range(1,n))
    left=Q(u[0])*4*(a-1)*contacts/h
    right=Q(sum(u))*2*b*a*(a-1)/h+B*a*(4+2*b*(a-1))/h
    stress=left-right
    assert (stress>0)==(name in ("W","D"))
    print(name,"radial surplus per site divided by z",stress)
    for m in range(13):
        step=Q(m,1000); z=1-step
        H=k(0,0,z,z)
        v=S.Matrix([k(0,j,z,1) for j in range(1,n)])
        raw=K*h
        raw[1:,0]=v
        raw[0,1:]=v.T
        raw[0,0]=H
        ratio=Q(raw.det()/(H*h**(n-1)*K.det()))
        alpha=Q(-(u.T*v)[0])
        assert alpha>0
        sq=alpha**2/(h*H*B*B)
        rem=ratio+d-sq*B
        assert rem>=0 and (d>0 or rem==0)
        if m==0: assert (sq,ratio)==(1,1)
        elif name in ('loose','face'):
            assert sq>1 and ratio>1
        else:
            assert sq<1 and ratio<1
        rows.append([name,a,t,step,d,sq,ratio,rem,floor])
    print(name,'n',n,'d',d,'normalized inward floor',floor)
with Path('replacement.csv').open('w') as f:
    csv.writer(f,lineterminator='\n').writerows(rows)
print(len(rows)-1,'exact replacement rows. Raised targets only.')
