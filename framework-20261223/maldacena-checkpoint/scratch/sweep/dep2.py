import itertools
def B(u, v): return sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(2)) & 1
def beta_fn(sqneg):
    def beta(u, v):
        s = 0
        for i in range(4):
            for j in range(4):
                if u >> i & 1 and v >> j & 1 and ((sqneg and i == j) or (i % 2 == 1 and j == i - 1)): s ^= 1
        return s
    return beta
def mul(a, b, beta):
    o = {}
    for s, x in a.items():
        for t, y in b.items():
            o[s ^ t] = o.get(s ^ t, 0) + x * y * (-1 if beta(s, t) else 1)
    return {k: v for k, v in o.items() if v}
def rel(E, F, beta):
    ef, fe = mul(E, F, beta), mul(F, E, beta)
    if not ef and not fe: return "zero"
    if ef == fe: return "commute"
    if ef == {k: -v for k, v in fe.items()}: return "anticommute"
    return "none"
def rank(vs):
    bs = []
    for v in vs:
        for x in bs: v = min(v, v ^ x)
        if v: bs.append(v)
    return len(bs)
for sqneg in (True, False):
    beta = beta_fn(sqneg); sq = lambda v: mul({v: 1}, {v: 1}, beta)[0]
    table = {}; decided = {}
    contacts = [(p, q) for p in range(1, 16) for q in range(1, 16) if p < q and B(p, q)]
    for (p, q), (r, s) in itertools.product(contacts, repeat=2):
        if (p, q) == (r, s): continue
        kind = ("independent" if rank([p, q, r, s]) == 4 else "share a parent" if {p, q} & {r, s}
                else "make the same thing" if p ^ q == r ^ s else "three add to nothing")
        M = (B(p, r), B(p, s), B(q, r), B(q, s)); pat = "alike" if len(set(M)) == 1 else "mixed"
        rels = {}
        for a, b, c, d in itertools.product((1, -1), repeat=4):
            rels[(a, b, c, d)] = rel({p: a, q: b}, {r: c, s: d}, beta)
        vals = set(rels.values())
        key = (kind, pat, "lift squares nonzero" if sq(p) == sq(q) and sq(r) == sq(s) else "a lift squares to 0")
        table.setdefault(key, {}); 
        for v in vals: table[key][v] = table[key].get(v, 0) + 1
        if kind == "make the same thing":
            # does the relation depend on the signs? is it decided by a b c d times a parent bit?
            flips = {rels[k] for k in rels}
            dep = len(flips) > 1
            prodrule = all((rels[k] == rels[(1, 1, 1, 1)]) == (k[0] * k[1] * k[2] * k[3] == 1) for k in rels)
            decided.setdefault((dep, prodrule), 0); decided[(dep, prodrule)] += 1
    print("squares", "-1" if sqneg else "+1")
    for k in sorted(table): print("  ", k, table[k])
    print("   make the same thing: (relation depends on the signs, flips exactly with the product of the four signs):", decided)
