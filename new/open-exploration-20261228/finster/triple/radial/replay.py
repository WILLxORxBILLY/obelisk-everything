"""Read the partition only. Re-check every test via Arb Hessians and cubic interpolation."""
import csv,sys
from pathlib import Path
from functools import lru_cache
from flint import arb, ctx
if not __debug__:raise SystemExit("requires assertions")
ctx.prec=100
def q(n,d=1):return arb(n)/d
O=q(0);one=q(1)
class Jet:
    __slots__=('v','x','y','a','b','c')
    def __init__(s,v,x=O,y=O,a=O,b=O,c=O):s.v,s.x,s.y,s.a,s.b,s.c=v,x,y,a,b,c
    def __add__(s,t):
        if isinstance(t,Jet):return Jet(s.v+t.v,s.x+t.x,s.y+t.y,s.a+t.a,s.b+t.b,s.c+t.c)
        return Jet(s.v+t,s.x,s.y,s.a,s.b,s.c)
    __radd__=__add__
    def __sub__(s,t):return s+(-t)
    def __neg__(s):return Jet(-s.v,-s.x,-s.y,-s.a,-s.b,-s.c)
    def __rsub__(s,t):return (-s)+t
    def __mul__(s,t):
        if isinstance(t,Jet):
            return Jet(s.v*t.v,s.v*t.x+t.v*s.x,s.v*t.y+t.v*s.y,
                       s.a*t.v+s.v*t.a+2*s.x*t.x,s.b*t.v+s.v*t.b+s.x*t.y+s.y*t.x,
                       s.c*t.v+s.v*t.c+2*s.y*t.y)
        return Jet(s.v*t,s.x*t,s.y*t,s.a*t,s.b*t,s.c*t)
    __rmul__=__mul__
    def __truediv__(s,t):return s*(one/t)
    def __rtruediv__(s,t):
        w=t/s.v
        return s.chain(w,-w/s.v,2*w/(s.v*s.v))
    def sqrt(s):
        w=s.v.sqrt()
        return s.chain(w,one/(2*w),-one/(4*w*s.v))
    def chain(s,w,d,e):
        return Jet(w,d*s.x,d*s.y,d*s.a+e*s.x*s.x,d*s.b+e*s.x*s.y,d*s.c+e*s.y*s.y)
    def pd(s):return s.a>0 and s.a*s.c>s.b*s.b
def sq(x):return x*x
w,u,p,r,a,b,e,g,*coeff=[q(t,10**6) for t in
 (477847,170319,0,0,-8430188,-3620337,641489,1122345,262695,0,
 -78040,17682,-71989,-119363,0,23874,15322,-68558)]
u=9*w/25
z=(23*w-4)/40
W=(one,w,(w-4*z/7-q(1,10)).sqrt(),w.sqrt(),z.sqrt())
D=(u.sqrt(),25*u/9,(1187*u/1050).sqrt(),(317*u/144).sqrt(),(281*u/144).sqrt())
dW=(a/2,p,(-a/10-w+p-4*e/7-q(11,25))/(2*W[2]),(p-23*w/40+q(17,100))/(2*W[3]),e/(2*W[4]))
dD=(b/(2*D[0]),r,(r/2-1471*u/600-2*b/25-16*g/175)/(2*D[2]),
    (5*r/4-9347*u/3600-b/10-3*g/5)/(2*D[3]),g/(2*D[4]))
def data(i):
    x=i*5
    U,k,c,h,z=[sq(1-x)*((1+2*x)*L+i*m)+sq(x)*((3-2*x)*R+(i-q(1,5))*n)
               +sq(x*(1-x))*(A+(x-q(1,2))*B)
               for L,m,R,n,A,B in zip(W,dW,D,dD,coeff[:5],coeff[5:])]
    P=(10-27*i+10*i*i)/100
    T=q(1,5)-P;M=i+P;N=T+i*M
    o=(i-q(1,10))*q(2232817,10**6)
    return sq(U),k,c/(1+sq(o)).sqrt(),h,z,o,P,T,M,N
def tests(i,j):
    U,k,c,h,z,o,P,T,M,N=data(i)
    V,K,C,H,Z,L,R,S,B,Y=data(j)
    A=((1+i)*(1+j)).sqrt()/2;t=((1-i)*(1-j)).sqrt()/2
    l=A-t;b=A+t;G=(20+20*i*j-27*(i+j))/100
    d=(k+K)/2;cc=c*C*(1+o*L);hh=H*h;zz=z*Z
    prem=(sq(i-j)+25*(sq(i*(q(1,5)-i))+sq(j*(q(1,5)-j))))/10000
    base=(U*(-T*T+i*M*M+N*P)+V*(-S*S+j*B*B+Y*R))/2-d*G-prem
    c0=hh/3+zz*l
    a0=base-cc*l-hh*(l*l-q(1,5))-zz*l*(l*l-q(3,7))
    a1=cc+2*l*hh+zz*(3*l*l-q(3,7))
    a2=-hh-3*l*zz
    top=base-cc-4*hh/5-4*zz/7+(1-l)*(d*(1+b)-(U*N+V*Y)/2)
    slope=d*(l+b)-(U*N+V*Y)/2-a1
    F=1+j-i;E=1+i-j;t=1+l
    j1=a1-l*(U*F*(T+M)+V*E*(S+B))
    j2=a2-c0+U*F*(T-F*R/2)+V*E*(S-E*P/2)
    m0=a0+l*l*(U*sq(T+M)/R+V*sq(S+B)/P)/2
    m1=a1-l*(U*T*(T+M)/R+V*S*(S+B)/P)
    m2=a2+(U*T*T/R+V*S*S/P)/2
    dis=4*zz*(m1+2*m0/(1-l))-sq(m2-m0/sq(1-l))
    def end(x):
        r=t-x
        return (m0+r*(m1+r*(m2+r*zz))-sq(x)*(c0-r*zz),
                -m1-r*(2*m2+3*r*zz)-2*x*(c0-r*zz)-sq(x)*zz)
    m,sm=end(O);n,sn=end(t/4);p,sp=end(t/2)
    return (a0,top,m,dis,-m2-2*t*zz,8*zz*(j1+2*a0/t)-sq(j2),-j2-2*t*zz,
            m+sm*t/12,n-sn*t/12,n,n+sn*t/12,p-sp*t/12,p,
            a0+t/2*(j1+t/2*(j2+t*zz)),slope,zz,k,K,T*t/2-(T+M)*l,S*t/2-(S+B)*l,
            11*d/10-hh/3-zz,2*d*A*zz-c0*c0,d/2-c0,P,R,m0,a0+t/2*(j1+t/2*(j2+c0+t*zz/2)),4*zz*(j1+2*a0/t)-sq(j2+c0),-j2-c0-t*zz)
def run(x,y):return tests(Jet(x,one),Jet(y,O,one))
count=0
def prove(x,y,h,depth=0):
    global count
    rad=arb(0,h);u=run(x,y);v=run(x+rad,y+rad);anchor=None
    side=(q(1,5) if x+y>q(1,5) else O)
    def ok(k):
        nonlocal anchor
        b=u[k];t=v[k]
        if t.v>0 or b.v+rad*b.x+rad*b.y+arb(h*h/2,h*h/2)*(t.a/2+t.c/2)+rad*rad*t.b>0:return True
        if k not in ((0,1,3) if side>0 else (0,1,2,25)):return False
        if abs(x-side)+abs(y-side)>q(1,40):return False
        if anchor is None:anchor=run((x+rad).union(side),(y+rad).union(side))
        return anchor[k].pd()
    if (ok(3) or ok(4)) and (ok(5) or ok(6)) and (ok(27) or ok(28)) and all(ok(k) for k in [0,1,2,*range(7,27)]):
        count+=1;return
    assert depth<16,(x,y,h,[i for i in range(26) if not ok(i)])
    for a in [-1,1]:
        for b in [-1,1]:prove(x+a*h/2,y+b*h/2,h/2,depth+1)
with Path(__file__).with_name("mesh.csv").open() as f:
    rows=list(csv.DictReader(f))
paths={r['path'] for r in rows}
assert len(rows)==len(paths) and all(set(p)<=set('0123') for p in paths)
def cover(s,x,y,h):
    if s in paths:paths.remove(s);prove(x,y,h);return
    assert len(s)<23
    for i in range(4):cover(s+str(i),x+(1 if i&1 else -1)*h/2,y+(1 if i&2 else -1)*h/2,h/2)
cover("",q(9,100),q(9,100),q(13,100))
assert not paths
print("Arb replay",len(rows),"ledger cells",count,"accepted after subdivision")
