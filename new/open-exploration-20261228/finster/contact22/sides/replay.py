"""Recompute the certificate from raw kernels, with the opposite contraction and independent bounds."""
from fractions import Fraction as F
from flint import fmpq as Q, fmpq_mpoly_ctx
import csv,sys,json,itertools,hashlib
from pathlib import Path

if not __debug__:
    raise RuntimeError("Assertions required")
src=Path(sys.argv[1])
for line in Path("source.sha256").read_text().splitlines():
    sha,f=line.split()
    assert sha==hashlib.sha256((src/f).read_bytes()).hexdigest()
# 70 steps of the continued-fraction recurrence for sqrt 2.
a,b=1,1
for _ in range(70):
    a,b=a+2*b,a+b
assert abs(a*a-2*b*b)==1 and F(1,b*b)<F(1,10**50)
sqrt2=F(a,b)
def rational(x):
    return Q(x.numerator,x.denominator)
def nano(x):
    return int((10**9*x.numerator)//x.denominator)
def minimum(p):
    terms=p.to_dict()
    multi={}
    e=0
    for j,c in terms.items():
        if any(x>1 for x in j):
            if c<0 or any(x%2 for x in j): e+=abs(c)
        else:
            multi[tuple(i for i,m in enumerate(j) if m)]=c
    def corner(sign):
        m=0
        for js,val in multi.items():
            x=val
            for j in js:
                if sign[j]:x=-x
            m+=x
        return m
    return nano(min(corner(s) for s in itertools.product(range(2),repeat=7))-e)
def parse(token):
    # Float hexadecimal strings parsed as integers times powers of two.
    h,exp=token.split('p')
    n,_,m=h.partition('.')
    return int(n+m,16)*F(2)**(int(exp)-4*len(m))
def cert(row,table,tag):
    print(tag,'polynomial replay')
    a,X,_=Path(tag+'.hex').read_text().splitlines()
    corner,_,_,_,mu,pad,_,_=map(parse,a.split())
    Y=list(map(parse,X.split()))
    k=int(corner)
    w,m,d=(Y[2*j+k//2**(j+3)%2] for j in range(3))
    g=((1-(w-d)**2-d**2-4*m)/2)**2-d**2*(1-2*d**2)
    assert (g-pad)==(F(2)**-53 if tag=='23_200' else 3*F(2)**-55)
    ctx=fmpq_mpoly_ctx.get(('V','L','Y','X','U','M','W'))
    x=[rational(Y[2*i])+(1-z)*rational(Y[2*i+1]-Y[2*i])/2 for i,z in enumerate(ctx.gens()[::-1])]
    w,m,d,u,n,e,S=x
    h=1-w**2+2*w*d-2*d*d-4*m
    j=1-u**2+2*u*e-2*e*e-4*n
    R0=((h*h+j*j)/4+d*d+e*e-d**4-e**4)/2
    side=(h*h/4-d*d*(1-2*d*d))*rational(mu)
    def form(name):
        mons,mat=table[name]
        left=[w**k*d**q*h**i for i,q,k in mons]
        right=[u**k*e**q*j**i for i,q,k in mons]
        assert len(left)<=64
        partial=[ctx.constant(0) for _ in mons]
        for s,r,p,q in mat:
            assert abs(F(q))<10**20
            v=rational(round(F(p)+sqrt2*F(q),19))
            partial[r]+=left[s]*v
            if r!=s:
                partial[s]+=left[r]*v
        return sum(p*q for p,q in zip(partial,right))
    A,B,C,D,E,L,G,R=map(form,'ABCDEFGR')
    H=A-B+C
    h0=minimum(H)
    for sig in [-1,1]:
        t=sig*S
        P=2+E-D+t*(B-2*A)
        constant=(rational(kappa+F(3,4))*S*S-L*(t-w*u)-G-side
                  -A*t**3-D*t**2-P*3*S**2/8-H*(1+sig)*S**3/32)
        p0=minimum(P)
        x0=minimum(D+A*t)
        y0=minimum(D+E+B*t-H*S/4)
        for rs in [-1,1]:
            g=constant-R*rs*R0
            check=(len(g),minimum(g),h0,p0,x0,y0)
            assert check==row[sig,rs], (check,row[sig,rs])
            assert min(check[1:])>320000
            print(sig,rs,*check)
def audit(table,kappa):
    # Independent linear substitution. Clear 4P to reduce each frozen comparison to degree two.
    w=F(11,16)
    m=(1-w**2)/4
    large,small=F(27,32)**2,F(5,32)**2
    S=2*(large+small)
    z=large*small
    theta=F(13,128)
    v=m/theta
    assert F(9,8)<v<S and 0<v/2+2*m<1 and v>4*m
    def linear(name):
        f,t=table[name]
        r=s=0
        for i,j,p,q in t:
            if sum(f[i][:2])+sum(f[j][:2]):continue
            weight=w**(f[i][2]+f[j][2])*(2 if i!=j else 1)
            r+=weight*F(p)
            s+=weight*F(q)
        return (r,s)
    forms=[linear(n) for n in 'ABCDEFG']
    # Evaluate at a bracket containing sqrt(2), widen P and J independently.
    values=[[a+b*t for a,b in forms] for t in (sqrt2-F(1,10**50),sqrt2+F(1,10**50))]
    t2=large**2+small**2+4*z
    t3=2*large*small*(large+small)
    price=2*(large**2+small**2)+(kappa-F(1,4))*S**2
    gaps=[]
    ranges=[]
    for A,B,C,D,E,L,G in values:
        K=(A*(S**3-2*S*t2+t3)+B*(S*t2-t3)+C*t3+D*(S**2-t2)+E*t2+L*(S-w*w)+G)
        gaps.append(price-K)
        P=2-(2*A-B)*S+E-D
        J=A-B+C-16
        assert P>F(1,1000) and J<0
        ranges.append((P,J))
    assert 0<min(gaps)<=max(gaps)<F(16,100000)
    print('price',price,'floor nano',nano(min(gaps)))
    for eps in (0,F(1,10**12)):
        # f(2z)-f(t) = (t-2z) * (-P-J*S/2-J^2*(t+2z)/(4P)).
        A,B=zip(*ranges)
        for p in [(F(9,8)*theta*(1-eps))**2,(S*theta*(1+eps))**2]:
            t=p+z*z/p
            g=(t-2*z)*(-max(A)-max(B)*S/2-min(B)**2*(t+2*z)/(4*min(A)))
            assert g>F(68,10000)
            print('frozen lower floor nano',nano(g))
rows=list(csv.reader(open('certificate.csv')))
assert len(rows)==9
for tag in ('23_200','3_20'):
    kappa=F(tag.replace('_','/'))
    table=json.loads((src/f'kernel_{tag}.json').read_text())
    assert F(table['kappa'])==kappa
    row={(int(i),int(j)):tuple(map(int,v)) for k,i,j,*v in rows[1:] if F(k)==kappa}
    cert(row,table['K'],tag)
    audit(table['K'],kappa)
