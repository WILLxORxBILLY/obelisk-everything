"""Independent expansion of the three endpoint inequalities. python-flint 0.9."""
import json, sys
from pathlib import Path
from flint import arb as B, ctx
ctx.prec = 192
K, N = 6, 6
H = B('0.01002')   # exceeds .01 * 1.001, including enlarged numerical box
W = B(2).sqrt()/2
ZERO = (0,)*N
unit = [tuple(int(i==j) for i in range(N)) for j in range(N)]
class Jet:
    # Truncated multivariate series. rem bounds l1(H) of ALL discarded terms.
    def __init__(self,c,rem=0):
        self.c = c if isinstance(c,dict) else {ZERO:B(c)}
        self.rem=B(rem)
        self.l=[B(0) for _ in range(K+1)]
        for i,v in self.c.items(): self.l[sum(i)] += abs(v)
        for i in range(1,K+1): self.l[i]*=H**i
    def __add__(self,y):
        y=jet(y)
        d=dict(self.c)
        for j,v in y.c.items(): d[j]=d.get(j,0)+v
        return Jet(d,self.rem+y.rem)
    __radd__=__add__
    def __neg__(self): return self*(-1)
    def __sub__(self,y): return self+-jet(y)
    def __rsub__(self,y): return -self+y
    def __mul__(self,y):
        if not isinstance(y,Jet):
            return Jet({j:v*y for j,v in self.c.items()},self.rem*abs(y))
        d={}
        by=[[] for i in range(K+1)]
        for j,v in y.c.items(): by[sum(j)].append((j,v))
        for i,u in self.c.items():
            for a in range(K+1-sum(i)):
                for j,v in by[a]:
                    k=tuple(x+z for x,z in zip(i,j))
                    d[k]=d.get(k,0)+u*v
        r=self.rem*(sum(y.l)+y.rem)+sum(self.l)*y.rem
        for i in range(1,K+1): r+=self.l[i]*sum(y.l[K+1-i:])
        return Jet(d,r)
    __rmul__=__mul__
    def root(self,c0,alpha,root):
        # Known exact constant c0. root=c0^alpha.
        assert (self.c[ZERO]-c0).contains(0) and 0<alpha<1
        x=Jet({i:v/c0 for i,v in self.c.items() if i!=ZERO},self.rem/c0)
        u=sum(x.l)+x.rem
        assert u < 1
        p=Jet(1)
        b=B(1)
        res=Jet(1)
        for i in range(1,K+1):
            p=p*x
            b=b*(alpha+1-i)/i
            res+=p*b
        res.rem+=abs(b)*u**(K+1)/(1-u)
        return res*root
def jet(x): return x if isinstance(x,Jet) else Jet(x)
def shift(fn):return B(json.loads(Path(fn).read_text()).get("shift","0"))
def read(fn):
    from math import comb
    for n,(fs,coef) in json.loads(Path(fn).read_text())['K'].items():
        d={}
        def expand(i,j,v):
            a,b,l=fs[i]
            c,e,m=fs[j]
            for u in range(l+1):
                for t in range(m+1):
                    key=(u,a,b,t,c,e)
                    d[key]=d.get(key,0)+v*comb(l,u)*comb(m,t)*(2**(a+c))*W**(l+m-u-t)
        for i,j,a,b in coef:
            val=B(a)+B(b)*2*W
            expand(i,j,val)
            if i!=j: expand(j,i,val)
        yield n,d
def truncate(d):
    return Jet({i:v for i,v in d.items() if sum(i)<=K},
               sum(abs(v)*H**sum(i) for i,v in d.items() if sum(i)>K))
def build(fn):
    coeff=dict(read(fn))
    eps=shift(fn)
    A,Bb,C,D,E,F,G,R=[truncate(coeff[n]) for n in 'ABCDEFGR']
    y=[Jet({j:B(1)}) for j in unit]
    def side(a,x,d):
        w=a+W
        U=(1-w*w)*.5-d*d
        e=x-w*d
        return w,(U+e)*.5,(U-e)*.5, (U*U-e*e)*.25
    w,m,n,q=side(*y[:3])
    v,b,c,z=side(*y[3:])
    r=q.root(B(1)/64,.25,W/2)*z.root(B(1)/64,.25,W/2)
    # Poles of the all-equal absolute spectrum
    def low(s):
        return r*r*(2+16*eps-10*D-6*E)-s*4*r*r*r*(5*A+5*Bb+C)-F*(4*s*r-w*v)-G
    u=(1+w*w)*(1+v*v)
    S=u.root(B(9)/4,.5,B(3)/2)
    T=m*b+n*c
    P=2-(2*A-Bb)*S-D+E
    p0=P.c[ZERO]-sum(P.l[1:])-P.rem
    # Use a lower dyadic bound in the free-pair penalty
    den=B(int(float(p0)*1024)-1)/1024
    assert 0 < den < p0
    print('P2 >',float(den))
    g=A-Bb+C
    t=g*(m*b-n*c)
    high=(.875+eps-D)*u-A*u*S-F*(S-w*v)-G-P*(u*.25+T)-g*T*S*.5-t*t*(1/(4*den))
    assert R.c[ZERO]>sum(R.l[1:])+R.rem
    print('R lower',R.c[ZERO]-sum(R.l[1:])-R.rem)
    for name,f in [('same',high),('other',low(1)),('opp',low(-1))]:
        # Redundant containment test. Exact cancellation proved separately.
        assert all(f.c.get(k,B(0)).contains(0) for k in [ZERO]+unit)
        rest=f.rem*B(10000)+B('2.1')*(sum(R.l[3:])+R.rem)
        print(name,'tail',rest,'l1',sum(f.l[2:])*10000)
        yield name,f,R,rest
def bounds(x):
    y=float(x)
    from math import nextafter, inf
    a,b=nextafter(y,-inf),nextafter(y,inf)
    if x.is_zero(): return '0 0'
    if abs(x)<B('1e-32'): a,b=-1e-32,1e-32
    assert B(a)<x<B(b)
    return f'{a.hex()} {b.hex()}'

def emit(fn,out):
    for name,f,R,rest in build(fn):
        terms=[]
        for isR,p in enumerate([f,R]):
            for i,v in sorted(p.c.items()):
                d=sum(i)
                if (isR and d>2) or (not isR and d<2) or v.is_zero():continue
                e=d if isR else d-2
                assert d<=6 and e<=4
                terms.append(' '.join(map(str,(isR,e,*i,bounds(v/100**e)))))
        Path(out,name+'.dat').write_text(f'{len(terms)} {bounds(rest)}\n'+'\n'.join(terms)+'\n')
if __name__=='__main__': emit(*sys.argv[1:])
