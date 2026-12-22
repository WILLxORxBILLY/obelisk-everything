# Review: pictures for Will (tracker #36), EVIDENCE.md and QUESTIONS.md at c999af6

```text
tracker: #36       reviewer: starscream       date: 2026-10-26
commit reviewed: c999af6 (branch claude/obelisk-head-handover-a8d468); files read with `git show c999af6:<path>`,
  so uncommitted changes in the worktree played no part
owners: EVIDENCE.md alpha-trion; QUESTIONS.md the head session
verdict: PASS WITH CHANGES (15 findings). EVIDENCE.md is accurate except for findings 8-12. QUESTIONS.md
  must not go to Will until findings 1-7 are fixed. Each of those is a wording fix, but four of them
  (1, 2, 3, 6) would give Will a wrong or one-sided picture of his own earlier rulings.
```

## What I did

I read CLAUDE.md, `theory/APPROVALS.jsonl` (all S-, W-, INTERIOR entries cited), `CURRENT-POSITION.md` and `RULES.md` at a3c8a32 (every cited line), the cited `CLAIMS.jsonl` rows, `claim-map.json`, and the run records #20, #21, #22 SCOPE, #27 PROTOCOL, #28, #29, #30, #31, #32 together with the 2026-10-23 and 2026-10-26 reviews. I also spot-read #15, #18, #19, PLAN §2 and the Schreiber dialogue.

For Lean, I matched every declaration name in EVIDENCE.md against the committed modules: all 60 exist in the modules named. I recomputed the sha256 of both axiom reports, and both match: da099865…c8c718, with 155 lines all `[propext, Classical.choice, Quot.sound]`; and 18adad91…1deb, with 53 lines, the same. I confirmed the `#print axioms` lines in `check/InteriorAxioms.lean` and `check/CellsAxioms.lean`, and `reproduce.sh` lines 86–88. As the brief said, I did not build.

To check the two flagged attributions I read the session transcripts:
- W-030: takeover session 510e5edf…, the assistant message just before Will's "okay agreed" at 2026-10-24T20:08:41Z.
- W-031: head session a0119b2f…, row 944, 2026-10-26T20:31:35Z.
- The budget wording: Will's messages on 2026-10-24.

## Findings, most severe first

### QUESTIONS.md

**1. (required, high) Q4 misstates the theory and Will's own ruling.**
- "The theory as written says a cell's departure only ever shrinks toward the surface and never arrives" is false. The carriers say "no rule on whether the gap reaches zero" (CP line 73, CL-028, RULES line 33). THEORY lines 387–389 say the definitions do not "forbid zero gap". H1 is Will's hypothesis and is never asserted (W-013: "It is not asserted").
- H1 is about the whole gap, not about each cell. In Lean, `Cells.H1_iff_interior_hull` (second conjunct) says that the never-zero form holds exactly when at every moment *some* cell has positive departure. Under H1 one cell may reach the surface. EVIDENCE flags this as D3, but QUESTIONS ignores it.
- The lead's 2026-10-24 recommendation called it "your standing hypothesis". Q4 calls it "the theory's own claim".
- Will's own words exist and are not quoted: "1, no rule either way. my hypothesis is that the surface is an asymptotic limit" (S50).
- The question ("is the surface a place a cell can reach, or only a place it gets ever closer to?") asks him to rule on each cell. That would be a new rule stronger than H1, and it would reverse his "no rule either way". The question does not say so.
- The parenthetical "the test motion's speed must die out at the surface" contradicts what Will agreed to. The recommendation said: "if you later want the two reconciled, that is a separate choice about how speed dies near the surface". "Must" re-couples what W-030 decoupled. This is EVIDENCE flag D2, which QUESTIONS adopts instead of resolving.
- Smaller points:
  - "in the simplest way" is an editorial judgement.
  - The 1/t² rate is proved for the tent and the sweep on the floor; for the sector it is computed (#31 T4).
  - "departure" is a label.

**2. (required, high) Q6 leaves out the fact that decides the question.**
- #15 F6 proved that no reading which stays in [−1, 1] for every change can add over consecutive stretches. Will set that bound himself (S45, "your recommendation is correct").
- EVIDENCE F1 adds the other side: under Will's own cylinder cutoff ("the cylinder itself is a chosen cutoff") the changes are bounded, and a straight-line reading could add.
- So a "yes, they add" answer either conflicts with S45 or makes the cutoff part of the theory. Q6 tells Will none of this.
- #15's own plain-words version of this question (PACKET line 114) did carry the fact.
- As written, Will would be answering without the one consequence that matters.

**3. (required, medium-high) Q5 asks two decisions and hides the consequence of the first.**
- It asks two questions (straight down; doubling). Split them.
- Picture one: Q5 does not tell Will that "never grow" keeps only the sweep and excludes the tent (his stated preference) and the sector (#31 T3 consequence (a); #17 §3 Case A). An answer recorded without that consequence cannot later be read as a known choice about the drawing.
- Picture two has no evidence attached at all. The evidence is: tent ×2 exactly; sector ×8 for a doubled distance ≤ √2; sweep between 2 and 8/7 (#17 F5).
- Picture two is the move W-021 ruled on, and Will's words are not quoted: "Well yes L3 will have measurably changed but that's the point".

**4. (required, medium) Q1's comparison numbers are wrong.**
- "every row of the table is ten to a hundred times worse" is false against #29's table. Clock against route, one window:

  | blur | clock | route | ratio |
  |---:|---:|---:|---:|
  | 0.001 | 0% | 0.74% | (clock is zero) |
  | 0.003 | 0.04% | 3.9% | ~100× |
  | 0.01 | 1.9% | 19.7% | ~10× |
  | 0.03 | 19.8% | 46.0% | 2.3× |
  | 0.1 | 48.0% | 60.0% | 1.25× |

  The record says "one to two orders of magnitude larger at blur 0.003 … and about 10 times larger at 0.01", and no more.
- The sentence also refers to "the table", which Will is not shown.
- "using only the shape of the path and where the cell lands … wrong about one time in five" attributes the route arm's 19.7% to path plus landing. The route arm does not use the landing place (PROTOCOL §5.3). The landing place alone errs 14.7% at blur 0.01.
- The same false sentence ("every row is ten to a hundred times worse") was already put to Will in the blur question on 2026-10-26 (head transcript, the message after W-031 was recorded). It should be corrected with him, not only in this file.

**5. (required, medium) What "the question as put said" (Q1, Q2, Q4) is not supported by EVIDENCE.md.**
- EVIDENCE X2 says this content is recorder scope text. In fact the 2026-10-24 question was the one sentence quoted. The speed choice, activation and H1 points were in the lead's recommendation that came with it. That recommendation reads: "Two choices ride inside the rule and should stay explicit rather than defaulted: how fast a cell moves … and whether activation enters at all", and "Declaring it also does not touch your standing hypothesis".
- The substance is therefore what Will agreed to, but the wording should be "the recommendation you agreed to said", and the transcript should be cited in EVIDENCE.
- Q2's "said activation stays off unless you say otherwise" slightly strengthens "the software leaves activation out unless told otherwise". Q4's "the theory's own claim" changes "hypothesis" into "claim" (see finding 1).

**6. (required, medium) Q7 misreports the record.**
- "the one earlier claim that cells always land before meeting is withdrawn": no record said "always". The 2026-10-26 review's #30 F7, applied in #30 §3, says "#20 W3's limited statement stands as written". Only #20's picture sentence was narrowed.
- "close pairs meet before landing" drops the conditions: one height and distance (0.6, 2.0); sector ≤ 30°; tent and sweep tried only at 5°, 15°, 25°. This is the same compression EVIDENCE flags as C2.
- "Whether groups of three or more form was not tested" understates. Three-cell runs exist at two starts (#30 S4, computed), with nothing proved.
- "move together" after contact is the package's convention, not the motion rule, and Q7 does not say so.
- Will's earlier answer on "agent = cluster of cells, or retired?" was "Unsure" (D4). It should be quoted, since Q7 asks something close to it.

**7. (required, medium) Q3 says more than the record.**
- "the pull differs by a degree or two between drawings" comes from the one 60° start (SCOPE §2.1(e): end separations 53.60/55.34/55.70°). At #30's 40° start the end separations are 20.3/24.5/25.6°, up to 5.3° apart. And it is end separation that differs, not "the pull".
- "farther apart, they land first" was run to landing only for the sector (40°, 60°). For the tent and the sweep, 40° was run only to a capped run in which no pair can land, and 30–40° was not run.
- Advisory:
  - The cost (8–17 h, "most of a day", SCOPE §3.3) bears on the decision and is missing.
  - "the sweep" is a label Will did not coin.
  - "the within-own-distance drawing" is a newly coined name.

### EVIDENCE.md

**8. (required, medium) D3 and the Lean block of (d) understate Lean.**
- The tent's zero-set link exists on cells: `Cells.gap_eq_zero_iff_shadow` (gap = 0 ⇔ every present cell has departure 0) and `Cells.zero_sets_agree_shadow`, both in `Obelisk/Cells.lean` lines 220–241 and in `check/CellsAxioms.lean` lines 28 and 30. So "That link is stated on the old `Placement` encoding" is wrong.
- The (d) Lean block lists only `Cells.H1_iff_interior_hull` from Cells.lean. It should add these two, and it should state what the second conjunct of `Cells.H1_iff_interior_hull` says, because that is the fact Q4 needs.

**9. (required, low-medium) A question's wording is presented as Will's words ((a), "Budget").**
- "at most two hours of computer time" is the wording of the scope's question 1 (SCOPE §6 item 1). Will answered "yes i want that measured" (2026-10-24T22:30:55Z).
- The misattribution comes from PROTOCOL line 318 ("Will's words were"). EVIDENCE should mark it as question text.

**10. (advisory) X2 can be resolved.**
- W-030: the recommendation text is in the takeover transcript (see finding 5).
- W-031: the verbatim field is the human-origin message Will sent (row 944). Its wording differs from the option as offered ("keep the tent as the working default with the others alongside it, and let a test on real motion decide"), so it is not option text copied by the recorder. Whether he typed it or picked a suggested reply is not recorded.
- Either way it is his message and may be quoted as his. Update X2.

**11. (advisory) C3 and G2 repeat the error #30 F7 corrected.**
- PLAN §2 item 6's "the cells landed before meeting" is qualified ("in the one two-cell start tested") and remains true.
- What is stale is "whether clusters can form under this law was not tested beyond that".

**12. (advisory) X5 and X6 details.**
- `claim-map.json` row `exterior-links` has status `conditional`, not approved. Its summary is not the quoted sentence: it reads "Hull and shadow are dominance-respecting candidates … The reach candidate is not dominance-respecting". The staleness against W-028 stands.
- `Obelisk.lean` also does not import `Obelisk.Cells`.

### Smaller QUESTIONS.md wording

**13. (advisory) Q2.**
- "if activation set the speed and also counted in the volume": #32 T2 concerns the product V = L2 × L3, where activation would be the number that multiplies the change. It does not concern the volume.
- Q2 drops "unless that is intended", which was a required erratum (#32 F3) that keeps this as Will's choice rather than a defect.
- "change how neighbouring cells pull on each other": activation as speed changes routes (#32 T3), not the pull. This sentence was carried over from SCOPE §6.

**14. (advisory) Q8.**
- "the two pairings" is jargon.
- "the near side of a cell (toward the axis)" misdescribes #19 T3. The question there is which side of the cone a cell carves: the side facing it (Lorentzian) or the opposite side (adopted).
- "give the same volume" refers to the interior share, which is never a reading. The text does not say so.

**15. (advisory) Labels and wording.**
- Q1's "sweeps the cone along the cell's path down" uses "path" for the region's construction, two sentences after "path" meant the cell's route.
- Q4 uses "departure" and later "distance from the surface" for the same thing. Use the plain one.

## The brief's checks

- **(1) Quotations.** Every quotation attributed to Will in EVIDENCE.md matches APPROVALS.jsonl or the cited record verbatim: S19, S20, S27, S44 (G05, G14, G16), S45, S46, S49, S50, W-003, W-004, W-008, W-011, W-013, W-018, W-019, W-021–W-024, W-026–W-028, W-030, W-031, INTERIOR, INTERIOR-SCOPE, and the dialogue lines 17, 23, 27. The exception is finding 9. Recorder scope text is marked as such throughout.
- **(2) Research results.** These are stated no wider than the records and their reviews, as far as I checked: #29 table and caveats, #30 thresholds with the "30° not run" clause, #31 T1–T4 scopes, #32 T1–T3, SCOPE §2.1. Exceptions are D3 (finding 8) and the C3 wording (finding 11).
- **(3) Carrier line citations.** These are accurate at a3c8a32. Staleness is marked where a ruling supersedes a line (X3, X5, G3, CL-172).
- **(4) Lean.** All names exist with the claimed status, and both axiom-report hashes and counts reproduce. Exception: finding 8.
- **(5) Flagged disagreements.** X1, X3, X4, X6, C1, C2, D1, D2, D4, E1, E2, G1, G3, A1 and F1 are real. X2 is real and resolvable (finding 10). C3/G2 are partly mis-stated (finding 11). D3 is partly wrong (finding 8). X5's claim-map half is mis-quoted (finding 12).
- **(6) No recommendation or new claim.** EVIDENCE.md makes none. Its "reading note" in (b) and the F1 analysis are labelled, and they are derivations from the record, not proposals.
- **QUESTIONS.md against Will's rule.**
  - Bracketed labels aside, the remaining labels are: "the sweep" (Q3), "pairings" (Q8), "departure" (Q4), and the coined "within-own-distance drawing".
  - Only Q1 quotes a ruling in Will's words and keeps his answer apart from the question. Q4, Q5 and Q7 each have a ruling of his that should be quoted and is not.
  - Q5 asks two decisions.
  - Q1, Q3, Q4 and Q7 contain sentences that overstate, and Q6 understates by omission. Details are in findings 1–7.

## What I did not check

- No Lean build and no package tests (per the brief). I relied on the committed axiom reports and the build receipt.
- I reran no computation. Every number is checked against the records and their reviews, not recomputed.
- I did not read #16, #17 or #18 in full. Their figures in EVIDENCE (e) were spot-checked through #31 T3 and the #17 later-result note only.
- I did not read the tracker (no tracker tool in this session). I took the issue number from the brief and the commit message.
- I did not check whether the W-031 question as put to Will was itself fair. It is recorded, and it is outside this review. It did carry the C2 compression ("close pairs meet before landing under all three").

---

## Recheck, 2026-10-26 (tracker #36)

```text
rechecked: branch tip 07963b8. QUESTIONS.md at ff85b0c, unchanged at 07963b8. EVIDENCE.md errata at 07963b8.
  Files were read with `git show 07963b8:<path>`, and I compared EVIDENCE.md with `git diff c999af6 07963b8`.
scope: only what changed. Every sentence of the new QUESTIONS.md was read against EVIDENCE.md, the records it
  cites, and Will's rule. In EVIDENCE.md only the diff was read.
verdict: PASS WITH CHANGES (9 findings: R1 and R2 required before the affected item goes to Will;
  R3 to R9 advisory).
```

### Status of findings 1-15

| # | status | note |
|---|---|---|
| 1 | resolved | Q4 now quotes S50 verbatim, states "no rule either way", calls H1 his unasserted hypothesis about the whole extra room, and quotes the recommendation's "separate choice" in place of "must". The question offers the status quo or a per-cell rule. Wording remains: R6 |
| 2 | resolved | Q6 gives S45 in his words, the impossibility, the cylinder alternative, and what Yes and No each mean. Wording remains: R7 |
| 3 | resolved, new problem | Split into 5a and 5b. The consequence is stated, W-021 is quoted, and evidence is attached. New: R2 |
| 4 | resolved, new problem | Q1's figures are now right: route 19.7%, landing alone 14.7% ("one time in seven"). Item 0's ratios (≈100×, ≈10×, ≈2×, 1.25×) match #29. New: R1, a second error in the same blur question |
| 5 | resolved | Q1, Q2 and Q4 now say "the recommendation that came with that question" or "the recommendation you agreed to". The paraphrases match the transcript, and Will's answer is kept apart. Remaining: R9 |
| 6 | resolved, new problem | The "always … withdrawn" sentence is gone. The conditions, the convention and the three-cell runs are stated, and "Unsure" is quoted. New: R4 |
| 7 | resolved | Q3 checked figure by figure:<br>• thresholds, with "tried only at three spacings": matches #30 S6<br>• landing runs for the sector only, at 40° and 60°: matches the 2026-10-26 review<br>• "within about two degrees" at 60° (53.60/55.34/55.70) and "about five" at 40° (20.3/24.5/25.6): match #30 S6 and #21<br>• cost of 8 to 17 hours: matches SCOPE §3.3 |
| 8 | resolved | D3 and the (d) Lean block are corrected. I rechecked the descriptions of `Cells.gap_eq_zero_iff_shadow`, `Cells.zero_sets_agree_shadow` and both conjuncts of `Cells.H1_iff_interior_hull` against Cells.lean lines 220-277 |
| 9 | resolved | The budget line now marks the question text and Will's answer |
| 10 | resolved | X2 now matches the transcript |
| 11 | resolved | C3 and G2 corrected |
| 12 | resolved | X5 now quotes the claim-map row and its `conditional` status. X6 now names `Obelisk.Cells`. See R9 for the branch tip |
| 13 | resolved, new problem | "Volume" is gone. "Unless that is what you intend" is restored. The pull sentence is removed. New: R5 |
| 14 | resolved | Q8 now describes the two mirror-image ways in plain words, and "no reading distinguishes them" is accurate (#19 T3, §4) |
| 15 | resolved, new problem | "Path" is now "route", and "departure" is gone. New: R8, coined short names used without definition |

### New findings

**R1 (required). Item 0 corrects one error in the blur question but leaves a second.**
- The blur message already sent to Will (head transcript, right after W-031 was recorded) said: "five looks at five different cells bring that down to about four in a thousand".
- #29's five-window figures (0.42% at a hundredth, 5.6% at three hundredths) are *five consecutive windows of one cell's world* (RESULTS E2, "n_world (consecutive windows of one world)"), not five different cells.
- #29 also measured independent looks at the same start (k_look), with different numbers: 64 looks to reach 5% at a hundredth on the grid starts. No arm in the record measured five different cells.
- Item 0 should correct this too.
- Minor point in the same message: "a thirtieth" names a row that does not exist. The row is three hundredths.

**R2 (required). 5a: "If you rule that it may grow, that keeps the tent and the own-distance drawing."**
- Allowing growth does not drop the cone-hanging drawing. It keeps all three.
- As written, the two options read as a choice between the cone-hanging drawing and the other two.
- Say: "keeps all three; it only stops this from deciding between them".

**R3 (advisory). 5b: "All three use distance from the top point as the way to measure; they differ in how strongly."**
- "use distance from A as the way to measure" is Will's own W-022 phrase, not quoted, and applied here to the drawings as a characterization.
- Neither EVIDENCE.md nor any cited record says the three drawings meet W-022.
- The record supports only: the tent reads distance to the first power, the sector to the third, the sweep to no fixed power (#17 F5).
- Say "all three grow with distance from the top point; they differ in how strongly".

**R4 (advisory). Q7.**
- "Your earlier answer to what an agent is now that content and expression are no longer the units was 'Unsure'" paraphrases the question he answered. The question as put was "agent = cluster of cells, or retired?" (TC-020 D4; CP line 35). That wording matters here, because it is nearly the question Q7 asks. Quote it.
- "In two runs with three cells" should be "at two starts, each run under two drawings (four runs)" (#30 S4).

**R5 (advisory). Q2: "a busy cell slides faster and its route changes."**
- A lone cell's route does not change with its own activation (#32 T1).
- Routes change only when cells with different activations interact (#32 T3).
- Say "a busy cell slides faster; next to a quieter neighbour the routes of both change".

**R6 (advisory). Q4.**
- "it holds exactly when, at every moment, at least one cell is still off the surface" is true of the hypothesis's formal form, "the gap is never zero". Will approved that form on 2026-10-15 (W-013, "4. approve revision"), and its text says it "does not encode approach to the surface". The same sentence also says the hypothesis means the extra room "only ever gets closer" to nothing. Name the formal form as the one this "exactly when" applies to.
- Lean proves the link for the tent and the hull (Cells.lean). For the other two drawings it follows from #31 T3 fact 3 in prose. Saying "for the tent, proved" would keep it no wider than the record.
- The heading ("Can a cell reach … or does the extra room only ever shrink …") asks a different question from the Question line (leave as is, or add a per-cell rule). Align them.

**R7 (advisory). Q6.**
- "the two stretch readings added together cannot equal the reading for both stretches as one" is too strong. #15 F6 proves they cannot *always* be equal. For a particular pair of changes, such as the half-and-half picture, a suitable bounded reading can make them equal. Say "cannot always equal".
- "It also found that under your cylinder cutoff …" credits "the research" with EVIDENCE.md's own reading (flag F1, "Read together with #15"). The closest record precedent is RULES T10 ("satisfies A11 on gaps within the cylinder"). Say it is a reading of the record, not a research result.

**R8 (advisory). Short names and terms.**
- The intro defines "the cone-hanging drawing" and "the own-distance drawing". But each question goes to Will on its own, and Q4 ("the cone-hanging drawing … computed for the other") and 5b use the short names without the description. These are conventions Will did not make up. Spell them out on first use in each question.
- Item 0 says "the reading is about a hundred times worse" for the identification error. "Reading" is Will's own word for the L3 value (S45, "a positive reading of L3"). Use "the test" or "the answer".
- Q1's "the test uses routes only" leaves out landing places, which are also clock-free (SCOPE §2.1(d)). Say "routes and landing places".
- 5b quotes W-021 without the question it answered: "has anything measurably changed?" (W-021 scope). Add it, so the question's wording stays apart from his answer.

**R9 (advisory). EVIDENCE.md is dated a3c8a32, and the branch has moved.**
- Commit 0e1140e (tracker #33) is now between c999af6 and the tip. It registers WeekFacts in `claim-map.json` (52 mentions) and adds an abstract Lean form of #31 T3 (`neverRaises_iff_containsTargets`, `straightDown_iff_vertical`, under an explicit hypothesis; `sweep_neverRaises_down`).
- At the tip, therefore, X6 ("no WeekFacts row"), E1 ("converse is conjectured") and (e)'s "Not in Lean: #31 T3's equivalence (the ⇒ half)" are stale.
- They are not wrong as dated statements, but the file is being used at the tip. Add a one-line note pointing to #33, and say that the tent and sector instances are still not stated (only the sweep instance is).
- I did not review #33's Lean. Any Lean status reaching Will needs that review and a build.
- Also: QUESTIONS.md's paraphrases of the 2026-10-24 recommendation rest on the transcript, which only review.md quotes. Copy the recommendation's sentences verbatim into EVIDENCE.md (W-030 entry), so every factual sentence in QUESTIONS.md is supported inside EVIDENCE.md.

### Rule check, sentence by sentence (new QUESTIONS.md)

- **Plain words.**
  - Bracketed labels only appear in headings.
  - "L3" appears only inside Will's quotation.
  - The remaining issues are R8.
- **His words quoted, question kept apart from answer.**
  - Done for S45, S50, W-021, W-030 (as the recommendation), W-031 and D4.
  - D4's question is paraphrased (R4).
  - W-021's question is not given (R8).
- **One decision per question.**
  - Yes for 1, 2, 3, 4, 5a, 5b, 6 and 7.
  - Item 0 is a correction and item 8 is parked.
  - 5a and 5b each offer "leave it to the real-motion test" as a third option. This is fair given W-031, but 5a's "may grow" option is mis-described (R2).
- **Facts against EVIDENCE.md and the records.**
  - All numbers checked match:
    - item 0 ratios
    - Q1: 1.9%, 19.7%, 14.7%
    - Q3: thresholds, the 60° and 40° spreads, 8-17 h
    - 5a: the neighbour construction (#31 P4: tent +0.045, sector +0.005, sweep 0)
    - 5b: ×2, ×8 within √2, between 2 and 8/7
    - Q4: 1/t², proved for the tent and the sweep on the floor, computed for the sector
  - Exceptions: R1, R2, R3, R5, R6, R7.

### Not rechecked

- EVIDENCE.md outside its diff.
- The Lean of #33 (not built, not reviewed).
- Whether item 0's correction has been sent.
- The tracker.
