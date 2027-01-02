# Pasts that agree, on a start of places in three directions: how do the start things in a past grow with its size?
# Start: one start thing per place of an L x L x L net with no edge (a torus), other to its 6 next places; meanings over GF(2).
# An agreeing world (Pusey's steps 406 and 410): one line per start thing. Each round every line meets at most one partner, the
# meetings are mutual, and only two that are other may meet. If u meets v, u goes on as [u, v] and v as [v, u]; both mean
# t_u + t_v. So no thing has two next things: the past of every tip agrees (Agree.agree_iff). Partners by lot among lawful pairs.
# Measured for every line after each round: the start things in its past (count) and their root-mean-square distance from its own place.
import numpy as np, sys
L = int(sys.argv[1]) if len(sys.argv) > 1 else 12; R = int(sys.argv[2]) if len(sys.argv) > 2 else 12; seed = int(sys.argv[3]) if len(sys.argv) > 3 else 0
rng = np.random.default_rng(seed); N = L ** 3
co = np.array(np.unravel_index(np.arange(N), (L, L, L))).T
d = np.abs(co[:, None, :] - co[None, :, :]); d = np.minimum(d, L - d); D2 = (d ** 2).sum(-1).astype(np.float64)   # squared distance on the torus
M = np.eye(N, dtype=np.uint8)              # meanings of the tips, one row per line
P = np.eye(N, dtype=bool)                  # start things in the past of each tip
def nb(X):                                 # for each row: how many of its places are next to each place, mod 2
    Y = X.reshape(-1, L, L, L); S = np.zeros_like(Y)
    for ax in (1, 2, 3):
        for s in (1, -1): S ^= np.roll(Y, s, axis=ax)
    return S.reshape(-1, N)
print(f'net {L}^3 = {N} places, seed {seed}')
print('round | lines that met | start things in a past: mean, median | root-mean-square size: mean | places a meaning holds, mean')
for r in range(1, R + 1):
    om = (M.astype(np.float32) @ nb(M).T.astype(np.float32)).astype(np.int64) & 1
    free = np.ones(N, bool); pairs = []
    for u in rng.permutation(N):
        if not free[u]: continue
        c = np.nonzero(om[u].astype(bool) & free)[0]; c = c[c != u]
        if len(c): v = rng.choice(c); free[u] = free[v] = False; pairs.append((u, v))
    for u, v in pairs:
        s = M[u] ^ M[v]; M[u] = s; M[v] = s.copy(); p = P[u] | P[v]; P[u] = p; P[v] = p.copy()
    cnt = P.sum(1); rad = np.sqrt((D2 * P).sum(1) / cnt)
    print(f'{r:5d} | {2*len(pairs):5d} | {cnt.mean():9.1f} {np.median(cnt):7.0f} | {rad.mean():6.2f} | {M.sum(1).mean():7.1f}', flush=True)
