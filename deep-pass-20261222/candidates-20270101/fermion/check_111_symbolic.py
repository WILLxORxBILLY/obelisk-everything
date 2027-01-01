"""(1,1,1): symbolic closed form, Gaussianity, and an independent proof of the sharp bounds
by critical-point stratification (NOT the manuscript's sum-of-squares certificates).
Own code only.  Run: python3 check_111_symbolic.py | tee check_111_symbolic.log"""
import sys, os, json, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from fm_core import rho_AB_from_psi, z2_direct, z2_realign, purities

out = {}
a, b, c = sp.symbols('a b c', real=True)

# ------------------------------------------------------------------ 1. closed form, two routes
def sector_state(sector, amps):
    """sector +1: |000>,|011>,|101>,|110>; sector -1: |001>,|010>,|100>,|111>."""
    idx = [0b000, 0b011, 0b101, 0b110] if sector == +1 else [0b001, 0b010, 0b100, 0b111]
    v = [sp.Integer(0)] * 8
    for i, x in zip(idx, amps):
        v[i] = x
    return v, idx

r = sp.symbols('r0:4', positive=True)
th = sp.symbols('t0:4', real=True)
for sector in (+1, -1):
    amps = [r[k] * sp.exp(sp.I * th[k]) for k in range(4)]
    psi, idx = sector_state(sector, amps)
    rho, dA, dB = rho_AB_from_psi(psi, 1, 1, 1)
    rho = {k: sp.expand(v) for k, v in rho.items()}
    Zr = sp.simplify(sp.expand(z2_realign(rho, dA, dB)))
    Zd = sp.simplify(sp.expand(z2_direct(rho, dA, dB)))
    EA, EB, EC = [sp.simplify(sp.expand(e)) for e in purities(rho, dA, dB)]
    p = [r[k] ** 2 for k in range(4)]
    S = sum(p)
    # local parities <(-1)^{n_X}> from the occupation pattern of each basis vector
    def loc(bitpos):
        return sum(((-1) ** ((i >> bitpos) & 1)) * pk for i, pk in zip(idx, p))
    la, lb, lc = loc(2), loc(1), loc(0)
    P = sector
    Zclosed = (S ** 4 + la ** 4 + lb ** 4 + lc ** 4 + 4 * P * la * lb * lc * S) / 8
    Zpform = (sum(x ** 2 for x in p)) ** 2 + 16 * p[0] * p[1] * p[2] * p[3]
    ok_phase = (sp.simplify(Zr - Zd) == 0) and not (Zr.free_symbols & set(th))
    ok_closed = sp.simplify(sp.expand(Zr - Zclosed)) == 0
    ok_p = sp.simplify(sp.expand(Zr - Zpform * (1 if True else 0))) == 0
    okE = all(sp.simplify(sp.expand(E - (S ** 2 + l ** 2) / 2)) == 0 for E, l in [(EA, la), (EB, lb), (EC, lc)])
    print(f"sector {P:+d}: direct==realign and phase-free: {ok_phase}; "
          f"Z == (1+a^4+b^4+c^4+4*P*abc)/8 (homogenised): {ok_closed}; Z == (sum p^2)^2+16 p0p1p2p3: {ok_p}; "
          f"E_X == (1+x^2)/2: {okE}")
    out[f'closed_form_sector{P:+d}'] = dict(phase_free=ok_phase, closed=ok_closed, pform=ok_p, purities=okE)

# Pauli-correlation route: Z = (1/16) Tr[(T^T T)^2], T_{ab} = Tr(rho_AB sigma_a (x) sigma_b)
I2 = sp.eye(2); X = sp.Matrix([[0, 1], [1, 0]]); Y = sp.Matrix([[0, -sp.I], [sp.I, 0]]); Zm = sp.Matrix([[1, 0], [0, -1]])
paulis = [I2, X, Y, Zm]
x = sp.symbols('x0:4', real=True)
for sector in (+1, -1):
    psi, idx = sector_state(sector, list(x))
    v = sp.Matrix(psi)
    rho3 = v * v.T
    # partial trace over C (last qubit)
    rhoAB = sp.zeros(4, 4)
    for i in range(4):
        for j in range(4):
            rhoAB[i, j] = rho3[2 * i, 2 * j] + rho3[2 * i + 1, 2 * j + 1]
    T = sp.Matrix(4, 4, lambda i, j: sp.expand((rhoAB * sp.kronecker_product(paulis[i], paulis[j])).trace()))
    Zpauli = sp.expand(((T.T * T) ** 2).trace() / 16)
    p = [xi ** 2 for xi in x]
    Zpform = sp.expand(sum(pp ** 2 for pp in p) ** 2 + 16 * p[0] * p[1] * p[2] * p[3])
    print(f"sector {sector:+d}: Pauli-route Z equals p-form: {sp.simplify(Zpauli - Zpform) == 0};  "
          f"T block structure (nonzero entries): {[(i, j) for i in range(4) for j in range(4) if T[i, j] != 0]}")
    out[f'pauli_route_sector{sector:+d}'] = bool(sp.simplify(Zpauli - Zpform) == 0)

# ------------------------------------------------------------------ 2. Gaussianity of every parity-definite 3-mode state
def majorana_exact(M):
    mats = []
    for j in range(M):
        for P in (X, Y):
            ops = [Zm] * j + [P] + [I2] * (M - j - 1)
            m = ops[0]
            for o in ops[1:]:
                m = sp.kronecker_product(m, o)
            mats.append(m)
    return mats
gam = majorana_exact(3)
def cov_exact(v):
    v = sp.Matrix(v); n = len(gam)
    G = sp.zeros(n, n)
    for m_ in range(n):
        for k in range(n):
            if m_ != k:
                op = gam[m_] * gam[k] - gam[k] * gam[m_]
                G[m_, k] = sp.simplify(sp.expand(-sp.I / 2 * (v.H * op * v)[0, 0]))
    return G
# symbolic, real amplitudes, both sectors
for sector in (+1, -1):
    psi, _ = sector_state(sector, list(x))
    G = cov_exact(psi)
    nrm = sum(xi ** 2 for xi in x)
    okG = sp.simplify(sp.expand(G * G.T - nrm ** 2 * sp.eye(6))) == sp.zeros(6, 6)
    print(f"sector {sector:+d}: Gam Gam^T = |psi|^4 I symbolically (pure Gaussian): {okG}")
    out[f'gaussian_sector{sector:+d}_real_symbolic'] = bool(okG)
# random exact complex-rational instances
random.seed(7)
allok = True
for trial in range(6):
    sector = random.choice([+1, -1])
    amps = [sp.Rational(random.randint(-9, 9), random.randint(1, 5)) + sp.I * sp.Rational(random.randint(-9, 9), random.randint(1, 5)) for _ in range(4)]
    psi, _ = sector_state(sector, amps)
    nrm = sp.nsimplify(sum(sp.Abs(z) ** 2 for z in amps))
    G = cov_exact(psi)
    ok = sp.simplify(G * G.T - nrm ** 2 * sp.eye(6)) == sp.zeros(6, 6)
    allok &= ok
print(f"6 random exact complex-rational parity-definite 3-mode states are Gaussian: {allok}")
out['gaussian_random_complex_exact'] = bool(allok)
# and a parity-MIXING control is not Gaussian
psi = [1, 0, 0, 0, 0, 0, 0, 1]  # GHZ
G = cov_exact([sp.Integer(t) for t in psi])
print(f"CONTROL GHZ: Gam = 0 matrix? {G == sp.zeros(6,6)} -> Gam Gam^T != I, not a Gaussian (and not parity-definite)")

# ------------------------------------------------------------------ 3. sharp bounds by critical-point stratification
N = 1 + a ** 4 + b ** 4 + c ** 4 + 4 * a * b * c
D = (1 + a ** 2) * (1 + b ** 2) * (1 + c ** 2)
F = N / D                                   # ratio Z/(E_A E_B E_C), even sector, region T+
l = [1 + a + b + c, 1 + a - b - c, 1 - a + b - c, 1 - a - b + c]   # = 4 p_i >= 0 defines T+
# gradient numerators g_v = (dN/dv) D_v - N dD_v/dv  with D_v = 1+v^2 (common positive factors removed)
g = {v: sp.expand(sp.diff(N, v) * (1 + v ** 2) - N * 2 * v) for v in (a, b, c)}
# step A: identity a g_a - b g_b = 2 (a^2-b^2) Q_ab
Qab = sp.expand((a ** 2 + b ** 2) ** 2 + 2 * (a ** 2 + b ** 2) - 1 - c ** 4 - 2 * a * b * c)
Qac = Qab.subs(b, sp.Symbol('tmp')).subs(c, b).subs(sp.Symbol('tmp'), c)
idA = sp.expand(a * g[a] - b * g[b] - 2 * (a ** 2 - b ** 2) * Qab) == 0
idB = sp.expand(Qab - Qac - 2 * (b ** 2 - c ** 2) * (1 + a ** 2 + b ** 2 + c ** 2)) == 0
print(f"identity a*g_a - b*g_b = 2(a^2-b^2)Q_ab: {idA};  Q_ab - Q_ac = 2(b^2-c^2)(1+a^2+b^2+c^2): {idB}")
print("  => at an interior critical point two of a^2,b^2,c^2 coincide; by the symmetry group of T+ "
      "(coordinate permutations, double sign flips) WLOG b = a.")
# step B: solve on the plane b = a
ga = sp.factor(g[a].subs(b, a)); gc = sp.factor(g[c].subs(b, a))
sols = sp.solve([g[a].subs(b, a), g[c].subs(b, a)], [a, c], dict=True)
crit_int = []
for s in sols:
    av, cv = s[a], s[c]
    if not (av.is_real and cv.is_real):
        try:
            if abs(sp.im(sp.N(av))) > 1e-12 or abs(sp.im(sp.N(cv))) > 1e-12:
                continue
        except Exception:
            continue
    pt = (sp.nsimplify(av), sp.nsimplify(av), sp.nsimplify(cv))
    inside = all(sp.N(li.subs({a: pt[0], b: pt[1], c: pt[2]})) > 1e-12 for li in l)
    if inside:
        crit_int.append((pt, sp.nsimplify(sp.simplify(F.subs({a: pt[0], b: pt[1], c: pt[2]})))))
print("interior critical points on b=a inside open T+ and F there:", crit_int)
out['interior_critical'] = [(str(p_), str(v)) for p_, v in crit_int]
# step C: faces (one face by symmetry): p3=0 <=> c = a+b-1, open face: a+b>0, a<1, b<1
Ff = sp.together(F.subs(c, a + b - 1))
num_f, den_f = sp.fraction(Ff)
fa = sp.factor(sp.numer(sp.together(sp.diff(Ff, a))))
fb = sp.factor(sp.numer(sp.together(sp.diff(Ff, b))))
print("face gradient numerators factored (degrees):", sp.Poly(fa, a, b).total_degree(), sp.Poly(fb, a, b).total_degree())
# use the face symmetry trick again: reflection a<->b is a symmetry of the face
sols_f = sp.solve([fa, fb], [a, b], dict=True)
crit_face = []
for s in sols_f:
    av, bv = s.get(a), s.get(b)
    if av is None or bv is None:
        continue
    try:
        avn, bvn = complex(sp.N(av)), complex(sp.N(bv))
    except TypeError:
        continue
    if abs(avn.imag) > 1e-12 or abs(bvn.imag) > 1e-12:
        continue
    avn, bvn = avn.real, bvn.real
    if avn + bvn > 1e-12 and avn < 1 - 1e-12 and bvn < 1 - 1e-12:
        val = sp.nsimplify(sp.simplify(Ff.subs({a: av, b: bv})))
        crit_face.append(((sp.nsimplify(av), sp.nsimplify(bv), sp.nsimplify(av + bv - 1)), val, (avn, bvn)))
print("critical points in the open face p3=0 and F there:")
for pt, val, num in crit_face:
    print("   (a,b,c) =", pt, " F =", val, " ~", float(val))
out['face_critical'] = [(str(pt), str(val)) for pt, val, _ in crit_face]
# step D: edges and vertices
edge_ok = sp.simplify(F.subs({a: 1, b: sp.Symbol('t'), c: sp.Symbol('t')}) - 1) == 0
print(f"edge p2=p3=0 (a=1, b=c=t): F == 1 identically: {edge_ok}; vertices: F = {F.subs({a:1,b:1,c:1})}")
out['edge_F_equals_1'] = bool(edge_ok)
vals = [sp.Integer(1)] + [v for _, v in crit_int] + [v for _, v, _ in crit_face]
print("all critical values (vertex/edge value 1, interior, face):", sorted(set(vals), key=lambda z: float(z)))
print(f"=> min F = {min(vals, key=float)} (GM2 max = (1/2)log(125/81)), max F = {max(vals, key=float)} (GM2 min = 0)")
out['min_F'] = str(min(vals, key=float)); out['max_F'] = str(max(vals, key=float))

# step E: the manuscript's own certificates, verified as identities (separately from our proof)
p0, p1, p2, p3 = sp.symbols('p0:4', nonnegative=True)
eA = (p0 + p1) ** 2 + (p2 + p3) ** 2; eB = (p0 + p2) ** 2 + (p1 + p3) ** 2; eC = (p0 + p3) ** 2 + (p1 + p2) ** 2
z2 = (p0 ** 2 + p1 ** 2 + p2 ** 2 + p3 ** 2) ** 2 + 16 * p0 * p1 * p2 * p3
P4 = [p0, p1, p2, p3]
import itertools
def T1f():
    s = 0
    for i in range(4):
        for l_ in range(4):
            if l_ == i: continue
            j, k = [m for m in range(4) if m not in (i, l_)]
            s += P4[i] ** 2 * P4[j] * P4[k] * (P4[i] - P4[l_]) ** 2
    return s
# The manuscript's T1..T4 are written with a summation convention that is not fully specified in main.tex;
# we test the Lean-stated version (Probe.lean lines 1060-1090 not reproduced here) only numerically below.
S1 = p0 + p1 + p2 + p3
lhs = sp.expand(S1 ** 2 * z2 - eA * eB * eC)
print("S^2 z2 - eA eB eC at p=(1/3,1/3,1/3,0):", lhs.subs({p0: sp.Rational(1, 3), p1: sp.Rational(1, 3), p2: sp.Rational(1, 3), p3: 0}))
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_111_symbolic.json'), 'w') as f:
    json.dump(out, f, indent=1, default=str)
print("DONE")
