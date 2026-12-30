"""Independent skew-matrix replay, by exterior products and orbit polynomials."""
import csv,itertools as it
from pathlib import Path
import sympy as s
if not __debug__:raise SystemExit("enable assertions")
Q=s.Rational
L=list(it.combinations(range(5),2))
E=s.eye(5)
Z=[E[:,j]-E[:,4] for j in range(4)]
B=[a*b.T-b*a.T for a,b in it.combinations(Z,2)]
def dot(a,b):return (a.T*b).trace()/2
def sign(v):
 return (-1)**sum(int(a>b) for a,b in it.combinations(v,2))
pf=[]
for a,b in L:
 for c,d in L:
    if len({a,b,c,d})==4:
        h=10-a-b-c-d
        pf.append((a,b,c,d,h,sign([a,b,c,d,h])))
r=s.sqrt(2)
def gram(a,b,n):
 # n has two unit coordinates, hence physical normal n/sqrt(2)
 v=sum(sign*a[i,j]*b[k,l]*n[h] for i,j,k,l,h,sign in pf)
 return dot(a,b)-(a*n).dot(b*n)/2-v*r/2
D=s.Matrix(6,6,lambda i,j:dot(B[i],B[j]))
pre=[]
for p in L:
 n=E[:,p[0]]+E[:,p[1]]
 J=s.ones(5,1)-n
 F=(2*J*J.T/3-E)*s.diag(*list(s.ones(5,1)-2*n))
 for h in [-1,1]:
    A=[u+h*F*u*F.T for u in B]
    M=s.Matrix(6,6,lambda i,j:gram(A[i],A[j],n))
    pre.append((set(p),h,M))
# Evaluate at 0 through 6, then reduce the interpolant at sqrt(2).
def weights(n):
 out=[]
 for i in range(n+1):
    b=s.S.One
    for j in range(n+1):
        if i!=j:b*=(r-j)/(i-j)
    out.append(b.expand())
 return out
W={k:weights(k) for k in range(1,7)}
R=list(csv.DictReader(Path('walsh.csv').open()))
assert len(R)==96 and D.det()>0
t=s.Symbol('t')
spectra={}
for n in range(3):
 for c in it.combinations(range(5),n):
    M=sum((m for p,h,m in pre if (-1)**len(p.intersection(c))==h),s.zeros(6))
    nodes=[M.subs(r,i) for i in range(7)]
    Fs=[(m-Q(4,5)*D)*11520 for m in nodes]
    for j in range(1,7):
        row=R.pop(0)
        assert row['character']==(''.join(str(k+1) for k in c) or '0')
        a=sum(w*f[:j,:j].det() for w,f in zip(W[j],Fs)).expand()
        assert a==int(row['rational'])+int(row['rho'])*r and a>0
    p=s.factor(sum(w*(D.inv()*m).charpoly(t).as_expr() for w,m in zip(W[6],nodes)).expand())
    assert spectra.setdefault(n,p)==p
    if len(c)==0 or c in [(0,), (0,1)]:
        low=(28-8*s.sqrt(10))/3
        assert min(s.real_roots(p))>=low and low>Q(9,10)
        if len(c)==0: assert p.subs(t,low).simplify()==0
for h,p in spectra.items():print('order',h,'characteristic polynomial',p)
# Independent endpoint tests and exact transfer bounds.
l=s.sqrt(Q(200,83));u=s.sqrt(Q(200,77))
a=s.sqrt(Q(5,2));e=Q(1,10000)
dr=u/(2*Q(77,100))
d2=3*u/(8*a*Q(77,100)**2)
ratio=(l+1)/(l-1)
tail=ratio/(l-1-e)
K=ratio+tail*e
k=2*dr/(l-1)**2
assert 4*dr**2/Q(19,5)+d2+2 < 4
assert 2*(1+K**2)/Q(19,5)+tail+k**2/8 < 28
assert Q(6,100)*dr+(1+K)*e<Q(7,100)
m=l-1-e-Q(1,100)
assert Q(387,100)*m*(m+2)/(2*u**4)>Q(39,100)
assert Q(78,1000)*Q(1,40)/(2*e)-8==Q(7,4)
assert Q(21,100)-Q(1,100)==Q(1,5)
assert (Q(3072,1000)+Q(4,5))**2/4 < Q(16,3)*Q(73,100)
assert Q(4,25)**2*2+Q(3072,1000)*Q(4,25)<Q(73,100)
print('96 exterior-algebra minors match. Sharp spectral minimum exceeds 9/10. Contact error and averaging reserve passed.')

# Symbolic balanced product. r,s are radii, m is cosine and sig the sign.
r,rp,m=s.symbols('r rp m')
w,wp=r*r-1,rp*rp-1
H=1+r*rp*m
for sig in (-1,1):
    t=sig*H
    half=sig+t/wp
    norm2=r*r+(t*rp/wp)**2-2*sig*r*rp*t*m/wp
    assert s.cancel(wp*(half**2-norm2)-H**2+w*wp)==0
    assert s.expand(s.limit(wp*(half**2-norm2),rp,1)-(1+r*m)**2)==0
    if sig==-1:assert half.subs({r:Q(3,2),rp:2,m:-1})==-Q(1,3)
assert (H**2-w*wp).subs({r:Q(3,2),rp:2,m:-1})==Q(1,4)
print('Both overall signs, Clifford discriminant and singular limit verified')
