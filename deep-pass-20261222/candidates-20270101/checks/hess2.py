import numpy as np
from fastgauss import build, rotate, gm2
M = 6; part = (2, 2, 2)
maj, pairs, pp, apply = build(M)
def gg(a, b, v): return apply(a, apply(b, v))
def dimer_state(dimers, rng):
    v = rng.normal(size=2**M) + 1j * rng.normal(size=2**M)
    for _ in range(3):
        for a, b in dimers:
            v = (v + 1j * gg(a, b, v)) / 2   # project onto i g_a g_b = +1
    return v / np.linalg.norm(v)
A = [0, 1, 2, 3]; B = [4, 5, 6, 7]; C = [8, 9, 10, 11]
cases = {
 'two triangles': [(A[0], B[0]), (B[1], C[0]), (C[1], A[1]), (A[2], B[2]), (B[3], C[2]), (C[3], A[3])],
 'triangle + AB Bell + C local': [(A[0], B[0]), (B[1], C[0]), (C[1], A[1]), (A[2], B[2]), (A[3], B[3]), (C[2], C[3])],
 'AB, BC, CA Bell pairs': [(A[0], B[0]), (A[1], B[1]), (B[2], C[0]), (B[3], C[1]), (C[2], A[2]), (C[3], A[3])],
 'three local + one triangle-free (control: product)': [(A[0], A[1]), (A[2], A[3]), (B[0], B[1]), (B[2], B[3]), (C[0], C[1]), (C[2], C[3])],
}
rng = np.random.default_rng(5)
n = len(pairs); eps = 1e-3
for name, dims in cases.items():
    v0 = dimer_state(dims, rng)
    # check it is an eigenvector of all listed dimers
    res = max(np.linalg.norm(1j * gg(a, b, v0) - v0) for a, b in dims)
    f = lambda th: gm2(rotate(v0, th, pp), part)
    f0 = f(np.zeros(n)); E = np.eye(n) * eps
    grad = np.array([(f(E[i]) - f(-E[i])) / (2 * eps) for i in range(n)])
    fp = np.array([f(E[i]) for i in range(n)]); fm = np.array([f(-E[i]) for i in range(n)])
    H = np.zeros((n, n))
    for i in range(n):
        H[i, i] = (fp[i] - 2 * f0 + fm[i]) / eps**2
        for j in range(i + 1, n):
            H[i, j] = H[j, i] = (f(E[i] + E[j]) - f(E[i] - E[j]) - f(-E[i] + E[j]) + f(-E[i] - E[j])) / (4 * eps**2)
    w, V = np.linalg.eigh(H)
    print('%-44s eig-residual %.1e GM2 %.2e |grad| %.2e Hessian min %.5f max %.5f #neg %d' % (name, res, f0, np.linalg.norm(grad), w[0], w[-1], (w < -1e-4).sum()), flush=True)
    if w[0] < -1e-4:
        d = V[:, 0]
        for t in (0.02, 0.05, 0.1, 0.2):
            print('    along most negative direction t=%.2f GM2 %.8f' % (t, f(t * d)), flush=True)
