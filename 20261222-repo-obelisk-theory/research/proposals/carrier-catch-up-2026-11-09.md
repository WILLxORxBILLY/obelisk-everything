# Carrier catch-up, 2026-11-09

Draft only. Nothing in this file was applied. No tracked file was edited. No commit was made. Read at `260eebb`.

**Correction 2026-11-10 (agent-written, head session 346801cb):** the paragraph above describes the draft when it was written. The draft was later applied as TC-031 and committed in `b296db0`, together with this file.

This is the change-record draft for four rulings that are in `theory/APPROVALS.jsonl` and are also noted in `theory/current.md` and `theory/decisions.md`. It follows the shape of `theory/changes/TC-026` and `TC-027`: old words kept, a dated note appended, register statements left as they are unless a ruling already supplies the sentence. It does not open a `TC-031` file. Those files are tracked. This proposal is the draft until Will asks for one.

A proposed note is **VERBATIM** when every new theoretical word is a copy of that ruling's `verbatim` field. It is **NEEDS WILL** when the carrier would need a sentence Will has not typed. Those replacements are left blank. The `binding` field is the head's reading. It is quoted only to explain a sentence already in a carrier, and it is not proposed as new wording.

`sources/primary/later-approvals.jsonl` has the same `verbatim` text as `theory/APPROVALS.jsonl` for W-038, W-050, W-073, W-082 and W-083. The quotes below are from `theory/APPROVALS.jsonl`.

## Premise check

Two sentences in the request do not match the tree.

**W-038 and W-050 are already in `theory/CURRENT-POSITION.md`.** TC-029, applied under W-067 ("Yes, both"), added them. The change record says so, and the lines are there now:

- Line 140: `A reading belongs to its stretch and is never added to another; there is no additivity requirement on readings (Will: "No"). [W-038]`
- Line 275: `The theory itself does not say how cells move. That cells move down the slope of the extra room around the cone is a hypothesis under test, not a claim of the theory (Will: "The second"). [W-050]`

Will's own typed words are only "No" and "The second". The rest of each sentence is the head's binding, which TC-029 copied and W-067 authorised. This draft does not write those sentences again, and it does not invent a further sentence for `RULES.md`, `SIGNATURE.md` or `THEORY.md`.

What is still open for those two is the claims register. W-070 says every change record keeps its rows current. Neither sentence has a register row, and two existing rows still point at the lines those sentences now occupy. That is recorded under W-038 and W-050. It is not a new theory sentence.

**W-082 / W-083 and W-073 have not been carried** into `CURRENT-POSITION.md`, `CLAIMS.jsonl`, `SIGNATURE.md` or `RULES.md`. W-082's own binding says the theory text does not yet carry it, and that doing so is a change record awaiting Will's word. This file is that draft. It does not apply the change.

The request's short gloss, "the opposite is apathy, not opposition", is the assistant sentence in W-082's `confirmed_formulation` field. The approval says that sentence is not his typed wording. His typed words do say low activation is "something like apathy". This draft does not paste the assistant sentence into a carrier.

## W-082 and W-083

### Verbatim

W-082, `theory/APPROVALS.jsonl` line 128, `verbatim`:

```text
what i quite literally mean is how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system, recognized as being a guiding reference for co-actors withing the same system. like for example a terrorist in america recognizes the ideal of liberty as something important and a driver of system dynamics, even if the terrorist vehemently opposes "liberty" and disavows it. still terrorist have extremely high activation with respect to the A

in other words it is about a cell or agent's friction against or contribution towards the salience of the A. low activation = something like apathy towards the A or not ever considering it in within-system engagement, (sloppy wording but u get it)

yes. whatever reason u didnt already know this, now u do and make damn sure it is never forgotten again in this project. stupid for me to hav to repeat myself on something that was an original insight
```

W-083, line 129, `verbatim`:

```text
remember we're not necessarily talking about social systems here. nothing in the theory requires human domain
```

Not proposed as carrier text. W-082 `confirmed_formulation` (assistant wording; his typed reply is the "yes." above): "The opposite of activation here is apathy, not opposition." A short gloss in that shape is **NEEDS WILL**. Replacement:

```text

```

The binding, not proposed as wording, says this stands with W-019 ("activation is what L2 is measuring."), W-027 ("L2 is a degree") and W-055 ("Keep it given from outside"), and that it answers the old open question of directedness toward A or intensity. Those earlier sentences stay. Nothing here removes them.

`theory/current.md` lines 15–17 and 21, and `theory/decisions.md` line 9, already record W-082 and W-083. They are not the carriers the compiler reads. `current.md` line 21 already says the older carrier prose had not caught up.

### Where the carriers are stale

The same gap: a live sentence still gives L2's meaning as W-019, W-027, or "how strongly the system takes A as its reference", and does not carry W-082 or W-083.

`theory/formalization/RULES.md` has no such sentence. Its D12 (line 115) is the dot product of two places. That is a different D12 from TC-020's activation question. No change.

| Location | Current wording | Proposed wording | Flag |
|---|---|---|---|
| `theory/CURRENT-POSITION.md` line 110 | `The earlier approved explanation is: “L2 is how strongly the system takes A as its reference.” Activation is L2's magnitude. High activation can occur without work output and with negative L3. The earlier state language and the later expression/state clarification remain linked source history, not competing definitions introduced by this draft. This last relation is editorial interpretation; it is not a claimed mathematical equivalence. [C07; S34; the L2 source check identified in `current-source/SOURCE-MAP.json`]` | Leave this sentence. It is the earlier explanation, and it is CL-039's statement. Append the W-082 verbatim and the W-083 verbatim, in a dated note, with no other new sentence. | VERBATIM |
| Same line, if the quoted explanation is to be replaced by a new current sentence | The sentence above. |  | NEEDS WILL |
| `theory/CURRENT-POSITION.md` line 108 | `Will: "activation is what L2 is measuring." and "L2 is a degree": a system of identical cells at activation x has L2 = x whatever their number. Whether a cell with activation 0 is present in the configuration is open (D13). [W-019; W-027]` | No separate sentence. W-019 and W-027 stay, as the binding says they stand. The note belongs on line 110. A second copy of the same verbatim on this line would only duplicate it. | VERBATIM for a duplicate, if one is wanted; none recommended |
| `theory/formalization/SIGNATURE.md` line 87, Σ-F18, meaning cell | `L2 over a window: a known value, or no value. Activation is what L2 is measuring (W-019) and L2 is a degree (W-027); activation is its magnitude.` | Leave the W-019 / W-027 clause. Append the two verbatims. A short table gloss is not supplied by the ruling. | VERBATIM for the append |
| Same cell, short gloss in place of the verbatims | The clause above. |  | NEEDS WILL |
| `theory/CLAIMS.jsonl` line 38, CL-038 | Statement: `activation is what L2 is measuring.` Carrier: `CURRENT-POSITION.md` line 108. | Statement unchanged. Addendum text is the two verbatims and nothing else. | VERBATIM |
| CL-038, if the statement itself is rewritten | `activation is what L2 is measuring.` |  | NEEDS WILL |
| `theory/CLAIMS.jsonl` line 39, CL-039 | Statement begins `The earlier approved explanation is: “L2 is how strongly the system takes A as its reference.”` Carrier: `CURRENT-POSITION.md` line 110. | Statement unchanged. Same verbatim addendum. | VERBATIM |
| CL-039, if the statement itself is rewritten | The statement above. |  | NEEDS WILL |

### Same wording elsewhere

These are not the four compiler carriers. They say the same thing, so they are listed. Historical copies (`theory/history/`, `theory/current-source/`, `theory/proofs/upstream/`, `origin/`) are left as history, the way TC-026 left historical wording.

| Location | Current wording | Proposed wording | Flag |
|---|---|---|---|
| `theory/THEORY.md` line 146 | `Activation is what $L2$ is measuring (Will, 2026-10-22: "activation is what L2 is measuring."; TC-020, W-019), and $L2$ is a degree, not an amount ("L2 is a degree"; TC-020, W-027): a system of identical cells at activation $x$ has $L2=x$ whatever their number. Activation is the magnitude of $L2$.` | Leave that sentence. Append the two verbatims. W-082's binding names `THEORY.md` with `CURRENT-POSITION.md` as the text that does not yet carry the ruling. | VERBATIM |
| `theory/formalization/TRACE.md` line 35, basis cell | `S19, S24, S28 item 3, S34; TC-020 W-019, W-027 (activation is what L2 is measuring; a degree)` | Append the two verbatims. Do not drop W-019 or W-027. | VERBATIM |
| `theory/formalization/ONTOLOGY.json` line 311, `L2.status_note` | `TC-020 (W-019, W-027, 2026-10-22): "activation is what L2 is measuring."; "L2 is a degree". The S24 gloss in 'plain' is superseded; received per window stands (D5 open: "Unsure"). TC-027 (2026-10-29, W-055, "Keep it given from outside"): D5 answered; received per window stands as ruled.` | Append the two verbatims. | VERBATIM |
| `theory/formalization/ONTOLOGY.json` line 302, `L2.plain` | `The expression of the state of the content filling the space; the system-level scalar; activation is its magnitude.` | The status note already calls this gloss superseded. A new `plain` sentence is not in the ruling. | NEEDS WILL |
| `theory/formalization/ONTOLOGY.json` line 1613, `cell_rulings_2026_10_22.scope` | `Open: D2, D4, D5, D6, D8, D11, D12, D13, D14, D15. TC-026 (2026-10-29, W-054): D4 and D15 answered. TC-027 (2026-10-29, W-055): D5 answered; I24's received L2 stands as ruled.` | D12 here is TC-020's activation question (directedness or intensity), not RULES D12. The binding says W-082 answers it. The verbatim does not name D12. A sentence that takes D12 off this open list is not his wording. Appending the verbatims does not, by itself, remove the word D12. | NEEDS WILL |
| `theory/CONNECTED-RESEARCH.md` line 23 | `L2 is the received system-level scalar; activation is what it measures, and it is a degree (TC-020; the earlier gloss "expression of the content's state" is superseded).` | Append the two verbatims. | VERBATIM |
| `theory/formalization/GAPS.md` line 151 | The live note ends `**Note 2026-10-29 (TC-027, W-055):** Will, "Keep it given from outside": the ruling above stands, and D5 is answered in its sense.` | Append the two verbatims after that note. Do not rewrite the 2026-10-11 answer above it. | VERBATIM |
| `theory/formalization/GAPS.md` line 290 | `(a) L2 is *how much* content is expressed, i.e. how strongly A is taken as reference.` | This is a 2026-10 check's wording, kept as history. Line 389 already says the amount reading is overridden by W-027. Rewriting the bullet is not proposed. | NEEDS WILL |
| `package/viewer/index.html` line 7 | `L2: how strongly the system takes A as its reference (activation), supplied by each application as one value per window and never computed by the theory.` | A viewer sentence. Not a compiler carrier. TC-027 left viewer strings for a later software pass. No sentence is proposed here. | NEEDS WILL |
| `package/viewer/baseline/obelisk.html` line 57 | The same phrase, `how strongly the system takes A as its reference`, inside the intro. | Same. No sentence proposed. | NEEDS WILL |
| `package/src/obelisk/worlds/sorting.py` lines 181–183 | `L2 is how strongly the system takes A as its reference, not whether its attempts succeed (THEORY section 5: L2 does not mean correctness or achieved progress).` | Same. The docstring is using the line-110 gloss as the meaning of L2. No replacement sentence. | NEEDS WILL |

Checked and not proposed. `CURRENT-POSITION.md` line 231 already says `The general framework is not restricted to human or social systems.` That is an earlier sentence about the framework. It does not cite W-083 and it is not in the activation section. It stays. Line 273's summary of the 2026-10-22 cell rulings (`L2 as activation and as a degree`) is a summary of those rulings, not a claim that nothing was said later. It stays. `THEORY.md` line 166 (`Activation is not correctness, effort, or achieved progress.`) does not state the old gloss. It stays.

## W-073

### Verbatim

W-073, `theory/APPROVALS.jsonl` line 112, `verbatim`:

```text
Record all nine as proved under their stated assumptions, but not adopted into the theory. Use the existing proof records to retain each result's exact statement, assumptions, source version and verification evidence. Don't imply they've been rechecked under the proof changes currently running. Any later proposal to incorporate one into the theory can come separately, one at a time.
```

The binding names the nine as the items in `records/runs/20261022-cell-integration/DECISIONS-FOR-WILL-lean-items.md`: circle-segment, lipschitz, rel-departure, rel-departure-recovery, boundary, arrangement, aperture, diminishing-returns, finite-sandwich. It says register notes follow after TC-030 lands. Each of those nine ids is a row in `theory/CLAIMS.jsonl`. None of those rows, and no line of `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`, contains `W-073`. TC-030's status field is `ruled`. Its header says the change is applied in the head's worktree and reaches `main` only on Will's word. This draft does not decide whether that counts as "landed". The notes are absent either way.

The record those notes would point at is already `records/runs/20261029-nine-results/RECORD.md`. This proposal does not restate the proofs.

### Where the carriers are stale

Each of the nine rows has `claim_map_status` `proved` and `status` `unapproved`. The notes say, in older words, that proof is not adoption. They do not carry W-073, and they do not carry the sentence against implying a recheck under the proof update. Proposed note, on each row, statement unchanged: the verbatim above and nothing else.

| Row | File line | Current note | Proposed wording | Flag |
|---|---|---|---|---|
| `circle-segment` | `theory/CLAIMS.jsonl` line 213 | `Proof is registered under its own theorem statement. Proof-status acknowledgment/integration is not adoption into the general theory; see W-015 and reconciliation #hermes 1562095663074779287.` | Append the W-073 verbatim. | VERBATIM |
| `lipschitz` | line 221 | `No founder-approved carrier states the sharp Lipschitz bound; the row carries the claim's own summary.` | Append the W-073 verbatim. | VERBATIM |
| `rel-departure` | line 225 | `No founder-approved carrier states the relative-departure theorem; the row carries the claim's own summary.` | Append the W-073 verbatim. | VERBATIM |
| `rel-departure-recovery` | line 226 | `No founder-approved carrier states this theorem; the row carries the claim's own summary.` | Append the W-073 verbatim. | VERBATIM |
| `boundary` | line 212 | `Proof is registered under its own theorem statement. Proof-status acknowledgment/integration is not adoption into the general theory; see W-015 and reconciliation #hermes 1562095663074779287.` | Append the W-073 verbatim. | VERBATIM |
| `arrangement` | line 211 | `No founder-approved carrier states this theorem; the row carries the claim's own summary.` | Append the W-073 verbatim. | VERBATIM |
| `aperture` | line 210 | `No founder-approved carrier states the aperture theorem; the row carries the claim's own summary.` | Append the W-073 verbatim. | VERBATIM |
| `diminishing-returns` | line 215 | `No founder-approved carrier states this theorem; the row carries the claim's own summary.` | Append the W-073 verbatim. | VERBATIM |
| `finite-sandwich` | line 217 | `Proof and registration only, authorized by Will #hermes 1562158594399543428 after main-tree compilation. No governing carrier adoption or further theoretical promotion is asserted.` | Append the W-073 verbatim. | VERBATIM |

Two carrier sentences still say adoption is unruled, for circle-segment and the Lipschitz bound only. The other seven names do not appear in `CURRENT-POSITION.md`, `RULES.md` or `SIGNATURE.md`.

| Location | Current wording | Proposed wording | Flag |
|---|---|---|---|
| `theory/CURRENT-POSITION.md` line 102 | `The circle-segment formula is proved for one expression at height below 1 with positive departure, and its sharp Lipschitz bound in relative departure ρ ≥ 0 is proved. Adoption into the general theory remains separate and unruled.` | No edit. `theory/claims-bindings.json` binds this span to W-015 and says no change to the theory text or to adoption status. "Unruled" is the older word. W-073's "not adopted into the theory" belongs in the register notes above, not in a rewrite of this span. | NEEDS WILL if this sentence is to be touched |
| `theory/formalization/RULES.md` line 156 | `**The circle-segment formula f** (W7) is Lean-proved for one expression at height below 1 with positive departure; the sharp Lipschitz bound in relative departure ρ ≥ 0 is also proved. Adoption into the general theory remains separate and unruled. This is a proof-status correction, not adoption of additional results. [W-015]` | No edit. This is CL-205's statement (CLAIMS line 205). Same reason. | NEEDS WILL if this sentence is to be touched |
| `theory/CLAIMS.jsonl` line 207, CL-207 | Statement: `The circle-segment formula is proved for one expression at height below 1 with positive departure, and its sharp Lipschitz bound in relative departure ρ ≥ 0 is proved. Adoption into the general theory remains separate and unruled.` | Statement unchanged. An addendum may quote the W-073 verbatim. A rewrite of "unruled" is not proposed. | VERBATIM for the addendum; NEEDS WILL for a rewrite |

`SIGNATURE.md` does not mention these nine. No change. `theory/proofs/claim-map.json` and `theory/proofs/CLAIM-MAP.md` also have no `W-073`. TC-026 left `claim-map.json` unedited so the committed-map pin would not move. Same recommendation here. The register notes are the notes W-073 asked for.

## W-038

### Verbatim

W-038, `theory/APPROVALS.jsonl` line 73, `verbatim`:

```text
No
```

The binding, already carried, says: "a reading belongs to its stretch and is never added to another; no additivity requirement on readings." It also said no carrier change was required, because nothing in the carriers asserted or denied additivity, and that a one-line note, if wanted, would go under a change record. TC-029 wrote that note. It is line 140, quoted in the premise check. `THEORY.md`, `SIGNATURE.md` and `RULES.md` still have no `additiv` and no "belongs to its stretch". That silence matches the binding. No new sentence is proposed in them.

### What is still stale

The sentence has no register row. A search of `statement` fields in `theory/CLAIMS.jsonl` finds no "belongs to its stretch" and no "additiv".

| Location | Current wording | Proposed wording | Flag |
|---|---|---|---|
| `theory/CURRENT-POSITION.md` line 140 | `A reading belongs to its stretch and is never added to another; there is no additivity requirement on readings (Will: "No"). [W-038]` | No change. Already applied by TC-029. | already carried; the only typed word is `No` |
| `theory/CLAIMS.jsonl` line 10, CL-010 | Statement: `The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step. Moments are not a fourth axis.` Carriers include `CURRENT-POSITION.md` lines `[140, 140]` as well as `[33, 33]`. | Line 33 is still that sentence. Line 140 is now the W-038 sentence. TC-029 emptied the old duplicate at 140 and put W-038 there, and it did not edit this row. Drop the `[140, 140]` span. That is a pointer correction, not a new sentence. | no new wording |
| A new register row whose statement is the line-140 sentence | There is no such row. |  | NEEDS WILL |

The line-140 sentence was authorised by W-067 as TC-029 wrote it. Indexing it would copy the head's sentence, not Will's "No". This draft does not make that copy.

## W-050

### Verbatim

W-050, `theory/APPROVALS.jsonl` line 85, `verbatim`:

```text
The second
```

The binding's first sentence, already on line 275, is "The theory itself does not say how cells move." The binding also said "No motion rule enters CURRENT-POSITION, RULES or CLAIMS." W-067 later put the silence sentence into `CURRENT-POSITION.md` only. `RULES.md` and `SIGNATURE.md` still state no cell-motion law. `RULES.md` line 34 names internal motion as a hypothesis. That is a different item. No motion rule is proposed for `RULES.md`, `SIGNATURE.md` or `CLAIMS.jsonl`.

Two other lines already point at the ruling, without the full sentence:

- `theory/CURRENT-POSITION.md` line 35, at the end: `Nothing here says how cells move (W-050) or whether agents persist across moments.`
- `theory/THEORY.md` line 59, at the end: `Nothing here selects a law of motion (W-050).`

### What is still stale

| Location | Current wording | Proposed wording | Flag |
|---|---|---|---|
| `theory/CURRENT-POSITION.md` line 275 | `The theory itself does not say how cells move. That cells move down the slope of the extra room around the cone is a hypothesis under test, not a claim of the theory (Will: "The second"). [W-050]` | No change. Already applied by TC-029. | already carried; the only typed word is `The second` |
| `theory/CLAIMS.jsonl` line 198, CL-198 | Statement: `The geometric state space surrounds the cone and the configuration's expressions, stays between base and apex levels, and has finite volume. Its drawing rule stays open (§12); configuration-dependence is retained.` Carrier line and approval carrier both say `CURRENT-POSITION.md` line 275. | That statement is now line 283, not line 275. Line 275 is the W-050 sentence. TC-029's consequences section listed this pointer (old 275, then 283) and left the re-pointing for tracker #48. This proposal does not take that pass. It records the collision: the register does not carry W-050, and CL-198 still names the line W-050 occupies. | no new wording; re-pointing was already deferred |
| A new register row for the line-275 sentence | There is no such row. |  | NEEDS WILL |

## What this draft does not do

It does not adopt a measurement, an actor unit, an aggregation, or a relation between activation and shape. W-082's binding says none of those is approved. It does not recheck the nine proofs. It does not rewrite a sentence whose exact words are bound (the W-015 span, CL-038, CL-039, CL-205, CL-207). It does not assign a TC number or edit `theory/changes/README.md`. Applying any VERBATIM note is a later change record, and for W-082 and W-083 that record still waits on Will's word.
