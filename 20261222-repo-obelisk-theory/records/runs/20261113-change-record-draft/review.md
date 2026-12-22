# Review: TC-043 as applied (six proved results, his sentence on material/constitutive, C-081 to C-085)

tracker #213 · reviewer: starscream (independent; did not write any of it; alpha-trion owns it) · 2026-11-13 · agent-written

**Verdict: pass with changes (13 findings: 3 must-fix before main, 5 should-fix, 5 notes).** The Lean is sound and the six items mostly say what the theorems say. Three things must be settled before the change goes on `main`:

- the record says Will read a page he was not shown;
- three sentences of the applied text were not in the text his yes answered;
- the approved text's plain description of "hidden information" is false as worded.

None of the three is a Lean problem. Findings 2 and 3 touch the theory text, so their fix needs Will's word, or else removing the text he did not see.

## What was reviewed, and the commit question

The change is not committed. It is the working tree of `/Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99`, branch `claude/head-b7231f99-20261113`, on top of HEAD `094265ff`. My standing rule is to review committed versions only. I reviewed this state because the brief asks for a pre-merge review of it, and I pinned it by blob id (`git hash-object`, nothing written to the object store). **This review applies only to a commit whose files have these blob ids, plus the fixes below.** Before the merge, the lead must commit and confirm the ids with `git ls-tree`.

```
d228b0690a0772e9fd18b9b42d567f725d27d1d0  theory/CURRENT-POSITION.md   (sha256 e2ca610e…, as TC-043 records)
4af9a8ed3be6768b1f351b1b17cef98ebc238db0  theory/APPROVALS.jsonl      (sha256 feb81813…)
6e72062224d698fb9932c38ed791bea71cbb7ccc  theory/CLAIMS.jsonl         (sha256 2dbc2424…)
7beb822e5fd7bfe87d19b460c2bdf476141622ea  theory/claims-bindings.json (sha256 97ec2c67…)
dd9fc1d2c3798847c70c78d1e35137ddb2988397  theory/changes/README.md
ecabf4390966651db8f47cd8f3c82274078624fc  theory/changes/TC-043-proved-results-and-modal-reachability.md
762dac61554eee39e9a2fea24c51757e043eec6c  theory/conjectures/README.md
3de77f07dd262ec85f3c0e1310eb476ac1586667  theory/conjectures/C-081-…
77f59b2311bc72eb31af364789b29c571f6c65ce  theory/conjectures/C-082-…
36c71f25a8eb2736e8b87c67f582da812785c69a  theory/conjectures/C-083-…
99b5294b80e68a0d03937ff241087760bc64b42f  theory/conjectures/C-084-…
5aebe3b7206d37226c9e4d201879a8ff7991c332  theory/conjectures/C-085-…
5f13d2f39cb60be3674fceff031c0f7caf85c089  theory/current.md
a9377f69b9fdc76a982fb0f8ca4924a0720bc4c8  theory/decisions.md
8a22f03ba7d6845deda13b2186fcfa21b508a389  theory/proofs/CLAIM-MAP.md
01b2af259f1d937ed4ec33b89187c788fd8150db  theory/proofs/claim-map.json
081b46ee510bb715e847c31556ad5ac203a4bcc9  records/runs/20261111-formal-edition/FORMAL-STATEMENT.md
fbf19a17fe2131c3a09f508a4986c41de0ec4d89  records/runs/20261111-defense-prior-art/PANEL-BRIEF.md
88e767a8f52d6a4913a36ba689d5f338e251bec6  records/runs/20261113-change-record-draft/PLAIN-WORDS.md
a5a25a1268405e3b95a2a18bd572c3df6ba77232  records/runs/20261113-change-record-draft/brief.md
5bbea360ab2a3af50309db60aaef7c68c941c8d0  .github/scripts/check_all.py
a2782a68d6469bdd2bb0a1be1ecfffadb9e78a3f  .github/scripts/test_claims_register.py
d04a6af3e8fa2e8f43fe3b76b837022c02e795a4  .github/scripts/research_contract.current-edition.json
```

## What I reproduced

- **Lean, rebuilt by me.** In `theory/proofs/lean/` I ran `lake build`, which completed (8979 jobs). I then built the seven modules explicitly with `lake build Obelisk.Trunk Obelisk.ReplyConservation Obelisk.HiddenInformation Obelisk.ConeStateSpace Obelisk.ConeMirror Obelisk.ArrowRate Obelisk.FoldCondition` (9004 jobs). Finally I ran `lake env lean check/<M>Axioms.lean` for all seven.
  - The reports cover 716 declarations: Trunk 146, ReplyConservation 127, HiddenInformation 91, ConeStateSpace 79, ConeMirror 89, ArrowRate 68, FoldCondition 116.
  - Every report names only `propext`, `Classical.choice` and `Quot.sound`, and none names `sorryAx`.
  - Every theorem the six items cite is in the reports and clean: `four_conditions`, `four_conditions_one`, `selfDual_iff`, `tangent_all_iff`, `dual_K_eq_self_iff`, `dualW_K`, `K_one_eq_rays`, `cone_eq_K_one`, `arrow_cone_le`, `arrow_cone_antitoneOn`, `mirror_outside`, `mirrorPt_mem_cone`, `landing_radii`, `rd_mirrorPt`, `law_iff_rd`, `mem_surface_iff_rd`, `halfMirror_reflection`, `trunk_no_lit_low`, `trunk_lit_atRest`, `trunk_silent_below`, `trunk_one_ring_sharp`, `trunk_level_rest_silent`, `trunk_lit_not_level`, `trunk_top_ends_not_level`, `ring_rests_at_count`, `ring_rest_hidden`, `ringRun_hidden`, `arrow_fails_on_trunk`, `arrow_fails_rate`.
  - No Lean file is in the diff, and the seven modules contain no `sorry`, `admit` or `axiom`.
  - The module sha256s match C-081 to C-085 and TC-043: FoldCondition `1bf591d0…`, ConeStateSpace `750a90fc…`, Trunk `8800277f…`, HiddenInformation `639d3ce4…`, ConeMirror `339fd7a2…`, ArrowRate `eb905f04…`.
  - No theorem statement or hypothesis was changed, so none was weakened.
- **Statements read against the prose.** For each of the six items I read the exact Lean statement. For the round cone, `dual_K_eq_self_iff (hk : 0 < k) : dual (K k) = K k ↔ k = 1` holds on `EuclideanSpace ℝ (Fin 2) × ℝ` with (horizontal position, depth below the apex) and the Euclidean pairing. So "for the round cone, not only in the slice, this too holds exactly at 45°" is proved, for the cone continued without end below A, at c = 1. The general-c round form is only `dualW_K` (the dual is the cone of slope c/k), and the text claims no more than that.
- **His words, byte for byte, from the head transcript.**
  - Line 4951 is the paste. W-104's `verbatim` equals its item 1 with "1. " dropped, and the line-63 quote is exact.
  - Line 5306 is the session's question.
  - Line 5310 is his typed answer, "yes with the fourth 45° equivalence added too", exact in W-103, TC-043 and ledger row 477.
- **APPROVALS.** Rows 1 to 148 are byte-identical to HEAD except W-091. In W-091 only `binding` changed, and only by an append (the old text is a prefix of the new). W-103 and W-104 are appended with orders 2590 and 2600, kind theory, `tc` TC-043.
- **Line numbers.** Lines 63, 69, 75, 79 (H1, so the `CP L79` binding is right), 83, 85, 106, 199, 213, 269, 275, 277, 279, 281, 283–285, 287, 289–291 and 293 are all where FORMAL-STATEMENT, PANEL-BRIEF, claims-bindings, claim-map and TC-043 part (c) say.
- **Checks on this tree.**
  - `claims_register.py check`: PASS (369 rows; sha256 `2dbc2424…`, as pinned).
  - `check --citations`: PASS.
  - `check_proofs.py`: PASS.
  - `check_docs.py`: PASS (1144 documents).
  - `python3 -m unittest test_claims_register test_check_all test_check_proofs test_claim_succession test_reconciliation_bindings`: 144 tests, OK, 17 skipped.
  - `node check_research.mjs`: PASS.
  - `node --test test_research.mjs`: 17 of 18 pass. The failure is the pinned document count, because the six new documents are untracked; TC-043 records the same (note 12).
- **The adversarial case** is in finding 3.

## Findings

### Must-fix before main

**1. The record says Will read `PLAIN-WORDS.md`. He did not; he answered a shorter rewording.**

*Where:*

- `records/runs/20261113-change-record-draft/PLAIN-WORDS.md:5`: "Everything below went into the approved text as written here … The page is otherwise kept as you read it."
- `theory/APPROVALS.jsonl:149` (W-103):
  - `topic`: "His word is his typed answer to the change record TC-043 and its plain-word list";
  - `input`: "sent after the draft change record theory/changes/TC-043 and its plain-word list … PLAIN-WORDS.md had been put to him".
- `theory/APPROVALS.jsonl:150` (W-104) `input` (2): "His typed answer to the draft change record and its plain-word list".
- `theory/changes/TC-043-…md:9` (ruling: "after this record's draft and its plain-word list"), `:13` and `:15` ("The plain-word list he is to read is …").
- `theory/current.md:61`, `theory/decisions.md:31`, `PANEL-BRIEF.md:34` ("after the plain-word change record").
- The lead's brief for this review repeats the claim.

*What the transcript shows:*

- What was put to him is the head session's message at transcript line 5290 (2026-11-13T14:12:54.481Z, the session's wording). It is a condensed rewording of PLAIN-WORDS.md and names neither that file nor TC-043.
- His typed message at line 5300 (14:20:18.564Z) followed: "\"stays out\" as in we'll push it in an upcoming pass? why are you fucking invalidating what i've already tried to get through?"
- The session's reply at line 5306 came next, then his yes at 5310.
- Line 5300 has no ledger row (searched `research/history/decisions.jsonl`, 480 rows).

*Fix:*

- Copy the text of lines 5290 and 5306 into this run folder (for example `AS-PUT-TO-WILL.md`), labelled as the session's wording.
- Replace the PLAIN-WORDS note's two sentences with: "You were not shown this page. What was put to you was the head session's message at transcript line 5290, a shorter rewording of it (kept in `AS-PUT-TO-WILL.md`); your question at line 5300 and the session's reply at line 5306 followed. The approved text is TC-043 part (c), with item 5 as in the note under it."
- In W-103 `topic`, replace "his typed answer to the change record TC-043 and its plain-word list" with "his typed answer to the head session's plain-word summary of the draft change record TC-043 (transcript line 5290) and its reply to his question (line 5306)".
- In W-103 `input`, replace "sent after the draft change record … had been put to him" with "sent after the head session's message of 2026-11-13T14:12:54.481Z UTC (transcript line 5290; the session's wording), a shorter rewording of the draft's plain-word list that names neither that list nor TC-043, and after his typed message of 14:20:18.564Z (line 5300), which the session's message answers".
- Make the same correction in W-104 `input` (2), TC-043 lines 9, 13 and 15, current.md, decisions.md and PANEL-BRIEF.
- Add a ledger row for line 5300. That is the head's matter, since `research/` is outside this brief.

**2. Three sentences of the applied text were not in the text his yes answered.**

Compared with lines 5290 and 5306, the approved subsection adds:

- (a) `theory/CURRENT-POSITION.md:284`: "and the greatest resting state is one". The text he answered stops at "From the top of the range on, an uneven one exists."
- (b) `:285`: "the medium rests at the count of places of items 1 and 2, and that resting pattern carries hidden information". This is absent from the text he answered.
- (c) `:290`: "With surface places as half cells, the unfolded motion at the folded product of every positive profile is tangent to products exactly when the two kinds of link carry the same rates link by link." This is the fold's condition. The text he answered lists three 45° conditions, says the fourth is left out, and says nothing of the fold. Yet his paste of line 4951 named "45-degree fold equivalence" among what he wanted.

All three are true: I rebuilt `trunk_top_ends_not_level`, `ring_rests_at_count` with `ring_rest_hidden`, and `tangent_all_iff`. The register marks their lines approved (CL-233, CL-234, CL-237). But "approval comes only from Will", and his yes answered a text without them.

*Fix, one of:*

- (i) Put one plain question to him before the merge, my pick: "Three sentences were in the full record but not in the summary you said yes to: that the fullest resting state is uneven; that the spreading round the axis rests at the places' own weights, and that pattern already carries the hidden link; and the fold condition you asked for by name. Keep them?" My pick is to keep them.
- (ii) Take the three clauses out of lines 284, 285 and 290 before the merge, and leave them in C-080 and C-085 until he says.

Until one of these is done, W-103's binding must list the three as "not in the text his answer replied to".

**3. The approved text's description of "hidden information" is false as worded.**

*Where:*

- `theory/CURRENT-POSITION.md:279`: "the shared information of a pattern's unfolding, the part of the link between a place's distance from the centre line and its depth below A that a surface adding what arrives by the two arms, at an even split, cannot see".
- The same reading, in plain words, is in what Will was shown (line 5290, item 3: "the hidden link between distance from the centre line and depth below the top … appears from a start that had none").
- It is also in PLAIN-WORDS.md:13 and :36, TC-043:36, C-081:18 and :28, and C-084:28.

*The adversarial case.* I computed, in Python, the Lean definitions `TheWall.fold` (a surface place's amount kept; any other place's amount halved onto its cell and its mirror cell) and `sharedInfo` (relative entropy from the product of row and column totals over the grand total). I compared hidden information with the plain link between a place's distance cell and depth cell, meaning their mutual information over the pattern. The script is in the scratchpad and the numbers are below:

| Pattern | Hidden information | Plain distance–depth link |
|---|---|---|
| Amount almost all on one place (distance cell 2, depth cell 0, three bands) | 0.693 (log 2) | 0.000 |
| Item 3's own start, `ringRun 0` = (1, 2, 1) on two bands | 0 | 0.085 |
| Folded product of u = (1, 2, 3) | 0 | 0.120 |
| The trunk's place weights on two bands, 1 : 6 : 3 | 0.010 | 0.038 |

So "the part of the link" can exceed the whole link, and the start of item 3, said to have no hidden link, has a plain link between distance and depth.

*What the number is.* The unfolding puts half of each place's amount on the cell its arm down reaches (its distance cell) and half on the cell its arm across reaches (its depth cell), in both orders. Hidden information is the total amount times how much the cell one arm reaches tells you about the cell the other arm reaches, when the two arms are not told apart. Places outside always sit no deeper than they are far from the centre line, so distance and depth are always linked in the plain sense. Forgetting which arm is which removes that built-in link.

*Fix:* tell Will before the merge, in one plain sentence, and propose this wording for line 279. Change the line only on his word, because it is theory text:

> "Hidden information" names one number (record C-081): put half of each place's amount on the cell its arm down reaches and half on the cell its arm across reaches; the number is how much the cell one arm reaches tells about the cell the other arm reaches, the two arms not told apart, times the total amount. A surface adding what arrives by the two arms, at an even split, sees only how much reaches each cell, so it cannot see this number.

If the merge goes first:

- put dated notes in TC-043 (after line 47), C-081 (picture and "In plain words"), C-084:28 and PLAIN-WORDS items 3 and 6, saying that the "link between distance and depth" wording is a name and not a description, with the single-place counterexample;
- record in W-103's binding that the line-279 gloss is under question to him.

### Should-fix

**4. `CURRENT-POSITION.md:285`: "So item 6 does not hold round the axis." claims more than item 3 shows.**

Item 6 is a theorem whose condition, one profile of rates on both kinds of link, the ring medium does not meet. In `Trunk.Arrow.ringRate`, down links carry `ringP i = 2(i+1)/(2i+1)` and `ringQ`, while across links carry 1. What item 3 shows is that item 6's conclusion fails round the axis for a medium outside item 6's condition.

*Fix (theory text, so with his word, or with finding 3's question):* replace the sentence with "So the conclusion of item 6 does not carry over round the axis: once the rings are counted, this medium's rates down and across differ, so it does not meet item 6's condition." Make the same correction in TC-043:92 ("item 3 shows it fails all the way round") and PLAIN-WORDS item 6. Until then, add a dated note in TC-043.

**5. Two small overstatements in items 1 and 3.**

- (a) `:283` "If every place's answer is in the records' class with slope at most one". `trunk_no_lit_low` is stated for `trunkWith n P g`, with one answer rule `g` for every place; the stores may differ by band. Fix: "If every place answers by the same rule, one in the records' class with slope at most one, …".
- (b) `:285` "the medium rests at the count of places". `ring_rests_at_count` proves that `volP` is a resting pattern (`netFlow (ringRate 2) volP = 0`), not that it is the only one. TC-043:67 and :70 ("The pattern at which that spreading rests is `volP`") and PLAIN-WORDS item 3 ("the pattern that spreading rests at") read it as unique. Fix: "the count of places of items 1 and 2 is a resting pattern of the medium", and "a pattern" in place of "the pattern" in TC-043 and PLAIN-WORDS.

**6. Stale "no candidate record" statements remain.**

- `theory/proofs/CLAIM-MAP.md:81` and `theory/formalization/LEAN.md:109` say of the five #203 modules "They have no candidate records".
- `FORMAL-STATEMENT.md:171` (K5l) says "`ArrowRate`, which has no candidate record".

All three are false since C-081 to C-085, and TC-043 touches CLAIM-MAP.md and K5l without correcting them. Fix: add to each a dated note, "Candidate records since TC-043 (tracker #213): C-081 HiddenInformation, C-082 ConeStateSpace, C-083 ConeMirror, C-084 ArrowRate, C-085 FoldCondition." Then re-pin the research documents set if LEAN.md is pinned.

**7. `CURRENT-POSITION.md:290`: "and it gives the pairing no meaning" credits his yes with a limit he did not state.**

The question he answered said the fourth equivalence "conflicts with your own ruling W-091, that the angle measured from the top point has no meaning in the theory … which would undo W-091 for that one point" (line 5306). He said nothing about meaning. Reading the yes narrowly is right, but it is an agent's reading. Fix: "…sets aside his ruling … (W-091); no meaning is given here to the pairing". The same applies to `theory/current.md:65` ("his answer sets W-091 aside … and gives the pairing no meaning"). The CLAIM-MAP and claim-map.json notes ("it is given no meaning"), the W-091 binding note and W-103's binding already put it impersonally or as the row writer's reading, which is correct.

**8. Plain language: the subsection uses terms Will was never shown, where a plain phrase carries the same meaning.**

He answered the 5290 rewording, not these lines. Replacements that keep the meaning (theory text, so with his word; they can go with finding 3's question as "and tidy these lines without changing what they say"):

| Line | Replace | With |
|---|---|---|
| 281 | "sharp casting" | "each place sends what it casts wholly to the two places its arms reach" |
| 281 | "no drive" | "nothing fed in from outside" |
| 283 | "in the records' class with slope at most one" | "answers by a rule of the records' class, never answering more strongly than it hears" |
| 285 | "checked in floats only" | "checked by computer arithmetic, not proved" |
| 285, 290, 291 | "surface places as half cells" | "places on the surface counted as half places" |
| 290 | the last sentence before "None of this" | "With places on the surface counted as half places, a spreading started at any pattern with no hidden information and something at every place heads, at first, only toward such patterns, exactly when its rates down and across are the same on every link." |
| 291 | "one profile of non-negative rates on both kinds of link" | "the same non-negative spreading rates down as across, link by link" |

### Notes

**9.** `CURRENT-POSITION.md:83` still states W-091 without qualification, and nothing there points to the set-aside at line 290. That follows from TC-043's "no existing line changed", and item 5 quotes W-091 and states the set-aside. A pointer at line 83 would need his word. The scope is right everywhere I looked: only the fourth condition, slice and round forms; the dual interior, the interior residual, IRV, the interior share, the circle-segment formula and the opposing sentence stay out.

**10.** TC-043 part (b) uses the line numbers of the 307-line text, while its item 5 uses the new ones:

- TC-043:111 "(line 211)" is now 213;
- TC-043:118 "Line 73" is now 75;
- TC-043:88 "line 106" is the new number.

Add one sentence: "Line numbers in part (b) are those of the text at the draft; 211 is now 213 and 73 is now 75."

**11.** Line 281 frames items 1 to 3 with the shared-out reply, sharp casting and the stores. Item 3 uses none of them, only the bands and the places' weights; TC-043:68 says so, but the approved text does not. These are extra hypotheses, so the line is harmless. Optional: add "(item 3 uses only the bands and the places' weights)".

**12.** Things to check at the commit:

- `test_research.mjs` should pass 18 of 18 once the six documents are tracked;
- the research pin's `atCommit` (still `2987aedf`) is to be set at the commit;
- `check_all.py` and `make check` were not run by me or by the applier.

Merge only on a clean `check_all` of the commit.

**13.** In C-085, "Why it matters", first bullet, the chain "a length-only medium gives the fold's condition exactly at 45°, so … C-084's arrow applies" is a reading, not a theorem. `rateRatio` is one ratio, while `tangent_all_iff` needs forward and back rates to agree link by link. The chain holds because at 45° every link has length one, but no Lean statement ties them. Label it "by reading, not a Lean theorem". The record is not approved text.

## Checked and found right

These were checked against the brief's questions and are not findings:

- Each of the six items names its lattice size where it matters: n bands, two bands or more for item 2, two bands for item 3. Floats-only claims are labelled, and which bounds are proved and which are not is said.
- His choices are named only where they are his (W-097, W-098); the reply, the store and answer laws, sharp casting, the media and the one-slice encodings are labelled as agents'.
- No word gives A, the 45° angle, the pairing, the inside of the cone or activation a meaning, apart from finding 3's gloss, which is about the number and not about A.
- The W-104 sentence is exact and labelled "(pasted text)". Its approval by his typed yes is in W-104, though line 63 itself does not say so, as at W-099.
- The C-081 to C-085 statements match the Lean names they cite, and their hypotheses are as stated. Status is `proved`, adopting nothing, and the dated notes are correct apart from findings 1, 3 and 6.

## Not checked

- The tracker: I have no access, and #213's existence and fields are the lead's.
- The empirical roadmap in `records/runs/20261113-empirical-roadmap/`.
- The `CLAUDE.md` and `research/history/` changes (tracker #214).
- `check_all.py` and `make check`.
- The 3-to-8-band float check behind item 3 (not rerun).
- The literature notes in C-081 to C-085.
- Whether `reproduce.sh` as committed reproduces my build.

## Recheck of 06be791d + ebe28617 (tracker #213)

tracker #213 · reviewer: starscream (did not write the fixes; alpha-trion did) · 2026-11-13 · agent-written

**Reviewed commit: `6f81534a`** (branch `claude/head-b7231f99-20261113`, clean), against `5b4cd491`. `git ls-tree` at `5b4cd491` gives exactly the blob ids in the table at the top, so the base is the state I reviewed. The commits rechecked:

- `cc34abe7`: commit A, records only;
- `06be791d`: the six lines of the approved text;
- `ebe28617`: commit B, the records for those lines;
- `e0044c20` and `6f81534a`: ledger rows 481 to 483;
- `5350b4c9` and `36580ae9`: notes for the restart.

**Verdict: pass with changes (5 findings: none must-fix, 2 should-fix, 3 notes).**

- All 13 findings are closed, or handled as the record says (finding 9 was left out on purpose).
- Each of the six corrected lines says what the Lean says, or less.
- The new description of hidden information is exactly right.
- The records say accurately what Will was shown and what he answered.

### What I reproduced

- **Lean.** No Lean file is in the diff, and the six module sha256 prefixes are unchanged (`1bf591d0`, `750a90fc`, `8800277f`, `639d3ce4`, `339fd7a2`, `eb905f04`).
  - `lake build Obelisk.Trunk Obelisk.FoldCondition Obelisk.ArrowRate Obelisk.HiddenInformation` completed (9002 jobs).
  - I ran `lake env lean check/<M>Axioms.lean` for the four modules (146, 116, 68 and 91 reports). Every report names only `propext`, `Classical.choice` and `Quot.sound`, and none names `sorryAx`.
  - Every theorem the corrected lines rest on is in those reports: `tangent_all_iff`, `sharedInfo_eq_zero_iff`, `trunk_no_lit_low`, `ring_rests_at_count`, `ring_rest_hidden`, `arrow_fails_on_trunk`, `arrow_cone_le` and `arrow_cone_antitoneOn`.
- **Hidden information, recomputed.** I wrote a fresh script, `recheck_hidden.py` in the session scratchpad. It computes line 279's words literally:
  - draw a unit of amount by weight;
  - draw one of its two halves at random;
  - let X be where that half lands and Y where the other half lands;
  - take the total amount times the shared information of X and Y.

  I compared this with the Lean `sharedInfo (TheWall.fold v)` on 2000 random patterns of 1 to 6 bands, some with empty places. The largest difference was 1.4e-14.

  Two patterns with the same arrivals, (0.5, 0.5), carry different hidden information: log 2 for one place off the surface, 0 for the folded product of (½, ½). So "cannot see this number" holds. My original table reproduces: `ringRun 0` gives 0 and `volP` gives 0.0101.
- **Transcript.** A script checked that all nine blocks of `AS-PUT-TO-WILL.md` equal the head transcript at the lines named.
  - The lines are 5290, 5300, 5306, 5310, 5858 (the question, the two buttons and the recap of the next-step call), 5863 and 5867.
  - Lines 5864 to 5866 are system and queue entries, so no message of his came between 5863 and 5867.
  - Line 5867's metadata has the same form as his typed messages (origin human, prompt source sdk), so "typed or clicked not shown" is right.
  - Row 481's quote equals line 5300, and row 483's "go" equals line 6428.
- **APPROVALS.** Against `094265ff`:
  - Rows 1 to 148 are byte-identical except W-091. In W-091 only `binding` changed, by an append, and it is unchanged since `5b4cd491`.
  - W-103 and W-104 are rows added in this issue. In `cc34abe7` their `topic` and `input` were rewritten for finding 1, with a dated "Corrected" note in `input` that gives the old claim.
  - W-103's `binding` was only appended to, in `cc34abe7` and again in `ebe28617`. No other field of either row changed.
- **Checks at `6f81534a`.**
  - `check_docs.py`: PASS (1148 documents).
  - `check_proofs.py`: PASS.
  - `claims_register.py check --citations`: PASS.
  - Plain `check` fails with "stale", which is expected until tracker #214's regeneration and is not a finding.
  - `check --statements --rebuild-out <scratch>` writes output identical to `checks/B/claims_register_statements.out`, apart from the scratch path: 375 rows, sha256 `ead98ebe…`.
- **What the register rebuild would change.** I compared the rebuilt register with the committed one row by row:
  - Added: exactly CL-239 to CL-244, at lines 279, 281, 283, 285, 290 and 291, each with approval key W-103 and the quote "yes with the fourth 45° equivalence added too".
  - Changed: CL-230, -231, -232, -234, -237 and -238, and only in `status` (now retired) and `note`.
  - No other row changes, and the 19 refused lines (18 carrier lines and one claim-map row) are as before.
  - CL-229 (line 63), CL-233 (284), CL-235 (287) and CL-236 (289) keep their ids, because their text did not change.

  This is the rebuild scope I would expect. Finding R2-2 is about what the six new rows will say.

### The 13 findings

| # | State | Evidence |
|---|---|---|
| 1 | closed | `AS-PUT-TO-WILL.md` is verbatim (checked above). PLAIN-WORDS:5 has the wording I proposed. The correction is also made in: W-103 `topic`/`input`; W-104 `topic`/`input` (2); TC-043:9, :13, :17 and :228; `current.md`; `decisions.md`; PANEL-BRIEF; FORMAL-STATEMENT; `changes/README.md`. Ledger row 481 holds line 5300. One leftover is R2-1. |
| 2 | closed, by route (i) | Line 5863 names the three clauses, and its pick says "keep the three sentences"; his answer at 5867 is "Yes, push it". W-103's binding names the three clauses (TC-043:15, :228). Reading his answer as keeping them is labelled as a reading. He was offered "Show me first" and did not choose it; TC-043 records both buttons. |
| 3 | closed | Line 279 is exact (recomputed above). Notes are at TC-043:51, C-081:20 and :32, C-084:30, PLAIN-WORDS items 3 and 6, and W-103's binding. One leftover is R2-3. |
| 4 | closed | Line 285 is true. `ringRate = halfRate4 ringP ringQ flatOne flatOne`: on two bands, down links carry (2, 2/3) and across links (1, 1). Item 6 takes `halfRate p q`, one profile for both kinds of link. Notes are at TC-043:96, PLAIN-WORDS item 6 and FORMAL-STATEMENT J6e. |
| 5a | closed | Line 283. `trunk_no_lit_low` takes one rule `g` with `Response g γ` and `γ ≤ 1`. In that class `g(y)/y` falls strictly to the limit γ as y goes to 0, so `γ ≤ 1` holds exactly when `g(y) ≤ y` for every `y > 0` (indeed `g(y) < y`). "Never answers more strongly than it hears" is exact. |
| 5b | closed | Line 285 says "is a resting pattern". TC-043 item 3 says "a pattern", and PLAIN-WORDS item 3 has a note. |
| 6 | closed | Notes in CLAIM-MAP.md, LEAN.md and FORMAL-STATEMENT K5l. Re-pinning the research contract is left to #214. |
| 7 | closed | Line 290, `current.md:65`, PANEL-BRIEF:43. |
| 8 | closed | All seven replacements in my table are made. On line 290, "along" is better than my "toward", since the Lean statement is tangency. The step from "a positive pattern with no hidden information" to "a folded product of a positive profile" uses `sharedInfo_eq_zero_iff` (rebuilt, clean) plus a step TC-043 labels "by reading". I checked that step: a positive table a⊗b equal to its own mirror has a ∝ b, so it is u⊗u, and the fold determines the pattern. `tangent_all_iff`'s "only if" uses only positive patterns, so "exactly when" holds as worded. |
| 9 | not applied, as recorded | It needs his word, and it stands as a note. |
| 10 | closed | TC-043:110. |
| 11 | applied | See R2-4. |
| 12 | carried | Commit A's table includes `make check` and `test_research` 18 of 18; I did not rerun it. At the tip, the register, the pins, the research contract and the test expectations are stale on purpose until #214's regeneration. "Merge only on a clean `check_all` of the final tip" still applies. |
| 13 | closed | C-085, "Why it matters": the chain is labelled "by reading, not a Lean theorem". |

**The six lines against the brief's tests.**

- Each line is true to the Lean, as the rows for findings 3, 4, 5a, 5b, 7 and 8 above show.
- None claims more than before; each says the same thing or less.
- None gives a meaning to A, the 45° angle, the pairing or the inside of the cone. Line 290 now says "no meaning is given here to the pairing".
- The terms finding 8 listed are now in plain words. The technical words that remain ("resting state", κ, λ, γ, "dual" with its gloss in the same line) were already there and were not in that list.

### New findings

**R2-1 (should-fix, records only). Finding 1 left two leftovers.**

- `theory/APPROVALS.jsonl` W-104 `input` (2) ends "which approves the draft with this sentence in it".
- `theory/changes/TC-043-…md:175` says "his typed answer (W-103) that approves the draft with the sentence in it".

He answered the session's summary at line 5290, not the draft. The summary did carry the sentence in his pasted words, so the approval itself stands.

*Fix:* replace the first with "read as approving this sentence, which the summary at line 5290 gave in his pasted words". Replace the second with "his typed answer (W-103) to the head session's summary, which gave the sentence in his pasted words (line 5290)". Each gets a dated "Corrected" note, as in the other finding-1 corrections.

**R2-2 (should-fix, bookkeeping; best done in #214's regeneration, before the push). The six new register rows will credit the wrong word with their wording.**

CL-239 to CL-244 will carry approval key W-103 with the quote "yes with the fourth 45° equivalence added too". That word was given at 14:22, before the corrected wording existed. The word for the corrected wording is "Yes, push it" (row 482). No APPROVALS `verbatim` holds it; it is only in W-103's `binding` note. A reader of a register row alone would credit the earlier yes with text it never answered. The retired rows will also not point at the rows that replace them.

*Fix* (the head's to decide, W-066):

- (a) Add six `claim_successions` entries in `theory/claims-bindings.json`, one per corrected line:
  - CL-230 to line 279, CL-231 to 281, CL-232 to 283, CL-234 to 285, CL-237 to 290 and CL-238 to 291;
  - each with `approval` W-103 and this reason: "Wording corrected after review (TC-043, 'Corrections after review'); his word for the corrected wording is 'Yes, push it' (ledger dec-20261113-yes-push-tc043-with-fixes, row 482), recorded in W-103's binding; he was not shown the lines word for word."
  - The CL-176 entry is precedent for a correction-only succession under the original key.
- (b) If #214's command does not keep successions, put the same sentence as a `tc_note` on CL-239 to CL-244 instead.

A separate approval row for "Yes, push it" would be the cleanest record, but it is outside what this brief allowed. That one is the head's call.

**R2-3 (note). "Hidden link" survives as a bare name.**

It appears in C-085:16, :18 and :36, PANEL-BRIEF:100 and FORMAL-STATEMENT row C8, each time as "no hidden link", meaning no hidden information. As a name it is not false, and these places were outside finding 3's list. But C-085 has no pointer to the C-081 note, and the panel brief is the page meant for questioning.

*Optional:* add a one-line dated note to C-085 and to PANEL-BRIEF:100: "'no hidden link' means no hidden information; it is a name, not a link between distance and depth (C-081, note under the picture)."

**R2-4 (note). The parenthesis I proposed for line 281 is slightly loose.**

The parenthesis reads "(item 3 uses only the bands and the places' weights)". Of that frame, item 3 does use only the bands and the places' weights, that is, the count all the way round. It also uses the even halving built into hidden information's definition at line 279. That halving is the number's definition, not his even-split choice, and item 6 uses the number the same way in a flat slice. Item 3's own medium is stated within item 3. So the parenthesis is true as read, and needs no action. I note it because the words were mine.

**R2-5 (note). The WIP commit lands on `main` as its own commit.**

`06be791d` ("WIP … commit B in progress, not checked") holds the six lines alone. On a fast-forward it lands on `main` as its own commit, with the approved text one commit ahead of its records. It is harmless, it cites tracker #213, and nothing needs rewriting.

### Not checked

- Tracker #214, its new command, the regenerated register and pins, and anything about the push.
- `make check`, `check_all.py`, `check_research.mjs` and `test_research.mjs` at the tip. They are stale on purpose, and must be run on the final tip.
- Commit A's check table, which I did not rerun at `cc34abe7`.
- The 3-to-8-band float check behind item 3.
- The MANIFEST of the preserved temporary folder, and the RESUME steps beyond reading them.
- The tracker.
