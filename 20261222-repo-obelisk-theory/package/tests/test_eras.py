# SPDX-License-Identifier: MIT
"""ERAS.json, the module labels and their quotations agree (tracker #231; agent-written 2026-11-14).

package/ERAS.json puts every module under package/src/obelisk, every world and the viewer in exactly one of three
groups (current, history, not-settled). This test fails when a module is missing or listed twice, a listed path does
not exist, a quotation is not found in the row of theory/APPROVALS.jsonl (or in theory/CURRENT-POSITION.md) that it is
given under, a module's docstring does not open with its label in full, a part's group is not stated in that label,
a public function or class of a module with parts is not accounted for, a README label differs from the one listed, or
a history entry names no ruling. It reads files; it imports nothing from the package.

What it cannot do: judge whether a ruling bears on a module. A real ruling, quoted correctly and cited coherently in
the entry, the label and the docstring, passes (see KnownLimit below). The classification is read by a person; a green
run is not proof of it.
"""
import ast
import copy
import json
import re
import unittest
from pathlib import Path

PACKAGE = Path(__file__).resolve().parents[1]
ROOT = PACKAGE.parent
SRC = PACKAGE / "src" / "obelisk"
GROUPS = ("current", "history", "not-settled")
CP = "theory/CURRENT-POSITION.md"
NEEDLES = ("Agent-written", "2026-11-14", CP, "package/ERAS.json", "adopts and retires nothing")
THEORY_SENTENCE = "Citations below to theory/THEORY.md are to it as it stood when the module was written"
MIN_SAYS, MIN_EVIDENCE, MIN_QUOTE = 30, 40, 15


def _norm(text: str) -> str:
    return " ".join(text.split())


def _strings(value):
    if isinstance(value, str):
        yield value
    elif isinstance(value, dict):
        for v in value.values():
            yield from _strings(v)
    elif isinstance(value, list):
        for v in value:
            yield from _strings(v)


class Context:
    """Everything the checks read; the plants replace pieces of it."""

    def __init__(self):
        self.approvals = {}
        for line in (ROOT / "theory" / "APPROVALS.jsonl").read_text(encoding="utf-8").splitlines():
            if line.strip():
                row = json.loads(line)
                self.approvals[row.get("key")] = _norm(" ".join(_strings(row)))
        self.cp = _norm((ROOT / CP).read_text(encoding="utf-8"))
        self.on_disk = sorted(
            p.relative_to(ROOT).as_posix()  # forward slashes on every platform (tracker #236: Windows gave backslashes)
            for p in list(SRC.rglob("*.py")) + list(SRC.rglob("*.json"))
            if "__pycache__" not in p.parts
        )
        self.exists = lambda rel: (ROOT / rel).exists()
        self.docstrings = {}
        self.publics = {}
        self.readmes = {}

    def docstring(self, rel):
        if rel not in self.docstrings:
            self.docstrings[rel] = ast.get_docstring(ast.parse((ROOT / rel).read_text(encoding="utf-8")), clean=False)
        return self.docstrings[rel]

    def public(self, rel):
        if rel not in self.publics:
            tree = ast.parse((ROOT / rel).read_text(encoding="utf-8"))
            self.publics[rel] = [n.name for n in tree.body
                                 if isinstance(n, (ast.FunctionDef, ast.ClassDef)) and not n.name.startswith("_")]
        return self.publics[rel]

    def readme(self, rel):
        if rel not in self.readmes:
            self.readmes[rel] = (ROOT / rel).read_text(encoding="utf-8")
        return self.readmes[rel]


def _entries(data):
    for group in GROUPS:
        for entry in data["groups"][group]:
            yield group, entry


def problems(data: dict, ctx: Context) -> list[str]:
    out: list[str] = []
    if set(data["groups"]) != set(GROUPS):
        return ["groups are not the three named"]
    listed = [e["path"] for _, e in _entries(data)]
    for p in sorted({p for p in listed if listed.count(p) > 1}):
        out.append(f"{p} is listed twice")
    for p in ctx.on_disk:
        if p not in listed:
            out.append(f"{p} is missing from package/ERAS.json")
    if "package/viewer" not in listed:
        out.append("the viewer is missing from package/ERAS.json")
    for group, e in _entries(data):
        where = f"{group}: {e['path']}"
        if not ctx.exists(e["path"]):
            out.append(f"{where} does not exist")
        for extra in e.get("files", []):
            if not ctx.exists(extra):
                out.append(f"{where} lists {extra}, which does not exist")
        out += _words(where, group, e, ctx)
        for part in e.get("parts", []):
            pwhere = f"{where} part {part.get('names')}"
            if part.get("group") not in GROUPS:
                out.append(f"{pwhere}: unknown group")
                continue
            out += _words(pwhere, part["group"], part, ctx)
            for name in part["names"]:
                if name.startswith("package/") and not ctx.exists(name):
                    out.append(f"{pwhere} lists {name}, which does not exist")
        if e["path"].endswith(".py") and ctx.exists(e["path"]):
            out += _label(where, group, e, ctx)
            if e.get("parts"):
                out += _public_names(where, e, ctx)
    out += _readmes(data, ctx)
    return out


def _words(where, group, e, ctx):
    out = []
    if len(e.get("says", "").strip()) < MIN_SAYS:
        out.append(f"{where}: `says` is missing or trivially short")
    if len(e.get("evidence", "").strip()) < MIN_EVIDENCE:
        out.append(f"{where}: `evidence` is missing or trivially short")
    if group == "current":
        if len(e.get("lines", "").strip()) < MIN_QUOTE:
            out.append(f"{where}: does not say which lines of the approved text")
        if not e.get("quotes"):
            out.append(f"{where}: a current entry quotes nothing from the approved text")
    if group == "not-settled" and len(e.get("unsettled", "").strip()) < MIN_EVIDENCE:
        out.append(f"{where}: does not say what is unsettled")
    if group == "history":
        rulings = e.get("rulings")
        if not rulings:
            out.append(f"{where}: is history and names no ruling")
        for key in rulings or []:
            if key not in ctx.approvals:
                out.append(f"{where}: names {key}, which is not a row of theory/APPROVALS.jsonl")
            if not any(q.get("source") == key for q in e.get("quotes", [])):
                out.append(f"{where}: names {key} but quotes nothing from its row")
    for q in e.get("quotes", []):
        text, source = q.get("text", ""), q.get("source", "")
        if len(text.strip()) < MIN_QUOTE:
            out.append(f"{where}: a quotation is trivially short: {text!r}")
        if source == CP:
            if _norm(text) not in ctx.cp:
                out.append(f"{where}: not found in {CP}: {text[:70]!r}")
        elif source in ctx.approvals:
            if _norm(text) not in ctx.approvals[source]:
                out.append(f"{where}: not found in the row {source} of theory/APPROVALS.jsonl: {text[:70]!r}")
        else:
            out.append(f"{where}: quotation under unknown source {source!r}")
        if text not in e.get("evidence", ""):
            out.append(f"{where}: a listed quotation is not in the evidence text: {text[:70]!r}")
    return out


def _label(where, group, e, ctx):
    out = []
    label = e.get("label", "")
    if not label.startswith(f"ERA: {group}."):
        out.append(f"{where}: the label in ERAS.json does not open with 'ERA: {group}.'")
    doc = ctx.docstring(e["path"])
    if doc is None:
        return out + [f"{where}: no module docstring"]
    if not _norm(doc).startswith(_norm(label)):
        out.append(f"{where}: the module docstring does not open with its label in full")
    block = _norm(doc.strip().split("\n\n", 1)[0])
    for needle in NEEDLES:
        if needle not in block:
            out.append(f"{where}: the label lacks {needle!r}")
    for key in e.get("rulings", []):
        if key not in block:
            out.append(f"{where}: the label of a history module must carry {key}")
    if group == "current" and THEORY_SENTENCE not in block:
        out.append(f"{where}: a current label must say its THEORY.md citations are as of when it was written")
    for part in e.get("parts", []):
        if part.get("group") in GROUPS and part["group"] != group and e.get("kind") != "viewer":
            stated = f"{', '.join(part['names'])} ({part['group']})"
            if stated not in block:
                out.append(f"{where}: the label does not state the part {stated}")
    return out


def _public_names(where, e, ctx):
    out = []
    named = [n for p in e["parts"] for n in p["names"]]
    other = e.get("other_names", [])
    public = ctx.public(e["path"])
    for n in public:
        if n not in named and n not in other:
            out.append(f"{where}: public name {n} is in no part and not in other_names")
    for n in named + other:
        if n not in public:
            out.append(f"{where}: {n} is listed but is not a public name of the module")
    for n in set(named) & set(other):
        out.append(f"{where}: {n} is listed in a part and in other_names")
    return out


def _readmes(data, ctx):
    out = []
    expected = {"package/src/README.md", "package/tests/README.md", "package/viewer/README.md"}
    if set(data.get("readmes", {})) != expected:
        out.append("ERAS.json `readmes` must list the three package READMEs")
    for rel, label in data.get("readmes", {}).items():
        text = ctx.readme(rel)
        if not label.startswith("> **ERA label"):
            out.append(f"{rel}: the listed label does not open with '> **ERA label'")
        if not _norm(text).startswith(_norm(label)):
            out.append(f"{rel} does not open with its label in full")
        for needle in ("agent-written", "2026-11-14", CP, "package/ERAS.json", "adopts and retires nothing"):
            if needle not in label:
                out.append(f"{rel}: the label lacks {needle!r}")
    return out


def _entry(data, name):
    for g, e in _entries(data):
        if e["path"].endswith(name):
            return g, e
    raise KeyError(name)


class ErasTests(unittest.TestCase):
    def setUp(self):
        self.data = json.loads((PACKAGE / "ERAS.json").read_text(encoding="utf-8"))
        self.ctx = Context()

    def test_the_whole_file_is_consistent(self):
        found = problems(self.data, self.ctx)
        self.assertEqual(found, [], "\n".join(found))


class PlantedFailures(unittest.TestCase):
    """Each plant must make `problems` report something. The first seven are starscream's plants that the first
    version of this test did not catch (review.md of this run folder, P2, P5, P6, P7, P8, P11, and the W-083 misquote)."""

    def setUp(self):
        self.data = json.loads((PACKAGE / "ERAS.json").read_text(encoding="utf-8"))
        self.ctx = Context()
        self.assertEqual(problems(self.data, self.ctx), [])

    def caught(self):
        self.assertTrue(problems(self.data, self.ctx))

    def test_p2_one_word_of_a_quotation_changed(self):
        _, e = _entry(self.data, "regions.py")
        for q in e["quotes"]:
            if q["source"] == "W-085":
                q["text"] = q["text"].replace("tent is dead", "tent is dread")
        self.caught()

    def test_p2b_one_word_changed_in_the_evidence_only(self):
        _, e = _entry(self.data, "regions.py")
        e["evidence"] = e["evidence"].replace("tent is dead", "tent is dread")
        self.caught()

    def test_p5_a_part_group_flipped_in_the_json_only(self):
        _, e = _entry(self.data, "geometry.py")
        e["parts"][0]["group"] = "current"
        self.caught()

    def test_p6_a_quotation_replaced_by_its_opposite(self):
        _, e = _entry(self.data, "cells.py")
        for q in e["quotes"]:
            if q["source"] == "W-091":
                q["text"] = "the angle test from A has a clear meaning. it belongs in the theory."
        self.caught()

    def test_p7_a_new_public_function_without_a_label(self):
        self.ctx.publics["package/src/obelisk/geometry.py"] = self.ctx.public("package/src/obelisk/geometry.py") + ["new_function"]
        self.caught()

    def test_p8_a_current_entry_emptied(self):
        _, e = _entry(self.data, "normalize.py")
        e["lines"], e["evidence"], e["quotes"] = "x", "x", []
        self.caught()

    def test_p11_a_readme_label_replaced_by_junk(self):
        rel = "package/src/README.md"
        self.ctx.readmes[rel] = "> **ERA label** junk that names theory/CURRENT-POSITION.md\n\n" + self.ctx.readme(rel).split("\n\n", 1)[1]
        self.caught()

    def test_w083_a_paraphrase_quoted_as_a_ruling(self):
        _, e = _entry(self.data, "meg.py")
        e["quotes"].append({"source": "W-083", "text": "Causal coupling, mentions, endorsement, compliance, effort or successful effects do not by themselves establish this activation."})
        self.caught()

    def test_p13_a_quotation_reattributed_to_another_key(self):
        _, e = _entry(self.data, "regions.py")
        for q in e["quotes"]:
            if q["source"] == "W-085":
                q["source"] = "W-092"
        self.caught()

    def test_p1_a_module_removed(self):
        g, e = _entry(self.data, "meg.py")
        self.data["groups"][g].remove(e)
        self.caught()

    def test_p9_a_docstring_label_flipped(self):
        rel = "package/src/obelisk/window.py"
        self.ctx.docstrings[rel] = self.ctx.docstring(rel).replace("ERA: current.", "ERA: history.", 1)
        self.caught()

    def test_p3_a_new_unlisted_module(self):
        self.ctx.on_disk.append("package/src/obelisk/zz_unlisted.py")
        self.caught()

    def test_p12_the_viewer_removed(self):
        g, e = _entry(self.data, "package/viewer")
        self.data["groups"][g].remove(e)
        self.caught()

    def test_a_history_entry_with_no_ruling(self):
        _, e = _entry(self.data, "flow.py")
        e["rulings"] = []
        self.caught()

    def test_a_listed_path_that_does_not_exist(self):
        _, e = _entry(self.data, "normalize.py")
        e["path"] = "package/src/obelisk/normalise.py"
        self.caught()


class KnownLimit(unittest.TestCase):
    """Documents what the test cannot see. P4 (starscream): normalize.py moved to history, citing W-092, a real
    ruling quoted correctly, with the JSON entry, its label and its docstring all changed together. Nothing here
    can tell that W-092 (no cylinder) does not bear on normalize.py. This test passes; that is the limit."""

    def test_a_coherent_misclassification_with_a_real_ruling_is_not_caught(self):
        data = json.loads((PACKAGE / "ERAS.json").read_text(encoding="utf-8"))
        ctx = Context()
        g, e = _entry(data, "normalize.py")
        data["groups"][g].remove(e)
        e = dict(e, rulings=["W-092"], quotes=[{"source": "W-092", "text": "No cylinder. No need for it"}])
        e["evidence"] = 'W-092 (2026-11-11): "No cylinder. No need for it"'
        e.pop("lines", None)
        label = ("ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling ended: "
                 "x. Rulings: W-092 (2026-11-11, \"No cylinder\"). Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. "
                 "The current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); "
                 "this module's group and evidence are in package/ERAS.json.")
        e["label"] = label
        data["groups"]["history"].append(e)
        ctx.docstrings[e["path"]] = label + "\n\nrest"
        self.assertEqual(problems(data, ctx), [])


if __name__ == "__main__":
    unittest.main()
