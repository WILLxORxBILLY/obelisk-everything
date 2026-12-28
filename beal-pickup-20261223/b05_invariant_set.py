"""B05 under the register's rule for choice: "If symmetry defeats individual choice, retain the
invariant set" (Blueprint, 'Derive a policy before optimizing it'); "Multiplicity, probability and
relative phase demand richer data" (Blueprint, F16 section).  No actor can be singled out (the
transvections act transitively), so the native object is the SET of states reachable by every
actor sequence, not a law on it.  W_0 = R (the retained half), W_{t+1} = T_v(W_t), J = dim(W meet R).
Two variants: every actor (v = 0 and silent actors allowed), and only actors that change W
(section 10: a step that changes nothing is not a step).  Judged with F16: what is forced about J."""
from itertools import product
def run(m, T_max):
    N = 1 << (2*m)
    def B(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    def span(vs):
        S = {0}
        for v in vs: S |= {s ^ v for s in S}
        return frozenset(S)
    R = span([1 << (2*i) for i in range(m)])
    J = lambda W: len(W & R).bit_length() - 1
    turn = lambda v, W: frozenset(x ^ (v if B(v, x) else 0) for x in W)
    out = {}
    for variant in ("every actor", "changing actors only"):
        S = {R}; rows = []
        for t in range(T_max + 1):
            js = sorted({J(W) for W in S}); rows.append((t, len(S), js))
            nxt = set()
            for W in S:
                for v in range(N):
                    W2 = turn(v, W)
                    if variant == "every actor" or W2 != W: nxt.add(W2)
            S = nxt
        out[variant] = rows
    return out
for m in (1, 2, 3):
    res = run(m, 2*m + 1)
    print(f"== m = {m}")
    for variant, rows in res.items():
        print(f"  {variant}:")
        for t, n, js in rows:
            lo = min(js)
            print(f"    t = {t}: {n} reachable subspaces, possible J = {js}; forced: J >= {lo}" + ("  (every J possible)" if js == list(range(m + 1)) else ""))
