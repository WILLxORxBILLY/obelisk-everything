"""Checks for LAW-AS-NETWORK.md §1: the noisy field law as a kinetic Ising network, its exact likelihood where cells
are observed, and what the quadrant coding can and cannot identify. Agent-written 2026-11-09. Standard library only.
All records here are simulated by the law itself; no data are used and nothing is fitted.
Pinned 2026-11-09 about 19:32 CST (agent-written), after Billy's order of 19:27 CST made the likelihood's poles symmetric
by default: KI1 and KI4 score records of StochasticThresholdField, the law before 18:08, so their decisions() calls pass
symmetric_poles=False. The 18:08 likelihood is checked in KI9 to KI12."""
import cmath
import math
import random
import unittest

from field_law_stochastic import StochasticThresholdField
from kinetic_ising import (PSI, decisions, dft, grad, hessian, loglik, natural_params, sig, sym_eigenvalues)


class Recording(StochasticThresholdField):
    """The noisy law, logging beta * margin at every eligible decision (in the order the law takes them)."""

    def __init__(self, *a, **k):
        super().__init__(*a, **k)
        self.log = []

    def _fires(self, margin):
        self.log.append(self.beta * margin)
        return super()._fires(margin)


def simulate(chi, load, beta, seed, T=120, trigger=(10, 0, 2.0)):
    f = Recording(chi=chi, load=load, beta=beta, seed=seed, trigger=trigger)
    for _ in range(T):
        f.step()
    return f


class ExactLikelihood(unittest.TestCase):

    def test_KI1_features_from_the_record_reproduce_the_laws_own_margins(self):
        for chi, load, beta, seed in ((0.5, 0.0, 6.0, 1), (0.0, 0.3, 8.0, 2), (0.5, 0.3, 5.0, 3)):
            f = simulate(chi, load, beta, seed)
            D = decisions(f.history, trigger=(10, 0), symmetric_poles=False)
            th = natural_params(beta, chi, load)
            self.assertEqual(len(D), len(f.log))
            for (x, _y), eta in zip(D, f.log):
                self.assertAlmostEqual(sum(t * v for t, v in zip(th, x)), eta, places=9)

    def test_KI2_the_gradient_is_exact(self):
        f = simulate(0.5, 0.3, 6.0, 4)
        D = decisions(f.history, trigger=(10, 0))
        th = natural_params(6.0, 0.4, 0.2)                     # any point, not only the truth
        g = grad(th, D)
        for k in range(len(th)):
            e = 1e-6
            up = th[:]; up[k] += e
            dn = th[:]; dn[k] -= e
            fd = (loglik(up, D) - loglik(dn, D)) / (2 * e)
            self.assertAlmostEqual(g[k], fd, delta=1e-4 * max(1.0, abs(fd)))

    def test_KI3_the_log_likelihood_is_concave_in_the_natural_parameters(self):
        f = simulate(0.5, 0.3, 6.0, 5, T=200)
        D = decisions(f.history, trigger=(10, 0))
        ev = sym_eigenvalues(hessian(natural_params(6.0, 0.5, 0.3), D))
        self.assertLessEqual(max(ev), 1e-9)
        self.assertLess(ev[-1], 0.0)                          # strictly: every direction is curved here

    def test_KI4_the_score_has_mean_zero_at_the_truth_and_not_elsewhere(self):
        th = natural_params(6.0, 0.5, 0.3)
        scores = []
        for seed in range(500, 560):
            f = simulate(0.5, 0.3, 6.0, seed, T=100)
            scores.append(grad(th, decisions(f.history, trigger=(10, 0), symmetric_poles=False)))
        n = len(scores)
        for k in (0, 1, 2, 3, 4, 5):                          # the trigger acts once per record; too rare to test
            m = sum(s[k] for s in scores) / n
            sd = math.sqrt(sum((s[k] - m) ** 2 for s in scores) / (n - 1))
            self.assertLess(abs(m), 4 * sd / math.sqrt(n), f"component {k}")
        wrong = th[:]
        wrong[1] += 1.0                                       # beta*wK off by one
        m = [sum(v) / n for v in zip(*[grad(wrong, decisions(simulate(0.5, 0.3, 6.0, s, T=100).history, trigger=(10, 0), symmetric_poles=False))
                                     for s in range(500, 520)])]
        self.assertLess(m[1], 0.0)                            # the score points back toward the truth

    def test_KI5_only_the_natural_parameters_are_identifiable(self):
        """Scale: (beta, everything else) and (c beta, everything else / c) give the same record law. Shift: G and
        theta enter only through G - theta. So beta, G and theta cannot each be learned; their combinations can."""
        a = natural_params(6.0, 0.5, 0.3, theta=0.9, kappa_E=0.05, kappa_K=0.5, phi=0.15, trig=2.0, w=1.0)
        b = natural_params(3.0, 0.5, 0.6, theta=1.8, kappa_E=0.10, kappa_K=1.0, phi=0.30, trig=4.0, w=2.0)
        c = natural_params(6.0, 0.5, 0.5, theta=1.1)
        for x, y in zip(a, b):
            self.assertAlmostEqual(x, y, places=12)
        for x, y in zip(a, c):
            self.assertAlmostEqual(x, y, places=12)


class WhatTheQuadrantsCanCarry(unittest.TestCase):

    def test_KI6_the_quadrant_coding_is_a_rank_four_projection(self):
        """Counts per quadrant are 4 numbers from 24 cells: many cell states give the same record."""
        from kinetic_ising import QUAD_OF
        same = {}
        for x in range(1 << 12):                              # all states of the first half ring, for a count
            a = [(x >> j) & 1 for j in range(12)] + [0] * 12
            key = tuple(sum(a[j] for j in range(24) if QUAD_OF[j] == q) for q in ("outer", "output", "inner", "input"))
            same[key] = same.get(key, 0) + 1
        self.assertGreater(max(same.values()), 100)
        # two different cell histories with the same quadrant record have different likelihoods, so the record's
        # likelihood is a sum over all of them: a hidden-state likelihood, not the closed form of KI1
        f = simulate(0.5, 0.0, 6.0, 7)
        D1 = decisions(f.history, trigger=(10, 0))
        g = {"M": [row[:] for row in f.history["M"]], "K": [row[:] for row in f.history["K"]]}
        s = next(s for s in range(20, 120) if g["M"][s][5] and not any(g["M"][s][j] for j in (3, 4, 6, 7, 8)))
        g["M"][s][5], g["M"][s][4] = 0, 1                     # move one firing inside the output quadrant
        D2 = decisions(g, trigger=(10, 0))
        th = natural_params(6.0, 0.5, 0.0)
        self.assertNotAlmostEqual(loglik(th, D1), loglik(th, D2), places=3)

    def test_KI7_the_quadrant_lean_is_the_compass_harmonic_plus_its_aliases(self):
        """The quadrant weights repeat with a quarter turn every 6 cells, so their spectrum lives only on modes
        k = 1 mod 4 (k = 1, 5, 9, 13, 17, 21). The quadrant lean is sum_k PSI^(k)/24 times the cell mode -k."""
        P = dft(PSI)
        for k in range(24):
            if k % 4 != 1:
                self.assertLess(abs(P[k]), 1e-9)
        rng = random.Random(3)
        for _ in range(20):
            a = [rng.random() < 0.3 for _ in range(24)]
            A = dft([float(v) for v in a])
            lq = sum(PSI[j] for j in range(24) if a[j])
            recon = sum(P[k] * A[(-k) % 24] for k in range(24)) / 24
            self.assertAlmostEqual(lq, recon, places=9)
        c1 = P[1] / 24
        self.assertAlmostEqual(abs(c1), 0.9031, places=3)     # box of 6 cells: sin(pi/4) / (6 sin(pi/24))
        self.assertAlmostEqual(math.degrees(cmath.phase(c1)), 7.5, places=6)   # outer is centred half a cell off


class Symmetries(unittest.TestCase):
    """A learned encoder that places observables on the compass cannot fix the compass's rotation, and cannot fix
    its reflection without fixing the sign of the chiral weight: (record, chi) and (mirrored record, -chi) are
    equally likely."""

    def test_KI8_rotation_and_reflection_leave_the_likelihood_unchanged(self):
        f = simulate(0.5, 0.3, 6.0, 8)
        H = f.history
        th = natural_params(6.0, 0.5, 0.3)
        base = loglik(th, decisions(H, trigger=(10, 0)))
        r = 7
        rot = {X: [[row[(j - r) % 24] for j in range(24)] for row in H[X]] for X in ("M", "K")}
        self.assertAlmostEqual(loglik(th, decisions(rot, trigger=(10, r))), base, places=9)
        mir = {X: [[row[(-j) % 24] for j in range(24)] for row in H[X]] for X in ("M", "K")}
        flipped = th[:]
        flipped[1] = -th[1]
        self.assertAlmostEqual(loglik(flipped, decisions(mir, trigger=(10, 0))), base, places=9)
        self.assertNotAlmostEqual(loglik(th, decisions(mir, trigger=(10, 0))), base, places=3)


# ------------------------------------------------------------------ Billy's rulings of 18:08 in the likelihood (19:27)
from integrated_law import IntegratedField                    # noqa: E402
from kinetic_ising import decisions_pi, names, plain          # noqa: E402

THQ = [0.9, 0.9, 0.9, 1.2]          # theta per quadrant [E, S, I, O] (a sector that fires less readily)
GQ = [0.3, 0.2, 0.3, 0.1]           # load per quadrant
FAST = dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1)


class RecordingIF(IntegratedField):
    """The 18:08 law (symmetric poles), logging beta * margin at every eligible decision."""

    def __init__(self, *a, **k):
        super().__init__(*a, **k)
        self.log = []

    def _fires(self, margin):
        self.log.append(self.beta * margin)
        return super()._fires(margin)


def simulate_1808(seed, T=100, beta=6.0, theta=0.9, load=0.3, **kw):
    f = RecordingIF(chi=0.5, load=load, theta=theta, beta=beta, seed=seed, trigger=(10, 0, 2.0), **kw)
    for _ in range(T):
        f.step()
    return f


def mean_se(rows, k):
    n = len(rows)
    m = sum(r[k] for r in rows) / n
    return m, math.sqrt(sum((r[k] - m) ** 2 for r in rows) / (n - 1)) / math.sqrt(n)


class SymmetricPolesAndQuadrants(unittest.TestCase):

    def test_KI9_features_reproduce_the_1808_laws_margins(self):
        """On records of the 18:08 law, the features times the true natural parameters give the law's beta * margin at
        every decision (9 places): symmetric poles with one beta*kappa_K, a separate beta*kappa_MK, quadrant
        baselines, and endogenous persuadability through decisions_pi."""
        cases = [(dict(), dict(), dict()),
                 (dict(kappa_MK=0.2), dict(separate_MK=True), dict(separate_MK=True, kappa_MK=0.2)),
                 (dict(theta=THQ, load=GQ), dict(quadrant_constants=True), dict(quadrant_constants=True, theta=THQ,
                                                                                load=GQ))]
        for fkw, dkw, pkw in cases:
            f = simulate_1808(1, T=120, **fkw)
            th = natural_params(6.0, 0.5, pkw.pop("load", 0.3), **pkw)
            D = decisions(f.history, trigger=(10, 0), **dkw)
            self.assertEqual(len(D), len(f.log))
            self.assertEqual(len(th), len(names(**dkw)))
            for (x, _), eta in zip(D, f.log):
                self.assertAlmostEqual(sum(t * v for t, v in zip(th, x)), eta, places=9)
        f = simulate_1808(2, T=120, theta=THQ, load=GQ, pi_law=dict(FAST))
        D = plain(decisions_pi(f.history, FAST, trigger=(10, 0, 2.0), quadrant_constants=True))
        th = natural_params(6.0, 0.5, GQ, theta=THQ, quadrant_constants=True)
        self.assertEqual(len(D), len(f.log))
        for (x, _), eta in zip(D, f.log):
            self.assertAlmostEqual(sum(t * v for t, v in zip(th, x)), eta, places=9)

    def test_KI10_the_law_before_1808_is_reached_exactly_and_the_cross_term_is_feature_4(self):
        """symmetric_poles=False gives the old features exactly; with the poles symmetric only feature 4 of movement
        decisions changes, to the newly read counter content; a counter trigger enters the counter's trigger feature."""
        g = simulate(0.5, 0.3, 6.0, 4)
        old = decisions(g.history, trigger=(10, 0), symmetric_poles=False)
        new = decisions(g.history, trigger=(10, 0))
        self.assertEqual(len(old), len(new))
        moved = 0
        for (xo, yo), (xn, yn) in zip(old, new):
            self.assertEqual(yo, yn)
            for k in (0, 1, 2, 3, 5, 6):
                self.assertEqual(xo[k], xn[k])
            moved += xo[4] != xn[4]
        self.assertGreater(moved, 0)
        f = RecordingIF(chi=0.5, load=0.0, beta=6.0, seed=3, trigger=(10, 4, 2.0, "K"))
        for _ in range(60):
            f.step()
        D = decisions(f.history, trigger=(10, 4, 2.0, "K"))
        th = natural_params(6.0, 0.5, 0.0)
        for (x, _), eta in zip(D, f.log):
            self.assertAlmostEqual(sum(t * v for t, v in zip(th, x)), eta, places=9)

    def test_KI11_on_symmetric_records_the_score_is_zero_at_the_truth_and_points_back(self):
        """60 records of the 18:08 law (beta 6, chi 0.5, load 0.3, 100 moments): the exact complete-data score
        averages to zero at the true natural parameters (components 0-5, within 4 standard errors); with beta*wK or
        the shared cross-reaction beta*kappa_K raised by 1, the mean score in that component is negative."""
        th = natural_params(6.0, 0.5, 0.3)
        recs = [decisions(simulate_1808(seed).history, trigger=(10, 0)) for seed in range(700, 760)]
        scores = [grad(th, D) for D in recs]
        for k in range(6):
            m, se = mean_se(scores, k)
            self.assertLess(abs(m), 4 * se, "component %d" % k)
        for k in (1, 4):
            wrong = th[:]
            wrong[k] += 1.0
            m, se = mean_se([grad(wrong, D) for D in recs[:20]], k)
            self.assertLess(m, -3 * se, "component %d" % k)

    def test_KI12_quadrant_baselines_score_zero_at_the_truth_and_the_O_baseline_points_back(self):
        """40 records of the 18:08 law with theta and load per quadrant: the 10-parameter score (four baselines)
        averages to zero at the truth in the exchange and baseline components (within 4 standard errors), the
        likelihood is concave, and an output baseline raised by 1 gives a negative mean score in that component."""
        th = natural_params(6.0, 0.5, GQ, theta=THQ, quadrant_constants=True)
        recs = [decisions(simulate_1808(seed, theta=THQ, load=GQ).history, trigger=(10, 0), quadrant_constants=True)
                for seed in range(800, 840)]
        scores = [grad(th, D) for D in recs]
        for k in range(6):
            m, se = mean_se(scores, k)
            self.assertLess(abs(m), 4 * se, "component %d" % k)
        self.assertLessEqual(max(sym_eigenvalues(hessian(th, recs[0]))), 1e-9)
        wrong = th[:]
        wrong[5] += 1.0
        m, se = mean_se([grad(wrong, D) for D in recs[:20]], 5)
        self.assertLess(m, -3 * se)


if __name__ == "__main__":
    unittest.main()
