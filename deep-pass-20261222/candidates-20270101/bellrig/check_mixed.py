#!/usr/bin/env python3
"""check_mixed.py -- search small MIXED states for exact quadratic Bell constraints that are not of
stabilizer / subsystem-purity type (the case the manuscript leaves open, main.tex line 22).

Law ID (Aguilar et al. Definition "Bell distribution", Haug Eq. B2 for pure states):
    b_rho(v) = Tr[ |Phi_v><Phi_v| rho (x) rho ] = (1/d) Tr[P_v rho P_v rho^T].
For rho = sum_k p_k |phi_k><phi_k| (p_k > 0) every term is >= 0, so
    v in supp  <=>  phi_k^T P_v phi_l != 0 for some k, l,
i.e. the support (hence the whole quadratic kernel) depends only on the range R = span{phi_k}.
The search therefore runs over ranges R.  The literal conjugated law (rho (x) conj rho) is a side check.

Predictions from the rigidity argument (stabilizer removal + a stabilizer-free pure vector in R):
  n=2, rank 3 or 4 : K = 0.
  n=2, rank 2, k=1 : K = stabilizer ideal (dimension 4).
  n=2, rank 2, k=0 : dim K <= 1, and a nonzero f in K is s_W with a pure marginal on W.
  general          : K = span(stabilizer ideal, exact partial swaps); if k = 0 every T_f is idempotent;
                     the identity projection is present only for pure states.
Run: python3 check_mixed.py   (writes check_mixed.log and check_mixed.json)
"""
import json
import os
import random
import sys
import time
from itertools import combinations

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from bellcore import *  # noqa: E402,F401,F403
import check_pure as cp  # noqa: E402  (families and Ctx only; its main() is not run)

LOG = []


def log(*a):
    s = " ".join(str(x) for x in a)
    print(s, flush=True)
    LOG.append(s)


def det3(m):
    a, b, c = m
    return csub(cadd(cadd(cmul(a[0], csub(cmul(b[1], c[2]), cmul(b[2], c[1]))),
                          cmul(a[1], csub(cmul(b[2], c[0]), cmul(b[0], c[2])))),
                     cmul(a[2], csub(cmul(b[0], c[1]), cmul(b[1], c[0])))), ZERO)


def rank_small(vecs):
    """Exact rank of <= 3 vectors in C^d via minors (d <= 8)."""
    d = len(vecs[0])
    r = len(vecs)
    if r == 1:
        return 1 if any(e != ZERO for e in vecs[0]) else 0
    if r == 2:
        for i, j in combinations(range(d), 2):
            if csub(cmul(vecs[0][i], vecs[1][j]), cmul(vecs[0][j], vecs[1][i])) != ZERO:
                return 2
        return 1 if any(e != ZERO for v in vecs for e in v) else 0
    if r == 3:
        for rows in combinations(range(d), 3):
            m = [[vecs[c][rr] for rr in rows] for c in range(3)]
            if det3(m) != ZERO:
                return 3
        return rank_small(vecs[:2]) if rank_small(vecs[:2]) == 2 else (2 if rank_small([vecs[0], vecs[2]]) == 2 or rank_small([vecs[1], vecs[2]]) == 2 else 1)
    raise ValueError


def mixed_char_identity(basis, n, law):
    """sum_v sum_{k,l} |phi_l^T P_v phi_k|^2 (-1)^[u,v] = d * s(u) * (sum_k phi_k^dag P_u phi_k)^2."""
    d = 1 << n
    N = 1 << (2 * n)
    f = bilinear if law == "ID" else sesq
    w = [ZERO] * N
    for v in range(N):
        s = ZERO
        for a in basis:
            for b in basis:
                x = f(b, pauli_apply(v, a, n))
                s = cadd(s, cmul(x, cconj(x)))
        w[v] = s
    for u in range(N):
        lhs = ZERO
        for v in range(N):
            lhs = csub(lhs, w[v]) if symp(u, v, n) else cadd(lhs, w[v])
        tr = ZERO
        for a in basis:
            tr = cadd(tr, sesq(a, pauli_apply(u, a, n)))
        rhs = cscale(cmul(tr, tr), d)
        if law == "ID" and kappa(u, n):
            rhs = cneg(rhs)
        if lhs != rhs:
            return False
    return True


def marginal_pure(basis, W, n):
    """2^{-m} sum_{w in W} Tr(P_w rho)^2 == (Tr rho)^2 for rho = sum_k |phi_k><phi_k| (weights irrelevant
    for the yes/no answer once the range is fixed: checked with uniform weights)."""
    m2 = len(W).bit_length() - 1
    root = 1 << (m2 // 2)
    s = ZERO
    for w in W:
        t = ZERO
        for a in basis:
            t = cadd(t, sesq(a, pauli_apply(w, a, n)))
        s = cadd(s, cmul(t, t))
    tr = ZERO
    for a in basis:
        tr = cadd(tr, norm2(a))
    return s == cscale(cmul(tr, tr), root)


def analyze_range(basis, n, law, enum_limit=12):
    C = cp.ctx(n)
    supp = support_mask_range(basis, n, law)
    stabs = stabilizer_labels_range(basis, n)
    k = F2Span(stabs).rank
    K = kernel_on_support(supp, C.monos)
    dimK = len(K)
    res = {"law": law, "rank": len(basis), "k": k, "dimK": dimK, "supp_size": popcount(supp)}
    aff_exact = {(u, c) for (u, c, t) in C.affs if t & supp == 0}
    aff_expect = {(0, 0)} | {(u, (kappa(u, n) if law == "ID" else 0)) for u in stabs}
    res["affine_ok"] = aff_exact == aff_expect
    e = {u: tt_from_func(lambda v, u=u: symp(u, v, n) ^ (kappa(u, n) if law == "ID" else 0), n) for u in stabs}
    E_lin = [e[u] for u in stabs]
    E_ideal = [e[u] & m for u in stabs for m in C.aff]
    if law == "ID":
        P = [C.sW[W] for W in C.subs if C.sW[W] & supp == 0]
    else:
        P = [t for W in C.subs for t in C.tw[W] if t & supp == 0]
    res["gen_ideal"] = F2Span(E_ideal + P).rank == dimK
    res["gen_lin"] = F2Span(E_lin + P).rank == dimK
    if k == 0 and dimK <= enum_limit:
        els = span_elements(K)
        idem = all(is_idem(T_of(f, n)) for f in els)
        res["core_idem"] = idem
        if law == "ID" and idem:
            interp = True
            for f in els:
                if f == 0:
                    continue
                W = frozenset(image_set(T_of(f, n), n))
                if W not in C.sW or f != C.sW[W] or not marginal_pure(basis, W, n):
                    interp = False
            res["interp"] = interp
        Ts = {tuple(T_of(f, n)) for f in els}
        res["has_identity"] = tuple(C.I) in Ts
        Tl = [list(t) for t in Ts]
        res["boolean_closed"] = all(tuple(matmul(A, B)) in Ts for A in Tl for B in Tl)
    return res


def pool_2q(rng):
    P = []
    e = [[ONE if i == j else ZERO for i in range(4)] for j in range(4)]
    P += e
    P += [vec(1, 0, 0, 1), vec(1, 0, 0, -1), vec(0, 1, 1, 0), vec(0, 1, -1, 0), vec(1, 0, 0, (0, 1))]
    S1, N1 = cp.STAB1, cp.NONSTAB1
    for a in (S1[0], S1[2], S1[4], N1[0], N1[2], N1[3]):
        for b in (S1[0], S1[3], N1[1], N1[4]):
            P.append(kron(a, b))
    for _ in range(8):
        a, b = rng.choice(N1), rng.choice(N1)
        P.append(apply_word(kron(a, b), 2, random_word(rng, 2, rng.randint(8, 16))))
    for _ in range(8):
        P.append(cp.rand_gauss_vec(rng, 4))
    P.append(vec(1, 2, 2, (0, 3)))
    return P


def structured_ranges_2q(rng):
    out = []
    S1, N1 = cp.STAB1, cp.NONSTAB1
    e0, e1 = [ONE, ZERO], [ZERO, ONE]
    # pure marginal on one qubit, full range on the other, then hidden by a Clifford
    for t in range(60):
        a = rng.choice(N1)
        basis = [kron(a, e0), kron(a, e1)] if t % 2 == 0 else [kron(e0, a), kron(e1, a)]
        w = random_word(rng, 2, rng.randint(0, 16))
        out.append(("pure_marginal_hidden", [apply_word(b, 2, w) for b in basis]))
    # stabilizer code spaces (2-dim eigenspaces of a Pauli), hidden
    for t in range(40):
        basis = [kron(e0, e0), kron(e0, e1)]
        w = random_word(rng, 2, rng.randint(0, 16))
        out.append(("stabilizer_eigenspace_hidden", [apply_word(b, 2, w) for b in basis]))
    return out


def main():
    t0 = time.time()
    rng = random.Random(777)
    log("check_mixed.py  exact search over mixed-state ranges (seed 777)")
    summary = {}
    viol = []
    for law in ("ID", "CJ"):
        n = 2
        pool = pool_2q(random.Random(99))
        ranges = []
        for a, b in combinations(range(len(pool)), 2):
            ranges.append(("pair", [pool[a], pool[b]]))
        for a, b, c in combinations(range(len(pool)), 3):
            if (a * 7 + b * 3 + c) % 3 == 0:          # deterministic third of all triples
                ranges.append(("triple", [pool[a], pool[b], pool[c]]))
        ranges += structured_ranges_2q(random.Random(555))
        stats = {}
        nchar = 0
        for kind, basis in ranges:
            r = rank_small(basis)
            if r < len(basis) or r < 2:
                continue
            res = analyze_range(basis, n, law)
            key = (kind, res["rank"], res["k"], res["dimK"])
            stats[key] = stats.get(key, 0) + 1
            checks = ["affine_ok", "gen_ideal", "gen_lin", "core_idem", "interp", "boolean_closed"]
            for c in checks:
                if c in res and not res[c]:
                    viol.append({"law": law, "kind": kind, "test": c, "basis": [vstr(b) for b in basis]})
            if law == "ID":
                pred_ok = True
                if res["rank"] >= 3 and (res["dimK"] != 0 or res["k"] != 0):
                    pred_ok = False
                if res["rank"] == 2 and res["k"] == 1 and res["dimK"] != 4:
                    pred_ok = False
                if res["rank"] == 2 and res["k"] == 0 and res["dimK"] > 1:
                    pred_ok = False
                if res.get("has_identity"):
                    pred_ok = False
                if not pred_ok:
                    viol.append({"law": law, "kind": kind, "test": "prediction", "res": res,
                                 "basis": [vstr(b) for b in basis]})
            if nchar < 40:
                if not mixed_char_identity(basis, n, law):
                    viol.append({"law": law, "kind": kind, "test": "char_identity", "basis": [vstr(b) for b in basis]})
                nchar += 1
        summary[f"n2_{law}"] = {str(k): v for k, v in sorted(stats.items())}
        log(f"  n=2 law={law}: ranges analysed = {sum(stats.values())}  ({time.time() - t0:.1f}s)")
        for key, v in sorted(stats.items()):
            log(f"      kind={key[0]:30s} rank={key[1]} k={key[2]} dimK={key[3]} : {v}")
    # n = 3 samples (ID only): pure blocks times a mixed block, hidden by Cliffords
    n = 3
    N1 = cp.NONSTAB1
    e0, e1 = [ONE, ZERO], [ZERO, ONE]
    n3 = {}
    rngb = random.Random(2024)
    g2 = []
    while len(g2) < 12:
        v = cp.rand_gauss_vec(rngb, 4)
        r2 = cp.analyze(v, 2, "ID", do_char=False)
        if r2["k"] == 0 and r2["dimK"] == 1:
            g2.append(v)
    cases = []
    for t in range(12):
        a, b = rngb.choice(N1), rngb.choice(N1)
        cases.append(("alpha x beta x C2 (2 pure blocks)", [kron(kron(a, b), e0), kron(kron(a, b), e1)], 2))
        cases.append(("alpha x span(g,g') (1 pure block)", [kron(a, g2[t]), kron(a, g2[(t + 1) % 12])], None))
        cases.append(("0 x alpha x C2 (k=1, 1 pure block)", [kron(kron(e0, a), e0), kron(kron(e0, a), e1)], 1))
        cases.append(("generic pair of 3-qubit vectors", [cp.rand_gauss_vec(rngb, 8), cp.rand_gauss_vec(rngb, 8)], 0))
    for label, basis, pure_blocks in cases:
        w = random_word(rngb, 3, rngb.randint(0, 20))
        basis = [apply_word(b, 3, w) for b in basis]
        res = analyze_range(basis, n, "ID")
        key = (label, res["k"], res["dimK"], res.get("core_idem"), res.get("interp"), res.get("has_identity"))
        n3[key] = n3.get(key, 0) + 1
        for c in ("affine_ok", "gen_ideal", "gen_lin", "core_idem", "interp"):
            if c in res and not res[c]:
                viol.append({"law": "ID", "kind": "n3:" + label, "test": c})
    log(f"  n=3 law=ID mixed samples ({time.time() - t0:.1f}s):")
    for key, v in sorted(n3.items(), key=str):
        log(f"      {key[0]:40s} k={key[1]} dimK={key[2]} core_idem={key[3]} interp={key[4]} identity={key[5]} : {v}")
    summary["n3_ID"] = {str(k): v for k, v in n3.items()}
    log(f"VIOLATIONS (tests or predictions): {len(viol)}")
    for v in viol[:30]:
        log("   ", v)
    log(f"total time {time.time() - t0:.1f}s")
    with open(os.path.join(HERE, "check_mixed.json"), "w") as fh:
        json.dump({"summary": summary, "violations": viol}, fh, indent=1, default=str)
    with open(os.path.join(HERE, "check_mixed.log"), "w") as fh:
        fh.write("\n".join(LOG) + "\n")


if __name__ == "__main__":
    main()
