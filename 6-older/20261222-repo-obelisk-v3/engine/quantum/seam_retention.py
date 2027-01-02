"""Audit the short-interval quantum MaxEnt tail bound on a supplied finite state."""
from __future__ import annotations

from dataclasses import dataclass
from math import log, prod

import numpy as np


@dataclass(frozen=True)
class QuantumTailAudit:
    reconstruction: np.ndarray
    relative_entropy_bits: float
    source_tail_bits: float
    reconstruction_tail_bits: float
    max_marginal_error: float


def _window(matrix, dims, start, stop):
    tensor = matrix.reshape(dims + dims)
    count = len(dims)
    for site in reversed(range(count)):
        if not start <= site < stop:
            tensor = np.trace(tensor, axis1=site, axis2=count + site)
            count -= 1
    size = prod(dims[start:stop])
    return tensor.reshape(size, size)


def _entropy(matrix):
    eigenvalues = np.linalg.eigvalsh(matrix)
    positive = eigenvalues[eigenvalues > 0]
    return -float(positive @ np.log2(positive))


def _tail(matrix, dims, span):
    # Sum of sliding-block conditional entropies minus the full entropy.
    return sum(_entropy(_window(matrix, dims, max(0, j-span), j+1))
               - _entropy(_window(matrix, dims, max(0, j-span), j))
               for j in range(len(dims))) - _entropy(matrix)


def audit_quantum_tail(rho, dimensions, span, local_log_terms, *, max_loss_bits=None, tolerance=1e-10):
    """Check a candidate Gibbs completion from short-interval log-density terms.

    A term is (start_axis, site_count, Hermitian matrix), in natural-log units.
    At exact marginal matching, the Gibbs state is the unique MaxEnt completion.
    Results are numerical diagnostics for full-rank density matrices. A supplied
    loss allowance gates the forward relative entropy from the source state.
    """
    dims = tuple(dimensions)
    if (len(dims) < 2 or any(not isinstance(d, (int, np.integer)) or d < 1 for d in dims)
            or not isinstance(span, (int, np.integer)) or not 0 <= span < len(dims)):
        raise ValueError("supply subsystem dimensions and a span in [0, site count)")
    if not np.isfinite(tolerance) or tolerance <= 0:
        raise ValueError("tolerance must be finite and positive")
    if max_loss_bits is not None and (not np.isfinite(max_loss_bits) or max_loss_bits < 0):
        raise ValueError("max_loss_bits must be finite and nonnegative")
    size = prod(dims)
    rho = np.asarray(rho, dtype=complex)
    if (rho.shape != (size, size) or not np.isfinite(rho).all()
            or not np.allclose(rho, rho.conj().T, atol=tolerance, rtol=0)
            or abs(np.trace(rho) - 1) > tolerance or np.linalg.eigvalsh(rho).min() <= 0):
        raise ValueError("supply a full-rank density matrix in the declared subsystem order")

    log_weight = np.zeros_like(rho)
    for start, count, term in local_log_terms:
        if not (isinstance(start, (int, np.integer)) and isinstance(count, (int, np.integer))
                and 1 <= count <= span + 1 and 0 <= start <= len(dims) - count):
            raise ValueError("each log-density term must fit in a retained contiguous interval")
        stop = start + count
        width = prod(dims[start:stop])
        term = np.asarray(term, dtype=complex)
        if (term.shape != (width, width) or not np.isfinite(term).all()
                or not np.allclose(term, term.conj().T, atol=tolerance, rtol=0)):
            raise ValueError("each log-density term must be Hermitian and match its interval")
        log_weight += np.kron(np.kron(np.eye(prod(dims[:start])), term), np.eye(prod(dims[stop:])))

    eigenvalues, vectors = np.linalg.eigh(log_weight)
    shifted = eigenvalues - eigenvalues[-1]
    weights = np.exp(shifted)
    log_probabilities = shifted - log(weights.sum())
    if (weights == 0).any():
        raise RuntimeError("Gibbs completion underflowed; reduce the generator scale")
    sigma = (vectors * np.exp(log_probabilities)) @ vectors.conj().T

    residual = max(float(np.max(np.abs(_window(rho - sigma, dims, start, start + span + 1))))
                   for start in range(len(dims) - span))
    if residual > tolerance:
        raise ValueError(f"candidate fails retained density-matrix matching: {residual:.12g}")
    diagonal = np.diag(vectors.conj().T @ rho @ vectors).real
    divergence = -_entropy(rho) - float(diagonal @ log_probabilities) / log(2)
    source_tail = _tail(rho, dims, span)
    reconstruction_tail = _tail(sigma, dims, span)
    if abs(source_tail - reconstruction_tail - divergence) > tolerance:
        raise ValueError("candidate fails the quantum tail identity at the requested tolerance")
    if max_loss_bits is not None and divergence > max_loss_bits + tolerance:
        raise ValueError(f"quantum reconstruction loses {divergence:.12g} bits, above {max_loss_bits:.12g}")
    return QuantumTailAudit(sigma, max(0.0, divergence), source_tail, reconstruction_tail, residual)
