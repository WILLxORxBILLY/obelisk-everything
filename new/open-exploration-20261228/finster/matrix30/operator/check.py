"""Exact replay over Z[i,r,e]/(r^2-2), plus rational inequalities."""
from itertools import combinations,product
import sympy as s
from sympy.polys.matrices import DomainMatrix as DM
from sympy.polys.domains import ZZ_I
if not __debug__:
    raise RuntimeError("Refusing disabled checks")
r,e=s.symbols("r e")
K=ZZ_I.poly_ring(r,e)
def dm(a):
    return DM.from_Matrix(a).convert_to(K).to_dense()
I=dm(s.eye(4))
# Substitute r^2=2 in each coordinate (integers only).
def reduce(x):
    a=[0,0]
    for (m,n),z in x.items():
        a[m%2]+=ZZ_I.to_sympy(z)*(2**(m//2))*e**n
    return a[0]+r*a[1]
def tr(x):
    return reduce(sum(x.to_list()[i][i] for i in range(4)))
def null(x):
    return all(not reduce(v) for row in x.to_list() for v in row)
X=s.Matrix([[0,1],[1,0]]); Z=s.diag(1,-1);Y=s.I*X*Z
G=[dm(s.kronecker_product(Z,x)) for x in [X,Y,Z]]
G+=[dm(s.kronecker_product(x,s.eye(2))) for x in [X,Y]]
V=range(5)
edges=list(combinations(V,2))
for i in V:
    assert null(G[i]*G[i]-I)
for i,j in edges:
    assert null(G[i]*G[j]+G[j]*G[i])
B={ij: G[ij[0]]*G[ij[1]]*K.from_sympy(s.I) for ij in edges}
def circle(i):
    return G[i-1]*G[(i+1)%5]*K.from_sympy(s.I)
def split(i,u,z):
    return I+G[i]*K.from_sympy(u*r)+circle(i)*K.from_sympy(z*e)
states=list(product(V,[1,-1],[1,-1]))
A={x:split(*x) for x in states}
l=e**2
S=1-6*l+l*l
H=1+10*l+l*l
for a in A.values():
    assert [reduce(x) for x in a.charpoly()]==[1,-4,2-2*l,4+4*l,S]
classes={}
for x,y in product(states, repeat=2):
    i,u,z=x; j,v,w=y
    k=(0 if u==v else 2)+(z!=w) if i==j else 3+min((i-j)%5,(j-i)%5)
    classes[k]=classes.get(k,0)+1
    a=A[x]*A[y]
    h=[3+l,3-l,-1+l,-1-l,1,1][k]
    P=[17+18*l+l*l,17-6*l+l*l,1+2*l+l*l,1+10*l+l*l,1-2*l+l*l,1+6*l-l*l][k]
    assert tr(a)==4*h and tr(a*a)==4*P
    if k>=4:
        assert [reduce(c) for c in a.charpoly()]==[1,-4,s.expand(8-2*P),-4*(1+2*l+l*l),s.expand(S*S)]
print("400 exact products by contacts",sorted(classes.items()))
# Compression of every basis input for either ordered endpoint.
for (i,j),u,v in product(edges,[1,-1],[1,-1]):
    p=I*2+(G[i]*u-G[j]*v)*K.from_sympy(r)  # 4P
    assert null(p*p-p*4)
    for k,sign in [(i,u),(j,v)]:
        for kl,b in B.items():
            if k in kl:
                continue
            Y=(I*2-G[k]*K.from_sympy(sign*r))*b
            c=I*0
            for ab,g in B.items():
                if not ({i,j}&set(ab)):
                    c=c+g*K.from_sympy(tr(g*Y)/4)
            L=G[i]*K.from_sympy(u*r)-I
            f=L*b*L if k==i else b
            assert null(p*(f*2-c)*p)
        # 200b: scalar cross terms and cancellation of tilt on the other sign.
        first = k==i
        L=G[i]*K.from_sympy(u*r)-I
        for axis in V:
            q0=G[axis]
            scalar= (-u if axis==i else v if axis==j else 0)*(1 if first else -1)
            f=L*q0*L if first else q0
            assert null(p*(f*2-I*K.from_sympy(scalar*r))*p)
        for kl,b in B.items():
            if k not in kl: continue
            # Sum coordinates from compressions at opposite other signs.
            pm=I*2+(G[i]*u+G[j]*v)*K.from_sympy(r)*(1 if first else -1)
            for ab,g in B.items():
                if not ({i,j}&set(ab)):
                    assert not tr(g*(p*b+pm*b))
print("400 scalar projections and 960 tilt coordinate cancellations")
print("480 split compression identities")
# Rational checks in variable l (independent of matrix representation).
t=s.Symbol("t"); y=s.Symbol("y")
def pos(f):
    p=s.Poly(s.expand(f),t)
    assert p.nth(0)>sum(abs(p.nth(i))*s.Rational(1,10000)**i for i in range(1,p.degree()+1))
base=S.subs(e**2,t); cap=H.subs(e**2,t)
floor=s.Rational(7,50)*base
for k,(h,P) in enumerate(zip([3+t,3-t,-1+t,-1-t,1,1],[17+18*t+t*t,17-6*t+t*t,1+2*t+t*t,1+10*t+t*t,1-2*t+t*t,1+6*t-t*t])):
    K0=s.Rational(2,3)*h*h+s.Rational(1,6)*P-s.Rational(52,75)*cap-floor
    if k<4:
        val=s.Rational(43,50)*P-s.Rational(18,25)*h*h
        assert not s.expand(val*100-[814,814,14,14][k]-[1116,-84,316,716][k]*t-14*t*t)
        assert not s.expand(val-floor-K0-s.Rational(832,75)*t)
    if k>=2:
        pos(s.cancel(-K0/t))
    if k>=4:
        f=(1+y)**4-4*(1+y)**3+(8-2*P)*(1+y)**2-4*(1+t)**2*(1+y)+base**2
        b=s.Poly(s.cancel((f-y**4)/t),y)
        assert b.degree()==2
        for j,n in enumerate([33,34,13]):
            pos(n+b.nth(j));pos(n-b.nth(j))
        assert b.nth(0).subs(t,0)==-[16,32][k-4]
        pos(-b.nth(0)-15)
print("floor, clipping, shifted polynomial and determinant signs: pass")
# Set a three-component load on one edge. Remaining rows reconstructed.
target={(ij,kl): int(ij==(0,1)) for ij in edges for kl in edges if not set(ij)&set(kl)}
D=lambda i,j,kl:target[tuple(sorted((i,j))),kl]
a={}
for i in V:
    for kl in edges:
        if i in kl: continue
        j,k=set(V)-{i,*kl}
        a[i,kl]=s.Rational(D(i,j,kl)+D(i,k,kl)-D(j,k,kl),2)
assert all(a[i,kl]+a[j,kl]==v for ((i,j),kl),v in target.items())
assert s.simplify(2*sum(s.sqrt(sum(v*v for (j,ab),v in a.items() if j==i)) for i in V)-(2+s.sqrt(3))*s.sqrt(3))==0
# Negative control: changing one site has to leak to two contacts.
a[0,(2,3)]+=1
assert sum(a[i,kl]+a[j,kl]!=v for ((i,j),kl),v in target.items())==2
print("sharp one-edge reconstruction: pass; altered coordinate leaks to two contacts")

# Audit every numerical rounding in the Schur remainder. m,u are nonnegative,
# u <= m <= .01. A polynomial certificate eliminates positive powers of m,u
# by their upper bounds; no floating point is used.
from fractions import Fraction as F
q=F(1,100)
L=F(483,200)  # 2.415
V=F(5,2)
r=F(25,2)
assert (L-1)**2>2 and F(2,5)+q<L-2 and (1+q+F(2,5))**2<2
assert 2*L<5 and L**2<6 and L**3/(1-q*L)<15 and L/(1-q*L)<V
assert 4*L**3<57 and 6*L**2+4*q*L+q**2<36
assert 6+9*q<7 and 2+4*(L-1+q)**2+6*q+q**2<11
assert 15+V<18 and 1+L**2+5*V<20 and 1+L**2+18*q<8
low=F(379,100)
assert 4-(8+r)*q>low
assert F(64)/low<17 and (16*r+r*r)*q/low<1
assert 4*35+(8+24*q)*7<203 and 4*21+(r+40)*7*q<88
assert 1+F(203,2)+F(9,25)*11<107 and 5+44+F(9,25)*7<52
assert 4+F(36,6)+F(52,75)*11<18 and 20+F(57,6)+F(52,75)*7<35
assert (F(8,5)/F(214,500)-2)**2>3 and F(7,10)**2<F(1,2)
assert F(14,100)*6<F(1) and F(14,100)*10<F(2)
assert F(15,4)>(F(18,10)+F(9,25)*11*q)**2
print("rational Schur, determinant, price and exclusion constants: pass")
assert F(4,10000)>F(214,4000**2)
assert F(9025,10000)*F(20,21)*F(428,1000)/5>F(214,4000)
print("arbitrary-mass exclusion band: pass")
# Routing capacities. Use rational square-root ceilings and floor.
def up(x):
    k=1
    while k*k < 10**6*x: k+=1
    return F(k,1000)
k0=2+F(1732,1000)
assert (k0-2)**2<3
for n in [3,4]:
    assert up(2*n)+n+up(4*n)<(n-F(3,5))*k0
assert 6+up(15)<F(27,10)*k0
for x in product([-1,0,1],repeat=5):
    a,b=sorted((x.count(-1),x.count(1)),reverse=True)
    assert a==b or b<2 or (a,b)==(3,2)
print("200b matching capacities and 243 signed thresholds: pass")
