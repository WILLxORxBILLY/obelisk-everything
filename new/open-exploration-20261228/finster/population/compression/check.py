"""Whole-box polynomial and exact midpoint Bernstein certification."""
import sympy as S, numpy as np, csv
from math import comb,lcm
if not __debug__:raise RuntimeError
x,y,z=S.symbols('x y z')
Q=S.Rational
T=z*Q(47,7); g=T*Q(5,13); l=x*x+1+(x+1)**2*y/2
p=260*(l+4*x*x)**2-Q('62.5')*(Q('.94')+Q('.26')*T)*(l*l+Q('6.88')*x*(1+x)**2*y-Q('.86')*g*g*x**4+92*x**4)
q=g*g*x**4-(1-x*x)**2*(1-y)
def tobc(F):
    Z=S.Poly(F,x,y,z)
    d=lcm(*(int(a.q)for a in Z.coeffs()))
    c=np.zeros((5,3,4),object)
    for (i,j,k),a in Z.terms():c[i,j,k]=int(a*d)
    for axis,n in enumerate([4,2,3]):
        B=np.array([[comb(i,j)*12//comb(n,j) for j in range(n+1)]for i in range(n+1)],object)
        c=np.moveaxis(np.tensordot(B,c,(1,axis)),0,axis)
    return c,12**3*d
def split(c,d,axis):
    b=np.moveaxis(c,axis,0)
    n=len(b)-1
    l=np.empty_like(b);h=np.empty_like(b)
    for j in range(n+1):
        l[j]=b[0]*2**(n-j);h[n-j]=b[-1]*2**(n-j)
        b=b[:-1]+b[1:]
    return ((np.moveaxis(u,0,axis),d*2**n)for u in [l,h])
rows=[]
def visit(P,Q0,address):
    for tag,(c,d) in zip('pq',[P,Q0]):
        a=min(c.flat)
        if a>0:
            rows.append([address,tag,str(Q(a,d))]);return
    if len(address)>80:raise ArithmeticError
    k=[0,1,0,2,1,2][len(address)%6]
    for j,(A,B)in enumerate(zip(split(*P,k),split(*Q0,k))):visit(A,B,address+str(j))
visit(tobc(p),tobc(q),'')
with open('cells.csv','w')as h:
    w=csv.writer(h,lineterminator='\n');w.writerow(['address','test','floor']);w.writerows(rows)
print(len(rows),'leaves,',sum(r[1]=='p'for r in rows),'price, max depth',max(len(r[0])for r in rows))
from math import isqrt
with open('budget.csv','w')as h:
    w=csv.writer(h,lineterminator='\n')
    w.writerow(['saving','denominator','norm_square_ceiling','radius_ceiling'])
    for k in range(1,13):
        n=1+168*10**k
        b=1+isqrt(((2*n-1)*47-1)//7)
        w.writerow(['1/'+str(10**k),n,b,1+isqrt(b-2)])
print('Twelve support thresholds for strict savings, powers -1 to -12.')
