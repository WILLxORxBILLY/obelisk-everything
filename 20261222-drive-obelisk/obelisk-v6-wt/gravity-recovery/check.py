"""Symbolic and rational checks of the proposed optical response. Python + SymPy."""
from itertools import product
import sympy as s

if not __debug__:
    raise RuntimeError("Run with assertions enabled")
M = s.Matrix
g = s.diag(-1, 1, 1, 1)
basis = [(0, 1), (0, 2), (0, 3), (2, 3), (3, 1), (1, 2)]
pairs = [(i, j) for i in range(6) for j in range(i, 6) if (i, j) != (2, 5)]
e = [s.eye(4)[:, i] for i in range(4)]
ns = [t*e[i] for i in (1, 2, 3) for t in (1, -1)]
ns += [M([0, *u])/5 for u in [(3, 4, 0), (0, 3, 4), (4, 0, 3)]]
ks = [e[0]+v for v in ns]


def wedge(x, y):
    return M([x[i]*y[j]-x[j]*y[i] for i, j in basis])


def curv(v):
    R = s.zeros(6)
    for (i, j), val in zip(pairs, v):
        R[i, j] = R[j, i] = val
    R[2, 5] = R[5, 2] = -R[0, 3]-R[1, 4]
    return R


def components(R):
    return M([R[i, j] for i, j in pairs])


def ric(R):
    return M(4, 4, lambda b, d: sum(g[a, a]*wedge(e[a], e[b]).dot(R*wedge(e[a], e[d]))
                                      for a in range(4)))


def readouts(R):
    traces, shears = [], []
    for j, k in enumerate(ks):
        assert k.dot(g*k) == 0
        axis = next(x for x in e[1:] if x.dot(k) == 0)
        other = M([0, *M(k[1:]).cross(M(axis[1:]))])
        screen = M.hstack(axis, other)
        assert screen.T*g*screen == s.eye(2) and screen.T*g*k == s.zeros(2, 1)
        W = M.hstack(wedge(axis, k), wedge(other, k))
        K = W.T*R*W
        traces.append(K.trace())
        if j < 5:
            shears += [K[0, 0]-K[1, 1], 2*K[0, 1]]
    return M(traces + shears + [sum(R[j, j] for j in range(3))])


def optics():
    q = s.symbols('c:20')
    R = curv(q)
    Ric = ric(R)
    y = readouts(R)
    assert all(s.expand(y[j]-k.dot(Ric*k)) == 0 for j, k in enumerate(ks))
    A = y.jacobian(q)
    C = s.diag(-1, -1, -1, 1, 1, 1)  # g_ac g_bd - g_ad g_bc
    assert ric(C) == 3*g and A[:19, :]*components(C) == s.zeros(19, 1)
    assert A[:9, :].rank() == 9 and A[9:19, :].rank() == 10
    assert A[:19, :].rank() == 19 and A.rank() == 20
    assert A.inv()*A == s.eye(20)
    print("Curvature ranks: traces 9, shear 10, joined 19, +timelike 20")
    print("Determinant with timelike datum:", A.det())
    # Schwarzschild electric curvature in a static orthonormal frame, GM/r^3=1.
    D = s.diag(-2, 1, 1)
    tide = s.diag(D, -D)
    assert ric(tide) == s.zeros(4)
    assert readouts(tide)[:9] == [0]*9
    assert readouts(tide)[9:11] == [0, 0]
    assert readouts(tide)[13:15] == [-6, 0]
    print("Exterior tide: 9 zero traces, radial contrast 0, tangential contrast -6")
    # Riemann sign: R_{A k B k} contracts to positive Ricci focusing.
    return A


def field_check():
    F = s.zeros(4)
    z = s.symbols("f0:6", real=True)
    for (i, j), a in zip(basis, z):
        F[i, j], F[j, i] = a, -a
    T = F*g*F.T - g*(g*F*g*F.T).trace()/4
    assert s.expand((g*T).trace()) == 0
    for k in ks:
        n = k-e[0]
        screen_part = (k.T*F).T[1:, :]
        norm = screen_part.dot(screen_part) - screen_part.dot(n[1:, :])**2
        assert s.expand(norm-k.dot(T*k)) == 0
    for sign in (1, -1):
        k = e[0]+sign*e[3]
        P = (z[0]+sign*z[4])**2 + (z[1]-sign*z[3])**2
        assert s.expand(k.dot(T*k)-P) == 0
    print("Maxwell: 9 polynomial null identities for arbitrary F, P±, zero trace")


def curvature_and_stress(coords, G, F, lam, volume):
    I = G.inv()
    T = lam*(F*I*F.T-G*(I*F*I*F.T).trace()/4)
    r = range(4)
    assert s.simplify(volume**2 + G.det()) == 0
    for a, b, c in product(r, repeat=3):
        assert s.diff(F[b,c],coords[a])+s.diff(F[c,a],coords[b])+s.diff(F[a,b],coords[c]) == 0
    Fup = I*F*I
    for b in r:
        assert s.simplify(sum(s.diff(volume*Fup[a,b],coords[a]) for a in r)) == 0
    ch = {}
    for a, b, c in product(r, repeat=3):
        ch[a,b,c] = s.simplify(sum(I[a,d]*(s.diff(G[d,b],coords[c])
              +s.diff(G[d,c],coords[b])-s.diff(G[b,c],coords[d]))/2 for d in r))
    Ric = s.zeros(4)
    for b, d in product(r, repeat=2):
        Ric[b,d] = s.simplify(sum(s.diff(ch[a,d,b],coords[a])-s.diff(ch[a,a,b],coords[d])
            +sum(ch[a,a,h]*ch[h,d,b]-ch[a,d,h]*ch[h,a,b] for h in r) for a in r))
    return I, T, Ric


def tensor_equations():
    # Recompute from g, not from a supplied formula for Ricci.
    u, v, x, y = coords = s.symbols('u v x y', real=True)
    j, p, q = [s.Function(n)(u) for n in ('j', 'p', 'q')]
    gamma, lam = s.symbols('gamma lambda', positive=True)
    G = M([[0,-1,0,0],[-1,0,0,0],[0,0,j**2,0],[0,0,0,j**2]])
    F = M([[0,0,j*p,j*q],[0,0,0,0],[-j*p,0,0,0],[-j*q,0,0,0]])
    I, T, Ric = curvature_and_stress(coords, G, F, lam, j**2)
    assert Ric == s.diag(-2*j.diff(u,2)/j,0,0,0)
    assert s.simplify(T-s.diag(lam*(p**2+q**2),0,0,0)) == s.zeros(4)
    residual = Ric - G*(I*Ric).trace()/2 - 2*gamma**2*T/lam
    assert s.simplify(residual.subs(j.diff(u,2), -gamma**2*(p**2+q**2)*j)) == s.zeros(4)
    assert s.simplify(residual.subs(j.diff(u,2), 0)[0,0]) != 0
    print("Rosen plane wave: dF=0, div F=0, Ric_uu=-2j''/j, 16 Einstein-Maxwell residuals zero")
    print("Negative control: frozen width fails for nonzero field")


def static():
    t, r, th, phi = coords = s.symbols("t r th phi", real=True)
    d, f = s.Function('d')(r), s.Function('f')(r)
    Q, gamma, lam, mu, L = s.symbols("Q gamma lambda mu Lambda", real=True)
    G = s.diag(-s.exp(2*d)*f,1/f,r**2,r**2*s.sin(th)**2)
    volume = s.exp(d)*r**2*s.sin(th)
    F = s.zeros(4)
    F[0,1], F[1,0] = Q*s.exp(d)/r**2, -Q*s.exp(d)/r**2
    inv, T, Ric = curvature_and_stress(coords,G,F,lam,volume)
    assert s.simplify(inv*T-lam*Q**2/(2*r**4)*s.diag(-1,-1,1,1)) == s.zeros(4)
    diff = inv*(Ric-2*gamma**2*T/lam)
    assert s.simplify(diff[1,1]-diff[0,0]-2*f*d.diff(r)/r) == 0
    transverse = (diff[2,2]-diff[0,0]).subs(d,0).doit()
    eq = f.diff(r,2)/2+(1-f)/r**2-2*gamma**2*Q**2/r**4
    assert s.simplify(transverse-eq) == 0
    exterior = 1-2*mu/r+gamma**2*Q**2/r**2-L*r**2/3
    residual = Ric-G*(inv*Ric).trace()/2+L*G-2*gamma**2*T/lam
    assert s.simplify(residual.subs(d,0).subs(f,exterior).doit()) == s.zeros(4)
    assert s.simplify(eq.subs(f,exterior-gamma**2*Q**2/r**2).doit()) == -2*gamma**2*Q**2/r**4
    print("Static electric exterior: radial and transverse equations, 16 residuals zero")
    print("Negative control: omitting the charge term leaves -2 gamma^2 Q^2/r^4")



def plane_tides():
    u, v, x, y = coords = s.symbols('u v x y', real=True)
    p, q, w, z = [s.Function(n)(u) for n in ('p', 'q', 'w', 'z')]
    gamma, lam = s.symbols('gamma lambda', positive=True)
    K = gamma**2*(p**2+q**2)*s.eye(2)+M([[w,z],[z,-w]])
    X = M([x,y])
    profile = -X.dot(K*X)
    G = M([[profile,-1,0,0],[-1,0,0,0],[0,0,1,0],[0,0,0,1]])
    F = M([[0,0,p,q],[0,0,0,0],[-p,0,0,0],[-q,0,0,0]])
    I,T,Ric = curvature_and_stress(coords,G,F,lam,s.S.One)
    assert s.simplify(Ric - s.diag(K.trace(),0,0,0)) == s.zeros(4)
    assert s.simplify(Ric-G*(I*Ric).trace()/2-2*gamma**2*T/lam) == s.zeros(4)
    assert s.simplify(-s.hessian(profile, (x,y))/2-K) == s.zeros(2)
    print("Brinkmann: two arbitrary tidal functions, Maxwell and 16 residuals zero")


def loop():
    p,q,x,y,w,z = s.symbols('p q x y w z',real=True)
    def H(a):
        return M([[0,a[0]-s.I*a[1]],[a[0]+s.I*a[1],0]])
    Z = s.diag(1,-1)
    J = M([[0,-1],[1,0]])
    a = M([p*x+q*y,p*y-q*x])
    X, S = M([x,y]), M([[w,z],[z,-w]])
    for v,b,c in [(a,J*a,(p**2+q**2)*(x**2+y**2)),
                  (X,J*S*X,X.dot(S*X)),(a,a,0),(J*a,a,-(p**2+q**2)*(x**2+y**2))]:
        A, B = -s.I*H(v), -s.I*H(b)
        # Right-multiply each exp(tD), preserving terms through degree two.
        one,two = s.zeros(2),s.zeros(2)
        for D in [A,B,-A,-B]:
            one, two = one+D, two+one*D+D*D/2
        assert one == s.zeros(2)
        assert s.expand(two+2*s.I*c*Z) == s.zeros(2)
    print("Unitary loop: exact order-two jets for source, tide, commuting, reversed")


def counts():
    c = s.Rational(4,5)
    T = s.acos(c)
    widths = [c] + [c-w*s.sin(T) for w in (1,s.Rational(1,2))]
    assert widths == [c,s.Rational(1,5),s.Rational(1,2)]
    centers = [s.Rational(2*k+1,20) for k in range(10)]
    assert [sum(1 for x,y in product(centers,repeat=2) if x<j and y<j)
            for j in widths] == [64,4,25]
    assert (2*c**2-1)**2 == s.Rational(49,625)
    print("Pulse readout: 64 at exit, 4 vs 25 after drift. Opposite pulses: 49/625 vs 1")




def radial():
    v, r, th, phi = coords = s.symbols("v r th phi", real=True)
    d, f, E = s.Function('d')(v,r), s.Function('f')(v,r),s.Function('E')(v)
    gamma, lam = s.symbols("gamma lambda", positive=True)
    G_eff = gamma**2/(4*s.pi*lam)
    L = E.diff(v)
    def metric(d, f):
        return M([[-s.exp(2*d)*f,s.exp(d),0,0],[s.exp(d),0,0,0],
                  [0,0,r**2,0],[0,0,0,r**2*s.sin(th)**2]])
    # Acceleration from the affine geodesic equation, using the radial block.
    def accel(d, vel):
        g2 = metric(d,f)[:2,:2]
        I2 = g2.inv()
        return M([s.simplify(-sum(I2[a,b]*(g2[b,i].diff(coords[j])
            +g2[b,j].diff(coords[i])-g2[i,j].diff(coords[b]))*vel[i]*vel[j]/2
            for b,i,j in product(range(2),repeat=3))) for a in range(2)])
    assert accel(d,[0,-1]) == M([0,-d.diff(r)])
    assert accel(0,[1,f/2]) == M([-f.diff(r)/2,f.diff(v)/2])
    solution = 1-2*G_eff*E/r
    assert s.simplify(solution.diff(v)/2+gamma**2*L/(4*s.pi*r*lam)) == 0
    G = metric(0,solution)
    volume = r**2*s.sin(th)
    inv, _, Ric = curvature_and_stress(coords,G,s.zeros(4),lam,volume)
    T = s.diag(L/(4*s.pi*r**2),0,0,0)
    mixed = inv*T
    for b in range(4):
        # Divergence of a symmetric covariant tensor in mixed components.
        div = sum((volume*mixed[a,b]).diff(coords[a]) for a in range(4))/volume
        div -= sum((inv*T*inv)[a,c]*G[a,c].diff(coords[b])/2
                   for a,c in product(range(4),repeat=2))
        assert s.simplify(div) == 0
    residual = Ric-G*(inv*Ric).trace()/2-2*gamma**2*T/lam
    assert s.simplify(residual) == s.zeros(4)
    assert s.simplify(residual[0,0]+2*gamma**2*T[0,0]/lam) != 0
    print("Spherical null dust: both affine accelerations, conservation, 16 residuals zero")



    # Independent prediction on nonradial null rays. Equatorial k^v = w,
    # k^phi = ell/r^2, k^r determined by nullness. e_perp = (1/r) d/dtheta.
    w, ell = s.symbols("w ell", real=True, nonzero=True)
    k = M([w,solution*w/2-ell**2/(2*r**2*w),0,ell/r**2])
    equator = {th:s.pi/2}
    assert s.simplify(k.dot(G*k).subs(equator)) == 0
    from functools import lru_cache
    @lru_cache(None)
    def ch(a,b,c):
        return s.simplify(sum(inv[a,d]*(G[d,b].diff(coords[c])+G[d,c].diff(coords[b])
                         -G[b,c].diff(coords[d]))/2 for d in range(4)))
    r_acc = -sum(ch(1,b,d)*k[b]*k[d] for b,d in product(range(4),repeat=2))
    assert s.simplify(r_acc.subs(equator)+G_eff*L*w**2/r
           -(1-3*G_eff*E/r)*ell**2/r**3) == 0
    # R^theta_{ b theta d} k^b k^d, differentiating before restricting theta.
    def r_perp(b,d):
        return ch(2,d,b).diff(th)-ch(2,2,b).diff(coords[d])+sum(
               ch(2,2,a)*ch(a,d,b)-ch(2,d,a)*ch(a,2,b) for a in range(4))
    K22 = sum(r_perp(b,d)*k[b]*k[d] for b,d in product(range(4),repeat=2))
    K22 = s.simplify(K22.subs(equator))
    K11 = s.simplify(k.dot(Ric*k).subs(equator)-K22)
    a, b = G_eff*L*w**2/r**2, 3*G_eff*E*ell**2/r**5
    assert s.simplify(K22-a-b) == 0 and s.simplify(K11-a+b) == 0
    assert s.simplify(K22-ell**2/r**4+r_acc.subs(equator)/r) == 0
    print("Oblique prediction: Riemann projection K22 = G L w^2/r^2 + 3 G E ell^2/r^5")




def bell():
    x, y, c, d = s.symbols('x y c d', real=True)
    X, Y, Z = M([[0,1],[1,0]]), M([[0,-s.I],[s.I,0]]),s.diag(1,-1)
    phi = M([1,0,0,1])/s.sqrt(2)
    H = x*X+y*Y
    A, B = s.kronecker_product(H, s.eye(2)), s.kronecker_product(-y*X+x*Y,Z)
    C = s.kronecker_product(Z,Z)
    assert C*phi == phi and s.simplify(B-s.I*A*C) == s.zeros(4)
    assert s.expand(A*B-B*A-2*s.I*(x**2+y**2)*C) == s.zeros(4)
    # c=cos(t |a|), d=sin(t |a|)/|a|. Trace out the second qubit.
    for op, target in [(A,0*H),(B,c*d*H)]:
        psi = (c*s.eye(4)-s.I*d*op)*phi
        mat = psi.reshape(2,2)
        rho = mat*mat.H
        assert s.simplify(rho-(c**2+d**2*(x*x+y*y))*s.eye(2)/2-target)==s.zeros(2)
    z,t = s.symbols("z t",real=True)
    prob = (1+s.sin(2*t*z))/2
    entropy = -prob*s.log(prob)-(1-prob)*s.log(1-prob)
    assert s.simplify(entropy.diff(t,2).subs(t,0)+4*z**2)==0
    print("Bell pair: commutator 2i|a|^2 ZZ, two exact marginals and entropy jet")



def response():
    h, w, a, b, u = s.symbols('h w a b u', real=True)
    assert s.limit((2*s.cos(w*h)-2)/h**2, h, 0) == -w**2
    # One uniform sample step for a constant field, with vanishing initial slope.
    c = s.Rational(4,5)
    left, mid = s.S.One, c
    for i in range(2, 25):
        right = 2*c*mid-left
        assert right == s.chebyshevt(i, c)
        left, mid = mid, right
    angle = s.acos(c)
    j = s.cos(angle)-u*s.sin(angle)
    assert j.subs(u,1)**2 == s.Rational(1,25) and c**2 == s.Rational(16,25)
    print("Uniform transfer: 24 exact samples, pulse and unit drift: 1/25 vs frozen 16/25")
    # A common area measurement on flat and curved trajectories.
    E1, E2 = s.diag(1,-1), M([[0,1],[1,0]])
    for K in [s.zeros(2), s.eye(2)*2, s.diag(-3,3), M([[1,2],[2,-4]])]:
        U = M([[1,2],[2,3]])
        def area(B):
            return s.expand((s.eye(2)+u*B-u**2*K/2-u**3*(U+K*B)/6).det())
        assert 2*area(s.zeros(2)).coeff(u,2) == -K.trace()
        for E in [E1, E2]:
            assert 6*(area(E)-area(-E)).coeff(u,3) == 4*(E*K).trace()
    print("Screen controls: flat, purely isotropic, trace-free tide, mixed tide")


if __name__ == "__main__":
    print("SymPy", s.__version__)
    optics()
    field_check()
    loop()
    bell()
    plane_tides()
    radial()
    counts()
    tensor_equations()
    static()
    response()
