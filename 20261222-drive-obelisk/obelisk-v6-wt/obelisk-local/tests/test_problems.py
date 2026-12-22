"""Cross-job coverage, data flow and the capability boundary."""

import json
import unittest
from pathlib import Path
from unittest.mock import patch

from jsonschema import Draft202012Validator

from obelisk_local.boundary import Invalid
from obelisk_local.native import JOBS
from obelisk_local.problems import routes
from obelisk_local.registry import Strict, dispatch

ROOT = Path(__file__).resolve().parents[1]


def sample(job, **changes):
    return dispatch("problem_run", {"job": job, "data": {**routes()[job][-1], **changes}})["result"]


class Routing(unittest.TestCase):
    def test_contracts(self):
        self.assertEqual(routes().keys(), JOBS.keys())
        listed = []
        page = dispatch("problem_schema", {})
        while True:
            listed.extend(i["job"] for i in page["items"])
            if page["next_cursor"] is None:
                break
            page = dispatch("problem_schema", {"cursor": page["next_cursor"]})
        self.assertEqual(listed, sorted(JOBS))
        for name in listed:
            with self.subTest(name=name):
                entry = dispatch("problem_schema", {"job": name})
                self.assertEqual(entry["source"], JOBS[name][0])
                spec = entry["schema"]
                Draft202012Validator.check_schema(spec)
                self.assertIs(spec["additionalProperties"], False)
                example = entry["example"]
                self.assertEqual(example["job"], name)
                self.assertTrue(example["data"])
                Strict(spec).validate(example["data"])
                with self.assertRaises(Invalid):
                    sample(name, path="/tmp/foo")
                with self.assertRaises(Invalid):
                    dispatch("problem_run", {"job": name, "data": {}})

    def test_closed_routing(self):
        with (
            patch("obelisk_local.broker.execute", side_effect=AssertionError),
            patch("subprocess.Popen", side_effect=AssertionError),
        ):
            for args in [
                {"job": "../games", "data": {"x": 0}},
                {"job": "__import__", "data": {"x": 0}},
                {"job": "memory_check", "data": {"$ref": "file:///tmp/example"}},
                {"job": "memory_bm010_branch_cover", "data": {"slabs": True, "left": 0.76, "right": 0.77}},
                {"job": "games", "data": {"games_ghz": {"source": "custom"}}},
                {"job": "games", "data": {"games_ghz": {"masks": ["00"], "targets": "0", "cwd": "/"}}},
                {
                    "job": "arena_certs_s2_taper_probe",
                    "data": {"left": [[1, 0, 0, "x+1"]], "right": [[1, 0, 0, 1]]},
                },
            ]:
                with self.subTest(args=args), self.assertRaises(Invalid):
                    dispatch("problem_run", args)
            with self.assertRaises(Invalid):
                dispatch("native_replay", {"job": "games", "data": {"x": 1}})
            self.assertEqual(sample("otherness_trials")["verdict"], "collision")

    def test_flow(self):
        flow = json.loads((ROOT / "examples/problem_flow.json").read_text())["input"]
        rows = dispatch("problem_flow", flow)["results"]
        self.assertEqual(rows[1]["output"]["collision"], [1, 2])
        self.assertEqual(rows[2]["output"]["minimum_states"], 4)
        flow["steps"][0]["input"]["data"]["gates"] = [[[1, 0], [0, 1]]]
        rows = dispatch("problem_flow", flow)["results"]
        self.assertFalse(rows[0]["output"]["result"]["matches"])
        self.assertEqual(rows[1]["output"]["verdict"], "recovers")
        self.assertEqual(rows[2]["output"]["minimum_states"], 2)

    def test_flow_boundary(self):
        for name in (
            "native_replay",
            "lean_check",
            "research_read",
            "problem_flow",
            "problem_schema",
            "system",
        ):
            with self.assertRaisesRegex(Invalid, "Unsupported"):
                dispatch("problem_flow", {"steps": [{"tool": name, "input": {}}]})
        first = {"tool": "recovery", "input": {"records": [0, 1], "targets": [1, 0]}}
        for ref in (
            {"$step": 1},
            {"$step": True},
            {"$step": 0, "path": ["__class__"]},
            {"$step": 0, "path": ["classes", -1]},
            {"$step": 0, "path": "classes"},
            {"$step": 0, "key": "input"},
        ):
            with self.assertRaisesRegex(Invalid, "Step 1"):
                dispatch(
                    "problem_flow",
                    {"steps": [first, {"tool": "recovery", "input": {"records": ref, "targets": [0]}}]},
                )
        with self.assertRaisesRegex(Invalid, "Expanded step"):
            dispatch(
                "problem_flow",
                {
                    "steps": [
                        {
                            "tool": "problem_run",
                            "input": dispatch("problem_schema", {"job": "memory_check"})["example"],
                        },
                        {
                            "tool": "recovery",
                            "input": {
                                "records": [{"$step": 0, "path": ["description"]}] * 1100,
                                "targets": [0],
                            },
                        },
                    ]
                },
            )
        with self.assertRaisesRegex(Invalid, "item limit"):
            dispatch(
                "problem_flow",
                {
                    "steps": [
                        first,
                        {"tool": "recovery", "input": {"records": [{"$step": 0}] * 1500, "targets": [0]}},
                    ]
                },
            )

    def test_intersections(self):
        key = "arena_certs_s2_taper_root4"
        self.assertTrue(sample(key)["positive_weights"])
        self.assertFalse(sample(key, interval=[0, 2])["positive_weights"])

        def solve(z):
            return dispatch(
                "problem_run",
                {
                    "job": key,
                    "data": {
                        "left": [[1, 0, 0, 1], [0, 1, 0, -1]],
                        "right": [[1, 0, 0, 1], [0, 0, 1, -1]],
                        "joint": [[1, 0, 0, 1]],
                        "fix_u": z,
                    },
                },
            )["result"]["isolating_intervals"][0]

        self.assertEqual(solve("2/3")["lo"], "2/3")
        self.assertTrue(solve("1/3")["joint_nonvanishing"])
        self.assertFalse(solve(0)["shared_nonzero"])

    def test_pencils_and_variable_fits(self):
        key = "arena_certs_allg_step1"
        self.assertEqual(sample(key, extra_minors=[[0, 1, 3]])["pencil"]["common_rational_roots"], ["1"])
        identity = [[int(i == j) for j in range(12)] for i in range(12)]
        result = dispatch(
            "problem_run",
            {"job": key, "data": {"matrix": identity, "perturbation": identity, "read": identity}},
        )["result"]
        self.assertTrue(result["pencil"]["full_rank_every_rational_strength"])
        key = "arena_fold_memory_setpoint_order_fitted"
        points = routes()[key][-1]["returns"][:6]
        fitted = sample(key, dt="1/4", left="0.05", clock_multiplier=4, returns=points)
        self.assertEqual(fitted["dt"], "0.25")
        self.assertLess(float(fitted["max_moment_error"]), 1e-38)
        self.assertEqual(len(fitted["rates"]), 5)
        old = sample("record_cutoffs_six_signs", threshold_1e5=73500)["checks"]
        self.assertTrue(old["moment_gap"])
        self.assertEqual(old["moment_intervals"], 1630)
        self.assertNotEqual(
            old["distance_bounds_1e4"],
            sample("record_cutoffs_six_signs", threshold_1e5=72900)["checks"]["distance_bounds_1e4"],
        )

    def test_custom_data(self):
        grid = {"view": "lattice_dependence", "slopes": ["1/2", "4/7"], "height": 400}
        got = dispatch("offline_data", grid)
        point = dispatch(
            "offline_data",
            {"view": "cone45_boundary_term", "alpha": "4/7", "lattice": "hexagonal", "height": 400},
        )
        self.assertEqual(
            got["predictions"][1]["hexagonal"]["fitted_kappa"], point["series"][0]["fitted_kappa"]
        )
        matched = dispatch(
            "offline_data", {"view": "titles", "titles": ["Secret Text"], "catalog": ["SECRET    text"]}
        )
        self.assertEqual(matched["matches"], [{"index": 0, "catalog_indices": [0]}])
        self.assertNotIn("Secret Text", str(matched))
        with self.assertRaises(Invalid):
            dispatch("offline_data", {**grid, "slopes": [16] * 50, "height": 20000})

    def test_graph(self):
        graph = [{"name": "X", "statement": [1]}, {"name": "Y", "body": [2]}, {"name": "Z"}]
        self.assertEqual(dispatch("lean_graph", {"nodes": graph})["layers"], [2, 1, 0])
        graph[1]["body"] = [0]
        self.assertEqual(dispatch("lean_graph", {"nodes": graph})["layers"], [None, None, 0])
        with self.assertRaises(Invalid):
            dispatch("lean_graph", {"view": "bridges", "nodes": graph})
        with self.assertRaises(Invalid):
            dispatch("lean_graph", {"nodes": [{"name": "Y", "body": [1]}]})

    def test_batch(self):
        a = {"tool": "recovery", "input": {"records": ["Secret Text"], "targets": [1]}}
        with (
            patch("obelisk_local.kernel._proofs", return_value=""),
            patch("obelisk_local.kernel._lean", return_value="'local_support_0'") as invoke,
        ):
            self.assertEqual(dispatch("lean_trials", {"cases": [a]})["count"], 1)
            self.assertNotIn("Secret Text", invoke.call_args.args[0])
            invoke.reset_mock()
            with self.assertRaises(Invalid):
                dispatch("lean_trials", {"cases": [a, {"tool": "native_replay", "input": {"job": "games"}}]})
            big = {"tool": "recovery", "input": {"records": list(range(50)), "targets": [0] * 50}}
            with self.assertRaises(Invalid):
                dispatch("lean_trials", {"cases": [big, big]})
            invoke.assert_not_called()
