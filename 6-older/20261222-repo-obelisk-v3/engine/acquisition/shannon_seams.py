"""Ordered finite observation laws and the endpoint-restricted MaxEnt walk."""
from __future__ import annotations

from dataclasses import dataclass
from itertools import combinations

import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack


def _law(masses):
    p = np.asarray(masses, dtype=float)
    if (p.ndim < 2 or not p.size or not np.isfinite(p).all() or (p < 0).any()
            or not np.isclose(p.sum(), 1.0, rtol=0, atol=1e-12)):
        raise ValueError("supply a normalized finite joint table with at least two ordered axes")
    return p / p.sum()


def _marginal(p, kept):
    return p.sum(axis=tuple(i for i in range(p.ndim) if i not in kept))


def _kl(p, q):
    support = p > 0
    if (q[support] <= 0).any():
        raise RuntimeError("the approximation lost positive support")
    return max(0.0, float(p[support] @ (np.log2(p[support]) - np.log2(q[support]))))


@dataclass(frozen=True)
class ContextCut:
    law: np.ndarray
    discarded_bits: float


def context_cut(masses, starts, *, max_loss_bits: float) -> ContextCut:
    """Admit a declared recent-context cut only within its forward KL allowance."""
    p = _law(masses)
    if (len(starts) != p.ndim
            or any(not isinstance(b, (int, np.integer)) or not 0 <= b <= j for j, b in enumerate(starts))):
        raise ValueError("each position needs a zero-based start in [0, position]")
    if not np.isfinite(max_loss_bits) or max_loss_bits < 0:
        raise ValueError("max_loss_bits must be finite and nonnegative")
    reduced = np.ones(p.shape)
    for j, b in enumerate(starts):
        joint = _marginal(p, range(b, j + 1))
        context = joint.sum(axis=-1, keepdims=True)
        conditional = np.divide(joint, context, out=np.full_like(joint, 1 / p.shape[j]), where=context > 0)
        reduced *= conditional.reshape((1,) * b + joint.shape + (1,) * (p.ndim - j - 1))
    loss = _kl(p, reduced)
    if loss > max_loss_bits + 1e-12:  # floating-point slack in bits
        raise ValueError(f"context cut discards {loss:.12g} bits, above {max_loss_bits:.12g}")
    return ContextCut(reduced, loss)


def signed_cell_bits(masses, left: int, right: int, outcome) -> float:
    """Pointwise log likelihood of keeping the left endpoint given the interior."""
    p = _law(masses)
    if not 0 <= left < right < p.ndim:
        raise ValueError("cell endpoints must be ordered axes of the joint table")
    if (len(outcome) != p.ndim
            or any(not isinstance(i, (int, np.integer)) or not 0 <= i < size
                   for i, size in zip(outcome, p.shape))
            or p[tuple(outcome)] <= 0.0):
        raise ValueError("outcome must lie on the positive support of the joint table")

    def log_mass(start, stop):
        return np.log2(_marginal(p, range(start, stop))[tuple(outcome[start:stop])])

    return float(log_mass(left, right + 1) + log_mass(left + 1, right)
                 - log_mass(left, right) - log_mass(left + 1, right + 1))


@dataclass(frozen=True)
class EndpointOrder:
    order: int
    law: np.ndarray
    added_bits: float
    max_marginal_error: float


def _feasible_support(target, groups):
    """Find the feasible face before fitting, including implied structural zeros."""
    support = target > 0
    columns = np.arange(target.size)
    blocks = [csr_matrix((np.ones_like(target), (indices, columns)),
                         shape=(len(masses), len(target))) for indices, masses in groups]
    constraints = vstack(blocks, format="csr")
    rhs = np.concatenate([masses for _, masses in groups])
    while not support.all():
        fit = linprog(support.astype(float), A_eq=constraints, b_eq=rhs, bounds=(0, None), method="highs",
                      options={"primal_feasibility_tolerance": 1e-10, "dual_feasibility_tolerance": 1e-10})
        if not fit.success:
            raise RuntimeError(f"could not identify MaxEnt support: {fit.message}")
        added = (fit.x > 1e-10) & ~support
        if not added.any():
            if float(fit.x[~support].sum()) > 1e-10:
                raise RuntimeError("could not resolve the MaxEnt support at numerical precision")
            break
        support |= added
    return support


def walk_endpoint_orders(masses, *, tolerance: float = 1e-10, max_sweeps: int = 10000) -> list[EndpointOrder]:
    """Fit the nested endpoint MaxEnt laws of Theorem B on a supplied joint table.

    Retains both whole flank marginals at every order. IPF checks the maximum
    marginal residual and raises on nonconvergence. It is a numerical fit.
    """
    p = _law(masses)
    if not np.isfinite(tolerance) or tolerance <= 0 or max_sweeps < 1:
        raise ValueError("fitting tolerance and sweep count must be positive")
    n = p.ndim
    a, b = p.sum(axis=-1, keepdims=True), p.sum(axis=0, keepdims=True)
    middle = a.sum(axis=0, keepdims=True)
    glued = a * np.divide(b, middle, out=np.zeros_like(b), where=middle > 0)
    walk = [EndpointOrder(1, glued, 0.0, 0.0)]
    coordinates = np.indices(p.shape).reshape(n, -1)
    flanks = [tuple(range(n - 1)), tuple(range(1, n))]
    for order in range(2, n):
        # Smaller sets are already marginals of these maximal sets.
        admitted = flanks + [(0, *k, n - 1) for k in combinations(range(1, n - 1), order - 2)]
        groups = [(np.ravel_multi_index(coordinates[list(axes)], tuple(p.shape[i] for i in axes)),
                   _marginal(p, axes).ravel()) for axes in admitted]
        support = _feasible_support(p.ravel(), groups) if (p == 0).any() else np.ones(p.size, dtype=bool)
        law = support.astype(float) / support.sum()
        for _ in range(max_sweeps):
            for indices, wanted in groups:
                actual = np.bincount(indices, weights=law, minlength=len(wanted))
                if ((wanted > 0) & (actual == 0)).any():
                    raise RuntimeError("MaxEnt fitting lost a positive marginal")
                factors = np.divide(wanted, actual, out=np.zeros_like(wanted), where=actual > 0)
                law *= factors[indices]
            error = max(float(np.max(np.abs(
                np.bincount(indices, weights=law, minlength=len(wanted)) - wanted)))
                        for indices, wanted in groups)
            if error <= tolerance:
                break
        else:
            raise RuntimeError(f"order {order} did not meet the marginal tolerance")
        fitted = law.reshape(p.shape)
        walk.append(EndpointOrder(order, fitted, _kl(fitted, walk[-1].law), error))
    walk.append(EndpointOrder(n, p, _kl(p, walk[-1].law), 0.0))
    return walk
