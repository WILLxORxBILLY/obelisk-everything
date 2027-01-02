"""Exact search for XOR-AND circuits: is there a circuit with k AND gates computing the truth table tt (N inputs)?
Each AND input is an affine function of the inputs and of earlier AND outputs; the output is one such affine function.
Returns the circuit (verified by evaluation) or None (UNSAT)."""
from pysat.solvers import Cadical153
from pysat.formula import IDPool
def synth(N, tt, k, budget=None):
    R = 1 << N; pool = IDPool(); cl = []
    v = lambda *a: pool.id(a)
    T, F = v('T'), None
    cl.append([T])
    def xor_chain(terms, out):
        # out <-> XOR(terms); terms are literals (ints) or constants True/False
        lits = []; par = 0
        for t in terms:
            if t is True: par ^= 1
            elif t is False: pass
            else: lits.append(t)
        if not lits:
            cl.append([out] if par else [-out]); return
        cur = lits[0]
        for l in lits[1:]:
            n = pool.id(('x', len(cl), cur, l))
            cl.extend([[-n, cur, l], [-n, -cur, -l], [n, -cur, l], [n, cur, -l]]); cur = n
        if par: cl.extend([[out, cur], [-out, -cur]])
        else: cl.extend([[-out, cur], [out, -cur]])
    def lin(name, i, r):
        # affine function: constant c plus selected inputs and selected earlier gates (gates < i)
        terms = [v('c', name)]
        for j in range(N):
            if (r >> j) & 1: terms.append(v('s', name, 'x', j))
        for g in range(i):
            p = pool.id(('p', name, g, r)); s = v('s', name, 'g', g); gv = v('g', g, r)
            cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    for r in range(R):
        for i in range(k):
            a = pool.id(('a', i, r)); b = pool.id(('b', i, r)); gv = v('g', i, r)
            xor_chain(lin(('A', i), i, r), a); xor_chain(lin(('B', i), i, r), b)
            cl.extend([[-gv, a], [-gv, b], [gv, -a, -b]])
        o = pool.id(('o', r)); xor_chain(lin(('O',), k, r), o)
        cl.append([o] if (tt >> r) & 1 else [-o])
    # symmetry breaking (sound): gate i's A input is not the zero function is implied by minimality; skip
    with Cadical153(bootstrap_with=cl) as s:
        if budget is None: ok = s.solve()
        else:
            s.conf_budget(budget); ok = s.solve_limited()
            if ok is None: return "unknown"
        if not ok: return None
        m = set(l for l in s.get_model() if l > 0)
    sel = lambda name: (v('c', name) in m, [j for j in range(N) if v('s', name, 'x', j) in m], [g for g in range(k) if pool.id(('s', name, 'g', g)) in m and True])
    circ = []
    for i in range(k):
        A = (v('c', ('A', i)) in m, [j for j in range(N) if v('s', ('A', i), 'x', j) in m], [g for g in range(i) if v('s', ('A', i), 'g', g) in m])
        Bq = (v('c', ('B', i)) in m, [j for j in range(N) if v('s', ('B', i), 'x', j) in m], [g for g in range(i) if v('s', ('B', i), 'g', g) in m])
        circ.append((A, Bq))
    O = (v('c', ('O',)) in m, [j for j in range(N) if v('s', ('O',), 'x', j) in m], [g for g in range(k) if v('s', ('O',), 'g', g) in m])
    # verify by evaluation
    for r in range(R):
        gv = []
        ev = lambda L: (L[0] + sum((r >> j) & 1 for j in L[1]) + sum(gv[g] for g in L[2])) & 1
        for A, Bq in circ: gv.append(ev(A) & ev(Bq))
        assert ev(O) == (tt >> r) & 1, "circuit check failed"
    return circ, O
def tt_of(N, f): return sum(f(r) << r for r in range(1 << N))
if __name__ == "__main__":
    import time
    for N, name, f, expect in ((4, "AND4", lambda r: int(r == 15), 3), (4, "x1x2+x3x4", lambda r: ((r & 1) & (r >> 1) ^ (r >> 2 & 1) & (r >> 3)) & 1, 2),
                               (5, "MAJ5", lambda r: int(bin(r).count("1") >= 3), None), (5, "AND5", lambda r: int(r == 31), 4)):
        tt = tt_of(N, f); t = time.time(); k = 0
        while synth(N, tt, k) is None: k += 1
        print(name, "least ANDs found:", k, "expected" if expect is None else f"(known {expect})", f"{time.time()-t:.1f}s")
