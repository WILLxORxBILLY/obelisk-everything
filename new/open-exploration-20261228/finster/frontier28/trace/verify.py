import csv,sys
from fractions import Fraction as F
from itertools import product
from math import comb
assert __debug__
W={}
for row in list(csv.reader(open(sys.argv[1] if len(sys.argv)>1 else 'ledger.csv')))[1:]:
 name,j,k,i,l,b,v=row
 key=(name,int(j),int(k),int(i),int(l),int(b))
 assert key not in W and F(v)>0
 W[key]=F(v)
assert len(W)==459
def interp(name,j,k,n,a):
 def coef(d,i,x):return comb(d,i)*x**i*(1-x)**(d-i)
 ans=0
 for ids in product(*[range(u+1) for u in n]):
    v=W[name,j,k,*ids]
    for d,i,x in zip(n,ids,a):v*=coef(d,i,x)
    ans+=v
 return ans
def H(r,t,m):return (1+r*t*m)**2-(r*r-1)*(t*t-1)
for i,j,k in product(range(5),range(3),range(3)):
 x,y,z=F(i,4),F(j,2),F(k,2)
 r,t=(7+x)/5,(7+y)/5
 for a,m in enumerate([-1+2*z/5,(8*z-3)/5,(11*z-1)/10]):
    f=F(1,250)
    L=50*(1+t*m)**2-100*f*t*t*(1-m*m)-72*f*(t*t-1)-36*t/r*((r-1)+f*(r+1))**2
    D=100*(t*t*m*m+t*m/r)-86*(t*t-1)
    L+=D*(r-1)/(r+1)-25*H(r,t,m)-F([7,36,186][a],10)
    assert interp('slope',a,0,(4,2,2),(x,y,z))==L*r*(r+1)/100
M=[(0,100,[(1,100),(1,-100),(4,0)]),(0,60,[(3,F('44.8')),(3,F('-44.7'))]),
 (20,48,[(3,60),(3,-20)]),(-20,48,[(3,20),(3,-60)]),
 (20,64,[(1,100),(1,-60),(4,20)]),(-20,64,[(1,60),(1,-100),(4,-20)])]
for i,j in product(range(3),repeat=2):
 x,y=F(i,2),F(j,2)
 r,t=(139+21*x)/100,(139+21*y)/100
 for n,(m,z,T) in enumerate(M):
    for mask in range(2**len(T)):
       L=H(r,t,F(m,100))+F(98*z,10000)*r*r*t*t-F(1,2)
       for l,(w,a) in enumerate(T):
          if mask>>l&1:L-=H(r,t,F(a,100))*w/6
       assert interp('transport',n,mask,(2,2,0),(x,y,0))==L
print('459 positive coefficients from 39 complete charts independently recovered on unisolvent grids')
k=F(3,13);rho=F(1,250);p=F(1,10)
V=p*p*(1+rho*rho)/2
assert V<F('.0051') and 1-(p/F('2.4'))**2-(rho*p/F('.4'))**2>F('.999')**2
assert (k+6*rho**2)*2/F('1.999')-k<F('.0004') and k*rho**2<F('.0004')
assert (k+F('.0004'))*V<F('.0012')
assert F('.0012')+F('1.16')*F('.0012')/F('1.93')<F('.002')
assert F('.0004')*F('2.5')+F('.24')*F('.002')+F('2.72')*2*F('.0012')/4+F('2.6')**2*rho*rho/2+(1+F('.36')*4*rho*rho)*V/2<F('.006')
assert 1-V/F('1.96')>F('.99') and F('.99')/(1+V/2)>F('.98')
print('Directed perturbation constants strictly paid')
