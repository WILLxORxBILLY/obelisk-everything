"""Direct seven-variable certificates and algebraic endpoint controls."""
from fractions import Fraction as Q
from flint import fmpq_mpoly_ctx, fmpq
import csv,hashlib,io,json,math,sys
from pathlib import Path
if not __debug__:
    raise RuntimeError("Assertions required")
pp=Path(sys.argv[1]).resolve()
for line in Path("source.sha256").read_text().splitlines():
    digest,fn=line.split()
    assert hashlib.sha256((pp/fn).read_bytes()).hexdigest()==digest
root=math.isqrt(2*10**100)
assert root**2 < 2*10**100 < (root+1)**2
def exact(x):
    return fmpq(x.numerator,x.denominator)
def features(fs,w,m,d):
    h=1-(w-d)**2-d*d-4*m
    return [h**i*d**j*w**k for i,j,k in fs]
def coef(a,b):
    assert abs(Q(b))<10**20
    x=10**18*(Q(a)+Q(b)*Q(root,10**50))
    return exact(Q(x.numerator//x.denominator,10**18))
assert 64**2*2*Q(1,10**18)<Q(1,10**14)
def lower_bound(p):
    v=[fmpq(0) for i in range(128)]
    r=fmpq(0)
    for j,x in p.terms():
        if max(j)<=1:
            v[sum(z<<i for i,z in enumerate(j))]=x
        elif all(e%2==0 for e in j):
            r+=min(0,x)
        else:
            r-=abs(x)
    for i in range(7):
        for j in range(128):
            k=j^(1<<i)
            if k<j:
                v[k],v[j]=v[k]-v[j],v[k]+v[j]
    return min(v)+r
def nano(x):
    return int(x.numerator*10**9//x.denominator)
def test(p):
    v=nano(lower_bound(p))
    assert v>1
    return v
def readhex(tag):
    h,x,cost=Path(tag+'.hex').read_text().splitlines()
    corner,fam,kind,s,mu,pad,res,tol=[Q(float.fromhex(t)) for t in h.split()]
    X=[Q(float.fromhex(t)) for t in x.split()]
    assert corner.denominator==1 and 0<=corner<128 and (fam,kind,s)==(-1,3,1)
    assert mu>0 and res>=tol and len(X)==14 and 0<X[-2]<=X[-1]<=Q(1,4)
    assert all(X[i]<X[i+1] for i in range(0,14,2))
    w,m,d=[X[2*i+(int(corner)>>(3+i)&1)] for i in range(3)]
    g=((1-w*w)/2-d*d+w*d-2*m)**2-d*d+2*d**4
    assert pad<g<0
    print(tag,'calls',cost.split()[1],'corner',corner,'g',g,'g-pad',g-pad,'defect',mu*(g-pad))
    return X,mu
def forms(ker,X,ctx):
    w,m,d,u,n,e,S=X
    forms=[]
    for name in 'ABCDEFGR':
        fs,entries=ker['K'][name]
        assert len(fs)<=64 and all(min(t)>=0 for t in fs)
        assert len({tuple(sorted((i,j))) for i,j,_,_ in entries})==len(entries)
        L=features(fs,w,m,d)
        R=features(fs,u,n,e)
        z=[ctx.constant(0)]*len(fs)
        for i,j,a,b in entries:
            assert 0<=i<len(fs) and 0<=j<len(fs)
            q=coef(a,b)
            z[i]=z[i]+q*R[j]
            if i!=j:
                z[j]=z[j]+q*R[i]
        forms.append(sum(l*r for l,r in zip(L,z)))
    return forms
def leaf(tag,ker,out):
    b,mu=readhex(tag)
    ctx=fmpq_mpoly_ctx.get(tuple("abcdefg"))
    X=[exact((b[2*i]+b[2*i+1])/2)+y*exact((b[2*i+1]-b[2*i])/2)
       for i,y in enumerate(ctx.gens())]
    w,m,d,u,n,e,S=X
    xi=(1-w*w)/2-d*d+w*d-2*m
    yi=(1-u*u)/2-e*e+u*e-2*n
    g=xi**2-d*d+2*d**4
    rmax=(xi**2+d*d-d**4+yi**2+e*e-e**4)/2
    A,B,C,D,E,F,G,R=forms(ker,X,ctx)
    H=A-B+C
    h0=test(H)
    for sig in [1,-1]:
        E2=S*S*3/8
        E3=S**3/16 if sig>0 else 0
        P2=2-(2*A-B)*sig*S+E-D
        p0,x0,y0=map(test,[P2,D+sig*A*S,D+E+sig*B*S-H*S/4])
        for r in [1,-1]:
            v=(exact(Q(3,4)+Q(ker['kappa']))*S*S-A*sig*S**3-D*S**2-F*(sig*S-w*u)-G
               -P2*E2-sig*H*E3-r*R*rmax-exact(mu)*g)
            v0=test(v)
            assert v0>(1210000 if tag=='23_200' else 326000)
            out.writerow([ker['kappa'],sig,r,len(v),v0,h0,p0,x0,y0])
# Exact Q(sqrt(2)) sign by squaring, no decimal comparisons.
class Field:
    def __init__(self,a,b=0):
        self.a,self.b=Q(a),Q(b)
    def __add__(self,z):
        z=z if isinstance(z,Field) else Field(z)
        return Field(self.a+z.a,self.b+z.b)
    __radd__=__add__
    def __neg__(self):
        return Field(-self.a,-self.b)
    def __sub__(self,z):
        return self+-z
    def __rsub__(self,z):
        return -self+z
    def __mul__(self,z):
        z=z if isinstance(z,Field) else Field(z)
        return Field(self.a*z.a+2*self.b*z.b,self.b*z.a+self.a*z.b)
    __rmul__=__mul__
    def __truediv__(self,z):
        z=z if isinstance(z,Field) else Field(z)
        norm=z.a*z.a-2*z.b*z.b
        return self*Field(z.a/norm,-z.b/norm)
    def pos(self):
        a,b=self.a,self.b
        if b==0:return a>0
        if a==0:return b>0
        if a>0:return b>0 or a*a>2*b*b
        return b>0 and 2*b*b>a*a
def certified_floor(x):
    n=nano(x.a+x.b*Q(root,10**50))
    assert (x-Q(n,10**9)).pos() and (Q(n+1,10**9)-x).pos()
    return n
def frozen(tag,ker):
    w,m,S,theta,s0=Q(11,16),Q(135,1024),Q(377,256),Q(13,128),Q(9,8)
    assert 4*m==1-w*w and S==1+w*w
    z=m*m
    v=m/theta
    assert s0<v<S and 2*m<v/2 and 0<v/2+2*m<1
    co=[]
    for name in 'ABCDEFGR':
        fs,entries=ker['K'][name]
        f=[0 if a or b else w**c for a,b,c in fs]
        co.append(sum((Field(a,b)*f[i]*f[j]*(1+(i!=j)) for i,j,a,b in entries),Field(0)))
    A,B,C,D,E,F,G,R=co
    P=2-(2*A-B)*S+E-D
    H=A-B+C
    J=H-16
    assert (P-Q(1,1000)).pos()
    price=(Q(3,4)+Q(ker['kappa']))*S*S-2*(S*S/4+2*z)
    pricegap=(Q(3,4)+Q(ker['kappa']))*S*S-A*S**3-D*S**2-F*(S-w*w)-G-P*(S*S/4+2*z)-H*z*S
    assert (pricegap).pos() and (Q(16,100000)-pricegap).pos()
    print(tag,'matrix price',price,'actual gap floor nano',certified_floor(pricegap))
    def pen(p):
        q=z*z/p
        return (P+J*S/2)*(p+q)+J*J*(p-q)**2/(4*P)
    for eps in (0,Q(1,10**12)):
        l,h=(s0*theta*(1-eps))**2,(S*theta*(1+eps))**2
        assert 0<l<z<h
        gaps=[certified_floor(pen(z)-pen(p)) for p in [l,h]]
        assert min(gaps)>6800000
        print(tag,'corner deficits floor nano',eps,*gaps)
output=io.StringIO()
out=csv.writer(output,lineterminator='\n')
out.writerow(['kappa','pole','Rsign','terms','gap_nano','H_nano','P2_nano','X_nano','Y_nano'])
for tag in ('23_200','3_20'):
    kernel=json.loads((pp/f'kernel_{tag}.json').read_text())
    assert kernel['kappa']==tag.replace('_','/')
    leaf(tag,kernel,out)
    frozen(tag,kernel)
if '--emit' in sys.argv[2:]:
    Path('certificate.csv').write_text(output.getvalue())
assert Path('certificate.csv').read_text()==output.getvalue()
print(output.getvalue(),end='')
