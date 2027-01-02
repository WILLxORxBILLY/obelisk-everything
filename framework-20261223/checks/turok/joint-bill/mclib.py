"""Small library: an XOR-AND circuit search (same encoding as find_circuits.py, multi-output), evaluation, and composition.
A circuit is a list of AND gates; each gate has two affine inputs (const, [input indices], [earlier gate indices]); outputs are
affine forms of the same kind."""
from pysat.formula import IDPool
from pysat.solvers import Solver
import threading
def synth(N, tts, k, secs=None, sname='cadical195'):
    R = 1 << N; pool = IDPool(); cl = []; v = lambda *a: pool.id(a)
    def xor_chain(terms, outl):
        cur = terms[0]
        for l in terms[1:]:
            n = pool.id(('x', len(cl), cur, l)); cl.extend([[-n, cur, l], [-n, -cur, -l], [n, -cur, l], [n, cur, -l]]); cur = n
        cl.extend([[-outl, cur], [outl, -cur]])
    def lin(nm, i, r):
        terms = [v('c', nm)] + [v('s', nm, 'x', j) for j in range(N) if (r >> j) & 1]
        for g in range(i):
            p = pool.id(('p', nm, g, r)); s = v('s', nm, 'g', g); gv = v('g', g, r)
            cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    for r in range(R):
        for i in range(k):
            a, b, gv = pool.id(('a', i, r)), pool.id(('b', i, r)), v('g', i, r)
            xor_chain(lin(('A', i), i, r), a); xor_chain(lin(('B', i), i, r), b); cl.extend([[-gv, a], [-gv, b], [gv, -a, -b]])
        for o, tt in enumerate(tts):
            ol = pool.id(('o', o, r)); xor_chain(lin(('O', o), k, r), ol); cl.append([ol] if (tt >> r) & 1 else [-ol])
    for i in range(k): cl.append([-v('c', ('A', i))]); cl.append([-v('c', ('B', i))])   # sound: constants in gate inputs are absorbed
    with Solver(name=sname, bootstrap_with=cl) as s:
        ok = s.solve()
        if not ok: return None
        m = set(l for l in s.get_model() if l > 0)
    get = lambda nm, i: (int(v('c', nm) in m), [j for j in range(N) if v('s', nm, 'x', j) in m], [g for g in range(i) if v('s', nm, 'g', g) in m])
    circ = [(get(('A', i), i), get(('B', i), i)) for i in range(k)]; outs = [get(('O', o), k) for o in range(len(tts))]
    assert all(evaluate(N, circ, outs, r) == [(tt >> r) & 1 for tt in tts] for r in range(R))
    return circ, outs
def evaluate(N, circ, outs, r, xs=None):
    x = xs if xs is not None else [(r >> j) & 1 for j in range(N)]; gv = []
    ev = lambda L: (L[0] + sum(x[j] for j in L[1]) + sum(gv[g] for g in L[2])) & 1
    for A, B in circ: gv.append(ev(A) & ev(B))
    return [ev(O) for O in outs]
def least(N, tts, lo, hi, secs=120):
    for k in range(lo, hi + 1):
        r = synth(N, tts, k, secs)
        if r == 'unknown': return k, 'unknown'
        if r: return k, r
    return None, None
