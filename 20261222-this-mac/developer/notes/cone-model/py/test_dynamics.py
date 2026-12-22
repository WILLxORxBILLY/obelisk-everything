"""Checks for PROOF-DYNAMICS.md. Agent-written 2026-11-08. Standard library only.
Run: cd py && python3 -E -s -m unittest test_dynamics
"""
import cmath
import math
import random
import unittest

import dynamics as d


def charpoly_roots(M):
    """Eigenvalues of a small matrix: Faddeev-LeVerrier characteristic polynomial, Durand-Kerner roots."""
    n = len(M)
    I = [[1.0 if i == j else 0.0 for j in range(n)] for i in range(n)]
    Mk = [row[:] for row in I]
    c = [1.0]
    for k in range(1, n + 1):
        AM = [[sum(M[i][t] * Mk[t][j] for t in range(n)) for j in range(n)] for i in range(n)]
        ck = -sum(AM[i][i] for i in range(n)) / k
        c.append(ck)
        Mk = [[AM[i][j] + ck * I[i][j] for j in range(n)] for i in range(n)]
    roots = [complex(0.4, 0.9) ** i for i in range(n)]
    for _ in range(500):
        new = []
        for i, r in enumerate(roots):
            num = sum(c[k] * r ** (n - k) for k in range(n + 1))
            den = 1
            for j, s in enumerate(roots):
                if j != i:
                    den *= (r - s)
            new.append(r - num / den)
        roots = new
    return roots


class LoopLaw(unittest.TestCase):
    def test_lean_turns_and_shrinks_exactly(self):
        # Theorem 1: content moving along the loop at kf forward, kb back gives dl/ds = -[(kf+kb) + i(kf-kb)] l.
        for kf, kb in ((1.0, 0.2), (0.5, 0.5), (2.0, 0.1)):
            G = d.loop_generator(kf, kb)
            p0 = [0.7, 0.1, 0.1, 0.1]
            l0 = d.lean(dict(zip(d.ORDER, p0)))
            p = d.evolve(p0, G, 1.5)
            l = d.lean(dict(zip(d.ORDER, p)))
            pred = l0 * cmath.exp(-((kf + kb) + 1j * (kf - kb)) * 1.5)
            self.assertAlmostEqual(abs(l - pred), 0, places=3)

    def test_compass_is_the_eigenbasis(self):
        # The ring is circulant, so its eigenvectors are the Fourier modes; on four parts, mode 1 is the lean.
        kf, kb = 1.3, 0.4
        G = d.loop_generator(kf, kb)
        lams = d.ring_eigenvalues(kf, kb, 4)
        for m in range(4):
            v = [cmath.exp(2j * math.pi * m * k / 4) for k in range(4)]
            Gv = [sum(G[i][j] * v[j] for j in range(4)) for i in range(4)]
            # left/right: G acts on columns; the mode with exp(+2 pi i m k/4) has eigenvalue lams[m] conjugated in index
            lam = [Gv[i] / v[i] for i in range(4)]
            self.assertTrue(all(abs(x - lam[0]) < 1e-12 for x in lam))
        arrows = [d.U[k] for k in d.ORDER]
        self.assertTrue(all(abs(arrows[k] - cmath.exp(-2j * math.pi * k / 4)) < 1e-12 for k in range(4)))
        self.assertAlmostEqual(lams[1], complex(-(kf + kb), -(kf - kb)))

    def test_balance_is_the_attractor(self):
        # With rates that do not depend on the labels (P3 applied to the law), the unique stationary state is
        # the balance: equal shares, lean 0, which is A. Unequal edge rates put the balance off centre.
        G = d.loop_generator(1.0, 0.3)
        p = d.evolve([1, 0, 0, 0], G, 30, dt=1e-3)
        self.assertTrue(all(abs(x - 0.25) < 1e-6 for x in p))
        G2 = [[0.0] * 4 for _ in range(4)]
        rates = [1.0, 2.0, 1.0, 0.5]
        for j in range(4):
            G2[(j + 1) % 4][j] += rates[j]
            G2[j][j] -= rates[j]
        p2 = d.evolve([0.25] * 4, G2, 40, dt=1e-3)
        self.assertGreater(abs(d.lean(dict(zip(d.ORDER, p2)))), 0.05)

    def test_four_parts_cannot_cycle_coherently(self):
        # Theorem 2 (Barato & Seifert 2017, exact on uniform rings): rotation per e-fold <= cot(pi/n) tanh(A/2n).
        for n in (4, 8, 16):
            for kf, kb in ((1.0, 0.5), (5.0, 0.01), (1.0, 1e-6)):
                self.assertAlmostEqual(d.coherence(kf, kb, n), d.coherence_bound(kf, kb, n), places=9)
        self.assertLess(d.coherence(1.0, 1e-9, 4), 1.0 + 1e-9)
        # and random non-uniform four-part rings never beat one radian per e-fold
        rnd = random.Random(5)
        for _ in range(200):
            f = [rnd.uniform(0.05, 3) for _ in range(4)]
            b = [rnd.uniform(0.0, 3) * rnd.random() for _ in range(4)]
            G = [[0.0] * 4 for _ in range(4)]
            for j in range(4):
                G[(j + 1) % 4][j] += f[j]
                G[(j - 1) % 4][j] += b[j]
                G[j][j] -= f[j] + b[j]
            for lam in charpoly_roots(G):
                if abs(lam) > 1e-6 and abs(lam.imag) > 1e-9:
                    self.assertLessEqual(abs(lam.imag) / abs(lam.real), 1.0 + 1e-6)


class ConeChain(unittest.TestCase):
    def setUp(self):
        self.g = d.Grid(3, 8)
        wells = [cmath.exp(1j * a) * (2 / 3) for a in (0, math.pi / 2, math.pi, 3 * math.pi / 2)]

        def U(st):
            x, y, z = self.g.coords(st)
            l = complex(x, z)
            return 0.3 * (y + 1 / 3) ** 2 - 6 * sum(math.exp(-abs(l - w) ** 2 / (2 * 0.25 ** 2)) for w in wells)
        self.U = U

    def test_every_cell_is_inside_the_cone(self):
        for g in (self.g, d.Grid(7, 24, 2)):
            for st in g.states:
                x, y, z = g.coords(st)
                self.assertLessEqual(math.hypot(x, z), 0.5 * (1 - y) + 1e-12)

    def test_finite_speed(self):
        # One moment moves probability at most one neighbouring cell: support from A grows one move per moment.
        Q = d.grid_generator(self.g, self.U, gamma=0.3)
        P, _ = d.step_matrix(Q)
        p = [0.0] * self.g.n
        p[0] = 1.0
        for k in range(1, 4):
            p = d.push(p, P)
            for i, st in enumerate(self.g.states):
                if p[i] > 0:
                    self.assertLessEqual(st[0], k)

    def test_half_turn_symmetry_centres_the_stationary_cloud_on_A(self):
        Q = d.grid_generator(self.g, self.U, gamma=0.3)
        P, _ = d.step_matrix(Q)
        pi = d.stationary(P, 6000)
        self.assertLess(abs(d.mean_lean(self.g, pi)), 1e-9)

    def test_circulation_needs_the_loop_push(self):
        for gamma, sign in ((0.0, 0), (0.3, 1)):
            Q = d.grid_generator(self.g, self.U, gamma=gamma)
            P, _ = d.step_matrix(Q)
            pi = d.stationary(P, 6000)
            cur = d.current_in_loop_order(self.g, pi, Q)
            if sign == 0:
                self.assertLess(abs(cur), 1e-9)
            else:
                self.assertGreater(cur, 0.05)


class Network(unittest.TestCase):
    def test_symmetric_network_has_an_energy(self):
        # Theorem 4 (Hopfield 1984; Cohen-Grossberg 1983): symmetric W and no recovery -> E never rises,
        # so the network only settles into attractors (cells); it cannot cycle.
        w = d.weights()
        ws = {(j, k): 0.5 * (w[(j, k)] + w[(k, j)]) for j in d.CELLS for k in d.CELLS}
        rnd = random.Random(7)
        for _ in range(5):
            a = {j: rnd.random() for j in d.CELLS}
            dt = 0.01
            e_prev = d.energy(ws, a)
            for _ in range(2000):
                a = {j: a[j] + dt * (-a[j] + d.sigmoid(sum(ws[(j, k)] * a[k] for k in d.CELLS) - 5.0)) / d.TAU[j]
                     for j in d.CELLS}
                e = d.energy(ws, a)
                self.assertLessEqual(e, e_prev + 1e-9)
                e_prev = e

    def test_one_outer_event_drives_one_turn_in_loop_order(self):
        r = d.run_activation(60, [('E', 2, 4, 8.0)])
        pt = d.peak_times(r)
        ph = d.peak_heights(r)
        self.assertEqual(sorted('ESIO', key=lambda k: pt[k]), list('ESIO'))
        self.assertTrue(min(ph[k] for k in 'ESIO') > 0.5)
        self.assertGreater(pt['C'], pt['O'])                        # the countermovement lags the output
        self.assertLess(d.centroid_turn(r), -240)                   # three quarter-turns in loop order
        self.assertLess(max(r[-1][1].values()), 0.02)               # then the lull: back to rest

    def test_the_turn_needs_the_loop_drive(self):
        # Same total weight made symmetric (no direction): the excursion stalls at input.
        r = d.run_activation(60, [('E', 2, 4, 8.0)], w=d.weights(loop=False))
        ph = d.peak_heights(r)
        self.assertLess(ph['I'], 0.3)
        self.assertGreater(d.centroid_turn(r), -90)

    def test_the_excursion_escapes_the_four_part_bound(self):
        # A probability ring of four parts turns at most 1 rad per e-fold; the excitable network turns
        # three quarter-turns while staying at rest otherwise, because it is not a probability-conserving linear chain.
        r = d.run_activation(60, [('E', 2, 4, 8.0)])
        self.assertGreater(abs(math.radians(d.centroid_turn(r))), 4.0)
        self.assertLess(d.coherence(1.0, 1e-9, 4), 1.0 + 1e-9)

    def test_quiet_means_stays_put(self):
        r = d.run_activation(52, [])
        self.assertLess(max(max(a.values()) for t, a, v in r), 0.01)


class Clouds(unittest.TestCase):
    def test_quiet_clouds_stay_put_and_active_cells_pull_them_round_the_loop(self):
        g = d.Grid(4, 16)
        anchor = 0.3 * cmath.exp(1j * math.pi)       # an inner fact
        yt = 1 - 2 * 3 / 4
        U0 = d.fact_potential(g, anchor, yt, [])
        p = [0.0] * g.n
        p[g.idx[(3, 1, 8)]] = 1.0
        r0 = d.sparse_rates(g, U0)
        p = d.advance(p, r0, 40)
        q = d.advance(p, r0, 0.05 * 52)            # a quiet year on the activation clock
        self.assertLess(d.total_variation(p, q), 1e-6)
        U1 = d.fact_potential(g, anchor, yt, [(90, 6.0)])
        q2 = d.advance(p, d.sparse_rates(g, U1, gamma=2.0), 4.0)
        self.assertGreater(d.total_variation(p, q2), 0.2)
        ang = math.degrees(cmath.phase(d.mean_lean(g, q2))) % 360
        self.assertTrue(60 < ang < 120)              # moved from inner (180) to output (90), in loop order
        for i, st in enumerate(g.states):            # and never outside the cone
            x, y, z = g.coords(st)
            self.assertLessEqual(math.hypot(x, z), 0.5 * (1 - y) + 1e-12)


if __name__ == '__main__':
    unittest.main()


class Background(unittest.TestCase):
    def test_background_raises_the_floor_and_slows_recovery(self):
        # Section 13 [N]: below the critical background (about 2.45 for the declared parameters) the network is excitable;
        # as the background rises toward it, the resting floor rises, recovery after a trigger slows (critical slowing
        # down) and total extra activity grows, while the peak barely moves (cells saturate).
        lo, mid, hi = (d.response_profile(b) for b in (0.0, 2.0, 2.43))
        self.assertGreater(hi['rest'], 10 * lo['rest'])
        self.assertGreater(hi['recovery_weeks'], 3 * lo['recovery_weeks'])
        self.assertGreater(mid['recovery_weeks'], lo['recovery_weeks'])
        self.assertGreater(hi['extra'], 1.8 * lo['extra'])
        self.assertLess(hi['peak'], 1.3 * lo['peak'])

    def test_beyond_the_critical_background_waves_come_on_their_own(self):
        # Above the critical background the rest state is lost: activity cycles with no trigger at all.
        r = d.run_activation(200, d.background(2.6, 200), dt=0.05)
        tail = [sum(x[1][j] for j in d.ORDER) for x in r[int(150 / 0.05):]]
        self.assertGreater(max(tail) - min(tail), 2.0)
        r = d.run_activation(200, d.background(2.3, 200), dt=0.05)
        tail = [sum(x[1][j] for j in d.ORDER) for x in r[int(150 / 0.05):]]
        self.assertLess(max(tail) - min(tail), 0.01)


class Tension(unittest.TestCase):
    def test_primed_and_loaded_world_keeps_the_surge(self):
        # Section 13 [N]: Arbery (week 0), Taylor (3), the Arbery video (10), Floyd (13). With tension that builds
        # at each trigger, decays over about a year and is fed by an outside load, activity 6-12 months after Floyd
        # stays far above the same Floyd in a calm world.
        primed = d.run_with_tension([0, 3, 10, 13], 80, eta=0.9, tau_tension=52, load=0.04)
        calm = d.run_with_tension([13], 80, eta=0.0)
        self.assertGreater(d.mean_activity(primed, 40, 60), 20 * d.mean_activity(calm, 40, 60))
        self.assertGreater(d.mean_activity(primed, 17, 25), d.mean_activity(calm, 17, 25))

    def test_without_load_or_with_fast_forgetting_the_surge_fades(self):
        # The same triggers with no outside load and fast-decaying tension leave only a small floor.
        quick = d.run_with_tension([0, 3, 10, 13], 80, eta=0.6, tau_tension=26, load=0.0)
        calm = d.run_with_tension([13], 80, eta=0.0)
        self.assertLess(d.mean_activity(quick, 40, 60), 3 * d.mean_activity(calm, 40, 60) + 0.05)

    def test_tension_reverses_the_fatigue_prediction(self):
        # Without tension, earlier triggers only tire the cells; with it, they prime them.
        fatigue = d.run_with_tension([0, 3, 10, 13], 80, eta=0.0)
        primed = d.run_with_tension([0, 3, 10, 13], 80, eta=0.9, tau_tension=52, load=0.04)
        self.assertGreater(d.mean_activity(primed, 17, 60), 2 * d.mean_activity(fatigue, 17, 60))
