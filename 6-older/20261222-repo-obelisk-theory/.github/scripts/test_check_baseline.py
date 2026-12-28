#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Tests for check_baseline.py (tracker #229; agent-written by ratchet, 2026-11-14).

Each rule has a planted failure and a passing case, on a small fixture tree in a temporary folder; the exemptions of
records/HISTORY-CONVENTION.md and a missing zone file are tested the same way. Two tests read the repository itself:
the committed pictures verify against theory/APPROVALS.jsonl and theory/CURRENT-POSITION.md, and no configuration
holds a hash, count or line number. Standard library only.
"""
from __future__ import annotations

import contextlib
import io
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import check_baseline as cb  # noqa: E402

REPO = HERE.parents[1]

APPROVALS = [
    {"key": "W-901", "date": "2026-11-10", "verbatim": "the wheel is fixed"},
    {"key": "W-902", "date": "2026-11-14", "topic": "no more paint", "verbatim": "there is no paint"},
]
APPROVED = "# Current\n\nThe wheel stays where it is at every moment.\n\nNothing is painted.\n"
PICTURES = {"pictures": [
    {"id": "wheel-turns", "name": "a wheel that turns",
     "rulings": [{"key": "W-901", "quote": "the wheel is fixed"}],
     "replaced_by": "The wheel stays where it is at every moment.",
     "patterns": [r"\bwheels?\s+(?:turns?|turning|rolls?)\b"]},
    {"id": "paint", "name": "paint that fills a place",
     "rulings": [{"key": "W-902", "quote": "there is no paint"}],
     "replaced_by": "Nothing is painted.",
     "patterns": [r"\bpaint\s+fills\b"]},
]}
CURRENT_MD = "# Current commitments\n\nThe wheel stays put.\n"
ENTRY = ("# Start\n\nWhat the model is now: [theory/current.md](theory/current.md) and "
         "[the approved text](theory/CURRENT-POSITION.md).\n")


class Fixture(unittest.TestCase):
    def setUp(self):
        self.root = Path(tempfile.mkdtemp(prefix="baseline-"))
        self.addCleanup(shutil.rmtree, self.root)
        self.write("theory/APPROVALS.jsonl", "".join(json.dumps(r) + "\n" for r in APPROVALS))
        self.write("theory/CURRENT-POSITION.md", APPROVED)
        self.write("theory/superseded-pictures.json", json.dumps(PICTURES))
        self.write("theory/current.md", CURRENT_MD)
        self.write("ENTRY.md", ENTRY)
        self.write("CURRENT.md", ENTRY + "\nAs of 2026-11-14. Owner: head.\n")
        self.write("STATUS.md", "> **2026-11-14 (head):** all well. See [theory/current.md](theory/current.md) and "
                                "[CP](theory/CURRENT-POSITION.md).\n\nEarlier notices (history)\n\n"
                                "> **2026-10-01:** wheels turn here, and it is not scanned.\n")
        self.cfg = {
            "approvals": "theory/APPROVALS.jsonl", "approved_text": "theory/CURRENT-POSITION.md",
            "pictures": "theory/superseded-pictures.json",
            "current_zones": [{"path": "theory/current.md"}, {"path": "STATUS.md", "until": "Earlier notices (history)"},
                              {"path": "docs/*.md", "glob": True, "optional": True}],
            "entry_pages": [{"path": "ENTRY.md"}, {"path": "STATUS.md", "until": "Earlier notices (history)"}],
            "required_pointers": ["theory/current.md", "theory/CURRENT-POSITION.md"],
            "current_pages": ["theory/current.md", "theory/CURRENT-POSITION.md", "CURRENT.md", "STATUS.md"],
            "dated_fronts": [{"path": "CURRENT.md", "date_from": "as_of"},
                             {"path": "STATUS.md", "date_from": "top_section", "until": "Earlier notices (history)"}],
            "superseded_section": {"path": "theory/current.md", "heading": "Superseded pictures: do not use as current"},
            "companions": ["theory/ROOTS.json"],
        }
        self.write("docs/keep.md", "# Docs\n\nNothing here.\n")
        self.save_cfg()

    def write(self, rel, text):
        path = self.root / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")

    def save_cfg(self):
        self.write("cfg.json", json.dumps(self.cfg))

    def run_check(self):
        findings, notes, _ = cb.run(self.root, Path("cfg.json"))
        return findings, notes

    def kinds(self):
        return sorted(f.kind for f in self.run_check()[0])

    def plant(self, text, rel="theory/current.md"):
        self.write(rel, CURRENT_MD + "\n" + text + "\n")
        return [f for f in self.run_check()[0] if f.kind == "ENDED PICTURE"]


class CleanFixture(Fixture):
    def test_the_fixture_passes(self):
        findings, notes = self.run_check()
        self.assertEqual([str(f) for f in findings], [])
        self.assertTrue(any("ROOTS.json is not present" in n for n in notes))
        self.assertTrue(any("no section" in n for n in notes))
        with contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(cb.main(["--root", str(self.root), "--config", "cfg.json"]), 0)

    def test_main_exits_one_on_a_failure(self):
        self.plant("The wheel turns once a day.")
        out = io.StringIO()
        with contextlib.redirect_stdout(out):
            self.assertEqual(cb.main(["--root", str(self.root), "--config", "cfg.json"]), 1)
        self.assertIn("BASELINE ENDED PICTURE: theory/current.md:5", out.getvalue())


class EndedPictures(Fixture):
    def test_planted_assertion_is_reported_with_file_line_picture_ruling_and_fix(self):
        hits = self.plant("Each wheel turns once a day.")
        self.assertEqual(len(hits), 1)
        hit = hits[0]
        self.assertEqual(hit.where, "theory/current.md:5")
        self.assertEqual(hit.picture, "wheel-turns")
        self.assertIn("W-901", hit.message)
        self.assertIn("The wheel stays where it is at every moment.", hit.fix)
        self.assertIn("HISTORY-CONVENTION.md", hit.fix)

    def test_each_picture_is_found(self):
        self.assertEqual({h.picture for h in self.plant("A wheel turns.\n\nThe paint fills each place.")},
                         {"wheel-turns", "paint"})

    def test_negated_wording_passes(self):
        self.assertEqual(self.plant("No wheel turns; nothing here says the paint fills anything."), [])

    def test_assertion_outside_a_zone_passes(self):
        self.write("elsewhere.md", "The wheel turns.\n")
        self.assertEqual(self.kinds(), [])

    def test_zone_part_ends_at_its_marker(self):
        # STATUS.md's earlier notices say "wheels turn" below the marker and are not read.
        self.assertEqual(self.kinds(), [])
        self.write("STATUS.md", "> **2026-11-14:** the wheel turns. [a](theory/current.md) "
                                "[b](theory/CURRENT-POSITION.md)\n\nEarlier notices (history)\n")
        self.assertIn("ENDED PICTURE", self.kinds())


class Exemptions(Fixture):
    def test_paragraph_markers(self):
        for text in ("Then the wheel turns. (History: before W-901.)",
                     "*History:* the wheel turns, as it was read in October.",
                     "**History:** the wheel turns.",
                     "*History (ended by W-901).* The wheel turns.",
                     "| old row | the wheel turns | History: kept as written. |",
                     "History. The wheel turns."):
            with self.subTest(text=text):
                self.assertEqual(self.plant(text), [])

    def test_marker_covers_only_its_own_paragraph_or_list_item(self):
        hits = self.plant("- *History:* the wheel turns.\n- The wheel turns.")
        self.assertEqual([h.where for h in hits], ["theory/current.md:6"])

    def test_history_sections(self):
        for heading in ("## Old wheels (history)", "## History, not current: the old wheel"):
            with self.subTest(heading=heading):
                self.assertEqual(self.plant(f"{heading}\n\nThe wheel turns.\n\n### Deeper\n\nThe wheel turns."), [])

    def test_history_section_ends_at_the_next_heading_of_its_level(self):
        hits = self.plant("## Old (history)\n\nThe wheel turns.\n\n## Now\n\nThe wheel turns.")
        self.assertEqual(len(hits), 1)
        self.assertEqual(hits[0].where, "theory/current.md:11")

    def test_superseded_pictures_section(self):
        self.assertEqual(self.plant("## Superseded pictures: do not use as current\n\n"
                                    "- a wheel that turns (W-901)\n- paint that fills a place: \"paint fills\" (W-902)"),
                         [])

    def test_sentence_that_states_the_ending(self):
        for text in ("The wheel turns no more: Will said \"the wheel is fixed\".",
                     "That the wheel turns was withdrawn by W-901.",
                     "That the wheel turns is kept as history.",
                     "This row read \"the wheel turns\"."):
            with self.subTest(text=text):
                self.assertEqual(self.plant(text), [])

    def test_ending_in_one_sentence_does_not_cover_the_next(self):
        hits = self.plant("The paint was replaced by W-902. The wheel turns.")
        self.assertEqual([h.picture for h in hits], ["wheel-turns"])

    def test_history_words_in_one_clause_do_not_cover_another(self):
        hits = self.plant("Old units are kept as history; the wheel turns.")
        self.assertEqual([h.picture for h in hits], ["wheel-turns"])

    def test_whole_page_marker_and_history_folder(self):
        self.write("docs/old.md", "# Old\n\n> **History, not current.** As it stood on 2026-10-01; ended by W-901. "
                                  "Current: theory/current.md.\n\nThe wheel turns.\n")
        self.write("docs/history/older.md", "# Older\n\nThe wheel turns.\n")
        self.cfg["current_zones"].append({"path": "docs/**/*.md", "glob": True})
        self.save_cfg()
        self.assertEqual(self.kinds(), [])
        self.write("docs/old.md", "# Old\n\nThe wheel turns.\n")
        self.assertEqual(self.kinds(), ["ENDED PICTURE"])

    def test_json_prose_fields(self):
        self.write("theory/onto.json", json.dumps({"nodes": [{"id": "x", "plain": "The wheel turns.", "kind": "a"},
                                                             {"id": "y", "plain": "History: the wheel turns."}]},
                                                  indent=1))
        self.cfg["current_zones"].append({"path": "theory/onto.json", "json_prose": ["plain"]})
        self.save_cfg()
        hits = [f for f in self.run_check()[0] if f.kind == "ENDED PICTURE"]
        self.assertEqual(len(hits), 1)
        self.assertIn("nodes.0.plain", hits[0].where)


class Replacements(Fixture):
    def test_each_fixture_replacement_planted_in_a_zone_is_not_its_own_picture(self):
        for pic in PICTURES["pictures"]:
            with self.subTest(picture=pic["id"]):
                self.assertEqual([h for h in self.plant(pic["replaced_by"]) if h.picture == pic["id"]], [])

    def test_link_targets_are_not_statements(self):
        self.assertEqual(self.plant("See [the record](changes/TC-901-the-wheel-turns.md)."), [])


class OtherTrees(Fixture):
    """--pictures and --config from outside the root; --only restricts the report."""

    def test_pictures_and_config_from_outside_the_root(self):
        outside = Path(tempfile.mkdtemp(prefix="baseline-out-"))
        self.addCleanup(shutil.rmtree, outside)
        (outside / "pictures.json").write_text(json.dumps(PICTURES), encoding="utf-8")
        (outside / "cfg.json").write_text(json.dumps(self.cfg), encoding="utf-8")
        (self.root / "theory/superseded-pictures.json").unlink()
        self.plant("The wheel turns.")
        args = ["--root", str(self.root), "--config", str(outside / "cfg.json"),
                "--pictures", str(outside / "pictures.json")]
        out = io.StringIO()
        with contextlib.redirect_stdout(out):
            self.assertEqual(cb.main(args), 1)
        self.assertIn("BASELINE ENDED PICTURE: theory/current.md:5", out.getvalue())
        self.assertNotIn("BASELINE PICTURES", out.getvalue())
        findings, _, _ = cb.run(self.root, outside / "cfg.json")  # without --pictures the root's missing file
        self.assertIn("PICTURES", [f.kind for f in findings])

    def test_only_restricts_the_report(self):
        self.plant("The wheel turns.")
        self.write("ENTRY.md", "# Start\n\nNo pointers here.\n")
        findings, _, _ = cb.run(self.root, Path("cfg.json"), only=["theory/current.md"])
        self.assertEqual([f.kind for f in findings], ["ENDED PICTURE"])
        findings, _, _ = cb.run(self.root, Path("cfg.json"), only=["ENTRY.md"])
        self.assertEqual(sorted(f.kind for f in findings), ["ENTRY POINTER", "ENTRY POINTER"])
        with contextlib.redirect_stdout(io.StringIO()):
            self.assertEqual(cb.main(["--root", str(self.root), "--config", "cfg.json", "--only", "STATUS.md"]), 0)


BOUND_LIST = "1. **Objects:** what the paint fills, and how wheels are counted.\n2. **Records:** what is observed."
BOUND_PAGE = "# Theory\n\n## 10. What an application supplies\n\nAn application declares:\n\n" + BOUND_LIST + "\n\n"


class BoundApprovedRows(Fixture):
    """bound_approved_rows: an approved claims-list row binding a line word for word, partly ended by a later ruling."""

    def setUp(self):
        super().setUp()
        self.row = {"id": "CL-901", "status": "approved", "statement": "An application declares:\n\n" + BOUND_LIST}
        self.save_claims()
        self.cfg["current_zones"].append({"path": "theory/THEORY.md"})
        self.cfg["bound_approved_rows"] = [{"file": "theory/THEORY.md", "row": "CL-901", "ruling": "W-902",
                                            "reason": "item 1 names paint; W-902 ended only those words"}]
        self.save_cfg()

    def save_claims(self):
        self.write("theory/CLAIMS.jsonl", json.dumps(self.row) + "\n")

    def page(self, after="Read the list with W-902: there is no paint.\n", before=""):
        self.write("theory/THEORY.md", BOUND_PAGE.replace("An application declares:", before + "An application declares:")
                   + after + "\n## 11. Next\n\nText.\n")
        return self.run_check()[0]

    def test_the_bound_words_are_excused_and_the_use_is_reported(self):
        self.assertEqual([str(f) for f in self.page()], [])
        _, _, lines = cb.run(self.root, Path("cfg.json"), report=True)
        self.assertTrue(any("excused by bound_approved_rows (CL-901, W-902)" in l for l in lines))

    def test_an_ended_sentence_beside_the_row_is_still_reported(self):
        findings = self.page(after="The paint fills each place.\n\nRead the list with W-902: there is no paint.\n")
        self.assertEqual([(f.kind, f.where) for f in findings], [("ENDED PICTURE", "theory/THEORY.md:10")])
        findings = self.page(before="The paint fills it all. ")
        self.assertIn("ENDED PICTURE", [f.kind for f in findings])  # the row's words no longer stand alone
        self.assertIn("ALLOWANCE", [f.kind for f in findings])

    def test_row_not_approved_or_retired(self):
        for status in ("unapproved", "retired"):
            with self.subTest(status=status):
                self.row["status"] = status
                self.save_claims()
                findings = self.page()
                self.assertEqual(sorted(f.kind for f in findings), ["ALLOWANCE", "ENDED PICTURE"])
                self.assertIn("not approved", [f for f in findings if f.kind == "ALLOWANCE"][0].message)

    def test_row_not_in_the_register(self):
        self.row["id"] = "CL-902"
        self.save_claims()
        self.assertEqual(sorted(f.kind for f in self.page()), ["ALLOWANCE", "ENDED PICTURE"])

    def test_ruling_not_of_that_picture(self):
        self.cfg["bound_approved_rows"][0]["ruling"] = "W-901"
        self.save_cfg()
        findings = self.page(after="Read the list with W-901.\n")
        self.assertEqual(sorted(f.kind for f in findings), ["ALLOWANCE", "ENDED PICTURE"])
        self.assertIn("not a ruling of the picture", [f for f in findings if f.kind == "ALLOWANCE"][0].message)

    def test_reading_sentence_missing_or_in_another_section(self):
        for after in ("No reading here.\n", "\n## 10a. Elsewhere\n\nRead the list with W-902.\n"):
            with self.subTest(after=after):
                findings = self.page(after=after)
                self.assertEqual(sorted(f.kind for f in findings), ["ALLOWANCE", "ENDED PICTURE"])
                self.assertIn("no sentence naming W-902", [f for f in findings if f.kind == "ALLOWANCE"][0].message)

    def test_a_stale_entry_fails(self):
        self.row["statement"] = self.row["statement"].replace("what the paint fills", "what counts as a place")
        self.save_claims()
        self.write("theory/THEORY.md", BOUND_PAGE.replace("what the paint fills", "what counts as a place")
                   + "Read the list with W-902.\n")
        findings = self.run_check()[0]
        self.assertEqual([f.kind for f in findings], ["ALLOWANCE"])
        self.assertIn("excuses nothing", findings[0].message)


class Zones(Fixture):
    def test_missing_zone_file(self):
        (self.root / "theory/current.md").unlink()
        self.assertIn("ZONE MISSING", self.kinds())

    def test_optional_and_empty_globs(self):
        (self.root / "docs/keep.md").unlink()
        self.assertEqual(self.kinds(), [])  # optional
        self.cfg["current_zones"][2].pop("optional")
        self.save_cfg()
        self.assertIn("CONFIG", self.kinds())

    def test_missing_until_marker(self):
        self.write("STATUS.md", "> **2026-11-14:** [a](theory/current.md) [b](theory/CURRENT-POSITION.md)\n")
        self.assertIn("ZONE MISSING", self.kinds())


class EntryPages(Fixture):
    def test_missing_pointer(self):
        self.write("ENTRY.md", "# Start\n\nSee [the approved text](theory/CURRENT-POSITION.md).\n")
        findings = [f for f in self.run_check()[0] if f.kind == "ENTRY POINTER"]
        self.assertEqual([f.message for f in findings], ["does not point to theory/current.md"])

    def test_relative_and_backticked_pointers_count(self):
        self.write("sub/ENTRY.md", "# Start\n\nSee [current](../theory/current.md) and `theory/CURRENT-POSITION.md`.\n")
        self.cfg["entry_pages"].append({"path": "sub/ENTRY.md"})
        self.save_cfg()
        self.assertEqual(self.kinds(), [])

    def test_calls_current_a_history_page(self):
        self.write("research/history/map.md", "# Map\n")
        self.write("ENTRY.md", ENTRY + "\nThe current map is `research/history/map.md`.\n")
        self.assertEqual(self.kinds(), ["ENTRY CURRENT"])

    def test_calls_current_a_page_dated_before_the_newest_approval(self):
        self.write("research/standing-2026-11-10/MAP.md", "# Map\n")
        self.write("ENTRY.md", ENTRY + "\nThe current state is `research/standing-2026-11-10/MAP.md`.\n")
        findings = [f for f in self.run_check()[0] if f.kind == "ENTRY CURRENT"]
        self.assertEqual(len(findings), 1)
        self.assertIn("2026-11-10", findings[0].message)

    def test_dated_page_named_without_calling_it_current_passes(self):
        self.write("research/standing-2026-11-10/MAP.md", "# Map\n")
        self.write("ENTRY.md", ENTRY + "\nThe map as it stood on 2026-11-10: `research/standing-2026-11-10/MAP.md`.\n")
        self.assertEqual(self.kinds(), [])

    def test_page_with_a_recent_as_of_line_passes(self):
        self.write("research/standing-2026-11-10/MAP.md", "# Map\n\nAs of 2026-11-14.\n")
        self.write("ENTRY.md", ENTRY + "\nThe current state is `research/standing-2026-11-10/MAP.md`.\n")
        self.assertEqual(self.kinds(), [])

    def test_overtaken_note_in_the_next_sentence_exempts_the_pointer(self):
        # tracker #229 follow-up: CLAUDE.md's 2026-11-10 note, marked "Overtaken 2026-11-14" by the entry-point job.
        self.write("research/standing-2026-11-10/MAP.md", "# Map\n")
        self.write("ENTRY.md", ENTRY + "\n> Stale below, as of 2026-11-10: the current state is\n"
                                       "> `research/standing-2026-11-10/MAP.md`.\n"
                                       "> *Overtaken 2026-11-14: that file is the state as it stood then.*\n")
        self.assertEqual(self.kinds(), [])

    def test_pointer_in_a_history_paragraph_or_section_passes(self):
        self.write("research/standing-2026-11-10/MAP.md", "# Map\n")
        for text in ("(History: the current state is `research/standing-2026-11-10/MAP.md`.)",
                     "## Old notes (history)\n\nThe current state is `research/standing-2026-11-10/MAP.md`."):
            with self.subTest(text=text):
                self.write("ENTRY.md", ENTRY + "\n" + text + "\n")
                self.assertEqual(self.kinds(), [])

    def test_a_word_of_ending_far_away_in_the_paragraph_does_not_excuse_a_bare_pointer(self):
        self.write("research/standing-2026-11-10/MAP.md", "# Map\n")
        self.write("ENTRY.md", ENTRY + "\nThe old rule was replaced. Other things follow. The current state is "
                                       "`research/standing-2026-11-10/MAP.md`. More follows.\n")
        self.assertEqual(self.kinds(), ["ENTRY CURRENT"])

    def test_whole_page_marker_makes_a_page_history(self):
        self.write("research/MAP.md", "# Map\n\n> **History, not current.** Ended by W-902.\n")
        self.write("ENTRY.md", ENTRY + "\nThe current map is [here](research/MAP.md).\n")
        self.assertEqual(self.kinds(), ["ENTRY CURRENT"])


class Fronts(Fixture):
    def test_old_as_of(self):
        self.write("CURRENT.md", ENTRY + "\nAs of 2026-11-13. Owner: head.\n")
        self.assertEqual(self.kinds(), ["FRONT DATE"])

    def test_missing_as_of(self):
        self.write("CURRENT.md", ENTRY)
        self.assertEqual(self.kinds(), ["FRONT DATE"])

    def test_old_status_top(self):
        self.write("STATUS.md", "> **2026-11-12 (head):** [a](theory/current.md) [b](theory/CURRENT-POSITION.md)\n\n"
                                "Earlier notices (history)\n")
        self.assertEqual(self.kinds(), ["FRONT DATE"])


class SupersededSection(Fixture):
    SECTION = "## Superseded pictures: do not use as current\n\n{items}\n\n## Next\n\nText.\n"

    def section(self, items):
        self.write("theory/current.md", CURRENT_MD + "\n" + self.SECTION.format(items=items))
        return [f for f in self.run_check()[0] if f.kind == "SUPERSEDED SECTION"]

    def test_complete_section_passes(self):
        self.assertEqual(self.section("Intro sentence with no key.\n\n- a wheel that turns (W-901)\n"
                                      "- paint that fills a place (W-902)"), [])

    def test_a_picture_left_out_fails(self):
        findings = self.section("- a wheel that turns (W-901)")
        self.assertEqual(len(findings), 1)
        self.assertIn("W-902", findings[0].message)

    def test_an_item_not_in_the_list_fails(self):
        findings = self.section("- a wheel that turns (W-901)\n- paint (W-902)\n- a ladder that leans (W-950)")
        self.assertEqual(len(findings), 1)
        self.assertIn("ladder", findings[0].message)


class Companions(Fixture):
    def test_present_and_parsing_passes(self):
        self.write("theory/ROOTS.json", "{\"roots\": []}")
        findings, notes = self.run_check()
        self.assertEqual(findings, [])
        self.assertFalse(any("ROOTS.json" in n for n in notes))

    def test_present_and_broken_fails(self):
        self.write("theory/ROOTS.json", "{roots: ")
        self.assertEqual(self.kinds(), ["COMPANION"])


class Pictures(Fixture):
    def edit(self, change):
        doc = json.loads(json.dumps(PICTURES))
        change(doc["pictures"][0])
        self.write("theory/superseded-pictures.json", json.dumps(doc))
        return [f.message for f in self.run_check()[0] if f.kind == "PICTURES"]

    def test_unknown_key(self):
        self.assertTrue(any("W-999" in m for m in self.edit(lambda p: p["rulings"][0].update(key="W-999"))))

    def test_quote_not_in_the_row(self):
        self.assertTrue(any("quote" in m for m in self.edit(lambda p: p["rulings"][0].update(quote="the wheel spins"))))

    def test_replacement_not_in_the_approved_text(self):
        self.assertTrue(any("replacement" in m for m in self.edit(lambda p: p.update(replaced_by="Wheels roll."))))

    def test_bad_pattern(self):
        self.assertTrue(any("compile" in m for m in self.edit(lambda p: p["patterns"].append("(unclosed"))))

    def test_change_record_ruling(self):
        self.write("theory/changes/TC-901-wheel.md", "# TC-901 The wheel stops turning\n")
        self.assertEqual(self.edit(lambda p: p["rulings"].append({"key": "TC-901", "quote": "The wheel stops"})), [])
        self.assertTrue(self.edit(lambda p: p["rulings"].append({"key": "TC-902", "quote": "x"})))


class Repository(unittest.TestCase):
    def test_committed_pictures_verify_against_the_approvals_and_the_approved_text(self):
        cfg = json.loads((REPO / cb.DEFAULT_CONFIG).read_text(encoding="utf-8"))
        rows, newest = cb.load_approvals(REPO, cfg)
        pictures, findings = cb.load_pictures(REPO, cfg, rows)
        self.assertEqual([str(f) for f in findings], [])
        self.assertIsNotNone(newest)
        self.assertGreater(len(pictures), 0)
        for pic in pictures:
            self.assertTrue(pic["compiled"], pic["id"])

    def test_every_replacement_sentence_is_not_its_own_picture(self):
        """Each picture's approved replacement, planted alone in a zone, produces no finding for that picture; nor does
        the plain restatement of W-093 that theory/current.md carries (tracker #229 follow-up, item 2)."""
        cfg = json.loads((REPO / cb.DEFAULT_CONFIG).read_text(encoding="utf-8"))
        rows, _ = cb.load_approvals(REPO, cfg)
        pictures, _ = cb.load_pictures(REPO, cfg, rows)
        restatements = {"expression-as-cell": ["What sits at a cell is expression; expression is not a unit and is "
                                               "not another word for the cell [W-093; W-018]."]}
        for pic in pictures:
            for text in [pic["replaced_by"], *restatements.get(pic["id"], [])]:
                with self.subTest(picture=pic["id"], text=text[:40]):
                    lines = ["# Zone", "", text, ""]
                    hits = cb.scan_text(cb.paragraphs(list(enumerate(lines, 1))), pictures, str)
                    self.assertEqual([h.match for h in hits if h.picture == pic["id"]], [])

    def test_no_configuration_holds_a_hash_count_or_line_number(self):
        for rel in (cb.DEFAULT_CONFIG.as_posix(), "theory/superseded-pictures.json"):
            text = (REPO / rel).read_text(encoding="utf-8")
            self.assertIsNone(re.search(r"\b[0-9a-f]{40,64}\b", text), rel)
            doc = json.loads(text)
            stack = [doc]
            while stack:
                node = stack.pop()
                if isinstance(node, dict):
                    for k, v in node.items():
                        self.assertNotIn(k.lower(), {"line", "lines", "count", "sha256", "hash", "expected"}, rel)
                        stack.append(v)
                elif isinstance(node, list):
                    stack.extend(node)

    def test_the_check_runs_on_the_repository(self):
        findings, notes, _ = cb.run(REPO)
        self.assertFalse([f for f in findings if f.kind in ("PICTURES", "CONFIG")], "configuration must verify")


if __name__ == "__main__":
    unittest.main()
