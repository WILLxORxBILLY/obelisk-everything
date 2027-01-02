# Same model as readings_check.py; larger worlds, to place the edge. Reports the mean block size of a cell and the share of
# the world in the largest block.
import numpy as np, sys
from concurrent.futures import ProcessPoolExecutor
sys.path.insert(0, '.')
import readings_check as rc
def run2(args):
    N, r, seed = args
    rng = np.random.default_rng(seed)
    T = np.zeros((N, 2*N), dtype=np.uint8); T[np.arange(N), 2*np.arange(N)+1] = 1
    fl = int(np.floor(r)); fr = r - fl
    for _ in range(12*N):
        a, b = rng.choice(N, 2, replace=False); M = rc.MATS[rng.integers(720)]
        cols = [2*a, 2*a+1, 2*b, 2*b+1]
        T[:, cols] = (T[:, cols] @ M) % 2
        for _ in range(fl + (rng.random() < fr)):
            c = rng.integers(N); px, pz = [(1,0),(1,1),(0,1)][rng.integers(3)]
            anti = (T[:, 2*c] & pz) ^ (T[:, 2*c+1] & px)
            idx = np.nonzero(anti)[0]
            if idx.size:
                k = idx[0]; T[idx[1:]] ^= T[k]; T[k] = 0; T[k, 2*c] = px; T[k, 2*c+1] = pz
    A = T.copy(); row = 0
    for col in range(2*N):
        piv = np.nonzero(A[row:, col])[0]
        if piv.size == 0: continue
        p = row + piv[0]
        if p != row: A[[row, p]] = A[[p, row]]
        hit = np.nonzero(A[:, col])[0]; hit = hit[hit != row]
        A[hit] ^= A[row]; row += 1
        if row == N: break
    parent = list(range(N))
    def find(x):
        while parent[x] != x: parent[x] = parent[parent[x]]; x = parent[x]
        return x
    q = (A[:, 0::2] | A[:, 1::2])
    for i in range(N):
        s = np.nonzero(q[i])[0]
        for j in s[1:]:
            ra, rb = find(s[0]), find(j)
            if ra != rb: parent[ra] = rb
    roots = np.array([find(i) for i in range(N)])
    _, inv, cnt = np.unique(roots, return_inverse=True, return_counts=True)
    return cnt[inv].mean(), cnt.max() / N
if __name__ == '__main__':
    plan = [(128,16),(256,16),(512,16),(1024,8)]; rs = [1.0, 1.1, 1.2, 1.3, 1.4, 1.5]
    jobs = [(N, r, 7000000 + 1000*N + 100*int(round(10*r)) + s) for r in rs for N, n in plan for s in range(n)]
    jobs.sort(key=lambda j: -j[0])
    with ProcessPoolExecutor() as ex: res = list(ex.map(run2, jobs, chunksize=1))
    out = {}
    for (N, r, s), v in zip(jobs, res): out.setdefault((r, N), []).append(v)
    print("mean block size of a cell / share of the world in the largest block; runs: " + ", ".join("N=%d: %d" % p for p in plan) + "; 12 N meetings")
    print("r     " + "".join("N=%-14d" % N for N, _ in plan))
    for r in rs:
        print("%-5s " % r + "".join("%-16s" % ("%.1f / %.3f" % (np.mean([v[0] for v in out[(r,N)]]), np.mean([v[1] for v in out[(r,N)]]))) for N, _ in plan))
