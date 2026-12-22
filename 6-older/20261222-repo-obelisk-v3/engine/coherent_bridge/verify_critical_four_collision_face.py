"""Exact grouped endpoint face, including a spare at an arbitrary energy."""

from hashlib import sha256
from itertools import product
from pathlib import Path

from flint import arb, ctx, fmpq as Q, fmpq_mat, fmpq_mpoly_ctx
import sympy as sp

from critical_quartic_completion import add, mul, nodes, norm, scale, star
from verify_critical_core_mass_bernstein import bernstein_transform
from verify_critical_four_saturated_gram import physical_forms

R = fmpq_mpoly_ctx.get(("y", "n", "e", "f"))
Y, N, E, G = R.gens()
R2 = fmpq_mpoly_ctx.get(("y", "n"))
_, N2 = R2.gens()
ONE, ZERO = R.constant(1), R.constant(0)
KAPPA, MARGIN = Q(11, 2700), Q(1, 100)
SOURCES = {
    "engine/coherent_bridge/critical_quartic_completion.py":
        "98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486",
    "engine/coherent_bridge/verify_critical_four_saturated_gram.py":
        "ac76dfd9b04fdd35c3daf8686586604813b0a5897c198986ee1be8b5de71d133",
    "engine/coherent_bridge/verify_critical_core_mass_bernstein.py":
        "971f370a546c8e84b93edf90bb4c35e9ad6526e7e1e2b00bb160d62d78c3846b",
}


def divide(a, b):
    q, r = divmod(a, b)
    assert not r
    return q


def total(values):
    result = (ZERO, ZERO)
    for v in values:
        result = add(result, v)
    return result


def denominators(y):
    tail = 1
    for node in nodes:
        tail *= 1+2*(y-node)**2
    gap = 9*(1+2*(y-1)**2)*(1+2*(y+1)**2)
    overlap = 9*(9-4*y*y+4*y**4)
    return gap*tail, tail, overlap


def numerator(spare):
    """Cleared -F9-kappa*Dhat3-margin*(spare mass + scaled imbalance)."""
    levels = (ONE, -ONE, spare*ONE, Y)
    weights = (ONE, N, E, G)
    v, u = (ONE, ONE, ZERO, ZERO), (-N, ONE, ONE, ONE)
    nv, nu = 1+N, N*N+N+E+G
    M = nv*nu
    L, tail, C = denominators(Y)
    tail_num = ONE
    for node in nodes:
        tail_num *= 2*(Y-node)**2
    X = []
    for i in range(4):
        row = []
        for j in range(4):
            diff = levels[i]-levels[j]
            k = ((L-divide(L, tail)*tail_num, ZERO) if i==j==3
                 else scale((ONE, -diff), divide(L, 1+2*diff**2)))
            row.append(scale(k, nv*u[i]*u[j]-nu*v[i]*v[j]))
        X.append(row)
    w = [scale((Q(2,3), -Q(1,3)), C), scale((Q(2,3), Q(1,3)), C),
         (ZERO,ZERO), (ZERO,ZERO)]

    def action(w):
        return [total(scale(mul(x, t), d) for x,t,d in zip(row,w,weights)) for row in X]

    phi = action(w)
    F = total(scale(mul(star(x), add(y,scale(x,M*L/3))),z)
              for x,y,z in zip(phi,action(phi),weights))
    assert not F[1]
    local = 4*(1-Y*Y)*(3-2*Y*Y)*divide(C,9-4*Y*Y+4*Y**4)/9
    g2 = 4*N*N
    Dd = 8*C*M/9-nv*G*local
    A = -8*C*g2/9
    Dhat = Dd*M*M+A*(15*M*M-10*M*g2+3*g2*g2)/8+C*(M-g2)**3/20
    requested = (E+G)*nv**4*nu**2+(1-N)**2*N**3*nv**5
    return -F[0]-KAPPA*nv*C*L**3*Dhat-MARGIN*C*C*L**3*requested


def factored_coefficients(P):
    blocks = {}
    for (a,b,c,d),v in P.terms():
        blocks.setdefault((c,d),{})[(a,b)] = v
    assert set(blocks)=={(e,g) for e,g in product(range(4),repeat=2) if e+g<=3}
    for (e,g),coeff in blocks.items():
        f=R2.from_dict(coeff)
        f=divide(f,N2**(3-e-g))
        if e==g==0:
            f=divide(f,(1-N2)**2)
        yield e,g,f


def verify_bernstein():
    count=0
    for side in (-1,1):
        for _,_,poly in factored_coefficients(numerator(side)):
            d,e=poly.degrees()
            power=fmpq_mat(d+1,e+1)
            for (i,j),v in poly.terms():
                power[i,j]=v
            mass=bernstein_transform(e,Q(0),Q(1)).transpose()
            for lo,hi in ((Q(-1),Q(0)),(Q(0),Q(1))):
                coeffs=bernstein_transform(d,lo,hi)*power*mass
                assert all(x>0 for x in coeffs.entries())
                count+=coeffs.nrows()*coeffs.ncols()
    return count


def verify_bindings():
    y=Q(2,5)
    levels=(Q(1),Q(-1),y,Q(-1))
    B,K=Q(1,2),Q(2,3)
    Z,T=(Q(1,7),Q(1,11)),(Q(1,5),Q(-1,13))
    P,F9,F,Dhat,s,_,nv=physical_forms(levels,(B,Q(0),K),Z,T)
    assert s==Q(2,3) and P<0 and F9<0 and F<0
    N=B*B+K*K
    f=add(scale(Z,B),(K,Q(0)))
    multiplier=N*N/norm(f)
    E=norm(add(scale(Z,K),(-B,Q(0))))*multiplier/N
    G=norm(T)*multiplier
    nu=N*N+N+E+G
    r=(E+G)/nu
    chi=1-r
    imbalance=(1-N)/(1+N)
    L,_,C=denominators(y)
    expected=(-F9-KAPPA*Dhat-MARGIN*(r+chi**3*imbalance**2))*nv**4*nu**3*C*C*L**3
    assert numerator(-1)(y,N,E,G)==expected

    B,K=Q(3,5),Q(4,5)
    Z,T=(Q(3,4),Q(0)),(Q(0),Q(0))
    P,F9,F,Dhat,s,_,_=physical_forms(levels,(B,Q(0),K),Z,T)
    assert s==Q(2,3) and F9==F==Dhat==0 and P.contains(0)
    P,F9,F,Dhat,s,_,_=physical_forms(levels,(B,Q(0),Q(5,6)),Z,T)
    assert s==Q(2,3) and -F9-KAPPA*Dhat>0 and P<0 and F9<0 and F<0

    q=sp.Rational
    f=sp.sqrt(2)
    assert f+sp.sqrt(q(32,15))<3
    assert 4*q(2,3)*f+q(1,2)<q(9,2)
    assert q(8,9)*6+2*3*q(21,100)<7
    assert q(9,2)+q(15,8)*7+q(5,4)*q(11,10)*6+q(3,20)*6<30
    assert (11+q(8,3))*f+30*q(11,2700)<21
    print("Exact grouped binding and balanced-face obstruction passed.",flush=True)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    root=Path(__file__).resolve().parents[2]
    for path,digest in SOURCES.items():
        assert sha256((root/path).read_bytes()).hexdigest()==digest
    ctx.prec=128
    verify_bindings()
    print("Strict Bernstein scalar controls:",verify_bernstein(),flush=True)
