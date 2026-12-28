"""Replay the shared-endpoint projection and the signed margin audit."""

import argparse
import hashlib
import json
from pathlib import Path
import subprocess

from flint import acb, acb_mat, arb, ctx, fmpq
import sympy as sp

from search_critical_zero_spare import arb_symbol, path_taylor, replay

SOURCE = "4dc0727e189d40381a6906795c16ff6624dd29a0"
KAPPA = fmpq(11, 2700)
ALPHA = fmpq(289, 2700)
DATA = Path(__file__).parent / "certificates" / "critical-zero-spare-search.json"


def ball(x):
    return arb(str(x))


def verify_projection_identity():
    y, z = sp.symbols("y z", real=True)
    J = sp.I * sp.sqrt(2)
    R = sp.Rational

    def c(x):
        return (2 + J*x)/(3-2*x*x+2*J*x)

    def gram(endpoint, x):
        return sp.conjugate(c(endpoint))*c(x)/(1+J*(endpoint-x))

    qy = 9-4*y*y+4*y**4
    sigma = (1-y*y)*(32*y**3/9-8*J/3)/qy
    assert sp.cancel(gram(1,y)-gram(-1,y)-4*y/9-sigma/2, extension=J) == 0
    norm_e = gram(1,1)+gram(-1,-1)-gram(-1,1)-gram(1,-1)
    assert sp.simplify(norm_e) == R(8,9)
    assert sp.cancel(y*sp.re(sigma)/2-16*y**4*(1-y*y)/(9*qy)) == 0

    qz = 9-4*z+4*z*z
    wd = (1-z)*(2+2*z)/((1+2*z)*qz)
    jy = 16*z*z*(1-z)/(9*qz)
    slack = R(2,9)*z+R(19,10)*wd+jy+R(179,200)*(4+2*z)/qz-R(737,900)
    positive_rational(slack/(1-z),z,0,1)
    assert sp.cancel(slack).subs(z,1) == 0
    # The common port orthogonality permits the imaginary constant shift.
    disk = 2*R(4,27)**2-(sigma+4*J/27)*sp.conjugate(sigma+4*J/27)
    expected = 128*y*y*(1-y*y)*(2*y*y+1)*(4*y**4-6*y*y+5)/(81*qy*qy)
    assert sp.cancel(disk-expected) == 0
    assert 2*R(4,27)**2 < R(21,100)**2
    print("Shared signed endpoint coefficient, centered disk, and affine support passed.")


def positive_rational(expr, variable, lo, hi):
    numerator, denominator = sp.fraction(sp.cancel(expr))
    for polynomial in (numerator, denominator):
        p = sp.Poly(polynomial,variable)
        assert p.count_roots(lo,hi) == 0
    assert expr.subs(variable,lo) > 0


def verify_low_gauge():
    s = sp.Symbol("s",real=True)
    R = sp.Rational
    kappa = R(11,2700)
    h0 = 2*s*s-(R(5,3)+R(179,200))*s+R(2,9)+R(737,900)-8*R(19,160)**2
    lo,hi = R(1,2),R(2,3)
    g0,g1 = R(1,25),R(37,200)
    k = R(21,100)
    h1 = h0-2*g1*g1/9-g1*k/2
    positive_rational(h1-R(2,25),s,lo,hi)
    assert h0.subs(s,lo) < R(1,6) and h0.subs(s,hi) < R(1,6)
    assert 2*g0*R(2,25) > kappa
    assert 4*R(2,25)*(4*g0/9+k/2) > kappa*R(8,9)

    high = 2*h1*h1-4*(R(2,3)-s)/27-kappa*(4*s/3-8*g1/9-k)
    # For smaller g couple the signed term once before minimizing its coefficient.
    worst_coefficient = max(kappa,2*g0/6-kappa)
    low = 2*(h0-2*g0*g0/9)**2-4*(R(2,3)-s)/27-kappa*4*s/3-k*worst_coefficient
    for expression in (low,high):
        positive_rational(expression-R(1,6000),s,lo,hi)
    print("Low-gauge comparison polynomials exceed 1/6000 on [1/2, 2/3].")


def verify_collar_constants():
    # The comparator's lower-support defect bound includes positive-only axes.
    strict_two = fmpq(871,27000)*fmpq(2,57)
    assert fmpq(1,40_000_000) < strict_two/(2*20_000)
    assert fmpq(1,40_000_000) < fmpq(1,128)
    assert strict_two/8 > fmpq(1,8000)
    assert 105**2 < 20_000*(fmpq(3,4)-fmpq(3,80_000))**2
    assert fmpq(38,3)+2*KAPPA*44 < 14
    collision = fmpq(43,1350)*fmpq(2,57)*(1-fmpq(2,25_000))-fmpq(14,25_000)
    assert collision > fmpq(1,2000)
    assert fmpq(592,3025)+fmpq(42,55) < 1
    assert ALPHA*fmpq(9,5)+4*fmpq(6138,59049) < fmpq(2,3)
    assert 6**2*48 < 42**2
    print("Exact relative mass and collision collar constants passed.")


def principal(t, z):
    return arb(4)/59049*(t*t*(1215+2250*t-1151*t*t)+t*z*z*(7776-2520*t)+11664*z**4)


def effects(u, v):
    sq2 = arb(2).sqrt()
    vectors = [acb_mat([[(b+a)/sq2],[(b-a)/sq2]]) for a,b in zip(u,v)]
    return [p*p.conjugate().transpose() for p in vectors]


def tangent_coordinates(effects3):
    omega = acb(arb(1)/3,2*arb(2).sqrt()/3)
    e = acb_mat([[omega],[1]])/arb(2).sqrt()
    t = (e.conjugate().transpose()*effects3[1]*e)[0,0].real/2
    z = (effects3[0][0,1]-effects3[2][0,1]).real/2
    return t,z,omega



def actual_projection(levels, u, v, values):
    """The q projection and the two nonnegative energies from the same symbol."""
    from critical_quartic_completion import nodes

    J = acb(0,arb(2).sqrt())
    overlaps = [(2+J*y)/(3-2*y*y+2*J*y) for y in levels]
    tails = []
    for y in levels:
        tail = acb(1)
        for node in nodes:
            d = J*(y-ball(node))
            tail *= d/(1+d)
        tails.append(tail)
    K = [[(1-tails[i]*tails[j].conjugate())/(1+J*(yi-yj))
          for j,yj in enumerate(levels)] for i,yi in enumerate(levels)]
    X = acb_mat([[K[i][j]*(u[i]*u[j].conjugate()-v[i]*v[j]) for j in range(3)]
                 for i in range(3)])
    w = acb_mat([[b*c] for b,c in zip(v,overlaps)])
    zout = (X*w+2*w/3)
    zout_vec = [zout[i,0] for i in range(3)]

    def kernel_energy(port):
        f = [p.conjugate()*z for p,z in zip(port,zout_vec)]
        return sum(f[i].conjugate()*K[i][j]*f[j] for i in range(3)
                   for j in range(3)).real

    negative_energy = kernel_energy(list(map(acb,v)))
    positive_energy = kernel_energy(u)
    h = (w.conjugate().transpose()*zout)[0,0].real-2*arb(1)/9
    R2 = negative_energy-4*h/9-4*arb(1)/81
    orthogonal = 2*(R2-h*h)
    tail_energy = sum(abs(t*z)**2 for t,z in zip(tails,zout_vec))
    E = sum(abs(z)**2 for z in zout_vec)-negative_energy-positive_energy
    score = 2*h*h-4*(arb(2)/3-values["s"])/27-ball(KAPPA)*values["D"]
    assert (score+orthogonal+E).overlaps(-values["P"])

    # Resolve the orthogonal residual on the same two directions used above.

    ec = [(2+J*y)/(3-2*y*y+2*J*y) for y in (arb(1),arb(-1))]
    e_metric = [ec[0].conjugate()/(1+J*(1-y))-ec[1].conjugate()/(1+J*(-1-y))
                for y in levels]
    d_metric = [((1-y*y)/((1+J*y)*((1+J*y)**2+2))).conjugate() for y in levels]

    def dot(metric, weights):
        return sum(a*b for a,b in zip(metric,weights))

    negative_weights = [v[i]*zout_vec[i] for i in range(3)]
    R_projected = (2*abs(dot(e_metric,negative_weights))**2/(arb(8)/9)
                   +8*abs(dot(d_metric,negative_weights))**2)
    complement = [(v[(i+1)%3]*u[(i+2)%3]-v[(i+2)%3]*u[(i+1)%3]).conjugate()
                  for i in range(3)]
    core_weights = [complement[i].conjugate()*zout_vec[i] for i in range(3)]
    core_energy = E-tail_energy
    assert kernel_energy(complement).overlaps(core_energy)
    E_projected = (abs(dot([c.conjugate() for c in overlaps],core_weights))**2+
                   abs(dot(e_metric,core_weights))**2/(arb(8)/9)+
                   4*abs(dot(d_metric,core_weights))**2)
    S3 = score+tail_energy+R_projected+E_projected
    # On endpoint-anchored triples the omitted first-three-node energy is
    # exactly diagonal on the middle level.
    om = acb(1)
    for node in (-1,0,1):
        step = J*(levels[1]-node)
        om *= step/(1+step)
    missing = ((2*v[1]**2+abs(complement[1])**2)*abs(zout_vec[1])**2
               *(abs(om)**2-abs(tails[1])**2))
    assert (S3+missing).overlaps(-values["P"])
    return score, orthogonal, core_energy, tail_energy, R_projected, E_projected, S3, missing


def margin_record(record, *, full=False):
    values = replay(record,include_ports=True)
    u,v = values.pop("ports")
    atoms = effects(u,v)
    y = [arb(str(x)) for x in record["y"]]
    energy = actual_projection(y,u,v,values)
    projection = energy[0]
    t,z,omega = tangent_coordinates(atoms)
    psi = principal(t,z)
    alpha_d = ball(ALPHA)*values["D"]
    margin = -values["P"]
    B = alpha_d+psi
    L = B-margin
    if full:
        # The two fixtures have the actual endpoints and the middle bin.
        level = arb(str(record["y"][1]))
        assert record["y"][0] == -1 and record["y"][2] == 1 and 0 < level < arb(1)/2
        levels = [arb(-1),arb(0),level,arb(1)]
        zero = acb_mat(2,2)
        base = [acb_mat([[1,0],[0,0]]),zero,zero,acb_mat([[0,0],[0,1]])]
        actual = [atoms[0],zero,atoms[1],atoms[2]]

        def H(a,b,k):
            return acb_mat([[a,k],[k.conjugate(),b]])

        tangent = [H(-t,0,z-t*omega/2),H(t,t,t*omega),zero,H(0,-t,-z-t*omega/2)]
        physical = path_taylor(levels,base,[a-b for a,b in zip(actual,base)])
        reference = path_taylor(levels,base,tangent)
        terms = [physical[j]-reference[j] for j in (2,3,4)]
        transfer = values["F9"]-values["F"]
        assert physical[1].overlaps(-values["D"]/9)
        assert sum(reference).overlaps(-psi)
        assert sum(physical).overlaps(values["F"])
        assert (sum(terms)+transfer).overlaps(L)
        assert terms[0] > alpha_d and terms[1] < 0 and terms[2] > 0 and transfer > 0
        excess = L-alpha_d
        assert 0 < excess < psi
        assert arb(8)/100 < excess/psi < arb(81)/1000
        assert projection+energy[1]+energy[3] < 0
        assert projection+energy[3]+energy[4]+energy[5] > 0
        print("Signed terms (quadratic, cubic, quartic, filter)",terms,transfer)
        print("Defect allowance, excess, tangent, fraction paid",alpha_d,excess,psi,excess/psi)
        print("q score, orthogonal residual, core E, tail E, e/d residual projection, q/e/d core projection",energy)
    print("B, L, C/B, C, P, F9, F",B,L,margin/B,margin,values["P"],values["F9"],values["F"])
    assert margin > 0 and values["F9"] < 0 and values["F"] < 0
    return margin/B


def verify_fixtures():
    records = json.loads(DATA.read_text())
    fixture = next(r for r in records if r["mode"] == "norm-obstruction")
    margin_record(fixture,full=True)
    stress = dict(y=[-1,0.256,1],b=[0.412,0.237,0.351],lam=0.9,phase=-0.545)
    ratio = margin_record(stress)
    assert ball(fmpq(266,1000)) < ratio < ball(fmpq(267,1000))

    reduced = dict(y=[-1,0.586,1],b=[0.499999821,0.000001551,0.499998628],
                   lam=0.999999762,phase=-1.00335)
    values = replay(reduced,include_ports=True)
    u,v = values.pop("ports")
    energy = actual_projection([arb(-1),arb(293)/500,arb(1)],u,v,values)
    assert energy[6] < 0 < -values["P"]
    assert values["F9"] < 0 and values["F"] < 0
    assert 1-values["g"]**2 > arb("1e-13") and values["mu"] < arb(23)/50
    assert values["scalar"] < 0
    print("Three-node projection obstruction, retained correction, C, P, F9, F",
          energy[6],energy[7],-values["P"],values["P"],values["F9"],values["F"])

    collapsed = dict(y=[-1,0.01,1],b=[0.373,0.253,0.374],lam=1,phase=0)
    values = replay(collapsed,include_ports=True)
    u,v = values.pop("ports")
    energy = actual_projection([arb(-1),arb(1)/100,arb(1)],u,v,values)
    score = energy[0]
    assert score < -arb(1)/200 and -values["P"] > arb(1)/100
    assert score+energy[1]+energy[3] < 0
    assert score+energy[3]+energy[4]+energy[5] > 0
    assert values["F"] < 0 and values["F9"] < 0
    assert values["scalar"] < 0 and values["V"] > arb(107)/1000
    assert values["mu"] < arb(23)/50
    assert (values["V"].sqrt()-values["g"]).contains(0)
    print("Collapsed circle, energies, C, P, F9, F",
          energy,-values["P"],values["P"],values["F9"],values["F"])

    for record in records:
        if record["mode"] != "tangent-search":
            continue
        mass = arb(10)**(-record["exponent"])
        r = mass.sqrt()
        a,left,mid,right,c,k = [arb(str(x)) for x in record["p"]]
        b = [(1-mass+mass*a)/2,mass,(1-mass-mass*a)/2]
        y = [-1+mass*mass*left,r*mid,1-mass*mass*right]
        lam = 1-mass/4+mass*r*c
        phase = acb(0,-1)*(1+acb(0,r*k))/(1-acb(0,r*k))
        values = arb_symbol(y,b,lam,phase,include_ports=True)
        t,z,_ = tangent_coordinates(effects(*values["ports"]))
        B = ball(ALPHA)*values["D"]+principal(t,z)
        ratio = -values["P"]/B
        assert ball(fmpq(99,100)) < ratio < ball(fmpq(101,100))
        print("Tangential chart m exponent and C/B", record["exponent"],ratio)


def bindings():
    path = "theory/acquisition/critical-equality-scale.md"
    content = subprocess.check_output(["git","show",f"{SOURCE}:{path}"])
    assert hashlib.sha256(content).hexdigest() == "52e48540e681621231c74ead3076e8dbe2cf2986d016e9700ba954f4b5ce173d"
    print("Frozen equality-scale source",SOURCE,hashlib.sha256(content).hexdigest())


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    ctx.prec = 192
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bindings",action="store_true")
    args = parser.parse_args()
    if args.bindings:
        bindings()
    verify_projection_identity()
    verify_low_gauge()
    verify_collar_constants()
    verify_fixtures()
