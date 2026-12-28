"""Do this folder's results hold on the theory track's law as it now stands (endogenous persuadability, LAW-AS-NETWORK
section 8.6)? Agent-written 2026-11-09 after Billy's ruling that the theory session is the authority.
Run: cd notes/bridge-20261109/py && /Users/wrm/Developer/boyd-jeff/.venv/bin/python -B -m unittest test_canon_sync -v
Every record is simulated by the theory track's own code; nothing is fitted."""
import math
import random
import sys
import unittest

import numpy as np

import canon
import clock_alias as ca
import compass_encoder as ce

sys.path.insert(0, canon.THEORY)
from integrated_law import IntegratedField          # noqa: E402
import kinetic_ising as ki                           # noqa: E402

N, DEG = 24, math.pi / 180


class CanonPart1(unittest.TestCase):
    def test_K1_a_front_is_still_one_cell_per_moment(self):
        for name, law in canon.PI_LAWS.items():
            for load in (0.0, 0.3):
                f = IntegratedField(chi=0.5, load=load, trigger=(10, 0, 2.0), beta=None, seed=0, pi_law=dict(law))
                for _ in range(40):
                    f.step()
                for d in range(0, 12):
                    self.assertEqual(f.history["M"][11 + d][(-d) % N], 1, (name, load, d))
                    self.assertEqual(sum(f.history["M"][s][(-d) % N] for s in range(0, 11 + d)), 0)

    def test_K2_no_forbidden_firings_and_empty_windows_have_no_moments(self):
        viol = opp = 0
        for name, law in canon.PI_LAWS.items():
            for beta in (20.0, 6.0):
                for seed in range(3):
                    f = ca.make_wave(beta, seed, pi_law=law)
                    rec = ca.run_record(f, 200, ca.draw_events(200, 0.03, 2.0, seed), kappa=1.0, S_max=6, seed=seed)
                    for Nt, row, rowK in zip(rec["ticks"], rec["Y"], rec["YK"]):
                        if Nt == 0:
                            self.assertEqual(sum(row) + sum(rowK), 0)
                    s = ca.signatures(rec, clock="true")
                    self.assertEqual(s["mom_refire_R"], 0)
                    viol += s["clk_count_viol"] + s["clk_pair_viol"]
                    opp += s["clk_count_opp"] + s["clk_pair_opp"]
        self.assertEqual(viol, 0)
        self.assertGreater(opp, 200)


class CanonPart2(unittest.TestCase):
    def test_K3_the_predictor_route_places_channels_of_the_law_with_endogenous_persuadability(self):
        hits = total = dirs = 0
        for name, law in canon.PI_LAWS.items():
            for seed in range(3):
                X = ce.simulate_cells(10.0, 0.5, 3000, 0.01, seed, pi_law=law)
                rng = random.Random(500 + seed)
                p = list(range(N))
                rng.shuffle(p)
                enc = ce.encode(ce.lag_predictor(X[:, p]), p.index(0), 0.0, p.index(18), 270 * DEG)
                hits += sum(1 for c in range(N) if enc["cells"][c] == p[c])
                total += N
                dirs += enc["direction"] == 1
        print("\nK3 canonical law, predictor route: channels placed %d of %d; direction right in %d of 6" % (hits, total, dirs))
        self.assertEqual(dirs, 6)
        self.assertGreaterEqual(hits / total, 0.9)

    def test_K4_a_placed_record_scores_exactly_with_the_theory_tracks_likelihood(self):
        """N2 with endogenous persuadability (E4 of LAW-AS-NETWORK): the placed record scores as the law's own; the
        mirrored placement scores the same only with the chiral weight negated."""
        law = canon.PI_LAWS["fast"]
        beta, chi, trig = 6.0, 0.5, (10, 0, 2.0)
        f = IntegratedField(chi=chi, load=0.3, trigger=trig, beta=beta, seed=8, pi_law=dict(law))
        for _ in range(200):
            f.step()
        rng = random.Random(5)
        p = list(range(N))
        rng.shuffle(p)
        p[p.index(0)], p[0] = p[0], 0
        chan = {X: [[row[p[c]] for c in range(N)] for row in f.history[X]] for X in ("M", "K")}
        J = ce.to_channels(ce.ring_coupling(N, 1.0, chi), p)
        enc = ce.encode(J, 0, 0.0, p.index(18), 270 * DEG)

        def placed(cells):
            inv = [cells.index(i) for i in range(N)]
            return {X: [[row[inv[i]] for i in range(N)] for row in chan[X]] for X in ("M", "K")}

        th = ki.natural_params(beta, chi, 0.3)
        flip = list(th)
        flip[1] = -th[1]
        score = lambda hist, t: ki.loglik(t, ki.plain(ki.decisions_pi(hist, law, trigger=trig)))
        truth = score(f.history, th)
        self.assertAlmostEqual(score(placed(enc["cells"]), th), truth, places=8)
        mirror_cells = [(-c) % N for c in enc["cells"]]
        mirror = placed(mirror_cells)
        self.assertAlmostEqual(score(mirror, flip), truth, places=8)
        self.assertLess(score(mirror, th), truth - 20)
        # K7: the mirror leaves the channels at 0 and at 180 degrees where they are, and moves the one at 270 degrees.
        # So anchors at outer and inner fit both placements, which score the same with opposite directions: they cannot
        # decide the direction. An anchor at input can.
        for cell in (0, 12):
            c = enc["cells"].index(cell)
            self.assertEqual(mirror_cells[c], cell)
        self.assertEqual(mirror_cells[enc["cells"].index(18)], 6)


class CanonPart3(unittest.TestCase):
    def test_K5_the_law_is_the_same_at_every_cell(self):
        """What the co-moving frame (G4) needs: move the trigger k cells and the whole history, persuadability and
        fatigue included, moves k cells. Checked at zero noise, where runs can be compared draw for draw."""
        for name, law in canon.PI_LAWS.items():
            for load in (0.0, 0.3):
                base = IntegratedField(chi=0.5, load=load, trigger=(10, 0, 2.0), beta=None, seed=0, pi_law=dict(law))
                for _ in range(150):
                    base.step()
                for k in (5, 17):
                    f = IntegratedField(chi=0.5, load=load, trigger=(10, k, 2.0), beta=None, seed=0, pi_law=dict(law))
                    for _ in range(150):
                        f.step()
                    for s in range(151):
                        for X in ("M", "K"):
                            self.assertEqual([f.history[X][s][(i + k) % N] for i in range(N)], base.history[X][s])
                    for s in range(150):
                        for i in range(N):
                            self.assertAlmostEqual(f.pi_hist[s][(i + k) % N], base.pi_hist[s][i], places=12)
                    for X in ("M", "K"):
                        for i in range(N):
                            self.assertAlmostEqual(f.F[X][(i + k) % N], base.F[X][i], places=12)

    def test_K6_under_the_law_a_resting_cell_is_opened_by_a_lit_neighbour(self):
        """Where this folder's gate and the theory track's differ: in the law, any lit neighbour opens a cell to at
        least 1 - exp(-alpha), whatever its persuadability was. Zero persuadability is not permanent there."""
        law = dict(canon.PI_LAWS["fast"])
        f = IntegratedField(chi=0.5, load=0.0, trigger=None, beta=None, seed=0, pi_law=law)
        f.pi = [0.0] * N
        f.a["M"][5] = 1
        f.step()
        self.assertGreaterEqual(f.pi_hist[0][4], 1 - math.exp(-law["alpha"]) - 1e-12)
        self.assertGreaterEqual(f.pi_hist[0][6], 1 - math.exp(-law["alpha"]) - 1e-12)


if __name__ == "__main__":
    unittest.main()
