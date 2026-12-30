"""Rational root, log and entropy enclosures. No math library required."""
import os, sys, json
from fractions import Fraction as F
from math import isqrt, prod
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('Enable assertions')
D=10**43
d=F(6,7); U=F(4,147); M=1-U; V=M-d*d
def down(x):return F((x*D)//1,D)
def up(x):return -down(-x)
class I:
    def __init__(self,x,y=None):
        self.l=down(F(x))
        self.h=up(F(x if y is None else y))
        assert self.l<=self.h
    def __add__(self,b):
        b=iv(b)
        return I(self.l+b.l,self.h+b.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,b):return self+-iv(b)
    def __rsub__(self,b):return -self+b
    def __mul__(self,b):
        b=iv(b)
        a=[x*y for x in (self.l,self.h) for y in (b.l,b.h)]
        return I(min(a),max(a))
    __rmul__=__mul__
    def inv(self):
        assert self.l*self.h>0
        return I(1/self.h,1/self.l)
    def __truediv__(self,b):return self*iv(b).inv()
    def __rtruediv__(self,b):return self.inv()*b
    def __contains__(self,x):return self.l<=x<=self.h
    def data(self):return list(map(str,[self.l,self.h]))
    def mid(self):return float((self.l+self.h)/2)
def iv(x):return x if isinstance(x,I) else I(x)
def root(x):
    y=isqrt((x*D**2)//1)
    return I(F(y,D),F(y+1,D))

# Enclose 2 atanh((x-1)/(x+1)) by integer operations on [1,2].
def logbase(x):
    assert 1<=x<=2
    y=(x-1)/(x+1)
    a,b=int(y*D),-((-y*D)//1)
    l=h=0
    for k in range(332 if D>10**50 else 49):
        l+=2*a//(2*k+1)
        h-=(-2*b)//(2*k+1)
        a=a*y.numerator**2//y.denominator**2
        b=-((-b*y.numerator**2)//y.denominator**2)
    # Remaining geometric tail is at most 3*y^(2*n+1).
    return I(F(l,D),F(h+3*b,D))
ln2=logbase(F(2))
def logpoint(x):
    assert x>0
    i=0
    while x<1:x*=2;i-=1
    while x>2:x/=2;i+=1
    return logbase(x)+i*ln2
def log(x):return I(logpoint(x.l).l,logpoint(x.h).h)
def bits(x):
    a=(1+x)/2;b=(1-x)/2
    return -(a*log(a)+b*log(b))/ln2
def gauss(a,tau):
    B=U*(M-a)/V
    P=lambda x:(x-tau)*(x*x-M)-B*(x-d)
    s=root(M).l
    roots=[]; endpoint=P(-1)==0 or P(1)==0
    for i,(l,r) in enumerate([(-F(1),-s),(-s,s),(s,F(1))]):
        if P(l)==0 or P(r)==0:
            roots.append(I(l if P(l)==0 else r))
            continue
        assert P(l)*P(r)<0
        for _ in range(128 if a!=a1 else 1000):
            v=(l+r)/2
            if P(v)*(-1)**i>0:r=v
            else:l=v
        roots.append(I(l,r))
    w=[];H=I(0);der=I(0)
    for i,x in enumerate(roots):
        y,z=roots[i-2],roots[i-1]
        den=(x-y)*(x-z)
        w.append((M-(y+z)*d+y*z)/den)
        assert w[-1].l>0
        if 1 in x or -1 in x:continue
        g=bits(x);dg=(log(1-x)-log(1+x))/(2*ln2)
        H+=w[-1]*g
        der+=(dg-2*g*(1/(x-y)+1/(x-z)))/(den*den)
    for k,u in enumerate([1,d,M,d*M,M-U*a,d*M*M+V*B*tau]):
        assert u in sum(y*prod([x]*k) for x,y in zip(roots,w))
    return H,None if endpoint else der*V*B,roots,w

def bound(a):
    t=(M-a)/V
    l=max(F(0),-1+t*(1+d));r=d*t
    global D,ln2
    if a==a1:
        D=10**320
        ln2=logbase(F(2))
        lowi,highi=100,900
        while highi-lowi>1:
            i=(highi+lowi)//2
            if gauss(a,l+(r-l)/2**i)[1].l>0:highi=i
            else:lowi=i
        print('H1 positive displacement bracket from left as fraction of [left,dt]',highi,lowi)
        l,r=l+(r-l)/2**highi,l+(r-l)/2**lowi
    for _ in range(46 if a!=a1 else 1):
        v=(l+r)/2
        out=gauss(a,v)
        if out[1].l>0:l=v
        else:
            assert out[1].h<0
            r=v
    A,dl,X,Y=gauss(a,l)
    Z,dr,_,_=gauss(a,r)
    assert dl.l>0 and dr.h<0
    J=I(max(A.l,Z.l),min(A.h+dl.h*(r-l),Z.h-dr.l*(r-l)))
    assert J.h-J.l<F(1,10**22)
    low=U*bits(root(a))/(1-a)
    b=1-a*U/M
    old=1-M*(1-bits(root(b)))/b
    assert low.h<J.l<J.h<old.l
    print('a',a,'minimum',low.mid(),'maximum',J.mid(),'old bound',old.mid(),'tau',float(l))
    gap=None
    if a==a1:
        assert (l+1-t*(1+d))*2**789==3*(1-t) and (r+1-t*(1+d))*2**788==2*(1-t)
        GL=gauss(a,-1+t*(1+d))[0]
        GR=gauss(a,1-t*(1-d))[0]
        assert GL.l>GR.h
        gap=(J-GL).data()
        assert F(1096,10**246)<F(gap[0])<F(gap[1])<F(1139,10**246)
        print("Sixth dimension gain interval",float(F(gap[0])),float(F(gap[1])))
        print('Right derivative interval',dr.mid(),'left',dl.mid(),'distance upper',float(r-(-1+t*(1+d))))
        D=10**43
        ln2=logbase(F(2))
    return dict(gap=gap,a=str(a),tau=[str(l),str(r)],derivative=[dl.data(),dr.data()],low=low.data(),
                high=J.data(),old=old.data(),leftNodes=[x.data() for x in X],leftWeights=[y.data() for y in Y])
a1=d*d+F(3,4165)
profiles=[bound(v) for v in [a1,d*d+V/4,d*d+V/2,d*d+3*V/4]]
actual=F(9826,150528)*bits(I(F(15,17)))+F(6125,150528)*bits(I(F(29,35)))
assert F(profiles[0]['low'][1])<actual.l<actual.h<F(profiles[0]['high'][0])
print('H1 actual',actual.mid())
def rank(A):
    a=[list(map(F,r)) for r in A]
    k=0
    for j in range(len(a[0])):
        i=next((i for i in range(k,len(a)) if a[i][j]),None)
        if i is None:continue
        a[k],a[i]=a[i],a[k]
        for i in range(k+1,len(a)):
            q=a[i][j]/a[k][j]
            if q:a[i]=[x-y*q for x,y in zip(a[i],a[k])]
        k+=1
    return k
def C(x,j):
    a,b=1,x
    for _ in range(j):a,b=b,2*x*b-a
    return a
orbits=json.load(open('../descent/refresh.json'))['orbit']
for name,o in orbits.items():
    m={F(k):F(w) for k,w in o['mass'].items()}
    c=[sum(w*C(x,j) for x,w in m.items()) for j in range(17)]
    assert c[:o['R']+1]==list(map(F,o['cosines']))
    ranks=[rank([[c[abs(i-j)] for i in range(k+1)]for j in range(k+1)]) for k in range(11)]
    assert ranks==[min(i+1,o['R']) for i in range(11)]
    o.update(allC=list(map(str,c)),ranks=ranks)
    print(name,'Gram ranks',ranks)
for N in range(2,35):
    freq=[0]*(16*N)
    for j in range(-N+1,N):
        for k in (-4*N,4*N):freq[(k+2*j)%(16*N)]+=N-abs(j)
    assert not any(freq[:N]) and min(freq)==0
    assert all(2*freq[2*j]>=N for j in range(2*N-N//2,2*N+N//2+1))
print('Fejer alias and lower band controls for N=2 through 34')
doc=dict(profiles=profiles,actual=actual.data(),orbits=orbits)
p=Path("atlas/envelope.json")
raw=json.dumps(doc,indent=1)+'\n'
if '--build' in sys.argv:p.write_text(raw)
assert p.read_text()==raw
print('PASS')
