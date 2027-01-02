"""Exact decision: is the reading computed by a pure chain with one product per paid step? W_i = m_i (A_i + W_{i-1}), the m_i the paid
steps' own questions (each walk inside out, the two walks merged in any order), A_i affine, output = affine + sum of W_i over a set S.
R = affine + sum_j A_j Q_j, Q_j = sum over i in S, i >= j, of m_j ... m_i: membership in a linear span, decided by elimination."""
import itertools, random, sys, collections
import walks
m = walks
def reduce_add(piv, v):
    while v:
        h = v.bit_length() - 1
        if h in piv: v ^= piv[h]
        else: piv[h] = v; return True
    return False
def in_span(piv, v):
    while v:
        h = v.bit_length() - 1
        if h in piv: v ^= piv[h]
        else: return False
    return True
def chain_exists(N, tt, mults):
    R = 1 << N; full = (1 << R) - 1
    e = [full] + [sum(1 << r for r in range(R) if (r >> t) & 1) for t in range(N)]
    k = len(mults); P = {}
    for j in range(k):
        acc = full
        for i in range(j, k): acc &= mults[i]; P[(j, i)] = acc
    for S in range(1, 1 << k):
        piv = {}
        for t in e: reduce_add(piv, t)
        for j in range(k):
            Qj = 0
            for i in range(j, k):
                if (S >> i) & 1: Qj ^= P[(j, i)]
            if Qj:
                for t in e: reduce_add(piv, Qj & t)
        if in_span(piv, tt): return S
    return None
def questions(P, Q, N, xs):
    def tab(fn): return sum(fn(xs[y]) << y for y in range(1 << N))
    def cond(W, i):
        def f(x):
            node = x
            for kind, s in W[:i]: node = node ^ s
            return m.B(node, W[i][1])
        return f
    return [tab(cond(P, i)) for i in range(len(P))], [tab(cond(Q, j)) for j in range(len(Q))]
def merges(a, b):
    """all orders of the two inside-out sequences"""
    if not a: yield list(b); return
    if not b: yield list(a); return
    for r in merges(a[1:], b): yield [a[0]] + r
    for r in merges(a, b[1:]): yield [b[0]] + r
if __name__ == "__main__":
    rng = random.Random(int(sys.argv[1])); cases = [(int(a), int(b)) for a, b in (s.split(",") for s in sys.argv[2:])]
    for p, q in cases:
        res = collections.Counter(); ex = None
        for _ in range(20):
            P, Q, N, tt = walks.make(p, q, 0, 0, rng)
            bas = walks.basis_of([s for _, s in P + Q]); xs = {}
            for x in range(1 << m.DIM):
                y = sum(m.B(b, x) << i for i, b in enumerate(bas)); xs.setdefault(y, x)
            a, b = questions(P, Q, N, xs)
            found = None
            for order in merges(list(reversed(a)), list(reversed(b))):
                S = chain_exists(N, tt, order)
                if S: found = S; break
            res["chain" if found else "no chain"] += 1
            if not found and ex is None: ex = (P, Q)
        print(f"p = {p}, q = {q} (answers {p + q}, turns {p + q}): {dict(res)}", flush=True)
