# TC-026 An agent is what moves cells toward a target pattern; it is not a cell

```text
id: TC-026
status: applied
from: [TC-020, TC-024]
touches: [CURRENT-POSITION.md lines 35 37 122 271 (dated notes), THEORY.md lines 20 59 164 (dated notes), formalization/SIGNATURE.md lines 35 64, formalization/SYNTAX.md lines 14 76, formalization/TRACE.md line 72, formalization/ONTOLOGY.md lines 54 134, formalization/ONTOLOGY.json Agent mayDisaggregate clusterOf nestedIn recognizedBy I24 cell_rulings_2026_10_22, formalization/LEAN.md line 264, CONNECTED-RESEARCH.md line 114, proofs/CLAIM-MAP.md lines 351 373, CLAIMS.jsonl CL-012 CL-045 CL-193 CL-194 (dated addenda; statements unchanged), conjectures C-037 (flag only)]
level: core
ruling: W-054 (Will, 2026-10-29, head session obelisk-head-2-a53011): to core question 3, "what is an agent now that cells are the units?", Will answered "3"
```

tracker #101. Owner alpha-trion. Reviewer starscream. Run folder `records/runs/20261029-agent-tc/` (`brief.md` is the head's brief). **Drafted, then applied on 2026-10-29 under tracker #103** (see "Application" below). The tables keep the old text beside the proposed text as reviewed.

## Application (tracker #103)

**Applied 2026-10-29** by alpha-trion on the head's brief `records/runs/20261029-apply-tc026-027/brief.md` (the head's judgement under Will's standing word "feel free to use your judgement on things, just note when you do"). Option 1's proposed texts were applied exactly as reviewed (9a223c2), TC-026's notes before TC-027's on shared lines, except for the trailing approval tags listed under "Changes at application"; the re-pins listed under Tests were made. Results, diffs, pins before and after and the checks: `records/runs/20261029-apply-tc026-027/RESULTS.md`. The application reaches `main` only on Will's word.

- **Back-reference.** This record carries W-054 (`APPROVALS.jsonl`, "3"). APPROVALS.jsonl was not edited by the application; the head appended a correction row setting W-054's `tc` to TC-026 (8417dd0).
- **Not applied, by the record's own terms.** The C-037 note (Section E) is the conjecture owner's call and was not written; the Option 3 Lean sketch is not proposed; Core.lean is unchanged.
- **Still open.** Will's three questions below are not answered by applying this record.
- **Changes at application.** Two trailing approval tags were dropped. The register reads a trailing bracket tag as the line's approval, and each note already names its ruling at its start. Section A's rows keep the reviewed text, with the change noted beside it.
  - **CURRENT-POSITION line 35, ` [W-054]`** (the head's option A, at 9785475). With the tag, a rebuild without the dated-note guard gives the line W-054 instead of S54 and breaks the succession CL-011/CL-184 → CL-194.
  - **CURRENT-POSITION line 37, ` [W-054]`** (the head's judgement on review finding 1). With the tag, such a rebuild would attribute S48's sentence to W-054 instead of W-018.

## Context

Will answered on 2026-10-29. The approval row is W-054 in `theory/APPROVALS.jsonl`. Will's words, verbatim: **"3"**.

The question was put with the picture `records/runs/20261029-real-text-close/pictures/q3-what-is-an-agent.png` and four answers. W-054's scope field quotes the third, which Will picked, in the head's wording: "3. An agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell..." The numbering and the wording are the head's. W-054's scope says the content of reading 3 is the head's wording of Will's W-008 definition with cells in place of content and expression. W-054's binding (the recorded reading, not Will's words) says: an agent "is whatever moves cells toward a target pattern (its reference configuration) and back to it when disturbed; it is not itself a cell, not one cell and not a cluster of cells". It also says Will's W-008 definition "keeps its form with cells in place of content and expression as the things worked on". TC-020's D4 (Will: "Unsure") and D15 (Will: "i don't know these things.") are answered in the same sense. The binding asks for this change record, to be reviewed before any carrier is edited: "until then the carriers stand with this row cited".

The carriers still say what an agent is "is open". That was true from 2026-10-22 to 2026-10-29 and is now stale. This record lists every line that says so, and every other line that speaks of agents, with the exact old text, the exact proposed text and the reason.

### The picture, before and after

Take three cells beside the cone, below the level of the top point A: call them c1, c2, c3. Draw three hollow marks t1, t2, t3 somewhere else outside the cone. Those marks are a target pattern: one place for each of the three cells.

**Before (the reading in the Lean file and in the 2026-10-11 wording).** The agent is the three cells themselves, taken as a group whose arrangement tends toward a reference state. Ring c1, c2 and c3 and you have drawn the agent. Take c3 away and the agent has changed, because its membership changed.

**After (W-054).** The agent is not a ring around the cells: not a cell, not one cell and not a cluster of cells. In this picture it is what the arrows from c1, c2, c3 toward t1, t2, t3 stand for: whatever moves those cells toward those marks, and moves them back if something knocks them off. Whether an agent has any place of its own in the geometry is not decided (see "What W-054 does not decide"). Three things follow from the picture.

1. **The shape does not change.** The cells are where they were, the drawn region around the cone is drawn from the same cells, and the gap and every reading are what they were. W-054 adds no cell, removes none and moves none. The surviving shape is identical before and after. What changes is what the word "agent" refers to.
2. **One group of cells, two agents.** Two different agents can move the same three cells toward different marks: one toward t1, t2, t3 and another toward t1', t2', t3'. Under the ring reading those two would be the same ring. Under W-054 they are different agents. W-054 allows this; nothing rules on whether it happens.
3. **An agent can make the gap grow.** The marks are a pattern of cells, not the top point A, because the reference configuration is "distinct from the present configuration and from A" (CURRENT-POSITION line 35, S54). If t1 lies farther from the cone than c1, an agent that moves c1 toward t1 moves it outward, and the region around the cone grows. So an agent's moving of cells is not presumed to be toward fit with A. ("Work" is not used here: in the theory it names a separate quantity, THEORY §9.) This agrees with "High activation can occur without work output and with negative L3" (CURRENT-POSITION §3). It is a consequence for research, not a new claim of the theory.

**What a reading sees.** Knock c1 off t1 at one moment and let the agent bring it back by a later moment. The region around the cone grows and then shrinks back. Over a window that starts before the knock and ends after the return, the two endpoint records are equal. So the raw change is zero, and so is L3, even though something happened. That is the State Law's own point that zero net change "does not establish that no dynamics occurred" (C-036 item 2; TC-018: the trace enters only the law of motion, and endpoints decide the reading). An agent therefore cannot be seen in one reading. A disturbance-and-return pattern across moments is the natural kind of evidence, for the application to declare; no criterion is adopted.

## Routing evidence

**Sweep.** Every line in the carriers named in the brief, and in the formalization files and companions, was searched for "agent", "attractor", "reference configuration", "target", "GoalDirected", "nestedIn" and "cluster". The commands were `grep -n -i agent` over `theory/CURRENT-POSITION.md`, `theory/THEORY.md`, `theory/formalization/*.md`, `theory/formalization/ONTOLOGY.json`, `theory/CONNECTED-RESEARCH.md`, `theory/RECONCILIATION-20261020.md`, `theory/conjectures/*.md` and `theory/proofs/CLAIM-MAP.md`; `grep -n -i -E 'agent|GoalDirected|nestedIn|cluster'` over `theory/proofs/lean/Obelisk/*.lean`, `check/*.lean` and `Obelisk.lean`; a JSON scan of `theory/CLAIMS.jsonl` for any row whose text contains "agent" (13 rows); and `grep -n -i agent` over `package/src`, `package/tests` and `.github/scripts`. Checkout: branch `claude/obelisk-head-2-a53011` at `fe9c30e`. The sweep missed some lines that starscream's review found (F5). They are now listed: ONTOLOGY.md 54, the ONTOLOGY.json cell-rulings scope, the basis column of SIGNATURE 35, the no-change rows in Section D, and the viewer under "Stale elsewhere".

**Rulings relied on**, verbatim from `APPROVALS.jsonl`:

| key | date | Will's words | used for |
|---|---|---|---|
| W-008 | 2026-10-15 | "yes to your question." (to the wording "An agent is what works on content such that, to some varying degree, that content is expressed. The reference state is an attractor.") | the definition whose form W-054 keeps |
| W-018 | 2026-10-22 | "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." | the reason the definition lost its referent |
| W-054 | 2026-10-29 | "3" | the answer this record carries |
| W-050 | 2026-10-29 | "The second" | the theory says nothing about how cells move; no motion law may be read into "moves cells" |
| W-053 | 2026-10-29 | "Still don't know" | whether the region must hold every cell stays open; nothing here touches it |
| W-055 | 2026-10-29 | "Keep it given from outside" | L2 stays supplied; this agrees with "L2 is never computed from agents in the theory" |
| W-029 | 2026-10-22 | "Idk yet" | the containment condition was reopened (repeated by W-053) |
| W-040 | 2026-10-27 | "The four" | not relied on; read only to confirm that no drawing question is touched |

S47 ("Whether agents persist across moments is empirical") and S48 ("Agents may contain smaller agents"; "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory") are the approved sentences that the agent lines carry.

## New prediction

None. The shape, the drawn region, the gap and every reading are unchanged (see the picture above). W-054 changes what the word "agent" refers to. It does not change any quantity the theory computes.

## Options

1. **Recommended: dated notes, old words kept, no Lean change.** Append a dated TC-026 note to each line below that says the agent question is open. Leave every approved sentence, including W-008's words, as written. Add dated addenda to four register rows without changing their statements. Leave `Core.lean` unchanged: it is preserved upstream source, nothing depends on `Agents`, and no theorem mentions it. Record in the Lean documentation that no cell-form agent is encoded.
2. **Option 1, plus a cell-form wording of the definition in the register.** Revise CL-194's statement to a cell form, for example "an agent is whatever moves cells toward a target pattern and back to it when disturbed; it is not itself a cell...", keeping W-008/S54 in `revised_from`. Not recommended now. It needs a `rules_on` entry in W-054, which is an approval-carrier edit. It also puts the head's wording into the statement where Will's approved words now stand, and W-054's own binding says the definition "keeps its form".
3. **Option 1, plus a new Lean module encoding a cell-form agent** beside `Agents` (sketch below). Not recommended now. It would encode a primitive with no theorem attached, so it would prove nothing. It would add eight registration and pin edits (see "Tests and checks"). Better kept until a result needs agents in Lean.

## Recommendation

Option 1. Proposed texts below. The head applies them only after starscream's review, and only on its own word.

### A. CURRENT-POSITION.md

Each note is appended to the end of the existing line. No line is added, removed or moved, so the register's line references stay valid.

| line | old text (exact, the part concerned) | proposed text | reason |
|---|---|---|---|
| 31 | "Agents, L1 and L2 are not part of a configuration. Whether agents persist across moments is empirical. [S47; S54]" | **no change** | Already true under W-054. An agent is not a cell, so it is never part of a configuration. W-054's binding says "Whether agents persist across moments stays empirical (S47)". A note would only move a pinned hash (see Tests). |
| 35 | "- an agent is what works on content such that, to some varying degree, that content is expressed. Its reference configuration is an attractor: the target pattern toward which its expression pattern tends and returns when disturbed. … [S48; S54] **Referent note 2026-10-22 (TC-020):** … Asked "agent = cluster of cells, or retired?", Will: "Unsure" (D4). Not revised, not retired." | append: ` **Answered 2026-10-29 (TC-026, W-054):** asked what an agent is now that cells are the units, Will answered "3", choosing the reading put to him as: an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell". The definition above keeps its form with cells in place of content and expression as the things worked on: an agent is not one cell and not a cluster of cells, and its reference configuration is the target pattern toward which the cells it moves tend and return when disturbed, distinct from the present configuration and from A. The reading put to Will does not mention the clause "to some varying degree, that content is expressed"; whether it has a cell counterpart is not yet said. Nothing here says how cells move (W-050) or whether agents persist across moments. [W-054]` | W-054 answers D4. Its binding says the W-008 form is kept with cells in place of content and expression. The old words stay, under RULES.md line 3's convention. **Changes at application (tracker #103):** applied without the trailing ` [W-054]` (the head's option A; see Application). |
| 37 | "Agents may contain smaller agents. The theory names no smallest unit of content. [S48] **Second sentence reversed 2026-10-22 (TC-020, W-018):** cells are the fundamental units. The first sentence is pending D4. [W-018]" | append: ` **TC-026 (2026-10-29, W-054):** D4 is answered ("3": an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell). The first sentence stands as S48's words. Since an agent is not a set of cells, one agent containing another cannot be read as one set of cells inside another; what it does mean is not yet said. [W-054]` | The "pending D4" note is answered, but W-054 does not say what nesting means once agents are not clusters (Question 1 for Will). **Changes at application (tracker #103):** applied without the trailing ` [W-054]` (review finding 1; see Application). |
| 122 | "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory. [S48] (The agent's referent is open after TC-020, D4.)" | append: ` (Answered 2026-10-29, TC-026, W-054: an agent is whatever moves cells toward a target pattern and back to it when disturbed. L2 is still never computed from agents in the theory.)` | The referent is restored. S48's sentence is unchanged, and W-055 ("Keep it given from outside") agrees with it. |
| 227 | "… Hoffman's conscious-agent theory, and other disciplines. …" | **no change** | The name of an outside theory, not Obelisk's agent. |
| 247 | "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory. [S48]" | **no change** | True as written and now has a referent. TC-024 left it unnoted. Adding a note would make it a newly refused line with a new pin. |
| 271 | "… They leave open, in Will's words, containment of every cell ("Idk yet"), what an agent is ("Unsure"), whether L2 may be computed from cells ("Unsure"), two cells at one point ("unclear"), coverage beside L2 ("i'm not sure on 2"), and the presence of an activation-0 cell, cell size and agent form ("i don't know these things."). …" (the line ends with the TC-025 note) | append: ` **TC-026 (2026-10-29, W-054):** of the items listed above as left open, what an agent is and agent form are answered: Will, "3" (an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell). This note concerns those two items only.` | D4 and D15 answered. "Those two items only" because D5 (W-055) and D2 (W-053) have their own rulings, which this record does not apply. |
| 29, 269 | "configuration, trace or a target may be directly observed, …"; "No particular trace mechanism, target-update law, …" | **no change** | Consistent with W-054. Target-update law stays unselected (S54). |

### B. THEORY.md

The notes avoid new `$…$` tokens so the theory's mathematics stays unchanged (see Tests).

| line | old text (exact, the part concerned) | proposed text | reason |
|---|---|---|---|
| 20 | "… the open items that the rulings left (containment of every cell, what an agent is, whether $L2$ may be computed from cells, the drawing rule, and others listed in TC-020) are not decided here." | append: ` *Note, 2026-10-29 (TC-026, W-054):* what an agent is has since been answered (Will: "3"; see §3).` | The preamble's list is stale on this item. |
| 53 | "Agents, $L1$, and $L2$ are not components of the configuration." | **no change** | True under W-054. |
| 59 | "An **agent** is what works on content such that, to some varying degree, that content is expressed. … Agents can contain smaller agents. *Referent note, 2026-10-22 (TC-020):* … (D4: "Unsure"). Nothing here replaces it." | append: ` *Answered, 2026-10-29 (TC-026, W-054):* asked what an agent is now that cells are the units, Will answered "3", choosing the reading put to him as: an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell". The definition above keeps its form with cells in place of content and expression as the things worked on. An agent is not one cell and not a cluster of cells; its reference configuration is the target pattern toward which the cells it moves tend and return when disturbed, distinct from the present configuration and from the axiom. The reading put to Will does not mention the clause "to some varying degree, that content is expressed"; whether it has a cell counterpart is not yet said. "Agents can contain smaller agents" stands as Will's words; what containment means for agents that are not sets of cells is not yet said. Nothing here selects a law of motion (W-050).` | As CURRENT-POSITION 35 and 37. |
| 61 | "Whether an agent persists across moments is an empirical question. …" | **no change** | Stays empirical (W-054's binding). |
| 148 | "It does not calculate $L2$ from agents, cell coordinates, or the gap. Whether $L2$ may instead be computed from cells … is open (TC-020, D5: "Unsure") …" | **no change in this record** | The agent clause is true. The D5 sentence is stale relative to W-055, which belongs to W-055's own record (see "Stale elsewhere"). |
| 164 | "Agents can be measurement units within an application. They are not a mandatory population from which the general theory computes $L2$. What an agent is, now that content and expression are not units, is open (TC-020, D4)." | append: ` *Answered, 2026-10-29 (TC-026, W-054):* an agent is whatever moves cells toward a target pattern and back to it when disturbed (§3); the general theory still does not compute activation from agents.` | The referent is restored. "Measurement units within an application" remains the application's declaration. |
| 399 | "- stigmergy: changes to a shared object or environment affecting subsequent work;" | **no change** | Open conjecture. W-054 does not decide how agents coordinate through cells. |

### C. formalization/RULES.md

**No change.** RULES has no axiom, definition or target theorem about agents. Its one related sentence, line 11, "Reference/target patterns, retained response and observations have distinct roles; no prototype dynamics or trace-sensitive geometry is selected", is consistent with W-054. Adding an agent row would be a new encoding item. RULES' encoding is Will's approval in five items (line 1), so a new row would need the same process. It is not proposed.

### D. Other formalization carriers and companions

| file:line | old text (the part concerned) | proposed text (appended) | reason |
|---|---|---|---|
| SIGNATURE.md 35 (Σ-S8a) | "… **Referent note 2026-10-22 (TC-020): content and expression are no longer units; what an agent is now is open (D4, "Unsure").**" | ` **TC-026 (2026-10-29, W-054, "3"):** an agent is whatever moves cells toward a target pattern and back to it when disturbed; it is not itself a cell, not one cell and not a cluster of cells. The referent note is answered.`; and in the basis column, after "referent open.": ` (Answered 2026-10-29, TC-026, W-054.)` | D4 answered. Both columns of the row carry the open note (review F5). |
| SIGNATURE.md 64 (Σ-F26, Σ-F27, Σ-P14) | "(Σ-F26 `cluster : Agent → Set Content`, nonempty: the associated content an agent works on; this relation is not the agent's identity … Σ-P14 `GoalDirected` … L2 is never computed from agents: G14.)" | ` (TC-026, W-054: these encode the old unit and do not carry over to cells. An agent is not a cluster of cells; whether it has one definite set of cells it moves, and whether it must move at least one, waits on Will's answer. No cell-form field is encoded.)` | Σ-F26 already denies identity. Reading it over to cells would carry `cluster_nonempty` across, which no ruling supplies (review F4). |
| SYNTAX.md 14 | "… the agent's referent is open, D4)" | ` [D4 answered 2026-10-29, TC-026, W-054: an agent is not a cell; it moves cells toward a target pattern]` | D4 answered |
| SYNTAX.md 76 | "… It is primitive; no test is given. (Referent open after TC-020, D4.)" | ` (Cell reading, TC-026, W-054: agent g moves cells toward its reference configuration and back when disturbed; still primitive, no test.)` | D4 answered. No detector is added. |
| TRACE.md 72 | "… \| Lean ✓ (old unit). **TC-020: the agent's referent is open (D4); `Agents` is left as is.** \|" | ` **TC-026 (W-054, "3"):** an agent is not a cluster of cells, so the cluster reading that `Agents` encodes (Will's wording of 2026-10-11, revised by W-008 on 2026-10-15) does not carry over to cells; `Agents` is kept as preserved bytes and no cell-form agent is encoded.` | Flags the stale Lean encoding (Section F) |
| ONTOLOGY.md 47 | mermaid node `AGT[Agent<br/>works on content;<br/>reference configuration<br/>as attractor]` | **no change** | Diagram label kept as history. The walk-through on line 134 carries the note. |
| ONTOLOGY.md 54 | mermaid edge label `AGT -- "associated content (1..*); referent open, D4" --> CT` | label becomes `"associated content (1..*); referent open, D4; answered TC-026, W-054"` (old words kept) | Stale in the same way as line 134 (review F5). The edge itself encodes the old unit and does not carry over to cells. |
| ONTOLOGY.md 134 | "… An agent works on content such that, to some varying degree, it is expressed (W-008); that definition now has no referent and what an agent is is open (D4, "Unsure"). …" | insert after that sentence: ` Answered 2026-10-29 (TC-026, W-054, "3"): an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell.` | D4 answered |
| ONTOLOGY.json `Agent.referent_note` | "TC-020 (2026-10-22): … What an agent is now is open (D4: \"Unsure\"; D15: \"i don't know these things.\")." | append: ` TC-026 (2026-10-29, W-054, \"3\"): answered: an agent is whatever moves cells toward a target pattern and back to it when disturbed; not itself a cell, not one cell, not a cluster of cells.` | D4, D15 answered |
| ONTOLOGY.json `cell_rulings_2026_10_22.scope` (line 1610) | "… Open: D2, D4, D5, D6, D8, D11, D12, D13, D14, D15." | append: ` TC-026 (2026-10-29, W-054): D4 and D15 answered.` | Stale open list (review F5). D5 is TC-027's to note. |
| ONTOLOGY.json `mayDisaggregate.status_note`, `I24.status_note` | "… The agent's referent is open (D4)." / "TC-020: the agent's referent is open (D4); …" | append to each: ` TC-026 (W-054): the agent's referent is answered; L2 is still never computed from agents in the theory.` | D4 answered. The D5 parts are W-055's to note. |
| ONTOLOGY.json `clusterOf`, `recognizedBy`, `nestedIn` | no status note | add `status_note`: clusterOf: "TC-026 (W-054): an agent is not a cluster of cells. This edge encodes the old unit and does not carry over to cells; whether an agent has a definite set of cells it moves (and so this edge's 1..*) waits on Will's answer."; recognizedBy: "TC-026 (W-054): this edge encodes the old unit (recognition through expressions) and does not carry over to cells; how an agent would be recognized among cells is not decided, and no detector is supplied."; nestedIn: "TC-026 (W-054): Will's words stand; what containment means for agents that are not sets of cells is not yet said." | Edges built on the cluster and expression readings. They are marked as not carrying over, not given a cell reading (review F4). |
| LEAN.md 30 | "\| `Obelisk/Core.lean` \| … content, agents, expressions, configurations; … \|" | **no change** | File inventory |
| LEAN.md 264 | "… an `Agents` replacement (D4 open); …" | append after "(D4 open)": ` [D4 answered 2026-10-29, TC-026, W-054; no cell-form agent is encoded, see TC-026]` | D4 answered; Lean unchanged |
| CONNECTED-RESEARCH.md 114 | "A theory-level agent remains attractor-based; since TC-020 (2026-10-22) its referent is open, because content and expression are no longer units (D4). It is not a software agent …" | insert after "(D4).": ` Since 2026-10-29 (W-054) it is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell.` | D4 answered. The pinned phrase "A theory-level agent remains attractor-based" stays exactly once. |
| RECONCILIATION-20261020.md 15 | "A reference configuration is an agent's target pattern, not A; …" | **no change** | Consistent |
| SIGNATURE.md 74 (Σ-F7) | "… Agents, L1 and L2 are not part of a configuration. …" | **no change** | True under W-054 |
| TRACE.md 35, 104 | "no agent computation"; the Core.lean inventory row naming `Agents` | **no change** | Consistent; inventory |
| design/THEORY-TEXT-COMPARISON.md C8–C10 | location rows for the agent definition, "no automatic agent detector", nesting and persistence | **no change** | A comparison of where lines sit, not a statement of the theory |
| theory/formalization/lean/Obelisk/Core.lean | historical duplicate, byte-identical to the live file, marked historical by its README | **no change** | Same reasons as Section F |
| theory/formalization/draft/L2.lean line 19 | "Cells, agents, loops, and competence are not primitive declarations here." | **no change** | Consistent |
| GAPS.md (G14, G21, G27 and Q10 lines) | Will's 2026-10-11 words on agents | **no change** | Historical record of rulings. G27's cluster wording stays as history. |
| proofs/CLAIM-MAP.md 351 | "- No exterior drawing rule is selected …, no agent replacement, no `azimuth_const` field. D2, D4, D5, D6, D8, D11–D15 of TC-020 stay open." | append: ` (TC-026, 2026-10-29: D4 and D15 are answered by W-054; no agent encoding for cells is added.)` | D4, D15 answered. D5 is W-055's to note. |
| proofs/CLAIM-MAP.md 373 | "… no aggregation of activation (D5), no agent replacement (D4)." | append: ` (TC-026: D4 answered by W-054; no agent replacement is encoded.)` | Same |
| proofs/claim-map.json 1367, 1732 | the same sentences as assumption strings | **no change** (recommended) | Changing them moves the committed-map pin. The prose notes in CLAIM-MAP.md are enough, as TC-025 did for a summary. |

### E. CLAIMS.jsonl

All 13 rows that mention agents are listed. Edits are by hand, with no `claims_register.py build`. **No statement changes** under Option 1.

| row | status | statement (old = new under Option 1) | proposed edit |
|---|---|---|---|
| CL-009 | retired | "A state is the set of expressions present at its moment. Agents, L1 and L2 are not inside a single state. …" | none (retired history) |
| CL-011 | retired | "An agent is what works on content such that, to some varying degree, that content is expressed. The reference state is an attractor." | none. Its `tc_note` points to CL-194. |
| CL-012 | approved | "Agents may contain smaller agents." | add `tc_applied.addendum` {tc TC-026, tracker #101, authority W-054, effect "annotation only: D4 answered; statement unchanged", text: "W-054 (Will, 2026-10-29, \"3\") answers D4: an agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell. The statement is S48's words and stays approved. What one agent containing another means, now that an agent is not a set of cells, is not yet said."} |
| CL-045 | approved | "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory." | add `tc_applied.addendum` {tc TC-026, tracker #101, authority W-054, effect "annotation only: the agent's referent is answered; statement unchanged", text: "CURRENT-POSITION line 122's note '(The agent's referent is open after TC-020, D4.)' gains TC-026's answered note; line 247 is unchanged. W-054 (\"3\") answers D4. The second clause is unchanged and agrees with W-055 (\"Keep it given from outside\")."} |
| CL-184 | retired | (as CL-011) | none |
| CL-190 | retired | "A state at a moment is what the next moment depends on … Agents, L1 and L2 are not part of a configuration. …" | none |
| CL-191 | approved | "… Hoffman's conscious-agent theory, …" | none (an outside theory's name) |
| CL-193 | approved | "… Agents, L1 and L2 are not part of a configuration. Whether agents persist across moments is empirical." | add `tc_applied.addendum` {tc TC-026, tracker #101, authority W-054, effect "annotation only; statement unchanged", text: "TC-023's note left the sentences about agents unread because D4 was open. W-054 (\"3\") answers it: an agent is not a cell, so it is never part of a configuration, and whether agents persist across moments stays empirical (S47)."} |
| CL-194 | approved | "an agent is what works on content such that, to some varying degree, that content is expressed. Its reference configuration is an attractor: … and the fixed-target case remains." | Option 1: add `tc_applied` {tc TC-026, tracker #101, authority W-054, effect "referent restored; statement unchanged", text: "The TC-020 note 'referent lost; pending D4' is answered by W-054 (Will, 2026-10-29, \"3\"): an agent is whatever moves cells toward a target pattern (its reference configuration) and back to it when disturbed; it is not itself a cell, not one cell and not a cluster of cells. The statement keeps W-008's and S54's words; it reads with cells in place of content and expression as the things worked on. The reading put to Will does not mention the clause 'to some varying degree, that content is expressed'; whether it has a cell counterpart is not yet said."}. The existing `tc_note` is kept. Option 2 would instead set the statement to the cell form and keep the old one in `revised_from`; not recommended. |
| C-002 | unapproved | "Extension E1. … Waits on Q1 (TC-001)." (an agent's reference may be a repeating cycle) | none. W-054 does not decide it. |
| C-036 | unapproved | items 2–3: "reproduced at each moment by some agent's loop"; "Agents may contain smaller agents (S48)" | none. Consistent with W-054: an agent maintains cells. Still a conjecture. |
| C-037 | unapproved | item 3: "… An agent in S48's sense is the further, graded claim that a locked cluster returns to its pattern when disturbed, which this run does not test." | **flag**: this reads an agent as a locked cluster of cells, which W-054 sets aside ("not a cluster of cells"). Proposed: a dated note in the C-037 record saying that under W-054 an agent is not a locked cluster of cells, and that how a locked cluster relates to an agent waits on Will's answer (Question 3). The register row copies the record text, so its statement moves on the next build. That is the conjecture owner's call; it is not proposed as a hand edit here. |
| H-005 | unapproved | "Research hypothesis HY5. See the source." (enclosing agents change more slowly) | none. Its source (`../experiments/register/hypotheses/H-005-…`) is outside this checkout and was not read. It assumes agents can contain agents, which stays open in sense (Question 1). |

### F. Lean: `theory/proofs/lean/Obelisk/Core.lean`

**Old text** (lines 40–52, verbatim): the docstring "Content and its agents (G27, revised by Q10b; formal wording by Will, 2026-10-11): an agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: … Agents may contain smaller agents. The theory names no smallest unit of content. `GoalDirected` names that attractor property; no test for it is given, as for operativity (§1). L2 is never computed from agents (G14)." and

```lean
structure Agents (Content Agent : Type*) where
  cluster : Agent → Set Content
  cluster_nonempty : ∀ g, (cluster g).Nonempty
  nestedIn : Agent → Agent → Prop
  GoalDirected : Agent → Prop
```

**Proposed text: none. Core.lean is not edited.**

- **It is stale twice over.** The docstring and the `cluster` field encode Will's wording of 2026-10-11 ("an agent is a cluster of content …"). W-008 revised that wording on 2026-10-15, and W-054 now says an agent is "not a cluster of cells". SIGNATURE Σ-F26 had already reread `cluster` as "not the agent's identity", but the Lean docstring still says the agent *is* a cluster. Neither the Lean file nor the carriers should present that as current. The TRACE, SIGNATURE and LEAN.md notes above say so.
- **It cannot be edited without breaking a check.** `Core.lean` is preserved upstream source. Its sha256 (`30ba2e17…bc29`) is pinned in `theory/proofs/upstream/SOURCE-MANIFEST.json`, and `check_proofs.py` fails with "Preserved bytes differ" on any byte change, a docstring included. TC-020's verification boundary also says no preserved declaration is changed or deleted.
- **Nothing depends on it.** No Lean file mentions `Agents`, `GoalDirected` or `nestedIn` outside Core.lean. No claim in `claim-map.json` cites them. No check file reports on them. The two Core.lean theorems the claim map cites, `Spaces.space_injective` and `stateless_of_unexpressed`, do not involve agents.

**Option 3 sketch (not proposed now; not built, not type-checked).** A new module beside Core, for example `Obelisk/CellAgents.lean` importing `Obelisk.Cells`:

```lean
structure CellAgents (Label Agent : Type*) where
  movesCells : Agent → Set Label          -- ADDED: the cells it moves; not its identity (W-054); a definite set is not ruled (Question 3)
  targetCells : Agent → Set Label         -- the cells its target pattern names; no relation to movesCells is asserted
  target : (g : Agent) → targetCells g → Place   -- a place only for the cells the pattern names
  target_outside : ∀ g (l : targetCells g), (target g l).Outside          -- a configuration is made of cell places (A13)
  target_height_lt_one : ∀ g (l : targetCells g), (target g l).height < 1 -- (W-020)
  nestedIn : Agent → Agent → Prop         -- S48's words; meaning not yet said
  Restoring : Agent → Prop                -- primitive, no criterion: moves those cells toward target and back
```

After review (F8) the sketch no longer gives every agent a target place for every label, and no longer requires an agent to move at least one cell. Which cells a target pattern names, and how they relate to the cells the agent moves, are left as data with no field relating them. Two encoding points matter if this is ever built:

- "Distinct from the present configuration" (S54) must be encoded as **separate roles** (a separate `target` field), never as a value inequality such as `target g ≠ placesAt s`. An inequality would forbid an agent from ever reaching its target, which nothing says.
- "Not itself a cell" is a typing fact: `Agent` is its own type, and no field maps an agent to one label or to a set of labels as its identity. A witness that two agents can share `movesCells` while having different `target` would show the map from agents to their cells need not be one-to-one. That shows the encoding allows it, not that the theory asserts it.

A module with only a structure proves nothing, so its axiom report would be trivially clean and say nothing. It would also need `check/CellAgentsAxioms.lean`, a `reproduce.sh` step, `claim-map.json` registration (`lean_files`, `inventory`, `added_files`), `claims-bindings.json`, `check_proofs.py` `AXIOM_REPORT_MODULES`, and test re-pins (see Tests).

## What W-054 does not decide

- **How cells move.** No law, speed or direction rule (W-050: "The second"; the slide toward the cone is a hypothesis under test). "Moves cells toward a target pattern" says what kind of thing an agent is. It does not say that any agent exists in a given system, or that all motion of cells is an agent's. Whether cells may also move with no agent behind them, for example by drift or outside events, is not decided.
- **Persistence across moments.** Stays empirical (S47, repeated in W-054's binding).
- **Whether an agent's target can change.** S54 stands: "no universal target-adaptation law is selected, and the fixed-target case remains". Whether a target may repeat in a cycle (TC-001, with Will) or drift slowly (TC-003) stays open.
- **How many agents a system has.** None, one or many. Whether every cell is moved by some agent. Whether two agents may move the same cell (allowed by the reading, not ruled).
- **Whether an agent is observable.** No detector is supplied (`GoalDirected` stays primitive). An agent is not in the configuration, and the reading is fixed by the endpoint records (TC-018), so one reading cannot show an agent. A disturbance-and-return pattern across moments is the natural kind of evidence, for the application to declare; no criterion is adopted. Whether an application must declare its agents is also not decided: THEORY §10's list has no item for agents.
- **Whether an agent, or its target pattern, belongs to the full state.** "Not part of a configuration" is settled (S47, and an agent is not a cell). "Not part of the state" is not: CURRENT-POSITION line 31 says "A target or response variable affecting subsequent behavior belongs in the specified state or an explicitly conditioned application input", and an agent's target affects later behaviour by definition. This record's "an agent is not in the configuration" is not to be read as "not in the state".
- **Whether agents are, or belong to, the governing dynamics** of THEORY §9.
- **How agents relate to activation** beyond S48's sentence. W-055 keeps L2 supplied; whether an agent's moving of cells bears on activation is unspecified (standing fact).
- **Whether an agent has any place of its own in the geometry.** W-054 says it is not a cell, not one cell and not a cluster of cells; it says nothing further.
- **Whether an agent has one definite set of cells it moves, and whether it moves at least one** (Question 3). The old `cluster`, `clusterOf` and `cluster_nonempty` fields do not carry over.
- **What one agent containing another means** (Question 1).
- **Whether the clause "to some varying degree, that content is expressed" has a cell counterpart**, for example the cells' activation (Question 2). Activation's relation to shape stays unspecified (standing fact).
- **What the target pattern covers.** Must it name a place for exactly the cells the agent moves? Can it name cells not present now, or two cells at one point (D8 open)? Can a target place be an activation-0 cell (D13 open)?
- **Containment of every cell in the drawn region** (W-053, "Still don't know"), **the drawing** (W-040, W-031), **L2** (W-055): untouched.

## Stale elsewhere (flagged, not handled here)

- **W-055 has not reached the carriers.** CURRENT-POSITION line 120 ("Whether L2 may instead be computed from cells … 'Unsure' (D5). Until ruled, this line stands"), THEORY line 148 ("is open (TC-020, D5: "Unsure")"), ONTOLOGY.json `mayDisaggregate` and `I24` status notes, CLAIM-MAP.md line 351 ("D5 … stay open") and CURRENT-POSITION line 271's "whether L2 may be computed from cells ("Unsure")" all still present D5 as open. Will answered "Keep it given from outside" (W-055). That belongs to a separate change record.
- **APPROVALS.jsonl W-054** has `"tc": null`. When this record is applied, the head may set it to "TC-026 (applied, tracker #101)" (an approval-carrier edit, the head's to make).
- **CL-012's `locations`** names THEORY.md line 47, which is now the cell paragraph. The nesting sentence is on line 59 (pre-existing drift, not caused by this record).
- **Vocabulary collision, application side.** `package/src/obelisk/worlds/planted_agents.py` (test world W3) calls a softmax policy "pulled toward A" a "planted agent". In W-054's sense an agent's target is a pattern of cells distinct from A, so the test world's "agent" is a test-world label, not the theory's agent. It should not be cited as an instance of one. No code change is proposed. The same holds for `package/viewer/src/app.js` lines 126–149, whose older scenarios use "agent" in the cluster sense ("Agent control u differs per agent", "One agent", "two agents"): a note for ratchet, not a carrier edit. Likewise, "targets" in `WeekFacts.lean`, `NeverRaisesInstances.lean` and `CellAdmissibility.lean` (`downTargets`, `pullTargets`, `ContainsTargets`) are the end points of a move, not an agent's target pattern.

## Proved statements and tests that applying this would change

**Proved statements: none.** No Lean theorem mentions agents. `Agents` has no dependent. No statement or hypothesis of any existing theorem changes under Option 1, 2 or 3.

**Tests and checks that move when Option 1 is applied** (each needs a re-pin in the same step, as TC-025 did):

1. `.github/scripts/test_claims_register.py` `KNOWN_ENTRIES`: the refused-line hashes for `theory/CURRENT-POSITION.md:35`, `:37`, `:122` and `:271` change when their notes are appended. The differences hash changes. `KNOWN_REGISTER_SHA256` changes with the CL-012, CL-045, CL-193 and CL-194 addenda, and `check_all.py`'s copy of that pin must agree (`test_check_all.py`). Line 31 and line 247 are left unchanged on purpose, so their pins do not move.
2. `.github/scripts/research_contract.current-edition.json`: the THEORY.md §1 (line 20; §1 runs from line 7 to line 21, digest `683c7047…`, review F2), §3 (line 59) and §5 (line 164) section digests, and the whole-file sha256. All four go in a new `bindsTheoryText` refresh block (`tc026Refresh`), as `tc025Refresh` was. [Corrected after review: the draft said line 20 was in the preamble.] If the notes are written without `$…$` as proposed, `theoryMath` is unchanged (164 tokens). CONNECTED-RESEARCH line 114 keeps its pinned phrase, so `requiredConcepts` does not move.
3. `.github/scripts/test_state_clarifications.mjs` requires "History-dependent response does not itself establish target change." in THEORY.md. It is kept, because line 59's old words stay.
4a. **Research checker document pin (review F1; already live on the branch).** `research_contract.current-edition.json` `checkedDocuments` pins the set of checked Markdown paths, and `test_research.mjs` asserts it. Adding this file moved it from count 112 (`b6d1f408…c1d1c9`) to 113 (`974fd4c16366c3a1b6679486a4faa2a08dd3ca1546cef4f8ada194b223c3f778`, starscream's recomputation). TC-027's file adds a second path, 113 → 114: 114 documents, sha256 `59151b417683026cd0bddd95753c92ab03d9996eeb58a77cf4cccb13b9b5f92a`. The head re-pins at application time, with a pin-history entry naming TC-026 (tracker #101) and TC-027 (tracker #102); until then `test_research.mjs` fails on the branch.
4. `claims_register.py check`: needs a `TC-026` row in `theory/changes/README.md`'s index, or it reports "TC-026 missing from index". This applied to the draft until the head added the row at 710f0c0; starscream confirmed the index check passes. Proposed row, for the head to add when committing: `| TC-026 | An agent is what moves cells toward a target pattern; it is not a cell | draft | TC-020, TC-024 | CURRENT-POSITION.md 35 37 122 271; THEORY.md 20 59 164; SIGNATURE, SYNTAX, TRACE, ONTOLOGY, LEAN.md, CONNECTED-RESEARCH notes; CLAIMS CL-012 CL-045 CL-193 CL-194 addenda; CLAIM-MAP.md 351 373 | W-054 (Will, 2026-10-29): "3" |`. The header's `from` and `touches` links (TC-020, TC-024, C-037) resolve.
5. `check_proofs.py`: unaffected under Option 1 (Core.lean untouched, claim-map.json untouched). Under Option 3 it needs the new module registered and its axiom report listed.
6. `python -m pytest package/tests`: unaffected. No package code, docstring or test reads the agent definition. `test_worlds.py::PlantedAgentTests` tests a softmax policy, not the theory's agent.

## Questions for Will

Applying Option 1 does not need these answered. Question 3 was added after review (F4). The carrier notes say "not yet said" where they bear. All three would be put in plain words, with a picture, one at a time.

1. **One agent inside another.** Your earlier words were "Agents may contain smaller agents." Now that an agent is what moves cells toward a target arrangement, rather than a group of cells, what should it mean for one agent to be inside another? For example: the smaller one moves some of the same cells, toward a part of the bigger one's target arrangement. Or should that sentence wait until it is needed?
2. **"To some varying degree."** Your definition of 15 October said an agent works on content "such that, to some varying degree, that content is expressed". With cells, is that "varying degree" how active the cells are, or does that part simply fall away, leaving: an agent moves cells toward its target arrangement and back when they are knocked off it?
3. **Which cells an agent moves.** Does an agent always move one fixed group of cells, at least one, or can the cells it moves change from one moment to the next, or be none at all for a while? Or should this wait until it is needed?

## Will's ruling (verbatim)

W-054, 2026-10-29: "3"

## Consequences

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| W-054 | the agent's referent is restored: what moves cells toward a target pattern and back when disturbed; not a cell, not one cell, not a cluster of cells; D4 and D15 answered | CURRENT-POSITION 35, 37, 122, 271; THEORY 20, 59, 164; SIGNATURE 35 (both columns), 64; SYNTAX 14, 76; TRACE 72; ONTOLOGY.md 54, 134; ONTOLOGY.json Agent, five edges/invariants and the cell-rulings scope; LEAN.md 264; CONNECTED-RESEARCH 114; CLAIM-MAP.md 351, 373 (dated notes); CLAIMS CL-012, CL-045, CL-193, CL-194 (addenda, statements unchanged) | none changed. `Agents` (Core.lean) stays as preserved bytes encoding the 2026-10-11 cluster reading, recorded as not carrying over to cells. No cell-form agent encoded. |
| W-054 with S54 | an agent's target is a pattern of cells distinct from A, so an agent's moving of cells may raise the gap (research consequence) | none (stated in this record only) | none |
| W-054 with TC-018 | an agent cannot be seen in one reading; a disturbance-and-return pattern across moments is the natural kind of evidence, for the application to declare; no criterion adopted (research consequence) | none | none |
| W-050 | "moves cells" carries no law of motion | notes on CURRENT-POSITION 35 and THEORY 59 say so | none |

## Changes after review

tracker #101. Starscream reviewed the draft as committed at 710f0c0 (`records/runs/20261029-agent-tc/review.md`, committed at 3ffaf6b): pass with changes, 8 findings. Changes made by alpha-trion in this file only. No carrier, README, TC-027 or other file was touched, and nothing was committed.

- **F1 (document pin; the head's re-pin).** Recorded as item 4a under Tests: `checkedDocuments` moves 112 → 113 with this file and 113 → 114 with TC-027's. No re-pin was made here.
- **F2 (THEORY §1 digest).** Item 2 under Tests now lists the §1 digest, since line 20 lies in §1 (lines 7–21), beside §3, §5 and the whole-file hash. The line-20 note itself is kept.
- **F3 (the "varying degree" clause).** The notes proposed for CURRENT-POSITION 35, THEORY 59 and CL-194 no longer say the clause has no cell counterpart. They now say: "The reading put to Will does not mention the clause …; whether it has a cell counterpart is not yet said". Question 2 stands as the open question.
- **F4 (old cluster fields).** The notes on SIGNATURE 64 and on ONTOLOGY.json `clusterOf` and `recognizedBy`, and the C-037 proposal, no longer read the old fields over to cells as "the cells an agent moves". They say the fields encode the old unit, do not carry over, and that whether an agent has a definite set of cells it moves waits on Will. Question 3 was added for that, and a matching item added to the "does not decide" list.
- **F5 (missed lines).** Added to Section D:
  - with proposed notes: ONTOLOGY.md 54 (mermaid edge label), ONTOLOGY.json `cell_rulings_2026_10_22.scope` ("Open: … D4 … D15"), and SIGNATURE 35's basis column;
  - as no-change rows: SIGNATURE 74, TRACE 35 and 104, `design/THEORY-TEXT-COMPARISON.md` C8–C10, the historical duplicate `theory/formalization/lean/Obelisk/Core.lean`, and `formalization/draft/L2.lean` line 19.

  The viewer's use of "agent" (`package/viewer/src/app.js` lines 126–149) is flagged for ratchet under "Stale elsewhere". The header's `touches` and the Consequences row are updated to match.
- **F6 (prose past W-054).**
  - (a) "not a point or a region anywhere in the picture" is replaced by W-054's own "not a cell, not one cell and not a cluster of cells". Whether an agent has a place of its own in the geometry is added to the "does not decide" list.
  - (b) "an agent that does its work" and "an agent's work" now read "an agent that moves c1 toward t1" and "an agent's moving of cells", with a remark that "work" is a separate quantity (THEORY §9).
  - (c) "Evidence for an agent is a disturbance-and-return pattern" now reads "the natural kind of evidence, for the application to declare; no criterion is adopted", in the picture, the "does not decide" list and the Consequences table.
- **F7 ("does not decide").** Added: whether an agent, or its target pattern, belongs to the full state as distinct from the configuration; whether agents are, or belong to, the governing dynamics; and how agents relate to activation beyond S48.
- **F8 (Lean sketch).** The `target` field no longer gives every agent a place for every label. It is now defined only on `targetCells g`, with no field relating `targetCells` to `movesCells`. `movesCells_nonempty` is dropped, and `movesCells` itself is marked ADDED. The sketch is still not built and not proposed.

## Verification boundary

**Applied 2026-10-29 under tracker #103** (9785475, with the review corrections recorded in `records/runs/20261029-apply-tc026-027/RESULTS.md`, "Changes after review"); the checks run at application are there. The paragraph below is the draft's boundary, kept as written:

This record is a draft. Nothing in it was applied or run against the carriers. The line numbers and old texts were read from `fe9c30e` on `claude/obelisk-head-2-a53011`. A carrier edit made before application moves them, and they must be re-read. The Option 3 Lean sketch was not built or type-checked. The test consequences above were read from the check scripts' source and were not run. When the head applies Option 1: run `python3 .github/scripts/claims_register.py check` (plain, `--statements`, `--citations`), `check_proofs.py`, `node .github/scripts/check_research.mjs`, the register and research tests, and `python -m pytest package/tests` before and after the edits, and re-pin as listed. A passing check adopts nothing. Will's "3" is approved, not ratified.
