"""Is the n-step path (uniform, unit rates) an average of F18 turns, when the blocks are the
cosets of a subspace K of GF(2)^(2m) (|V/K| = n) in some path order?
Up to the symplectic group, K is fixed by the dimension of its radical K meet K-perp; one
representative of each kind is searched against every path order (n!/2) with an exact LP.
"""
from fractions import Fraction as Fr
from itertools import permutations
import random, time, sys
from f18_mixture import simplex

def run(m, n):
    N = 1 << (2 * m); d = n.bit_length() - 1; kdim = 2 * m - d
    def Bf(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    def span(vs):
        S = {0}
        for v in vs: S |= {s ^ v for s in S}
        return S
    rng = random.Random(1); reps = {}
    while len(reps) < 4 and len(reps) < 10:
        vs = []
        while len(span(vs)) < (1 << kdim):
            v = rng.randrange(1, N)
            if v not in span(vs): vs.append(v)
        K = span(vs); rad = [x for x in K if all(Bf(x, y) == 0 for y in K)]
        r = len(rad).bit_length() - 1
        reps.setdefault(r, K)
        if len(reps) == len([r for r in range(kdim + 1) if (kdim - r) % 2 == 0 and r >= max(0, 2*kdim - 2*m)]): break
    print(f"== path n={n} on GF(2)^{2*m}: blocks = cosets of a {kdim}-dim K; kinds of K by radical dimension: {sorted(reps)}")
    for r, K in sorted(reps.items()):
        # label of each case = index of its coset
        lab = {}; cos = []
        for x in range(N):
            if x in lab: continue
            for k in K: lab[x ^ k] = len(cos)
            cos.append(x)
        # actor types: shift in labels, moving count per label
        types = {}
        for a in range(1, N):
            moving = [0] * n
            for x in range(N):
                if Bf(a, x): moving[lab[x]] += 1
            shift = {b: lab[cos[b] ^ a] for b in range(n)}
            types.setdefault((tuple(shift[b] for b in range(n)), tuple(moving)), []).append(a)
        tlist = list(types.items())
        size = N // n; found = None; tried = 0; t0 = time.time()
        for order in permutations(range(1, n)):
            p = (0,) + order
            if p[1] > p[-1]: continue                     # a path and its reverse are the same
            pos = {b: i for i, b in enumerate(p)}; tried += 1
            cols, who = [], []
            for (shift, moving), acts in tlist:
                cnt = [0] * (n - 1); ok = True
                for b in range(n):
                    if not moving[b]: continue
                    c = shift[b]
                    if c == b: continue
                    if abs(pos[b] - pos[c]) != 1: ok = False; break
                    if pos[c] == pos[b] + 1: cnt[pos[b]] += moving[b]
                if ok and any(cnt): cols.append(cnt); who.append(acts[0])
            if not cols or any(all(c[i] == 0 for c in cols) for i in range(n - 1)): continue
            A = [[Fr(c[i]) for c in cols] for i in range(n - 1)]
            res = simplex(A, [Fr(size)] * (n - 1), [Fr(1)] * len(cols))
            if res[0] == 'optimal':
                found = (p, res[2], [(who[i], res[1][i]) for i in range(len(who)) if res[1][i]]); break
        if found:
            p, tot, law = found
            print(f"   radical dim {r}: FOUND after {tried} orders [{time.time()-t0:.0f}s]: path order of cosets {p}, total rate {tot} "
                  f"(half-mass bound {Fr(4*(n-1), n)}); law {[(format(v, f'0{2*m}b'), str(w)) for v, w in law]}")
        else:
            print(f"   radical dim {r}: none of the {tried} path orders works [{time.time()-t0:.0f}s]")

for m, n in [(int(a), int(b)) for a, b in (s.split(",") for s in sys.argv[1:])]:
    run(m, n)
