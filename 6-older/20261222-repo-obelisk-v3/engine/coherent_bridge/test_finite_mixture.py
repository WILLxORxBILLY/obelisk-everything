"""Verification for engine/coherent_bridge/finite_mixture.py (exact fixed-K Gaussian coherent mixtures).

Independent checks:
  * K = 1 reproduces ObeliskSystem operation by operation;
  * weights and evidence equal a *batch* calculation (stacked latent Gaussians, no Kalman recursion),
    with and without declared process noise;
  * aggregate moments include the between-component term and agree with sum_k pi_k R_k;
  * classical / passive semantics, zeta endpoints, missing data vs unread taps (unread = the average
    over y of the read update), zero-weight and singular components, invalid input;
  * prediction immutability and independent copies;
  * relabeling and exact split refinement are isometric; a shifted coarsening is reported lossy;
  * the Gaussian-reference decoder (Thm 2.1') agrees in its regime and reports inapplicable outside it;
  * the native-port parity preparation (Prop 2.3').

Run: PYTHONPATH=. .venv/bin/python -m unittest engine/coherent_bridge/test_finite_mixture.py
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np

    HAS_NUMPY = True
except ImportError:  # pragma: no cover
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.finite_mixture import (
        FiniteCoherentMixture,
        GaussianReferenceDecoder,
        logsumexp,
        native_readout_matrix,
        parity_cube_components,
        permanent3,
    )
    from engine.coherent_bridge.obelisk_system import (
        ObeliskSystem,
        ProcessNoise,
        real_rep,
        to_quadratures,
    )
    from engine.coherent_bridge.smooth_profiles import SmoothCell

CELLS4 = [
    (0.90, 0.20, 0.0),
    (0.88, 0.25, math.pi / 2.0),
    (0.68, 0.30, math.pi),
    (0.45, 0.15, 3.0 * math.pi / 2.0),
]
ORDERS = (16, 12, 32)


def make_system(k=4, extra=()):
    cells = [SmoothCell(a=a, b=b, theta=t) for a, b, t in list(CELLS4[:k]) + list(extra)]
    return ObeliskSystem(axiom="finite mixture axiom A", cells=cells, orders=ORDERS)


def random_component(sys, rng, scale=0.4, rank=None):
    n = sys.n_cells
    m = sys.Pi @ (rng.normal(size=n) + 1j * rng.normal(size=n))
    X = rng.normal(size=(2 * n, rank if rank is not None else 2 * n))
    P = sys._Pi_real @ (scale * X @ X.T) @ sys._Pi_real
    return m, 0.5 * (P + P.T)


# ----------------------------------------------------------------------
# Independent batch likelihood (no Kalman recursion, no gains)
# ----------------------------------------------------------------------


def _psd_sqrt(P):
    w, v = np.linalg.eigh(0.5 * (P + P.T))
    return v * np.sqrt(np.clip(w, 0.0, None))[None, :]


class Batch:
    """xi = c + L v, v ~ N(0, I) stacked; readings y = a + rows . v, all marginalized jointly at the end."""

    def __init__(self, xi0, P0):
        self.c = np.asarray(xi0, dtype=float).copy()
        self.L = _psd_sqrt(P0)
        self.ys, self.means, self.rows = [], [], []

    def _grow(self, k):
        self.L = np.hstack([self.L, np.zeros((self.L.shape[0], k))])

    def linear(self, A):
        self.c, self.L = A @ self.c, A @ self.L

    def noise(self, Q):
        q = _psd_sqrt(Q)
        self._grow(q.shape[1])
        self.L[:, -q.shape[1]:] += q

    def shift(self, f_xi):
        self.c = self.c + f_xi

    def read(self, h, var, y, offset=0.0):
        self._grow(1)
        row = h @ self.L
        row[-1] = math.sqrt(var)
        self.rows.append(row)
        self.means.append(offset + float(h @ self.c))
        self.ys.append(float(y))

    def loglik(self):
        width = max(r.size for r in self.rows)
        A = np.array([np.pad(r, (0, width - r.size)) for r in self.rows])
        S = A @ A.T
        r = np.array(self.ys) - np.array(self.means)
        sign, logdet = np.linalg.slogdet(S)
        assert sign > 0
        return float(-0.5 * (len(r) * math.log(2 * math.pi) + logdet + r @ np.linalg.solve(S, r)))


def passive_row(b, zeta, phase):
    g = np.exp(1j * phase) * b
    return math.sqrt(1.0 - zeta) * np.concatenate([g.real, g.imag])


def classical_row(b, phase, scale):
    g = np.exp(1j * phase) * b
    return (scale / math.sqrt(2.0)) * np.concatenate([g.real, g.imag])


def tap_real(b, zeta):
    return real_rep(np.eye(b.size, dtype=complex) + (math.sqrt(zeta) - 1.0) * np.outer(b, b.conj()))


def evolve_maps(sys, u, H, gamma, pn):
    gen = gamma * sys.Pi.astype(complex) + 1j * (sys.Pi @ (0.5 * (H + H.conj().T)) @ sys.Pi)
    X_c, Q_d = sys.van_loan_step(gen, u, process_noise=pn)
    return real_rep(X_c), Q_d


def script(sys, rng, process_noise=None):
    """A fixed small schedule of native operations, with readings drawn from a hidden coherent state."""
    H = sys.build_hamiltonian(poly_coeffs=(0.2, 1.0))
    b0, b1, b2 = sys.native_port(0), sys.native_port(1), sys.native_port(2)
    f = 0.3 * sys.Pi @ (rng.normal(size=sys.n_cells) + 1j * rng.normal(size=sys.n_cells))
    ys = rng.normal(size=6)
    return [
        ("evolve", dict(u=0.4, H=H, gamma=0.1, process_noise=process_noise)),
        ("passive", dict(port_vec=b0, y_obs=float(ys[0]), zeta=0.6, obs_var=0.05, phase=0.3)),
        ("classical", dict(port_vec=b1, y_obs=float(ys[1]), obs_var=0.2, phase=-0.4, scale=1.3, offset=0.1)),
        ("write", dict(f=f)),
        ("evolve", dict(u=0.25, H=H, gamma=0.0, process_noise=process_noise)),
        ("passive", dict(port_vec=b2, y_obs=None, zeta=0.7, obs_var=0.0, phase=0.0)),  # unread tap
        ("classical", dict(port_vec=b2, y_obs=None, obs_var=0.1)),  # missing classical datum
        ("passive", dict(port_vec=b1, y_obs=float(ys[2]), zeta=0.4, obs_var=0.0, phase=1.1)),
        ("classical", dict(port_vec=b0, y_obs=float(ys[3]), obs_var=0.3, phase=0.7)),
    ]


def apply(target, op, kw):
    if op == "evolve":
        return target.evolve(kw["u"], H=kw["H"], gamma=kw["gamma"], process_noise=kw["process_noise"])
    if op == "passive":
        if isinstance(target, ObeliskSystem):
            if kw["y_obs"] is None:
                b = target._port_direction(kw["port_vec"])
                T_e = np.eye(target.n_cells, dtype=complex) + (math.sqrt(kw["zeta"]) - 1.0) * np.outer(b, b.conj())
                target._apply_linear(T_e)
                return {"log_likelihood": 0.0}
            return target.passive_port_observe(**kw)
        return target.passive_observe(**kw)
    if op == "classical":
        if isinstance(target, ObeliskSystem):
            return target.classical_port_observe(**kw)
        return target.classical_observe(**kw)
    if op == "write":
        return target.coherent_write(kw["f"])
    raise ValueError(op)


def batch_loglik(sys, xi0, P0, ops):
    bt = Batch(xi0, P0)
    for op, kw in ops:
        if op == "evolve":
            X_r, Q_d = evolve_maps(sys, kw["u"], kw["H"], kw["gamma"], kw["process_noise"])
            bt.linear(X_r)
            if kw["process_noise"] is not None:
                bt.noise(Q_d)
        elif op == "passive":
            b = kw["port_vec"]
            if kw["y_obs"] is not None:
                bt.read(passive_row(b, kw["zeta"], kw["phase"]), 0.5 + kw["obs_var"], kw["y_obs"])
            bt.linear(tap_real(b, kw["zeta"]))
        elif op == "classical":
            if kw["y_obs"] is not None:
                bt.read(classical_row(kw["port_vec"], kw.get("phase", 0.0), kw.get("scale", 1.0)),
                        kw["obs_var"], kw["y_obs"], kw.get("offset", 0.0))
        elif op == "write":
            bt.shift(to_quadratures(sys.Pi @ kw["f"]))
    return bt.loglik()


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class FiniteMixtureTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.sys = make_system(4)

    def _mixture(self, seed=3, K=3, atom=True):
        rng = np.random.default_rng(seed)
        comps = [random_component(self.sys, rng, rank=(None if k else 3)) for k in range(K)]
        if atom:
            comps[-1] = (comps[-1][0], np.zeros_like(comps[-1][1]))
        w = rng.dirichlet(np.ones(K))
        return w, [c[0] for c in comps], [c[1] for c in comps]

    # 1. K = 1 agreement with ObeliskSystem
    def test_k1_reproduces_obelisk_system_operation_by_operation(self) -> None:
        rng = np.random.default_rng(7)
        m, P = random_component(self.sys, rng)
        pn = ProcessNoise.distributed(0.05)
        ops = script(self.sys, np.random.default_rng(8), process_noise=pn)
        mix = FiniteCoherentMixture(self.sys, [1.0], [m], [P])
        ref = make_system(4)
        ref.set_gaussian_state(m, P)
        total = 0.0
        for op, kw in ops:
            r = apply(ref, op, kw)
            apply(mix, op, kw)
            if op in ("passive", "classical"):
                total += float(r["log_likelihood"])
            st = mix.component_states()[0]
            self.assertLess(float(np.max(np.abs(st["mean"] - ref.mean))), 1e-12)
            self.assertLess(float(np.max(np.abs(st["P_cl"] - ref.P_cl))), 1e-12)
            self.assertEqual(float(mix.weights[0]), 1.0)
        self.assertAlmostEqual(mix.log_evidence, total, places=11)
        # transfer path too
        mix2, info = mix.refine_cells(ref.cells)
        ref2, rinfo = ref.refine_cells(ref.cells)
        self.assertLess(float(np.max(np.abs(mix2.component_states()[0]["mean"] - ref2.mean))), 1e-12)
        self.assertAlmostEqual(info["lost_trace"], rinfo["lost_trace"], places=12)
        self.assertLess(self.sys.telemetry.passive_port_reads, 1)  # the host itself was never touched

    # 2. Predictive likelihood and posterior weights against an independent finite calculation
    def test_weights_and_evidence_match_independent_batch_likelihood(self) -> None:
        for pn in (None, ProcessNoise.from_sources(self.sys.S[:, [0, 2]], [0.3, 0.1])):
            w, means, covs = self._mixture(seed=11)
            ops = script(self.sys, np.random.default_rng(12), process_noise=pn)
            mix = FiniteCoherentMixture(self.sys, w, means, covs)
            for op, kw in ops:
                apply(mix, op, kw)
                self.assertGreaterEqual(mix.min_vphys_eig(), 0.5 - 1e-12)
            ll = np.array([batch_loglik(self.sys, to_quadratures(m), P, ops) for m, P in zip(means, covs)])
            joint = np.log(w) + ll
            lse = logsumexp(joint)
            self.assertLess(float(np.max(np.abs(mix.weights - np.exp(joint - lse)))), 1e-10)
            self.assertAlmostEqual(mix.log_evidence, lse, places=9)
            self.assertEqual(mix.capabilities()["mixture_operations"]["process_noise_steps"], 0 if pn is None else 2)

    def test_single_step_predictive_density_is_the_finite_mixture(self) -> None:
        w, means, covs = self._mixture(seed=5)
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        b, zeta, ov, ph, y = self.sys.native_port(1), 0.35, 0.1, 0.4, 0.8
        expect = []
        for wk, m, P in zip(w, means, covs):
            h = passive_row(b, zeta, ph)
            mu_y, s = float(h @ to_quadratures(m)), float(h @ P @ h) + 0.5 + ov
            expect.append(math.log(wk) - 0.5 * (math.log(2 * math.pi * s) + (y - mu_y) ** 2 / s))
        pred = mix.predict_passive(b, zeta, obs_var=ov, phase=ph)
        self.assertAlmostEqual(mix.predictive_log_density(pred, y), logsumexp(expect), places=12)
        r = mix.passive_observe(b, y, zeta, obs_var=ov, phase=ph)
        self.assertAlmostEqual(r["log_predictive"], logsumexp(expect), places=12)
        self.assertLess(float(np.max(np.abs(mix.weights - np.exp(np.array(expect) - logsumexp(expect))))), 1e-13)

    # 3. Aggregate covariance with the between-component term
    def test_aggregate_moments_include_between_component_term(self) -> None:
        w, means, covs = self._mixture(seed=21)
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        agg = mix.aggregate_moments()
        xis = [to_quadratures(m) for m in means]
        mu = sum(wk * x for wk, x in zip(w, xis))
        second = sum(wk * (P + np.outer(x, x)) for wk, x, P in zip(w, xis, covs))
        self.assertLess(float(np.max(np.abs(agg["xi"] - mu))), 1e-13)
        self.assertLess(float(np.max(np.abs(agg["P_cl"] - (second - np.outer(mu, mu))))), 1e-12)
        self.assertGreater(float(np.max(np.abs(agg["P_between"]))), 0.1)
        self.assertLess(agg["R_consistency_error"], 1e-12)  # R_bar = m_bar m_bar^H + C(P_bar)
        self.assertAlmostEqual(agg["eta"], mix.eta(), places=12)
        g = mix.as_gaussian_system()
        self.assertLess(float(np.max(np.abs(g.R - agg["R"]))), 1e-12)
        self.assertIsNot(g, mix.system)

    # 4. Classical and passive semantics, endpoints, missing data
    def test_classical_semantics_missing_and_deterministic(self) -> None:
        w, means, covs = self._mixture(seed=31)
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        b = self.sys.native_port(2)
        pred = mix.predict_classical(b, 0.3)
        h = classical_row(b, 0.0, 1.0)
        for k, P in enumerate(covs):
            self.assertAlmostEqual(pred["component_var"][k], float(h @ P @ h) + 0.3, places=12)  # no vacuum 1/2
        self.assertAlmostEqual(pred["component_var"][-1], 0.3, places=14)  # atom
        before = mix.component_states()
        for missing in (None, float("nan")):
            r = mix.classical_observe(b, missing, 0.3)
            self.assertTrue(r["missing"])
        self.assertEqual(mix.log_evidence, 0.0)
        for s0, s1 in zip(before, mix.component_states()):
            self.assertEqual(s0["log_weight"], s1["log_weight"])
            self.assertTrue(np.array_equal(s0["P_cl"], s1["P_cl"]))
        # noiseless read of an atom: deterministic law, rejected before anything changes
        with self.assertRaises(ValueError):
            mix.classical_observe(b, 0.1, 0.0)
        for s0, s1 in zip(before, mix.component_states()):
            self.assertEqual(s0["log_weight"], s1["log_weight"])
            self.assertTrue(np.array_equal(s0["mean"], s1["mean"]))
        # the same atom at weight 0 is inert, so the noiseless read is allowed
        w0 = np.array(w, dtype=float)
        w0[:-1] += w0[-1] / (len(w0) - 1)
        w0[-1] = 0.0
        mix0 = FiniteCoherentMixture(self.sys, w0, means, covs)
        mix0.classical_observe(b, 0.1, 0.0)
        self.assertEqual(float(mix0.weights[-1]), 0.0)

    def test_passive_zeta_endpoints_and_unread_tap(self) -> None:
        w, means, covs = self._mixture(seed=41)
        b = self.sys.native_port(0)
        # zeta = 1: no information and no change
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        before = mix.component_states()
        r = mix.passive_observe(b, 0.9, 1.0, obs_var=0.2)
        self.assertAlmostEqual(r["log_predictive"], -0.5 * (math.log(2 * math.pi * 0.7) + 0.81 / 0.7), places=13)
        self.assertLess(float(np.max(np.abs(mix.weights - w))), 1e-15)
        for s0, s1 in zip(before, mix.component_states()):  # gain and T_e - I vanish; only Pi round-off
            self.assertLess(float(np.max(np.abs(s0["mean"] - s1["mean"]))), 1e-13)
            self.assertLess(float(np.max(np.abs(s0["P_cl"] - s1["P_cl"]))), 1e-13)
        # zeta = 0: informative about the pre-tap field, then the port mode is emptied
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        r = mix.passive_observe(b, 0.9, 0.0)
        self.assertGreater(float(np.max(np.abs(mix.weights - w))), 1e-3)
        u = np.concatenate([b.real, b.imag])
        v = np.concatenate([-b.imag, b.real])
        for st in mix.component_states():
            self.assertLess(abs(np.vdot(b, st["mean"])), 1e-12)
            self.assertLess(float(np.linalg.norm(st["P_cl"] @ u)) + float(np.linalg.norm(st["P_cl"] @ v)), 1e-12)
        # unread tap: T_e on every component, weights fixed, energy leaves through the port
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        r = mix.passive_observe(b, None, 0.3)
        T_r = tap_real(b, 0.3)
        for m, P, st in zip(means, covs, mix.component_states()):
            self.assertLess(float(np.max(np.abs(st["xi"] - T_r @ to_quadratures(m)))), 1e-12)
            self.assertLess(float(np.max(np.abs(st["P_cl"] - T_r @ P @ T_r.T))), 1e-12)
        self.assertTrue(np.array_equal(mix.weights, FiniteCoherentMixture(self.sys, w, means, covs).weights))
        self.assertGreater(r["energy_extracted"], 0.0)
        self.assertEqual(mix.log_evidence, 0.0)
        with self.assertRaises(ValueError):
            mix.passive_observe(b, float("nan"), 0.3)  # a physical tap's value is not "missing data"

    def test_silence_across_components_with_reweighting_caveat(self) -> None:
        # Thm 1.7 / R-026 for homodyne: a component with zero port intensity is neither updated nor
        # disturbed, but its weight still moves because the other component's predictive differs.
        rng = np.random.default_rng(55)
        b = self.sys.native_port(0)
        u = np.concatenate([b.real, b.imag])
        v = np.concatenate([-b.imag, b.real])
        perp = np.eye(2 * self.sys.n_cells) - np.outer(u, u) - np.outer(v, v)
        r = self.sys.Pi @ (rng.normal(size=4) + 1j * rng.normal(size=4))
        m_sil = r - b * np.vdot(b, r)
        X = rng.normal(size=(8, 8))
        P_sil = self.sys._Pi_real @ perp @ X @ X.T @ perp @ self.sys._Pi_real
        m_live, P_live = random_component(self.sys, rng)
        mix = FiniteCoherentMixture(self.sys, [0.5, 0.5], [m_sil, m_live], [P_sil, P_live])
        r = mix.passive_observe(b, 1.7, 0.4, obs_var=0.1)
        st = mix.component_states()[0]
        self.assertLess(float(np.max(np.abs(st["mean"] - m_sil))), 1e-12)
        self.assertLess(float(np.max(np.abs(st["P_cl"] - P_sil))), 1e-12)
        self.assertAlmostEqual(r["prediction"]["component_mean"][0], 0.0, places=12)
        self.assertAlmostEqual(r["prediction"]["component_var"][0], 0.6, places=12)
        self.assertGreater(abs(float(mix.weights[0]) - 0.5), 1e-3)  # weight moves anyway

    def test_unread_tap_is_the_average_of_read_updates(self) -> None:
        w, means, covs = self._mixture(seed=51, K=2, atom=False)
        b, zeta, ov = self.sys.native_port(1), 0.45, 0.1
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        pred = mix.predict_passive(b, zeta, obs_var=ov)
        sd = math.sqrt(float(np.max(pred["component_var"])))
        lo = float(np.min(pred["component_mean"])) - 12 * sd
        hi = float(np.max(pred["component_mean"])) + 12 * sd
        ys = np.linspace(lo, hi, 601)
        acc_mean = np.zeros(2 * self.sys.n_cells)
        acc_second = np.zeros((2 * self.sys.n_cells,) * 2)
        dens = []
        for y in ys:
            m2 = mix.copy()
            r = m2.passive_observe(b, float(y), zeta, obs_var=ov)
            agg = m2.aggregate_moments()
            p = math.exp(r["log_predictive"])
            dens.append(p)
            acc_mean = acc_mean + p * agg["xi"]
            acc_second = acc_second + p * (agg["P_cl"] + np.outer(agg["xi"], agg["xi"]))
        dy = ys[1] - ys[0]
        self.assertAlmostEqual(float(np.sum(dens) * dy), 1.0, places=9)
        unread = mix.copy()
        unread.passive_observe(b, None, zeta)
        agg_u = unread.aggregate_moments()
        self.assertLess(float(np.max(np.abs(acc_mean * dy - agg_u["xi"]))), 1e-8)
        self.assertLess(float(np.max(np.abs(acc_second * dy - (agg_u["P_cl"] + np.outer(agg_u["xi"], agg_u["xi"]))))), 1e-8)

    def test_zero_weight_component_is_inert_and_attenuation_does_not_reweight(self) -> None:
        w, means, covs = self._mixture(seed=61)
        w_pos = np.array(w[:-1]) / float(np.sum(w[:-1]))
        with_zero = FiniteCoherentMixture(self.sys, list(w_pos) + [0.0], means, covs)
        without = FiniteCoherentMixture(self.sys, w_pos, means[:-1], covs[:-1])
        ops = script(self.sys, np.random.default_rng(62))
        for op, kw in ops:
            apply(with_zero, op, kw)
            apply(without, op, kw)
        self.assertEqual(float(with_zero.weights[-1]), 0.0)
        self.assertLess(float(np.max(np.abs(with_zero.weights[:-1] - without.weights))), 1e-14)
        self.assertAlmostEqual(with_zero.log_evidence, without.log_evidence, places=12)
        # attenuation: eta_k scales by e^{-2 gamma u}, weights untouched
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        w_before = mix.weights.copy()
        r = mix.evolve(0.5, gamma=0.7)
        self.assertTrue(np.array_equal(mix.weights, w_before))
        self.assertLess(float(np.max(np.abs(r["component_eta_after"] - math.exp(-0.7) * r["component_eta_before"]))), 1e-12)
        self.assertLess(r["energy_change"], 0.0)
        # coherent write: aggregate delta eta = 2 Re<m_bar, f> + |f|^2, weights untouched
        f = 0.4 * self.sys.Pi @ np.array([1.0, -0.5j, 0.3, 0.2])
        m_bar = mix.aggregate_moments()["mean"]
        r = mix.coherent_write(f)
        self.assertAlmostEqual(r["eta_after"] - r["eta_before"],
                               float(2 * np.real(np.vdot(m_bar, f)) + np.real(np.vdot(f, f))), places=12)
        self.assertTrue(np.array_equal(mix.weights, w_before))

    def test_invalid_parameters_are_rejected(self) -> None:
        w, means, covs = self._mixture(seed=71)
        bad_P = covs[0].copy()
        bad_P[0, 0] = -1.0
        cases = [
            ([-0.1, 0.6, 0.5], means, covs),
            ([0.5, 0.3, 0.1], means, covs),
            ([float("nan"), 0.5, 0.5], means, covs),
            (w, [means[0] * np.nan] + means[1:], covs),
            (w, means, [bad_P] + covs[1:]),
            (w, means[:2], covs),
            ([0.0, 0.0, 0.0], means, covs),
        ]
        for weights, ms, cs in cases:
            with self.assertRaises(ValueError):
                FiniteCoherentMixture(self.sys, weights, ms, cs)
        silent = make_system(4, extra=[(0.5, 0.5, 1.2)])  # coalesced d = 0 cell: structurally silent
        m_off = np.zeros(5, dtype=complex)
        m_off[4] = 1.0
        with self.assertRaises(ValueError):
            FiniteCoherentMixture(silent, [1.0], [m_off], [np.zeros((10, 10))])

        class Sub(ObeliskSystem):
            pass

        sub = Sub(axiom="A", cells=self.sys.cells, orders=ORDERS)
        with self.assertRaises(TypeError):
            FiniteCoherentMixture(sub, [1.0], [means[0]], [covs[0]])
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        with self.assertRaises(ValueError):
            mix.passive_observe(self.sys.native_port(0), 0.1, 1.5)

    # 5. Immutability and independent copies
    def test_prediction_does_not_mutate_and_copies_are_independent(self) -> None:
        w, means, covs = self._mixture(seed=81)
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        before = mix.component_states()
        mix.predict_passive(self.sys.native_port(0), 0.5, phase=0.2)
        mix.predict_classical(self.sys.native_port(1), 0.1)
        for s0, s1 in zip(before, mix.component_states()):
            self.assertEqual(s0["log_weight"], s1["log_weight"])
            self.assertTrue(np.array_equal(s0["mean"], s1["mean"]))
            self.assertTrue(np.array_equal(s0["P_cl"], s1["P_cl"]))
        self.assertEqual(mix.log_evidence, 0.0)
        fork = mix.copy()
        fork.passive_observe(self.sys.native_port(0), 1.2, 0.5)
        fork.evolve(0.3, gamma=0.2)
        for s0, s1 in zip(before, mix.component_states()):
            self.assertEqual(s0["log_weight"], s1["log_weight"])
            self.assertTrue(np.array_equal(s0["mean"], s1["mean"]))
        self.assertIsNot(fork.system, mix.system)
        self.assertIsNot(fork.telemetry, mix.telemetry)
        self.assertEqual(mix.telemetry.passive_reads, 0)
        st = mix.component_states()
        st[0]["P_cl"][0, 0] += 99.0  # returned arrays are copies
        self.assertTrue(np.array_equal(mix.component_states()[0]["P_cl"], before[0]["P_cl"]))

    # 6. Native relabeling and transfers
    def test_relabeling_and_exact_split_are_isometric_and_shift_is_lossy(self) -> None:
        w, means, covs = self._mixture(seed=91)
        mix = FiniteCoherentMixture(self.sys, w, means, covs, labels=["a", "b", "c"])
        perm = [2, 0, 3, 1]
        relabeled, info = mix.adapt(new_cells=[self.sys.cells[i] for i in perm])
        self.assertTrue(info["isometric_on_support"])
        self.assertFalse(info["lossy"])
        self.assertLess(abs(info["lost_trace"]), 1e-12)
        self.assertEqual(relabeled.labels, ["a", "b", "c"])
        self.assertTrue(np.array_equal(relabeled.weights, mix.weights))
        for new_j, old_j in enumerate(perm):
            p_old = mix.predict_passive(mix.native_port(old_j), 0.5, phase=0.3)
            p_new = relabeled.predict_passive(relabeled.native_port(new_j), 0.5, phase=0.3)
            self.assertLess(float(np.max(np.abs(p_old["component_mean"] - p_new["component_mean"]))), 1e-10)
            self.assertLess(float(np.max(np.abs(p_old["component_var"] - p_new["component_var"]))), 1e-10)

        # Exact refinement: split cell 0 into two copies at half weight (split invariance, section 6)
        split_cells = [self.sys.cells[0], self.sys.cells[0]] + list(self.sys.cells[1:])
        split, info = mix.refine_cells(split_cells, new_weights=[0.5, 0.5, 1.0, 1.0, 1.0])
        self.assertTrue(info["isometric_on_support"])
        self.assertFalse(info["lossy"])
        self.assertAlmostEqual(info["eta_after"], info["eta_before"], places=10)
        for old_j, new_j in ((0, 0), (0, 1), (2, 3)):
            p_old = mix.predict_passive(mix.native_port(old_j), 0.6)
            p_new = split.predict_passive(split.native_port(new_j), 0.6)
            self.assertLess(float(np.max(np.abs(p_old["component_mean"] - p_new["component_mean"]))), 1e-9)

        # Genuine loss: coarsen onto shifted cells
        shifted = [SmoothCell(a=c.a, b=c.b, theta=c.theta + 0.6) for c in self.sys.cells[:3]]
        coarse, info = mix.refine_cells(shifted)
        self.assertTrue(info["lossy"])
        self.assertFalse(info["isometric_on_support"])
        self.assertGreater(info["lost_trace"], 1e-3)
        self.assertAlmostEqual(info["retained_trace"] + info["lost_trace"], info["eta_before"], places=10)
        self.assertAlmostEqual(info["retained_trace"], info["eta_after"], places=10)
        self.assertTrue(np.array_equal(coarse.weights, mix.weights))  # loss never reweights hypotheses
        self.assertGreaterEqual(coarse.min_vphys_eig(), 0.5 - 1e-12)
        self.assertEqual(coarse.telemetry.lossy_transfers, 1)

    # 7. Exact mixture vs the Gaussian-reference decoder (Thm 2.1')
    def test_reference_decoder_agrees_in_theorem_regime(self) -> None:
        w, means, covs = self._mixture(seed=101)
        mix = FiniteCoherentMixture(self.sys, w, means, covs)
        dec = GaussianReferenceDecoder(self.sys, w, means, covs)
        rng = np.random.default_rng(102)
        ops = [op for op in script(self.sys, rng) if not (op[0] == "evolve" and op[1]["process_noise"])]
        for op, kw in ops:
            apply(mix, op, kw)
            apply(dec, op, kw)
        # adaptive control: a write chosen from the data seen so far (recorded by the decoder's map)
        f = 0.2 * float(mix.aggregate_moments()["xi"][0]) * self.sys.native_port(3)
        mix.coherent_write(f)
        dec.coherent_write(f)
        y = float(rng.normal())
        mix.passive_observe(self.sys.native_port(3), y, 0.5, obs_var=0.1)
        dec.passive_observe(self.sys.native_port(3), y, 0.5, obs_var=0.1)
        # an isometric relabeling transfer keeps the theorem's conditions
        mix, _ = mix.adapt(new_cells=[self.sys.cells[i] for i in (1, 0, 3, 2)])
        dec = dec.refine_cells([self.sys.cells[i] for i in (1, 0, 3, 2)], new_weights=np.ones(4))
        y = float(rng.normal())
        mix.passive_observe(mix.native_port(0), y, 0.3, phase=0.5)
        dec.passive_observe(mix.native_port(0), y, 0.3, phase=0.5)
        res = dec.decode()
        self.assertTrue(res["applicable"], res["reasons"])
        self.assertLess(float(np.max(np.abs(res["weights"] - mix.weights))), 1e-9)
        self.assertAlmostEqual(res["log_evidence_mixture_implied"], mix.log_evidence, places=8)
        self.assertGreater(res["kernel_min_eig"], -1e-9)  # Lambda = J >= 0
        self.assertLess(res["pullback_residual_mean"] + res["pullback_residual_P"], 1e-9)

    def test_reference_decoder_reports_inapplicable_outside_regime(self) -> None:
        w, means, covs = self._mixture(seed=111)
        b = self.sys.native_port(0)
        dec = GaussianReferenceDecoder(self.sys, w, means, covs)
        dec.evolve(0.3, gamma=0.1, process_noise=ProcessNoise.distributed(0.1))
        r = dec.decode()
        self.assertFalse(r["applicable"])
        self.assertTrue(any("process noise" in s for s in r["reasons"]))
        self.assertNotIn("weights", r)
        dec = GaussianReferenceDecoder(self.sys, w, means, covs)
        dec.passive_observe(b, 0.4, 0.0)  # zeta = 0: rank-dropping retained map
        r = dec.decode()
        self.assertFalse(r["applicable"])
        self.assertTrue(any("not invertible" in s for s in r["reasons"]))
        # rank-dropping coarse transfer
        dec = GaussianReferenceDecoder(self.sys, w, means, covs)
        dec = dec.refine_cells(list(self.sys.cells[:2]))
        self.assertFalse(dec.decode()["applicable"])
        # a reference prior that does not cover a hypothesis
        q_only = np.diag([1.0] * self.sys.n_cells + [0.0] * self.sys.n_cells)
        dec = GaussianReferenceDecoder(self.sys, w, means, covs, reference_mean=means[0], reference_P=q_only)
        self.assertFalse(dec.decode()["applicable"])

    # 8. Native-port parity preparation (Prop 2.3')
    def test_native_port_parity_preparation(self) -> None:
        sys3 = make_system(3)
        self.assertEqual(sys3.rank, 3)
        a, zeta = 1.3, 0.5
        weights, means, covs, labels = parity_cube_components(sys3, a)
        ports = [sys3.native_port(j) for j in range(3)]
        M = native_readout_matrix(sys3, ports, zeta, amplitude=a)
        perm = permanent3(M)
        self.assertAlmostEqual(perm, 1.975, places=3)  # theory note, Prop 2.3'
        # class averages of the cubic product witness are chi * perm(M), for readings linear in x
        for chi in (1, -1):
            xs = [np.array(lab[0], dtype=float) for lab in labels if lab[1] == chi]
            self.assertAlmostEqual(float(np.mean([np.prod(M @ x) for x in xs])), chi * perm, places=12)
        # the two halves have identical Gaussian (m, P_cl): internal Gaussian LR is exactly 1
        halves = {}
        for chi in (1, -1):
            idx = [k for k, lab in enumerate(labels) if lab[1] == chi]
            halves[chi] = FiniteCoherentMixture(sys3, [0.25] * 4, [means[k] for k in idx],
                                                [covs[k] for k in idx]).aggregate_moments()
        self.assertLess(float(np.max(np.abs(halves[1]["P_cl"] - halves[-1]["P_cl"]))), 1e-13)
        self.assertLess(float(np.max(np.abs(halves[1]["xi"] - halves[-1]["xi"]))), 1e-13)

        mix = FiniteCoherentMixture(sys3, weights, means, covs, labels)
        dec = GaussianReferenceDecoder(sys3, weights, means, covs)
        rng = np.random.default_rng(4)
        x_true = np.array([1.0, -1.0, -1.0])
        ys = M @ x_true + math.sqrt(0.5) * rng.normal(size=3)
        for b, y in zip(ports, ys):
            mix.passive_observe(b, float(y), zeta)
            dec.passive_observe(b, float(y), zeta)
        # independent direct enumeration over the 8 atoms: y ~ N(M x, I / 2)
        ll = np.array([-0.5 * float(np.sum((ys - M @ np.array(lab[0])) ** 2)) / 0.5 for lab in labels])
        post = np.exp(ll - logsumexp(ll))
        self.assertLess(float(np.max(np.abs(mix.weights - post))), 1e-12)
        p_plus = float(sum(wk for wk, lab in zip(mix.weights, labels) if lab[1] == 1))
        self.assertAlmostEqual(p_plus, float(sum(p for p, lab in zip(post, labels) if lab[1] == 1)), places=12)
        res = dec.decode()
        self.assertTrue(res["applicable"], res["reasons"])
        self.assertLess(float(np.max(np.abs(res["weights"] - mix.weights))), 1e-10)

    def test_decoder_passive_observe_validates_nonfinite_inputs_and_public_unread_tap(self) -> None:
        sys3 = make_system(3)
        weights, means, covs, _ = parity_cube_components(sys3, 1.0)
        dec = GaussianReferenceDecoder(sys3, weights, means, covs)
        b = sys3.native_port(0)
        for bad_y in (float("nan"), float("inf"), float("-inf")):
            with self.assertRaises(ValueError):
                dec.passive_observe(b, bad_y, 0.5)
        for bad_ov in (-0.1, float("nan"), float("inf")):
            with self.assertRaises(ValueError):
                dec.passive_observe(b, None, 0.5, obs_var=bad_ov)
        # Public ObeliskSystem.apply_unread_tap matches unconditional tap attenuation
        eta_before = sys3.eta
        res = sys3.apply_unread_tap(b, 0.25)
        self.assertAlmostEqual(res["eta_before"], eta_before, places=12)
        self.assertAlmostEqual(res["energy_extracted"], eta_before - sys3.eta, places=12)


@unittest.skipUnless(HAS_NUMPY, "NumPy required")
class ClassicalObserveOverflowTests(unittest.TestCase):
    def test_huge_observation_is_a_clear_value_error_and_leaves_state_untouched(self) -> None:
        sysm = make_system(4)
        rng = np.random.default_rng(5)
        comps = [random_component(sysm, rng) for _ in range(2)]
        mix = FiniteCoherentMixture(sysm, [0.5, 0.5], [c[0] for c in comps], [c[1] for c in comps])
        w0, eta0, ev0 = mix.weights.copy(), mix.eta(), mix.log_evidence
        states0 = [(c["mean"].copy(), c["P_cl"].copy()) for c in mix.component_states()]
        reads0 = mix.telemetry.classical_reads
        with self.assertRaises(ValueError) as cm:
            mix.classical_observe(sysm.native_port(0), 1e200, 0.05)
        self.assertNotIsInstance(cm.exception, OverflowError)
        self.assertTrue(np.array_equal(w0, mix.weights))
        self.assertEqual((eta0, ev0, reads0), (mix.eta(), mix.log_evidence, mix.telemetry.classical_reads))
        for (m, P), c in zip(states0, mix.component_states()):
            self.assertTrue(np.array_equal(m, c["mean"]) and np.array_equal(P, c["P_cl"]))


if __name__ == "__main__":
    unittest.main()


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class DecoderAfterRefineTests(unittest.TestCase):
    def test_decoder_applies_operations_after_refine(self) -> None:
        cells = [SmoothCell(0.65, 0.30, 2.0 * math.pi * k / 3) for k in range(3)]
        s = ObeliskSystem("A", cells, cell_weights=[2.0 * math.pi / 3] * 3, orders=(14, 10, 24),
                          roughness_scale="none")
        means = [1.2 * (s.Pi @ (sgn * np.ones(3, complex))) for sgn in (1.0, -1.0)]
        dec = GaussianReferenceDecoder(s, [0.5, 0.5], means, [np.zeros((6, 6))] * 2)
        bigger = cells + [SmoothCell(0.5, 0.2, 0.3)]
        dec2 = dec.refine_cells(bigger)
        n = dec2._ref.n_cells
        dec2.evolve(0.1)
        dec2.coherent_write(0.1 * np.ones(n, dtype=complex))
        dec2.passive_observe(dec2._ref.native_port(0), 0.2, 0.5, obs_var=0.05)
        self.assertEqual(dec2.B.shape[0], 2 * n)
