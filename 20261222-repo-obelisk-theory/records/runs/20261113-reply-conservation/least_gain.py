# tracker #211 (workstream R). Floats only, not a proof. Least gain with a lit resting state, round the
# axis (C-059's lattice, sharp casting, split p), reply shared out (C-070), the family's hardening store
# counting arrivals per unit of surface (share kI/(kI+lam), I = arrival / area), answer g*h/(h+1).
# Same encoding as theory/proofs/lean/Obelisk/ReplyConservation.lean `densSys`; compare the proved bound
# `dens_lit_half` (1 + 2 sqrt(2 lam / k) at p = 1/2, every lattice) and `dens_one_sharp` (exact at n = 1).
# Method: from the top sending (gamma everywhere) the monotone map decreases to the greatest resting
# state; lit if it converges (step < 1e-13) above 1e-6, dark if it falls below 1e-9; bisection on gamma.
# Agent-written (alpha-trion subagent, head session b7231f99, 2026-11-13). Adopts nothing.
import math, sys
def setup(n, p):
    places = [(i, j) for i in range(n) for j in range(n) if j <= i]
    tri = lambda z: 1.0 if z[1] < z[0] else 0.5
    mid = lambda k: (k + 0.5) / n
    vol = [tri(z) * mid(z[0]) / n**2 for z in places]
    # sparse casting: (cell, weight) pairs, merged on the diagonal
    cast = []
    for z in places:
        d = {}
        d[z[0]] = d.get(z[0], 0.0) + p
        d[z[1]] = d.get(z[1], 0.0) + (1 - p)
        cast.append([(k, w) for k, w in d.items() if w != 0.0])
    area = [mid(k) / n for k in range(n)]
    reach = [0.0] * n
    for x, c in enumerate(cast):
        for k, w in c: reach[k] += vol[x] * w
    return places, vol, cast, area, reach
def state(n, p, gamma, kap, lam, store, maxit=200000):
    places, vol, cast, area, reach = setup(n, p)
    P = len(places)
    om = area if store == 'surface' else reach
    e = [gamma] * P
    for it in range(maxit):
        A = [0.0] * n
        for x in range(P):
            ex = vol[x] * e[x]
            for k, w in cast[x]: A[k] += ex * w
        s = []
        for k in range(n):
            I = A[k] / om[k]
            s.append(kap * I / (kap * I + lam) if I > 0 else 0.0)
        r = [s[k] * A[k] / reach[k] for k in range(n)]   # shared out: per unit of feed
        dmax = 0.0; emax = 0.0
        for x in range(P):
            h = 0.0
            for k, w in cast[x]: h += w * r[k]
            v = gamma * h / (h + 1.0)
            dmax = max(dmax, abs(v - e[x])); emax = max(emax, v)
            e[x] = v
        if emax < 1e-9: return 'dark', it
        if dmax < 1e-13: return ('lit' if emax > 1e-6 else 'dark'), it
    return 'undecided', maxit
def least_gain(n, p=0.5, kap=1.0, lam=1.0, store='surface', lo=1.0, hi=None, steps=34):
    if hi is None: hi = 1 + 2 * math.sqrt(2 * lam / kap) + 0.05
    und = 0
    assert state(n, p, hi, kap, lam, store)[0] == 'lit'
    for _ in range(steps):
        m = (lo + hi) / 2
        st, _ = state(n, p, m, kap, lam, store)
        if st == 'undecided': und += 1
        if st == 'lit': hi = m
        else: lo = m
    return hi, und
if __name__ == '__main__':
    ns = [int(a) for a in sys.argv[1:]] or [1, 2, 3, 4, 6, 8, 12, 16, 24]
    b = 1 + 2 * math.sqrt(2)
    print(f"proved bound at p = 1/2, kappa = lambda = 1 (dens_lit_half): 1 + 2*sqrt(2) = {b:.6f}")
    for n in ns:
        g, und = least_gain(n)
        gf, undf = least_gain(n, store='feed')
        print(f"n={n:3d}  store per unit of surface: least gain {g:.6f} (undecided steps {und})  "
              f"bound - least = {b - g:.6f}   |  store per unit of feed: {gf:.6f} (undecided {undf})", flush=True)
