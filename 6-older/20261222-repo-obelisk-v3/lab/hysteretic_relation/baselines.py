"""Observation-conditioned baselines for the fixed-interval probe records."""

from __future__ import annotations

from dataclasses import dataclass

import numpy as np
from scipy.linalg import expm, expm_frechet, solve_discrete_lyapunov
from scipy.optimize import minimize
from scipy.special import expit

from engine.learned_map.constitutive_trainer import ConstitutiveEpisode
from lab.hysteretic_relation.source import DRIVES, DT_OBS, SENSORS

_LOG_2PI = np.log(2 * np.pi)
_N_READ = len(SENSORS)
_N_DRIVE = len(DRIVES)


@dataclass(frozen=True)
class EchoState:
    """Frozen reservoir with a fitted affine Gaussian readout and diagonal noise."""

    recurrence: np.ndarray
    kick: np.ndarray
    feedback: np.ndarray
    readout: np.ndarray
    variance: np.ndarray

    def features(self, episode: ConstitutiveEpisode) -> np.ndarray:
        hidden = np.zeros(self.recurrence.shape[0])
        rows = []
        for control, reading in zip(episode.controls, episode.stream.observations):
            hidden = np.tanh(self.recurrence @ hidden + self.kick @ control)
            rows.append(np.r_[1.0, hidden])
            observed = np.isfinite(reading)
            values = np.where(observed, reading, 0.0)
            hidden = np.tanh(hidden + self.feedback @ np.r_[values, observed])
        return np.stack(rows)

    def nll_steps(self, episode: ConstitutiveEpisode) -> np.ndarray:
        y = episode.stream.observations
        residual = np.where(np.isfinite(y), y - self.features(episode) @ self.readout, 0.0)
        components = 0.5 * (_LOG_2PI + np.log(self.variance) + residual**2 / self.variance)
        return np.sum(components, axis=1, where=np.isfinite(y))


def fit_echo_state(training, validation, *, dim: int, seed: int, ridge_grid) -> EchoState:
    """Select the readout ridge on validation episodes. Fit all coefficients on training only."""
    rng = np.random.default_rng(seed)
    recurrence = rng.normal(size=(dim, dim))
    recurrence *= 0.85 / np.linalg.norm(recurrence, ord=2)
    kick = rng.normal(scale=0.5, size=(dim, _N_DRIVE))
    feedback = rng.normal(scale=0.25, size=(dim, 2 * _N_READ))
    reservoir = EchoState(recurrence, kick, feedback, np.empty((dim + 1, _N_READ)), np.empty(_N_READ))
    features = np.concatenate([reservoir.features(e) for e in training])
    observations = np.concatenate([e.stream.observations for e in training])
    penalty = np.eye(dim + 1)
    penalty[0, 0] = 0.0

    def fit(ridge: float) -> EchoState:
        readout = np.empty((dim + 1, _N_READ))
        variance = np.empty(_N_READ)
        for j in range(_N_READ):
            observed = np.isfinite(observations[:, j])
            x, y = features[observed], observations[observed, j]
            readout[:, j] = np.linalg.solve(x.T @ x + ridge * penalty, x.T @ y)
            variance[j] = max(1e-6, float(np.mean((y - x @ readout[:, j]) ** 2)))
        return EchoState(recurrence, kick, feedback, readout, variance)

    return min((fit(ridge) for ridge in ridge_grid), key=lambda model: _nll(model, validation))


def _nll(model, episodes) -> float:
    return sum(float(np.sum(model.nll_steps(e))) for e in episodes)


@dataclass(frozen=True)
class ControlledKalman:
    """Stable linear-Gaussian comparator with a learned impulse matrix.

    The stable generator, covariance factors and smoother score identities
    follow the Kalman arm in lab/intel_port_forecast/run.py. Here a recorded
    kick enters before elapsed-time propagation and each episode has its
    own stationary initial belief.
    """

    theta: np.ndarray
    dim: int

    def _parameters(self):
        d = self.dim
        lower = np.tril_indices(d)
        sizes = (d*d, d*d, len(lower[0]), _N_READ*d, d*_N_DRIVE, _N_READ)
        k, m, l, c, b, u, offset = np.split(self.theta, np.cumsum(sizes))
        k, m = k.reshape(d, d), m.reshape(d, d)
        lmat = np.zeros((d, d))
        lmat[lower] = l
        c, b = c.reshape(_N_READ, d), b.reshape(d, _N_DRIVE)
        f = k - k.T - m @ m.T - 1e-3 * np.eye(d)
        a = expm(DT_OBS * f)
        q = lmat @ lmat.T + 1e-8 * np.eye(d)
        r = 1e-6 + np.logaddexp(0.0, u)
        p0 = solve_discrete_lyapunov(a, q)
        return k, m, lmat, c, b, u, offset, f, a, q, r, 0.5 * (p0 + p0.T)

    def nll_steps(self, episode: ConstitutiveEpisode) -> np.ndarray:
        return self._filter(episode, self._parameters(), smooth=False)[0]

    def _filter(self, episode, parameters, *, smooth: bool):
        _, _, _, c, b, _, offset, _, a, q, r, p0 = parameters
        y, controls = episode.stream.observations, episode.controls
        mean, cov = np.zeros(self.dim), p0
        filtered_means, filtered_covariances = [mean], [cov]
        predicted_means, predicted_covariances = [], []
        nll = np.zeros(len(y))
        for t, (reading, control) in enumerate(zip(y, controls)):
            mean = a @ (mean + b @ control)
            cov = a @ cov @ a.T + q
            cov = 0.5 * (cov + cov.T)
            if smooth:
                predicted_means.append(mean)
                predicted_covariances.append(cov)
            mask = np.isfinite(reading)
            if np.any(mask):
                h, noise = c[mask], r[mask]
                chol = np.linalg.cholesky(h @ cov @ h.T + np.diag(noise))
                residual = reading[mask] - (h @ mean + offset[mask])
                whitened = np.linalg.solve(chol, residual)
                nll[t] = 0.5 * (mask.sum() * _LOG_2PI + whitened @ whitened) + np.log(np.diag(chol)).sum()
                gain = np.linalg.solve(chol.T, np.linalg.solve(chol, h @ cov)).T
                mean = mean + gain @ residual
                complement = np.eye(self.dim) - gain @ h
                cov = complement @ cov @ complement.T + (gain * noise) @ gain.T
            if smooth:
                filtered_means.append(mean)
                filtered_covariances.append(cov)
        if not smooth:
            return nll, None
        cross = [None] * len(y)
        for t in reversed(range(len(y))):
            pp, pf = predicted_covariances[t], filtered_covariances[t]
            gain = np.linalg.solve(pp, a @ pf).T
            filtered_means[t] = filtered_means[t] + gain @ (filtered_means[t + 1] - predicted_means[t])
            filtered_covariances[t] = pf + gain @ (filtered_covariances[t + 1] - pp) @ gain.T
            cross[t] = filtered_covariances[t + 1] @ gain.T
        return nll, (filtered_means, filtered_covariances, cross)

    def loss_gradient(self, episodes, ridge: float) -> tuple[float, np.ndarray]:
        params = self._parameters()
        k, m, lmat, c, b, u, offset, f, a, q, r, p0 = params
        ga, gq, gp0 = np.zeros_like(a), np.zeros_like(q), np.zeros_like(p0)
        gc, gb, gr, goffset = np.zeros_like(c), np.zeros_like(b), np.zeros_like(r), np.zeros_like(offset)
        qi, p0i = np.linalg.inv(q), np.linalg.inv(p0)
        total = 0.0
        for episode in episodes:
            step_nll, (means, covs, cross) = self._filter(episode, params, smooth=True)
            total += float(step_nll.sum())
            initial_second = covs[0] + np.outer(means[0], means[0])
            gp0 += 0.5 * (p0i @ initial_second @ p0i - p0i)
            for t, (y, control) in enumerate(zip(episode.stream.observations, episode.controls)):
                prior = means[t] + b @ control
                residual = means[t+1] - a @ prior
                cov0, cov1, cov10 = covs[t], covs[t+1], cross[t]
                ga += qi @ (cov10 - a @ cov0 + np.outer(residual, prior))
                gb += np.outer(a.T @ qi @ residual, control)
                residual_second = (
                    cov1 - cov10 @ a.T - a @ cov10.T + a @ cov0 @ a.T + np.outer(residual, residual)
                )
                gq += 0.5 * (qi @ residual_second @ qi - qi)
                observed = np.isfinite(y)
                h = c[observed]
                error = y[observed] - offset[observed] - h @ means[t+1]
                variance = r[observed]
                gc[observed] += (np.outer(error, means[t+1]) - h @ cov1) / variance[:, None]
                gr[observed] += 0.5 * ((error**2 + np.einsum("ij,ji->i", h @ cov1, h.T)) / variance**2 - 1 / variance)
                goffset[observed] += error / variance

        gp0 = 0.5 * (gp0 + gp0.T)
        adjoint = solve_discrete_lyapunov(a.T, gp0)
        adjoint = 0.5 * (adjoint + adjoint.T)
        ga += 2 * adjoint @ a @ p0
        gq += adjoint
        gf = DT_OBS * expm_frechet(DT_OBS * f.T, ga, compute_expm=False)
        gl = ((gq + gq.T) @ lmat)[np.tril_indices(self.dim)]
        nll_gradient = -np.concatenate([
            (gf - gf.T).ravel(), (-(gf + gf.T) @ m).ravel(), gl,
            gc.ravel(), gb.ravel(), gr * expit(u), goffset,
        ])
        return total + ridge * (self.theta @ self.theta), nll_gradient + 2 * ridge * self.theta


def fit_controlled_kalman(training, validation, *, dim: int, maxiter: int, ridge: float, seed: int) -> ControlledKalman:
    rng = np.random.default_rng(seed)
    observations = np.concatenate([e.stream.observations for e in training])
    offset = np.nanmean(observations, axis=0)
    scale = np.maximum(np.nanstd(observations, axis=0), 1e-3)
    k = rng.normal(scale=0.03 / np.sqrt(dim), size=(dim, dim))
    m = np.sqrt(0.5) * np.eye(dim)
    lmat = 0.2 * np.eye(dim)
    c = rng.normal(size=(_N_READ, dim)) * scale[:, None] / np.sqrt(dim)
    c[:, :_N_READ] += np.diag(scale)[:, :dim]
    b = rng.normal(scale=0.1 / np.sqrt(dim), size=(dim, _N_DRIVE))
    variance = np.maximum(0.1 * scale**2, 1e-5)
    theta = np.r_[k.ravel(), m.ravel(), lmat[np.tril_indices(dim)], c.ravel(), b.ravel(),
                  np.log(np.expm1(variance)), offset]
    candidates = [theta.copy()]

    def objective(v):
        return ControlledKalman(v, dim).loss_gradient(training, ridge)

    result = minimize(
        objective, theta, jac=True, method="L-BFGS-B",
        callback=lambda candidate: candidates.append(candidate.copy()),
        options={"maxiter": maxiter},
    )
    if not np.array_equal(result.x, candidates[-1]):
        candidates.append(result.x)
    return min((ControlledKalman(v, dim) for v in candidates), key=lambda model: _nll(model, validation))
