import numpy as np
import pytest

from stochastic_kw import (
    SX, SZ, critical_ising, eta, kramers_wannier, markov_step, site_op, stochastic_map, translation,
)


@pytest.mark.parametrize("t", [0.1, 0.7, 2.3])
def test_unitary_shadow_is_doubly_stochastic(t):
    G = stochastic_map(t)
    assert np.allclose(G.sum(0), 1) and np.allclose(G.sum(1), 1) and (G >= 0).all()


@pytest.mark.parametrize("t1,t2", [(0.4, 0.9), (0.7, 0.9), (0.3, 1.2), (0.75, 1.0)])
def test_negativity_iff_ratio_exceeds_one(t1, t2):
    r = np.cos(2 * t2) / np.cos(2 * t1)
    assert (markov_step(t1, t2).min() < 0) == (abs(r) > 1)


@pytest.mark.parametrize("N", [3, 4, 5])
def test_kramers_wannier_identities(N):
    D, I, E, T, H = kramers_wannier(N), np.eye(2**N), eta(N), translation(N), critical_ising(N)
    assert np.allclose(D @ H, H @ D)
    assert np.allclose(D @ E, D) and np.allclose(E @ D, D)
    assert np.allclose(D.T @ D, I + E)
    assert np.allclose(D @ D, (I + E) @ T)
    assert np.linalg.matrix_rank(D) == 2 ** (N - 1)
    for j in range(N):
        zz = site_op(SZ, j, N) @ site_op(SZ, (j + 1) % N, N)
        assert np.allclose(D @ site_op(SX, j, N), site_op(SZ, (j - 1) % N, N) @ site_op(SZ, j, N) @ D)
        assert np.allclose(D @ zz, site_op(SX, j, N) @ D)
    assert np.allclose(np.abs(D) ** 2, 2.0**-N)
