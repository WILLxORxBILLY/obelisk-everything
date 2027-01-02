"""The finite ghost model.

A finite space with an indefinite length G (G Hermitian, G^2 = 1). Krein adjoint: A+ = G A^H G.
Probability rule (Bateman-Turok, arXiv:2607.00096, eq. 6): Prob(A) = tr(A+ A).

decide(generators, G) closes the generators into an algebra (sums, products, adjoints, identity)
and returns one of two certificates:
  POSITIVE  a ghost parity kappa that commutes with a full reductive part B of the algebra, with
            the rest J null: so every process is "ghost symmetric + null".
  NEGATIVE  an explicit process A in the algebra with tr(A+ A) < 0.
"""
import itertools
import numpy as np

TOL = 1e-8
I2 = np.eye(2, dtype=complex)
X = np.array([[0, 1], [1, 0]], complex)
Y = np.array([[0, -1j], [1j, 0]])
Z = np.diag([1, -1]).astype(complex)
PAULI = {(0, 0): I2, (1, 0): X, (0, 1): Z, (1, 1): Y}

def adj(A, G): return G @ A.conj().T @ G
def prob(A, G): return np.trace(adj(A, G) @ A).real
def B(u, v): return sum(a * d + b * c for (a, b), (c, d) in zip(u, v)) % 2
def word(w):
    M = np.eye(1, dtype=complex)
    for c in w: M = np.kron(M, PAULI[c])
    return M
def words(n): return list(itertools.product([(0, 0), (1, 0), (0, 1), (1, 1)], repeat=n))

def _basis(mats, N):
    """Orthonormal basis (ordinary inner product) of the span."""
    M = np.array([m.reshape(-1) for m in mats])
    u, s, vh = np.linalg.svd(M, full_matrices=False)
    return [v.reshape(N, N) for v in vh[s > 1e-9 * max(1, s[0])]]

def algebra(gens, G):
    N = len(G)
    b = _basis([np.eye(N, dtype=complex)] + [g for A in gens for g in (A / np.linalg.norm(A), adj(A, G) / np.linalg.norm(A))], N)
    while True:
        nb = _basis(b + [p @ q for p in b for q in b], N)
        if len(nb) == len(b): return nb
        b = nb

def decide(gens, G, seed=0):
    N = len(G); rng = np.random.default_rng(seed)
    b = algebra(gens, G)
    M = np.array([[np.trace(adj(p, G) @ q) for q in b] for p in b]); M = (M + M.conj().T) / 2
    ev, U = np.linalg.eigh(M)
    if ev[0] < -TOL:
        A = sum(c * p for c, p in zip(U[:, 0], b))
        return dict(verdict='NEGATIVE', witness=A, prob=prob(A, G), dim=len(b))
    dimJ = int((ev < TOL).sum())
    # self-adjoint spectral idempotents of a generic self-adjoint element
    h = sum(c * p for c, p in zip(rng.normal(size=len(b)) + 1j * rng.normal(size=len(b)), b)); h = h + adj(h, G)
    lam, V = np.linalg.eig(h)
    order = np.argsort(lam.real); groups = []
    for i in order:
        if groups and abs(lam[i] - lam[groups[-1][-1]]) < 1e-3: groups[-1].append(i)
        else: groups.append([i])
    vals = [np.mean(lam[g]).real for g in groups]; es = []
    for g, v in zip(groups, vals):                       # Riesz idempotent, a polynomial in h
        E = _riesz(h, v, min([abs(v - w) for w in vals if w != v] + [1.0]) / 2)
        es.append(E)
    # classes of equivalent idempotents, linked by isometries inside the algebra
    left = list(range(len(es))); kappa = np.zeros((N, N), complex); units = []
    while left:
        i = left.pop(0); e = es[i]; vs = [e]
        for j in left[:]:
            a = sum(c * p for c, p in zip(rng.normal(size=len(b)), b)); x = es[j] @ a @ e
            c = np.trace(adj(x, G) @ x).real / np.trace(e).real
            if c < 1e-7: continue
            n = adj(x, G) @ x / c - e                    # nilpotent
            r = e.copy(); t = e.copy(); co = 1.0         # (e+n)^(-1/2)
            for k in range(1, N + 1):
                co *= (-0.5 - (k - 1)) / k; t = t @ n; r = r + co * t
            vs.append(x @ r / np.sqrt(c)); left.remove(j)
        # any ghost parity on the range of e, copied along the isometries
        q, s, _ = np.linalg.svd(e); W = q[:, s > 1e-6]
        H = W.conj().T @ G @ W; d, R = np.linalg.eigh((H + H.conj().T) / 2)
        Wd = W @ R; ki = Wd @ np.diag(1 / np.abs(d)) @ Wd.conj().T @ G @ e
        kappa += sum(v @ ki @ adj(v, G) for v in vs)
        units += [v @ adj(w, G) for v in vs for w in vs]
    pos = np.linalg.eigvalsh((G @ kappa + (G @ kappa).conj().T) / 2).min()
    err = max(np.linalg.norm(kappa @ kappa - np.eye(N)), np.linalg.norm(G @ kappa - (G @ kappa).conj().T),
              max(np.linalg.norm(kappa @ u - u @ kappa) for u in units), abs(len(units) + dimJ - len(b)))
    return dict(verdict='POSITIVE', kappa=kappa, dim=len(b), null=dimJ, pos=pos, err=err, units=units)

def _riesz(h, c, r, n=64):
    N = len(h); P = np.zeros((N, N), complex)
    for k in range(n):
        z = r * np.exp(2j * np.pi * (k + .5) / n)
        P += z * np.linalg.inv((c + z) * np.eye(N) - h) / n
    for _ in range(3): P = 3 * P @ P - 2 * P @ P @ P
    return P
