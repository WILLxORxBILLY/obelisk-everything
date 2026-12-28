# tracker #211 (workstream R). Exact check, in fractions, of the closed forms proved in
# theory/proofs/lean/Obelisk/ReplyConservation.lean, on C-059's lattice round the axis
# (definitions copied from ConeSwitch / RoundTheAxis: Place, tri, mid, vol, area, castK).
# Agent-written (alpha-trion subagent, head session b7231f99, 2026-11-13). Adopts nothing.
from fractions import Fraction as F
def lattice(n, p):
    places = [(i, j) for i in range(n) for j in range(n) if j <= i]
    tri = lambda z: F(1) if z[1] < z[0] else F(1, 2)
    mid = lambda k: (F(k) + F(1, 2)) / n
    vol = {z: tri(z) * mid(z[0]) / F(n * n) for z in places}
    K = lambda z, k: (p if z[0] == k else 0) + ((1 - p) if z[1] == k else 0)
    area = [mid(k) / n for k in range(n)]
    reach = [sum(vol[z] * K(z, k) for z in places) for k in range(n)]
    return places, vol, K, area, reach
def reachE(n, p, k):
    h = F(k) + F(1, 2)
    return p * h * h + (1 - p) * (F(n * n) - h * h - F(1, 4)) / 2
bad = 0
for n in range(1, 13):
    for p in [F(0), F(1, 5), F(1, 3), F(1, 2), F(3, 4), F(1)]:
        places, vol, K, area, reach = lattice(n, p)
        for k in range(n):
            h = F(k) + F(1, 2)
            if reach[k] != reachE(n, p, k) / F(n) ** 3: bad += 1; print("reach", n, p, k)
            c = reach[k] / area[k]
            if c != reachE(n, p, k) / (n * h): bad += 1; print("surf", n, p, k)
            if c < min(p, 1 - p) / 2: bad += 1; print("lower", n, p, k)
            if p == F(1, 2) and c < F(1, 2): bad += 1; print("half lower", n, k)
            if p == F(1, 2) and c > F(n, 2): bad += 1; print("half upper", n, k)
            if p == F(1, 2) and k > 0 and not c < reach[k - 1] / area[k - 1]: bad += 1; print("half falling", n, k)
        cs = [reach[k] / area[k] for k in range(n)]
        if cs[0] != (1 - p) * n + (2 * p - 1) / (2 * n): bad += 1; print("A cell", n, p)
        if cs[-1] != p + (1 - 2 * p) / (2 * n): bad += 1; print("rim", n, p)
        if not cs[-1] < 1: bad += 1; print("rim<1", n, p)
        const = len(set(cs)) == 1
        if n >= 3 and const: bad += 1; print("const n>=3", n, p)
        if n == 2 and const != (p == F(3, 4)): bad += 1; print("n=2 const", p, cs)
        fl = len(set(reach)) == 1
        if n >= 2 and fl != (p == F(1, 3)): bad += 1; print("full level", n, p)
        if any(not r < F(1, n) for r in reach): bad += 1; print("full<1/n", n, p)
        # one-place sendings with share 1: heard/sent = sum_k K y k * c_k; shared out gives 1 exactly
        for y in places:
            arr = [vol[y] * K(y, k) for k in range(n)]
            for name, w in (("shared", [1 / reach[k] for k in range(n)]), ("surface", [1 / area[k] for k in range(n)]), ("full", [F(1)] * n)):
                heard = sum(vol[x] * sum(K(x, k) * w[k] * arr[k] for k in range(n)) for x in places)
                pred = sum(w[k] * reach[k] * arr[k] for k in range(n))
                if heard != pred: bad += 1; print("identity", name, n, p, y)
                if name == "shared" and heard != sum(arr): bad += 1; print("shared conserve", n, p, y)
print("n=2, p=3/4, per unit of surface factors:", [str(r / a) for r, a in zip(*lattice(2, F(3, 4))[4:2:-1])])
print("all checks passed" if bad == 0 else f"{bad} checks FAILED")
