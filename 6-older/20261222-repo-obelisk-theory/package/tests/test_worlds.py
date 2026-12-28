# SPDX-License-Identifier: MIT
"""Tests for the MEG instrument and the synthetic worlds.

Skipped when the optional extra ``worlds`` (numpy, scipy) is not installed.
"""
import math
import unittest

try:
    import numpy as np
    import scipy  # noqa: F401
    HAVE_WORLDS = True
except ImportError:  # pragma: no cover
    HAVE_WORLDS = False

from obelisk.normalize import ADMISSIBLE, signed_tanh, signed_unit_fraction
from obelisk.window import assess


class NormalizationFamilyTests(unittest.TestCase):
    def test_both_maps_are_admissible(self):
        for name, fn in ADMISSIBLE.items():
            self.assertEqual(fn(0.0, 0.5), 0.0, name)
            values = [fn(x, 0.5) for x in (-3.0, -1.0, -0.1, 0.0, 0.1, 1.0, 3.0)]
            self.assertEqual(values, sorted(values), name)
            self.assertTrue(all(-1.0 < v < 1.0 for v in values), name)

    def test_window_accepts_second_map(self):
        payload = {
            "synthetic": True,
            "invocation": {"id": "x", "axiom": {"fixed": True, "name": "toy"}, "moment_start": 0, "moment_end": 2},
            "window": {"start": 0, "end": 1, "within_invocation": True, "l1_constant": True},
            "l1": 1,
            "l2": 0.5,
            "endpoints": {"start": {"gap": 0.4}, "end": {"gap": 0.1}},
            "normalization": {"name": "signed_tanh", "scale": 0.3, "scope": "test", "assumptions": "test"},
        }
        result = assess(payload)
        self.assertEqual(result["status"], "reading")
        self.assertAlmostEqual(result["l3"], signed_tanh(0.3, 0.3))
        self.assertEqual(result["normalization"]["name"], "signed_tanh")
        self.assertNotEqual(result["l3"], signed_unit_fraction(0.3, 0.3))


@unittest.skipUnless(HAVE_WORLDS, "needs the 'worlds' extra")
class MegTests(unittest.TestCase):
    def mouse(self):
        from obelisk.meg import FiniteMDP

        # Paper Example 1: cheese left (state 0) or right (state 1); move left (0) or right (1).
        successor = np.array([[2, 3], [3, 2], [2, 2], [3, 3]])
        utility = np.array([0.0, 0.0, 1.0, -1.0])
        return FiniteMDP(successor, utility)

    def test_reproduces_the_paper_example(self):
        from obelisk.meg import window_log_score

        mdp = self.mouse()
        best = max(
            (0.8 * window_log_score(mdp, b, [0], [0]) + 0.2 * window_log_score(mdp, b, [0], [1]), b)
            for b in np.linspace(0.0, 3.0, 3001)
        )
        self.assertAlmostEqual(best[1], math.log(2.0), places=2)
        self.assertAlmostEqual(best[0] + math.log(2.0), 0.19, places=2)

    def test_optimal_and_anti_optimal_decisions(self):
        from obelisk.meg import meg_window

        mdp = self.mouse()
        toward = meg_window(mdp, [0], [0])
        away = meg_window(mdp, [0], [1])
        self.assertAlmostEqual(toward.l2, 1.0, places=3)
        self.assertGreater(toward.beta, 0.0)
        self.assertAlmostEqual(away.normalised, 1.0, places=3)
        self.assertLess(away.beta, 0.0)
        self.assertEqual(away.l2, 0.0)

    def test_grid_matches_direct_search(self):
        from obelisk.meg import MegGrid, meg_window
        from obelisk.worlds import sorting

        states, index = sorting.enumerate_states(5)
        world = sorting.ArrayWorld(5, ("bubble",) * 5, (None,) * 5)
        mdp = sorting.build_mdp(world, states, index)
        rng = np.random.default_rng(1)
        traj = sorting.simulate(world, (4, 3, 2, 1, 0), rng, step_cap=6)
        st = [index[s] for s in traj.states[:-1]]
        direct = meg_window(mdp, st, traj.actions)
        grid = MegGrid(mdp, horizon=len(traj.actions)).read(st, traj.actions)
        self.assertAlmostEqual(direct.l2, grid.l2, delta=0.02)


@unittest.skipUnless(HAVE_WORLDS, "needs the 'worlds' extra")
class PlantedWorldTests(unittest.TestCase):
    def test_planted_signs_are_recovered_by_both_rules(self):
        from obelisk.worlds import planted, reading

        world = planted.generate(seed=5, n_contents=4, n_windows=8)
        volumes = [reading.record_volumes(world.places(r)) for r in range(world.n_records)]
        for w in range(world.n_windows):
            sign = world.planted_sign(w)
            if sign is None:
                continue
            for rule in ("hull", "shadow"):
                delta = volumes[w][rule].gap - volumes[w + 1][rule].gap
                observed = 0 if abs(delta) < 1e-9 else (1 if delta > 0 else -1)
                self.assertEqual(observed, sign, (w, rule, world.move_types[w], delta))

    def test_state_law_statuses_follow_planted_flags(self):
        from obelisk.worlds import planted, reading

        world = planted.generate(
            seed=2, n_windows=5, missing_l2_windows=(1,), inoperative_windows=(2,), contradictory_windows=(3,)
        )
        volumes = [reading.record_volumes(world.places(r)) for r in range(world.n_records)]
        scale = volumes[0]["shadow"].gap
        statuses = []
        for w in range(world.n_windows):
            out = reading.read_window(volumes[w], volumes[w + 1], world.l1[w], world.l2[w], scale, "t", world.axiom_name, w, "test")
            statuses.append(out["hull"]["signed_unit_fraction"]["status"])
        self.assertEqual(statuses, ["reading", "unsigned", "inoperative", "contradictory", "reading"])


@unittest.skipUnless(HAVE_WORLDS, "needs the 'worlds' extra")
class SortingWorldTests(unittest.TestCase):
    def test_sorted_array_wants_nothing(self):
        from obelisk.worlds import sorting

        world = sorting.ArrayWorld(5, ("bubble",) * 5, (None,) * 5)
        probs = world.policy((0, 1, 2, 3, 4))
        self.assertEqual(probs[world.none_action], 1.0)
        self.assertTrue(world.is_sorted((0, 1, 2, 3, 4)))
        self.assertEqual(sorting.places(world, (0, 1, 2, 3, 4))[0].axis_distance, 1.0 - 1.0 / 6.0)

    def test_intact_bubble_sorts(self):
        from obelisk.worlds import sorting

        world = sorting.ArrayWorld(6, ("bubble",) * 6, (None,) * 6)
        traj = sorting.simulate(world, (5, 4, 3, 2, 1, 0), np.random.default_rng(0), step_cap=500)
        self.assertIsNotNone(traj.sorted_at)
        self.assertTrue(world.is_sorted(traj.states[-1]))

    def test_immovable_cell_blocks_swaps_but_cells_still_try(self):
        from obelisk.worlds import sorting

        world = sorting.ArrayWorld(4, ("bubble",) * 4, (None, None, "immovable", None))
        state = (0, 2, 1, 3)
        self.assertEqual(world.step(state, 1), state)  # swap touching value 2 fails
        self.assertGreater(world.policy(state)[1], 0.0)  # cell 1 still wants that swap

    def test_wrong_axiom_reads_zero_activation(self):
        from obelisk.meg import MegGrid
        from obelisk.worlds import sorting

        n = 5
        states, index = sorting.enumerate_states(n)
        world = sorting.ArrayWorld(n, ("bubble",) * n, (None,) * n)
        traj = sorting.simulate(world, (4, 3, 2, 1, 0), np.random.default_rng(3), step_cap=8)
        st = [index[s] for s in traj.states[:-1]]
        right = MegGrid(sorting.build_mdp(world, states, index), 8).read(st, traj.actions)
        wrong_world = sorting.ArrayWorld(n, ("bubble",) * n, (None,) * n, descending=True)
        wrong = MegGrid(sorting.build_mdp(wrong_world, states, index), 8).read(st, traj.actions)
        self.assertGreater(right.l2, 0.0)
        self.assertEqual(wrong.l2, 0.0)

    def test_elements_are_labelled_cells_under_a_declared_mapping(self):
        from obelisk.worlds import sorting

        world = sorting.ArrayWorld(5, ("bubble",) * 5, (None,) * 5)
        before, after = (1, 0, 2, 3, 4), (0, 1, 2, 3, 4)
        by_value = [sorting.configuration(world, st) for st in (before, after)]
        self.assertEqual(by_value[0].labels, ["v0", "v1", "v2", "v3", "v4"])
        self.assertEqual(world.element_wants(before, 1), world.cell_wants(before, 1))
        old = [p.x for p in sorting.places(world, before)]
        new = [by_value[0][f"v{v}"].place().x for v in before]
        for a, b in zip(old, new):
            self.assertAlmostEqual(a, b, places=12)
        from obelisk.cells import route_book

        book = route_book(*by_value)
        self.assertEqual(book.turned, [])  # VALUE_MAPPING: a cell never turns
        self.assertEqual(sorted(book.summary()["drew_in"]), ["v0", "v1"])
        by_position = [sorting.configuration(world, st, mapping=sorting.POSITION_MAPPING) for st in (before, after)]
        self.assertEqual(route_book(*by_position).turned, ["v0", "v1"])  # POSITION_MAPPING: moved elements turn


@unittest.skipUnless(HAVE_WORLDS, "needs the 'worlds' extra")
class CellReadingTests(unittest.TestCase):
    def test_read_cells_window_reports_rules_interior_and_routes(self):
        from obelisk.worlds import planted, reading

        world = planted.generate_cells(seed=0, n_cells=2, n_windows=6, moves=("ray_out", "turn", "tilt_up"))
        scale = reading.record_volumes(world.places(0))["shadow"].gap
        out = reading.read_cells_window(world.configurations[0], world.configurations[1], world.l1[0], world.l2[0],
                                        scale, "t", world.axiom_name, 0, "test")
        self.assertEqual(set(out["rules"]), {"hull", "shadow", "sector"})
        self.assertNotIn("state_law", out["rules"]["hull"])
        self.assertIn("D16", out["rules"]["hull"]["status"])
        for rule in ("shadow", "sector"):
            self.assertEqual(out["rules"][rule]["state_law"]["signed_unit_fraction"]["status"], "reading")
            self.assertGreater(out["rules"][rule]["end_gap"], out["rules"][rule]["start_gap"])
        self.assertAlmostEqual(out["interior_share"]["change"], 0.0, places=9)  # ray_out: interior flat
        self.assertEqual(sorted(out["routes"]["along_a_ray"]), ["c1", "c2"])
        self.assertIsNone(out["presence_gate"]["value"])
        self.assertIn("D16", reading.read_window(reading.record_volumes(world.places(0)),
                                                 reading.record_volumes(world.places(1)), 1, 0.5, scale, "t",
                                                 world.axiom_name, 0, "test")["hull"]["signed_unit_fraction"]["rule_status"])
        turn = reading.read_cells_window(world.configurations[1], world.configurations[2], 1, 0.5, scale, "t",
                                         world.axiom_name, 1, "test")
        self.assertEqual(sorted(turn["routes"]["turned"]), ["c1", "c2"])

    def test_read_cells_window_lists_cells_the_presence_gate_removed(self):
        from obelisk.cells import Cell, Configuration
        from obelisk.worlds import reading

        cells = [Cell.from_polar("a", math.radians(60.0), 0.0, 0.8, activation=0.7),
                 Cell.from_polar("b", math.radians(55.0), 2.0, 0.6, activation=0.7)]
        before = Configuration(cells)
        after = Configuration([cells[0], cells[1].moved(activation=0.0)])
        scale = reading.record_volumes(before.places())["shadow"].gap
        out = reading.read_cells_window(before, after, 1, 0.5, scale, "t", "A", 0, "test", presence_gate=0.04)
        self.assertEqual(out["gated_out"]["start"], [])
        self.assertEqual(out["gated_out"]["end"], ["b"])

    def test_routes_stay_ungated_while_geometry_is_gated(self):
        from obelisk.cells import Cell, Configuration
        from obelisk.worlds import reading

        before = Configuration([Cell("a", 0.5, 0.0, 0.4, activation=0.9), Cell("b", 0.5, 3.0, 0.4, activation=0.9)])
        after = Configuration([Cell("a", 0.5, 0.0, 0.4, activation=0.9), Cell("b", 0.5, 3.0, 0.4, activation=0.0)])
        out = reading.read_cells_window(before, after, 1, 0.5, 0.1, "t", "toy", 0, "test", presence_gate=0.04)
        self.assertEqual(out["routes"]["ceased"], [])  # D13 undecided: the route book is not gated
        self.assertEqual(out["gated_out"]["end"], ["b"])
        self.assertLess(out["rules"]["sector"]["end_gap"], out["rules"]["sector"]["start_gap"])


if __name__ == "__main__":
    unittest.main()


@unittest.skipUnless(HAVE_WORLDS, "needs the 'worlds' extra")
class PlantedAgentTests(unittest.TestCase):
    def test_planted_policy_is_a_distribution_and_noise_flattens_it(self):
        from obelisk.worlds import sorting
        from obelisk.worlds.planted_agents import PlantedAgent, simulate_agent

        states, index = sorting.enumerate_states(4)
        mdp = sorting.build_mdp(sorting.ArrayWorld(4, ("bubble",) * 4, (None,) * 4), states, index)
        sharp = PlantedAgent(128.0, 0.0, mdp.utility).policy(mdp, index[(3, 2, 1, 0)])
        flat = PlantedAgent(0.0, 0.0, mdp.utility).policy(mdp, index[(3, 2, 1, 0)])
        noisy = PlantedAgent(128.0, 0.5, mdp.utility).policy(mdp, index[(3, 2, 1, 0)])
        for p in (sharp, flat, noisy):
            self.assertAlmostEqual(float(p.sum()), 1.0)
        self.assertAlmostEqual(float(flat.max()), 0.25)
        self.assertGreater(float(sharp.max()), float(noisy.max()))
        st, ac = simulate_agent(mdp, PlantedAgent(128.0, 0.0, mdp.utility), index[(3, 2, 1, 0)], 12, np.random.default_rng(0))
        self.assertEqual(len(st), 13)
        self.assertTrue(sorting.ArrayWorld(4, ("bubble",) * 4, (None,) * 4).is_sorted(states[st[-1]]))
