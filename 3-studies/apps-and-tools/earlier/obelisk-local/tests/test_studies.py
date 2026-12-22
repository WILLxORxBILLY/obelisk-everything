import hashlib
import json
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from obelisk_local import native, study
from obelisk_local.boundary import Invalid, encode
from obelisk_local.registry import dispatch

ROOT = Path(__file__).resolve().parents[1]


def invoke(job, **values):
    args = {"job": job}
    if values:
        args["values"] = values
    p = subprocess.run(
        [ROOT / "obelisk", "run", "study_run" if values else "native_replay"],
        input=encode(args),
        capture_output=True,
        cwd="/",
        check=True,
        timeout=145,
    )
    return json.loads(p.stdout)


class StudyTests(unittest.TestCase):
    def test_catalogue(self):
        self.assertEqual(set(study.catalogue()), set(native.JOBS))
        for job, entry in study.catalogue().items():
            with self.subTest(job=job):
                info = dispatch("study_schema", {"job": job})
                self.assertEqual(info["source"], native.JOBS[job][0])
                self.assertEqual(info["inputs"], entry["inputs"])
                study.validate(job, info["example"]["values"])
                sites = {
                    s["name"]
                    for file in entry["files"].values()
                    for s in file["sites"]
                    if not s.get("readout")
                }
                self.assertEqual(sites, set(info["inputs"]))

    def test_integrity(self):
        with tempfile.TemporaryDirectory() as tmp, patch.object(study, "ROOT", Path(tmp)):
            (Path(tmp) / "_studies.json").write_text("{}")
            study.catalogue.cache_clear()
            with self.assertRaisesRegex(Invalid, "integrity"):
                study.catalogue()
        self.assertEqual(len(study.catalogue()), 184)

    def test_reject_invalid_controls_before_broker(self):
        for job, values in [
            ("../test", {"sizes": [1]}),
            ("arena_align_cut", {}),
            ("arena_align_cut", {"sizes": [True]}),
            ("arena_align_cut", {"sizes": ["1+1"]}),
            ("arena_align_cut", {"sizes": ["1/0"]}),
            ("arena_align_cut", {"sizes": ["1\n2"]}),
            ("arena_align_cut", {"sizes": [["1" * 100] * 100] * 8}),
            ("arena_align_cut", {"python": "print(1)"}),
            ("arena_align_cut", {"source": 2}),
            (
                "arena_align_cut",
                {"call_evaluate_generator": {"edits": [{"indices": ["__class__"], "value": 2}]}},
            ),
            ("arena_align_cut", {"call_evaluate_generator": {"edits": [], "at": -1}}),
            ("arena_align_cut", {"reading": {"edits": [{"indices": [0], "value": 1}] * 2}}),
            ("l_gct_086_search_lsfind", {"trials": 1000000}),
            ("l_gct_086_search_lsfind", {"seed": "1"}),
            ("l_gct_086_search_lsfind", {"destination": "a.npy"}),
            ("sandwich_gapped_boundaries", {"gt_support": [[0, 1, 2, 32]]}),
            ("sandwich_gapped_boundaries", {"gt_bits": [-1]}),
            ("sandwich_gapped_boundaries", {"gt_support": [], "gt_bits": []}),
            ("bm010", {"branch": {"edits": [{"indices": ["../file"], "value": 1}]}}),
        ]:
            with self.subTest(job=job), patch.object(study, "replay") as broker:
                with self.assertRaises(Invalid):
                    dispatch("study_run", {"job": job, "values": values})
                broker.assert_not_called()
        with self.assertRaises(Invalid):
            dispatch(
                "problem_flow",
                {"steps": [{"tool": "study_run", "input": {"job": "arena", "values": {"sizes": [5]}}}]},
            )

    def test_original_and_changed_data(self):
        for job, values in [("arena_align_cut", {"sizes": [4, 8]}), ("games_chsh", {"seed": 20261210})]:
            with self.subTest(job=job):
                baseline = invoke(job)
                result = invoke(job, **values)
                self.assertEqual(baseline["status"], "completed")
                self.assertEqual(result["status"], "completed")
                self.assertTrue(result["output_tail"])
                self.assertEqual(baseline["output_tail"], result["output_tail"])
                self.assertEqual(result["base_sha256"], baseline["executed_sha256"])
                self.assertEqual(result["input_sha256"], hashlib.sha256(encode(values)).hexdigest())
        result = invoke("arena_align_cut", sizes=[5], strengths=["1/3"], times=[0.1, 0.3, 0.7])
        self.assertEqual(result["applied"], ["sizes", "strengths", "times"])
        self.assertEqual(result["output_tail"].count("n=5 g=1/3"), 2)
        self.assertIn("3 pairs", result["output_tail"])

    def test_invocation(self):
        cases = [[0.35, 0.18, 4, 4, 4]]
        x = invoke("seam_modcomm2", cases=cases, call_J={"edits": [{"indices": ["TL"], "value": 0.31}]})
        y = invoke("seam_modcomm2", cases=[[0.31, 0.18, 4, 4, 4]], call_J={"edits": []})
        self.assertEqual(x["measurements"]["call_J_inputs"]["TL"], 0.31)
        self.assertEqual(x["measurements"]["call_J"], y["measurements"]["call_J"])
        self.assertAlmostEqual(float(x["measurements"]["call_J"][0]), 0.072958229, places=8)
        z = invoke("seam_modcomm2", cases=cases, call_J={"edits": [], "at": 100})
        self.assertEqual(z["status"], "input_not_applied")
        self.assertEqual(z["unapplied"], ["call_J"])

    def test_cochain_failure_preserves_measurement(self):
        x = invoke("sandwich_gapped_boundaries", gt_support=[])
        self.assertEqual(x["applied"], ["gt_support"])
        self.assertEqual(x["status"], "failed")
        self.assertIn("AssertionError", x["output_tail"])
        self.assertIn("GF(2)", x["output_tail"])
        self.assertEqual(x["measurements"]["result_711"], "0")

    def test_actual_level_space_matrix_inputs(self):
        for suffix in (
            "blocks_diag",
            "blocks_r",
            "diag_ratio",
            "diag_track",
            "ls6_campaign",
            "lsfind",
            "rerun_rot",
        ):
            with self.subTest(solver=suffix):
                indices = [0, 0, 0] if suffix.startswith(("blocks_", "diag_")) else [0, 0]
                field = "initial"
                if suffix == "rerun_rot":
                    indices = [1, 0, 0]
                    field = "solution"
                edit = {"indices": indices, "value": [0.17, -0.23]}
                result = invoke("l_gct_086_search_" + suffix, **{field: {"edits": [edit]}})
                self.assertEqual(result["applied"], [field])
                self.assertEqual(result["status"], "completed")
                self.assertTrue(result["output_tail"])

    def test_supplied_basis_independent_of_random_hit(self):
        args = json.loads((ROOT / "examples/study_basis.json").read_text())["input"]
        result = invoke(args["job"], **args["values"])
        self.assertEqual(result["applied"], ["basis"])
        self.assertEqual(result["status"], "completed")
        self.assertEqual(result["measurements"]["basis_analysis"]["rowc"], 2)
