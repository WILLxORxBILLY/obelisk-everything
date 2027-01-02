import itertools
def alg(C, sq):   # C[i][j]=1: g_i, g_j anticommute; sq[i] = g_i^2 (+1 or -1)
    n = len(C)
    def sgn(s, t):   # s * t, generators in increasing order; moving t's generators left past s's
        k = 0
        for i in range(n):
            if t >> i & 1:
                for j in range(i + 1, n):
                    if s >> j & 1 and C[i][j]: k ^= 1
        r = -1 if k else 1
        for i in range(n):
            if s >> i & 1 and t >> i & 1 and sq[i] < 0: r = -r
        return r
    def mul(a, b):
        o = {}
        for s, x in a.items():
            for t, y in b.items():
                o[s ^ t] = o.get(s ^ t, 0) + x * y * sgn(s, t)
        return {k: v for k, v in o.items() if v}
    return mul
def terms(word, contacts):
    # every term: one parent from each call, in order
    return list(itertools.product(*[contacts[c] for c in word]))
def made(term, C):
    # made by acts: each step joins the product so far with the next parent, and they must be other
    acc = 1 << term[0]
    for p in term[1:]:
        # product so far (mask acc) other to g_p?  commutation of monomial acc with g_p
        if sum(C[i][p] for i in range(len(C)) if acc >> i & 1) % 2 == 0: return False
        acc ^= 1 << p
    return True
def value(term, mul):
    r = {0: 1}
    for p in term: r = mul(r, {1 << p: 1})
    return r
def add(a, b):
    o = dict(a)
    for k, v in b.items(): o[k] = o.get(k, 0) + v
    return {k: v for k, v in o.items() if v}
C1 = [[int(i != j) for j in range(4)] for i in range(4)]
con = {"e": (0, 1), "f": (2, 3)}
for sq in ([1, 1, 1, 1], [-1, -1, -1, -1]):
    mul = alg(C1, sq)
    for word in ("ee", "ef", "efef", "eeff"):
        T = terms(word, con); M = {}; Un = {}
        for t in T:
            v = value(t, mul)
            if made(t, C1): M = add(M, v)
            else: Un = add(Un, v)
        print("squares", sq[0], word, "terms", len(T), "made", sum(made(t, C1) for t in T), "sum of made:", M, "| sum of unmade:", Un, "| literal:", add(M, Un))
