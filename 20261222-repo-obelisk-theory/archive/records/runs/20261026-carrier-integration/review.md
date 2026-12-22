# Review: carrier integration (tracker #38)

Reviewer starscream, 2026-10-26. Owner alpha-trion; the head wrote the `theory/changes/README.md` index row and the `theory/formalization/LEAN.md` line.

**Commit reviewed:** `8520c7aadfc12af5481421904dcfde994d083c04` ("Carriers (#38): TC-021, …") on `claude/obelisk-head-handover-a8d468`. Its parent is `ef17e3c`. The branch moved to `9900b07` (#33) while I was reviewing. `git diff 8520c7a 9900b07` touches none of the files under review.

**Verdict: pass with changes (5 findings).** The two register edits are correct and minimal. Each is a pure deletion warranted by a ruling on record, and the reach is rightly kept. The #20 note is append-only and stays within W-030's recorded scope. The register check reproduces as the owner reported. What needs fixing is the record of the head's LEAN.md edit, the question for Will, and the precision of two statements.

## What I reproduced

- **Register diff (parsed as JSON, `ef17e3c` against `8520c7a`).** Exactly three lines differ (12, 166, 216); the other 282 are byte-identical. In each of the three, `statement` is the old statement with words removed and nothing added:
  - CL-012 drops " The theory names no smallest unit of content."
  - CL-166 and `exterior-links` drop "hull, " and change "The" to "The shadow".
  - `revised_from` equals the old statement exactly. The new keys are appended after the existing keys. The CL-012 statement is still a substring of its S48 approval quote. The file's sha256 matches the value given in RESULTS.md (`d48cc67c…`).
- **Register check (`python3 .github/scripts/claims_register.py check`), run on clean `git archive` snapshots.**
  - `ef17e3c`: four errors, exit 1 (week-facts binding, two `../experiments/register` "missing index", "CLAIMS.jsonl is stale").
  - `8520c7a`: the same four, exit 1.
  - `8520c7a` with `theory/changes/README.md` reverted to `ef17e3c`: those four plus "TC-021 missing from index". So the index row removes the fifth, as the owner said.
  - At today's tip `9900b07` the week-facts error is gone (three errors). That is #33's commit, not this one.
- **What `build` would do.** I imported the script and called `build(root, previous)` at `8520c7a` without writing anything. See F4.
- **Rulings.** I read W-018, W-021, W-028, W-030 and W-031 in `APPROVALS.jsonl`; TC-020 lines 55, 74, 85, 101–106 and 118; RULES E3 line 139; CURRENT-POSITION lines 37, 100 and 271; CL-035's `tc_note`; RECORD-PROPOSAL item 6 (line 78) and its "Net for D6" (line 227); GAPS G11 and Q20c; Lean `Reach`, `reachFun`, `reach_not_domResp` (Interior.lean 1175–1270); and `package/src/obelisk/regions.py` (the sweep is `[A,p] + C`, which is not the reach `p + C`).

## Checks requested

1. **Edits are minimal and warranted (pass).**
   - CL-012. Before: "Agents may contain smaller agents. The theory names no smallest unit of content." After: "Agents may contain smaller agents." Authority: W-018, "it's "cells" and those are the fundamental units." TC-020 line 85 records G27/Q10b as "reversed".
   - CL-166 and `exterior-links`. Before: "The hull, shadow and reach rules are **candidates**." After: "The shadow and reach rules are **candidates**." Authority: W-028, "no i don't believe so" (to: should the space bridged between two cells on opposite sides count as gap?).
   - Dropping the hull matches how the record already reads W-028 elsewhere: CL-035's `tc_note` ("The hull is no longer an L3 candidate (D16, W-028)"), RULES E3 line 139, and CURRENT-POSITION lines 100 and 271.
   - **Keeping the reach is right.** Nothing Will said removes it. The lists that leave it out are all recorder or research text: W-028's `scope` ("Every remaining candidate (shadow, sector, Minkowski, fin)"), TC-020 D6, the TC-020 notes in RULES E3 and CURRENT-POSITION 271, and RECORD-PROPOSAL line 227. `reach_not_domResp` is a fact about the condition, not a ruling on candidacy. The reach is `p + C`; it is not the sweep and it bridges nothing, so W-028's reason does not apply to it.
   - Keeping "e.g. the hull or shadow rule" is right, because `hull_domResp` still holds.
2. **TC-021 format and rulings claimed (pass, except F1).** The header follows TC-020's form. `ruling: none new; applies …` is honest. Status `applied` is a listed status. The Will quotes match APPROVALS verbatim. TC-021 claims no ruling it lacks.
3. **#20 note (pass, with F5).** Verified append-only: the diff adds two lines and nothing else. The note is dated and cites tracker #38. It labels W-030's scope text as "recorded scope", separate from Will's "okay agreed". It quotes the scope exactly and uses F6's erratum wording. It leaves §1 and W2 as written. One check on the brief's wording: the owner's correction that the #31 removal was review **F6** (`research-packet-review/review.md` line 128), with **D1** being the EVIDENCE flag, is right.
4. **Register check (confirmed).** See above.
5. **`build` warning (correct, but understated).** See F4.
6. **Plain-words question.** Not clean. See F2.
7. **Adversarial: S54.** I tried to read TC-021 as choosing a drawing on its merits and could not. The hull leaves on Will's W-028 answer, not on its merits. No rule is ranked, added or selected, and "No drawing rule is selected" is kept. The residual risk is in F3: someone reading the register alone could take "The shadow and reach rules are candidates" as the whole field.

## Findings (ranked)

**F1 (required, medium). The committed LEAN.md edit is not recorded in TC-021, and it departs from the convention TC-021 states.**

- The index row says TC-021 touches `formalization/LEAN.md`, but TC-021's header `touches:` does not list it.
- TC-021's body still says that LEAN.md line 225 "is stale … listed for the head", and its Verification boundary says "Register text only". RESULTS.md "Needed from the head" items 1 and 3 still read as open, although the same commit did both.
- The LEAN.md change itself has three problems:
  - It overwrites the line. The superseded words ("hull, shadow and reach are candidates, not selected") are gone and the change is undated. RESULTS.md recommended "a dated note in the TC-020 style", and TC-021 cites the practice of keeping superseded sentences as history; LEAN.md itself follows that practice (lines 53–69: "withdrawn by TC-020 on 2026-10-22").
  - It adds wording ("stays as the witness rule") although TC-021 says "No wording is added". W-028's scope says "the T29–T31 witness".
  - It credits the removal to "(W-028, TC-021)". The removal was recorded by TC-020; TC-021 only applies it.
- **Fix:** add LEAN.md to TC-021's `touches:` and to its edits table with the before and after. Make the line a dated note that keeps the old words, for example "… hull, shadow and reach are candidates, not selected. **2026-10-22 (TC-020, W-028):** the hull is no longer a candidate for the rule L3 is built on; it stays as the T29–T31 witness." Mark the two head items in RESULTS.md as done in `8520c7a`.

**F2 (required, medium). The question for Will (RESULTS.md item 4) misframes one item, quotes words without a source, and uses labels he did not make up.**

- (a) **The cylinder.** Will proposed it as a fixed boundary for measuring the room, not as a way of drawing the region. His words were "the circumference of the cone base should be a cyllindrical boundary that extends up the height of the apex". GAPS G11 records it as the first candidate normalization, and his later words were "the cylinder itself is a chosen cutoff" (GAPS Q20c). The "cylinder drawing" in the claim-map is a research construction. Asking whether "his cylinder" is still in play as a way of drawing invites a ruling on something he did not propose. Quote his words and say what he offered it as.
- (b) **The bell and "penrosing it".** Neither has a primary source anywhere in git. `git log --all -S'penrosing'` finds only RECORD-PROPOSAL line 78, and that line does not attribute "penrosing it" to Will. Putting it to Will in quotation marks presents it as his words. Find the 2026-10-18 and 2026-10-19 messages, or say "a record from 2026-10-19 mentions …".
- (c) **Labels.** "the sector", "the sweep", "the fin", "the reach" and "the 2026-10-22 list" are agents' labels. Will's own words include "tent". Give each a one-line picture, for example "a cell's own cone straight down to the floor, not joined to the main cone" for the reach.
- (d) **Optional context, labelled as research rather than decision.** The reach never meets the condition the inside–outside results need (Lean). Research found that a cylinder drawing fails the zero condition (RECORD-PROPOSAL line 227).

**F3 (advisory, low). The register is still out of step on the same ruling in rows outside this brief.** TC-021 lists these for the head:

- CL-035's approved statement ends "The hull and shadow rules remain candidates." That is the same defect CL-012 had before this commit: a `tc_note` exists, but the statement is stale.
- CL-168 ("Hull and shadow qualify; reach does not"; T27, which TC-020 says fails as a claim for cells) has no note at all. Neither do CL-170 to CL-172.

The title "Register rows follow the cell and hull rulings" is accurate only for the three rows edited. The register (shadow and reach) and CURRENT-POSITION line 271 (the TC-020 note: "shadow, sector, Minkowski and fin remain") now name different candidate sets. That disagreement is exactly what the Will question is for, but TC-021's "Not changed" should cite CURRENT-POSITION 271 as well as TC-020's enumeration, because 271 is carrier text. Suggest a follow-up item for CL-035, CL-168 and CL-170 to CL-172.

**F4 (required, low). TC-021's Verification boundary misdescribes what `build` would do, and the real effect is worse.** It says a build "would drop the `revised_from`, `carrier_note` and `tc_applied` fields of these rows along with every `tc_note`". I simulated the build at `8520c7a` without writing. Its output has 314 rows against 285 on file, and 62 rows differ:

- CL-012 and CL-166 keep their fields but are set to `retired` ("no longer present in the carriers or records").
- New **approved** rows are minted from the carrier lines. CL-214 is approved under **W-018**, with the full CURRENT-POSITION line 37, so it includes the reversed sentence. CL-231 is approved under INTERIOR and includes "The hull, shadow and reach rules are **candidates**".
- `exterior-links` reverts to the hull wording and loses `revised_from` and `tc_applied`.
- 8 of 19 `tc_note`s are lost (CL-005, CL-022, CL-038, CL-097, CL-162, CL-163, CL-180, CL-188), not all of them.

The owner's advice not to run `build` is correct. The record should say what actually happens: build re-mints the superseded sentences as approved rows, and one of them is approved under W-018, the ruling that reversed it.

**F5 (advisory, low). The #20 note drops a qualifier.** It says "Under gradient speed a cell reaches the surface in finite time" without W2's tag "[proved for the tent; computed for all three]". Add "(proved for the tent, computed for all three)".

## What I did not check

- **The tracker.** I have no tracker access in this session. I did not confirm issue #38's body or its comments.
- **Lean and tests.** No Lean file changed, so I ran no Lean build and no axiom report; LEAN.md is prose. I did not run `pytest`, because no package file changed.
- **Readings and sources.** I treated TC-020's readings of W-018 and W-028 as binding and did not re-derive them. I did not search Discord or Hermes for the bell or "penrosing it" beyond git (all branches) and `.arkenos`/`.optimus`, which found nothing.
- **The proposed claim-map wording** in RESULTS.md. I read it and did not review it. That file belongs to #33.
- **Key order in `CLAIMS.jsonl`.** The register renderer may impose its own; I did not test whether the hand-appended key order would survive a render.

## Recheck (2026-10-26)

Reviewer starscream. **Commit rechecked: `82eb724`** ("Carriers (#38): review errata 1-5 applied (owner)"). I limited the recheck to the #38 files in `git diff 71cd35d 82eb724`. That range also contains #5 and #34 commits, which I did not look at. Owner's account: `errata-applied.md`.

**What I reproduced, on a clean `git archive` of `82eb724`:**

- **Register check.** Exit 1 with three errors: two `../experiments/register` "missing index", and "CLAIMS.jsonl is stale". None of them comes from #38. This matches `register-check-after-errata.txt`.
- **`simbuild.py`.** I reran it on that snapshot (`python3 -I`). Its output is byte-identical to `simbuild-output.txt`.
- **Register diff.** `CLAIMS.jsonl` changes only line 35 (CL-035), and `revised_from` equals the old statement exactly.

**Verdict on the recheck: pass with changes (2 findings).**

| finding | status |
|---|---|
| F1 LEAN.md edit unrecorded and off-convention | **Resolved.** The old words of line 225 are restored and followed by a dated parenthetical. The note credits TC-020 and W-028 and names TC-021 as the application, and it uses W-028's scope wording ("T29–T31 witness"). TC-021's `touches:`, its edits table, its history note and its verification boundary all record the change, and the index row matches. |
| F2 question for Will | **Partly resolved; new problem (R1).** The cylinder is dropped, with Will's own words and what he offered it as. The bell and "penrosing it" are dropped, with the search recorded. The agent labels are replaced by descriptions, and Will's quoted answer is exact. But one description is factually wrong (R1), and one is imprecise (R2). |
| F3 register out of step on W-028 | **Resolved.** CL-035's last sentence changes from "The hull and shadow rules remain candidates." to "The shadow rule remains a candidate." The approved sentence entails the new one. The singular agreement is the only change that is not a deletion, and it is disclosed in TC-021 and in the row's `tc_applied`. CL-168 and CL-170 to CL-172 are listed for the head. TC-021 and RESULTS now cite CURRENT-POSITION line 271 for the disagreement between the candidate lists. |
| F4 build warning | **Resolved.** The boundary text now states the real outcome: CL-012, CL-035 and CL-166 retired, and CL-214 (W-018), CL-220 (W-028) and CL-231 (INTERIOR) minted with the superseded sentences. `exterior-links` reverts, and 8 of 19 notes are lost. I reproduced all of it. |
| F5 #20 qualifier | **Resolved.** The note now carries W2's tag "(proved for the tent, computed for all three; W2's tag)". Against `ef17e3c` the packet still has additions only. |

**R1 (required). The description of the fourth drawing (the fin) is reversed.**

- The question says: "a thin wedge running from the cell back to the cone's surface, narrow at the surface and widening around the axis toward the cell".
- The definition, in `records/runs/20261022-what-occupies/evidence/envelope-rules-characterization.md` §4.6, is F(p) = {q : π/4 ≤ u_q ≤ θ_p, |φ_q − φ_p| ≤ ψ(θ_p) − ψ(u_q), …}, with ψ increasing and ψ(π/4) = 0.
- So the angular width around the axis is largest at the cone's surface (u = π/4, where the width is ψ(θ_p)). It shrinks to zero in the cell's own direction (u = θ_p). The fin is broad where it meets the cone and tapers to the cell, like a fin on a body.
- Will would be ruling on a picture of a different shape. Reverse the sentence, for example: "a thin fin standing out from the cone toward the cell, broad where it meets the cone's surface and tapering to the cell, cut off below at a depth set by the cell's height".

**R2 (advisory).**

- **(a) The straight-down cone.** "set beside the main cone and not joined to it" is wrong for many cells. A cell at distance 1.2 from the axis and height 0.5 has a floor disc from 0.7 to 1.7, which overlaps the main cone's base. What is true is that it does not fill the space between itself and the main cone, or between cells. Suggest "added on its own: it does not fill the space between it and the main cone or other cells".
- **(b) The context bullets.** They use "#10" and "the earlier straight-line test", and "the inside-and-outside results" is close to jargon. If the context goes to Will with the question, reword these in plain terms.
- **(c) `errata-applied.md`.** It says "Nothing here is committed", but it is committed in `82eb724`.

**Not rechecked:** everything outside the #38 diff; the sector and sweep descriptions (I checked them against `regions.py`'s docstring only, not against the code); the tracker (no access here).
