"""C4. Outcome determinism + measurement noncontextuality (claim Thm 2(b), main.tex:57).

Checks (own code):
  * direct argument: no response vector beta with n_j.beta = +-1 for all 12 axes;
  * all equal-weight two-effect equivalences, and the count of {0,1} assignments
    respecting them (must be 0);
  * the six equations of the earlier draft (POST.md, pinned in DOSSIER) and the
    manuscript's contradiction 2(x_8 + x_3 - x_11) = 1 (1-based axis labels);
  * which of the six are actually needed, and the draft's irreducibility claim;
  * the minimum number of two-effect equivalences that already obstruct
    determinism (MILP search, then exact exhaustive certification of the bound).
Run: python3 c4_outcome_determinism.py
"""
import itertools, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c24_common import *

log = Log()
log("C4 outcome determinism")

# --- direct argument ------------------------------------------------------
sols = 0
for s in itertools.product((1, -1), repeat=12):
    beta = tuple(F(s[i]) for i in range(4))  # forced by frame A rows
    if all(dot(AX12[j], beta) == s[j] for j in range(12)):
        sols += 1
log.check("no beta with n_j . beta = +-1 on all 12 axes (frame A forces beta in {+-1}^4, then the axis +-beta/2 gives |n.beta| = 2)", sols == 0)
log.check("for every beta in {+-1}^4 some B/C axis has |n.beta| = 2", all(any(abs(dot(n, tuple(map(F, b)))) == 2 for n in AX12[4:]) for b in itertools.product((1, -1), repeat=4)))

# --- assignments and two-effect relations ---------------------------------
NA = 1 << 12
def xi_of(a, code):
    j = a % 12
    x = (code >> j) & 1
    return x if a < 12 else 1 - x
by_sum = {}
for a, b in itertools.combinations(range(24), 2):
    by_sum.setdefault(add(V24[a], V24[b]), []).append((a, b))
rels = []
for s, prs in by_sum.items():
    for p1, p2 in itertools.combinations(prs, 2):
        rels.append((p1, p2))
def satmask(rel):
    (a, b), (c, d) = rel
    m = 0
    for code in range(NA):
        if xi_of(a, code) + xi_of(b, code) == xi_of(c, code) + xi_of(d, code):
            m |= 1 << code
    return m
t0 = time.time()
masks = [satmask(r) for r in rels]
FULL = (1 << NA) - 1
nontriv = [i for i, m in enumerate(masks) if m != FULL]
log(f"  two-effect equal-weight relations: {len(rels)} ({len(nontriv)} non-trivial under OD)  ({time.time()-t0:.1f}s)")
allm = FULL
for m in masks:
    allm &= m
log.check("no {0,1} assignment respects all two-effect relations", allm == 0)

# --- the draft's six equations (1-based x_k = axis k-1) -------------------
def sidx(sign, axis):  # signed effect index into V24
    return axis if sign > 0 else axis + 12
def R(p, q):
    (s1, a1), (s2, a2) = p
    (s3, a3), (s4, a4) = q
    rel = ((sidx(s1, a1), sidx(s2, a2)), (sidx(s3, a3), sidx(s4, a4)))
    (a, b), (c, d) = rel
    assert add(V24[a], V24[b]) == add(V24[c], V24[d]), rel
    return rel
# eq1: (1-x1)+(1-x4) = (1-x8)+(1-x5) = (1-x11)+(1-x10)
R1a = R(((-1, 0), (-1, 3)), ((-1, 7), (-1, 4)))
R1b = R(((-1, 7), (-1, 4)), ((-1, 10), (-1, 9)))
# eq2: (1-x2)+(1-x4) = x7+(1-x5) = x12+(1-x10)
R2a = R(((-1, 1), (-1, 3)), ((+1, 6), (-1, 4)))
R2b = R(((+1, 6), (-1, 4)), ((+1, 11), (-1, 9)))
# eq3: (1-x3)+x4 = x8+(1-x7) ; (1-x3)+(1-x4) = x12+(1-x11)
R3a = R(((-1, 2), (+1, 3)), ((+1, 7), (-1, 6)))
R3b = R(((-1, 2), (-1, 3)), ((+1, 11), (-1, 10)))
six = [R1a, R1b, R2a, R2b, R3a, R3b]
log.check("all six draft equations are genuine two-effect equivalences (sums agree)", True)
def count(relset):
    m = FULL
    for r in relset:
        m &= satmask(r)
    return bin(m).count("1")
log.check("the six equations admit 0 deterministic assignments (main.tex:57 claim)", count(six) == 0)
four = [R1b, R2b, R3a, R3b]
log.check("only FOUR of them are needed: {R1b,R2b,R3a,R3b} already admit 0 assignments", count(four) == 0)
removal = [count(six[:i] + six[i + 1:]) for i in range(6)]
log(f"  assignments left after removing each of the six (R1a,R1b,R2a,R2b,R3a,R3b): {removal}")
log.expect_fail("draft claim 'strictly irreducible: removing any one restores 40 assignments' ([40]*6)", removal == [40] * 6, str(removal))
# integer certificate: R1b - R2b + R3a + R3b gives 2(x7 + x2 - x10) = 1 (0-based), i.e. 2(x_8 + x_3 - x_11) = 1 (1-based)
def linform(rel):
    # returns (coeff vector over x_0..x_11, constant) for  lhs - rhs = 0
    (a, b), (c, d) = rel
    co = [0] * 12; const = 0
    for idx, sg in ((a, 1), (b, 1), (c, -1), (d, -1)):
        j = idx % 12
        if idx < 12:
            co[j] += sg
        else:
            const += sg; co[j] -= sg
    return co, const
comb = [0] * 12; cst = 0
for rel, c in ((R1b, 1), (R2b, -1), (R3a, 1), (R3b, 1)):
    co, k = linform(rel)
    comb = [x + c * y for x, y in zip(comb, co)]; cst += c * k
log.check("integer combination R1b - R2b + R3a + R3b reads 2(x_7 + x_2 - x_10) + 1 = 0 up to sign (0-based)",
          (comb, cst) in (([0, 0, -2, 0, 0, 0, 0, -2, 0, 0, 2, 0], 1), ([0, 0, 2, 0, 0, 0, 0, 2, 0, 0, -2, 0], -1)), f"{comb} const {cst}")

# --- minimum number of relations needed -----------------------------------
try:
    import numpy as np
    from scipy.optimize import milp, LinearConstraint, Bounds
    Vm = np.zeros((NA, len(nontriv)))
    for col, i in enumerate(nontriv):
        m = masks[i]
        for code in range(NA):
            if not (m >> code) & 1:
                Vm[code, col] = 1
    res = milp(c=np.ones(len(nontriv)), constraints=LinearConstraint(Vm, lb=np.ones(NA), ub=np.inf),
               integrality=np.ones(len(nontriv)), bounds=Bounds(0, 1))
    kmin = int(round(res.fun))
    chosen = [nontriv[c] for c in range(len(nontriv)) if res.x[c] > 0.5]
    log(f"  MILP minimum set of obstructing relations: {kmin}")
    def lab(a):
        return ("+" if a < 12 else "-") + f"n{a % 12}"
    for i in chosen:
        (a, b), (c, d) = rels[i]
        log(f"    E[{lab(a)}] + E[{lab(b)}] = E[{lab(c)}] + E[{lab(d)}]   (common sum {[str(x) for x in add(V24[a], V24[b])]})")
    m = FULL
    for i in chosen:
        m &= masks[i]
    log.check(f"the MILP's {kmin} relations admit 0 assignments (exact bitset check)", m == 0 and len(chosen) == kmin)
    # exact certification that no (kmin-1)-subset obstructs
    t0 = time.time()
    nt_masks = [masks[i] for i in nontriv]
    bad = 0
    if kmin - 1 <= 3:
        for sub in itertools.combinations(range(len(nt_masks)), kmin - 1):
            mm = FULL
            for i in sub:
                mm &= nt_masks[i]
            if mm == 0:
                bad += 1
                break
        log.check(f"exhaustive: no set of {kmin-1} relations obstructs determinism ({time.time()-t0:.1f}s)", bad == 0)
    else:
        log("  (kmin-1 > 3: exhaustive certification skipped)")
except Exception as e:
    log.check("MILP search ran", False, repr(e)); kmin = None

ok = log.summary()
json.dump({"n_relations": len(rels), "n_nontrivial": len(nontriv), "six_removal_counts": removal, "min_obstructing_relations": kmin},
          open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "c4_outcome_determinism.json"), "w"), indent=1)
sys.exit(0 if ok else 1)
