"""Mechanical learning bench v0: development-only numerical instrument.

No HDF5 reader or confirmatory runner is supplied here: archive mechanics and
calibration gates must be approved before any real-world learning run. Learners
accept only a scalar callback and a transcript, never a mechanical evaluator.
"""
from __future__ import annotations

import hashlib
import itertools
import math
import time
from dataclasses import asdict, dataclass
from typing import Callable

import numpy as np
from scipy.linalg import null_space
from scipy.optimize import minimize

VERSION = "mechanical-bench-v0-development-2-ipf"
ETA = 0.9
ZETA = 1e-6
BUDGETS = (48, 96, 192)


def seed(packing: str, purpose: str, method: str = "") -> int:
    text = f"mechanical-bench-v0|2026111707|{packing}|{purpose}|{method}"
    return int.from_bytes(hashlib.sha256(text.encode()).digest(), "big")


def splits(ids=range(8000, 8100)) -> dict[str, list[int]]:
    ordered = sorted(ids, key=lambda p: hashlib.sha256(
        f"mechanical-bench-v0|2026111707|split|{p}".encode()).digest())
    return dict(development=ordered[:40], calibration=ordered[40:60], test=ordered[60:])


def pairs(n: int) -> list[tuple[int, int]]:
    return list(itertools.combinations(range(n), 2))


class NumericalFailure(RuntimeError):
    def __init__(self, message, attempts=()):
        super().__init__(message)
        self.attempts = list(attempts)


class TrajectoryFailure(RuntimeError):
    """Unexpected failure with the exact journal accumulated before the exception."""
    def __init__(self, message, trajectory):
        super().__init__(message)
        self.trajectory = trajectory


@dataclass(frozen=True)
class SolverConfig:
    # Development candidates only; freeze after conditioning/real-state checks.
    primal_tolerance: float = 1e-8
    stationarity_tolerance: float = 1e-7
    max_iterations: int = 2000  # IPF sweeps per first attempt
    attempts: int = 2


def certificate(sigma, observed, n, config=SolverConfig()):
    sigma = np.asarray(sigma, dtype=float)
    if sigma.shape != (n, n) or not np.isfinite(sigma).all():
        raise NumericalFailure("nonfinite or wrong-shaped covariance")
    if not np.allclose(sigma, sigma.T, atol=1e-12, rtol=0):
        raise NumericalFailure("asymmetric covariance")
    try:
        np.linalg.cholesky(sigma)
        precision = np.linalg.inv(sigma)
    except np.linalg.LinAlgError as exc:
        raise NumericalFailure("covariance is not positive definite") from exc
    residual = max(abs(sigma[i, j] - (v + (ZETA if i == j else 0)))
                   for (i, j), v in observed.items())
    free = [(i, j) for i, j in pairs(n) if (i, j) not in observed]
    stationarity = max((abs(precision[i, j]) / math.sqrt(precision[i, i] * precision[j, j])
                        for i, j in free), default=0.)
    result = dict(primal_residual=float(residual), scaled_free_precision=float(stationarity),
                  min_eigenvalue=float(np.linalg.eigvalsh(sigma)[0]), positive_definite=True,
                  stationarity_scaling="abs(J_ij)/sqrt(J_ii*J_jj) on unmeasured off-diagonals",
                  primal_tolerance=config.primal_tolerance,
                  stationarity_tolerance=config.stationarity_tolerance,
                  accepted=bool(residual <= config.primal_tolerance and
                                stationarity <= config.stationarity_tolerance))
    if not result["accepted"]:
        error = NumericalFailure(f"maxdet certificate failed: {result}")
        error.certificate = result
        raise error
    return precision, result


def fit_maxdet(n, observed, config=SolverConfig(), initial=None):
    """Gaussian IPF, with primal and free-precision KKT certification.

    Each measured two-variable marginal is projected to its target covariance.
    This changes precision only on that measured block. Start from the diagonal
    on every attempt, so never-measured precision entries remain zero. The
    optional initial argument is retained for API compatibility but deliberately
    not used: arbitrary warm starts need not have the required sparse precision.
    Retries restart the same deterministic cycle with a doubled sweep cap.
    """
    if n < 1 or any((i, i) not in observed for i in range(n)):
        raise ValueError("all diagonals must be acquired before fitting")
    keys = sorted(observed)
    if any(not (0 <= i <= j < n) or not np.isfinite(observed[i, j]) for i, j in keys):
        raise ValueError("invalid observation")
    if config.max_iterations < 1 or config.attempts < 1:
        raise ValueError("positive sweep and attempt caps required")
    diagonal = np.array([observed[i, i] + ZETA for i in range(n)])
    if np.any(diagonal <= 0):
        raise NumericalFailure("nonpositive diagnostic diagonal")
    scale = np.sqrt(diagonal)
    targets = []
    for i, j in keys:
        if i != j:
            rho = observed[i, j] / (scale[i] * scale[j])
            target = np.array([[1., rho], [rho, 1.]])
            if abs(rho) >= 1:
                raise NumericalFailure("measured marginal is not positive definite")
            targets.append(([i, j], target))
    costs = []
    for attempt in range(config.attempts):
        start = time.perf_counter()
        covariance = np.eye(n)
        cost = dict(attempt=attempt, optimizer="gaussian-ipf", updates=0,
                    sweep_cap=config.max_iterations * 2**attempt)
        reason = "sweep cap"
        for sweep in range(cost["sweep_cap"]):
            try:
                for ix, target in targets:
                    block = covariance[np.ix_(ix, ix)]
                    transport = np.linalg.solve(block, covariance[ix, :]).T
                    covariance += transport @ (target - block) @ transport.T
                    covariance = (covariance + covariance.T) / 2
                    cost["updates"] += 1
                # SPD is checked after EVERY sweep, not only at acceptance.
                np.linalg.cholesky(covariance)
                sigma = covariance * np.outer(scale, scale)
                precision, cert = certificate(sigma, observed, n, config)
            except np.linalg.LinAlgError as exc:
                reason = "non-PD IPF sweep: " + str(exc)
                break
            except NumericalFailure as exc:
                reason = str(exc)
                cost["certificate"] = getattr(exc, "certificate", None)
                continue
            cost.update(sweeps=sweep+1, seconds=time.perf_counter()-start,
                        accepted=True, termination="certified", certificate=cert)
            costs.append(cost)
            return dict(sigma=sigma, matrix=sigma-ZETA*np.eye(n), precision=precision,
                        costs=costs, certificate=cert)
        cost.update(sweeps=sweep+1, seconds=time.perf_counter()-start,
                    accepted=False, termination=reason)
        costs.append(cost)
    raise NumericalFailure("bounded maxdet attempts exhausted", costs)


def fit_lowrank(n, observed, rank, regularization, rng, max_iterations=1000):
    """Three charged deterministic starts; no access to hidden entries."""
    if rank not in (2, 4, 8, 16, 24) or regularization not in (0, 1e-6, 1e-3):
        raise ValueError("outside finite calibration grid")
    keys = sorted(observed)
    ii, jj = np.array(keys).T
    y = np.array([observed[k] for k in keys])
    costs, valid = [], []
    for initialization in range(3):
        start = time.perf_counter()
        l0 = rng.normal(size=(n, rank)) * np.sqrt(max(np.mean(y[ii == jj]), ZETA) / rank)
        def objective(x):
            l = x.reshape(n, rank)
            error = np.sum(l[ii] * l[jj], axis=1) - y
            grad = np.zeros_like(l)
            np.add.at(grad, ii, 2 * error[:, None] * l[jj] / len(y))
            np.add.at(grad, jj, 2 * error[:, None] * l[ii] / len(y))
            return np.mean(error ** 2) + regularization * np.sum(l*l), (grad + 2*regularization*l).ravel()
        result = minimize(objective, l0.ravel(), jac=True, method="L-BFGS-B",
                          options=dict(maxiter=max_iterations, ftol=1e-14, gtol=1e-8))
        costs.append(dict(initialization=initialization, seconds=time.perf_counter()-start,
                          iterations=int(result.nit), accepted=bool(result.success),
                          message=str(result.message), objective=float(result.fun)))
        if result.success and np.isfinite(result.x).all() and np.isfinite(result.fun):
            l = result.x.reshape(n, rank)
            valid.append((result.fun, l @ l.T))
    if not valid:
        raise NumericalFailure("all low-rank initializations failed", costs)
    return dict(matrix=min(valid, key=lambda x: x[0])[1], costs=costs)


def hmax(k):
    return -k / 2 * math.log2(1 - ETA)


def decode(matrix, group):
    """Reject invalid group AND singleton terms without clipping."""
    if matrix is None:
        return None
    t = np.asarray(matrix)[np.ix_(group, group)]
    if not np.isfinite(t).all() or not np.allclose(t, t.T, atol=1e-10, rtol=0):
        return None
    try:
        l = np.linalg.cholesky(np.eye(len(group)) - t)
    except np.linalg.LinAlgError:
        return None
    singleton = 1 - np.diag(t)
    if np.any(singleton <= 0):
        return None
    h = -np.log2(np.diag(l)).sum()
    hs = -.5 * np.log2(singleton)
    j = h - hs.sum()
    if not np.isfinite([h, j]).all() or h < -1e-8 or h > hmax(len(group)) + 1e-8:
        return None
    return float(h), float(j)


def evaluation_groups(n, rng, count=128):
    groups = pairs(n)
    for k in (3, 4):
        candidates = list(itertools.combinations(range(n), k))
        if len(candidates) < count:
            raise ValueError("not enough groups for frozen menu")
        groups += [candidates[i] for i in sorted(rng.choice(len(candidates), count, replace=False))]
    return groups


def score(matrix, truth, groups, observed):
    records = []
    for group in groups:
        actual, predicted = decode(truth, group), decode(matrix, group)
        if actual is None:
            raise ValueError("invalid evaluator truth")
        invalid = predicted is None
        records.append(dict(group=list(group), invalid=invalid,
                            unmeasured=any(p not in observed for p in itertools.combinations(group, 2)),
                            loss=1. if invalid else min(1., abs(predicted[1]-actual[1])/hmax(len(group))),
                            joint_error_bits=None if invalid else abs(predicted[1]-actual[1]),
                            h_error_bits=None if invalid else abs(predicted[0]-actual[0])))
    summary = {}
    for stratum in ("all", "unmeasured"):
        selected = [r for r in records if stratum == "all" or r["unmeasured"]]
        by_size = {k: [r["loss"] for r in selected if len(r["group"]) == k] for k in (2,3,4)}
        summary[stratum] = dict(loss=float(np.mean([np.mean(v) for v in by_size.values()]))
                               if all(by_size.values()) else None,
                               counts={k: len(v) for k,v in by_size.items()},
                               invalid_rate=float(np.mean([r["invalid"] for r in selected])) if selected else None)
    return dict(summary=summary, groups=records)


def run_trajectory(n: int, probe: Callable, method: str, rng, budgets=BUDGETS,
                   config=SolverConfig(), cone=True, lowrank=(4, 1e-6),
                   pair_rng=None, initialization_rng=None):
    """Access-only learner. Failures stop reads; absent future snapshots score 1.

    Method RNG must be persisted by the caller. Cone coordinates never affect
    selection. Transcripts contain exactly one scalar for each successful call.
    """
    methods = ("residual", "uniform", "uncertainty", "leverage", "lowrank", "diagonal")
    if method not in methods or min(budgets) < n or max(budgets) > n*(n+1)//2:
        raise ValueError("invalid method or budgets")
    if method == "lowrank" and initialization_rng is None:
        raise ValueError("low-rank fitting requires an independent initialization stream")
    pair_rng = rng if pair_rng is None else pair_rng  # diagnostic API; recorded wrapper separates streams
    order = [pairs(n)[i] for i in pair_rng.permutation(len(pairs(n)))]
    tie = {p: i for i, p in enumerate(order)}
    relabel = pair_rng.permutation(n)
    v, d = np.zeros(n), np.zeros(n, dtype=int)
    observed, transcript, snapshots, stages, costs = {}, [], {}, [], []
    failure = None
    fit = None
    phase = "acquisition"
    probe_attempts = []
    base_entropy = None
    def journal():
        return dict(snapshots=snapshots, transcript=transcript, costs=costs,
                    stages=stages, failure=failure, failure_phase=phase if failure else None,
                    probe_attempts=probe_attempts,
                    scalar_calls_complete=all(a["consumed"] is True for a in probe_attempts),
                    optimizer_costs_complete=all(c.get("attempt_costs_known", True) for c in costs))
    def acquire(i, j):
        # A raised probe may have consumed a read internally. Do not invent its
        # cost or value: successful responses and ambiguous attempts are separate.
        attempt = dict(i=i, j=j, consumed=None)
        probe_attempts.append(attempt)
        response = probe(i, j)
        attempt["consumed"] = True
        try:
            y = float(response)
        except (TypeError, ValueError, OverflowError) as exc:
            transcript.append(dict(i=i, j=j, y=None, read=len(transcript)+1))
            raise NumericalFailure("nonnumeric scalar probe") from exc
        # Even an invalid returned response consumed a scalar call. Keep it in
        # the ledger, but never retain it as an equality or emit non-JSON NaN.
        transcript.append(dict(i=i, j=j, y=y if np.isfinite(y) else None,
                               read=len(transcript)+1))
        if not np.isfinite(y):
            raise NumericalFailure("nonfinite scalar probe")
        observed[i, j] = y
        return y
    try:
        for i in range(n):
            acquire(i, i)
        for read in range(n, max(budgets)+1):
            phase = "fitting"
            if method == "lowrank":
                fit = fit_lowrank(n, observed, *lowrank, initialization_rng)
            elif method == "diagonal":
                fit = dict(matrix=np.diag([observed[i,i] for i in range(n)]), costs=[])
            else:
                fit = fit_maxdet(n, observed, config, None if fit is None else fit["sigma"])
            costs.append(dict(read=read, attempts=fit["costs"]))
            if "sigma" in fit:
                entropy = .5 * np.linalg.slogdet(fit["sigma"])[1] / math.log(2)
                if base_entropy is None:
                    base_entropy = entropy
                if cone:
                    gain = base_entropy - entropy
                    stages.append(dict(read=read, entropy_bits=float(entropy), gain_bits=float(gain),
                                       height=float(-np.expm1(-gain)),
                                       query=[transcript[-1]["i"], transcript[-1]["j"]]))
            if read in budgets:
                snapshots[read] = dict(matrix=fit["matrix"].copy(),
                                       precision=fit.get("precision"), observed=dict(observed),
                                       certificate=fit.get("certificate"))
            if read == max(budgets):
                break
            phase = "selection"
            remaining = [p for p in order if p not in observed]
            off_count = read - n + 1
            if method in ("uniform", "lowrank", "diagonal") or (method == "residual" and off_count % 4 == 0):
                i, j = remaining[int(rng.integers(len(remaining)))]
            elif method == "residual":
                i, j = min(remaining, key=lambda p: (-(v[p[0]]+v[p[1]])/(1+d[p[0]]+d[p[1]]), tie[p]))
            elif method == "leverage":
                i, j = min(remaining, key=lambda p: (-observed[p[0],p[0]]*observed[p[1],p[1]], tie[p]))
            else:
                s = fit["sigma"]
                i, j = min(remaining, key=lambda p: (-(s[p[0],p[0]]*s[p[1],p[1]]-s[p]**2),
                                                      tuple(sorted((relabel[p[0]], relabel[p[1]])))))
            predicted = fit["matrix"][i,j]
            phase = "acquisition"
            y = acquire(i, j)
            r = abs(y-predicted)/math.sqrt((observed[i,i]+ZETA)*(observed[j,j]+ZETA))
            v[i], v[j] = max(v[i], r), max(v[j], r)
            d[i] += 1
            d[j] += 1
    except NumericalFailure as exc:
        failure = str(exc)
        costs.append(dict(read=len(transcript), attempts=exc.attempts, failure=failure,
                          phase=phase, attempt_costs_known=True))
    except Exception as exc:
        failure = type(exc).__name__ + ": " + str(exc)
        if phase == "fitting":
            attempts = getattr(exc, "attempts", None)
            costs.append(dict(read=len(transcript), attempts=attempts, failure=failure,
                              phase=phase, attempt_costs_known=attempts is not None))
        # Do not manufacture missing snapshots after an unexpected exception.
        # The caller receives the exact prior journal and must exit nonzero.
        raise TrajectoryFailure(failure, journal()) from exc
    for budget in budgets:
        if budget not in snapshots:
            snapshots[budget] = dict(matrix=None, precision=None, observed=dict(observed), failure=failure)
    return journal()


class ScalarProbe:
    """Evaluator-side adapter; only its bound call is handed to the learner.

    This is an API boundary, not a security sandbox against Python reflection.
    """
    __slots__ = ("__matrix", "__seen")
    def __init__(self, matrix):
        self.__matrix = np.array(matrix, copy=True)
        self.__seen = set()
    def __call__(self, i, j):
        n = len(self.__matrix)
        if not (isinstance(i, (int, np.integer)) and isinstance(j, (int, np.integer))
                and 0 <= i < n and 0 <= j < n):
            raise ValueError("invalid handle")
        key = tuple(sorted((int(i), int(j))))
        if key in self.__seen:
            raise ValueError("repeated unordered read")
        self.__seen.add(key)
        return float(self.__matrix[i,j])


def spring_world(extension_rows, selected):
    """Evaluator-only reduced spring algebra; no mode deletion/stabilization."""
    a = np.asarray(extension_rows, dtype=float)
    if len(set(selected)) != len(selected):
        raise ValueError("selected contacts must be distinct")
    k = a.T @ a
    eigenvalues = np.linalg.eigvalsh(k)
    ratio = eigenvalues[0]/eigenvalues[-1] if eigenvalues[-1] > 0 else 0.
    if ratio <= 1e-10:
        raise ValueError("mechanically ineligible: floppy reduced stiffness")
    w = math.sqrt(ETA) * a[selected].T
    u = np.linalg.solve(k, w)
    residual = np.linalg.norm(k @ u-w)/np.linalg.norm(w)
    if residual > 1e-9:
        raise NumericalFailure("force residual exceeds gate")
    return dict(k=k, w=w, matrix=w.T @ u, eigenvalue_ratio=float(ratio), force_residual=float(residual))


def translation_complement(particles, dimension):
    t = np.tile(np.eye(dimension), (particles, 1)) / math.sqrt(particles)
    return null_space(t.T)


def direct_consequence(k, w, group):
    ks = k - w[:, group] @ w[:, group].T
    a, b = np.linalg.cholesky(k), np.linalg.cholesky(ks)
    return float((np.log2(np.diag(a)).sum()-np.log2(np.diag(b)).sum()))


def gaussian_junction_tree(sigma, observed):
    """Min-degree chordal fill; exact clique/separator precision reconstruction."""
    n = len(sigma)
    adjacency = {i: set() for i in range(n)}
    for i,j in observed:
        if i != j:
            adjacency[i].add(j)
            adjacency[j].add(i)
    active, candidates = set(range(n)), []
    while active:
        node = min(active, key=lambda i: (len(adjacency[i] & active), i))
        neighbors = adjacency[node] & active
        candidates.append(frozenset(neighbors | {node}))
        for i,j in itertools.combinations(neighbors, 2):
            adjacency[i].add(j)
            adjacency[j].add(i)
        active.remove(node)
    cliques = [c for i,c in enumerate(candidates) if not any(c < other or (c == other and j < i)
               for j,other in enumerate(candidates))]
    parent = list(range(len(cliques)))
    def root(i):
        while parent[i] != i:
            i = parent[i]
        return i
    separators, edges = [], []
    options = sorted(((-len(a & b), i,j) for i,a in enumerate(cliques) for j,b in enumerate(cliques) if i<j))
    for _,i,j in options:
        ri,rj = root(i),root(j)
        if ri != rj:
            parent[ri] = rj
            separators.append(cliques[i] & cliques[j])
            edges.append((i,j))
    precision = np.zeros_like(sigma)
    for sign, sets in ((1,cliques),(-1,separators)):
        for vertices in sets:
            ix = sorted(vertices)
            if ix:
                precision[np.ix_(ix,ix)] += sign*np.linalg.inv(sigma[np.ix_(ix,ix)])
    reconstructed = np.linalg.inv(precision)
    return dict(cliques=[sorted(c) for c in cliques], separators=[sorted(s) for s in separators],
                edges=edges, clique_width=max(map(len,cliques)), separator_width=max(map(len,separators),default=0),
                factor_scalars=sum(len(c)**2 for c in cliques)+sum(len(s)**2 for s in separators),
                reconstruction_error=float(np.max(abs(reconstructed-sigma))))
