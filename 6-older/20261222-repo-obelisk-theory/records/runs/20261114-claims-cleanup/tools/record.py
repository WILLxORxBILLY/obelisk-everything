"""tracker #224 part B: write theory/changes/TC-046-*.md, its index row, and the run folder's inventory.

Agent-written by an alpha-trion subagent of the head session b7231f99, 2026-11-14. Reads the base register and
approvals (5ad45be9), records/runs/20261114-claims-cleanup/retirements.json and TC-044. Run from the repository root
after cleanup.py, bindings.py and approval.py.
"""
import json
import re
import subprocess
from pathlib import Path

BASE = "5ad45be9"
ROOT = Path(__file__).resolve().parents[4]
RUN = ROOT / "records/runs/20261114-claims-cleanup"
TC = ROOT / "theory/changes/TC-046-history-out-of-the-active-pages.md"


def base(path):
    return subprocess.run(["git", "show", f"{BASE}:{path}"], cwd=ROOT, check=True, capture_output=True,
                          text=True).stdout


reg = {r["id"]: r for r in map(json.loads, base("theory/CLAIMS.jsonl").splitlines())}
appr = {r["key"]: r for r in map(json.loads, base("theory/APPROVALS.jsonl").splitlines())}
ret = json.loads((RUN / "retirements.json").read_text())
declared = {d["id"]: d for d in ret["retirements"]}


def cell(s, n=None):
    # Links in a statement are relative to theory/; in theory/changes/ they get "../" so they still resolve.
    s = re.sub(r"\]\((?!\.\./|https?:|#)([^)]+)\)", r"](../\1)", s)
    s = re.sub(r"\s+", " ", s).replace("|", "\\|")
    return s if n is None or len(s) <= n else s[:n - 1] + "…"


def akey(r):
    return (r.get("approval") or {}).get("key")


def where(r):
    c = (r.get("carriers") or [{}])[0]
    return f"{c.get('path', 'theory/proofs/claim-map.json').replace('theory/', '')} {c.get('section', r['id'])}"


# ---------------------------------------------------------------- inventory
PICTURE = re.compile(r"content|cylinder|angle test|tilt|oppos|dual interior|interior residual|IRV|ι|drawing rule|"
                     r"moved in|moved out|turn|differ between|inside the cone|outermost|ray|pairing|Cdir|I\(σ\)|"
                     r"circle-segment|self-dual|by label", re.I)
TC045_LEFT = {"CL-104", "CL-137", "CL-178", "CL-186", "CL-188"}
keep_reason = {
    "CL-104": "KEEP. A13's approved words state the occupant domain (on or beyond the surface, not the apex); its "
              "carrier now ends \"for cells ... and `height (place e) < 1`\" (the approved text: \"The cell domain is "
              "height < 1.\") without \", i.e. tilt from A in [45°, 90°)\"; the row's statement and key are unchanged.",
    "CL-108": "KEEP. \"drawing rule for the state space\" is not an axiom; the approved text: \"Its drawing rule stays "
              "open (§12)\".",
    "CL-140": "KEEP. `expressions` here is what sits at cells (W-093); no ended picture.",
    "CL-137": "KEEP (review S3). W-092 (\"No cylinder. No need for it\") ends T10's cylinder clauses, not `vol cone = "
              "π/3`, which no other approved row carries. The statement cell stays word for word; its plain-words cell "
              "now begins \"History:\" and says the cylinder clauses are history and the cone's volume stands.",
    "CL-188": "KEEP (review M1). W-105 ends only the content words of item 2; the other items stand and have no "
              "counterpart in the approved text. The list stays word for word under Will's per-claim ruling W-010, "
              "with one dated, agent-written reading sentence after it (item 2 with W-105 and \"Each application "
              "declares cell identity across records.\"; item 4's drawing rule with \"Its drawing rule stays open\").",
    "cylinder-candidate": "KEEP. Its statement is CL-108's (approved, S52); its bindings are as at the base. It still "
                          "files the Lean cylinder declarations as a proof of an approved row (review N4).",
    "full-cone-versus-bounded-solid": "KEEP. Approved by Will's per-claim ruling W-001; its first sentence is the "
                                      "approved text's W-103 item 5 (c = 1), where W-103 sets W-091 aside for that "
                                      "point; its sentences on the truncation are kept under W-001 with no counterpart "
                                      "in the approved text. Its anchor in section E is dropped and its note corrected.",
    "h1": "KEEP. Bound first to the approved line \"no rule on whether the gap reaches zero.\"; its binding to the "
          "retired T31 is dropped. Its Lean summary still speaks of the hull and shadow equivalences (review N4).",
}
inv = []
for rid, r in reg.items():
    if r["status"] != "approved":
        continue
    k = akey(r)
    hit = sorted({m.group(0).lower() for m in PICTURE.finditer(r["statement"])})
    path = ((r.get("carriers") or [{}])[0]).get("path", "")
    if not (k == "INTERIOR" or rid in TC045_LEFT or hit or rid in declared or rid in keep_reason):
        continue
    if rid in declared:
        d = declared[rid]
        decision = f"RETIRE under {d['ruling']}: {d['reason']}"
    elif rid in keep_reason:
        decision = keep_reason[rid]
    elif path.endswith("CURRENT-POSITION.md"):
        decision = "KEEP. A line of the approved text, which this change does not touch."
    else:
        decision = "KEEP."
    ruling = declared[rid]["ruling"] if rid in declared else ""
    quote = appr[ruling]["verbatim"] if ruling else ""
    inv.append({"id": rid, "approval": k, "carrier": where(r), "statement": r["statement"], "matched": hit,
                "ruling": ruling, "ruling_verbatim": quote, "decision": decision})
(RUN / "inventory.json").write_text(json.dumps(inv, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
md = ["# Inventory, tracker #224 part B (TC-046)\n",
      "Agent-written; built by `tools/record.py` from `theory/CLAIMS.jsonl` at `5ad45be9`. Every approved row that is "
      "(a) approved under INTERIOR, (b) a line TC-045 left word for word, or (c) states in words a picture a ruling "
      "ended (matched by the words in the column, then read by hand). Decisions: KEEP, RESTATE (none needed), RETIRE.\n",
      "| Row | Approval | Carrier | Statement | Words matched | Decision | Ending ruling, verbatim |",
      "|---|---|---|---|---|---|---|"]
for i in inv:
    md.append(f"| {i['id']} | {i['approval']} | {cell(i['carrier'])} | {cell(i['statement'], 160)} | "
              f"{', '.join(i['matched'])} | {cell(i['decision'])} | {cell(i['ruling_verbatim'], 120)} |")
(RUN / "INVENTORY.md").write_text("\n".join(md) + "\n", encoding="utf-8")
counts = {"KEEP": sum(1 for i in inv if i["decision"].startswith("KEEP")),
          "RETIRE": sum(1 for i in inv if i["decision"].startswith("RETIRE")), "RESTATE": 0}
print("inventory", len(inv), counts)

# ---------------------------------------------------------------- TC-046
tc044 = (ROOT / "theory/changes/TC-044-the-model-as-he-holds-it.md").read_text()
open_section = tc044[tc044.index("## What stays open"):tc044.index("## Verification")].strip()
open_section = open_section.replace("## What stays open", "", 1).strip()

rows_table = ["| Row | Was approved under | Where it stood | Statement (as the register records it) | Decision | Moved to |",
              "|---|---|---|---|---|---|"]
for d in ret["retirements"]:
    r = reg[d["id"]]
    rows_table.append(f"| {d['id']} | {akey(r)} | {cell(where(r))} | {cell(r['statement'])} | retired under "
                      f"{d['ruling']}: {cell(d['reason'])} | `{d['moved_to']}` |")
keep_table = ["| Row | Approval | Decision |", "|---|---|---|"]
for i in inv:
    if i["decision"].startswith("KEEP"):
        keep_table.append(f"| {i['id']} | {i['approval']} | {cell(i['decision'])} |")

bind_lines = []
for c in ret["bindings_changed"]:
    if "removed" in c:
        bind_lines.append(f"- `{c['where']}`: removed, " + (c.get("why", "its THEORY.md text left the page") + ". "
                          "The entry as it stood: `" + cell(json.dumps(c["removed"], ensure_ascii=False), 400) + "`"))
    else:
        bind_lines.append(f"- `{c['where']}`: was `{cell(json.dumps(c['before'], ensure_ascii=False), 300)}`; now "
                          f"`{cell(json.dumps(c['after'], ensure_ascii=False), 300)}`")

led = next(r for r in map(json.loads, (ROOT / "research/history/decisions.jsonl").read_text().splitlines())
           if r.get("id") == "dec-20261114-b7231f99-msg-9637")
typed = led["quotes"][0]
ledger_8360 = next(r for r in map(json.loads, (ROOT / "research/history/decisions.jsonl").read_text().splitlines())
                   if r.get("id") == "dec-20261114-b7231f99-msg-8360")
# Every retired row that carried a W- ruling of its own: its approval key, or a session ruling (rules_on) on it.
own = []
for d in ret["retirements"]:
    r = reg[d["id"]]
    keys = sorted({k for k in [akey(r)] if k and k.startswith("W-")} |
                  {k for k, a in appr.items() if (a.get("rules_on") or {}).get("id") == d["id"]})
    for k in keys:
        own.append((d["id"], k, appr[k]["verbatim"], d["ruling"], d["moved_to"]))
undo = ["| Row | His own ruling on it | His words | Set aside on the ground of | Its words are in |", "|---|---|---|---|---|"]
for rid, k, v, by, mv in own:
    undo.append(f"| {rid} | {k} | \"{cell(v, 80)}\" | {by} | `{mv}` |")
print("rows with a W- ruling of their own:", [(o[0], o[1]) for o in own])
e6 = (ROOT / "theory/history/RULES-section-E-archived-20261114.md").read_text()
e6_note = e6[e6.index("### E6. Pending text"):]
e6_note = e6_note[:e6_note.index("\n")]
t10 = next(l for l in (ROOT / "theory/formalization/RULES.md").read_text().splitlines() if l.startswith("| T10 |"))
a13 = next(l for l in (ROOT / "theory/formalization/RULES.md").read_text().splitlines() if l.startswith("| A13 |"))
th = (ROOT / "theory/THEORY.md").read_text()
reading10 = next(l for l in th.splitlines() if l.startswith("*Reading, 2026-11-14 (TC-046"))

text = f"""# TC-046 History out of the active pages: RULES.md and THEORY.md show the current model, section E and section 8 go to history, the rows whose whole picture an earlier ruling ended are retired with that ruling

```text
id: TC-046
status: applied
from: [TC-020, TC-032, TC-036, TC-037, TC-044, TC-045]
touches: [formalization/RULES.md (top paragraphs, rows A6, A9, A13 and T10 restated in their plain words and A13's amendment, rows A10, D9 and D10 and section E taken out, the note under "Deliberately not axioms" replaced, a closing "History (not current)" line); THEORY.md (eleven History paragraphs and sentences, section 8's body and three archived passages of section 11 taken out; section 8 restated from the approved text; one reading sentence after section 10's list); history/RULES-notes-20261114.md, history/RULES-section-E-archived-20261114.md, history/THEORY-history-notes-20261114.md, history/THEORY-section-8-archived-20261114.md (new); claims-bindings.json (six binding changes, a retirements list); changes/README.md (index row); CLAIMS.jsonl and CLAIMS-refused.jsonl (to be rebuilt by make pins once the builder reads retirements, tracker #224 part A)]
level: carrier
ruling: none new. Each retirement rests on the ruling of Will's that ended its row's picture, named per row; the job was done on his typed direction of 2026-11-14 (ledger dec-20261114-b7231f99-msg-9637, row 575), which is a direction and approves no wording; tracker #224
```

**Applied 2026-11-14.** Agent-written by an alpha-trion subagent of the head session `b7231f99` (tracker #224, part B), revised after review (`records/runs/20261114-claims-cleanup/review.md`, starscream, verdict hold at `81d6ddc1`) on the head's decisions of 2026-11-14. **The approved text and the approvals file are unchanged**: `theory/CURRENT-POSITION.md` and `theory/APPROVALS.jsonl` are byte for byte as at `main`. Nothing in this change is recorded as an approval of Will's, no claim is added, no law is chosen and nothing is given a meaning. A row is retired only where one of his rulings ends the whole of what it states; a row that a ruling ends only in part stays approved, word for word, with one reading sentence beside it. Every sentence this change writes into a current page restates a line of the approved text, quotes a ruling, or is a dated reading sentence labelled agent-written; every word it takes out of a current page is copied, unchanged, into a file under `theory/history/` (built by `records/runs/20261114-claims-cleanup/tools/cleanup.py`, which asserts each passage occurs exactly once). Will was asked nothing.

## The picture, before and after

Cut the cone through its centre line: A at the top, the side at 45° to the rim, the places outside it on a fixed grid, and inside it the interior field of notional factspace, in Will's words.

- **Before.** A reader opening RULES.md met, before the first axiom, about 780 words recounting every withdrawn ruling since October; then, under a heading reading "RULED", section E: the inside of the cone carved by the cells through the angle test from A (a cell "opposes" a point of the cone when their directions from A are more than a right angle apart; the unopposed part is the "dual interior"; the rest, with its share ι, the "interior residual"), with 28 rows the claims list counted as approved (25 under the interior adoption of 12 October, three under later rulings: W-004, W-009, W-015). THEORY.md showed the same construction as its section 8 and eleven History paragraphs inside its active sections.
- **After.** RULES.md opens with what the file is, how to read its marks and its type names, and goes straight to the axioms; section E and the dated notes are in history. THEORY.md's section 8 says what the approved text says of the inside now: the interior field in his words, how it behaves to be derived and tested, no law chosen, the angle test out, the 45° meaning open, and the one self-duality condition of W-103 as a proved result. The claims list retires the rows of the carved inside, each with the ruling that ended it. The application list of THEORY.md section 10 and T10's cone volume stay, each read beside the ruling that ended a part of it.
- **Does the surviving shape change?** No. The cone, A, the 45° side, the grid of cells, the State Law and every Lean result are as they were. What changes is that the pages no longer show, as current, a carved inside, a cylinder or content.

## Authority

- **No new approval.** Nothing in this change is newly approved, so no approval row is added; `theory/APPROVALS.jsonl` is unchanged. (An approval row W-106 written at `81d6ddc1` is withdrawn: review finding M2.)
- **The job.** It was done on Will's typed direction of 2026-11-14, ledger `dec-20261114-b7231f99-msg-9637` (row 575 of `research/history/decisions.jsonl`), a direction, which approves no wording. His typed words before the pasted block, copied by script from that row: "{typed}" The pasted block is another assistant's text and is not quoted as his.
- **No wording put to him.** That reading of his message of 2026-11-14T14:31Z (W-105, whose approvals row concerns TC-044's changes to the approved text only) is the head session's, agent-written, recorded in ledger row `dec-20261114-b7231f99-msg-8360`; it is not his words.
- **Each retirement** rests on the ruling of his that ended that row's picture, named per row below and quoted in `theory/APPROVALS.jsonl`: W-091 ("{appr['W-091']['verbatim']}"), and for the archived drawing rules W-085 to W-087 (TC-032); W-105 (in the approved text: "there is no more "content"").

## The change, exactly

### Rows retired

Every row approved at the base that is not approved under the same words and key after this change is listed here; none is restated, so no row is approved after this change that was not approved before. Each is declared in `theory/claims-bindings.json` under `retirements` in the form part A's builder reads (`{{"id", "ruling", "tc", "moved_to", "reason"}}`), and each `moved_to` file holds the row's complete statement verbatim (checked by `tools/bindings.py`). The register's statement of CL-179 omits the amendment its line carried; the section E history file gives those words separately.

{chr(10).join(rows_table)}

**What becomes of the proof rows (claim-map) bound to retired rows.** `interior-core` (bound to T18, T20 to T25) is declared retired under W-091: adopted under the October interior adoption, its picture ended with the angle test from A. Its binding is a reason, so no row is minted for it and the register row is retired; its claim id and Lean status ("proved") in `theory/proofs/claim-map.json` are untouched, and the theorems stand as mathematics. `exterior-links` (retired by TC-032) gets a reason and no row, so its retired row stays as recorded. `full-cone-versus-bounded-solid` loses its anchor in section E and keeps Will's per-claim ruling W-001, which W-091 reached and W-103 restored for one point (its first sentence is W-103 item 5 with c = 1; its sentences on the truncation have no counterpart in the approved text; its note is corrected to say so). `h1` loses its binding to the retired T31 and stays approved through the approved line on H1; its Lean summary still speaks of the hull and shadow equivalences. `cylinder-candidate` is unchanged: it stays approved through CL-108 and still files the Lean cylinder declarations as a proof of an approved row. Neither of the last two states an ended picture as current. The Lean is untouched.

### What an undo restores

The retirements set aside these per-claim rulings and approvals of Will's own (found by script: every retired row whose approval key is a W- ruling, or on which a W- ruling rules):

{chr(10).join(undo)}

An undo of any one restores its row: the row's words are in the history file named, word for word; `tools/cleanup.py` shows the exact page edits (each passage taken out, from the base `5ad45be9`), so reversing it puts the line back where it stood; removing the row's entry from `retirements` in `theory/claims-bindings.json` (and, for CL-186, restoring its `unapproved_editorial` entry, verbatim in `records/runs/20261114-claims-cleanup/retirements.json`) and running `make pins` brings the row back under its ruling. The 25 rows approved under the interior adoption of 12 October (INTERIOR) and `interior-core` are restored the same way.

### CL-209, the pending text of section E6

CL-209 is an unapproved row: RULES E6's pending replacement of a section 2 sentence, "Nothing is recorded until Will says yes to the exact wording." It leaves RULES.md with section E and is kept verbatim in the section E history file; it is not declared, being unapproved. What disposed of the pending question is his own ruling W-091; TC-036 already marked E6 so at its heading: "{e6_note}". Nothing is taken off his list by this change: whether an open issue for it stands is a tracker question for the head.

### Rows kept, from the inventory

The inventory (`records/runs/20261114-claims-cleanup/INVENTORY.md`, `inventory.json`) read {len(inv)} approved rows; {counts['KEEP']} are kept, {counts['RETIRE']} retired, none restated. Kept:

{chr(10).join(keep_table)}

### Changed carrier lines that the register binds

No register-bound statement changed its words. Three lines that the register binds changed outside their recorded statements:

- **RULES A13** (CL-104, S52), recorded statement "`place e` is on or beyond the reference surface and is not the apex (by type)". The amendment after those words changed, with its neighbours: was "`height (place e) < 1`**, i.e. tilt from A in [45°, 90°) |", now "`height (place e) < 1`** | Cells lie". The line as it now reads, complete: "{a13}"
- **RULES T10** (CL-137, S52): its statement cell is word for word as at the base; its plain-words cell is restated to begin "History:". The line as it now reads, complete: "{t10}"
- **THEORY.md section 10's list** (CL-188, W-010): word for word as at the base, with one reading sentence after it, not inside it: "{reading10}"

The plain-words cells of A6, A9, A13 and T10 changed (the register's `plain` field and the amendments it lists; no statement). They are copied as they stood into `theory/history/RULES-notes-20261114.md`.

### Bindings changes (`theory/claims-bindings.json`)

{chr(10).join(bind_lines)}
- `retirements`: added, {len(ret['retirements'])} declarations (above).

No `cp_span_approvals`, `section_approvals`, `approval_text` or `refused_rewordings` entry changed, no approval key of a kept row, and the bindings of `cylinder-candidate` and CL-188 are as at the base.

### The pages

- **RULES.md.** The two paragraphs at the top (its lines 3 and 5) become one paragraph on what the file is, its marks and S52's approval, and one dated, agent-written reading sentence on the type names (the Lean's names from October; the approved text's cell, with W-101's caution on "fixed"), with a pointer to history. Rows A10, D9 and D10 (withdrawn 2026-10-22) leave the tables; A6, A9, A13 and T10 keep their statements and their plain words are restated; the dated note under "Deliberately not axioms" becomes one sentence quoting the approved text. Section E leaves whole. A last heading, "History (not current)", names the two history files.
- **THEORY.md.** Moved: the History paragraphs of sections 1, 3, 4 and 5 (six paragraphs and four History sentences) and section 10's History note (eleven in all); section 8's body, from its archive note to the end of "What the interior share does not mean"; section 11's archived paragraph under H1, its archived bullet on drawing rules and its archived paragraph on the circle-segment formula. Section 8 is now "The inside of the cone"; every sentence of it is a line of `CURRENT-POSITION.md`, a quoted ruling, or says in TC-044's words what is open. Section 10's list stays, with its reading sentence.

## The history files

- `theory/history/RULES-notes-20261114.md`: RULES.md's lines 3 and 5, the note under "Deliberately not axioms", rows A6, A9, A10, A13, D9, D10 and T10 as they stood.
- `theory/history/RULES-section-E-archived-20261114.md`: RULES.md section E, E1 to E6, as it stood, and the register's words for CL-179.
- `theory/history/THEORY-history-notes-20261114.md`: THEORY.md's History paragraphs and sentences under the heading of the section each came from, section 10's note, section 11's archived passages.
- `theory/history/THEORY-section-8-archived-20261114.md`: THEORY.md section 8 as it stood.

Each opens with a line beginning `> **History, not current.**` and keeps its passages inside text blocks, so their links and formulas are as they stood and not live.

## What stays open

In TC-044's words ("What stays open", unchanged):

{open_section}

## What this does not change

- `theory/CURRENT-POSITION.md` and `theory/APPROVALS.jsonl` (byte for byte), every Lean file, the State Law, L1, L2, L3, V, the 45° lines, W-103's results and encodings.
- Any approved row's words or approval key; no row id leaves `theory/CLAIMS.jsonl`.
- The other carriers, entry pages and software that name RULES.md section E or THEORY.md section 8 as live: listed for their owners in `records/runs/20261114-claims-cleanup/RESULTS.md`.

## Register

Not rebuilt in this commit. Today's builder stops on the missing heading "E. The interior" of RULES.md, and, past that, refuses W-002, W-004 and W-009, which rule on rows retired here (the guard detecting per-claim rulings set aside; part A is to handle them explicitly, not by a silent skip: review N3). With those two points patched in a scratch copy only (`records/runs/20261114-claims-cleanup/RESULTS.md`), the rebuild writes 392 rows {{approved 176, retired 88, unapproved 128}} against 392 {{approved 206, retired 57, unapproved 129}} at the base: the 30 rows above and CL-209 retired, no row's words or approval key changed, no row minted, refused entries 19 to 6, `check` passing. Part A (tracker #224) supplies the builder's reading of `retirements`; the head then runs `make pins`.
"""
TC.write_text(text, encoding="utf-8")

readme = ROOT / "theory/changes/README.md"
idx = readme.read_text()
rowline = ("| TC-046 | History out of the active pages: RULES.md and THEORY.md show the current model, section E and "
           "section 8 go to history, the rows whose whole picture an earlier ruling ended are retired with that ruling | "
           "applied | TC-020, TC-032, TC-036, TC-037, TC-044, TC-045 | formalization/RULES.md; THEORY.md; four new "
           "files under history/; claims-bindings.json. The approved text and the approvals file are unchanged | "
           "none new: each retirement rests on the ruling of Will's named for it; the job on his typed direction of "
           "2026-11-14 (ledger dec-20261114-b7231f99-msg-9637), which approves no wording; tracker #224 |")
lines_ = [l for l in idx.splitlines() if not l.startswith("| TC-046 |")]
readme.write_text("\n".join(lines_).rstrip("\n") + "\n" + rowline + "\n", encoding="utf-8")
print("wrote", TC.relative_to(ROOT), len(text.split()), "words")
