# Report 186, adapted from Report 36 under boundary/lift
"""Verify the weighted rooted inequality using Arb first derivative enclosures."""
import csv,sys
from pathlib import Path
from flint import arb,ctx
if not __debug__:raise SystemExit("assertions required")
ctx.prec=96
def q(n,d=1):return arb(n)/d
class V:
    def __init__(self,a,b,c,h):
        self.a,self.b,self.c,self.h=a,b,c,h
    def __add__(u,v):
        if isinstance(v,V):return V(u.a+v.a,u.b+v.b,u.c+v.c,u.h+v.h)
        return V(u.a+v,u.b,u.c,u.h+v)
    __radd__=__add__
    def __sub__(u,v):return u+(-v)
    def __rsub__(u,v):return -u+v
    def __neg__(u):return V(-u.a,-u.b,-u.c,-u.h)
    def __mul__(u,v):
        if isinstance(v,V):return V(u.a*v.a,u.b*v.h+u.h*v.b,u.c*v.h+u.h*v.c,u.h*v.h)
        return V(u.a*v,u.b*v,u.c*v,u.h*v)
    __rmul__=__mul__
    def __truediv__(u,v):
        if isinstance(v,V):return u*(1/v)
        return u*q(1,v)
    def __rtruediv__(u,v):
        a=v/u.a;b=v/u.h
        return V(a,-b*u.b/u.h,-b*u.c/u.h,b)
    def sqrt(u):
        r=u.h.sqrt()
        return V(u.a.sqrt(),u.b/(2*r),u.c/(2*r),r)
W=q(21560,100000);Z0=q(5730,100000)
ud=1/((q(3,5).sqrt()*11-q(2,5).sqrt()*7)/(2*q(2).sqrt()))**3
zd=(q(8,100)-ud*q(6,100))/(q(12,100)+q(3,7))
hd=ud/4+zd
dd=10*(-q(16,1000)+q(16,100)*hd+zd*(q(3,35)-q(8,1000)))
coef=[[(W-q(18,100)-Z0*4/7).sqrt(),q(0),-1000,0,0],
      [W.sqrt(),hd.sqrt(),2299,-892,517],[Z0.sqrt(),zd.sqrt(),1467,-1329,674],
      [W,dd,-738,-751,638]]
def features(x):
    return [a*(1-x)+b*x+x*(1-x)*(c+x*(d+x*e))/100000 for a,b,c,d,e in coef]
def level(i):
    q1=((1+i)/2).sqrt();t1=((1-i)/2).sqrt()
    f=(q1*11-t1*7)/(2*q(2).sqrt())
    U=1/(f*f*f)
    P=(10+10*i*i-27*i)/100
    A=q(1,5)-3*P/2
    H=i+3*P/2
    D=U*(A*A-i*H*H-(1-i)*P*P/4)
    K=U*(A+i*H+(1-i)*P/2)
    return q1,t1,f,U,P,A,H,D,K
def tests(x,y):
    i=x/5;j=y/5
    a=level(i);b=level(j)
    l=a[0]*b[0]-a[1]*b[1];B=a[0]*b[0]+a[1]*b[1]
    G=(20+20*i*j-27*(i+j))/100
    def aux(i,a,b):
        _,_,f,U,P,A,H,D,K=a
        alpha=f/b[2]
        r=(G-2*P)/2
        s=l-i+3*r/2
        L=1/(9*f-q(50,9));J=U*(1-i)/4
        X=3*L*s/2+J*r
        Y=G*(9*L/16+J/4)
        return D+L*s*s+J*r*r, A*U*alpha,(A+H)*U*alpha,K,X+Y,-X+Y,9*L/4+J
    vals=aux(i,a,b);vals2=aux(j,b,a)
    D,E,F,K,*_=[(r+s)/2 for r,s in zip(vals,vals2)]
    c,h,z,d=features(x)
    c1,h1,z1,d1=features(y)
    C=c*c1+q(8,100);H=h*h1;Z=z*z1;t=(d+d1)/2
    V0=-D-G*t-C*l+H*(q(1,5)-l*l)-Z*(l*l*l-3*l/7)
    V1=-2*F*l+C+2*l*H+Z*(3*l*l-q(3,7))
    V2=2*E-H-3*l*Z
    A=q(54,1000)
    B1=-K-C+t*(l+B)-A*(2-B-l)-2*l*H-Z*(3*l*l-q(3,7))
    B2=t+A-H-3*l*Z
    Vp=V0+(1-l)*(B1+(1-l)*(B2-Z*(1-l)))
    T=1+l
    Vm=V0+T*(V1+T*(V2+Z*T))
    disc=4*Z*(V1+V0/T)-V2*V2
    turn=-(V2+2*Z*T)
    P=V1+B1
    Q=t+A-2*E
    R=(vals[6]+vals2[6])/2
    burn=q(46,1000)
    gap=t-burn
    HH=H*q(1000000,998001);ZZ=Z*q(1000000,998001)
    c=HH/3+l*ZZ-2*E/5
    v=V2-c
    disc2=4*(Z+ZZ)*(V1+2*V0/T)-v*v
    turn2=-(v+(Z+ZZ)*T)
    checks=[V0,Vp,Vm,disc,turn,B1,Z,d-burn,d1-burn,A-vals[4],A-vals2[4],
            burn-vals[5],burn-vals2[5],P,Q,disc2,turn2]
    # Lower cosine. The vpos=0 edge is a quadratic, the opposite edge is affine.
    # Use a discriminant and both endpoints.
    f=(l+B)*gap*5/16
    checks += [2*ZZ*f-c*c, f-T*(c-ZZ*T/2), f-T*(c+R/10-q(58,100)*gap)]
    # Remaining half of the lower interval, Bernstein cubics on consecutive quarters.
    def endpoint(r):
        val=V0+r*(V1+r*(V2+r*Z))-(c-ZZ*r)*(T-r)*(T-r)
        slope=V1+r*(2*V2+3*r*Z)+(2*(c-ZZ*r)+ZZ*(T-r))*(T-r)
        return val,slope*T/12
    a,x=endpoint(T/2)
    b,y=endpoint(T*3/4)
    _,z=endpoint(T)
    checks += [a,a+x,b-y,b,b+y,Vm-z]
    # Upper cosine. Degree-six Bernstein coefficients multiplied by 6000.
    for k, (q1,q2,q3,q4) in enumerate(zip([60,50,36,21,8,0,0],
            [60,70,76,75,64,40,0],[720,1180,1744,2388,3088,3820,4560],
            [30,35,50,75,100,110,120])):
        checks.append(((t+A)/5-HH/3)*1000*(6+k)-Q*10*q1+f/(1-l)*100*q2+
                      gap*4*q3-R*20*q4-(l*6+k)*1000*ZZ)
    checks += [(t+A-R)/5+q(152,100)*gap-HH/3-ZZ]
    L=1-l
    checks.extend([B1-q(3,1000),-B1-2*L*B2+3*L*L*Z-q(3,1000),q(14,100)+(t+A-R)/5+gap*q(78,100)-HH/3-ZZ])
    return checks
def interval(a,h,j):return V(a,arb(1-j),arb(j),arb(a,h))
ledger=[]
def visit(i,j,n):
    h=q(1,2*n)
    def point(i,j):return interval((2*i+1)*h,h,j)
    s=tests(point(i,0),point(j,1))
    def low(p):return p.a-h*(abs(p.b)+abs(p.c))
    limits=[low(v) for v in s]
    if i==j==0:
        for k in [0,1,2]:
            if s[k].b>0 and s[k].c>0:limits[k]=min(s[k].b.lower(),s[k].c.lower())
    if i==j==n-1:
        for k in [0,1,3]:
            if s[k].b<0 and s[k].c<0:limits[k]=min(-s[k].b.upper(),-s[k].c.upper())
    if all(p>0 for p in limits[:3]+limits[5:15]+limits[17:]) and (limits[3]>0 or limits[4]>0) and (limits[15]>0 or limits[16]>0):
        branch=3 if limits[3]>0 else 4
        branch2=15 if limits[15]>0 else 16
        margin=min(p.lower() for p in limits[:3]+[limits[branch],limits[branch2]]+limits[5:15]+limits[17:])
        m=int((margin*10**13).lower().floor().unique_fmpz())
        assert m>0
        ledger.append((i,j,n,m,branch,branch2))
        return
    if n>=8192:raise ValueError(i,j,n,limits)
    for a in (2*i,2*i+1):
        for b in (2*j,2*j+1):visit(a,b,2*n)
for a in range(4):
    for b in range(4):visit(a,b,4)
out='i0,i1,j0,j1,margin,branch,branch2\n'+''.join(f'{i}/{n*5},{i+1}/{n*5},{j}/{n*5},{j+1}/{n*5},{m}/10000000000000,{b},{b2}\n' for i,j,n,m,b,b2 in ledger)
if sys.argv[1:]==['--write']:Path('mesh.csv').write_text(out)
assert Path('mesh.csv').read_text()==out
print('PASS exact domain',len(ledger),'cells minimum in units 1e-13',min(r[3] for r in ledger),'zero open')
