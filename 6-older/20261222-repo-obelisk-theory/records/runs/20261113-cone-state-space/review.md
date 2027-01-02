# Review: research pass, Gate 0 (tracker #203)

Agent-written 2026-11-12 (local; run folder dated 2026-11-13 UTC) by Starscream, the independent reviewer, as a subagent of the worker session on branch `claude/cone-state-space-af3d66`. I wrote none of the work reviewed. Nothing here adopts, approves or rules on anything; only Will does that.

## What was reviewed

**There is no commit to name.** Every file reviewed is untracked in the worktree, whose HEAD is `0ae1dbcbc589520bd3d5a9f230727079737021a0`. My standing rule is to review a committed version. The lead's brief asked for this review and forbade commits, so I reviewed the files and pinned them by sha256 instead. This review applies to a commit only if that commit holds these bytes unchanged:

| File | sha256 |
|---|---|
| `brief.md` | `504485afcb76a8ddfa455afb10e723aa821339ee735a35f8c8036a916c7fae60` |
| `RESULTS.md` | `68a263c841cbbbc81ae73b7c44e445fdf77fc48598451c7a0bdfc4fa9bff5f12` |
| `T4.md` | `23bfba2ac5ffa1a9656f2ec78658c9d12a135e4c952e6f38a6fca4c37db70fe8` |
| `T1-T5-NOTES.md` | `f65ee48a0f442bfe98a4ebdddc688280b810ec34a6701b73e1313bd28cc0c017` |
| `T3-T6-NOTES.md` | `ad5acf6b24a73b9b41ce47bbcf654ec30288fdabe8d1405a935ce552183ebd65` |
| `PRIOR-ART.md` | `d0d828279a9655b68d5dc1c5b389233fc3d7a6489549156e5725150bac168931` |
| `falsifier/FALSIFIER.md` | `924680be53b2a6c683fcd3cb621b137da5935145070188e2d9e3a4267a7b1c16` |
| `falsifier/cone_lib.py` | `21ee512302f4fac590a8e00c53ab54009aa65ff827bd1cfd3a59b3c1b57b97f0` |
| `falsifier/f1_encoding.py` | `8e0d5acd65148f8368876a5eba7870bc63bfc94386ccfc4433310cd5022ec197` |
| `falsifier/f2_t1_fold.py` | `8273866a97f116b1ca97974f853695d4d8fe3308ec2ee2978558bc5e6365fa43` |
| `falsifier/f3_t2_broken.py` | `3f7e4a07a719c005bb6e0b8567a143258337eaee9e277cfe43000f2d91b39347` |
| `falsifier/f3c_parse.py` | `baf5114fcffe3ccbd862d6fef67f91968c166412f49c781b31db135a5402898c` |
| `falsifier/f4_automatic.py` | `a700a7e7ef10a06e69f0b0d4c2ffab9c9b23e79a38d7d8fe8275c1794fbee74b` |
| `falsifier/f5_rate_form.py` | `319735878789ee2e3a1d7eb4d45424bc3516402ae4af53dad1b5251bb473b6e1` |
| `falsifier/f1_encoding.out` | `558089cd9e2786ad7c7729097205fad757a7d431e6e83c75a065879c85ddcbf4` |
| `falsifier/f2_t1_fold.out` | `ef332f46ddf818590dc24445d2a0e8330cf6240c66ca6eba2af098be4705725b` |
| `falsifier/f3_t2_broken.out` | `0b374a53624eba4abc1386efe52e2debb7ba10a239b00b0ef4b328962b0866f1` |
| `falsifier/f3c_parse.out` | `c9e963abd7a742fdbafa02559f022f96527849451cdff1ceef60256c1214f8f3` |
| `falsifier/f4_automatic.out` | `d12dfadf9166cd2188d7d3d6c0322d616fcad64b3b2cf699cf3ff2360693efbb` |
| `falsifier/f5_rate_form.out` | `8f8fe8eca90da7f9efb15f6b5e45c9ce9afc5ec33e51360bfcc42087eb8c49e4` |
| `theory/proofs/lean/Obelisk/HiddenInformation.lean` | `639d3ce42a1181f9757e98bdede6afe4b32eebbb2aab908db6e6d00eea0baede` |
| `theory/proofs/lean/Obelisk/ConeStateSpace.lean` | `750a90fccce9bc407d5dc6e32be17f49d35ebf0bd5fd49ea3322b0385cd80b47` |
| `theory/proofs/lean/Obelisk/ConeMirror.lean` | `1434f9cd257aea6bb28b4004b4761da3adf0ee92add6962ca5cbe6eb3a848f7e` |

The paths of the first twenty rows are relative to this run folder. The three Lean hashes match the ones the notes report.

## Verdict

**Pass with changes, on content.** The gate verdict is right. All three Lean modules compile cleanly against the main checkout's build. Every axiom line is within `propext`, `Classical.choice` and `Quot.sound`. Each theorem I was asked about says what RESULTS says, apart from the hypotheses listed in finding 7.

Two things in RESULTS overreach, and they must be fixed before anything is put to Will:

- The arrow is stated as if it held for "what the surface cannot see". It holds for one of the two measures only. Under the fold's own law, the records' told-apart measure rises. The measure the arrow does hold for is the adding surface's, and whether arrivals add is Will's open item (finding 1).
- The 45° candidate statement is wider than its argument (finding 2).

The six questions for Will are not yet in plain words (finding 4).

**Recording is held on procedure, not content** (finding 10). The files are untracked. The Lean is compiled standalone, not built with `lake build`, and there are no `check/*Axioms.lean` files.

## Findings, by severity

### 1. High: the arrow depends on which measure is used, and RESULTS leaves out that the records' own measure rises under the fold's conditions

**Evidence.** `falsifier/f3_t2_broken.out`, lines 216–217 and the two SUMMARY blocks, reproduced from the committed script's fixed seeds. The law tested is L0, half cells with one profile, which is item 5's own law. Under it, C-074's divergence to out-and-back (`D_OB`: the two arms told apart, every place counted once) behaves as follows:

- It is created from its own products in 10 of 10 cases, with an exact rational second-order coefficient from 0.77 to 10.7.
- It rose in 41 of 60 random continuous-time runs, with a largest rise of 8.9·10⁻³.
- At the resting state it is positive, from 2.5·10⁻⁴ to 1.9·10⁻².

RESULTS finding 8 reports the exact split between the two measures and the uniform-pattern values. It does not report that `D_OB` rises under item 5's law in continuous time.

RESULTS then makes a "Choice made here (how the job is done, reversible)": it takes the unfolding's measure `H_unf` as the measure. That is the only measure under which T1's arrow holds.

**Why the choice matters.** The unfolding's marginal is the added arrival with an even split. That is C-072 item 6, and f1 checks "addArr(½) = rowTot(fold)". So `H_unf` is what a surface that adds the two arms' arrivals cannot see (C-069 item 5, with C-057's half-cell weights). `D_OB` is what a surface that tells them apart cannot see (C-074). Whether arrivals add is Will's open item (`STATUS.md` line 37; C-072; C-074).

So the choice is not only "how the job is done". It takes the measure that belongs to one side of an open item of Will's, and that is the side on which the bet's arrow holds. For the same reason, RESULTS' bullet "Nothing about the case in which arrivals add" is the wrong way round for T1, T2 and T4. T5 is the told-apart case.

**Fix.**
- (a) Add to findings first: "Under item 5's own law and in continuous time, C-074's measure (arms told apart, every place counted once) does not only fall. It rises from its own products (10 of 10) and in 41 of 60 random runs, and it is positive at rest. The arrow of finding 2 holds for the unfolding's measure only."
- (b) Recast finding 8's choice: "The unfolding's measure is what a surface that adds the two arms' arrivals with an even split cannot see. Stating the arrow for it chooses nothing about whether arrivals add, which is Will's open item." Delete "how the job is done".
- (c) Correct the "does not establish" bullet to the same effect: T1, T2 and T4 use the adding surface's measure, T5 the told-apart one, and neither case is chosen.
- (d) Carry "measured as the unfolding's shared information" into the candidate statement of finding 6.

### 2. Medium-high: the 45° candidate statement (RESULTS finding 6, `T4.md`) is wider than its argument

**(a) Three dimensions.** Obelisk's cone is round ("unit height, base radius 1 and 45° sides", `CURRENT-POSITION.md`). A medium that is the same in every direction in that space breaks item 5 even at 45°. For a pattern that is the same all round the axis, the link between radius cells i and i+1 has a conductance in proportion to the ring radius r_{i+½}. So the forward and back rates per amount on down links are in proportion to r_{i+½}/r_i and r_{i+½}/r_{i+1}. Across links carry equal rates both ways. The two kinds of link therefore do not carry one profile at k = 1. This is the cylindrical Laplacian's 1/r term; I derived it by hand and did not run it. `T4.md` says "the argument is per vertical slice". RESULTS' bold sentence does not.

**(b) The "only" direction was not tested for the case it names.** Finding 7's broken laws with two profiles draw the second profile independently at random (`f3_t2_broken.py`, `laws`: `pA` and `qA` are separate draws). The isotropic case at slope k was not run: across rates equal to k² times down rates, one profile scaled. I ran it as an adversarial check, using `cone_lib`'s `halfRate4(p, q, c·p, c·q)` with `c = k²`, `n = 3..6`, a random folded product and the exact second-order coefficient of `f3`'s `kappa_H`:

| n | c = 1/4 | c = 1/2 | c = 1 | c = 2 | c = 4 |
|---|---|---|---|---|---|
| 3 | 31.2 | 13.9 | 0 | 55.5 | 499 |
| 4 | 8.24 | 3.66 | 0 | 14.6 | 132 |
| 5 | 10.9 | 4.86 | 0 | 19.4 | 175 |
| 6 | 0.622 | 0.277 | 0 | 1.11 | 9.96 |

Along `exp(tM)` from the folded product, H rises from about 10⁻³² to between 10⁻⁷ and 10⁻¹ at every c ≠ 1, and stays at float zero at c = 1. The claim survives, but the record should carry its own run of this case.

**(c) Unstated premises.** The k² ratio also assumes two things: that a link's rate is set by its length alone in the one-unit metric (the 1/ℓ² diffusive scaling), and that there is no field, or one that is the same under the mirror. `T4.md` flags isotropy as an assumption but not the scaling. It does not need equal cells: with any partition of the surface, an across step is a radius step divided by k.

**(d) Wording.** "How far out an expression sits (radius)" reads as distance outside the cone, which is departure. The coordinate is distance from the axis.

**Fix.** Restate as follows: "In one vertical slice, for a law in continuous time whose rate on a link depends only on the link's length in the one-unit metric (no field, or one the same under the mirror), the fold's condition holds exactly at 45°. At any other slope, hidden correlation, measured as the unfolding's shared information, is created at second order from folded products. A medium the same in every direction in three dimensions does not meet the fold's condition even at 45°." Add the falsifier run of (b). Replace "how far out" with "distance from the axis".

### 3. Medium: the continuous-time arrow is cited to Lean theorems that are about discrete steps

RESULTS finding 2 is headed "holds in continuous time and in rate form" and cites "(Lean: `sharedInfo_push_le`, `sharedInfo_antitone`)". Those theorems are the discrete statements for separate stochastic maps. The module has no matrix exponential; T1-T5-NOTES says "Nothing in continuous time".

The continuous-time version needs one more step: exp(t(G⊗I + I⊗G)) = exp(tG)⊗exp(tG), each factor stochastic when the off-diagonal rates are nonnegative. That step is classical and is not formalised. The rate form is not in Lean either, and RESULTS says so for the rate form only.

**Fix.** Write: "(Lean: the discrete form for separate stochastic maps, `sharedInfo_push_le`, `sharedInfo_antitone`. The continuous-time and rate forms follow classically and are checked in floats, not in Lean.)"

### 4. Medium: the questions for Will use agents' terms, and some do not show him the ruling of his that bears on them

- **Q1.** "Hidden structure", "the records' step-everything-at-once encoding" and "one-direction-at-a-time steps" are agents' terms. The question asks him to add a condition to his approved rule "each application chooses continuous or step-by-step" (`CURRENT-POSITION.md` §2, S46). It should say that, quoting those words. It should also say:
  - that the step in question is an agent's encoding (`DriftDiffusion.flowStep`);
  - that one step creates an amount of the order of the step size to the fourth power (`f4` A);
  - that the question rests on finding 1's choice of measure, so it should wait until that is settled.

  The pick goes first (W-065), not last. The "If Will says go to Gate 1" plan (the rate form in Lean, T4's isotropy statement in Lean) is built on a yes to Q1.
- **Q2.** "In T6's coordinates", "the test that sets is and isn't" and "the pairing measured from A as a probability" are labels. "The 10 November ruling" must be quoted: "the angle test from A has no meaning. it does not belong in the theory." (W-091). An option that brings back what he removed should say so plainly, or be dropped.
- **Q3 and Q6.** "State" here means a three-by-three table. The approved text already defines a state: "A state at a moment is what the next moment depends on" (`CURRENT-POSITION.md` §2). Use another word, or say which sense is meant. "Over-claiming" and "mirror points" are agents' words. Also check Q3's premise, and the T3-T6 candidate question that expressions "sit on or outside the cone", against W-089 (the "nothing inside the cone" placeholder withdrawn).
- **Q4.** The approved text already says what height is: "Height is the continuum between materiality and constitutiveness" and "A is the constitutive end" (S15, S39, S40). The question must show him that and ask whether the three-outcome reading fits it. As written, it invites a new meaning without saying one exists.
- **Q5.** "Signs only, or full phases (one more dimension)?" cannot be read in plain words. It needs a picture: with real-number tables the shadow is the round cone; with complex ones it is a four-dimensional shape.

None of the six is pre-answered in the work itself, apart from the Gate 1 plan resting on Q1.

**Fix.** Rewrite each question with the pick first, his quoted words where a ruling of his bears on it, a before-and-after picture, and no labels. The lead then puts them to him one at a time.

### 5. Medium: some results are true by construction but presented as findings, and the gate's outcome could have been derived before any run

- **Finding 1.** `RectangleSplit.flowStep_rect_prod` was already in the records. It says that one all-at-once step of a product is the product of the one-line steps, minus τ² times the product of the rates of change. So the gate's outcome followed from an existing lemma. The falsifier's counts (66, 75 and 77 of 186) confirm a formula; they are not independent evidence. By the standing check, the expected result should have been written down first. What is new in Lean is the strictness (`records_step_creates`) and the transfer to the cone (`cone_step_creates`, `two_cell_instance`).
- **Finding 3.**
  - `fold_swap`, `fold_inside` and `fold_mirror_half` follow from `TheWall.fold` being defined through the symmetric `pl`.
  - `swap_region` is index arithmetic.
  - `landing_cells` is `rfl` after `landing_radii`.
  - Reading the index triangle {i ≤ j} as "the inside of the cone" is a choice of coordinates (`rd`).

  T3-T6-NOTES says "Bookkeeping, not meaning". RESULTS should say so too.
- **Finding 4.** The image is the cone because `toPt`'s coordinates were chosen to turn the 2×2 positive-semidefinite condition into ‖(z, x)‖ ≤ 1 − w. PRIOR-ART statement 6 calls this "a definition, not a result".
- **Finding 6.** Within a family of cones with one free slope, any conditions that each hold exactly at k = 1 are trivially "one condition". The real content is that all four are measured in one metric. A hand check, not run: with depth weighted by c, self-duality (`dualW_K`), equal arms measured in that metric, the distance-preserving mirror and the isotropic rate ratio k²/c all move together to k = √c. If that holds, it is the non-trivial form of "one condition".
- **Finding 9.** The decay rate is a spectral corollary of two independent copies (PRIOR-ART statement 1).

**Fix.** Mark each with one phrase: "by construction" or "follows from <lemma>".

### 6. Low-medium: one sentence of RESULTS finding 7 is false as worded

"With whole cells on the surface the resting state itself carries hidden correlation …; with half cells it does not." With half cells and two profiles, the resting state's `H_unf` is between 2.9·10⁻² and 0.43 (`f3_t2_broken.out` lines 14, 46, 72, 122, 136, 150, 164, 178; FALSIFIER finding 4).

**Fix.** Write "with half cells and one profile (the fold's law) it does not".

### 7. Low: RESULTS drops some hypotheses

- **Finding 1.** "One step of any size τ ≠ 0": `records_step_creates` and `cone_step_creates` also require the next unfolding to be positive at every cell (`hpos`). Add "at which the next pattern is positive".
- **Finding 3.** "The swap carries the outside of the cone onto the inside (`swap_region`)": `swap_region` is the statement about indices. The continuum statement is `mirror_outside`, and it covers only the part of the outside where both arms land (radius at most one, height in [0, 1]), not all of `Place.Outside` (T3-T6 flag 2).
- **Finding 2.** "The cone's law moving one direction at a time (`cone_sweep_le`)": the sweep is the square's two half-steps pulled back to the cone through `fold_surj_symm`. No record defines it as a law on the cone. Say so.
- **Finding 4.** "Its is/isn't block is a valid state": `mem_cone_iff_block_nonneg` says the block is positive semidefinite. Its trace is 1 − h, so it is a state only up to that weight, and the theorem needs height in [0, 1].
- **Finding 4.** "Only because height and horizontal distance share one unit" should read "with the pairing that measures height and horizontal distance in one unit".

### 8. Low: details in `T4.md`

- **(a) No retained evidence for the numbers.** The numeric checks "agreement 1.0000" (conditions 1 and 3) have no script or output in the run folder. Keep one, or drop the numbers; condition 1 is in Lean anyway.
- **(b) The sets are mixed.** Condition 1 is stated in the half-plane r ≥ 0 that "Setting" defines. There the dual of {0 ≤ r ≤ kD} is not K_{1/k}. The statement holds for the full slice through the axis (r of both signs), which is what Lean's `dual_K` covers in three dimensions. Condition 3's "closure of the complement" holds within the quadrant r, D ≥ 0. Say which set each condition is about.
- **(c) A word the work has not earned.** "Condition 4's link to irreversibility": "irreversibility" claims more than the work shows. "Monotone" is enough.

### 9. Low: novelty

RESULTS finding 10 lists "a discrete-lattice product-form statement" as a candidate for novelty. No such statement is proved or computed in this run; it is PRIOR-ART statement 7, from the brief's source material. Cite where it is established, or drop it.

For the bridge, carry skyfire's own judgment: "I would call the packaging a corollary, not a result". Elsewhere RESULTS matches PRIOR-ART and claims nothing new.

### 10. Procedural: recording is blocked; content is not affected

- **(a) Untracked files.** The files are untracked (see the table above). Record this review against a commit only after checking that the commit holds the listed bytes.
- **(b) No build.** The Lean has been compiled standalone, not built. `lake build` has not been run, and there are no `check/*Axioms.lean` files or `reproduce.sh` steps; RESULTS says so. A Lean pass under the reviewer rule needs all three. Before anything goes to `main`:
  - write the three check files;
  - generate `HiddenInformation`'s check file from an environment scan, as was done for the T3 and T6 modules, not from the 25 named theorems only;
  - run `lake build` and the checks.

## Answers to the brief's six checks

**1. Do the Lean theorems say what RESULTS says?** Yes, apart from the hypotheses in finding 7.

| Theorem | Hypotheses | What it says |
|---|---|---|
| `cone_step_creates` | any real p, q; τ ≠ 0; unfolding u⊗u with u > 0; u not at rest; next unfolding positive | the unfolding's shared information goes from zero to positive |
| `sharedInfo_push_le` | any finite rectangle; P ≥ 0; two stochastic maps; no positivity needed | shared information does not rise |
| `cone_sweep_le` | the one-line step table is nonnegative | there exists a pulled-back pattern v′ whose shared information is no larger; not the records' half-cell step |
| `pythagoras` | e > 0 everywhere; the product positive at every place; signs of the factors free | the Pythagorean identity |
| `image_states` | real 3×3, positive semidefinite, trace one; Mathlib's `PosSemidef` includes symmetry | the image of the states is exactly the cone |
| `dual_K_eq_self_iff` | k > 0; Euclidean pairing; the three-dimensional round cone in (horizontal position, depth) | self-dual exactly when k = 1 |
| `dualW_K` | k, c > 0 | the dual under depth weighted by c is K(c/k) |
| `place_isLeast` | any `Place` | least value of the form over unit vectors is −departure/2, departure taken signed |
| `landing_cells` | `Law p` | the cells of the two landings are the radius cell and depth cell (`rfl` after `landing_radii`) |
| `fold_inside` | none | definitional |
| `cornerMap_isometry_iff` | k > 0 | elementary |

**2. Is anything true by construction but presented as a finding?** Yes; see finding 5.

**3. Is the gate verdict right?** Yes.
- T1 as briefed is refuted for `flowStep τ (halfRate p q)` under item 5's conditions, both in Lean (standalone compile) and in the falsifier, including at step sizes where the step table is nonnegative.
- In continuous time the arrow is data processing and nothing more. It needs nonnegative rates.
- It holds only for the unfolding's measure (finding 1), and it is not in Lean (finding 3).
- Gate 1 was not started.

**4. Is T4's argument sound?**
- Conditions 1 to 3 are elementary and correct once their sets are stated (finding 8).
- The k² ratio is correct under its premises, the 1/ℓ² scaling included (finding 2c).
- "Only at 45°" follows within one vertical slice. My run supports creation at k ≠ 1.
- The "if" direction fails for a medium isotropic in three dimensions (finding 2a).

**5. Does anything give a meaning to a held item, claim adoption, or overstate novelty?**
- No sentence claims adoption.
- No sentence gives a meaning outright to L3, V, the residual space, the density line, H1, A, or the 45° angle as a ruling.
- Finding 8's choice bears on Will's open item of whether arrivals add (finding 1).
- Q4 bears on the approved meaning of height (finding 4).
- Novelty is mostly stated faithfully (finding 9).

**6. Are the questions in plain words, and are any pre-answered?** No, they are not in plain words; see finding 4. None is pre-answered in the work, except that the Gate 1 plan is built on a yes to Q1.

## What I reran

**Lean.** Standalone compile of each module, with the brief's command, from the scratchpad, writing nothing in the main checkout:

| Module | Exit | Wall time | Axiom lines | Log sha256 |
|---|---|---|---|---|
| `HiddenInformation` | 0 | 31 s | 25 | `9e0abeed24b5c78aa83442cc22f77f2ee829a87b948a067327c364460456662f` |
| `ConeStateSpace` | 0 | 6 s | 35 | `5865169bbd2ffdee71e4fc6cf493e0cc650781edad3dab4e7c1af6ba66b89ead` |
| `ConeMirror` | 0 | 3 s | 47 | `7c081c15f241f559132b3d2a8b415ddeea2aa8f1896a0d2810f899e9d714e97c` |

- All three log hashes match the notes.
- No warnings and no errors.
- Every axiom line is within the standard three. `ConeMirror` has six lines that name fewer or no axioms.
- A scan of the three sources finds no `sorry`, `admit`, `axiom`, `native_decide`, `sorryAx`, `unsafe`, `implemented_by`, `extern`, `opaque`, `set_option`, `macro` or attribute declarations.
- The ten imported Obelisk sources are byte-identical to the main checkout's.
- The main checkout's `CastGeometry.olean` is one minute older than its source. I re-elaborated `CastGeometry.lean` from source into a scratchpad `.olean` and recompiled `ConeMirror` against it. The log was byte-identical, so the stale timestamp has no effect.

**Falsifier.** I reran f1, f2, f4 and f5 with `/Users/will/Developer/obelisk/package/.venv/bin/python -I -B` from the falsifier folder, with output to the scratchpad. All exited 0 with empty stderr.
- f1, f4 and f5 are byte-identical to the run folder's `.out` files.
- f2 differs only in its `elapsed` line (27.0 s against 27.7 s).
- f1: 68 checks, "ALL ENCODING CHECKS PASS".
- f2: continuous time, 0 rises in 186 runs (largest 8.1·10⁻³⁰); discrete step, 66, 75 and 77 runs with a rise at τ₀/10, τ₀/2 and τ₀.
- f5: dH ≤ 0 at every start.

**Adversarial check.** The isotropic k² law of finding 2b, by a reviewer's script in the scratchpad that imports `cone_lib` read-only. The script is not kept; its method and results are given above.

**Hand checks.** The two-cell numbers of RESULTS finding 1, (6/5, 21/10 / 21/10, 18/5), determinant −9/100, shared information ≈ 1.03·10⁻⁴. The ½τ⁴(Σδ²/m′)² formula. The T4 arm lengths.

## What I did not check

- `lake build` and `check/*Axioms.lean` (forbidden by the brief; the files do not exist).
- The tracker: I had no access to it, and took tracker #203 from the brief.
- Will's "Go" cited in `brief.md`.
- A rerun of f3 and f3c; I read their outputs only.
- The fit windows of f2's decay rates.
- The T1-T5 note's own float checks; they were in a scratchpad that was not kept.
- The skyfire sources; I opened no abstracts and made no downloads.
- Every Lean proof tactic by tactic; I relied on the compile and read every statement I was asked about.
- `cone_lib`'s transcription beyond `nbRate`, `rectRate`, `wallRate`, `halfRate4`, `halfRate`, `sqRate`, `netFlow`, `flowStep`, `generator` and `fold`; f1's 68 checks cover the rest.
- The three-dimensional point (finding 2a) and the change-of-metric point (finding 5) are hand derivations and were not computed.

---

# Recheck, 2026-11-12 local (2026-11-13 UTC) (tracker #203)

Agent-written by Starscream, the independent reviewer, as a subagent of the worker session on branch `claude/cone-state-space-af3d66`. I wrote none of the revision. Nothing here adopts, approves or rules on anything; only Will does that. As asked, I rechecked only what changed. I wrote nothing but this section, and I did no commits, downloads or `lake build`.

## What was rechecked

There is still no commit to name: the worktree's HEAD is still `0ae1dbcb`, and the run folder and the three Lean modules are still untracked. This recheck applies to these bytes:

| File (relative to this run folder) | sha256 |
|---|---|
| `RESULTS.md` | `70bf76e957efd4899d90121cabd78f34df542a8737bcaf610a1a99baf22fa56b` |
| `T4.md` | `2c1ba32f5e991768076780789ba9f68760996e08a8ee39a1138794230553e18f` |
| `t4_checks.py` | `c4875d6c6aaab5f67f665c9f0d4095c4981fa7ccec5927834e24ba3177a3b623` |
| `t4_checks.out` | `b1661def6ecf3c7b3a2d1902669380497323bef2e1672e24882695ee21505fcd` |
| `falsifier/t4_isotropic.py` | `53a61e8224e1799348722513a435f5a62d494fcfd3fe03c7d92eea50f6fffec9` |
| `falsifier/t4_isotropic.out` | `61675622387ea8281c9cac0bd415478b66f977cc81021ac1d42b6e5c932ba136` |

The other 21 files in the first table above (the brief, the notes, the prior-art scout, the falsifier record with f1 to f5 and their outputs, and the three Lean modules) still have the hashes listed there. Only the six files above are newer than the first review.

## Verdict

**Pass with changes.** Findings 3, 5, 6, 7 and 8 are closed. Findings 1, 2 and 9 are closed as worded, each with a small residual noted below. Finding 4 is partly closed. Both retained checks reproduce byte for byte.

One new sentence matters most. It is in the section on Will's answer: "Read as a rule about how laws are stepped, his answer does not depend on which measure is used." That sentence takes back the substance of finding 1, and a probe I ran shows it is wrong (R1). Finding 10 (procedure) stands unchanged.

## (1) Findings 1 to 9, one by one

| Finding | Status | What is left |
|---|---|---|
| 1. The arrow depends on the measure | **Closed in the findings.** (a) is RESULTS finding 1, with the numbers. (b) is finding 9; "how the job is done" is gone. (c) is the "does not establish" bullet. (d) is in both candidate statements. | The new sentence in the answer section reopens the substance of this finding (R1). |
| 2. The 45° statement is wider than its argument | **Closed.** (a) "Per vertical slice only" is in RESULTS finding 7 and in T4, marked as a hand derivation that was not run. (b) The run is kept: `t4_isotropic.py` is byte-identical to my scratchpad script, and its output reproduces. (c) Both premises are stated. (d) "Distance from the axis" is used. | The candidate statement's "the fold's condition" is C-072 item 5, which is half cells *and* one profile. The length-only medium supplies only the profile; the half cells are taken as given (`halfRate4` in the run). My own suggested wording left this out. Low; see R5. |
| 3. Continuous time cited to discrete Lean | **Closed.** RESULTS finding 3 names the discrete form, gives the classical step, and says "checked in floats, not proved in Lean". It appears again under "does not establish". | None. |
| 4. Questions in agents' terms | **Partly closed.** The labels are mostly gone. W-091 is quoted accurately in Q2. Q4 shows the approved height sentences. Q3's premise has been checked against W-089. "State" is gone from the questions. | Picks still come last in Q2 to Q6. Q3 and Q6 do not show Will's words that bear on them. Q2 attributes a reading to "his earlier riff" with no source. Some labels remain. See R3. |
| 5. True by construction, shown as findings | **Closed.** Findings 2, 4, 5, 7 and 10 each carry "derivable in advance", "bookkeeping", "index arithmetic", "by construction" or "spectral corollary". | None. |
| 6. The false sentence about the resting state | **Closed.** Finding 8 now splits the half-cell case by profile and measure. | None. |
| 7. Dropped hypotheses | **Closed, all five:** `hpos` ("at which the next pattern is positive"); `mirror_outside` and its limited part of the outside; the sweep as "pulled back", which no record defines as a law; the block is a table up to weight 1 − h, with h in [0, 1]; and "with the pairing that…". | None. |
| 8. Details in T4 | **Closed.** (a) `t4_checks.py` is kept and reproduces. (b) Each condition now names its set. (c) "Monotone, not 'irreversible'". | Conditions 2 and 4 in `t4_checks.py` evaluate the closed forms that T4 derives (for example, `rate_ratio` returns k²/c by construction). They confirm the algebra; they are not independent evidence. Condition 1, sampled, and condition 3, by matrix, are real checks. Note only. |
| 9. Novelty | **Closed.** The "discrete-lattice product-form statement" is gone, and "None of the eight underlying statements is new as mathematics" is stated. | Skyfire's "I would call the packaging a corollary, not a result" was said of a narrower thing (`PRIOR-ART.md` line 10): a shared-information size that does not increase and decays at four times the one-walker rate. RESULTS finding 11 attaches the quote to the wider reading (landing, out-and-back and fold as information projection on the mirror-paired cone). My own phrase "for the bridge" invited this. Attach it to what skyfire said it of. Low. |

## (2) Reruns

Both were run with `/Users/will/Developer/obelisk/package/.venv/bin/python -I -B`, from the scratchpad, with output there; `-B` was added so nothing was written into the worktree.

- `t4_checks.py`: exit 0, empty stderr, output **byte-identical** to `t4_checks.out`. It shows all four conditions holding together exactly at k = √c for c ∈ {1, 4, 1/4}, and failing together at the other slopes tried.
- `falsifier/t4_isotropic.py <falsifier folder>`: exit 0, empty stderr, output **byte-identical** to `t4_isotropic.out`. It matches the table in my first review and the tables in T4 and RESULTS.

## (3) Will's answer

**His words.** RESULTS has `"going with your "yes". i agree"`. The relay I was given ends `i agree.` with a period. I cannot tell whether that period is his or the relay's sentence end. If he typed it, add it. The date "2026-11-13" is a UTC date (local was 2026-11-12); label it UTC.

**The question.** I cannot compare it with what was shown to him, because I had no transcript. It does contain, word for word, the three phrases I quoted from the pre-revision draft question in finding 4. So it is consistent with the draft of record, and it is the wording finding 4 asked to rewrite.

**The reading.** It is under a heading marked agent-written, and it says that no approved text changes. That part is right. It over-reads in two places (R1).

### R1. Medium-high: "his answer does not depend on which measure is used" is false on the question's own words

**What the question said.** The requirement he agreed to is "a medium that is the same in every direction can't create hidden structure". Its stated reason is "otherwise the stepping itself manufactures structure the medium can't".

**What happens on the told-apart measure.** That is C-074's measure. Under the fold's own law (half cells, one profile), the medium does create it in continuous time (RESULTS finding 1; f3: 10 of 10 from its own products).

**My probe.** I checked the other form the question offered, a step that moves each direction separately. The probe is a reviewer's script in the scratchpad that imports `cone_lib` read-only. It folds a pattern, applies the line kernel I + τG on rows and then on columns, and unfolds it again. The script is not kept; its sha256 is `c4e2de06…15eb` and its output's is `d249e12d…ab4b`. Settings: n = 3 to 6, three draws each, τ = τ₀/10 and τ₀/2, with the kernel nonnegative.

- **Told-apart measure, from patterns where it is zero** (down profile times across profile): the step created it in **24 of 24** cases, from about 10⁻³² up to 7·10⁻⁵ to 1.3·10⁻².
- **Continuous time, same starts:** it created it in every case too.
- **Size against continuous time:** sometimes larger, sometimes smaller (for example n = 4, τ₀/2: 1.5·10⁻³ against 2.3·10⁻³). So on this measure, "the stepping itself adds" has no definite sign.
- **Control, the adding measure from folded products:** the same step left it at float zero, as `cone_sweep_le` says.

**What this means.** On the told-apart measure, the requirement as he agreed to it is met by neither of the two alternatives the question offered. Read on that measure, it rules out every law tried. His yes therefore stands as worded only on the adding surface's measure. Read literally, it either leans toward the open item of whether arrivals add, or it cannot be met. That is exactly why the record must not call it measure-free.

**A second, smaller point.** The agent-written restatement, "the stepping itself adds no hidden structure", is a relative condition. It is not the absolute one he was asked about. It should not stand in for his words.

**Fix.**
- Replace the sentence with: "His answer was given to a question whose wording holds only on the adding surface's measure. On the told-apart measure the fold's own law creates hidden information in continuous time and under steps that move each direction separately, so the requirement as worded would rule out every law tried. Whether his answer stands once the measure question is settled is for him; when that question is put, he is told this."
- Say that the question put to him is the wording finding 4 asked to rewrite.
- Say whose laws the requirement binds. He was told "It wouldn't change the theory text", so it can bind only how laws are written in the records, which are agents' encodings. A requirement on applications' step-by-step laws would add a condition to "each application chooses continuous or step-by-step" (S46), and that is theory text.

## (4) The six questions

### R2. Medium: Q1 states its consequence more widely than the evidence, and the reason for its pick does not follow

**The consequence.** "If it adds them up, then at 45° the spreading can only wash out the hidden link … it can never create it." That holds only under these conditions:
- in one flat slice through the axis;
- for spreading whose rates depend only on step length (and half cells);
- in continuous time or under separate-direction steps.

RESULTS finding 7 itself says that a medium the same in every direction in three dimensions does not meet the fold's condition even at 45° (a hand derivation). Will should hear "in one flat slice through the axis" and "round the axis this is not shown".

**The reason for the pick.** "A surface that respects that mirror cannot tell which arm something came by." Respecting the mirror makes the surface's registration *symmetric* in the two arms. A symmetric registration can still keep the two arrivals as an unordered pair, which carries more than their sum. So symmetry gives "treats the arms alike", not "adds them". This does not choose the open item, but it presents a pick as a deduction. Reword it as a reason, or drop it.

### R3. Medium: the rest of finding 4

- **Pick placement.** W-065 says "the head's pick stated first". In Q2 to Q6 the pick comes last, and in Q1 it comes after the question. The heading's "pick first" is not yet true.
- **Q3 offers a new meaning for "expression"** ("what is asserted about a fact") without showing his words on what an expression is. This is the defect finding 4 named for height. The approved text has:
  - his words: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." (`CURRENT-POSITION.md` line 23, W-093's row);
  - "A cell is located at a point outside the cone" (line 25).

  Show both, and ask whether the new reading fits them. "Fact" is an agents' word from the brief's bet. Also, "pushed further than any fact allows, by exactly its departure" disagrees with `place_isLeast` and RESULTS finding 5, where the least value is minus *half* the departure. Say "by half its departure" or "in proportion to its departure".
- **Q6 is about the inside**, and W-089 bears on it directly. Quote his words: "that was only ever supposed to be a placeholder because i hadn't thought it through yet. the notion is that we could still map the surface even if we didn't yet have a theory of the interior." "The fold" is an agents' label; say "the mirror that swaps the two arms".
- **Q2.** "His earlier riff also had the top point as the question itself" names no source and quotes nothing. The only place in the record where A reads as "the test that sets is and isn't" is the brief's bet, and the brief says "Everything here is an agent's proposal". Quote and cite his words, or call it the plan's reading (agent-written). Q2 is also the first question to use the three-outcome picture, but it does not introduce it, so it cannot be put to him alone. The before-and-after in `T3-T6-NOTES.md` line 15 would do.
- **Q4.** It presents the reading as "a reading of constitutiveness rather than a new meaning". That pre-classifies the very thing he is asked to judge. Leave the classification to him, or move it into the pick. The quoted sentences are approved text (S15, S39, S40), not necessarily his own typed words; "the approved text says" is safer than "his approved words".
- **Q5.** "Superpositions" and "shadow" are still terms of art. The real-against-complex picture is now there in words.
- **Not pre-answered.** None of the six is answered in the work itself.

## (5) Meaning, arrivals and novelty

- No new sentence gives a meaning to L3, V, the residual space, the density line, H1 or the 45° angle. No new sentence claims adoption.
- On whether arrivals add, the findings are now even-handed. The two places that lean are R1 (the answer section) and R2 (Q1's reason).
- **Novelty** is not overstated. The one misplacement is the corollary quote (finding 9's row above).

### R5. Low: wording in T4 and RESULTS

- **T4, "What ties them together".** "The approved 'one unit' is what makes these the same condition" inverts the result. The four conditions coincide at k = √c for *every* depth weight c. What makes them one condition is that all four are notions of a single metric; the one-unit convention (`CURRENT-POSITION.md` line 81, kept by TC-036's settlements) is what puts that common slope at the drawn 45°.
  - A self-correction of my finding 5: under the rescaling D → √c·D the family has one parameter, so any condition stated in metric terms moves with c automatically. The part that is not automatic is that the rate condition is a metric notion, which is exactly the length-only premise. "That shared metric is the non-trivial content" in RESULTS finding 7 is acceptable if read that way.
- **T4 reuses c.** In the isotropic table ("across-link rates c times the down-link rates"), c means the rate ratio k² at unit depth weight. The Setting defines c as the depth weight, under which the ratio is k²/c. Rename one of them.
- **Stale cross-references.** T4's "RESULTS findings 2 and 8" points to the old numbering; they are now findings 1 and 3 (or 9).
- **T4 condition 4's heading** calls one profile "the fold's condition, C-072 item 5". Item 5 is half cells and one profile; say which part the medium supplies. The same applies to the candidate statement (finding 2's row).
- **RESULTS finding 5.** "The real 3×3 tables of a system with outcomes … land exactly on `Obelisk.cone`" drops "positive semidefinite, trace one". As worded it is false for tables in general. Its heading ("state space") and the "does not establish" bullet ("space of states") still use "state". That is acceptable among agents, since the questions avoid the word, but "table" would be consistent.

## (6) The Gate 1 plan

### R4. Low-medium: one plan item is false on one side of question 1, and the plan reads his answer as a go

- **Items (a), (c) and (d)** (the rate-form arrow for the adding measure, the general-metric T4, and the check files) choose nothing about question 1 and fit his answer. Item (a) names its measure.
- **Item (b) does not name its measure.** It says: "at a folded product, hidden information has zero first derivative and a second-order coefficient that vanishes exactly when the two kinds of link carry one profile". On the told-apart measure the second-order coefficient is positive *with* one profile (f3: 2.25, 7.64, 7.03 and the rest under L0 from products). Add "on the adding surface's measure"; with that, it does not depend on question 1.
- **"On Will's answer above".** The brief's gate says that if T1 fails, the session stops and reports. His answer was to the stepping question, not a "go" for Gate 1. The plan should say whether Gate 1 waits for the lead to confirm that his answer is the go, or proceeds under a direction he has given. The lead should settle that, not the record.
- **Protocols** are correctly placed after question 1.

## Finding 10 (procedural): unchanged

The files are still untracked. There is still no `lake build` and there are still no `check/*Axioms.lean` files; RESULTS says so. The Lean hashes are unchanged, so I did not recompile.

## What I did not check in this recheck

- The transcript of the question put to Will, and whether his period was typed.
- The tracker; I had no access to it.
- Whether Q2's claim is right that the second reading brings back the pairing from A as the chance of a yes. I did not work through that mathematics.
- The three-dimensional point (still a hand derivation, now in both files as such).
- A rerun of f1 to f5 or a recompile of the Lean (all unchanged by hash).
- `falsifier/debug/`, which predates the first review and is in neither table.

---

# Gate 1 review, 2026-11-12 local (2026-11-13 UTC) (tracker #203)

Agent-written by Starscream, the independent reviewer, as a subagent of the worker session on branch `claude/cone-state-space-af3d66`. I wrote none of the Gate 1 work. Nothing here adopts, approves or rules on anything; only Will does that. I wrote nothing but this section. I made no commits, downloads or `lake build`, and wrote nothing outside the worktree except scratch files in the session scratchpad.

## What was reviewed

There is still no commit to name. HEAD is still `0ae1dbcbc589520bd3d5a9f230727079737021a0`, and every file below is untracked. This review applies to these bytes only:

| File | sha256 |
|---|---|
| `theory/proofs/lean/Obelisk/ArrowRate.lean` | `fda1222deba465ca3e2d711a68fa425d418b8facc24e1e035c3dcb0525f3517e` |
| `theory/proofs/lean/Obelisk/FoldCondition.lean` | `9f7812cd5b2ab2e799189d8f617a47e5e8ed0ffd2f6498e725c8e61885869a29` |
| `theory/proofs/lean/check/HiddenInformationAxioms.lean` | `3c10c57f3e189f7f1adc78f2e1cbdeac40db33e43cefffcb0e998cd77d47c6ef` |
| `theory/proofs/lean/check/ConeStateSpaceAxioms.lean` | `d19c5ccb098ff9ac0e03623b337e1a774d808330f28d421e5636280d7c653e9b` |
| `theory/proofs/lean/check/ConeMirrorAxioms.lean` | `690e0fc159188cf40bdc63d4a5bd69268fda4f15ca14ec11127b80cca4669149` |
| `theory/proofs/lean/check/ArrowRateAxioms.lean` | `ebd31215f1211ad8e313ff4e3136ee2ae446711dea90d25acf2c7bf13562d06b` |
| `theory/proofs/lean/check/FoldConditionAxioms.lean` | `4d784d2805584945601e3ad311cc2ccf89676c7b42c23483707f4d0e77b84ec1` |
| `records/runs/20261113-cone-state-space/RESULTS.md` | `cd073263b88232172ad742054a870fc3430ec40bb134a89bb8483a9a2da2f7d4` |
| `records/runs/20261113-cone-state-space/GATE1-A-NOTES.md` | `72f168f7a04571e16d4badae46e2a6e0229612bb72d571df9bf59adb44f539c8` |
| `records/runs/20261113-cone-state-space/GATE1-B-NOTES.md` | `218e8906ad5b603e44ec78574be237c8839d1e58f5d701a85b36e29e2aa6f5b1` |
| `records/runs/20261113-cone-state-space/falsifier/t3d_ring.py` | `f0244d17537a6f643e308d39fc823d65083ef0f976b7f5ebbab80bb1de5c7e2c` |
| `records/runs/20261113-cone-state-space/falsifier/t3d_ring.out` | `eacfb5bcdcb69b29567708550a92dc5ba8bf052bce2a407c8a2012fda6b1c599` |
| `records/runs/20261113-cone-state-space/falsifier/t3d_ring_density.py` | `6f5bbcd865c6ad4188c1f55d5b27c013582919b78f74ef33a512952b7427512c` |
| `records/runs/20261113-cone-state-space/falsifier/t3d_ring_density.out` | `4ba3b36d601f052d6187ba82b7810f1bffbc27fedbcd9cc783eab08547ddb3c8` |

The three Gate 0 modules and `falsifier/cone_lib.py` still have the hashes in the first table above. RESULTS.md changed twice while I worked. The review is of the last version, which has the sections "Will's second answer, recorded as a click" and question 1a, and the ring run in finding 7. I added the ring run and the click section on the coordinator's follow-up.

## Verdict

**Pass with changes.**

**The Lean passes on content.**
- Both new modules compile cleanly. Every axiom line names only `propext`, `Classical.choice` and `Quot.sound`.
- The five check files list every declaration, and each verifies by the agents' own route.
- The restated `relEnt` and `sharedInfo` are definitionally HiddenInformation's.
- Every theorem I was asked about says what the notes say, hypothesis by hypothesis.

**The record needs changes before anything goes to Will.**
- The section on his second answer reads both of his answers as settled in flat-slice terms. The round-the-axis run that RESULTS itself reports shows they are not (G1).
- After Gate 1 and the click, RESULTS contradicts itself in four places (G2).

Procedure is unchanged: the files are untracked, there is no commit, and there is no `lake build` (G7).

## Findings, by severity

### G1. Medium-high: the second-answer section over-reads Will's two answers, against the record's own round-the-axis run

**(a) "His stepping answer now stands as worded" holds only in one vertical slice.**
- His requirement was "a medium that is the same in every direction can't create hidden structure".
- Finding 7's ring run, which I reproduced byte for byte, shows that this fails round the axis. That is on the adding surface's measure (the one his click points to), in continuous time, at 45°: hidden information is created from every folded product tried (κ from 0.07 to 2.7) and stays at rest.
- So on the measure his click picks, the requirement as worded is met in a flat slice and not round the axis. Whether it stands now also depends on question 1a.

**(b) "Exactly at 45° with length-only rates, the medium cannot create it" leaves out "in one vertical slice, with surface places as half cells".** It also cites the wrong theorems:
- `four_conditions_one` gives one profile from a premise built in as a definition (`rateRatio`).
- `tangent_all_iff` gives first-order tangency only.
- Non-creation is `ArrowRate.arrow_cone_antitoneOn`, under one profile.

**(c) "The recheck's R1 is resolved" and "the measure his answer picks".**
- R1's fix asked that, when the measure question was put, he be told that his stepping answer rests on it. The record lists four things the message showed him, and that is not one of them.
- His click picks the surface. Attaching the unfolding's shared information to an adding surface is the records' encoding (C-069 item 5, C-072 item 6, with C-057's half-cell weights, read as an even split). It is not his word.

**The click itself is recorded correctly** (W-065):
- the button's label, with both buttons named;
- the question it answered;
- the honest note that a click cannot be told from identical typed text.

**Fix.** Replace the three bullets under "What follows" with:
- "**His stepping answer is consistent with this answer in one vertical slice.** On the adding surface's measure, a medium the same in every direction in continuous time cannot raise hidden information there (half cells, rates depending only on link length; `ArrowRate.arrow_cone_antitoneOn` with one profile, the profile from the premise encoded in `FoldCondition.rateRatio`). Round the axis the same medium creates it even at 45° and leaves some at rest (finding 7, `falsifier/t3d_ring.out`). So whether that answer stands as worded depends on question 1a, and he is told this when 1a is put. Whether either answer becomes a ruling is for him and the lead."
- "**The measure.** The records attach the unfolding's shared information to a surface that adds at an even split (C-069 item 5, C-072 item 6, C-057). That attachment is the records' encoding, not his word."
- Keep the third bullet, on the told-apart results.

Also check whether the message he saw told him that his stepping answer rests on this question. If it did not, say so.

### G2. Medium: RESULTS contradicts itself after Gate 1 and the click

- "What this does not establish", last bullet: "The continuous-time and rate-form arrows are not in Lean." This is now false. Replace it with: "That curves obeying the cone's rate exist and stay positive (a hypothesis of `arrow_cone_antitoneOn`), and the product-of-exponentials step, are not in Lean."
- "What is proved, where" has no rows for `ArrowRate` (35 theorems, 22 printed) and `FoldCondition` (47, 31 printed). Its "Not done" list still has the check files, which are now done. Add the two rows. Leave only `reproduce.sh`, the checker registration, the claim-map entries and `lake build` under "Not done".
- Three places still read "Whether arrivals add is Will's open item, and nothing here chooses it": finding 1, the second "does not establish" bullet ("neither case is chosen"), and question 1 ("He has left this open"). Add to each: "Will has since answered by a click, 'Yes, it adds them' (section above); these results were derived without choosing a case, and whether the click becomes a ruling is for him and the lead." Mark question 1 as answered.
- Finding 3 says "the continuous-time form along curves were proved in Lean" without the hypothesis, and gives the product of exponentials as the route. Add: "for any curve that obeys the cone's rate and stays positive on an interval; that such a curve exists is assumed. The Lean route is the derivative, and the product-of-exponentials step is still not formalised."

### G3. Low-medium: results true by construction, or restatements, listed in RESULTS' Gate 1 section without the mark

My first review's finding 5 set the standard: such results carry "by construction" or "follows from …".

**Zero first derivative at a folded product.**
- `arrow_cone_zero`, "zero along the law at folded products", holds in every direction (`dShared_prod`), so the law plays no part.
- `FoldCondition.hasDerivAt_sharedInfo_step` ("for any rates") is the same fact along the step's straight path.
- `hasDerivAt_sharedInfo_prod` duplicates `ArrowRate.dShared_prod` with `hasDerivAt_sharedInfo_line`. It is the classical fact that mutual information is stationary at independence.

**`four_conditions` in a general metric.**
- It is built from four separate equivalences.
- Each condition is stated in the one metric, so the general-c form is the c = 1 statement carried over by rescaling depth (my recheck, R5).
- GATE1-B and the module docstring say so. The RESULTS bullet does not.

**`tangent_all_iff`.**
- Its "if" direction is C-072 item 5 (`TheWall.fold_netFlow`, through `vel_one_profile`).
- The new content is the "only if" and the flux form (`tangent_iff_flux`). I checked that the flux form is not a restatement of TheWall's statement 3, which concerns whole cells and the log-rate at wall squares.

**Novelty.** Say of FoldCondition what is said of ArrowRate: new to the records, a computation on the records' encoding, not claimed new as mathematics.

**Fix.** Add one phrase to each bullet.

### G4. Low-medium: the notes lean on the adding side once without saying so, draw one contrast the cited Lean cannot carry, and read Will's first answer more widely than RESULTS does

**"No reading moved at any time."** This is in GATE1-A's two-cell picture. It is true of the added arrivals only. My probe followed the same law with the down and across arrivals taken apart:

| | t = 0 | late |
|---|---|---|
| Down arrivals | (2, 4) | (1.5, 4.5) |
| Across arrivals | (4, 2) | (4.5, 1.5) |
| Added arrivals | (3, 3) | (3, 3) |

Fix: "The added arrivals stay at (3, 3); the down and across arrivals taken apart move."

**The contrast with the gate.** GATE1-A finding 5 and "Contrast with the gate" set "the derivative is zero in continuous time" against "the step creates it". The first derivative is zero along the step too (`FoldCondition.hasDerivAt_sharedInfo_step`), so a derivative cannot show the difference. The real contrast is this: with one profile, from a folded product, continuous time keeps the adding measure at exactly zero. That follows from `arrow_cone_antitoneOn`, `HiddenInformation.sharedInfo_nonneg` and `sharedInfo_prod`. I composed it in a scratch file; it compiles in about ten lines. Either state the contrast that way, or add the corollary to the module once HiddenInformation can be imported.

**Will's first answer.**
- GATE1-A has "ruled out as the way a step-by-step law is written".
- GATE1-B has "ruling out the records' all-at-once step … for writing step-by-step laws".
- RESULTS' own reading is narrower: "not to be used where hidden information is measured on the adding surface", in the records' encodings only.

Quote RESULTS' reading in both notes.

### G5. Low: the ring run (coordinator's follow-up)

**The encoding is right.**
- Forward r_{i+½}/r_i and back r_{i+½}/r_{i+1} on down links, 1 on across links, and half cells: this is the finite-volume form of diffusion the same in every direction, for patterns the same all round the axis. The conductance goes with the ring radius at the interface, and the volume with the ring's own radius.
- Down links are radial by `landing_cells`.
- I checked exactly that the resting state is amounts ∝ coneA·r_d, a uniform density, for n = 3 to 8.
- One choice should be stated: a surface half cell's ring volume is taken at the cell-centre radius r_d, but the half-cell triangle's centroid is off that radius by a fraction of a cell. This is a discretisation choice, not a fault. The continuum's (1/r)∂_r term has the same effect.

**The resting values in RESULTS were read at t = 10, which is not rest for n ≥ 6.** At n = 8 the gap is 0.18, and e^(−10 × gap) is 0.16. The exact resting values are:

| n | 3 | 4 | 5 | 6 | 8 |
|---|---|---|---|---|---|
| Adding measure at rest | 0.0290 | 0.0271 | 0.0260 | 0.0254 | 0.0247 |

Write "about 0.025 to 0.029".

**The density version is a fair diagnostic, but not a second measure of what the adding surface cannot see.**
- Its zero at rest holds by construction: rest is a uniform density, which is a folded product of constants. Its content is the rise along the way.
- It divides the mirror cell (a, d) by the radius r_d of the place it came from.
- A surface that adds arriving amounts reads amounts. After the click, the amounts count is the one that bears on his answer.
- "Not monotone on either measure" can be misread as finding 1's two measures. Write "on either count (amounts or densities), both on the adding surface's measure".

**The volume sentence is right.**
- The swap r ↔ D preserves the half-plane metric dr² + dD² and fixes the surface line, and it carries the outside onto the inside.
- It pulls the volume weight r back to D, so r·dr·dD is not invariant.
- "Keeps the cone's shape" is right in the sense that the surface is fixed.

**Question 1a's source.** It says "The formal statement lists this as a choice the theory 'has not said'". That phrase is in conjecture records C-057 (line 49) and C-059, which are agent-written. It is not in `RULES.md`. Fix the attribution. The quoted approved text ("unit height, base radius 1 and 45° sides", S49) is accurate.

### G6. Low: hypotheses dropped in RESULTS' Gate 1 bullets

- **"At one pattern u".** u is a profile, positive at every index. The tangency is to products on the unfolded square, which is the adding measure's zero set. Name that.
- **Isotropic case.**
  - "Tangency fails at every pattern except the one at rest" should read "at every folded product of a positive profile except where the profile is at rest for the one-line law (unique up to scale when the rates are positive)".
  - `isotropic_tangent_iff` takes s as a free parameter. The link from a slope other than √c to s ≠ 1 is `rateRatio`, which is a definition.
  - In this case the resting state carries no hidden information on the adding measure. My probe found H_unf ≤ 2·10⁻²⁸ at s = ½, 2 and 4, n = 3 to 5, while the told-apart measure is positive there. Finding 8's two-profile resting value holds for generic profiles, not proportional ones. Say so.
- **κ as the t² coefficient.** It is the coefficient of the normalised measure, because `H_from_U` divides by the total. For the module's unnormalised `sharedInfo`, the coefficient is (Σu)²κ. The zero set is the same.

### G7. Procedural: unchanged from finding 10

- The files are untracked and there is no commit.
- The compile is standalone. The `reproduce.sh` steps, the `check_proofs.py` registration and the claim-map entries are pending; the exact lines are in GATE1-A.
- Keep `falsifier/__pycache__/` (dated 21:44, not mine) out of any commit.
- `T4.md` has changed since my recheck (it is now `4a50ccdb…`). I did not review it.

## Answers to the brief's five checks

**(1) The statements, hypothesis by hypothesis.** I printed the elaborated statements with full names. All of them say what the notes say. RESULTS drops the hypotheses listed in G2 and G6.

- **`arrow_cone_le`:**
  - p and q are nonnegative at every index;
  - v is positive at every place;
  - the rate is `DriftDiffusion.netFlow (TheWall.halfRate p q)`, which is TheWall's rate, not the all-at-once `flowStep`;
  - the measure is `ArrowRate.dShared (TheWall.fold v) …`.
- **`arrow_cone_antitoneOn`:**
  - D is convex;
  - there is a two-sided `HasDerivAt` with derivative equal to the cone's rate at every t in D, endpoints included;
  - the curve is positive at every t in D;
  - existence of such a curve is not proved, and the notes say so.
- **`hasDerivAt_sharedInfo`:** any curve, with coordinates differentiable at t₀ and positive at t₀.
- **`rate_dpi`:**
  - rates nonnegative off the diagonal;
  - p and q positive;
  - `rate_dpi_identity` holds for any real rates, and its terms are never positive only under that sign condition.
- **`four_conditions`:** k > 0 and c > 0; `List.TFAE` of the four conditions and k² = c.
- **`tangent_iff_flux`:** u positive on all of ℕ; any n; any real rates.
- **`tangent_all_iff`:** agreement on the links in use (i + 1 < n).
- **`isotropic_tangent_iff`:** s ≠ 1 with s free; u positive.
- **`kappa_eq_zero_iff_tangent`:** u positive; the total of V is zero.

**FoldCondition's two-profile law** is the records' own `TheWall.halfRate4` (down profile first, then across), the one used in `twoProfiles_not_law`. `cone_lib.halfRate4` mirrors it. It is not a new encoding.

**(2) By construction or restatement.** See G3:
- the zero first derivatives at products;
- the general-metric TFAE;
- the "if" half of `tangent_all_iff`.

`arrow_cone_le` is `TheWall.fold_netFlow` plus classical data processing, and it is labelled that way.

**(3) Arrivals and the told-apart measure.** Both modules and RESULTS' Gate 1 section name the adding measure. The exceptions are G1 (the click section) and G4 (the notes' "no reading moved").

**(4) Meaning, adoption and novelty.**
- No held item is given a meaning.
- Nothing claims adoption, except that "now stands as worded" goes further than his word (G1).
- Novelty is stated faithfully for ArrowRate and should be stated the same way for FoldCondition (G3).

**(5) The restated definitions.** They are faithful. In one scratch file holding the bodies of HiddenInformation, ArrowRate and FoldCondition, `ArrowRate.sharedInfo`, `FoldCondition.sharedInfo` and both `relEnt`s are equal to HiddenInformation's by `rfl` (exit 0).

## What I reran

All of the following ran from the session scratchpad.

**The two modules, with the brief's command.**

| Module | Exit | Wall time | Axiom lines | Log sha256 |
|---|---|---|---|---|
| `ArrowRate` | 0 | 18 s | 22 | `ab6e29dfca3852d160498c248a0f87fa098261a09cca87422ff4cac0aed39e70` |
| `FoldCondition` | 0 | 4 s | 31 | `7dcd2c48d62a2a2665a71fbf48e3ab100174866b003629f2f93219111264bea6` |

- Both log hashes match the notes.
- All 53 lines name exactly the three standard axioms.
- A whole-word scan of both sources finds no `sorry`, `admit`, `axiom`, `native_decide`, `sorryAx`, `unsafe`, `implemented_by`, `extern`, `opaque`, `macro`, `elab`, `syntax`, `attribute`, `instance` or `set_option` outside the print lines.
- `TheWall.lean` in the worktree is byte-identical to the main checkout's.

**The check files, all five.**
- *My own scan:* each module's source, with its print lines removed, followed by a `run_cmd` that lists `env.constants.map₂`. The name sets are identical to the check files: 91, 79, 89, 68 and 116 names, with empty diffs.
- *The agents' route:* each module's source followed by its check file's body, without the `import` line. All five exit 0 with one line per name, and every line is within the three standard axioms; eight ConeMirror names depend on none. All five verify-log hashes match the notes: `e0378482…`, `8c0113a3…`, `2c4f6e33…`, `dee66c48…`, `d08ad49c…`.

**Elaborated statements.** `#check` with `pp.fullNames` for the nine theorems in check (1), and `#print` for `vel`, `dShared`, `sharedInfo` and `relEnt`.

**The appendix B cross-check.** I extracted it from GATE1-B. Its sha256 is `a9670481…`, as stated. Run with `-I -B`, it exits 0 with `FAILS 0`, and its output is byte-identical (`dfc6e37a…`).

**The ring scripts.** Both were run with `-I -B` and the falsifier folder as argument. Both exit 0 with empty stderr, and both outputs are byte-identical to the run folder's.

**Reviewer probes.** These are scratch scripts that import `cone_lib` read-only. None is kept.
- `probe_rest.py` (`8e235114…`, output `2eb1c172…`):
  - the isotropic resting state and its two measures;
  - the two-cell readings;
  - an adversarial check: one negative forward rate. The largest `dShared` is 0.77, so the nonnegativity hypothesis is needed.
- `probe_ring.py` (`7ee90096…`, output `3a7cadcb…`): the ring law's exact resting state and its gap.

**Scratch Lean.**
- The `rfl` checks above.
- An `arrow_cone_antitoneOn` instance on a closed interval.
- The "stays zero from a folded product" corollary.

The combined file's sha256 is `beac2f9d…`; it exits 0.

## What I did not check

- `lake build`, which the brief forbids. The check files have not been run against built `.olean` files.
- The `check_proofs.py` registration "in memory", and the claim-map counts beyond a count of `def` and `theorem` lines. Those match: ArrowRate 3 and 35, FoldCondition 17 and 47.
- The tracker. I had no access to it, and took tracker #203 from the brief.
- The message shown with the click, and whether it told him that his stepping answer rests on the measure.
- `T4.md`'s new bytes.
- The proofs, tactic by tactic. I relied on the compile and read every statement.
- The 3-D continuum argument, beyond the volume-form check above.
- f1 to f5 again (they are unchanged by hash).
- A finer discretisation of the surface half cells round the axis.

# Recheck of the three items left open in the hand-off, 2026-11-13 (tracker #211, tracker #203)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer, for the head session `b7231f99`. I wrote none of the fixes and none of the record. tracker #211. Nothing here adopts or rules on anything.

**What was rechecked.** The committed files at `7c7d7fef` (branch `claude/head-b7231f99-20261113`, equal to `main`), which carry this folder unchanged from `c9de341e`. The working copy also holds an uncommitted two-line note by the head at the top of `RESULTS.md` and `HANDOFF.md`; it is not part of this recheck, and I say below where it bears. The three items are the ones `HANDOFF.md` line 13 lists: the Gate 1 fixes (G1 to G7), the later sections of `RESULTS.md` (the pastes, the follow-up and the ring run), and `T4.md`'s latest bytes (`4a50ccdb…`, the hash my Gate 1 review said it had not read). I also read the Gate 0 recheck's R1 to R5 against the same text, since no section above closes them one by one.

**Verdict: pass with changes.** Every Gate 1 finding and every R item is closed. The later sections raise four new points, two of which matter (N1, N2); T4 has one stale sentence (N5).

**Gate 1 findings**
- **G1: closed.** RESULTS lines 38 to 41 carry the three replacement bullets in substance and keep the told-apart bullet. Line 33 says the message before the click told him his stepping answer rests on this question. I checked that against the worker transcript (`783014d6…jsonl`): the assistant message of 04:38:49Z (line 1860) contains "Your "yes" holds only if the surface adds up what arrives." and "If you decide it keeps them apart, the rule would need rewording, and that's yours to judge." It also states the flat-slice conditions, the round-the-axis gap and the unworked third possibility. Will's "Yes, it adds them" is at 05:01:35Z (line 2012), after it.
- **G2: closed.** Line 224 has the replacement "does not establish" bullet. Lines 199 and 200 add the ArrowRate and FoldCondition rows. Lines 133 and 221 carry the added sentence about the click. Question 1 is marked answered at line 231, and line 143 has the curve hypothesis and the product-of-exponentials caveat. One remnant, not counted: line 233, inside the question as it was put, still says "He has left this open" under the "Answered" mark.
- **G3: closed.** Lines 289, 290, 294, 296, 300 and 302 carry each phrase.
- **G4: closed, as dated addenda.** GATE1-A lines 276 to 280 and GATE1-B lines 295 to 300 give the corrected readings and leave the original sentences in place (GATE1-A line 53 "No reading moved at any time", line 220 "ruled out as the way a step-by-step law is written"; GATE1-B line 82). Read with the addenda, they are accurate.
- **G5: closed.** Lines 176 to 182: "about 0.025 to 0.029", the density zero marked as holding by construction, "on either count (amounts or densities), both on the adding surface's measure", the discretisation choice stated, and question 1a attributed to C-057 and C-059 (line 245). I reran both ring scripts (`python -I -B`, the falsifier folder as argument), and both outputs are byte-identical to the committed `.out` files. κ runs from 0.06881 to 2.694 ("0.07 to 2.7"), and the density run's largest rises are 5.67·10⁻⁴ to 1.68·10⁻³ ("6·10⁻⁴ to 1.7·10⁻³"). Wording remnant, not counted: line 180's "One discretisation choice should be stated:" can lose "should be stated".
- **G6: closed.** Lines 295, 297, 298 and 301.
- **G7: closed, on the record.** The files are committed (`c9de341e`), and the registrations, `reproduce.sh` steps and claim-map entries are in that commit. `records/runs/20261113-head-integration/reproduce.log` (committed at `7c7d7fef`) has all five axiom reports: 91, 79, 89, 68 and 116 lines, every one within `propext`, `Classical.choice` and `Quot.sound`, with no `sorryAx` and no error line. I did not run `lake build` myself.

**Gate 0 recheck items**
- **R1: closed.** RESULTS line 18 is my wording. Line 17 says the question was the wording finding 4 asked to rewrite. Line 19 says whose laws the answer binds.
- **R2: closed.** Question 1, lines 232 to 237: the conditions, "round the centre line … none of this is shown", and the pick given as a preference.
- **R3: closed.** Every question opens its pick with "Pick, first". In question 2 the picture comes before the pick, because the pick needs it; I accept that. Question 3 shows his W-093-row words and the approved line, and says "half its departure". Question 6 quotes W-089 exactly (checked against `APPROVALS.jsonl`). Question 4 leaves the classification to him. Question 5 drops "superposition" and "shadow". Question 2 now quotes him from a transcript that is not in the repository, and says so; I could not verify that quote.
- **R4: closed.** Line 275 names the measure. Line 272 says the start of Gate 1 was the session's reading, and the transcript message above shows he was told so and told he could stop it.
- **R5: closed** (in T4, below).

**`T4.md` at `4a50ccdb…`**
- **R5, all four points: closed.** Line 26 says what ties the conditions together, and that the approved "one unit" puts the common slope at 45°. Lines 32 to 41 rename the isotropic ratio to s. The cross-references now read "RESULTS findings 1, 3 and 9" (line 30) and "finding 1" (line 52), and both are right. Condition 4 (line 16) and the candidate statement (line 45) name the half-cell part as given.
- **Findings 2 and 8: still closed.** I checked conditions 1 to 4 by hand. The dual of K_k under r·r′ + c·D·D′ is K_{c/k}. The two arms are √c(|r|/k − D) and |r| − kD. MᵀGM = diag(c/k², k²). The rate ratio is k²/c. Each is equal or self-dual exactly when k = √c.
- **N5 (low; new, stale): line 50 says of the three-dimensional point "The review derived this by hand and it was not run here."** It has since been run (`falsifier/t3d_ring.py`, `t3d_ring_density.py`; RESULTS finding 7). *Fix, as a dated note after that bullet:* "*Added 2026-11-13:* since run, round the axis (`falsifier/t3d_ring.py`, `t3d_ring_density.py`; RESULTS finding 7): on the adding measure the ring medium creates hidden information from folded products even at 45°, and some stays at rest when counted by amount."

**The later sections of `RESULTS.md` (lines 43 to 120, and finding 7's ring part)**
- The quotations of the approved text and of his rulings are exact. I checked S46 (line 33 of `CURRENT-POSITION.md`), the L1 sentences (line 17), W-019, W-020, W-022, S49 (line 67), S15/S39 and S40 (lines 53 and 57), the one-unit line (line 81), W-091 and W-089 against `CURRENT-POSITION.md` and `APPROVALS.jsonl`.
- The audit's 30° claim agrees with my own computation. Under the full Hilbert–Schmidt inner product, the apex diag(0,0,1) is at distance √1.5 from the base centre diag(½,½,0), and the base radius is √0.5. That gives a half-angle with tangent 1/√3, which is 30°.
- **N1 (medium; new): the paste sections record two pasted blocks as his rulings, and record the encoding constraint as his and "for applications".** The heading at line 43 is "Will's pasted rulings". Lines 100 to 111 say "Ruling 3 is resolved" and "Ruling 2 is resolved". Line 113 heads the constraint "(Will, pasted, 2026-11-13 UTC)", and line 111 records it "as an encoding constraint for applications". HANDOFF lines 39 to 41 say the same. Ledger rows 346 and 347 record both blocks as pastes in another assistant's voice, not as his rulings. Line 111 also contradicts line 19 of the same record: line 19 says a requirement on applications' step-by-step laws would add a condition to S46, which is theory text, while line 111 records exactly such a constraint and says S46 "stands as written". C-072's dated note, the record of the constraint, words it on his typed answer, as how "a step-by-step encoding is written". The head's uncommitted note at the top of RESULTS and HANDOFF covers the attribution, once committed. It does not cover the "for applications" contradiction. *Fix, one sentence added to that note:* "The constraint as recorded in C-072's dated note concerns how step-by-step encodings in the records are written; the words 'for applications' here (RESULTS lines 111 to 113, HANDOFF line 40) are the pasted block's and are not carried, since a condition on applications' laws would add to S46 (RESULTS line 19)."
- **N2 (low-medium; new): line 69 reintroduces a misattribution that the Gate 0 recheck closed.** "The scout and the reviewers judged its packaging a corollary." Finding 11 (line 190) says the scout's "a corollary, not a result" was said only of the narrower packaging, and that whether the wider bridge has anything new is not settled. No reviewer judged the projection–mirror correspondence a corollary. *Fix:* replace that sentence with "The scout's 'a corollary, not a result' was said only of a narrower packaging (finding 11); whether this correspondence is new is not settled."
- **N3 (low; new, stale bookkeeping): "What is proved, where" and the Gate 1 check-files paragraph say the registrations and the build are not done.** The table head at line 194 says "(worktree, untracked)". Lines 206 to 214 list four items as "Not done" and then say "All three are needed". Line 305 says the same. The commit `c9de341e` holds the registrations, `reproduce.sh` steps and claim-map entries, and the full `reproduce.sh` ran at `2b8f299a`. *Fix, a dated note after line 214:* "*Added 2026-11-13:* since done. The `reproduce.sh` steps, the proof-checker registration and the claim-map entries are in `c9de341e`; the five modules were built and their axiom reports run in the full `reproduce.sh` at `2b8f299a` (`records/runs/20261113-head-integration/reproduce.log`)."
- **N4 (low; new): line 64 treats the paste's opening "Clicking 'All the way round'" as his answer to question 1a.** Ledger row 346 records a paste and no click. This is covered by the head's uncommitted note once committed. No further wording is needed.
- **The ring run: closed** (see G5).

**Bookkeeping, not findings.** With this recheck these status lines are stale:
- `HANDOFF.md` line 13, the "Not rechecked" bullet;
- `RESULTS.md` line 5 ("is to be rechecked");
- `records/runs/20261113-head-integration/INTEGRATION.md` line 40 ("three items its reviewer has not rechecked").

Each can now say that the three items were rechecked under tracker #211 and that N1 to N3 and N5 are open.

**What I did not check.**
- No Lean compiled and no `lake build`.
- f1 to f5, `t4_checks.py` and `t4_isotropic.py` were not rerun; their hashes are unchanged since the Gate 0 recheck reran them.
- The audit file in `~/Downloads` (not copied, and not opened).
- The quote in question 2 from the 2026-11-12 exploratory session.
- The head's uncommitted note, beyond reading its words.
- The tracker.

```
154956cfd946494c0df5fe46ca9ac2d2e232ac0c6e3d8ea9a8a91aa4b4c0b20d  records/runs/20261113-cone-state-space/RESULTS.md (at 7c7d7fef)
4a50ccdb521c942e77da037254f374c60ce1dae12333c1d44fea6fca768cca52  records/runs/20261113-cone-state-space/T4.md
e14313818c1a01e44a6c8dd6540b7945275d44bfbde791e76f8daca224504c25  records/runs/20261113-cone-state-space/GATE1-A-NOTES.md
7f4eae0a2d0c882fecfbfa0b3811191dc5470c60999b5e81d6233a55298102ea  records/runs/20261113-cone-state-space/GATE1-B-NOTES.md
b53b303c502df7269c15179e5e20fa2ab59828933401e62f3813f36e7052c549  records/runs/20261113-cone-state-space/HANDOFF.md (at 7c7d7fef)
eacfb5bcdcb69b29567708550a92dc5ba8bf052bce2a407c8a2012fda6b1c599  records/runs/20261113-cone-state-space/falsifier/t3d_ring.out (rerun: identical)
4ba3b36d601f052d6187ba82b7810f1bffbc27fedbcd9cc783eab08547ddb3c8  records/runs/20261113-cone-state-space/falsifier/t3d_ring_density.out (rerun: identical)
1da989120daa223dfd1c503eb41fe53f324ccd93c898c43c6f7d00291ad5474d  records/runs/20261113-head-integration/reproduce.log
```

RECHECK: 4 open (N1, N2, N3, N5)
