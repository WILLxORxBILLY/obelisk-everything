"""Symbolic and finite checks for the conditional spherical pulse argument."""
from itertools import product
from functools import lru_cache
import sympy as s


def equal(x,y=0):
    delta=s.trigsimp(s.simplify(x-y))
    if delta!=0:
        delta=s.trigsimp(s.cancel(s.expand_trig(delta).rewrite(s.sin)))
    if delta!=0:
        raise ArithmeticError((x,y,delta))


def state_check():
    # At t=0 the first and second derivatives of each probability suffice.
    # The exact law is 2^-N (cos t + sin t sum(z)/sqrt(N))^2.
    total=0
    for N in range(1,11):
        for n in range(1,N+1):
            counts={}
            for z in product((-1,1),repeat=N):
                u=sum(z)
                a,b,c=counts.get(z[:n],(0,0,0))
                counts[z[:n]]=a+1,b+2*u,c+2*(u*u-N)
            assert len(counts)==2**n
            assert sum(b for a,b,c in counts.values())==0
            assert sum(c for a,b,c in counts.values())==0
            assert all(a==2**(N-n) for a,b,c in counts.values())
            # b is derivative times sqrt(N)*2^N, c is second derivative times N*2^N.
            I=sum(s.Rational(b*b,N*(2**N)*a) for a,b,c in counts.values())
            equal(I,s.Rational(4*n,N))
            total+=1
    print("Bell register tests:",total,"exact patch Fisher informations, 1 through 10 pairs")
    # The column indexed by (v0,v1) is mapped to |00> or the normalized one-excitation state.
    for b in range(1,10):
        for n in range(1,10):
            equal(1/s.sqrt(n)/s.sqrt(b),1/s.sqrt(b*n))
    # In Schmidt coordinates i times a real tangent has zero probability derivative.
    t,z=s.symbols('t z',real=True)
    prob=s.expand_complex((s.cos(t)+s.I*z*s.sin(t))*(s.cos(t)-s.I*z*s.sin(t)))
    equal(s.diff(prob,t).subs(t,0))
    X=s.Matrix([[0,1],[1,0]])
    Y=s.Matrix([[0,-s.I],[s.I,0]])
    phi=s.Matrix([1,0,0,1])/s.sqrt(2)
    minus=s.Matrix([1,0,0,-1])/s.sqrt(2)
    assert s.I*s.kronecker_product(X,Y)*phi==minus
    assert s.kronecker_product(s.diag(1,-1),s.eye(2))*phi==minus
    # The product continuation has the same first derivative and a regular
    # local limit. Check entropy derivatives directly on the one-pair law.
    theta=s.symbols("theta",real=True)
    a=(1+s.sin(2*theta))/2
    H=-a*s.log(a)-(1-a)*s.log(1-a)
    equal(H.subs(theta,0),s.log(2))
    equal(s.diff(H,theta).subs(theta,0))
    equal(s.diff(H,theta,2).subs(theta,0),-4)
    print("Real tangent, phase control, entropy Hessian and 81 equal refinements passed")


v,r,h,p=s.symbols('v r theta phi',real=True,positive=True)
coords=(v,r,h,p)
F=s.Function('F')(v,r)
psi=s.Function('psi')(v,r)
I=range(4)


def curvature(g):
    gi=g.inv()
    @lru_cache(None)
    def conn(i,j,k):
        return s.simplify(sum(gi[i,l]*(s.diff(g[l,k],coords[j])+s.diff(g[j,l],coords[k])
                                   -s.diff(g[j,k],coords[l])) for l in I)/2)
    @lru_cache(None)
    def R(i,j,k,l):
        return s.factor(s.diff(conn(i,l,j),coords[k])-s.diff(conn(i,k,j),coords[l])
                +sum(conn(i,k,q)*conn(q,l,j)-conn(i,l,q)*conn(q,k,j) for q in I))
    def Ric(i,j):
        return s.trigsimp(s.simplify(sum(R(a,i,a,j) for a in I)))
    return conn,R,Ric


def pulse():
    g=s.diag(-s.exp(2*psi)*F,0,r**2,r**2*s.sin(h)**2)
    g[0,1]=g[1,0]=s.exp(psi)
    _,_,Ric=curvature(g)
    equal(Ric(1,1),2*s.diff(psi,r)/r)
    g=g.subs(psi,0)
    _,_,Ric=curvature(g)
    D=s.diff(F,r,2)/2+s.diff(F,r)/r
    A=1-F-r*s.diff(F,r)
    target=s.diag(F*D-s.diff(F,v)/r,0,A,A*s.sin(h)**2)
    target[0,1]=target[1,0]=-D
    for i,j in product(I,repeat=2):
        equal(Ric(i,j),target[i,j])
    print("Metric to Ricci: general rr and all 16 normalized components passed")
    k,L=s.symbols('k L',nonzero=True)
    dru=(F*k*k-L**2)/(2*k)
    ray=s.Matrix([k,dru,L/r,0])
    equal((ray.T*g*ray)[0])
    angular=s.diff(F,r,2)/2+(1-F)/r**2
    equal((ray.T*target*ray)[0],-s.diff(F,v)*k**2/r+angular*L**2)
    m=s.Function('m')(v)
    d=s.Function('d')(v)
    # Euler equation for F-1. Independent solutions have nonzero Wronskian.
    equal(angular.subs(F,1-2*m/r+d*r**2).doit())
    equal(s.wronskian([1/r,r**2],r),3)
    alpha,u=s.symbols('alpha u',positive=True)
    N=4*s.pi*r**2/u
    rate=u*alpha**2/(2*s.pi*s.log(2))
    equal((-s.diff(F,v)*k**2/r).subs(F,1-2*m/r).doit().subs(s.diff(m,v),rate),
          4*alpha**2*k**2/(N*s.log(2)))
    print("Null contraction, independent radial modes, and mass coefficient passed")


def exterior():
    M=s.symbols('M',positive=True)
    f=1-2*M/r
    g=s.diag(-f,1/f,r**2,r**2*s.sin(h)**2)
    conn,R,Ric=curvature(g)
    equal(-conn(1,0,0)/conn(1,3,3).subs(h,s.pi/2),M/r**3)
    for i,j in product(I,repeat=2):
        equal(Ric(i,j))
    frame=[1/s.sqrt(f),s.sqrt(f),1/r,1/(r*s.sin(h))]
    q=M/r**3
    # All 256 covariant tetrad components, using pair antisymmetries.
    coeff={(0,1):-2,(0,2):1,(0,3):1,(1,2):-1,(1,3):-1,(2,3):2}
    def expected(i,j,k,l):
        if i>j:return -expected(j,i,k,l)
        if k>l:return -expected(i,j,l,k)
        return coeff.get((i,j),0)*q if (i,j)==(k,l) else 0
    for i,j,k,l in product(I,repeat=4):
        # f>0. Avoid any simplification of sqrt(x^2) across the horizon.
        x=g[i,i]*R(i,j,k,l)
        if x==0:equal(expected(i,j,k,l))
        else:equal(x*frame[i]*frame[j]*frame[k]*frame[l],expected(i,j,k,l))
    def operator(k,l):
        return s.diag(-1,1,1,1)*s.Matrix(4,4,lambda i,j:expected(i,j,k,l))
    X=operator(0,1)
    Y=operator(0,2)
    comm=X*Y-Y*X
    equal(comm[1,2],-2*q**2)
    equal(comm[2,1],2*q**2)
    assert comm.subs(M,0)==s.zeros(4)
    print("Schwarzschild: circular orbit, vacuum, all 256 curvature entries, order effect passed")
    x,w=s.symbols('x w',real=True)
    direction=w*s.Matrix([1,s.cos(x),s.sin(x),0])
    basis=[s.Matrix([0,-s.sin(x),s.cos(x),0]),s.Matrix([0,0,0,1])]
    def tidal(a,b):
        return s.trigsimp(sum(basis[a][i]*direction[j]*basis[b][k]*direction[l]*expected(i,j,k,l)
                             for i,j,k,l in product(I,repeat=4)))
    T=s.Matrix(2,2,tidal)
    kappa=3*w**2*q*s.sin(x)**2
    for a,b in product(range(2),repeat=2):
        equal(T[a,b],s.diag(-kappa,kappa)[a,b])
    def tracefree(a,b):
        return s.Matrix([[a,b],[b,-a]])
    P,Q=tracefree(*s.symbols('a b')),tracefree(*s.symbols('c d'))
    y=s.symbols('s')
    J=s.eye(2)-y**2*T/2-y**3*P/6+y**4*(T*T-Q)/24
    area=s.expand(J.det())
    for j in range(4):equal(area.coeff(y,j),int(j==0))
    equal(area.coeff(y,4),-kappa**2/6)
    print("Optical control: signed transverse shear and fourth-order area loss passed")
    # Weak deflection for closest-approach angle around pi/2.
    b=s.symbols('impact',positive=True)
    u0=s.sin(x)/b
    u1=(1-s.cos(x))**2/b**2
    equal(s.diff(u1,x,2)+u1,3*u0**2)
    equal(u1.subs(x,0))
    equal(s.diff(u1,x).subs(x,0))
    equal(-u1.subs(x,s.pi)/s.diff(u0,x).subs(x,s.pi),4/b)
    print("Weak deflection coefficient 4M/b passed")


def shears():
    # Exact realization of any determinant-one matrix by at most four
    # independently parameterized star loops, on the same two base axes.
    a,b,c,d=s.symbols('a b c d',nonzero=True)
    def U(t):return s.Matrix([[1,t],[0,1]])
    def L(t):return s.Matrix([[1,0],[t,1]])
    def triple(x,y,z):return U((x-1)/y)*L(y)*U((z-1)/y)
    G=s.Matrix([[a,(a*d-1)/c],[c,d]])
    H=s.Matrix([[a,b],[0,1/a]])
    for diff in [triple(a,c,d)-G,L(-1)*triple(a,a,b+1/a)-H]:
        for entry in diff:equal(entry)
    print("SL(2) realization by at most four independently weighted star loops passed")


def example():
    # Input normalized by sqrt(u/(2 pi ln 2)).
    x=s.symbols('x')
    mass=30*s.integrate((x*(1-x))**2,(x,0,1))
    equal(mass,1)
    equal(1-2*mass/10,s.Rational(4,5))
    equal(3*mass**2/(2*s.Integer(10)**6),s.Rational(3,2000000))
    print("Example: T=30, mass=1, F(10)=4/5, transverse loss coefficient=3/2000000")


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Use Python with assertions enabled")
    print("SymPy",s.__version__)
    state_check()
    pulse()
    exterior()
    shears()
    example()
