import json
import unittest
from pathlib import Path

from obelisk_local.boundary import Invalid, check_tree, encode
from obelisk_local.registry import Strict, dispatch
from obelisk_local.science import TOOLS
from obelisk_local.science_fusion import fusion_tables


def run_case(tool, **params):
    name = "science_" + tool
    req = json.loads((Path(__file__).resolve().parents[1] / "examples" / (name + ".json")).read_text())
    assert req["tool"] == name
    data = req["input"] | params
    result = dispatch(name, data)
    check_tree(result)
    return json.loads(encode(result))


class ScienceTests(unittest.TestCase):
    def test_games(self):
        r = run_case("replicator")
        self.assertEqual(r["field"], ["0", "1/16", "-1/16"])
        self.assertEqual(r["unique_interior_rest"], ["1/3"] * 3)
        self.assertTrue(run_case("replicator", mix=["1/3"] * 3)["nash"])
        p = run_case("ports")
        self.assertEqual(p["pure_nash_count"], 4)
        self.assertEqual(p["minimizers"], 2)
        self.assertEqual(p["forced_ports"], [None, None, None, 3])

    def test_xor(self):
        x = run_case("xor")
        self.assertEqual(x["uniform_success"], "3/4")
        self.assertAlmostEqual(x["bell_correlation_sum"], 8**0.5)
        x = dispatch(
            "science_xor",
            {
                "paulis": ["XI", "IX", "XX", "IZ", "ZI", "ZZ", "XZ", "ZX", "YY"],
                "masks": ["111000000", "000111000", "000000111", "100100100", "010010010", "001001001"],
                "targets": "000001",
            },
        )
        self.assertEqual(x["uniform_success"], "5/6")
        self.assertTrue(x["all_contexts_exact"])

    def test_boundaries(self):
        b = run_case("boundary")
        self.assertEqual(b["first"]["residual"]["q"], [0, 0, 0, 2])
        self.assertEqual(b["annulus_count"], 4)
        self.assertEqual(b["ramond_trace"], 4)
        self.assertFalse(run_case("boundary", generators=[])["first"]["self_dual"])
        self.assertEqual(run_case("cocycle"), {"closed": True, "coboundary": False})
        c = run_case("cocycle", degree=2, ones=[[0, 0], [1, 0], [0, 1], [1, 1]])
        self.assertTrue(c["coboundary"])
        self.assertFalse(run_case("cocycle", degree=2, ones=[[1, 0]])["closed"])

    def test_fusion(self):
        self.assertEqual(run_case("fusion")["product"], ["2", "2", "0"])
        for ring, reference in fusion_tables().items():
            f = run_case("fusion", ring=ring, word=[1])
            self.assertTrue(f["nonnegative_integral"])
            for a, slab in enumerate(f["multiplicities"]):
                for b, row in enumerate(slab):
                    for c, value in enumerate(row):
                        self.assertEqual(int(value), reference(a, b, c))
        z = dispatch("science_fusion", {"characters": [[[1, 0], [1, 0]], [[1, 0], [-1, 0]]], "word": [1, 1]})
        self.assertEqual(z["product"], ["1", "0"])
        for n in range(2, 11, 2):
            self.assertEqual(run_case("pairing", endpoints=n)["gram_rank"], 2 ** (n // 2 - 1))

    def test_information(self):
        i = run_case("information")
        self.assertEqual(i["chi_squared_divergence"], "1/4")
        self.assertEqual(i["permanent_sum"], "1/32")
        self.assertAlmostEqual(i["mutual_information_bits"], 0.18872187554)
        self.assertTrue(run_case("information", counts=[[0, 0], [1, 2]])["independent"])
        self.assertEqual([v["entropy_bits"] for v in run_case("area")["cuts"]], [0, 1, 1, 0])
        p = run_case("pencil")
        self.assertEqual(p["memory_invariant"], "2")
        self.assertEqual(p["spectral_action"], "0")
        y = run_case("parity")
        self.assertLess(y["wyner_bits_estimate"], y["single_source_bits"])
        self.assertEqual(run_case("parity", bias=-1)["wyner_bits_estimate"], 2.0)
        self.assertEqual(run_case("parity", bias=0)["wyner_bits_estimate"], 0.0)

    def test_emergence(self):
        self.assertEqual(run_case("tomography")["missing_local"], ["YY"])
        for field, rank, missing in [("real", 10, 1), ("complex", 16, 0), ("quaternionic", 136, 100)]:
            t = run_case("tomography", field=field)
            self.assertEqual(t["composite_rank"], rank)
            self.assertEqual(len(t["missing_local"]), missing)
        probes = ["IX", "IZ", "XI", "XX", "XZ", "ZI", "ZX", "ZZ", "YY"]
        self.assertTrue(run_case("tomography", probes=probes)["complete_including_trace"])
        self.assertTrue(run_case("gram")["feasible"])
        self.assertFalse(run_case("gram", c=-1)["feasible"])

    def test_networks(self):
        net = run_case("gluing")
        self.assertEqual(net["correlation"], "1/6")
        self.assertEqual(net["parallel"], "8/13")
        self.assertEqual(net["series"], "1/12")
        h = run_case("transport")
        self.assertEqual(h["determinant"], ["1", "0"])
        self.assertTrue(h["quarter_turn"])
        self.assertFalse(h["projectively_flat"])
        self.assertTrue(
            run_case("transport", ports=[[[1, 0], [0, 0]], [[0, 0], [1, 0]], [[1, 0], [0, 1]]])[
                "quarter_turn"
            ]
        )

    def test_bad_inputs(self):
        for tool, bad in [
            ("replicator", {"mix": [1, 1, 1]}),
            ("ports", {"edges": [[1, 1]]}),
            ("xor", {"targets": "00"}),
            ("boundary", {"generators": [[0, 0, 0, 4]]}),
            ("cocycle", {"table": [[0, 1], [1, 1]]}),
            ("fusion", {"word": [5]}),
            ("pairing", {"endpoints": 32}),
            ("area", {"generators": ["XX", "XI"], "cuts": [[2]]}),
            ("area", {"generators": ["XI", "ZI"]}),
            ("information", {"counts": [[0]]}),
            ("pencil", {"a": [[0, 0], [0, "1/0"]]}),
            ("tomography", {"probes": ["YX"]}),
            ("parity", {"bias": 2}),
            ("gram", {"a": "1/1\n"}),
            ("gluing", {"weights": [1]}),
            ("transport", {"cells": [[0, 1], [1, 2], [2, 3]]}),
        ]:
            with self.subTest(tool=tool), self.assertRaises(Invalid):
                run_case(tool, **bad)
        for name, (_, schema, _) in TOOLS.items():
            with self.subTest(name=name):
                Strict.check_schema(schema)
                sample = json.loads(
                    (Path(__file__).resolve().parents[1] / "examples" / (name + ".json")).read_text()
                )
                with self.assertRaises(Invalid):
                    dispatch(name, sample["input"] | {"path": "test"})
