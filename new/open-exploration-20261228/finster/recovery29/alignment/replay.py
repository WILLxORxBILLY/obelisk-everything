# Report 191, adapted from Report 36 under boundary/lift
"""Independent fixed-point interval enclosure, using a dyadic partition reader."""
from fractions import Fraction as F
from math import isqrt
import csv
if not __debug__:raise SystemExit('enable assertions')
S=10**24
class Bound:
    __slots__=('a','b')
    def __init__(self,a,b):self.a=a;self.b=b
    def __add__(x,y):
        if not isinstance(y,Bound):y=box(y)
        return Bound(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return Bound(-x.b,-x.a)
    def __sub__(x,y):return x+(-y)
    def __rsub__(x,y):return -x+y
    def __mul__(x,y):
        if not isinstance(y,Bound):y=box(y)
        v=x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b
        return Bound(min(v)//S,-(-max(v)//S))
    __rmul__=__mul__
    def inv(x):
        assert x.a>0
        return Bound(S*S//x.b,-(-S*S//x.a))
    def sqrt(x):
        return Bound(isqrt(x.a*S),1+isqrt(x.b*S))
def box(v):
    if isinstance(v,Bound):return v
    return Bound(int(v*S//1),int(-((-v)*S//1)))
class Jet:
    __slots__=('p','a','x','y')
    def __init__(s,p,a=None,x=0,y=0):
        s.p=box(p);s.a=s.p if a==None else box(a);s.x=box(x);s.y=box(y)
    def __neg__(s):return Jet(-s.p,-s.a,-s.x,-s.y)
    def __add__(s,t):
        if not isinstance(t,Jet):t=Jet(t)
        return Jet(s.p+t.p,s.a+t.a,s.x+t.x,s.y+t.y)
    __radd__=__add__
    def __sub__(s,t):return s+(-t)
    def __rsub__(s,t):return -s+t
    def __mul__(s,t):
        if not isinstance(t,Jet):t=Jet(t)
        return Jet(s.p*t.p,s.a*t.a,s.x*t.a+t.x*s.a,s.y*t.a+t.y*s.a)
    __rmul__=__mul__
    def inv(s):
        m=s.a.inv()
        return Jet(s.p.inv(),m,-s.x*m*m,-s.y*m*m)
    def __truediv__(s,t):
        return s*t.inv() if isinstance(t,Jet) else s*F(1,t)
    def __rtruediv__(s,t):return s.inv()*t
    def sqrt(s):
        m=s.a.sqrt()
        v=(m*2).inv()
        return Jet(s.p.sqrt(),m,s.x*v,s.y*v)
def row(i):
    a=(1+i).sqrt();b=(1-i).sqrt()
    f=(11*a-7*b)/4
    G=(10+10*i*i-27*i)/50
    P=G/2; H=i+P*F(3,2); A=F(1,5)-P*F(3,2)
    return a,b,f,G,H,A,P
def unit(i,j):
    a,b,f,G,H,A,P=row(i)
    c,d,h,T,_,_,_=row(j)
    l=(a*c-b*d)/2;g=(20-27*(i+j)+20*i*j)/100
    u=1/(f*f*f)
    cost=u*(A*A-i*H*H-(1-i)*P*P/4)
    K=u*(A+i*H+(1-i)*P/2)
    t=(g-G)/2;r=l-i+F(3,2)*t
    aa=1/(9*f-F(50,9)); bb=(1-i)*u/4
    baseline=cost+aa*r*r+bb*t*t
    col=(aa*9+bb*4)*g/16
    lin=aa*r*F(3,2)+bb*t
    return baseline,u*A*f/h,u*(A+H)*f/h,K,col*F(101,99)+lin,col-lin,aa*F(9,4)+bb,l,(a*c+b*d)/2,g
last=row(Jet(F(1,5)))[2]
v=1/(last*last*last)
z=Jet(F(7,50))
h=v/4+z
cE=z*F(96,175)-F(2,25)+F(3,50)*v
d=(16*h-F(8,5)+z*(F(60,7)-F(4,5)))/10-2*cE
w0=Jet(F(140313,500000))
z0=Jet(F(45069,500000))
c0=(w0-F(9,50)-z0*4/7).sqrt()
def feat(x):
    def line(a,b,c,e,g):
        return a*(1-x)+b*x+x*(1-x)*(c+x*(e+g*x))/1000000
    return line(c0,cE.sqrt(),84763,-162077,45890),line(w0.sqrt(),h.sqrt(),79119,-119809,47016),line(z0.sqrt(),z.sqrt(),7818,63321,-109985),line(w0,d,39973,-83496,14446)
def compute(x,y):
    u=unit(x/5,y/5);v=unit(y/5,x/5)
    D,E,F0,K=[(a+b)/2 for a,b in zip(u[:4],v[:4])]
    l,B,G=u[-3:]
    c1,h1,z1,d1=feat(x)
    c2,h2,z2,d2=feat(y)
    C=F(2,25)+c1*c2;H=h1*h2;Z=z1*z2;R=(d1+d2)/2
    def base(m):return -D-R*G-C*m-H*(m*m-F(1,5))-Z*(m*m*m-3*m/7)
    W=F(27,500)
    left=base(l)
    right=base(Jet(1))+(1-l)*(R*(1+B)-K-W*(1-B))
    minus=base(Jet(-1))+2*(1+l)*(E-(F0-E)*l)
    slope=C+2*l*H+Z*(3*l*l-F(3,7))
    a1=slope-2*l*F0
    a2=2*E-H-3*Z*l
    w=F(23,500)
    Y=(u[6]+v[6])/2
    L=(l+B)*R-K-W*(2-B-l)-slope
    Q=R+W-2*E
    G0=R-w
    T=1+l
    c=H/3+Z*l
    b2=a2-c*F(1003,1000)
    U=F(3,8)
    u2=R+W-H-3*l*Z
    arr=[left,right,minus,4*Z*(left/T+a1)-a2*a2,-a2-2*Z*T,L-F(1,100),Z,d1-w,d2-w,W-u[4],W-v[4],
         w-u[5],w-v[5],a1-F(1,20),a2+F(1,2),8*Z*(left/U+a1)-b2*b2,-b2-4*Z*U,
         -L-2*(1-l)*u2+3*(1-l)*(1-l)*Z-F(1,100),G0*F(21,50)-H/3,G0*F(97,100)-H/3-Z,
         F(1,2)-R-W,G0*F(49,100)-c]
    arr.append(left+U*(a1+U*(b2+2*Z*U)))
    # Convert the cubic by substitution in power form on each interval.
    delta=(T-2*U)/4
    for i in range(5):
        if i<4:
            p0=left-c*U*U
            p1=a1+Z*U*U
            p2=a2
            p3=Z
            r=U+delta*i
        else:
            p0=left-c*T*T
            p1=a1+2*T*c+Z*T*T
            p2=a2-c-2*Z*T
            p3=2*Z
            r=T-U
            delta=Jet(U)
        h0=p0+r*(p1+r*(p2+r*p3))
        h1=(p1+r*(2*p2+3*r*p3))*delta
        h2=(p2+3*r*p3)*delta*delta
        arr.extend([h0,h0+h1/3,h0+(2*h1+h2)/3])
    return arr
nextra=0
def verify(a,b,r,branch,branch2):
    global nextra
    q=2*r.denominator//r.numerator
    x=Jet(a+r/2,Bound(int(S*a),int(S*(a+r))),1,0)
    y=Jet(b+r/2,Bound(int(S*b),int(S*(b+r))),0,1)
    ps=compute(x,y)
    for i,p in enumerate(ps):
        if i in (3,4) and i!=branch:continue
        if i in (15,16) and i!=branch2:continue
        if a==b==0 and i in (0,1,2) and p.x.a>0 and p.y.a>0:continue
        if a==b==1-r and i in (0,1,3) and p.x.b<0 and p.y.b<0:continue
        if p.p.a*q<=max(-p.x.a,p.x.b)+max(-p.y.a,p.y.b):
            if r<=F(1,65536):raise ValueError(a,b,r,i)
            nextra+=1
            for c in [a,a+r/2]:
                for d in [b,b+r/2]:verify(c,d,r/2,branch,branch2)
            return
def scan():
    cells=set()
    for row in csv.DictReader(open('mesh.csv')):
        a,b,c,d=[5*F(row[k]) for k in ('i0','i1','j0','j1')]
        r=b-a
        assert r==d-c and r.numerator==1 and (r.denominator&(r.denominator-1))==0
        assert (a/r).denominator==(c/r).denominator==1
        assert (a,c,r) not in cells
        assert row['branch'] in ('3','4') and F(row['margin'])>0
        cells.add((a,c,r))
        assert row['branch2'] in ('15','16')
        verify(a,c,r,int(row['branch']),int(row['branch2']))
    n=len(cells)
    def tile(a,b,r):
        if (a,b,r) in cells:cells.remove((a,b,r));return
        assert r>F(1,8192)
        for c in (a,a+r/2):
            for d in (b,b+r/2):tile(c,d,r/2)
    tile(F(0),F(0),F(1))
    assert not cells
    print('PASS fixed-point replay of',n,'boxes,',nextra,'extra quarterings, exact cover')
scan()
