# Survey of the theory text against Will's words of 2026-11-10

Agent-written, 2026-11-10, by the `starscream` reviewer, as a read-only survey for the lead (Claude Code session `62d1a55c`). It is a survey, not a review of a result. Per the brief there is no tracker issue, because the owner's rules for this line of work do not use the tracker. Nothing was edited, nothing was committed, and this file is the only one written.

**What was surveyed.** The working tree on top of `ce12dcf`, uncommitted. `git diff --stat ce12dcf -- theory` gives 45 files changed, +1423 and -298. Because the tree is uncommitted, every line number below holds only for this tree.

**What it was measured against.** `theory/APPROVALS.jsonl` W-085 to W-091, and the ledger `research/history/decisions.jsonl`, rows dated 2026-11-10 and 2026-11-11. Where his own words are quoted, they come from the `quotes` field of the ledger or the `verbatim` field of the approvals file. The reconciliation register `records/runs/20261110-reconciliation/REGISTER.md` already lists some of these conflicts. Where it does, the register item (R-n) is named, and this survey does not re-argue it.

**Classes.**
- **(a) bookkeeping**: the content follows from a ruling Will has already given, or the fix is wording, a citation, a note or tooling. One caveat applies: W-066 keeps "the theory text" under Will's word. By the precedent of his clicks for the TC-032 and TC-036 carriers (`dec-20261110-update-downstream-carriers`, `dec-20261110-update-carriers-tc036-click`), carrying a ruling into the carriers is put to him as one click. That applies to items 4, 13, 27 and 28. No such click exists for TC-035 (W-090).
- **(b) needs Will's word**: two approved sentences, or a sentence and his later statement, disagree, and only he can say which governs.
- **(c) research**: the text's object, or its relation to his statements, has to be worked out before anything can be put to him.

## Checks run

- `python3 .github/scripts/claims_register.py check --statements`: **exit 1, FAIL, 64 differences.** These are 0 statement, 0 status and 0 approval differences; 22 rows gone; 0 returned; 14 added; 0 duplicates; 0 missing pointers; 28 refused (27 carrier lines and 1 claim-map row). The register's sha256 `27f67b4a…` is unchanged by the check. TC-035's own run had recorded 56 differences, so the count has grown since. The 22 gone rows include all the CURRENT-POSITION angle-test rows (CL-029, -030, -031, -033, -034, -199, -206, -207) and the drawing-based rows CL-195 and CL-198. The 27 refused carrier lines are CURRENT-POSITION 25, 27, 35, 37, 69, 71, 79, 110, 140, 273, 275 and 283, plus RULES 26, 29, 51, 52, 139, 143–148, 150, 158, 159 and 162. The builder refuses lines that carry a W- tag or a dated note, so while any line is refused, `build` writes nothing (see item 32).
- `python3 .github/scripts/claims_register.py check --citations`: **exit 0, PASS.** It covers 285 rows and 2951 fields: 499 TC- citations, 257 W- citations, 631 approval keys and 4 successor ids all exist. It checks existence only.

## Findings

Ordered roughly by weight. Each item gives the locations, the exact words, what they conflict with, and the class.

1. **The two words for what sits in the space disagree with each other.**
   - Text: CURRENT-POSITION.md:23 reads `The cell is the one unit; expression and content are no longer units. [W-018]`. THEORY.md:49 reads `The word "expression" is kept in this document only where a historical ruling is quoted` and `Neither is a unit of the theory now`. ONTOLOGY.md:154 reads `since TC-020 the outside is filled by cells`.
   - Conflicts with: his correction of 2026-11-10, `i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space.` (`dec-20261110-expression-sits-cell-is-unit`). His answer the same day pulls the other way: `yeah that's right.` to the head's question whether expressionspace is only the name of the region where cells sit, with expression "not coming back as a thing of its own" (`dec-20261110-expressionspace-is-region-name`).
   - Consequence: the text still says "expression(s)" at CURRENT-POSITION.md:59, 65, 71, 102, 231, 239, 269 and 283. Under W-018 those uses are stale; under the correction they are right. Each reading makes the other half of the text wrong. **(b)**, R-7.

2. **A cell is still written as a thing that is placed and moves, beside "a fixed place".**
   - Text: CURRENT-POSITION.md:25 reads `A cell is both what persists and what is placed; it is located at a point outside the cone with coordinates on the three axes, one point per moment at which it is present. [W-018] Will: "cell is "a fixed place"." [W-090]`. Line 31 reads `Configuration (the cells present at the moment, each at its position)`. The same picture appears in SYNTAX.md:51 (`place c s` indexed by moment), RULES.md:25 A9 (`one position per cell per moment`), ONTOLOGY.md:39 (`one point per moment`), SIGNATURE.md:76 Σ-F7, LEAN.md:37 and CLAIM-MAP.md:375 (`place per moment`).
   - Conflicts with: W-090, `yes, cell is "a fixed place".`, together with `"cell" is the unit of space.` A unit of space is not "what is placed" and has no "point per moment". W-090's binding leaves open "what a fixed place carries; what, if anything, changes between moments".
   - Line 25 now holds two pictures in one paragraph. **(b)**, R-13.

3. **"Fixed" is stated without the qualification he asked for.**
   - Text: CURRENT-POSITION.md:25 reads `Will: "cell is "a fixed place"."`, alone.
   - Conflicts with: `i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear.` (`dec-20261110-fixed-is-coordinate-transformation`). The ledger records that the text does not reflect this, and that the Lean `FixedCells` reads a fixed place literally.
   - Nothing in any carrier says "coordinate transformation". **(b)**.

4. **Answers withdrawn by W-090 are still stated as current in every carrier.** No carrier cites W-090; TC-035 touched CURRENT-POSITION only.
   - THEORY.md:47: `A cell's position may differ between moments in height, direction and departure (TC-020, W-017, W-024, W-025). A turned cell is the same cell: identity is by label at the level of the theory (TC-020, W-026).`
   - THEORY.md:20: `that a cell's height and direction may differ between moments`.
   - THEORY.md:61: `at the level of the theory, identity is by label (TC-020, W-026)`.
   - THEORY.md:108: `A cell's height and direction may both differ between moments.`
   - THEORY.md:367: `(identity is by label at the theory level, W-026)`.
   - RULES.md:26 A10: `A cell's height and direction may differ between moments`.
   - RULES.md:122: `with azimuth free and identity by label ("same cell")`.
   - RULES.md:158 E4: `identity is by label at the level of the theory ("same cell" after a turn)`. The RULES.md:153 note says "The content-identity item stays".
   - SYNTAX.md:52: `height and direction may differ between moments`.
   - SIGNATURE.md:36 Σ-S9: `its height and direction may differ between moments (W-017, W-024, W-025); a turned cell is the same cell (W-026)`. SIGNATURE.md:62 Σ-F28 says the same.
   - ONTOLOGY.md:49: `height and direction may change between moments`. ONTOLOGY.md:134: `its height and direction may differ between moments, and a turned cell is the same cell`.
   - CONNECTED-RESEARCH.md:21: `a cell's height and direction may differ between moments`. CONNECTED-RESEARCH.md:154: `a cell's direction and height may change between moments, so such movement is no longer excluded by the geometry`.
   - GAPS.md:389: `A cell's height and direction may differ between moments`.
   - CLAIM-MAP.md:205 (`once azimuth is free (W-024)`), CLAIM-MAP.md:379 (`no azimuth field (azimuth free)`, `turnModel`) and CLAIM-MAP.md:405 (`identity across moments is the Cells label (Will D7: a turned cell is the "same cell")`).
   - Conflicts with: W-090, whose binding says W-024, W-025 and W-026 "are withdrawn". **(a)**, subject to the click caveat above.

5. **CURRENT-POSITION.md:25 says less about where a cell can sit than line 27 does.** Line 25 reads `located at a point outside the cone`; line 27 reads `cells may sit exactly on the surface`. W-089's binding records "a cell is located at a point on or outside the cone (CURRENT-POSITION line 25)", which is not what line 25 says. **(a)**.

6. **The agent and motion sentences have lost their object.**
   - Text: CURRENT-POSITION.md:35 reads `an agent is whatever moves cells toward a target pattern ... Nothing here says how cells move (W-050)`. CURRENT-POSITION.md:275 reads `The theory itself does not say how cells move. [W-050]`. The same words appear in THEORY.md:59 and 164, SYNTAX.md:14 and 76, ONTOLOGY.md:134 and CONNECTED-RESEARCH.md:114.
   - Conflicts with: W-090, a cell is "a fixed place". The W-090 binding lists W-054, W-050 and the "A." answer as "Not withdrawn, and listed for reconciliation".
   - Separately, THEORY.md:59 still opens with W-008's superseded definition, `An **agent** is what works on content such that, to some varying degree, that content is expressed`, as the live sentence, with W-054 only in a trailing note. That part is (a).
   - **(b)** for the substance, R-6 and R-13.

7. **Departure is still measured "at the cell's current height".**
   - Text: CURRENT-POSITION.md:61 reads `Will: "we're ditching the fixity of the height when measuring the departure ray." Departure is still measured from the surface at the cell's current height`. THEORY.md:108 says the same.
   - Conflicts with: W-090. "Current height" presupposes a height that changes; W-017 stays and is listed for reconciliation. **(b)**, R-13.

8. **A measure along a line from A is given a role.**
   - Text: CURRENT-POSITION.md:61 reads `the measuring frame is A (... "We can use distance from A as the way to measure and then triangulate our way to "3"", W-022 ...)`. THEORY.md:108 reads `the measuring frame is $A$`.
   - Conflicts with: `what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?` (`dec-20261110-measures-from-a-kept-no-meaning`), and W-091. Making distance from A "the measuring frame" gives it a role, and a role is more than a quantity. **(b)**.

9. **"Departure measures compatibility" gives a measure a meaning with no hypothesis behind it, and "compatibility" now carries two senses.**
   - Text: CURRENT-POSITION.md:61 reads `Departure measures compatibility: zero departure is full, and greater departure is lower. A cell is compatible with A when it can be placed in A's space at all.` Also THEORY.md:110; RULES.md:28 A12, 52 D10 and 94 T12; SIGNATURE.md:113 Σ-P11; ONTOLOGY.md:48 and 52; CONNECTED-RESEARCH.md:21 (`Departure measures graded compatibility`) and 77 (`Obelisk's surface is a reference for compatibility`); TRACE.md:41.
   - Conflicts with: his inclusion bar, `dec-20261110-inclusion-bar-hypothesis-testable`: "If there is a reason behind a measurement, that is a hypothesis, and the question becomes whether it can be tested". Nothing states what compatibility predicts or how it would be tested. "Placed in A's space" conflicts with "a fixed place".
   - CURRENT-POSITION.md:207 uses the word in a logical sense, `A statement can be compatible with A without following from A`, so the text carries two meanings of one word.
   - This is approved text (S51; G24 Q20c "yes"). **(b)**, and the hypothesis question is **(c)**.

10. **The cylinder is an invariant in the text, and he later said there is no cylinder.**
    - Text: CURRENT-POSITION.md:69 reads `Will: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." [W-088]`. The same words appear in THEORY.md:98 and SIGNATURE.md:53.
    - Conflicts with: `you're still missing it. there is no cylinder. there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone.` (`dec-20261110-no-cylinder-only-right-angle-law`). The ledger itself says "Whether this is a ruling replacing W-088's wording is not stated".
    - No carrier states which cylinder is meant: "radius 1, up to A's height" is only the session's reading in W-088's binding. No carrier states the right-angle law either. **(b)**, R-4 and R-5.

11. **The residual space and residual volume have no constructible object.**
    - Text: CURRENT-POSITION.md:71 reads `This geometric state space is the enclosing region determined from the configuration ... Its drawing rule stays open (§12).` CURRENT-POSITION.md:283 repeats it. Line 283 is itself in §12, so §12 cites itself, and it contains no drawing rule.
    - The same construction appears in THEORY.md:116–138 (`A **drawing rule** maps the configuration to its enclosing geometric **state space**` and `The general theory does not select one drawing rule.`), RULES.md:22 A6 (`Lean's StateSpace never encoded it (drawn does)`, where `drawn` is archived), SIGNATURE.md:76 Σ-F7 (`The enclosing geometric state space, residual space and residual volume are fixed by this set`) and SIGNATURE.md:79 Σ-F10, and ONTOLOGY.md:11 (`The drawing rule for the aggregate expression stays open (§12)`).
    - Conflicts with: W-085's binding, "No drawing rule replaces them", and W-087's, "the residual space and residual volume L3 is defined on ... stay exactly as they are". These two cannot both hold unless something other than a drawing builds the region.
    - Also on line 71: the containment question was put as `"must the envelope contain every cell?"`, and the envelope is the archived basis. **(b)**, R-2.

12. **H1 and "whether the gap reaches zero" have lost their object.**
    - Text: CURRENT-POSITION.md:75 reads `no rule on whether the gap reaches zero. H1 (hypothesis): "the surface is an asymptotic limit."` THEORY.md:385–387 says the same.
    - Once cells are fixed places and drawings are archived, nothing in the text says what approaches the surface or what the gap is. **(b)**, R-3, held with R-1.

13. **L3's approved definition stands against his "reading" statement.**
    - Text: CURRENT-POSITION.md:126 reads `L3 is the normalized signed change in residual volume`. Line 130 reads `L3(W) = n(gap at t′ − gap at t)`. Line 138 reads `A single record is an instance ... It is not a reading.` The trace paragraph at line 271 says the same, as do THEORY.md:170–202 and RULES.md:49 D7, T5 and T6.
    - Conflicts with: `i think literally what i take L3 to be is a reading. no "moment" or anything like that. some reading of the relative positioning of charged expressionspace vs the cone surface. ... we should wait to figure out what L3 measures or what it even is.` (`dec-20261110-l3-is-a-reading-hold`). W-087 says "L3 is L3 nothing has changed", and his click `Not yet, discuss first` holds the text.
    - This is held on his word, so it is correctly unchanged. It is listed because it is the largest open conflict. **(b)**, R-1.

14. **§5's energy sentence has no object, and his energy statement has no place in the text.**
    - Text: CURRENT-POSITION.md:193 reads `change in residual volume are distinct quantities`. Line 195 reads `Density describes the energy required to reduce a unit of residual space.` Line 197 reads `Geometric residual and hypotheses about its forms remain distinct but linked.` THEORY.md:346–350 says the same.
    - Conflicts with: item 11 (the residual space has no object), and his statement `what the coordinates fundamentally represent is gradients of energy` (`dec-20261110-coordinates-represent-gradients-of-energy`, a statement, not a ruling). That statement also sits uneasily with CURRENT-POSITION.md:51 and 59 (`true scales`; `equal steps are equal amounts`). **(c)**.

15. **The cone's interior as fixed reference geometry, against his statement about the innards.**
    - Text: CURRENT-POSITION.md:65 reads `The cone and its interior are theoretical reference geometry.` Line 15 reads `If the axiom under operative observation changes, so too does the interior space, definitionally.`
    - Set against his statements `the field it generates (as in physics) is very much determined by its innards` and `the theory should leave the door open to ... some sort of feedback mechanism between interior and exterior dynamics` (statements, not rulings). The TC-036 settlement kept line 65. **(c)**, R-14 and R-16.

16. **The second sentence of line 65 names shapes that are now archived.** CURRENT-POSITION.md:65 reads `distinguishes it from later enclosing or diagnostic shapes`. The enclosing shapes it means (hull, shadow or tent, the other drawings) are archived by W-086, so the clause now points only at history. **(a)**.

17. **The cell-rulings paragraph keeps a withdrawn answer.**
    - Text: CURRENT-POSITION.md:273 reads `settle the unit (the cell), the withdrawal of height and azimuth fixity`. The same paragraph lists `two cells at one point ("unclear")` as open.
    - Conflicts with: W-090. The azimuth half rests on W-024, which is withdrawn; the height half rests on W-017, which is kept. TC-035 (its item 3) left this for his word. Whether "two cells at one point" still has an object, now that a cell is a place, is also his. **(b)**.

18. **"Each application declares cell identity" decides a question W-090 left open.**
    - Text: CURRENT-POSITION.md:102 reads `Each application declares cell identity across records.` RULES.md:158 says the same.
    - Conflicts with: W-090's binding, "Not decided by it: ... how cells are identified across records". The approved sentence (CL-208, under INTERIOR) said "content identity"; "cell" is TC-020's substitution. **(b)**, low weight.

19. **Activation is carried by cells.**
    - Text: CURRENT-POSITION.md:108 reads `a system of identical cells at activation x has L2 = x whatever their number. Whether a cell with activation 0 is present in the configuration is open`. THEORY.md:146 says the same.
    - If a cell is the unit of space and expression is what sits in it, then whether activation belongs to the cell or to what sits there is open. W-082 uses his own words "actors (cells agents whatev)". **(b)**, low weight.

20. **The text quotes, as Will's first-person words, a summary he pasted in.**
    - Text: CURRENT-POSITION.md:217 reads `> I approved the formal encoding (RULES.md) in five items ...`, a blockquote in his voice.
    - The words come from the 2026-10-12 pasted attachment (APPROVALS S52, `source.attachment` a composer paste). The register treats S45, from the same paste, as "approved ... from a pasted summary". The approval is real; that he typed these words is not established. The RULES.md it approves has since changed: A10 withdrawn, §E archived. **(a)**: label it as his pasted approval text.

21. **Aggregate reconstruction is still listed as open work after the envelope was killed.**
    - Text: CURRENT-POSITION.md:269 reads `reconstruction of the aggregate expression`.
    - Conflicts with: W-085, `kill the measurement of the envelope its all entirely premature`, and `the whole envelope thing was an attempt to aggregate what was not even yet measured` (`dec-20261110-formula-at-cell-level-first`, recorded as an explanation, not a ruling). It is ambiguous whether "aggregate expression" here is the envelope. **(b)**, low weight.

22. **The cylinder is still called a "candidate" or a "separate choice" in the carriers.**
    - RULES.md:92 T10: `Will's cylinder candidate works`.
    - SIGNATURE.md:42 Σ-S15: `Candidate: Will's fixed cylinder ... not theory`. SIGNATURE.md:113: `Candidate cutoff: Will's cylinder (explanation, not theory)`.
    - LEAN.md:59 and 61: `Will's cylinder candidate`.
    - CLAIM-MAP.md:338 and 345 (e7c, which has no TC-033 note): `The cylinder is a candidate, not a selected rule`.
    - CONNECTED-RESEARCH.md:308: `Selecting that cylinder is a separate choice.`
    - TRACE.md:63: `the cylinder is a candidate`.
    - Conflicts with: W-088 (whatever item 10 settles). **(a)**, R-4.

23. **The tent is still called the working default.** CONNECTED-RESEARCH.md:367 reads `the tent rule, the working default since W-031, was not scanned`. W-085 and W-086 archive W-031's tent as working default. **(a)**.

24. **The pairing is still stated as live outside the archived blocks.**
    - CONNECTED-RESEARCH.md:286–288 sit before the archive note at line 292: `The full cone at 45° is self-dual ... This result partly answers what is mathematically special about 45°. ... It depends on the pairing and relative units.`
    - GAPS.md:412: `The pairing, the dual interior, the share, zero exactly at the surface, the half bound, the certificate and the zero-set agreements stand as positional facts`.
    - Conflicts with: W-091, whose binding archives "the self-duality the construction uses". **(a)**.

25. **Results marked "inapplicable to cells" rest on the withdrawn drift.**
    - Text: PROOFS.md:56 reads `The two-routes and mixed-window theorems are inapplicable to cells (TC-020 ...)`. THEORY.md:301 and RULES.md:132–133 (T23 and T24) say the same.
    - Conflicts with: W-090's binding, "Not decided by it: ... whether the fixed-ray results of the 2026-10-12 interior adoption apply to cells again". These sit inside archived material, so the weight is low. **(a)**: add a note.

26. **decisions.md and current.md do not record all of the 2026-11-10 rulings.** decisions.md has rows up to W-088 and none for W-089, W-090 or W-091. current.md has none for W-089 or W-090. **(a)**.

27. **claims-bindings.json binds a section that no longer exists.** `section_approvals` still maps `2a. The interior accounted from expressions` to `INTERIOR`, but CURRENT-POSITION has no §2a heading since TC-036. **(a)**.

28. **The claims register is out of step with the carriers, and archived text survives a rebuild as "approved" (adversarial check).**
    - The 64 differences above stand, and `build` cannot run while 28 lines are refused.
    - Worse, the angle-test rows minted from RULES §E1/E2, which were archived in place, are not among the 22 "gone": CL-146, CL-147, CL-161 to CL-165, CL-175, CL-177 and CL-180. Neither is CL-186, from THEORY §8, also archived in place. All are still `approved`, and a rebuild would keep them so, because the archive note sits above the text and the builder does not see it.
    - The same holds for CL-188's item 4 (`the drawing rule`).
    - A deliberately archived sentence therefore passes the statement check as an approved claim. **(a)**: tooling or hand retirement.

29. **"Fill" survives as the agents' word for what cells do.** ONTOLOGY.md:134 has the heading `**Filling layer.**`, and ONTOLOGY.md:154 reads `the outside is filled by cells`. His words: `"fills it" .... who ever said fills? where is that coming from?` (W-090); the binding says "it is not his model word". These are agent sentences, not attributed to him. **(a)**.

30. **A quotation in RULES.md drops a word.** RULES.md:29 A13 gives his clarification as `"I thought you meant level with A"`, where the record (APPROVALS W-020 `time`, TC-020:32) has `"Wait I thought you meant level with A"`. CURRENT-POSITION.md:27 has it right. **(a)**.

31. **Cosmetic leftovers in CURRENT-POSITION.md.**
    - Blank runs left by the removals: lines 77–78, 80, 82–101, 103–105, 145–157 (alternate lines), 245–248 and 276–280.
    - Line 281, `No formula is selected. [S45]`, is an orphan that duplicates line 132.
    - Line 283 duplicates line 71.
    - Line 293, `See the verification record for the checks actually run.`, names no record.
    - Header line 5 still reads `Will's cell rulings of 2026-10-22 (TC-020; W-016 to W-029) ... are applied in the text`. W-016 and W-024 to W-026 are withdrawn, and TC-032 to TC-036 are not named. RULES.md:3 has the same stale header.
    - **(a)**.

**Checked and consistent.** Nothing in the surveyed files still says that nothing can be placed inside the cone (W-089). There are no live sentences on the tent or the four drawings outside the archived blocks, except items 23 and 24. "Slide" occurs in the theory text only in his own words, "sliding straight out" (W-020), and in a Lean-description sentence in CLAIM-MAP.md:549. Nothing in the text adopts "pixels" or "nodes on a lattice grid", which matches their status as something he is considering. CURRENT-POSITION.md:79 and current.md:29 quote W-091 and the measures-from-A words exactly as recorded.

## Counts

| Class | Items | Count |
|---|---|---|
| (a) bookkeeping | 4, 5, 16, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31 | 14 |
| (b) needs Will's word | 1, 2, 3, 6, 7, 8, 9, 10, 11, 12, 13, 17, 18, 19, 21 | 15 |
| (c) research | 14, 15 (and the hypothesis half of 9) | 2 |

Total: 31 items. Items 1, 2, 10, 11 and 13 carry the most weight: the text cannot be called consistent until Will has said which of the two sides governs each of them. Several (a) items depend on how he answers a (b) item (22 depends on 10; 4 is mechanical whatever he says).

## Not checked

- Lean source and builds; the brief scoped to text.
- `theory/formalization/ONTOLOGY.json`, `theory/proofs/claim-map.json` and `theory/history/CURRENT-POSITION-superseded.md`. I did not check whether every moved sentence arrived word for word.
- `package/src/obelisk`.
- GAPS.md and REVIEW.md beyond keyword search. Both are question-and-answer history.
- CLAIMS.jsonl was sampled by pattern (approved rows matching the archived and withdrawn terms), not read row by row.
- Whether the ledger's quotations match the session transcripts. I took the ledger and the approvals file as the record.

STATUS: survey complete, 31 items (14 bookkeeping, 15 need Will's word, 2 research); statement check FAIL (64 differences, exit 1), citation check PASS (exit 0).
