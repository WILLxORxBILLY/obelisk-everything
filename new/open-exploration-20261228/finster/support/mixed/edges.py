"""Exact projective substitutions on radial triangles."""
from fractions import Fraction as Q
from sympy import Poly,symbols,QQ
from pathlib import Path
import sys,csv
if not __debug__:raise SystemExit("enable assertions")
x,y=symbols("x y")
pol=lambda f:Poly(f,x,y,domain=QQ)
d=pol(1+x+y)
def parameters(a,b):
    u=pol(a*x+b*y)
    T=d*d-2*u*d-u*u
    S=d*d+2*u*d-u*u
    A=d*d+u*u
    V=T*T-A*A
    N=A**4*80+V*A**2*23-20*V**2
    # t=T/(sqrt(2)*A), t^2-1/2=V/(2A^2), k=N/(80A^4)
    return T,S,A,N
def polynomial(e,f,positive):
    t,q,a,k=parameters(e[0],f[0]);s,r,b,j=parameters(e[1],f[1])
    D=2*a*b
    P=2*(t*t*b*b+s*s*a*a)-D**2
    L=q*r-t*s
    M=q*r+t*s
    B=7*(q*r)**2-47*(t*s)**2
    R=k*j
    # Scale 32000*(ab)^4. G*g+... ; p=P/D², B/(50 D²), K=R/(6400*(ab)^4)
    def slack(z,g):
        # z already has denominator D. g has denominator D².
        # K*z² needs D² times the above scale
        return (B+50*g)*(160*(a*b)**2)*D**2+R*(D**2-5*z*z)
    return [slack(0,0 if positive else P),slack(L,0 if positive else -2*t*s*L),
            slack(M,2*t*s*M),slack(D,P+D**2),R-3200*(a*b)**4]
w=Q(5,12)
r=Q(1,9)
regions=[((r,r),(r,-r),True),((r,-r),(r,-w),False),((r,-w),(-w,-w),False)]
rows=[]
def walk(i,path,e,f,positive):
    bad=[]
    for j,p in enumerate(polynomial(e,f,positive)):
        terms=p.terms()
        n=16 if j==4 else 24
        if min(c for m,c in terms)<0 or p.total_degree()!=n or p.degree(x)!=n or p.degree(y)!=n:
            bad.append(j)
    if not bad:
        rows.append([i,path,*e,*f])
        return
    assert len(path)<10,(i,path,bad)
    mid=tuple((a+b)/2 for a,b in zip(e,f))
    walk(i,path+'0',e,mid,positive)
    walk(i,path+'1',mid,f,positive)
for i,(e,f,p) in enumerate(regions):walk(i,"",e,f,p)
out=Path(__file__).with_name('edges.csv')
if sys.argv[1:]==['--write']:
    with out.open('w') as f: csv.writer(f,lineterminator='\n').writerows(rows)
else:
    assert not sys.argv[1:]
    assert list(csv.reader(out.open()))==[list(map(str,r)) for r in rows]
print('PASS',len(rows),'radial triangles,',5*len(rows),'coefficient tests, max depth',max(len(p[1]) for p in rows))
