# Intake review of the tracker #226 lane

**tracker #226, intake under tracker #237; agent-written by starscream; adopts nothing.**

Reviewed: branch `claude/obelisk-breakthrough-ff14e7` at commit `f73a5c0c` (base `ee1019ab`; the lane adds only files under `records/runs/`, and nothing under `theory/` or `package/`; I checked the diff). Read-only copy: `.claude/worktrees/verify-226-d1e4e452`. Date 2026-11-14.

**Verdict: pass with changes.** The mathematics holds as worded on the three statement sheets. I found no false proved statement. Statements tagged "computed" are labelled as computed. What needs changing is the framing before anything reaches Will. The lane was written on a base whose approved text stops at W-104. W-105 landed later (`887ee79d`). So its caveats understate what is now ruled, in places it treats an encoding as if it bore on "the boundary", and one "next step" builds on the storing-surface instrument.

Footing labels used below:
- **P(all n)**: a written proof for every size in the range stated. I read it unless the row says otherwise.
- **C(N)**: exact or floating computation up to size N only.
- **L(name)**: a lemma in one of the standalone Lean files. I read these and did not build them; the head builds.

---

## 1. Statement tables

### Part 1: `records/runs/20261114-surface-state/` (statements S1 to S16)

All rows rest on the same encoding: the records' triangular board of places (i, j) with an *amount* at each place; linear, first-order, continuous-time laws; moves along the records' links (one index changes by one); one flat slice except S6, S10 and S16's round-the-axis bullet. "State" means lumpability (Lemma 0, known).

| # | In one plain sentence | Footing | Verdict |
|---|---|---|---|
| S1 | The two-landing-points count predicts itself under a law that keeps the total exactly when both landing points wander by one shared rule, with the surface place at rates p/w and q/(1−w) and one "contact" number per pair of neighbouring bands. | P(all n ≥ 2), coefficient comparison, read; C(9) exact (I ran n = 9 beyond the suite's 8) | holds as stated |
| S1b | With removal allowed, the only removal that keeps it a state is the same at every place. | P(n ≥ 6), read; the small-n dimensions are C | holds as stated |
| S2, S3 | Within the records' family, the even split, "half cells" and detailed balance force each other. With equal-rate links this happens exactly at s = 1, linked to 45° only through C-085's *defined* medium (rate = 1/length²). | P, read | holds as stated (the 45° link is a definition, as the text says) |
| S4 | The Shadow count predicts itself exactly for the stated family (the "voter-model" laws with corrections). The only law with non-negative rates that keeps the total is the zero one. | P(all n ≥ 2), read; C(9) | holds as stated |
| S5 | A one-arm count predicts itself only if its own index never moves toward the other, with rates depending on its own index alone. | P; I did not read the proof line by line; C(9) | holds as stated (proof not re-derived by me) |
| S6 | Round the axis, with a ring count strictly growing outward, no non-negative law that keeps the total and rests on that count makes the even-split count a state, except the zero law. | P(n ≥ 3), read; L(`ring_sign`) for the sign step only | holds as stated ("strictly increasing" is sufficient, not the boundary, as the sheet says) |
| S7 | If places only answer the surface, the summary predicts itself only if each place's rate is a straight line in its own amount, with one slope per rich group (and the converse). | P (rich components), read; L(`multiple_of_circuit`, `diag_const_on_circuit`) for two steps of Lemma A only | holds as stated |
| S8 | At several fixed paces, one summary per pace is the least that predicts itself. The never-felt patterns are counted. | P, read (textbook control theory); the Two-points graph formula holds for the even split only | holds as stated |
| S9 | The records' trunk (a storing surface) has a quantity that never falls, whatever the paces. | P, read and re-derived; L(`answer_sign`, `answer_sign_eq_zero`, `store_sign`) for the sign facts only; checks in floats | holds as stated; it is a statement about one instrument |
| S10 | A density in the solid cone with no-flux walls has a column sum that obeys plain spreading plus a surface-current term. | P; not re-derived by me; check passes | holds (not re-derived) |
| S11 | When a reading is not a state, nothing stays hidden for ever. | C(n ≤ 8), exact; no proof | holds as a computed claim only |
| S12 | The unfolded symmetric table moves by a congruence, so its inertia is kept. | P; not re-derived by me | holds (not re-derived) |
| S13 | Row and column sums of the whole board are a state exactly when each index moves by its own one-line rule. | P(n ≥ 3), read; L(`whole_board_rows`): the row half, from a hypothesis H that stands in for "state" (the Lemma 0 step is not formalised) | holds as stated |
| S14 | The lumped two-points count of the whole board: the stated 6(n−1)-dimensional family. | P(n ≥ 2), read | holds as stated |
| S15 | A two-points tally kept for each half of the board: if it is a state, nothing crosses from half to half. | P(n ≥ 5), read (Lemma B and the spanning fact checked); n = 4 C; the closing laws C(5, 6) | holds as stated |
| S16 | Trade and answer together: the summary is closed exactly when the answers are straight lines and the trade, with each pace counted as removal, is one of the listed laws. The corollaries follow (Shadow with faster surface places; Two points n ≥ 6; round the axis n ≥ 6, no trade left). | P for bullets 1 to 5, read; bullet 4 also C at n = 4, 5; bullet 6's group structure is C(4..7) | holds as stated |

### Part 2: `records/runs/20261114-interface-closure/` (statements I1 to I9)

Encoding: the whole n×n board. The half with i < j is the records' *mirror image* of the places, and the approved text gives it no meaning. Amounts sit on cells; laws are linear, keep the total, and have non-negative rates; observations are linear and must close from every pattern.

| # | In one plain sentence | Footing | Verdict |
|---|---|---|---|
| I1 | The least self-predicting observation is the reading with its successive rates of change, and it is unique. | standard (Kalman), proof read | holds |
| I2(a) | Lemma B restated (any rates). | P (part 1) | holds |
| I2(b) | Its positive form: if some reading sees every exit positively and nothing deep, the exits have rate zero. | P, read | holds |
| I2(c) | With links and paired moves, the tallies D/E/F still let nothing cross. | P(n ≥ 7), read; C(5, 6) | holds as stated |
| I2(d) | With rates of either sign, formal crossing "laws" exist, each with a negative rate. | C(5..7); the relation proved | holds as computed (not checked by me) |
| I2(e) | The obstruction "fails when any one" of its four supports is removed. | one example per support | **narrower**: "for each support there is an example without it in which crossing occurs". It is not a theorem that removing any one always allows crossing. |
| I3 | The depth numbers close exactly when each diagonal's cells share their depth-changing totals (classical lumpability). | P, read; count 2n² − 2 checked | holds |
| I4(a) | With no move straight across, any closed observation reading both side masses has at least D_O + D_I + 3 numbers. | P(all finite systems), read; L(`interface_lower_bound`), with the resting pattern π **and** the grading as hypotheses; my own 1,482 random exact systems: 0 violations | holds as stated |
| I4(b) | With straight-across moves allowed, at least max(D_O, D_I) + 2, and attained. | P, read | holds |
| I4(c) | Single moves on the board: least exactly 2n − 1 over irreducible laws, attained by diagonal-uniform laws. | P, read | holds ("least" is over laws, not for a given law) |
| I4(d) | At n = 4, exactly 8 groupings close for some irreducible law. | C(4), exhaustive | holds as computed |
| I4b | An observer of one side needs at least max(D_O + 1, L_O) + 1; on the board n + 1 with rank n − 1 on the other side. | P, read (short); computed parts labelled | holds |
| I5 | Reading each surface cell costs at least n(n+1)/2. | P, read | holds |
| I6 | One side's band tally under exchange forces full rank on the other side, except on one polynomial set, and rank (n−1)(n−2)/2 always. | P, read (block-triangular peeling checked) | holds as stated |
| I7 | Both band tallies need the whole pattern. | C(3..7) only | holds as a computed claim; no proof |
| I8(a), (b) | The least number is reached exactly when the next rates of change fall in the span. Both directions are proved, and the basis is given. | P, read; my 1,482 systems: 0 mismatches of the iff | holds |
| I8(c) | A five-cell example where the least observation is not a grouping. | explicit, recomputed by the reviewer | holds |
| I9(a) | Level arithmetic. | L(`level_*`), all n | holds (Lean read, not built) |
| I9(b), (c) | With paired moves and nothing straight across, the least is exactly 2⌊(n−2)/2⌋ + 3, attained by built laws. | P, read | holds |
| I9(d) | With straight-across moves the proved bound drops; mirror-symmetric laws still need 2D + 3; groupings searched at n = 4, 5. | P for the mirror case, read; the rest C | holds; the general case is open, as stated |
| I9(e) | Diagonal-uniform laws with paired moves reach 2D + 3 at n = 4..11. | C (exact examples); n = 8..11 were added after the last review; independently re-verified by the audit code of part 3 (F5), which passed in my run | holds as computed; open for all n |

### Part 3: `records/runs/20261114-finite-accuracy/` (statements F1 to F6)

Encoding: as in part 2, and mostly laws that are the same all along the surface, i.e. a birth–death chain on depth. Accuracy is worst case per unit amount.

| # | In one plain sentence | Footing | Verdict |
|---|---|---|---|
| F1(a) | Over a fixed horizon, about 2(e·RT + ln 1/ε) numbers suffice for any law on any cells. | P, read (uniformisation) | holds |
| F1(b) | A smaller board of the same kind does it, with the error bounded by a Poisson tail. | P, read (coupling argument checked) | holds |
| F1(c) | The count of singular values above ε is bounded independently of n. | P, read (Eckart–Young) | holds |
| F1(d) | Computed counts are flat from 33 to 257 bands at horizon 4. | C, floats | holds as computed |
| F2(a) | A state without oscillation that forecasts a drop Δ between t₁ and t₂ needs 2r − 1 ≥ …. | P, via Borwein–Erdélyi Theorem 3.2 (cited; read in source by the lane's scouts; I could not open it) | holds, given the cited inequality |
| F2(b) | Estimates for a walker with drift toward the surface. | P, read (Doob, Chebyshev, gambler's ruin, reversibility) | holds |
| F2(c) | Hence such states need at least a constant times √m numbers. | P, read (constants recomputed: 3π₀/8, 76) | **narrower** on one clause: "every smaller or coarser board of the same kind" qualifies only when read through its depth or level numbers. A law on a board of cells is not reversible in general. |
| F3(a) | Order is kept (one-step chain), so each mass is a mixture of cumulative counts. | P, read | holds |
| F3(b) | A forecast table with polylog(n) numbers exists at every horizon. | P, read (Hoeffding constants checked) | holds. The heading's "one forecast table for every law" means one set of readings; the rule still depends on the law and on t. |
| F3(c) | No scheme has a bounded cost, under η₀ ≤ 1/20 and the stated sizes. | P, read (all constants recomputed: η₁ = 0.0478, η₂ = 0.0917, ratio 0.1605 < 0.161; both branches) | holds |
| F3(d) | With paired moves order can fail (edge at equal totals). | C | holds as computed |
| F3(e) | A state that may oscillate, of polylog size, when π₀ is bounded below. | P, read (variation bound, Fourier/summation by parts, sampling; corrected Γ) | holds as stated |
| F3(f) | The results carry over to level laws. | argument | **narrower**: STATEMENTS.md:185–188 omits the hypothesis that F2(b), (c) and F3(c) also need, the same outside totals at every level (DERIVATION.md:328–331 states it). Add it. |
| F4(a)–(i) | What constructions achieve at computable sizes. | C, floats; upper bounds for each kind, not least values | holds as computed; I reproduced `tables.txt` byte for byte |
| F5 | Audit of the paired-move results of part 2. | independent code | holds (passes) |
| F6 | Prior art. | audit | fair (see section 5) |

---

## 2. What I ran

All from copies under `.../scratchpad/review-226/records/runs/` (the three run folders copied whole), with the repository's venv Python.

| Run | Result | Time |
|---|---|---|
| part 1 `run_all.py 8` | ALL PASS: 385 checks, 27 planted errors caught (matches the report) | 29 s |
| part 2 `run_all.py 7` | ALL PASS: 212 checks, 17 planted caught (matches) | 10 s |
| part 3 `run_all.py` | ALL PASS: 42 checks, 10 planted caught, audit_paired passes | 19 s |
| part 1 `check_exchange.py 9` (beyond the suite) | 207 of 207 pass, 10 of 10 planted caught | 35 s |
| part 3 `compare_states.py` (full) | `tables.txt` reproduced identically (`diff` empty) | 125 s |

**My own planted errors**, one per part:
- **Part 1.** S4's surface removal set to P_j + Q_j in place of P_j + Q_{j+1}. Caught: "solution space = family" fails at n = 2..5.
- **Part 3.** The cut-chain bound tightened to tail(⌈L/q⌉ + 1). Caught (excess 3·10⁻²).
- **Part 2.** First I claimed a lower bound one larger than proved (D_O + D_I + 4), in both the board-law check and the 300-random-chain check. **Neither noticed** (section 3, item M6). Then I wrote an independent exact test of I4(a) and I8(a): 1,482 irreducible random systems, 0 violations, 65 at equality, 0 iff mismatches.

**Exactness.**
- Parts 1 and 2 compute in `fractions.Fraction`. Part 1 uses scipy LP only to *search* for sign certificates, and then verifies them exactly. Part 2 takes ranks modulo a prime only on large boards, as it states.
- Part 1's S9 checks are floats, as stated.
- Part 3 is floating point except `check_horizon.py`'s exact core. It labels this honestly ("Computed").

**Lean.** Not built, per the brief. Neither file contains `sorry`, `admit`, `axiom` or `native_decide`.

## 3. Statement-versus-proof and report-versus-Lean mismatches

- **M1** `finite-accuracy/STATEMENTS.md:185–188` against `DERIVATION.md:328–331`: F3(f) leaves out the constant-totals hypothesis (as in the table).
- **M2** `finite-accuracy/STATEMENTS.md:121–123`, `DERIVATION.md:160–162`: "every smaller or coarser board of the same kind" is justified only for the depth (level) chain, not for an arbitrary reading of a board of cells.
- **M3** `interface-closure/STATEMENTS.md:89–96`: I2(e) "fails when any one is removed". There is one example per support.
- **M4** Report-versus-Lean, part 1 (`SurfaceStateLemmas.lean`):
  - `whole_board_rows` proves the row half of S13 from a hypothesis `H` that stands in for "the pair is a state". The derivation table (`MATHEMATICAL_DERIVATION.md:1175`, "Lean (the row half of the new direction)") should say "from the condition on row fields". The file header says so.
  - `IsCircuit` does not exclude c = 0. This is harmless, because every lemma takes c x ≠ 0.
  - `single_circuit_example` checks the algebraic identity only, not the closure statement.
  - The reports are otherwise accurate: no classification theorem is formalised.
- **M5** Report-versus-Lean, part 2: `interface_lower_bound` has the resting pattern π and the grading `Graded` as hypotheses. `RESULTS.md:79–84` says so. The lemma does not need irreducibility, and its statement matches I4(a) once the levels are taken to be the distances. I found no mismatch.
- **M6** Checker sensitivity (`interface-closure/VERIFICATION/check_lower_bound.py:131, 198`): the random-law and random-chain checks of I4 would also pass a false, stronger bound (+1), because those systems never reach equality. Tightness is tested only by the diagonal-uniform examples and the attained cases elsewhere. This is not an error, but those two checks do not test sharpness.
- **M7** Headline against sheet, part 2 (`RESULTS.md:13–14, 75–77`):
  - "the least it can keep is now known exactly" means the least *over the class of laws*. For a given law the number is computable, and for every non-special law tried it is n² (`REMAINING_OBSTRUCTION.md` item 4).
  - "A number of extra readings that does not depend on n can never restore a law of the observer's own" holds only for exact closure from every pattern. Part 3 shows a bounded count at finite accuracy over a fixed horizon.
- **M8** Headline, part 3 (`RESULTS.md:66`): "the exact cost is not an artefact of asking for exactness" reads against case 1, where finite accuracy makes the cost bounded. Reword it to say that in case 2 every scheme's cost still grows.

## 4. Instrument or encoding treated as the model; ended pictures; more than the approved text

The lane's base `ee1019ab` carries approvals only through W-104. W-105 (TC-044) landed at `887ee79d`, after the lane started. That is the root of F1 to F3 below.

- **F1 (medium): ended pictures cited as only "questioned".**
  - `surface-state/BREAKTHROUGH_RESULT.md:46–48, 337–338` and `NEXT_DECISIVE_STEP.md:150–151` say that Will "has questioned the picture of cells that are filled (W-090)".
  - Since W-105 that picture is ended: "there is no more "content"". Every result in all three parts is about amounts sitting on, and moving between, cells. That is the encoding of an instrument, never the model.
- **F2 (medium): Will's approved words cited as conversation, and the board's mirror half talked of as a boundary.**
  - `surface-state/NEXT_DECISIVE_STEP.md:155–166` quotes Will's interior-field and exterior sentences as said "in conversation and not as rulings". They are now approved text (W-105).
  - The board's "inside" is the mirror image of the places, to which the approved text gives no meaning. It is not the interior field.
  - `interface-closure/RESULTS.md:11–14` ("real exchange through the boundary"), `RESULTS.md:143–166` ("information at the boundary"), and part 3's name "the interface" invite a reading as results about two fields meeting at a boundary. W-105 says the instrument's results are "not results about two fields meeting at a boundary". Use "the surface row of the records' board" and "the board's two halves".
  - `interface-closure/RESULTS.md:164–165` gives mirror cells a "cast points" reading ("how far apart its two cast points are") that the approved text does not give the inside.
- **F3 (medium): the proposed next step builds on the storing-surface instrument.**
  - `surface-state/NEXT_DECISIVE_STEP.md:39–75` proposes finding a requirement under which the trunk's reply (C-079) and store law (C-080) would "stand on mathematics as well as on a session's reading". That is effort aimed at "a surface that stores what arrives", which the superseded-pictures list keeps as one instrument and not the model; how the boundary responds is "to be derived".
  - `BREAKTHROUGH_RESULT.md:274–278, 302–303` ("the trunk's form of place law is the only one"; "the form of the records' trunk is the only one left") is conditional on the summary being a state, on places that answer only the surface, and so on. Read loosely, it is support for that instrument as the model.
  - This should not go to Will as a next step on the model.
- **F4 (low-medium): an open conjecture stated as fact.** `surface-state/BREAKTHROUGH_RESULT.md:26–27` says "Each place outside the cone reaches two points on the cone, one straight down and one straight across (W-100)", as fact. W-100 leaves open whether that sentence is a law of the theory. The same wording recurs in the derivation's "picture" paragraphs (`MATHEMATICAL_DERIVATION.md:74–76`).
- **F5 (low): question presupposed.** The whole of part 1 presupposes the question "is the surface summary a state". The lane says, correctly (`NEXT_DECISIVE_STEP.md:142–147`), that the approved text does not say it should be. Keep that caveat on any summary.
- **What I did not find.** The lane asserts no choice of law. Every page says no boundary law is chosen. No application supplies a premise.

## 5. Prior art

- **Part 1** (`reviews/prior_art.md`) is fair and cautious.
  - Lumpability (Kemeny–Snell; Burke–Rosenblatt) is credited as the criterion.
  - S1's sufficiency is credited to independent walkers, exclusion and inclusion.
  - S4's "if" half is credited to the voter model.
  - S7 is credited to Gorman/Nataf and the Li–Rabitz condition, S8 to Kalman, S9 to Hopfield and Cohen–Grossberg, S10 to Fick–Jacobs.
  - What is plausibly new is the "only if" halves of S1, S4 and S7 (full lists with the contact family, uneven splits and removal), Corollary 2a, the rich-component/single-circuit split, and S13 to S16 as statements.
  - "Not found" rests on a light search. The scout itself flags the two-particle sectors of zero-range and misanthrope processes, and Schütz 1995 and Karimipour 2002 (closed correlation equations), as not covered closely.
- **Part 2.** No search was made in that run. Part 3's `PRIOR_ART.md` then audited it:
  - I1 and I3 are classical.
  - I4 uses the published distance-staircase technique of network controllability (Yazıcıoğlu–Abbas–Egerstedt 2016; Zhang–Cao–Camlibel 2014), turned to set readings.
  - The I4 statement itself, I2, I5, I6 and I9 were not found.
  - These verdicts look fair, with the stated limits: zero forcing, output controllability and functions of Markov chains were only touched.
- **Part 3.** Its tools are credited as classical: uniformisation, Eckart–Young, Borwein–Erdélyi, Alon's Lemma 2.2, Hoeffding, Maurey sampling. Its own note that communication complexity's "greater-than" approximate rank may hold a better bound than F3(b) is a fair warning. What appears new is the assembly: the √m bound for non-oscillating states, the log lower bound for all schemes, and the polylog oscillating state.
- **Overall.** Novelty wording is "not found in the searches listed", which is correct. No part should be called new without a wider search.

## 6. Open, and the cheapest test that could show each main result wrong

- **Part 1.**
  - *Open:* wider move classes; readings not examined; S11 for all n; round the axis for the Shadow; S15 at n = 4 (computed only); what an answer is.
  - *Cheapest refutation of S1/S4:* the exact closing-space computation at a size or split the suite does not use. I ran n = 9 and it held. For S7, a closing non-affine polynomial answer on a rich component, which the blind reviewer tried up to degree 4.
- **Part 2.**
  - *Open:* a description in terms of rates of the laws that reach the minimum; whether straight-across moves can beat 2D + 3; I7 for all n; diagonal-uniform paired laws for all n.
  - *Cheapest refutation of I4(a):* a random irreducible system with fewer numbers. 1,482 of mine and 5,453 of the reviewer's found none. The second cheapest is the head's Lean build of `InterfaceClosureLemmas.lean` with its axiom report.
- **Part 3.**
  - *Open:* any lower bound for oscillating or non-reversible Markov states beyond the log one; the large gap between proved bounds and computed numbers; the fixed-spread scaling (F4(i)); level laws (nothing computed); laws whose totals vary with depth.
  - *Cheapest refutation of F3(c):* a worst-case-fitted forecast table with fewer than 4 numbers on the check's law at the 20,021-band size, at accuracy 1/50, which the theorem forbids. The second cheapest is to open Borwein–Erdélyi Theorem 3.2 and confirm it is stated for n real exponentials plus a constant. Everything in F2 depends on that, and I could not open it.

## 7. Were the last review rounds' findings applied?

I checked the final round of each part in full against the commit, and spot-checked earlier rounds.

- **Part 1, last look (14 findings: 5 mathematics + 9 wording, commit `1611b39e`).**
  - Mathematics 1–5 applied: the slope argument with its conditions (`NEXT_DECISIVE_STEP.md:93–103`); the S9-kind restriction (`:79–91`); "non-zero first-order part in every coordinate" (`:106–107`); the drive/factor parenthesis (`:125–133`); "(y, z, t) with y = K e" (`STATEMENTS.md:294–295`).
  - Wording 1–6, 8 and 9 applied, at the corresponding lines of `NEXT_DECISIVE_STEP.md`, `BREAKTHROUGH_RESULT.md:146–147, 158, 221–222` and `FAILURE_BOUNDARIES.md:22, 76–79`.
  - Wording 7 (completeness of `review.md` section 7): section 7 exists; I did not verify every listed item.
  - These corrections were seen by the owner only, as the file says. I found them correct.
- **Part 2, second look (5 findings, `4fc117b5`): all 5 applied.**
  - The search sentence was replaced by exact examples at n = 4..11.
  - "irreducible" was added (`REMAINING_OBSTRUCTION.md:23`).
  - "a space … carried into itself" (`DERIVATION.md:342–344`).
  - I8(c) wording (`STATEMENTS.md:174–177`).
  - An irreducibility negative control (`check_lower_bound.py:108–109`).
  - The n = 8..11 examples came after the review. The suite checks them and so does the independent F5 audit code; both pass.
- **Part 3, second look (10 findings, `f73a5c0c`): all 10 applied.**
  - The Γ piecewise formula, in the statement, the derivation and `check_encoding.py:89, 398`.
  - The π₀ condition, in the F3 heading and in RESULTS case 3.
  - The case-2 scaling, stated, with F4(i).
  - The "law of amounts can oscillate" correction (`RESULTS.md:68–72`).
  - `worst_case_tables_128.txt` committed (its 21 at 1 per cent now replaces the unconfirmed 20).
  - "4·10^10 depths".
  - The fit grids (F4(h)).
  - The three minor sentences.
  - Slow-mixing and short-horizon checks (`check_encoding.py:398–404`).
  - "What is not claimed" extended.
- **Earlier rounds, spot-checked.**
  - Part 1: blind finding 1 (S8's even split) and finding 2 (S6 sufficient); recheck "law the same on both sides" toned down (S13/S14 rows); closing finding on NEXT_DECISIVE_STEP.
  - Part 2: first-round findings 1, 2, 4, 7, 9, 10.
  - Part 3: first-round findings 1, 12, 14.
  - All applied as recorded.

## 8. In plain words

1. On the records' board, where amounts sit on cells and move between neighbours (with a mirror half added in the later parts that has no meaning in the approved text), the first part writes down exactly which laws let a one-number-per-band summary of the surface predict itself. It also shows that if the summary keeps the two halves apart, nothing can cross between them.
2. The second part shows that crossing and self-prediction can go together only if the observer keeps a profile across depth: about two numbers per band, or about one per band if both landing points may move at once. It gives laws that need exactly that.
3. The third part shows that if forecasts need only be nearly right over a fixed time, a small number of numbers suffices however large the board. Over long enough times the cost grows again: slowly for forecasts, faster for summaries that must run by themselves without oscillating.
4. The proofs hold under their stated assumptions. Much of the toolkit is textbook, and what looks new (mainly the "only if" halves and the specific bounds) rests on limited searches.
5. None of it is about the model as approved now. It is all about one instrument: amounts on an encoded board, in places a surface that stores. None of it says which law nature follows.

## What I did not check

- I did not build the two Lean files, per the brief.
- I did not open Borwein–Erdélyi, Alon or any other source (no network).
- I did not re-derive the proofs of S5, S10 and S12 line by line, the proof of I4b beyond its outline, or I2(d) and I7, which are computed.
- I did not run `worst_case_table.py`, `fitted_state.py full` or `states_without_oscillation.py full`.
- I checked nothing about level laws numerically.
- I did not check the completeness of part 1's `review.md` section 7.

Counts: 56 statement rows (17 + 23 + 16); 53 hold as worded (computed claims as computed), 3 need narrower wording (I2(e), F2(c), F3(f)), 0 not established. 13 findings (M1–M8, F1–F5).

REVIEW: pass with changes (13 findings)
