"""Scalar-access pivoted acquisition of T or eta I-T.

The exact-arithmetic theorem is in 2031/certified-boundary-acquisition.md.
Floating-point diagnostics here are not rigorous interval certificates.
No evaluator, matrix, geometry, rank or group menu enters the learner.
"""
from __future__ import annotations

import math
import time

import numpy as np

VERSION = "complement-acquisition-development-v1"
PIVOT_TOLERANCE = 1e-10
NEGATIVE_TOLERANCE = 1e-9


def acquire(n, probe, *, eta=0.9, budgets=(48, 96, 192, 300),
            complement=True, policy="maxdiag", rng=None):
    """Nested snapshots at completed-column boundaries, charged actual reads.

    Budgets are caps, not instructions to waste unused measurements. An early
    numerical stop retains its residual; it is never labelled exact recovery.
    Unknown callback exceptions propagate. Nonfinite scalars and numerical
    inconsistencies produce failed snapshots, preserving the consumed ledger.
    """
    budgets = tuple(budgets)
    if (n < 1 or not 0 < eta < 1 or not budgets or
            tuple(sorted(set(budgets))) != budgets or
            min(budgets) < n or max(budgets) > n*(n+1)//2 or
            policy not in ("maxdiag", "random") or
            (policy == "random" and rng is None)):
        raise ValueError("invalid acquisition settings")
    started = time.perf_counter()
    observed, transcript, snapshots, pivots = {}, [], {}, []
    q = np.zeros((n, n))
    factors = []
    failure = None
    numerical_stop = False
    pending = None

    def read(i, j):
        key = (min(i, j), max(i, j))
        if key not in observed:
            y = float(probe(*key))
            transcript.append(dict(i=key[0], j=key[1],
                                   y=y if np.isfinite(y) else None,
                                   read=len(transcript)+1))
            if not np.isfinite(y):
                raise ArithmeticError("nonfinite scalar response")
            observed[key] = y
        y = observed[key]
        return eta * (i == j) - y if complement else y

    try:
        diagonal = np.array([read(i, i) for i in range(n)])
        if np.any(diagonal < -NEGATIVE_TOLERANCE) or np.any(diagonal > eta+NEGATIVE_TOLERANCE):
            raise ArithmeticError("diagonal outside declared PSD spectral domain")
        for budget in budgets:
            while True:
                rho = diagonal - np.diag(q)
                if not np.isfinite(rho).all() or rho.min() < -NEGATIVE_TOLERANCE:
                    raise ArithmeticError("negative/nonfinite residual diagonal")
                if rho.max() <= PIVOT_TOLERANCE:
                    numerical_stop = True
                    break
                if pending is None:
                    available = np.flatnonzero(rho > PIVOT_TOLERANCE)
                    pending = (int(np.argmax(rho)) if policy == "maxdiag"
                               else int(rng.choice(available)))
                p = pending
                needed = sum((min(i, p), max(i, p)) not in observed for i in range(n))
                if len(transcript) + needed > budget:
                    break
                column = np.array([read(i, p) for i in range(n)])
                v = column - q[:, p]
                f = v / math.sqrt(rho[p])
                proposal = q + np.outer(f, f)
                if not np.isfinite(proposal).all():
                    raise ArithmeticError("nonfinite Cholesky update")
                # Check only learner-available constraints. Do not project a
                # failed fit into validity or consult any unmeasured entry.
                if max(abs(proposal[i, j] - (eta*(i == j)-y if complement else y))
                       for (i, j), y in observed.items() if i in pivots+[p] or j in pivots+[p]) > NEGATIVE_TOLERANCE:
                    raise ArithmeticError("measured pivot columns no longer interpolate")
                q = proposal
                factors.append(f)
                pivots.append(p)
                pending = None
            rho = diagonal - np.diag(q)
            matrix = eta*np.eye(n)-q if complement else q.copy()
            eig = np.linalg.eigvalsh(matrix)
            if eig[0] < -NEGATIVE_TOLERANCE or eig[-1] > eta+NEGATIVE_TOLERANCE:
                raise ArithmeticError("prediction outside declared spectral domain")
            snapshots[budget] = dict(matrix=matrix.copy(), reads=len(transcript),
                pivots=pivots[:], residual_diagonal=rho.copy(),
                residual_trace=float(rho.sum()), numerical_stop=numerical_stop,
                numerical_certificate=False,
                bound_status="exact-model formula evaluated in floating point; evaluator audited",
                observed=dict(observed), factor=np.column_stack(factors) if factors else np.zeros((n, 0)))
    except ArithmeticError as exc:
        failure = str(exc)
    for budget in budgets:
        if budget not in snapshots:
            snapshots[budget] = dict(matrix=None, reads=len(transcript),
                observed=dict(observed), failure=failure, numerical_certificate=False)
    return dict(version=VERSION, complement=complement, policy=policy,
                transcript=transcript, snapshots=snapshots, failure=failure,
                seconds=time.perf_counter()-started)


def entropy_error_bound(residual_diagonal, group, eta=0.9):
    """Exact-model h and absolute joint-excess bound; NOT a float proof."""
    return float(np.maximum(np.asarray(residual_diagonal)[list(group)], 0).sum()
                 / (2*(1-eta)*math.log(2)))
