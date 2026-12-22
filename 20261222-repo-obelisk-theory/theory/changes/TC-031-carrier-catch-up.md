# TC-031 Carrier catch-up: activation wording, nine proof notes, two register pointers

```text
id: TC-031
status: applied
from: [TC-020, TC-027, TC-029, TC-030]
touches: [CURRENT-POSITION.md line 110, formalization/SIGNATURE.md Σ-F18, CLAIMS.jsonl CL-038 CL-039 CL-207 CL-010 and the nine claim-map notes]
level: core
ruling: W-082, W-083 and W-073, verbatim fields in theory/APPROVALS.jsonl; W-038 "No" and W-050 "The second" already carried by TC-029
```

Applied 2026-11-09 from `research/proposals/carrier-catch-up-2026-11-09.md`, read at `260eebb`. No tracker issue was opened. `claims_register.py build` was not run. No pin was moved.

> **Note, 2026-11-11 (agent-written; Claude Code session `e13cf057`, tracker #148; a note only, the record's status is unchanged).** A retroactive issue is drafted for this record as tracker #155 (owner Will): the change is on `main` (commit `b296db0`), and no word of his authorising its application has been found, as the correction of 2026-11-10 further down this file already says.

> **Note, 2026-11-13 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #212, #155; a note only, the record's status is unchanged).** Will kept the notes. The head session asked him (item 9 of its list, its wording): "**Notes added on 9 November:** dated notes quoting your activation words were added to nine proof records without a recorded word from you. Keep them, or take them out? *My pick: keep them; they quote you exactly.*" His pasted answer of 2026-11-13 accepts that pick (ledger `research/history/decisions.jsonl` `dec-20261113-answers-to-the-list-pasted`, row 472; a paste, read as his direction). So the notes this record added stay as they are. The question's description mixed two kinds: in this record the nine proof-record notes quote his W-073 words ("Record all nine as proved under their stated assumptions, but not adopted into the theory."), and his activation words (W-082, W-083) are the notes beside the activation sentence of `theory/CURRENT-POSITION.md` (now line 112) and beside Σ-F18 in `formalization/SIGNATURE.md`. Neither kind is taken out. Whether his answer also settles the first part of tracker #155 (the activation notes) is the head's reading to make (TC-042, "What stays open").

The draft said it does not open a TC-031 file and does not edit `theory/changes/README.md`. This application opens the file, because the instruction was to write the change record in the TC-026 / TC-027 form so the register stays a live carrier (W-070, "Keep it"). One record covers the draft's four rulings. The index row is in the README, because a TC file that is missing from the index fails `claims_register.py check`. That index edit is the one step the draft had ruled out.

Old sentences stay. Dated notes and register addenda are appended. No statement in `theory/CLAIMS.jsonl` was rewritten.

## Will's words

Copied from the `verbatim` fields of `theory/APPROVALS.jsonl`. Nothing in these three blocks was reworded.

W-082:

```text
what i quite literally mean is how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system, recognized as being a guiding reference for co-actors withing the same system. like for example a terrorist in america recognizes the ideal of liberty as something important and a driver of system dynamics, even if the terrorist vehemently opposes "liberty" and disavows it. still terrorist have extremely high activation with respect to the A

in other words it is about a cell or agent's friction against or contribution towards the salience of the A. low activation = something like apathy towards the A or not ever considering it in within-system engagement, (sloppy wording but u get it)

yes. whatever reason u didnt already know this, now u do and make damn sure it is never forgotten again in this project. stupid for me to hav to repeat myself on something that was an original insight
```

W-083:

```text
remember we're not necessarily talking about social systems here. nothing in the theory requires human domain
```

W-073:

```text
Record all nine as proved under their stated assumptions, but not adopted into the theory. Use the existing proof records to retain each result's exact statement, assumptions, source version and verification evidence. Don't imply they've been rechecked under the proof changes currently running. Any later proposal to incorporate one into the theory can come separately, one at a time.
```

W-038 is the single word `No`. W-050 is the two words `The second`. Both are already on `theory/CURRENT-POSITION.md` (lines 140 and 275), written there by TC-029. They are not written again.

## What was written

On a carrier line, each line break inside W-082 is a space, so the blank line between its paragraphs is two spaces. The line numbers after line 110 do not move. The same one-line note is used in both places below. It is the two verbatims and a dated label on each. It does not contain a new sentence about what activation means.

` **Note 2026-11-09 (TC-031, W-082):** ` then W-082 in that one-line form, then ` **Note 2026-11-09 (TC-031, W-083):** ` then W-083.

| place | what happened |
|---|---|
| `theory/CURRENT-POSITION.md` line 110 | The sentence that begins "The earlier approved explanation is" stays, including its closing bracket. The note is appended after that bracket. There is no new trailing approval tag. |
| `theory/CURRENT-POSITION.md` line 108 | No second copy. W-019 and W-027 stay as they stand. |
| `theory/formalization/SIGNATURE.md` line 87, Σ-F18, meaning cell | The clause "Activation is what L2 is measuring (W-019) and L2 is a degree (W-027); activation is its magnitude." stays. The same note is appended inside that cell. The basis cell is untouched. |
| `theory/CLAIMS.jsonl` CL-038 | Statement stays `activation is what L2 is measuring.` An `addendum` was added inside the existing `tc_note`. Its `text` is W-082, a blank line, then W-083, and no other words. |
| `theory/CLAIMS.jsonl` CL-039 | Statement stays the line-110 sentence without this note. An `addendum` was added inside the existing `tc_applied`, with the same text as CL-038. |
| Nine claim-map rows | `circle-segment`, `lipschitz`, `rel-departure`, `rel-departure-recovery`, `boundary`, `arrangement`, `aperture`, `diminishing-returns`, `finite-sandwich`. Each `note` keeps its old sentence. W-073's verbatim is appended after one space. Statements, status `unapproved`, and `claim_map_status` `proved` stay. |
| `theory/CLAIMS.jsonl` CL-207 | Statement stays, including "unruled". An `addendum` inside `tc_applied` has W-073's verbatim as its `text` and no other words. |
| `theory/CLAIMS.jsonl` CL-010 | The carrier span `[140, 140]` is removed. The span `[33, 33]` stays. The statement is unchanged. Line 140 is the W-038 sentence, not the moments sentence. |

No register row was given a new statement. CL-038's addendum sits inside `tc_note` because that row already had a hand note. CL-039 and CL-207 already had `tc_applied`, so the new note is an `addendum` on that object, as TC-027 did for a later note on an existing one. No tracker number is stored on the addenda.

## Left blank

These are the places the draft marks NEEDS WILL. No wording was supplied for any of them.

The short gloss is empty. W-082's `confirmed_formulation` has an assistant sentence, "The opposite of activation here is apathy, not opposition." That sentence is not Will's typed words. It was not copied into a carrier, and nothing was written in its place. His typed words already include "low activation = something like apathy towards the A", inside the W-082 verbatim above. A gloss in the shape of the assistant sentence is still waiting on him:

```text

```

That empty gloss is the replacement the draft leaves for each of these, if someone later wants a short sentence instead of the verbatim, or a rewrite of the statement:

- `theory/CURRENT-POSITION.md` line 110, if the older explanation is to be replaced by a new current sentence
- `theory/formalization/SIGNATURE.md` Σ-F18, if a short gloss is to stand in place of the verbatims
- CL-038, if the statement `activation is what L2 is measuring.` is itself to be rewritten
- CL-039, if its statement is itself to be rewritten

Also left blank, with no sentence invented:

- `theory/formalization/ONTOLOGY.json` `L2.plain` (a new plain sentence is not in the ruling)
- `theory/formalization/ONTOLOGY.json` `cell_rulings_2026_10_22.scope` (a sentence that takes D12 off the open list is not his wording; appending the verbatims would not, by itself, remove the word D12, and this file was not edited — see the next section)
- `theory/formalization/GAPS.md` line 290 (the 2026-10 bullet that says L2 is how much content is expressed; rewriting it is not proposed)
- `package/viewer/index.html` line 7
- `package/viewer/baseline/obelisk.html` line 57
- `package/src/obelisk/worlds/sorting.py` lines 181–183
- `theory/CURRENT-POSITION.md` line 102, if "Adoption into the general theory remains separate and unruled." is to be touched
- `theory/formalization/RULES.md` line 156, the same "unruled" sentence
- CL-207, if "unruled" in the statement is to be rewritten (the addendum quotes W-073; the statement does not change)
- a new register row whose statement would be the line-140 sentence (that sentence is the head's, authorised by W-067 as TC-029 wrote it; Will's typed word is only `No`)
- a new register row for the line-275 sentence (Will's typed words are only `The second`)

Nothing here adopts a measurement, an actor unit, an aggregation, or a relation between activation and shape.

## Not edited, though the draft marks them VERBATIM

The draft's "Same wording elsewhere" table says to append the two verbatims at these places. They were not edited. The application instruction's hard stop names `theory/CURRENT-POSITION.md`, `theory/CLAIMS.jsonl`, `theory/formalization/SIGNATURE.md`, the software files in the superseded-gloss rows, and the change record. These five are outside that list. They are flagged here rather than guessed into scope.

- `theory/THEORY.md` line 146
- `theory/formalization/TRACE.md` line 35
- `theory/formalization/ONTOLOGY.json` `L2.status_note`
- `theory/CONNECTED-RESEARCH.md` line 23
- `theory/formalization/GAPS.md` line 151 (append after the TC-027 note; do not rewrite the 2026-10-11 answer)

Historical copies (`theory/history/`, `theory/current-source/`, `theory/proofs/upstream/`, `origin/`) stay as history. `theory/formalization/RULES.md` has no activation sentence of this kind; its D12 is a different item. `theory/proofs/claim-map.json` and `theory/proofs/CLAIM-MAP.md` were not edited, so the committed-map pin does not move for this reason. `theory/current.md` and `theory/decisions.md` already record W-082 and W-083; they are not the carriers this record writes.

`CURRENT-POSITION.md` line 231 ("The general framework is not restricted to human or social systems.") stays. It does not cite W-083. Line 273's summary of the 2026-10-22 cell rulings stays. `THEORY.md` line 166 stays.

## W-038 and W-050

Line 140 and line 275 were left as TC-029 wrote them.

CL-198 still names `theory/CURRENT-POSITION.md` line 275, in both `carriers` and `approval.carrier`. Line 275 is the sentence TC-029 wrote for W-050. The only words he typed for it are `The second`. The geometric sentence CL-198 states is line 283. The draft records that collision and does not re-point the row. This application does not re-point it either. The separate drift the instruction names, the register citing lines 273–281 where the sentences now sit at 281–289, was not re-pinned.

No new row was added for either sentence.

This record does not decide whether TC-030 has landed. TC-030's status is `ruled`. W-073's notes were absent either way, and they are the notes appended above. The nine proofs were not rechecked. `records/runs/20261029-nine-results/RECORD.md` is the record those notes point at, and it was not rewritten.

## Consequences

| ruling | consequence | where |
|---|---|---|
| W-082, W-083 | the two verbatims sit on the activation sentence and on Σ-F18; CL-038 and CL-039 keep their statements and gain the same text as an addendum; the short gloss is empty | CURRENT-POSITION.md 110; SIGNATURE.md Σ-F18; CLAIMS CL-038, CL-039 |
| W-073 | each of the nine rows carries his words after its old note; CL-207 carries them as an addendum; "unruled" stays in the two carrier sentences and in CL-207's statement | CLAIMS.jsonl, the nine ids and CL-207 |
| W-038 | no new sentence; CL-010 no longer points at line 140 | CLAIMS CL-010 |
| W-050 | no new sentence; CL-198 still points at line 275, which is now the sentence TC-029 wrote for this ruling | recorded here; the row was not edited |
| W-070 | the rows this record touches have their notes brought up to date by hand; the pins were not moved, and the builder was not run | this file; CLAIMS.jsonl |

## Verification boundary

Nothing was committed. **Correction 2026-11-10 (agent-written, head session 346801cb):** this sentence was true when written and is not true now. The change was committed as `b296db0` on 2026-11-09. A read of the Letta transcripts on 2026-11-10 found no word of Will's authorizing the application or the commit; Cursor's records were not read. Whether TC-031 stands as applied is Will's to say. `python3 .github/scripts/claims_register.py build` was not run, and no in-memory rebuild was run. The pins in `.github/scripts/test_claims_register.py`, `.github/scripts/check_all.py` and `.github/scripts/research_contract.current-edition.json` were not changed.

What those checks will see, and what this record does not repair:

- The register file's sha256 changes, because thirteen lines of `theory/CLAIMS.jsonl` changed. `KNOWN_REGISTER_SHA256` will not match.
- Line 110 now contains `W-082` and `W-083`. A later rebuild treats a line with those tags as a dated note and refuses to mint a row from it. CL-039's statement will no longer be the text of that line, so the statement snapshot moves. Appending the note without a trailing `[W-082]` is deliberate: the register reads a trailing bracket as the line's approval.
- This file is a new Markdown path under `theory/changes/`. The checked-document pin moves when that set changes. It was not re-pinned.
- `theory/proofs/claim-map.json` was not edited.

A passing check would adopt nothing. Will's words above are approved, not ratified. The empty gloss is not approved, because he has not typed it.
