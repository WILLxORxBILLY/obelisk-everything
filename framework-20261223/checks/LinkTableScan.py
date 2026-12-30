"""Step 130's table on a net of places (steps 158, 160), by numbers. Agent-written, Dec 30, 2026 (Maldacena session).
n places on a ring. A start item, weight w, joins each two next neighbours. A thing is a link i-j; links i-k and k-j make i-j, in two orders.
P(i,j) = w S(i,j) + 2 sum_k P(i,k) P(k,j), i other than j: the least solution, by adding up from 0.
Prints: the edge (greatest w with a finite total), the table's least value there, the least value of E = 1 - 4P there,
and the w at which lines whose ends may meet run away (greatest value of 4P reaches 1)."""
import numpy as np
def table(P):
    n = len(P); L = [(i, j) for i in range(n) for j in range(i)]; ix = {l: a for a, l in enumerate(L)}; M = np.eye(len(L))
    for (i, j), a in ix.items():
        for k in range(n):
            if k not in (i, j):
                M[a, ix[max(i, k), min(i, k)]] -= 2 * P[j, k]; M[a, ix[max(j, k), min(j, k)]] -= 2 * P[i, k]
    return M
def solve(S, w, rounds=6000):
    P = np.zeros_like(S)
    for _ in range(rounds):
        N = w * S + 2 * P @ P; np.fill_diagonal(N, 0)
        if N.max() > 5: return None
        if abs(N - P).max() < 1e-10: return N
        P = N
    return None
def half(good, a, b, times):
    for _ in range(times):
        m = (a + b) / 2
        if good(m): a = m
        else: b = m
    return a
g = np.random.default_rng(1); ok = True; last = 1
for n in (3, 6, 12, 24):
    S = np.array([[1. if (i - j) % n in (1, n - 1) else 0. for j in range(n)] for i in range(n)])
    edge = half(lambda w: solve(S, w) is not None, 0., 1., 20); P = solve(S, edge); M = table(P); E = np.eye(n) - 4 * P
    f = g.normal(size=(n, n)); f = f + f.T; np.fill_diagonal(f, 0); v = np.array([f[i, j] for i in range(n) for j in range(i)])
    form = abs(v @ M @ v - np.trace(f @ E @ f) / 2); least = np.linalg.eigvalsh(M)[0]; e = np.linalg.eigvalsh(E)[0]
    lines = half(lambda w: 4 * np.linalg.eigvalsh(solve(S, w))[-1] < 1, 0., edge, 16)
    ok &= form < 1e-9 and 0 <= least < 0.01 and e < 0 and lines < edge < last; last = edge
    print(f"{n:3d} places: edge w = {edge:.4f}; least value of the table there {least:+.4f}, of E {e:+.4f}; lines run away from w = {lines:.4f}; form of the table against trace of f E f / 2: {form:.0e}")
print(f"no end: pi^2/128 = {np.pi ** 2 / 128:.4f} (step 158)"); print("as proved" if ok else "NOT as proved")
