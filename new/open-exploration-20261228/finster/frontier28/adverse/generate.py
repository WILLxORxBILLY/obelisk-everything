from fractions import Fraction as F
from itertools import product
U=F(1,10);D=F('.023');v=F('.52')
def values(r,t,m,x,y):
    a=r+1;b=t+1;s=a*a*x;w=b*b*y
    u=(r*r-1)*(t*t-1);h=1+r*t*m;A=(1+m)/2;B=1-A
    K=h*h-F(86,100)*u-F(94,100)
    loss=A*A*D**4+B*B*2*D*D+A*B*(4*D+4*D*D+4*D**3)
    loss2=(A*(1+D*D)+2*D*B)**2-A*A
    P=((1+t*m)**2-2*D*t*t*(1-m*m))*s/2+((1+r*m)**2-2*D*r*r*(1-m*m))*w/2-(A*A+loss)*s*w/2
    G=u*((U+(1+U)**2/2)*(x+y)+U**2*x*y)
    J=-F(72,100)*(r*r*t*t-1)*(1-m*m)+F(86,100)*P-F(18,100)*s*w*loss2
    H=P/2-F(36,100)*G
    return H-(v*(x+y)+v*v*x*y)*K,(x+y)*J/2+(1-(x+y)/2)*H-(v*(x+y)+v*v*x*y)*K
import csv
def bern(a,b,i):
    dom=[(F('1'),F('1.582'))]*2+[(a,b)]+[(F(0),F(1))]*2
    deg=[2]*5
    keys=list(product(range(3),repeat=5))
    tab={k:values(*(l+(u-l)*j/d for (l,u),d,j in zip(dom,deg,k)))[i] for k in keys}
    for j,d in enumerate(deg):
        inv=[[1,0,0],[F(-1,2),2,F(-1,2)],[0,0,1]]
        tab={k:sum(inv[k[j]][r]*tab[k[:j]+(r,)+k[j+1:]]for r in range(3))for k in keys}
    return tab
assert __debug__
with open('ledger.csv','w') as h:
    writer=csv.writer(h,lineterminator='\n')
    writer.writerow('chart R T m x y coefficient'.split())
    for j,(a,b,i) in enumerate([(-1,F('-.45'),0),(F('-.45'),F('.42'),0),(F('.42'),1,1)]):
        tab=bern(a,b,i)
        assert all((z>F(1,50) if k[-2:]!=(0,0) else z==0)for k,z in tab.items())
        minimum=min((z,k) for k,z in tab.items() if z)
        print('Chart',j,'minimum nontrivial coefficient',minimum[0],'at',minimum[1])
        for k,z in tab.items():writer.writerow([j,*k,z])
