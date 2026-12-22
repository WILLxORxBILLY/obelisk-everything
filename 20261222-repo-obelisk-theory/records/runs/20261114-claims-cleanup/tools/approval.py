"""tracker #224 part B (TC-046): append W-106 to theory/APPROVALS.jsonl, copying his typed words from the ledger by
script and checking them against the ledger row. Agent-written by an alpha-trion subagent of the head session b7231f99,
2026-11-14. Idempotent: refuses to add W-106 twice. Run from the repository root."""
raise SystemExit("Withdrawn after review (records/runs/20261114-claims-cleanup/review.md, finding M2; head's decision of "
                 "2026-11-14): W-106 is not filed. Nothing in TC-046 is newly approved, and a general direction is not "
                 "an approval. Kept as the record of what was done at 81d6ddc1 and undone.")
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
LEDGER_ID = "dec-20261114-b7231f99-msg-9637"
ledger = next(r for r in map(json.loads, (ROOT / "research/history/decisions.jsonl").read_text().splitlines())
              if r.get("id") == LEDGER_ID)
row_number = next(n for n, l in enumerate((ROOT / "research/history/decisions.jsonl").read_text().splitlines(), 1)
                  if json.loads(l).get("id") == LEDGER_ID)
typed_before, paste, typed_after = ledger["quotes"]
assert paste.startswith("<pasted_content") and typed_after.startswith("---")
ev = ledger["evidence"][0]
verbatim = typed_before
collapse = lambda s: re.sub(r"\s+", " ", s).strip()
assert collapse(verbatim) in collapse(" ".join(ledger["quotes"])) and collapse(verbatim) == collapse(ev["quote"])

path = ROOT / "theory/APPROVALS.jsonl"
rows = [json.loads(l) for l in path.read_text().splitlines()]
assert not any(r["key"] == "W-106" for r in rows), "W-106 already present"
w105 = next(r for r in rows if r["key"] == "W-105")
after = typed_after.split("\n", 1)[1].strip()

row = {
    "key": "W-106",
    "date": "2026-11-14",
    "order": max(r.get("order", 0) for r in rows) + 10,
    "kind": "theory",
    "topic": "The companion documents and the claims list restate the approved text and keep nothing ended as current: "
             "the dated notes and withdrawn rows of RULES.md, its section E (the interior built on the angle test from "
             "A) and the History paragraphs and archived section 8 of THEORY.md move word for word to files under "
             "theory/history/, and the register rows whose picture an earlier ruling ended are retired with that ruling "
             "named. His word is his typed direction that the whole repository be on the same page and not regressive "
             "and entropic",
    "verbatim": verbatim,
    "input": (f"typed while the session was working (a queued message), in the head session b7231f99 at "
              f"{ev['timestamp']} UTC, transcript {ev['source_path']}, line {ev['line']}, message {ev['message_id']}; "
              f"ledger research/history/decisions.jsonl {LEDGER_ID} (row {row_number}), copied by script. The verbatim "
              "above is his typed text before the pasted block. The pasted block that follows it in the same message is "
              "another assistant's text (his advisory thread with Gemini), recorded in the ledger as a paste; it is not "
              "his wording and is not quoted here. After the paste, below a line \"---\", he typed: \"" + after + "\" "
              "(copied by script from the same ledger row). The head session reads the message as his word for "
              "tracker #224, among others (the ledger row's disposition); that reading is the head's, not his words. "
              "Nothing was put to him for this row, following W-105 (no wording put to him)."),
    "binding": ("Session's wording (agent-written 2026-11-14 by an alpha-trion subagent of the head session b7231f99, "
                "tracker #224), not Will's. This row carries no change to the approved text: theory/CURRENT-POSITION.md "
                "is unchanged. It licenses the companion documents (theory/THEORY.md, theory/formalization/RULES.md) and "
                "the claims list (theory/CLAIMS.jsonl, through theory/claims-bindings.json) to restate the approved text "
                "and to retire, with the ending ruling named, lines whose picture an earlier ruling ended (W-090, W-091, "
                "W-092, W-105), every word taken out of a current page kept verbatim in a file under theory/history/. "
                "It adds no meaning, no claim and no law. Approved, not ratified. Reversible by his \"undo\"."),
    "scope": ("Session's wording: no change to the approved text; RULES.md's top notes, its rows A10, D9, D10 and T10 and "
              "its section E, and THEORY.md's History paragraphs, its section 8 body, its section 10 list (W-010) and "
              "the archived passages of its section 11 move to theory/history/; 31 approved register rows and one "
              "claim-map row are declared retired or unbound with the ruling that ended each. Applied by TC-046."),
    "source": {
        "platform": "Claude Code (head session b7231f99)",
        "session": "b7231f99-3b1b-42bc-9c17-de59801065a9",
        "date": "2026-11-14",
        "record": "theory/changes/TC-046-history-out-of-the-active-pages.md",
        "recorded": f"agent-recorded by an alpha-trion subagent of the head session b7231f99 from the ledger row "
                    f"{row_number} ({LEDGER_ID}) and the run folder records/runs/20261114-claims-cleanup/",
        "tracker": "#224",
    },
    "tc": "TC-046",
}
assert list(row) == list(w105), (list(row), list(w105))
with path.open("a", encoding="utf-8") as f:
    f.write(json.dumps(row) + "\n")
print("appended W-106; verbatim:", verbatim)
