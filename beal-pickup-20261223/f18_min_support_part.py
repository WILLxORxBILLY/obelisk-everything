"""Section 48, parallel part: the determinant test of f18_min_support.py for the m-sets S in 0..2m that start with one of the
given prefixes (a prefix is a or a:b = the smallest, or the two smallest, counts).  Usage: f18_min_support_part.py m P1,P2,..
(the parts below cover every m-set exactly once)"""
import sys, itertools, math, time
import numpy as np
from f18_min_support import batched_det_mod, exact_det, PRIMES
from f18_process import laws_int
m = int(sys.argv[1]); As = [tuple(int(x) for x in a.split(":")) for a in sys.argv[2].split(",")]
T = 2 * m; L = laws_int(m, T); p = PRIMES[0]
tau = [math.prod(2 ** i - 1 for i in range(j + 1, m + 1)) for j in range(m + 1)]
tau_p = np.array([x % p for x in tau], dtype=np.int64); cols_p = np.array([[x % p for x in L[t]] for t in range(T + 1)], dtype=np.int64)
zeros = []; count = 0; t0 = time.time()
for a in As:
    it = (a + rest for rest in itertools.combinations(range(a[-1] + 1, T + 1), m - len(a)))
    while True:
        block = list(itertools.islice(it, 20000))
        if not block: break
        chunk = np.array(block, dtype=np.int64); count += len(block)
        Ms = np.empty((len(chunk), m + 1, m + 1), dtype=np.int64); Ms[:, :, 0] = tau_p[None, :]
        Ms[:, :, 1:] = np.transpose(cols_p[chunk], (0, 2, 1))
        d = batched_det_mod(Ms, p)
        zeros += [tuple(int(x) for x in chunk[i]) for i in np.nonzero(d == 0)[0]]
exact = [S for S in zeros if exact_det([[tau[j]] + [L[t][j] for t in S] for j in range(m + 1)]) == 0]
print(f"m={m} smallest count in {As}: {count} sets; zero mod p: {len(zeros)}; exact zeros: {exact} [{time.time() - t0:.0f}s]", flush=True)
