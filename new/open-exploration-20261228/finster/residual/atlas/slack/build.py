"""Exact comparison along d=0 equal-shape slices, with polynomial certificates."""
from fractions import Fraction as Q
from itertools import product
from math import comb, isqrt
from pathlib import Path
from collections import defaultdict,Counter
import csv, hashlib, json, subprocess, sys
if not __debug__: raise SystemExit("Assertions must be enabled")
here=Path(__file__).resolve().parent
pin='af428fa80610b086ee44f6834c107fb2fcb6ddfc'
raw=Path(sys.argv[1]).read_bytes() if len(sys.argv)>1 else subprocess.check_output(['git','show',pin+':finster-20261230/eleven/kernel_all.json'])
digest=hashlib.sha256(raw).hexdigest()
assert digest=='3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d'
print('kernel',digest)
tables=json.loads(raw)['K']

# Dictionaries of rational coefficients in (w,z) where z=2 xi.
class P(dict):
    def __init__(self,t):
        d=t if isinstance(t,dict) else {(0,0):t}
        super().__init__((i,Q(v)) for i,v in d.items() if v)
    def __add__(self,t):
        a=defaultdict(Q,self)
        for i,v in P(t).items():a[i]+=v
        return P(a)
    __radd__=__add__
    def __neg__(self):return P({i:-v for i,v in self.items()})
    def __sub__(self,t):return self+-t
    def __rsub__(self,t):return -self+t
    def __mul__(self,t):
        a=defaultdict(Q)
        for (i,j),v in P(t).items():
            for (k,l),u in self.items():a[k+i,l+j]+=v*u
        return P(a)
    __rmul__=__mul__
    def __truediv__(self,t):return self*Q(1,t)
    def __pow__(self,n):
        return P(1) if n==0 else self*(self**(n-1))
    def at(self,x,y):
        return sum(v*x**i*y**j for (i,j),v in self.items())

w=P({(1,0):1})
z=P({(0,1):1})
one=P(1)
coef={}
for name,(basis,terms) in tables.items():
    pair=[defaultdict(Q),defaultdict(Q)]
    for i,j,a,b in terms:
        u,d,t=basis[i]
        v,e,s=basis[j]
        if d or e:continue
        for c,row in zip([a,b],pair):
            row[t+s,u+v]+=Q(c)*(1 if i==j else 2)
    coef[name]=list(map(P,pair))

def algebra(mode,clip=''):
    # Per block, the trace r, determinant p, and sum t of root moduli.
    factors=[]
    for i,x in enumerate([1+z,1-z]):
        p=((x-w**2)/4)**2
        if mode=='aligned':r=t=(w**2+x)/2
        if mode=='opposed':t=(x-w**2)/2;r=-t
        if mode=='transverse':
            r=w**2/2
            t=r if clip[i]=='r' else (x-w**2)/2
        factors.append((r,p,t))
    (r,p,t),(u,q,v)=factors
    L=t*t+v*v-2*(p+q)-(t+v)**2/8
    e=r+u;f=p+q+r*u;g=r*q+u*p
    inv=dict(A=e**3-2*e*f+g,B=e*f-g,C=g,D=e**2-f,E=f,F=e-w**2,G=one,R=z**2/4)
    a,b=[sum(inv[k]*coef[k][j] for k in inv) for j in range(2)]
    return L,a,b

# Arithmetic in Q(sqrt(2)).
zero=(Q(),Q());unit=(Q(1),Q());omega=(Q(),Q(1,2))
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def mul(x,y):return (x[0]*y[0]+2*x[1]*y[1],x[1]*y[0]+x[0]*y[1])
def scale(x,s):return (s*x[0],s*x[1])
def sign(x):
    a,b=x
    if b<0:return -sign((-a,-b))
    return 1 if a>0 or (b>0 and a*a<2*b*b) else 0 if not a and not b else -1
def powers(x,n):
    a=[unit]
    for i in range(n):a.append(mul(a[-1],x))
    return a

def substitute(src,lower=0,upper=1-w**2):
    # Replace z with lower + (upper-lower) * y. Endpoints depend only on w.
    u=lower+z*(upper-lower)
    Y=[one]
    for i in range(max(j for i,j in src)):Y.append(Y[-1]*u)
    return sum(Y[j]*P({(i,0):a}) for (i,j),a in src.items())

def bernstein(a,b,left,right):
    n=max(i for i,j in set(a)|set(b))
    m=max(j for i,j in set(a)|set(b))
    x=powers(left,n); y=powers(add(right,scale(left,-1)),n)
    c=[[zero]*(m+1) for i in range(n+1)]
    for i,j in set(a)|set(b):
        val=(a.get((i,j),Q()),b.get((i,j),Q()))
        for k in range(i+1):
            z=scale(mul(x[i-k],y[k]),comb(i,k))
            c[k][j]=add(c[k][j],mul(val,z))
    for d in [n,m]:
        out=[]
        for i in range(d+1):
            row=[zero]*len(c[0])
            for k in range(i+1):
                f=Q(comb(i,k),comb(d,k))
                row=[add(r,scale(v,f)) for r,v in zip(row,c[k])]
            out.append(row)
        c=list(zip(*out))
    return c

def fmt(p):
    a,b=p
    return str(a) if not b else 'omega' if p==omega else f'{a}+{b}rt2'
ledger=[]
def check(mode,clip,lower,upper,left,right,kind):
    L,a,b=algebra(mode,clip)
    # Prove a uniform quantitative reserve as well as nonnegativity.
    c=Q(1,2**16)
    if clip:
        direction=1 if left==omega or left==split else -1
        target=c*(z+direction*w)
        irr=P(-direction*c/2)
    else:
        target=c*(w**2+Q(1,2)+z**2)
        irr=-c*w
    p=substitute(L-a-target,lower,upper);r=substitute(-b-irr,lower,upper)
    mat=bernstein(p,r,left,right)
    # Put the contact edge at i=0. Reversing index i reflects the parameter.
    if right==omega:mat=mat[::-1]
    n,m=len(mat)-1,len(mat[0])-1
    assert (n,m)==(18,6)
    zeroes=[];bad=[]
    tag=f'{mode}/{clip or "same"} {fmt(left)}..{fmt(right)} {kind}'
    for i,row in enumerate(mat):
        for j,x in enumerate(row):
            if sign(x)<0: bad.append((i,j))
            if sign(x)==0:zeroes.append((i,j))
            ledger.append((tag,i,j,*x))
    print(tag,'zeros',zeroes,'negative',bad)
    if omega in (left,right):
        expect=([(0,0),(0,1),(1,0)] if not clip else
                [(0,j) for j in range(m+1)] if clip in ('cc','rr') else [(0,0)])
    else:expect=[]
    assert zeroes==expect
    if bad:
        assert bad==[(1,1)] and not clip and omega in (left,right)
        D=scale(mul(mat[0][2],mat[2][0]),4*comb(n,2)*comb(m,2))
        G=scale(mul(mat[1][1],mat[1][1]),-n*n*m*m)
        assert sign(add(D,G))==1
        print('  three-term block positive, discriminant negative')
cap=1-w**2
third=(Q(1,3),Q());high=(Q(7,8),Q());split=(Q(41,50),Q())
assert 3*split[0]**2>2
check('aligned','',0,cap/2,zero,third,'lower half')
check('aligned','',cap/2,cap,zero,third,'upper half')
check('aligned','',0,cap,third,omega,'full')
check('aligned','',0,cap,omega,high,'full')
check('aligned','',0,cap,high,unit,'full')
check('opposed','',0,cap,zero,omega,'full')
check('opposed','',0,cap,omega,unit,'full')
check('transverse','cc',0,1-2*w**2,zero,omega,'inner')
check('transverse','cr',1-2*w**2,cap,zero,omega,'outer')
check('transverse','rr',0,2*w**2-1,omega,split,'inner')
check('transverse','cr',2*w**2-1,cap,omega,split,'outer')
check('transverse','rr',0,cap,split,unit,'full')
assert len(ledger)==12*19*7
with (here/'bernstein.csv').open('w',newline='') as f:
    out=csv.writer(f,lineterminator='\n')
    out.writerow(['patch','i','j','a','b'])
    out.writerows(ledger)
print('PASS',len(ledger),'exact coefficients on 12 continuous patches')

# Evaluate the true cost and kernel independently of the Bernstein patches.
# Retain rational endpoints around each Q(sqrt(2)) value with 32 decimals.
D=10**32
N=1<<220
root=isqrt(2*N*N)
assert root**2<2*N*N<(root+1)**2
def bounds(x):
    a,b=x
    t=[a+b*Q(r,N) for r in (root,root+1)]
    lo=min(t)*D;hi=max(t)*D
    l=lo.numerator//lo.denominator
    u=-((-hi.numerator)//hi.denominator)
    assert 0<=u-l<=2
    def decimal(i):
        m,f=divmod(abs(i),D)
        return ('-' if i<0 else '')+str(m)+'.'+str(f).zfill(32)
    return [decimal(l),decimal(u)]

from functools import lru_cache
algebra=lru_cache(None)(algebra)
slides={}
def row(scene,label,x,y):
    assert sign(x)>=0 and sign(y)>=0 and sign(add(add(mul(x,x),y),(-1,0)))<=0
    deg=24
    X=powers(x,deg);Y=powers(y,deg)
    def evalp(p):
        r=zero
        for (i,j),v in p.items():r=add(r,scale(mul(X[i],Y[j]),v))
        return r
    h=add(scale(X[2],2),(-1,0))
    flags=''.join('r' if sign(add(h,scale(y,k)))>=0 else 'c' for k in (-1,1))
    out=dict(label=label,x=fmt(x),z=fmt(y),clip=flags)
    for mode in ('aligned','opposed','transverse'):
        l,a,b=algebra(mode,flags if mode=='transverse' else '')
        cost=evalp(l)
        kernel=add(evalp(a),mul((0,1),evalp(b)))
        gap=add(cost,scale(kernel,-1))
        dx=add(x,scale(omega,-1))
        absolute=scale(dx,sign(dx))
        reserve=scale(add(absolute,y) if mode=='transverse' else add(mul(dx,dx),Y[2]),Q(1,2**16))
        assert sign(add(gap,scale(reserve,-1)))>=0
        assert (sign(gap)==0)==(x==omega and y==zero)
        if sign(gap)==0:
            assert cost==((Q(50 if mode=='aligned' else 2,64)),Q(0))
        out[mode]=dict(L=bounds(cost),K=bounds(kernel),gap=bounds(gap),bound=bounds(reserve))
    slides.setdefault(scene,[]).append(out)
for key,u in [('repeated',Q(0)),('middle',Q(1,2)),('singular',Q(1))]:
    for i in range(41):
        if i==29:row(key,'ω',omega,(u/2,0))
        x=Q(i,40)
        row(key,str(x),(x,0),(u*(1-x*x),0))
for n in range(3,25):
    t=Q(1,2**n)
    row('split',str(n),omega,(t,0))
    row('left',str(n),add(omega,(-t,0)),zero)
    row('right',str(n),add(omega,(t,0)),zero)
(here/'paths.json').write_text(json.dumps(slides,separators=(',',':'))+'\n')
for k,A in slides.items():
    vals=[(Q(a[m]['gap'][0]),m,a['label']) for a in A for m in ['aligned','opposed','transverse']]
    print(k,len(vals),'zeros',sum(v[0]==0 for v in vals),'least positive lower enclosure',min(v for v in vals if v[0]>0),'max',float(max(vals)[0]))
(here/'index.html').write_text((here/'source.html.in').read_text().replace('%%DATA%%',(here/'paths.json').read_text().strip()))
