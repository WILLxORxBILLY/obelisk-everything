"""Unit checks for py/quadrant_inference.py (LAW-AS-NETWORK.md N4 built). Agent-written 2026-11-09. Standard library
only. No data; nothing fitted. The statistical check on many records is py/check_quadrant_score.py.
Pinned 2026-11-09 about 19:00 CST (agent-written), after Billy's rulings of 18:08 CST: QI9 enumerates the histories
behind one recorded 30-moment record of the law as it stood before 18:08 (11 ambiguous moments), so that record passes
RECORD (symmetric_poles=False). The filter's model (kinetic_ising.pi_update and the features) has no cross-reaction term
yet, so it scores records of the law before 18:08 only; UNIFIED-MODEL-20261109.md §6.8.
Updated about 19:32 CST (agent-written), on Billy's order of 19:27 CST: the filter and the likelihood now carry the
cross-reaction term and quadrant baselines, symmetric by default. QI3 scores a record of StochasticThresholdField (the law
before 18:08), so it passes symmetric_poles=False. The 18:08 filter is checked in QI10 to QI12."""
import itertools
import math
import random
import unittest

from field_law_stochastic import StochasticThresholdField
from kinetic_ising import decisions, grad, loglik, natural_params
from quadrant_inference import conditional_sample, counts, particle_filter


class Sampler(unittest.TestCase):

    def test_QI1_the_conditional_draw_is_exactly_the_law_given_the_count(self):
        ps = [0.2, 0.7, 0.5, 0.9]
        for n in range(5):
            exact = {}
            for bits in itertools.product((0, 1), repeat=4):
                if sum(bits) == n:
                    exact[bits] = math.prod(p if b else 1 - p for p, b in zip(ps, bits))
            Z = sum(exact.values())
            rng = random.Random(n)
            seen = {}
            for _ in range(40000):
                z, draw = conditional_sample(ps, n, rng)
                self.assertAlmostEqual(z, Z, places=12)
                seen[tuple(draw)] = seen.get(tuple(draw), 0) + 1
            for bits, pr in exact.items():
                self.assertAlmostEqual(seen.get(bits, 0) / 40000, pr / Z, delta=0.01)


class Exactness(unittest.TestCase):

    def test_QI2_with_every_cell_observed_the_filter_is_the_exact_likelihood_and_score(self):
        f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=21)
        for _ in range(60):
            f.step()
        th = natural_params(6.0, 0.4, 0.25)                 # any point
        singletons = [[j] for j in range(24)]
        logZ, score = particle_filter(counts(f.history, singletons), th, N=4, groups=singletons, seed=1)
        D = decisions(f.history, trigger=(10, 0))
        self.assertAlmostEqual(logZ, loglik(th, D), places=8)
        for a, b in zip(score, grad(th, D)):
            self.assertAlmostEqual(a, b, places=8)

    def test_QI3_quadrant_records_carry_less_than_cell_records(self):
        """Many cell histories fit one quadrant record, so the quadrant likelihood is at least the cell one."""
        f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=22)
        for _ in range(60):
            f.step()
        th = natural_params(6.0, 0.5, 0.3)
        logZ, _ = particle_filter(counts(f.history), th, N=128, seed=2, symmetric_poles=False)
        self.assertGreater(logZ, loglik(th, decisions(f.history, trigger=(10, 0), symmetric_poles=False)))


class Fixes(unittest.TestCase):
    """Billy's corrections of 15:00: stable probabilities; fixed-lag smoothing."""

    def test_QI4_a_near_certain_cell_keeps_its_true_chance_of_staying_dark(self):
        from kinetic_ising import sig
        eta = 40.0
        Z, draw = conditional_sample([sig(eta), 0.5], 1, random.Random(1), qs=[sig(-eta), 0.5])
        self.assertGreater(Z, 0.0)
        self.assertAlmostEqual(Z, sig(eta) * 0.5 + sig(-eta) * 0.5, places=15)
        Z0, _ = conditional_sample([sig(eta)], 0, random.Random(1), qs=[sig(-eta)])
        self.assertAlmostEqual(Z0 / math.exp(-eta), 1.0, places=9)     # e^-40, not 0
        self.assertEqual(1 - sig(eta), 0.0)                              # what the old code computed

    def test_QI5_inclusion_probabilities_are_exact(self):
        ps = [0.2, 0.7, 0.5, 0.9]
        for n in range(1, 4):
            Z, _, incl = conditional_sample(ps, n, random.Random(0), inclusion=True)
            for k in range(4):
                num = sum(math.prod(p if b else 1 - p for p, b in zip(ps, bits))
                          for bits in itertools.product((0, 1), repeat=4) if sum(bits) == n and bits[k])
                self.assertAlmostEqual(incl[k], num / Z, places=12)

    def test_QI6_fixed_lag_is_exact_when_every_cell_is_observed(self):
        f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=21)
        for _ in range(60):
            f.step()
        th = natural_params(6.0, 0.4, 0.25)
        singletons = [[j] for j in range(24)]
        for lag in (1, 5, 30):
            logZ, score = particle_filter(counts(f.history, singletons), th, N=4, groups=singletons, seed=1, lag=lag)
            D = decisions(f.history, trigger=(10, 0))
            self.assertAlmostEqual(logZ, loglik(th, D), places=8)
            for a_, b_ in zip(score, grad(th, D)):
                self.assertAlmostEqual(a_, b_, places=8)


class EndogenousPersuadability(unittest.TestCase):
    """Billy's order of about 15:56: the filter scores records under endogenous persuadability as well as pi = 1."""
    LAWS = {"the law, fast": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open",
                                  excitation="multiplicative"),
            "the law, slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1, order="close_then_open",
                                  excitation="multiplicative"),
            "additive record, slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1,
                                          order="close_then_open", excitation="additive")}

    @staticmethod
    def record(law, seed=21, T=60, **kw):
        from integrated_law import IntegratedField
        f = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=seed, pi_law=law, **kw)
        for _ in range(T):
            f.step()
        return f

    def test_QI7_with_every_cell_observed_the_endogenous_filter_is_the_exact_likelihood_and_score(self):
        from kinetic_ising import decisions_pi, plain
        th = natural_params(6.0, 0.4, 0.25)
        singletons = [[j] for j in range(24)]
        for name, law in self.LAWS.items():
            f = self.record(law)
            D = plain(decisions_pi(f.history, law, trigger=(10, 0, 2.0)))
            for lag in (None, 5):
                logZ, score = particle_filter(counts(f.history, singletons), th, N=4, groups=singletons, seed=1,
                                              trigger=(10, 0, 2.0), pi_law=law, lag=lag)
                self.assertAlmostEqual(logZ, loglik(th, D), places=8, msg=name)
                for a_, b_ in zip(score, grad(th, D)):
                    self.assertAlmostEqual(a_, b_, places=8, msg=name)

    def test_QI8_with_the_gates_held_open_the_endogenous_filter_is_the_plain_one(self):
        """pi0 = 1 and nothing opening, closing or relaxing: pi stays 1, and on a quadrant record the endogenous
        option draws and weighs exactly as the plain filter does."""
        held = dict(pi0=1.0, alpha=0.0, gamma=0.0, lam=0.0, kappa_pi=0.0)
        f = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=22)
        for _ in range(60):
            f.step()
        th = natural_params(6.0, 0.5, 0.3)
        a = particle_filter(counts(f.history), th, N=64, seed=2)
        b = particle_filter(counts(f.history), th, N=64, seed=2, trigger=(10, 0, 2.0), pi_law=held)
        self.assertEqual(a[0], b[0])
        self.assertEqual(a[1], b[1])

    def test_QI9_with_one_hidden_pair_the_endogenous_filter_is_unbiased_for_the_exact_likelihood(self):
        """Cells 5 and 6 are merged into one group, every other cell is observed. Then the histories consistent with
        the record differ only where the pair's count is 1, and they can be enumerated: the exact likelihood is the sum
        of their complete-record likelihoods (histories that fire a refractory cell have probability 0). The filter's
        estimate of p(record) must be unbiased: its mean over 40 runs within 3 standard errors of the exact value.
        (The record, seed 21 and 30 moments, was chosen because it has only 11 such moments, 2,048 histories.
        Written after QI9's first form failed: on 60-moment quadrant records under endogenous pi the log estimate is
        biased low far more than at pi = 1 and needs thousands of particles; LAW-AS-NETWORK §10.5.)
        As run at about 16:50: 32 of the 2,048 assignments respect refractoriness and the true history carries 97% of
        the exact likelihood, so the hidden pair is nearly determined and this is a weak test of the hidden-state
        machinery; mean Zhat/Z 1.008, standard error 0.046, range 0.46 to 1.67."""
        import itertools
        from kinetic_ising import decisions_pi, plain
        law = self.LAWS["the law, fast"]
        f = self.record(law, seed=21, T=30, symmetric_poles=False)
        H = f.history
        th = natural_params(6.0, 0.4, 0.25)
        groups = [[j] for j in range(24) if j not in (5, 6)] + [[5, 6]]
        amb = [(X, s) for X in "MK" for s in range(1, 31) if H[X][s][5] + H[X][s][6] == 1]
        self.assertEqual(len(amb), 11)
        terms = []
        for bits in itertools.product((0, 1), repeat=len(amb)):
            G = {X: [list(r) for r in H[X]] for X in "MK"}
            for (X, s), b in zip(amb, bits):
                G[X][s][5], G[X][s][6] = (1, 0) if b else (0, 1)
            if any(G[X][s][c] and any(G[X][u][c] for u in range(max(0, s - 3), s)) for X in "MK"
                   for s in range(1, 31) for c in (5, 6)):
                continue                                        # a refractory cell fired: probability 0
            terms.append(loglik(th, plain(decisions_pi(G, law, trigger=(10, 0, 2.0)))))
        top = max(terms)
        logZ = top + math.log(sum(math.exp(t - top) for t in terms))
        ratios = [math.exp(particle_filter(counts(H, groups), th, N=16, groups=groups, seed=sd, trigger=(10, 0, 2.0),
                                           pi_law=law)[0] - logZ) for sd in range(40)]
        m = sum(ratios) / len(ratios)
        se = (sum((r - m) ** 2 for r in ratios) / (len(ratios) - 1) / len(ratios)) ** 0.5
        self.assertLess(abs(m - 1.0), 3 * se + 1e-12, (m, se, len(terms)))


# ------------------------------------------------------------------ Billy's rulings of 18:08 in the filter (19:27)
THQ = [0.9, 0.9, 0.9, 1.2]
GQ = [0.3, 0.2, 0.3, 0.1]
FAST = dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1)


def record_1808(seed, T=60, trigger=(10, 0, 2.0), **kw):
    from integrated_law import IntegratedField
    f = IntegratedField(chi=0.5, load=kw.pop("load", 0.3), trigger=trigger, beta=6.0, seed=seed, **kw)
    for _ in range(T):
        f.step()
    return f


class SymmetricLaw(unittest.TestCase):

    def test_QI10_with_every_cell_observed_the_1808_filter_is_the_exact_likelihood_and_score(self):
        """Each cell its own group: the draw is forced, so log p(record) and the score equal the closed-form ones of
        kinetic_ising, under symmetric poles, a separate beta*kappa_MK, quadrant baselines, endogenous persuadability,
        and a counter trigger."""
        from kinetic_ising import decisions_pi, plain
        singletons = [[j] for j in range(24)]
        cases = [(dict(), dict(), None, (10, 0, 2.0)),
                 (dict(kappa_MK=0.2), dict(separate_MK=True), None, (10, 0, 2.0)),
                 (dict(theta=THQ, load=GQ), dict(quadrant_constants=True), None, (10, 0, 2.0)),
                 (dict(theta=THQ, load=GQ, pi_law=dict(FAST)), dict(quadrant_constants=True), FAST, (10, 0, 2.0)),
                 (dict(), dict(), None, (10, 4, 2.0, "K"))]
        for fkw, lay, law, trig in cases:
            f = record_1808(31, trigger=trig, **dict(fkw))
            th = natural_params(6.0, 0.4, 0.25, **lay)                # any point, in the layout's shape
            if law:
                D = plain(decisions_pi(f.history, law, trigger=trig, **lay))
            else:
                D = decisions(f.history, trigger=trig, **lay)
            logZ, score = particle_filter(counts(f.history, singletons), th, N=4, groups=singletons, seed=1,
                                          trigger=trig, pi_law=law, lag=5, **lay)
            self.assertAlmostEqual(logZ, loglik(th, D), places=8, msg=str(lay))
            for a_, b_ in zip(score, grad(th, D)):
                self.assertAlmostEqual(a_, b_, places=8, msg=str(lay))

    def test_QI11_on_quadrant_records_of_the_1808_law_no_particle_dies(self):
        """Exact counts and the conditional draw: on quadrant records of the symmetric law (one with quadrant
        constants) no particle ever loses its weight, at the truth and away from it."""
        from kinetic_ising import names
        for seed, fkw, lay in ((41, dict(), dict()), (42, dict(), dict()),
                               (43, dict(theta=THQ, load=GQ), dict(quadrant_constants=True))):
            f = record_1808(seed, T=80, **dict(fkw))
            th = natural_params(6.0, 0.5, fkw.get("load", 0.3), theta=fkw.get("theta", 0.9), **lay)
            for pt in (th, [v + (1.0 if k == 1 else 0.0) for k, v in enumerate(th)]):
                st = {}
                logZ, score = particle_filter(counts(f.history), pt, N=64, seed=seed, lag=10, stats=st, **lay)
                self.assertEqual(st, dict(dead=0, failed=False), seed)
                self.assertTrue(math.isfinite(logZ))
                self.assertEqual(len(score), len(names(**lay)))

    def test_QI12_the_layout_is_checked_and_the_law_before_1808_is_reached_exactly(self):
        """theta of the wrong length is refused; symmetric_poles=False is the filter of before, draw for draw."""
        f = record_1808(44, T=40)
        with self.assertRaises(ValueError):
            particle_filter(counts(f.history), natural_params(6.0, 0.5, 0.3), N=8, quadrant_constants=True)
        g = StochasticThresholdField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=22)
        for _ in range(40):
            g.step()
        th = natural_params(6.0, 0.5, 0.3)
        a = particle_filter(counts(g.history), th, N=32, seed=3, lag=10, symmetric_poles=False)
        b = particle_filter(counts(g.history), th, N=32, seed=3, lag=10)
        self.assertNotEqual(a, b)                                   # the symmetric filter is a different model
        singletons = [[j] for j in range(24)]
        c = particle_filter(counts(g.history, singletons), th, N=4, groups=singletons, seed=1, symmetric_poles=False)
        self.assertAlmostEqual(c[0], loglik(th, decisions(g.history, trigger=(10, 0), symmetric_poles=False)),
                               places=8)


if __name__ == "__main__":
    unittest.main()
