# Report 186, adapted from Report 36 under boundary/lift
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
    return baseline,u*A*f/h,u*(A+H)*f/h,K,col+lin,col-lin,aa*F(9,4)+bb,l,(a*c+b*d)/2,g
last=row(Jet(F(1,5)))[2]
v=1/(last*last*last)
z=(8-6*v)*7/384
h=v/4+z
d=(16*h-F(8,5)+z*(F(60,7)-F(4,5)))/10
c0=Jet(F(3560,100000)-F(5730,100000)*F(4,7)).sqrt()
h0=Jet(F(21560,100000)).sqrt()
z0=Jet(F(5730,100000)).sqrt()
def feat(x):
    def line(a,b,c,e,g):
        return a*(1-x)+b*x+x*(1-x)*(c+x*(e+g*x))/100000
    return line(c0,0,-1000,0,0),line(h0,h.sqrt(),2299,-892,517),line(z0,z.sqrt(),1467,-1329,674),line(F(21560,100000),d,-738,-751,638)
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
    HH=H*F(1000000,998001);ZZ=Z*F(1000000,998001)
    c=HH/3-2*E/5+ZZ*l
    b2=a2-c
    f=G0*(l+B)*F(5,16)
    arr=[left,right,minus,4*Z*(left/T+a1)-a2*a2,-a2-2*Z*T,L,Z,d1-w,d2-w,W-u[4],W-v[4],
         w-u[5],w-v[5],L+a1,Q,(Z+ZZ)*4*(2*left/T+a1)-b2*b2,-b2-(Z+ZZ)*T,
         2*f*ZZ-c*c,f-c*T+ZZ*T*T/2,f-T*c+T*(G0*F(29,50)-Y/10)]
    # Convert the cubic by substitution in power form, on two intervals.
    p0=left-c*T*T
    p1=T*(a1+2*T*c+ZZ*T*T)
    p2=T*T*(a2-c-2*ZZ*T)
    p3=T*T*T*(Z+ZZ)
    for r in [F(1,2),F(3,4)]:
        h0=p0+r*(p1+r*(p2+r*p3))
        h1=(p1+r*(2*p2+3*r*p3))/4
        h2=(p2+3*r*p3)/16
        arr.extend([h0,h0+h1/3,h0+(2*h1+h2)/3])
    # Exact power-to-Bernstein transform using polynomial interpolation on u=0..6.
    from math import comb
    coef0=(R+W)/5-HH/3
    a=[coef0,-Q/10,f/(1-l),G0,-Y,-ZZ,-l*ZZ]
    for row in coefficients:
        arr.append(sum(xx*yy for xx,yy in zip(row,a)))
    arr.append(coef0+G0*F(38,25)-Y/5-ZZ)
    u2=R+W-H-3*l*Z
    arr.extend([L-F(3,1000),-L-2*(1-l)*u2+3*(1-l)*(1-l)*Z-F(3,1000),F(7,50)+coef0+G0*F(39,50)-Y/5-ZZ])
    return arr
def table():
    from math import comb, factorial
    result=[]
    for k in range(7):
        weights=[]
        # Bernstein b_k=sum a_j binom(k,j)/binom(6,j)
        for n in range(7):
            a=[F(1)]
            for i in range(7):
                if i==n:continue
                a=[(x-i*y)/(n-i) for x,y in zip([F(0)]+a,a+[F(0)])]
            weights.append(sum(F(comb(k,j),comb(6,j))*b for j,b in enumerate(a)))
        row=[]
        for u in map(F,range(7)):
            n=F(3,16)-u/2+3*u*u/8-u**4/16
            v=F(1,10)-3*u/8+u*u/2-u**3/4+u**5/40
            row.append([(1+u)*m for m in [1,(1-u)**2,1-u*u,(68*(1+u)**2-20)/100-u*u,F(1,5)-v-2*u*n]]+[u,F(1)])
        result.append([sum(x*y for x,y in zip(col,weights)) for col in zip(*row)])
    return result
coefficients=table()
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
