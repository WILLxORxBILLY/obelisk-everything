# SPDX-License-Identifier: MIT
"""Tests for the proof-structure checker, not the Obelisk model."""

import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import check_proofs
from unittest import mock

from check_proofs import check_project, placeholder_findings, qualified_declarations

ROOT = Path(__file__).resolve().parents[2]
# tracker #222, review-222 finding 4: a plant in a generated file (a root or reproduce.sh) also fails the byte comparison.
GENERATED = "is not what ROOTS.json generates"


def structural(errors):
    """The errors other than the byte comparison with the files generated from ROOTS.json."""
    return [e for e in errors if GENERATED not in e]


def snapshot(destination: Path) -> None:
    def ignore(directory, names):
        return [name for name in names if name == ".lake" or name == "__pycache__"]

    shutil.copytree(ROOT / "theory" / "proofs", destination / "theory" / "proofs", ignore=ignore)
    shutil.copyfile(ROOT / "theory" / "PROOFS.md", destination / "theory" / "PROOFS.md")


class ProofStructureTests(unittest.TestCase):
    def test_circle_segment_is_proved_and_reproduced(self):
        path = ROOT / "theory" / "proofs" / "claim-map.json"
        claim_map = json.loads(path.read_text(encoding="utf-8"))
        claim = next(c for c in claim_map["claims"] if c["id"] == "circle-segment")
        self.assertEqual(claim["status"], "proved")
        self.assertIn(
            {"file": "Obelisk/CircleSegment.lean", "name": "interior_share_single", "kind": "theorem"},
            claim["declarations"],
        )
        self.assertEqual(check_project(ROOT), [])

    def test_circle_segment_cannot_omit_its_final_theorem(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            claim = next(c for c in claim_map["claims"] if c["id"] == "circle-segment")
            claim["declarations"] = [d for d in claim["declarations"] if d["name"] != "interior_share_single"]
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            self.assertIn("circle-segment omits its final theorem", "\n".join(check_project(root)))

    def test_circle_segment_requires_its_axiom_report(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = root / "theory" / "proofs" / "lean" / "check" / "CircleSegmentAxioms.lean"
            report.write_text("-- Report intentionally removed by this negative test.\n", encoding="utf-8")
            self.assertIn("CircleSegment axiom report omits", "\n".join(check_project(root)))

    def test_lean_build_cache_is_ignored(self):
        result = subprocess.run(
            ["git", "check-ignore", "--no-index", "theory/proofs/lean/.lake/Probe.lean"],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_repository_proofs_pass(self):
        self.assertEqual(check_project(ROOT), [])

    def test_comment_placeholders_are_not_proofs(self):
        self.assertEqual(placeholder_findings("-- sorry\n/- admit -/\ntheorem t : True := True.intro\n"), [])

    def test_sorry_is_found_outside_comments(self):
        self.assertEqual(placeholder_findings("theorem t : True := sorry\n"), ["sorry"])

    def test_sorry_in_a_claimed_file_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            target = root / "theory" / "proofs" / "lean" / "Obelisk" / "Core.lean"
            target.write_text(target.read_text(encoding="utf-8") + "\ntheorem gap : True := sorry\n", encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Incomplete proof placeholder", errors)
            self.assertIn("Obelisk/Core.lean", errors)

    def test_missing_preserved_file_fails(self):
        # Since TC-030 (tracker #107) Core.lean's preserved bytes live in the dated copy.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            originals = root / "theory" / "proofs" / "lean" / check_proofs.ORIGINALS_DIR
            (originals / "Obelisk" / "Core.lean").unlink()
            (root / "theory" / "proofs" / "lean" / "Obelisk" / "Coverage.lean").unlink()
            errors = "\n".join(check_project(root))
            self.assertIn("Missing preserved source file: lean/Obelisk/Core.lean", errors)
            self.assertIn("Missing preserved source file: lean/Obelisk/Coverage.lean", errors)

    def test_dated_copy_bytes_are_pinned(self):
        # tracker #107: a changed byte in the dated copy of an original fails, for an updated file
        # and for Coverage.lean, whose live file is also still pinned.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            originals = root / "theory" / "proofs" / "lean" / check_proofs.ORIGINALS_DIR
            for name in ("Obelisk/Geometry.lean", "Obelisk/Coverage.lean"):
                target = originals / name
                target.write_text(target.read_text(encoding="utf-8") + "\n", encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Preserved bytes differ: lean/Obelisk/Geometry.lean", errors)
            self.assertIn("Dated copy bytes differ: lean/Obelisk/Coverage.lean", errors)

    def test_dated_copy_is_not_a_project_file_and_takes_no_extra_files(self):
        # tracker #107: the dated copy is outside the project's Lean files, and holds only the
        # originals and its README.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            self.assertEqual(check_project(root), [])
            originals = root / "theory" / "proofs" / "lean" / check_proofs.ORIGINALS_DIR
            (originals / "Obelisk" / "Extra.lean").write_text("theorem t : True := sorry\n", encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Unexpected file in the dated copy: Obelisk/Extra.lean", errors)
            self.assertNotIn("Unlisted Lean files", errors)

    def test_root_imports_every_module_of_its_group(self):
        # tracker #107 made Obelisk.lean import every module; since tracker #222 each module is listed by the root of its
        # group in ROOTS.json (Wedges: history), and a root that drops one fails.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            target = root / "theory" / "proofs" / "lean" / "ObeliskHistory.lean"
            target.write_text(target.read_text(encoding="utf-8").replace("import Obelisk.Wedges\n", ""), encoding="utf-8")
            errors = check_project(root)
            self.assertEqual(structural(errors), ["ObeliskHistory.lean does not import Obelisk.Wedges (group history in ROOTS.json)"])
            self.assertTrue(any(e.startswith("ObeliskHistory.lean " + GENERATED) for e in errors), errors)

    def test_broken_import_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            target = root / "theory" / "proofs" / "lean" / "Obelisk.lean"
            target.write_text(target.read_text(encoding="utf-8") + "import Obelisk.MissingModule\n", encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Broken import in Obelisk.lean: Obelisk.MissingModule", errors)

    def test_import_of_an_untracked_module_fails(self):
        # tracker #214, review finding 4: an untracked draft module is not read, but a tracked file importing it is a
        # broken import (every clone of the commit lacks the module). The reviewer's plant: a draft with a `sorry`.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            snapshot(root)
            lean_root = root / "theory" / "proofs" / "lean"
            tracked = {path.resolve() for path in lean_root.rglob("*.lean")}
            (lean_root / "Obelisk" / "DraftFoo.lean").write_text("theorem draftFoo : 1 = 2 := by sorry\n",
                                                                  encoding="utf-8")
            target = lean_root / "Obelisk.lean"
            target.write_text(target.read_text(encoding="utf-8") + "import Obelisk.DraftFoo\n", encoding="utf-8")
            with mock.patch.object(check_proofs, "tracked_lean", return_value=tracked), \
                    mock.patch.dict(check_proofs.TRACKED_LEAN, clear=True):
                errors = check_project(root)
            self.assertIn("Broken import in Obelisk.lean: Obelisk.DraftFoo imports an untracked module; `git add` it",
                          errors)
            self.assertFalse(any("DraftFoo" in e and "Unlisted" in e for e in errors), errors)
            # Tracked (git add), the same draft is read: its placeholder and missing listing fail as before.
            with mock.patch.object(check_proofs, "tracked_lean",
                                   return_value=tracked | {(lean_root / "Obelisk" / "DraftFoo.lean").resolve()}), \
                    mock.patch.dict(check_proofs.TRACKED_LEAN, clear=True):
                errors = "\n".join(check_project(root))
            self.assertNotIn("imports an untracked module", errors)
            self.assertIn("Incomplete proof placeholder in Obelisk/DraftFoo.lean", errors)

    def test_axiom_declaration_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            target = root / "theory" / "proofs" / "lean" / "Obelisk" / "Core.lean"
            target.write_text(target.read_text(encoding="utf-8") + "\naxiom invented : True\n", encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Axiom declaration in Obelisk/Core.lean", errors)

    def test_h1_cannot_be_marked_proved(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            for claim in claim_map["claims"]:
                if claim["id"] == "h1":
                    claim["status"] = "proved"
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("h1 is marked proved", errors)
            self.assertIn("h1 status is proved", errors)

    def test_unlisted_lean_file_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            extra = root / "theory" / "proofs" / "lean" / "Obelisk" / "Extra.lean"
            extra.write_text("import Obelisk.MissingModule\n", encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Unlisted Lean files: Obelisk/Extra.lean", errors)
            self.assertIn("Broken import in Obelisk/Extra.lean: Obelisk.MissingModule", errors)

    def test_added_file_without_ruling_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            claim_map["added_files"]["Obelisk/Consequences.lean"]["ruling"] = ""
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Added file has no ruling: Obelisk/Consequences.lean", errors)

    def test_added_file_cannot_hide_a_preserved_file(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            claim_map["added_files"]["Obelisk/Core.lean"] = {"ruling": "invented"}
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Added file is a preserved manifest file: Obelisk/Core.lean", errors)

    def test_unlisted_added_file_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            del claim_map["added_files"]["Obelisk/Consequences.lean"]
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("do not match the preserved manifest and the added files", errors)

    def test_claim_on_added_file_needs_assumptions(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            for claim in claim_map["claims"]:
                if claim["id"] == "e7a-gap-distance":
                    claim["assumptions"] = []
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Claim e7a-gap-distance on an added file lists no assumptions", errors)

    def test_added_module_must_be_built(self):
        # tracker #222: an added module is built through its root (Consequences: history), and its report is run.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            script = root / "theory" / "proofs" / "reproduce.sh"
            text = script.read_text(encoding="utf-8")
            self.assertEqual(text.count("\nreport check/ConsequencesAxioms.lean\n"), 1)
            script.write_text(text.replace("\nreport check/ConsequencesAxioms.lean\n", "\n"), encoding="utf-8")
            errors = check_project(root)
            self.assertEqual(
                structural(errors),
                ["reproduce.sh does not run the axiom report of Obelisk/Consequences.lean: check/ConsequencesAxioms.lean"],
            )
            self.assertTrue(any(e.startswith("reproduce.sh " + GENERATED) for e in errors), errors)

    def test_sorry_in_consequences_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            target = root / "theory" / "proofs" / "lean" / "Obelisk" / "Consequences.lean"
            target.write_text(target.read_text(encoding="utf-8") + "\ntheorem gap : True := sorry\n", encoding="utf-8")
            errors = "\n".join(check_project(root))
            self.assertIn("Incomplete proof placeholder in Obelisk/Consequences.lean", errors)


class AxiomReportCoverageTests(unittest.TestCase):
    """tracker #70: each module's axiom report covers its claim-map declarations and nothing foreign."""

    @staticmethod
    def report(root: Path, stem: str) -> Path:
        return root / "theory" / "proofs" / "lean" / "check" / f"{stem}Axioms.lean"

    def test_head_reports_pass(self):
        self.assertEqual([e for e in check_project(ROOT) if "xiom report" in e or "axiom-report" in e], [])

    def test_qualified_names_follow_namespaces(self):
        text = (
            "namespace A.B\n"
            "noncomputable section\n"
            "theorem one : True := trivial\n"
            "namespace C\n"
            "def two : Nat := 2\n"
            "end C\n"
            "-- theorem commented : True := trivial\n"
            "theorem _root_.three : True := trivial\n"
            "end\n"
            "end A.B\n"
            "lemma four : True := trivial\n"
        )
        self.assertEqual(
            qualified_declarations(text),
            {
                "A.B.one": ("one", "theorem"),
                "A.B.C.two": ("two", "def"),
                "three": ("_root_.three", "theorem"),
                "four": ("four", "lemma"),
            },
        )

    def test_deleted_print_line_fails_with_its_name(self):
        cases = {
            "Heredity": "Obelisk/Heredity.lean",
            "CellAdmissibility": "Obelisk/CellAdmissibility.lean",
            "Wedges": "Obelisk/Wedges.lean",
            "NeverRaisesInstances": "Obelisk/NeverRaisesInstances.lean",
            "WeekFacts": "Obelisk/WeekFacts.lean",
        }
        claim_map = json.loads((ROOT / "theory" / "proofs" / "claim-map.json").read_text(encoding="utf-8"))
        for stem, module in cases.items():
            with self.subTest(module=module), tempfile.TemporaryDirectory() as directory:
                root = Path(directory)
                snapshot(root)
                name = next(
                    item["name"]
                    for claim in claim_map["claims"]
                    for item in claim.get("declarations", [])
                    if item["file"] == module
                )
                report = self.report(root, stem)
                lines = report.read_text(encoding="utf-8").splitlines(keepends=True)
                kept = [line for line in lines if not line.rstrip().endswith(f".{name}") or not line.startswith("#print axioms")]
                self.assertEqual(len(lines) - len(kept), 1)
                report.write_text("".join(kept), encoding="utf-8")
                errors = check_project(root)
                self.assertEqual(
                    errors,
                    [e for e in errors if e.startswith(f"Axiom report check/{stem}Axioms.lean omits #print axioms for {module}:{name} ")],
                )
                self.assertEqual(len(errors), 1, errors)

    def test_commented_out_print_line_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.report(root, "Wedges")
            text = report.read_text(encoding="utf-8")
            line = "#print axioms Obelisk.Interior.tanHalf\n"
            self.assertIn(line, text)
            report.write_text(text.replace(line, "-- " + line), encoding="utf-8")
            self.assertIn(
                "Axiom report check/WedgesAxioms.lean omits #print axioms for Obelisk/Wedges.lean:tanHalf (Obelisk.Interior.tanHalf)",
                check_project(root),
            )

    def test_stray_print_line_fails_with_its_name(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.report(root, "Wedges")
            report.write_text(report.read_text(encoding="utf-8") + "#print axioms Obelisk.Interior.no_such_wedge\n", encoding="utf-8")
            self.assertEqual(
                check_project(root),
                ["Axiom report check/WedgesAxioms.lean prints a name not declared in Obelisk/Wedges.lean: Obelisk.Interior.no_such_wedge"],
            )

    def test_print_line_from_another_module_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.report(root, "Heredity")
            report.write_text(report.read_text(encoding="utf-8") + "#print axioms Obelisk.Interior.interior_share_single\n", encoding="utf-8")
            self.assertEqual(
                check_project(root),
                ["Axiom report check/HeredityAxioms.lean prints a name not declared in Obelisk/Heredity.lean: Obelisk.Interior.interior_share_single"],
            )

    def test_closed_gap_must_leave_the_pinned_list(self):
        # Tracker #71 printed apertureA; an exception left behind for it must be reported stale.
        unprinted = dict(check_proofs.AXIOM_REPORT_UNPRINTED)
        unprinted["Obelisk/Aperture.lean"] = frozenset({"apertureA"})
        with mock.patch.object(check_proofs, "AXIOM_REPORT_UNPRINTED", unprinted):
            self.assertEqual(
                check_project(ROOT),
                ["Stale axiom-report gap in check_proofs.py: Obelisk/Aperture.lean:apertureA is now printed"],
            )

    # The covered modules at 1904238 (review F1). The exceptions were the 21 gaps at 1904238
    # (review F2); tracker #71 closed the 8 in added reports and the one foreign line, leaving the
    # 12 Interior gaps in the hash-pinned preserved report.
    BASELINE_MODULES = frozenset({
        "Obelisk/Aperture.lean", "Obelisk/Arrangement.lean", "Obelisk/Boundary.lean",
        "Obelisk/CellAdmissibility.lean", "Obelisk/CellRules.lean", "Obelisk/Cells.lean",
        "Obelisk/CircleSegment.lean", "Obelisk/Consequences.lean", "Obelisk/DiminishingReturns.lean",
        "Obelisk/FiniteSandwich.lean", "Obelisk/Heredity.lean", "Obelisk/Interior.lean",
        "Obelisk/Lipschitz.lean", "Obelisk/NeverRaisesInstances.lean", "Obelisk/RelDeparture.lean",
        "Obelisk/RelDepartureRecovery.lean", "Obelisk/Wedges.lean", "Obelisk/WeekFacts.lean",
    })
    BASELINE_EXCEPTIONS = frozenset(
        {("Obelisk/Interior.lean", n) for n in (
            "pair", "fromA", "Opp", "exprInterior", "irv", "iota", "roundCone", "trunc",
            "dual_roundCone_one", "selfDual_iff", "dual_trunc", "dual")}
    )

    def test_covered_modules_can_only_grow(self):
        self.assertEqual(len(self.BASELINE_MODULES), 18)
        self.assertLessEqual(self.BASELINE_MODULES, check_proofs.AXIOM_REPORT_MODULES)

    def test_exceptions_are_fixed_at_the_12_interior_gaps(self):
        pinned = {(module, name) for module, names in check_proofs.AXIOM_REPORT_UNPRINTED.items() for name in names}
        pinned |= {(report, name) for report, names in check_proofs.AXIOM_REPORT_FOREIGN.items() for name in names}
        self.assertEqual(len(pinned), 12)
        self.assertLessEqual(pinned, self.BASELINE_EXCEPTIONS)

    def test_covered_module_losing_its_report_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            self.report(root, "Wedges").unlink()
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            claim_map["lean_files"].remove("check/WedgesAxioms.lean")
            del claim_map["added_files"]["check/WedgesAxioms.lean"]
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            self.assertEqual(
                check_project(root),
                ["Axiom report missing for covered module Obelisk/Wedges.lean: check/WedgesAxioms.lean"],
            )

    def test_report_of_an_unlisted_module_fails(self):
        reduced = check_proofs.AXIOM_REPORT_MODULES - {"Obelisk/Wedges.lean"}
        with mock.patch.object(check_proofs, "AXIOM_REPORT_MODULES", reduced):
            self.assertEqual(
                check_project(ROOT),
                ["Axiom report check/WedgesAxioms.lean is not covered: add Obelisk/Wedges.lean to AXIOM_REPORT_MODULES in check_proofs.py"],
            )

    def test_removed_foreign_line_must_leave_the_pinned_list(self):
        # Tracker #71 removed this line from the Consequences report; an exception left behind for
        # it must be reported stale.
        foreign = {"check/ConsequencesAxioms.lean": frozenset({"Obelisk.volume_room"})}
        with mock.patch.object(check_proofs, "AXIOM_REPORT_FOREIGN", foreign):
            self.assertEqual(
                check_project(ROOT),
                ["Stale foreign axiom-report line in check_proofs.py: check/ConsequencesAxioms.lean no longer prints Obelisk.volume_room"],
            )


class RootsTests(unittest.TestCase):
    """tracker #222: ROOTS.json says which root lists which module; the roots, lakefile.toml and reproduce.sh agree.

    Each planted failure is made in a temporary copy of theory/proofs (snapshot), so it is reverted by construction."""

    @staticmethod
    def lean(root: Path) -> Path:
        return root / "theory" / "proofs" / "lean"

    @staticmethod
    def edit_roots(root: Path, change) -> None:
        path = root / "theory" / "proofs" / "lean" / "ROOTS.json"
        roots = json.loads(path.read_text(encoding="utf-8"))
        change(roots)
        path.write_text(json.dumps(roots, indent=1), encoding="utf-8")

    def test_every_module_is_in_exactly_one_group(self):
        roots = json.loads((self.lean(ROOT) / "ROOTS.json").read_text(encoding="utf-8"))
        self.assertEqual(tuple(roots["groups"]), check_proofs.ROOT_GROUPS)
        listed = [m for group in roots["modules"].values() for m in group]
        on_disk = sorted(path.stem for path in (self.lean(ROOT) / "Obelisk").glob("*.lean"))
        self.assertEqual(sorted(listed), on_disk)
        self.assertEqual(len(listed), len(set(listed)))
        self.assertEqual(roots["groups"]["core"]["root"], "Obelisk.lean")
        # Pinned by the record (classification.md): the trunk is the instrument; ConeDynamics and Interior are history.
        self.assertIn("Trunk", roots["modules"]["instrument"])
        self.assertIn("ConeDynamics", roots["modules"]["history"])
        self.assertIn("Interior", roots["modules"]["history"])
        for group, meta in roots["groups"].items():
            text = (self.lean(ROOT) / meta["root"]).read_text(encoding="utf-8")
            self.assertEqual(sorted(check_proofs.header_imports(text)), sorted(f"Obelisk.{m}" for m in roots["modules"][group]))
            self.assertTrue(text.startswith("-- tracker #222"), meta["root"])
        self.assertEqual(check_proofs.roots_errors(self.lean(ROOT), (ROOT / "theory" / "proofs" / "reproduce.sh").read_text(encoding="utf-8")), [])

    def test_history_module_listed_in_the_default_root_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            target = self.lean(root) / "Obelisk.lean"
            target.write_text(target.read_text(encoding="utf-8") + "import Obelisk.SlideLaw\n", encoding="utf-8")
            self.assertEqual(
                structural(check_project(root)),
                ["Obelisk.lean imports Obelisk.SlideLaw, which ROOTS.json puts in group history, not core"],
            )

    def test_module_in_two_groups_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            self.edit_roots(root, lambda r: r["modules"]["candidate"].update({"SlideLaw": "planted"}))
            self.assertEqual(
                sorted(structural(check_project(root))),
                [
                    "Module Obelisk/SlideLaw.lean is in more than one group (ROOTS.json): candidate, history",
                    "ObeliskCandidates.lean does not import Obelisk.SlideLaw (group candidate in ROOTS.json)",
                ],
            )

    def test_module_in_no_group_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            self.edit_roots(root, lambda r: r["modules"]["history"].pop("SlideLaw"))
            self.assertEqual(
                sorted(structural(check_project(root))),
                [
                    "Module Obelisk/SlideLaw.lean is in no group (ROOTS.json)",
                    "ObeliskHistory.lean imports Obelisk.SlideLaw, which is not a module of group history in ROOTS.json",
                ],
            )

    def test_missing_module_named_in_roots_fails(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            self.edit_roots(root, lambda r: r["modules"]["candidate"].update({"NoSuchModule": "planted"}))
            self.assertEqual(
                sorted(structural(check_project(root))),
                [
                    "ObeliskCandidates.lean does not import Obelisk.NoSuchModule (group candidate in ROOTS.json)",
                    "ROOTS.json names a missing module: Obelisk/NoSuchModule.lean",
                    "reproduce.sh does not build Obelisk.NoSuchModule (group candidate) in a `lake build` line",
                ],
            )

    def test_each_root_must_be_built_and_each_report_run(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            script = root / "theory" / "proofs" / "reproduce.sh"
            text = script.read_text(encoding="utf-8")
            for line in ("\nlake env lean ObeliskHistory.lean\n", "\nreport check/SlideLawAxioms.lean\n", "\nlake build\n"):
                self.assertEqual(text.count(line), 1, line)
                text = text.replace(line, "\n")
            self.assertEqual(text.count(" Obelisk.SlideLaw "), 1)
            text = text.replace(" Obelisk.SlideLaw ", " ")
            script.write_text(text, encoding="utf-8")
            errors = check_project(root)
            self.assertEqual(
                sorted(structural(errors)),
                [
                    "reproduce.sh does not build Obelisk.SlideLaw (group history) in a `lake build` line",
                    "reproduce.sh does not build the default root Obelisk.lean (a line `lake build`)",
                    "reproduce.sh does not check root ObeliskHistory.lean of group history (a line `lake env lean ObeliskHistory.lean`)",
                    "reproduce.sh does not run the axiom report of Obelisk/SlideLaw.lean: check/SlideLawAxioms.lean",
                ],
            )
            self.assertTrue(any(e.startswith("reproduce.sh " + GENERATED) for e in errors), errors)

    def test_a_neutralised_script_fails(self):
        # review-222 finding 4: the reviewer's three plants passed the presence checks; the byte comparison catches them.
        script_rel = ("theory", "proofs", "reproduce.sh")
        plants = {
            "exit 0 before the axiom reports": lambda t: t.replace("\necho \"== group core:", "\nexit 0\necho \"== group core:", 1),
            "|| true with set -eu removed": lambda t: t.replace("set -eu\n", "", 1).replace(
                "\nlake build Obelisk.Aperture ", "\nlake build Obelisk.Aperture || true ", 1),
            "a build line inside if false": lambda t: t.replace("\nlake build Obelisk.Aperture ", "\nif false; then lake build Obelisk.Aperture ", 1)
            .replace("Obelisk.WeekFacts\necho \"root-check [history]", "Obelisk.WeekFacts; fi\necho \"root-check [history]", 1),
        }
        for label, plant in plants.items():
            with self.subTest(plant=label), tempfile.TemporaryDirectory() as directory:
                root = Path(directory)
                snapshot(root)
                script = root.joinpath(*script_rel)
                before = script.read_text(encoding="utf-8")
                after = plant(before)
                self.assertNotEqual(before, after, label)
                script.write_text(after, encoding="utf-8")
                errors = check_project(root)
                self.assertTrue(any(e.startswith("reproduce.sh " + GENERATED) for e in errors), (label, errors))

    def test_history_modules_say_whole_or_part(self):
        roots = json.loads((self.lean(ROOT) / "ROOTS.json").read_text(encoding="utf-8"))
        extents = {m: e["extent"] for m, e in roots["modules"]["history"].items()}
        self.assertEqual(set(extents.values()), {"whole", "part"})
        for m in ("Cells", "Consequences", "Interior", "MoveKinds", "VersionReadings2"):
            self.assertEqual(extents[m], "part", m)
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            def plant(r):
                del r["modules"]["history"]["Cells"]["extent"]
                r["modules"]["history"]["Interior"]["stands_declarations"].append("noSuchDeclaration")
            self.edit_roots(root, plant)
            self.assertEqual(
                sorted(structural(check_project(root))),
                [
                    "ROOTS.json: history module Cells has no extent 'whole' or 'part'",
                    "ROOTS.json: history module Interior names noSuchDeclaration as standing, not a declaration of it",
                ],
            )

    def test_lakefile_stays_the_preserved_file(self):
        # lakefile.toml is hash-pinned upstream bytes; a library added to it fails the pin (the roots are not targets).
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            lakefile = self.lean(root) / "lakefile.toml"
            lakefile.write_text(lakefile.read_text(encoding="utf-8") + '\n[[lean_lib]]\nname = "ObeliskHistory"\n', encoding="utf-8")
            self.assertEqual(check_project(root), ["Preserved bytes differ: lean/lakefile.toml"])

    def test_preserved_report_modules_stay_in_the_default_closure(self):
        # check/InteriorAxioms.lean is a preserved file that imports Obelisk and prints Interior's declarations.
        # ShadowKernel imports Mathlib only and nothing in the default root's closure imports it.
        planted = {"check/InteriorAxioms.lean": ("Obelisk/ShadowKernel.lean",)}
        with mock.patch.object(check_proofs, "PRESERVED_ROOT_REPORTS", planted):
            errors = check_project(ROOT)
        self.assertEqual(
            errors,
            ["check/InteriorAxioms.lean (preserved, imports Obelisk) prints declarations of Obelisk/ShadowKernel.lean, "
             "which is not in the import closure of Obelisk.lean"],
        )

    def test_listed_module_needs_an_inventory_entry(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            path = root / "theory" / "proofs" / "claim-map.json"
            claim_map = json.loads(path.read_text(encoding="utf-8"))
            del claim_map["inventory"]["Obelisk/SlideLaw.lean"]
            path.write_text(json.dumps(claim_map), encoding="utf-8")
            self.assertEqual(check_project(root), ["No inventory entry: Obelisk/SlideLaw.lean"])

    def test_history_report_must_print_every_theorem(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.lean(root) / "check" / "SlideLawAxioms.lean"
            text = report.read_text(encoding="utf-8")
            line = "#print axioms Obelisk.SlideLaw.slideBy_height\n"
            self.assertIn(line, text)
            report.write_text(text.replace(line, ""), encoding="utf-8")
            self.assertEqual(
                check_project(root),
                ["Axiom report check/SlideLawAxioms.lean omits #print axioms for theorem Obelisk.SlideLaw.slideBy_height of Obelisk/SlideLaw.lean"],
            )

    def test_history_report_still_rejects_stray_names(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.lean(root) / "check" / "SlideLawAxioms.lean"
            report.write_text(
                report.read_text(encoding="utf-8")
                + "#print axioms Obelisk.Interior.interior_share_single\n#print axioms Obelisk.SlideLaw.no_such.eq_1\n",
                encoding="utf-8",
            )
            self.assertEqual(
                check_project(root),
                [
                    "Axiom report check/SlideLawAxioms.lean prints a name not declared in Obelisk/SlideLaw.lean: Obelisk.Interior.interior_share_single",
                    "Axiom report check/SlideLawAxioms.lean prints a name not declared in Obelisk/SlideLaw.lean: Obelisk.SlideLaw.no_such.eq_1",
                ],
            )

    def test_axiom_gate_passes_the_recorded_log_and_fails_plants(self):
        # review-222 note 8: reproduce.sh ends with this gate; run here on the 2026-11-14 log and on planted copies.
        import lean_roots
        log = ROOT / "records" / "runs" / "20261114-lean-roots" / "reproduce-222.log"
        def gate(text):
            with tempfile.TemporaryDirectory() as directory:
                path = Path(directory) / "reports.txt"
                path.write_text(text, encoding="utf-8")
                return subprocess.run([sys.executable, "-c", lean_roots.GATE_PY, str(path)], capture_output=True, text=True).returncode
        text = log.read_text(encoding="utf-8")
        self.assertEqual(gate(text), 0)
        self.assertEqual(gate(text + "\n'Obelisk.X.planted' depends on axioms: [propext, Obelisk.myAxiom]\n"), 1)
        self.assertEqual(gate(text + "\n'Obelisk.X.planted' depends on axioms: [propext,\n sorryAx]\n"), 1)
        self.assertEqual(gate("no reports at all\n"), 1)
        self.assertIn(lean_roots.GATE_PY, (ROOT / "theory" / "proofs" / "reproduce.sh").read_text(encoding="utf-8"))

    def test_package_guard_stops_on_a_missing_or_moved_package(self):
        # review-222 finding 3: the guard before any build, run on a fake manifest.
        script = (ROOT / "theory" / "proofs" / "reproduce.sh").read_text(encoding="utf-8")
        guard = script.split("<<'PINS'\n", 1)[1].split("\nPINS\n", 1)[0]
        with tempfile.TemporaryDirectory() as directory:
            here = Path(directory)
            (here / ".lake" / "packages" / "present").mkdir(parents=True)
            manifest = {"packagesDir": ".lake/packages", "packages": [{"name": "present", "type": "git", "rev": "abc"}]}
            (here / "lake-manifest.json").write_text(json.dumps(manifest), encoding="utf-8")
            ok = subprocess.run([sys.executable, "-c", guard], cwd=here, capture_output=True, text=True)
            self.assertEqual(ok.returncode, 0, ok.stderr)
            manifest["packages"].append({"name": "absent", "type": "git", "rev": "def"})
            (here / "lake-manifest.json").write_text(json.dumps(manifest), encoding="utf-8")
            bad = subprocess.run([sys.executable, "-c", guard], cwd=here, capture_output=True, text=True)
            self.assertEqual(bad.returncode, 1)
            self.assertIn("absent: absent", bad.stderr)

    def test_reproduce_never_downloads(self):
        # tracker #222: the opt-in cache download of tracker #132 is gone; the script never fetches.
        script = (ROOT / "theory" / "proofs" / "reproduce.sh").read_text(encoding="utf-8")
        commands = [line.strip() for line in script.splitlines()
                    if line.strip() and not line.strip().startswith(("#", "echo "))]
        self.assertFalse([c for c in commands if "cache get" in c or "lake update" in c or "curl" in c or "wget" in c], commands)
        self.assertIn('manifest = json.load(open("lake-manifest.json"', script)
        self.assertIn("This script does not download", script)
        self.assertLess(script.index("<<'PINS'"), script.index("\nlake build\n"))
        for phrase in ("lake exe cache get", "not a cold compile"):
            self.assertIn(phrase, script)


class FullCoverageRootTests(unittest.TestCase):
    """tracker #132: Greek names are read whole; root modules need every theorem printed; the seven
    original modules are tied to check/CellEraUpdateAxioms.lean."""

    @staticmethod
    def lean(root: Path) -> Path:
        return root / "theory" / "proofs" / "lean"

    def test_declaration_regex_reads_greek_names_whole(self):
        text = (
            "lemma \u03c1star_pos : True := trivial\n"
            "theorem aOf_\u03c1star_sq : True := trivial\n"
            "@[simp] lemma \u03b1_\u03b2' : True := trivial\n"
        )
        self.assertEqual(
            check_proofs.declaration_index(text),
            {"\u03c1star_pos": "lemma", "aOf_\u03c1star_sq": "theorem", "\u03b1_\u03b2'": "lemma"},
        )
        self.assertEqual(
            qualified_declarations("namespace N\n" + text + "end N\n"),
            {
                "N.\u03c1star_pos": ("\u03c1star_pos", "lemma"),
                "N.aOf_\u03c1star_sq": ("aOf_\u03c1star_sq", "theorem"),
                "N.\u03b1_\u03b2'": ("\u03b1_\u03b2'", "lemma"),
            },
        )
        lipschitz = (ROOT / "theory" / "proofs" / "lean" / "Obelisk" / "Lipschitz.lean").read_text(encoding="utf-8")
        names = check_proofs.declaration_index(lipschitz)
        self.assertEqual(names["\u03c1star_pos"], "lemma")
        self.assertEqual(names["aOf_\u03c1star_sq"], "lemma")
        self.assertNotIn("aOf_", names)

    def test_root_module_report_missing_a_print_fails_with_its_name(self):
        # A root module (in the build root, not out of it) whose report lacks a print that no
        # claim-map entry lists: the full-coverage loop names it.
        self.assertIn("Obelisk/Lipschitz.lean", check_proofs.FULL_THEOREM_COVERAGE)
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.lean(root) / "check" / "LipschitzAxioms.lean"
            line = "#print axioms Obelisk.Interior.relDepPlace_height\n"
            text = report.read_text(encoding="utf-8")
            self.assertEqual(text.count(line), 1)
            report.write_text(text.replace(line, ""), encoding="utf-8")
            self.assertEqual(
                check_project(root),
                ["Axiom report check/LipschitzAxioms.lean omits #print axioms for lemma Obelisk.Interior.relDepPlace_height of Obelisk/Lipschitz.lean"],
            )

    def test_greek_name_print_is_required_in_a_root_report(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.lean(root) / "check" / "LipschitzAxioms.lean"
            line = "#print axioms Obelisk.Interior.aOf_\u03c1star_sq\n"
            text = report.read_text(encoding="utf-8")
            self.assertEqual(text.count(line), 1)
            report.write_text(text.replace(line, ""), encoding="utf-8")
            errors = check_project(root)
            self.assertEqual(len(errors), 1, errors)
            self.assertIn("aOf_\u03c1star_sq", errors[0])

    def test_original_modules_are_the_seven(self):
        self.assertEqual(
            sorted(check_proofs.ORIGINAL_MODULES),
            sorted(f"Obelisk/{m}.lean" for m in ("Core", "StateLaw", "Geometry", "Residual", "Model", "Coverage", "Interior")),
        )
        self.assertEqual(check_proofs.original_modules_report_errors(self.lean(ROOT)), [])
        # Interior keeps its own pinned report and its 12 gaps.
        self.assertEqual(len(check_proofs.AXIOM_REPORT_UNPRINTED["Obelisk/Interior.lean"]), 12)
        self.assertNotIn("Obelisk/Interior.lean", check_proofs.FULL_THEOREM_COVERAGE)

    def test_cell_era_report_missing_a_print_fails_for_each_original_module(self):
        cases = {
            "Obelisk/Core.lean": "Obelisk.Spaces.space_injective",
            "Obelisk/StateLaw.lean": None,
            "Obelisk/Geometry.lean": None,
            "Obelisk/Residual.lean": None,
            "Obelisk/Model.lean": None,
            "Obelisk/Coverage.lean": None,
            "Obelisk/Interior.lean": "Obelisk.Interior.interior_residual_zero_iff",
        }
        lean = self.lean(ROOT)
        for module, name in cases.items():
            if name is None:
                qualified = qualified_declarations((lean / module).read_text(encoding="utf-8"))
                name = next(full for full, (_w, kind) in sorted(qualified.items()) if kind in ("theorem", "lemma"))
            with self.subTest(module=module), tempfile.TemporaryDirectory() as directory:
                root = Path(directory)
                snapshot(root)
                report = self.lean(root) / "check" / "CellEraUpdateAxioms.lean"
                line = f"#print axioms {name}\n"
                text = report.read_text(encoding="utf-8")
                self.assertEqual(text.count(line), 1, line)
                report.write_text(text.replace(line, ""), encoding="utf-8")
                errors = check_project(root)
                self.assertEqual(len(errors), 1, errors)
                self.assertTrue(
                    errors[0].startswith("Axiom report check/CellEraUpdateAxioms.lean omits #print axioms for ")
                    and errors[0].endswith(f"{name} of {module}"),
                    errors,
                )

    def test_cell_era_report_rejects_stray_names_and_loss(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            report = self.lean(root) / "check" / "CellEraUpdateAxioms.lean"
            report.write_text(report.read_text(encoding="utf-8") + "#print axioms Obelisk.No.such\n", encoding="utf-8")
            self.assertEqual(
                check_project(root),
                ["Axiom report check/CellEraUpdateAxioms.lean prints a name not declared in the original modules: Obelisk.No.such"],
            )
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            snapshot(root)
            (self.lean(root) / "check" / "CellEraUpdateAxioms.lean").unlink()
            self.assertIn(
                "Axiom report missing for the original modules: check/CellEraUpdateAxioms.lean",
                check_project(root),
            )


if __name__ == "__main__":
    unittest.main()
