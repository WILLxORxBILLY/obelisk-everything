# as agree_world.py, with less memory: float32 products, distances in chunks
import numpy as np, sys, time
L = int(sys.argv[1]); R = int(sys.argv[2]); seed = int(sys.argv[3])
rng = np.random.default_rng(seed); N = L ** 3
co = np.array(np.unravel_index(np.arange(N), (L, L, L))).T.astype(np.int16)
M = np.eye(N, dtype=np.float32); P = np.eye(N, dtype=bool)
dd = np.abs(co[:, None, :] - co[None, :, :]); dd = np.minimum(dd, L - dd); NEAR = dd.sum(-1) <= int(sys.argv[4]); del dd
def nb(X):
    Y = X.reshape(-1, L, L, L); S = np.zeros_like(Y)
    for ax in (1, 2, 3):
        for s in (1, -1): S += np.roll(Y, s, axis=ax)
    return S.reshape(-1, N)
def rms():
    out = np.empty(N)
    for i in range(0, N, 500):
        d = np.abs(co[i:i+500, None, :] - co[None, :, :]); d = np.minimum(d, L - d); d2 = (d.astype(np.float32) ** 2).sum(-1)
        out[i:i+500] = np.sqrt((d2 * P[i:i+500]).sum(1) / P[i:i+500].sum(1))
    return out
print(f'net {L}^3 = {N} places, seed {seed}'); t0 = time.time()
for r in range(1, R + 1):
    om = M @ nb(M).T; om = (np.fmod(om, 2) > 0.5)
    np.fill_diagonal(om, False); free = np.ones(N, bool); pairs = []
    for u in rng.permutation(N):
        if not free[u]: continue
        c = np.flatnonzero(om[u] & free & NEAR[u])
        if len(c): v = c[rng.integers(len(c))]; free[u] = free[v] = False; pairs.append((u, v))
    del om
    for u, v in pairs:
        s = np.fmod(M[u] + M[v], 2); M[u] = s; M[v] = s; p = P[u] | P[v]; P[u] = p; P[v] = p
    cnt = P.sum(1); rad = rms()
    print(f'{r:3d} met {2*len(pairs):6d} | count mean {cnt.mean():9.1f} | rms size {rad.mean():6.2f} | meaning {M.sum(1).mean():8.1f} | {time.time()-t0:5.0f} s', flush=True)
