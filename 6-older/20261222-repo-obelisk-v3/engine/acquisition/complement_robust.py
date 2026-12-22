"""Bounded-noise acquisition and a convex PSD-completion comparator.

All learner entry points accept only a scalar callback and declared settings.
Spectral projection is an explicit part of these new estimators, never a
silent change to the earlier exact experiment.
"""
import math
import time
import numpy as np

import complement_acquisition as exact
import mechanical_learning_bench as core

ETA = .9
REGULARIZATIONS = (0., 1e-5, 1e-4, 1e-3, 1e-2)
ITERATIONS = 2000
TOLERANCE = 1e-7


def spectral_projection(matrix, eta=ETA, shift=0.):
    values, vectors = np.linalg.eigh((matrix+matrix.T)/2)
    return (vectors*np.clip(values-shift, 0., eta)) @ vectors.T


def point_from_exact(snapshot, eta=ETA):
    """Earlier diagonal-restored point rule; no spectral repair in this rule."""
    if snapshot['matrix'] is None:
        return None
    point = snapshot['matrix'].copy()
    for i in range(len(point)):
        point[i, i] = snapshot['observed'][i, i]
    eig = np.linalg.eigvalsh(point)
    return point if eig[0] >= -1e-9 and eig[-1] <= eta+1e-9 else None


def fit_convex(n, observed, regularization, *, complement=True, eta=ETA,
               max_iterations=ITERATIONS):
    """FISTA for .5||mask*(X-Y)||_F^2 + lambda tr(X), 0<=X<=eta I.

    A bounded feasible iterate is returned even at the iteration cap. This is
    an explicitly approximate convex estimator, not a claim of optimality.
    The projected-gradient residual and termination are always reported.
    """
    if regularization < 0 or max_iterations < 1:
        raise ValueError('invalid fitting parameters')
    target, mask = np.zeros((n,n)), np.zeros((n,n))
    for (i,j), value in observed.items():
        target[i,j] = target[j,i] = eta*(i == j)-value if complement else value
        mask[i,j] = mask[j,i] = 1.
    if np.any(np.diag(mask) != 1) or not np.isfinite(target).all():
        raise ValueError('finite complete diagonal required')
    x, y, momentum = np.zeros((n,n)), np.zeros((n,n)), 1.
    residual = math.inf
    for iteration in range(1,max_iterations+1):
        new = spectral_projection(y-mask*(y-target), eta, regularization)
        next_momentum = (1+math.sqrt(1+4*momentum**2))/2
        y = new+(momentum-1)/next_momentum*(new-x)
        x, momentum = new, next_momentum
        if iteration % 20 == 0 or iteration == max_iterations:
            fixed = spectral_projection(x-mask*(x-target), eta, regularization)
            residual = float(np.linalg.norm(fixed-x, 'fro'))
            if residual <= TOLERANCE:
                break
    objective = float(.5*np.sum((mask*(x-target))**2)+regularization*np.trace(x))
    return dict(matrix=eta*np.eye(n)-x if complement else x,
                iterations=iteration, projected_gradient_residual=residual,
                converged=residual <= TOLERANCE, objective=objective)


def uniform_completion(n, probe, rng, regularizations, budgets=(48,96,192)):
    observed, transcript, snapshots = {}, [], {lam:{} for lam in regularizations}
    order = [(i,i) for i in range(n)] + [core.pairs(n)[i] for i in rng.permutation(len(core.pairs(n)))]
    for i,j in order[:max(budgets)]:
        value = float(probe(i,j))
        if not np.isfinite(value):
            raise ValueError('nonfinite probe')
        observed[i,j] = value
        transcript.append(dict(i=i,j=j,y=value))
        if len(transcript) in budgets:
            for lam in regularizations:
                tick = time.perf_counter()
                result = fit_convex(n, observed, lam)
                result.update(reads=len(transcript), observed=dict(observed), seconds=time.perf_counter()-tick)
                snapshots[lam][len(transcript)] = result
    return dict(transcript=transcript, snapshots=snapshots)


def bounded_acquire(n, probe, epsilon, *, policy='maxdiag', rng=None,
                    eta=ETA, budgets=(48,96,192,300)):
    """PSD-safe shifted acquisition when each scalar error is bounded by epsilon.

    If E is the symmetric complement error, ||E||_2 <= n*epsilon=beta.
    M=D+E+beta I is PSD with norm <=eta+2beta. Rescale it for the existing
    pivot engine, then restore measured diagonals and project the point result.
    Bound formulas assume exact arithmetic and the declared noise bound.
    """
    if epsilon < 0 or not np.isfinite(epsilon):
        raise ValueError('finite nonnegative error bound required')
    beta, original = n*epsilon, []
    scale = (eta+2*beta)/eta
    def shifted(i,j):
        value = float(probe(i,j))
        original.append(dict(i=i,j=j,y=value))
        return ((eta+beta)*(i == j)-value)/scale
    trajectory = exact.acquire(n, shifted, eta=eta, budgets=budgets,
        complement=False, policy=policy, rng=rng)
    for snapshot in trajectory['snapshots'].values():
        reads = snapshot['reads']
        observed = {(r['i'],r['j']):r['y'] for r in original[:reads]}
        if snapshot['matrix'] is not None:
            q = scale*snapshot['matrix']
            point = (eta+beta)*np.eye(n)-q
            for i in range(n):
                point[i,i] = observed[i,i]
            snapshot['matrix'] = spectral_projection(point, eta)
            snapshot['shifted_residual_trace'] = float(scale*np.sum(snapshot['residual_diagonal']))
            snapshot['frobenius_error_bound'] = max(0.,snapshot['shifted_residual_trace'])+beta
            snapshot['bound_status'] = 'exact-arithmetic bounded-noise formula; no rounding certificate'
        snapshot['observed'] = observed
    trajectory.update(transcript=original, epsilon=epsilon, beta=beta)
    return trajectory
