# Review: FINDINGS.md, methods that place observed things from data

tracker: pending (no issue number exists; the lead is to file it).

Agent-written 2026-11-11 by `starscream` (independent reviewer; not the owner of any file reviewed). Nothing here is adopted, and nothing here is Will's word.

**Version reviewed.** The run folder is uncommitted, so it was reviewed as a frozen set of working files pinned by SHA-256. I recomputed every hash with `shasum -a 256` before reading, and all five match the brief:

```
a7d562859aa0278e626c70326f69abea4b4ac9cd860bb8345fe74810953afbf9  FINDINGS.md
d6c7a2891203b4a08cbae39dfb8d0d242629417db85179044c0c9e36c7aab3b2  brief.md
62bdcc59418064e019f0a2a19bcfe256f5747ba630d9f73c3b82c10b8c15ae67  em_search.py
42580273585eb50b43d11517fe3aae271ee70edadf1a8a52da1cd05fa3dd3286  sweep-spectral.md
0504170c94ddaddbc78eb24d7b84d62f08ed5f49948186bad0a6f86130e475c9  sweep-geometry.md
```

The worktree HEAD is `200810e2`. I read the records and the Lean on `claude/session-e13cf057-20261111` at `13bbce4b`, which is that branch's tip and the commit FINDINGS cites for `netFlow`. Between `c366e558` (the commit the sweeps read) and `13bbce4b`, C-044 and C-046 gained only a "Known law" section. I confirmed that C-044, C-046 and C-047 did change between `49b1d6c8` and `c366e558`, as FINDINGS says.

## Verdict: pass with changes (13 findings)

The structure, the disclaimers and the limits hold. Nothing is read as activation, no method is recommended, and no law is put to Will as a choice. Three mathematical statements that reach "In short" are wrong as worded for C-046's own law, and I give an exact counterexample for each (findings 1 to 3). Several of the sweeps' judgments are presented as established (findings 4 and 5), and the opening caveat understates how much rests on abstracts (finding 6). Findings 1 to 6 should be fixed before this goes to Will. Each one is a rewording and needs no new work.

The examples below use the law exactly as `DriftDiffusion.lean` defines it. `flowStep τ k u i = u i + τ·Σ_j (k j i·u j − k i j·u i)`, so u ↦ P u with P = I + τQ, where Q = Kᵀ − diag(row sums of k). I computed them in exact rational arithmetic in a scratch script outside the repository (`checks2.py` in the scratchpad). The script fetches nothing, and I did not run `em_search.py`.

## Findings, most serious first

**1. "A disturbance dies away as a sum of real, non-oscillating terms, slowest first" is false for C-046's law, and C-046 itself was corrected on this point. The same flaw is in "In short" 3.**

- The sentence (FINDINGS section 2, "How it meets C-046", second bullet): "Under its assumptions they follow by linear algebra: a disturbance dies away as a sum of real, non-oscillating terms, slowest first."
- In short 3: "the eigenvector coordinates of the law's own operator are its slowest-relaxing patterns."
- The evidence: C-046 at `c366e558`/`13bbce4b` replaced "every balanced law relaxes without oscillating" (wording at `49b1d6c8`) with "A run may still overshoot and alternate while it dies away; only persistence is excluded." FINDINGS brings back the wording that was withdrawn.
- Worked example, inside the Lean's own hypothesis for `flowRun_tendsto` (`τ * Σ_j k i j < 1`): take four places on a ring with every rate 1 and τ = 49/100, so τ·Σk = 49/50 < 1.
  - The eigenvalues of P are 1, 1/50, 1/50 and −24/25.
  - The pattern (1, −1, 1, −1) maps to −24/25 times itself. It is the slowest to die, and it flips sign every step.
  - The two "spectral coordinate" patterns, the cosine and sine of the second Laplacian eigenvalue, shrink by a factor of 50 per step.
  - So the slowest-relaxing pattern is the Laplacian's top eigenvector, not the coordinates that spectral embeddings keep, and it oscillates.
- Where the claim does hold: in continuous time (du/dt = Qu), or for a step small enough that τ·Σ_j k_ij ≤ 1/2 at every place. Gershgorin on the columns of Q puts every eigenvalue in [−2·max_i Σ_j k_ij, 0], so P's eigenvalues then lie in [0, 1].
- Correction (section 2): "In continuous time, or with a step small enough that each place sends out at most half of what it holds per step, a disturbance dies away as a sum of real, non-oscillating terms, slowest first, and the slowest are the spectral coordinates. With C-046's larger permitted step, a pattern can alternate in sign while it dies, and the slowest pattern can be the most rapidly alternating one (reviewer's example: four places on a ring, step 0.49)."
- Correction (In short 3): add "(in continuous time, or for a small enough step)".

**2. Judgment 3 and In short 4 ("cycles that persist would reject every first-order linear law of this kind, balanced or driven") leave out the conditions the claim needs, and the stated exception is wrong for driven laws.**

- The sentences:
  - Section 2, judgment 3: "Every finite, connected first-order linear law converges to one settled pattern, balanced or driven (apart from laws that only alternate)."
  - In short 4 drops even that exception.
- Counterexample 1, the step size: two places, rate 1 each way, τ = 3. P has eigenvalues 1 and −5, and the run diverges. Convergence needs non-negative rates and a bounded step. With the Lean's strict bound τ·Σ_j k_ij < 1 and strong connectivity, P is non-negative and irreducible with a positive diagonal, hence primitive, and the run converges. That is the Perron–Frobenius step, which the sweep did not open.
- Counterexample 2, the exception: at the boundary step τ·Σ_j k_ij = 1 the exception is periodicity, and its period can be any length, not 2.
  - A one-way loop of three places (k12 = k23 = k31 = 1, others 0, τ = 1) is `Connected` in the Lean's sense.
  - Its run from (1,0,0) is (0,1,0), (0,0,1), (1,0,0), ... for ever. P's eigenvalues are 1 and −1/2 ± (√3/2)i.
  - That is a driven law with a cycle that persists. "Only alternate" is right for balanced laws, whose periodic case has period 2, and wrong for driven ones.
- "First-order linear law" without "of this kind" (non-negative rates, total kept) is too broad. Signed rates are allowed by the type of `k` and can give persistent rotation.
- Correction (judgment 3): "In continuous time, and for the discrete step whenever each place sends out less than it holds in one step (the condition C-046's convergence theorem uses), every finite, connected law of this kind (non-negative rates, total kept) converges to one settled pattern, balanced or driven. With a larger step a run can diverge. At the boundary step a law can cycle for ever, with period 2 if balanced and with any period, for example a rotation round a loop, if driven."
- Correction (In short 4): add "(in continuous time, or under C-046's step condition)".

**3. "Anything driven loses the real spectrum", and damped rotation offered as a mark of a driven law alongside the current. A driven law can have a real spectrum, and only the current is an exact criterion.**

- The sentences:
  - Section 2, "Where the bridge stops": "Anything driven loses the real spectrum and the simple distance picture."
  - Judgment 4 and In short 4: "what marks a driven law is a lasting net current round a loop, or damped rotation."
- Worked example: three places with rates k12 = k21 = 1, k23 = k32 = 1, k31 = 1 and k13 = 0.
  - Q has eigenvalues 0, −2 and −3, all real and distinct.
  - The settled pattern is π = (3, 2, 1).
  - The stationary currents π_i k_ij − π_j k_ji are 1 on each of 1→2, 2→3 and 3→1, which is a lasting net current round the loop.
  - Because the eigenvalues are distinct, a small positive k13 keeps them real, so this is not an artefact of the one-way link.
- What is exact: at the settled state, detailed balance holds if and only if every link current is zero, and non-zero currents on a finite set decompose into loops. Complex eigenvalues are sufficient for driven, because a balanced law is self-adjoint in the π-weighting, but they are not necessary.
- Correction (judgment 4): "What singles out a driven law exactly is a lasting net current round a loop at the settled state. Damped rotation while relaxing (complex eigenvalues) proves a law is driven, but its absence does not show balance: a driven law can relax with a real spectrum (reviewer's three-place example)."
- Correction ("Where the bridge stops"): "Anything driven loses the guarantee of a real spectrum and the Euclidean distance picture."
- Correction (section 4, the "law is balanced" row): add "real slow eigenvalues are necessary, not sufficient".
- The sweep says the same thing (sweep-spectral section 5, "Reversibility"), so the error is inherited. Its current claims rest on two sources read at ABSTRACT depth (1105.2178, 1002.4520), and FINDINGS does not disclose that. See finding 6.

**4. In short 5 and "How it meets C-044" drop the sweep's condition, and "trivial" mislabels C-046's settled pattern.**

- The sentences: In short 5, "It is the counterpart of the one pattern every such embedding throws away", and section 2, "the record's results use only the largest value."
- The evidence:
  - sweep-spectral section 2 says "**For a random-walk matrix** the leading eigenvector is the trivial one ... C-044's leading pattern is the **analogue** of that discarded vector", and "C-044's proved results involve only the largest value **and its pattern** (items 4, 5, 7)".
  - C-044's T is a non-negative, not necessarily stochastic, map. Its largest value λ is not 1 (the threshold γλ > 1 is the content), and its leading pattern is generally not constant. It says where the loop's growth concentrates, and item 8 rests on where it lives.
  - Reviewer's knowledge, not checked against any source in the sweeps: embeddings built from an unnormalised adjacency or similarity matrix keep its leading eigenvector. Only the constant eigenvector of a normalised random-walk operator is discarded as uninformative.
- The same problem appears at C-046 item 6. The first eigenvector of the amount (forward) operator is π = exp(βΦ), which is exactly item 4's content. It is constant ("trivial") only on the ratio (backward) side.
- Correction (In short 5): "The loop record's leading pattern is not a spectral coordinate. It plays the role that, for a random walk, is played by the constant pattern that spectral embeddings discard; but the loop's round trip is not a random walk, so its leading pattern is not constant and carries content (sweep's judgment)."
- Correction (section 2): "only the largest value and where its pattern lives". In the C-046 bullet, replace "trivial" with "first (settled-pattern) eigenvector, constant only in ratio-to-profile form".

**5. Sweep judgments presented as established or unmarked.**

- Section 2, "What is established", bullet 3 ("A decomposition at several scales is then a ranking ... This holds if and only if the operator is the law's own."). sweep-spectral marks this "(JUDGMENT, from S2, S5, S8)". The "only if" is not shown by anything. Correction: move the bullet under the judgments, or mark it "sweep's judgment", and write "holds when the operator is the law's own; for a similarity graph the same arithmetic ranks the analyst's graph".
- In short 6, and the table rows "Levels from a directed graph" and "Tests of tree-likeness and curvature". sweep-geometry 2a and 2e mark these "My judgment" and "What I add from the abstracts and PLACE's reading, as my judgment". 2001.05173 was read at ABSTRACT in this sweep, and PLACE and threadC are another session's unreviewed notes. Correction: add "(sweep's judgment; levels from abstracts and another session's unreviewed notes)".
- Section 3's ten checks. Both sweeps label these JUDGMENT and "at least" / "at minimum"; FINDINGS gives neither. Correction: "At least these (the sweeps' judgment) ...; passing all of them would still not establish coordinates."
- Section 1's origin entry ("the method imposes a weighted centre"). sweep-spectral section 1 marks it JUDGMENT. Mark it.
- "How it meets C-044. It does not." and In short 5 are the sweep's reasoning (its MAPS, not a source). Mark them.

**6. The opening caveat understates how much rests on abstracts.**

- The sentence: "most were read in part (the first 100,000 characters), about twenty at abstract depth only".
- Evidence, by count from the sweeps' own depth labels:
  - sweep-spectral: 10 PART, 1 FULL, about 20 ABSTRACT plus 1 ABSTRACT PAGE.
  - sweep-geometry: 14 PART, about 17 ABSTRACT plus 1 ABSTRACT PAGE.
  - That is about 25 opened against about 38 at abstract depth.
  - The 100,000-character truncation applied to only some pages (sweep-spectral section 6 names four).
- Load-bearing abstract-depth sources are not flagged. The two cycle-current sources behind judgment 4 are among them, as is 2001.05173 behind In short 6. Section 1's hyperbolic and levels rows rest partly on threadC and PLACE, which are another session's unreviewed notes.
- Correction: "about 25 papers were opened (through a tool that returns a summary; some long pages to 100,000 characters only) and about 38 were read at abstract depth only. Judgment 4's current claim and the levels claims rest on abstracts and on another session's unreviewed notes."

**7. "C-046 item 6 ... is the statement about the first, trivial eigenvector" is half right.**

- What is right: uniqueness (`settled_unique`) is the statement that the settled eigenvalue is simple.
- What is wrong: "always reached" (`flowRun_tendsto`) is a statement about all the other eigenvalues, namely that they lie strictly inside the unit circle, and it holds only under the strict step condition τ·Σ_j k_ij < 1, which the paraphrase drops.
- On "trivial", see finding 4.
- Correction: "item 6's uniqueness is the statement that the first eigenvalue is simple; its convergence, under the step condition, is the statement that every other mode decays."

**8. The constructed cone test, section 3's quotation, and the open 45°.**

- Describing the sweep's construction is not a breach of the angle-test ruling. It uses no pairing between places measured from A and no comparison of two directions from A. It is clearly marked "not an established method", and it is a test an application could run, not a recommendation.
- Two corrections are still owed:
  - The approved sentence that bears most directly on it is missing. Section 3 quotes only "Reliable extraction alone does not establish coordinates." but `theory/CURRENT-POSITION.md` section 8 (line 241) continues "A constructed geometric example does not validate a method for assigning coordinates to observations." Add that sentence in section 3 and at the end of section 4.
  - The binding text of W-091 lists "the open meaning of the 45° angles" among the matters left for Will's word. Add to the section 4 sentence: "the meaning of the 45° half-angle is open (listed for Will's word with the angle-test removal); a pass or failure of this fit would give it none."
- The first approved quotation in section 3 is verbatim and in section 8. Line 241 at HEAD and on the session branch.

**9. The key was copied, and the brief forbids copying.**

- The sentence (section 6): "The key was copied from the file the physics session saved ... It is in this session's scratch folder only."
- The brief's Limits say: "The key is read from a file outside the repository; never print it, copy it, or put it in any file."
- The copy is disclosed but is not named as a departure from the brief. The dialog selection authorises using the saved key, not copying it.
- I did not open the key file or the scratch folder's key.
- Correction: add "This is a departure from the brief's limit 'never ... copy it'; the lead should decide whether the copy is deleted (a deletion needs Will's word)."

**10. The allowance is fully explained by the two sweeps running at the same time, so "something else was drawing on the same account" is unsupported.**

- sweep-spectral's first call printed 8152 and its last 8105, a fall of 47 after its first call.
- It made 23 further calls and sweep-geometry made 24, which is exactly 47. The requests ran over the same window, 01:28 to 01:36Z.
- Correction: "Each sweep saw the other's calls; the totals are consistent with no other user."

**11. Linearity is right, and it rests on the field being held fixed. "Checked in the Lean" means the source was read, not built.**

- What I confirmed in `DriftDiffusion.lean` at `13bbce4b`:
  - `netFlow k u i = Σ_j (k j i·u j − k i j·u i)`, with `k : ι → ι → ℝ` fixed, so `flowStep` is linear in u. `DriftDiffusionConvergence.lean` proves `netFlow_sub` and `netFlow_smul`.
  - `Balanced k π := ∀ i j, k i j·π i = k j i·π j`, which is exactly pairwise (detailed) balance against π, over every pair.
  - The collecting law (`driftRate`, balanced against exp(βΦ) when the links are symmetric) and the easing law (`easeRate`, balanced against the constant when the links and the ease are symmetric) are both instances. The lattice versions `collectRate` and `passRate` are the same definitions.
  - The in-place law `inPlaceStep` is affine and place-local, with no links, so no chain mapping applies to it. Its operator is (1 − τ)I and it has no spectral coordinates. C-046's statement does not cover it, and FINDINGS does not claim it does.
- Caveat to add: the law is linear only because Φ is a fixed input. C-046 records Will's statement that the field "is very much determined by its innards". If the field were made to depend on the amounts, the law would not be linear and the bridge would not apply.
- Correction (In short 3): "(read in the Lean source; linear because the field is held fixed)".

**12. In short 1: "where the top is" is too strong as worded.**

- What the data can single out: a candidate point. Examples are the extremes of the first non-trivial eigenvector up to its sign (sweep-spectral S3 section 4.1: "centres at its extremes") and the highest-level node in a ranking. What stays free or conventional is the coordinate value of that point (its level, its place relative to the imposed centre) and which of the two signs is "up".
- The other table entries check out: sign, basis within a repeated eigenvalue, scale, the ring up to rotation and reflection (correct: the cosine and sine eigenspace of an even ring is acted on by O(2)), linear identifiability (correct: f ↦ Af with g ↦ A⁻ᵀg leaves every inner-product score unchanged, so lengths and angles are not identified), and levels fixed up to one constant per weakly connected piece with "one link" as unit (correct).
- Correction (In short 1): "which point is the top may be suggested by the data up to a sign or a tie, but its position (its level, or where it sits relative to an imposed centre) is left free or set by convention."

**13. Smaller points.**

- (a) Brief item 5 asks for a comparison with C-047. sweep-spectral section 3 makes one (a counting fact of the same form; the mirror counterpart). FINDINGS omits it, and should give one line marked as the sweep's judgment.
- (b) Section 4 says "Twenty ... nine ... and eleven", then "One further test is the geometry sweep's own construction", but that construction is the eleventh. Write "One of the eleven".
- (c) The motion row and In short 7: "cannot be told apart at all" holds for the linear-drift, additive-noise model class of 2410.22729, which in that class is identifiable unless the start has a rotational symmetry. Add "in the model class studied".
- (d) The spectral coordinates of diffusion maps are the ratio-side (backward) eigenvectors. The patterns of amounts that die away are π times those. Say which side is meant.
- (e) Section 7: say that Will's words there were typed or clicked in this session and cannot be checked from the repository. W-065 asks that a click be recorded with its label and the drafted sentence it sent; give the sentence sent by "Yes, sweep it" and by "Use the saved key (Recommended)".
- (f) Section 6 omits two of the geometry sweep's disclosures: the fetch summary for 2410.22729 added its own check, and the summary for 2012.10559 offered an inference. Add them.
- (g) Fitness for Will (In short): the content is close to right once findings 1 to 4 are fixed, but several terms want a gloss on first use:
  - "balanced law": at the settled state as much passes each way along every link.
  - "driven law": not balanced, so something circulates.
  - "first-order linear law": the change in each amount is proportional to the amounts now.
  - "damped rotation": a pattern that turns round a loop while it fades.
  - Also "embedding", "metric", and "the record on expression at fixed places" / "the loop record" (say C-046 and C-044 by what they are about).

## What I checked

- All five hashes, recomputed.
- Every factual sentence, table row and In short line of FINDINGS.md against the two sweeps, passage by passage. Lines not named above are stated faithfully.
- `DriftDiffusion.lean` in full (`netFlow`, `flowStep`, `Balanced`, `driftRate`, `easeRate`, `inPlaceStep`).
- The statements and hypotheses of `DriftDiffusionConvergence.lean` (the strict step condition of `flowRun_tendsto`) and of `LatticeDynamics.lean` (`collectRate`, `passRate`, `collect_run_tendsto`, `pass_run_tendsto`).
- The C-044 and C-046 records at `13bbce4b`, and the diffs of C-044, C-046 and C-047 from `49b1d6c8` to `c366e558` to `13bbce4b`. The statement lines of `SurfaceLoop.lean`.
- Exact rational checks of the following (scratch script, no data, no network):
  - judgment 1, on the path 1–2–3: with eases (1, 1) the eigenvalues are 0, −1, −3 and the slow pattern is (1, 0, −1); with eases (1, 2) they are 0, −3 ± √3 and the slow pattern is about (1, −0.268, −0.732). The settled state is even in both, so judgment 1 holds.
  - judgment 2, on a triangle with forward rate 3/2 and back rate 1: the even state is settled and the law is not balanced, with current 1/2 round the loop and complex eigenvalues −3.75 ± 0.433i. So judgment 2 holds.
  - the counterexamples in findings 1 to 3.
- W-091's text and binding in `theory/APPROVALS.jsonl`, and the section 8 quotation in `theory/CURRENT-POSITION.md`.
- `em_search.py`, read only: it reads the key from a file named in an environment variable and does not print or write it.
- The limits of brief.md, one by one: no activation reading, no meaning for held items, no recommendation, no law as a choice, nothing built on a pairing from A (finding 8), and nothing from another field offered as evidence about the theory. The one borderline case is judgment 2's use of a Langevin source for a finite-law fact. My three-place example makes the source unnecessary, and it could replace it.
- `records/runs/20261111-structure-methods/QUEUE.md`, for the "explored thoroughly" paraphrase. It quotes Will's typed words, labelled as not in the ledger.

## What I did not check

- No arXiv source was opened (no web access in this review). Every source claim was checked only against the sweeps' own reports, not against the papers. The point about adjacency embeddings in finding 4 is my own knowledge and was not checked against a source.
- I did not rebuild the Lean or run any axiom check. FINDINGS rests on reading one definition, not on a build, and I read the source likewise. C-047 and `FieldReadings.lean` were not read beyond the sweep's account, and `PlaceLattice.lean` was not read.
- The raw API results in the scratch folder, the key file, session transcripts, and the snapshot notes of the other sessions (threadC, PLACE) were not opened.
- I did not check whether the quoted approved sentences have a current approval row. I checked only that they appear verbatim in `theory/CURRENT-POSITION.md` section 8.
- I did not check the robots-timing lapse or the 15-second spacing claims (no logs).
- Whether Will's words in sections 0 and 7 of FINDINGS are what he typed or clicked cannot be checked from the repository.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `FINDINGS.md` at sha256 `a7d56285…`, uncommitted. The folder was first committed in `b7a8733e`, which preserved it from an uncommitted working copy. `FINDINGS.md` there (sha256 `ce11b49c…`) says "All 13 are applied here. The corrected text was not rechecked." This section is that recheck.

| Finding | State | Evidence at b7a8733e (`FINDINGS.md`) |
|---|---|---|
| 1. Real non-oscillating decay | closed | Line 51 has the continuous-time and small-step condition and "reviewer's exact example: four places on a ring, every rate 1, step 0.49". In short 3 has "(in continuous time, or for a small enough step)". |
| 2. Convergence conditions; the exception | closed | Line 57 is the corrected judgment 3, with divergence beyond the step condition and "with period two if balanced, and with any period … if driven". |
| 3. Driven with a real spectrum | closed | Line 58 is judgment 4 as corrected. Line 69: "loses the guarantee of a real spectrum". The table row (line 93): "Real slow eigenvalues are necessary, not sufficient". |
| 4. Leading pattern and "trivial" | closed | In short 5 (line 23) as corrected. Line 61 has "where its pattern lives". Line 50: "constant only when written as a ratio to that pattern". |
| 5. Sweep judgments unmarked | closed | Marked "sweep's judgment" (lines 11, 23, 24, 31, 35). Section 3's checks are "At least these (the sweeps' judgment …)". The bridge "holds when the operator is the law's own". |
| 6. Abstract-depth caveat | closed | Line 11: "about 38 were read at abstract depth only". |
| 7. Item 6 half right | closed | Line 50. |
| 8. Approved sentence missing; 45° | closed | Line 73 quotes both approved sentences. Line 100 quotes "The meaning of the 45° angles remains open." |
| 9. Key copied against the brief | closed | Line 113 names the departure, and says a deletion needs Will's word. |
| 10. Allowance | closed | Line 112: "the totals are consistent with no other user", with the earlier message to Will called unsupported. |
| 11. Linear because the field is fixed | closed | Lines 21 and 49. |
| 12. "where the top is" | closed | Line 19. |
| 13 (a) to (e), (g) | closed | (a) "How it meets C-047" (line 63); (b) "One of the eleven" (line 100); (c) "(shown for the classes of model the two papers study)" (line 25); (d) the ratio side (line 44); (e) the clicks with their texts (lines 113, 119); (g) the glossary "Words used below" (line 15). |
| 13 (f). Two disclosures of the geometry sweep | **not closed** (low) | Section 6 (lines 108–116) still omits them. `sweep-geometry.md` line 216 has both. Fix: add to section 6: "The geometry sweep also reports that the fetch summary for 2410.22729 added a check of its own (a Gaussian version of the counterexample), not relied on, and that the summary for 2012.10559 offered an inference about curvature and scale, marked as an inference." |

Bookkeeping, not a finding: `FINDINGS.md` line 9 ("The corrected text was not rechecked") is stale with this recheck.

RECHECK: 1 open
