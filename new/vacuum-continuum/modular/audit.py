"""Separate finite checks. Exact rational/algebraic checks first, numerical falsification tests last."""
from fractions import Fraction as Q
from itertools import product
import sympy as s
import mpmath as m
import nodes,seam,ladder
assert __debug__

# Exact sign enclosure. Machin's arctangent identity and alternating-series remainders.
def atan(q):
    a=sum((-1)**k*q**(2*k+1)/(2*k+1) for k in range(20))
    return a,a+q**41/41
x,y=atan(Q(1,5))
u,v=atan(Q(1,239))
p,q=Q('3.14159265358979'),Q('3.14159265358980')
l,r=Q('3.60555127546398'),Q('3.60555127546399')
assert p<16*x-4*v<16*y-4*u<q and l*l<13<r*r
def ah(a):
    assert 0<a<1
    # 18-place fixed point with downward rounding after each operation.
    b=10**18
    z=int(a*b)
    t=z
    f=0
    for i in range(550):
        f+=t//(2*i+1)
        t=t*z*z//(b*b)
    # loss in each odd power at most (2i+1)/b by telescoping, plus i roundings.
    assert a**1101 < Q(1,10**10)*1101*(1-a*a)
    return Q(f,b),Q(f+3*550,b)+Q(1,10**10)
A=ah(2*(l+1)/(3*q))[0]
B=ah(2*(r+1)/(3*p))[1]
C=ah(2*(l-1)/(3*q))[0]
D=ah(2*(r-1)/(3*p))[1]
lo=-(1-2/r)*B+(1+2/r)*C
hi=-(1-2/l)*A+(1+2/l)*D
assert Q('-.0270')<lo<hi<Q('-.0269')
print('Rational sea corner enclosure',float(lo),float(hi))
for k in [1,3,5]:
    z=1-Q(1,2)**(k+1)-Q(3,13)*(Q(3,2)**(k+1)-1)
    assert (z==0)==(k==3)
for n in range(2,15):
    def p0(j,k):
        d=abs(j-k)
        return s.Rational((-1)**(d//2),d) if d%2 else 0
    P=s.Matrix(n,n,p0)
    bonds=[0,*s.symbols(f'b1:{n}'),0]
    J=s.Matrix(n,n,lambda i,j:bonds[max(i,j)] if abs(i-j)==1 else 0)
    comm=J*P-P*J
    assert s.linear_eq_to_matrix(list(comm),bonds[1:-1])[0].rank()==n-2
    for k in range(n-3+1):
        assert s.expand(3*comm[k+2,k]-(3*bonds[k+2]-3*bonds[k+1]-bonds[k+3]+bonds[k]))==0
    assert comm.subs({bonds[k]:k*(n-k) for k in range(1,n)})==s.zeros(n)
a,b,c,j=s.symbols('a b c j',positive=True,integer=True)
x=(a+j)*(b-j)/(a+b)
y=j*(b+c-j)/(b+c)
w=x*y.subs(j,j+1)-y*x.subs(j,j+1)
assert s.factor(s.summation(s.expand(w),(j,0,b-1))-b*((a+c)*(b*b-1)+3*a*b*c)/(3*(a+b)*(b+c)))==0
# independent 4-site spin strings and energy continuity, with open boundary
I=s.eye(2)
Z=s.diag(1,-1)
R=s.Matrix([[0,1],[0,0]])
f=[s.kronecker_product(*([Z]*k+[R]+[I]*(3-k))) for k in range(4)]
def bracket(U,V):return s.I*(U*V-V*U)
E=[-(u.T*v+v.T*u) for u,v in zip(f,f[1:])]
curr=[s.I*(u.T*v-v.T*u) for u,v in zip(f,f[2:])]
assert bracket(sum(E,s.zeros(16)),E[1])==curr[0]-curr[1]
assert bracket(2*(E[0]+E[1])/3,2*(E[1]+E[2])/3)==4*sum(curr,s.zeros(16))/9
t=ladder.t
z=s.Symbol('z')
series=s.series(z/s.sin(z),z,0,12).removeO()
def mean(poly):
    return s.expand(sum(v*s.factorial(k)*series.coeff(z,k) for (k,),v in s.Poly(poly,t).terms()))
assert mean(ladder.Y(2)**2)==s.Rational(23,420)
assert mean(ladder.Y(4)**2)==s.Rational(73673,14784)
assert mean(t*ladder.Y(2))==s.Rational(1,30)
assert mean((ladder.Y(2)-t/10)**2)==s.Rational(9,175)
print('Exact symbolic commutator ranks n=2..14, spin currents, kernel sum, moment constants passed')
# Dense eigensystems independent of shooting. Full binary likelihood independent of grouping.
m.mp.dps=65
def sea(n):
    return m.matrix([[m.sincpi(m.mpf(j-k)/2)/2 for k in range(n)] for j in range(n)])
for n in [4,8,12,20,32]:
    J=m.matrix(n)
    for i in range(1,n):J[i,i-1]=J[i-1,i]=m.mpf(i*(n-i))/n
    P=sea(n)
    ts,V=m.eigsy(J)
    ps=m.eigsy(P,eigvals_only=True)
    assert m.norm(P*V-V*m.diag(ps))<m.mpf('1e-58')
    rows=nodes.sample(n,n//2)
    for k,(x,y) in enumerate(rows,n//2):
        assert abs(ts[k]-x)+abs(ps[k]-y)<m.mpf('1e-51')
    if n<=12:
        qs=[1/(1+m.exp(-m.pi*t)) for t in ts]
        def tv(p,q):
            def law(r):return m.fprod(x if bit else 1-x for x,bit in zip(r,mask))
            d=0
            for mask in product((0,1),repeat=n):
                d+=abs(law(p)-law(q))
            return d/2
        assert abs(tv(ps,qs)-nodes.grouped_tv(zip(list(ps)[n//2:],qs[n//2:])))<1e-17
        e=m.mpf(1)/n
        pp=[(1-e)*x+e/2 for x in ps]
        assert tv(ps,pp)<=1-(1-e/2)**n
print('Dense P and J spectra agree with shooting through n=32 (selected sizes), full binary checks n=4,8,12')
def adaptive(C,a,b,c):
    def embed(i,j):
        H=m.zeros(C.rows)
        H[i:j,i:j]=m.logm((m.eye(j-i)-C[i:j,i:j])*C[i:j,i:j]**-1)
        return H
    U,V=embed(0,a+b),embed(a,a+b+c)
    return m.re(m.j*sum((C*(U*V-V*U))[j,j] for j in range(C.rows))),U[0,1]*V[1,C.rows-1]
# Direct finite difference of matrix logarithms, including the far-corner change.
for abc in [(1,1,1),(1,1,3),(2,2,2)]:
    a,b,c=abc
    n=sum(abc)
    L=seam.linear(*abc,60)[2]*m.pi**2*a*b*c*n/(3*(a+b)*(b+c))
    J=m.mpf('1e-12')
    W=m.matrix([[m.j*(j-k)*m.cospi(m.mpf(j-k)/2)/4 for k in range(n)] for j in range(n)])
    F=sea(n)+J*W
    M,B=adaptive(F,*abc)
    assert abs(M/J-L)<m.mpf('1e-17')
    if abc==(1,1,3):
        mu=m.mpf('1.7')
        F[4,0]-=m.j*J*mu/2
        F[0,4]=F[4,0].conjugate()
        M2,_=adaptive(F,*abc)
        assert abs((M2-M)/(J*B.real)-mu)<m.mpf('1e-35')
print('Direct matrix-log perturbations and exact-form five-site inversion passed')
# Check (10)'s exterior decomposition with deliberately non-Gaussian interior.
p=[Q(1,3),Q(2,5),Q(1,7)]
q=[Q(3,8),Q(5,12),Q(5,36)]
def productlaw(ps):
    from math import prod
    return [prod(x if k else 1-x for k,x in zip(bits,ps)) for bits in product((0,1),repeat=len(ps))]
for u in [Q(0),Q(1,13),Q(2,3)]:
    d=sum(abs(a-b) for a,b in zip(productlaw(p+[u]),productlaw(q+[0])))/2
    assert d==sum(max(0,b-(1-u)*a) for a,b in zip(productlaw(p),productlaw(q)))
for power in (2,4):
    root=m.findroot(lambda x:x*m.ncdf(x)-power*m.npdf(x),1)
    G=lambda x:m.npdf(x)+x*m.ncdf(x)
    loss=lambda r:r**(-power)*G(root*r**(power+1))
    assert abs(m.diff(loss,1))<m.mpf('1e-45')
    assert all(loss(m.mpf(k)/100)>loss(1) for k in range(1,301) if k!=100)
    print('Refinement optimum',power,m.nstr(root,14))
