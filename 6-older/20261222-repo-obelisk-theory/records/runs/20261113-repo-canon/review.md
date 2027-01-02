# Review: the repo canon (CANON, INCONSISTENCIES, DECISIONS)

Tracker #215. Independent review by starscream, 2026-11-13 (agent-written). I am not an author of these files.

**Version reviewed.** Commit `a67f7663` on `claude/repo-canon-7d3f4b`. The three files and IMPLICATIONS.md in the worktree are byte-identical to that commit. The untracked `HANDOFF-HEAD.md` and `RESULTS.md` were not reviewed. Pins checked: `main` = `98cc235a`. The Head branch is cited at `78c6c978`; its tip is now `354d14ed`, which adds only `records/runs/20261113-stable-refs/review.md`. The approved text, the ledger and the approvals file are identical at both commits, so the pin holds.

**Verdict: pass with changes.** CANON's statuses mostly hold, and every quotation of Will's checks out word for word. Decision 1 can go to him as worded once finding 2 is corrected in the supporting text. Decision 2 must not go to him as drafted (finding 1). Decision 3 should not go to him at all as worded (finding 3).

## How I checked

- **Quotations.** I extracted every double-quoted string of 12 characters or more in the three files (356 in all). A script matched each one against the approvals verbatims and full rows, the quotes and evidence quotes of every ledger row, and CP and CP-H. Every quotation attributed to Will was found in the row or key cited. Only the ones listed under findings 2 and 8 needed comment. Routes were checked against each row's `quote_verified` field, its statement and its source.
- **"L1" search.** Every ledger row whose text contains `\bL1\b` was searched. There are five: 330, 338, 346, 347 and 472.
- **Line references.** CP and CP-H line references were read line by line from `git show 98cc235a:` and `git show 78c6c978:`.
- **Lean.** I grepped every theorem and module named, on both trees. I computed the transitive import closure of `Obelisk.lean` on both trees: 55 modules on `main`, 54 on the Head branch, and the only difference is `ConeDynamics`. I read the statements of `place_isLeast`, `apex_fibre`, `cone_eq_K_one`, `dual_K_eq_self_iff`, `arms_equal_iff_slope_one`, `selfDual_iff`, `law_iff_cylinder` and `Cells.place`, and `StateLaw.lean:66-79` on both trees. I did not build anything.
- **Register and records.** Claims-register counts: 351 rows on `main` (192 approved, 114 unapproved, 45 retired) and 375 on the Head branch. Candidate-record headers: 39 `open`, 46 `proved`. Both match the files.
- **Derivation.** I re-derived IMPLICATIONS 1.2 by hand.

## Findings, ranked

### 1. High: Decision 2's pick changes more than it says, and its Lean consequence contradicts W-101. Must fix before Decision 2 is put.

`DECISIONS.md:56-80`. The question (`:42`) asks only whether to reword five sentences, and `:60-66` presents the drafts as changing nothing else. Several things contradict that.

- **(a) A ruling of his is closed with no question about it.** CP 61 opens with W-017's own words, "we're ditching the fixity of the height when measuring the departure ray." The draft rewrites only the next sentence (`:62`). The consequences table then says "W-017 ... stays as history" and "W-017 and W-024 to W-026 closed in the register" (`:72-73`). W-090's binding says W-017 is "Not withdrawn, and listed for reconciliation (REGISTER.md R-13)", and so does INCONSISTENCIES A3 (`:13`). A yes to "reword five sentences" would close his W-017, and his "A." answer of ledger 148, without either being put to him. **Fix:** name W-017 (in plain words) and the "A." answer in the question, or take them out of what the pick closes.
- **(b) The CP 25 draft drops a clause.** "one point per moment at which it is present" becomes "it is the same point at every moment" (`:60`). That drops "at which it is present". CP 108 keeps open "Whether a cell with activation 0 is present in the configuration is open (D13)", and CP 281 keeps open "the presence of an activation-0 cell". The draft would quietly make every cell present at every moment. **Fix:** keep "at which it is present", or state the D13 consequence.
- **(c) The CP 283 draft changes his W-050 sentence.** It adds "yet" and "no law is adopted" (`:64`). That changes the meaning of the sentence tagged to his W-050, in order to answer INCONSISTENCIES A7, which is a separate matter. **Fix:** say so in the question, or leave it out of this decision.
- **(d) CP 35 has a second motion clause the draft misses.** CP 35 also says "Nothing here says how cells move (W-050)" (CP 35, after the W-054 sentence). So "five sentences" undercounts. **Fix:** add the clause to the table.
- **(e) The Lean consequence contradicts W-101.** `:75` says "`FixedCells` becomes the reading". INCONSISTENCIES E7 (`:113`) says `FixedCells` "reads it literally". The literal reading is the one his W-101 words caution against (CP-H 27: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation"). And `:78` says which coordinates are related is not settled. In the same vein, test (a) at `:80` counts ledger 186 as "pointing one way", although its first clause is a caution about the word "fixed". **Fix:** "no Lean module yet encodes the coordinate reading (E7); FixedCells is the literal reading". Count ledger 186 as a caution, not as support.
- **(f) The ripeness claim fails.** Given (a) to (e), test (c) at `:80` ("nothing in the approved text or its proved results is lost") does not hold as stated, so the ripeness claim for #138 is not met yet.

### 2. Medium-high: the positional uses of "L1" are misdescribed in all three files.

`CANON.md:88`, `INCONSISTENCIES.md:9`, `DECISIONS.md:37` say the positional use occurs "only in pasted blocks (346, 347, 472)". The rows show otherwise:

- **Ledger 347** says "L1=0 simply turns the model off without modifying state, preserving the apex exclusively for A". That is the approved switch meaning, not a positional one.
- **Ledger 346** says "The activation parameter L1 ∈ {0, 1} governs this: When L1 = 0 (system inactive), the state drops to the vacuum apex". That is a yes-or-no switch for the whole system, mixed up with activation and the apex, but not graded at places.
- **Ledger 472** is the only use of L1 graded at places ("L1 > 0 approaching 0").

The typed-use claim is verified. Rows 330, 338, 346, 347 and 472 are the only rows that mention L1. In row 330 the mention sits inside the pasted hand-off, so 338 is his only typed use. **Fix:** say the graded use is in 472 alone, and that 346 and 347 use L1 as a whole-system switch (346 mixing it with activation). Row 347 actually supports Decision 1's pick: the same pasted source used the approved meaning earlier that day.

### 3. Medium: Decision 3 should not be put as worded.

- **A label he did not coin.** The question text at `DECISIONS.md:85` says "The #203 pass proved ...". "#203" is a tracker label, which CLAUDE.md principle 4 forbids in a question to Will.
- **He has already answered it.** The pick quotes his typed answer: "a structure that proves itself and we can append ... semantics to it after the fact" (ledger 336) and "lest we sacrifice model robustness for prematurely ascribing "meaning"" (ledger 339). Putting it to him again asks him to repeat himself.
- **It conflicts with the file's own rule.** Offering adoption of a reading that would give A, the inside and the cells a meaning sits against the file's own line, "No meaning is proposed for anything he holds" (`:3`).

**Fix:** move Decision 3 to the held list, citing 336 and 339. If it is kept, remove "#203". The order argument at `:7` then becomes 1, 2, 4.

### 4. Medium: statements stronger than their evidence.

- **The reading claim.** `CANON.md:45` (table item 18) says "no application can produce a reading today". `CANON.md:208` says, more narrowly and correctly, "every window is Unsigned unless an application declares a drawing rule". CP 152 and CP 243 leave measurement to each application. **Fix:** "the theory supplies no residual measurement; a reading needs one declared by an application."
- **The arrow round the axis.** `CANON.md:295` says the arrow "fails by the shape alone". CP-H 285 says this holds "under one encoding of a medium the same in every direction round the axis (... an agent's encoding, not chosen)". IMPLICATIONS 4.3 has the same "Forced" heading. **Fix:** add the encoding condition.
- **"Prove it with math".** `DECISIONS.md:131` (H7) says his "Prove it with math" "is answered by C-079's proof within that family". The family (replies in proportion to each place's link) is itself an agent's restriction. **Fix:** "C-079 proves uniqueness within an agent-chosen family; whether that meets his demand is his to say."
- **"The only approved line".** `CANON.md:259` says the top-point line is "the only approved line whose operative wording rests on a paste alone". S34 and S44 to S52 also came from pasted attachments (their `source.attachment` is `composer-pastes/...`), and CANON itself calls S44 a "paste" (`:84`). **Fix:** qualify the claim, for example "the only line whose wording may be another assistant's and that no typed word of his approves".

### 5. Medium: work that needs his word, or a rule, routed to the Head.

W-066 lets the Head decide bookkeeping alone, but never the theory text, the rules or claim adoption. Several items cross that line.

- **A6** (`INCONSISTENCIES.md:19`) and **`CANON.md:105`.** "Head bookkeeping on his word (tag it [S49] as a consequence); not a fork" and "Not a decision for him". Tagging an approved line edits the theory text, and it credits S49 with a line he never ruled; TC-036 listed the line for his word. Either it is his (put it on the held list) or it stays untagged. It is not the Head's.
- **C2** (`:61`) against **C1** (`:59`). C2 says "Resolves: Head (carrier refresh)", while C1 routes the same kind of edit to "Head on his word (tracker #137 asks it)". RULES.md is theory of record in CLAUDE.md. Make the two consistent.
- **C4** (`:65`). "What 'approved' means for a proved result ... can be settled by the Head's reading". Marking C-079 to C-085 approved would adopt claims, which is Will's authority (principle 2). The Head can state only the reading that keeps them unapproved.
- **B14** (`:95`). "the rule itself is the Head's to state". A standing rule on what counts as his approval is a rule (W-066). The Head can record its practice, not set a rule.
- **A8** (`:23`). "Head (a provenance note)" should say the note goes in the records, not at CP 110.
- **A2** (`:11`). "falls with DECISIONS 1 if he replaces the parenthetical" contradicts `DECISIONS.md:35` ("would not settle ... 'remains' and 'moves into'"). "Moves into" turns on Decision 2.

### 6. Low-medium: L1 read through activation, and a meaning narrowed for the 45°.

- **L1 through activation.** `DECISIONS.md:37`(d) and IMPLICATIONS 2.3 read L1 through W-082 as "does A figure for the system at all", that is, "existential". The support is a remark he labelled "just philosophical musings" (ledger 339). The approved L1 is "whether that axiom is operative with respect to the mapped space" (CP 17). The pick does not need (d). **Fix:** drop it, or label it as an agent's reading that bears on nothing.
- **The 45°.** `DECISIONS.md:121` (H2) and IMPLICATIONS 1.1, cited at `CANON.md:112`, say the meaning of the 45° "reduces to why height and sideways distance share a unit". That narrows a question he holds ("Maybe Pythagorus knew"; "The sides are 45 bc the top is 90", which frames it differently). **Fix:** "the proved 45° facts presuppose a shared unit; the meaning stays open."

### 7. Low: line references.

- **The L1 lines.** `CANON.md:85` and `INCONSISTENCIES.md:9` list "CP 15, 17, 142, 144, 167, 177, 178, 181, 183". CP 178 is blank and CP 181 is the tag line `[S28; S41; S42]`. Missing are CP 176 (Inoperative: "L1 = 0 at some time in W"), CP 179 ("Windows are cut at every change of L1") and CP 31 ("Agents, L1 and L2 are not inside a single state"). **Fix:** 15, 17, 31, 142, 144, 167, 176, 177, 179, 183.
- **CP 178.** IMPLICATIONS 3.1, relied on at `CANON.md:45` and `:208`, quotes "CP 178: 'L2 or L3 evidence missing or unreadable'". That sentence is CP 177.
- **The trunk move.** `CANON.md:22` says "the trunk with 26 modules it uses". The root's header says 28 imports were added: Trunk, 26 modules previously out of the root, and ReplyConservation, which was new. The root went from 27 imports (`de2e8b1a`) to 55 (`ca5393e0`).
- **"Head".** IMPLICATIONS 4.3 labels `Trunk.Arrow` "Head", but `Trunk.lean` is identical on `main`.

All other CP and CP-H references I checked point at the sentence claimed (CP 13 to 102, 108 to 189, 193 to 291; CP-H 27, 63, 269, 275, 277 to 291).

### 8. Low: routes and omission marks.

- **Routes not recorded.** `CANON.md:138, 146, 153` mark W-017, W-020 and W-018 "typed". Their approvals rows record no route: the source gives only "Claude Code (lead session)" and a time, and TC-020 does not say either. **Fix:** "route not recorded".
- **A dropped omission marker.** `CANON.md:125` quotes ledger 474 as "I'm not making some new global rule ...". The row's verbatim begins "[omitted: an insult]". **Fix:** mark the omission.
- **W-095.** `CANON.md:244` calls W-095's sentence "Typed". Ledger 266 says "typed or reply button not distinguished by this script". It is plainly not a button label, so say that.

### 9. Low: the form of the questions.

- **Pick order.** In all four questions the pick comes after the question (`DECISIONS.md:16, 42, 85, 107`). W-065 in CLAUDE.md says "the head's pick stated first", and `:3` claims "the pick is first".
- **Jargon in Decision 2.** Its question quotes "azimuth fixity", jargon inside a quotation. Add plain words beside it.
- **Binding the Head.** `DECISIONS.md:9`, "the Head does not ask it again", reads as a worker binding the Head. Phrase it as a recommendation.

### 10. Low: prose that says more or less than the Lean.

- **`place_isLeast`.** `DECISIONS.md:94` (3a) and IMPLICATIONS 1.5 say "a table whose smallest eigenvalue is minus half its departure". The theorem's minimum is over the 2×2 is/isn't block at t = 1 − h (`blockQ`), not the full table.
- **IMPLICATIONS 1.2.** It is used at `CANON.md:259` and `DECISIONS.md:37`(b). I re-derived it: no arm lands on A, and the across arm reaches every height below A. Two corrections:
  - "every surface point at a height h₀ < 1 is met by the across arm of any place at that height" holds only for a place at that height *in the same direction*.
  - The derivation identifies the casting points of W-100's "expressionspace" with the cell domain (W-020). W-100's binding leaves "expressionspace" undefined, so the result is conditional on that identification, not "Forced" from the approved text alone. With points allowed at height 1 off the axis, the across arm would land on A.
- **"Cannot state".** "The Lean cannot state a graded L1" (`DECISIONS.md:37`(c), IMPLICATIONS 2.3) should read "`StateLaw`'s `L1` is `Bool`; no module defines a graded L1".

## What holds (checked, no finding)

- **Lean names.** Every named theorem and module exists with that name:
  - `Trunk.{trunk_shared_only, trunk_conserves, trunk_no_lit_low, trunk_silent_below, trunk_lit, trunk_lit_not_level, trunk_top_ends_not_level}`
  - `Trunk.Arrow.{ring_rests_at_count, ring_rest_hidden, arrow_fails_on_trunk}`
  - `ConeMirror.mirror_outside`
  - `FoldCondition.{four_conditions, four_conditions_one, tangent_all_iff}`
  - `ConeStateSpace.{dual_K_eq_self_iff, cone_eq_K_one, place_isLeast, image_states, apex_fibre, mem_cone_iff_block_nonneg}`
  - `ArrowRate.{arrow_cone_le, arrow_cone_antitoneOn}`
  - `RightAngleLaw.law_iff_cylinder`
  - `FixedCells.{slide_not_fixed, gated_not_fixed, aim_not_fixed, not_fixed_of_moves}`
  - `CastGeometry.{arms_equal_iff_slope_one, arms_equal_iff_angle}`
  - `Interior.selfDual_iff`, `Consequences.selfDual_only_slope_one`
  - `Geometry.{OlderEncodingFixedRay, globalDir, outputDir, localDir, inputDir}`
  - `Core.Agents`, `Cells.place : Label → M → Place`
- **The build root.** Core and out-of-root membership is as stated on both trees: ConeMirror, FoldCondition, ConeStateSpace, ArrowRate, FixedCells and HiddenInformation are not in the closure; Interior, Consequences, Cells, Expressionspace, MoveKinds, WedgeLorentz, RightAngleLaw, CastGeometry and Trunk are. INCONSISTENCIES E3 holds, because `CastGeometry`'s `Point` is ℝ² × ℝ. A scan of the Head tree found no `sorry`, `admit`, `native_decide` or `axiom` declaration.
- **StateLaw.** `StateLaw.lean:72` is `L1 : Ax → M → Bool` on both trees.
- **Decision 2's five sentences.** They are quoted exactly from CP 25, 35, 61, 281 and 283.
- **Statuses.** CANON's status column is supported for items 1, 3, 6, 7, 10, 13 to 17, 19 to 31, 33, 34 and 39 as the page defines its statuses. The exceptions are items 4, 18 and 32 (findings 4 and 5). Nothing is called adopted, ratified or verified that is not, and the pages describe nothing as a breakthrough or as original.
- **Order of decisions.** Putting 1 first (it introduces a contradiction into the State Law's own vocabulary the moment the Head branch is pushed, and it is the cheapest to answer) is sound. 2 before 3 and 4 is sound, given finding 3.
- **Axiom reports.** The axiom report in `records/runs/20261113-head-integration/reproduce-211.log` names only subsets of `propext`, `Classical.choice` and `Quot.sound` (for the `main` tree at #211).

## What I did not check

- I did not build the Lean or run any axiom check.
- I did not read the transcripts. Routes rest on what the ledger and approvals rows record.
- I did not read the tracker; I have no tracker access. Tracker #138's ripeness test was read from `records/tracker/export-20261111/issues/i138.json`.
- The #214 loosened-checks list (D1) against `evidence/removed-or-loosened.txt`.
- The carrier line numbers in C1 and C3, the candidate-record line claims in C6, the older rows in B11, and the LaTeX in B13.
- The 30° shadow caveat in Decision 3, and the complex-mixing argument beyond counting parameters.
- The sibling session's files (#216), LINEAGE, PRIOR-ART, RESEARCH-READINESS, HANDOFF-HEAD and RESULTS.
- IMPLICATIONS beyond the sections the three files cite (1.1, 1.2, 1.5, 2.3, 3.1, 4.3, 4.4, 5.1).

REVIEW: pass with changes (10 findings)

---

## Recheck (starscream, 2026-11-13, agent-written)

Tracker #215. **Version rechecked: commit `5e7838f6`.** I read the diff `a67f7663..5e7838f6` of CANON.md, INCONSISTENCIES.md, DECISIONS.md and IMPLICATIONS.md, and the redrafted DECISIONS.md in full. The worktree copies of those four files are identical to `5e7838f6`. HANDOFF-HEAD.md and RESULTS.md are not in scope and were not read. I reran the quotation script over the new text. Every new or changed quotation of Will's or of the approved text is found where cited: the strings it flags are spans between quotes, or draft wording that is labelled as draft.

### Status of each finding

- **1. Closed, with one residual (R1 below).**
  - The question (`DECISIONS.md:42`) now names W-017 and the "A." answer as going to history with a yes.
  - The CP 25 draft keeps "at which it is present" and says why (CP 108).
  - The CP 283 draft has no "yet" and says nothing about adopting a law.
  - The second CP 35 clause is in the table. I checked it against CP 35: "Nothing here says how cells move (W-050) or whether agents persist across moments."
  - "FixedCells becomes the reading" is gone. `:75` now says nothing yet encodes W-101 and that FixedCells reads "fixed" literally.
  - INCONSISTENCIES A3 points to all of this.
- **2. Closed.** CANON item 2, INCONSISTENCIES A1 and DECISIONS 1(a) now say: the use that varies from place to place is in row 472 only; row 346 is a yes-or-no switch for the whole system; row 347 is the approved on-off meaning. This agrees with the rows.
- **3. Closed.** The three-answer reading is now held item H3, citing ledger 336 and 339. Modal reachability is question 3. No question text contains a tracker label (searched for "#2nn").
- **4. Closed.**
  - CANON row 18 and IMPLICATIONS 3.1 say "unless an application declares its own drawing rule".
  - CANON item 32 adds "under an agent's encoding". Its "the cause being the shape's ring volume" matches CP-H 285 ("once the rings are counted, this medium's rates down and across differ").
  - H8 says "only within that agent-chosen family".
  - The "only line resting on a paste" claim in CANON item 26 is now qualified, and names S34 and S44 to S52.
- **5. Closed.**
  - A6 and CANON item 4 now route the tag to his word.
  - A2 says it is not settled by DECISIONS 1, and that it is held.
  - A8 puts the note in the register or bindings.
  - B14 makes the rule his word.
  - C2 is "Head on his word", consistent with C1.
  - C4 sends the adoption question to H9, held.
- **6. Closed in the three files.** "Existential" no longer appears in decision 1's cheapest test. In "His relevant words" it is marked as a musing. H2 no longer narrows the meaning of the 45°. IMPLICATIONS 2.3, outside the three files, still reads L1 as "whether A figures for the system at all", now marked as matching only a musing. That is acceptable as a labelled derivation in IMPLICATIONS.
- **7. Closed.** The L1 lines are CP 15, 17, 31, 142, 144, 167, 176, 177, 179, 183, matching my count. IMPLICATIONS 3.1 cites CP 177. The trunk move is "27 modules (28 imports)", matching the root's header (Trunk, 26 previously out of the root, and ReplyConservation).
- **8. Closed.**
  - W-017, W-018 and W-020 are now "route not recorded in the row".
  - The marker "[omitted: an insult]" is restored on the ledger 474 quotation.
  - W-095's sentence is attributed to session d4e1903d via ledger 266, and "yes add it" is marked typed.
- **9. Closed, with one residual (R1).**
  - The pick comes first in all three questions.
  - Decision 2 now says in plain words what "azimuth fixity" means: that a cell's direction round the axis may change.
  - The coordination paragraph now says the Head "has been asked" not to ask question 1 again.
- **10. Closed.**
  - `place_isLeast` is now described as the smaller eigenvalue of the 2×2 is/isn't block.
  - IMPLICATIONS 1.2 adds "in the same direction round the axis" and "This takes the places that cast to be the cells, as the records do."
  - "Cannot state" is gone from every file.

### Residuals

- **R1. Low-medium. Fix before Decision 2 is put to him; it does not affect Decision 1.** `DECISIONS.md:42`, in the question text: "your "A." answer of 10 November (a cell that comes to fit A better slides straight in)". He rejected the word "slide": "??? what "slide" this seems like a made up convention" (ledger 206). The same file cites that rejection at `:51`. Under CLAUDE.md principle 4, the question must not use it. **Fix:** describe the answer without that word, for example "a cell that comes to fit A better moves straight in toward the centre line at the same height".
- **R2. Low.** At `DECISIONS.md:80`, test (a) still counts ledger 186 among words that "all point one way". The first clause of that message is a caution: "i want to err on the side of caution calling cells "fixed"". At `:75`, "is not the reading his words ask for" asserts a reading of his words. **Suggested:** "186 cautions about the word 'fixed' and calls it a coordinate transformation". At `:75`: "FixedCells is the literal reading, which his W-101 words caution about".
- **R3. Low, optional.** IMPLICATIONS 1.2 keeps the heading "Forced", now followed by its assumption in parentheses. "Forced, given that the places that cast are the cells" would match the page's own legend.

### Not rechecked

Everything in "What I did not check" above still stands. I did not reread the files outside the diff, and I did not read HANDOFF-HEAD.md or RESULTS.md.

**Decision 1 is clear to go to him as worded.** Decision 2 is clear once R1 is fixed.

REVIEW (recheck): pass with changes (1 finding to fix before Decision 2 is put: R1; R2 and R3 optional)

---

## Review 2 (everything after 29fdcb6a)

Starscream, 2026-11-13, agent-written. Tracker #215. **Version reviewed: commit `bc04f14b`.** Scope: `git diff 29fdcb6a..bc04f14b -- records/runs/20261113-repo-canon/`. That is NOVEMBER-READ.md (new); CANON notes on sections 2, 11, 13, 16, 23, 30 and 33, new sections 41 and 42, and their table rows; LINEAGE Turn 16a; IMPLICATIONS 1.5 and section 7; INCONSISTENCIES B4, B14 and section F; DECISIONS 1 relabel, H3(b), H11, H12; RESEARCH-READINESS R6; HANDOFF-HEAD item 3. Two more commits landed on the branch while I worked: `f3726819` and `6080ef39`, five lines in CANON 33, H3, IMPLICATIONS 1.5 and 7.4, and NOVEMBER-READ 4.4. I read their diff only to see which findings they touch (noted under finding 3). I did not review them.

### Verdict: pass with changes (12 findings)

Nothing in the new text is adopted or ruled. There is no novelty or breakthrough language. No activation is computed. No key-like string is in the diff or the readers' notes (a count only; nothing printed). Most quotations of his are verbatim and correctly routed.

Three of the five gaps the #203 worker sent are not fully closed:
- **Gap 3** (decision 1 called a result): NOVEMBER-READ §5 still states the pick as a settled deliberation.
- **Gap 4** ("amplitude = activation" is Gemini's): two NOVEMBER-READ lines still attribute the fit or the reading to his words, and §4.3 states the reading without its condition.
- **Gap 5** (say what each item rests on): two quotations are not verbatim, although §1 says every quotation was rechecked.

The #216 wording matches K8 as it stood at `12218201`, but #216 has since revised K8, and parts of this text now contradict it. All of these are text fixes; none needs a hold.

### What I did

**Quotations.** I checked every quotation attributed to Will in the new text against its source:
- both Gemini transcripts, and the polarity and review exports on the Head branch (`78c6c978`);
- ledger rows 187, 200, 312, 333, 338, 339 and 444 at `78c6c978`, including their evidence quotes;
- W-082 in `theory/APPROVALS.jsonl`;
- the cited lines of `cone-dynamics-20261109/proofs/UNIFIED-MODEL-20261109.md` and `PROOF-DYNAMICS.md`, and the boundary-cone package;
- session transcripts d4e1903d and 16215d28, and this session's transcript (`4edff336`). I extracted only user text, with a redaction filter, and copied no key.
- the "Yes, send them" click, in the #203 worker session 783014d6, line 3588 (a `wrap_up` button).

**Approved text.** I checked the quotations of CP 33, 67, 118, 122 and 144.

**Reading account.** I checked the sizes and line counts in NOVEMBER-READ §1 (`wc`) and that the twelve reader notes exist.

**K8.** I read K8 at `12218201` and at #216's tip `128beac2`. I reran the complex-cone claim independently: 20,000 random complex 3×3 tables, half of them pure, with numpy from `package/.venv`.

**Adversarial search.** I searched all seven files for "amplitude" near "his/he/him", for "exact", and for novelty and adoption words.

### Findings, ranked

**1. High: gap 3 is not closed in NOVEMBER-READ, and DECISIONS 1 leaves out his next two messages.**
- `NOVEMBER-READ.md:69` reads: "The deliberation on the pasted top-point "L1" (DECISIONS 1) stands: the pasted number is depth below A". That calls it a deliberation and states the pick as settled.
- It conflicts with his typed reply in this session, "there was no deliberation" (`4edff336` transcript line 1547, 2026-11-13T18:18:12Z). That was his answer to the session calling DECISIONS 1 "a deliberation result". The session's own answer at 18:18:48Z begins "You're right. Last time I gave you a verdict and called it a deliberation."
- It also conflicts with `DECISIONS.md:39`, which now says "Agent-reasoned pick, not a result".
- DECISIONS:39 quotes his 18:14Z message but leaves out:
  - "there was no deliberation" (18:18:12Z);
  - his direction at 18:20:03Z: "conceptually: what are the mathematical things that need to work? we'll start with those and then reason our way towards how L1 takes on the value of zero versus one."

  Both are about this item.

**Fix:**
- NOVEMBER-READ:69: "DECISIONS 1 remains an agent-reasoned pick (depth below A), not a result; 4.3 is a separate, conditional reading of the State Law's L1".
- DECISIONS:39: add both of his messages, typed, for the Head to put in the ledger.

**2. Medium-high: gap 4 is not closed in three places in NOVEMBER-READ.**
- **(a)** `NOVEMBER-READ.md:62`: "The fit in 4.1 is between his own typed words, which is what carries it; the formula is Gemini's." This contradicts 4.1 as corrected. The identification is Gemini's (gemini-thread-20261109:1152). The fit is an agent's check of that identification against W-082, not a fit between his words.
- **(b)** `:70`: "his November words point to an amplitude reading". His words point to a wave or probability picture; the amplitude reading of activation is Gemini's.
- **(c)** §4.3 (`:56-59`) has three problems:
  - The heading "L1 then has a precise meaning, and the October circularity goes away" is stated without its condition.
  - So is "So L2 is the amplitude of the field's component that bears on A". Both rest on 4.1's identification and on an "A-component" that 4.4 says is defined nowhere.
  - `:57` "That is his "L1 is existential" (ledger 338)" gives meaning to a musing. He followed it with "these are just philosophical musings" (ledger 339). Review 1 finding 6 removed the same move from DECISIONS.

**Fix:**
- (a): "the identification is Gemini's; that it is consistent with W-082 is an agent's check".
- (b): "point to a wave or probability picture".
- (c): put 4.3 under "If 4.1's identification were kept"; make the heading conditional; at `:57` write "consistent with his musing "L1 is existential" (ledger 338, a musing by his own word, 339)".

**3. Medium: the wording on complex tables now contradicts #216's current K8, and one table row was missed.**

*At `bc04f14b`.* These places reproduce K8 as it stood at `12218201` faithfully: CANON:313 (section 33 note), DECISIONS:92 (H3(b), "not a fork after all"), IMPLICATIONS:80 (7.4, "the cone's tables are complex") and NOVEMBER-READ:64 (4.4).

*#216 has since revised K8* (`3217f381`; tip `128beac2`, TRACK-DECISIONS.md:142-170):
- "Held, worked out under his direction, pick: complex";
- row 444 "approved another session's question about forced coexistence and says nothing about real against complex directly";
- check Q8 "is a sampled float check, **not proved**".

So at `bc04f14b` the text contradicts K8 on whether the question is still his.

*What `f3726819` and `6080ef39` change.* They add "pick complex, held" and "sampled, not proved". At `6080ef39` four things remain:
- **(a)** H3(b), 7.4 and NOVEMBER-READ 4.4 still say flatly "the tables are complex" right after "held". Say "would be complex if he takes the pick".
- **(b)** H3(b) still ends "so the extra coordinate is not a fourth axis of the theory". K8 makes no such claim; it says the complex version "adds one dimension". The sentence settles a meaning question against CP 39's three axes. Delete it, or label it as an agent reading that is his to decide.
- **(c)** The citations still name `12218201`. Cite K8's current commit.
- **(d)** `IMPLICATIONS.md:67`, the section 6 table, still says "mixing with plus and minus only". That contradicts 1.5 as corrected and K8.

*The coordinates.* The listed horizontal coordinates "Re ρ01, Im ρ01, ρ00 − ρ11" omit a factor of 2. Check Q8 itself uses `2*rho[0,1].real`, `2*rho[0,1].imag`. My rerun:
- with 2·Re and 2·Im, the largest departure is 4.4e-16, and pure tables lie on the surface to 4.4e-16;
- with Re and Im unscaled, the cone is not round: radius (1 − h) along ρ00 − ρ11, but only (1 − h)/2 along the other two.

K8 has the same slip. Fix it here and tell #216.

**4. Medium: quotations that are not verbatim, so §1's "Every quotation used below was re-checked here against the file" (`NOVEMBER-READ.md:7`) does not hold as committed.**
- **(a)** "a classical activation field" occurs nowhere in `cone-dynamics-20261109/`. The source (`UNIFIED-MODEL-20261109.md:605`) reads "The classical activation field is the default law." It is misquoted at NOVEMBER-READ:42, CANON:374 and LINEAGE:113.
- **(b)** "without the pixels having to be some sort of [objects]" (NOVEMBER-READ:34; CANON section 11 note). The source (d4e1903d transcript line 377, 2026-11-11T09:15:32Z) reads "without the pixels having to be some sort of point on the top of an object". The bracket replaces his words and changes what he said: pixels need not be apex points on an object.
- **(c)** Dates:
  - Both d4e1903d quotations at NOVEMBER-READ:34 are from 2026-11-11 (09:15Z and 09:17Z), not 11-10.
  - Line 661 is 2026-11-08 23:57 CST; NOVEMBER-READ:30 says 11-09.
  - The transcript's times are CST, so state the zone.
- **(d)** "do not want to make leaps that are quacky" (CANON section 23 note) is cited to d4e1903d's compaction summary. The primary is in the repo: `gemini-thread-20261112/TRANSCRIPT.md:719-721`, typed.

**Fix:** quote the source text, put dates and zones as in the transcripts, cite primaries, and narrow §1's sentence until the fixes are in.

**5. Medium-low: "i do not know." is read as a hold on the wave question.**
- CANON section 41 status says "held by him ("i do not know", 7615)". DECISIONS H12 says "to the corrected picture he typed "i do not know."".
- The question he answered was Gemini's "Does that match the exact picture you want to see?" (gemini-thread-20261109, end of Turn 77). His whole turn (7615) was: "i do not know. i don't "want" to see anything except for the so called substantive progress we made on display." That is about the display and what he wanted to see, not about whether expression is a wave field.

**Fix:** quote the question and his whole turn; say "stated, not ruled" without "held by him".

**6. Medium-low: row 444 is stated as a direction for the whole programme without its basis, and "worked against" overstates.**
- These places treat row 444 as a standing direction that later work failed: INCONSISTENCIES:121 (F1, "His stated direction was not followed", severity A), CANON section 41 ("Never carried, and worked against") and LINEAGE 16a ("a failure of the record").
- Row 444 was typed to session 16215d28. It opens "okay i approve of this direction for sure", approving that session's proposed next step (16215d28 transcript line 691). Its ledger row says "nothing in it is adopted, read as a ruling".
- #216's N2 supports "not followed" with evidence: the direction appeared in the #203 session's own tool output (its transcript lines 302, 315 and 946). Cite that, or call it a reading.
- "Worked against" overstates the 11-09 package. It tested phase-bearing families (UNIFIED-MODEL §6.1: "W1 phase family", "W3 ... No published human or social result requires phase") and left the question to a test, not a ruling. Say "defaulted to classical".
- Severity "A" is defined for the approved text (INCONSISTENCIES legend); F1 says "for the record, not for the text". Use a separate label.

**7. Low-medium: CANON 16 leaves out his most direct November word on L2, and this session's typed messages have no route to the ledger.**
- CANON:197 says "no word of his changes this item". That is true in the sense that nothing is ruled, but item 16 leaves out his typed question in this session (18:22:51Z): "at what point was the assertion made that L2 was anything more than a bunch of probabilities and wave functions?" It is quoted only in NOVEMBER-READ:3. It belongs in item 16's "His words" and in CANON section 40's list of statements not carried.
- His five typed messages here (18:14Z to 18:24Z) have no ledger rows. DECISIONS:39 flags one for the Head; HANDOFF-HEAD lists none.

**Fix:** add the question to item 16 and section 40; list all five messages in HANDOFF-HEAD for the Head to put in the ledger.

**8. Low-medium: R6's kill test cannot fail as written (standing check: an expected result that follows from the definitions alone).**
- `RESEARCH-READINESS.md:66`: "(it is, if A's component spans an invariant subspace; if every candidate law couples into it, L1 = 0 is never stable and the reading fails)". The first branch is true by definition.
- The second branch needs a survey of field laws. The theory chooses none, and he said "i'm not going to sit here and make up formulas or laws based on vibes" (gemini-thread-20261112:1218).
- R6's question also takes "L2 is that component's amplitude" without saying the identification is Gemini's.

**Fix:**
- Write down the expected result and reword the estimand. For example, a type-level check, with no law: can S44's pairing and the State Law's four conditions be stated for an amplitude supplied from outside? Or name the family of laws to be surveyed and call it a survey, not a choice.
- Label the identification as Gemini's.

**9. Low: a false mathematical aside in 4.2.**
- `NOVEMBER-READ.md:53`: "an integral of a non-negative density is positive exactly when the density is positive somewhere". This is false as stated, because the density can be positive on a set of measure zero.
- **Fix:** "positive on a set of positive measure" (or assume continuity). The conclusion holds for sums and integrals, not for "any aggregation of this kind" taken loosely.

**10. Low: S48 names agents, not places.**
- CP 122 (S48) reads: "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory."
- A field over places is a breakdown by places or cells. These places cite S48 as permitting that: the wording agreed with #216 (NOVEMBER-READ:46(c), :54), CANON 16 and 42, DECISIONS H12 and IMPLICATIONS 7.
- The second clause of S48 does carry over: the theory never computes L2.
- **Fix:** "an application's breakdown of L2 (S48 names agents; a field over places extends that)". Carry the same caveat in #216's text, so the two stay one wording.

**11. Low: claims of breadth.**
- **(a)** CANON section 41 says "Every record and module is real-valued and classical". But `CandidateLawFacts.lean:524-532` (Head branch, `78c6c978`) uses ℂ, the compass arrow (−i)^j, to encode a classical chain. Say "no module encodes a wave or amplitude picture".
- **(b)** NOVEMBER-READ:65 says the approved text says nothing of waves, amplitudes or probability. That is right, but CP 227 lists quantum mechanics among the sources the development draws on; cite it.
- **(c)** NOVEMBER-READ:42 says computing activation from cells "also breaks the [0, 1] range". That applies to the boundary-cone package's L2 (1.44 to 1.76, gemini-thread-20261112:1973, 2174), not to the 11-09 package's firing units. F2 already separates the two.

**12. Low: RESULTS.md is stale.**
- It does not mention NOVEMBER-READ.md, CANON 41 and 42, IMPLICATIONS 7, INCONSISTENCIES F, H11, H12 or R6.
- Its "What was done" stops at the recheck.
- Gap 5 asked that the report say what each item rests on, and RESULTS is the report.
- **Fix:** add a November paragraph that separates his statements, Gemini's identification, agent reasoning and sampled floats.

### Verified as correct

**Quotations of his, verbatim and correctly routed:**
- gemini-thread-20261109 lines 337, 408, 478, 661, 729, 1220 (its question quoted correctly, 12:17:35 CST), 1291, 7535 and 7615 (its first sentence);
- 7362, 7363 and 7571, correctly labelled as second-hand;
- gemini-thread-20261112 lines 276, 1130, 1160, 1189, 1218 and 1275;
- the Gemini review export line 174;
- ledger rows 187, 200, 312 (no QFT clause, as noted), 333, 338, 339 and 444 (full text in `quotes`);
- this session's 18:14Z and 18:24Z messages, with the insults left out and the omission marked;
- d4e1903d line 393 ("the A cone interior is its foundation of energy equivalence").

**Gemini's identification.** Line 1152 is correctly attributed to Gemini in 4(b), 4.1, CANON 42 and IMPLICATIONS 7.1. "Exact" now appears only in the note recording its removal.

**Other sources and quotations:**
- "incoherent powers that add linearly" is in the boundary-cone Map file, line 64.
- L2 = (M+ + M−)/N is at gemini-thread-20261112:2039, with values 1.44 to 1.76.
- The F5 context checks out: the prompt at 4331 is Gemini-drafted.
- 16215d28 read "a priori alpha" as the Hopf–Lefschetz count without asking him (its line 886).
- The quotations of CP 33, 67, 118, 122 and 144 are exact. W-082's phrases are exact.

**The reading account.** The sizes and line counts in NOVEMBER-READ §1 match: 146 KB for the polarity and review files, and the line counts within one line.

**DECISIONS questions.** No question to him was added or changed, and no new question text contains a label he did not coin. Decision 2's question no longer uses "slide" (recheck R1 closed).

### What I did not check

- The two commits that landed during this review (`f3726819`, `6080ef39`), beyond noting under finding 3 what they touch.
- The reader slices themselves:
  - whether every line was read;
  - the d4e1903d and 16215d28 extract sizes (the extracts were deleted);
  - session 84cd99e6 and the `claude/thought-experiments-*` notes;
  - the full Markdown of the three handoff folders beyond the cited lines.
- Whether each of the six Gemini relabellings cited in F5 (lines 1495, 1894, 1915 and 3100-3106) inserts words.
- #216's N2 evidence (the #203 transcript lines 302, 315 and 946).
- Whether "Every package and session after these words worked classically" holds for the polarity proposal and session 84cd99e6. I checked only the 11-09, boundary-cone and 16215d28 cases.
- No Lean was built; this diff adds no Lean.
- `make check` and the doc checks were not run. The diff is Markdown in a run folder, and its links were not checked.

REVIEW: pass with changes (12 findings)

---

## Recheck 2 (starscream, 2026-11-13, agent-written)

Tracker #215. **Version rechecked: commit `45fcf210`.**

I read the diff `bc04f14b..45fcf210` on `records/runs/20261113-repo-canon/`, review.md excluded. That diff includes `f3726819`, `6080ef39` and `2df404a5`, which I had not reviewed before. I also reread the changed passages in full at `45fcf210`. The worktree has no uncommitted changes to those files. `review.md` at `45fcf210` holds Review 2 unaltered.

New quotations and citations I checked at the source:
- **d4e1903d transcript, lines 377 and 393 (2026-11-11T09:15Z and 09:17Z).** NOVEMBER-READ now matches both lines word for word.
- **gemini-thread-20261109, line 7615.** His whole turn is now quoted, with Gemini's question.
- **gemini-thread-20261112, lines 719-721.** The "quacky" sentence is typed and verbatim.
- **gemini-thread-20261112, line 1275.** The time 2026-11-11 18:56 CST is right.
- **UNIFIED-MODEL, lines 600-605.** "The classical activation field is the default law." is exact. The W1 phase family is at 600 and W3 at 601.
- **`theory/CONNECTED-RESEARCH.md:280-288`, cited in the new CANON 33 note.** It does hold:
  - the 2×2 matrix and the cone as its positive set;
  - A as the zero matrix;
  - departure as −λ_min (the #203 block is half that matrix, hence −2λ_min);
  - the self-dual full 45° cone;
  - the sentence "Exterior matrices are not density matrices".
- **HANDOFF-HEAD.** Its six messages from this session match this session's transcript, with the insults left out and the omission marked.
- **The sampled, not-proved and held labels.** They match #216's K8 at `128beac2`.

### Status of each Review 2 finding

- **1. Closed.**
  - NOVEMBER-READ §5 keeps decision 1 an agent-reasoned pick on his list and quotes "there was no deliberation".
  - DECISIONS:39 adds his 18:18Z and 18:20Z words.
- **2. Closed.**
  - 4.4 now says the identification is Gemini's and that 4.1 only finds it consistent.
  - §4.3 is conditional in its heading and body.
  - "L1 is existential" is cited as a musing (339).
  - §5 no longer gives him the amplitude reading.
- **3. Closed, with one residual (S4).**
  - H3(b), IMPLICATIONS 7.4, the section 6 table, CANON 33 and NOVEMBER-READ 4.4 now carry "held, pick complex" and "ledger 444 says nothing about real against complex directly".
  - The factor 2 is in place, and "not a fourth axis" is gone.
- **4. Closed in NOVEMBER-READ, LINEAGE and the CANON section 41 note; open in two CANON notes (S1).**
- **5. Closed in NOVEMBER-READ §2, the CANON 41 status line and H12. Residual in three places (S4).**
- **6. Mostly closed.**
  - Row 444 is now called an approval of 16215d28's next step, and its programme-wide reading is attributed to #216's N2 and to this session.
  - "Worked against" is gone, and the 11-09 package is credited with setting out the phase-bearing families.
  - Two points remain (S3).
- **7. Closed.**
  - CANON 16 quotes his 18:22Z question.
  - HANDOFF-HEAD lists his six messages for the ledger.
- **8. Partly closed (S2).**
  - The kill test now asks for definitions from the approved geometry, and the R6 question labels the identification as Gemini's.
  - The test can still pass trivially.
- **9. Closed.** It now says "on a set of positive measure".
- **10. Partly closed (S5).** The caveat is in NOVEMBER-READ 4(c) and CANON 42, but not everywhere S48 is cited.
- **11. Closed.**
  - CANON 41 and NOVEMBER-READ §3 now note `CandidateLawFacts.lean:524` and CP 227.
  - The range breach is attributed to the boundary-cone package only, in §3 and F2.
- **12. Closed.** RESULTS.md has an "After the first report" section, which separates his words, Gemini's identification and the sampled floats.

### Residuals

**S1. Low-medium: finding 4 was not applied in two CANON notes.**
- `CANON.md:156` (section 11 note) still reads "without the pixels having to be some sort of [objects]" (session d4e1903d), with no date. The source (line 377) reads "point on the top of an object".
- `CANON.md:247` (section 23 note) still cites "quacky" to "session d4e1903d, as quoted in its compaction summary". The primary is `gemini-thread-20261112/TRANSCRIPT.md:719-721`.
- **Fix:** use the wording and citations NOVEMBER-READ §2 now has.

**S2. Low-medium: R6's kill test can still pass without testing anything** (`RESEARCH-READINESS.md:66-67`).
- It asks whether "some field law that obeys the surface conjecture's bookkeeping ... keeps that component zero once it is zero". The law under which nothing changes keeps every component zero. When nothing is cast, it arguably meets W-095 and W-097's bookkeeping. So the existential test passes for every definition.
- The Checker line still says "conditional on the invariance hypothesis", but the new test no longer states that hypothesis.
- **Fix:**
  - Quantify over the laws the conjecture admits with non-zero casts. For example: "every law in which some cell casts ...", or name the family to be surveyed.
  - Write down the expected result before running the test.
  - Restate the Checker line to match.

**S3. Low: F1's title, severity and "Resolves" line** (`INCONSISTENCIES.md:121`).
- The title still asserts "His stated direction was not followed", with "severity A". The A scale is defined for the approved text. The parenthetical now calls the programme-wide reading a reading, but the title does not.
- "the sibling session's K8 already removes the real-only fork" contradicts K8 at `128beac2`. There, real against complex is held on his list with pick complex. What K8 removed is putting the question to him unworked.
- **Fix:**
  - Title it "His wave words and the ledger 444 approval were not taken up (a reading)".
  - Use a separate severity label.
  - Change "Resolves" to "K8 works the question; it stays held on his list".

**S4. Low: flat statements remain in a few places.**
- `NOVEMBER-READ.md:64`, 4.4 (i), still says "under his field-theory direction the three-answer tables are complex". Every other file now says "would be" or "pick". Same fix as H3(b).
- `NOVEMBER-READ.md:62`, 4.4 first bullet, says "and then said "i do not know."" with no context. §2 now explains that the remark answered a question about a display; say the same here or drop it.
- LINEAGE Turn 16a (`:112`) and the "His words" line of CANON 41 (`:371`) list "then "i do not know." (7615)" as part of the wave words. The CANON 41 status line explains it; LINEAGE does not.
- The heading of LINEAGE 16a, "(a failure of the record)", still states as fact what CANON 41 and F1 now call a reading of ledger 444.

**S5. Low: the S48 caveat is not carried everywhere S48 is cited.**
- It is in NOVEMBER-READ 4(c) and CANON section 42.
- It is missing at NOVEMBER-READ 4.2, last bullet ("(S48)"); CANON 16 note (`:197`); CANON table row 42 (`:69`); DECISIONS H12 (`:110`).
- **Fix:** add "extending S48, which names agents" in each, so the wording stays the one agreed with #216.

### Not rechecked

- I did not re-read files outside the changed passages, or #216's text beyond K8 and N1 to N4.
- I did not re-run the complex-cone sample; the factor-2 coordinates are the ones my Review 2 run confirmed.
- No checks were run; the diff is Markdown only.

None of S1 to S5 changes what is adopted or what goes to him. All are text fixes the owner can close without another review.

REVIEW (recheck 2): pass with changes (5 residuals: S1 to S5; none blocks)
