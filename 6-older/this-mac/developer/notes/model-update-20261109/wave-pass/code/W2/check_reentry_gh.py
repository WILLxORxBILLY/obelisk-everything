"""W2 check 3: a wave turning round a hole, in the Greenberg-Hastings excitable medium.
Agent-written 2026-11-09. Standard library only. Run: python3 -E -s -B check_reentry_gh.py

States: 0 rest, 1 excited, 2..R+1 refractory. A resting cell becomes excited when at least
`thr` neighbours are excited; an excited or refractory cell advances one state, R+1 -> 0.
Influence moves exactly one graph step per time step: a strict light cone.
Theorem (ring of n cells, one pulse): circulation persists forever iff n >= R+2 (the wavelength);
here we measure it. Pulse period at a cell = n steps.
"""
def step(state, nbrs, R, thr=1):
    new = []
    for i, s in enumerate(state):
        if s == 0:
            c = 0
            for j in nbrs[i]:
                if state[j] == 1:
                    c += 1
            new.append(1 if c >= thr else 0)
        else:
            new.append(s + 1 if s < R + 1 else 0)
    return new

def excitation_times(state, nbrs, R, cell, T, thr=1):
    times = []
    for t in range(T):
        state = step(state, nbrs, R, thr)
        if state[cell] == 1:
            times.append(t + 1)
        if not any(s == 1 for s in state):
            return times, False
    return times, True

def ring(n):
    return [[(i - 1) % n, (i + 1) % n] for i in range(n)]

R = 6   # refractory states 2..7, so a cell is unavailable for R+1 = 7 steps after excitation
print(f"1. Ring, one pulse, refractory length R={R} (cell busy for R+1={R+1} steps after firing)")
for n in range(4, 13):
    st = [0] * n
    st[0] = 1
    for k in range(1, R + 1):          # refractory tail behind the pulse: unidirectional block
        st[(-k) % n] = min(1 + k, R + 1)
    times, alive = excitation_times(st, ring(n), R, n // 2, 400)
    per = sorted(set(b - a for a, b in zip(times, times[1:])))
    print(f"   n={n:2}: sustained={alive}  periods seen={per}")

print("2. Ring of n=30, m equally spaced pulses (each gap must be at least R+2)")
n = 30
for m in (1, 2, 3, 4, 5):
    st = [0] * n
    gap = n // m
    for p in range(m):
        base = p * gap
        st[base] = 1
        for k in range(1, min(R, gap - 1) + 1):
            st[(base - k) % n] = min(1 + k, R + 1)
    times, alive = excitation_times(st, ring(n), R, 1, 600)
    per = sorted(set(b - a for a, b in zip(times[5:], times[6:])))
    print(f"   m={m}: sustained={alive} periods at a cell={per}")

def square_annulus(W, h):
    # W x W grid, central h x h hole removed, von Neumann neighbours, open outer boundary
    lo = (W - h) // 2
    hole = lambda x, y: lo <= x < lo + h and lo <= y < lo + h
    idx = {}
    for x in range(W):
        for y in range(W):
            if not hole(x, y):
                idx[(x, y)] = len(idx)
    nb = [None] * len(idx)
    for (x, y), i in idx.items():
        nb[i] = [idx[(x + dx, y + dy)] for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)) if (x + dx, y + dy) in idx]
    return idx, nb, lo

print("3. Square annulus 41x41 with an h x h hole; a broken front from the hole to the edge")
W = 41
for h in (1, 3, 5, 7, 9, 13):
    idx, nb, lo = square_annulus(W, h)
    st = [0] * len(idx)
    mid = lo + h // 2
    # excited half-line from the hole's right side to the edge, refractory band below it
    for x in range(lo + h, W):
        st[idx[(x, mid)]] = 1
        for k in range(1, R + 1):
            if (x, mid - k) in idx:
                st[idx[(x, mid - k)]] = min(1 + k, R + 1)
    shortest_loop = 4 * (h + 1)   # cells hugging the hole, 4-connected loop
    cell = idx[(lo - 1, mid)]
    times, alive = excitation_times(st, nb, R, cell, 800)
    per = sorted(set(b - a for a, b in zip(times[3:], times[4:])))
    print(f"   h={h:2}: hugging-loop length {shortest_loop:3}, sustained={alive}, period at hole edge={per}")

print("4. A funnel: ring k has n0*2^k cells (room doubling outward), parent-child links between rings")
for n0 in (4, 8, 12):
    rings = 5
    off, nb = [], []
    tot = 0
    for k in range(rings):
        off.append(tot); tot += n0 * 2 ** k
    nb = [[] for _ in range(tot)]
    for k in range(rings):
        nk = n0 * 2 ** k
        for j in range(nk):
            i = off[k] + j
            nb[i] += [off[k] + (j + 1) % nk, off[k] + (j - 1) % nk]
            if k + 1 < rings:
                for c in (2 * j, 2 * j + 1):
                    nb[i].append(off[k + 1] + c); nb[off[k + 1] + c].append(i)
    st = [0] * tot
    st[off[0]] = 1
    for kk in range(1, min(R, n0 - 1) + 1):
        st[off[0] + (-kk) % n0] = min(1 + kk, R + 1)
    outer = off[rings - 1] + 3
    t_in, alive = excitation_times(list(st), nb, R, off[0] + n0 // 2, 600)
    t_out, _ = excitation_times(list(st), nb, R, outer, 600)
    p_in = sorted(set(b - a for a, b in zip(t_in[3:], t_in[4:])))
    p_out = sorted(set(b - a for a, b in zip(t_out[3:], t_out[4:])))
    print(f"   waist n0={n0:2} (outer ring {n0*2**(rings-1)} cells): sustained={alive}, "
          f"period at waist={p_in}, period at outer ring={p_out}")

print("3b. Same annulus with a longer refractory time, R=12 (wavelength R+2=14)")
R2 = 12
for h in (1, 3, 5, 9):
    idx, nb, lo = square_annulus(W, h)
    st = [0] * len(idx)
    mid = lo + h // 2
    for x in range(lo + h, W):
        st[idx[(x, mid)]] = 1
        for k in range(1, R2 + 1):
            if (x, mid - k) in idx:
                st[idx[(x, mid - k)]] = min(1 + k, R2 + 1)
    cell = idx[(lo - 1, mid)]
    times, alive = excitation_times(st, nb, R2, cell, 800)
    per = sorted(set(b - a for a, b in zip(times[3:], times[4:])))
    print(f"   h={h:2}: hugging-loop length {4*(h+1):3}, sustained={alive}, period at hole edge={per}")
