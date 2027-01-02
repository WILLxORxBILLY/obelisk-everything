# SPDX-License-Identifier: MIT
"""Tests for the State Law formula check (tracker #220), not the Obelisk model.

The planted cases edit scratch copies of the real documents and compare with the unedited copy, so each one shows the
effect of its own edit; the synthetic cases use small documents written here. Agent-written by ratchet, 2026-11-14.
"""
import io
import shutil
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path

import check_state_law as law

FILES = (law.AUTHORITY, *law.CARRIERS)


class Scratch:
    """A scratch copy of the approved text and the carriers."""

    def __init__(self, test):
        temp = tempfile.TemporaryDirectory()
        test.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        for rel in FILES:
            (self.root / rel).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(law.ROOT / rel, self.root / rel)

    def text(self, rel):
        return (self.root / rel).read_text(encoding="utf-8")

    def write(self, rel, text):
        (self.root / rel).write_text(text, encoding="utf-8")

    def replace(self, rel, old, new):
        text = self.text(rel)
        assert old in text, (rel, old)
        self.write(rel, text.replace(old, new))

    def append(self, rel, line):
        self.write(rel, self.text(rel) + "\n" + line + "\n")

    def errors(self):
        return law.check(self.root)[0]


def new_errors(test, scratch, baseline):
    return [e for e in scratch.errors() if e not in baseline]


class RepositoryTests(unittest.TestCase):
    def test_current_tree_passes(self):
        errors, rows = law.check(law.ROOT)
        self.assertTrue(rows, "no formula found in any carrier")
        self.assertEqual(errors, [], "\n".join(errors))

    def test_approved_text_yields_every_formula(self):
        table, errors = law.approved(law.ROOT)
        self.assertEqual(errors, [])
        self.assertEqual(set(table), set(law.KEYS))
        self.assertEqual(set(table[("V", "=")]), {"L2L3"})
        self.assertEqual(set(table[("L3", "=")]), {"n(gapatt′-gapatt)"})
        self.assertEqual(set(table[("V", "∈")]), {"[-1,1]"})
        self.assertEqual(set(table[("L3", "∈")]), {"[-1,1]"})
        self.assertEqual(set(table[("L2", "∈")]), {"[0,1]", "(0,1]"})
        self.assertEqual(set(table[("V=0", "⇔")]), {"L3=0"})

    def test_theory_states_the_v_formula(self):
        found, _ = law.formulas("theory/THEORY.md", (law.ROOT / "theory/THEORY.md").read_text(encoding="utf-8"))
        self.assertIn(("V", "="), {f.key for f in found})


class PlantedTests(unittest.TestCase):
    def setUp(self):
        self.scratch = Scratch(self)
        self.baseline = self.scratch.errors()

    def planted(self):
        return new_errors(self, self.scratch, self.baseline)

    def test_planted_sum_in_theory_fails(self):
        # review note 7 of tracker #214: this edit passed every check
        self.scratch.replace("theory/THEORY.md", r"V(W)=L2(W)\,L3(W)", r"V(W)=L2(W)+L3(W)")
        errors = self.planted()
        self.assertEqual(len(errors), 1, errors)
        self.assertIn("theory/THEORY.md:", errors[0])
        self.assertIn("L2(W)+L3(W)", errors[0])          # the carrier's right-hand side
        self.assertIn("L2 · L3", errors[0])            # the approved one
        self.assertIn(law.REMEDY, errors[0])

    def test_planted_sum_in_theory_fails_in_plain_text_too(self):
        self.scratch.replace("theory/THEORY.md", "The product $V=L2\\times L3$", "The product $V=L2 + L3$")
        self.assertEqual(len(self.planted()), 1)

    def test_planted_change_of_the_l3_formula_in_rules_fails(self):
        self.scratch.append("theory/formalization/RULES.md",
                            "| D7b | `L3(W) = n(gap at t − gap at t′)` | planted: start and end swapped | S45 |")
        errors = self.planted()
        self.assertEqual(len(errors), 1, errors)
        self.assertIn("theory/formalization/RULES.md:", errors[0])
        self.assertIn("n(gap at t - gap at t′)", errors[0])
        self.assertIn("n(gap at t′ - gap at t)", errors[0])

    def test_planted_change_of_the_v_bound_in_rules_fails(self):
        self.scratch.replace("theory/formalization/RULES.md", "`ReadingDefined → −1 ≤ V ≤ 1`",
                             "`ReadingDefined → 0 ≤ V ≤ 1`")
        errors = self.planted()
        self.assertEqual(len(errors), 1, errors)
        self.assertIn("[0,1]", errors[0])

    def test_planted_change_of_the_zero_clause_fails(self):
        self.scratch.replace("theory/formalization/RULES.md", "(V = 0 ↔ L3 = 0)", "(V = 0 ↔ L2 = 0)")
        errors = self.planted()
        self.assertEqual(len(errors), 1, errors)
        self.assertIn("V=0 ⇔", errors[0])

    def test_planted_formula_in_a_quotation_or_archived_passage_still_fails(self):
        self.scratch.append("theory/formalization/GAPS.md",
                            "> *Archived 2026-11-10 (history):* V(W) = L2(W) + L3(W) was the earlier reading.")
        self.assertEqual(len(self.planted()), 1)

    def test_latex_respelling_of_the_same_formula_passes(self):
        self.scratch.replace("theory/THEORY.md", r"V(W)=L2(W)\,L3(W),\qquad -1\leq V(W)\leq1.",
                             r"\mathrm{V}(W) = \mathrm{L2}(W) \cdot \mathrm{L3}(W), \quad -1 \le V(W) \le 1.")
        self.scratch.replace("theory/THEORY.md", r"V(W)=0\quad\Longleftrightarrow\quad L3(W)=0.",
                             r"V(W) = 0 \iff L3(W) = 0.")
        self.scratch.append("theory/THEORY.md",
                            r"$L3(W) = n\left(\text{gap at } t^{\prime} - \text{gap at } t\right)$ and "
                            r"$L3(W) \in [-1, 1]$ and $0 < L2(W) \leq 1$.")
        self.scratch.append("theory/formalization/RULES.md",
                            "Plain: L3(W) = n(gap at t' − gap at t); V(W) = L2(W) * L3(W) ∈ [−1, 1].")
        self.assertEqual(self.planted(), [])
        # and the respelled lines were read, not missed
        found, _ = law.formulas("theory/THEORY.md", self.scratch.text("theory/THEORY.md"))
        keys = [f.key for f in found]
        self.assertIn(("L3", "="), keys)
        self.assertGreaterEqual(keys.count(("V", "=")), 2)

    def test_carrier_with_no_formula_passes(self):
        for rel in ("theory/formalization/SYNTAX.md", "theory/formalization/ONTOLOGY.md", "theory/current.md"):
            self.scratch.write(rel, "# A carrier\n\nProse about the State Law, with no formula in it.\n")
        errors = self.scratch.errors()
        self.assertEqual([e for e in errors if "SYNTAX.md" in e or "ONTOLOGY.md" in e or "current.md" in e], [])
        self.assertEqual(self.planted(), [])

    def test_theory_must_state_the_v_formula(self):
        self.scratch.write("theory/THEORY.md", "# Theory\n\nThe product is described in words only.\n")
        errors = self.planted()
        self.assertEqual(len(errors), 1, errors)
        self.assertIn("theory/THEORY.md: states no formula for V = ...", errors[0])

    def test_approved_text_without_a_formula_fails(self):
        cp = self.scratch.text(law.AUTHORITY)
        self.scratch.write(law.AUTHORITY, cp.replace("L3(W) = n(gap at t′ − gap at t).", "L3 is the change."))
        self.assertTrue(any("the approved text states no formula for L3 = ..." in e for e in self.scratch.errors()))

    def test_missing_carrier_fails(self):
        (self.scratch.root / "theory/formalization/LEAN.md").unlink()
        self.assertTrue(any(e.startswith("theory/formalization/LEAN.md: missing") for e in self.scratch.errors()))


T = "theory/THEORY.md"
RU = "theory/formalization/RULES.md"
SG = "theory/formalization/SIGNATURE.md"
OJ = "theory/formalization/ONTOLOGY.json"

# (id, hole, file, edit, what). edit is ("replace", old, new) or ("append", line). Each BAD plant is a wrong formula
# in the form of its hole; each GOOD one says the approved thing in that same form. records/runs/20261114-state-law-
# guard-holes/before_after.py runs both against the guard on main and against this one.
BAD = [
    # a. Lean definitions (juxtaposed arguments, type annotations)
    ("a1-rules-d8-sum", "a", RU, ("replace", "`V x y := x * y`", "`V x y := x + y`"), "RULES D8 V as a sum"),
    ("a2-rules-d7-negated-l3", "a", RU, ("replace", "`L3 n W := n <$> rawChange W`", "`L3 n W := n <$> (- rawChange W)`"),
     "RULES D7 L3 of the negated change"),
    ("a3-sig-f21-sum", "a", SG, ("replace", "`V : ℝ → ℝ → ℝ := (·×·)`", "`V : ℝ → ℝ → ℝ := (·+·)`"),
     "SIGNATURE F21 V as a sum"),
    ("a4-sig-f20-negated", "a", SG, ("replace", ":= n ∘ rawChange`", ":= n ∘ (fun W => - rawChange W)`"),
     "SIGNATURE F20 L3 of the negated change"),
    ("a5-sig-f20-range", "a", SG, ("replace", "Option [−1,1] :=", "Option [0,1] :="), "SIGNATURE F20 L3's range"),
    ("a6-sig-f18-range", "a", SG, ("replace", "Option (Set.Icc 0 1)", "Option (Set.Icc 0 2)"), "SIGNATURE F18 L2's range"),
    ("a7-rules-d7-swapped-terms", "a", RU,
     ("replace", "gap in the record at t′ − gap in the record at t`", "gap in the record at t − gap in the record at t′`"),
     "RULES D7 rawChange with its terms swapped"),
    ("a8-lean-binder-order", "a", RU, ("replace", "`V x y := x * y`", "`V x y := y * x`"), "RULES D8 V with its factors swapped"),
    ("a9-lean-range-bound", "a", RU, ("append", "`∀ W x, L3 W = some x → 0 ≤ x ≤ 1`"), "a Lean bound on L3"),
    # b. ONTOLOGY.json
    ("b1-json-v-node", "b", OJ, ("replace", '"plain": "L2 × L3."', '"plain": "L2 + L3."'), "the V node's plain text"),
    ("b2-json-l3-range", "b", OJ, ("replace", "residual volume, in [−1, 1].", "residual volume, in [0, 1]."),
     "the L3 node's range"),
    ("b3-json-v-bound", "b", OJ, ("replace", "−1 ≤ V ≤ 1 ∧", "0 ≤ V ≤ 1 ∧"), "an invariant's bound on V"),
    ("b4-json-zero-clause", "b", OJ, ("replace", "(V = 0 ↔ L3 = 0)", "(V = 0 ↔ L2 = 0)"), "an invariant's zero clause"),
    ("b5-json-prose-field", "b", OJ,
     ("replace", "If the gap has shrunk, L3 is positive; if it has grown, negative.", "V = L2 + L3, in a plain field."),
     "a formula in any string of the file"),
    # c. reversed equations
    ("c1-reversed-sum", "c", T, ("append", "L2(W) + L3(W) = V(W)"), "V on the right, a sum on the left"),
    ("c2-reversed-l3", "c", T, ("append", "n(gap at t − gap at t′) = L3(W)"), "L3 on the right, swapped terms"),
    ("c3-reversed-zero-clause", "c", T, ("append", "L2(W) = 0 ⇔ V(W) = 0"), "the zero clause read from the right"),
    ("c4-reversed-long", "c", T, ("append", "The product is L2(W) + L3(W) = V(W) here."), "a reversed equation in prose"),
    # d. other spellings
    ("d1-aligned", "d", T, ("append", r"$$\begin{aligned} V(W) &= L2(W)+L3(W)\end{aligned}$$"), "an aligned block"),
    ("d2-emphasis", "d", T, ("append", "*V* = L2 + L3"), "Markdown emphasis on V"),
    ("d3-coloneqq", "d", T, ("append", "V ≔ L2 + L3"), "the ≔ sign"),
    ("d4-other-argument", "d", T, ("append", "V(W′) = L2(W′) + L3(W′)"), "another window name"),
    ("d5-subscript-argument", "d", T, ("append", "V_W = L2_W + L3_W"), "V_W"),
    ("d6-l-underscore-3", "d", T, ("append", r"$L_3(W) = n(\text{gap at } t - \text{gap at } t^\prime)$"), "L_3 in LaTeX"),
    ("d7-unicode-subscript", "d", T, ("append", "L₃ := n(gap at t − gap at t′)"), "L₃ and :="),
    ("d8-equals-word", "d", T, ("append", "V equals L2 + L3"), "the word equals"),
    ("d9-sum-of", "d", T, ("append", "V is the sum of L2 and L3"), "V is the sum of L2 and L3"),
    ("d10-plus-word", "d", T, ("append", "V equals L2 plus L3"), "the word plus"),
    ("d11-table-cells", "d", T, ("append", "| V | L2 + L3 |"), "a table row, quantity then expression"),
    ("d12-table-relation-cell", "d", T, ("append", "| V(W) | = | L2(W) + L3(W) |"), "a table with the relation in a cell"),
    ("d13-code-span-tail", "d", T, ("append", "`V = L2 + L3` (see §4)"), "a code span with a tail"),
    ("d14-math-span-tail", "d", T, ("append", "$V = L2 + L3$ (see §4)"), "a LaTeX span with a tail"),
    ("d15-diagram-label", "d", T, ("append", 'A["V = L2 + L3"] --> B'), "a diagram node label"),
    ("d16-diagram-edge", "d", T, ("append", "A -->|V = L2 + L3| B"), "a diagram edge label"),
    ("d17-abs-bound", "d", T, ("append", "|V| ≤ 2"), "the absolute value of V"),
    ("d18-reversed-bound", "d", T, ("append", "1 ≥ V ≥ 0"), "a bound written downwards"),
    ("d19-iff-word", "d", T, ("append", "V = 0 iff L2 = 0"), "the word iff"),
    ("d20-wrapped", "d", T, ("append", "V(W) =\n  L2(W) + L3(W)"), "a formula wrapped over two lines"),
    ("d21-wrapped-operator", "d", T, ("append", "V(W) = L2(W) +\n  L3(W)"), "a wrapped sum"),
    ("d22-in-interval", "d", T, ("append", "L3 in [0, 1]"), "the word in before an interval"),
    ("d23-ranges-over", "d", T, ("append", "V ranges over [0, 1]"), "ranges over"),
    ("d24-mathit", "d", T, ("append", r"$\mathit{V} = \mathit{L2} + \mathit{L3}$"), "\\mathit"),
    ("d25-ascii-minus", "d", T, ("append", "L3(W) = n(gap at t - gap at t')"), "ASCII minus and apostrophe"),
    ("d26-dash-variant", "d", T, ("append", "L3 = n(gap at t‑gap at t)"), "a non-breaking hyphen"),
]
GOOD = [
    ("a1-lean-binder", RU, ("replace", "`V x y := x * y`", "`V x y := x × y`")),
    ("a2-lean-typed", SG, ("replace", "`V : ℝ → ℝ → ℝ := (·×·)`", "`V : ℝ → ℝ → ℝ := (· * ·)`")),
    ("a3-lean-compose", SG, ("replace", ":= n ∘ rawChange`", ":= n <$> rawChange`")),
    ("a4-lean-bound", RU, ("append", "`∀ W x, L3 W = some x → −1 ≤ x ≤ 1`")),
    ("b1-json-v-node", OJ, ("replace", '"plain": "L2 × L3."', '"plain": "L2 · L3."')),
    ("c1-reversed", T, ("append", "L2(W) · L3(W) = V(W)")),
    ("c2-reversed-l3", T, ("append", "n(gap at t′ − gap at t) = L3(W)")),
    ("c3-reversed-zero-clause", T, ("append", "L3(W) = 0 ⇔ V(W) = 0")),
    ("d1-aligned", T, ("append", r"$$\begin{aligned} V(W) &= L2(W)\cdot L3(W)\end{aligned}$$")),
    ("d2-emphasis", T, ("append", "*V* = L2 · L3")),
    ("d3-coloneqq", T, ("append", "V ≔ L2 · L3")),
    ("d4-other-argument", T, ("append", "V(W′) = L2(W′) · L3(W′)")),
    ("d5-subscript-argument", T, ("append", "V_W = L2_W · L3_W")),
    ("d6-l-underscore-3", T, ("append", r"$L_3(W) = n(\text{gap at } t^\prime - \text{gap at } t)$")),
    ("d7-unicode-subscript", T, ("append", "L₃ := n(gap at t′ − gap at t)")),
    ("d8-equals-word", T, ("append", "V equals L2 × L3")),
    ("d9-product-of", T, ("append", "V is the product of L2 and L3")),
    ("d10-times-word", T, ("append", "V equals L2 times L3")),
    ("d11-table-cells", T, ("append", "| V | L2 × L3 |")),
    ("d12-table-relation-cell", T, ("append", "| V(W) | = | L2(W) · L3(W) |")),
    ("d13-code-span-tail", T, ("append", "`V = L2 · L3` (see §4)")),
    ("d14-math-span-tail", T, ("append", "$V = L2 \\cdot L3$ (see §4)")),
    ("d15-diagram-label", T, ("append", 'A["V = L2 · L3"] --> B')),
    ("d16-diagram-edge", T, ("append", "A -->|V = L2 · L3| B")),
    ("d17-abs-bound", T, ("append", "|V| ≤ 1")),
    ("d18-reversed-bound", T, ("append", "1 ≥ V ≥ -1")),
    ("d19-iff-word", T, ("append", "V = 0 iff L3 = 0")),
    ("d20-wrapped", T, ("append", "V(W) =\n  L2(W) · L3(W)")),
    ("d21-wrapped-operator", T, ("append", "V(W) = L2(W) ·\n  L3(W)")),
    ("d22-in-interval", T, ("append", "L3 in [-1, 1]")),
    ("d23-ranges-over", T, ("append", "V ranges over [-1, 1]")),
    ("d24-mathit", T, ("append", r"$\mathit{V} = \mathit{L2} \cdot \mathit{L3}$")),
    ("d25-ascii-minus", T, ("append", "L3(W) = n(gap at t' - gap at t)")),
    ("d26-not-a-formula", T, ("append", "Here V is the sum of the votes, and x = V is a name.")),
]


def _apply(scratch, file, edit):
    if edit[0] == "replace":
        scratch.replace(file, edit[1], edit[2])
    else:
        scratch.append(file, edit[1])


class HoleTests(unittest.TestCase):
    """tracker #220: each hole the review of the reconciliation found, and each one found by trying (finding 5)."""

    def setUp(self):
        self.scratch = Scratch(self)
        self.baseline = self.scratch.errors()

    def test_every_planted_wrong_formula_fails(self):
        for name, hole, file, edit, what in BAD:
            with self.subTest(name):
                fresh = Scratch(self)
                _apply(fresh, file, edit)
                errors = [e for e in fresh.errors() if e not in self.baseline]
                self.assertTrue(errors, f"{name} ({what}) passed the guard")
                self.assertIn(file.rsplit("/", 1)[-1], errors[0])
                self.assertIn(law.REMEDY, errors[0])

    def test_every_good_spelling_passes(self):
        for name, file, edit in GOOD:
            with self.subTest(name):
                fresh = Scratch(self)
                _apply(fresh, file, edit)
                errors = [e for e in fresh.errors() if e not in self.baseline]
                self.assertEqual(errors, [], f"{name} raised a false alarm")

    def test_good_spellings_are_read_not_missed(self):
        # a passing case must have been compared, not skipped
        for name, file, edit in GOOD:
            if name.startswith("d26") or edit[0] != "append":
                continue
            with self.subTest(name):
                fresh = Scratch(self)
                before = len(law.check(fresh.root)[1])
                _apply(fresh, file, edit)
                self.assertGreater(len(law.check(fresh.root)[1]), before, f"{name} was not read at all")

    def test_json_carrier_is_read_with_its_line(self):
        found, _ = law.formulas(OJ, (law.ROOT / OJ).read_text(encoding="utf-8"))
        keys = {f.key for f in found}
        self.assertIn(("V", "="), keys)
        self.assertIn(("L3", "∈"), keys)
        self.assertTrue(all(f.line > 1 for f in found))

    def test_invalid_json_carrier_fails_plainly(self):
        self.scratch.write(OJ, "not json")
        self.assertTrue(any("ONTOLOGY.json: not valid JSON" in e for e in self.scratch.errors()))

    def test_message_names_file_line_both_formulas_and_remedy(self):
        self.scratch.replace(RU, "`V x y := x * y`", "`V x y := x + y`")
        errors = [e for e in self.scratch.errors() if e not in self.baseline]
        self.assertEqual(len(errors), 1, errors)
        self.assertRegex(errors[0], r"RULES\.md:\d+: V = \.\.\.: the carrier says V = x \+ y")
        self.assertIn("L2 · L3", errors[0])
        self.assertIn(law.REMEDY, errors[0])


AGREEING = {
    law.AUTHORITY: (
        "- known L2 lies in [0, 1]; while A is operative, 0 < L2 ≤ 1.\n"
        "Formal L3 is bounded to `[-1,1]`.\n"
        "- if the gap has shrunk, L3 is positive. L3(W) = n(gap at t′ − gap at t).\n"
        "If defined: V(W) = L2(W) · L3(W) ∈ [−1, 1], and V(W) = 0 ⇔ L3(W) = 0.\n"),
    "theory/THEORY.md": (
        "$$\nV(W)=L2(W)\\,L3(W),\\qquad -1\\leq V(W)\\leq1.\n$$\n"
        "$$\n\\Delta g(W)=\\text{gap at }t'-\\text{gap at }t.\n$$\n"
        "$$\nL3(W)=n(\\Delta g(W)).\n$$\n"),
}


class SyntheticTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        for rel in FILES:
            (self.root / rel).parent.mkdir(parents=True, exist_ok=True)
            (self.root / rel).write_text(AGREEING.get(rel, "{}\n" if rel.endswith(".json") else "No formula here.\n"),
                                         encoding="utf-8")

    def run_main(self):
        out = io.StringIO()
        with redirect_stdout(out):
            code = law.main(["--root", str(self.root), "--report"])
        return code, out.getvalue()

    def test_agreeing_documents_pass(self):
        code, out = self.run_main()
        self.assertEqual(code, 0, out)
        self.assertIn("OK:", out)

    def test_a_definition_in_the_same_document_is_substituted(self):
        # THEORY.md above writes L3 through Δg and defines Δg in the approved words
        errors, rows = law.check(self.root)
        self.assertEqual(errors, [])
        self.assertTrue(any(f.key == ("L3", "=") and ok for _, f, ok in rows))

    def test_a_definition_in_other_words_is_not_identified(self):
        theory = self.root / "theory/THEORY.md"
        theory.write_text(theory.read_text(encoding="utf-8").replace(
            "\\text{gap at }t'-\\text{gap at }t", "g_{\\mathrm{start}}-g_{\\mathrm{end}}"), encoding="utf-8")
        code, out = self.run_main()
        self.assertEqual(code, 1)
        self.assertIn("n(g_start-g_end)", out)

    def test_failure_names_file_formula_both_sides_and_remedy(self):
        rules = self.root / "theory/formalization/RULES.md"
        rules.write_text("| T3 | `ReadingDefined → V = L2 + L3` |\n", encoding="utf-8")
        code, out = self.run_main()
        self.assertEqual(code, 1)
        line = next(l for l in out.splitlines() if l.startswith("STATE LAW FORMULA: theory/formalization/RULES.md"))
        self.assertIn("V = ...", line)
        self.assertIn("V = L2 + L3", line)
        self.assertIn("V = L2(W) · L3(W)", line)
        self.assertIn(law.REMEDY, line)

    def test_commuted_product_is_not_identified(self):
        rules = self.root / "theory/formalization/RULES.md"
        rules.write_text("V = L3 × L2\n", encoding="utf-8")
        self.assertEqual(len(law.check(self.root)[0]), 1)

    def test_open_and_closed_intervals_differ(self):
        rules = self.root / "theory/formalization/RULES.md"
        rules.write_text("L3 ∈ (−1, 1]\n", encoding="utf-8")
        self.assertEqual(len(law.check(self.root)[0]), 1)

    def test_a_trailing_operator_before_prose_is_kept(self):
        rules = self.root / "theory/formalization/RULES.md"
        rules.write_text("V(W) = L2(W) · L3(W) + an extra term\n", encoding="utf-8")
        self.assertEqual(len(law.check(self.root)[0]), 1)

    def test_a_value_is_not_a_formula(self):
        rules = self.root / "theory/formalization/RULES.md"
        rules.write_text("Zero net change gives L3 = 0, and then V = 0.\n", encoding="utf-8")
        self.assertEqual(law.check(self.root)[0], [])


if __name__ == "__main__":
    unittest.main()
