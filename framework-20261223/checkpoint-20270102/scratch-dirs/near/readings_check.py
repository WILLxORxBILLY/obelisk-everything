# My own recount of Finster's readings.py (which I have not seen). Model as Finster states it:
# N cells (one qubit each: three ways X, Y, Z); each meeting = two cells drawn blindly and one of the 720 shuffles
# (Sp(4,2), the 2-qubit Cliffords up to signs) drawn blindly; r readings of a random way (X, Y or Z) of a random cell
# per meeting (floor(r) plus one more with chance frac(r)); 24 meetings per cell (12 N meetings); start: all cells sure of Z.
# Measure: the block of a cell in the finest split of S into parts that share nothing (matroid components of the
# tableau in reduced row form, x and z of one cell joined). Report the mean over cells of its block size.
import numpy as np, sys
from concurrent.futures import ProcessPoolExecutor
Om = np.array([[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]], dtype=np.int64)
allm = ((np.arange(1<<16)[:,None] >> np.arange(16)[None,:]) & 1).reshape(-1,4,4)
ok = np.all((np.einsum('nij,jk,nlk->nil', allm, Om, allm) % 2) == Om, axis=(1,2))
MATS = allm[ok].astype(np.uint8); assert len(MATS) == 720
def run(args):
    N, r, seed = args
    rng = np.random.default_rng(seed)
    T = np.zeros((N, 2*N), dtype=np.uint8); T[np.arange(N), 2*np.arange(N)+1] = 1
    fl = int(np.floor(r)); fr = r - fl
    for _ in range(12*N):
        a, b = rng.choice(N, 2, replace=False); M = MATS[rng.integers(720)]
        cols = [2*a, 2*a+1, 2*b, 2*b+1]
        T[:, cols] = (T[:, cols] @ M) % 2
        for _ in range(fl + (rng.random() < fr)):
            c = rng.integers(N); px, pz = [(1,0),(1,1),(0,1)][rng.integers(3)]
            anti = (T[:, 2*c] & pz) ^ (T[:, 2*c+1] & px)
            idx = np.nonzero(anti)[0]
            if idx.size:
                k = idx[0]; T[idx[1:]] ^= T[k]; T[k] = 0; T[k, 2*c] = px; T[k, 2*c+1] = pz
    # reduced row form
    A = T.copy(); row = 0
    for col in range(2*N):
        piv = np.nonzero(A[row:, col])[0]
        if piv.size == 0: continue
        p = row + piv[0]
        if p != row: A[[row, p]] = A[[p, row]]
        hit = np.nonzero(A[:, col])[0]; hit = hit[hit != row]
        A[hit] ^= A[row]; row += 1
        if row == N: break
    assert row == N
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
    size = cnt[inv]
    return size.mean(), np.median(size)
if __name__ == '__main__':
    Ns = [32, 64, 128, 256]; rs = [0.0, 0.8, 1.0, 1.1, 1.2, 1.3, 1.5, 2.0]; runs = 16
    jobs = [(N, r, 1000*N + 100*int(round(10*r)) + s) for r in rs for N in Ns for s in range(runs)]
    with ProcessPoolExecutor() as ex: res = list(ex.map(run, jobs, chunksize=1))
    out = {}
    for (N, r, s), v in zip(jobs, res): out.setdefault((r, N), []).append(v)
    print("mean over cells of the size of its block (median in brackets); %d runs each; 12 N meetings" % runs)
    print("r     " + "".join("N=%-12d" % N for N in Ns))
    for r in rs:
        print("%-5s " % r + "".join("%-14s" % ("%.1f (%.1f)" % (np.mean([v[0] for v in out[(r,N)]]), np.mean([v[1] for v in out[(r,N)]]))) for N in Ns))
