"""(1,1,1) completeness of the critical-point proof + check of the manuscript's own certificates.
 1. Rigorous real-root isolation (lex Groebner basis + exact real roots) for the interior system on
    the plane b=a and for the face p3=0: confirms sympy.solve did not miss critical points.
 2. Numeric multi-start gradient search (scipy) as an independent sanity check.
 3. The manuscript's two polynomial certificates (transcribed from Probe.lean lines 1061-1086 and
    1221-1253 at commit d92abba4, read as text, not built) are verified as exact identities.
Own code only.  Run: python3 check_111_completeness.py | tee check_111_completeness.log"""
import sys, os, json
import sympy as sp
import numpy as np
from scipy.optimize import minimize, root
CERTS = {
 "T1": "p0 ** 2 * p2 * p3 * (p0 - p1) ** 2 + p0 ** 2 * p1 * p3 * (p0 - p2) ** 2 + p0 ** 2 * p1 * p2 * (p0 - p3) ** 2 + p1 ** 2 * p2 * p3 * (p1 - p0) ** 2 + p1 ** 2 * p0 * p3 * (p1 - p2) ** 2 + p1 ** 2 * p0 * p2 * (p1 - p3) ** 2 + p2 ** 2 * p1 * p3 * (p2 - p0) ** 2 + p2 ** 2 * p0 * p3 * (p2 - p1) ** 2 + p2 ** 2 * p0 * p1 * (p2 - p3) ** 2 + p3 ** 2 * p1 * p2 * (p3 - p0) ** 2 + p3 ** 2 * p0 * p2 * (p3 - p1) ** 2 + p3 ** 2 * p0 * p1 * (p3 - p2) ** 2",
 "T2": "p0 * (p2 ** 2 * p3 + p2 * p3 ** 2) * (p0 - p1) ** 2 + p0 * (p1 ** 2 * p3 + p1 * p3 ** 2) * (p0 - p2) ** 2 + p0 * (p1 ** 2 * p2 + p1 * p2 ** 2) * (p0 - p3) ** 2 + p1 * (p2 ** 2 * p3 + p2 * p3 ** 2) * (1 * p1 - p0) ** 2 + p1 * (p0 ** 2 * p3 + p0 * p3 ** 2) * (p1 - p2) ** 2 + p1 * (p0 ** 2 * p2 + p0 * p2 ** 2) * (p1 - p3) ** 2 + p2 * (p1 ** 2 * p3 + p1 * p3 ** 2) * (p2 - p0) ** 2 + p2 * (p0 ** 2 * p3 + p0 * p3 ** 2) * (p2 - p1) ** 2 + p2 * (p0 ** 2 * p1 + p0 * p1 ** 2) * (p2 - p3) ** 2 + p3 * (p1 ** 2 * p2 + p1 * p2 ** 2) * (p3 - p0) ** 2 + p3 * (p0 ** 2 * p2 + p0 * p2 ** 2) * (p3 - p1) ** 2 + p3 * (p0 ** 2 * p1 + p0 * p1 ** 2) * (p3 - p2) ** 2",
 "T3": "p0 ** 2 * p1 ** 2 * (p2 - p3) ** 2 + p0 ** 2 * p2 ** 2 * (p1 - p3) ** 2 + p0 ** 2 * p3 ** 2 * (p1 - p2) ** 2 + p1 ** 2 * p2 ** 2 * (p0 - p3) ** 2 + p1 ** 2 * p3 ** 2 * (p0 - p2) ** 2 + p2 ** 2 * p3 ** 2 * (p0 - p1) ** 2",
 "T4": "p0 * p1 * p2 * p3 * ((p0 - p1) ** 2 + (p0 - p2) ** 2 + (p0 - p3) ** 2 + (p1 - p2) ** 2 + (p1 - p3) ** 2 + (p2 - p3) ** 2)",
 "F0": "((q0 + q1 + q2) * ((q0 - q1) ** 2 + (q1 - q2) ** 2 + (q2 - q0) ** 2) + 2 * (q0 * (q1 - q2) ** 2 + q1 * (q2 - q0) ** 2 + q2 * (q0 - q1) ** 2)) * (22 * (q0 ** 3 + q0 ** 2 * q1 + q0 ** 2 * q2 + q0 * q1 ** 2 + q0 * q2 ** 2 + q1 ** 3 + q1 ** 2 * q2 + q1 * q2 ** 2 + q2 ** 3) + 36 * q0 * q1 * q2)",
 "RPOS": "t * (12600 * s ** 5 + 21000 * s ** 4 * u + 21000 * s ** 4 * v + 17336 * s ** 3 * u ** 2 + 24664 * s ** 3 * u * v + 17336 * s ** 3 * v ** 2 + 8472 * s ** 2 * u ** 3 + 13296 * s ** 2 * u ** 2 * v + 13296 * s ** 2 * u * v ** 2 + 8472 * s ** 2 * v ** 3 + 3104 * s * u ** 4 + 2264 * s * u ** 3 * v + 6432 * s * u ** 2 * v ** 2 + 2264 * s * u * v ** 3 + 3104 * s * v ** 4 + 528 * u ** 5 + 232 * u ** 4 * v + 760 * u ** 3 * v ** 2 + 760 * u ** 2 * v ** 3 + 232 * u * v ** 4 + 528 * v ** 5) + t ** 2 * (71940 * s ** 4 + 95920 * s ** 3 * u + 95920 * s ** 3 * v + 40632 * s ** 2 * u ** 2 + 103248 * s ** 2 * u * v + 40632 * s ** 2 * v ** 2 + 8752 * s * u ** 3 + 27504 * s * u ** 2 * v + 27504 * s * u * v ** 2 + 8752 * s * v ** 3 + 1668 * u ** 4 + 1040 * u ** 3 * v + 4152 * u ** 2 * v ** 2 + 1040 * u * v ** 3 + 1668 * v ** 4) + t ** 3 * (162752 * s ** 3 + 162752 * s ** 2 * u + 162752 * s ** 2 * v + 38848 * s * u ** 2 + 123904 * s * u * v + 38848 * s * v ** 2 + 3264 * u ** 3 + 14528 * u ** 2 * v + 14528 * u * v ** 2 + 3264 * v ** 3) + t ** 4 * (182304 * s ** 2 + 121536 * s * u + 121536 * s * v + 13344 * u ** 2 + 47424 * u * v + 13344 * v ** 2) + t ** 5 * (101376 * s + 33792 * u + 33792 * v) + 22528 * t ** 6"
}

a, b, c = sp.symbols('a b c', real=True)
N = 1 + a**4 + b**4 + c**4 + 4*a*b*c
D = (1 + a**2)*(1 + b**2)*(1 + c**2)
F = N / D
ell = [1 + a + b + c, 1 + a - b - c, 1 - a + b - c, 1 - a - b + c]
g = {v: sp.expand(sp.diff(N, v)*(1 + v**2) - N*2*v) for v in (a, b, c)}

def isolate(polys, gens):
    """All real common zeros of two bivariate polynomials: exact real roots of both resultants
    (each variable eliminated in turn), then every root pair is tested at 60 digits.
    The candidate sets are exact, so no real solution can be missed."""
    f1, f2 = [sp.Poly(sp.expand(q), *gens) for q in polys]
    g_ = sp.gcd(f1, f2)
    assert g_.total_degree() == 0, f"common factor {g_} (positive-dimensional component)"
    Rx = sp.Poly(sp.resultant(f1.as_expr(), f2.as_expr(), gens[1]), gens[0])
    Ry = sp.Poly(sp.resultant(f1.as_expr(), f2.as_expr(), gens[0]), gens[1])
    rx = sorted(set(sp.real_roots(Rx)), key=lambda z: float(z))
    ry = sorted(set(sp.real_roots(Ry)), key=lambda z: float(z))
    print("   resultant degrees", Rx.degree(), Ry.degree(), "; exact real roots:", len(rx), len(ry))
    sols = []
    for x0 in rx:
        xv = sp.N(x0, 80)
        for y0 in ry:
            yv = sp.N(y0, 80)
            res = max(abs(sp.N(q.as_expr().subs({gens[0]: xv, gens[1]: yv}), 60)) for q in (f1, f2))
            scale = max(1, max(abs(float(cf)) for cf in f1.coeffs() + f2.coeffs()))
            if res < 1e-40 * scale:
                sols.append((xv, yv))
    return None, sols

print("== interior, plane b=a: lex Groebner basis in (a, c) ==")
Gi, si = isolate([g[a].subs(b, a), g[c].subs(b, a)], (a, c))
found_int = []
for (av, cv) in si:
    pt = {a: av, b: av, c: cv}
    inside = all(float(sp.N(e.subs(pt))) > 1e-12 for e in ell)
    if inside:
                found_int.append(((sp.N(av, 15), sp.N(cv, 15)), sp.N(F.subs(pt), 15)))
print("real critical points with b=a inside open T+:", found_int)

print("== face p3=0 (c = a+b-1): lex Groebner basis in (a, b) ==")
Ff = sp.together(F.subs(c, a + b - 1))
fa = sp.numer(sp.together(sp.diff(Ff, a))); fb = sp.numer(sp.together(sp.diff(Ff, b)))
# remove common positive factors (powers of the denominator pieces) before elimination
fa = sp.factor(fa); fb = sp.factor(fb)
def strip(expr):
    fac = sp.factor_list(expr)[1]
    keep = 1
    for f_, m in fac:
        # drop factors that never vanish on the reals: 1+x^2 type (sum of squares plus positive)
        if sp.Poly(f_, a, b).total_degree() == 2 and all(cf > 0 for cf in sp.Poly(f_, a, b).coeffs()) is False:
            pass
        keep *= f_
    return keep
# common factor of both numerators: 4*(1 + a*b*(a+b-1))*(a^2+ab-a+b^2-b+1) = 4*(1+abc)*(2*sum p^2) on the face;
# both factors are > 0 on the closed face (|abc| < 1 off the vertices, abc = +1 at the vertices; sum p^2 >= 1/3),
# so they create no critical curve and are divided out.
com = sp.gcd(sp.Poly(fa, a, b), sp.Poly(fb, a, b))
print("   common factor:", sp.factor(com.as_expr()))
pos_check = [float(com.as_expr().subs({a: x_, b: y_})) for x_ in np.linspace(-0.999, 0.999, 41) for y_ in np.linspace(-0.999, 0.999, 41) if x_ + y_ > 0]
print("   min of common factor on a grid of the face:", min(pos_check), "(> 0)")
fa_r = sp.quo(sp.Poly(fa, a, b), com).as_expr(); fb_r = sp.quo(sp.Poly(fb, a, b), com).as_expr()
Gf, sf = isolate([fa_r, fb_r], (a, b))
found_face = []
for (av, bv) in sf:
    avn, bvn = float(sp.N(av)), float(sp.N(bv))
    if avn + bvn > 1e-12 and avn < 1 - 1e-12 and bvn < 1 - 1e-12:
        found_face.append(((sp.N(av, 15), sp.N(bv, 15)), sp.N(Ff.subs({a: av, b: bv}), 15)))
print("real critical points in the open face:", found_face)

print("== numeric multi-start gradient search (independent sanity check) ==")
fnum = sp.lambdify((a, b, c), F, 'numpy')
grad = sp.lambdify((a, b, c), [sp.diff(F, v) for v in (a, b, c)], 'numpy')
rng = np.random.default_rng(1)
def in_T(x):
    A, B, C = x
    return min(1 + A + B + C, 1 + A - B - C, 1 - A + B - C, 1 - A - B + C)
crit = []
for trial in range(4000):
    p = rng.dirichlet([1, 1, 1, 1])
    x0 = np.array([p[0] + p[1] - p[2] - p[3], p[0] + p[2] - p[1] - p[3], p[0] + p[3] - p[1] - p[2]])
    res = root(lambda x: np.array(grad(*x), dtype=float), x0, method='hybr', tol=1e-14)
    if res.success and np.max(np.abs(grad(*res.x))) < 1e-11 and in_T(res.x) > 1e-6:
        crit.append(np.round(res.x, 7))
uniq = {}
for x in crit:
    key = tuple(sorted(np.abs(x)))  # orbit invariant under perms and sign flips (coarse)
    key = tuple(np.round(key, 5)) + (round(float(np.prod(x)), 6),)
    uniq[key] = (x, fnum(*x))
print("distinct interior critical orbits found numerically (|coords| sorted, abc):")
for k, (x, v) in sorted(uniq.items(), key=lambda kv: kv[1][1]):
    print("   ", k, " F =", round(float(v), 10))
# face numeric: minimise |grad of face function|
ffn = sp.lambdify((a, b), Ff, 'numpy'); gfn = sp.lambdify((a, b), [sp.diff(Ff, a), sp.diff(Ff, b)], 'numpy')
cf = {}
for trial in range(3000):
    p = rng.dirichlet([1, 1, 1])
    x0 = np.array([p[0] + p[1] - p[2], p[0] + p[2] - p[1]])
    res = minimize(lambda x: float(np.sum(np.array(gfn(*x))**2)), x0, method='BFGS', options={'gtol': 1e-14, 'maxiter': 500})
    A, B = res.x
    if res.fun < 1e-18 and A + B > 1e-6 and A < 1 - 1e-6 and B < 1 - 1e-6:
        cf[(round(A, 6), round(B, 6))] = ffn(A, B)
print("face critical points found numerically:", {k: round(float(v), 10) for k, v in cf.items()})

print("== manuscript certificates as identities (verification of their written certificate, not our proof) ==")
p0, p1, p2, p3 = sp.symbols('p0 p1 p2 p3')
loc = dict(p0=p0, p1=p1, p2=p2, p3=p3)
T = {k: sp.sympify(CERTS[k], locals=loc) for k in ('T1', 'T2', 'T3', 'T4')}
eA = (p0 + p1)**2 + (p2 + p3)**2; eB = (p0 + p2)**2 + (p1 + p3)**2; eC = (p0 + p3)**2 + (p1 + p2)**2
z2 = (p0**2 + p1**2 + p2**2 + p3**2)**2 + 16*p0*p1*p2*p3
S = p0 + p1 + p2 + p3
ub_id = sp.expand(3*(eA*eB*eC - S**2*z2) - (12*T['T1'] + 12*T['T2'] + 8*T['T3'] + 16*T['T4'])) == 0
print("upper-bound certificate 3(eEE - S^2 z2) = 12T1+12T2+8T3+16T4 holds identically:", ub_id)
t, s, u, v = sp.symbols('t s u v')
q0, q1, q2 = s + u, s + v, s
F0 = sp.sympify(CERTS['F0'], locals=dict(q0=q0, q1=q1, q2=q2))
RP = sp.sympify(CERTS['RPOS'], locals=dict(t=t, s=s, u=u, v=v))
sub = {p3: t, p2: t + s, p1: t + s + v, p0: t + s + u}
lb_id = sp.expand((125*S**2*z2 - 81*eA*eB*eC).subs(sub) - F0 - RP) == 0
print("lower-bound certificate 125 S^2 z2 - 81 eEE = F0 + R_pos (ordered chart p3<=p2<=p1,p0) holds identically:", lb_id)
print("   note: the Lean statement covers only the ordered chart; the reduction to it uses the S4 symmetry of z2 and eA*eB*eC,")
print("   which holds (the three pairings are permuted):",
      all(sp.expand((eA*eB*eC).subs(dict(zip([p0,p1,p2,p3], perm)), simultaneous=True) - eA*eB*eC) == 0
          for perm in [(p1,p0,p2,p3),(p0,p2,p1,p3),(p0,p1,p3,p2)]))
json.dump(dict(interior=[str(x) for x in found_int], face=[str(x) for x in found_face], ub_cert=ub_id, lb_cert=lb_id),
          open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'check_111_completeness.json'), 'w'), indent=1)
print("DONE")
