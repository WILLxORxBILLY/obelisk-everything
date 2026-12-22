# tracker #211 (workstream R). Floats only, not a proof. The shape of the greatest resting state (from
# the top sending) for the store counting per unit of surface, reply shared out, p = 1/2, kappa = lambda = 1,
# at a gain just above the least gain on each lattice: is it spread over the cone or gathered near A?
# Prints, per surface cell k, the mean sending of the places whose down arm lands on k, of those whose
# across arm lands on k, and the cell's resting share. Agent-written (alpha-trion, head session b7231f99).
import sys
from least_gain import setup
def greatest(n, p, gamma, kap=1.0, lam=1.0, maxit=400000):
    places, vol, cast, area, reach = setup(n, p)
    P = len(places); e = [gamma] * P
    for it in range(maxit):
        A = [0.0] * n
        for x in range(P):
            ex = vol[x] * e[x]
            for k, w in cast[x]: A[k] += ex * w
        s = [kap * (A[k] / area[k]) / (kap * (A[k] / area[k]) + lam) if A[k] > 0 else 0.0 for k in range(n)]
        r = [s[k] * A[k] / reach[k] for k in range(n)]
        dmax = 0.0
        for x in range(P):
            h = sum(w * r[k] for k, w in cast[x])
            v = gamma * h / (h + 1.0); dmax = max(dmax, abs(v - e[x])); e[x] = v
        if dmax < 1e-13 or max(e) < 1e-12: break
    return places, e, s
for n, g in [(int(a.split(':')[0]), float(a.split(':')[1])) for a in sys.argv[1:]]:
    places, e, s = greatest(n, 0.5, g)
    print(f"n={n} gamma={g}: max sending {max(e):.4f}, min sending {min(e):.4f}")
    for k in range(n):
        down = [e[i] for i, z in enumerate(places) if z[0] == k]
        across = [e[i] for i, z in enumerate(places) if z[1] == k]
        print(f"  cell {k:2d}: mean sending, down arm here {sum(down)/len(down):.4f}; across arm here {sum(across)/len(across):.4f}; share {s[k]:.4f}")
