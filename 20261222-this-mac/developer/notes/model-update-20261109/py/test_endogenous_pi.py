"""Checks for LAW-AS-NETWORK.md §8: endogenous persuadability. Agent-written 2026-11-09. Standard library only.
No data; nothing fitted. Settings: pi0 = 0.3, alpha = 3, kappa_pi = 0.1, and two closing/relaxing rates
(gamma, lam) = (0.05, 0.05) and (0.2, 0.2), chosen to display the law, not fitted.
PX1-PX7 (added about 16:15) check the bridge session's T1 to T4 (notes/bridge-20261109/PROOFS-FOR-THEORY.md) on this
folder's law: why the additive excitation held quiet cells open, and what the multiplicative law does instead.
Pinned 2026-11-09 about 19:00 CST (agent-written), after Billy's rulings of 18:08 CST made the poles symmetric by
default: EP3, EP4, EP5, EP6, PX2 and PX7 check the law with the counter as the only answering pole, so they pass
RECORD (symmetric_poles=False). Under the 18:08 law they fail; why is in UNIFIED-MODEL-20261109.md §6.8.
EP6's likelihood (decisions_pi) is pinned the same way since Billy's order of 19:27 CST made it symmetric by default."""
import cmath
import math
import random
import unittest

from field_law import ring_dist
from integrated_law import IntegratedField

RECORD = dict(symmetric_poles=False)        # the law as it stood before Billy's rulings of 2026-11-09 18:08 CST
from kinetic_ising import (Dual, decisions_pi, hessian, loglik, loglik_dual, natural_params, plain,
                           sym_eigenvalues)

LAWS = {"slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1, order="open_then_close",
                    excitation="additive"),                                                      # 13:56 record
        "fast": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="open_then_close",
                    excitation="additive"),                                                      # 13:56 record
        # Billy's order of 14:13: close on fatigue and relax first, then open on present excitation (14:13 record)
        "slow, close-then-open": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1, order="close_then_open",
                                      excitation="additive"),
        "fast, close-then-open": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open",
                                      excitation="additive"),
        # the law since about 15:56: close, relax, then open, with multiplicative excitation (LAW-AS-NETWORK §8.7)
        "slow, the law": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1, order="close_then_open",
                              excitation="multiplicative"),
        "fast, the law": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open",
                              excitation="multiplicative")}


def run(law, load=0.3, beta=None, seed=0, T=300, trigger=(10, 0, 2.0), extra=None, **kw):
    f = IntegratedField(chi=0.5, load=load, trigger=trigger, beta=beta, seed=seed, pi_law=law, **kw)
    if extra:
        f.extra.update(extra)
    for _ in range(T):
        f.step()
    return f


def g_mode(pi):
    """The conductance field's compass harmonic: links sit between cells, at angle 15 (j + 1/2) degrees."""
    return sum(pi[j] * pi[(j + 1) % 24] * cmath.exp(2j * math.pi * (j + 0.5) / 24) for j in range(24))


class TheLaw(unittest.TestCase):

    def test_EP1_persuadability_stays_in_the_cone(self):
        """A change at one cell and moment changes pi, and everything else, at most one cell further per moment."""
        for law in LAWS.values():
            a = run(law, T=120)
            b = run(law, T=120, extra={(40, 12): 1.0})
            for s in range(40, 120):
                for j in range(24):
                    if ring_dist(j, 12, 24) > s - 40:
                        self.assertEqual(a.pi_hist[s][j], b.pi_hist[s][j])
                    if ring_dist(j, 12, 24) > s - 41:
                        self.assertEqual(a.history["M"][s][j], b.history["M"][s][j])
            self.assertNotEqual(a.pi_hist[40][12], b.pi_hist[40][12])

    def test_EP2_persuadability_stays_between_0_and_1(self):
        for law in LAWS.values():
            for beta, seed in ((4.0, 1), (10.0, 2)):
                f = run(law, beta=beta, seed=seed, T=200)
                self.assertTrue(all(0.0 <= v <= 1.0 for row in f.pi_hist for v in row))

    def test_EP3_with_the_gates_held_open_it_is_the_law_already_run(self):
        """pi0 = 1, no opening, no closing, no relaxing: pi stays 1 and the history is the noisy law's."""
        from field_law_stochastic import StochasticThresholdField
        for held in (dict(pi0=1.0, alpha=0.0, gamma=0.0, lam=0.0, kappa_pi=0.0, order="open_then_close"),
                     dict(pi0=1.0, alpha=0.0, gamma=0.0, lam=0.0, kappa_pi=0.0, order="close_then_open")):
          for beta in (None, 6.0):
            a = StochasticThresholdField(chi=0.5, load=0.3, trigger=(4, 7, 2.0), beta=beta, seed=5)
            b = IntegratedField(chi=0.5, load=0.3, trigger=(4, 7, 2.0), beta=beta, seed=5, pi_law=held, **RECORD)
            for _ in range(150):
                a.step()
                b.step()
            self.assertEqual(a.history, b.history)
            self.assertTrue(all(v == 1.0 for row in b.pi_hist for v in row))


class CoMovingMeld(unittest.TestCase):

    @staticmethod
    def patch_track(f, s0=30, s1=299):
        """Over lone-front moments: how often the strongest link touches the front, and how the strongest link's
        position turns from one lone-front moment to the next (cells per moment; negative = loop order)."""
        M = f.history["M"]
        at, tot, num, prev = 0, 0, 0j, None
        for s in range(s0, s1):
            lit = [j for j in range(24) if M[s][j]]
            if len(lit) != 1:
                prev = None
                continue
            g = [f.pi_hist[s][j] * f.pi_hist[s][(j + 1) % 24] for j in range(24)]
            k = max(range(24), key=lambda j: g[j])
            tot += 1
            at += min(ring_dist(k, lit[0], 24), ring_dist((k + 1) % 24, lit[0], 24)) <= 1
            z = cmath.exp(2j * math.pi * (k + 0.5) / 24)
            if prev is not None:
                num += prev.conjugate() * z
            prev = z
        return at, tot, num

    def test_EP4_the_front_carries_a_high_persuadability_envelope_and_leaves_a_low_wake(self):
        """Zero noise, under load. Around the lone front, moments 30-100: pi is highest at the front and lower behind
        and ahead. The strongest conductance link sits at the front at every lone-front moment and moves with it,
        one cell per moment, in loop order: the melded patch travels with the wave."""
        for name, law in LAWS.items():
            f = run(law, **RECORD)
            M = f.history["M"]
            prof = {}
            for s in range(30, 100):
                lit = [j for j in range(24) if M[s][j]]
                if len(lit) == 1:
                    for d in (-6, -1, 0, 1, 3, 6, 12):
                        prof.setdefault(d, []).append(f.pi_hist[s][(lit[0] + d) % 24])
            p = {d: sum(v) / len(v) for d, v in prof.items()}
            self.assertGreater(p[0], p[6] + 0.1, name)
            self.assertGreater(p[0], p[12] + 0.1, name)
            self.assertGreater(p[0], p[-6] + 0.1, name)
            self.assertGreater(min(p[-1], p[0], p[1]), 0.75, name)
            at, tot, num = self.patch_track(f)
            self.assertGreater(tot, 50, name)
            self.assertEqual(at, tot, name)
            self.assertLess(abs(cmath.phase(num) / (2 * math.pi / 24) + 1), 0.05, name)

    def test_EP5_with_noise_the_patch_still_travels_and_relays_are_reliable_inside_it(self):
        """beta = 10, under load, 20 runs per law. The strongest link sits at a lone front most of the time and moves
        with it in loop order at about one cell per moment; a lone front's relay to the next cell succeeds more often
        across high-conductance links than low ones."""
        for name, law in LAWS.items():
            at = tot = 0
            num = 0j
            relay = {"low": [0, 0], "high": [0, 0]}
            for seed in range(700, 720):
                f = run(law, beta=10.0, seed=seed, **RECORD)
                a_, t_, n_ = self.patch_track(f)
                at, tot, num = at + a_, tot + t_, num + n_
                M = f.history["M"]
                for s in range(11, 299):
                    lit = [j for j in range(24) if M[s][j]]
                    if len(lit) != 1:
                        continue
                    j = lit[0]
                    g = f.pi_hist[s][j] * f.pi_hist[s][(j - 1) % 24]
                    key = "high" if g >= 0.7 else ("low" if g < 0.5 else None)
                    if key:
                        relay[key][0] += M[s + 1][(j - 1) % 24]
                        relay[key][1] += 1
            self.assertGreater(at / tot, 0.75, name)
            self.assertLess(abs(cmath.phase(num) / (2 * math.pi / 24) + 1), 0.1, name)
            if relay["low"][1] >= 20 and relay["high"][1] >= 20:
                self.assertGreater(relay["high"][0] / relay["high"][1], relay["low"][0] / relay["low"][1], name)


class LikelihoodWithEndogenousPi(unittest.TestCase):

    class Rec(IntegratedField):
        def __init__(self, *a, **k):
            super().__init__(*a, **k)
            self.log = []

        def _fires(self, margin):
            self.log.append(self.beta * margin)
            return super()._fires(margin)

    def test_EP6_features_from_the_record_reproduce_the_laws_margins(self):
        for law in LAWS.values():
            f = self.Rec(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=3, pi_law=law, **RECORD)
            for _ in range(120):
                f.step()
            D = plain(decisions_pi(f.history, law, trigger=(10, 0, 2.0), symmetric_poles=False))
            th = natural_params(6.0, 0.5, 0.3)
            self.assertEqual(len(D), len(f.log))
            for (x, _), eta in zip(D, f.log):
                self.assertAlmostEqual(sum(t * v for t, v in zip(th, x)), eta, places=9)

    def test_EP7_concave_in_the_weights_and_exact_gradients_in_the_persuadability_law(self):
      for law in (LAWS["slow"], LAWS["slow, close-then-open"], LAWS["fast, close-then-open"], LAWS["slow, the law"],
                  LAWS["fast, the law"]):
          f = run(law, beta=6.0, seed=4, T=150)
          th = natural_params(6.0, 0.5, 0.3)
          D = plain(decisions_pi(f.history, law, trigger=(10, 0, 2.0)))
          self.assertLessEqual(max(sym_eigenvalues(hessian(th, D))), 1e-9)          # concave in theta, pi fixed
          for key in ("alpha", "gamma", "lam", "pi0"):
              dl = dict(law)
              dl[key] = Dual(law[key], 1.0)
              ad = loglik_dual(th, decisions_pi(f.history, dl, trigger=(10, 0, 2.0))).d
              e = 1e-6
              up, dn = dict(law), dict(law)
              up[key] += e
              dn[key] -= e
              fd = (loglik(th, plain(decisions_pi(f.history, up, trigger=(10, 0, 2.0))))
                    - loglik(th, plain(decisions_pi(f.history, dn, trigger=(10, 0, 2.0))))) / (2 * e)
              self.assertAlmostEqual(ad, fd, delta=1e-4 * max(1.0, abs(fd)), msg=key)


class Forced(IntegratedField):
    """The law with chosen firings forced, as noise would make them: forced = {(s, X, i)} fires X at i at s + 1."""
    forced = frozenset()

    def margin(self, X, i, a, new_all, new_M, s, p, g):
        if (s, X, i) in self.forced:
            return 1e9
        return super().margin(X, i, a, new_all, new_M, s, p, g)


def forced_run(law, load, T, forced=((20, "M", 5),), beta=None, trigger=None, seed=0, **kw):
    f = Forced(chi=0.5, load=load, trigger=trigger, beta=beta, seed=seed, pi_law=law, **kw)
    f.forced = frozenset(forced)
    for _ in range(T):
        f.step()
    return f


def resting_gate(pi0, lam, alpha, kappa_pi, x, gamma=0.0, F=0.0):
    """T3: fixed point of close, relax, open (additive form) for a cell with no lit neighbour that newly reads x
    units each moment and carries fatigue F."""
    q, c = math.exp(-alpha * kappa_pi * x), math.exp(-gamma * F)
    return (1 - q + q * lam * pi0) / (1 - q * (1 - lam) * c)


ADD = {k: LAWS[k + ", close-then-open"] for k in ("slow", "fast")}
LAW = {k: LAWS[k + ", the law"] for k in ("slow", "fast")}


class ProductExcitation(unittest.TestCase):
    """Bridge T1 to T4, rechecked on this folder's code. Zero noise unless stated."""

    def test_PX1_a_cell_reads_its_own_firing_at_once_so_under_the_sum_its_own_stray_firing_opens_its_gate(self):
        """T1: the order's read is a broadcast that includes distance 0. Under the additive form a forced stray
        firing at a rested cell opens that cell's gate to pi0 + (1 - e^(-alpha kappa_pi))(1 - pi0) = 0.4814 at once;
        under the law (multiplicative) it stays at pi0 exactly."""
        for r in ("slow", "fast"):
            a = forced_run(ADD[r], 0.3, 22)
            m = forced_run(LAW[r], 0.3, 22)
            self.assertEqual(a.history["M"][21][5], 1)
            self.assertAlmostEqual(a.pi_hist[21][5], 0.3 + (1 - math.exp(-0.3)) * 0.7, places=12)
            self.assertAlmostEqual(a.pi_hist[21][5], 0.4814, places=4)
            self.assertEqual(m.history["M"][21][5], 1)
            self.assertAlmostEqual(m.pi_hist[21][5], 0.3, places=12)

    def test_PX2_a_stray_firing_between_rested_cells_relays_under_the_sum_and_not_under_the_law(self):
        """T2 and T4.2: at load 0.3 the additive form passes it on round the ring (0.965 x 0.481 x 1.5 = 0.697 >=
        theta - G = 0.6); the law does not (0.965 x 0.3 x 1.5 = 0.434 < 0.6). Closing rates do not enter."""
        for r in ("slow", "fast"):
            a = forced_run(ADD[r], 0.3, 60, **RECORD)
            M = a.history["M"]
            for d in range(30):
                self.assertEqual(M[21 + d][(5 - d) % 24], 1)
            self.assertEqual(sum(map(sum, forced_run(LAW[r], 0.3, 60, **RECORD).history["M"])), 1)

    def test_PX3_the_relay_threshold_of_the_law_is_where_the_formula_puts_it(self):
        """T4.2 swept: under the law a stray firing between rested cells relays exactly when
        [1 - e^(-alpha)(1 - pi0)] pi0 w_f >= theta - G, i.e. G >= 0.4657 at the declared constants."""
        lhs = (1 - math.exp(-3.0) * 0.7) * 0.3 * 1.5
        for load in [k / 100 for k in range(30, 61, 2)]:
            f = forced_run(LAW["fast"], load, 23)
            self.assertEqual(f.history["M"][22][4] == 1, lhs + load - 0.9 >= 0, load)
        self.assertAlmostEqual(0.9 - lhs, 0.4657, places=4)

    def test_PX4_the_resting_gate_has_a_closed_form_and_under_the_sum_no_cell_rests_below_the_relay_threshold(self):
        """T3: the closed form against the iterated update; 0.745 (fast) and 0.912 (slow) at one unit read per
        moment. And [N] on the additive form, zero noise, load 0.3, moments 60-200: the least open cell anywhere on
        the ring is above 0.421, the highest relay threshold for a sender (receiver gate at least 1 - e^(-alpha))."""
        for lam, want in ((0.2, 0.745389183), (0.05, 0.912469103)):
            p = 0.3
            for _ in range(2000):
                pr = (1 - lam) * p + lam * 0.3
                p = pr + (1 - math.exp(-0.3)) * (1 - pr)
            self.assertAlmostEqual(p, resting_gate(0.3, lam, 3.0, 0.1, 1.0), places=9)
            self.assertAlmostEqual(p, want, places=8)
        thr = 0.6 / ((1 - math.exp(-3.0)) * 1.5)
        self.assertAlmostEqual(thr, 0.421, places=3)
        for r in ("slow", "fast"):
            f = run(ADD[r], T=200)
            self.assertGreater(min(min(f.pi_hist[s]) for s in range(60, 200)), thr, r)

    def test_PX5_under_the_law_a_quiet_cell_goes_back_to_baseline_whatever_it_reads(self):
        """T4.1, exact, under noise: after m moments in a row with no lit neighbour (either species) and no outside
        event, a cell's gate is at most pi0 + (1 - pi0)(1 - lam)^m, whatever it reads of the order."""
        for r in ("slow", "fast"):
            law = LAW[r]
            for beta, seed in ((10.0, 1), (4.0, 2)):
                f = run(law, beta=beta, seed=seed, T=250)
                M, K = f.history["M"], f.history["K"]
                for i in range(24):
                    m = 0
                    for s in range(250):
                        lit = sum(A[s][(i + d) % 24] for A in (M, K) for d in (1, -1))
                        if lit or (s == 10 and i == 0):
                            m = 0
                            continue
                        m += 1
                        self.assertLessEqual(f.pi_hist[s][i], 0.3 + 0.7 * (1 - law["lam"]) ** m + 1e-12)

    def test_PX6_with_kappa_pi_zero_the_two_forms_are_one_law(self):
        """T4.3: with kappa_pi = 0 both forms reduce to lit neighbours + outside event, firing for firing, under noise."""
        for r in ("slow", "fast"):
            for beta in (10.0, 4.0):
                a = run(dict(ADD[r], kappa_pi=0.0), beta=beta, seed=9, T=200)
                b = run(dict(LAW[r], kappa_pi=0.0), beta=beta, seed=9, T=200)
                self.assertEqual(a.history, b.history)
                self.assertEqual(a.pi_hist, b.pi_hist)

    def test_PX7_under_the_law_the_triggers_front_runs_the_whole_record_and_the_default_is_the_law(self):
        """T4.5 [N]: zero noise, both rates, with and without load: the trigger's front lasts all 290 moments and its
        link stays open. A law dict that names neither order nor excitation is the law."""
        from check_pi_persistence import lineage
        for r in ("slow", "fast"):
            for load in (0.3, 0.0):
                f = run(LAW[r], load=load, **RECORD)
                cells, D = lineage(f.history["M"])
                self.assertEqual(D, 290, (r, load))
                links = []
                for s in range(30, 299):
                    lit = [j for j in range(24) if f.history["M"][s][j]]
                    if len(lit) == 1:
                        j = lit[0]
                        links.append(f.pi_hist[s][j] * f.pi_hist[s][(j - 1) % 24])
                self.assertGreater(min(links), 0.75, (r, load))
            bare = {k: v for k, v in LAW[r].items() if k not in ("order", "excitation")}
            a, b = run(LAW[r], beta=6.0, seed=3, T=150), run(bare, beta=6.0, seed=3, T=150)
            self.assertEqual(a.history, b.history)


class TableNoise(IntegratedField):
    """The law with its noise read from a table u(s, X, cell - shift): turning the table relabels independent,
    identically distributed draws, so it does not change the law of the noise (bridge T5's check, rebuilt here)."""
    shift, table_seed = 0, 0

    def margin(self, X, i, a, new_all, new_M, s, p, g):
        self._cur = (s, X, i)
        return super().margin(X, i, a, new_all, new_M, s, p, g)

    def _fires(self, margin):
        import hashlib
        s, X, i = self._cur
        x = self.beta * margin
        pr = 1.0 / (1.0 + math.exp(-x)) if x > -700 else 0.0
        h = hashlib.sha256(("%d|%d|%s|%d" % (self.table_seed, s, X, (i - self.shift) % self.n)).encode()).digest()
        return int.from_bytes(h[:8], "big") / 2.0 ** 64 < pr


class CoMovingFrame(unittest.TestCase):

    def test_PX8_the_law_is_the_same_rule_at_every_cell_so_the_co_moving_chain_is_time_homogeneous(self):
        """T5.1 [M], checked under noise: turn the trigger and the noise table k cells and the whole history turns k
        cells, both species and every gate, at beta 10 and 4, both rates, k = 5 and 17. With fatigue, the gates and
        the order's record in the state, T5.2 follows: y(s) = S^(-s) x(s) is a time-homogeneous Markov chain, whether
        or not the front is steady."""
        for r in ("slow", "fast"):
            for beta in (10.0, 4.0):
                runs = {}
                for k in (0, 5, 17):
                    f = TableNoise(chi=0.5, load=0.3, trigger=(10, k, 2.0), beta=beta, seed=0, pi_law=LAW[r])
                    f.shift, f.table_seed = k, 11
                    for _ in range(150):
                        f.step()
                    runs[k] = f
                a = runs[0]
                self.assertGreater(sum(map(sum, a.history["M"])), 30)
                for k in (5, 17):
                    b = runs[k]
                    for X in "MK":
                        for s in range(151):
                            self.assertEqual(b.history[X][s], [a.history[X][s][(j - k) % 24] for j in range(24)])
                    for s in range(len(a.pi_hist)):
                        self.assertEqual(b.pi_hist[s], [a.pi_hist[s][(j - k) % 24] for j in range(24)])


if __name__ == "__main__":
    unittest.main()
