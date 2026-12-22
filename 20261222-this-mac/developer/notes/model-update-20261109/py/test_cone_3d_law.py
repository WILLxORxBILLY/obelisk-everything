"""Checks for cone_3d_law.py: the 3D cone and the ring law in one field (Billy's order of 20:13 CST, 2026-11-09).
Agent-written 2026-11-09. Standard library only. No data; nothing fitted. Run: python3 -B -m unittest test_cone_3d_law -v

CD1-CD3: the dictionary between Obelisk's coordinates, R9 and the Lean results (halfWidth, WedgesApart, unionGap_union,
interior_share_single). C3D1-C3D3: links from windows (Ruling 4 from R9(b)). C3D4-C3D6: level motion (R9(d)), the
positive-gap barrier, and quiet as maintained configuration (C-036 with Ruling 1)."""
import math
import random
import unittest

from clock_gate import LAM_CAL, TAU_F_CAL, GatedClock
from cone_3d_law import (ConeCell, ConeField, circ_dist, half_width, interior_share, nearest_neighbour_alpha_range,
                         union_gap, union_gap_count, wedges_apart)
from integrated_law import IntegratedField

N = 24
LAW = dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1)


def uniform(alpha0, D0=1.0):
    return dict(D=D0, rho=D0 / math.cos(alpha0))


class Dictionary(unittest.TestCase):

    def test_CD1_the_coordinates_translate_exactly(self):
        """sigma = sqrt(rho^2 - D^2) = sqrt(d(d + 2D)); 4 Area(A, s*, q) = sigma^2 (R9(c)); g = d/sqrt(2),
        |A s*| = (rho + D)/sqrt(2), g |A s*| = sigma^2/2 (R9(d)); alpha = arccos(D/rho) = 2 arctan(sqrt(2) g/sigma);
        Obelisk's (h, d) and segA = cos alpha; the level (sigma, g) gives the cell back; halfWidth is 0 on or inside the
        cone; interior_share_single in Lean's form equals (alpha - sin alpha cos alpha)/pi."""
        rng = random.Random(1)
        for _ in range(500):
            D = rng.uniform(0.0, 2.0)
            c = ConeCell(D, D + rng.uniform(1e-3, 2.0), rng.uniform(0, 2 * math.pi))
            d = c.rho - c.D
            self.assertAlmostEqual(c.sigma, math.sqrt(c.rho ** 2 - c.D ** 2), places=12)
            self.assertAlmostEqual(c.sigma, math.sqrt(d * (d + 2 * c.D)), places=12)
            self.assertAlmostEqual(4 * c.area(), c.sigma ** 2, places=12)
            self.assertAlmostEqual(c.g, d / math.sqrt(2), places=14)
            self.assertAlmostEqual(c.depth_setpoint, (c.rho + c.D) / math.sqrt(2), places=14)
            self.assertAlmostEqual(c.g * c.depth_setpoint, c.sigma ** 2 / 2, places=12)
            self.assertAlmostEqual(c.alpha, math.acos(c.D / c.rho), places=14)
            self.assertAlmostEqual(c.alpha, 2 * math.atan(math.sqrt(2) * c.g / c.sigma), places=10)
            o = ConeCell.from_obelisk(c.h, c.d, c.theta)
            self.assertAlmostEqual(o.D, c.D, places=12)
            self.assertAlmostEqual(o.rho, c.rho, places=12)
            self.assertAlmostEqual(c.seg_a, math.cos(c.alpha), places=12)
            if c.g <= c.sigma / math.sqrt(2):
                b = ConeCell.from_level(c.sigma, c.g, c.theta)
                self.assertAlmostEqual(b.D, c.D, places=9)
                self.assertAlmostEqual(b.rho, c.rho, places=9)
            a = c.seg_a
            self.assertAlmostEqual(interior_share(c.alpha), (math.acos(a) - a * math.sqrt(1 - a * a)) / math.pi,
                                   places=12)
            r, hv = c.s_star                                             # s* lies on A's cone: lean = depth
            self.assertAlmostEqual(math.hypot(*hv), r, places=12)
        self.assertEqual(half_width(1.0, 1.0), 0.0)
        self.assertEqual(half_width(1.0, 0.5), 0.0)
        self.assertAlmostEqual(interior_share(math.pi / 2), 0.5, places=14)    # D = 0: half the order
        with self.assertRaises(ValueError):
            ConeCell(1.0, 1.0)

    def test_CD2_wedges_apart_is_the_negation_of_window_overlap(self):
        """WedgesApart(p, q) iff no direction lies strictly inside both windows (the triangle inequality for angles,
        wedge_inter_wedge_eq_empty), and it is symmetric (wedgesApart_comm)."""
        rng = random.Random(2)
        dirs = [2 * math.pi * k / 3600 for k in range(3600)]
        for _ in range(300):
            Di, Dj = rng.uniform(0.1, 1.0), rng.uniform(0.1, 1.0)
            ci = ConeCell(Di, Di / math.cos(rng.uniform(0.02, 1.2)), rng.uniform(0, 2 * math.pi))
            cj = ConeCell(Dj, Dj / math.cos(rng.uniform(0.02, 1.2)), rng.uniform(0, 2 * math.pi))
            self.assertEqual(wedges_apart(ci, cj), wedges_apart(cj, ci))
            gap = circ_dist(ci.theta, cj.theta) - (ci.alpha + cj.alpha)
            if abs(gap) < 2e-3:
                continue                                                     # stay off the boundary
            both = any(circ_dist(t, ci.theta) < ci.alpha and circ_dist(t, cj.theta) < cj.alpha for t in dirs)
            self.assertEqual(wedges_apart(ci, cj), not both)

    def test_CD3_the_tents_gaps_add_for_cells_whose_windows_miss(self):
        """unionGap_union for the tent drawing (shadowOf), counted on one grid in Obelisk's unit slab: for three cells
        with pairwise apart windows the gap of the union is the sum of the gaps, exactly in grid points; for two cells
        whose windows overlap it is less (their tents share room outside the cone); a lone cell's gap is positive."""
        a = ConeCell.from_obelisk(0.5, 0.25, 0.0)            # D = 0.5, rho = 0.75, alpha = 0.84
        b = ConeCell.from_obelisk(0.4, 0.2, 2.2)
        c = ConeCell.from_obelisk(0.6, 0.2, 4.2)
        self.assertTrue(wedges_apart(a, b) and wedges_apart(b, c) and wedges_apart(a, c))
        G = lambda X: union_gap_count(X, n=30, extent=1.0)
        ga, gb, gc = G([a]), G([b]), G([c])
        self.assertGreater(ga, 0)
        self.assertEqual(G([a, b, c]), ga + gb + gc)
        self.assertEqual(G([a, b]), ga + gb)
        self.assertAlmostEqual(union_gap([a, b, c], n=30, extent=1.0), union_gap([a], n=30, extent=1.0)
                               + union_gap([b], n=30, extent=1.0) + union_gap([c], n=30, extent=1.0), places=12)
        e = ConeCell.from_obelisk(0.5, 0.25, 0.5)
        self.assertFalse(wedges_apart(a, e))
        self.assertLess(G([a, e]), ga + G([e]))


class LinksFromWindows(unittest.TestCase):

    def test_C3D1_uniform_windows_in_range_give_the_ring_of_before_bit_for_bit(self):
        """N = 24 cells at one level with pi/24 < alpha0 <= pi/12 and eta_g = 0: each cell's window overlaps exactly
        its two neighbours', and ConeField is IntegratedField firing for firing, gate for gate, uptake for uptake (zero
        noise and beta 6; endogenous and fixed gates; stepped and under the clock). At the ends of the range: alpha0 =
        pi/24 gives no links (distance 2 pi/24 is not < 2 alpha0), and just above pi/12 the next neighbours join."""
        lo, hi = nearest_neighbour_alpha_range(N)
        self.assertAlmostEqual(lo, math.pi / 24, places=15)
        self.assertAlmostEqual(hi, math.pi / 12, places=15)
        for a0 in (lo * 1.0001, 0.2, hi):
            for beta, law, pis in ((None, dict(LAW), None), (6.0, dict(LAW), None), (6.0, None, [0.8] * N)):
                kw = dict(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=beta, seed=3, pi_law=law, pi=pis)
                f, g = ConeField(**kw, **uniform(a0)), IntegratedField(**kw)
                self.assertEqual(f.links(), {(i, (i + 1) % N) if i + 1 < N else (0, N - 1) for i in range(N)})
                for _ in range(150):
                    f.step()
                    g.step()
                self.assertEqual(f.history, g.history)
                self.assertEqual(f.uptake_log, g.uptake_log)
                if law:
                    self.assertEqual(f.pi_hist, g.pi_hist)
        for clocked in (True,):
            f = ConeField(chi=0.5, load=0.3, trigger=None, beta=10.0, seed=4, pi_law=dict(LAW), **uniform(0.2))
            g = IntegratedField(chi=0.5, load=0.3, trigger=None, beta=10.0, seed=4, pi_law=dict(LAW))
            cf, cg = (GatedClock(x, seed=5, events={0: [(0, 2.0)], 30: [(12, 2.0, "K")]}) for x in (f, g))
            for t in range(120):
                self.assertEqual(cf.window(t), cg.window(t))
            self.assertEqual(f.history, g.history)
            self.assertEqual(f.F, g.F)
            self.assertEqual(f.pi, g.pi)
        self.assertEqual(ConeField(**uniform(lo * (1 - 1e-9))).n_links, 0)      # (at the ends themselves the
        self.assertEqual(ConeField(**uniform(lo * (1 + 1e-9))).n_links, N)      # decision turns on rounding)
        self.assertEqual(ConeField(**uniform(hi * 1.0001)).n_links, 2 * N)

    def test_C3D2_wide_windows_open_long_links_across_the_compass(self):
        """Far from the cone (alpha0 = pi/4 - 0.01, rho about D sqrt(2)) each cell links to the five cells on either side
        (distance 2 pi d/24 < 2 alpha0 for d <= 5, not for d = 6), 120 links in all. At zero noise, full gates and no load, the trigger at
        cell 0 lights the five cells behind it in angle (they take w_f = 1.5 >= 0.9 from it) at the next moment, which
        the nearest-neighbour ring forbids; the cells ahead take only w_b = 0.5 and stay dark."""
        f = ConeField(chi=0.5, load=0.0, trigger=(10, 0, 2.0), beta=None, pi=[1.0] * N, **uniform(math.pi / 4 - 0.01))
        self.assertEqual(f.n_links, 5 * N)
        for _ in range(12):
            f.step()
        self.assertEqual(f.history["M"][11][0], 1)
        self.assertEqual(sorted(j for j in range(N) if f.history["M"][12][j]), [19, 20, 21, 22, 23])

    def test_C3D3_as_cells_near_their_setpoints_their_windows_and_links_narrow(self):
        """With eta_g > 0, from wide windows: every cell keeps its level (sigma) and its direction; its gap only shrinks
        and stays positive, g_i(s) = g_i(0) exp(-eta_g sum_u pi_i u_i) exactly; its setpoint deepens as sigma^2/(2 g);
        its window only narrows; the set of links at each moment contains the next one's; and links close."""
        f = ConeField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=10.0, seed=7, pi_law=dict(LAW), eta_g=0.05,
                      **uniform(math.pi / 4))
        sig0, th0, g0 = list(f.sigma), [c.theta for c in f.cells], list(f.gap)
        prev_links, prev_alpha, links0 = f.links(), [c.alpha for c in f.cells], f.n_links
        acc = [0.0] * N
        for s in range(250):
            f.step()
            for i in range(N):
                acc[i] += f.eta_g * f.pi_hist[s][i] * f.uptake_cells[s][i]
                c = f.cells[i]
                self.assertAlmostEqual(c.sigma, sig0[i], places=9)
                self.assertEqual(c.theta, th0[i])
                self.assertGreater(f.gap[i], 0.0)
                self.assertAlmostEqual(f.gap[i], g0[i] * math.exp(-acc[i]), places=12)
                self.assertAlmostEqual(c.g, f.gap[i], places=9)
                self.assertAlmostEqual(c.depth_setpoint, sig0[i] ** 2 / (2 * f.gap[i]), delta=1e-7 * c.depth_setpoint)
                self.assertLessEqual(c.alpha, prev_alpha[i] + 1e-15)
            now = f.links()
            self.assertTrue(now <= prev_links)
            prev_links, prev_alpha = now, [c.alpha for c in f.cells]
        self.assertLess(f.n_links, links0)
        self.assertGreater(max(acc), 0.0)


class QuietIsMaintained(unittest.TestCase):

    def episode(self, relax=True):
        f = ConeField(chi=0.5, load=0.0, trigger=None, beta=None, pi_law=dict(LAW), eta_g=0.05, tau_F=80.0, phi=0.3,
                      **uniform(math.pi / 8))
        clk = GatedClock(f, kappa=1.0, S_max=6, seed=3, events={0: [(0, 2.0)]}, calendar_relax=relax)
        t = 0
        while t < 600:
            clk.window(t)
            t += 1
            if f.persuasive_uptake() == 0 and not clk.pending and t > 2:
                break
        self.assertEqual(f.persuasive_uptake(), 0)
        self.assertGreater(f.s, 20)
        return f, clk, t

    def test_C3D4_across_quiet_windows_the_geometry_is_bitwise_unchanged(self):
        """C-036 with Ruling 1: on a dark ring with nothing waiting no moment ticks, so every cell's (D, rho, theta),
        gap, setpoint, window and links are bitwise unchanged across 300 quiet windows, while fatigue falls by
        (1 - 1/tau_F^cal)^W and each gate moves to pi0 + (1 - lam^cal)^W (pi - pi0)."""
        f, clk, t = self.episode()
        geo = ([(c.D, c.rho, c.theta, c.alpha, c.s_star) for c in f.cells], list(f.gap), f.links(), f.s)
        moved = sum(1 for i in range(N) if f.cells[i].rho != f.geo_hist[0][i][1])
        self.assertGreater(moved, 0)                                  # the episode did move cells
        F0, pi_0 = {X: list(f.F[X]) for X in "MK"}, list(f.pi)
        W = 300
        for k in range(W):
            self.assertEqual(clk.window(t + k), 0)
        self.assertEqual(([(c.D, c.rho, c.theta, c.alpha, c.s_star) for c in f.cells], list(f.gap), f.links(), f.s), geo)
        keep, stay = (1 - 1 / TAU_F_CAL) ** W, (1 - LAM_CAL) ** W
        for X in "MK":
            for i in range(N):
                self.assertAlmostEqual(f.F[X][i], F0[X][i] * keep, places=12)
        for i in range(N):
            self.assertAlmostEqual(f.pi[i], LAW["pi0"] + stay * (pi_0[i] - LAW["pi0"]), places=12)

    def test_C3D5_the_positive_gap_barrier_holds_and_nothing_moves_unforced(self):
        """positive_gap_barrier, discrete: with k_s = eta_g max_i pi_i(s) u_i(s), every gap obeys
        g_i(s + 1) >= g_i(s) e^(-k_s) > 0. A cell with no persuasive uptake in a moment (pi_i u_i = 0) does not move in it:
        an unpersuadable cell (pi = 0) keeps its place for the whole run although its neighbours are lit (its links
        carry gate 0, so it takes nothing up)."""
        pis = [1.0] * N
        pis[5] = 0.0
        f = ConeField(chi=0.5, load=0.3, trigger=(10, 0, 2.0), beta=6.0, seed=2, pi=pis, eta_g=0.1,
                      **uniform(math.pi / 8))
        start5 = (f.cells[5].D, f.cells[5].rho)
        for s in range(200):
            before = list(f.gap)
            f.step()
            k = f.eta_g * max(pis[i] * f.uptake_cells[s][i] for i in range(N))
            for i in range(N):
                self.assertGreaterEqual(f.gap[i], before[i] * math.exp(-k) * (1 - 1e-12))
                self.assertGreater(f.gap[i], 0.0)
                if pis[i] * f.uptake_cells[s][i] == 0.0:
                    self.assertEqual(f.gap[i], before[i])
        self.assertEqual((f.cells[5].D, f.cells[5].rho), start5)
        self.assertEqual(sum(f.uptake_cells[s][5] for s in range(200)), 0.0)
        self.assertGreater(sum(f.history["M"][s][4] + f.history["M"][s][6] for s in range(201)), 0)   # lit beside it

    def test_C3D6_with_the_clock_of_before_everything_freezes_and_stance_is_orthogonal_to_place(self):
        """calendar_relax=False: fatigue and gates freeze too (the clock before 18:08). And stance is orthogonal to place:
        with kappa_E = 0 a counter-triggered run moves every cell exactly as the movement-triggered run does (the poles
        are exchangeable, SP3, and a cell's motion depends on the uptake of both species together)."""
        f, clk, t = self.episode(relax=False)
        snap = ({X: list(f.F[X]) for X in "MK"}, list(f.pi), list(f.gap))
        for k in range(100):
            clk.window(t + k)
        self.assertEqual(({X: list(f.F[X]) for X in "MK"}, list(f.pi), list(f.gap)), snap)
        runs = []
        for X in ("M", "K"):
            g = ConeField(chi=0.5, load=0.3, kappa_E=0.0, trigger=(10, 3, 2.0, X), beta=None, pi_law=dict(LAW),
                          eta_g=0.05, **uniform(math.pi / 8))
            for _ in range(150):
                g.step()
            runs.append(g)
        self.assertEqual(runs[0].geo_hist, runs[1].geo_hist)
        self.assertEqual(runs[0].history["M"], runs[1].history["K"])
        self.assertNotEqual(runs[0].geo_hist[0], runs[0].geo_hist[-1])


if __name__ == "__main__":
    unittest.main(verbosity=2)
