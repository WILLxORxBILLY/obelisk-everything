"""Search for a circuit whose i-th AND gate takes a given affine form as its first input (second input free)."""
from pysat.solvers import Cadical153
from pysat.formula import IDPool
def synth_t(N, tt, firsts, budget=None, chain=False):
    k = len(firsts); R = 1 << N; pool = IDPool(); cl = []; v = lambda *a: pool.id(a)
    def xor_chain(terms, out):
        lits = []; par = 0
        for t in terms:
            if t is True: par ^= 1
            elif t is False: pass
            else: lits.append(t)
        if not lits: cl.append([out] if par else [-out]); return
        cur = lits[0]
        for l in lits[1:]:
            n = pool.id(('x', len(cl), cur, l)); cl.extend([[-n, cur, l], [-n, -cur, -l], [n, -cur, l], [n, cur, -l]]); cur = n
        if par: cl.extend([[out, cur], [-out, -cur]])
        else: cl.extend([[-out, cur], [out, -cur]])
    def lin(name, i, r):
        terms = [v('c', name)] + [v('s', name, 'x', j) for j in range(N) if (r >> j) & 1]
        for g in (range(i) if (not chain or name == ('O',)) else range(max(i - 1, 0), i)):
            p = pool.id(('p', name, g, r)); s = v('s', name, 'g', g); gv = v('g', g, r)
            cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    for r in range(R):
        for i, (c0, xs) in enumerate(firsts):
            a = (c0 + sum((r >> j) & 1 for j in xs)) & 1
            b = pool.id(('b', i, r)); gv = v('g', i, r); xor_chain(lin(('B', i), i, r), b)
            if a: cl.extend([[-gv, b], [gv, -b]])
            else: cl.append([-gv])
        o = pool.id(('o', r)); xor_chain(lin(('O',), k, r), o); cl.append([o] if (tt >> r) & 1 else [-o])
    with Cadical153(bootstrap_with=cl) as s:
        if budget: s.conf_budget(budget); ok = s.solve_limited()
        else: ok = s.solve()
        if ok is None: return "unknown"
        if not ok: return None
        mdl = set(l for l in s.get_model() if l > 0)
    sec = []
    for i in range(k):
        name = ('B', i); sec.append((v('c', name) in mdl, [j for j in range(N) if v('s', name, 'x', j) in mdl], [g for g in range(i) if v('s', name, 'g', g) in mdl]))
    name = ('O',); out = (v('c', name) in mdl, [j for j in range(N) if v('s', name, 'x', j) in mdl], [g for g in range(k) if v('s', name, 'g', g) in mdl])
    return sec, out
