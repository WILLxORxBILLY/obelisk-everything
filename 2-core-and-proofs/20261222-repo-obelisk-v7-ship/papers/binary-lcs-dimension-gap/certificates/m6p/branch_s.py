"""Counterexample search on whole seven-equation systems S in the branch
(shortest odd dependency T of length 6, one extra equation Q with a private
variable).

For each generated S:
  (1) the exact minimum Pauli dimension of S is computed by the
      alternating-form method, independently of the graph reduction:
      label space = F2^vars / row space; unknown = alternating form B on it;
      B(x,y)=0 for every pair of variables sharing an equation; the sorting
      parity of the concatenated words of T equals the sign of T (T is the
      only dependency, because Q has a private variable); minimum over all
      admissible B of 2^(rank B / 2)  (infinity if none);
  (2) the merged graph g and the set F of full classes are read off from S
      and the reduced problem G(g,F) is decided as in classify6.py
      (planar -> none; usable square -> 4; exchange matrix -> 2^(minrank/2);
      none -> excluded);
  (3) the two values must agree; when finite, an explicit Pauli solution of
      S is built from the reduced solution by the recipe of the proof
      (class operator on a representative outside Q when possible, heavy and
      other variables identity, one private variable absorbs Q, sign
      correction) and all seven equations are checked with numpy matrices.
Run:  python3 -B branch_s.py [nrandom] [seed] > branch_s.out
"""
import sys
import random
from collections import Counter
from itertools import combinations
import numpy as np
from common import *


def rref(rows, n):
    """reduced row echelon form; returns dict pivot->row"""
    piv = {}
    for r in rows:
        for p, pr in piv.items():
            if r >> p & 1:
                r ^= pr
        if r:
            p = r.bit_length() - 1
            for q in list(piv):
                if piv[q] >> p & 1:
                    piv[q] ^= r
            piv[p] = r
    return piv


def labels(rows, n):
    piv = rref(rows, n)
    nonpiv = [j for j in range(n) if j not in piv]
    pos = {j: k for k, j in enumerate(nonpiv)}
    lab = []
    for j in range(n):
        if j in piv:
            r = piv[j] & ~(1 << j)
            lab.append(sum(1 << pos[k] for k in nonpiv if r >> k & 1))
        else:
            lab.append(1 << pos[j])
    return lab, len(nonpiv)


def pauli_min_S(S, n, cap=18):
    rows = [m for m, b in S]
    lab, d = labels(rows, n)
    pairs = list(combinations(range(d), 2))
    pidx = {p: k for k, p in enumerate(pairs)}

    def formrow(u, w):
        r = 0
        for (k, l), t in pidx.items():
            if ((u >> k & 1) and (w >> l & 1)) ^ ((u >> l & 1) and (w >> k & 1)):
                r ^= 1 << t
        return r
    A = Affine(len(pairs))
    for m, b in S:
        vs = [j for j in range(n) if m >> j & 1]
        for i, j in combinations(vs, 2):
            A.add(formrow(lab[i], lab[j]), 0)
    # sorting parity of the concatenation of T (rows 0..5)
    word = []
    for m, b in S[:6]:
        word += [j for j in range(n) if m >> j & 1]
    par = 0
    for p in range(len(word)):
        for p2 in range(p + 1, len(word)):
            if word[p] > word[p2]:
                par ^= formrow(lab[word[p]], lab[word[p2]])
    sT = 0
    for m, b in S[:6]:
        sT ^= b
    A.add(par, sT)
    if not A.ok:
        return None, d, 0
    free = A.free()
    if len(free) > cap:
        return 'skip', d, len(free)
    best = None
    for t in range(1 << len(free)):
        x = A.solution(t)
        Brows = []
        for k in range(d):
            r = 0
            for l in range(d):
                if k != l and x >> pidx[(min(k, l), max(k, l))] & 1:
                    r |= 1 << l
            Brows.append(r)
        rk = rank_rows(Brows)
        if best is None or rk < best:
            best = rk
    return 1 << (best // 2), d, len(free)


def reduce_S(S, n):
    """merged graph and full classes; classes: edge -> list of variables"""
    T = S[:6]
    Q = S[6][0]
    classes = {}
    heavy = []
    for j in range(n):
        sup = tuple(r for r in range(6) if T[r][0] >> j & 1)
        if len(sup) == 2:
            classes.setdefault(eid(*sup), []).append(j)
        elif len(sup) >= 4:
            heavy.append(j)
        else:
            assert len(sup) == 0, sup
    g = sum(1 << e for e in classes)
    F = sum(1 << e for e, vs in classes.items() if all(Q >> j & 1 for j in vs))
    return g, F, classes, heavy


def predict(g, F):
    if planar(g):
        return None, 'planar', None
    s = usable_square(g, F)
    A = exchange_system(g, F)
    if not A.ok:
        return None, 'no exchange matrix', None
    best = None
    bx = None
    for t in range(1 << len(A.free())):
        x = A.solution(t)
        r = krank(x)
        if best is None or r < best:
            best, bx = r, x
    if s:
        assert best == 4
    return 1 << (best // 2), ('square' if s else 'pauli'), bx


def build_and_check(S, n, g, F, classes, heavy, x):
    q, words = realise_edges(x, g)
    check_graph_solution(g, F, words, q)
    Q = S[6][0]
    I = (0, 0, 0)
    W = [I] * n
    for e, vs in classes.items():
        out = [j for j in vs if not Q >> j & 1]
        rep = out[0] if out else vs[0]
        W[rep] = words[e]
    priv = [j for j in range(n) if Q >> j & 1 and not any(S[r][0] >> j & 1 for r in range(6))]
    assert priv
    p = I
    for j in range(n):
        if Q >> j & 1 and j != priv[0]:
            p = pmul(p, W[j])
    assert hermitian(p)
    W[priv[0]] = p
    # realised signs
    s = []
    for m, b in S:
        vs = [j for j in range(n) if m >> j & 1]
        for i, j in combinations(vs, 2):
            assert pcomm(W[i], W[j])
        pr = I
        for j in vs:
            pr = pmul(pr, W[j])
        assert pr[1] == 0 and pr[2] == 0 and pr[0] in (0, 2)
        s.append(pr[0] // 2)
    # sign correction: find y with  M y = s + b
    A = Affine(n)
    for (m, b), sr in zip(S, s):
        A.add(m, sr ^ b)
    assert A.ok
    y = A.solution(0)
    W = [((w[0] + 2 * (y >> j & 1)) % 4, w[1], w[2]) for j, w in enumerate(W)]
    M = [pmatrix(w, q) for w in W]
    d = 1 << q
    Id = np.eye(d)
    for m in M:
        assert np.array_equal(m.conj().T, m) and np.array_equal(m @ m, Id)
    for m, b in S:
        vs = [j for j in range(n) if m >> j & 1]
        for i, j in combinations(vs, 2):
            assert np.array_equal(M[i] @ M[j], M[j] @ M[i])
        P = Id.astype(complex)
        for j in vs:
            P = P @ M[j]
        assert np.array_equal(P, (-1) ** b * Id), (P[0, 0], b)
    return d


def t_rank_ok(S):
    return rank_rows([m for m, b in S[:6]]) == 5


def gen_from_graph(rng, g, F, maxmult=2, nheavy=(0, 2), npriv=(1, 2)):
    cols = []      # (support tuple on T, inQ)
    for e in elist(g):
        a, b = EDGES[e]
        mult = rng.randint(1, maxmult)
        if F >> e & 1:
            ins = [True] * mult
        else:
            ins = [rng.random() < 0.5 for _ in range(mult)]
            ins[rng.randrange(mult)] = False
        for z in ins:
            cols.append(((a, b), z))
    for _ in range(rng.randint(*nheavy)):
        w = rng.choice([4, 4, 6])
        cols.append((tuple(sorted(rng.sample(V, w))), rng.random() < 0.5))
    for _ in range(rng.randint(*npriv)):
        cols.append(((), True))
    rng.shuffle(cols)
    n = len(cols)
    rows = [0] * 7
    for j, (sup, z) in enumerate(cols):
        for r in sup:
            rows[r] |= 1 << j
        if z:
            rows[6] |= 1 << j
    bits = [rng.randrange(2) for _ in range(6)]
    if sum(bits) % 2 == 0:
        bits[rng.randrange(6)] ^= 1
    S = [(rows[r], bits[r]) for r in range(6)] + [(rows[6], rng.randrange(2))]
    return S, n


def gen_random(rng):
    """random simple edge set of 9..15 distinct pairs (so that nonplanar
    graphs are common), random multiplicities and Q-membership, 0..2 heavy
    columns, 1..2 private variables"""
    while True:
        g = 0
        for e in rng.sample(range(NE), rng.randint(9, 15)):
            g |= 1 << e
        cols = []
        for e in elist(g):
            for _ in range(rng.choice([1, 1, 1, 2])):
                cols.append((EDGES[e], rng.random() < 0.5))
        for _ in range(rng.randint(0, 2)):
            w = rng.choice([4, 4, 6])
            cols.append((tuple(sorted(rng.sample(V, w))), rng.random() < 0.5))
        for _ in range(rng.randint(1, 2)):
            cols.append(((), True))
        rng.shuffle(cols)
        n = len(cols)
        if n > 24:
            continue
        rows = [0] * 7
        for j, (sup, z) in enumerate(cols):
            for r in sup:
                rows[r] |= 1 << j
            if z:
                rows[6] |= 1 << j
        bits = [rng.randrange(2) for _ in range(6)]
        if sum(bits) % 2 == 0:
            bits[0] ^= 1
        S = [(rows[r], bits[r]) for r in range(6)] + [(rows[6], rng.randrange(2))]
        if t_rank_ok(S):
            return S, n


def run_one(S, n, stats, tag):
    g, F, classes, heavy = reduce_S(S, n)
    pv, d, nfree = pauli_min_S(S, n)
    if pv == 'skip':
        stats[(tag, 'skipped')] += 1
        return
    pred, why, x = predict(g, F)
    assert pv == pred, ('MISMATCH', S, n, g, F, pv, pred, why)
    if pred is not None:
        dd = build_and_check(S, n, g, F, classes, heavy, x)
        assert dd == pred
    stats[(tag, why, pred)] += 1


def main():
    nrand = int(sys.argv[1]) if len(sys.argv) > 1 else 3000
    seed = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    rng = random.Random(seed)
    stats = Counter()
    # (a) unstructured random systems
    for _ in range(nrand):
        S, n = gen_random(rng)
        run_one(S, n, stats, 'random')
    # (b) structured: every nonplanar type, F chosen among the hard cases
    #     (no usable square) and among arbitrary subsets, with repeated
    #     factors, partial classes, heavy columns and 1-2 private variables
    from classify6 import TYPES
    for g0 in TYPES:
        hard = [F for F in submasks(g0) if not usable_square(g0, F)]
        p8 = [F for F in hard if exchange_system(g0, F).ok]
        for k in range(nrand // 10):
            if k % 3 == 0 and p8:
                F = rng.choice(p8)
            elif k % 3 == 1:
                F = rng.choice(hard)
            else:
                F = rng.randrange(1 << NE) & g0
            pi = rng.randrange(len(PERMS))
            g, F2 = apply_perm(pi, g0), apply_perm(pi, F)
            for _ in range(20):
                S, n = gen_from_graph(rng, g, F2, maxmult=2 if popcount(g) <= 11 else 1)
                if t_rank_ok(S):
                    break
            else:
                stats[('struct', 'rank-fail')] += 1
                continue
            if n > 24:
                stats[('struct', 'too large')] += 1
                continue
            run_one(S, n, stats, 'struct')
    for k in sorted(stats, key=str):
        print(k, stats[k])
    print('no mismatches')


if __name__ == '__main__':
    main()
