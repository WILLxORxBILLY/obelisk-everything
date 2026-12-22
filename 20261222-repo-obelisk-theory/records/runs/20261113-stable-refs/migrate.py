#!/usr/bin/env python3
"""tracker #214: one-time migration of the check data from line numbers and hand-kept pins to stable anchors.

Rewrites, in place, three data files the checks read; each change is idempotent (a second run changes nothing):

theory/claims-bindings.json
  - claim_map[*].bound_to: a ref that names a line ("CP L77", or a RULES label the builder numbers by line, such as
    "RULES E4 156") becomes an anchor {"path", "section" (CURRENT-POSITION only), "text"}: the first words of the
    bound block, as many as make them unique in that carrier. Stable labels ("RULES A1", "RULES C clause 1") stay.
  - claim_successions[*].to_line becomes to_text: the first words of the successor's text, found as the builder
    found it (the row at that line under the succession's approval, else the first refused segment at that line).
  - unapproved_editorial[*].lines becomes text: the exact THEORY.md text at those lines.
  - approval_text[*].locations [[a, b], ...] becomes [{"text": exact THEORY.md text at a..b}, ...].
.github/scripts/research_contract.current-edition.json
  - checkedDocuments (a count, sha256 and atCommit of a document set that grows) is removed.
  - currentEdition's referencesSha256, bibliographyCount, bibliographyUrlsSha256 and citedCount (re-pinned by hand
    whenever a source was added; the checker reads none of them since tracker #214) are removed; referencesPath and
    retrievalOnly stay. The frozen predecessor's count and hash stay: they pin a set that no longer grows.
  - requiredTheoryPhrases is added: the four THEORY.md sentences the research tests already required by name,
    each with the authority of the block that bound it (theoryClarification, proofStatusCorrection).
  - theoryEdits is added: a note that the refresh blocks are history and that no new one is needed.
.github/scripts/program_scope.json
  - linkBases[*].sha256 is removed, and the description's sentence about those pins is replaced.

Run it on a tree whose line refs are still correct for its own carriers (i.e. before any carrier edit that moved
them), from the repository root:  python3 records/runs/20261113-stable-refs/migrate.py
It prints what it changed and then checks that every new anchor resolves (exit 1 if one does not). It never
rebuilds the register; `make pins` does that afterwards. Standard library only.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / ".github/scripts"))
import claims_register as cr  # noqa: E402

BINDINGS = ROOT / cr.BINDINGS_PATH
CONTRACT = ROOT / ".github/scripts/research_contract.current-edition.json"
SCOPE = ROOT / ".github/scripts/program_scope.json"
MIN_WORDS = 8


def dump(path: Path, data) -> str:
    """The files' own layout: two-space indent, non-ASCII kept, one trailing newline."""
    return json.dumps(data, indent=2, ensure_ascii=False) + "\n"


def snippet(text: str, others: list[str]) -> str:
    """The shortest run of leading words (at least MIN_WORDS) of ``text`` found in no text of ``others``."""
    words = cr.collapse(text).split(" ")
    for count in range(min(MIN_WORDS, len(words)), len(words) + 1):
        lead = " ".join(words[:count])
        if not any(lead in cr.collapse(o) for o in others):
            return lead
    return " ".join(words)


def carrier_entries(root: Path):
    """(path, section, text, line, segment) for every CURRENT-POSITION piece and RULES claim, as the builder reads."""
    approvals = cr.Approvals.load(root)
    bindings = json.loads(cr.read(cr.BINDINGS_PATH, root))
    pieces, problems = cr.cp_bound_blocks(cr.read(cr.CP_PATH, root), bindings.get("cp_span_approvals", []), approvals)
    if problems:
        raise SystemExit("cp_span_approvals do not resolve: " + "; ".join(problems))
    out = [(cr.CP_PATH, b.section, b.text, b.start, b.segment) for b, _ in pieces]
    rules = cr.rules_claims(cr.read(cr.RULES_PATH, root))
    out += [(cr.RULES_PATH, c["ref"], c["statement"], c["line"], 1) for c in rules]
    return out, rules


def anchor_for(entry, entries) -> dict:
    path, section, text, _, _ = entry
    others = [t for p, s, t, _, _ in entries if p == path and t != text]
    anchor = {"path": path}
    if path == cr.CP_PATH:
        anchor["section"] = section
    anchor["text"] = snippet(text, others)
    return anchor


def migrate_bindings(changes: list[str]) -> None:
    data = json.loads(BINDINGS.read_text(encoding="utf-8"))
    entries, rules = carrier_entries(ROOT)
    by_ref = {c["ref"]: c for c in rules}

    # THEORY.md quotations first: the probe build below must not stumble on line-numbered editorial rows.
    theory = cr.read(cr.THEORY_PATH, ROOT)
    lines = theory.splitlines()

    def exact(a: int, b: int, label: str) -> str:
        text = "\n".join(lines[a - 1:b]).strip()
        span, problem = cr.theory_span(theory, text)
        if problem:
            raise SystemExit(f"{label}: THEORY.md lines {a}-{b} cannot be quoted uniquely: {problem}; fix by hand")
        return text

    for extra in data.get("unapproved_editorial", []):
        if "lines" in extra:
            a, b = extra["lines"]
            ordered = {}
            for key, value in extra.items():
                if key == "lines":
                    ordered["text"] = exact(a, b, f"unapproved_editorial {extra.get('ref')}")
                else:
                    ordered[key] = value
            extra.clear()
            extra.update(ordered)
            changes.append(f"unapproved_editorial {extra.get('ref')}: lines {a}-{b} -> text")
    for extra in data.get("approval_text", []):
        locations = extra.get("locations", [])
        if any(not isinstance(loc, dict) for loc in locations):
            extra["locations"] = [loc if isinstance(loc, dict) else {"text": exact(loc[0], loc[1], f"approval_text "
                                                                                      f"{extra.get('ref')}")}
                                  for loc in locations]
            changes.append(f"approval_text {extra.get('ref')}: locations -> text")


    for cid, binding in data.get("claim_map", {}).items():
        refs = binding.get("bound_to", [])
        for i, ref in enumerate(refs):
            if not isinstance(ref, str) or not cr.LINE_NUMBERED_REF.match(ref):
                continue
            if ref.startswith("CP L"):
                line = int(ref[4:])
                at = [e for e in entries if e[0] == cr.CP_PATH and e[3] == line]
                if len(at) != 1:
                    raise SystemExit(f"claim_map {cid}: {ref} starts {len(at)} CURRENT-POSITION blocks; fix by hand")
                entry = at[0]
            else:
                claim = by_ref.get(ref)
                if claim is None:
                    raise SystemExit(f"claim_map {cid}: {ref} names no RULES line the builder reads; fix by hand")
                entry = next(e for e in entries if e[0] == cr.RULES_PATH and e[1] == ref)
            refs[i] = anchor_for(entry, entries)
            changes.append(f"claim_map {cid}: {ref} -> {cr.anchor_label(refs[i])}")

    successions = data.get("claim_successions", [])
    pending = [s for s in successions if "to_line" in s]
    if pending:
        # Find each successor as the builder did: build with the successions set aside, then take the row at that
        # line under the succession's approval, else the first refused segment at that line.
        probe = dict(data, claim_successions=[s for s in successions if "to_line" not in s])
        rows, refused = build_with(probe)
        for s in pending:
            where = (s["to_carrier"], s["to_line"])
            target = [r for r in rows if r.get("status") != "retired" and where in cr.carrier_refs(r)
                      and (r.get("approval") or {}).get("key") == s["approval"]]
            if len(target) == 1:
                text = target[0]["statement"]
            else:
                held = [e for e in refused if e["kind"] == "carrier" and where in [tuple(x) for x in e["refs"]]]
                if not held:
                    raise SystemExit(f"claim succession {s['from']}: no row and no refused line at {where}; fix by hand")
                text = held[0]["row"]["statement"]
            others = [t for p, _, t, _, _ in entries if p == s["to_carrier"] and cr.collapse(text) not in cr.collapse(t)]
            others += [r.get("statement") or "" for r in rows if r.get("status") != "retired"
                       and any(c.get("path") == s["to_carrier"] for c in r.get("carriers", []))
                       and cr.collapse(r.get("statement") or "") != cr.collapse(text)]
            words = snippet(text, others)
            ordered = {}
            for key, value in s.items():
                if key == "to_line":
                    ordered["to_text"] = words
                else:
                    ordered[key] = value
            s.clear()
            s.update(ordered)
            changes.append(f"claim_successions {s['from']}: to_line {where[1]} -> to_text {words!r}")

    note = (" Since tracker #214 every binding quotes the words it binds (a claim-map anchor {path, section, text}, a "
            "succession's to_text, a THEORY.md text); none names a line number, so text added above a claim moves "
            "nothing here.")
    if note.strip() not in data.get("description", ""):
        data["description"] = data.get("description", "") + note
        changes.append("bindings description: anchor note added")

    text = dump(BINDINGS, data)
    if text != BINDINGS.read_text(encoding="utf-8"):
        BINDINGS.write_text(text, encoding="utf-8")


def build_with(bindings: dict):
    """A rebuild against ``bindings`` in a scratch copy of the builder's inputs; returns (rows, refused)."""
    import shutil
    import tempfile

    with tempfile.TemporaryDirectory(prefix="migrate-214-") as directory:
        scratch = Path(directory)
        for rel in (cr.CP_PATH, cr.RULES_PATH, cr.APPROVALS_PATH, cr.THEORY_PATH, cr.CLAIM_MAP_PATH,
                    cr.REGISTER_PATH, cr.COMPARISON_PATH, cr.SOURCE_MAP_PATH):
            (scratch / rel).parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / rel, scratch / rel)
        # Only the record files git tracks (staged included), as the checker reads them in the repository: outside a
        # repository it reads every file, and an untracked draft must not reach the probe build.
        tracked = cr.tracked_files(ROOT)
        for rel in ("theory/conjectures", "theory/changes"):
            if tracked is None:
                shutil.copytree(ROOT / rel, scratch / rel)
                continue
            (scratch / rel).mkdir(parents=True, exist_ok=True)
            for name in sorted(n for n in tracked if n.startswith(rel + "/") and (ROOT / n).is_file()):
                (scratch / name).parent.mkdir(parents=True, exist_ok=True)
                shutil.copyfile(ROOT / name, scratch / name)
        (scratch / cr.BINDINGS_PATH).write_text(json.dumps(bindings), encoding="utf-8")
        refused: list = []
        rows, _ = cr.build(scratch, cr.load_register(scratch), refused=refused)
        return rows, refused


# The THEORY.md sentences the research tests named (test_state_clarifications.mjs and
# test_proof_status_correction.mjs), with the block whose authority bound them.
REQUIRED_THEORY_PHRASES = [
    ("Sufficiency does not require minimality.", "theoryClarification"),
    ("History-dependent response does not itself establish target change.", "theoryClarification"),
    ("No trace-sensitive geometry is adopted.", "theoryClarification"),
    ("Adoption remains separate and unruled (W-015)", "proofStatusCorrection"),
]


# The note on requiredTheoryPhrases. The first wording (WIP commit 8e472d5e) placed the two tests in tests/; they are
# in .github/scripts/. A note still in the first wording is replaced; any other wording is left as found.
PHRASES_NOTE = ("Sentences of theory/THEORY.md that the research checker requires to be present, word for word. They "
                "are the sentences .github/scripts/test_state_clarifications.mjs and "
                ".github/scripts/test_proof_status_correction.mjs already required; each keeps the authority of the "
                "block that bound it. A sentence stays required wherever it moves in the file; removing or rewording "
                "one needs a change record and an edit of this list.")
OLD_PHRASES_NOTE = ("Sentences of theory/THEORY.md that the research checker requires to be present, word for word. "
                    "They are the sentences tests/test_state_clarifications.mjs and test_proof_status_correction.mjs "
                    "already required; each keeps the authority of the block that bound it. A sentence stays "
                    "required wherever it moves in the file; removing or rewording one needs a change record and an "
                    "edit of this list.")
OLD_EDITS_NOTE = ("Since tracker #214 the research checker no longer pins THEORY.md by section digest, whole-file "
                  "sha256 or a hash of its mathematics, and no longer pins the count or hash of the checked "
                  "document set. The refresh blocks above (bindsTheoryText) are kept as history and are not read "
                  "for digests; an approved edit of THEORY.md needs no new block. The checker still requires every "
                  "frozen section heading (renames through tc020CarrierRefresh.headings), the requiredTheoryPhrases, "
                  "mathematics that renders, the privacy markers' absence, the frozen checkpoint, the frozen "
                  "bibliography prefix and the citation controls.")
EDITS_NOTE = ("Since tracker #214 the research checker no longer pins THEORY.md by section digest, whole-file sha256 or "
              "a hash of its mathematics, no longer pins the count or hash of the checked document set, and no longer "
              "pins the current bibliography's count, URL hash, file hash or cited count (currentEdition keeps only "
              "referencesPath and retrievalOnly; the frozen predecessor's count and hash stay pinned). The refresh "
              "blocks above (bindsTheoryText) are kept as history and are not read for digests; an approved edit of "
              "THEORY.md or a new source in REFERENCES.md needs no new block. The checker still requires every frozen "
              "section heading (renames through tc020CarrierRefresh.headings), the requiredTheoryPhrases, mathematics "
              "that renders, the privacy markers' absence, the frozen checkpoint, the frozen bibliography prefix and "
              "the citation controls.")
# currentEdition fields the checker no longer reads (tracker #214): each was re-pinned by hand when a source was added.
CURRENT_EDITION_PINS = ("referencesSha256", "bibliographyCount", "bibliographyUrlsSha256", "citedCount")


def migrate_contract(changes: list[str]) -> None:
    data = json.loads(CONTRACT.read_text(encoding="utf-8"))
    if "checkedDocuments" in data:
        del data["checkedDocuments"]
        changes.append("research contract: checkedDocuments removed")
    current = data.get("currentEdition", {})
    dropped = [key for key in CURRENT_EDITION_PINS if key in current]
    for key in dropped:
        del current[key]
    if dropped:
        changes.append("research contract: currentEdition " + ", ".join(dropped) + " removed")
    phrases_block = data.get("requiredTheoryPhrases")
    if isinstance(phrases_block, dict) and phrases_block.get("note") == OLD_PHRASES_NOTE:
        phrases_block["note"] = PHRASES_NOTE
        changes.append("research contract: requiredTheoryPhrases note corrected (tests are in .github/scripts/)")
    if "requiredTheoryPhrases" not in data:
        theory = cr.read(cr.THEORY_PATH, ROOT)
        phrases = []
        for phrase, block in REQUIRED_THEORY_PHRASES:
            if phrase not in theory:
                raise SystemExit(f"THEORY.md no longer holds {phrase!r}; decide by hand whether it stays required")
            phrases.append({"text": phrase, "authority": data.get(block, {}).get("authority", ""), "from": block})
        data["requiredTheoryPhrases"] = {
            "authority": "tracker #214, 2026-11-13 (agent-written; ratchet for the head session b7231f99): check "
                         "configuration under W-066, on the head's hand-over of item 2 of Will's list.",
            "note": PHRASES_NOTE,
            "phrases": phrases,
        }
        changes.append("research contract: requiredTheoryPhrases added (4)")
    if "theoryEdits" not in data:
        data["theoryEdits"] = {
            "authority": "tracker #214, 2026-11-13 (agent-written; ratchet for the head session b7231f99).",
            "note": EDITS_NOTE,
        }
        changes.append("research contract: theoryEdits note added")
    elif data["theoryEdits"].get("note") == OLD_EDITS_NOTE:
        data["theoryEdits"]["note"] = EDITS_NOTE
        changes.append("research contract: theoryEdits note names the current bibliography's removed pins")
    text = dump(CONTRACT, data)
    if text != CONTRACT.read_text(encoding="utf-8"):
        CONTRACT.write_text(text, encoding="utf-8")


OLD_PIN_SENTENCE = ("Each entry pins the file's sha256: run records are immutable, so a listed file whose content no "
                    "longer matches its pin is an error in both checkers (a new link cannot be absorbed by the fallback "
                    "without notice).")
NEW_PIN_SENTENCE = ("Entries carry no sha256 (tracker #214): a listed file may change like any other, and every link in "
                    "it must still resolve, from its own folder or from the declared one.")


def migrate_scope(changes: list[str]) -> None:
    data = json.loads(SCOPE.read_text(encoding="utf-8"))
    removed = 0
    for entry in data.get("linkBases", []):
        if "sha256" in entry:
            del entry["sha256"]
            removed += 1
    if removed:
        changes.append(f"program_scope.json: sha256 removed from {removed} linkBases entries")
    if OLD_PIN_SENTENCE in data.get("description", ""):
        data["description"] = data["description"].replace(OLD_PIN_SENTENCE, NEW_PIN_SENTENCE)
        changes.append("program_scope.json: description's pin sentence replaced")
    text = dump(SCOPE, data)
    if text != SCOPE.read_text(encoding="utf-8"):
        SCOPE.write_text(text, encoding="utf-8")


def verify() -> list[str]:
    """Every anchor resolves: a rebuild of the migrated tree reports no binding error."""
    refused: list = []
    _, errors = cr.build(ROOT, cr.load_register(ROOT), refused=refused)
    return [e for e in errors if "bound" in e or "succession" in e or "approval_text" in e
            or "unapproved_editorial" in e]


def main() -> int:
    changes: list[str] = []
    migrate_bindings(changes)
    migrate_contract(changes)
    migrate_scope(changes)
    for line in changes:
        print("changed:", line)
    if not changes:
        print("nothing to change (already migrated)")
    problems = verify()
    for line in problems:
        print("UNRESOLVED:", line, file=sys.stderr)
    print("anchors resolve" if not problems else f"FAIL: {len(problems)} anchors do not resolve")
    return 1 if problems else 0


if __name__ == "__main__":
    raise SystemExit(main())
