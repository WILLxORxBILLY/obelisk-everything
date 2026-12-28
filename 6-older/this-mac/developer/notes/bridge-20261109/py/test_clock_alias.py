"""Checks for CLOCK-ALIASING.md (theorems A1 to A7). Agent-written 2026-11-09. Standard library only.
Run: cd notes/bridge-20261109/py && python3 -E -s -B -m unittest test_clock_alias -v
Every record is simulated; nothing is fitted."""
import math
import unittest

import clock_alias as ca


def zero_noise_record(seed, T=60, kappa=1.0, S_max=6, cell=10, when=3):
    f = ca.make_wave(None, seed)
    return ca.run_record(f, T, {when: [(cell, 2.0)]}, kappa=kappa, S_max=S_max, seed=seed)


class A1Sparsity(unittest.TestCase):
    def test_A1_window_without_moments_is_empty_and_frozen(self):
        for seed in range(5):
            f = ca.make_wave(6.0, seed)
            rec = ca.run_record(f, 200, ca.draw_events(200, 0.03, 2.0, seed), kappa=1.0, S_max=6, seed=seed)
            for N, row, rowK in zip(rec["ticks"], rec["Y"], rec["YK"]):
                if N == 0:
                    self.assertEqual(sum(row) + sum(rowK), 0)
            # buckets partition the moment record: total firings agree
            self.assertEqual(sum(map(sum, rec["Y"])), sum(map(sum, rec["hist"][1:])))

    def test_A7_single_moment_windows_are_the_moment_record(self):
        f = ca.make_wave(10.0, 3)
        rec = ca.run_record(f, 300, ca.draw_events(300, 0.03, 2.0, 3), kappa=0.25, S_max=6, seed=3)
        s, seen = 0, 0
        for N, row in zip(rec["ticks"], rec["Y"]):
            if N == 1:
                self.assertEqual(row, rec["hist"][s + 1])
                seen += 1
            s += N
        self.assertGreater(seen, 10)


class A2Fronts(unittest.TestCase):
    def test_A2_front_is_one_cell_per_moment_and_window_jumps_equal_ticks(self):
        for seed in range(12):
            rec = zero_noise_record(seed)
            hist, ticks, Y = rec["hist"], rec["ticks"], rec["Y"]
            t0 = next(t for t, row in enumerate(Y) if row[10])
            first, acc = {}, 0
            for t, N in enumerate(ticks):
                first[t] = acc + 1
                acc += N
            s0 = first[t0]
            self.assertEqual(hist[s0][10], 1)                       # delivered at the first moment ticked
            for d in range(1, 9):                                   # moments: onset is exactly the distance
                self.assertEqual(hist[s0 + d][(10 - d) % 24], 1)
                self.assertEqual(sum(hist[s][(10 - d) % 24] for s in range(s0, s0 + d)), 0)
            # calendar: cumulative moments bracket the distance, S before < d + 1 <= S through
            S = [0]
            for N in ticks[t0:]:
                S.append(S[-1] + N)
            for d in range(1, 9):
                td = next(k for k, row in enumerate(Y[t0:]) if row[(10 - d) % 24])
                self.assertTrue(S[td] < d + 1 <= S[td + 1])
            # the number of cells of the first front newly lit in a window is the moments it ticked (first 8 cells)
            for k, N in enumerate(ticks[t0:]):
                lo, hi = S[k], S[k + 1]                             # moments s0+lo .. s0+hi-1 fall in this window
                if hi > 9:
                    break
                new = sum(1 for d in range(0, 9) if lo <= d < hi)
                self.assertEqual(new, N)

    def test_A2_calendar_speed_is_the_clock_not_the_wave(self):
        # the same deterministic wave under two clocks: one cell per moment in both, different cells per window
        speeds = {}
        for kappa in (0.25, 2.0):
            adv = []
            for seed in range(10):
                rec = zero_noise_record(seed, kappa=kappa, T=80)
                Y = rec["Y"]
                t0 = next(t for t, row in enumerate(Y) if row[10])
                t8 = next(t for t, row in enumerate(Y) if t >= t0 and row[2])
                adv.append(8 / max(1, t8 - t0 + 1))
            speeds[kappa] = sum(adv) / len(adv)
        self.assertGreater(speeds[2.0], 2.5 * speeds[0.25])


class A3ConeClock(unittest.TestCase):
    def test_A3_arc_never_exceeds_ticks_at_zero_noise_single_front(self):
        exact = total = 0
        for seed in range(12):
            rec = zero_noise_record(seed)
            Y, ticks = rec["Y"], rec["ticks"]
            t0 = next(t for t, row in enumerate(Y) if row[10])
            S = 0
            for t in range(t0, len(Y)):
                S += ticks[t]
                if S > 9:                                           # the first nine moments: one front, proved
                    break
                self.assertLessEqual(ca.arc_clock(Y[t]), ticks[t])
                if ticks[t]:
                    total += 1
                    exact += ca.arc_clock(Y[t]) == ticks[t]
        self.assertEqual(exact, total)

    def test_A3_arc_clock_basic(self):
        row = [0] * 24
        for j in (22, 23, 0, 1):
            row[j] = 1
        row[10] = 2
        self.assertEqual(ca.arc_clock(row), 4)
        self.assertEqual(ca.arc_clock([0] * 24), 0)
        self.assertEqual(ca.arc_clock([1] * 24), 24)


class A4LullSign(unittest.TestCase):
    P, R = 0.5, 3

    def test_A4_renewal_closed_form(self):
        u = ca.renewal_u(self.P, self.R, 60)
        self.assertEqual(u[1:self.R + 1], [0.0] * self.R)           # the lull, exactly
        self.assertAlmostEqual(u[self.R + 1], self.P)
        self.assertAlmostEqual(u[60], ca.renewal_rate(self.P, self.R), places=4)

    def test_A4_total_covariance_formula_and_sign_flip(self):
        p, R = self.P, self.R
        r = ca.renewal_rate(p, R)
        # an exogenous bursty clock: quiet (0 moments) or surge (5 moments), sticky
        stay = 0.9
        Pm = [[stay, 1 - stay], [1 - stay, stay]]
        Nz = [0, 5]
        data = ca.simulate_refractory_cell(p, R, [0, 1], Pm, Nz, T=400000, seed=11)
        Ns = [d[0] for d in data]
        Ys = [d[1] for d in data]
        m = len(data) - 1
        cov = lambda a, b: sum(x * y for x, y in zip(a, b)) / len(a) - (sum(a) / len(a)) * (sum(b) / len(b))
        cov_cal = cov(Ys[:-1], Ys[1:])
        cov_N = cov(Ns[:-1], Ns[1:])
        # theory: joint law of (N_t, N_t+1) is stationary 1/2 each, then the transition
        within = sum(0.5 * Pm[i][j] * ca.boundary_cov(p, R, Nz[i], Nz[j]) for i in range(2) for j in range(2))
        cov_N_th = sum(0.5 * Pm[i][j] * Nz[i] * Nz[j] for i in range(2) for j in range(2)) - 2.5 ** 2
        theory = within + r * r * cov_N_th
        self.assertAlmostEqual(cov_N, cov_N_th, delta=0.05)
        self.assertLess(within, 0)                                  # given the clock: the lull (negative)
        self.assertGreater(theory, 0)                               # in calendar windows: looks self-exciting
        self.assertAlmostEqual(cov_cal, theory, delta=0.01)
        # conditional on the clock the covariance is the within term: check the surge-surge cell directly
        pairs = [(Ys[t], Ys[t + 1]) for t in range(m) if Ns[t] == 5 and Ns[t + 1] == 5]
        c55 = cov([a for a, _ in pairs], [b for _, b in pairs])
        self.assertAlmostEqual(c55, ca.boundary_cov(p, R, 5, 5), delta=0.01)
        self.assertLess(c55, 0)

    def test_A4_steady_clock_keeps_the_lull(self):
        # with a constant clock there is no clock term: calendar covariance is the within term, negative
        self.assertLess(ca.boundary_cov(self.P, self.R, 2, 2), 0)


class A5ForbiddenRefires(unittest.TestCase):
    def test_A5_wave_never_violates_with_the_true_clock_and_chain_reaction_does(self):
        viol = opp = 0
        for beta in (20.0, 6.0, 4.0):
            for seed in range(4):
                f = ca.make_wave(beta, seed)
                rec = ca.run_record(f, 200, ca.draw_events(200, 0.03, 2.0, seed), kappa=1.0, S_max=6, seed=seed)
                s = ca.signatures(rec, clock="true")
                viol += s["clk_count_viol"] + s["clk_pair_viol"]
                opp += s["clk_count_opp"] + s["clk_pair_opp"]
                self.assertEqual(s["mom_refire_R"], 0)
        self.assertGreater(opp, 500)
        self.assertEqual(viol, 0)
        hv = ho = 0
        for seed in range(40):
            h = ca.BranchingRing(seed=seed)
            rec = ca.run_record(h, 400, ca.draw_events(400, 0.06, 2.0, seed), kappa=1.0, S_max=6, seed=seed)
            s = ca.signatures(rec, clock="true")
            hv += s["clk_count_viol"] + s["clk_pair_viol"]
            ho += s["clk_count_opp"] + s["clk_pair_opp"]
        self.assertGreater(hv, 20)


class A6Synergy(unittest.TestCase):
    def test_A6_moment_contrast_is_negative_for_the_law_and_zero_for_independent_causes(self):
        for beta in (4.0, 6.0, 10.0):
            I = ca.synergy_moment(beta * (0.0 - 0.9), beta * 1.5, beta * 0.5)     # declared: theta .9, wf 1.5, wb .5
            self.assertLess(I, -0.3)
        # independent causes: 1 - p = (1 - mu)(1 - b_f)^up (1 - b_b)^dn, so the contrast vanishes identically
        mu, bf, bb = 0.02, 0.85, 0.03
        L = lambda up, dn: math.log((1 - mu) * (1 - bf) ** up * (1 - bb) ** dn)
        self.assertAlmostEqual(L(1, 1) - L(1, 0) - L(0, 1) + L(0, 0), 0.0, places=12)

    def test_A6_bucket_formula_matches_simulation_and_is_capped(self):
        beta = 4.0
        x, a, b = beta * (-0.9), beta * 1.5, beta * 0.5
        I = ca.synergy_moment(x, a, b)
        for n in (1, 2, 3, 6):
            th = ca.synergy_bucket(I, 1.0 / n)
            mc = ca.simulate_bucket_synergy(x, a, b, n, trials=400000, seed=n)
            self.assertAlmostEqual(mc, th, delta=0.06)
            self.assertGreaterEqual(th, math.log(1 - 1.0 / n) if n > 1 else -math.inf)
        self.assertAlmostEqual(ca.synergy_bucket(I, 1.0), I)
        # however strong the threshold, a window of n moments shows at most log(1 - 1/n)
        self.assertGreater(ca.synergy_bucket(-50.0, 1 / 6), math.log(1 - 1 / 6) - 1e-12)


if __name__ == "__main__":
    unittest.main()
