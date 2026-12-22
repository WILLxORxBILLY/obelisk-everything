"""Signed inward Schur expansion and validated uniform derivative cover."""

import argparse
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
import hashlib
from pathlib import Path

from flint import acb, acb_poly, arb, ctx, fmpq as Q
import sympy as sp

from search_critical_zero_spare import replay
from verify_critical_inward_loss import equality_derivatives, lifted_gram


SLOPE = Q(556,54675)
KAPPA = Q(11,2700)


def ball(lo,hi=None):
    lo = arb(str(lo))
    return lo if hi is None else lo.union(arb(str(hi)))


def star(poly):
    """Conjugate and swap the two independent phase indeterminates."""
    out = [acb(0)]*25
    for i,coef in enumerate(poly):
        row,col = divmod(i,5)
        assert row <= 4 or not coef
        if row <= 4:
            out[row+5*col] = coef.conjugate()
    return acb_poly(out)


@dataclass(frozen=True)
class Jet:
    value: acb_poly
    left: acb_poly
    right: acb_poly

    @staticmethod
    def constant(value,left=0,right=0):
        if isinstance(value,Jet):
            return value
        return Jet(*(v if isinstance(v,acb_poly) else acb_poly([v]) for v in (value,left,right)))

    def __add__(self,other):
        b = self.constant(other)
        return Jet(self.value+b.value,self.left+b.left,self.right+b.right)

    __radd__ = __add__

    def __neg__(self):
        return Jet(-self.value,-self.left,-self.right)

    def __sub__(self,other):
        return self+-self.constant(other)

    def __rsub__(self,other):
        return self.constant(other)+-self

    def __mul__(self,other):
        b = self.constant(other)
        return Jet(self.value*b.value,self.left*b.value+self.value*b.left,
                   self.right*b.value+self.value*b.right)

    __rmul__ = __mul__

    def __pow__(self,n):
        assert n >= 0
        value = self.constant(1)
        for _ in range(n):
            value *= self
        return value

    def __truediv__(self,other):
        b = self.constant(other)
        assert all(len(poly)<=1 for poly in (b.value,b.left,b.right))
        inv = 1/b.value[0]
        return self*self.constant(inv,-b.left[0]*inv*inv,-b.right[0]*inv*inv)

    def conjugate(self):
        return Jet(*(star(p) for p in (self.value,self.left,self.right)))


def matrix_jet(y,b,k,dleft,dright):
    """The exact Gram construction with two real level derivatives in Arb."""
    j = acb(0,arb(2).sqrt())
    monomial = acb_poly([0,1])
    z,zb = Jet.constant(monomial),Jet.constant(monomial**5)
    levels = [Jet.constant(-1+dleft,1,0),Jet.constant(y),Jet.constant(1-dright,0,-1)]
    v = [arb(1),b,k]
    n0 = 1+k*k
    u = [k-b*z,n0*z,-1-b*k*z]
    ub = [x.conjugate() for x in u]
    nv = n0+b*b
    nu = n0*(1+nv*z*zb)
    M = nv*nu
    w = [(2+j*x)*c/(3-2*x*x+2*j*x) for x,c in zip(levels,v)]
    X = [[(u[i]*ub[n]*nv-v[i]*v[n]*nu)/(1 if i==n else 1+j*(x-t))
          for n,t in enumerate(levels)] for i,x in enumerate(levels)]
    phi = [sum(h*c for h,c in zip(row,w)) for row in X]
    F = sum(h.conjugate()*(sum(a*c for a,c in zip(row,phi))+M*h/3)
            for h,row in zip(phi,X))
    left,middle,right = levels
    m = k*(right-left)+b*(left-n0*middle+k*k*right)*zb
    mm = m*m.conjugate()
    Qy = [9-4*x*x+4*x**4 for x in levels]
    L = [4*(1-x*x)*(3-2*x*x)/(9*q) for x,q in zip(levels,Qy)]
    sig = [(32*x**3-24*j)*(1-x*x)/(9*q) for x,q in zip(levels,Qy)]
    cross = m.conjugate()*sum(h*c*x for h,c,x in zip(sig,v,ub))
    A = (cross+cross.conjugate())/2-mm*Q(8,9)
    s = sum(c*c*(4+2*x*x)/q for c,x,q in zip(v,levels,Qy))
    diagonal = 4*s*nu/3-nv*sum(x*c*h for x,c,h in zip(u,ub,L))
    cap = diagonal*M*M+A*(15*M*M-10*M*mm+3*mm**2)/8+(M-mm)**3/20
    lifted = (-F-2*KAPPA*nv*cap)*(1+nv*z*zb)/(n0**3*nv**4)
    matrices = []
    for coeffs in (lifted.value,lifted.left,lifted.right):
        H = [[acb(0) for _ in range(5)] for _ in range(5)]
        for i in range(5):
            H[i][i] = acb(coeffs[6*i].real)
            for n in range(i):
                H[i][n] = coeffs[n+5*i]
                H[n][i] = H[i][n].conjugate()
        matrices.append(H)
    return matrices


def schur_jet(y,b,k,dleft,dright):
    G,*derivatives = matrix_jet(y,b,k,dleft,dright)
    # Interval LDL pivots certify the full lower block for every point in the box.
    B = [row[1:] for row in G[1:]]
    c = [row[0] for row in G[1:]]
    for i in range(4):
        pivot = B[i][i].real
        if not pivot > 0:
            return None
        for h in range(i+1,4):
            factor = B[h][i]/pivot
            c[h] -= factor*c[i]
            for n in range(i+1,4):
                B[h][n] -= factor*B[i][n]
    solution = []
    for i in reversed(range(4)):
        solution.insert(0,(c[i]-sum(B[i][n]*z for n,z in zip(range(i+1,4),solution)))/B[i][i].real)
    S = G[0][0].real-sum((G[0][i+1]*x).real for i,x in enumerate(solution))
    slopes = []
    for D in derivatives:
        slope = D[0][0].real-2*sum((D[0][i+1]*x).real for i,x in enumerate(solution))
        slope += sum((x.conjugate()*D[i+1][j+1]*z).real
                     for i,x in enumerate(solution) for j,z in enumerate(solution))
        slopes.append(slope)
    return S,slopes


def check_binding():
    y,b,k,dleft,dright = map(Q,('1/3','1/5','9/8','1/100','1/77'))
    real = matrix_jet(*map(ball,(y,b,k,dleft,dright)))[0]
    raw = lifted_gram((-1+dleft,y,1-dright),b,k)
    J = acb(0,arb(2).sqrt())
    scale = ball((1+k*k)**3*(1+b*b+k*k)**4)
    for i in range(5):
        for h in range(5):
            a,c = raw[i][h]
            assert real[i][h].overlaps((ball(a)+J*ball(c))/scale)
    for y in (Q(-1),Q(0),Q(2,7),Q(1)):
        S,derivatives = schur_jet(ball(y),ball(0),ball(1),ball(0),ball(0))
        assert S.contains(0)
        assert all(a.overlaps(ball(SLOPE)) for a in derivatives)


def uniform_cover(radius,max_depth=15,middle_amplitude=None,slabs=1):
    """Cover [-1,1] in the middle level with the other four intervals fixed."""
    r = Fraction(str(radius))
    endpoint = Fraction(str(middle_amplitude)) if middle_amplitude is not None else r
    boxes = [(-Fraction(1),Fraction(1),0,i) for i in reversed(range(slabs))]
    count = 0
    worst = arb(0)
    port = ball(1-r,1+r),ball(0,r),ball(0,r)
    while boxes:
        lo,hi,depth,i = boxes.pop()
        mass = ball(i*endpoint/slabs,(i+1)*endpoint/slabs)
        values = schur_jet(ball(lo,hi),mass,*port)
        if values is not None:
            error = max(abs(s-ball(SLOPE)).upper() for s in values[1])
            if error < ball(SLOPE/2):
                count += 1
                worst = max(worst,error)
                continue
        if depth >= max_depth:
            raise RuntimeError(f'Cover unresolved at middle levels {lo}, {hi} and radius {radius}: {values}')
        middle = (lo+hi)/2
        boxes.extend(((middle,hi,depth+1,i),(lo,middle,depth+1,i)))
    print('Uniform inward derivative cover',radius,endpoint,slabs,'leaves',count,'maximum error',worst,flush=True)
    return count


def anchor_coefficients():
    """Joint Taylor coefficients in x=k-1 and u=b^2 at the balanced anchor."""
    import verify_critical_anchored_gauge as anchor

    matrix = anchor.degree_lift(anchor.phase_majorant(2,second_order=True))
    y,k = sp.symbols('y k',real=True)
    J = sp.I*sp.sqrt(2)
    R = sp.Rational

    @lru_cache(None)
    def coefficient(i,j,degree):
        def extract(poly):
            return sum(sp.Integer(str(v))*y**p[2]*k**p[0] for p,v in poly.terms() if p[1] == degree)

        a,b = matrix[4-i][4-j]
        return extract(a)+J*extract(b)

    def at_balanced(value):
        return value.subs(k,1)

    def norm(value):
        return value*sp.conjugate(value)

    def positive_on_interval(expr):
        a,b = (sp.Poly(t,y) for t in sp.fraction(sp.cancel(expr)))
        assert a.eval(0)*b.eval(0) > 0
        assert a.count_roots(-1,1) == b.count_roots(-1,1) == 0

    d = 9*(9-4*y*y+4*y**4)
    N = 540000*d*d*(1+k*k)**7
    N0 = at_balanced(N)
    base = coefficient(0,0,0)/N
    assert sp.cancel(at_balanced(base)) == sp.cancel(at_balanced(sp.diff(base,k))) == 0
    alpha = sp.cancel(at_balanced(sp.diff(base,k,2))/2)
    assert alpha == R(278,6075)
    for i in range(1,5):
        positive_on_interval(at_balanced(coefficient(i,i,0))/(N0*2**i)-R(1,40))

    a = coefficient(0,0,2)
    u = coefficient(1,0,1)
    p = coefficient(1,1,0)
    a0,u0,p0 = map(at_balanced,(a,u,p))
    beta = sp.cancel((a0-norm(u0)/p0)/N0)
    assert beta == sp.cancel(R(278,6075)*y*y*(1-y*y)/(2*y**4+y*y+6))
    mixed = (at_balanced(sp.diff(a,k))-2*sp.re(sp.conjugate(u0)*at_balanced(sp.diff(u,k)))/p0
             +norm(u0)*at_balanced(sp.diff(p,k))/p0**2)/N0-7*beta
    mixed = sp.cancel(mixed)

    a4 = at_balanced(coefficient(0,0,4))
    u3 = at_balanced(coefficient(1,0,3))
    v2 = at_balanced(coefficient(2,0,2))
    B11 = at_balanced(coefficient(1,1,2))
    B21 = at_balanced(coefficient(2,1,1))
    B22 = at_balanced(coefficient(2,2,0))
    gamma = (a4-2*sp.re(sp.conjugate(u0)*u3)/p0+norm(u0)*B11/p0**2
             -norm(v2-B21*u0/p0)/B22)/N0-2*beta
    gamma = sp.cancel(gamma)
    assert gamma.subs(y,0) == R(4281961,328268700)
    assert mixed.subs(y,0) == 0
    for end in (-1,1):
        assert gamma.subs(y,end) == alpha/4
        assert mixed.subs(y,end) == end*alpha
    positive_on_interval(gamma-R(9,1000))
    positive_on_interval((4*alpha*gamma-mixed*mixed)/(1-y*y)-R(1,2000))
    print('Exact joint anchor coefficients and weighted discriminant passed.',flush=True)


def cauchy_constants():
    """Rational checks for the uniform analytic remainder in the proof note."""
    R = sp.Rational
    radius = R(1,32)
    k = 1+radius
    nmin = 2-2*radius-2*radius**2
    nmax = 2+2*radius+radius**2
    assert (1+radius**2+k*k)/nmin < R(11,10)**2
    assert (radius**2+nmax**2+radius**2*k*k)/nmin**2 < R(11,10)**2
    assert 1/(1-2*sp.sqrt(2)*radius) < R(11,10)
    d = (4+2*sp.sqrt(2))*radius+2*radius**2
    assert (sp.sqrt(8)+sp.sqrt(2)*radius)/(sp.sqrt(8)-d) < R(6,5)
    assert 9-1-4*(k*k-1)-4*(k**4-1) > 7
    assert 4*k*k*(3+2*(k*k-1))/63 < 1
    assert (32*k**3+24*sp.sqrt(2))*k*k/63 < 2
    assert 6*R(11,10)**3 < 8
    assert 2*k*R(11,10)**2 < R(13,5) and 4*R(11,10)**2 < 5
    cap = 4*11+347*20*R(1,8)+9**3*R(1,20)
    assert 2*(12**2*(8+R(2,3))+R(22,2700)*cap) < 3000
    small = R(1,10**8)
    assert 3000*((1-small/radius)**(-4)-1) < R(1,100)
    assert R(1,40)-R(1,100) > R(1,80)
    assert 3000+80*R(1,100)**2 < 3001
    t = R(1,8)
    assert 3001*(4/(1-t)+t/(1-t)**2) < 16000
    assert 2*3001*4 == 24008


def physical_receipts():
    points = (
        (('-0.9999999999727123','-0.19599263401138578','0.9899999999517102'),
         ('0.38142462309358294','0.21590186938161532'),'0.9003393076323982','-2.689610679039684'),
        (('-0.9999999999993452','0.0005445494313058852','0.9999999999934506'),
         ('0.4999983391808083','4.117287967027234e-06'),'0.9999989712911725','-1.5706556138310914'),
        (('-0.9999999999807778','-0.1897946955630211','0.9999999999557259'),
         ('0.39342133958503367','0.20296499780261246'),'0.9087050712713094','-2.6736007695629267'),
        (('-0.9999999999855372','-0.17601134226642612','0.9999999997860471'),
         ('0.3490493235014068','0.23955175801010928'),'0.8640782941192392','-2.444306828053761'),
    )
    for y,b,lam,phase in points:
        values = replay(dict(y=y,b=b,lam=lam,phase=phase))
        assert max(values['P'],values['F9'],values['F']) < 0
        assert values['g'] > ball(Q(37,200)) and 1-values['g']**2 > ball(Q(1,10**6))
        assert values['mu'] < ball(Q(15,32)) and values['V'] > ball(Q(107,1000))
        assert values['g'] < ball(Q(3,4)) or values['mu'] < ball(Q(23,50))
        assert values['scalar'] < 0
        print('Search point P, F9, F:',*(values[k] for k in ('P','F9','F')))

    values = replay(dict(y=('-0.9991','0.1','0.9991'),b=('625/1251','1/1251'),
                         lam='0.9998',phase='-1.57'))
    assert max(values['P'],values['F9'],values['F']) < 0
    assert 1-values['g']**2 > ball(Q(1,10**6))
    print('Finite-box point P, F9, F:',*(values[k] for k in ('P','F9','F')))

    y,b,k = (Q(-7,20),Q(21,25),Q(99,100)),Q(31,100),Q(3,100)
    base = [ball(q) for q in (y[1],b,k)]
    S0,_ = schur_jet(*base,ball(0),ball(0))
    S,ds = schur_jet(*base,ball(1+y[0]),ball(1-y[2]))
    assert S > ball(Q(1,4)) and S-S0 < -ball(Q(3,50)) and ds[0] < -ball(Q(1,10))
    nv = 1+b*b+k*k
    values = replay(dict(y=tuple(map(str,y)),b=(str(1/nv),str(b*b/nv)),lam='0.95',phase='-1.57'))
    assert max(values['P'],values['F9'],values['F']) < 0
    print('Inward comparison obstruction S0, S, derivative:',S0,S,ds[0])
    print('Inward comparison obstruction P, F9, F:',*(values[k] for k in ('P','F9','F')))


def main():
    if not __debug__:
        raise RuntimeError('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--radius',default='1/1000')
    parser.add_argument('--max-depth',type=int,default=15)
    parser.add_argument('--middle-amplitude',default='1/20')
    parser.add_argument('--slabs',type=int,default=50)
    args = parser.parse_args()
    sources = {
        'verify_critical_anchored_gauge.py': 'cd20c5c37fa9d19a0d0f5ebbaef6be68388bc3bcfe260ce4f0a7e19a11b0bb0e',
        'verify_critical_inward_loss.py': '376830174e588c1118b3eb488bbdd11b383412b89bf3977ffa6a146d52680d48',
        'search_critical_zero_spare.py': '23a3986664cef9d554ee2bbb59a37b5b9e7d5de15e5a86382c871165e95f8956',
    }
    for filename,digest in sources.items():
        assert hashlib.sha256(Path(__file__).with_name(filename).read_bytes()).hexdigest() == digest
    ctx.prec = 160
    equality_derivatives()
    check_binding()
    anchor_coefficients()
    cauchy_constants()
    uniform_cover(args.radius,args.max_depth,args.middle_amplitude,args.slabs)
    ctx.prec = 192
    physical_receipts()


if __name__ == '__main__':
    main()
