"""A circuit read off a comparing's own turns.  Vectors are kept as {'x': scalar, c: scalar, ...} (x plus constant vectors,
each with a scalar coefficient); scalars are truth tables over the 2^N answers.  B is expanded bilinearly: B(x, x) = 0,
B(x, c) = the answer of c (linear), B(c, c') constant.  A turn T(s, t) = t + B(s, t) s multiplies the scalar B(s, t) into each
coefficient of s.  Every product of two scalars that is not already in the span of the affine functions and the gates so far
costs one AND gate; the product is then added to the gates.  The final reading B(P, Q) is checked against the stored truth
table on every input.  Usage: natural.py  (all 120 comparings; prints those whose natural circuit is within the turns)."""
import json, ast
exec(open('verify_bill.py').read().split('store =')[0])
def run_one(c, order=0):
    P, Q = ast.literal_eval(c['P']), ast.literal_eval(c['Q']); N = int(c['N']); R = 1 << N
    basis = rank_basis(fixed(P) + fixed(Q))
    # the answer of a constant c as a truth table: c = sum of basis vectors with coefficients -> y = B(c, x) is linear in answers
    def coords(v):
        for cm in range(1 << N):
            w = 0
            for i, b in enumerate(basis):
                if cm >> i & 1: w ^= b
            if w == v: return cm
        raise ValueError
    ONE = (1 << R) - 1
    lin = lambda cm: sum(((bin(cm & r).count('1') & 1) << r) for r in range(R))
    span = []                                    # echelon basis of span(affine, gates)
    def reduce(t):
        for b in span: t = min(t, t ^ b)
        return t
    def add(t):
        t = reduce(t)
        if t: span.append(t); span.sort(reverse=True)
    add(ONE)
    for i in range(N): add(lin(1 << i))
    gates = [0]
    def mul(u, v):
        if u == 0 or v == 0: return 0
        if u == ONE: return v
        if v == ONE: return u
        w = u & v
        if reduce(w): gates[0] += 1; add(w)
        return w
    def vadd(a, b):
        out = dict(a)
        for k, t in b.items(): out[k] = out.get(k, 0) ^ t
        return {k: t for k, t in out.items() if t}
    def vscale(s, a): return {k: t for k, t in ((k, mul(s, t)) for k, t in a.items()) if t}
    def Bs(a, b):                               # scalar B(a, b)
        tot = 0
        for k1, t1 in a.items():
            for k2, t2 in b.items():
                if k1 == 'x' and k2 == 'x': continue
                if k1 == 'x': base = lin(coords(k2))
                elif k2 == 'x': base = lin(coords(k1))
                else: base = ONE if B(k1, k2) else 0
                if base: tot ^= mul(mul(t1, t2), base) if base != ONE else mul(t1, t2)
        return tot
    def val(tr):
        if tr == 'x': return {'x': ONE}
        if isinstance(tr, int): return {tr: ONE}
        s, t = val(tr[0]), val(tr[1])
        return vadd(t, vscale(Bs(s, t), s))
    f = Bs(val(P), val(Q))
    ok = f == int(c['tt'])
    return gates[0], ok
L = json.load(open('BillFrontierCircuits.json')); rows = []
for c in L:
    g, ok = run_one(c); rows.append((c['seed'], c['n'], int(c['turns']), g, ok, bool(c['circuit'])))
print('comparings', len(rows), '; natural circuit right on every input:', all(r[4] for r in rows), '; within the turns:', sum(1 for r in rows if r[3] <= r[2]))
for r in rows:
    if not r[5] or (r[0], r[1]) in ((2761, 25), (2762, 14)): print('  seed', r[0], 'n', r[1], 'turns', r[2], 'natural products', r[3])
