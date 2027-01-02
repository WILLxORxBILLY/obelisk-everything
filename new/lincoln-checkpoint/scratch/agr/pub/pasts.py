# Pasts that agree, on a start of places in three directions (round 59, Lincoln session). Own code; numpy.
# Start: one start thing per place of an L x L x L net with no edge (a torus), other to its 6 next places; meanings over GF(2).
# An agreeing world (steps 406, 410): one line per start thing. Each round every line meets at most one partner, meetings are
# mutual, and only two that are other may meet. If u meets v, u goes on as [u, v] and v as [v, u]; both mean t_u + t_v.
# So no thing has two next things: every past agrees (Agree.agree_iff). Partners by lot among those allowed.
# Rule "meaning": any two that are other may meet (the rule reads meanings only, decision 4).
# Rule "next":    only lines whose start places are next to each other may meet. That reads which start thing a line began at,
#                 that is, a place: a name (steps 414, 422).
# Rule "overlap": any two that are other may meet, and each takes, of those allowed and free, one whose meaning shares the most places
#                 with its own. That reads meanings only (decision 4), but looks at other things than the pair (the company, which P2 forbids).
# Rule "half":    any two that are other may meet if their meanings share at least half the places of the smaller one; partners by lot.
#                 That is decided by the pair alone (P2 allows it) and reads meanings only.
# Rule "company": any two that are other may meet, and each takes, of those allowed and free, one that is other to the most of the
#                 same lines as itself. That reads only the table of comparisons, which turns keep (no names, no places), but it looks at
#                 other things than the pair: the company, which P2 forbids and the weaker reading of decision 3 allows.
# ("overlap" and "half" count shared places of meanings; a turn changes that count, so they read which meanings are places: controls.)
# Filled: the count over the number of places in a ball of the same root-mean-square size (radius sqrt(5/3) times it) round its middle.
# For every line after each round: the start things in its past (count) and their root-mean-square distance from its own place (size).
# D = log(count ratio) / log(size ratio) between rounds: how the count goes with the size. 3 is a full ball in three directions.
import numpy as np, sys
rule, L, R, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
rng = np.random.default_rng(seed); N = L ** 3
co = np.array(np.unravel_index(np.arange(N), (L, L, L))).T.astype(np.int16)
M = np.eye(N, dtype=np.float32); P = np.eye(N, dtype=bool)
if rule == 'next':
    dd = np.abs(co[:, None, :] - co[None, :, :]); dd = np.minimum(dd, L - dd); NEAR = dd.sum(-1) == 1; del dd
def nb(X):
    Y = X.reshape(-1, L, L, L); S = np.zeros_like(Y)
    for ax in (1, 2, 3):
        for s in (1, -1): S += np.roll(Y, s, axis=ax)
    return S.reshape(-1, N)
def size():
    """root-mean-square distance of the past from the line's own place, and from the past's own middle"""
    out = np.empty(N); mid = np.empty(N)
    for i in range(0, N, 256):
        d = (co[None, :, :] - co[i:i+256, None, :]).astype(np.float32); d = (d + L / 2) % L - L / 2      # shortest way round the torus
        w = P[i:i+256].astype(np.float32)[:, :, None]; n = w.sum(1)
        m = (d * w).sum(1) / n; out[i:i+256] = np.sqrt(((d ** 2) * w).sum((1, 2)) / n[:, 0])
        mid[i:i+256] = np.sqrt((((d - m[:, None, :]) ** 2) * w).sum((1, 2)) / n[:, 0])
    return out, mid
print(f'rule {rule}, net {L}^3 = {N} places, seed {seed}. The size of a whole net would be {np.sqrt(3 * (L * L - 1) / 12 if L % 2 else 3 * (L * L + 2) / 12):.2f}')
print('round | lines that met | count: mean | size from own place, from own middle: mean | filled | count ratio; D by own place, D by own middle')
last = None
for r in range(1, R + 1):
    om = M @ nb(M).T; om = (np.fmod(om, 2) > 0.5); np.fill_diagonal(om, False)
    if rule == 'next': om &= NEAR
    if rule == 'company': ov = om.astype(np.float32) @ om.astype(np.float32)
    if rule in ('overlap', 'half'): ov = M @ M.T
    if rule == 'half':                       # decided by the pair alone: allowed if other and the meanings share at least half of the smaller one
        sz_ = M.sum(1); mn = np.minimum(sz_[:, None], sz_[None, :]); om &= (2 * ov >= mn) | (mn <= 2)
    free = np.ones(N, bool); pairs = []
    for u in rng.permutation(N):
        if not free[u]: continue
        c = np.flatnonzero(om[u] & free)
        if len(c):
            if rule in ('overlap', 'company'): o = ov[u, c]; c = c[o == o.max()]
            v = c[rng.integers(len(c))]; free[u] = free[v] = False; pairs.append((u, v))
    if rule in ('overlap', 'half', 'company'): del ov
    del om
    for u, v in pairs:
        s = np.fmod(M[u] + M[v], 2); M[u] = s; M[v] = s; p = P[u] | P[v]; P[u] = p; P[v] = p
    a, b = size(); cnt, sz, md = P.sum(1).mean(), a.mean(), b.mean()
    tail = f'{cnt/last[0]:.3f}; {np.log(cnt/last[0])/np.log(sz/last[1]):.2f} {np.log(cnt/last[0])/np.log(md/last[2]):.2f}' if last else ''
    fill = np.mean(P.sum(1) / np.maximum(1.0, 4 / 3 * np.pi * (np.sqrt(5 / 3) * b) ** 3))
    print(f'{r:5d} | {2*len(pairs):6d} | {cnt:9.1f} | {sz:6.2f} {md:6.2f} | {fill:5.2f} | {tail}', flush=True); last = (cnt, sz, md)
