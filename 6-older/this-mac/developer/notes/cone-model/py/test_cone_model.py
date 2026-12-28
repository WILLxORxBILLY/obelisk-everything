"""Tests of the theorems in FORMAL-MODEL.md, run with: python3 -I -m unittest -v test_cone_model
Agent-written 2026-11-07; the version 3 classes (Theorems 10.2, 10.5, 10.7) and version 4 classes (Theorems 11.2, 11.3, 11.5, 11.7,
Result 11.8) agent-written 2026-11-08 (the version 5 room-layer class was removed in version 7); version 6 (the chart, class Chart6, and
the version 4 classes moved onto it) agent-written 2026-11-08; version 9 (class Levels9) and version 10 (class Reading10)
agent-written 2026-11-08."""
import json
import math
import random
import unittest
import cone_model as cm
from pathlib import Path


class HyperbolicFacts(unittest.TestCase):
    def test_fact_3_2_area_identity_and_integral(self):
        for rho in (0.1, 1.0, 5.0, 10.0):
            self.assertAlmostEqual(cm.area_h2(rho), 4 * math.pi * math.sinh(rho / 2) ** 2, places=9)
            n, h, acc = 20000, rho / 20000, 0.0
            for i in range(n):
                acc += 2 * math.pi * math.sinh((i + 0.5) * h) * h
            self.assertAlmostEqual(cm.area_h2(rho) / acc, 1.0, places=6)

    def test_fact_3_3_asymptotics(self):
        self.assertAlmostEqual(cm.area_h2(12) / (math.pi * math.exp(12)), 1.0, places=4)
        self.assertAlmostEqual(cm.area_h2(0.01) / (math.pi * 0.01 ** 2), 1.0, places=4)

    def test_fact_3_4_poincare_radius(self):
        for r in (0.1, 0.5, 0.9, 0.99):
            rho = cm.hyp_dist((r, 0.0), (0.0, 0.0))
            self.assertAlmostEqual(cm.drawn_radius(rho), r, places=12)

    def test_hyperbolic_circle_is_equidistant(self):
        rng = random.Random(1)
        for _ in range(50):
            c = (rng.uniform(-0.8, 0.8), rng.uniform(-0.8, 0.8))
            if math.hypot(*c) >= 0.95:
                continue
            rho = rng.uniform(0.1, 4.0)
            cx, cz, r = cm.hyp_circle(c, rho)
            for k in range(16):
                a = 2 * math.pi * k / 16
                p = (cx + r * math.cos(a), cz + r * math.sin(a))
                self.assertAlmostEqual(cm.hyp_dist(p, c), rho, places=9)


class ConeTheorems(unittest.TestCase):
    def test_theorem_4_2_rate_equals_kappa(self):
        for k in (0.5, 1.0, 4.0):
            self.assertAlmostEqual(cm.exponential_rate(cm.count_law, k, 40, 60), k, places=5)

    def test_theorem_4_3_euclidean_rate_zero(self):
        self.assertLess(cm.exponential_rate(cm.count_law_euclid, 4.0, 200, 400), 0.01)

    def test_theorem_4C_1_three_coordinate_rate_twice_kappa(self):
        for k in (0.5, 1.0, 2.0):
            self.assertAlmostEqual(cm.exponential_rate(cm.count_law_h3, k, 40, 60), 2 * k, places=5)

    def test_corollary_4_4_inversion_recovers_straight_cone(self):
        lam = 1.3
        for d in (5, 10, 20):
            N = math.pi * math.exp(lam * d)
            rho = 2 * math.asinh(math.sqrt(N / (4 * math.pi)))
            self.assertAlmostEqual(rho, lam * d, places=2)

    def test_theorem_4_5_no_saturation(self):
        for d in (0.5, 1, 2, 5):
            self.assertLess(cm.drawn_radius(4.0 * d), 1.0)
            self.assertTrue(math.isfinite(cm.count_law(4.0, d)))
        # at double precision tanh(40) rounds to 1.0; the analytic statement is tanh < 1 for every finite argument

    def test_theorem_6_3_verdicts_invariant_under_recentring(self):
        """Isometries preserve the cone: distances and verdicts are the same in the apex-centred chart."""
        rng = random.Random(7)
        for _ in range(200):
            apex = (rng.uniform(-0.9, 0.9), rng.uniform(-0.9, 0.9))
            if math.hypot(*apex) >= 0.95:
                continue
            f = (rng.uniform(-0.95, 0.95), rng.uniform(-1, 1), rng.uniform(-0.95, 0.95))
            if math.hypot(f[0], f[2]) >= 0.98:
                continue
            k = rng.uniform(0.2, 6)
            v1 = cm.verdict(f, apex, k)
            w = cm.to_apex_chart((f[0], f[2]), apex)
            v2 = cm.verdict((w[0], f[1], w[1]), (0.0, 0.0), k)
            self.assertAlmostEqual(v1["rho"], v2["rho"], places=9)
            self.assertEqual(v1["status"], v2["status"])
            back = cm.from_apex_chart(w, apex)
            self.assertAlmostEqual(back[0], f[0], places=12)
            self.assertAlmostEqual(back[1], f[2], places=12)


class DepthGeometry(unittest.TestCase):
    def test_theorem_4A_1_bounded_reach(self):
        for theta in (0.3, 0.7, 1.2):
            smax = cm.h3_cone_reach(theta)
            for t in (1, 3, 6, 12):
                s, r = cm.h3_geodesic_cone_foot(t, theta)
                self.assertLess(s, smax)
                self.assertAlmostEqual(s, cm.h3_foot_numeric(t, theta, 40000), places=3)
            s_far, _ = cm.h3_geodesic_cone_foot(40, theta)
            self.assertAlmostEqual(s_far, smax, places=6)

    def test_theorem_4B_2_geodesic_cone_radius_not_linear_in_H3(self):
        ratios = [cm.h3_geodesic_cone_foot(t, 0.7)[1] / cm.h3_geodesic_cone_foot(t, 0.7)[0] for t in (0.5, 1, 2, 3, 4)]
        self.assertTrue(all(b > a for a, b in zip(ratios, ratios[1:])))

    def test_theorem_4C_1_h3_volume_closed_form(self):
        for rho in (1.0, 3.0):
            n, h, acc = 20000, rho / 20000, 0.0
            for i in range(n):
                acc += 4 * math.pi * math.sinh((i + 0.5) * h) ** 2 * h
            self.assertAlmostEqual(cm.vol_h3(rho) / acc, 1.0, places=6)


class Operator(unittest.TestCase):
    def test_component_masses_sum_to_one(self):
        q = cm.component_octant_masses([0.1, -0.2, 0.3], [0.2, 0.1, 0.25], (0.0, 0.0))
        self.assertAlmostEqual(sum(q), 1.0, places=12)
        self.assertTrue(all(v >= 0 for v in q))

    def test_simplex_projection(self):
        v = cm.project_simplex([0.5, 0.7, -0.1, 0.2, 0, 0, 0, 0])
        self.assertAlmostEqual(sum(v), 1.0, places=12)
        self.assertTrue(all(x >= 0 for x in v))

    def test_estimate_recovers_a_known_chain(self):
        rng = random.Random(3)
        P_true = [cm.project_simplex([rng.random() for _ in range(8)]) for _ in range(8)]
        pairs = []
        for _ in range(200):
            q0 = cm.project_simplex([rng.random() for _ in range(8)])
            pairs.append((q0, cm.step(q0, P_true)))
        P_hat, held = cm.estimate_P(pairs, iters=3000, lr=0.5)
        self.assertFalse(any(held))
        self.assertLess(cm.sq_error(pairs, P_hat), 1e-2 * cm.sq_error(pairs, cm.identity_P()))


def _disc_point(rng, rmax=0.9):
    r = rmax * math.sqrt(rng.random())
    t = rng.uniform(0, 2 * math.pi)
    return (r * math.cos(t), r * math.sin(t))


class Theorem10_2(unittest.TestCase):
    """What 45 degrees does and does not fix: the floor ratio and the cone's volume."""

    def test_ratio_values_to_three_figures(self):
        for H, want in ((0.32, 1.009), (1.0, 1.086), (2.0, 1.381), (8.0, 46.5)):
            got = cm.floor_ratio(H)
            self.assertEqual(float(f"{got:.4g}" if want < 10 else f"{got:.3g}"), want, msg=(H, got))

    def test_ratio_is_the_formula_and_tends_to_one(self):
        for H in (0.05, 0.32, 1.0, 3.0, 8.0, 12.0):
            self.assertAlmostEqual(cm.floor_ratio(H) / (2 * (math.cosh(H) - 1) / H ** 2), 1.0, places=10)
        self.assertEqual(cm.floor_ratio(0.0), 1.0)
        for H in (1e-2, 1e-4, 1e-7):
            self.assertAlmostEqual(cm.floor_ratio(H), 1.0, delta=H * H)
        prev = 1.0
        for H in (0.1, 0.5, 1, 2, 4, 8):
            self.assertGreater(cm.floor_ratio(H), prev)
            prev = cm.floor_ratio(H)

    def test_ratio_is_floor_area_over_euclidean_area(self):
        for H in (0.32, 1.0, 2.0, 8.0):
            self.assertAlmostEqual(cm.floor_ratio(H), cm.area_h2(H) / (math.pi * H * H), places=9)
            self.assertAlmostEqual(cm.area_h2(cm.cone_depth(H, 2.0)), cm.area_h2(H), places=12)

    def test_volume_against_numerical_integration(self):
        for H in (0.32, 1.0, 2.0, 8.0):
            n, h, acc = 20000, H / 20000, 0.0
            for i in range(n):
                acc += cm.area_h2((i + 0.5) * h) * h
            self.assertAlmostEqual(cm.cone_volume(H) / acc, 1.0, places=6)

    def test_H_8_is_version_2_kappa_4(self):
        for d in (0.25, 0.6, 1.0, 2.0):
            self.assertAlmostEqual(cm.cone_depth(8.0, d), 4.0 * d, places=12)
            self.assertAlmostEqual(cm.area_h2(cm.cone_depth(8.0, d)), cm.count_law(4.0, d), places=9)


class Theorem10_5(unittest.TestCase):
    """Direction and departure: delta is the signed distance to the cone's circle; (y, theta, delta) are coordinates."""

    def test_delta_is_signed_distance_to_the_circle(self):
        rng = random.Random(105)
        n_done = 0
        while n_done < 40:
            apex = _disc_point(rng, 0.8)
            H = rng.uniform(0.3, 8.0)
            w = _disc_point(rng, 0.95)
            y = rng.uniform(-1, 0.9)
            P = cm.polar((w[0], y, w[1]), apex, H)
            if P["status"] not in ("inside", "outside"):
                continue
            D = P["D"]
            if math.tanh(D / 2) > 0.995:
                continue
            cx, cz, r = cm.hyp_circle(apex, D)
            best = math.inf
            for k in range(4000):
                a = 2 * math.pi * k / 4000
                best = min(best, cm.hyp_dist((cx + r * math.cos(a), cz + r * math.sin(a)), w))
            self.assertAlmostEqual(abs(P["delta"]), best, delta=1e-4 * max(1.0, best) + 1e-5)
            inside_circle = math.hypot(w[0] - cx, w[1] - cz) < r
            self.assertEqual(P["delta"] < 0, inside_circle)
            n_done += 1

    def test_invariant_under_rotation_about_the_apex(self):
        rng = random.Random(1052)
        for _ in range(100):
            apex = _disc_point(rng, 0.85)
            H = rng.uniform(0.1, 12.0)
            w = _disc_point(rng, 0.95)
            y = rng.uniform(-1, 1)
            alpha = rng.uniform(-math.pi, math.pi)
            u = cm.to_apex_chart(w, apex)
            ur = (u[0] * math.cos(alpha) - u[1] * math.sin(alpha), u[0] * math.sin(alpha) + u[1] * math.cos(alpha))
            w2 = cm.from_apex_chart(ur, apex)
            P1, P2 = cm.polar((w[0], y, w[1]), apex, H), cm.polar((w2[0], y, w2[1]), apex, H)
            self.assertAlmostEqual(P1["rho"], P2["rho"], places=9)
            self.assertAlmostEqual(P1["delta"], P2["delta"], places=9)
            self.assertEqual(P1["status"], P2["status"])
            dth = (P2["theta"] - P1["theta"] - math.degrees(alpha)) % 360.0
            self.assertAlmostEqual(min(dth, 360.0 - dth), 0.0, places=7)

    def test_recovery_from_height_direction_departure(self):
        rng = random.Random(1053)
        for _ in range(100):
            apex = _disc_point(rng, 0.85)
            H = rng.uniform(0.1, 12.0)
            w = _disc_point(rng, 0.95)
            y = rng.uniform(-1, 1)
            P = cm.polar((w[0], y, w[1]), apex, H)
            back = cm.from_polar(y, P["theta"], P["delta"], apex, H)
            self.assertAlmostEqual(back[0], w[0], places=9)
            self.assertAlmostEqual(back[1], w[1], places=9)

    def test_on_the_cone_and_the_apex(self):
        rng = random.Random(1054)
        for _ in range(50):
            apex = _disc_point(rng, 0.8)
            H = rng.uniform(0.1, 4.0)
            y = rng.uniform(-1, 1)
            w = cm.from_polar(y, rng.uniform(-180, 180), 0.0, apex, H)
            self.assertEqual(cm.polar((w[0], y, w[1]), apex, H)["status"], "on")
        self.assertEqual(cm.polar((0.3, 1.0, -0.2), (0.3, -0.2), 8.0)["status"], "on")
        self.assertEqual(cm.polar((0.0, 1.2, 0.0), (0.0, 0.0), 8.0)["status"], "above")
        self.assertEqual(cm.polar((0.9, 0.0, 0.6), (0.0, 0.0), 8.0)["status"], "beyond")
        P = cm.polar((0.0, 0.5, 0.4), (0.0, 0.0), 8.0)
        self.assertAlmostEqual(P["theta"], 90.0, places=12)
        self.assertEqual(cm.polar((-0.4, 0.5, 0.0), (0.0, 0.0), 8.0)["theta"], 180.0)


class Theorem10_7(unittest.TestCase):
    """S9 bounds the cone by the record: no fact inside at H_max, at least one inside just above it."""

    def test_bound_on_random_sets(self):
        rng = random.Random(107)
        for _ in range(60):
            apex = _disc_point(rng, 0.8)
            facts = []
            for _ in range(rng.randint(1, 12)):
                w = _disc_point(rng, 0.97)
                facts.append((w[0], rng.uniform(-1, 0.98), w[1]))
            hm = cm.h_max(facts, apex)
            self.assertIsNotNone(hm)
            self.assertEqual(cm.count_inside(facts, apex, hm), 0)
            self.assertEqual(cm.count_inside(facts, apex, hm * 0.999), 0)
            self.assertGreaterEqual(cm.count_inside(facts, apex, hm * 1.001 + 1e-9), 1)

    def test_none_when_no_fact_qualifies(self):
        self.assertIsNone(cm.h_max([], (0.0, 0.0)))
        self.assertIsNone(cm.h_max([(0.2, 1.0, 0.1), (1.2, 0.0, 0.0), (0.1, 1.3, 0.0)], (0.0, 0.0)))

    def test_result_10_8_on_the_blm_record(self):
        path = Path(__file__).resolve().parents[1] / "examples" / "blm-density.json"
        series = json.loads(path.read_text())["series"]
        means, by_time = [], {}
        for tk in series["times"]:
            for F in series["facts"]:
                for C in F["components"]:
                    m = C["m"].get(tk)
                    if m is not None:
                        means.append(m)
                        by_time.setdefault(tk, []).append(m)
        self.assertEqual(len(means), 83)
        in_disc = [m for m in means if math.hypot(m[0], m[2]) < 1]
        self.assertEqual(len(in_disc), 58)
        self.assertAlmostEqual(cm.h_max(in_disc, (0.0, 0.0)), 0.3217, places=4)
        self.assertAlmostEqual(cm.h_max(by_time["2025"], (0.0, 0.0)), 0.3217, places=4)
        self.assertIsNone(cm.h_max(by_time["2013"], (0.0, 0.0)))
        self.assertEqual(cm.count_inside(in_disc, (0.0, 0.0), 2.0), 9)
        self.assertEqual(cm.count_inside(in_disc, (0.0, 0.0), 8.0), 33)

    def test_ray_rule_on_the_blm_record(self):
        path = Path(__file__).resolve().parents[1] / "examples" / "blm-density.json"
        series = json.loads(path.read_text())["series"]
        apexes = [(0.0, 0.0)] * len(series["times"])
        got = {F["label"]: cm.ray_rule(F, series["times"], apexes) for F in series["facts"]}
        speech = [v for k, v in got.items() if "speech norm" in k][0]
        statutes = [v for k, v in got.items() if "use-of-force" in k][0]
        self.assertAlmostEqual(speech["height_range"], 0.68, places=9)
        self.assertEqual(round(statutes["arc"]), 34)
        multi = [v for v in got.values() if v["n"] > 1]
        self.assertEqual(len(multi), 5)
        self.assertEqual(sum(1 for v in multi if v["height_range"] <= 0.11 + 1e-9), 4)
        self.assertEqual(sorted(round(v["arc"]) for v in multi)[0], 34)
        self.assertEqual(sorted(round(v["arc"]) for v in multi)[-1], 119)

    def test_smallest_arc(self):
        self.assertIsNone(cm.smallest_arc_deg([]))
        self.assertEqual(cm.smallest_arc_deg([42.0]), 0.0)
        self.assertAlmostEqual(cm.smallest_arc_deg([170.0, -170.0]), 20.0, places=12)
        self.assertAlmostEqual(cm.smallest_arc_deg([0.0, 90.0, 180.0]), 180.0, places=12)
        self.assertAlmostEqual(cm.smallest_arc_deg([0.0, 90.0, 180.0, 270.0]), 270.0, places=12)


def _blm_means():
    path = Path(__file__).resolve().parents[1] / "examples" / "blm-density.json"
    series = json.loads(path.read_text())["series"]
    out = []
    for tk in series["times"]:
        for F in series["facts"]:
            for C in F["components"]:
                m = C["m"].get(tk)
                if m is not None:
                    out.append((tk, F["label"], m))
    return out


class Theorem11_2(unittest.TestCase):
    """The flat inside and the hyperbolic outside, joined C^1 at the surface."""

    def test_c1_at_the_surface(self):
        for D in (0.0, 0.5, 2.5, 7.0):
            h = 1e-6
            self.assertAlmostEqual(cm.slice_profile(D, D), D, places=12)
            left = (cm.slice_profile(D, D) - cm.slice_profile(D, D - h)) / h if D > 0 else 1.0
            right = (cm.slice_profile(D, D + h) - cm.slice_profile(D, D)) / h
            self.assertAlmostEqual(left, 1.0, places=5)
            self.assertAlmostEqual(right, 1.0, places=5)

    def test_curvature_zero_inside_minus_one_outside(self):
        D, h = 2.5, 1e-4
        for rho, want in ((1.0, 0.0), (2.0, 0.0), (3.0, -1.0), (5.0, -1.0)):
            f = cm.slice_profile
            f2 = (f(D, rho + h) - 2 * f(D, rho) + f(D, rho - h)) / (h * h)
            self.assertAlmostEqual(-f2 / f(D, rho), want, places=4)

    def test_band_area_against_numerical_integration(self):
        for D in (0.0, 1.0, 3.0):
            for delta in (0.5, 1.0, 3.0):
                n, h, acc = 20000, delta / 20000, 0.0
                for i in range(n):
                    acc += 2 * math.pi * cm.slice_profile(D, D + (i + 0.5) * h) * h
                self.assertAlmostEqual(cm.outside_band_area(D, delta) / acc, 1.0, places=8)

    def test_volume_of_the_flat_inside(self):
        for H in (1.0, 2.0, 8.0):
            n, h, acc = 4000, H / 4000, 0.0
            for i in range(n):
                acc += cm.cone_area((i + 0.5) * h) * h
            self.assertAlmostEqual(cm.cone_volume_flat(H) / acc, 1.0, places=6)
        self.assertAlmostEqual(cm.cone_volume_flat(1.0), math.pi / 3, places=12)
        self.assertAlmostEqual(cm.cone_area(2.0), math.pi * 4, places=12)


class Theorem11_3(unittest.TestCase):
    def test_room_outside_is_exponential_in_departure(self):
        for D in (0.0, 1.0, 4.0):
            r = cm.outside_band_area(D, 30.0) / (math.pi * (D + 1) * math.exp(30.0))
            self.assertAlmostEqual(r, 1.0, places=9)
            rate = math.log(cm.outside_band_area(D, 31.0)) - math.log(cm.outside_band_area(D, 30.0))
            self.assertAlmostEqual(rate, 1.0, places=9)

    def test_cone_count_has_rate_zero(self):
        rate = (math.log(cm.cone_area(400.0)) - math.log(cm.cone_area(200.0))) / 200.0
        self.assertLess(rate, 0.01)


class Chart6(unittest.TestCase):
    """SPEC Version 6 item 3: the chart that draws the inside to scale and squeezes only the outside."""

    def test_round_trip(self):
        rng = random.Random(61)
        for _ in range(300):
            d, H = rng.uniform(0.0, 2.0), rng.uniform(0.1, 40.0)
            rho = rng.uniform(0, cm.cone_depth(H, d) + 8)
            r = cm.chart_radius(rho, d, H)
            if r < 1 - 1e-6:   # nearer the wall the inverse is ill-conditioned in double precision
                self.assertAlmostEqual(cm.model_radius(r, d, H), rho, delta=1e-7 * max(1.0, rho))
            r = rng.uniform(0, 0.999)
            self.assertAlmostEqual(cm.chart_radius(cm.model_radius(r, d, H), d, H), r, places=10)

    def test_continuity_and_matched_slope_at_the_surface(self):
        for d in (0.2, 1.0, 1.8):
            for H in (0.5, 8.0, 40.0):
                D, h, s = cm.cone_depth(H, d), 1e-7, 0.9 / H
                self.assertAlmostEqual(cm.chart_radius(D, d, H), cm.cone_drawn_radius(d), places=12)
                self.assertAlmostEqual(cm.chart_radius(D + 1e-12, d, H), cm.cone_drawn_radius(d), places=10)
                left = (cm.chart_radius(D, d, H) - cm.chart_radius(D - h, d, H)) / h
                right = (cm.chart_radius(D + h, d, H) - cm.chart_radius(D, d, H)) / h
                self.assertAlmostEqual(left / s, 1.0, places=5)
                self.assertAlmostEqual(right / s, 1.0, places=5)

    def test_never_reaches_the_wall(self):
        for d in (0.0, 0.6, 1.8, 2.0):
            for H in (0.1, 8.0, 40.0):
                prev = -1.0
                for rho in (0, 1, 5, 20, 50, 100, 1e3):
                    r = cm.chart_radius(rho, d, H)
                    self.assertLessEqual(r, 1.0)
                    self.assertGreaterEqual(r, prev)
                    prev = r
                if H >= 2:   # at small H a few units of departure already round tanh to 1.0 in double precision
                    self.assertLess(cm.chart_radius(5.0, d, H), 1.0)
                self.assertEqual(cm.chart_radius(math.inf, d, H), 1.0)
                self.assertEqual(cm.model_radius(1.0, d, H), math.inf)

    def test_cone_at_drawn_radius_Rc(self):
        for d in (0.0, 0.25, 0.6, 1.0, 1.8, 2.0):
            for H in (0.1, 2.0, 8.0, 40.0):
                self.assertAlmostEqual(cm.chart_radius(cm.cone_depth(H, d), d, H), 0.45 * d, places=12)
        self.assertAlmostEqual(cm.cone_drawn_radius(2.0), 0.9, places=12)
        self.assertAlmostEqual(cm.cone_drawn_radius(1.8), 0.81, places=12)
        for d in (0.3, 1.2):    # inside is to scale: equal steps of radius are equal drawn steps
            a, b, c = (cm.chart_radius(x, d, 8.0) for x in (0.1, 0.2, 0.3))
            self.assertAlmostEqual(b - a, c - b, places=12)

    def test_polar_v6_round_trip_and_inside_iff_drawn_within_Rc(self):
        rng = random.Random(62)
        for _ in range(200):
            apex = _disc_point(rng, 0.8)
            H = rng.uniform(0.1, 40.0)
            y = rng.uniform(-1, 0.99)
            w = _disc_point(rng, 0.97)
            P = cm.polar_v6((w[0], y, w[1]), apex, H)
            back = cm.from_polar_v6(y, P["theta"], P["delta"], apex, H)
            self.assertAlmostEqual(back[0], w[0], places=7)
            self.assertAlmostEqual(back[1], w[1], places=7)
            u = cm.to_apex_chart(w, apex)
            r = math.hypot(*u)
            if abs(r - 0.45 * (1 - y)) > 1e-9:
                self.assertEqual(P["status"] == "inside", r < 0.45 * (1 - y))
                self.assertEqual(cm.verdict_v4((w[0], y, w[1]), apex, rng.uniform(0.1, 40))["status"],
                                 cm.verdict_v4((w[0], y, w[1]), apex, H)["status"])


class Theorem11_5(unittest.TestCase):
    def test_expressions_on_or_outside_and_on_iff_full_accord(self):
        rng = random.Random(115)
        n = 0
        while n < 100:
            apex = _disc_point(rng, 0.8)
            H = rng.uniform(0.5, 40.0)
            y = rng.uniform(-1, 0.99)
            w = cm.from_polar_v6(y, rng.uniform(-180, 180), -rng.uniform(0, 1) * cm.cone_depth(H, 1 - y), apex, H)
            c = rng.choice([1.0, rng.uniform(0.01, 0.999)])
            E = cm.expression((w[0], y, w[1]), c, apex, H)
            if E is None:
                continue
            self.assertGreaterEqual(E["rho_e"], E["D"])
            self.assertEqual(E["rho_e"] == E["D"], c == 1.0)
            # the drawn chart position is chart_radius(rho_e) on the fact's direction; the page position maps back
            back = cm.to_apex_chart((E["model"][0], E["model"][2]), apex)
            self.assertAlmostEqual(back[0], E["chart"][0], places=9)
            self.assertAlmostEqual(back[1], E["chart"][1], places=9)
            self.assertAlmostEqual(math.hypot(*E["chart"]), cm.chart_radius(E["rho_e"], 1 - y, H), places=12)
            if math.hypot(*E["chart"]) < 0.999999:
                self.assertAlmostEqual(cm.polar_v6(E["model"], apex, H)["rho"], E["rho_e"], delta=1e-6 * max(1, E["rho_e"]))
            n += 1

    def test_expression_ignores_the_fact_radius(self):
        apex, H, y, th = (0.2, -0.1), 8.0, 0.2, 40.0
        D = cm.cone_depth(H, 1 - y)
        es = []
        for frac in (1e-3 / D, 0.3, 0.9, 1.0):
            w = cm.from_polar_v6(y, th, -D * (1 - frac), apex, H)
            es.append(cm.expression((w[0], y, w[1]), 0.5, apex, H))
        for E in es[1:]:
            self.assertAlmostEqual(E["rho_e"], es[0]["rho_e"], places=12)
            self.assertAlmostEqual(E["theta"], es[0]["theta"], places=6)
        self.assertAlmostEqual(es[0]["delta_e"], math.log(2), places=12)

    def test_excluded_facts_have_no_expression(self):
        self.assertIsNone(cm.expression((0.95, -1.0, 0.0), 0.5, (0.0, 0.0), 0.1))
        self.assertIsNone(cm.expression((0.5, 1.0, 0.0), 0.5, (0.0, 0.0), 8.0))
        self.assertIsNone(cm.expression((1.1, 0.0, 0.0), 0.5, (0.0, 0.0), 8.0))
        self.assertIsNotNone(cm.expression((0.0, 1.0, 0.0), 0.5, (0.0, 0.0), 8.0))
        self.assertIsNotNone(cm.expression((0.9, -1.0, 0.0), 0.5, (0.0, 0.0), 0.1))   # on the drawn floor rim

    def test_room_identity(self):
        for D in (0.0, 0.5, 1.0, 3.0, 7.2):
            for c in (0.9, 0.5, 0.1, 0.01, 1.0):
                self.assertAlmostEqual(cm.room_at_compatibility(D, c), cm.outside_band_area(D, -math.log(c)), places=8)

    def test_acceptance_fact(self):
        V = cm.verdict_v4((0.1, 0.2, 0.1), (0.0, 0.0), 8.0)
        self.assertEqual(V["status"], "inside")
        E = cm.expression((0.1, 0.2, 0.1), 0.5, (0.0, 0.0), 8.0)
        self.assertAlmostEqual(E["delta_e"], 0.6931, places=4)
        self.assertAlmostEqual(E["theta"], 45.0, places=9)
        self.assertGreater(math.hypot(*E["chart"]), cm.cone_drawn_radius(0.8))


class Theorem11_7(unittest.TestCase):
    def test_verdict_codes(self):
        a = (0.0, 0.0)
        self.assertEqual(cm.verdict_v4((0.0, 1.0, 0.0), a, 8.0)["status"], "on")
        self.assertEqual(cm.verdict_v4((0.3, 1.0, 0.0), a, 8.0)["status"], "ceiling")
        self.assertEqual(cm.verdict_v4((1.0, 0.0, 0.2), a, 8.0)["status"], "beyond")
        self.assertEqual(cm.verdict_v4((0.0, 1.2, 0.0), a, 8.0)["status"], "above")
        self.assertEqual(cm.verdict_v4((0.9, 0.9, 0.0), a, 2.0)["status"], "outside")
        self.assertEqual(cm.verdict_v4((0.1, 0.0, 0.0), a, 2.0)["status"], "inside")
        w = cm.from_polar_v6(0.3, 20.0, 0.0, (0.1, 0.2), 3.0)
        self.assertEqual(cm.verdict_v4((w[0], 0.3, w[1]), (0.1, 0.2), 3.0)["status"], "on")

    def test_bound_on_random_sets(self):
        """Version 6: H >= H_min iff the cone fill is at most 1, and no H changes a verdict."""
        rng = random.Random(117)
        for _ in range(60):
            apex = _disc_point(rng, 0.8)
            facts = []
            for _ in range(rng.randint(1, 12)):
                w = _disc_point(rng, 0.97)
                facts.append((w[0], rng.uniform(-1, 0.98), w[1]))
            fill = cm.cone_fill(facts, apex)
            for H in (0.5, 8.0, 40.0):
                hm, k = cm.h_min(facts, apex, H)
                self.assertEqual(k, 0)
                n_out = cm.count_status_v4(facts, apex, H, "outside")
                self.assertEqual(hm <= H + 1e-9, fill <= 1 + 1e-12)
                self.assertEqual(n_out == 0, fill <= 1 + 1e-12)
            inside_only = [f for f in facts if cm.verdict_v4(f, apex, 8.0)["status"] == "inside"]
            if inside_only:
                hm, _ = cm.h_min(inside_only, apex, 8.0)
                self.assertAlmostEqual(hm, 8.0 * cm.cone_fill(inside_only, apex), places=9)

    def test_never_inside_counted_apart(self):
        hm, k = cm.h_min([(0.3, 1.0, 0.0), (1.2, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 1.3, 0.0)], (0.0, 0.0), 8.0)
        self.assertIsNone(hm)
        self.assertEqual(k, 3)

    def test_result_on_the_blm_record_under_the_version_6_chart(self):
        means = _blm_means()
        pts = [m for _, _, m in means]
        self.assertEqual(len(pts), 83)
        st = [cm.verdict_v4(p, (0.0, 0.0), 8.0)["status"] for p in pts]
        self.assertEqual(st.count("beyond"), 25)
        self.assertEqual(st.count("ceiling"), 6)
        others = [p for p in pts if not cm.never_inside(p, (0.0, 0.0))]
        self.assertEqual(len(others), 52)
        for H, want in ((2, 33.40), (8, 133.60), (12, 200.40), (20, 334.00)):
            hm, k = cm.h_min(pts, (0.0, 0.0), H)
            self.assertEqual(k, 31)
            self.assertAlmostEqual(hm, want, places=2)
            n = sum(1 for p in others if cm.verdict_v4(p, (0.0, 0.0), H)["status"] in cm.V4_ALLOWED)
            self.assertEqual(n, 11)
            self.assertEqual(round(n / 52, 3), 0.212)
        self.assertAlmostEqual(cm.cone_fill(pts, (0.0, 0.0)), 10.2439, places=4)
        arg = max((r for r in means if not cm.never_inside(r[2], (0.0, 0.0))), key=lambda r: cm.cone_fill([r[2]], (0.0, 0.0)))
        self.assertEqual((arg[0], "plural subject" in arg[1]), ("2016", True))
        at2025 = [m for t, _, m in means if t == "2025"]
        hm, k = cm.h_min(at2025, (0.0, 0.0), 8.0)
        self.assertAlmostEqual(hm, 105.59, places=2)
        self.assertEqual(k, 5)
        self.assertEqual(cm.count_status_v4(at2025, (0.0, 0.0), 8.0, "outside"), 4)


class Levels9(unittest.TestCase):
    """SPEC Version 9 item 7: level shapes measured from A."""

    def test_cap_rim(self):
        for D0 in (0.5, 2.4, 7.2):
            d, r = cm.cap_rim(D0)
            self.assertAlmostEqual(d, D0 / math.sqrt(2), places=12)
            self.assertAlmostEqual(r, D0 / math.sqrt(2), places=12)
            self.assertAlmostEqual(d, r, places=12)                         # on the 45-degree cone
            self.assertAlmostEqual(math.hypot(d, r), D0, places=12)

    def test_cap_points_at_distance_D0_inside_the_cone(self):
        for D0 in (0.5, 2.4, 7.2):
            pts = cm.cap_points(D0, 40)
            for D, rho in pts:
                self.assertAlmostEqual(math.hypot(D, rho), D0, places=12)
                self.assertLessEqual(rho, D + 1e-12)
            self.assertEqual(pts[0], (D0, 0.0))
            self.assertAlmostEqual(pts[-1][0], cm.cap_rim(D0)[0], places=12)
            depths = [D for D, _ in pts]
            self.assertTrue(all(b < a for a, b in zip(depths, depths[1:])))   # rises from the axis to the rim

    def test_hyperboloid_points(self):
        for D0, H in ((0.5, 8.0), (2.4, 8.0), (7.2, 8.0), (3.0, 40.0)):
            pts = cm.hyperboloid_points(D0, H, 50)
            for D, rho in pts:
                self.assertAlmostEqual(D * D - rho * rho, D0 * D0, delta=1e-9 * max(1, D * D))
                self.assertLess(rho, D)                                     # never meets the cone
                self.assertLessEqual(D, H + 1e-12)
            self.assertAlmostEqual(pts[-1][0], H, places=9)                  # clipped at the floor

    def test_flat_option_unchanged(self):
        apex = (0.1, -0.2)
        for f in ((0.1, 0.2, 0.1), (0.9, -0.5, 0.0), (1.2, 0.0, 0.0), (0.0, 1.3, 0.0)):
            self.assertEqual(cm.level_value(f, "flat", apex, 8.0), f[1])
            self.assertAlmostEqual(cm.level_offset(f, "flat", apex, 8.0, 0.6), f[1] - 0.4, places=12)

    def test_column_values(self):
        a, H = (0.0, 0.0), 8.0
        f = (0.1, 0.2, 0.1)                   # inside: d = 0.8, D = 3.2, rho = model_radius(0.1414, 0.8, 8)
        P = cm.verdict_v4(f, a, H)
        self.assertEqual(P["status"], "inside")
        D, rho = P["D"], P["rho"]
        self.assertAlmostEqual(rho, math.hypot(0.1, 0.1) / (0.9 / H), places=9)
        self.assertAlmostEqual(cm.level_offset(f, "sphere", a, H, 0.6), math.hypot(D, rho) - 2.4, places=12)
        self.assertAlmostEqual(cm.level_offset(f, "light", a, H, 0.6), math.sqrt(D * D - rho * rho) - 2.4, places=12)
        # a fact on the axis: all three agree that it is at its own depth
        g = (0.0, 0.4, 0.0)
        self.assertAlmostEqual(cm.level_offset(g, "sphere", a, H, 0.6), 0.0, places=12)
        self.assertAlmostEqual(cm.level_offset(g, "light", a, H, 0.6), 0.0, places=12)
        self.assertAlmostEqual(cm.level_offset(g, "flat", a, H, 0.6), 0.0, places=12)
        # a fact on the sphere of radius D0 = 2.4 inside the cone
        D0 = 2.4
        Dp, rp = cm.cap_points(D0, 4)[2]
        y = 1 - 2 * Dp / H
        w = cm.from_polar_v6(y, 30.0, rp - Dp, a, H)
        self.assertAlmostEqual(cm.level_offset((w[0], y, w[1]), "sphere", a, H, 0.6), 0.0, places=9)
        # outside the cone, beyond, above: no value under the curved options
        for h in ((0.9, 0.9, 0.0), (1.2, 0.0, 0.0), (0.0, 1.3, 0.0)):
            self.assertIsNone(cm.level_offset(h, "sphere", a, H, 0.6))
            self.assertIsNone(cm.level_offset(h, "light", a, H, 0.6))
        with self.assertRaises(ValueError):
            cm.level_value(f, "tilted", a, H)


class Reading10(unittest.TestCase):
    """SPEC Version 10 item 6: depth like time against depth like plain distance; agrees with test_asymptote."""

    def test_time_gap_positive_decreasing_and_small_at_the_end(self):
        for D0 in (0.3, 2.4, 7.2, 20.0):
            prev = None
            for k in range(0, 101):
                W = cm.walk("light", D0, k / 100)
                self.assertGreater(W["gap"], 0.0)
                self.assertAlmostEqual(W["gap"], D0 * math.exp(-W["eta"]), places=12)         # test_asymptote's tau e^{-eta}
                self.assertAlmostEqual(W["D"] - W["rho"], W["gap"], delta=1e-12 * max(1.0, W["D"]))
                self.assertAlmostEqual(W["gap"] * (W["D"] + W["rho"]), D0 * D0, delta=1e-9 * D0 * D0)   # Theorem 12.2(b)
                if prev is not None:
                    self.assertLess(W["gap"], prev)
                prev = W["gap"]
            self.assertLess(cm.walk("light", D0, 1.0)["gap"] / D0, 1e-3)      # e^-8 = 3.4e-4 of the level's depth
            self.assertEqual(cm.walk("light", D0, 0.5)["measure"], D0)
        self.assertLess(cm.walk("light", 2.4, 1.0)["gap"], 1e-3)

    def test_distance_gap_reaches_zero_at_the_rim(self):
        for D0 in (0.3, 2.4, 7.2):
            W = cm.walk("sphere", D0, 1.0)
            self.assertEqual(W["gap"], 0.0)
            self.assertAlmostEqual(W["D"], cm.cap_rim(D0)[0], places=12)
            self.assertAlmostEqual(math.hypot(W["D"], W["rho"]), D0, places=12)
            prev = None
            for k in range(0, 101):
                g = cm.walk("sphere", D0, k / 100)["gap"]
                self.assertGreaterEqual(g, 0.0)
                if prev is not None:
                    self.assertLess(g, prev)
                prev = g
            self.assertEqual(cm.walk("flat", D0, 1.0)["gap"], 0.0)

    def test_compactified_bowls_run_to_the_cone_end(self):
        end = (1.0, 0.5)
        for D0 in (0.1, 1.0, 2.4, 10.0):
            last = None
            for eta in (1, 2, 4, 8, 12, 16):
                u, v = D0 * math.exp(-eta), D0 * math.exp(eta)
                d, r = cm.compactify_null(u, v)
                dist = math.hypot(d - end[0], r - end[1])
                if last is not None:
                    self.assertLess(dist, last)
                last = dist
                if eta <= 6:
                    D, rho = D0 * math.cosh(eta), D0 * math.sinh(eta)
                    d2, r2 = cm.compactify(D, rho)
                    self.assertAlmostEqual(d2, d, places=6)
                    self.assertAlmostEqual(r2, r, places=6)
            self.assertLess(last, 1e-5)

    def test_compactified_cone_is_a_straight_line(self):
        pts = [cm.compactify(D, D) for D in (0.0, 0.1, 0.5, 1.0, 3.0, 10.0, 1e3, 1e6)]
        for d, r in pts:
            self.assertAlmostEqual(r, d / 2, places=12)
        self.assertAlmostEqual(pts[-1][0], 1.0, places=5)
        self.assertEqual(cm.compactify(0.0, 0.0), (0.0, 0.0))
        # the axis runs straight down: r' = 0, d' -> 2
        for D in (0.5, 5.0, 1e6):
            d, r = cm.compactify(D, 0.0)
            self.assertAlmostEqual(r, 0.0, places=12)
        self.assertAlmostEqual(cm.compactify(1e9, 0.0)[0], 2.0, places=6)

    def test_family(self):
        fam = cm.level_family("light", 2.4)
        self.assertEqual(len(fam), 6)
        self.assertAlmostEqual(fam[0], 0.4, places=12)
        self.assertEqual(fam[-1], 2.4)
        with self.assertRaises(ValueError):
            cm.level_family("tilted", 1.0)
        # the bowls nest without touching the cone; each cap meets it on its own circle
        for D0 in cm.level_family("light", 7.2):
            for D, rho in cm.hyperboloid_points(D0, 8.0, 20):
                self.assertLess(rho, D)
        rims = [cm.cap_rim(D0) for D0 in cm.level_family("sphere", 7.2)]
        self.assertEqual(len(set(round(r[0], 9) for r in rims)), 6)


if __name__ == "__main__":
    unittest.main()
