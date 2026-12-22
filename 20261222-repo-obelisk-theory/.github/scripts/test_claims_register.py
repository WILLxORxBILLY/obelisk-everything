"""Tests for the claims register builder, not the Obelisk model."""

import io
import json
import shutil
import subprocess
import tempfile
import unittest
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path
from unittest import mock

import claims_register as cr

INPUTS = [
    cr.CP_PATH,
    cr.RULES_PATH,
    cr.SOURCE_MAP_PATH,
    cr.APPROVALS_PATH,
    cr.BINDINGS_PATH,
    cr.COMPARISON_PATH,
    cr.THEORY_PATH,
    cr.CLAIM_MAP_PATH,
    cr.REGISTER_PATH,
    cr.REFUSED_PATH,  # tracker #214, review finding 2: generated with the register
    cr.LEDGER_PATH,  # tracker #219, GR3 finding 6: a new approval names its ledger row
]
RECORD_TREES = [
    # All experiments, grouped by kind (Will #hermes 1561122414270877767).
    "../experiments/register",
    "../experiments/runs",
    "theory/conjectures",
    "theory/changes",
]

HYPOTHESIS = """# H-900 test

```text
id: H-900
status: proposed
kind: hypothesis
aliases: []
from: [C-900]
needs: []
rivals: []
tested-in: []
corroboration: {severe-tests: 0, periods: 0, contexts: 0}
```

## Statement

A constructed fixture statement.
"""


def run(root, *argv):
    out, err = io.StringIO(), io.StringIO()
    with redirect_stdout(out), redirect_stderr(err):
        code = cr.main(list(argv), root=root)
    return code, out.getvalue(), err.getvalue()


class RepositoryRegisterTests(unittest.TestCase):
    def test_committed_register_is_current(self):
        code, out, err = run(cr.OBELISK, "check")
        self.assertEqual(code, 0, err)
        self.assertIn("PASS", out)

    def test_every_approved_row_quotes_its_approval_verbatim(self):
        approvals = cr.Approvals.load(cr.OBELISK)
        rows = cr.load_register(cr.OBELISK)
        self.assertTrue(rows)
        for row in rows:
            if row["status"] == "approved" or (row["status"] == "retired" and "approval" in row):
                verbatim = cr.collapse(approvals.rows[row["approval"]["key"]]["verbatim"])
                self.assertIn(cr.collapse(row["approval"]["quote"]), verbatim, row["id"])
            else:
                self.assertNotIn("approval", row, row["id"])
                self.assertIn("source", row, row["id"])

    def test_every_claim_map_id_has_a_row_or_a_reason(self):
        claim_map = json.loads(cr.read(cr.CLAIM_MAP_PATH))
        bindings = json.loads(cr.read(cr.BINDINGS_PATH))
        ids = {row["id"] for row in cr.load_register(cr.OBELISK)}
        for claim in claim_map["claims"]:
            self.assertTrue(claim["id"] in ids or "reason" in bindings["claim_map"][claim["id"]], claim["id"])

    def test_record_row_carries_its_claim_map_ids(self):
        rows = {row["key"]: row for row in cr.load_register(cr.OBELISK)}
        self.assertEqual(
            rows["record:C-008"]["claim_map"],
            ["e7a-gap-distance", "e7c-room-hemisphere-slices", "e7d-cone-dual-slope"],
        )
        self.assertIn({"path": "theory/proofs/lean/Obelisk/Consequences.lean"}, rows["record:C-008"]["locations"])


class FixtureTests(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        # Same depth as oversight/obelisk, so ../canonicle stays inside the fixture.
        self.root = Path(self.directory.name) / "oversight" / "obelisk"
        for rel in INPUTS:
            target = self.root / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(cr.OBELISK / rel, target)
        for rel in RECORD_TREES:
            source = cr.OBELISK / rel
            if not source.exists():
                self.skipTest(
                    f"canonicle-era sibling layout absent: {rel} is not part of this repository")
            shutil.copytree(source, self.root / rel, dirs_exist_ok=True)

    def edit(self, rel, old, new):
        path = self.root / rel
        text = path.read_text(encoding="utf-8")
        self.assertIn(old, text)
        path.write_text(text.replace(old, new, 1), encoding="utf-8")

    def test_fixture_copy_passes(self):
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 0, err)

    def test_changed_carrier_makes_register_stale(self):
        self.edit(cr.CP_PATH, "The apex is A.", "The apex is A, changed.")
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("stale", err)

    def test_changed_claim_gets_new_id_and_old_id_retires(self):
        before = {r["id"]: r for r in cr.load_register(self.root)}
        self.edit(cr.CP_PATH, "The apex is A.", "The apex is A, changed.")
        code, _, err = run(self.root, "build")
        self.assertEqual(code, 0, err)
        after = {r["id"]: r for r in cr.load_register(self.root)}
        retired = [r for r in after.values() if r["status"] == "retired"
                   and before.get(r["id"], {}).get("status") != "retired"]
        self.assertEqual(len(retired), 1)
        self.assertEqual(retired[0]["statement"], "The apex is A.")
        new = set(after) - set(before)
        self.assertEqual(len(new), 1)
        numbers = [int(i[3:]) for i in before if i.startswith("CL-")]
        self.assertEqual(new.pop(), f"CL-{max(numbers) + 1:03d}")
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 0, err)

    def test_build_is_deterministic(self):
        first = (self.root / cr.REGISTER_PATH).read_text(encoding="utf-8")
        self.assertEqual(run(self.root, "build")[0], 0)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_text(encoding="utf-8"), first)

    def test_cp_proof_status_span_uses_w015_only_for_both_sentences(self):
        rows, errors = cr.build(self.root, cr.load_register(self.root))
        self.assertEqual(errors, [])
        actual = [r for r in rows if r['status'] != 'retired'
                  and any(c.get('path') == cr.CP_PATH and c.get('lines') == [102, 102]
                          for c in r.get('carriers', []))]
        expected = [
            ('The interior share is never a reading. It does not enter L3, V or the State Law. '
             'It is not called compatibility.', 'INTERIOR'),
            ('The circle-segment formula is proved for one expression at height below 1 with '
             'positive departure, and its sharp Lipschitz bound in relative departure ρ ≥ 0 is proved. '
             'Adoption into the general theory remains separate and unruled.', 'W-015'),
            ('The meaning of the 45° angles remains open. Each application declares content identity '
             'across records. The outer state space still contains the cone. A remains the apex '
             'and is not computed from the expressions.', 'INTERIOR'),
        ]
        self.assertEqual([(r['statement'], r['approval']['key']) for r in actual], expected)
        paragraph = (self.root / cr.CP_PATH).read_text().splitlines()[101]
        self.assertEqual(' '.join(r['statement'] for r in actual), paragraph)
        self.assertEqual(actual[1]['approval']['basis'], 'exact carrier span binding')

    def test_unmatched_cp_span_fails_without_rewriting_register(self):
        path = self.root / cr.BINDINGS_PATH
        bindings = json.loads(path.read_text())
        bindings['cp_span_approvals'] = [{
            'section': '2a. The interior accounted from expressions',
            'text': 'This exact approval span does not exist in the carrier.',
            'approval': 'W-015',
        }]
        path.write_text(json.dumps(bindings))
        before = (self.root / cr.REGISTER_PATH).read_bytes()
        for command in ('build', 'check'):
            with self.subTest(command=command):
                code, _, err = run(self.root, command)
                self.assertEqual(code, 1, err)
                self.assertIn('cp_span_approvals[0]', err)
                self.assertIn('matched 0 times', err)
                self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), before)

    def test_cp_span_carrier_drift_and_duplicate_match_fail_closed(self):
        path = self.root / cr.CP_PATH
        original = path.read_text()
        span = json.loads((self.root / cr.BINDINGS_PATH).read_text())['cp_span_approvals'][0]['text']
        before = (self.root / cr.REGISTER_PATH).read_bytes()
        mutations = [
            (span.replace('formula is proved', 'formula was proved'), 'matched 0 times'),
            (span.replace('separate and unruled', 'settled'), 'matched 0 times'),
            (span + ' ' + span, 'matched 2 times'),
        ]
        for replacement, message in mutations:
            with self.subTest(replacement=replacement):
                path.write_text(original.replace(span, replacement))
                for command in ('build', 'check'):
                    code, _, err = run(self.root, command)
                    self.assertEqual(code, 1, err)
                    self.assertIn(message, err)
                    self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), before)

    def test_invalid_cp_span_bindings_fail_closed(self):
        path = self.root / cr.BINDINGS_PATH
        original = json.loads(path.read_text())
        binding = original['cp_span_approvals'][0]
        before = (self.root / cr.REGISTER_PATH).read_bytes()
        cases = [
            ([dict(binding, text='')], 'nonempty strings'),
            ([dict(binding, section='Missing section')], 'matched 0 times'),
            ([dict(binding, approval='W-999')], 'unknown explicit approval W-999'),
            ([binding, dict(binding)], 'overlaps another approval span'),
        ]
        for spans, message in cases:
            with self.subTest(message=message):
                path.write_text(json.dumps(dict(original, cp_span_approvals=spans)))
                code, _, err = run(self.root, 'build')
                self.assertEqual(code, 1, err)
                self.assertIn(message, err)
                self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), before)

    def test_line_only_ref_to_split_cp_block_is_rejected(self):
        path = self.root / cr.BINDINGS_PATH
        bindings = json.loads(path.read_text())
        bindings['claim_map']['circle-segment']['bound_to'] = ['CP L102']
        path.write_text(json.dumps(bindings))
        before = (self.root / cr.REGISTER_PATH).read_bytes()
        code, _, err = run(self.root, 'build')
        self.assertEqual(code, 1, err)
        # tracker #214: every line ref is refused now, ambiguous or not (this class skips while ../experiments is absent).
        self.assertIn("'CP L102' names a line number", err)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), before)

    def test_section_without_approval_binding_fails(self):
        self.edit(cr.BINDINGS_PATH, '"5. Work, energy, and residual": "S30",', "")
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("no section approval binding", err)

    def test_claim_map_id_without_binding_fails(self):
        path = self.root / cr.CLAIM_MAP_PATH
        data = json.loads(path.read_text(encoding="utf-8"))
        data["claims"].append({"id": "new-claim", "status": "proved", "summary": "x", "declarations": []})
        path.write_text(json.dumps(data), encoding="utf-8")
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("new-claim has no row binding and no stated reason", err)

    def test_unknown_explicit_rules_approval_is_rejected(self):
        path = self.root / cr.RULES_PATH
        text = path.read_text(encoding="utf-8")
        original = next(line for line in text.splitlines()
                        if line.startswith('- **The circle-segment formula f**'))
        path.write_text(text.replace(original, original + " [W-999]"), encoding="utf-8")
        errors = cr.build(self.root, cr.load_register(self.root))[1]
        self.assertTrue(any("unknown explicit approval W-999" in e for e in errors), errors)

    def test_quote_must_be_verbatim(self):
        path = self.root / cr.APPROVALS_PATH
        rows = [json.loads(l) for l in path.read_text(encoding="utf-8").splitlines()]
        for row in rows:
            if row["key"] == "S30":
                row["verbatim"] = "Something else entirely."
        path.write_text(cr.render(rows), encoding="utf-8")
        errors = cr.build(self.root, cr.load_register(self.root))[1]
        self.assertFalse(any("not verbatim" in e for e in errors), errors)
        rows_built = cr.build(self.root, cr.load_register(self.root))[0]
        quotes = [r["approval"]["quote"] for r in rows_built if r.get("approval", {}).get("key") == "S30"]
        self.assertTrue(quotes)
        self.assertTrue(all(q == "Something else entirely." for q in quotes))
        stale = [dict(r) for r in rows_built]
        approvals = cr.Approvals.load(self.root)
        errors = []
        for row in stale:
            if row.get("approval", {}).get("key") == "S30":
                row["approval"] = dict(row["approval"], quote="Section 5 is accurate.")
                cr.check_quote(row, approvals, errors)
        self.assertTrue(errors)

    def test_record_header_index_links_and_reuse(self):
        folder = self.root / "../experiments/register/hypotheses"
        (folder / "H-900-test.md").write_text(HYPOTHESIS, encoding="utf-8")
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("from link C-900 does not resolve", err)
        self.assertIn("H-900 missing from index", err)
        (folder / "H-900-test.md").write_text(HYPOTHESIS.replace("from: [C-900]", "from: []"), encoding="utf-8")
        self.edit("../experiments/register/hypotheses/README.md", "|---|---|---|---|---|\n", "|---|---|---|---|---|\n| H-900 | test | proposed | | |\n")
        self.assertEqual(run(self.root, "build")[0], 0)
        row = next(r for r in cr.load_register(self.root) if r["id"] == "H-900")
        self.assertEqual(row["status"], "unapproved")
        self.assertEqual(row["statement"], "A constructed fixture statement.")
        (folder / "H-900-test.md").unlink()
        self.assertEqual(run(self.root, "build")[0], 0)
        row = next(r for r in cr.load_register(self.root) if r["id"] == "H-900")
        self.assertEqual(row["status"], "retired")
        (folder / "H-900-other.md").write_text(HYPOTHESIS.replace("from: [C-900]", "from: []"), encoding="utf-8")
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("retired in the register and cannot be reused", err)

    def add_ruling(self, key, order, target):
        path = self.root / cr.APPROVALS_PATH
        row = {"key": key, "order": order, "date": "2026-10-15", "topic": "fixture", "source": {"session": "s"}, "binding": "fixture", "verbatim": f"{key} fixture answer", "rules_on": target}
        path.write_text(path.read_text(encoding="utf-8") + cr.render([row]), encoding="utf-8")

    def test_session_rulings_approve_reject_revise(self):
        unapproved = [r["id"] for r in cr.load_register(self.root) if r["status"] == "unapproved"][:3]
        self.add_ruling("W-901", 9001, {"id": unapproved[0], "ruling": "approve"})
        self.add_ruling("W-902", 9002, {"id": unapproved[1], "ruling": "reject"})
        self.add_ruling("W-903", 9003, {"id": unapproved[2], "ruling": "revise", "wording": "Fixture wording."})
        code, _, err = run(self.root, "build")
        self.assertEqual(code, 0, err)
        rows = {r["id"]: r for r in cr.load_register(self.root)}
        self.assertEqual(rows[unapproved[0]]["status"], "approved")
        self.assertEqual(rows[unapproved[0]]["approval"]["quote"], "W-901 fixture answer")
        self.assertEqual(rows[unapproved[1]]["status"], "rejected")
        self.assertNotIn("approval", rows[unapproved[1]])
        self.assertEqual(rows[unapproved[2]]["statement"], "Fixture wording.")
        self.assertIn("revised_from", rows[unapproved[2]])
        self.assertEqual(run(self.root, "check")[0], 0)
        # A later ruling on the same id governs (K1).
        self.add_ruling("W-904", 9004, {"id": unapproved[1], "ruling": "approve"})
        self.assertEqual(run(self.root, "build")[0], 0)
        row = next(r for r in cr.load_register(self.root) if r["id"] == unapproved[1])
        self.assertEqual((row["status"], row["approval"]["key"]), ("approved", "W-904"))

    def test_session_ruling_on_unknown_id_fails(self):
        self.add_ruling("W-905", 9005, {"id": "CL-999", "ruling": "approve"})
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("rules on unknown or retired id", err)

    def test_missing_header_field_fails(self):
        folder = self.root / "../experiments/register/hypotheses"
        (folder / "H-902-bad.md").write_text(HYPOTHESIS.replace("H-900", "H-902").replace("rivals: []\n", ""), encoding="utf-8")
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("missing header field rivals", err)


class ParserTests(unittest.TestCase):
    def test_key_line_applies_to_preceding_unkeyed_blocks_only(self):
        text = "## 4. X\n\nA first claim.\n\nKeyed claim. [S45]\n\n- a bullet\n\n- another\n\n[S44]\n\n**State Law**\n\nLaw text.\n\n[S28; S41]\n"
        blocks = cr.cp_blocks(text)
        keys = {b.text: b.keys for b in blocks}
        self.assertEqual(keys["A first claim."], [])
        self.assertEqual(keys["Keyed claim."], ["S45"])
        self.assertEqual(keys["a bullet"], ["S44"])
        self.assertEqual(keys["another"], ["S44"])
        self.assertEqual(keys["Law text."], ["S28", "S41"])

    def test_colon_block_merges_with_next(self):
        blocks = cr.cp_blocks("## 4. X\n\nThe product is:\n\n`V = L2 × L3`\n")
        self.assertEqual([b.text for b in blocks], ["The product is:\n`V = L2 × L3`"])

    def test_multiline_rules_claim_spans_its_whole_text(self):
        text = cr.read(cr.RULES_PATH)
        lines = text.splitlines()
        multiline = [c for c in cr.rules_claims(text) if "\n" in c["statement"]]
        self.assertIn("RULES C outcome", [c["ref"] for c in multiline])
        for claim in multiline:
            self.assertEqual("\n".join(lines[claim["line"] - 1 : claim["end"]]), claim["statement"], claim["ref"])

    def test_ranges_expand(self):
        self.assertEqual(cr.cited_keys("x [C01–C03; S25–S26]"), ["S25", "S26", "C01", "C02", "C03"])

    # tracker #211 (P3): a paragraph is registered one tagged segment at a time.

    def test_inline_tags_split_a_paragraph_into_tagged_segments(self):
        blocks = cr.cp_blocks("## 2. X\n\n- Approved words. [S49] A later sentence. [W-020]\n\nOne tag only. [S40]\n")
        self.assertEqual([(b.text, b.keys, b.start, b.end, b.segment, b.segments, b.untagged_tail) for b in blocks],
                         [("Approved words.", ["S49"], 3, 3, 1, 2, False),
                          ("A later sentence.", ["W-020"], 3, 3, 2, 2, False),
                          ("One tag only.", ["S40"], 5, 5, 1, 1, False)])

    def test_untagged_tail_is_marked_and_its_citations_reach_the_segments_before_it(self):
        blocks = cr.cp_blocks("## 2. X\n\nAgents may nest. [S48] Since W-054, it is open (W-054; W-050).\n")
        self.assertEqual([b.text for b in blocks], ["Agents may nest.", "Since W-054, it is open (W-054; W-050)."])
        self.assertEqual([b.untagged_tail for b in blocks], [False, True])
        self.assertEqual(blocks[0].tail_refs, ["W-054", "W-050"])

    def test_markdown_link_is_not_a_ruling_tag(self):
        blocks = cr.cp_blocks("## 12. X\n\nThe rulings ([TC-020](changes/TC-020-x.md)) settle it. [W-029]\n")
        self.assertEqual(len(blocks), 1)
        self.assertEqual(blocks[0].keys, ["W-029"])

    def test_placeholder_tag_is_unresolved(self):
        placeholder = "[W-(key assigned in theory/APPROVALS.jsonl)]"
        blocks = cr.cp_blocks(f"## X\n\nHe answered. {placeholder}\n\nHe answered. [W-097]\n")
        self.assertEqual([b.unresolved for b in blocks], [[placeholder], []])

    def test_inserted_span_needs_one_insertion_citing_a_change_or_ruling(self):
        recorded = "A13 (the apex is reserved for A); S41 (nothing computes A)."
        amended = "A13 (the apex is reserved for A; narrowed for cells by TC-020, W-020); S41 (nothing computes A)."
        self.assertEqual(cr.inserted_span(recorded, amended), "; narrowed for cells by TC-020, W-020")
        self.assertEqual(cr.inserted_span("Words.", "Words. For cells (TC-020): more."), " For cells (TC-020): more.")
        self.assertIsNone(cr.inserted_span("Words.", "Words. A plain addition."))        # cites nothing
        self.assertIsNone(cr.inserted_span("Words here.", "Other words here (TC-020)."))  # not one insertion
        self.assertIsNone(cr.inserted_span("Words.", "Words."))

    # tracker #214: positions carried through unchanged lines, and bindings that quote words.

    def test_line_map_follows_the_unchanged_lines(self):
        moved = cr.LineMap([(10, 13), (20, 23), (30, 31)], last=50)
        self.assertEqual(list(moved.lines(10)), [13])                 # an unchanged line
        self.assertEqual(list(moved.lines(15)), [18])                 # both neighbours moved by 3
        self.assertEqual(list(moved.lines(25)), list(range(24, 31)))  # neighbours moved by 3 and 1: anywhere between
        self.assertEqual(list(moved.lines(40)), list(range(32, 51)))  # after the last unchanged line
        self.assertEqual(moved.exact(15), 18)
        self.assertIsNone(moved.exact(25))
        self.assertEqual(list(cr.LineMap([], last=10).lines(7)), [7])  # nothing to go by: lines do not move
        self.assertEqual(cr.longest_increasing([(1, 1), (2, 50), (3, 3), (4, 4)]),  # a moved paragraph is dropped
                         [(1, 1), (3, 3), (4, 4)])

    def test_anchor_resolves_only_words_found_once(self):
        # tracker #214, review finding 3: an anchor quotes the first words of the block it binds; words further in do
        # not bind (a reworded claim's binding would otherwise move to another block holding the same words).
        entries = [(CP, "1. X", "Alpha beta gamma.", "k1"), (CP, "1. X", "Delta alpha beta.", "k2"),
                   (CP, "1. X", "Alpha beta delta.", "k4"), (RULES, "RULES A1", "Alpha beta gamma.", "k3")]
        self.assertEqual(cr.resolve_anchor({"path": CP, "text": "Alpha beta gamma"}, entries), ("k1", None))
        self.assertEqual(cr.resolve_anchor({"path": CP, "text": "Alpha beta\n   gamma"}, entries), ("k1", None))
        self.assertEqual(cr.resolve_anchor({"path": RULES, "text": "Alpha beta"}, entries), ("k3", None))
        self.assertEqual(cr.resolve_anchor({"path": CP, "text": "Delta"}, entries), ("k2", None))
        self.assertIn("ambiguous", cr.resolve_anchor({"path": CP, "text": "Alpha beta"}, entries)[1])
        self.assertIn("is not in", cr.resolve_anchor({"path": CP, "text": "beta gamma"}, entries)[1])  # not at a start
        self.assertIn("is not in", cr.resolve_anchor({"path": CP, "text": "omega"}, entries)[1])
        self.assertIn("is not in", cr.resolve_anchor({"path": CP, "section": "2. Y", "text": "Alpha beta gamma"},
                                                     entries)[1])
        self.assertIn("not an anchor", cr.resolve_anchor({"path": CP}, entries)[1])


# ---------------------------------------------------------------- check --statements (tracker #57)
#
# tracker #214 (agent-written; ratchet for the head session b7231f99, 2026-11-13): the hand-kept pins that stood here
# (KNOWN_REGISTER_SHA256, KNOWN_COMMITTED_MAP, KNOWN_REBUILD_MAP, KNOWN_ENTRIES, KNOWN_AMENDMENTS, re-pinned by hand
# after every approved edit since tracker #57; their history is in git and in the run records they cite) are gone. The
# same editor re-pinned them in the same commit, so they caught nothing that the diff of theory/CLAIMS.jsonl does not
# show. The tests below check what is true of the register itself: it is its own rebuild (plain check passes), the
# only statement differences are the refused lines, each refused by a named rule, the amended lines bind to their
# rows, and every line is found by its words, so text added above it moves nothing here.
IN_REPO_RECORD_TREES = ["theory/conjectures", "theory/changes"]
_TRACKED = []


def copy_record_tree(rel, destination):
    """tracker #214: copy the files of ``rel`` that git tracks (staged ones included), which is what the checker reads
    in the repository. A scratch copy is outside any repository, so the checker reads every file there; copying only
    the tracked ones keeps an untracked draft in the working copy out of the copy, as it is out of the check. When git
    cannot say what it tracks, the whole folder, as before."""
    if not _TRACKED:
        _TRACKED.append(cr.tracked_files(cr.OBELISK))
    tracked = _TRACKED[0]
    if tracked is None:
        shutil.copytree(cr.OBELISK / rel, destination / rel)
        return
    (destination / rel).mkdir(parents=True, exist_ok=True)
    prefix = rel.rstrip("/") + "/"
    for name in sorted(tracked):
        if name.startswith(prefix) and (cr.OBELISK / name).is_file():
            (destination / name).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(cr.OBELISK / name, destination / name)


def statement_result(root, guard=True):
    committed = cr.load_register(root)
    refused, amended = [], []
    rows, errors = cr.build(root, committed, refused=refused, guard=guard, amended=amended)
    result = cr.compare_statements(committed, rows, refused)
    result["amended"] = amended
    return result, cr.difference_entries(result, committed, rows), committed, rows, errors


CP, RULES = cr.CP_PATH, cr.RULES_PATH


def carrier_line(path, start, root=None):
    """The one line of a carrier that starts with ``start``. Tests find lines by their words, since line numbers move
    when the text grows (tracker #212, #214)."""
    lines = cr.read(path, root or cr.OBELISK).splitlines()
    found = [n for n, line in enumerate(lines, 1) if line.startswith(start)]
    assert len(found) == 1, (path, start, found)
    return found[0]


def cp_line(start, root=None):
    return carrier_line(CP, start, root)


def rules_line(start, root=None):
    return carrier_line(RULES, start, root)


def rules_label(start, root=None):
    return f"{RULES}:{rules_line(start, root)}"


# tracker #211 (P3): every line a rebuild refuses, by the explicit rule that refuses it. tracker #214: each RULES.md line
# is named by the words it starts with, not by its number.
# tracker #224: the thirteen refused RULES lines (A10, D9 and D10 with their dated notes; T27 to T32, the Models and
# Condition notes of E3; E5's locus note) left RULES.md with section E and its dated notes under TC-046 (part B), kept
# word for word in theory/history/; no carrier holds them, so no rebuild refuses them, and the refused set is the six
# CURRENT-POSITION entries below. Until then these were:
#   REFUSED_HAND_RETIRED = {"| A10 |": "CL-101", "| D9 |": "CL-119", "| D10 |": "CL-120", "| T27 |": "CL-168",
#       "| T28 |": "CL-169", "| T29 |": "CL-170", "| T30 |": "CL-171", "| T31 |": "CL-172", "| T32 |": "CL-173",
#       "**Models**": "CL-167"}; REFUSED_WITHDRAWN = {"| A10 |"};
#   REFUSED_DATED_NOTE = {"**Condition for every row:**", "**Locus note, 2026-10-22"}
REFUSED_HAND_RETIRED: dict = {}  # the line keeps the words of a row the register retired by hand (tracker #68, L3)
REFUSED_WITHDRAWN: set = set()
REFUSED_DATED_NOTE: set = set()


def refused_lines():
    """label -> rule, every line found by the words it starts with."""
    # tracker #219: TC-044 (W-105) reworded the agent line; found by its current words.
    agent, nest = (cp_line("- an agent is whatever drives what is expressed across cells"),
                   cp_line("Agents may contain smaller agents."))
    explanation, rulings = cp_line("The earlier approved explanation is"), cp_line("The cell rulings of 2026-10-22")
    space = cp_line("The geometric state space surrounds the cone")
    labels = {f"{CP}:{agent}": "held", f"{CP}:{rulings}": "later ruling"}
    for line in (agent, nest, explanation, space):
        labels[f"{CP}:{line}#2"] = "untagged tail"
    for start in set(REFUSED_HAND_RETIRED) | REFUSED_WITHDRAWN | REFUSED_DATED_NOTE:
        labels[rules_label(start)] = "rules"
    return labels


# The eight rows a rebuild retired before tracker #211 because their line had later text appended: each binds again.
FORMERLY_GONE = ("CL-007", "CL-012", "CL-039", "CL-104", "CL-178", "CL-179", "CL-195", "CL-198")


def sha256(path):
    return cr.hashlib.sha256(path.read_bytes()).hexdigest()


def insert_after(path, start, new_lines):
    """Insert ``new_lines`` after the one line of ``path`` that starts with ``start`` (tracker #214)."""
    lines = path.read_text(encoding="utf-8").split("\n")
    found = [i for i, line in enumerate(lines) if line.startswith(start)]
    assert len(found) == 1, (path, start, found)
    lines[found[0] + 1:found[0] + 1] = new_lines
    path.write_text("\n".join(lines), encoding="utf-8")


GIT = ["git", "-c", "user.name=fixture", "-c", "user.email=fixture@example.invalid", "-c", "commit.gpgsign=false"]


def git(root, *args):
    return subprocess.run([*GIT, "-C", str(root), *args], check=True, capture_output=True, text=True).stdout


def git_scratch(root):
    """tracker #214, review finding 1: make a scratch copy a git repository whose main branch holds it as it is, with a
    work branch checked out, so plain `check` and `build` can compare the register with its history."""
    if (root / ".git").exists():  # tracker #219, GR3 finding 8: every scratch copy is already one (scratch_copy)
        return root
    git(root, "init", "-q", "-b", "main")
    git(root, "add", "-A")
    git(root, "commit", "-q", "-m", "base")
    git(root, "checkout", "-q", "-b", "work")
    return root


def history_lines(text):
    return [line for line in text.splitlines() if line.startswith(cr.HISTORY_PREFIX)]


NEW_KEY, NEW_TC = "W-900", "TC-900"


def new_approval(root, *quotes, key=NEW_KEY, tc=NEW_TC):
    """tracker #219 (GR2): what a legitimate change to approved words carries, in a scratch repository: a NEW approval
    row (``key``, absent at the base) citing a NEW change record (``tc``, a file the work branch adds and stages), which
    names the approval and quotes ``quotes``. Called again, it only adds the quotes to the record. Returns the record."""
    record = root / "theory/changes" / f"{tc}-fixture.md"
    if not record.exists():
        # tracker #219, GR3 finding 6: the new approval names its ledger row, whose quotes hold its verbatim.
        ledger_id = f"dec-fixture-{key.lower()}"
        row = {"key": key, "date": "2026-11-14", "order": 9000, "kind": "theory",
               "topic": "A fixture approval (tracker #219).", "verbatim": "Yes, apply it.", "tc": tc,
               "input": f"typed, in a fixture; ledger {cr.LEDGER_PATH} {ledger_id}",
               "source": {"platform": "fixture"}}
        with (root / cr.APPROVALS_PATH).open("a", encoding="utf-8") as handle:
            handle.write(json.dumps(row, ensure_ascii=False) + "\n")
        with (root / cr.LEDGER_PATH).open("a", encoding="utf-8") as handle:
            handle.write(json.dumps({"id": ledger_id, "kind": "owner_approval", "quotes": ["Yes, apply it."],
                                     "statement": "A fixture ledger row (tracker #219)."}) + "\n")
        record.write_text(f"# {tc} A fixture change record (tracker #219)\n\n```text\nid: {tc}\nstatus: applied\nfrom: []\n"
                          f"touches: [CURRENT-POSITION.md]\nlevel: core\nruling: {key}\ntracker: #219\n```\n\n"
                          f"Applied under {key}. The words, old and new:\n", encoding="utf-8")
        with (root / "theory/changes/README.md").open("a", encoding="utf-8") as handle:
            handle.write(f"| {tc} | A fixture change record | applied | | | | {key} |\n")
    with record.open("a", encoding="utf-8") as handle:
        handle.writelines(f"\n- \"{quote}\"\n" for quote in quotes)
    if (root / ".git").exists():
        git(root, "add", "-A", "theory/changes", cr.APPROVALS_PATH, cr.LEDGER_PATH)
    return record


def change_record(root, tc, ruling, ids, *lines):
    """tracker #224: a NEW change record ``tc`` (a file the work branch adds and stages, listed in the index) applied
    under ``ruling`` (an approval that may predate the base), naming the register rows ``ids`` it retires. Called
    again, it only adds ``lines``. Returns the record."""
    record = root / "theory/changes" / f"{tc}-fixture-retirement.md"
    if not record.exists():
        record.write_text(f"# {tc} A fixture retirement (tracker #224)\n\n```text\nid: {tc}\nstatus: applied\nfrom: []\n"
                          f"touches: [RULES.md, CURRENT-POSITION.md]\nlevel: core\nruling: {ruling}\ntracker: #224\n"
                          f"```\n\nApplied under {ruling}. The rows it retires, their words moved to history:\n"
                          + "".join(f"\n- {rid}" for rid in ids) + "\n", encoding="utf-8")
        with (root / "theory/changes/README.md").open("a", encoding="utf-8") as handle:
            handle.write(f"| {tc} | A fixture retirement | applied | | | | {ruling} |\n")
    if lines:
        with record.open("a", encoding="utf-8") as handle:
            handle.writelines(f"\n{line}\n" for line in lines)
    if (root / ".git").exists():
        git(root, "add", "-A", "theory/changes")
    return record


def fixture_on_main(root, *lines, after="- any driving law (S27);", path=None):
    """tracker #224 (the head's item 5): give a scratch repository approved words of its own, so a test does not depend
    on a line of the live tree. Each of ``lines`` is inserted into RULES.md section A after ``after`` (a bullet there is
    an approved row under S52, "formal encoding: what is left out"), the register is rebuilt with the builder function
    (not `make pins`, which would judge the fixture as new), and the result is committed on main, with the work branch
    moved to it."""
    path = root / (path or RULES)
    insert_after(path, after, list(lines))
    rows, errors = cr.build(root, cr.load_register(root), refused=(refused := []), committed=None)
    assert not errors, errors
    (root / cr.REGISTER_PATH).write_text(cr.render(rows), encoding="utf-8")
    (root / cr.REFUSED_PATH).write_text(cr.render_refused(refused, cr.refused_state(
        root, cr.register_history(root), refused)[2].provenance), encoding="utf-8")
    git(root, "add", "-A")
    git(root, "commit", "-qm", "fixture words on main")
    git(root, "branch", "-f", "main", "HEAD")
    return root


def scratch_copy(directory):
    root = Path(directory) / "repo"
    for rel in INPUTS:
        (root / rel).parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(cr.OBELISK / rel, root / rel)
    for rel in IN_REPO_RECORD_TREES:
        copy_record_tree(rel, root)
    # tracker #219, GR3 finding 8: the register checks stop where git cannot say what the base is, so every scratch copy
    # is a git repository whose main branch holds it as copied, with a work branch checked out.
    return git_scratch(root)


class StatementCheckRepositoryTests(unittest.TestCase):
    def test_current_repository_differs_from_its_rebuild_only_by_refused_lines(self):
        # tracker #214: replaces test_current_repository_matches_the_pinned_snapshot, which compared hand-kept pins.
        result, entries, committed, rebuilt, errors = statement_result(cr.OBELISK)
        self.assertEqual(errors, [])
        self.assertLessEqual({e[0] for e in entries}, {"refused"}, "a difference other than a refused line")
        self.assertEqual(sorted(e[1] for e in entries), sorted(result["refused"]))
        self.assertEqual(cr.map_sha(committed), cr.map_sha(rebuilt), "the register is not its own rebuild")
        old, new = {r["id"]: r for r in committed}, {r["id"]: r for r in rebuilt}
        for amendment in result["amended"]:  # each amended line binds to a live row, whose recorded words it keeps
            self.assertIn(old[amendment["id"]]["status"], cr.LIVE, amendment)
            self.assertEqual(cr.compared(new[amendment["id"]]), cr.compared(old[amendment["id"]]), amendment)
        self.assertEqual(result["pointer"], list(cr.POINTER_ROWS))
        self.assertTrue({"tc_applied", "tc_note"} <= set(result["hand_added"]) <= set(cr.HAND_ADDED_FIELDS))
        self.assertEqual(result["undeclared"], {})
        self.assertEqual(result["fields"], {}, "a builder field differs between the register and its rebuild")

    def test_no_binding_names_a_line(self):
        # tracker #214: every binding quotes the words it binds; none names a line number, which moves.
        bindings = json.loads(cr.read(cr.BINDINGS_PATH))
        for cid, binding in bindings["claim_map"].items():
            for ref in binding.get("bound_to", []):
                if isinstance(ref, str):
                    self.assertIsNone(cr.LINE_NUMBERED_REF.match(ref), (cid, ref))
                else:
                    self.assertLessEqual(set(ref), {"path", "section", "text"}, (cid, ref))
                    self.assertTrue(ref.get("text"), (cid, ref))
        for succession in bindings["claim_successions"]:
            self.assertNotIn("to_line", succession)
            self.assertTrue(succession.get("to_text"), succession)
        for extra in bindings["unapproved_editorial"]:
            self.assertNotIn("lines", extra)
            self.assertTrue(extra.get("text"), extra)
        for extra in bindings["approval_text"]:
            self.assertTrue(all(isinstance(location, dict) for location in extra.get("locations", [])), extra)

    def test_statement_check_never_changes_the_committed_register(self):
        result, entries, committed, _, _ = statement_result(cr.OBELISK)
        path = cr.OBELISK / cr.REGISTER_PATH
        before_bytes, before = path.read_bytes(), sha256(path)
        code, out, err = run(cr.OBELISK, "check", "--statements")
        self.assertEqual(code, cr.EXIT_DIFFER if entries else cr.EXIT_PASS, err)
        self.assertEqual(path.read_bytes(), before_bytes)
        self.assertIn(f"sha256 {before}", out)
        self.assertIn(f"register sha256 after: {before} (unchanged)", out)
        scratch = next(l for l in out.splitlines() if l.startswith("rebuild "))
        scratch = Path(scratch.split()[1].rstrip(":"))
        self.assertFalse(scratch.exists())
        self.assertFalse(scratch.resolve().is_relative_to(cr.OBELISK.resolve()))
        if entries:
            self.assertIn(f"FAIL: {len(entries)} differences", out)
        self.assertIn(f"committed map sha256: {cr.map_sha(committed)}", out)
        self.assertIn(f"amendments sha256: {cr.sha256_text(json.dumps(cr.amendment_entries(result['amended'])))}", out)

    def test_plain_check_passes_and_never_writes(self):
        # tracker #211 (P3): replaces test_plain_check_behaviour_unchanged, which pinned plain check's "stale".
        path = cr.OBELISK / cr.REGISTER_PATH
        before = path.read_bytes()
        code, out, err = run(cr.OBELISK, "check")
        self.assertEqual(code, 0, err)
        self.assertIn("PASS: claims register current", out)
        self.assertEqual(path.read_bytes(), before)

    def test_scratch_rebuild_refuses_the_noted_lines(self):
        # tracker #211 (P3): every refused line is refused by a named rule, and nothing else differs.
        result, _, committed, rebuilt, errors = statement_result(cr.OBELISK)
        self.assertEqual(errors, [])
        refused = result["refused_rows"]
        expected = refused_lines()
        # tracker #224: exterior-links was refused with its E3 lines; with them gone its binding is a reason, and the
        # register keeps it retired as recorded.
        self.assertEqual(set(refused), set(expected))
        self.assertEqual({k for k, e in refused.items() if e["kind"] == "claim-map"}, set())
        for label, rule in expected.items():
            reasons = refused[label]["reasons"]
            with self.subTest(label=label, rule=rule):
                if rule == "untagged tail":
                    self.assertIn("untagged tail: text after its paragraph's last ruling tag, with no tag of its own",
                                  reasons)
                elif rule == "held":
                    self.assertTrue(any(r.startswith("its paragraph ends in an untagged note citing W-054, W-050, "
                                                     "later than its approval S54") for r in reasons), reasons)
                elif rule == "later ruling":
                    self.assertIn("W- tag: W-054, W-055, W-090", reasons)  # tracker #219: TC-044 cites W-090
        for start, rid in REFUSED_HAND_RETIRED.items():
            self.assertIn(f"contains the statement of {rid}, which the register retired by hand",
                          refused[rules_label(start)]["reasons"])
        for start in REFUSED_WITHDRAWN:
            self.assertIn("dated-note word: WITHDRAWN, Formerly", refused[rules_label(start)]["reasons"])
        for start in REFUSED_DATED_NOTE:
            self.assertTrue(any(r.startswith("change-record reference: TC-020")
                                for r in refused[rules_label(start)]["reasons"]), start)
        for category in ("statement", "status", "approval", "gone", "returned", "added", "duplicate", "pointer_missing"):
            self.assertEqual(result[category], [], category)
        # No live rebuilt row carries a refused text.
        refused_keys = {e["row"]["key"] for e in refused.values()}
        self.assertEqual(refused_keys & {r["key"] for r in rebuilt if r["status"] in cr.LIVE}, set())
        agent = f"{CP}:{cp_line('- an agent is whatever drives what is expressed across cells')}"  # TC-044's words
        self.assertEqual(refused[agent]["held_successions"], ["CL-011", "CL-184"])
        self.assertEqual(sorted(refused[agent]["skipped_rulings"]), ["W-007 on CL-184", "W-008 on CL-011"])
        # Without the guard the same rebuild registers a row at every refused carrier line, and at no other: a new
        # row, or (RULES.md 145-148 and 150, whose text is unchanged) the hand-retired row brought back.
        _, _, _, unguarded, errors = statement_result(cr.OBELISK, guard=False)
        self.assertEqual(errors, [])
        old = {r["id"]: r for r in committed}
        new_at = {ref for r in unguarded if r["status"] in cr.LIVE
                  and (r["id"] not in old or old[r["id"]]["status"] == "retired") for ref in cr.carrier_refs(r)}
        self.assertEqual(new_at, {tuple(e["refs"][0]) for e in refused.values() if e["kind"] == "carrier"})

    def test_approved_words_bind_again_and_tagged_sentences_are_registered(self):
        # tracker #211 (P3): the eight rows the old builder would retire are live with their own statement, status
        # and approval; each tagged sentence after them is a row under its own tag.
        result, _, committed, rebuilt, errors = statement_result(cr.OBELISK)
        self.assertEqual(errors, [])
        old, new = {r["id"]: r for r in committed}, {r["id"]: r for r in rebuilt}
        # tracker #224: a row declared retired (CL-178 and CL-179 left RULES.md with section E under TC-046) is not
        # among them any more; the declarations are read from the bindings, not counted here.
        declared = {d["id"] for d in json.loads(cr.read(cr.BINDINGS_PATH)).get(cr.RETIREMENTS_KEY, [])}
        for rid in FORMERLY_GONE:
            if rid in declared:
                continue
            self.assertEqual(new[rid]["status"], "approved", rid)
            self.assertEqual(cr.compared(new[rid]), cr.compared(old[rid]), rid)
        amended = {(a["id"], a["field"]) for a in result["amended"]}
        self.assertLessEqual({(rid, "statement") for rid in ("CL-104", "CL-178", "CL-179") if rid not in declared},
                             amended)

        def keys_at(line):
            return sorted(r["approval"]["key"] for r in rebuilt if r["status"] == "approved" and r["kind"] == "carrier"
                          and (CP, line) in cr.carrier_refs(r))
        # tracker #214: lines 23 and 25 of 2026-11-13, found by their words.
        self.assertEqual(keys_at(cp_line('Will: "i\'m pretty sure that expression')), ["W-018", "W-093"])  # CL-005, W-093
        # tracker #219: TC-044 binds the line's first sentence to W-105 (cp_span_approvals; CL-215 succeeded by CL-245).
        self.assertEqual(keys_at(cp_line("A cell is located at a point outside the cone")), ["W-090", "W-105"])
        # tracker #212 (2026-11-13): lines 27 and 71 moved to 29 and 73 when TC-042 added a paragraph after line
        # 25; they are found by their text now, and TC-042's three tagged paragraphs are checked with the others.
        self.assertEqual(keys_at(cp_line("- expressions may sit exactly on the surface")), ["S49", "W-020"])  # CL-007, W-020
        self.assertEqual(keys_at(cp_line("- the residual space is the state space minus the cone")), ["S54", "W-029"])  # CL-195, W-029
        for start, key in (('Will: "No cylinder.', "W-092"), ('Will: "the angle test from A', "W-091"),
                           ("A reading belongs to its stretch", "W-038"),
                           # tracker #219: TC-044 (W-105) succeeded the rows of these four lines under W-105.
                           ('Will, 2026-11-11: "i think', "W-105"),
                           ("The theory itself does not say how what is expressed at cells changes.", "W-105"),
                           ('Will, 2026-11-10: "i want to err on the side of caution', "W-101"),
                           ('Will, 2026-11-10: "there is only the law', "W-100"),
                           ('Asked on 2026-11-13 "does the surface that receives', "W-105"),
                           # tracker #213 (2026-11-13): TC-043's paragraph in section 2 and its subsection's lines.
                           ("On 2026-11-13 Will asked, in a pasted block, that this enter", "W-104"),
                           ("On 2026-11-13 Will asked, in a pasted block, for proved results", "W-103"),
                           ("Items 1 to 3 are results about one instrument", "W-105"),
                           ("1. **The threshold is a range", "W-103"),
                           ("2. **A resting state with sending", "W-103"),
                           ("3. **Round the axis, hidden information", "W-103"),
                           ("Items 4 to 6 are in one flat slice", "W-103"),
                           ("4. **The mirror.**", "W-103"),
                           ("5. **Four 45° conditions", "W-103"),
                           ("6. **In one flat slice, hidden information", "W-103")):
            self.assertEqual(keys_at(cp_line(start)), [key], start)

    def test_build_reproduces_the_register_byte_for_byte(self):
        # tracker #211 (P3): hand fields, retired rows and the pointer rows survive a build; the refused lines stay
        # unregistered. Never against the repository: a scratch copy of the inputs.
        refused = statement_result(cr.OBELISK)[0]["refused"]
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            before = (root / cr.REGISTER_PATH).read_bytes()
            for _ in range(2):
                code, out, err = run(root, "build")
                self.assertEqual(code, 0, err)
                self.assertIn(f"{len(refused)} refused entries stay unregistered", out)
                self.assertEqual((root / cr.REGISTER_PATH).read_bytes(), before)
            self.assertEqual(run(root, "check")[0], 0)

    def test_build_refuses_and_writes_nothing(self):
        # tracker #68, narrowed by #211: build stops only when a refused line would retire a live row. A dated note
        # planted in CL-007's approved words refuses its line, and writing would retire CL-007.
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            path = root / cr.CP_PATH
            text = path.read_text(encoding="utf-8")
            self.assertEqual(text.count("reserved for A. [S49]"), 1)
            path.write_text(text.replace("reserved for A. [S49]", "reserved for A, revised 2026-11-13. [S49]"),
                            encoding="utf-8")
            before = (root / cr.REGISTER_PATH).read_bytes()
            code, out, err = run(root, "build")
            self.assertEqual(code, 1, err)
            self.assertIn("BUILD STOPPED: 1 register rows would be retired at refused lines (CL-007)", err)
            # tracker #212 (2026-11-13): the line is found by its text (it was line 27 before TC-042).
            line = cp_line("- expressions may sit exactly on the surface", root)
            self.assertIn(f"{CP}:{line} (carrier, would be approved under S49): dated-note word: revised", out)
            self.assertEqual((root / cr.REGISTER_PATH).read_bytes(), before)

    # tracker #214: text added above a line moves nothing the register decides; one rebuild (`make pins`) catches up.

    def test_lines_added_above_change_only_positions(self):
        before_result = statement_result(cr.OBELISK)[0]
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            before = cr.load_register(root)
            for path, after in ((CP, "**Approved sections."), (RULES, "# "), (cr.THEORY_PATH, "# ")):
                insert_after(root / path, after, ["", "Three lines added above everything the register reads.", ""])
            code, _, err = run(root, "check")
            self.assertEqual(code, 1)
            self.assertIn("is stale: run `make pins`", err)
            code, out, err = run(root, "build")
            self.assertEqual(code, 0, err)
            after = cr.load_register(root)
            self.assertEqual([r["id"] for r in after], [r["id"] for r in before])
            self.assertEqual([cr.compared(r) for r in after], [cr.compared(r) for r in before])
            self.assertNotEqual(after, before, "the positions should have moved")
            self.assertEqual(run(root, "check")[0], 0)
            result = statement_result(root)[0]
            self.assertEqual(len(result["refused"]), len(before_result["refused"]))
            self.assertEqual(sorted((a["id"], a["field"], a["text"]) for a in result["amended"]),
                             sorted((a["id"], a["field"], a["text"]) for a in before_result["amended"]))
            self.assertEqual(run(root, "build")[1], out, "a second build changes nothing")

    def test_a_new_tagged_sentence_is_registered_by_one_build(self):
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            before = {r["id"] for r in cr.load_register(root)}
            # tracker #219 after GR3: a new approved sentence carries its licence (a new approval and record).
            insert_after(root / CP, "Obelisk is a formal geometric representation.",
                         ["", f"A new sentence the claims list must register. [{NEW_KEY}]"])
            new_approval(root, "A new sentence the claims list must register.")
            self.assertEqual(run(root, "check")[0], 1)
            code, _, err = run(root, "build")
            self.assertEqual(code, 0, err)
            new = [r for r in cr.load_register(root) if r["id"] not in before]
            self.assertEqual([(r["statement"], r["status"], r["approval"]["key"]) for r in new],
                             [("A new sentence the claims list must register.", "approved", NEW_KEY)])
            self.assertEqual(run(root, "check")[0], 0)

    def test_the_stop_holds_when_lines_were_added_above(self):
        # test_build_refuses_and_writes_nothing, with three lines added at the top first: the refused line is no longer
        # at the line the register recorded for CL-007, and the build still stops.
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            insert_after(root / CP, "**Approved sections.", ["", "Three lines added above.", ""])
            path = root / cr.CP_PATH
            text = path.read_text(encoding="utf-8")
            path.write_text(text.replace("reserved for A. [S49]", "reserved for A, revised 2026-11-13. [S49]"),
                            encoding="utf-8")
            before = (root / cr.REGISTER_PATH).read_bytes()
            code, _, err = run(root, "build")
            self.assertEqual(code, 1, err)
            self.assertIn("BUILD STOPPED: 1 register rows would be retired at refused lines (CL-007)", err)
            self.assertEqual((root / cr.REGISTER_PATH).read_bytes(), before)

    def test_a_binding_whose_words_are_gone_fails(self):
        # The invariant the line refs stood for: every bound claim is still in its carrier.
        bindings = json.loads(cr.read(cr.BINDINGS_PATH))
        anchor = next(ref for ref in bindings["claim_map"]["h1"]["bound_to"] if isinstance(ref, dict))
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            path = root / anchor["path"]
            text = path.read_text(encoding="utf-8")
            self.assertEqual(text.count(anchor["text"]), 1)
            path.write_text(text.replace(anchor["text"], "Words that bind nothing."), encoding="utf-8")
            code, _, err = run(root, "check")
            self.assertEqual(code, 1)
            self.assertIn("claim-map h1: bound text CP §", err)
            self.assertIn("the claim it binds was changed or removed", err)

    def test_a_binding_that_names_a_line_is_refused(self):
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            path = root / cr.BINDINGS_PATH
            bindings = json.loads(path.read_text(encoding="utf-8"))
            bindings["claim_map"]["h1"]["bound_to"][0] = "CP L77"
            bindings["claim_successions"][0]["to_line"] = bindings["claim_successions"][0].pop("to_text") and 37
            path.write_text(json.dumps(bindings), encoding="utf-8")
            code, _, err = run(root, "check")
            self.assertEqual(code, 1)
            self.assertIn("bound carrier ref 'CP L77' names a line number", err)
            self.assertIn("to_line names a line number", err)

    def test_an_untracked_record_draft_is_not_read(self):
        # Records are read from what git tracks, staged files included; a draft not yet added is invisible.
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            # tracker #219, GR3 finding 8: every scratch copy is a git repository now, so the draft is untracked.
            (root / "theory/conjectures/C-998-a-draft.md").write_text("# C-998 draft\n\nNo header yet.\n",
                                                                       encoding="utf-8")
            code, _, err = run(root, "check")
            self.assertEqual(code, 0, err)
            git(root, "add", "theory/conjectures/C-998-a-draft.md")
            self.assertEqual(run(root, "check")[0], 1, "staged, the draft is read and fails")

    def test_scratch_copies_hold_only_the_tracked_records(self):
        # tracker #214, simulation run 1 (records/runs/20261113-stable-refs/simulation-run1/): an untracked draft in
        # theory/conjectures/ reached the scratch copies these tests build (outside any repository the checker reads
        # every file), and 33 register tests failed on it. The copies now take only what git tracks, staged included.
        import subprocess

        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / "source"
            (source / "theory/conjectures").mkdir(parents=True)
            (source / "theory/changes").mkdir(parents=True)
            (source / "theory/conjectures/C-001-kept.md").write_text("tracked\n", encoding="utf-8")
            (source / "theory/changes/TC-001-staged.md").write_text("staged\n", encoding="utf-8")
            (source / "theory/conjectures/C-002-draft.md").write_text("untracked\n", encoding="utf-8")
            for command in (["init", "-q"], ["add", "theory/conjectures/C-001-kept.md", "theory/changes"]):
                subprocess.run(["git", "-C", str(source), *command], check=True, capture_output=True)
            destination = Path(directory) / "copy"
            with mock.patch.object(cr, "OBELISK", source), mock.patch(f"{__name__}._TRACKED", []):
                for rel in IN_REPO_RECORD_TREES:
                    copy_record_tree(rel, destination)
            copied = sorted(p.relative_to(destination).as_posix() for p in destination.rglob("*") if p.is_file())
            self.assertEqual(copied, ["theory/changes/TC-001-staged.md", "theory/conjectures/C-001-kept.md"])

    # tracker #214, review of the pin removal (records/runs/20261113-stable-refs/review.md), findings 1 to 3.

    def test_a_quote_found_inside_another_block_does_not_bind(self):
        # Finding 3, the reviewer's plant: h1's bound line reworded, and its quoted words added inside the paragraph
        # above. Matched anywhere, h1 moved to that paragraph (statement and approval, S50 to S40) and every check
        # passed after `make pins`. A quote now binds only the block it starts.
        bindings = json.loads(cr.read(cr.BINDINGS_PATH))
        quote = next(ref for ref in bindings["claim_map"]["h1"]["bound_to"] if isinstance(ref, dict))["text"]
        self.assertEqual(quote, "no rule on whether the gap reaches zero.")
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            path = root / CP
            text = path.read_text(encoding="utf-8")
            above = "The early account treats the reference surface as theoretical and approachable"
            self.assertEqual(text.count("- " + quote), 1)
            self.assertEqual(text.count(above), 1)
            text = text.replace("- " + quote, "- nothing says whether the gap reaches zero.")
            text = text.replace(above, "There is " + quote + " " + above)
            path.write_text(text, encoding="utf-8")
            code, _, err = run(root, "check")
            self.assertEqual(code, 1)
            self.assertIn("claim-map h1: bound text CP §", err)
            self.assertIn("is not in theory/CURRENT-POSITION.md as the first words of a block", err)
            self.assertEqual(run(root, "build")[0], 1, "build must not write a moved binding")

    def test_every_quote_is_the_start_of_its_block(self):
        # Finding 3: every current anchor and succession resolves by its block's first words (the repository builds
        # with no error), so the stricter match changed no binding.
        result, _, committed, rebuilt, errors = statement_result(cr.OBELISK)
        self.assertEqual(errors, [])
        self.assertEqual(cr.map_sha(committed), cr.map_sha(rebuilt))

    def test_make_pins_twice_never_retires_an_uncommitted_row(self):
        # Finding 1, rule (iii), in ordinary work: an edit, `make pins`, a second edit of the same new sentence, `make
        # pins` again. The first build minted a row that was never committed; the second drops it rather than retire
        # it, and gives its number to the new words, so the register equals a single build from the commit.
        with tempfile.TemporaryDirectory() as directory:
            root = git_scratch(scratch_copy(directory))
            anchor = "Obelisk is a formal geometric representation."
            # tracker #219 (GR2 finding 4): a new approved sentence carries a new approval and a new change record.
            new_approval(root, "A first wording of a new sentence.", "A second wording of a new sentence.")
            insert_after(root / CP, anchor, ["", f"A first wording of a new sentence. [{NEW_KEY}]"])
            self.assertEqual(run(root, "build")[0], 0)
            first = {r["id"]: r for r in cr.load_register(root)}
            minted = [rid for rid, r in first.items() if r.get("statement") == "A first wording of a new sentence."]
            self.assertEqual(len(minted), 1)
            path = root / CP
            path.write_text(path.read_text(encoding="utf-8").replace("A first wording", "A second wording"),
                            encoding="utf-8")
            code, out, err = run(root, "build")
            self.assertEqual(code, 0, out + err)
            second = {r["id"]: r for r in cr.load_register(root)}
            self.assertEqual(second[minted[0]]["statement"], "A second wording of a new sentence.")
            self.assertNotIn("retired", {second[rid]["status"] for rid in second if rid not in first or rid in minted})
            code, out, err = run(root, "check")
            self.assertEqual(code, 0, out + err)
            # The same edit made once from the commit gives the same register (the scratch repository's own files
            # are restored to its commit first).
            git(root, "checkout", "-q", "HEAD", "--", CP, cr.REGISTER_PATH, cr.REFUSED_PATH)
            insert_after(root / CP, anchor, ["", f"A second wording of a new sentence. [{NEW_KEY}]"])
            self.assertEqual(run(root, "build")[0], 0)
            self.assertEqual({r["id"]: r for r in cr.load_register(root)}, second)

    def test_a_new_refused_entry_fails_until_a_person_settles_it(self):
        # Finding 2, the reviewer's plant: a new paragraph in section 1 whose second sentence follows the tag with no
        # tag of its own. `make pins` writes it to theory/CLAIMS-refused.jsonl (the diff shows it) and exits 0; plain
        # `check` and the statement check fail on it, naming the sentence and the two remedies, not `make pins`.
        with tempfile.TemporaryDirectory() as directory:
            root = git_scratch(scratch_copy(directory))
            known = (root / cr.REFUSED_PATH).read_text(encoding="utf-8")
            # tracker #219 (GR2 finding 4): a new approved sentence carries a new approval and a new change record.
            new_approval(root, "A new approved sentence about the reference.",
                         "A second sentence, written after the tag, with no tag of its own.")
            insert_after(root / CP, "Obelisk is a formal geometric representation.", [
                "", f"A new approved sentence about the reference. [{NEW_KEY}] A second sentence, written after the "
                    "tag, with no tag of its own."])
            code, out, err = run(root, "build")
            self.assertEqual(code, 0, out + err)
            self.assertIn(f"{cr.NEW_REFUSED_PREFIX} {CP}", out)
            written = (root / cr.REFUSED_PATH).read_text(encoding="utf-8")
            self.assertEqual(len(written.splitlines()), len(known.splitlines()) + 1)
            self.assertIn('"text": "A second sentence, written after the tag, with no tag of its own."', written)
            code, out, err = run(root, "check")
            self.assertEqual(code, 1)
            line = next(l for l in err.splitlines() if l.startswith(cr.NEW_REFUSED_PREFIX))
            self.assertIn('"A second sentence, written after the tag, with no tag of its own."', line)
            self.assertIn("untagged tail", line)
            self.assertIn("tag the sentence with the W- key of the approval that governs it, or bind it in "
                          "cp_span_approvals", line)
            self.assertIn("`make pins` does not settle it", line)
            self.assertNotIn("is stale", err)
            code, out, _ = run(root, "check", "--statements")
            self.assertEqual(code, cr.EXIT_DIFFER)
            self.assertIn(f"{cr.NEW_REFUSED_COUNT}1", out.splitlines())
            # Tagged, the sentence is registered and nothing is new.
            path = root / CP
            path.write_text(path.read_text(encoding="utf-8").replace("with no tag of its own.",
                                                                       f"with no tag of its own. [{NEW_KEY}]"),
                            encoding="utf-8")
            self.assertEqual(run(root, "build")[0], 0)
            code, out, err = run(root, "check")
            self.assertEqual(code, 0, out + err)
            self.assertEqual((root / cr.REFUSED_PATH).read_text(encoding="utf-8"), known)

    def test_the_refused_entries_file_is_the_rebuilds_and_names_no_line(self):
        refused = []
        cr.build(cr.OBELISK, cr.load_register(cr.OBELISK), refused=refused)
        text = (cr.OBELISK / cr.REFUSED_PATH).read_text(encoding="utf-8")
        # tracker #219: an entry accepted under a declared rewording also records what it was reworded from.
        _, _, rewordings, _ = cr.refused_state(cr.OBELISK, cr.register_history(cr.OBELISK), refused)
        self.assertEqual(rewordings.errors, [])
        self.assertEqual(text, cr.render_refused(refused, rewordings.provenance))
        self.assertEqual(len(text.splitlines()), len(refused))
        for line in text.splitlines():
            entry = json.loads(line)
            self.assertEqual(set(entry) - {"path", "section", "id"} - set(cr.REWORDED_FIELDS),
                             {"kind", "text", "would_be", "approval", "reasons"})
            self.assertIn(len(set(entry) & set(cr.REWORDED_FIELDS)), (0, len(cr.REWORDED_FIELDS)), entry)
            self.assertIsNone(cr.REASON_LINE_NUMBER.search(" ".join(entry["reasons"])), entry)
            self.assertIsNone(cr.SECTION_LINE_NUMBER.match(entry.get("section") or ""), entry)
            self.assertNotIn("lines", entry)

    def test_history_rules_allow_revisions_and_keep_retired_rows_retired(self):
        base = [{"id": "CL-001", "key": "k1", "status": "approved", "statement": "Carrier words."},
                {"id": "CL-002", "key": "k2", "status": "retired", "statement": "Old words.",
                 "note": "withdrawn by TC-020 (Will, 2026-10-22); the id stays reserved"},
                {"id": "h1", "key": "claim-map:h1", "status": "approved", "statement": "Bound words."}]
        history = cr.History("base", "a fixture base", base_rows=base, committed={"CL-001", "CL-002", "h1"})
        revised = dict(base[0], statement="Will's wording.", revised_from="Carrier words.")
        self.assertEqual(cr.history_errors([revised, base[1], base[2]], history), [])
        again = dict(revised, statement="Will's second wording.")  # a later revise ruling keeps revised_from
        self.assertEqual(cr.history_errors([again, base[1], base[2]], cr.History(
            "base", "b", base_rows=[revised, base[1], base[2]], committed=history.committed)), [])
        wrong = dict(base[0], statement="Other words.", revised_from="Not what it was.")
        self.assertEqual(len(cr.history_errors([wrong, base[1], base[2]], history)), 1)
        # tracker #214, recheck R2-1 (records/runs/20261113-stable-refs/review.md): until the recheck a row retired at
        # the base could come back live under its own key, and a one-field hand flip brought CL-101 (withdrawn by
        # TC-020) back as approved with every check passing. A row retired at the base stays retired, whatever its
        # other fields, under its own key or another.
        for returned in (dict(base[1], status="approved"), dict(base[1], status="unapproved"),
                         dict(base[1], status="approved", key="k9")):
            errors = cr.history_errors([base[0], returned, base[2]], history)
            self.assertTrue(any("CL-002 is retired at the base, a fixture base, and is" in e and "stays retired" in e
                                for e in errors), errors)
        # ... and keeps its provenance note (15 rows lost theirs to the builder's generic note in the recheck).
        renoted = dict(base[1], note="no longer present in the carriers or records; the id stays reserved")
        errors = cr.history_errors([base[0], renoted, base[2]], history)
        self.assertEqual(len(errors), 1)
        self.assertIn("CL-002 is retired at the base, a fixture base; changed: note:", errors[0])
        rebound = dict(base[2], statement="Reworded bound words.")  # derived from claim-map.json and the carrier
        self.assertEqual(cr.history_errors([base[0], base[1], rebound], history), [])
        self.assertEqual(cr.history_errors([], cr.History(None, "git cannot say")), [])

    def test_history_rules_keep_hand_fields(self):
        # tracker #214, recheck R2-2: a field written by hand may be added or added to (a later change record adds an
        # "addendum" key), never changed or removed; revised_from and carrier_note are never removed; a retired row
        # keeps every other field, though a hand field may be added to it.
        tc = {"authority": {"approvals": ["W-018"], "tc": "TC-020"}, "effect": "annotation only"}
        old = {"id": "CL-001", "key": "k1", "status": "approved", "statement": "Words.", "tc_applied": tc,
               "tc_note": {"text": "Will's words."}, "revised_from": "Earlier words.", "carrier_note": "the line"}
        retired = {"id": "CL-002", "key": "k2", "status": "retired", "statement": "Old.", "note": "archived by TC-032"}
        history = cr.History("base", "b", base_rows=[old, retired], committed={"CL-001", "CL-002"})

        def check(*rows):
            return cr.history_errors(list(rows), history)
        self.assertEqual(check(old, retired), [])
        added_to = dict(old, tc_applied=dict(tc, addendum={"tc": "TC-043"}), notes="A new hand note.")
        self.assertEqual(check(added_to, dict(retired, tc_note={"tc": "TC-044"})), [])
        self.assertEqual(check(dict(old, carrier_note="the line, reworded"), retired), [])  # changed, not removed
        cases = {"tc_applied changed": dict(old, tc_applied=dict(tc, effect="reworded")),
                 "tc_applied removed": {k: v for k, v in old.items() if k != "tc_applied"},
                 "tc_note replaced": dict(old, tc_note={"text": "Another row's words."}),
                 "revised_from removed": {k: v for k, v in old.items() if k != "revised_from"},
                 "carrier_note removed": {k: v for k, v in old.items() if k != "carrier_note"}}
        for name, row in cases.items():
            with self.subTest(name):
                errors = check(row, retired)
                self.assertEqual(len(errors), 1, errors)
                self.assertTrue(errors[0].startswith(f"{cr.HISTORY_PREFIX} CL-001's {name.split()[0]} at the base"),
                                errors)
        for name, row in {"key": dict(retired, key="k9"), "added field": dict(retired, approval={"key": "W-001"}),
                          "note removed": {k: v for k, v in retired.items() if k != "note"}}.items():
            with self.subTest(name):
                errors = check(old, row)
                self.assertEqual(len(errors), 1, errors)
                self.assertIn("CL-002 is retired at the base, b; changed:", errors[0])

    def test_history_rules_hold_rows_minted_or_retired_since_the_base(self):
        # tracker #214, recheck R2-3: the rules hold against HEAD's register too (and MERGE_HEAD's during a merge,
        # where keeping to either side is enough under rules (ii) and (iv)). Rule (v) with the walk: a row committed
        # only as retired, never live since the base, is named, and may then be removed by hand.
        base = [{"id": "CL-001", "key": "k1", "status": "approved", "statement": "One."}]
        minted = {"id": "CL-230", "key": "k230", "status": "retired", "statement": "Minted, then reworded.",
                  "note": "no longer present in the carriers or records; the id stays reserved"}
        live = {"id": "CL-231", "key": "k231", "status": "approved", "statement": "The rewording."}
        head = base + [minted, live]
        history = cr.History("base", "b", base_rows=base, committed={"CL-001", "CL-230", "CL-231"},
                             tips=[("HEAD", head)], live_since={"CL-001", "CL-230", "CL-231"})
        self.assertEqual(cr.history_errors(head, history), [])
        edited = cr.history_errors([base[0], dict(minted, statement="Edited."), live], history)
        self.assertTrue(any("CL-230's statement differs from its statement at HEAD" in e for e in edited), edited)
        swapped = cr.history_errors([base[0], dict(live, id="CL-230"), dict(minted, id="CL-231")], history)
        self.assertTrue(any("CL-230 is retired at HEAD, and is approved now" in e for e in swapped), swapped)
        self.assertTrue(any("CL-231's statement differs from its statement at HEAD" in e for e in swapped), swapped)
        gone = cr.history_errors([base[0], minted], history)
        self.assertEqual(gone, [f"{cr.HISTORY_PREFIX} CL-231 is in {cr.REGISTER_PATH} at HEAD, and is gone: an id stays "
                                "reserved, and its row stays"])
        # During a merge: each side minted CL-232 for its own words; the merged register keeps one, and passes.
        ours = dict(live, id="CL-232", key="k-ours", statement="Ours.")
        theirs = dict(live, id="CL-232", key="k-theirs", statement="Theirs.")
        merging = cr.History("base", "b", base_rows=base, committed={"CL-001", "CL-232"}, merging=True,
                             tips=[("HEAD", base + [ours]), ("MERGE_HEAD", base + [theirs])],
                             live_since={"CL-001", "CL-232"})
        self.assertEqual(cr.history_errors(base + [theirs], merging), [])
        self.assertEqual(len(cr.history_errors(base + [dict(ours, statement="Neither.")], merging)), 2)
        # A retirement holds against every side: retired on one side, live in the merge, fails.
        merging.tips[1] = ("MERGE_HEAD", base + [dict(theirs, status="retired")])
        self.assertTrue(any("CL-232 is retired at MERGE_HEAD" in e for e in cr.history_errors(base + [theirs], merging)))
        # Rule (v), the walk: CL-400 committed at HEAD only as retired.
        forged = dict(minted, id="CL-400", key="k400")
        history.tips = [("HEAD", head + [forged])]
        errors = cr.history_errors(head + [forged], history)
        self.assertEqual(len(errors), 1, errors)
        self.assertIn("CL-400 is retired, but the base does not hold it and no register committed since the base held "
                      "it live", errors[0])
        self.assertIn("remove the row by hand", errors[0])
        self.assertEqual(cr.history_errors(head, history), [], "removed by hand, it passes: rule (i) does not hold it")

    def test_refused_entry_remedy_names_cp_span_approvals_only_for_current_position(self):
        # tracker #214, recheck R2-6: cp_span_approvals binds CURRENT-POSITION spans only.
        entry = {"kind": "carrier", "path": cr.CP_PATH, "section": "1. S", "text": "Words.", "reasons": ["untagged tail"]}
        rules = dict(entry, path=cr.RULES_PATH, section="RULES E4")
        bound = {"kind": "claim-map", "id": "h9", "text": "Words.", "reasons": ["bound to refused line x"]}
        on_cp, on_rules, on_bound = cr.new_refused_lines([entry, rules, bound], "the base")
        self.assertIn("tag the sentence with the W- key of the approval that governs it, or bind it in "
                      "cp_span_approvals", on_cp)
        self.assertIn("A person settles it: tag the sentence with the W- key of the approval that governs it. "
                      "`make pins` does not settle it.", on_rules)
        self.assertNotIn("cp_span_approvals", on_rules)
        self.assertIn("settle the carrier line it is bound to", on_bound)

    # tracker #68 (b): every TC- and W- citation in a hand-written field resolves.
    def test_repository_citations_resolve(self):
        path = cr.OBELISK / cr.REGISTER_PATH
        before = path.read_bytes()
        code, out, err = run(cr.OBELISK, "check", "--citations")
        self.assertEqual(code, cr.EXIT_PASS, out + err)
        self.assertIn("PASS: every cited TC- record, W- approval, approval key and successor id exists", out)
        self.assertEqual(path.read_bytes(), before)


class StatementCheckFixtureTests(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name) / "repo"
        for rel in INPUTS:
            target = self.root / rel
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(cr.OBELISK / rel, target)
        for rel in IN_REPO_RECORD_TREES:
            copy_record_tree(rel, self.root)
        git_scratch(self.root)  # tracker #219, GR3 finding 8: the checks need a base
        self.register = self.root / cr.REGISTER_PATH
        self.repo_register = (cr.OBELISK / cr.REGISTER_PATH).read_bytes()
        self.baseline = statement_result(self.root)

    def tearDown(self):
        # Fixture runs must not touch the repository's register either.
        self.assertEqual((cr.OBELISK / cr.REGISTER_PATH).read_bytes(), self.repo_register)

    def rows(self):
        return [json.loads(l) for l in self.register.read_text(encoding="utf-8").splitlines() if l.strip()]

    def write_rows(self, rows):
        self.register.write_text(cr.render(rows), encoding="utf-8")

    def edit_rows(self, change):
        rows = self.rows()
        self.write_rows(change(rows) or rows)

    def row(self, rows, rid):
        return next(r for r in rows if r["id"] == rid)

    def statements(self, *extra):
        before = self.register.read_bytes()
        code, out, err = run(self.root, "check", "--statements", *extra)
        self.assertEqual(self.register.read_bytes(), before, "check --statements wrote the register")
        self.assertIn(f"register sha256 after: {sha256(self.register)} (unchanged)", out)
        return code, out, err

    def changed(self):
        """Entries added to and removed from the baseline fingerprint by a planted change."""
        entries = statement_result(self.root)[1]
        return set(entries) - set(self.baseline[1]), set(self.baseline[1]) - set(entries)

    def assert_counted(self, category, label):
        added, _ = self.changed()
        self.assertIn(category, {e[0] for e in added if e[1] == label}, (category, label, added))
        code, out, _ = self.statements()
        self.assertEqual(code, cr.EXIT_DIFFER)
        self.assertIn(f"FAIL: {len(self.baseline[1]) + 1} differences", out)
        return out

    def test_fixture_copy_matches_the_repository(self):
        # tracker #214: the copy gives what the repository gives (no hand-kept snapshot to compare with).
        result, entries, committed, rebuilt, errors = self.baseline
        _, repository_entries, repository_committed, repository_rebuilt, _ = statement_result(cr.OBELISK)
        self.assertEqual(errors, [])
        self.assertEqual(sorted(entries), sorted(repository_entries))
        self.assertEqual(cr.map_sha(committed), cr.map_sha(repository_committed))
        self.assertEqual(cr.map_sha(rebuilt), cr.map_sha(repository_rebuilt))

    # Review F1: edits to rows and lines already in the known set change the fingerprint.

    def test_planted_statement_edit_in_register_is_caught(self):
        self.edit_rows(lambda rows: self.row(rows, "CL-001").update(
            statement=self.row(rows, "CL-001")["statement"] + " Planted edit."))
        out = self.assert_counted("statement", "CL-001")
        self.assertIn("[-Planted edit.-]", out)

    def test_forged_statement_on_a_gone_row_changes_the_fingerprint(self):
        # tracker #211 (P3): no row is gone in the register as it stands, so one is made gone first: CL-007's words
        # changed on its line (marker-free), then its register statement forged.
        path = self.root / cr.CP_PATH
        text = path.read_text(encoding="utf-8")
        self.assertEqual(text.count("reserved for A. [S49]"), 1)
        path.write_text(text.replace("reserved for A. [S49]", "reserved for A, changed. [S49]"), encoding="utf-8")
        gone = statement_result(self.root)[1]
        self.assertIn("gone", {e[0] for e in gone if e[1] == "CL-007"})
        self.edit_rows(lambda rows: self.row(rows, "CL-007").update(statement="Forged."))
        now = statement_result(self.root)[1]
        self.assertEqual({(e[0], e[1]) for e in set(now) - set(gone)}, {("gone", "CL-007")})
        self.assertEqual({(e[0], e[1]) for e in set(gone) - set(now)}, {("gone", "CL-007")})

    def assert_history_fails(self, *expected):
        """tracker #214, review finding 1: plain `check` fails on the planted edit, naming each row, and `build` (so
        `make pins`) refuses to write over it. Run in the scratch copy made a git repository whose main holds the
        unforged register; the forgery is in the working tree."""
        before = self.register.read_bytes()
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        lines = history_lines(err)
        for text in expected:
            self.assertTrue(any(text in line for line in lines), (text, lines))
        self.assertIn(cr.HISTORY_REMEDY, err)
        self.assertNotIn("is stale: run `make pins`", err, "make pins refuses here; the check must not name it")
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 1, out + err)
        self.assertIn(f"BUILD STOPPED: {cr.REGISTER_PATH} already breaks its history rules", err)
        self.assertEqual(self.register.read_bytes(), before, "build wrote over a register that breaks its history")

    def forge_after_commit(self, change):
        git_scratch(self.root)
        self.assertEqual(run(self.root, "check")[0], 0, "the unforged copy passes")
        self.edit_rows(change)

    def test_forged_retired_row_fails_the_history_rules(self):
        # tracker #211 (P3): replaces test_forged_statement_already_differing_changes_the_fingerprint, whose row
        # (exterior-links) was a 'gone' difference; it is now retired, and a rebuild copies a retired row as recorded,
        # so the rebuild comparison cannot see a forged one. tracker #214, review finding 1: until now this test only
        # recorded that gap (the committed map hash differed from the unforged copy's, and nothing held that copy).
        # The history rules hold it: a retired row keeps its words.
        self.forge_after_commit(lambda rows: self.row(rows, "exterior-links").update(statement="Forged."))
        self.assertEqual(self.changed(), (set(), set()))
        self.assert_history_fails("exterior-links's statement differs from its statement at the base",
                                  "a retired row keeps its words")

    def test_forged_carrier_line_already_refused_changes_the_fingerprint(self):
        # tracker #211 (P3): a refused line, found by its words (tracker #214). tracker #224: E5's locus note, used until
        # now, left RULES.md with section E (TC-046); the refused line of CURRENT-POSITION's section 12 is used instead.
        number = cp_line("The cell rulings of 2026-10-22", self.root)
        path = self.root / cr.CP_PATH
        lines = path.read_text(encoding="utf-8").split("\n")
        lines[number - 1] = lines[number - 1].replace("The cell rulings", "The cell rulings, FORGED,", 1)
        path.write_text("\n".join(lines), encoding="utf-8")
        added, _ = self.changed()
        self.assertEqual({(e[0], e[1]) for e in added}, {("refused", f"{cr.CP_PATH}:{number}")})

    def test_planted_carrier_edit_is_caught(self):
        path = self.root / cr.CP_PATH
        text = path.read_text(encoding="utf-8")
        self.assertEqual(text.count("The apex is A."), 1)
        path.write_text(text.replace("The apex is A.", "The apex is A, changed."), encoding="utf-8")
        code, out, _ = self.statements()
        # tracker #219 after GR3: the changed words have no licence, so the rule is broken (6), after the differences.
        self.assertEqual(code, cr.EXIT_RULE)
        added, _ = self.changed()
        self.assertEqual(sorted(e[0] for e in added), ["added", "gone"])
        self.assertIn("{+A, changed.+}", out)

    def test_planted_removed_row_is_caught(self):
        removed = self.row(self.rows(), "CL-001")
        self.edit_rows(lambda rows: [r for r in rows if r["id"] not in {"CL-001", "h1"}])
        code, out, _ = self.statements()
        self.assertEqual(code, cr.EXIT_DIFFER)
        result, _, _, rebuilt, _ = statement_result(self.root)
        added = set(result["added"])  # new CL ids are numbered in order, so they shift; match by text
        self.assertIn("h1", added)
        rebuilt = {r["id"]: r for r in rebuilt}
        reborn = [i for i in added if rebuilt[i]["statement"] == removed["statement"]]
        self.assertEqual(len(reborn), 1, "the removed row's statement must reappear as a row not in the register")
        self.assertIn("  h1 (claim-map, approved", out)

    def test_removed_row_bound_to_a_refused_line_stays_refused(self):
        # tracker #68: exterior-links copied RULES.md's E3 lines, which were refused; removing its register row
        # does not let a rebuild mint it again. tracker #211 (P3): the row is retired in the register now, so its
        # removal is no 'gone' difference; the committed map is what changes (tracker #214: against the unforged copy).
        # tracker #224: the E3 lines left RULES.md (TC-046) and its binding is a reason, so it is no longer refused;
        # it is still not minted.
        self.forge_after_commit(lambda rows: [r for r in rows if r["id"] != "exterior-links"])
        self.assertEqual(self.changed(), (set(), set()))
        result = statement_result(self.root)[0]
        self.assertNotIn("exterior-links", result["added"])
        # tracker #214, review finding 1: the removal itself now fails (an id stays reserved, and its row stays).
        self.assert_history_fails("exterior-links is in theory/CLAIMS.jsonl at the base", "and is gone")

    # tracker #68 (a): planted notes and hand retirements are refused, not minted.

    def test_planted_dated_note_on_a_clean_line_is_refused(self):
        path = self.root / cr.CP_PATH
        text = path.read_text(encoding="utf-8")
        self.assertEqual(text.count("The apex is A. ["), 1)
        path.write_text(text.replace("The apex is A. [", "The apex is A. **Reversed 2026-10-27.** [", 1), encoding="utf-8")
        result, entries, committed, rebuilt, errors = statement_result(self.root)
        self.assertEqual(errors, [])
        added, _ = self.changed()
        self.assertEqual({e[0] for e in added}, {"refused", "gone"})
        label = next(e[1] for e in added if e[0] == "refused")
        self.assertEqual(result["refused_rows"][label]["reasons"], ["dated-note word: Reversed"])
        old = {r["id"] for r in committed}
        # tracker #211 (P3): the register is its rebuild, so the plant mints no CL row at all.
        self.assertEqual([r["id"] for r in rebuilt if r["id"] not in old and r["id"].startswith("CL-")], [])
        code, out, _ = self.statements()
        self.assertEqual(code, cr.EXIT_RULE)  # tracker #224: the refused line's row leaves without a retirement
        self.assertIn(f"  {label} (carrier, would be approved", out)

    def test_marker_free_text_keeping_hand_retired_words_is_refused(self):
        # Review L3: keyed by the retired row's id and statement text. CL-006's words with a marker-free addition,
        # or restored exactly, are refused for that reason alone.
        retired = self.row(self.rows(), "CL-006")["statement"]
        path = self.root / cr.CP_PATH
        original = path.read_text(encoding="utf-8")
        # tracker #211 (P3): " A plain addition." after the tag is the paragraph's untagged tail, refused for that
        # reason on its own segment (label :<line>#2); CL-006's words keep their one reason.
        number = cp_line("A cell is located at a point outside the cone", self.root)  # tracker #214: by its words
        # tracker #219: TC-044 binds this line's first sentence in cp_span_approvals; the plant replaces the line, so
        # the fixture drops that one binding (otherwise the build stops on the span binding before refusing anything).
        bindings_path = self.root / cr.BINDINGS_PATH
        bindings = json.loads(bindings_path.read_text(encoding="utf-8"))
        bindings["cp_span_approvals"] = [b for b in bindings["cp_span_approvals"]
                                         if not b["text"].startswith("A cell is located at a point outside the cone")]
        bindings_path.write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        for name, line, tail in (("addition", retired + " [S47] A plain addition.", True),
                                 ("restored", retired + " [S47]", False)):
            with self.subTest(case=name):
                lines = original.split("\n")
                # tracker #106, #211: CL-006's words are in the history file; this line holds W-018's and W-090's.
                self.assertTrue(lines[number - 1].startswith("A cell is located at a point outside the cone"))
                lines[number - 1] = line
                path.write_text("\n".join(lines), encoding="utf-8")
                result = statement_result(self.root)[0]
                self.assertEqual(result["refused_rows"][f"{cr.CP_PATH}:{number}"]["reasons"],
                                 ["contains the statement of CL-006, which the register retired by hand"])
                self.assertEqual(f"{cr.CP_PATH}:{number}#2" in result["refused_rows"], tail)
                if tail:
                    self.assertEqual(result["refused_rows"][f"{cr.CP_PATH}:{number}#2"]["reasons"],
                                     ["untagged tail: text after its paragraph's last ruling tag, with no tag of its own"])
                self.assertEqual(result["returned"], [])
        path.write_text(original, encoding="utf-8")

    def test_hand_retired_rule_ignores_stored_line_numbers(self):
        # Review L3: an unrelated new line at a hand-retired row's old line is not refused for it; the retired words
        # at a different line are.
        previous = [{"id": "CL-900", "key": "k-old", "status": "retired", "statement": "Old approved words.",
                     "carriers": [{"path": cr.CP_PATH, "lines": [25, 25]}], "tc_note": {"tc": "TC-020"}}]
        def row(key, text, line):
            return {"key": key, "kind": "carrier", "statement": text, "status": "approved",
                    "carriers": [{"path": cr.CP_PATH, "lines": [line, line]}]}
        refused = cr.refuse_noted([row("k1", "Unrelated new words.", 25), row("k2", "Old approved words. Moved.", 31)],
                                  previous)
        self.assertEqual([(e["label"], e["reasons"]) for e in refused],
                         [(f"{cr.CP_PATH}:31", ["contains the statement of CL-900, which the register retired by hand"])])

    def test_reviewers_planted_notes_are_refused(self):
        # Review L1: inflected words, "Revised", and a four-digit W id.
        path = self.root / cr.CP_PATH
        text = path.read_text(encoding="utf-8")
        plants = {
            "Height is the continuum between materiality and constitutiveness. [S15; S39]":
                ("Height is the continuum between materiality and constitutiveness. Will withdrew this on 2026-10-27; "
                 "see W-1001. [S15; S39]", ["dated-note word: withdrew", "W- tag: W-1001"]),
            "The apex is A. [M31": ("The apex is A. Revised 2026-10-27 (Will): the apex stays A. [M31",
                                    ["dated-note word: Revised"]),
            "A is the constitutive end. [S40]": ("A is the constitutive end. Supersedes the base reading; 2026-10-27. [S40]",
                                                 ["dated-note word: Supersedes"]),
        }
        for old, (new, _) in plants.items():
            self.assertEqual(text.count(old), 1, old)
            text = text.replace(old, new)
        path.write_text(text, encoding="utf-8")
        result, _, committed, rebuilt, errors = statement_result(self.root)
        self.assertEqual(errors, [])
        new_refused = {k: e for k, e in result["refused_rows"].items() if k not in self.baseline[0]["refused_rows"]}
        self.assertEqual(sorted(e["reasons"] for e in new_refused.values()), sorted(r for _, r in plants.values()))
        old = {r["id"] for r in committed}
        # tracker #211 (P3): the register is its rebuild, so the plants mint no CL row at all.
        self.assertEqual([r["id"] for r in rebuilt if r["id"] not in old and r["id"].startswith("CL-")], [])

    # tracker #68 (b): forged citations in hand-written fields fail the citation check.

    def citations(self):
        before = self.register.read_bytes()
        code, out, err = run(self.root, "check", "--citations")
        self.assertEqual(self.register.read_bytes(), before, "check --citations wrote the register")
        return code, out, err

    def test_fixture_citations_pass(self):
        code, out, err = self.citations()
        self.assertEqual(code, cr.EXIT_PASS, out + err)

    def test_forged_citations_fail(self):
        cases = {
            "W-999 in text": (lambda r: r["tc_applied"].update(text=r["tc_applied"]["text"] + " Ruled by W-999."), "W-999"),
            "TC-999 in text": (lambda r: r["tc_applied"].update(text=r["tc_applied"]["text"] + " See TC-999."), "TC-999"),
            "W-999 / TC-999 (#60 finding 7)": (lambda r: r["tc_applied"].update(
                text=r["tc_applied"]["text"] + " Retired under W-999 / TC-999."), "W-999"),
            "tc field": (lambda r: r["tc_applied"].update(tc="TC-999"), "TC-999"),
            "authority approvals": (lambda r: r["tc_applied"]["authority"].update(approvals=["W-018", "W-999"]), "W-999"),
            "unknown S key": (lambda r: r["tc_applied"]["authority"].update(approvals=["S99"]), "S99"),
            "undeclared field": (lambda r: r.update(hand_comment="per TC-999"), "TC-999"),
            "note field": (lambda r: r.update(note="withdrawn by TC-999"), "TC-999"),
            # Review M1: builder fields that hold keys.
            "supersedes key": (lambda r: r["supersedes"].append({"key": "W-999", "date": "2026-10-27"}), "W-999"),
            "approval key": (lambda r: r["approval"].update(key="W-999"), "W-999"),
            "successor_approval": (lambda r: r.update(successor_approval="W-999"), "W-999"),
            "successor_id": (lambda r: r.update(successor_id="CL-999"), "CL-999"),
            "statement": (lambda r: r.update(statement=r["statement"] + " (W-999)"), "W-999"),
            # Review L2: non-canonical forms are rejected, not skipped.
            "two-digit TC": (lambda r: r["tc_applied"].update(text=r["tc_applied"]["text"] + " See TC-99."), "TC-99"),
            "two-digit W": (lambda r: r["tc_applied"].update(text=r["tc_applied"]["text"] + " Under W-99."), "W-99"),
            "four-digit W": (lambda r: r["tc_applied"].update(text=r["tc_applied"]["text"] + " Under W-0018."), "W-0018"),
        }
        for name, (change, cited) in cases.items():
            with self.subTest(case=name):
                self.write_rows(self.baseline[2])
                self.edit_rows(lambda rows: change(self.row(rows, "CL-007")))
                code, out, _ = self.citations()
                self.assertEqual(code, cr.EXIT_DIFFER, out)
                self.assertIn(f"DANGLING CL-007 ", out)
                self.assertIn(f": {cited} (", out)
                self.assertIn("FAIL:", out)
        self.write_rows(self.baseline[2])
        self.assertEqual(self.citations()[0], cr.EXIT_PASS)

    def test_reviewers_forged_builder_field_keys_fail(self):
        # Review M1: the reviewer's two clones (W-099 then; W-999 since tracker #211, P3) in CL-002's supersedes and in CL-006's successor_approval.
        for rid, change in (("CL-002", lambda r: r["supersedes"][0].update(key="W-999")),
                            ("CL-006", lambda r: r.update(successor_approval="W-999"))):
            with self.subTest(row=rid):
                self.write_rows(self.baseline[2])
                self.assertIn("supersedes" if rid == "CL-002" else "successor_approval", self.row(self.rows(), rid))
                self.edit_rows(lambda rows: change(self.row(rows, rid)))
                code, out, _ = self.citations()
                self.assertEqual(code, cr.EXIT_DIFFER, out)
                self.assertIn(f"DANGLING {rid} ", out)
                self.assertIn(": W-999 (not a key in theory/APPROVALS.jsonl)", out)
        self.write_rows(self.baseline[2])

    def test_statements_and_citations_are_separate(self):
        with redirect_stderr(io.StringIO()), self.assertRaises(SystemExit) as stop:
            cr.main(["check", "--statements", "--citations"], root=self.root)
        self.assertEqual(stop.exception.code, 2)

    # Review F2: status, approval, duplicates and id swaps.

    def test_status_flipped_to_approved_is_counted(self):
        known = {e[1] for e in self.baseline[1]}
        # tracker #224: CL-209, the one unapproved CL- row, left with section E; any unapproved row that is not a
        # pointer row serves.
        target = next(r["id"] for r in self.rows() if r["status"] == "unapproved"
                      and not cr.is_pointer_row(r) and r["id"] not in known)
        self.edit_rows(lambda rows: self.row(rows, target).update(status="approved"))
        out = self.assert_counted("status", target)
        self.assertIn(f"  {target}: register approved, rebuild unapproved", out)

    def test_forged_approval_quote_is_counted(self):
        def forge(rows):
            row = self.row(rows, "CL-001")
            row["approval"] = dict(row["approval"], quote="Will never said this.")
        self.edit_rows(forge)
        self.assert_counted("approval", "CL-001")

    def test_duplicate_id_is_counted_whichever_copy_comes_first(self):
        for first in (True, False):
            with self.subTest(forged_copy_first=first):
                self.write_rows(self.baseline[2])
                rows = self.rows()
                forged = dict(self.row(rows, "CL-001"), statement="Forged copy.")
                index = rows.index(self.row(rows, "CL-001"))
                rows.insert(index if first else index + 1, forged)
                self.write_rows(rows)
                added, _ = self.changed()
                self.assertIn(("duplicate", "CL-001"), {(e[0], e[1]) for e in added})
                code, _, _ = self.statements()
                self.assertEqual(code, cr.EXIT_DIFFER)

    def test_id_swap_fails_the_history_rules(self):
        # The builder keys ids by match key, so a rebuild reproduces a swap: the statement check's differences are
        # unchanged. tracker #214, review finding 1: until now this test only recorded that; the history rules catch
        # it (a CL- id keeps its statement), and `make pins` no longer writes the swap in.
        def swap(rows):
            a, b = self.row(rows, "CL-001"), self.row(rows, "CL-002")
            a["id"], b["id"] = "CL-002", "CL-001"
        self.forge_after_commit(swap)
        added, removed = self.changed()
        self.assertEqual((added, removed), (set(), set()))
        self.assert_history_fails("CL-001's statement differs", "CL-002's statement differs",
                                  "a CL- id keeps its statement unless the row carries revised_from")

    def test_id_rename_fails_the_history_rules(self):
        self.forge_after_commit(lambda rows: self.row(rows, "CL-001").update(id="CL-999"))
        self.assertEqual(self.changed(), (set(), set()))
        self.assert_history_fails("CL-001 is in theory/CLAIMS.jsonl at the base", "an id stays reserved")

    # tracker #214, review finding 1: the reviewer's other planted cases.

    def test_retired_row_deleted_fails_the_history_rules(self):
        self.forge_after_commit(lambda rows: [r for r in rows if r["id"] != "CL-006"])
        self.assert_history_fails("CL-006 is in theory/CLAIMS.jsonl at the base", "and is gone")

    def test_forged_retired_row_appended_fails_the_history_rules(self):
        def append(rows):
            rows.append(dict(self.row(rows, "CL-006"), id="CL-900", key="forged", statement="An invented statement."))
        self.forge_after_commit(append)
        self.assert_history_fails("CL-900 is retired, but no committed register (HEAD or the base) holds it")

    def test_retired_and_live_ids_swapped_fail_the_history_rules(self):
        def swap(rows):
            a, b = self.row(rows, "CL-006"), self.row(rows, "CL-007")
            self.assertEqual((a["status"], b["status"]), ("retired", "approved"))
            a["id"], b["id"] = "CL-007", "CL-006"
        self.forge_after_commit(swap)
        self.assert_history_fails("CL-006's statement differs", "CL-007's statement differs")

    # tracker #214, the recheck of the review fixes (records/runs/20261113-stable-refs/review.md, "Recheck of
    # 55fe112b..e315ce44"): the reviewer's planted cases R2-1 to R2-3 and R2-5, each failing plain `check` and `build`.

    def test_a_retired_row_flipped_to_approved_fails_the_history_rules(self):
        # R2-1, the plant: CL-101 (withdrawn by TC-020) flipped from retired to approved, nothing else. Until the recheck
        # plain `check` called it stale, `make pins` wrote it back as approved under S52 (and dropped its line from the
        # refused entries), and then every check passed.
        refused = (self.root / cr.REFUSED_PATH).read_bytes()
        self.forge_after_commit(lambda rows: self.row(rows, "CL-101").update(status="approved"))
        self.assert_history_fails("CL-101 is retired at the base", "and is approved now: a row retired in a committed "
                                  "register stays retired")
        self.assertEqual((self.root / cr.REFUSED_PATH).read_bytes(), refused)

    def test_every_row_retired_at_the_base_fails_when_flipped(self):
        # R2-1: every row retired at the base, flipped alone to approved, breaks the rules plain `check` and `build`
        # apply (in process here; the command line for each of the 45 rows of the real base is in the run's evidence).
        git_scratch(self.root)
        history = cr.register_history(self.root)
        rows = self.rows()
        retired = [r["id"] for r in history.base_rows if r["status"] == "retired"]
        self.assertGreaterEqual(len(retired), 45)
        self.assertEqual(cr.history_errors(rows, history), [])
        for rid in retired:
            flipped = [dict(r, status="approved") if r["id"] == rid else r for r in rows]
            errors = cr.history_errors(flipped, history)
            self.assertTrue(any(e.startswith(f"{cr.HISTORY_PREFIX} {rid} is retired at the base")
                                and "stays retired" in e for e in errors), (rid, errors))

    def test_a_retired_rows_provenance_note_is_kept(self):
        # R2-1: the recheck found 15 rows whose provenance note a rebuild replaced by the generic one once flipped.
        self.forge_after_commit(lambda rows: self.row(rows, "CL-006").update(
            note="no longer present in the carriers or records; the id stays reserved"))
        self.assert_history_fails("CL-006 is retired at the base", "changed: note: \"withdrawn by TC-020")

    def test_claim_map_ids_swapped_fail_the_history_rules(self):
        # R2-2 (a): the ids of the claim-map rows aperture and arrangement swapped. `make pins` brought the statements
        # back and left the two rows' hand notes (TC-036, Will's words) swapped, with every check passing.
        def swap(rows):
            a, b = self.row(rows, "aperture"), self.row(rows, "arrangement")
            a["id"], b["id"] = "arrangement", "aperture"
        self.forge_after_commit(swap)
        self.assert_history_fails("aperture's tc_note at the base", "arrangement's tc_note at the base",
                                  "never changed or removed")

    def test_a_hand_edit_of_a_hand_revised_statement_fails(self):
        # R2-2 (b) and R2-5: CL-012 (revised by hand under TC-021) with its statement edited by hand. `make pins`
        # restored the statement and dropped revised_from, carrier_note and the recorded quote, and every check passed.
        # Its revised_from names what the base's row replaced, so the register itself keeps rule (ii); the rebuild would
        # remove revised_from and carrier_note, so `make pins` refuses, and plain `check` says that, and why.
        self.forge_after_commit(lambda rows: self.row(rows, "CL-012").update(
            statement=self.row(rows, "CL-012")["statement"] + " A hand edit."))
        before = self.register.read_bytes()
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        self.assertIn(cr.WOULD_LINE, err)
        self.assertIn("CL-012's revised_from at the base", err)
        self.assertIn("is gone in the rebuild (revised_from and carrier_note are never removed)", err)
        self.assertIn("CL-012's carrier_note at the base", err)
        self.assertIn(cr.WOULD_REMEDY, err)
        self.assertNotIn("is stale: run `make pins`", err)
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 1, out + err)
        self.assertIn(f"BUILD STOPPED: {cr.REGISTER_PATH} would break its history rules", err)
        self.assertEqual(self.register.read_bytes(), before)

    def test_ids_of_two_revised_rows_swapped_never_name_make_pins(self):
        # R2-5, the plant: CL-005 and CL-012 swap ids, each revised_from left with its id. Plain `check` said "stale:
        # run `make pins`", and `make pins` refused. Now the check names the rows and does not name `make pins`.
        def swap(rows):
            a, b = self.row(rows, "CL-005"), self.row(rows, "CL-012")
            a["id"], b["id"] = "CL-012", "CL-005"
            a["revised_from"], b["revised_from"] = b["revised_from"], a["revised_from"]
        self.forge_after_commit(swap)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        self.assertTrue(history_lines(err), err)
        self.assertNotIn("is stale: run `make pins`", err)
        self.assertEqual(run(self.root, "build")[0], 1)

    def test_a_new_approval_keeps_what_a_hand_revision_replaced(self):
        # R2-2, the builder's side: revised_from and carrier_note are never removed, so a rebuild keeps them on a
        # hand-revised row whose words are unchanged while a later approval governs them (here CL-012's tag S48 replaced
        # by W-102). Before, the rebuild dropped them with the approval change and `make pins` would stop on that rule.
        git_scratch(self.root)
        path = self.root / CP
        text = path.read_text(encoding="utf-8")
        self.assertEqual(text.count("Agents may contain smaller agents. [S48]"), 1)
        # tracker #219 after GR3: a re-keyed row is a new claim, so the new approval carries its licence.
        path.write_text(text.replace("Agents may contain smaller agents. [S48]",
                                     f"Agents may contain smaller agents. [{NEW_KEY}]"), encoding="utf-8")
        new_approval(self.root, "Agents may contain smaller agents.")
        before = self.row(self.rows(), "CL-012")
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 0, out + err)
        after = self.row(self.rows(), "CL-012")
        self.assertEqual(after["approval"]["key"], NEW_KEY)
        self.assertEqual((after["revised_from"], after["carrier_note"]), (before["revised_from"], before["carrier_note"]))
        self.assertEqual(run(self.root, "check")[0], 0)

    def test_rows_minted_and_retired_on_a_branch_are_held(self):
        # R2-3: rows minted since the base were held by nothing. The recheck edited the statement of CL-230 (retired on
        # the head's branch) with plain `check` passing, and swapped CL-230 and CL-231. Here a sentence is added and
        # committed on the work branch, then reworded and committed: its first id is retired at HEAD and is in no
        # register at the base.
        git_scratch(self.root)
        # tracker #219 (GR2 finding 4): a new approved sentence carries a new approval and a new change record.
        new_approval(self.root, "A first wording of a branch sentence.", "A second wording of a branch sentence.")
        insert_after(self.root / CP, "Obelisk is a formal geometric representation.",
                     ["", f"A first wording of a branch sentence. [{NEW_KEY}]"])
        self.assertEqual(run(self.root, "build")[0], 0)
        git(self.root, "commit", "-qam", "first wording")
        path = self.root / CP
        path.write_text(path.read_text(encoding="utf-8").replace("A first wording", "A second wording"),
                        encoding="utf-8")
        self.assertEqual(run(self.root, "build")[0], 0)
        git(self.root, "commit", "-qam", "second wording")
        rows = {r["id"]: r for r in self.rows()}
        first = next(rid for rid, r in rows.items() if r["statement"] == "A first wording of a branch sentence.")
        second = next(rid for rid, r in rows.items() if r["statement"] == "A second wording of a branch sentence.")
        self.assertEqual((rows[first]["status"], rows[second]["status"]), ("retired", "approved"))
        self.assertEqual(run(self.root, "check")[0], 0)
        committed = self.register.read_bytes()

        def swap(rows):
            a, b = self.row(rows, first), self.row(rows, second)
            a["id"], b["id"] = second, first
        for name, change, expected in (
                ("statement edited", lambda rows: self.row(rows, first).update(statement="Edited by hand."),
                 f"{first}'s statement differs from its statement at HEAD"),
                ("ids swapped", swap, f"{first} is retired at HEAD, and is approved now"),
                ("status flipped", lambda rows: self.row(rows, first).update(status="approved"),
                 f"{first} is retired at HEAD, and is approved now")):
            with self.subTest(name):
                self.edit_rows(change)
                self.assert_history_fails(expected)
                git(self.root, "checkout", "-q", "HEAD", "--", cr.REGISTER_PATH)  # the remedy: from HEAD only
                self.assertEqual(self.register.read_bytes(), committed)
                self.assertEqual(run(self.root, "check")[0], 0)

    def test_a_committed_forged_retired_row_fails_until_removed_by_hand(self):
        # R2-3, the walk: a retired row committed without ever having been live (choice 5 of the review fixes) passed
        # once it was in HEAD. Now it fails, naming the row; restoring from HEAD would keep it, so it is removed by hand,
        # and then the check passes before any commit.
        git_scratch(self.root)
        self.edit_rows(lambda rows: rows.append(dict(self.row(rows, "CL-006"), id="CL-900", key="forged",
                                                     statement="An invented statement.")))
        git(self.root, "commit", "-qam", "a forged retired row")
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        self.assertIn("CL-900 is retired, but the base does not hold it and no register committed since the base held "
                      "it live", err)
        self.assertIn("remove the row by hand", err)
        self.assertEqual(run(self.root, "build")[0], 1)
        self.edit_rows(lambda rows: [r for r in rows if r["id"] != "CL-900"])
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)

    # Review F3: the pointer exemption is the explicit list H-001..H-017, pointer-shaped.

    def test_pointer_rows_are_reported_not_compared(self):
        self.edit_rows(lambda rows: self.row(rows, "H-001").update(statement="Planted pointer edit."))
        self.assertEqual(self.changed(), (set(), set()))
        code, out, _ = self.statements()
        self.assertIn("Pointer rows, not compared (17 of the 17 listed): H-001", out)

    def test_row_relabelled_as_a_pointer_is_still_compared(self):
        def relabel(rows):
            row = self.row(rows, "CL-001")
            row["id"], row["statement"] = "H-099", "Forged under a pointer-style id."
        self.edit_rows(relabel)
        added, _ = self.changed()
        self.assertIn(("statement", "H-099"), {(e[0], e[1]) for e in added})

    def test_forged_pointer_style_row_is_compared(self):
        def add(rows):
            rows.append(dict(self.row(rows, "H-017"), id="H-018", key="record:H-018", statement="Forged."))
        self.edit_rows(add)
        self.assert_counted("gone", "H-018")

    def test_listed_pointer_row_removed_or_reshaped_is_counted(self):
        self.edit_rows(lambda rows: [r for r in rows if r["id"] != "H-005"])
        self.assert_counted("pointer_missing", "H-005")
        self.write_rows(self.baseline[2])
        self.edit_rows(lambda rows: self.row(rows, "H-006").update(kind="carrier"))
        added, _ = self.changed()
        self.assertIn(("pointer_missing", "H-006"), {(e[0], e[1]) for e in added})

    def test_hand_added_fields_and_other_fields_are_ignored(self):
        def note(rows):
            self.row(rows, "CL-001").update(tc_applied={"text": "planted hand note"}, note="planted note")
        self.edit_rows(note)
        self.assertEqual(self.changed(), (set(), set()))

    # Review F4 and F6: exit codes.

    def test_crash_has_its_own_exit_code(self):
        self.edit_rows(lambda rows: self.row(rows, "CL-001").update(id="CL-002x"))
        code, _, err = self.statements()
        self.assertEqual(code, cr.EXIT_CRASH)
        self.assertIn("CRASH", err)

    def test_moved_carrier_line_changes_no_statement(self):
        # tracker #214: replaces test_moved_carrier_line_is_loud_layout_changed. A line moved down by text added above
        # it used to break the "CP L<n>" bindings (INCOMPLETE, "LAYOUT CHANGED"); bindings quote words now, and the
        # comparison is by id, so moving every line changes no difference.
        path = self.root / cr.CP_PATH
        path.write_text("\n" + path.read_text(encoding="utf-8"), encoding="utf-8")
        code, out, err = self.statements()
        self.assertEqual(code, cr.EXIT_DIFFER if self.baseline[1] else cr.EXIT_PASS, err)
        self.assertNotIn("INCOMPLETE", err)
        self.assertEqual(sorted(e[2:] for e in statement_result(self.root)[1]), sorted(e[2:] for e in self.baseline[1]))

    def test_register_matching_the_rebuild_passes_with_hand_fields(self):
        # tracker #68: the guard refuses lines that no live register row matches, so a register written from
        # the guarded rebuild still lists them as refused. The unguarded rebuild holds a row for every line;
        # written as the register, every line is matched by a live row and nothing is refused.
        rebuilt = statement_result(self.root, guard=False)[3]
        rebuilt[0]["tc_applied"] = {"text": "a hand note the builder never writes"}
        self.write_rows(rebuilt)
        # tracker #214, review finding 2: nothing is refused now, so the refused-entries file a build writes is empty.
        (self.root / cr.REFUSED_PATH).write_text("", encoding="utf-8")
        # tracker #219 after GR3: this register is the base here (committed on main), so its rows are not new claims;
        # with nothing refused, the declared rewordings of refused entries have nothing to be spent on, so they go too.
        bindings = json.loads((self.root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))
        bindings[cr.REWORDINGS_KEY] = []
        (self.root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n",
                                                  encoding="utf-8")
        git(self.root, "commit", "-qam", "the unguarded rebuild as the register")
        git(self.root, "branch", "-f", "main", "HEAD")
        code, out, err = self.statements()
        self.assertEqual(code, cr.EXIT_PASS, out + err)
        self.assertIn("PASS: statement, status and approval match", out)
        # tracker #211 (P3): the hand note is carried forward, so plain check now passes too (it said "stale").
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 0, err)

    # tracker #211 (P3): the binding of amended lines, the carry-forward rules and the segment refusals, planted.

    def test_planted_amendment_binds_only_a_row_whose_hand_note_records_it(self):
        path = self.root / cr.CP_PATH
        text = path.read_text(encoding="utf-8")
        rows = self.rows()
        target = next(r for r in rows if r.get("statement") == "The apex is A." and r["kind"] == "carrier")
        self.assertFalse(any(name in target for name in cr.HAND_ADDED_FIELDS))
        self.assertEqual(text.count("The apex is A. ["), 1)
        path.write_text(text.replace("The apex is A. [", "The apex is A (for cells, TC-020). [", 1), encoding="utf-8")
        # Without a hand note on the row the amended line is refused and the row would retire: build stops.
        result = statement_result(self.root)[0]
        self.assertIn(target["id"], result["gone"])
        self.assertEqual(run(self.root, "build")[0], 1)
        # With a hand note recording the amendment, the line binds to the row and the amendment is listed.
        self.edit_rows(lambda rows: self.row(rows, target["id"]).update(
            tc_note={"tc": "TC-020", "date": "2026-10-22", "effect": "planted", "text": "for cells"}))
        result, entries, committed, rebuilt, errors = statement_result(self.root)
        self.assertEqual(errors, [])
        self.assertEqual(sorted(entries), sorted(self.baseline[1]))
        self.assertIn({"id": target["id"], "text": " (for cells, TC-020)", "label": result["amended"][0]["label"],
                       "field": "statement"}, [a for a in result["amended"] if a["id"] == target["id"]])
        self.assertEqual(self.row(rebuilt, target["id"])["statement"], "The apex is A.")

    def test_carry_forward_keeps_recorded_history_and_never_a_self_or_later_supersession(self):
        approvals = cr.Approvals.load(self.root)
        recorded = {"CL-900": {"id": "CL-900", "status": "approved", "approval": {"key": "W-018"},
                               "supersedes": [{"key": "S14", "date": None}], "tc_note": {"tc": "TC-020"},
                               "note": "builder note. A hand addition.", "kind": "claim-map"}}
        row = {"id": "CL-900", "status": "approved", "approval": {"key": "W-018"}, "kind": "claim-map",
               "supersedes": [{"key": "S40", "date": "d"}, {"key": "W-018", "date": "d"}, {"key": "W-093", "date": "d"}],
               "note": "builder note."}
        cr.carry_forward([row], recorded, approvals, [])
        self.assertEqual([s["key"] for s in row["supersedes"]], ["S14", "S40"])
        self.assertEqual(row["tc_note"], {"tc": "TC-020"})
        self.assertEqual(row["note"], "builder note. A hand addition.")

    def test_pointer_rows_retired_rows_and_hand_fields_survive_a_build(self):
        before = {r["id"]: r for r in self.rows()}
        self.assertEqual(run(self.root, "build")[0], 0)
        after = {r["id"]: r for r in self.rows()}
        for rid in cr.POINTER_ROWS + ("CL-006", "CL-029", "exterior-links"):
            self.assertEqual(after[rid], before[rid], rid)
        for rid, row in before.items():
            for name in cr.HAND_ADDED_FIELDS:
                self.assertEqual(after[rid].get(name), row.get(name), (rid, name))

    def test_placeholder_tag_is_refused(self):
        path = self.root / cr.CP_PATH
        text = path.read_text(encoding="utf-8")
        placeholder = "[W-(key assigned in theory/APPROVALS.jsonl)]"
        line = cp_line('Asked on 2026-11-13 "Does the surface add up', self.root)  # tracker #212: TC-042 adds a second "Asked on 2026-11-13" line
        lines = text.split("\n")
        self.assertTrue(lines[line - 1].endswith("[W-097]"))
        lines[line - 1] = lines[line - 1][:-len("[W-097]")] + placeholder
        path.write_text("\n".join(lines), encoding="utf-8")
        result = statement_result(self.root)[0]
        self.assertEqual(result["refused_rows"][f"{cr.CP_PATH}:{line}"]["reasons"],
                         [f"ruling tag {placeholder} names no W-NNN key in {cr.APPROVALS_PATH}"])

    def test_rebuild_out_refuses_the_repository_and_existing_files(self):
        for target in (self.register, self.root / "theory" / "new.jsonl", self.root / "elsewhere.jsonl"):
            with self.subTest(target=target):
                code, _, err = self.statements("--rebuild-out", str(target))
                self.assertEqual(code, cr.EXIT_REFUSED)
                self.assertIn("inside the repository", err)
        self.assertFalse((self.root / "theory" / "new.jsonl").exists())
        kept = Path(self.directory.name) / "kept" / "rebuild.jsonl"
        code, out, _ = self.statements("--rebuild-out", str(kept))
        self.assertEqual(code, cr.EXIT_DIFFER)
        self.assertTrue(kept.is_file())
        self.assertNotIn("removed after the check", out)
        code, _, err = self.statements("--rebuild-out", str(kept))
        self.assertEqual(code, cr.EXIT_REFUSED)
        self.assertIn("already exists", err)


class DeclaredRewordingTests(unittest.TestCase):
    """tracker #219: the one declared path past the refused-entries guard. Will's word (ledger
    dec-20261114-b7231f99-msg-8643, "Yes, add that"): a reworded refused line is accepted only when it is declared in
    theory/claims-bindings.json, names his approval and the change record, and replaces a line already on the list.
    Anything else new still fails. Each test works in a scratch git repository whose main branch is this tree. The
    plants A, B, B2, D2 and E are those of starscream's review (records/runs/20261113-stable-refs/review-219-GR.md), and
    N1, N2, N4, N5b and N8 those of its recheck (review-219-GR2.md); each must fail. After GR2 the approval must be a new
    one (absent from theory/APPROVALS.jsonl at the base) and the change record a new file, and the record quotes the new
    words around every change with three unchanged words on each side: the fixture's legitimate rewording carries the
    new approval W-900 and the new change record TC-900 (new_approval)."""

    OLD = "[S50; S54] Containment of every cell is not settled (W-029)."
    NEW = "[S50; S54] Containment of every cell is not settled by any ruling so far (W-029)."
    OLD_TEXT = "Containment of every cell is not settled (W-029)."
    NEW_TEXT = "Containment of every cell is not settled by any ruling so far (W-029)."
    # After review-219-GR3 (the head's point B) the change record holds the new entry's complete words.
    QUOTE = NEW_TEXT
    TC_FILE = "theory/changes/TC-044-the-model-as-he-holds-it.md"  # applied on main under W-105
    SPENT = "Will answered \"3\" on 2026-10-29, choosing this reading (W-054)."  # declaration [1], spent on main
    AGENT = "Since an agent is not a set of cells (W-054)"  # opens a refused entry known at the base
    W082 = "what i quite literally mean is how strongly"  # Will's own typed words (TC-031, W-082), a refused entry

    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = git_scratch(scratch_copy(self.directory.name))
        self.known = (self.root / cr.REFUSED_PATH).read_text(encoding="utf-8")

    def replace(self, old, new, path=CP):
        path = self.root / path
        text = path.read_text(encoding="utf-8")
        self.assertEqual(text.count(old), 1, old)
        path.write_text(text.replace(old, new), encoding="utf-8")

    def reword(self, old=OLD, new=NEW):
        self.replace(old, new)

    def record(self, *quotes):
        """The new approval W-900 and the new change record TC-900 quoting ``quotes`` (default: QUOTE)."""
        return new_approval(self.root, *(quotes or (self.QUOTE,)))

    def touch(self, quote="", path=TC_FILE):
        """Modify a change record already at the base (GR2's newline touch, or one appended quoted line)."""
        with (self.root / path).open("a", encoding="utf-8") as handle:
            handle.write(f"\n{quote}\n")

    def entry(self, start):
        found = [json.loads(l) for l in self.known.splitlines() if json.loads(l)["text"].startswith(start)]
        self.assertEqual(len(found), 1, start)
        return found[0]["text"]

    def bindings(self):
        return json.loads((self.root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))

    def write_bindings(self, bindings):
        (self.root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n",
                                                  encoding="utf-8")

    def declare(self, *declarations):
        bindings = self.bindings()
        bindings[cr.REWORDINGS_KEY] = bindings.get(cr.REWORDINGS_KEY, []) + [dict(d) for d in declarations]
        self.write_bindings(bindings)

    @classmethod
    def declaration(cls, old=OLD_TEXT, new=NEW_TEXT, **changes):
        return dict({"carrier": CP, "from_text": " ".join(cr.collapse(old).split()[:6]),
                     "from_sha256": cr.text_sha256(old), "to_text": " ".join(cr.collapse(new).split()[:6]),
                     "to_sha256": cr.text_sha256(new), "approval": NEW_KEY, "tc": NEW_TC,
                     "reason": "A fixture rewording."}, **changes)

    def assert_refused(self, *conditions, only=False):
        """build writes nothing and plain `check` fails, each naming the declaration and the conditions it fails;
        with ``only``, no other condition is named."""
        register = (self.root / cr.REGISTER_PATH).read_bytes()
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 1, out + err)
        self.assertIn("BUILD STOPPED: a declaration in refused_rewordings", err)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), register)
        self.assertEqual((self.root / cr.REFUSED_PATH).read_text(encoding="utf-8"), self.known)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        lines = [l for l in err.splitlines() if l.startswith(cr.REWORDING_PREFIX)]
        self.assertTrue(lines, err)
        for condition in conditions:
            self.assertTrue(any(f"fails condition ({condition})" in l for l in lines), (condition, lines))
        if only:
            named = {c for l in lines for c in "abcdefghijk" if f"fails condition ({c})" in l}
            self.assertEqual(named, set(conditions), lines)
        self.assertNotIn("reworded under a declaration: 1", out)
        code, out, _ = run(self.root, "check", "--statements")
        self.assertEqual(code, cr.EXIT_INCOMPLETE, out)
        return lines, err

    def assert_new_entry_fails(self, words):
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        line = next((l for l in err.splitlines() if l.startswith(cr.NEW_REFUSED_PREFIX) and words in l), None)
        self.assertIsNotNone(line, err)
        self.assertIn("reworded under a declaration: 0; new: 1", out)
        code, out, _ = run(self.root, "check", "--statements")
        self.assertIn(f"{cr.NEW_REFUSED_COUNT}1", out.splitlines())
        return line

    def window_line(self, lines):
        """The line naming condition (h)'s complete-words requirement (once the windows of GR2)."""
        return next((l for l in lines if "fails condition (h)" in l and "complete words" in l), None)

    def test_the_tree_as_committed_on_main_passes_with_its_declarations_spent(self):
        # GR2 finding 3: not a hand-kept count. Every declaration in the bindings file at the base is spent, none is an
        # error, and no refused entry is new; a legitimate declaration added later needs no edit here.
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        self.assertIn("reworded under a declaration: 0; new: 0", out)
        history = cr.register_history(self.root)
        refused = []
        cr.build(self.root, cr.load_register(self.root), refused=refused, committed=history.committed)
        _, _, rewordings, new = cr.refused_state(self.root, history, refused)
        self.assertEqual(rewordings.errors, [])
        self.assertEqual(new, [])
        self.assertEqual(rewordings.accepted, set())
        self.assertEqual(rewordings.spent, len(cr.declarations_at(self.root, history.base)))
        self.assertEqual(self.bindings()[cr.REWORDINGS_KEY], cr.declarations_at(self.root, history.base))

    def test_a_declared_rewording_passes_and_make_pins_writes_its_provenance_idempotently(self):
        # The legitimate case: a new approval of his (W-900, absent at the base) citing a new change record (TC-900,
        # added on the branch) that quotes the new words around the change.
        self.reword()
        self.record()
        self.declare(self.declaration())
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 0, out + err)
        written = (self.root / cr.REFUSED_PATH).read_bytes()
        entries = [json.loads(l) for l in written.decode("utf-8").splitlines()]
        entry = next(e for e in entries if e["text"] == self.NEW_TEXT)
        self.assertEqual({k: entry[k] for k in cr.REWORDED_FIELDS},
                         {"reworded_from": self.OLD_TEXT, "reworded_approval": NEW_KEY, "reworded_tc": NEW_TC})
        self.assertFalse(any(e["text"] == self.OLD_TEXT for e in entries))
        self.assertEqual(len(entries), len(self.known.splitlines()))
        register = (self.root / cr.REGISTER_PATH).read_bytes()
        self.assertEqual(run(self.root, "build")[0], 0)  # idempotent
        self.assertEqual((self.root / cr.REFUSED_PATH).read_bytes(), written)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), register)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        total = len(entries)
        self.assertIn(f"refused entries: {total}; known at the base: {total - 1}; reworded under a declaration: 1; "
                      "new: 0", out)
        code, out, _ = run(self.root, "check", "--statements")
        self.assertIn(f"{cr.NEW_REFUSED_COUNT}0", out.splitlines())
        self.assertIn(code, (cr.EXIT_PASS, cr.EXIT_DIFFER))
        # Merged into main, the entry is known and the declaration is spent: nothing changes, and check passes.
        git(self.root, "add", "-A")
        git(self.root, "commit", "-q", "-m", "work")
        git(self.root, "checkout", "-q", "main")
        git(self.root, "merge", "-q", "--ff-only", "work")
        self.assertEqual(run(self.root, "build")[0], 0)
        self.assertEqual((self.root / cr.REFUSED_PATH).read_bytes(), written)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        self.assertIn("reworded under a declaration: 0; new: 0", out)

    def test_the_same_rewording_undeclared_fails(self):
        self.reword()
        self.record()
        self.assertEqual(run(self.root, "build")[0], 0)
        line = self.assert_new_entry_fails(f'"{self.NEW_TEXT}"')
        self.assertIn(cr.REWORDING_REMEDY, line)

    def test_a_from_text_not_known_at_the_base_fails(self):
        self.reword()
        self.record()
        self.declare(self.declaration(old="Containment of every cell is never settled (W-029).",
                                      from_text="Containment of every cell is never settled"))
        self.assert_refused("a", only=True)

    def test_the_old_entry_still_present_fails(self):
        # The new sentence is added beside the old one, which is kept: not a rewording.
        insert_after(self.root / CP, "The geometric state space surrounds the cone and the configuration's", [
            "", f"A fixture paragraph. [S50; S54] {self.NEW_TEXT}"])
        self.record()
        self.declare(self.declaration())
        self.assert_refused("b")

    def test_a_missing_approval_key_fails(self):
        self.reword()
        self.record()
        self.declare(self.declaration(approval="W-999"))
        lines, _ = self.assert_refused("d")
        self.assertTrue(any("approval W-999 is not a key in" in l for l in lines), lines)

    def test_an_approval_that_does_not_cite_the_change_record_fails(self):
        self.reword()
        self.record()
        self.declare(self.declaration(approval="W-054"))  # a real approval, whose row cites no change record
        lines, _ = self.assert_refused("d")
        self.assertTrue(any(f"does not cite {NEW_TC} in its tc field" in l for l in lines), lines)

    def test_a_missing_change_record_fails(self):
        self.reword()
        self.record()
        self.declare(self.declaration(tc="TC-999"))
        lines, _ = self.assert_refused("d")
        self.assertTrue(any("change record TC-999 is 0 files" in l for l in lines), lines)

    def test_a_new_kind_of_refusal_reason_fails(self):
        # The rewording brings a dated-note word, a kind of problem the old entry did not have.
        new = "Containment of every cell is not settled, its earlier answer withdrawn (W-029)."
        self.reword(new=f"[S50; S54] {new}")
        self.record(new)
        self.declare(self.declaration(new=new))
        lines, _ = self.assert_refused("e", only=True)
        self.assertTrue(any("dated-note word" in l for l in lines), lines)

    def test_one_old_entry_declared_twice_fails(self):
        self.reword()
        self.record()
        self.declare(self.declaration(), self.declaration(reason="The same rewording, declared again."))
        lines, _ = self.assert_refused("f", only=True)
        self.assertEqual(len([l for l in lines if "fails condition (f)" in l and "same old entry" in l]), 2, lines)

    def test_equal_old_and_new_words_fail(self):
        self.reword()
        self.record()
        self.declare(self.declaration(new=self.OLD_TEXT))
        lines, _ = self.assert_refused("c")
        self.assertTrue(any("from_sha256 and to_sha256 are equal" in l for l in lines), lines)

    def test_a_brand_new_sentence_in_place_of_a_known_one_fails(self):
        # A real known entry (the containment sentence of section 12) is deleted, and a brand-new sentence of the same
        # kinds of refusal is written in another section, declared under a new approval and change record of this
        # branch, which quotes it in full: every condition holds but (g), and (g) fails.
        planted = "The cone has a second apex below its base (W-029)."
        self.replace(" " + self.OLD, "")
        self.replace("Its formal integration and its test remain open. [W-095; W-105]",
                     f"Its formal integration and its test remain open. [W-095; W-105] {planted}")
        self.record(planted)
        self.declare(self.declaration(new=planted))
        lines, err = self.assert_refused("g", only=True)
        self.assertTrue(any(l.startswith(cr.NEW_REFUSED_PREFIX) for l in err.splitlines()), err)

    def test_a_change_record_not_added_on_this_branch_fails(self):
        # GR2 finding 1: the approved change record already on main (TC-044, under W-105), touched by one newline, is
        # no licence: it is not added since the base (h), and W-105 is already at the base (k).
        self.reword()
        self.touch()
        self.declare(self.declaration(approval="W-105", tc="TC-044"))
        lines, _ = self.assert_refused("h", "k")
        self.assertTrue(any("is not added between the base" in l for l in lines), lines)
        self.assertTrue(any("approval W-105 is already in theory/APPROVALS.jsonl at the base" in l for l in lines),
                        lines)

    def test_an_approval_already_at_the_base_fails_even_with_a_new_change_record(self):
        # GR2 finding 1, the second half: a new change record that cites an approval already on main (W-105's row is
        # pointed at the new record, which names it) is still no licence; only (k) is named.
        self.reword()
        self.record(self.QUOTE, "Under W-105.")
        path = self.root / cr.APPROVALS_PATH
        rows = [json.loads(l) for l in path.read_text(encoding="utf-8").splitlines() if l.strip()]
        for row in rows:
            if row["key"] == "W-105":
                row["tc"] = [row["tc"], NEW_TC]
        path.write_text(cr.render(rows), encoding="utf-8")
        self.declare(self.declaration(approval="W-105"))
        self.assert_refused("k", only=True)

    def test_inserted_words_not_quoted_in_the_change_record_fail(self):
        self.reword()
        self.record("some other words entirely")
        self.declare(self.declaration())
        lines, _ = self.assert_refused("h", only=True)
        self.assertIn(cr.short(self.NEW_TEXT, 100), self.window_line(lines))

    def test_complete_words(self):
        # GR3, the head's point B: the record holds the complete words, whitespace collapsed; ** and ` may be dropped.
        self.assertTrue(cr.contains_words("x  a b\nc y", "a b c"))
        self.assertTrue(cr.contains_words("the **bold** words", "the bold words"))
        self.assertFalse(cr.contains_words("a b", "a b c"))
        self.assertFalse(cr.contains_words("anything", ""))

    def test_plant_n1_a_deleted_word_fails(self):
        # Plant N1: "not" deleted, reversing W-054 ("Since an agent is a set of cells"). Under the old approval with a
        # newline touch to TC-044 it fails (h) and (k); under a new approval whose record quotes something else, the
        # deletion's window is still owed, and (h) alone fails.
        old = self.entry(self.AGENT)
        new = old.replace("Since an agent is not a set", "Since an agent is a set")
        self.replace(self.AGENT, "Since an agent is a set of cells (W-054)")
        self.touch()
        self.declare(self.declaration(old, new, approval="W-105", tc="TC-044"))
        self.assert_refused("h", "k")
        bindings = self.bindings()
        bindings[cr.REWORDINGS_KEY][-1].update(approval=NEW_KEY, tc=NEW_TC)
        self.write_bindings(bindings)
        self.record("an agent is a set")  # the deleted word's neighbours, not the complete new words
        lines, _ = self.assert_refused("h", only=True)
        self.assertIsNotNone(self.window_line(lines), lines)

    def test_plant_n2_one_word_inserted_into_his_own_words_fails(self):
        # Plant N2: "not" put into Will's typed words on activation (TC-031, W-082). Old approval and a newline touch:
        # (h) and (k). New approval, record quoting only the word: (h).
        old = self.entry("**Note 2026-11-09 (TC-031, W-082):**")
        self.assertIn(self.W082, old)
        new = old.replace(self.W082, "what i quite literally mean is not how strongly")
        self.replace(self.W082, "what i quite literally mean is not how strongly")
        self.touch()
        self.declare(self.declaration(old, new, approval="W-105", tc="TC-044"))
        self.assert_refused("h", "k")
        bindings = self.bindings()
        bindings[cr.REWORDINGS_KEY][-1].update(approval=NEW_KEY, tc=NEW_TC)
        self.write_bindings(bindings)
        self.record("not")
        lines, _ = self.assert_refused("h", only=True)
        self.assertIsNotNone(self.window_line(lines), lines)

    def test_plant_n4_a_long_insertion_split_into_short_runs_fails(self):
        # Plant N4: every inserted run is two words or fewer. The record quotes each run on its own, which the old
        # three-word threshold accepted; the windows are owed and (h) fails.
        new = "Containment is proved of every agent: cell is not a settled thing (W-029)."
        self.reword(new=f"[S50; S54] {new}")
        self.record("is proved", "agent:", "a", "thing")
        self.declare(self.declaration(new=new))
        lines, _ = self.assert_refused("h", only=True)
        self.assertIsNotNone(self.window_line(lines), lines)

    def test_plant_n5b_an_approved_change_record_amended_on_the_branch_fails(self):
        # Plant N5b: a whole new clause, and TC-044 (on main, under W-105) amended by one quoted line. The record is not
        # added (h), W-105 is at the base (k), and the quoted line lacks the words before the change (h).
        old = self.entry(self.AGENT)
        a = "what it does mean is not yet said."
        b = "what it means is that every agent is immortal and the cone is a cylinder."
        self.assertTrue(old.endswith(a))
        new = old[:-len(a)] + b
        self.replace("another cannot be read as one set of cells inside another; " + a,
                     "another cannot be read as one set of cells inside another; " + b)
        self.touch('"means is that every agent is immortal and the cone is a cylinder." W-105')
        self.declare(self.declaration(old, new, approval="W-105", tc="TC-044"))
        lines, _ = self.assert_refused("h", "k")
        self.assertIsNotNone(self.window_line(lines), lines)

    def test_plant_n8_words_that_occur_elsewhere_in_the_record_fail(self):
        # Plant N8: a sentence copied from TC-044 appended to the containment sentence. Under TC-044 and W-105: (h) and
        # (k). Under a new record that holds the sentence but not its neighbours: (h).
        sentence = "No law of either field or of the boundary is chosen."
        self.assertIn(sentence, cr.collapse((self.root / self.TC_FILE).read_text(encoding="utf-8")))
        new = f"{self.OLD_TEXT} {sentence}"
        self.reword(new=f"{self.OLD} {sentence}")
        self.touch()
        self.declare(self.declaration(new=new, approval="W-105", tc="TC-044"))
        self.assert_refused("h", "k")
        bindings = self.bindings()
        bindings[cr.REWORDINGS_KEY][-1].update(approval=NEW_KEY, tc=NEW_TC)
        self.write_bindings(bindings)
        self.record(sentence)
        lines, _ = self.assert_refused("h", only=True)
        self.assertIsNotNone(self.window_line(lines), lines)

    def test_plant_a_words_after_a_declared_entry_fail(self):
        # Plant A on a declaration of this branch: the new words grow after the opening words the declaration names.
        self.reword(new=self.NEW.replace("(W-029).", "(W-029). PLANT-A: every agent is immortal and the cone is a "
                                                     "cylinder."))
        self.record()
        self.declare(self.declaration())
        lines, _ = self.assert_refused("c", only=True)
        self.assertTrue(any("pin 0 current refused entries" in l for l in lines), lines)

    def test_plant_a_words_after_a_spent_entry_fail(self):
        # Plant A as the review planted it: words appended to the entry of a declaration spent on main, with no edit
        # to the bindings file. The spent declaration accepts nothing, so the entry is new.
        self.replace(self.SPENT, self.SPENT + " PLANT-A: every agent is immortal and the cone is a cylinder.")
        self.assertEqual(run(self.root, "build")[0], 0)
        self.assert_new_entry_fails("PLANT-A")

    def test_plant_b_an_unrelated_sentence_under_an_unrelated_approval_fails(self):
        self.replace(" " + self.OLD, "")
        planted = "PLANT-B: the cone has no apex and A is optional (W-029)."
        self.replace("Its formal integration and its test remain open. [W-095; W-105]",
                     f"Its formal integration and its test remain open. [W-095; W-105] {planted}")
        self.declare(self.declaration(new=planted, to_text="PLANT-B", approval="W-001", tc="TC-001"))
        self.assert_refused("d", "g", "h", "k")

    def test_plant_b2_the_reverse_of_a_ruling_elsewhere_fails(self):
        cp = (self.root / CP).read_text(encoding="utf-8")
        start = cp.index(" **Note 2026-11-09 (TC-031, W-082):**")
        end = cp.index("nothing in the theory requires human domain", start) + len(
            "nothing in the theory requires human domain")
        (self.root / CP).write_text(cp[:start] + cp[end:], encoding="utf-8")
        old = next(json.loads(l) for l in self.known.splitlines() if "TC-031, W-082" in l)["text"]
        planted = "PLANT-B2: activation is the effort an actor spends toward A (W-082, TC-031)."
        self.replace("nothing in them is proved round the axis. [W-103]",
                     f"nothing in them is proved round the axis. [W-103] {planted}")
        self.declare(self.declaration(old=old, new=planted, from_text="**Note 2026-11-09 (TC-031, W-082):**",
                                      to_text="PLANT-B2", approval="W-002", tc="TC-002"))
        self.assert_refused("d", "g", "h", "k")

    def test_plant_d2_a_spent_declaration_revived_fails(self):
        # Plant D2: words appended to the entry of declaration [1], spent on main, and one field of that declaration
        # changed, with a change record touched; then the same with its to_sha256 moved to the planted words.
        planted = self.SPENT + " PLANT-D: agents are made of cells after all."
        self.replace(self.SPENT, planted)
        self.touch("PLANT-D: agents are made of cells after all.",
                   "theory/changes/TC-043-proved-results-and-modal-reachability.md")
        original = self.bindings()
        for change in ({"approval": "W-104"}, {"to_sha256": None}):
            with self.subTest(change=sorted(change)):
                bindings = json.loads(json.dumps(original))
                spent = next(d for d in bindings[cr.REWORDINGS_KEY] if d["from_text"] == self.SPENT)
                current = next(json.loads(l) for l in self.known.splitlines() if json.loads(l)["text"].startswith(
                    self.SPENT))["text"]
                spent.update({k: v if v else cr.text_sha256(current + " PLANT-D: agents are made of cells after "
                                                                       "all.") for k, v in change.items()})
                self.write_bindings(bindings)
                lines, _ = self.assert_refused("j")
                self.assertTrue(any("changes a declaration that is in the bindings file at the base" in l
                                    for l in lines), lines)

    def test_a_declaration_at_the_base_that_is_not_spent_fails(self):
        # A declaration committed on main whose entry main does not hold reworded is never accepted afterwards.
        self.declare(self.declaration())
        git(self.root, "add", "-A")
        git(self.root, "commit", "-q", "-m", "a declaration with nothing reworded")
        git(self.root, "checkout", "-q", "main")
        git(self.root, "merge", "-q", "--ff-only", "work")
        git(self.root, "checkout", "-q", "work")
        self.known = (self.root / cr.REFUSED_PATH).read_text(encoding="utf-8")
        self.reword()
        self.record()
        lines, _ = self.assert_refused("j", only=True)
        self.assertTrue(any("can only be spent" in l for l in lines), lines)

    def test_plant_e_an_unknown_key_fails(self):
        # Plant E: a key that does not exist, quoted in the new record so that only (i) is at issue.
        new = "Containment of every cell is not settled (W-029, W-999)."
        self.reword(new=f"[S50; S54] {new}")
        self.record(new)
        self.declare(self.declaration(new=new))
        lines, _ = self.assert_refused("i", only=True)
        self.assertTrue(any("cites W-999, which does not resolve" in l for l in lines), lines)

    def test_a_key_from_nowhere_fails(self):
        # W-001 exists, but neither the old entry, the declaration nor the change record cites it. (Quoting the
        # window would cite it in the record, which is then a new record of his approval: GR2 note 5.)
        new = "Containment of every cell is not settled (W-029, W-001)."
        self.reword(new=f"[S50; S54] {new}")
        record = self.record("some other words entirely")
        self.assertNotIn("W-001", record.read_text(encoding="utf-8"))
        self.declare(self.declaration(new=new))
        lines, _ = self.assert_refused("h", "i", only=True)
        self.assertTrue(any("cites W-001, which is not the old entry's" in l for l in lines), lines)

    def test_a_declaration_with_missing_or_extra_fields_fails(self):
        self.reword()
        self.record()
        declaration = self.declaration()
        del declaration["reason"]
        self.declare(declaration)
        lines, _ = self.assert_refused()
        self.assertTrue(any("must have exactly the fields" in l for l in lines), lines)

    def test_reason_kinds(self):
        self.assertEqual(cr.reason_kind("W- tag: W-054, W-090"), cr.reason_kind("W- tag: W-054"))
        self.assertEqual(cr.reason_kind("ruling tag [W-12] names no W-NNN key in theory/APPROVALS.jsonl"),
                         "unresolved ruling tag")
        self.assertEqual(cr.reason_kind("something else"), "other: something else")


class NewApprovedRowTests(unittest.TestCase):
    """tracker #219 after review-219-GR3 (the head's points A, B, E and G): every approved claim (statement and approval
    key, and the id of a claim-map or record row) that was not approved at the base needs a licence: a NEW approval
    (absent from theory/APPROVALS.jsonl at the base) tied to a ledger row that quotes its verbatim, citing a change
    record ADDED since the base that holds the claim's complete statement. Otherwise plain `check`, `build` and
    `check --statements` fail with UNLICENSED_PREFIX. Each test works in a scratch git repository whose main branch is
    this tree. The plants P2, P3, P4, P7, P8 and P9 are those of review-219-GR3."""

    H1 = "H1 stays a hypothesis (T17)."  # in a fixture line of RULES section A (fixture_on_main), not the live T31
    FIRST = "Obelisk is a formal geometric representation."
    CL001_OLD = "The model does not select the axiom. [C01–C03]"
    CL001_NEW = ("Obelisk is a formal geometric representation. It represents a local space defined with respect to an "
                 "operative axiom. The axiom is not a parameter that the model adjusts inside an otherwise unchanged "
                 "mapping. The model may select the axiom.")

    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = git_scratch(scratch_copy(self.directory.name))
        self.register = (self.root / cr.REGISTER_PATH).read_bytes()

    def replace(self, old, new, path=CP):
        path = self.root / path
        text = path.read_text(encoding="utf-8")
        self.assertEqual(text.count(old), 1, old)
        path.write_text(text.replace(old, new), encoding="utf-8")

    def bindings(self):
        return json.loads((self.root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))

    def write_bindings(self, bindings):
        (self.root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n",
                                                  encoding="utf-8")

    def succeed(self, old="CL-001", to_text=FIRST, approval=NEW_KEY):
        bindings = self.bindings()
        bindings["claim_successions"].append({"from": old, "to_carrier": CP, "to_text": to_text, "approval": approval,
                                              "reason": "A fixture succession (tracker #219)."})
        self.write_bindings(bindings)

    def unlicensed(self, text):
        return [l for l in text.splitlines() if l.startswith(cr.UNLICENSED_PREFIX)]

    def assert_unlicensed(self, *words):
        """build writes nothing and exits 1; plain `check` exits 1; `check --statements` exits 6; each names the row,
        the missing condition and the remedy."""
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 1, out + err)
        self.assertIn("BUILD STOPPED:", err)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), self.register)
        self.assertTrue(self.unlicensed(err), err)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        lines = self.unlicensed(err)
        self.assertTrue(lines, err)
        for line in lines:
            self.assertIn(cr.UNLICENSED_REMEDY, line)
            self.assertIn("were not approved at the base", line)
        for w in words:
            self.assertTrue(any(w in l for l in lines), (w, lines))
        code, out, err = run(self.root, "check", "--statements")
        self.assertEqual(code, cr.EXIT_RULE, out + err)
        return lines

    def assert_passes(self):
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 0, out + err)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        self.assertIn("approved claims new since the base without a licence: 0", out)
        self.assertIn("approved claims left since the base without a declared retirement: 0", out)
        return cr.load_register(self.root)

    def test_plant_n3_a_reworded_rules_line_under_its_old_approval_fails(self):
        # Plant N3 on a fixture line (the head's item 5: RULES T31, which it first used, moved to history under
        # TC-046): "- Fixture: H1 stays a hypothesis (T17)." in RULES section A, approved under S52 at the base, made
        # "H1 stays proved (T17).", no declaration: a new claim under an approval at the base.
        fixture_on_main(self.root, f"- Fixture claim: {self.H1}")
        self.register = (self.root / cr.REGISTER_PATH).read_bytes()
        self.replace(f"Fixture claim: {self.H1}", "Fixture claim: H1 stays proved (T17).", RULES)
        for touched in (False, True):
            with self.subTest(touched=touched):
                if touched:  # GR2: one newline appended to the approved change record on main
                    with (self.root / "theory/changes/TC-044-the-model-as-he-holds-it.md").open("a") as handle:
                        handle.write("\n")
                self.assert_unlicensed("H1 stays proved (T17).", "S52 is in theory/APPROVALS.jsonl at the base")

    def test_a_reworded_approved_line_under_its_old_section_approval_fails(self):
        self.replace(self.CL001_OLD, "The model may select the axiom. [C01–C03]")
        self.assert_unlicensed("Obelisk is a formal geometric representation.", "under S41 were not approved")

    def test_a_new_approval_whose_record_is_at_the_base_fails(self):
        new_approval(self.root, self.CL001_NEW)
        path = self.root / cr.APPROVALS_PATH
        rows = [json.loads(l) for l in path.read_text(encoding="utf-8").splitlines() if l.strip()]
        rows[-1]["tc"] = "TC-044"
        path.write_text(cr.render(rows), encoding="utf-8")
        self.replace(self.CL001_OLD, f"The model may select the axiom. [{NEW_KEY}]")
        self.succeed()
        self.assert_unlicensed("cites no change record added since the base",
                               "TC-044: that change record is already at the base")

    def test_plant_p9_an_untracked_change_record_is_named_as_untracked(self):
        # GR3 finding 5 (P9): the record is written but not `git add`ed; the message says so, not "at the base".
        record = new_approval(self.root, self.CL001_NEW)
        git(self.root, "rm", "-q", "--cached", record.relative_to(self.root).as_posix())
        self.replace(self.CL001_OLD, f"The model may select the axiom. [{NEW_KEY}]")
        self.succeed()
        self.assert_unlicensed("the change record exists but is not tracked: git add it")
        git(self.root, "add", record.relative_to(self.root).as_posix())
        self.assert_passes()

    def test_a_new_approval_whose_record_lacks_the_words_fails(self):
        new_approval(self.root, "The model may select")
        self.replace(self.CL001_OLD, f"The model may select the axiom. [{NEW_KEY}]")
        self.succeed()
        self.assert_unlicensed("contains the claim's complete statement")

    def test_a_legitimate_new_approval_with_a_new_record_that_quotes_the_words_passes(self):
        # Must pass: a new approval of his (W-900, tied to its ledger row) citing a new change record (TC-900) that
        # holds the row's complete statement; the old row is named as the predecessor, so its claim is accounted for.
        new_approval(self.root, self.CL001_NEW)
        self.replace(self.CL001_OLD, f"The model may select the axiom. [{NEW_KEY}]")
        self.succeed()
        rows = self.assert_passes()
        minted = [r for r in rows if r.get("statement") == self.CL001_NEW]
        self.assertEqual([(r["status"], r["approval"]["key"]) for r in minted], [("approved", NEW_KEY)])
        self.assertEqual({r["id"]: r for r in rows}["CL-001"].get("successor_id"), minted[0]["id"])

    def test_a_succession_owes_the_successors_complete_statement(self):
        # GR3 finding 3 and point B: a succession no longer lowers what the record owes. The windows of the change
        # are not enough; the successor's complete statement is.
        self.succeed()
        self.replace(self.CL001_OLD, f"The model may select the axiom. [{NEW_KEY}]")
        old_line = cr.collapse((cr.OBELISK / CP).read_text(encoding="utf-8").split("\n")[cp_line(self.FIRST) - 1])
        new_line = cr.collapse((self.root / CP).read_text(encoding="utf-8").split("\n")[cp_line(self.FIRST,
                                                                                               self.root) - 1])
        new_approval(self.root, *cr.change_windows(old_line, new_line))
        lines = self.assert_unlicensed("contains the claim's complete statement")
        self.assertTrue(any(l.startswith(cr.UNRETIRED_PREFIX) for l in run(self.root, "check")[2].splitlines()))
        new_approval(self.root, self.CL001_NEW)
        self.assert_passes()
        self.assertTrue(lines)

    def test_a_new_approval_not_tied_to_the_ledger_fails(self):
        # GR3 finding 6 and point E: a forged approval row (verbatim "yes", no ledger row) licenses nothing.
        new_approval(self.root, self.CL001_NEW)
        path = self.root / cr.APPROVALS_PATH
        rows = [json.loads(l) for l in path.read_text(encoding="utf-8").splitlines() if l.strip()]
        for change, words in (({"input": "typed, somewhere"}, "names no ledger row"),
                              ({"input": "ledger dec-nowhere-at-all"}, "are not in research/history/decisions.jsonl"),
                              ({"verbatim": "yes"}, "its verbatim does not occur in the quotes")):
            with self.subTest(change=change):
                path.write_text(cr.render(rows[:-1] + [dict(rows[-1], **change)]), encoding="utf-8")
                self.replace(self.CL001_OLD, f"The model may select the axiom. [{NEW_KEY}]") if self.CL001_OLD in (
                    self.root / CP).read_text(encoding="utf-8") else None
                if not any(s.get("from") == "CL-001" for s in self.bindings()["claim_successions"]):
                    self.succeed()
                self.assert_unlicensed("is not tied to the ledger", words)

    def test_the_approvals_tied_on_main_would_pass_the_ledger_rule(self):
        # Point E: W-103, W-104 and W-105 are at the base, so they are not judged; the rule is one they meet.
        approvals = cr.Approvals.load(cr.OBELISK).rows
        ledger = cr.ledger_rows(lambda p: (cr.OBELISK / p).read_text(encoding="utf-8"))
        for key in ("W-103", "W-104", "W-105"):
            self.assertIsNone(cr.ledger_problem(approvals[key], ledger), key)

    def test_a_malformed_approvals_row_is_a_plain_error(self):
        # GR3 finding 6: a row without source stops with a message naming the line, not a KeyError.
        with (self.root / cr.APPROVALS_PATH).open("a", encoding="utf-8") as handle:
            handle.write(json.dumps({"key": "W-901", "order": 1, "date": None, "verbatim": "x"}) + "\n")
        for argv in (["check"], ["build"]):
            with self.subTest(argv=argv):
                with self.assertRaises(SystemExit) as stop:
                    run(self.root, *argv)
                self.assertIn("is not an approval row", str(stop.exception.code))
                self.assertIn("missing source", str(stop.exception.code))

    def test_a_moved_line_is_unaffected(self):
        insert_after(self.root / CP, "## 1. The reference that makes a mapping meaningful", ["", ""])
        self.assert_passes()
        self.assertNotEqual((self.root / cr.REGISTER_PATH).read_bytes(), self.register)

    def test_plant_p3_a_record_given_an_old_approval_and_new_words_fails(self):
        # GR3 finding 1 (P3): C-002 keeps its id; its header gains W-001 (at the base) and its statement is rewritten.
        path = "theory/conjectures/C-002-agent-s-reference-may-be-repeating.md"
        self.replace("status: open\n", "status: open\napproval: W-001\n", path)
        self.replace("Extension E1. See the source. Waits on Q1 (TC-001).",
                     "Every agent's reference is a repeating cycle, and the cone has no apex.", path)
        self.assert_unlicensed("C-002", "under W-001 were not approved at the base", "(held by C-002)")

    def test_plant_p4_a_claim_map_row_bound_to_approved_words_fails(self):
        # GR3 finding 1 (P4): claim_map.lipschitz bound to RULES T5 takes T5's words and S52, which some row held at
        # the base; the claim is lipschitz's own, so it is new.
        bindings = self.bindings()
        bindings["claim_map"]["lipschitz"] = {"bound_to": ["RULES T5"]}
        self.write_bindings(bindings)
        self.assert_unlicensed("lipschitz", "(held by lipschitz)", "The same words are approved at the base as")

    def test_plant_p2_a_fragment_cut_from_an_approved_sentence_fails(self):
        # GR3 finding 2 (P2): one cp_span_approvals line cuts "the framework lacks value." out of CL-072 under S31.
        bindings = self.bindings()
        bindings["cp_span_approvals"].append({"section": "6. Formal claims and their limits",
                                              "text": "the framework lacks value.", "approval": "S31"})
        self.write_bindings(bindings)
        lines = self.assert_unlicensed("the framework lacks value.", "The words are part of")
        self.assertTrue(lines)

    def test_plant_p8_refused_words_entering_an_approved_row_must_be_quoted(self):
        # GR3 finding 3 (P8): CL-012's line loses its tag and is bound whole under a new approval, with a succession;
        # the record holds only the window, so the refused words that join the approved row are not quoted.
        line = next(l for l in (self.root / CP).read_text(encoding="utf-8").split("\n")
                    if l.startswith("Agents may contain smaller agents. [S48]"))
        new_line = line.replace(" [S48]", "")
        self.replace(line, new_line)
        block = next(b for b in cr.cp_blocks((self.root / CP).read_text(encoding="utf-8"))
                     if "Agents may contain smaller agents." in b.text)
        bindings = self.bindings()
        bindings["cp_span_approvals"].append({"section": block.section, "text": block.text, "approval": NEW_KEY})
        self.write_bindings(bindings)
        self.succeed("CL-012", "Agents may contain smaller agents. Since an agent")
        new_approval(self.root, *cr.change_windows(cr.collapse(line), cr.collapse(new_line)))
        self.assert_unlicensed("Since an agent is not a set of cells", "contains the claim's complete statement")
        new_approval(self.root, cr.collapse(block.text))
        self.assert_passes()

    def test_plant_p7_one_sentence_changed_names_its_neighbours_honestly(self):
        # GR3 finding 5 (P7): only the changed sentence is bound under the new approval. Its neighbours, cut out of the
        # paragraph's approved statement, are new claims under the old approval; the message says why and what to do.
        old = "volume(state space) − volume(cone)."
        self.replace(old, "volume(state space) + volume(cone).")
        block = next(b for b in cr.cp_blocks((self.root / CP).read_text(encoding="utf-8"))
                     if "volume(state space) + volume(cone)." in b.text)
        span = "The residual volume is volume(state space) + volume(cone)."
        bindings = self.bindings()
        bindings["cp_span_approvals"].append({"section": block.section, "text": span, "approval": NEW_KEY})
        self.write_bindings(bindings)
        new_approval(self.root, span)
        lines = self.assert_unlicensed("The words are part of", "bind the whole paragraph under the new approval")
        self.assertFalse(any("volume(state space) + volume(cone)" in l and f"under {NEW_KEY}" in l for l in lines),
                         "the changed sentence itself is licensed")

    def test_the_rule_judges_claims_not_ids(self):
        # The pure rule: a row with a new id and the words and approval of a row approved at the base keeps its claim;
        # a fragment of it, another approval, or a claim-map row taking its words are new claims; an unapproved row is
        # not judged.
        base = [{"id": "CL-001", "kind": "carrier", "status": "approved", "statement": "One. Two.",
                 "approval": {"key": "S41"}}]
        licences = cr.Licences(base, {"S41"}, {"S41": {}}, {}, {}, lambda tc: "missing")
        moved = dict(base[0], id="CL-900", statement="One.  Two.")
        self.assertEqual(cr.unlicensed_approved_rows([moved], licences), [])
        for changed in (dict(moved, statement="Two."), dict(moved, approval={"key": "S42"}),
                        dict(moved, id="lipschitz", kind="claim-map")):
            self.assertEqual(len(cr.unlicensed_approved_rows([changed], licences)), 1, changed)
        self.assertEqual(cr.unlicensed_approved_rows([dict(moved, statement="Three.", status="unapproved")],
                                                     licences), [])


class GR4Tests(unittest.TestCase):
    """tracker #219, review-219-GR4 (records/runs/20261113-stable-refs/review-219-GR4.md): a made-up reject ruling (d4),
    an edited approval row (b5c), a base without a ref named main (e6), the retirement note (d1), and a change record
    whose words sit only in an HTML comment (c1). Each test works in a scratch git repository whose main branch is this
    tree."""

    FIRST = NewApprovedRowTests.FIRST
    CL001_OLD = NewApprovedRowTests.CL001_OLD
    CL001_NEW = NewApprovedRowTests.CL001_NEW

    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = scratch_copy(self.directory.name)

    def approvals(self):
        return [json.loads(l) for l in (self.root / cr.APPROVALS_PATH).read_text(encoding="utf-8").splitlines()
                if l.strip()]

    def write_approvals(self, rows):
        (self.root / cr.APPROVALS_PATH).write_text(cr.render(rows), encoding="utf-8")

    def lines(self, text, prefix):
        return [l for l in text.splitlines() if l.startswith(prefix)]

    def test_plant_d4_a_made_up_reject_ruling_fails(self):
        # GR4 finding 1: one appended approvals row rejects CL-001, with no input, ledger row or change record.
        self.write_approvals(self.approvals() + [{"key": "W-901", "date": "2026-11-14", "order": 9001,
                                                   "verbatim": "no", "source": {"platform": "plant"},
                                                   "rules_on": {"id": "CL-001", "ruling": "reject"}}])
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 1, out + err)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        lines = self.lines(err, cr.UNRETIRED_PREFIX)
        self.assertTrue(any(l.startswith(f"{cr.UNRETIRED_PREFIX} CL-001") and "is rejected by W-901, which has no "
                            "licence" in l for l in lines), lines)
        self.assertEqual(run(self.root, "check", "--statements")[0], cr.EXIT_RULE)

    def test_a_licensed_reject_ruling_passes(self):
        # The honest rejection: a new approval of his, tied to its ledger row, citing a new change record naming CL-001.
        new_approval(self.root, "CL-001 is rejected.")
        rows = self.approvals()
        rows[-1]["rules_on"] = {"id": "CL-001", "ruling": "reject"}
        self.write_approvals(rows)
        git(self.root, "add", cr.APPROVALS_PATH)
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 0, out + err)
        self.assertEqual({r["id"]: r for r in cr.load_register(self.root)}["CL-001"]["status"], "rejected")
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)

    def test_plant_b5c_an_approval_row_at_the_base_is_never_edited(self):
        # GR4 finding 2: S40's verbatim (and, in turn, a scope, a rules_on and an input) edited in place; and a row
        # removed. Each fails check, build and --statements. A new row (a correction) is accepted.
        rows = self.approvals()
        index = {r["key"]: i for i, r in enumerate(rows)}
        edits = (("S40", "verbatim", "No. None of this is approved."), ("S40", "scope", "none"),
                 ("W-002", "rules_on", {"id": "CL-001", "ruling": "reject"}), ("W-105", "input", "typed, nowhere"))
        for key, name, value in edits:
            with self.subTest(key=key, field=name):
                edited = [dict(r) for r in rows]
                edited[index[key]][name] = value
                self.write_approvals(edited)
                for argv, expected in ((["check"], 1), (["build"], 1), (["check", "--statements"], cr.EXIT_RULE)):
                    code, out, err = run(self.root, *argv)
                    self.assertEqual(code, expected, (argv, out + err))
                    self.assertTrue(any(l.startswith(f"{cr.APPROVAL_CHANGED_PREFIX} {key}'s row") and name in l
                                        for l in (out + err).splitlines()), (argv, err))
        self.write_approvals([r for r in rows if r["key"] != "S40"])
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn(f"{cr.APPROVAL_CHANGED_PREFIX} S40's row in {cr.APPROVALS_PATH} at the base is gone", err)
        self.write_approvals(rows + [{"key": "S40-fix", "date": "2026-11-14", "order": 9002, "verbatim": None,
                                      "source": {"platform": "fixture"}, "corrects": "S40", "field": "topic"}])
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        self.assertIn("approvals rows at the base changed or gone: 0", out)

    def test_changed_approval_rows_ignores_order_and_spacing(self):
        base = '{"key": "A", "verbatim": "x", "order": 1}\n{"key": "B", "verbatim": "y", "order": 2}\n'
        self.assertEqual(cr.changed_approval_rows(base, '{"order": 2, "key": "B", "verbatim": "y"}\n'
                                                        '{"verbatim":"x","key":"A","order":1}\n{"key": "C"}\n'), [])
        self.assertEqual(len(cr.changed_approval_rows(base, '{"key": "A", "verbatim": "z", "order": 1}\n')), 2)

    def test_plant_e6_no_ref_named_main_never_falls_back_to_the_last_commit(self):
        # GR4 finding 3: with no local main, a remote's main is the base, and the output names it; with none, or with
        # remotes that disagree, every register check stops. There is no fallback to HEAD's first parent.
        head = git(self.root, "rev-parse", "main").strip()
        git(self.root, "update-ref", "refs/remotes/neworigin/main", head)
        git(self.root, "branch", "-D", "main")
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        self.assertIn("the merge-base of HEAD with neworigin/main", out)
        self.assertIn("main is neworigin/main (no local main)", out)
        git(self.root, "commit", "-q", "--allow-empty", "-m", "another")
        git(self.root, "update-ref", "refs/remotes/other/main", "HEAD")
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        self.assertIn("STOPPED: git cannot say what the base is (the remotes name different commits as main", err)
        git(self.root, "update-ref", "-d", "refs/remotes/other/main")
        git(self.root, "update-ref", "-d", "refs/remotes/neworigin/main")
        for argv, expected in ((["check"], 1), (["build"], 1), (["check", "--statements"], cr.EXIT_INCOMPLETE)):
            code, out, err = run(self.root, *argv)
            self.assertEqual(code, expected, (argv, out + err))
            self.assertIn("there is no local main and no remote's main: fetch main, or create a local main", err)
            self.assertNotIn("first parent", out + err)

    def test_plant_c1_a_statement_only_in_an_html_comment_licenses_nothing(self):
        # GR4 finding 6: the change record holds the new statement only inside <!-- -->; a reader never sees it.
        record = new_approval(self.root, "Nothing relevant here.")
        with record.open("a", encoding="utf-8") as handle:
            handle.write(f"\n<!-- {self.CL001_NEW} -->\n")
        git(self.root, "add", "-A")
        (self.root / CP).write_text((self.root / CP).read_text(encoding="utf-8").replace(
            self.CL001_OLD, f"The model may select the axiom. [{NEW_KEY}]"), encoding="utf-8")
        bindings = json.loads((self.root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))
        bindings["claim_successions"].append({"from": "CL-001", "to_carrier": CP, "to_text": self.FIRST,
                                              "approval": NEW_KEY, "reason": "A fixture succession."})
        (self.root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n",
                                                  encoding="utf-8")
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        self.assertTrue(any("(outside HTML comments)" in l for l in self.lines(err, cr.UNLICENSED_PREFIX)), err)
        with record.open("a", encoding="utf-8") as handle:  # the same words, visible
            handle.write(f"\n{self.CL001_NEW}\n")
        git(self.root, "add", "-A")
        self.assertEqual(run(self.root, "build")[0], 0)
        self.assertEqual(run(self.root, "check")[0], 0)

    def test_the_ledger_tie_takes_whole_sentences_or_lines_of_one_quote(self):
        # The head's decision on GR4 finding 5: the verbatim is one or more whole sentences or whole lines of one quote,
        # in order and contiguous, a leading list number or bullet dropped.
        def tie(verbatim, quote):
            return cr.ledger_problem({"input": "ledger dec-fixture", "verbatim": verbatim},
                                     {"dec-fixture": {"id": "dec-fixture", "quotes": [quote]}})
        message = "okay. so what is it? what is causing it? if you have a thing, hit me."
        self.assertIsNone(tie("sure", "sure"))                                # a whole short quote
        self.assertIsNone(tie("okay. so what is it? what is causing it?", message))  # whole sentences, in order
        self.assertIsNone(tie("so what is it?", message))                     # one whole sentence
        self.assertIsNone(tie("Adopt it as my ruling.", "Two additions:\n1. Adopt it as my ruling.\n2. Keep it."))
        self.assertIsNone(tie("Keep  it.", "- Keep it."))                     # a bullet dropped, spaces collapsed
        for fragment in ("e", "sure", "what is it?", "okay. so what", "is causing it? if you"):
            with self.subTest(fragment=fragment):
                problem = tie(fragment, message if fragment != "sure" else "sure if that will help you")
                self.assertIsNotNone(problem)
                self.assertIn("not as whole sentences or whole lines of it", problem)
        self.assertIsNotNone(tie("so what is it? if you have a thing, hit me.", message))  # not contiguous
        self.assertIn("does not occur", tie("nothing of the kind", message))
        self.assertEqual(cr.quote_units("a. b! c?d\n2) e"), ["a.", "b!", "c?d", "e"])

    def test_w103_w104_w105_meet_the_ledger_tie_as_they_stand(self):
        approvals = cr.Approvals.load(cr.OBELISK).rows
        ledger = cr.ledger_rows(lambda p: (cr.OBELISK / p).read_text(encoding="utf-8"))
        for key in ("W-103", "W-104", "W-105"):
            self.assertIsNone(cr.ledger_problem(approvals[key], ledger), key)

    def test_the_retirement_note_says_what_was_checked(self):
        # GR4 finding 4: the note names the declaration and the ruling it names; it does not say he ended the row.
        row = cr.retired_row({"id": "CL-001", "status": "approved", "statement": "One."},
                             {"id": "CL-001", "ruling": "W-091", "tc": "TC-901", "moved_to": "theory/history/x.md",
                              "reason": "A fixture."}, {"W-091": {"date": "2026-11-10"}})
        self.assertEqual(row["note"], "retired by declaration in TC-901, which names W-091 (Will, 2026-11-10) as the "
                                      "ruling that ended it; its words are kept in theory/history/x.md; the id stays "
                                      "reserved")
        self.assertNotIn("archived by", row["note"])


class OpenMergeTests(unittest.TestCase):
    """tracker #219, GR3 finding 4 (the head's point D): during an open merge of main into a branch cut before main's
    work, the base is the commit being merged, so main's own work is never judged as the branch's."""

    def test_main_merged_into_an_older_branch_is_not_judged_as_the_branch(self):
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            git(root, "checkout", "-q", "-b", "older", "main")
            (root / "notes-of-the-older-branch.txt").write_text("older branch work\n", encoding="utf-8")
            git(root, "add", "notes-of-the-older-branch.txt")
            git(root, "commit", "-qm", "older branch work")
            git(root, "checkout", "-q", "main")
            # On main: a licensed change, then its change record amended so that it no longer holds the words (as a
            # rule tightened after work landed would see TC-044). Judged from the older branch's base, it fails.
            statement = NewApprovedRowTests.CL001_NEW
            record = new_approval(root, statement)
            path = root / CP
            path.write_text(path.read_text(encoding="utf-8").replace(NewApprovedRowTests.CL001_OLD,
                                                                     f"The model may select the axiom. [{NEW_KEY}]"),
                            encoding="utf-8")
            bindings = json.loads((root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))
            bindings["claim_successions"].append({"from": "CL-001", "to_carrier": CP, "to_text": NewApprovedRowTests.FIRST,
                                                  "approval": NEW_KEY, "reason": "A fixture succession."})
            (root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n",
                                                 encoding="utf-8")
            self.assertEqual(run(root, "build")[0], 0)
            git(root, "add", "-A")
            git(root, "commit", "-qm", "main: a licensed change")
            record.write_text(record.read_text(encoding="utf-8").replace(statement, "(quoted elsewhere)"),
                              encoding="utf-8")
            git(root, "commit", "-qam", "main: its record amended")
            git(root, "checkout", "-q", "older")
            git(root, "merge", "-q", "--no-commit", "--no-ff", "main")
            code, out, err = run(root, "check")
            self.assertEqual(code, 0, out + err)
            self.assertIn("MERGE_HEAD", out)
            git(root, "merge", "--abort")
            # Once the merge is gone, the older branch is judged from its own base as before (here: nothing new).
            self.assertEqual(run(root, "check")[0], 0)


class FailClosedTests(unittest.TestCase):
    """tracker #219, GR3 finding 8 (the head's point F): where git cannot say what the base is, nothing passes."""

    def test_no_git_stops_check_build_and_statements(self):
        with tempfile.TemporaryDirectory() as directory:
            root = scratch_copy(directory)
            shutil.rmtree(root / ".git")
            for argv in (["check"], ["build"], ["check", "--statements"]):
                with self.subTest(argv=argv):
                    code, out, err = run(root, *argv)
                    self.assertNotEqual(code, 0, out + err)
                    self.assertIn("STOPPED: git cannot say what the base is", err)
                    self.assertNotIn("PASS", out)


class DeclaredRetirementTests(unittest.TestCase):
    """tracker #224 part A: a claim approved at the base that is no longer approved fails unless a declared retirement
    (retirements in theory/claims-bindings.json), a licensed succession, a licensed revision in place or a new reject
    ruling accounts for it. The plants P1 to P8 of the brief; each test works in a scratch git repository whose main
    branch is this tree. records/runs/20261113-stable-refs/plants_224.py runs the same plants and prints the exit codes."""

    IOTA = "- **Fixture: ι is never called compatibility.**"  # fixture_on_main, not the live RULES E4 line
    KEPT = "theory/history/RULES-retired-fixture.md"
    TC, RULING = "TC-901", "W-091"
    SECTION = ("## 4. Signed change and the product", "## 5. Work, energy, and residual")

    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = fixture_on_main(scratch_copy(self.directory.name),
                                    self.IOTA + " It can change the departure order across heights.")
        self.register = (self.root / cr.REGISTER_PATH).read_bytes()
        self.rid = self.row_id(self.IOTA[2:])

    def row_id(self, start):
        found = [r["id"] for r in cr.load_register(self.root) if r.get("status") == "approved"
                 and r.get("kind") == "carrier" and (r.get("statement") or "").startswith(start)]
        self.assertEqual(len(found), 1, start)
        return found[0]

    def cut(self, start=IOTA, path=RULES):
        file = self.root / path
        lines = file.read_text(encoding="utf-8").split("\n")
        found = [i for i, line in enumerate(lines) if line.startswith(start)]
        self.assertEqual(len(found), 1, start)
        removed = lines.pop(found[0])
        file.write_text("\n".join(lines), encoding="utf-8")
        return removed

    def keep(self, text, path=KEPT, stage=True):
        file = self.root / path
        file.parent.mkdir(parents=True, exist_ok=True)
        with file.open("a", encoding="utf-8") as handle:
            handle.write(text + "\n")
        if stage:
            git(self.root, "add", path)

    def bindings(self):
        return json.loads((self.root / cr.BINDINGS_PATH).read_text(encoding="utf-8"))

    def write_bindings(self, bindings):
        (self.root / cr.BINDINGS_PATH).write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n",
                                                  encoding="utf-8")

    def declare(self, *declarations):
        bindings = self.bindings()
        bindings.setdefault(cr.RETIREMENTS_KEY, []).extend(declarations)
        self.write_bindings(bindings)

    def decl(self, rid=None, **changes):
        return dict({"id": rid or self.rid, "ruling": self.RULING, "tc": self.TC, "moved_to": self.KEPT,
                     "reason": "A fixture retirement (tracker #224)."}, **changes)

    def retire_iota(self, **changes):
        """The legitimate case, P6: the paragraph moved verbatim to history, a new change record naming the row, a
        declaration under an existing ruling; ``changes`` alter the declaration."""
        self.keep(self.cut())
        change_record(self.root, self.TC, self.RULING, [self.rid])
        self.declare(self.decl(**changes))

    def assert_unretired(self, rid, *words):
        """build writes nothing and exits 1; plain `check` exits 1; `check --statements` fails; each names the row."""
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 1, out + err)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), self.register)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        lines = [l for l in err.splitlines() if l.startswith(cr.UNRETIRED_PREFIX)]
        self.assertTrue(any(l.startswith(f"{cr.UNRETIRED_PREFIX} {rid}") for l in lines), err)
        for line in lines:
            self.assertIn(cr.UNRETIRED_REMEDY, line)
        for w in words:
            self.assertTrue(any(w in l for l in lines), (w, lines))
        code, out, _ = run(self.root, "check", "--statements")
        self.assertIn(code, (cr.EXIT_RULE, cr.EXIT_INCOMPLETE), out)
        return lines

    def assert_declaration_refused(self, condition, *words):
        lines = self.assert_unretired(self.rid, "its declaration in retirements is refused")
        code, out, err = run(self.root, "check")
        refused = [l for l in err.splitlines() if l.startswith(cr.RETIREMENT_PREFIX)]
        self.assertTrue(any(f"fails condition ({condition})" in l for l in refused), (condition, refused))
        for w in words:
            self.assertTrue(any(w in l for l in refused), (w, refused))
        code, out, err = run(self.root, "build")
        self.assertIn(f"BUILD STOPPED: a declaration in {cr.RETIREMENTS_KEY}", err)
        return refused + lines

    def test_plant_p1_a_deleted_approved_rules_paragraph_fails(self):
        # Before tracker #224 this passed `build` and `check` (evidence/t224/plants-before-fix-5ad45be9.txt).
        self.cut()
        self.assert_unretired(self.rid, "is approved at the base under S52 and is retired")

    def test_plant_p2_a_change_record_already_at_the_base_fails(self):
        self.keep(self.cut())
        self.declare(self.decl(tc="TC-036"))
        self.assert_declaration_refused("d", "are added between the base and the tree")

    def test_plant_p3_the_kept_words_must_be_kept(self):
        line = self.cut()
        change_record(self.root, self.TC, self.RULING, [self.rid])
        with self.subTest("lacks the words"):
            self.keep("Other words entirely.")
            self.declare(self.decl())
            self.assert_declaration_refused("e", "does not contain")
        with self.subTest("not under history/"):
            self.keep(line, path="theory/RULES-retired-fixture.md")
            bindings = self.bindings()
            bindings[cr.RETIREMENTS_KEY] = [self.decl(moved_to="theory/RULES-retired-fixture.md")]
            self.write_bindings(bindings)
            self.assert_declaration_refused("e", "does not lie under a folder named 'history'")
        with self.subTest("untracked"):
            self.keep(line, path="theory/history/RULES-untracked-fixture.md", stage=False)
            bindings = self.bindings()
            bindings[cr.RETIREMENTS_KEY] = [self.decl(moved_to="theory/history/RULES-untracked-fixture.md")]
            self.write_bindings(bindings)
            self.assert_declaration_refused("e", "is not tracked or staged")

    def test_plant_p4_ruling_reason_and_duplicates(self):
        self.retire_iota(ruling="W-999")
        self.assert_declaration_refused("c", "ruling W-999 is not a key")
        for declarations, condition in (([self.decl(reason=" ")], "a"), ([self.decl(), self.decl(reason="Again.")], "f")):
            with self.subTest(condition=condition):
                bindings = self.bindings()
                bindings[cr.RETIREMENTS_KEY] = declarations
                self.write_bindings(bindings)
                self.assert_declaration_refused(condition)

    def test_plant_p5_an_approved_row_made_unapproved_by_the_bindings_fails(self):
        bindings = self.bindings()
        bindings["claim_map"]["model-nonvacuity"].update(status="unapproved", note="A fixture.")
        self.write_bindings(bindings)
        self.assert_unretired("model-nonvacuity", "is unapproved")
        self.declare(self.decl("model-nonvacuity"))  # a declaration never retires a row the bindings still give
        change_record(self.root, self.TC, self.RULING, ["model-nonvacuity"])
        lines = self.assert_unretired("model-nonvacuity")
        self.assertTrue(lines)
        refused = [l for l in run(self.root, "check")[2].splitlines() if l.startswith(cr.RETIREMENT_PREFIX)]
        self.assertTrue(any("fails condition (g)" in l for l in refused), refused)

    def test_plant_p5_a_section_approval_removed_fails(self):
        bindings = self.bindings()
        bindings["section_approvals"]["1. The reference that makes a mapping meaningful"] = None
        self.write_bindings(bindings)
        self.assert_unretired("CL-001", "is unapproved")

    def test_plant_p6_a_declared_retirement_passes_idempotently_and_is_spent_on_main(self):
        self.retire_iota()
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 0, out + err)
        self.assertIn("1 rows retired under a declaration", out)
        written = (self.root / cr.REGISTER_PATH).read_bytes()
        base = {r["id"]: r for r in cr.jsonl_at(self.root, "main", cr.REGISTER_PATH)}[self.rid]
        row = {r["id"]: r for r in cr.load_register(self.root)}[self.rid]
        self.assertEqual(row["status"], "retired")
        for name, value in base.items():  # every field the row had at the base, the note added
            if name not in ("status", "note"):
                self.assertEqual(row[name], value, name)
        self.assertEqual({name: row[column] for name, column in cr.RETIRED_BY},
                         {k: v for k, v in self.decl().items() if k != "id"})
        self.assertIn(f"retired by declaration in {self.TC}, which names {self.RULING}", row["note"])
        self.assertIn(self.KEPT, row["note"])
        self.assertEqual(run(self.root, "build")[0], 0)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), written, "a second make pins changes nothing")
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        self.assertIn("retirements declared since the base and accepted: 1", out)
        self.assertEqual(run(self.root, "check", "--citations")[0], 0)
        git(self.root, "add", "-A")
        git(self.root, "commit", "-qm", "retire")
        git(self.root, "branch", "-f", "main", "HEAD")
        git(self.root, "checkout", "-q", "-b", "later")
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        spent = len(cr.retirements_at(self.root, "main"))  # this one and any declared in the tree it was copied from
        self.assertIn(f"accepted: 0; spent (at the base): {spent}", out)
        self.assertEqual(run(self.root, "build")[0], 0)
        self.assertEqual((self.root / cr.REGISTER_PATH).read_bytes(), written)
        # A declaration at the base is never edited, only spent or removed.
        bindings = self.bindings()
        bindings[cr.RETIREMENTS_KEY][0]["reason"] = "Changed."
        self.write_bindings(bindings)
        code, _, err = run(self.root, "check")
        self.assertEqual(code, 1)
        self.assertIn("fails condition (h)", err)

    def test_plant_p7_a_legitimate_succession_still_passes(self):
        bindings = self.bindings()
        bindings["claim_successions"].append({"from": "CL-001", "to_carrier": CP, "to_text": NewApprovedRowTests.FIRST,
                                              "approval": NEW_KEY, "reason": "A fixture succession."})
        self.write_bindings(bindings)
        path = self.root / CP
        path.write_text(path.read_text(encoding="utf-8").replace(NewApprovedRowTests.CL001_OLD,
                                                                 f"The model may select the axiom. [{NEW_KEY}]"),
                        encoding="utf-8")
        new_approval(self.root, NewApprovedRowTests.CL001_NEW)
        self.assertEqual(run(self.root, "build")[0], 0)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 0, out + err)
        self.assertIn("approved claims left since the base without a declared retirement: 0", out)

    def test_plant_p8_a_whole_section_moved_with_one_declaration_each(self):
        file = self.root / CP
        lines = file.read_text(encoding="utf-8").split("\n")
        start, end = lines.index(self.SECTION[0]), lines.index(self.SECTION[1])
        ids = sorted({r["id"] for r in cr.load_register(self.root) if r.get("status") == "approved"
                      for c in r.get("carriers", []) if c.get("path") == CP and c.get("section") == self.SECTION[0][3:]})
        self.assertGreaterEqual(len(ids), 20)
        kept = "theory/history/CURRENT-POSITION-section-4-fixture.md"
        file.write_text("\n".join(lines[:start] + lines[end:]), encoding="utf-8")
        self.keep("\n".join(lines[start:end]), path=kept)
        change_record(self.root, self.TC, self.RULING, ids)
        self.declare(*[self.decl(rid, moved_to=kept) for rid in ids])
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 0, out + err)
        self.assertIn(f"{len(ids)} rows retired under a declaration", out)
        self.assertEqual(run(self.root, "check")[0], 0)
        # One mistake, in one declaration: the messages name that row only.
        git(self.root, "checkout", "-q", "--", cr.REGISTER_PATH, cr.REFUSED_PATH)
        bindings = self.bindings()
        wrong = bindings[cr.RETIREMENTS_KEY][7]
        wrong["moved_to"] = self.KEPT
        self.keep("Not the words.")
        self.write_bindings(bindings)
        code, out, err = run(self.root, "check")
        self.assertEqual(code, 1, out + err)
        named = [l for l in err.splitlines() if l.startswith((cr.RETIREMENT_PREFIX, cr.UNRETIRED_PREFIX))]
        self.assertTrue(named)
        for line in named:
            self.assertIn(wrong["id"], line)
            self.assertFalse([rid for rid in ids if rid != wrong["id"] and any(
                f"{a}{rid}{b}" in line for a in " (" for b in " ),:")], line)

    def test_a_claim_map_row_bound_to_a_retired_row(self):
        # What the builder does today when a bound carrier row's words leave: the claim-map binding no longer resolves
        # and the build stops with the binding named. Part B then rebinds the claim-map id or gives it a reason; given
        # a reason, the claim-map row is retired too and needs its own declaration.
        start = "| T14 |"
        rid = next(r["id"] for r in cr.load_register(self.root) if r.get("status") == "approved"
                   and any(c.get("section") == "RULES T14" for c in r.get("carriers", [])))
        line = self.cut(start)
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 1, out + err)
        self.assertIn("claim-map model-nonvacuity: bound carrier ref 'RULES T14' not found", err)
        self.keep(line)
        change_record(self.root, self.TC, self.RULING, [rid])
        self.declare(self.decl(rid))
        bindings = self.bindings()
        bindings["claim_map"]["model-nonvacuity"] = {"reason": "A fixture: its row's words moved to history."}
        self.write_bindings(bindings)
        self.assert_unretired("model-nonvacuity", "is retired")
        change_record(self.root, self.TC, self.RULING, [], "- model-nonvacuity")
        self.declare(self.decl("model-nonvacuity"))
        code, out, err = run(self.root, "build")
        self.assertEqual(code, 0, out + err)
        rows = {r["id"]: r for r in cr.load_register(self.root)}
        self.assertEqual((rows[rid]["status"], rows["model-nonvacuity"]["status"]), ("retired", "retired"))
        base = {r["id"]: r for r in cr.jsonl_at(self.root, "main", cr.REGISTER_PATH)}
        self.assertEqual(rows["model-nonvacuity"]["bound_rows"], base["model-nonvacuity"]["bound_rows"])
        self.assertEqual(run(self.root, "check")[0], 0)

    def test_a_new_reject_ruling_accounts_for_its_row(self):
        # The pure rule: a claim leaves when its row is rejected by a reject ruling new since the base that carries a
        # new claim's licence (GR4 finding 1): tied to the ledger, citing a change record added since the base that
        # names the row. Without the licence, or with the ruling at the base, it does not.
        base = [{"id": "CL-001", "kind": "carrier", "status": "approved", "statement": "One.",
                 "approval": {"key": "S41"}}]
        rejected = dict(base[0], status="rejected", ruling={"key": "W-901"})
        rejected.pop("approval")
        ruling = {"rules_on": {"id": "CL-001", "ruling": "reject"}, "verbatim": "Reject it.", "tc": "TC-901",
                  "input": "typed; ledger dec-fixture-w901"}
        ledger = {"dec-fixture-w901": {"id": "dec-fixture-w901", "quotes": ["Reject it."]}}
        records = {"TC-901": ("theory/changes/TC-901-x.md", "Rejects CL-001.")}
        cases = (({"S41"}, {"W-901": {"rules_on": ruling["rules_on"]}}, {}, {}, 1),  # made up (GR4 plant d4)
                 ({"S41"}, {"W-901": ruling}, ledger, records, 0),                  # licensed
                 ({"S41"}, {"W-901": ruling}, ledger, {"TC-901": ("p", "Rejects CL-002.")}, 1),  # record names another
                 ({"S41", "W-901"}, {"W-901": ruling}, ledger, records, 1))          # ruling already at the base
        for keys, rows, led, recs, expected in cases:
            licences = cr.Licences(base, keys, dict({"S41": {}}, **rows), recs, led, lambda tc: "missing")
            self.assertEqual(len(cr.unretired_rows([rejected], licences, cr.Retirements())), expected, (keys, rows))

    def test_a_retired_row_keeps_its_own_ruling_and_build_says_so(self):
        # Review of part B, note N3: a row approved or revised under a per-claim ruling of his keeps that ruling (its
        # approval: key, words, basis) beside the retirement's fields, and `build` prints one line for it.
        base = {"id": "CL-001", "kind": "carrier", "status": "approved", "statement": "One.", "revised_from": "Uno.",
                "approval": {"key": "W-901", "quote": "Revise it.", "quote_match": "session-ruling",
                             "basis": "session ruling: revise"}}
        approvals = {"W-901": {"rules_on": {"id": "CL-001", "ruling": "revise"}}, "W-091": {"date": "2026-11-10"}}
        declaration = {"id": "CL-001", "ruling": "W-091", "tc": "TC-901", "moved_to": "theory/history/x.md",
                       "reason": "A fixture."}
        row = cr.retired_row(base, declaration, approvals)
        self.assertEqual((row["status"], row["approval"], row["revised_from"]), ("retired", base["approval"], "Uno."))
        self.assertEqual((row["retirement_ruling"], row["retirement_tc"]), ("W-091", "TC-901"))
        lines = cr.ruled_retirement_lines(cr.Retirements(accepted={"CL-001": declaration}), [base], approvals)
        self.assertEqual(len(lines), 1)
        self.assertIn("CL-001 was ruled on by W-901 (revise)", lines[0])
        self.assertIn("retired under W-091 by TC-901", lines[0])

    def test_a_succession_to_a_row_already_at_the_base_fails(self):
        base = [{"id": "CL-001", "kind": "carrier", "status": "approved", "statement": "One.", "approval": {"key": "S41"}},
                {"id": "CL-002", "kind": "carrier", "status": "approved", "statement": "Two.", "approval": {"key": "S41"}}]
        now = [dict(base[0], status="retired", successor_id="CL-002"), base[1]]
        licences = cr.Licences(base, {"S41"}, {"S41": {}}, {}, {}, lambda tc: "missing")
        lines = cr.unretired_rows(now, licences, cr.Retirements())
        self.assertEqual(len(lines), 1)
        self.assertIn("a row already in the register at the base", lines[0])


if __name__ == "__main__":
    unittest.main()
