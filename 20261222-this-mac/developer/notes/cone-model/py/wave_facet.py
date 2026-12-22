"""The wave facet: a unitary walk of complex amplitudes on the eight octant cells (FORMAL-MODEL.md section 6C).

Cells are the octants, indexed by three bits (4 = x above apex, 2 = y above midpoint, 1 = z above apex).
The cell graph is the 3-cube Q3. The generator is a sum of one-axis terms, so the evolution is a tensor
product of three 2x2 unitaries: U(s) = (x) over axes a of exp(-i s (J_a sigma_x + h_a sigma_z)).
J_a is the coupling that moves amplitude across axis a; h_a is a bias that shifts phase between the two
sides of axis a; s is the moment variable (one slice of time, one unit of depth, or any declared index).
A fact's observed octant masses q are read as a real, non-negative amplitude psi = sqrt(q) (phases declared
zero: stipulation 6C.2), evolved to U psi, and observed again by the Born rule |U psi|^2.
Standard library only. Agent-written 2026-11-07.
"""
import math
import random
from typing import List, Sequence

Vec = List[complex]
Mat = List[List[complex]]


# ---------------------------------------------------------------- one-axis unitary (exact)
def axis_unitary(J: float, h: float, s: float = 1.0) -> Mat:
    """exp(-i s (J sigma_x + h sigma_z)) = cos(w s) I - i sin(w s)/w (J sigma_x + h sigma_z), w = sqrt(J^2 + h^2)."""
    w = math.hypot(J, h)
    if w == 0:
        return [[1, 0], [0, 1]]
    c, sn = math.cos(w * s), math.sin(w * s) / w
    return [[c - 1j * sn * h, -1j * sn * J], [-1j * sn * J, c + 1j * sn * h]]


def kron(A: Mat, B: Mat) -> Mat:
    rb, cb = len(B), len(B[0])
    return [[A[i // rb][j // cb] * B[i % rb][j % cb] for j in range(len(A[0]) * cb)]
            for i in range(len(A) * rb)]


def walk_unitary(params: Sequence[float], s: float = 1.0) -> Mat:
    """params = (Jx, hx, Jy, hy, Jz, hz). Bit 4 is the x axis (most significant), bit 2 is y, bit 1 is z."""
    Jx, hx, Jy, hy, Jz, hz = params
    return kron(kron(axis_unitary(Jx, hx, s), axis_unitary(Jy, hy, s)), axis_unitary(Jz, hz, s))


def matvec(U: Mat, v: Vec) -> Vec:
    return [sum(U[i][j] * v[j] for j in range(len(v))) for i in range(len(U))]


def dagger(U: Mat) -> Mat:
    return [[U[j][i].conjugate() for j in range(len(U))] for i in range(len(U[0]))]


def matmul(A: Mat, B: Mat) -> Mat:
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]


def is_unitary(U: Mat, tol: float = 1e-10) -> bool:
    I = matmul(dagger(U), U)
    n = len(U)
    return all(abs(I[i][j] - (1 if i == j else 0)) < tol for i in range(n) for j in range(n))


# ---------------------------------------------------------------- Born rule and prediction
def amplitude_from_masses(q: Sequence[float]) -> Vec:
    """Stipulation 6C.2: real non-negative amplitudes, psi_i = sqrt(q_i)."""
    return [complex(math.sqrt(max(v, 0.0)), 0.0) for v in q]


def born(psi: Vec) -> List[float]:
    return [abs(a) ** 2 for a in psi]


def predict(q: Sequence[float], params: Sequence[float], s: float = 1.0) -> List[float]:
    return born(matvec(walk_unitary(params, s), amplitude_from_masses(q)))


def hamming_distribution(J: float, s: float, n: int = 3) -> List[float]:
    """Theorem 6C.3: with h = 0 and equal J on every axis, starting at one vertex, the probability of being at
    Hamming distance k after s is C(n,k) cos^{2(n-k)}(J s) sin^{2k}(J s)."""
    c2, s2 = math.cos(J * s) ** 2, math.sin(J * s) ** 2
    return [math.comb(n, k) * c2 ** (n - k) * s2 ** k for k in range(n + 1)]


# ---------------------------------------------------------------- classical per-axis Markov (the 6-parameter comparison)
def axis_stochastic(p01: float, p10: float) -> List[List[float]]:
    """2x2 row-stochastic: row 0 = (1-p01, p01), row 1 = (p10, 1-p10)."""
    return [[1 - p01, p01], [p10, 1 - p10]]


def classical_P(params: Sequence[float]) -> List[List[float]]:
    """params = (p01x, p10x, p01y, p10y, p01z, p10z), each in [0,1]; the joint P is the Kronecker product (independent axes)."""
    a, b, c, d, e, f = [min(max(v, 0.0), 1.0) for v in params]
    return kron(kron(axis_stochastic(a, b), axis_stochastic(c, d)), axis_stochastic(e, f))


def classical_predict(q: Sequence[float], params: Sequence[float]) -> List[float]:
    P = classical_P(params)
    return [sum(q[i] * P[i][j].real for i in range(8)) for j in range(8)]


# ---------------------------------------------------------------- least squares over the six parameters
def sq_err(pairs, f) -> float:
    e = 0.0
    for q0, q1 in pairs:
        y = f(q0)
        e += sum((y[j] - q1[j]) ** 2 for j in range(8))
    return e


def fit(pairs, kind: str = "quantum", restarts: int = 8, iters: int = 400, lr: float = 0.05, seed: int = 0):
    """Minimise squared one-step error over the 6 parameters by finite-difference gradient descent with restarts.
    kind = 'quantum' (J, h per axis) or 'classical' (p01, p10 per axis). Returns (params, error)."""
    rng = random.Random(seed)
    best = (math.inf, None)
    for _ in range(restarts):
        if kind == "quantum":
            th = [rng.uniform(-1.5, 1.5) for _ in range(6)]

            def loss(t):
                return sq_err(pairs, lambda q: predict(q, t))
        else:
            th = [rng.uniform(0.0, 0.5) for _ in range(6)]

            def loss(t):
                return sq_err(pairs, lambda q: classical_predict(q, t))
        cur = loss(th)
        step = lr
        for _ in range(iters):
            g = []
            for k in range(6):
                t2 = th[:]
                t2[k] += 1e-5
                g.append((loss(t2) - cur) / 1e-5)
            gn = math.sqrt(sum(x * x for x in g)) or 1.0
            cand = [th[k] - step * g[k] / gn for k in range(6)]
            if kind == "classical":
                cand = [min(max(v, 0.0), 1.0) for v in cand]
            cl = loss(cand)
            if cl < cur:
                th, cur = cand, cl
                step = min(step * 1.2, 0.5)
            else:
                step *= 0.5
                if step < 1e-7:
                    break
        if cur < best[0]:
            best = (cur, th)
    return best[1], best[0]
