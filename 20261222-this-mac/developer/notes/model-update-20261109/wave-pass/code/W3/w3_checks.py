# W3 checks: amplitude (phase) versus classical density. Agent-written 2026-11-09.
# Standard library only. Run: python3 -E -s -B w3_checks.py
import cmath, math, random

random.seed(20261109)

# ---------- small complex linear algebra ----------
def zeros(n, m): return [[0j]*m for _ in range(n)]
def matmul(A, B):
    n, k, m = len(A), len(B), len(B[0])
    return [[sum(A[i][t]*B[t][j] for t in range(k)) for j in range(m)] for i in range(n)]
def matvec(A, v): return [sum(A[i][j]*v[j] for j in range(len(v))) for i in range(len(A))]
def dag(A): return [[A[j][i].conjugate() for j in range(len(A))] for i in range(len(A[0]))]
def norm2(v): return sum(abs(x)**2 for x in v)
def eye(n): return [[1+0j if i == j else 0j for j in range(n)] for i in range(n)]
def sub(A, B): return [[A[i][j]-B[i][j] for j in range(len(A[0]))] for i in range(len(A))]

def gram_schmidt(vs):
    out = []
    for v in vs:
        w = v[:]
        for u in out:
            c = sum(u[i].conjugate()*w[i] for i in range(len(w)))
            w = [w[i]-c*u[i] for i in range(len(w))]
        nv = math.sqrt(norm2(w)); out.append([x/nv for x in w])
    return out

def rand_vec(d, real):
    return [complex(random.gauss(0, 1), 0 if real else random.gauss(0, 1)) for _ in range(d)]

def rand_basis(d, real): return gram_schmidt([rand_vec(d, real) for _ in range(d)])

def projector(vecs, d):
    P = zeros(d, d)
    for u in vecs:
        for i in range(d):
            for j in range(d):
                P[i][j] += u[i]*u[j].conjugate()
    return P

def rand_question(d, real):
    """Binary question: yes-projector of random rank 1..d-1 in a random basis."""
    B = rand_basis(d, real); r = random.randint(1, d-1)
    P = projector(B[:r], d); return P, sub(eye(d), P)

def rand_state(d, real):
    v = rand_vec(d, real); n = math.sqrt(norm2(v)); return [x/n for x in v]

def seq_probs(psi, ops):
    """Pure state psi, list of projectors applied in order (Lueders). Returns prob."""
    v = psi
    for P in ops: v = matvec(P, v)
    return norm2(v)

# ---------- C1: classical sufficiency of sequential data ----------
def check_classical_sufficiency(trials=200):
    worst = 0.0; max_interf = 0.0
    for _ in range(trials):
        d = random.randint(2, 5); real = random.random() < 0.5
        PA = rand_question(d, real); PB = rand_question(d, real); psi = rand_state(d, real)
        # quantum: every observable distribution for the conditions {A}, {B}, {A,B}, {B,A}, {A,B,A}
        q = {}
        for a in (0, 1):
            q[('A', a)] = seq_probs(psi, [PA[a]])
            q[('B', a)] = seq_probs(psi, [PB[a]])
            for b in (0, 1):
                q[('AB', a, b)] = seq_probs(psi, [PA[a], PB[b]])
                q[('BA', b, a)] = seq_probs(psi, [PB[b], PA[a]])
                for a2 in (0, 1):
                    q[('ABA', a, b, a2)] = seq_probs(psi, [PA[a], PB[b], PA[a2]])
        # classical model: hidden state = history of answers; kernel K[(history, question)] -> P(answer)
        K = {}
        K[((), 'A')] = [q[('A', 0)], q[('A', 1)]]
        K[((), 'B')] = [q[('B', 0)], q[('B', 1)]]
        for a in (0, 1):
            pa = q[('A', a)]
            K[((('A', a),), 'B')] = [q[('AB', a, b)]/pa if pa > 1e-15 else 0.5 for b in (0, 1)]
            for b in (0, 1):
                pab = q[('AB', a, b)]
                K[((('A', a), ('B', b)), 'A')] = [q[('ABA', a, b, a2)]/pab if pab > 1e-15 else 0.5 for a2 in (0, 1)]
        for b in (0, 1):
            pb = q[('B', b)]
            K[((('B', b),), 'A')] = [q[('BA', b, a)]/pb if pb > 1e-15 else 0.5 for a in (0, 1)]
        def cl(seq, ans):
            p, hist = 1.0, ()
            for Q, x in zip(seq, ans):
                p *= K[(hist, Q)][x]; hist = hist + ((Q, x),)
            return p
        for a in (0, 1):
            worst = max(worst, abs(cl('A', (a,)) - q[('A', a)]), abs(cl('B', (a,)) - q[('B', a)]))
            for b in (0, 1):
                worst = max(worst, abs(cl('AB', (a, b)) - q[('AB', a, b)]), abs(cl('BA', (b, a)) - q[('BA', b, a)]))
                for a2 in (0, 1):
                    worst = max(worst, abs(cl('ABA', (a, b, a2)) - q[('ABA', a, b, a2)]))
        # interference term: P(B=1) - sum_a P(A=a) P(B=1|A=a)
        interf = q[('B', 1)] - (q[('AB', 0, 1)] + q[('AB', 1, 1)])
        max_interf = max(max_interf, abs(interf))
    print(f"C1 classical sufficiency: {trials} random quantum models (d=2..5, real or complex); "
          f"largest |classical - quantum| over all sequences = {worst:.2e}; "
          f"largest interference term reproduced = {max_interf:.3f}")

# ---------- C2: QQ equality ----------
def qq_residual(p_ab, p_ba):
    # p_ab[a][b] = P(A=a then B=b); p_ba[b][a] = P(B=b then A=a). QQ: agreement mass equal across orders.
    return (p_ab[1][1] + p_ab[0][0]) - (p_ba[1][1] + p_ba[0][0])

def order_effect(p_ab, p_ba):
    pA_first = p_ab[1][0] + p_ab[1][1]; pA_second = p_ba[0][1] + p_ba[1][1]
    pB_second = p_ab[0][1] + p_ab[1][1]; pB_first = p_ba[1][0] + p_ba[1][1]
    return abs(pA_first - pA_second) + abs(pB_first - pB_second)

def check_qq(trials=300):
    for real in (True, False):
        worst, max_oe = 0.0, 0.0
        for _ in range(trials):
            d = random.randint(2, 6)
            PA = rand_question(d, real); PB = rand_question(d, real)
            # mixed state: random mixture of 3 pure states
            ws = [random.random() for _ in range(3)]; s = sum(ws); ws = [w/s for w in ws]
            psis = [rand_state(d, real) for _ in range(3)]
            p_ab = [[sum(w*seq_probs(p, [PA[a], PB[b]]) for w, p in zip(ws, psis)) for b in (0, 1)] for a in (0, 1)]
            p_ba = [[sum(w*seq_probs(p, [PB[b], PA[a]]) for w, p in zip(ws, psis)) for a in (0, 1)] for b in (0, 1)]
            worst = max(worst, abs(qq_residual(p_ab, p_ba))); max_oe = max(max_oe, order_effect(p_ab, p_ba))
        print(f"C2a QQ in projective models ({'real' if real else 'complex'} amplitudes, mixed states): "
              f"max |QQ residual| = {worst:.1e}; largest order effect = {max_oe:.3f}")
    # classical consistency-pull model: latent (a,b) ~ J; second answer copied from first with prob lam
    worst, max_oe, n = 0.0, 0.0, 0
    for _ in range(trials):
        J = [random.random() for _ in range(4)]; s = sum(J); J = [x/s for x in J]  # J[2a+b]
        lam = random.random()
        p_ab = [[0.0, 0.0], [0.0, 0.0]]; p_ba = [[0.0, 0.0], [0.0, 0.0]]
        for a in (0, 1):
            for b in (0, 1):
                w = J[2*a+b]
                p_ab[a][b] += (1-lam)*w; p_ab[a][a] += lam*w     # B copies A with prob lam
                p_ba[b][a] += (1-lam)*w; p_ba[b][b] += lam*w     # A copies B with prob lam
        worst = max(worst, abs(qq_residual(p_ab, p_ba))); max_oe = max(max_oe, order_effect(p_ab, p_ba))
    print(f"C2b classical consistency-pull model (no amplitudes): max |QQ residual| = {worst:.1e}; "
          f"largest order effect = {max_oe:.3f}")
    # classical anchoring with question-specific strength: QQ generically fails
    res = []
    for _ in range(trials):
        J = [random.random() for _ in range(4)]; s = sum(J); J = [x/s for x in J]
        la, lb = random.random(), random.random()
        p_ab = [[0.0, 0.0], [0.0, 0.0]]; p_ba = [[0.0, 0.0], [0.0, 0.0]]
        for a in (0, 1):
            for b in (0, 1):
                w = J[2*a+b]
                p_ab[a][b] += (1-lb)*w; p_ab[a][a] += lb*w
                p_ba[b][a] += (1-la)*w; p_ba[b][b] += la*w
        res.append(abs(qq_residual(p_ab, p_ba)))
    res.sort()
    print(f"C2c classical anchoring with question-specific strength: median |QQ residual| = {res[len(res)//2]:.3f} "
          f"(QQ is a real constraint, but not one only amplitudes meet)")

# ---------- C3: real embedding of complex amplitudes ----------
def realify(A):
    n = len(A); R = [[0.0]*(2*n) for _ in range(2*n)]
    for i in range(n):
        for j in range(n):
            a, b = A[i][j].real, A[i][j].imag
            R[i][j] = a; R[i][j+n] = -b; R[i+n][j] = b; R[i+n][j+n] = a
    return [[complex(x) for x in row] for row in R]

def rand_unitary(d):
    B = rand_basis(d, False); return [[B[j][i] for j in range(d)] for i in range(d)]

def check_real_embedding(trials=100):
    worst = 0.0
    for _ in range(trials):
        d = random.randint(2, 4)
        psi = rand_state(d, False); U = rand_unitary(d)
        Qs = [rand_question(d, False) for _ in range(3)]
        ans = [random.randint(0, 1) for _ in range(3)]
        # complex: measure, evolve, measure, evolve, measure
        v = psi
        for (P, x) in zip(Qs, ans):
            v = matvec(P[x], v); v = matvec(U, v)
        pc = norm2(v)
        rpsi = [complex(x.real) for x in psi] + [complex(x.imag) for x in psi]
        rU = realify(U); w = rpsi
        for (P, x) in zip(Qs, ans):
            w = matvec(realify(P[x]), w); w = matvec(rU, w)
        pr = norm2(w)
        worst = max(worst, abs(pc - pr))
    print(f"C3 real embedding: {trials} random complex models with evolution between three measurements; "
          f"max |P_complex - P_real(2d)| = {worst:.1e}")

# ---------- C4: published contextuality numbers recomputed ----------
def chi2_sf(x, k):
    # survival function of chi-square with k dof via regularized upper incomplete gamma (series/continued fraction)
    a, xx = k/2.0, x/2.0
    if xx < a+1:
        s, term, n = 1.0/a, 1.0/a, 0
        while abs(term) > 1e-15*abs(s):
            n += 1; term *= xx/(a+n); s += term
        return 1.0 - s*math.exp(-xx + a*math.log(xx) - math.lgamma(a))
    b = xx+1-a; c = 1e300; dd = 1/b; h = dd
    for i in range(1, 10000):
        an = -i*(i-a); b += 2; dd = an*dd+b; dd = 1/dd if abs(dd) > 1e-300 else 1e300
        c = b+an/c; delta = dd*c; h *= delta
        if abs(delta-1) < 1e-15: break
    return math.exp(-xx + a*math.log(xx) - math.lgamma(a))*h

QQ_CHI2 = [0.9830, 0.1150, 0.2736, 0.0123, 0.4268, 0.1531, 0.8474, 1.6353, 0.2559, 2.0235, 3.6979, 0.5272,
           1.9950, 0.2227, 2.8834, 0.0009, 0.1838, 0.0642, 0.6917, 0.4058, 1.7896, 0.8554, 3.4820, 1.9147,
           0.0441, 1.9870, 0.3719, 1.0697, 0.3658, 0.9338, 0.7374, 0.4133, 0.5515, 0.2597, 0.2820, 0.2344,
           0.3878, 1.0208, 0.7698, 1.7120, 2.7289, 0.0005, 0.3015, 0.0275, 0.0008, 1.7499, 1.4372, 1.6198,
           4.9124, 0.4759, 0.0641, 1.4492, 0.2636, 0.0286, 0.4088, 0.8281, 0.0018, 3.8166, 0.6562, 7.1309,
           0.0001, 0.3288, 1.3466, 0.6615, 0.1308, 0.8542, 0.0119, 0.0081, 0.5515, 1.4845, 0.6963, 5.4846]
ROSE_JACKSON = 25.4164

def check_published():
    # Dzhafarov-Zhang-Kujala 2016, Gallup race pair: <V1>,<V1W2>,<W2>,<W1>,<V2>,<V2W1>
    V1, V1W2, W2, W1, V2, V2W1 = -.1678, .6428, .1198, .0782, -.0782, .6048
    dC = abs(V1W2 - V2W1) - (abs(V1 - W1) + abs(V2 - W2))
    print(f"C4a CbD rank-2 criterion on the Gallup race pair: Delta_C = {dC:.3f} (paper: -0.406; > 0 would be contextual)")
    s = sum(QQ_CHI2); k = len(QQ_CHI2)
    print(f"C4b QQ over {k} question pairs (DZK supplement S1, Rose-Jackson excluded): sum chi2 = {s:.2f}, df = {k}, "
          f"p = {chi2_sf(s, k):.3f}; Rose-Jackson alone chi2 = {ROSE_JACKSON} (df 1), p = {chi2_sf(ROSE_JACKSON, 1):.1e}; "
          f"pairs with p < .05: {sum(1 for x in QQ_CHI2 if chi2_sf(x, 1) < .05)} of {k}")
    # Basieva et al. 2019, rank-4 experiments: D = 2 - Delta
    for name, p in (("5 Directions", (.471, .706, .645, .750)), ("6 Colored figures", (.419, .819, .360, .154))):
        p1, p2, p3, p4 = p
        Delta = 2*abs(p1+p4-1) + 2*abs(p2-p1) + 2*abs(p3-p2) + 2*abs(p4-p3)
        print(f"C4c Basieva et al. 2019 exp {name}: Delta = {Delta:.3f}, D = 2 - Delta = {2-Delta:.3f} "
              f"(paper: {'0.758' if name.startswith('5') else '-0.984'})")
    print("C4d Note: these rank-4 systems reach s_odd = 4 (PR-box value). For consistently connected systems the "
          f"quantum maximum is 2*sqrt(2) = {2*math.sqrt(2):.3f}, so the size of these correlations is not a "
          "Hilbert-space signature; it is set by the instruction that forbids answer pairs.")

# ---------- C5: social laser mean field is phase-blind and has the classical threshold ----------
def laser(D0, phase, kappa=1.0, g=0.05, N=400, gam2=1.0, gam1=0.5, T=200.0, dt=0.002):
    a = 1e-3*cmath.exp(1j*phase); s = 0j; z = 0.0
    t = 0.0
    while t < T:
        da = -kappa*a + g*N*s
        ds = -gam2*s + g*a*z
        dz = -gam1*(z - D0) - 4*g*(a.conjugate()*s).real
        a += dt*da; s += dt*ds; z += dt*dz; t += dt
    return abs(a)**2, z

def check_social_laser():
    kappa, g, N, gam2 = 1.0, 0.05, 400, 1.0
    Dc = kappa*gam2/(g*g*N)
    rows = []
    for D0 in (0.5*Dc, 0.9*Dc, 1.1*Dc, 1.5*Dc, 2.0*Dc):
        I0, z0 = laser(D0, 0.0); I1, z1 = laser(D0, 1.234)
        rows.append(f"D0/Dc={D0/Dc:.1f}: |a|^2={I0:.4g} (phase 0) vs {I1:.4g} (phase 1.234), inversion -> {z0:.3f}")
    print(f"C5 mean-field social laser, threshold Dc = kappa*gamma2/(g^2 N) = {Dc:.3f}")
    for r in rows: print("   " + r)

# ---------- C6: a complex layer is a real layer with tied weights ----------
def check_cvnn(trials=200):
    worst = 0.0
    for _ in range(trials):
        n, m = random.randint(1, 5), random.randint(1, 5)
        W = [[complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(m)] for _ in range(n)]
        x = [complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(m)]
        y = matvec(W, x)
        relu = lambda z: complex(max(z.real, 0), max(z.imag, 0))  # split ReLU
        yc = [relu(z) for z in y]
        R = [[0.0]*(2*m) for _ in range(2*n)]
        for i in range(n):
            for j in range(m):
                a, b = W[i][j].real, W[i][j].imag
                R[i][j] = a; R[i][j+m] = -b; R[i+n][j] = b; R[i+n][j+m] = a
        xr = [z.real for z in x] + [z.imag for z in x]
        yr = [max(sum(R[i][j]*xr[j] for j in range(2*m)), 0) for i in range(2*n)]
        worst = max(worst, max(max(abs(yc[i].real - yr[i]), abs(yc[i].imag - yr[i+n])) for i in range(n)))
    print(f"C6 complex layer with split ReLU equals a real layer of twice the width with tied blocks [[A,-B],[B,A]]: "
          f"max difference over {trials} random layers = {worst:.1e}")

# ---------- C7: three-channel (Sorkin) and Leggett-Garg signatures ----------
def check_sorkin_lg():
    psi = [complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in range(3)]
    def P(S): return abs(sum(psi[i] for i in S))**2
    I2 = {(i, j): P((i, j)) - P((i,)) - P((j,)) for i, j in ((0, 1), (1, 2), (0, 2))}
    I3 = P((0, 1, 2)) - P((0, 1)) - P((1, 2)) - P((0, 2)) + P((0,)) + P((1,)) + P((2,))
    ph = [cmath.phase(x) for x in psi]
    cos = {k: I2[k]/(2*math.sqrt(P((k[0],))*P((k[1],)))) for k in I2}
    t01, t12 = math.acos(max(-1, min(1, cos[(0, 1)]))), math.acos(max(-1, min(1, cos[(1, 2)])))
    pred = sorted([math.cos(t01+t12), math.cos(t01-t12)])
    print(f"C7a pure amplitudes over 3 channels: I2 = {[round(v, 3) for v in I2.values()]}, I3 = {I3:.1e}; "
          f"closure: cos(theta_02) = {cos[(0, 2)]:.4f}, predicted one of {[round(v, 4) for v in pred]}")
    p = [random.random() for _ in range(3)]
    def Pc(S): return sum(p[i] for i in S)
    I2c = Pc((0, 1)) - Pc((0,)) - Pc((1,))
    print(f"C7b classical density over the same channels, closing a channel disturbs nothing: I2 = {I2c:.1e}")
    # Leggett-Garg K3 for a precessing qubit, sigma_z measured at t1,t2,t3 equally spaced, angle w*tau
    best = max((2*math.cos(x) - math.cos(2*x), x) for x in [i*math.pi/3000 for i in range(3001)])
    print(f"C7c Leggett-Garg K3 = C12 + C23 - C13: classical non-invasive bound 1; qubit maximum {best[0]:.4f} "
          f"at angle {best[1]:.4f} (pi/3 = {math.pi/3:.4f})")

# ---------- C8: directed circulation in a coherent walk needs complex phase ----------
def expm_apply(H, v, t, steps=4000):
    # psi(t) = exp(-iHt) v by RK4
    dt = t/steps
    f = lambda x: [-1j*z for z in matvec(H, x)]
    for _ in range(steps):
        k1 = f(v); k2 = f([v[i]+dt/2*k1[i] for i in range(len(v))])
        k3 = f([v[i]+dt/2*k2[i] for i in range(len(v))]); k4 = f([v[i]+dt*k3[i] for i in range(len(v))])
        v = [v[i]+dt/6*(k1[i]+2*k2[i]+2*k3[i]+k4[i]) for i in range(len(v))]
    return v

def check_chiral():
    for phi in (0.0, math.pi/2):
        h = cmath.exp(1j*phi)
        H = [[0, h, h.conjugate()], [h.conjugate(), 0, h], [h, h.conjugate(), 0]]
        best = 0.0
        for k in range(1, 41):
            t = 0.1*k
            p01 = abs(expm_apply(H, [1, 0, 0], t, 400)[1])**2
            p10 = abs(expm_apply(H, [0, 1, 0], t, 400)[0])**2
            best = max(best, abs(p01-p10))
        lr = max(abs(abs(expm_apply(H, [1, 0, 0], 0.1*k, 400)[1])**2 - abs(expm_apply(H, [1, 0, 0], 0.1*k, 400)[2])**2) for k in range(1, 41))
        print(f"C8 three-site ring, hopping phase {phi:.3f}: max over t<=4 of |P(0->1) - P(1->0)| = {best:.4f}; "
              f"start at 0, max |P(cell 1) - P(cell 2)| = {lr:.4f}")
    # four-site ring (bipartite), flux pi/8 as in D3 Simulation 4
    for phi in (math.pi/8, math.pi/4):
        h = cmath.exp(1j*phi); H = zeros(4, 4)
        for i in range(4):
            H[i][(i+1) % 4] = h; H[(i+1) % 4][i] = h.conjugate()
        lr = max(abs(abs(expm_apply(H, [1, 0, 0, 0], 0.1*k, 400)[1])**2 - abs(expm_apply(H, [1, 0, 0, 0], 0.1*k, 400)[3])**2) for k in range(1, 41))
        print(f"C8 four-site ring, flux per bond {phi:.3f}: start at 0, max |P(cell 1) - P(cell 3)| = {lr:.1e}")

if __name__ == "__main__":
    check_classical_sufficiency()
    check_qq()
    check_real_embedding()
    check_published()
    check_social_laser()
    check_cvnn()
    check_sorkin_lg()
    check_chiral()
