# SPDX-License-Identifier: MIT
"""Readings, observables, the excess-disagreement estimator, verdicts and checks of the
rival-dynamics loop (obelisk.worlds.rival_scoring; tracker #99, protocol tracker #98,
archive/records/runs/20261029-rival-dynamics/PROTOCOL.md v3). Pure Python.

These tests check the scorer against constructed cases with known answers; they say nothing
about the drawings or about real systems.
"""
import itertools
import math
import random
import unittest

from obelisk.regions import drawing_gap
from obelisk.worlds import rival_scoring as SC
from obelisk.worlds import rivals as RV


def pair_records(seps, r=1.0, h=0.5):
    """Pair worlds with given bearing separations at each record (cell 1 at azimuth 0)."""
    return [[(r, 0.0, h), (r * math.cos(a), r * math.sin(a), h)] for a in seps]


class F3BandTests(unittest.TestCase):
    def test_chatter_within_the_band_is_counted_not_failed(self):
        m = 0.005
        band = 2 * m / 1.0
        seps = [0.05, 0.02, 0.004, 0.009, 0.003, 0.008]   # rises end below b = 0.01
        res = SC.f3_check(pair_records(seps), "ours", m)
        self.assertEqual(res["fail"], [])
        self.assertEqual([c["window"] for c in res["counted"]], [2, 4])
        self.assertTrue(all(c["alpha_end"] <= band for c in res["counted"]))

    def test_a_genuine_rise_that_ends_outside_the_band_fails(self):
        seps = [0.05, 0.051, 0.06, 0.07, 0.08, 0.09]       # slow push-apart from outside the band
        res = SC.f3_check(pair_records(seps), "ours", 0.005)
        self.assertEqual([f["window"] for f in res["fail"]], [0, 1, 2, 3, 4])

    def test_reversed_mirror(self):
        res = SC.f3_check(pair_records([0.3, 0.2, 0.25, 0.3, 0.35, 0.4]), "reversed", 0.02)
        self.assertEqual([f["window"] for f in res["fail"]], [0])
        res = SC.f3_check(pair_records([0.03, 0.02, 0.025, 0.03, 0.035, 0.04]), "reversed", 0.02)
        self.assertEqual(res["fail"], [])
        self.assertEqual([c["window"] for c in res["counted"]], [0])

    def test_band_uses_the_smaller_axis_distance_over_both_records(self):
        rec = [[(1.0, 0.0, 0.5), (0.5, 0.0, 0.5)], [(2.0, 0.0, 0.5), (2.0, 0.1, 0.5)]]
        self.assertAlmostEqual(SC.chatter_band(rec, 0, 0.01), 0.04)

    def test_bounded_confidence_pair(self):
        recs = RV.records_places(RV.hk_world(RV.rival_start("F1", 2, RV.interacting_keys("F1", 2, 0.3, 1)[0]), 0.3))
        self.assertEqual(SC.f3_check(recs, "hk0.3")["fail"], [])
        apart = [[(1.0, 0.0, 0.5), (1.0, 0.0, 0.5 + 0.01 * k)] for k in range(6)]
        self.assertEqual(len(SC.f3_check(apart, "hk0.3")["fail"]), 5)

    def test_f1_chatter_exception(self):
        recs = pair_records([0.05, 0.02, 0.004, 0.009, 0.003, 0.008])
        f3 = SC.f3_check(recs, "ours", 0.005)
        gaps = [1.0, 0.9, 0.8, 0.8 + 0.01, 0.7, 0.7 + 0.016]
        f1 = SC.f1_check(recs, gaps, f3, 0.005)
        self.assertEqual(f1["fail"], [{"window": 4, "delta": 0.7 - (0.7 + 0.016), "band": 0.01}])
        self.assertEqual(len(f1["chatter_windows_used"]), 2)
        f1 = SC.f1_check(recs, [1.0, 0.9, 0.8, 0.8 + 0.01, 0.7, 0.6], {"windows_with_chatter": []}, 0.005)
        self.assertEqual([f["window"] for f in f1["fail"]], [2])

    def test_f2_f4(self):
        self.assertEqual(SC.f2_check([1.0, 1.1, 1.2])["fail"], [])
        self.assertEqual(len(SC.f2_check([1.0, 0.9, 1.2])["fail"]), 1)
        self.assertEqual(SC.f4_check([[(1.0, 0.0, 0.5)]])["fail"], [])
        self.assertEqual(len(SC.f4_check([[(0.2, 0.0, 0.5)]])["fail"]), 1)
        self.assertEqual(len(SC.f4_check([[(1.0, 0.0, 0.5)]], raw=[[(1.0, 0.0, 0.5, -1e-6)]])["fail"]), 1)

    def test_f6_state_law_outcome(self):
        gaps = {"tent": [1.0, 0.9, 0.9, 1.1, 1.0, 0.95], "sector": [0.4, 0.3, 0.35, 0.35, 0.2, 0.1]}
        self.assertEqual(SC.f6_check(gaps)["fail"], [])


class EstimatorTests(unittest.TestCase):
    def test_excess_is_the_squared_difference_on_a_binary_case(self):
        # all combinations of (X^a, X^b, Y^a, Y^b) with P(X = 1) = 3/4 and P(Y = 1) = 1/4, enumerated
        xs, ys = [1, 1, 1, 0], [1, 0, 0, 0]
        units = [(i, (i,), {"X": [xa, xb], "Y": [ya, yb]})
                 for i, (xa, xb, ya, yb) in enumerate(itertools.product(xs, xs, ys, ys))]
        b, f, e, per = SC.excess(units, ("X", "Y"), 0.01)
        self.assertAlmostEqual(e, (0.75 - 0.25) ** 2, places=14)
        self.assertAlmostEqual(f, 0.5 * (2 * 0.75 * 0.25 + 2 * 0.25 * 0.75), places=14)
        self.assertEqual(len(per), 256)

    def test_three_valued_excess(self):
        vals = [1, 0, -1, -1]
        wals = [1, 1, 0, -1]
        units = [(i, (i,), {"X": [a, b], "Y": [c, d]})
                 for i, (a, b, c, d) in enumerate(itertools.product(vals, vals, wals, wals))]
        px = {1: 0.25, 0: 0.25, -1: 0.5}
        py = {1: 0.5, 0: 0.25, -1: 0.25}
        self.assertAlmostEqual(SC.excess(units, ("X", "Y"), 0.1)[2],
                               0.5 * sum((px[k] - py[k]) ** 2 for k in px), places=14)

    def test_sigma_zero(self):
        units = [(0, (0,), {"X": [1], "Y": [1]}), (1, (1,), {"X": [1], "Y": [-1]})]
        self.assertEqual(SC.excess(units, ("X", "Y"), 0.0)[:3], (0.5, 0.0, 0.5))

    def test_n1_shared_keys_give_exactly_zero_and_the_same_index_fault_is_caught(self):
        rng = random.Random(1)
        units = []
        for i in range(60):
            v = [rng.choice((-1, 1)) for _ in range(2)]
            units.append((i, (i,), {"X": list(v), "Y": list(v), "Z": list(v)}))
        for pair in (("X", "Y"), ("X", "Z"), ("Y", "Z")):
            b, f, e, per = SC.excess(units, pair, 0.1)
            self.assertEqual(e, 0.0)
            self.assertTrue(all(p[3] == 0.0 for p in per))

        def faulty(units, pair):      # pairs X^a with Y^a: B from same-index draws
            x, y = pair
            per = []
            for c, _u, v in units:
                bb = 0.5 * (int(v[x][0] != v[y][0]) + int(v[x][1] != v[y][1]))
                ff = 0.5 * (int(v[x][0] != v[x][1]) + int(v[y][0] != v[y][1]))
                per.append((c, bb, ff, bb - ff))
            return per
        per = faulty(units, ("X", "Y"))
        e = sum(p[3] for p in per) / len(per)
        f = sum(p[2] for p in per) / len(per)
        self.assertAlmostEqual(e, -f)
        self.assertLess(e, 0.0)
        iv = SC.bootstrap_interval([p[3] for p in per], [p[0] for p in per], "k")
        self.assertLess(iv[1], 0.0)
        cells = [{"family": "reading", "obs": "R1", "stratum": "null/n2", "pair": "X-Y", "sigma": 0.1, "interval": iv,
                  "upper_below_0": True, "verdict": SC.AGREE, "n_clusters": 60}]
        self.assertTrue(SC.scorer_fault(cells))

    def test_bootstrap_interval_is_deterministic_and_uses_the_percentile_indices(self):
        vals = [float(i % 7) for i in range(50)]
        cl = [i // 5 for i in range(50)]
        a = SC.bootstrap_interval(vals, cl, "rival98-boot|R1|null/n2|tent-sector|0.1")
        self.assertEqual(a, SC.bootstrap_interval(vals, cl, "rival98-boot|R1|null/n2|tent-sector|0.1"))
        sums = {}
        for v, c in zip(vals, cl):
            sums.setdefault(c, [0.0, 0])
            sums[c][0] += v
            sums[c][1] += 1
        order = list(sums)
        rng = random.Random("rival98-boot|R1|null/n2|tent-sector|0.1")
        means = []
        for _ in range(2000):
            idx = [rng.randrange(len(order)) for _ in order]
            means.append(sum(sums[order[i]][0] for i in idx) / sum(sums[order[i]][1] for i in idx))
        means.sort()
        self.assertEqual(a, (means[49], means[1950]))
        self.assertIsNone(SC.bootstrap_interval([], [], "k"))

    def test_boot_key(self):
        self.assertEqual(SC.boot_key("R3b", "ours-records/tent/n2", "tent-sweep", 0.01),
                         "rival98-boot|R3b|ours-records/tent/n2|tent-sweep|0.01")

    def test_n_guide_and_offset(self):
        self.assertEqual(SC.n_guide(0.1, [0.0, 0.2, 0.1, 0.1]), math.ceil(3.24 ** 2 * (0.02 / 3) / 0.01))
        self.assertIsNone(SC.n_guide(0.0, [0.0]))
        units = [(k, (k,), {"A": [0.5 + 0.01 * j for j in range(4)], "B": [0.48] * 4}) for k in range(3)]
        mu, per, nl = SC.offset(units, ("A", "B"))
        self.assertAlmostEqual(mu, 0.035)
        self.assertEqual(len(per), 12)
        self.assertGreater(nl, 0)
        units = [(0, (0,), {"A": [(math.pi - 0.01, 1.0)], "B": [(-math.pi + 0.01, 1.0)]})]
        self.assertAlmostEqual(SC.offset(units, ("A", "B"), "M5")[0], -0.02)

    def test_indicator_power(self):
        self.assertAlmostEqual(SC.indicator_power(0.01, "M3", 0.0), 2 * (1 - SC._phi(2.0)), places=12)
        self.assertGreater(SC.indicator_power(0.01, "M3", 0.05), 0.99)
        self.assertEqual(SC.indicator_power(0.0, "M3", 1e-3), 1.0)


class VerdictTests(unittest.TestCase):
    def test_rules(self):
        self.assertEqual(SC.verdict(0.3, (0.2, 0.4), 0.1, 0.5, 24), SC.DIFFER)
        self.assertEqual(SC.verdict(0.3, (0.2, 0.4), 0.1, 0.5, 8), SC.SMALL)              # T12: < 10 clusters
        self.assertEqual(SC.verdict(0.0, (-0.01, 0.01), 0.1, 0.5, 24), SC.AGREE)
        self.assertEqual(SC.verdict(0.0, (-0.01, 0.01), 0.4, 0.5, 24), SC.UNINFORMATIVE)  # F >= 0.8 c
        self.assertEqual(SC.verdict(0.0, (-0.01, 0.01), 0.4, None, 24), SC.AGREE)         # no chance level
        self.assertEqual(SC.verdict(0.0, (-0.01, 0.01), 0.1, 0.5, 9), SC.INCONCLUSIVE)
        self.assertEqual(SC.verdict(0.04, (0.01, 0.07), 0.1, 0.5, 24), SC.SMALL)
        self.assertEqual(SC.verdict(0.06, (0.015, 0.1), 0.1, 0.5, 24), SC.SMALL)          # lower end below delta_A
        self.assertEqual(SC.verdict(0.03, (-0.01, 0.07), 0.1, 0.5, 24), SC.INCONCLUSIVE)
        self.assertEqual(SC.verdict(0.3, (0.2, 0.4), 0.1, 0.5, 24, incomplete=True), SC.INCOMPLETE)
        self.assertEqual(SC.verdict(float("nan"), None, 0.0, 0.5, 0), SC.INCONCLUSIVE)

    def test_adversarial_tables_t1_to_t12(self):
        res = SC.run_adversarial_tables()
        self.assertEqual(sorted(res), sorted(f"T{i}" for i in range(1, 13)))
        self.assertEqual({k: v for k, v in res.items() if v}, {})

    def test_k3_scorer_power(self):
        rng = random.Random(3)
        for sg in (0.0, 0.01):
            units = []
            for j in range(12):
                h = rng.uniform(0.2, 0.85)
                rec = [[(1.0, 0.0, h), (0.0, 1.0, h)] for _ in range(6)]
                rec_y = [list(r) for r in rec]
                rec_y[-1] = [(x, y, z + 0.05) for x, y, z in rec_y[-1]]
                nd = 1 if sg == 0.0 else 20
                vx = [SC.motion_values(RV.blur(rec, sg, f"K3|{j}|{d}"), sg)["M3"] for d in range(nd)]
                vy = [SC.motion_values(RV.blur(rec_y, sg, f"K3|{j}|{d}"), sg)["M3"] for d in range(nd)]
                units.append((j, (j,), {"X": vx, "Y": vy}))
            cell = SC.score_cell("M3", "K3", ("X", "Y"), sg, units, indicator=SC.indicator_for("M3", sg))
            if sg == 0.0:
                self.assertEqual(cell["E"], 1.0)
            else:
                self.assertEqual(cell["verdict"], SC.DIFFER)

    def test_imputation_that_changes_the_verdict_makes_the_cell_incomplete(self):
        units = [(k, (k,), {"tent": [0], "sector": [0]}) for k in range(12)]
        c = SC.score_cell("R1", "s", ("tent", "sector"), 0.0, units, chance=0.5)
        self.assertEqual(c["verdict"], SC.AGREE)
        c = SC.score_cell("R1", "s", ("tent", "sector"), 0.0, units, chance=0.5, dropped=["d1", "d2"], dropped_units=5)
        self.assertEqual(c["verdict"], SC.INCOMPLETE)
        self.assertIn("depends on dropped starts", c["incomplete_reasons"])
        c = SC.score_cell("R1", "s", ("tent", "sector"), 0.0, units, chance=0.5, coverage_ok=False)
        self.assertEqual(c["verdict"], SC.INCOMPLETE)

    def test_headline_without_verdict_bearing_cells_is_not_a_convention(self):
        cells = [dict(family="motion", obs="M3", stratum="ours/n2", pair="tent-sector", sigma=0.1, verdict=SC.AGREE,
                      n_clusters=24, interval=(-0.01, 0.01), verdict_bearing=False)]
        agg = SC.aggregate(cells)
        self.assertEqual(agg["headlines"]["motion|0.1"]["headline"], SC.HEADLINE_NONE)

    def _agreeing_strata(self):
        """A 60-world stratum, every cell AGREE, through score_cell (the driver review's B1 case)."""
        units = [(f"w{w}", (w, u), {d: [0, 0] for d in RV.DRAWINGS}) for w in range(60) for u in range(5)]
        cells = []
        for x, y in SC.PAIRS:
            c = SC.score_cell("R1", "null/n2", (x, y), 0.1, units, chance=0.5, planned_clusters=60)
            c["family"] = "reading"
            cells.append(c)
        self.assertTrue(all(c["verdict"] == SC.AGREE for c in cells))
        return cells

    def test_a_ten_start_stratum_that_loses_one_start_is_not_settled(self):
        cells = self._agreeing_strata()
        units = [(f"k{k}", (k,), {d: [0, 0] for d in RV.DRAWINGS}) for k in range(9)]
        for x, y in SC.PAIRS:
            c = SC.score_cell("R1", "reversed-records/tent/n2", (x, y), 0.1, units, chance=0.5,
                              dropped=["k9"], dropped_units=5, planned_clusters=10)
            c["family"] = "reading"
            self.assertEqual(c["verdict"], SC.INCOMPLETE)
            self.assertFalse(c["capped"])
            cells.append(c)
        agg = SC.aggregate(cells)
        self.assertEqual(agg["headlines"]["reading|0.1"]["headline"], SC.HEADLINE_NOT_SETTLED)

    def test_a_stratum_with_nothing_finished_is_not_settled(self):
        cells = self._agreeing_strata()
        for x, y in SC.PAIRS:
            c = SC.score_cell("R1", "hk0.3/n6", (x, y), 0.1, [], chance=0.5, dropped=[f"w{i}" for i in range(10)],
                              dropped_units=5, coverage_ok=False, planned_clusters=10)
            c["family"] = "reading"
            self.assertEqual(c["verdict"], SC.INCOMPLETE)
            cells.append(c)
        agg = SC.aggregate(cells)
        self.assertEqual(agg["headlines"]["reading|0.1"]["headline"], SC.HEADLINE_NOT_SETTLED)

    def test_capped_by_design_stays_aside(self):
        cells = self._agreeing_strata()
        units = [(f"p{j}", (j,), {d: [0, 1] for d in RV.DRAWINGS}) for j in range(5)]
        c = SC.score_cell("R3b", "null/n6", ("tent", "sweep"), 0.1, units, chance=0.5, planned_clusters=5)
        c["family"] = "reading"
        self.assertTrue(c["capped"])
        agg = SC.aggregate(cells + [c])
        self.assertEqual(agg["headlines"]["reading|0.1"]["headline"], SC.HEADLINE_CONVENTION)

    def test_headline_with_every_cell_capped_is_not_a_convention(self):
        # found by the dry run (every dry stratum has fewer than 10 clusters)
        cells = [dict(family="reading", obs="R1", stratum="null/n2", pair="tent-sector", sigma=0.1,
                      verdict=SC.INCONCLUSIVE, n_clusters=4, interval=(-0.1, 0.2))]
        agg = SC.aggregate(cells)
        self.assertEqual(agg["headlines"]["reading|0.1"]["headline"], SC.HEADLINE_NONE)
        self.assertEqual(len(agg["headlines"]["reading|0.1"]["capped_beside"]), 1)


class ObservableTests(unittest.TestCase):
    def test_reading_exclusions_and_pairs(self):
        gaps = {"tent": [1.0, 0.9, 0.9, 1.0, 0.95, 0.9], "sector": [1.0, 0.95, 0.95, 0.9, 0.95, 0.94]}
        still = [False, True, False, False, False]
        obs = SC.observables_reading(gaps, still, [False, False, False, False, True])
        self.assertEqual(sorted(obs["R1"]), [(0,), (2,), (3,)])
        self.assertEqual(sorted(obs["R2"]), [(0, 2), (0, 3), (2, 3)])
        self.assertEqual(sorted(obs["R4"]), [(2, 3)])
        self.assertEqual(obs["R1"][(2,)], {"tent": -1, "sector": 1})
        self.assertEqual(obs["R4"][(2, 3)], {"tent": True, "sector": True})
        self.assertAlmostEqual(obs["R3b"]["tent"], 0.1)
        obs = SC.observables_reading(gaps, still, None)
        self.assertEqual(sorted(obs["R1"]), [(0,), (2,), (3,), (4,)])

    def test_r3_pairs_disjoint_worlds_in_order(self):
        looks = lambda a: [{"tent": [1.0, 1.0 - a, 0.5], "sweep": [1.0, 1.0 - a, 0.5]}]
        worlds = [("w0", looks(0.1)), ("w1", looks(0.2)), ("w2", looks(0.3)), ("w3", None), ("w4", looks(0.0))]
        units = SC.r3_units(worlds, "R3a", ("tent", "sweep"))
        self.assertEqual(len(units), 1)
        self.assertEqual(units[0][0], "pair0:w0+w1")
        self.assertEqual(units[0][2], {"tent": [-1], "sweep": [-1]})

    def test_still_and_unresolved(self):
        recs = [[(1.0, 0.0, 0.5)], [(1.0, 0.0, 0.5)], [(1.1, 0.0, 0.5)]]
        self.assertEqual(SC.still_windows(recs), [True, False])
        self.assertEqual(SC.unresolved_windows({"tent": [1.0, 1.0, 1.0 - 1e-7]}, [True, False]), [False, True])

    def test_motion_values(self):
        rec = [[(1.0, 0.0, 0.5), (0.0, 1.0, 0.5)]] + [[(0.9, 0.0, 0.5), (0.0, 0.9, 0.5)]] * 4 + \
              [[(0.8, 0.0, 0.6), (0.0, 0.7, 0.999)]]
        mv = SC.motion_values(rec, 0.0)
        self.assertEqual(mv["M1"], "tie")
        self.assertEqual(mv["M2"], "c2")
        self.assertAlmostEqual(mv["M3"], 0.7995)
        self.assertAlmostEqual(mv["M4"], ((0.8 - 0.4) + (0.7 - 0.001)) / 2)
        self.assertAlmostEqual(mv["M5"][0], math.atan2(0.35, 0.4))
        self.assertAlmostEqual(mv["M5"][1], 0.75)
        self.assertEqual(mv["M7"], ["never", 5])
        self.assertEqual(SC.motion_values(rec, 0.1)["M7"], ["never", 5])

    def test_indicators(self):
        self.assertEqual(SC.indicator_for("M3", 0.01)(0.5, 0.5199), 0)
        self.assertEqual(SC.indicator_for("M3", 0.01)(0.5, 0.5201), 1)
        self.assertEqual(SC.indicator_for("M3", 0.0)(0.5, 0.5006), 1)
        self.assertEqual(SC.indicator_for("M4", 0.01)(0.0, 0.028), 0)
        self.assertEqual(SC.indicator_for("M4", 0.01)(0.0, 0.0284), 1)
        self.assertEqual(SC.indicator_for("M5", 0.01)((0.0, 2.0), (0.0099, 2.0)), 0)
        self.assertEqual(SC.indicator_for("M5", 0.01)((0.0, 2.0), (0.0101, 2.0)), 1)
        self.assertEqual(SC.indicator_for("M1", 0.1)("c1", "c2"), 1)

    def test_record_gaps_quadrature_settings(self):
        recs = [[(0.9, 0.0, 0.4), (0.8, 0.3, 0.5)]]
        g0 = SC.record_gaps(recs, 0.0)
        g1 = SC.record_gaps(recs, 0.1)
        places = [RV.project_for_reading(*p) for p in recs[0]]
        self.assertEqual(g0["tent"][0], drawing_gap(places, "tent"))
        self.assertEqual(g1["tent"][0], drawing_gap(places, "tent", z_sub=2, z_order=6))
        self.assertEqual(g1["sweep"][0], drawing_gap(places, "sweep", z_sub=2, z_order=6))
        self.assertEqual(g1["sector"][0], drawing_gap(places, "sector"))


if __name__ == "__main__":
    unittest.main()
