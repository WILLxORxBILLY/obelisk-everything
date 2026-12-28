"""Stationary covariance of the generator the engine runs: K + iH.

The complex covariance C extracted from ObeliskSystem.stationary_covariance is compared with a
Kronecker solve (numpy.linalg.solve of the complex Lyapunov operator, not the engine's
Bartels–Stewart call) and with a long Van Loan run of the same generator.
"""
from __future__ import annotations

import unittest

try:
    import numpy as np
    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem
    from engine.coherent_bridge.obelisk_system import (
        ObeliskSystem,
        ProcessNoise,
        anomalous_covariance,
        complex_covariance,
        real_rep,
    )
    from engine.coherent_bridge.smooth_profiles import SmoothCell

ORDERS = (12, 8, 16)
TAU = 0.15


def _cells():
    return [
        SmoothCell(0.60, 0.30, 0.0),
        SmoothCell(0.60, 0.30, 0.9),
        SmoothCell(0.45, 0.15, 2.6),
        SmoothCell(0.80, 0.20, 4.2),
    ]


def _herm(mat):
    mat = np.asarray(mat, dtype=complex)
    return 0.5 * (mat + mat.conj().T)


def _kron_lyapunov(K, H, Dc):
    """Solve (K+iH) C + C (K-iH) = Dc by vectorizing. Independent of scipy.linalg.solve_continuous_lyapunov."""
    n = K.shape[0]
    kal = K + 1j * H
    eye = np.eye(n)
    operator = np.kron(eye, kal) + np.kron(kal.conj(), eye)
    return np.linalg.solve(operator, np.asarray(Dc, dtype=complex).reshape(-1, order="F")).reshape((n, n), order="F")


def _recover(C, H, Dc):
    """Sylvester quotient in the eigenbasis of C, rotated back. Independent of the engine."""
    ev, vec = np.linalg.eigh(_herm(C))
    moment = Dc - 1j * (H @ C - C @ H)
    quot = (vec.conj().T @ moment @ vec) / (ev[:, None] + ev[None, :])
    return vec @ quot @ vec.conj().T


@unittest.skipUnless(HAS_NUMPY, "NumPy required")
class StationaryCouplingTests(unittest.TestCase):
    def test_noncommuting_constitutive_generator(self) -> None:
        memory = ConstitutiveMemorySystem(
            "A", _cells(), [(0, 1)], k0=1.8, orders=ORDERS, roughness_scale="none")
        memory.z = np.array([0.4])
        K = _herm(memory.generator())
        H = _herm(memory.build_hamiltonian(
            poly_coeffs=(0.0, 0.7), residual_mode="antisymmetric", theta_flow=0.4))
        self.assertGreater(float(np.linalg.norm(K @ H - H @ K)), 1.0)
        self.assertEqual(memory.dim, memory.n_cells)
        n = memory.dim
        Dc = 2.0 * TAU * np.eye(n)
        noise = ProcessNoise.from_complex_diffusion(Dc)

        P = memory.stationary_covariance(H, process_noise=noise, K_loss=K)
        C = complex_covariance(P)
        C_ind = _kron_lyapunov(K, H, Dc)
        self.assertLess(float(np.linalg.norm(C - C_ind)), 1e-10)
        self.assertLess(float(np.linalg.norm(anomalous_covariance(P))), 1e-10)
        self.assertLess(float(np.linalg.norm(P - real_rep(C))), 1e-10)

        Kinv = np.linalg.inv(K)
        candidate = TAU * Kinv
        defect = (K + 1j * H) @ candidate + candidate @ (K - 1j * H) - Dc
        expect = 1j * TAU * (H @ Kinv - Kinv @ H)
        self.assertLess(float(np.linalg.norm(defect - expect)), 1e-10)
        self.assertGreater(float(np.linalg.norm(defect)), 1e-2)
        self.assertGreater(float(np.linalg.norm(TAU * np.linalg.inv(C) - K)), 1e-2)
        self.assertLess(float(np.linalg.norm(_recover(C, H, Dc) - K)), 1e-8)

        # Van Loan path of the frozen generator, not the Lyapunov solver.
        memory.set_gaussian_state(np.zeros(n, dtype=complex), np.zeros((2 * n, 2 * n)))
        memory.evolve_for(16.0, 0.2, H=H, freeze=True, process_noise=noise)
        self.assertLess(float(np.linalg.norm(complex_covariance(memory.P_cl) - C_ind)), 1e-8)

        # Commuting control: H = 0, so the inverse is the coupling.
        P0 = memory.stationary_covariance(np.zeros_like(H), process_noise=noise, K_loss=K)
        C0 = complex_covariance(P0)
        self.assertLess(float(np.linalg.norm(C0 - candidate)), 1e-10)

    def test_noncircular_noise_uses_complex_covariance_not_P(self) -> None:
        memory = ConstitutiveMemorySystem(
            "A", _cells(), [(0, 1)], k0=1.8, orders=ORDERS, roughness_scale="none")
        memory.z = np.array([0.4])
        K = _herm(memory.generator())
        H = _herm(memory.build_hamiltonian(
            poly_coeffs=(0.0, 0.7), residual_mode="antisymmetric", theta_flow=0.4))
        n = memory.dim
        draw = np.random.default_rng(1).normal(size=(2 * n, 2 * n))
        noise = ProcessNoise.from_real_diffusion(draw @ draw.T + 0.02 * np.eye(2 * n))
        P = memory.stationary_covariance(H, process_noise=noise, K_loss=K)
        C = complex_covariance(P)
        Dc = complex_covariance(memory.resolve_process_diffusion(noise))
        self.assertGreater(float(np.linalg.norm(anomalous_covariance(P))), 1e-2)
        self.assertGreater(float(np.linalg.norm(P - real_rep(C))), 1e-2)
        self.assertLess(float(np.linalg.norm(C - _kron_lyapunov(K, H, Dc))), 1e-8)
        self.assertLess(float(np.linalg.norm(_recover(C, H, Dc) - K)), 1e-8)

    def test_scalar_loss_inverse_ignores_H_only_for_isotropic_noise(self) -> None:
        system = ObeliskSystem("A", _cells(), orders=ORDERS, roughness_scale="none")
        n = system.dim
        gamma = 0.4
        H1 = _herm(system.build_hamiltonian(poly_coeffs=(0.2, 0.5), residual_mode="antisymmetric"))
        H2 = _herm(system.build_hamiltonian(
            poly_coeffs=(-0.4, 0.1), residual_mode="antisymmetric", theta_flow=1.1))
        self.assertGreater(float(np.linalg.norm(H1 - H2)), 0.1)
        isotropic = ProcessNoise.from_complex_diffusion(2.0 * TAU * np.eye(n))
        C1 = complex_covariance(system.stationary_covariance(H1, gamma=gamma, process_noise=isotropic))
        C2 = complex_covariance(system.stationary_covariance(H2, gamma=gamma, process_noise=isotropic))
        expect = (TAU / gamma) * np.eye(n)
        self.assertLess(float(np.linalg.norm(C1 - expect)), 1e-10)
        self.assertLess(float(np.linalg.norm(C2 - expect)), 1e-10)

        # Long Van Loan run under scalar loss, independent of stationary_covariance.
        system.set_gaussian_state(np.zeros(n, dtype=complex), np.zeros((2 * n, 2 * n)))
        system.evolve(40.0, H=H1, gamma=gamma, process_noise=isotropic)
        self.assertLess(float(np.linalg.norm(complex_covariance(system.P_cl) - expect)), 1e-8)

        rng = np.random.default_rng(0)
        draw = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
        coloured_D = _herm(draw @ draw.conj().T) + 0.05 * np.eye(n)
        coloured = ProcessNoise.from_complex_diffusion(coloured_D)
        Cc1 = complex_covariance(system.stationary_covariance(H1, gamma=gamma, process_noise=coloured))
        Cc2 = complex_covariance(system.stationary_covariance(H2, gamma=gamma, process_noise=coloured))
        self.assertGreater(float(np.linalg.norm(Cc1 - Cc2)), 1e-2)
        self.assertGreater(float(np.linalg.norm(Cc1 - coloured_D / (2.0 * gamma))), 1e-2)
        K = gamma * np.eye(n)
        self.assertLess(float(np.linalg.norm(_recover(Cc1, H1, coloured_D) - K)), 1e-8)
        self.assertLess(float(np.linalg.norm(Cc1 - _kron_lyapunov(K, H1, coloured_D))), 1e-8)


if __name__ == "__main__":
    unittest.main()
