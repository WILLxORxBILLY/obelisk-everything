"""(1) Free supplied signs: for each excursion word w (10 turns) the final sign vector is s = c_w + L_w(eps) over F2,
eps in {+-1}^10 the supplied turn signs.  Is the set {c_w + im L_w} the same for every w (then no sign trace can
tell excursions apart once signs are supplied)?
(2) Hold point: the five-axis volume V = G(36) G(67) G(96) G(99) G(100) of the installed H residents (install turns
eps = +1): scalar +-1?  Does its sign depend on the install path?  Does flipping one supplied install sign flip it?"""
import json, itertools, collections
from excursion_census import H, BANKS, installs, undos
from excursion_signs import turn, start_signed, mul
def final_flips(G0, word, eps):
    G = G0
    for (i, j), e in zip(word, eps): G = turn(G, i, j, e)
    return tuple(int(G[t][0] != G0[t][0]) for t in range(9)), G
def affine_set(G0, word):
    base, _ = final_flips(G0, word, [1] * len(word))
    basis = []
    for t in range(len(word)):
        eps = [1] * len(word); eps[t] = -1
        f, _ = final_flips(G0, word, eps)
        basis.append(tuple(a ^ c for a, c in zip(f, base)))
    # span of basis (F2), as a frozenset of vectors, shifted by base
    span = {(0,) * 9}
    for v in basis:
        span |= {tuple(a ^ c for a, c in zip(s, v)) for s in span}
    return frozenset(tuple(a ^ c for a, c in zip(s, base)) for s in span), len(span)
out = {}
for bank, R in BANKS.items():
    for h in H:
        start = R + [h]; G0 = start_signed(start)
        sets = collections.Counter(); dims = collections.Counter(); vol = collections.Counter(); vol_flip_ok = True
        for path, V in installs(start):
            # hold point volume
            G = G0
            for (i, j) in path: G = turn(G, i, j, +1)
            slot = {G[t][1]: t for t in range(9)}
            P = (0, 0)
            for hx in H: P = mul(P, G[slot[hx]])
            assert P[1] == 0 and P[0] in (0, 2), P      # grade 0 and phase +-1: a scalar +-1
            vol["+1" if P[0] == 0 else "-1"] += 1
            # flipping the supplied sign of the last install turn (it writes an H resident) flips the volume
            G2 = G0
            for t, (i, j) in enumerate(path): G2 = turn(G2, i, j, -1 if t == 4 else +1)
            P2 = (0, 0)
            for hx in H: P2 = mul(P2, G2[{G2[s][1]: s for s in range(9)}[hx]])
            vol_flip_ok &= (P2[0] - P[0]) % 4 == 2 and [x for _, x in G2] == [x for _, x in G]
            for u in undos(V, start):
                S, n = affine_set(G0, list(path) + list(u))
                sets[S] += 1; dims[n] += 1
        out[f"{bank}{h}"] = {"distinct reachable sign-vector sets over all excursions": len(sets),
                             "size of that set (sign vectors reachable by choosing the 10 supplied signs)": sorted(dims),
                             "hold-point volume over install paths": dict(vol),
                             "flipping one supplied install sign flips the volume, grades unchanged": vol_flip_ok}
        print(bank, h, out[f"{bank}{h}"], flush=True)
json.dump(out, open("excursion_signs2.json", "w"), indent=1)
