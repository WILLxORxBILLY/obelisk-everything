"""W2 check 5 (H-M): imitation by threshold as an activation field.
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_threshold_contagion.py

Rule: a resting cell lights at t+1 when at least `thr` of its neighbours are lit at t.
Lit cells either stay lit (no recovery: fronts) or go refractory for R steps (pulses).
This is exactly s(t+1) = H( sum_j A_ij s_j(t) - thr + 1/2 ) on resting cells: a Heaviside
neural field on a graph with a one-step delay (see the report).
Compared: 2D lattice (Moore neighbourhood, 8 neighbours) against a random 8-regular graph
(configuration model, same degree), for simple (thr=1) and complex (thr=3) contagion.
"""
import random

def lattice(W):
    nb = []
    for x in range(W):
        for y in range(W):
            nb.append([((x + dx) % W) * W + (y + dy) % W for dx in (-1, 0, 1) for dy in (-1, 0, 1) if (dx, dy) != (0, 0)])
    return nb

def random_regular(n, k, rng):
    # configuration model with local repair: pair stubs at random, then fix self-loops and
    # double edges by random edge swaps (degree-preserving). Result: simple k-regular graph.
    stubs = [i for i in range(n) for _ in range(k)]
    rng.shuffle(stubs)
    edges = [[stubs[i], stubs[i + 1]] for i in range(0, len(stubs), 2)]
    def bad(es):
        seen = set(); out = []
        for idx, (a, b) in enumerate(es):
            key = (min(a, b), max(a, b))
            if a == b or key in seen:
                out.append(idx)
            seen.add(key)
        return out
    for _ in range(200):
        b_idx = bad(edges)
        if not b_idx:
            break
        for idx in b_idx:
            j = rng.randrange(len(edges))
            (a, b), (c, d) = edges[idx], edges[j]
            edges[idx], edges[j] = [a, d], [c, b]
    assert not bad(edges)
    nb = [[] for _ in range(n)]
    for a, b in edges:
        nb[a].append(b); nb[b].append(a)
    return nb

def run(nb, seed, thr, R=None, T=80):
    n = len(nb)
    state = [0] * n          # 0 rest, 1 lit, 2.. refractory
    for i in seed:
        state[i] = 1
    counts = []
    for t in range(T):
        new = list(state)
        for i in range(n):
            s = state[i]
            if s == 0:
                c = sum(1 for j in nb[i] if state[j] == 1)
                if c >= thr:
                    new[i] = 1
            elif R is not None:
                new[i] = s + 1 if s < R + 1 else 0
        state = new
        counts.append(sum(1 for s in state if s == 1))
        if counts[-1] == 0:
            break
    ever = None
    return counts

rng = random.Random(20261109)
W = 61; n = W * W
L = lattice(W)
G = random_regular(n, 8, rng)
c = (W // 2) * W + W // 2
def block(k):
    x0 = W // 2 - k // 2
    return [(x0 + i) * W + (x0 + j) for i in range(k) for j in range(k)]
def ball(nb, centre):
    return [centre] + nb[centre]

print(f"Lattice {W}x{W} (Moore, 8 neighbours) vs random 8-regular graph, n={n}")
for thr in (1, 3):
    print(f" threshold {thr} ({'simple' if thr == 1 else 'complex'} contagion), no recovery")
    for k in (1, 2, 3):
        cl = run(L, block(k), thr, T=40)
        print(f"   lattice, {k}x{k} seed: lit after 5/10/20/30 steps = "
              f"{[cl[i] if i < len(cl) else cl[-1] for i in (4, 9, 19, 29)]}")
    for name, sd in (("one node", [0]), ("node+its 8 neighbours", ball(G, 0))):
        cg = run(G, sd, thr, T=40)
        print(f"   random graph, seed {name}: lit after 5/10/20/30 steps = "
              f"{[cg[i] if i < len(cg) else cg[-1] for i in (4, 9, 19, 29)]}")

# front speed on the lattice: radius (Chebyshev) of the lit set vs time, thr=3, 3x3 seed
state_seed = block(3)
nbL = L
lit = set(state_seed); radius = []
for t in range(20):
    new = set(lit)
    for i in range(n):
        if i not in lit and sum(1 for j in nbL[i] if j in lit) >= 3:
            new.add(i)
    lit = new
    r = max(max(abs(i // W - W // 2), abs(i % W - W // 2)) for i in lit)
    radius.append(r)
print(" lattice, thr=3, 3x3 seed: Chebyshev radius of the lit set at steps 1..10:", radius[:10])

print(" with recovery (refractory R=5): a ring-shaped pulse travels out, the centre recovers")
for thr, sd in ((3, block(3)), (1, block(1))):
    cl = run(L, sd, thr, R=5, T=60)
    print(f"   lattice thr={thr}: lit counts at steps 1..12 = {cl[:12]}; dies out at step {len(cl)}")

def run_pulse(nb, seed, thr, E, R, T=60):
    # lit for E steps (states 1..E), then refractory for R steps, then rest
    n = len(nb); state = [0] * n
    for i in seed:
        state[i] = 1
    counts = []
    for t in range(T):
        new = list(state)
        for i in range(n):
            s = state[i]
            if s == 0:
                if sum(1 for j in nb[i] if 1 <= state[j] <= E) >= thr:
                    new[i] = 1
            else:
                new[i] = s + 1 if s < E + R else 0
        state = new
        counts.append(sum(1 for s in state if 1 <= s <= E))
        if counts[-1] == 0:
            break
    return counts

print(" complex contagion with a lit period E (cells imitate for E steps, then tire for R=5):")
for E in (1, 2, 3):
    for k in (3, 5):
        cl = run_pulse(L, block(k), 3, E, 5)
        print(f"   lattice thr=3, E={E}, {k}x{k} seed: lit counts at steps 5,10,15,20 = "
              f"{[cl[i] if i < len(cl) else 0 for i in (4, 9, 14, 19)]}; lasts {len(cl)} steps")
cg = run_pulse(G, ball(G, 0), 3, 3, 5)
print(f"   random graph thr=3, E=3, seed node+8 neighbours: lasts {len(cg)} steps, max lit {max(cg)}")

# Room that grows outward (Q12) against room that does not: threshold 2, seed = one whole ring.
def funnel(n0, rings, grow):
    off, tot = [], 0
    for k in range(rings):
        off.append(tot); tot += n0 * (grow ** k)
    nb = [[] for _ in range(tot)]
    for k in range(rings):
        nk = n0 * grow ** k
        for j in range(nk):
            i = off[k] + j
            nb[i] += [off[k] + (j + 1) % nk, off[k] + (j - 1) % nk]
            if k + 1 < rings:
                kids = [grow * j + c for c in range(grow)] if grow > 1 else [j]
                for c in kids:
                    nb[i].append(off[k + 1] + c); nb[off[k + 1] + c].append(i)
    return nb, off
print(" room growing outward vs flat, threshold 2, seed = all of ring 3, no recovery:")
for grow, name in ((2, "funnel (ring k has 8*2^k cells)"), (1, "flat cylinder (8 cells per ring)")):
    nb, off = funnel(8, 7, grow)
    seed = list(range(off[3], off[4]))
    n = len(nb); lit = set(seed)
    for t in range(30):
        new = set(lit)
        for i in range(n):
            if i not in lit and sum(1 for j in nb[i] if j in lit) >= 2:
                new.add(i)
        if new == lit:
            break
        lit = new
    rings_lit = [sum(1 for i in range(off[k], off[k + 1] if k + 1 < len(off) else n) if i in lit) for k in range(7)]
    print(f"   {name}: lit cells per ring 0..6 = {rings_lit}")
