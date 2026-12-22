"""Exact symbolic checks for the spherical port response. Run with Python and SymPy.

The cotangent chart, the use of one symbol for both probes, the metric
interpretation and its Levi-Civita connection are inputs. The calculation
tests tensor identities. It does not derive the source or a propagation law.
Coordinates have r>0 and 0<theta<pi. The static frame uses r>2*G*E0.
"""
from functools import lru_cache
from itertools import combinations, product
import sympy as s

v, theta, phi = s.symbols("v theta phi", real=True)
r, G = s.symbols("r G", positive=True)
V, R, P, Q, m = s.symbols("V R P Q m", real=True)
x = (v, r, theta, phi)
k = (V, R, P, Q)
u = s.Function("u")(v, r)
E = s.Function("E")(v)
D = range(4)


def check(expr):
    """Treat every residual as a symbolic identity, including under python -O."""
    if isinstance(expr, s.MatrixBase):
        for item in expr:
            check(item)
    else:
        result = s.simplify(expr)
        if result != 0:
            raise AssertionError(result)


def probes():
    # The update is applied before taking the determinant.
    a, b, p, q = 2*V + R, -R, P/r, Q/(r*s.sin(theta))
    H = s.Matrix([[a + u*b, p - s.I*q], [p + s.I*q, b]])
    norm = s.expand(-H.det())
    inverse = s.hessian(norm, k) / 2
    metric = inverse.inv()
    check(norm - s.Matrix(k).dot(inverse * s.Matrix(k)))
    check(inverse - s.Matrix([[0, 1, 0, 0], [1, 1-u, 0, 0],
                              [0, 0, r**-2, 0], [0, 0, 0, (r*s.sin(theta))**-2]]))
    check(metric - s.Matrix([[u-1, 1, 0, 0], [1, 0, 0, 0],
                             [0, 0, r**2, 0], [0, 0, 0, r**2*s.sin(theta)**2]]))
    check(metric.det() + r**4*s.sin(theta)**2)

    # The second probe is stipulated to use the same H. Its mass shell is
    # obtained from its independent four-by-four determinant.
    off = m*s.eye(2)
    massive = H.row_join(off).col_join(off.row_join(H.adjugate()))
    check(massive.det(method="berkowitz") - (norm + m**2)**2)
    print("Massless -det(H') =", norm)
    print("Massive block determinant = (g^ab k_a k_b + m^2)^2")
    print("Inverse metric from half Hessian:", inverse)
    print("Metric:", metric)
    return inverse, metric


def geometry(inv, g):
    connection = {}
    for a, b, c in product(D, repeat=3):
        connection[a,b,c] = s.simplify(sum(
            inv[a,d]*(g[d,b].diff(x[c]) + g[d,c].diff(x[b]) - g[b,c].diff(x[d]))
            for d in D)/2)

    @lru_cache(None)
    def curvature(a, b, c, d):
        # R^a_bcd, so Ric_bd = R^a_bad and K_AB = R_AkBk.
        return s.simplify(connection[a,d,b].diff(x[c]) - connection[a,c,b].diff(x[d])
                          + sum(connection[a,c,i]*connection[i,d,b]
                                - connection[a,d,i]*connection[i,c,b] for i in D))

    ric = s.Matrix(4, 4, lambda b, d: sum(curvature(a,b,a,d) for a in D)).applyfunc(s.simplify)
    scalar = s.simplify((inv * ric).trace())
    mixed = (inv * ric - s.eye(4)*scalar/2).applyfunc(s.simplify)
    h = r*u
    radial, angular = -h.diff(r)/r**2, -h.diff(r,2)/(2*r)
    target = s.diag(radial, radial, angular, angular)
    target[1,0] = u.diff(v)/r
    check(mixed-target)
    print("Mixed Einstein tensor for arbitrary u(v,r):", mixed)
    print("Verified all 16 entries. G^v_v = G^r_r = -(r u)_r/r^2, "
          "G^theta_theta = G^phi_phi = -(r u)_rr/(2r), G^r_v = u_v/r.")

    # The vanishing diagonal equations require (r u)_r = 0 on a connected
    # radial interval. The remaining function of v is free until flux is given.
    def evaluate(response):
        return mixed.subs(u, response).doit().applyfunc(s.simplify)

    response = 2*G*E/r
    L = s.Function("L")(v)
    stress = s.zeros(4)
    stress[0,0] = L/(4*s.pi*r**2)
    mixed_source = inv * stress
    for b in D:
        div = sum(mixed_source[a,b].diff(x[a]) for a in D)
        div += sum(connection[a,a,i]*mixed_source[i,b] -
                   connection[i,a,b]*mixed_source[a,i] for a,i in product(D, repeat=2))
        check(div)
    field = evaluate(response)
    residual = field - 8*s.pi*G*mixed_source
    expected = s.zeros(4)
    expected[1,0] = 2*G*(E.diff(v)-L)/r**2
    check(residual - expected)
    check(residual.subs(E.diff(v), L))
    print("Pure ingoing dust forces u=2 G E(v)/r. All four source divergences vanish.")
    print("Only mixed residual: (r,v) = 2 G (E'(v)-L(v))/r^2. Initial E is free.")

    # Tracelessness by itself would miss this deformation.
    c, lam = s.symbols("c Lambda", real=True)
    extra = evaluate(response + c/r**2)-field
    check(extra - c/r**4*s.diag(1,1,-1,-1))
    check(extra.trace())
    check(evaluate(response + lam*r**2/3)-field + lam*s.eye(4))
    print("Controls: +c/r^2 gives traceless extra stress diag(1,1,-1,-1)*c/r^4 "
          "in G^a_b. +Lambda*r^2/3 contributes -Lambda times identity.")
    return curvature


def exterior(g, curvature):
    E0 = s.symbols("E0", positive=True)
    mu = G*E0
    # Lower the first index before specialising. Evaluate after all derivatives.
    def post(expr):
        # Rewrite reciprocal tangents before evaluation at the equator.
        expr = s.expand_trig(expr.subs(u, 2*mu/r).doit())
        expr = expr.subs(s.tan(theta), s.sin(theta)/s.cos(theta))
        return s.factor(s.cancel(expr).subs(theta, s.pi/2))

    pairs = list(combinations(D, 2))
    biv = s.Matrix(6, 6, lambda i,j: post(sum(
        g[pairs[i][0],a]*curvature(a, pairs[i][1], *pairs[j]) for a in D)))
    f = 1 - 2*mu/r
    z = s.sqrt(f)
    # Columns are static time, outward radial, polar, azimuthal unit vectors.
    frame = s.Matrix([[1/z, 1/z, 0, 0], [0,z,0,0], [0,0,1/r,0], [0,0,0,1/r]])
    eta = s.diag(-1,1,1,1)
    check(frame.T*g.applyfunc(post)*frame-eta)
    lift = s.Matrix(6, 6, lambda i,j: frame.extract(pairs[i],pairs[j]).det())
    tide = (lift.T*biv*lift).applyfunc(s.simplify)
    check(tide - mu/r**3*s.diag(-2,1,1,-1,-1,2))

    # Unit local frequency, angle alpha from radial, in the equatorial plane.
    alpha = s.symbols("alpha", real=True)
    C, S = s.cos(alpha), s.sin(alpha)
    ray = s.Matrix([1,C,0,S])
    screen = s.Matrix([[0,0],[-S,0],[0,1],[C,0]])
    check(ray.dot(eta*ray))
    check(screen.T*eta*ray)
    check(screen.T*eta*screen-s.eye(2))
    wedge = s.Matrix(6, 2, lambda i,j: screen[pairs[i][0],j]*ray[pairs[i][1]]
                     - screen[pairs[i][1],j]*ray[pairs[i][0]])
    K = (wedge.T*tide*wedge).applyfunc(s.trigsimp)
    check(K - 3*mu*S**2/r**3*s.diag(-1,1))
    check(K.subs(alpha, 0))
    difference = s.simplify((K[0,0]-K[1,1]).subs(alpha, s.pi/2))
    check(difference + 6*mu/r**3)
    print("Post-pulse K = 3 G E0 sin(alpha)^2/r^3 diag(-1,1). Radial K=0.")
    print("Unit tangential K11-K22 =", difference)


if __name__ == "__main__":
    print("SymPy", s.__version__)
    inverse_metric, metric = probes()
    riemann = geometry(inverse_metric, metric)
    exterior(metric, riemann)
    print("All exact symbolic checks passed.")
