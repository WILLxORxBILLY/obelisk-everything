"""Independent symbolic and physical-coordinate checks for a frozen midpoint certificate."""
from fractions import Fraction as Q

from flint import fmpq, fmpq_mpoly_ctx
import sympy as s

from verify_critical_midpoint_completion import midpoint_polynomial
from verify_critical_midpoint_high import normalized_polynomial

def symbolic_normalization():
    ring = fmpq_mpoly_ctx.get(("t", "p", "A", "B", "X", "Z", "R"))
    t, p, A, B, X, Z, r_s = ring.gens()
    k = Z + B/4
    g = 1 - t*t*p
    b = t*t*B*B
    masses = [(1-b-t*A)/2, b, (1-b+t*A)/2]
    a, _, c = masses
    r = t*t*r_s
    chi = 1-r
    om = t*t*B*X, t*t*B*k
    gamma = [(g/2+om[0],om[1]),(-2*om[0],-2*om[1]),(-g/2+om[0],om[1])]
    F = fmpq
    c_values = [(F(2,3),F(1,3)),(F(2,3),0),(F(2,3),F(-1,3))]
    K = [[(F(1,1+2*(i-j)**2),F(j-i,1+2*(i-j)**2)) for j in range(3)] for i in range(3)]
    def product(a,b):
        return a[0]*b[0]-2*a[1]*b[1],a[0]*b[1]+a[1]*b[0]
    def conj(a):
        return a[0],-a[1]
    def sumvec(vs):
        z=list(vs)
        return tuple(sum(row) for row in zip(*z))
    def scale(a,h):
        return a[0]*h,a[1]*h
    def apply(v):
        return [sumvec(product(m,x) for m,x in zip(row,v)) for row in K]
    def norm(v):
        return sum(product(conj(x),y)[0] for x,y in zip(v,apply(v)))
    ell = apply([product(gi,ci) for gi,ci in zip(gamma,c_values)])
    m = apply([scale(ci,bi) for ci,bi in zip(c_values,masses)])
    u = [sumvec([product(conj(gi),li),scale(ci,2*bi/3),scale(mi,-bi)])
         for gi,li,ci,bi,mi in zip(gamma,ell,c_values,masses,m)]
    res = u.copy()
    for i in (0,2):
        res[i] = sumvec([u[i],scale(c_values[i],F(-1,6))])
    signal = []
    for i in range(3):
        j,l=(i+1)%3,(i+2)%3
        cross = sumvec([scale(gamma[l],masses[j]), scale(gamma[j],-masses[l])])
        signal.append(product(conj(cross),u[i]))
    V = 1-b-t*t*A*A
    displ = sumvec([scale((X,k),V),(g*t*B*A/2,0)])
    budget = 4*a*c*(1-A*A-B*B-V*r_s)-4*product(displ,conj(displ))[0]
    Dmax = F(8,9)*(1-g)-F(16,27)*t*t*(X*X+2*k*k)-F(8,27)*b-F(32,27)*om[1]
    base = 2*norm(res)-F(8,243)*b-F(11,2700)*Dmax+r/100
    identity = t**4*B*B*(normalized_polynomial()-F(11,24300)*budget)-a*c*chi*t*t*B*B*base-norm(signal)
    assert divmod(identity,t*t*p*p-2*p+1)[1].is_zero()
    assert Q(7,25)<Q(9,32)
    tmax=Q(9,32)
    Vmin=1-tmax*tmax
    assert (tmax/4+Q(1,2))/Vmin < Q(5,8)
    assert Q(1,8)/(Vmin*Vmin)<Q(5,8)**2
    assert Q(715,1000)**2>Q(51,100) and Q(177,1000)**2>Q(1,32)
    print("Symbolic raw-to-normalized identity and exact box-containment checks passed.")

J = s.I*s.sqrt(2)
def simp(z):
    return s.expand_complex(z).expand()
def mat(m):
    return m.applyfunc(simp)
def K(y,z):
    return simp(1/(1+J*(y-z)))
def c(y):
    return simp((2+J*y)/(3-2*y*y+2*J*y))
def adj(x):
    return x.conjugate().T

def physical(y,b,positive):
    # Similarity by diag(sqrt(weights)) gives rational coordinates in Q(i sqrt(2)).
    weights = [*b, *(r if r else s.Integer(1) for r in positive[1])]
    W = s.diag(*weights)
    gam = positive[0]
    u = s.Matrix([*(s.conjugate(z)/m for z,m in zip(gam,b)), *(1 if r else 0 for r in positive[1])])
    v = s.Matrix([1]*3+[0]*len(positive[1]))
    star = lambda unit: adj(unit)*W
    assert simp((star(u)*u)[0])==simp((star(v)*v)[0])==1 and simp((star(u)*v)[0])==0
    uu,vv = mat(u*star(u)),mat(v*star(v))
    kernel = s.Matrix(len(y),len(y),lambda i,j:K(y[i],y[j]))
    diag_tail = s.diag(*(simp(s.prod(J*(a-z)/(1+J*(a-z)) for z in nodes)) for a in y))
    X = mat(kernel.multiply_elementwise(uu-vv))
    Xf = mat(X-diag_tail*X*adj(diag_tail))
    w = s.Matrix([*(c(level) for level in y[:3]),*[0]*len(positive[1])])
    assert mat((X-Xf)*w)==s.zeros(len(y),1)
    xi = mat(X*w)
    ident = s.eye(len(y))
    F9 = simp((star(xi)*(Xf+ident/3)*xi)[0])
    F = simp((star(xi)*(X+ident/3)*xi)[0])
    D = 0
    for i,a in enumerate(y):
        left,right=(v[i]+u[i])/s.sqrt(2),(v[i]-u[i])/s.sqrt(2)
        shift=2-2*a*a
        off=shift/(3*(1-shift+2*J))
        D+=simp(weights[i]*(s.conjugate(left)*left*(1/(1+2*(a-1)**2)-s.Rational(1,9))
             +s.conjugate(right)*right*(1/(1+2*(a+1)**2)-s.Rational(1,9))
             +2*s.re(s.conjugate(left)*off*right)))
    P=F9+s.Rational(11,2700)*D
    if len(y)==4:
        chi=simp((star(u[:3,0].col_join(s.zeros(1,1)))*u)[0])
        uc=u[:3,0].col_join(s.zeros(1,1))
        core=mat(s.diag(1,1,1,0)-vv-uc*star(uc)/chi)
        assert mat(core*core)==core and mat(core*u)==mat(core*v)==s.zeros(4,1) and core.trace()==1
        spare=mat(ident-uu-vv-core)
        assert mat(spare*spare)==spare and mat(spare*core)==s.zeros(4)
        z=mat(xi+2*w/3)
        energy=lambda M:simp((star(z)*M*z)[0])
        tail=diag_tail*(kernel.multiply_elementwise(uu+vv))*adj(diag_tail)
        E=energy(ident-(kernel.multiply_elementwise(uu+vv))+tail)
        core_e=energy(kernel.multiply_elementwise(core))
        spare_e=energy(kernel.multiply_elementwise(spare))
        tail_e=energy(tail)
        assert E==core_e+spare_e+tail_e and min(core_e,spare_e,tail_e)>=0
        assert F-F9==tail_e
        gamma=[(fmpq(str(s.re(a))),fmpq(str(s.im(a)/s.sqrt(2)))) for a in gam]
        num,den=midpoint_polynomial(list(map(lambda x:fmpq(str(x)),b)),gamma)
        Y=fmpq(str(y[-1]))
        assert den(Y)>0 and fmpq(str(-P))==num(Y)/den(Y)
        dmax=8*(1-s.re(gam[0]-gam[-1]))/9-4*s.Abs(gam[1])**2/(27*b[1])-8*b[1]/27-32*s.im(gam[0])/(27*s.sqrt(2))
        d_u=s.Rational(4,9)-4*(y[-1]**2-1)*(2*y[-1]**2-3)/(9*(4*y[-1]**4-4*y[-1]**2+9))
        assert simp(dmax-D)==positive[1][0]*(s.Rational(4,9)-d_u)
    return P

nodes=(-1,0,1,s.Rational(-1,6),s.Rational(1,6),s.Rational(-1,2),s.Rational(1,2),s.Rational(-5,6),s.Rational(5,6))
def physical_checks():
    q=s.Rational
    for b,g,k in [([q(9,32),q(7,16),q(9,32)],q(9,20),q(7,50)),
                  ([q(1,4),q(1,2),q(1,4)],q(1,2),q(1,8))]:
        for sign in (-1,1):
            om=sign*J*k
            gam=[g/2+om,-2*om,-g/2+om]
            r=simp(1-sum(s.conjugate(a)*a/m for a,m in zip(gam,b)))
            core=list(map(q,[-1,0,1]))
            Y,Z=q(0),q(2,7)
            p=physical(core+[Y],b,(gam,[r]))
            qz=physical(core+[Z],b,(gam,[r]))
            mix=physical(core+[Y,Z],b,(gam,[r/3,2*r/3]))
            assert mix<=(p+2*qz)/3
            for end in [q(-1),q(1)]:
                assert physical(core+[end],b,(gam,[r]))<=0
    print("Independent physical Gram, actual D, phase numerator and mixed-completion Jensen checks passed.")

if __name__ == "__main__":
    symbolic_normalization()
    physical_checks()
