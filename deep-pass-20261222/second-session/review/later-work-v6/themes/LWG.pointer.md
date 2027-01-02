# Pointer text for theme LWG

These paragraphs are from `deep-pass-20261222/BACKFILL-20261231.md` of the first deep-pass session (branch `claude/modest-ramanujan-xt1cwm`, commit d041ebec3). They are pointers, not sources. Ids like R21-07 and M-32 name reader records; in the evidence index of this session the same record is `LW-R21-07`, `LW-M-32`.


### [1. What arrived] line 10

- **182 files up to 10 MB were copied into this container.** Every one the manifest lists (179) has the manifest's SHA-256.


### [1. What arrived] line 11

- **21 files over 10 MB** cannot pass the Drive connector here. They were read only on the MacBook's own copy of the Drive folder, read-only:
  - 15 recovery bundles of Dec 23 to 24;
  - 6 archives named `Codex-Obelisk-*-complete-delta-*` (Dec 29 to 31), which hold Codex session transcripts and the branches' changed files.


### [1. What arrived] line 15

**In this repository: 22 Codex branches of Dec 28 to 31** (`research/*` and `codex/*`, fetched by name; commits below).
- All are built on `codex/consolidated-20261228` (commit d92abba42). That base adds or changes 4,291 paths compared with this branch: copies of the other `claude/*` branches (`branch-variants/`), updates to `framework-20261223/`, `obl-20261223/`, `algorithm-20261223/` and `beal-pickup-20261223/`, a new `recovery-20261228/`, and an older copy of this deep pass.
- Beyond that base the branches add 12,975 distinct file versions of 12,957 paths. All but 4 of the paths (top-level guides) are in 64 study folders under `new/`; among them are 1,548 Markdown files, 1,636 Lean files and 771 `.obl` programs.
- The branches are live. This fold-in reads them at these commits:

| Branch | Commit | Studies |
|---|---|---|
| research/obelisk-shared-boundary-5d1b7f0-7e7d98cd | c614edacd | 46 folders: enactment, execution-selection, f22-stopping, participation, witness, turn, order, identity, receipts, derivation, the 18 blueprint folders and others |
| research/relational-origin-d92abba-d0e2bb | 3eda758f1 | relational-origin |
| research/dynamical-grounding-91eb665a-4b9d2 | 1de3bbdb9 | dynamical-grounding, apex-intrinsic, geometry-identifiability, network-holonomy, operational-geometry, site-binding |
| research/correspondences-d92abba-9cb43c | 67f68000d | correspondences |
| research/positive-receipt-certificate-20261231 | 8b5b4bdb2 | positive-receipt-certificate |
| research/observer-composition-d92abba-86cfa9 | d505bd48c | observer-composition |
| research/hidden-return-d92abba-7c41 | 5686ad24f | hidden-return |
| research/integrative-20261229-d92abba | 189360323 | integration |
| research/frontier-symmetry-permanent-a7402301 (and three older versions) | 943a02963 | paper-frontier |
| codex/open-exploration-20261228-0df33de0 | 7c759781a | open-exploration (Finster, Beal, lineage) |
| codex/fork-beal-saturation-24d3d68 | a8cde6228 | fork-beal |
| codex/report-parity-20261228-24d3d68 | bedf8ac9b | report-parity |
| codex/entropy-geometric-frontier-20261228-5d1b7f0 | 7daa31fd1 | entropy-geometric-frontier |


### [3. What it changes in the deep pass] line 76

- **Convergence from every connected start, for a different process:** report-parity gives a hand proof (not checked here) that under an external uniform choice of ready ordered pairs of individual trees, one act at a time, every parity's share tends to 1/K almost surely (R6-125). "It supplies neither a deterministic deadline nor a claim about mean disclosure time for arbitrary starts, and it does not infer the sampling distribution from symmetry." (R6-126). It names its own predecessor: the framework lane's Lincoln session "already reports a paper claim T2 about equally likely positive pairs and equal limiting shares of meanings", with a Lean lemma `Settle.gap_closes` on gross production counts (M-20). That file is in this clone, on the Codex base (corrected in §8: this line said it was not). It proves in Lean that the largest ratio across a positive comparison never grows under one round of the share map and improves strictly over three rounds (no start kept); its folder's README says the limit is on paper, not in Lean, and that the header's "evens out the shares" (M-62) says more than the theorems. With `EveryRound.lean` (Dec 30) and Report 37 (Dec 31) it answers the deep pass's convergence item (§8); report-parity's process is a different, random one (`open-questions/CONVERGENCE.md` cites it).
- Weights follow the supplied selection and counting: two runs of the same actors give "raw ratios are 512 and 4,096" (R7-12); "An invariant positive law is constant on each orbit of the generated group." (R7-27); "Counting histories alone supplies no enacted probabilities." (R8-36).


### [3. What it changes in the deep pass] line 101

**3.9 A reported fault in .obl's certificate emitter.** "After that removal the automatically emitted ZeroBudget certificate still fails with exit 1." (R1-65; shared-boundary, first-principles, with the engine and emitter lines it names).


### [4. The recovery bundles: almost all of it is already here] line 123

- **Members checked:** every member of the 15 recovery bundles over 10 MB, 11,711 in all, was hashed on the MacBook and compared with the collection's index of every file of this branch, zip members included. 11,304 are already in the collection (same SHA-256, comparing the first 10 hex digits; the chance of any false match is below one in a thousand).


### [4. The recovery bundles: almost all of it is already here] line 124

- **Not in the collection: 407 members** (`backfill-20261231/bigzip-new-member-names.tsv`). 93 of them are files of the Codex base (`codex/consolidated-20261228`) in `recovery-20261228/` and the lane folders, which this branch lacks. The members are:
  - custody records: indexes, crosswalks, receipts, checksum lists, replay scripts;
  - copies of other backfill bundles packed inside the supplement and catch-up volumes;
  - 129 members of the 121-boundaries handoff, among them short video clips of the boundary positions (`packet-clips/*.mp4`);
  - **new historical sources:**
    - an archive described as "the original December 11 complete archive": 178 members, 171 of them not in the collection (an earlier-session export with reports, a transcript, attachments; `backfill-20261231/dec11-archive-listing.txt`; it and the bundles' guide files saved in `bigzip-guides.txt` are complete as printed on the MacBook: the transfer cut only padding);
    - a verbatim transcript titled "Generalizing Obelisk Theory", starting on Dec 11;
    - visible-text packages of three pinned Codex sessions. The collection has the same sessions in another form, `Pass62/sessions/<id>.js`, and they were not compared message by message;
    - three editions of the visual atlas and a 114-page "Unified" PDF.


### [4. The recovery bundles: almost all of it is already here] line 133

- **What the recovery itself reports as still open:**
  - the 121 recording continuity boundaries, "Beal 70, Fork 29, Atlas 13, Blueprint 9", unchanged ("These are continuity boundaries, not a missing-message count");
  - the index-only references: "44 index-only references remain unresolved" (the Dec 31 README, R9-02; also the Dec 24 catch-up volumes, "as of the start of the Dec 24 evening pass", and the Dec 28 base), while the Dec 24 index-only recovery bundle, after classifying its 58 references, says "26 remaining index-only entries are still unresolved"; the sources do not reconcile the two counts (the first version of this file gave only 26);
  - in the Dec 31 README, "native Mini remains out of play until January 3" (R9-02).


### [4. The recovery bundles: almost all of it is already here] line 137

- **None of these files is copied into the collection.** Billy decides what goes where. The large ones exist only on the Drive (and its copy on the MacBook).


### [4. The recovery bundles: almost all of it is already here] line 138

- **The 182 Drive files copied here** (reader R9): 101 are byte for byte the same as files in the Codex base's `recovery-20261228/`, which this branch's collection does not hold. The 65 small zips hold 14,406 members, 2,618 of them new by R9's count, mostly older versions of files on the branches.


### [7. The evening wave (Drive files of Dec 31, 19:51 to 19:52 UTC; branch] line 162

**User messages to the sessions (history).** Between 14:59 and 17:43 UTC, messages in four of Billy's sessions opened with these questions, each followed by a longer directive; whether he typed or pasted them is not known. Two are forms of O22.1, whether the next interaction or response is forced:
- "ok so let's close the self-directed scheduling gap. can the returned distinction itself force and enact the next interaction without an external issuer or clock? construct it or prove impossibility in .obl, Rust and Lean without new rules" (M-44; the same session got it again at 17:42 UTC for "the next PairFold tick and tap", M-49);
- "Can the persistence of otherness itself force the complementary response? Pursue this aggressively from the absolute primitives, without smuggling in fairness or compulsory firing under another name." (M-46).

One joins O22.1 to certification: "What forces an enabled interaction to actually occur, and what makes its occurrence independently certifiable? Go back to the primitives. Don’t assume a trusted monitor, issuer, clock or progress rule." (M-45). Two ask other things: "Can we forcibly derive that the fold and its receipt ARE the same relational event, even on a stationary input?" (M-47), and "Does Obelisk’s own algebra force a lawful intervention that breaks the remaining orthogonal ambiguity? Derive it rigorously or give me the smallest native countermodel." (M-48).


### [7. The evening wave (Drive files of Dec 31, 19:51 to 19:52 UTC; branch] line 168

**What the studies answer.** Proof status is as the studies give it; nothing was rerun here, and the sessions' replies in the archive were not read.


### [7. The evening wave (Drive files of Dec 31, 19:51 to 19:52 UTC; branch] line 182

**The synthesis against the branches.** Reader R13 checked one claim of each of the synthesis's twelve lanes against its branch. The numbers match. Four phrases differ: "constructive" and "all-rank" overstate (the bound is an upper envelope, R13-40; "all-rank" means every rank from five), "continuous" is not the source's word, and "partial" understates Report 19, whose verification order the branch states as proved. "Do not confuse this with a proof of spontaneous source activation" (M-59) is the synthesis's own wording; the entropy chapters say "The counted crossing is no activation or source-binding criterion." (R12-15).


### [8. The night round (Dec 31, branch commits after the evening read; Dri] line 216

**The pick-up and the walkthroughs.**
- The pick-up's section 9c now says "reading W, reading I, P1 and P2 are named ingredients, and P2 was never adopted." (R15-01), but older lines stay unmarked, for example "Settled in sections 11 and 11b: the F2 reading, reading I, and no priority in the bare frame." (R15-03; now at l.939). The .obl walkthrough still says "In the bare frame there is no priority, as long as that is grounded in .obl. It was grounded" (R15-24), against the deep pass and the pick-up's own Dec 31 correction (its sections 38 and 9c).
- The pick-up's §14v: "each performance is a turn" (deep-pass F-01) "is now a theorem about the rule that produces traces" (R15-33), under named conditions.


### [9. The dawn round (Jan 1, 00:00 to 03:13 UTC)] line 245

**The answers, obligation by obligation.**


### [9. The dawn round (Jan 1, 00:00 to 03:13 UTC)] line 249

- **The cross-comparison rule at every word length.** Under signed-lift hypotheses, with four independent grades in a nondegenerate ambient, two contacts admit opposite literal words of the same multiset and the same full signed effect exactly when the cross map has binary rank one (R23-51). So eight of the fourteen mixed patterns hide a sign at four or six calls (also R24-46); the handoff's two-call rule stands.


### [9. The dawn round (Jan 1, 00:00 to 03:13 UTC)] line 255

**Bearing on the deep pass's own items.**


### [10. The morning round (Jan 1, 03:13 to about 17:30 UTC)] line 273

**What the lanes found, obligation by obligation.**


### [10. The morning round (Jan 1, 03:13 to about 17:30 UTC)] line 290

**Bearing on the deep pass's own items.**


### [11. The midday round (Jan 1, about 17:37 to 18:11 UTC)] line 308

**What the lanes found.**


### [11. The midday round (Jan 1, about 17:37 to 18:11 UTC)] line 310

- **What is supplied there.** The rule itself is supplied: "No names, no chance, no weight." (R32-36) Reader R32 reads it as a scheduler-like premise. On a fixed net of waiting parts no such rule is needed (step 306, citing step 278; audit N18). The register counts both orders of each pair, which the deep pass's `produce` on an unordered pair does not (R32-35). My reading, with reader R32: inside this class of order rules the demand is answered from both sides; this does not show that the shape rule is least among all supplies, and a rule that reads only meanings (P1) cannot meet the demand without chance.


### [11. The midday round (Jan 1, about 17:37 to 18:11 UTC)] line 322

**Corrections made in sections 9 and 10** (in place):
- The odd-ring line of section 9 now keeps the start condition. R24-33's bound "is attained for some start", with the ring's actors independent as grades and the start readings allowed. From a fixed start on a chordless odd ring with no other actors, opposite signs need the start's readings on the ring to be not all zero and of even weight; "Otherwise neither exists at any length." (R35-31)
- Section 10's ledger status, Lincoln line, one-port rule, handoff count and Drive-folder line, as above (audits N17 and N18, and this round's readers).


### [12. The afternoon round (Jan 1, about 18:16 to 18:52 UTC)] line 343

**What the lanes found.**


### [12. The afternoon round (Jan 1, about 18:16 to 18:52 UTC)] line 345

- **The same answer as the deep pass, not independently.** This matches the deep pass's own finding that nothing forces an act to happen (`STATE.md`, the row on no last step; `open-questions/WHY-A-STEP.md`), reached from the other side. The Lincoln auditor read `WHY-A-STEP.md` before writing (R36-12).


### [12. The afternoon round (Jan 1, about 18:16 to 18:52 UTC)] line 358

**Corrections made in sections 10 and 11** (in place):
- Round 48's supplies (sections 10 and 11): given that a thing says who was first, the sign is in the record, and only its reading is supplied (R36-13).
- Turok's `Common_10_Names` (section 11) now runs as committed (R36-39).
- Step 302's check (section 11, and the joint audit's section 1): checked in full only up to round 6, with shares still up to 0.078 off; even shares are claimed only from round 9 or 10 on, by bounds (R36-22).
- The one-port rule (section 10): its lane reworded it a third time (R39-29, R39-30). The 1,380-pair sample behind record R33-12 was withdrawn by the lane as not replayable (R39-31).


### [12. The afternoon round (Jan 1, about 18:16 to 18:52 UTC)] line 366

**Second-hand lines.** Framework-branch files record five lines as Billy's words of Jan 1 (two section headers, step 240's line, a line on steps 310 and 314, and the in-place page's line); agents wrote them down, and they were not checked against anything he typed (R36-19, R36-20, R36-30).


### [13. The evening round (Jan 1, about 19:00 to 19:23 UTC)] line 380

**What the lanes found.**


### [13. The evening round (Jan 1, about 19:00 to 19:23 UTC)] line 393

**Corrections made in sections 11 and 12** (in place):
- The witness step (section 11): Correspondences 16 gives a second route, for accepted histories only: "**One extra bit can turn the pulse in Correspondences 15 into a check of its own working conditions.** We can remove both assumed holds and the assumed monotonicity from the acceptance test. We cannot remove the need for observations of actual versions extending through handoff." (R43-14) The extra bit must be an anchored, calibrated or square reading, since comparisons inside the isolated bank fail in all 48 contexts (reader R43).
- The Finster interval (section 11): the Codex Finster lane audited it: "I give the exact repair. These findings delimit what that code establishes. Neither yields a cheaper population. This report alone certifies no full endpoint." (R42-25) (Late verdict: R48-23, section 14. Night: the lane's own directed proof covers 23/200 to 7/50 + 2/(5·2^35), and only the part above stays open, R59-30, R59-32; section 15. Unchanged at the Jan 2 pins: R67-03, section 16.)
- The ledger's open items (section 11, and the joint audit's section 5): at the evening head E11 and F7 are derived and F8 is new (R44-30, R44-31). (Night head: F8 derived too, R53-37; section 15.)
- The Ellis lane's least gap (section 12): the least squares come out as the mean of all ways, exactly for two alike gaps and approximately otherwise, given its pieces, each way counted once and its declared lengths, so the least gap rests on a supplied measure (R40-18; reader R40). The Lincoln lane's round 51 adds that "That the most others win" is a further supplied demand (R40-21). (Later merged, under H-all, into the supplied weight on readers: section 14.)
- The two-sector control (the joint audit's section 1): step 244 narrows the supplied item to a carrier for the literal action (R40-05).


### [13. The evening round (Jan 1, about 19:00 to 19:23 UTC)] line 400

**Second-hand lines.** Framework files record two more lines as Billy's words; agents wrote them down (R40-27, R40-35).


### [14. The late-evening round (Jan 1, commits stamped about 19:19 to 20:2] line 412

**What the lanes found.**


### [14. The late-evening round (Jan 1, commits stamped about 19:19 to 20:2] line 424

- **The Finster interval.** The Codex Finster lane's verdict: "**The proposed wider interval $[23/200,3/20]$ remains open globally in this audit.**" (R48-23) At the night pins the lane's own directed computer-assisted proof (not in Lean) covers 23/200 ≤ κ ≤ 7/50 + 2/(5·2^35), so of that interval only the part above 7/50 + 2/(5·2^35) stays open (R59-30, R59-31, R59-32; section 15); it is unchanged at the Jan 2 pins (R67-03; section 16).


### [14. The late-evening round (Jan 1, commits stamped about 19:19 to 20:2] line 425

- **A complexity caveat.** The archived `StandardComplexity.lean` defines a polynomial reduction by an output-length bound and the pull-back of P, with no machine that computes the reduction; the joint lane gives a written counterexample showing this is strictly weaker than computable FP, and notes that ordinary NP-complete languages still meet the archive's definition. The file does not build as tracked (readers R49 and R51).


### [14. The late-evening round (Jan 1, commits stamped about 19:19 to 20:2] line 427

**Corrections made in place.**
- The cross-comparison test (the joint audit's section 3, item 1): its conjugation half is now in Lean both ways on the Turok head (Lean, reported; not rerun here), for independent lifts in a full form (R46-06).
- The join readings of section 13 and the joint audit's section 6: rewritten after audit N20 as a list of single-model cases of several kinds, with no general rule claimed; O4 appears in the evening's entropy case and in R49-15.
- The Finster interval (section 11, and section 13's line points to it): the Codex lane's verdict (R48-23). (At the night pins its directed proof reaches down to 23/200: R59-30; section 15.)
- The least gap (section 12, and section 13's line points to it): under H-all, each way once follows from the supplied weight each thing of one depth once (R46-12, R46-37).
- The carrier for the literal action (the joint audit's section 1): it would be a new primitive (R46-05).
- The obl-language quotes (the joint audit's section 6 and all four replies rows that quote step 35): for parents that are questions (R51-28).
- Section 13's note count and the board note, and the evening replies table's PairFold row, which names the wrong lane (reader R50).
- The P = NP line of section 3: the complexity caveat above.


### [14. The late-evening round (Jan 1, commits stamped about 19:19 to 20:2] line 437

**Second-hand lines.** Framework files record three more lines as Billy's words, and the whole-board note carries an agent-written statement of his goal; agents wrote them down, and they were not checked against anything he typed (readers R46 and R51).


### [15. The night round (Jan 1 to 2, commits stamped about 20:21 UTC Jan 1] line 452

**What the lanes found.**


### [15. The night round (Jan 1 to 2, commits stamped about 20:21 UTC Jan 1] line 476

- **The Finster interval.** The Codex Finster lane's Report 155: "**The price problem gives a different answer.** At every $$ 23/200\le\kappa\le 7/50+2/(5\cdot2^{35}) $$ the unique optimizer of $S+\kappa T$ is W up to common unitary, with price $(1+9\kappa)/80$." (R59-30) The first W transition lies in [7/172, 23/200) (R59-30). It is a directed computer-assisted proof whose trust base includes dynamic binary64 rounding and AVX-512: "The traversal and floating-point implementation have not been formalized in Lean." (R59-31) It takes the Claude lane's exact kernels as inputs, so it is not independent of them (reader R59). The part up to 3/20 "is also outside the present directed proof" (R59-32). So of the interval that section 14 reported open, the part from 23/200 to 7/50 + 2/(5·2^35) is now proved by the lane, its directed proof reaching down to 23/200 and its Report 139 giving the upper end (R59-30), and the part above stays open (corrected Jan 2, after audit N22-09: it gave the whole part to the directed proof). At the Jan 2 pins the interval is unchanged (R67-03, R67-04; section 16).


### [15. The night round (Jan 1 to 2, commits stamped about 20:21 UTC Jan 1] line 480

**Corrections made in place.**
- The Finster interval (sections 11, 13 and 14, and the joint audit's late-evening row for the lane): at the night pins the lane's directed proof reaches down to 23/200, and with its Report 139 it gives W's uniqueness on 23/200 ≤ κ ≤ 7/50 + 2/(5·2^35) (R59-30, R59-31, R59-32; corrected Jan 2, after audit N22-09).
- Step 338 (section 14's O4 line): it landed with Lean at `f2b63082d` (R52-24, R53-32).
- Section 14's Limits: Ellis run 86 withdrew the grain lead (R52-30, R53-35); and the subset-rank note's count needs every subspace attained and every subset queryable, which the note says is not established for the original fixed grammar (R60-04).
- F8 (sections 11 and 13, the joint audit's section 5 and its evening row, and the ledger entry): derived at `0aba421ca` (R53-37).
- `open-questions/SYMMETRY-PREMISE.md`, and `STATE.md` l.11 (the P2 line: anonymity is weaker than P2, so the earlier policy theorems do not give P2): limiting a law to the pair's own anchors is strictly stronger than singling out nothing, since a law can single out nothing and still read a third item (framework chain step 79, Dec 26; R53-22); the deep pass's own `NOTHING-SUPPLIED.md` had such a law since Dec 28 (audit N2). After audit N22 (N22-01, N22-17), the two reading-W lines of `WRITE-UP.md` and the rounds line of `PREMISE-LEDGER.md`, which still called the symmetry condition P2, say the same.
- The literal action (section 14's O3 line and the joint audit's O3 line): step 268 answers step 256's open line no, by a written reading (R52-21).
- The join (section 14's list and the joint audit's section 6): the night's cases are listed above, and the joint audit adds a night paragraph.
- Reader records, qualified and not edited. R50-41's reading of paper 15's index counts as ledger C3's growth does not continue past nine letters outside the translation-only class (R56-31). R50's line that paper 15's worst case is about n²/4 bits holds in paper 15's affine model; for arbitrary signed permutations the worst constant lies between 1/8 and 1/4 (R56-37, R56-42). The sentences that R51-28 (its second sentence) and R51-31 quote are superseded by obl-language's fifth review (R53-49, R53-50), so section 14's obl-language line and the joint audit's now cite the new wording. R44-34's four-read law is the joint lane's, and E5's own content is the split into one read the guard supplies and three paid (R53-76). R54-01 and R54-15 say force-discovery's night agreements with the deep pass come from the register text, not from reading it; that rests on the branch files only, and the lane's session says in the Jan 1 evening transcripts that it read the deep pass before its results (R62-59; added after audit N22-02). No other line of this file or of the joint audit rests on these records.
- A claims record, qualified and not edited, as the reader records are: `claims/J-extra-003.jsonl` line 48 records the header of the collection's `GlobalWalshTwoAdic.lean` as an unconditional Lean proof, but its multi-output theorem carries the explicit hypothesis hBoundOfCancel, which in a shared circuit needs a proof (R58-13). No line of the deep pass uses that record.
- The Jan 1 evening archive (sections 13 and 14): its fifteen transcripts are now read (R62-01).
- Made by another commit (`203209276`), not here: the candidates README's attribution (R60-06) and the Observer 46 precedent in `candidates-20270101/REGISTER-UPDATE.md` (R57-15).


### [15. The night round (Jan 1 to 2, commits stamped about 20:21 UTC Jan 1] line 493

**Second-hand lines.** Framework, Lincoln and Ellis files record more lines as Billy's words, in step headers, run headers and READMEs; agents wrote them down, and none was checked against anything he typed (readers R52 and R53). The midnight report gives as "Billy's words for the lane" a sentence that is, word for word, the opening of the coordinating note's dispatch 9 (R52-01). Step 268 says that adding the literal action is his choice; that is an agent's statement about him, not his words (R52-21). Hidden-return and the integration lane copy two lines that the algorithm walkthrough records as his words, already in the deep pass (R55-03, R59-28). The visual atlas README carries one line as his words (reader R60), and a recovered Dec 21 transcript that the Beal pick-up lane copied holds a user prompt whose author is not recorded (R53-78). No line of the fifteen Jan 1 transcripts can be attributed to him, since none records who typed a user turn; twelve turns are copies of agent-written notes (reader R62).


### [16. The Jan 2 round (commits after the night pins, to about 02:15 UTC ] line 506

**What the lanes found.**


### [16. The Jan 2 round (commits after the night pins, to about 02:15 UTC ] line 523

- **The Finster interval.** The Codex Finster lane's bundle 26 leaves it where section 15 put it: W is the unique optimizer on 23/200 ≤ κ ≤ 7/50 + 2/(5·2^35), the first W multiplier is still only bracketed in [7/172, 23/200), and "There is no proof here of the unrestricted $7/172$ bound or of a cheaper iid law." (R67-03); "Ordinary floating margins do not extend this argument to $3/20$." (R67-04) New, on a restricted family only: on the 42 rays of the bank the first W multiplier is exactly 7/172 (R67-05, R67-06); and just above the ten-word budget 9/80 the budget minimizer has exactly 26 atoms (R67-08), a budget result, not the price question.


### [16. The Jan 2 round (commits after the night pins, to about 02:15 UTC ] line 528

**Corrections made in place.**
- The cross-comparison test on the actual fixtures (section 14's O3 line and the joint audit's section 3, item 1): Turok's `Pauli.lean` now proves that the handoff's two fixture forms meet every hypothesis of the converse, with Pauli lifts that need a supplied phase i; it does not show that the fixtures' actual receipts are these lifts, so K5, K8 and section H's open item stand and O3 stays supplied (R63-38, R64-19).
- The ledger's section M (section 15's O3 line): the universality result's conditions, USp or SO of 2^(k+1) in encoded form for an even number of marks with the supplied controls and routing Hadamard, all of SU only with a supplied non-real phase, and the Jan 1 numerical u(8) note withdrawn; the reworded header still says exact arithmetic, so R53-39 stands (R64-31 to R64-35, R64-37).
- Obl-language's steps 36 to 38 (section 15's line): the night-pin name of Report 20's pair is replaced by the lane's constructed pair, whose silence to the start and one port hold by construction (R64-26), and the third review after the Jan 2 pins is noted there (Limits).
- The framework's audit 18 (section 15's midnight O1 line, its run 88 line and its Limits, and the joint audit's night O1 line): these now cite the readers who read section 18 in full (R63-02, R63-03, R63-08, R64-14).
- This deep pass's assignments (section 15's line): the idle-wave handoff's item 7 with its third part, the revisit of the 24-cell, parity and Bell priority corrections, and its out-of-date summary of the candidates (R66-03, R66-04).
- The Jan 2 02:00 Drive files (section 15's opening paragraph): volume 1's transcripts are now read (R72-01); volume 2 was not opened.
- The Finster interval (sections 11, 13, 14 and 15): unchanged at the Jan 2 pins (R67-03, R67-04).
- Reader records, qualified and not edited: R53-44's numerical u(8) note is withdrawn by its lane (R64-34); the sentence that R53-65 quotes, that real turns force the signs wherever the sign needs them, is superseded (R64-22, R64-24), as section 15 says for R53-63 to R53-65; R52-32's run 87 asks include that no place has a position, which is now a supplied demand of its own, not a reading of no names (R64-09, R63-36). No other line of this file or of the joint audit rests on these records.
- The readers' other suggested status notes are carried by the lines above, and the older lines, which stay correct, are not changed: reader R65 on section 14's Hidden-return 22 line and section 15's lines on the fifth study, same final state and the join list; reader R68 on section 15's lines on section H, the which-way cases and this deep pass's assignments; and R71-23 on section 15's line on Integration 28.


### [16. The Jan 2 round (commits after the night pins, to about 02:15 UTC ] line 539

**Second-hand lines.** Framework and Ellis files record more lines as Billy's words, in step headers, run headers and the audit's who-is-on-what line, and the audit 18 header quotes an instruction without naming a speaker; agents wrote them down, and none was checked against anything he typed (readers R63 and R64). The coordinating lane's routing note says it was written "For Will's request to properly fold in all older, current and new Obelisk work." (R69-39), and its older-foundations note reports that an unnamed user confirmed two sessions running (R69-38); these are agent-written statements, the first naming him, and the files do not show how any request reached the lane. The byte copies of the algorithm walkthrough in Blueprint 32 and Integration 29 carry that document's lines recorded as his words, already in the deep pass (readers R66 and R71). No line of the sixteen Jan 2 transcripts can be attributed to him, since none records who typed a user turn; seven are copies of an agent-written note and seven more one generic text that links one (reader R72).
