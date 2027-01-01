"""C5. Frame hierarchy {1, 3/4, 2/3, 1/2} (claim Thm 3 first sentence, main.tex:63).

Sub-fragments checked with own code:
  (i)   two frames (16 states, 8 questions), each of the three pairs: explicit
        universal NC model with 0/1 responses at lam = 1 (ontic points 2*third frame);
  (ii)  frame-A states vs frame-B and frame-C questions: prep-NC threshold 3/4
        (upper bound by the cube support computation, attainment by an explicit
        model) and, beyond the manuscript, universal threshold 1/2 for the same
        fragment (trace bound + explicit 64-state model);
  (iii) the isolated hexagon of Hance Eq. (1): threshold 2/3 (polar computed in
        rational plane coordinates; 3-state universal model at 2/3);
  (iv)  full 24-cell: 1/2 (see c2).
Run: python3 c5_frame_hierarchy.py
"""
import itertools, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c24_common import *

log = Log()
log("C5 frame hierarchy")

def check_model(states, axes, points, weights, state_part, resp_part, lam):
    """mu_v(o) = weights[o] * state_part(o, v);  xi_n(o) = resp_part(o, n)  (+ outcome)."""
    mu = [[weights[o] * state_part(o, v) for o in range(len(points))] for v in states]
    xi = [[resp_part(o, n) for o in range(len(points))] for n in axes]
    pos = all(x >= 0 for r in mu for x in r) and all(0 <= x <= 1 for r in xi for x in r)
    norm = all(sum(r) == 1 for r in mu)
    rep = all(sum(m * x for m, x in zip(mu[a], xi[j])) == (1 + lam * dot(axes[j], states[a])) / 2
              for a in range(len(states)) for j in range(len(axes)))
    Om = [[F(1)] * len(states)] + [[states[a][i] for a in range(len(states))] for i in range(4)]
    ker = nullspace(Om)
    prep = all(all(sum(d[a] * mu[a][o] for a in range(len(states))) == 0 for o in range(len(points))) for d in ker)
    return pos, norm, rep, prep, mu, xi

# (i) two frames ------------------------------------------------------------
for f1, f2, f3 in (("A", "B", "C"), ("A", "C", "B"), ("B", "C", "A")):
    states = frame_vertices(f1) + frame_vertices(f2)
    axes = frame_axes(f1) + frame_axes(f2)
    pts = [scale(2, v) for v in frame_vertices(f3)]
    pos, norm, rep, prep, mu, xi = check_model(states, axes, pts, [F(1, 8)] * 8,
                                              lambda o, v: 1 + dot(pts[o], v), lambda o, n: (1 + dot(n, pts[o])) / 2, F(1))
    det = all(x in (0, 1) for r in xi for x in r)
    log.check(f"two frames {f1}+{f2}: universal NC model at lam=1 on 2*{f3} (8 states) with 0/1 responses",
              pos and norm and rep and prep and det, str((pos, norm, rep, prep, det)))

# (ii) frame A states vs frame B and C questions ----------------------------
statesA = frame_vertices("A"); axesBC = frame_axes("B") + frame_axes("C")
cube = [tuple(map(F, y)) for y in itertools.product((1, -1), repeat=4)]
log.check("polar of conv(A) is the cube [-1,1]^4: its 16 vertices", polar_vertices(statesA) == sorted(cube))
supp = {sum(abs(dot(n, y)) for n in axesBC) for y in cube}
log.check("max over the cube of sum_{j in B,C} |n_j . y| = 6 (so 8 <= 6/lam, lam <= 3/4)", supp == {F(6)})
# explicit model at lam = 3/4 (majority-vote responses), Omega = {+-1}^4
def sgn(x):
    return (x > 0) - (x < 0)
for lam in (F(3, 4), F(1, 2), F(1, 5)):
    pts = cube
    pos, norm, rep, prep, mu, xi = check_model(statesA, axesBC, pts, [F(1, 16)] * 16,
        lambda o, v: 1 + dot(pts[o], v), lambda o, n: (1 + F(4, 3) * lam * sgn(dot(n, pts[o]))) / 2, lam)
    log.check(f"A-states vs B,C-questions: explicit prep-NC model at lam = {lam} (16 states, majority vote)", pos and norm and rep and prep, str((pos, norm, rep, prep)))
pts = cube
pos, norm, rep, prep, mu, xi = check_model(statesA, axesBC, pts, [F(1, 16)] * 16,
    lambda o, v: 1 + dot(pts[o], v), lambda o, n: (1 + F(4, 3) * F(76, 100) * sgn(dot(n, pts[o]))) / 2, F(76, 100))
log.expect_fail("the same construction at lam = 19/25 > 3/4 is a valid model", pos and norm and rep and prep)
# universal threshold of this fragment: polar of conv(B u C) = 2 * cross-polytope
PBC = polar_vertices(frame_vertices("B") + frame_vertices("C"))
log.check("polar of conv(B u C) has vertices +-2 e_i", sorted(PBC) == sorted([scale(s * 2, e) for e in AX12[:4] for s in (1, -1)]))
log.check("max z.b over cube x (2*cross-polytope) is 2, so 4 = tr I <= 2/lam: universal lam <= 1/2",
          max(dot(y, b) for y in cube for b in PBC) == 2)
lam = F(1, 2)
pairs = [(y, i) for y in cube for i in range(4)]
pos = True; rep = True; norm = True
mu = [[F(1, 64) * (1 + dot(y, v)) for (y, i) in pairs] for v in statesA]        # z = y/lam = 2y -> 1 + lam*z.v = 1 + y.v
xi = [[(1 + dot(n, scale(2 * y[i], AX12[i]))) / 2 for (y, i) in pairs] for n in axesBC]  # b = 2 y_i e_i
pos = all(x >= 0 for r in mu for x in r) and all(0 <= x <= 1 for r in xi for x in r)
norm = all(sum(r) == 1 for r in mu)
rep = all(sum(m * x for m, x in zip(mu[a], xi[j])) == (1 + lam * dot(axesBC[j], statesA[a])) / 2 for a in range(8) for j in range(8))
log.check("A-states vs B,C-questions: explicit UNIVERSAL model at lam = 1/2 (64 states, linear responses)", pos and norm and rep)

# (iii) the hexagon of Hance Eq. (1) -----------------------------------------
hexs = [vec(1, 0, 0, 0), (h, h, h, h), (-h, h, h, h), vec(-1, 0, 0, 0), (-h, -h, -h, -h), (h, -h, -h, -h)]
hax = [AX12[0], AX12[4], AX12[11]]
log.check("hexagon states are states of the 24-cell, one antipodal pair per frame", all(v in V24 for v in hexs))
log.check("hexagon questions are axes 0 (A), 4 (B), 11 (C) and lie in the plane", rank([list(v) for v in hexs] + [list(n) for n in hax]) == 2)
# plane coordinates z = alpha e0 + beta (0,1,1,1); polar = {|z.v| <= 1 for hexagon states}
u = vec(0, 1, 1, 1)
def zvec(al, be):
    return add(scale(al, AX12[0]), scale(be, u))
cons = []
for v in hexs:
    cons.append((dot(AX12[0], v), dot(u, v)))
hverts = set()
for (a1, b1), (a2, b2) in itertools.combinations(cons, 2):
    sol = solve_square([[a1, b1], [a2, b2]], [1, 1])
    if sol is None:
        continue
    if all(a * sol[0] + b * sol[1] <= 1 for a, b in cons):
        hverts.add(tuple(sol))
    sol = solve_square([[a1, b1], [a2, b2]], [1, -1])
    if sol is not None and all(a * sol[0] + b * sol[1] <= 1 for a, b in cons):
        hverts.add(tuple(sol))
hverts = sorted(hverts)
log.check("in-plane polar of the hexagon has 6 vertices (+-1, +-1/3), (0, +-2/3)", sorted(hverts) == sorted([(F(s), F(t, 3)) for s in (1, -1) for t in (1, -1)] + [(F(0), F(2 * t, 3)) for t in (1, -1)]), str(hverts))
hsupp = {sum(abs(dot(n, zvec(*w))) for n in hax) for w in hverts}
log.check("max over the in-plane polar of sum_j |n_j . z| = 2, so 3 <= 2/lam: hexagon lam <= 2/3", hsupp == {F(2)})
tri = [(F(1), F(1, 3)), (F(-1), F(1, 3)), (F(0), F(-2, 3))]
lam = F(2, 3)
W3 = [zvec(*w) for w in tri]
mu = [[F(1, 3) * (1 + dot(w, v)) for w in W3] for v in hexs]                  # z = (3/2) w, 1 + lam z.v = 1 + w.v
xi = [[(1 + dot(n, w)) / 2 for w in W3] for n in hax]
ok = all(x >= 0 for r in mu for x in r) and all(0 <= x <= 1 for r in xi for x in r) and all(sum(r) == 1 for r in mu) \
     and all(sum(m * x for m, x in zip(mu[a], xi[j])) == (1 + lam * dot(hax[j], hexs[a])) / 2 for a in range(6) for j in range(3))
Omh = [[F(1)] * 6] + [[hexs[a][i] for a in range(6)] for i in range(4)]
prep = all(all(sum(d[a] * mu[a][o] for a in range(6)) == 0 for o in range(3)) for d in nullspace(Omh))
log.check("hexagon: 3-state universal NC model at lam = 2/3 (alternate in-plane polar vertices)", ok and prep)
log.check("hexagon quantum value s(lam) = (1+lam)/2 meets Hance's bound 5/6 exactly at 2/3", (1 + F(2, 3)) / 2 == F(5, 6))

log("  hierarchy: two frames -> 1 (even outcome-deterministic); A vs B,C questions -> 3/4 (prep only; universal 1/2);")
log("             hexagon -> 2/3; full 24-cell -> 1/2 (c2).")
ok = log.summary()
sys.exit(0 if ok else 1)
