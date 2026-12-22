"""Exact gauge-majorant certificate for the saturated endpoint-anchored stratum."""

from collections import defaultdict
import hashlib
import subprocess

from flint import acb, acb_mat, arb, ctx
import sympy as sp

from critical_quartic_completion import nodes
import verify_off_center_witness as off
from search_critical_zero_spare import arb_symbol, replay

K, B, S, T, Z, ZBAR, E = off.RING.gens()
ONE, ZERO = off.ONE, off.ZERO
FIX = K, B, S, ONE, Z, ZBAR, ZERO
Q = 9-4*S*S+4*S**4
DEN = 9*Q
NV = 1+B*B+K*K


def phase_majorant(strength=3, *, second_order=False):
    """Return the Hermitian pair matrix for the physical form plus the gauge cap."""
    u = [K-B*Z,(1+K*K)*Z,-1-B*K*Z]
    ub = [K-B*ZBAR,(1+K*K)*ZBAR,-1-B*K*ZBAR]
    nu = sum(x*y for x,y in zip(u,ub))
    common = nu*NV
    m = ub[0]-S*B*ub[1]-K*ub[2]
    mb = u[0]-S*B*u[1]-K*u[2]
    moment = m*mb
    negative_diagonal = 8*Q*(1+K*K)+12*(4+2*S*S)*B*B
    positive_diagonal = 4*(1-S*S)*(3-2*S*S)*u[1]*ub[1]
    cross = (1-S*S)*16*S**3*B*(mb*ub[1]+m*u[1])
    cross_im = -12*(1-S*S)*B*(mb*ub[1]-m*u[1])
    signed = -8*Q*moment+cross
    if second_order:
        assert strength == 2
        p2 = 15*common**2-10*common*moment+3*moment**2
        cap = (400*(common**2*nu*negative_diagonal-common**2*NV*positive_diagonal)
               +50*signed*p2+20*DEN*(common-moment)**3)
        cap_im = 50*cross_im*p2
        weight = 11*DEN*NV
    else:
        cap = (200*(common*nu*negative_diagonal-common*NV*positive_diagonal)
               +100*signed*(3*common-moment)+10*DEN*(common-moment)**2)
        cap_im = 100*cross_im*(3*common-moment)
        weight = 11*strength*DEN*nu*NV**2
    cost = off.coefficients(weight*cap)
    cost_im = off.coefficients(weight*cap_im)
    reference = off.phase_matrices(S)[0]
    powers = tuple(range(3,-1,-1))
    matrix = [[(1080000*a.compose(*FIX)-cost.get((j,i,0),ZERO),
                1080000*b.compose(*FIX)-cost_im.get((j,i,0),ZERO))
               for j,(a,b) in zip(powers,row)]
              for i,row in zip(powers,reference)]
    for i in range(4):
        for j in range(4):
            a,b = matrix[j][i]
            assert matrix[i][j] == (a,-b)
    return matrix


def positive_factor_reduction(poly):
    for factor in (1+K*K,NV,1+2*(S+1)**2,1+2*(S-1)**2,B,K):
        while True:
            quotient,remainder = divmod(poly,factor)
            if remainder:
                break
            poly = quotient
    return poly//poly.content()


def check_chart(poly, lo=0, hi=1, den=1):
    """Replace the middle level by (lo+(hi-lo)*x)/den, then use exact charts."""
    deg = poly.degrees()[2]
    groups = defaultdict(dict)
    for powers,value in poly.terms():
        groups[powers[2]][powers[:2]+(0,0,0,0,0)] = value
    changed = sum(off.RING.from_dict(group)*(lo+(hi-lo)*S)**power*den**(deg-power)
                  for power,group in groups.items())
    return off.check_coefficient({powers[:3]:int(value) for powers,value in changed.terms()})


def check_minors(matrix):
    real_counts,complex_counts = [],[]
    for n in range(1,5):
        part = [row[:n] for row in matrix[:n]]
        real,_ = off.determinant([[(a,ZERO) for a,_ in row] for row in part])
        real_counts.append(check_chart(positive_factor_reduction(real)))
        value,imag = off.determinant(part)
        assert not imag.compose(*FIX)
        value = positive_factor_reduction(value.compose(*FIX))
        complex_counts.append(check_chart(value,4,7,8))
    assert real_counts == complex_counts == [2,2,2,2]
    print("All real anchored levels and both phases for |y| >= 1/2: exact minors passed.")


def degree_lift(matrix):
    """Multiply the polynomial by 1+NV*|z|^2 in the homogeneous phase basis."""
    out = []
    for i in range(5):
        row = []
        for j in range(5):
            leading = matrix[i][j] if i < 4 and j < 4 else (ZERO,ZERO)
            trailing = matrix[i-1][j-1] if i > 0 and j > 0 else (ZERO,ZERO)
            row.append(tuple(NV*a+b for a,b in zip(leading,trailing)))
        out.append(row)
    return out


def leading_minors(matrix):
    """Fraction-free elimination in Q(i sqrt(2)); the denominators are real minors."""
    H = [row[:] for row in matrix]
    previous = ONE
    for i in range(len(H)):
        pivot,imag = H[i][i]
        assert pivot and not imag
        yield pivot
        for j in range(i+1,len(H)):
            for k in range(j,len(H)):
                a,b = H[j][k]
                c,d = H[j][i]
                e,f = H[i][k]
                real = off.quotient(pivot*a-c*e+2*d*f,previous)
                imag = off.quotient(pivot*b-c*f-d*e,previous)
                H[j][k] = real,imag
                H[k][j] = real,-imag
        previous = pivot


def certify_full_anchor(matrix):
    lifted = degree_lift(matrix)
    counts = []
    for n,minor in enumerate(leading_minors(lifted),start=1):
        reduced = positive_factor_reduction(minor)
        charts = check_chart(reduced,0,7,8)
        counts.append(charts)
        print("Full anchored Gram leading minor",n,"exact charts",charts,flush=True)
    assert counts == [2,2,2,2,6]


def verify_gauge_envelope():
    g = sp.Symbol("g")
    assert sp.expand(1-g*(3-g*g)/2-(1-g)**2*(1+g/2)) == 0
    assert sp.expand((1+g)**2-(1+g/2)) == g*g+3*g/2
    assert 0 < sp.Rational(21,100)-sp.Rational(8,9)*sp.Rational(37,200) < sp.Rational(1,20)
    p2 = (15-10*g*g+3*g**4)/8
    assert sp.expand(1-g*p2-(1-g)**3*(3*g*g+9*g+8)/8) == 0
    assert sp.expand(8*(1+g)**3-(3*g*g+9*g+8)) == sp.expand(g*(8*g*g+21*g+15))
    assert sp.Rational(1,20)-sp.Rational(21,100)+sp.Rational(8,9)*sp.Rational(73,400) == sp.Rational(1,450)
    assert sp.Rational(1,20)-sp.Rational(21,100)+sp.Rational(8,9)*sp.Rational(37,200) == sp.Rational(1,225)
    kappa = sp.Rational(11,2700)
    assert 20+50*kappa < 21
    assert kappa/1800-sp.Rational(21,20_000_000) > sp.Rational(1,1_000_000)


def ball(x):
    return arb(str(x))


def raw_symbol(k,b,y,zreal,zj):
    """Actual finite symbol for exact rational projective port data."""
    J = acb(0,arb(2).sqrt())
    levels = [arb(-1),ball(y),arb(1)]
    k,b = ball(k),ball(b)
    phase = acb(ball(zreal),arb(2).sqrt()*ball(zj))
    vraw = [arb(1),b,k]
    uraw = [k-b*phase,(1+k*k)*phase,-1-b*k*phase]
    nv = sum(v*v for v in vraw)
    nu = sum(abs(u)**2 for u in uraw)
    v = [x/nv.sqrt() for x in vraw]
    u = [x/nu.sqrt() for x in uraw]
    moment = -sum(yi*ui.conjugate()*vi for yi,ui,vi in zip(levels,u,v))
    g = abs(moment)
    assert g > arb(37)/200
    u = [a*moment/g for a in u]
    w = acb_mat([[vi*(2+J*yi)/(3-2*yi*yi+2*J*yi)]
                 for vi,yi in zip(v,levels)])
    X = acb_mat([[(u[i]*u[j].conjugate()-v[i]*v[j])/(1+J*(yi-yj))
                  for j,yj in enumerate(levels)] for i,yi in enumerate(levels)])
    tau = acb(1)
    for node in nodes:
        delta = J*(levels[1]-ball(node))
        tau *= delta/(1+delta)
    decrement = abs(tau)**2*(abs(u[1])**2-v[1]**2)
    X9 = X-acb_mat([[0,0,0],[0,decrement,0],[0,0,0]])

    def form(A):
        phi = A*w
        return (phi.conjugate().transpose()*(A*phi+phi/3))[0,0].real

    F,F9 = form(X),form(X9)
    phi = X*w
    psi = X*phi
    cw = w[1,0].conjugate()*phi[1,0]
    t1 = 2*(w[1,0].conjugate()*psi[1,0]).real+abs(phi[1,0])**2+2*cw.real/3
    t2 = 2*cw.real+(X[1,1].real+arb(1)/3)*abs(w[1,0])**2
    assert (F9-F).overlaps(-decrement*t1+decrement**2*t2-decrement**3*abs(w[1,0])**2)
    s = (w.conjugate().transpose()*w)[0,0].real
    yc = levels[1]
    Qy = 9-4*yc*yc+4*yc**4
    sigma = (1-yc*yc)*(32*yc**3/9-8*J/3)/Qy
    A = 4*(1-yc*yc)*(3-2*yc*yc)/(9*Qy)*abs(u[1])**2
    diagonal = 4*s/3-A
    cross = (sigma*u[1].conjugate()*v[1]).real
    D = diagonal-8*g/9+cross
    H = 1-g*g
    cap = diagonal+(D-diagonal)*g*(3-g*g)/2+H*H/20
    assert cap > D
    scale = 540000*(9*Qy)**2*nu**3*nv**4
    cap3 = diagonal+(D-diagonal)*g*(15-10*g*g+3*g**4)/8+H**3/20
    assert cap3-D > H**3/225
    return F,F9,D,cap,cap3,scale,s,phase,g


def exact_values(poly, k,b,y):
    return sum(int(c)*k**e[0]*b**e[1]*y**e[2] for e,c in poly.terms())


def check_physical_binding(matrix, full):
    R = sp.Rational
    J = sp.I*sp.sqrt(2)
    cases = (
        (R(1),R(3,4),R(1,20),R(1,8),R(1,9)),
        (R(3,4),R(79,100),R(57,100),-R(57,100),R(0)),
        (R(5,4),R(2,3),R(3,5),R(1,12),-R(1,7)),
    )
    for k,b,y,zr,zi in cases:
        H = [[acb(ball(exact_values(a,k,b,y)),arb(2).sqrt()*ball(exact_values(bi,k,b,y)))
              for a,bi in row] for row in matrix]
        F,F9,D,cap,cap3,scale,s,z,g = raw_symbol(k,b,y,zr,zi)
        assert arb(1)/2 < s < arb(2)/3
        vector = acb_mat([[z**p] for p in (3,2,1,0)])
        value = (vector.conjugate().transpose()*acb_mat(H)*vector)[0,0].real/scale
        assert value.overlaps(-F-arb(11)/900*cap)
        lifted = degree_lift(full)
        lifted_eval = acb_mat([[acb(ball(exact_values(a,k,b,y)),
                                    arb(2).sqrt()*ball(exact_values(bi,k,b,y)))
                               for a,bi in row] for row in lifted])
        powers = acb_mat([[z**p] for p in (4,3,2,1,0)])
        value3 = (powers.conjugate().transpose()*lifted_eval*powers)[0,0].real
        normalizer = scale*(1+ball(1+k*k+b*b)*abs(z)**2)
        assert (value3/normalizer).overlaps(-F-arb(11)/1350*cap3)
        P = F9+arb(11)/2700*D
        assert P < 0 and F9 < 0 and F < 0
        if k == 1:
            exact = sp.Matrix([[exact_values(a,k,b,y)+J*exact_values(bi,k,b,y)
                                for a,bi in row] for row in matrix])
            assert sp.simplify(exact.det()) < 0
            lifted = sp.zeros(5)
            lifted[:4,:4] += (1+k*k+b*b)*exact
            lifted[1:,1:] += exact
            assert all(sp.simplify(lifted[:n,:n].det()) > 0 for n in range(1,6))
            print("Off-midpoint indefinite original Gram, lifted sample positive, C,P,F9,F",
                  -P,P,F9,F,flush=True)
        if zi == 0:
            assert -F < (1-g*g)/60
            print("Real-port H/60 obstruction, C,P,F9,F",-P,P,F9,F,flush=True)
    print("Physical scale, gauge cap and exact diagonal filter update passed.")


def check_search_receipt():
    # Exact decimal reconstructions of the minimizers from six independent starts.
    rows = (
        ([-1,0.1840285104750421,1],[0.4039676403972891,0.1963080607522088],0.9104687978378236,-0.4694481910282742),
        ([-1,0.1897953161510625,1],[0.4036107920659464,0.20297470712007445],0.9087021282488831,-0.4679730259537141),
        ([-1,-0.18406665142867257,1],[0.39969877373096563,0.19632700758902253],0.9104614698797399,-2.6720933883515205),
        ([-1,0.18979867465028533,1],[0.40361461146092886,0.20296587756698306],0.9087044114731417,-0.4679908569179239),
        ([-0.9899308606472057,0.17924462678936326,0.9999295059561573],[0.40380144827762765,0.20876815695208123],0.8968513382209758,-0.43836717844613736),
        ([-0.9898838162025172,0.1761289332904492,0.9999606612351766],[0.4000808109723292,0.20998301077147327],0.8998788875023254,-0.4348061647506224),
    )
    for index,(y,b,lam,phase) in enumerate(rows,start=1):
        out = replay(dict(y=y,b=b,lam=lam,phase=phase))
        assert all(out[key] < 0 for key in ("P","F9","F"))
        assert out["V"] > arb(107)/1000 and out["mu"] < arb(23)/50
        assert out["scalar"] < 0 and out["g"] > arb(37)/200
        print("Search receipt",index,"C,P,F9,F",-out["P"],out["P"],out["F9"],out["F"],flush=True)


def check_inward_monotonicity_obstruction():
    """Keep the same two ports through an inward shift, then reset the gauge."""
    y0 = [arb(-1),arb("0.85940612"),arb(1)]
    y = [y0[0],y0[1],arb(999)/1000]
    b1,b2 = arb("0.60409838"),arb("0.35570655")
    b = [b1,b2,1-b1-b2]
    phase0 = acb(0,arb("1.8116282105728247")).exp()
    anchor = arb_symbol(y0,b,arb("0.7127413927377352"),phase0,include_ports=True)
    u,v = anchor.pop("ports")
    raw = -sum(yi*ui.conjugate()*vi for yi,ui,vi in zip(y,u,v))
    g = abs(raw)
    u = [ui*raw/g for ui in u]
    mean = sum(yi*bi for yi,bi in zip(y,b))
    a = [vi*(yi-mean) for yi,vi in zip(y,v)]
    V = sum(x*x for x in a)
    complement = [v[(i+1)%3]*a[(i+2)%3]-v[(i+2)%3]*a[(i+1)%3] for i in range(3)]
    angular_component = sum(ci*ui for ci,ui in zip(complement,u))
    assert g > arb(37)/200 and V > g*g and abs(angular_component) > 0
    inward = arb_symbol(y,b,g/V.sqrt(),angular_component/abs(angular_component))
    assert arb(1)/2 < anchor["s"] < arb(2)/3 and arb(1)/2 < inward["s"] < arb(2)/3
    for values in (anchor,inward):
        assert all(values[key] < 0 for key in ("P","F9","F","scalar"))
        assert values["V"] > arb(107)/1000 and values["mu"] < arb(23)/50
    change = anchor["P"]-inward["P"]
    assert -arb(15)/10**6 < change < -arb(14)/10**6
    print("Same-port inward change and both margins",change,-anchor["P"],-inward["P"],flush=True)
    print("Inward obstruction P,F9,F",*(inward[key] for key in ("P","F9","F")),flush=True)


def binding():
    path = "engine/coherent_bridge/verify_off_center_witness.py"
    revision = "1d82a40ddbb2dd46bb2795fc0dc1cd779e39123f"
    frozen = subprocess.check_output(["git","show",f"{revision}:{path}"])
    current = subprocess.check_output(["git","hash-object",path]).decode().strip()
    assert current == subprocess.check_output(["git","rev-parse",f"{revision}:{path}"]).decode().strip()
    print("Frozen physical phase source",revision,hashlib.sha256(frozen).hexdigest(),flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    ctx.prec = 192
    binding()
    verify_gauge_envelope()
    gram = phase_majorant()
    check_minors(gram)
    full = phase_majorant(2,second_order=True)
    check_physical_binding(gram,full)
    check_search_receipt()
    check_inward_monotonicity_obstruction()
    certify_full_anchor(full)
