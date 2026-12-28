"""Checks for LAW-AS-NETWORK.md §9: perceived persuadability (R7 (d)) in the law. Agent-written 2026-11-09.
PP1-PP6 check the 14:26 reply-only estimator (mode "gate", kept as the record); PP7-PP10 check the 15:00 law (mode
"bayes": reply and cone evidence, Bayes decision).
Standard library only. No data; nothing fitted. Canonical persuadability law (close_then_open, fast rates);
perception constants: the cells' model is the true one (kappa_f = beta w_f, kappa_b = beta w_b), rho = 0.998,
n_min = 10, starting trust pihat0 = 1.
Pinned 2026-11-09 about 19:00 CST (agent-written), after Billy's rulings of 18:08 CST made the poles symmetric by
default: PP5, PP7, PP8, PP9, PP11, PP12 and PP13's stray-firing and lone-front parts check the law with the counter as
the only answering pole, so they pass RECORD (symmetric_poles=False). PP13's first part (trust 1 is the plain law,
firing for firing) runs on the 18:08 law. Why the rest fail under it: UNIFIED-MODEL-20261109.md §6.8."""
import math
import random
import unittest

from perceived_law import PerceivingField, estimate

BETA = 6.0
LAW = dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open")         # the law (default
                                                                                                # excitation)
PERC = dict(kappa_f=BETA * 1.5, kappa_b=BETA * 0.5, rho=0.998, n_min=10, pihat0=1.0, mode="gate")   # 14:26 estimator
BAYES = dict(mode="bayes", rho=0.999, r_c=2.0, lam1=0.5, pihat0=0.9)                                  # 15:00 perception
# The record of 14:26 to 15:56, for PP4 and PP7: additive excitation and a link that drops the sender's gate. Under the
# law both tests fail as written (LAW-AS-NETWORK.md §9.5): the zealot (pi = 0) is silent by its own gate, waves stop at
# it, and its neighbours test it less (13 to 21 tested contexts against 26 to 30), so the finite-record bounds are not
# reached; forgetting (rho) keeps the counts at that level however long the record runs.
LAW_RECORD = dict(LAW, excitation="additive")
REC = dict(link="receiver_only")
RECORD = dict(symmetric_poles=False)        # the law as it stood before Billy's rulings of 2026-11-09 18:08 CST


def zealot_run(seed, T=800, load=0.4, law=LAW, field_kw=None, **kw):
    """A noisy zealot at cell 12: its own pi held at 0 (it takes nothing up), its own extra load (fires often)."""
    f = PerceivingField(chi=0.5, load=load, trigger=(10, 0, 2.0), beta=BETA, seed=seed, pi_law=law,
                        load_cell={12: 1.3 - load}, pi_fixed={12: 0.0}, perception=dict(PERC, **kw), **(field_kw or {}))
    for _ in range(T):
        f.step()
    return f


class PerceivedPersuadability(unittest.TestCase):

    def test_PP1_a_sender_perceived_as_unpersuadable_is_not_used_whatever_it_is(self):
        """R7 (d), exact: with pihat[i<-j] = 0, cell i's margin does not depend on j's activity."""
        f = PerceivingField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=BETA, seed=1, pi_law=LAW,
                            perception=PERC, pihat_override={(5, 6): 0.0, (5, 4): 0.0})
        for _ in range(60):
            f.step()
            p, g = f.conductances(f.s)
            z = [0.0] * 24
            for X in "MK":
                lit = [0] * 24
                lit[4] = lit[6] = 1
                dark = [0] * 24
                self.assertEqual(f.margin(X, 5, lit, z, z, f.s, p, g), f.margin(X, 5, dark, z, z, f.s, p, g))

    def test_PP2_actual_persuadability_still_bounds_what_the_sender_carries(self):
        """R7 (a), exact: the zealot (pi = 0) has margin G + its own load - theta - F, whatever reaches it."""
        f = zealot_run(2, T=120)
        p, g = f.conductances(f.s)
        new = [3.0] * 24
        for X in "MK":
            busy = [1] * 24
            self.assertAlmostEqual(f.margin(X, 12, busy, new, new, f.s, p, g),
                                   f.G + 0.9 - f.theta - f.F[X][12], places=12)

    def test_PP3_perception_converges_to_the_true_gate_when_replies_are_observed(self):
        """The estimator on replies with a known gate g (sender eligible, a constant baseline, the receiver firing
        at random): it converges to g. Consistency of the empirical log-odds, by the law of large numbers."""
        kappa = 9.0
        for g in (0.0, 0.3, 0.7, 1.0):
            rng = random.Random(int(g * 10) + 1)
            n1 = k1 = n0 = k0 = 0
            for _ in range(40000):
                a = rng.random() < 0.3
                p = 1 / (1 + math.exp(-(-1.0 + kappa * g * a)))
                y = rng.random() < p
                if a:
                    n1 += 1; k1 += y
                else:
                    n0 += 1; k0 += y
            self.assertLess(abs(estimate(n1, k1, n0, k0, kappa, 10, 1.0) - g), 0.05)

    def test_PP4_a_receiver_that_can_test_the_zealot_shuts_it_off(self):
        """Cell 13 fires for reasons of its own (the wave on its other side, background load), so it often fires
        while the zealot is eligible; the zealot does not reply; 13's perception of it falls near 0. Run on the
        record law (see LAW_RECORD)."""
        for seed in range(4):
            f = zealot_run(seed, law=LAW_RECORD, **REC)
            c = f.cnt[(13, 12)]
            self.assertGreaterEqual(c[0], 10)
            self.assertLess(f.pihat[(13, 12)], 0.2)

    def test_PP5_a_receiver_driven_by_its_sender_can_never_test_it(self):
        """The blind spot, exact: if cell i fires at s only because j fired at s - 1, then j is refractory at s and
        that firing of i is never a test of j. Downstream of the zealot, cell 11 almost never fires for any other
        reason, so it gathers no evidence and keeps its starting trust."""
        for seed in range(4):
            f = zealot_run(seed, field_kw=RECORD)
            M = f.history["M"]
            for s in range(1, len(M)):
                if M[s][11] and M[s - 1][12]:
                    self.assertTrue(any(M[u][12] for u in range(max(0, s - f.R), s)))   # 12 not eligible
            self.assertLess(f.cnt[(11, 12)][0], 10)
            self.assertEqual(f.pihat[(11, 12)], 1.0)

    def test_PP6_perception_is_a_function_of_the_record_so_the_likelihood_is_kept(self):
        """Replaying a noisy run with its recorded outcomes reproduces every margin: pi and pihat are fixed functions
        of the record (given the perception constants), so the margin stays linear in the law's natural parameters
        and N2's likelihood stays exact and concave in them."""
        class Rec(PerceivingField):
            def __init__(self, *a, **k):
                super().__init__(*a, **k)
                self.log = []

            def _fires(self, m):
                y = super()._fires(m)
                self.log.append((m, y))
                return y

        class Replay(PerceivingField):
            def __init__(self, outcomes, *a, **k):
                super().__init__(*a, **k)
                self.out = list(outcomes)
                self.seen = []

            def _fires(self, m):
                self.seen.append(m)
                return self.out[len(self.seen) - 1]

        kw = dict(chi=0.5, load=0.4, trigger=(10, 0, 2.0), pi_law=LAW, load_cell={12: 0.9}, pi_fixed={12: 0.0},
                  perception=PERC)
        a = Rec(beta=BETA, seed=7, **kw)
        for _ in range(250):
            a.step()
        b = Replay([y for _, y in a.log], beta=BETA, seed=999, **kw)
        for _ in range(250):
            b.step()
        self.assertEqual(len(b.seen), len(a.log))
        for (m, _), m2 in zip(a.log, b.seen):
            self.assertAlmostEqual(m, m2, places=12)
        self.assertEqual(a.history, b.history)
        self.assertEqual(a.pihat_hist, b.pihat_hist)


def repeated_run(seed, beta, T, zealot, law=LAW, perception=BAYES, field_kw=None):
    """Repeated persuasive events at cell 0 every 48 moments; optional noisy zealot at cell 12."""
    kw = dict(load_cell={12: 1.0}, pi_fixed={12: 0.0}) if zealot else {}
    kw.update(field_kw or {})
    f = PerceivingField(chi=0.5, load=0.3, trigger=None, beta=beta, seed=seed, pi_law=law, perception=perception, **kw)
    f.extra.update({(s, 0): 2.0 for s in range(10, T, 48)})
    for _ in range(T):
        f.step()
    return f


class PerceptionWithTheCone(unittest.TestCase):

    def test_PP7_the_receiver_in_the_zealots_path_now_cuts_it_off(self):
        """The cone channel tests the upstream zealot on its replies to its own far neighbour, seen by i in the record;
        it needs no firing of i, so the refractory obstruction of PP5 does not arise. Run on the record law."""
        for beta, T in ((20.0, 2400), (10.0, 1200)):
            for seed in range(4):
                f = repeated_run(seed, beta, T, zealot=True, law=LAW_RECORD, perception=dict(BAYES, **REC), field_kw=RECORD)
                self.assertLess(f.cnt[(11, 12)][0], 10)                 # still blind by replies ...
                self.assertGreater(f.ccnt[(11, 12)][0], 10)              # ... but tested through the cone
                self.assertLess(f.pihat[(11, 12)], 0.01, (beta, seed))
                self.assertLess(f.pihat[(13, 12)], 0.01, (beta, seed))

    def test_PP8_genuine_neighbours_keep_high_perception_in_a_chiral_wave(self):
        for beta, T in ((20.0, 2400), (10.0, 1200)):
            for seed in range(4):
                f = repeated_run(20 + seed, beta, T, zealot=False, field_kw=RECORD)
                self.assertGreater(min(f.pihat.values()), 0.99, (beta, seed))

    def test_PP9_perception_stays_in_the_cone(self):
        """A change at one cell and moment changes the evidence behind perception at most one cell further per
        moment. The evidence counts are compared, since perceptions of genuine neighbours saturate at 1. Zero noise, as
        in EP1: with noise, one shared random stream shifts every later draw when any draw is added, which is a
        property of the simulator, not of the law."""
        class Snap(PerceivingField):
            def update_perception(self):
                super().update_perception()
                self.snaps = getattr(self, "snaps", [])
                self.snaps.append({k: (tuple(self.cnt[k]), tuple(self.ccnt[k])) for k in self.cnt})

        def run(extra):
            f = Snap(chi=0.5, load=0.3, trigger=None, beta=None, seed=5, pi_law=LAW, perception=BAYES, **RECORD)
            f.extra.update({(s, 0): 2.0 for s in range(10, 200, 48)})
            f.extra.update(extra)
            for _ in range(200):
                f.step()
            return f
        from field_law import ring_dist
        a, b = run({}), run({(60, 12): 3.0})
        changed = False
        for s in range(200):
            for (i, j), v in a.snaps[s].items():
                if v != b.snaps[s][(i, j)]:
                    changed = True
                    self.assertLessEqual(ring_dist(i, 12, 24), s - 60, (s, i, j))
        self.assertTrue(changed)

    def test_PP10_the_decision_converges_to_the_truth_of_responsiveness(self):
        """Bayes under the receiver's model: the log likelihood ratio drifts to -infinity for an unresponsive sender
        (its expectation per tested context is minus a Kullback-Leibler divergence) and to +infinity for a sender that
        realizes more of the possible lift than the break-even point (about lam1/2 here)."""
        from perceived_law import log_lr
        rng = random.Random(3)
        p0 = 0.04
        for realized, sign in ((0.0, -1), (0.4, 1), (0.9, 1)):
            m1 = r1 = m0 = r0 = 0
            for _ in range(20000):
                if rng.random() < 0.05:
                    m1 += 1
                    r1 += rng.random() < p0 + realized * (1 - p0)
                else:
                    m0 += 1
                    r0 += rng.random() < p0
            z = log_lr(m1, r1, m0, r0, 0.5)
            self.assertGreater(sign * z, 20.0, realized)


class Forced(PerceivingField):
    forced = frozenset()

    def margin(self, X, i, a, new_all, new_M, s, p, g):
        if (s, X, i) in self.forced:
            return 1e9
        return super().margin(X, i, a, new_all, new_M, s, p, g)


def stray(law, link, load, T=60, beta=None, seed=0, trigger=None, forced=((20, "M", 5),), override=None, **kw):
    f = Forced(chi=0.5, load=load, trigger=trigger, beta=beta, seed=seed, pi_law=law,
               perception=dict(BAYES, link=link), pihat_override=override or {}, **kw)
    f.forced = frozenset(forced)
    for _ in range(T):
        f.step()
    return f


SLOW = dict(LAW, gamma=0.05, lam=0.05)


class TheSendersGate(unittest.TestCase):
    """Bridge T7, rechecked on this folder's code: the link's gate is pi_i pi_j pihat[i<-j] (the law since about
    15:56); the record form pi_i pihat[i<-j] dropped the sender's gate. Zero noise unless stated."""

    def test_PP11_the_record_link_passes_a_stray_firing_at_every_load_because_it_drops_the_senders_gate(self):
        """T7 statement: receiver gate 0.965 x trust 0.9 x w_f 1.5 = 1.30 >= theta - G at every load, including none,
        whatever the sender's own gate; under either excitation form."""
        for law in (LAW, SLOW, LAW_RECORD):
            for load in (0.0, 0.3):
                f = stray(law, "receiver_only", load, **RECORD)
                M = f.history["M"]
                for d in range(30):
                    self.assertEqual(M[21 + d][(5 - d) % 24], 1, (law, load, d))

    def test_PP12_with_the_senders_gate_kept_and_the_law_a_stray_firing_is_not_passed_on(self):
        """T7 alternative with T4: 0.965 x 0.3 x 0.9 x 1.5 = 0.39 < theta - G at load 0.3 and at none. With the
        sender's gate kept but the additive form, it passes at load 0.3 (0.965 x 0.481 x 0.9 x 1.5 = 0.627 >= 0.6)
        and not at none: the sender's gate alone restores §5.4's threshold, and the law's excitation is what stops it."""
        for law in (LAW, SLOW):
            for load in (0.0, 0.3):
                self.assertEqual(sum(map(sum, stray(law, "sender_kept", load, **RECORD).history["M"])), 1, (law, load))
            M = stray(dict(law, excitation="additive"), "sender_kept", 0.3, **RECORD).history["M"]
            for d in range(30):
                self.assertEqual(M[21 + d][(5 - d) % 24], 1)
            self.assertEqual(sum(map(sum, stray(dict(law, excitation="additive"), "sender_kept", 0.0, **RECORD).history["M"])), 1)

    def test_PP13_with_trust_one_the_link_is_the_plain_laws_and_a_distrusted_link_takes_nothing(self):
        """T7.1: with every pihat held at 1 the perceiving field is IntegratedField firing for firing, under noise.
        T7.3: a receiver whose trust is 0 takes nothing from that sender through the link, so the trigger's front stops
        there (what the order broadcasts still arrives, ungated by trust).
        And under the law the trigger's front, at zero noise with the starting trust, runs the whole record."""
        from check_pi_persistence import lineage
        from integrated_law import IntegratedField
        ones = {(i, (i + d) % 24): 1.0 for i in range(24) for d in (1, -1)}
        for law in (LAW, SLOW):
            for beta in (10.0, 4.0):
                a = PerceivingField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=4, pi_law=law,
                                    perception=BAYES, pihat_override=ones)
                b = IntegratedField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=4, pi_law=law)
                for _ in range(200):
                    a.step()
                    b.step()
                self.assertEqual(a.history, b.history)
            f = stray(law, "sender_kept", 0.3, T=300, trigger=(10, 0, 2.0), forced=(), **RECORD)
            self.assertEqual(lineage(f.history["M"])[1], 290)
            g = stray(law, "sender_kept", 0.3, T=300, trigger=(10, 0, 2.0), forced=(), override={(18, 19): 0.0}, **RECORD)
            M = g.history["M"]
            self.assertEqual(M[16][19], 1)                      # the front reaches the distrusted link ...
            self.assertEqual(M[17][18], 0)                      # ... and does not cross it
            self.assertEqual(lineage(M)[1], 6)                  # the trigger's own front ends there
            # Activity reaches the rest of the ring through the order's read (kappa_E, kappa_K), which trust does not
            # gate: perception gates the neighbour exchange only (§5.12). The counter species lights cell 18 at 18.
            self.assertEqual(g.history["K"][18][18], 1)

    def test_PP14_under_the_law_an_unpersuadable_sender_passes_nothing_to_either_neighbour(self):
        """R7 (a), exact, under noise: the zealot's own gate is 0, so both links out of it carry 0 at every moment,
        whatever its neighbours perceive. (This is what replaces PP4 and PP7 under the law: the receivers' perception
        of the zealot no longer decides what reaches them.)"""
        class Gates(PerceivingField):
            def margin(self, X, i, a, new_all, new_M, s, p, g):
                if i in (11, 13):
                    self.seen.append(self.perceived_gate(i, 12, p))
                return super().margin(X, i, a, new_all, new_M, s, p, g)
        for beta in (20.0, 10.0):
            f = Gates(chi=0.5, load=0.3, trigger=None, beta=beta, seed=0, pi_law=LAW, perception=BAYES,
                      load_cell={12: 1.0}, pi_fixed={12: 0.0})
            f.seen = []
            f.extra.update({(s, 0): 2.0 for s in range(10, 600, 48)})
            for _ in range(600):
                f.step()
            self.assertGreater(len(f.seen), 500)
            self.assertEqual(set(f.seen), {0.0})
            self.assertTrue(all(row[12] == 0.0 for row in f.pi_hist))
            self.assertGreater(sum(f.history["M"][s][12] for s in range(600)), 20)     # it does fire, often


if __name__ == "__main__":
    unittest.main()
