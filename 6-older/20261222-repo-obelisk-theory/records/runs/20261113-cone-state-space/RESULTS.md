# Results: research pass, Gate 0 (tracker #203)

> *Added 2026-11-13 by the head session `b7231f99` (agent-written; tracker #210, #211), after this record was merged:* how Will's messages in this session read in its own transcript is recorded in the ledger, rows 331 to 347 (`research/history/decisions.jsonl`). "Yes, it adds them" is the label of a reply button; the transcript does not show whether it was clicked or typed. The two later messages are pastes of blocks written in another assistant's voice (they cite a Perplexity audit and say "I rule" and "We adopt"): they are recorded as pastes, not as his rulings, and where this record calls them his rulings or resolves them as rulings, read it that way. His own words for the encoding constraint are the typed "going with your \"yes\". i agree"; the constraint is a dated note in C-072. This note adds; nothing above is changed. *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211; review N1):* the constraint as recorded in C-072's dated note concerns how step-by-step encodings in the records are written; the words "for applications" here (RESULTS lines 113 to 115, HANDOFF line 42) are the pasted block's and are not carried, since a condition on applications' laws would add to S46 (RESULTS line 21). "Yes, it adds them" is now recorded as W-097 and carried into the approved text by TC-040; question 1a, the count, is answered by W-098 (TC-041): all the way round the centre line, in the words he accepted.

Agent-written 2026-11-13 UTC by the worker session of tracker #203 (worktree `claude/cone-state-space-af3d66`, from `main` at `0ae1dbcb`). It integrates four subagents (two alpha-trion, one ratchet as falsifier, one skyfire) and the session's own T4.

**Revised the same day after the independent review** (`review.md`, starscream: pass with changes, findings 1 to 10; this revision applies findings 1 to 9 and is to be rechecked). *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* rechecked in `review.md` (the Gate 0 recheck, and for the later sections the recheck of 2026-11-13 under tracker #211, which closed every Gate 1 finding and left N1, N2, N3 and N5 open); those four are applied as dated notes in this file, `HANDOFF.md` and `T4.md`. Finding 10 is procedural: the files are untracked and not built, so the review is pinned to sha256s and cannot be recorded against a commit yet.

Nothing is adopted, no law is chosen and nothing is committed. Nothing gives a meaning to any item Will is holding (L3, V = L2·L3, the residual space, the density line, H1), or to the 45° angle as a ruling.

## Will's answer, recorded as typed

Asked by this session: "For laws that move step by step, should 'a medium that is the same in every direction can't create hidden structure' be a requirement? That would rule out the records' step-everything-at-once encoding in favour of continuous time or one-direction-at-a-time steps. My pick is yes: otherwise the stepping itself manufactures structure the medium can't. Your approved text already leaves continuous versus step-by-step to each application, so this would be a rule on how step-by-step laws are written. It wouldn't change the theory text."

Will, typed, 2026-11-13 UTC: "going with your "yes". i agree"

**Notes on it (agent-written).**
- It is recorded here and in the tracker only. No approved text is changed, and the ledger row and any change record are for the lead and Will.
- The question as put to him is the wording that the review's finding 4 asked to rewrite. It was put before the review's finding 1 (the measure dependence) was in front of him.
- **His answer was given to a question whose wording holds only on the adding surface's measure.** On the told-apart measure, the fold's own law creates hidden information in continuous time, and also under steps that move each direction separately (the recheck's probe: 24 of 24 cases; RESULTS finding 1). So on that measure the requirement as worded would rule out every law tried. Whether his answer stands once the measure question is settled is for him, and when that question is put he is told this.
- **Whose laws it binds.** He was told "It wouldn't change the theory text". So it binds only how laws are written in the records, which are agents' encodings: the records' step that moves everything at once (`DriftDiffusion.flowStep`) is not to be used where hidden information is measured on the adding surface. A requirement on applications' step-by-step laws would add a condition to the approved "each application chooses continuous or step-by-step", which is theory text, and nothing of the kind is done here.
- The agent's earlier gloss, "the stepping itself adds no hidden structure", is a relative condition, not the absolute one he was asked about, and it does not stand in for his words.

## Will's second answer, recorded as a click

Asked by this session, in the box under its message: "Does the surface add up what arrives by the two arms?" The two buttons offered were "Yes, it adds them" and "No, keeps them apart".

Will, 2026-11-13 UTC: "Yes, it adds them". This is exactly the label of the first button, so it is recorded as a click; the session cannot tell a click from typed text identical to the label.

The message shown with it gave the corrected wording of question 1 below:
- what hangs on the answer holds in one flat slice, with half cells and length-only rates;
- round the centre line it is not shown;
- a third possibility, keeping both amounts unordered, has not been worked;
- the pick was stated as a preference, not a deduction;
- that his stepping answer rests on this question ("Your "yes" holds only if the surface adds up what arrives."; "If you decide it keeps them apart, the rule would need rewording, and that's yours to judge."). This was in the session's message correcting question 1, sent before the click.

The round-the-axis run (finding 7) came after the click, so he had not been shown it when he clicked.

**What follows, agent-written.** It is recorded here and in the tracker only. The records C-069 to C-075 state both cases side by side, and carrying the answer into them, any ledger row, and whether it becomes a ruling are for the lead and Will. Read with his first answer:
- **His stepping answer is consistent with this answer in one vertical slice.** On the adding surface's measure, a medium the same in every direction in continuous time cannot raise hidden information there. That holds with half cells and rates depending only on link length; the Lean is `ArrowRate.arrow_cone_antitoneOn` with one profile, the profile coming from the premise encoded in `FoldCondition.rateRatio`.
- **Round the axis it fails.** The same medium creates hidden information even at 45° and leaves some at rest (finding 7, `falsifier/t3d_ring.out`). So whether his stepping answer stands as worded depends on question 1a, and he is told this when 1a is put. Whether either answer becomes a ruling is for him and the lead.
- **The measure.** The records attach the unfolding's shared information to a surface that adds at an even split (C-069 item 5, C-072 item 6, C-057). That attachment is the records' encoding, not his word.
- **The told-apart results stay mathematics** about a surface this answer does not choose. That covers out-and-back as an information projection (T5) and the told-apart measure's rise (finding 1).

## Will's pasted rulings (2026-11-13 UTC), recorded as a paste

**How it reached the session.** The message was pasted, with nothing typed around it. It came with an attached file, `~/Downloads/Product-Projection Dynamics and Cone-Shadow Audit.md` (sha256 `615589c6e50e89e8280544bf8d6695ce43a277881da75afd62e54e6d299b375f`), which is an outside assistant's literature audit; it is not copied into the repository. The session cannot tell his wording from a draft, so the text below is recorded as a paste, not as typed words. Quoted whole:

> Clicking "All the way round". This is the correct physical result. The 45° mirror preserves 2D lengths but not 3D volume (since outer rings hold more phase space). The fact that the 3D geometry itself breaks the idealized flat-slice symmetry and creates hidden information perfectly aligns with the principle that the geometry should do the work, not ad-hoc rules.
>
> With Gate 1's review applied, here is the final block of rulings to close your remaining questions, backed by a just-completed Perplexity primary-source audit:
>
> 1. The Perplexity audit completely validates your Lean proofs. It also explicitly confirms that linking the relative-entropy product projection to the inside-outside mirror reflection (fixing the boundary at 45°) is a genuine, unpublished novelty in symmetric-cone literature.
> 2. Gate 0 (Step vs. Continuous): I rule that the fundamental axiomatic law must be continuous-time. Per Guo et al. (2014) and Wolf & Cirac (2008), synchronous discrete steps artificially manufacture correlation from product states, and alternating steps introduce chirality. Discrete steps are strictly numerical approximations.
> 3. The Apex "State vs. Test": There is no contradiction. The apex diag(0,0,1) (100% Neither) is the vacuum state of the Is/Isn't question. The activation parameter L1 ∈ {0, 1} governs this:
>    - When L1 = 0 (system inactive), the state drops to the vacuum apex (zero polar capacity).
>    - When L1 = 1 (system active), the apex serves as the SO(2)-invariant gauge origin / reference A from which departure is measured.
> 4. Material/Constitutive Meaning: We adopt modal reachability (interactive distinguishability). At the material base, system interactions can distinguish Is from Isn't. At the constitutive apex, no internal interaction can tell them apart. It is NOT paraconsistent "is and isn't at once".
>
> Summarize these rulings, finalize all bookkeeping for the 5 Lean modules, and output the concise, hash-pinned hand-off message for the Head session.

### What the session found on checking the paste (agent-written)

None of this changes the approved text. Each finding is put to Will, or passed to the Head, one at a time.

- **Question 1a (count round the axis): consistent.** The answer "All the way round" names the first button's label. It is consistent with the session's pick and with the ring run (finding 7). On this answer, and on the adding measure, his first answer ("going with your "yes"") does not hold as worded round the axis: a medium the same in every direction creates hidden information there by the geometry alone. The paste itself welcomes that consequence.

- **Item 1 overstates what the audit says.**
  - The audit is a literature search. It does not and cannot check this pass's Lean; the Lean stands on the kernel and the independent reviews.
  - On the link between relative-entropy projection and inside-outside reflection, the audit's verdict is "Treated Separately (Open Gap)". It says "Any proposed correspondence between the two would be a novel construction not present in published literature". It also notes that the two maps are of different kinds: a projection that, done twice, is the same as done once, against a reflection that, done twice, is the identity.
  - This pass's construction measures hidden information after unfolding through the mirror. That is such a correspondence, so it is "absent from the literature the audit searched", which is weaker than "confirmed novelty". The scout's "a corollary, not a result" was said only of a narrower packaging (finding 11); whether this correspondence is new is not settled. *(Sentence replaced 2026-11-13, agent-written, tracker #211, review N2.)* Whether it is new needs a full-text check.
  - The audit also confirms two points as published prior art:
    - the dual of K_c is K_{1/c} (Zhou and Chen 2013), so T6(c) is known mathematics;
    - the classification of product-preserving channels (Guo, Bai, Du and Li 2014), which supports item 2's first half.
  - **New caveat from the audit, not in the earlier findings.** The standard qutrit shadow under the full 3×3 Hilbert–Schmidt inner product is a 30° cone, self-dual about the maximally mixed state, not about the apex. The 45° cone of T6 arises with the inner product of the 2×2 is/isn't block alone. This is the coordinate choice that the review called "by construction". So the statement "the cone is exactly the shadow of three-outcome tables" holds at 45° only with that block inner product. This is the same point as `dualW_K`'s dependence on the pairing.

- **Item 2 replaces approved text, and one clause in it is wrong for this case.**
  - The approved text says: "The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step." (`CURRENT-POSITION.md` line 33, S46). "The fundamental axiomatic law must be continuous-time" replaces the second half of that sentence. That is a change to the theory text, which needs a change record and his word that S46's clause is replaced. When he was asked the stepping question, he was told "It wouldn't change the theory text"; this ruling now does.
  - The clause "alternating steps introduce chirality" does not hold here. Steps that move each direction separately act on separate coordinates, so the two orders give the same map, which is exactly a product of the two one-walker maps. On the adding measure, that map creates no hidden information (`HiddenInformation.cone_sweep_le`), and it has no handedness. The rest of the item agrees with the Lean: the all-at-once step creates hidden information (`cone_step_creates`), and continuous time does not in one flat slice (`ArrowRate.arrow_cone_antitoneOn`).

- **Item 3 conflicts with three approved points.**
  - **L1 is not activation.** The approved text says "L1 concerns whether that axiom is operative with respect to the mapped space", and "activation is what L2 is measuring" (W-019).
  - **L1 = 0 does not move anything.** The approved text says that when the axiom is not operative "the model turns it off rather than modifying it to preserve the mapping", and the State Law reports "Inoperative" with no number. "The state drops to the vacuum apex" when L1 = 0 would give L1 an effect on where things sit. That is new, and it is not in the text.
  - **The apex is reserved for A, and no cell sits level with A** (S49 review item 3; W-020: "In theory, sliding straight out would constitute another A altogether"). Expression dropping to the apex would put something at A's place.
  - The first sentence, that the apex table diag(0,0,1) is the vacuum of the is/isn't question, agrees with `ConeStateSpace.apex_fibre`. It also agrees with the audit's reading: one point that is at once an extremal table, the zero-response point for every is/isn't test, and the rotation-invariant origin. "The reference A from which departure is measured" sits with his "We can use distance from A as the way to measure" (W-022); departure itself is still measured from the surface (W-023).
  - The item needs his word on whether it means L1 or L2, and on whether L1 = 0 moves anything.

- **Item 4 is consistent with the session's earlier reading.** It reads both answers as reachable (the material base) or neither (the constitutive apex), not as a contradiction. Earlier he typed "i mean that "facts" in themselves are perhaps in a superposition". Modal reachability and superposition can sit together: distinguishable by interaction at the base, superposed until then. It is recorded as given; nothing is applied.

## Will's follow-up (2026-11-13 UTC), recorded as a paste

He answered the session's note on the two conflicts with a second message, again pasted with nothing typed around it. Quoted whole:

> Good catch on both conflicts.
>
> For Ruling 3: Yes, L2 is the operative status, and nothing moves to the apex. L1=0 simply turns the model off without modifying state, preserving the apex exclusively for A.
>
> For Ruling 2: Keep the approved theory text intact ("each application chooses continuous or step-by-step"). Instead of changing the law, record the continuous-time/synchronous-step distinction as a strict encoding constraint for applications: step-by-step implementations must use commutative alternating steps (as proved in `cone_sweep_le`) rather than synchronous all-at-once steps to avoid manufacturing correlation.
>
> Commit the work on your branch and output the final hand-off block for the Head session.

### How it resolves the two conflicts (agent-written)

**Ruling 3 is resolved on substance.**
- Nothing moves to the apex.
- L1 = 0 turns the model off without modifying anything.
- The apex stays reserved for A.

Those three points agree with the approved text. One wording slip remains: "L2 is the operative status". The approved definitions stand unchanged: "L1 concerns whether that axiom is operative", and "activation is what L2 is measuring" (W-019). What is left of ruling 3, read with the first paste's first sentence, is this:
- the apex table diag(0, 0, 1), all the weight on "neither", is the vacuum of the is/isn't question (`ConeStateSpace.apex_fibre`);
- the apex is A's reference, from which the measuring frame is taken (W-022, W-023). Departure itself is still measured from the surface.

**Ruling 2 is resolved: the approved text is kept, and S46 stands as written.** Recorded as given, as an encoding constraint for applications:

> **Encoding constraint (Will, pasted, 2026-11-13 UTC).** A step-by-step implementation moves the two directions in alternating steps, one after the other. These steps commute, and together they give exactly a product of the two one-direction maps. It does not use synchronous all-at-once steps, which manufacture correlation (`HiddenInformation.cone_step_creates`).

Its proved scope, so that nobody reads more into it:
- `cone_sweep_le` shows that alternating steps do not raise hidden information on the adding surface's measure, under C-072 item 5's conditions (half cells, one profile on both kinds of link), in one flat slice.
- Round the axis, the cone's own geometry creates hidden information even in continuous time (finding 7). The constraint keeps the stepping from adding to that; it does not remove it.
- Where the constraint is written into the records (for example among the encoding choices), and the ledger row, are for the Head and Will. Nothing is written into RULES.md or the approved text here.

**On whose word the commit was made.** The commit on this branch was made on this paste's direction, "Commit the work on your branch".

## Findings first

1. **The arrow depends on which measure of hidden information is used.** There are two measures.
   - **Adding surface's measure:** the shared information of the unfolded pair. It is what a surface that adds the two arms' arrivals at an even split cannot see (C-069 item 5; C-072 item 6; checked by the falsifier's f1).
   - **Told-apart surface's measure:** C-074's divergence to out-and-back. It is what a surface that tells the two arms apart cannot see.

   Under C-072 item 5's own law, in continuous time, the told-apart measure does not only fall:
   - it rises from its own products (10 of 10);
   - it rose in 41 of 60 random runs (largest rise 8.9·10⁻³);
   - it is positive at rest (2.5·10⁻⁴ to 1.9·10⁻²) (`falsifier/f3_t2_broken.out`).

   **The arrow of finding 3 holds for the adding surface's measure only.** Whether arrivals add was Will's open item, and these results were derived without choosing a case. Will has since answered by a click, "Yes, it adds them" (section above); whether the click becomes a ruling is for him and the lead.

2. **The gate fired, on the records' own discrete step.** Under C-072 item 5's conditions (half cells on the surface, one rate profile on both kinds of link), the records' step `flowStep τ (halfRate p q)` moves everything at once, and it creates hidden information on the adding surface's measure. From any folded product not at rest, one step of any size τ ≠ 0 at which the next pattern is positive makes it positive (Lean: `HiddenInformation.cone_step_creates`, `records_step_creates`). This happens even where every entry of the step table is nonnegative.
   - **Exact instance** (`two_cell_instance`): two cells, rates one, τ = 1/10. The unfolded square goes from (1, 2 / 2, 4) to (6/5, 21/10 / 21/10, 18/5), whose determinant is −9/100.
   - **This was derivable in advance** from `RectangleSplit.flowStep_rect_prod`, already in the records: one all-at-once step of a product is the product of the one-line steps, minus τ² times the product of the rates of change. So the falsifier's counts (a rise in 66, 75 and 77 of 186 runs at three step sizes) confirm a formula; they are not independent evidence.
   - **What is new in Lean** is the strictness, and the transfer to the cone.
   - **The cause** (falsifier, re-verified). On the square the step is ½(K ⊗ I) + ½(I ⊗ K) with K = I + 2τG. That is a mixture of two product channels, not a product channel. The rise per step is about ½τ⁴(Σδ²/m′)².

   Per the brief, Gate 1 was not started. Will has since answered (section above).

3. **The arrow, for the adding surface's measure.** Hidden information is never raised by separate stochastic maps on the two arms. The Lean is the discrete form: `sharedInfo_push_le`, `sharedInfo_antitone`, and `cone_sweep_le` for the square's two half-steps pulled back to the cone (through `fold_surj_symm`), which no record defines as a law on the cone. The continuous-time and rate forms follow classically: the exponential of G⊗I + I⊗G is the product of the two exponentials, each stochastic for nonnegative off-diagonal rates. **At Gate 0 these were checked in floats only. At Gate 1 the rate form, and the continuous-time form for any curve that obeys the cone's rate and stays positive on an interval, were proved in Lean (`ArrowRate.arrow_cone_le`, `arrow_cone_antitoneOn`; see the Gate 1 section below). That such a curve exists is assumed. The Lean route is the derivative; the product-of-exponentials step is still not formalised.** The falsifier found:
   - under exp(tM), 186 runs, largest rise 8·10⁻³⁰;
   - along the rate `netFlow halfRate`, the derivative ≤ 0 at all 252 starts.

   Given item 5 with nonnegative rates, this follows from the data-processing inequality. It is what the fold makes available, not a discovery about the cone.
4. **The mirror, in the code's own terms (T3). This is bookkeeping, not meaning.**
   - **Index arithmetic** (`swap_region`): the swap carries the index triangle {j ≤ i} onto {i ≤ j}.
   - **Holds by `rfl` after `landing_radii`** (`ConeMirror.landing_cells`): a place's down cell and across cell are its radius cell and depth cell.
   - **Continuum** (`mirror_outside`): the mirror carries the part of the outside of the cone where both arms land (radius at most one, height in [0, 1]) onto the inside. That part is less than all of `Place.Outside`.
   - **The fold's other half** (`fold_inside`, `fold_mirror_half`, `fold_swap`): the unfold of C-072 item 5 puts the mirror image of the pattern on the inside. These follow from `TheWall.fold` being defined through a symmetric map, and reading {i ≤ j} as "the inside of the cone" is a choice of coordinates.
   - **The mirror point** is the fourth corner of the rectangle a place makes with its two landings. That map preserves distances only at 45° (`cornerMap_isometry_iff`).
5. **The cone is exactly the shadow of the tables of a three-outcome system (T6).** The positive semidefinite, trace-one real 3×3 tables of a system with outcomes is, isn't and neither land exactly on `Obelisk.cone` (`ConeStateSpace.image_states`). This holds *by construction*: the coordinates were chosen so that the 2×2 condition becomes "distance from the axis ≤ 1 − height". PRIOR-ART statement 6 calls it a definition, not a result.
   - Pure tables land on the surface, but so do some mixed ones (`mixed_on_surface`).
   - The map forgets two entries (`toPt_not_injective`).
   - Only the table "certainly neither" lands on the apex (`apex_fibre`).
   - The cone is its own dual exactly at 45°, with the pairing that measures height and horizontal distance in one unit (`dual_K_eq_self_iff`). Weighting depth by c moves it to slope √c (`dualW_K`).
   - A point with height in [0, 1] is in the cone exactly when its is/isn't block is positive semidefinite (`mem_cone_iff_block_nonneg`). The block's trace is 1 − h, so it is a table up to that weight, and its smallest eigenvalue is minus half the departure (`place_isLeast`).
6. **Out-and-back is the relative-entropy projection onto products (T5), on the told-apart measure.**
   - Pythagorean identity on the records' own objects (`HiddenInformation.pythagoras`).
   - The maximum-entropy dual reading (`maxent_outBack`).
   - Zero exactly on products (`relEnt_outBack_eq_zero_iff`).
   - Correction to the brief: "nearest among all positive products" is false as worded (`plain_not_min`). It holds at a fixed total (`proj_le_same_total`) and with the generalised divergence (`projG_le`).
   - This is classical: Csiszár's projection and the quasi-independence fit, applied.
7. **One condition behind the 45° (T4; `T4.md`, `t4_checks.out`).** Four conditions are measured in one metric, with depth weighted by c:
   - the cone is its own dual;
   - the two cast arms are equal;
   - the arm-swapping mirror preserves distances;
   - a medium whose link rates depend only on link length gives both kinds of link one profile.

   All four hold together exactly at slope √c, so at 45° in the metric in which height and horizontal distance share a unit. That shared metric is the non-trivial content. Within a family with one free slope, conditions that each hold at k = 1 would be "one condition" trivially. Candidate statement, with its limits:

   > In one vertical slice, with surface places counted as half cells, for a law in continuous time whose rate on a link depends only on the link's length in the one-unit metric (no field, or one that is the same under the mirror), the two kinds of link carry one profile, and so the fold's condition holds, exactly at 45°. At any other slope, hidden correlation between distance from the axis and depth below A, measured as the unfolding's shared information, is created at second order from folded products.

   The isotropic case was run (`falsifier/t4_isotropic.out`): the second-order coefficient is zero at 45° and positive at every other slope tried, n = 3 to 6. **Per vertical slice only.** Round the axis, a medium that is the same in every direction does not meet the fold's condition even at 45°. This was the review's hand derivation; it was run after Will's second answer (`falsifier/t3d_ring.py`, `t3d_ring_density.py`, with outputs). The setting: patterns the same all round the axis, amounts on rings, and radial links carrying the ring factor r_{i+½}/r_i forward and r_{i+½}/r_{i+1} back.
- **Counted by amount:** hidden information is created from every folded product tried (κ from 0.07 to 2.7, n = 3 to 8) and stays at rest. The exact resting values are about 0.025 to 0.029 (the reviewer's: 0.0290, 0.0271, 0.0260, 0.0254, 0.0247 for n = 3, 4, 5, 6, 8; the script reads t = 10, which is not yet rest for n ≥ 6). The one-profile control stays at zero.
- **Counted by density** (amount divided by ring volume), as a diagnostic: the resting state carries none, which holds by construction since rest is a uniform density. But hidden information still rises along the way (largest rise 6·10⁻⁴ to 1.7·10⁻³).

The resting state is an exactly uniform density (reviewer's check, n = 3 to 8). One discretisation choice should be stated: a surface half cell's ring volume is taken at the cell-centre radius. A surface that adds arriving amounts reads amounts, so after the click the amounts count is the one that bears on his answer.

So round the axis the arrow is not monotone on either count (amounts or densities), both on the adding surface's measure. The root, agent-written: the mirror that swaps radius and depth keeps the cone's shape and lengths, but not its volume round the axis (r·dr·dD is not symmetric under r ↔ D). The mirror is a symmetry of the vertical slice, not of the round cone's room. This bears on the counting question the formal statement leaves open (flat slice or round the axis).
8. **Where hidden information is created when the fold fails (T2).** From exact products it grows as κt² under every broken law tried: different profiles on the two kinds of link; whole cells on the surface; both. On both measures:
   - **First order:** the creation sits at every wall square and no deeper square, which is C-072 item 3, re-verified exactly. With a measure that weights the surface differently from the law, it reaches one row further in.
   - **At rest, whole cells:** the resting state itself carries hidden correlation; the unfolding's shared information tends to 1.9·10⁻³ to 5.1·10⁻².
   - **At rest, half cells with one profile (the fold's law):** on the adding surface's measure, it does not.
   - **At rest, half cells with two profiles:** it does (2.9·10⁻² to 0.43).
9. **The two measures are tied by an exact split.** H_unf = KL(v‖v*) + KL(v*‖folded product), exact to 9·10⁻¹⁶. A uniform pattern has the told-apart measure zero and the adding measure 0.04 to 0.06. The mirror makes the diagonal half cells a matter of geometry (`ConeMirror.tri_swap_add`: a cell's outside share plus its mirror's share is one). That is why the unfolding's measure is the one with the geometric weights. It is not a choice between the two, which stays with Will's open item (finding 1).
10. **The decay rate.** In continuous time the late rate of the adding measure is 2·min{λ_a + λ_b : d_ab ≠ 0}. For generic starts that is exactly four times the one-walker gap (144 runs predict 4.0000; fits 3.92 to 4.20). It is larger for starts with the cells' mirror symmetry. This is a spectral corollary of two independent copies (PRIOR-ART statement 1), and it is generic, not universal.
11. **Prior art** (skyfire, abstracts only). None of the eight underlying statements is new as mathematics. The scout judged the packaging of the first one, the unseen sector's shared information never rising and decaying at four times the gap, to be "a corollary, not a result"; that judgment is about that packaging only. Whether the wider bridge has anything new (reading the records' landing, out-and-back and fold as information projection on the mirror-paired cone) is not settled. Settling it needs a full-text search, which needs paper downloads and so Will's word.

## What is proved, where

| Module (worktree, untracked) | Main theorems | Compile | Axioms |
|---|---|---|---|
| `theory/proofs/lean/Obelisk/HiddenInformation.lean` | 25 | exit 0; rechecked by this session and by the reviewer | standard three only |
| `theory/proofs/lean/Obelisk/ConeStateSpace.lean` | 35 | exit 0; rechecked twice | standard three only |
| `theory/proofs/lean/Obelisk/ConeMirror.lean` | 47 | exit 0; rechecked twice | standard three only (some none) |
| `theory/proofs/lean/Obelisk/ArrowRate.lean` (Gate 1) | 35 (22 printed) | exit 0; rechecked by the session and the reviewer | standard three only |
| `theory/proofs/lean/Obelisk/FoldCondition.lean` (Gate 1) | 47 (31 printed) | exit 0; rechecked by the session and the reviewer | standard three only |

Check files in `theory/proofs/lean/check/` for all five modules were made by an environment scan (91, 79, 89, 68 and 116 declarations). The reviewer's own scan matches each name set exactly.

Compiled standalone against the main checkout's existing build (command in `brief.md`). Nothing was built or written there.

Not done (for the bookkeeping lead; exact lines in `GATE1-A-NOTES.md`):
- `reproduce.sh` steps;
- proof-checker registration;
- claim-map entries;
- `lake build`.

Keep `falsifier/__pycache__/` out of any commit.

All three are needed before anything could go to `main`.

*Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211; review N3):* since done. The `reproduce.sh` steps, the proof-checker registration and the claim-map entries are in `c9de341e`; the five modules were built and their axiom reports run in the full `reproduce.sh` at `2b8f299a` (`records/runs/20261113-head-integration/reproduce.log`). The table head's "(worktree, untracked)" and the Gate 1 check-files paragraph below are of the time of writing.

Notes per module are in `T1-T5-NOTES.md` and `T3-T6-NOTES.md`. The falsifier's record is `falsifier/FALSIFIER.md`, with scripts and outputs f1 to f5 (68 exact encoding checks pass) and the isotropic check `t4_isotropic.py`. Prior art is in `PRIOR-ART.md`, T4 in `T4.md` with `t4_checks.py`, and the review in `review.md`.

## What this does not establish

- Nothing about any real system; no data was opened.
- Which way arrivals go. T1, T2 and T4 use the adding surface's measure, and T5 uses the told-apart one; the results were derived without choosing a case. Will has since answered by a click, "Yes, it adds them"; whether the click becomes a ruling is for him and the lead.
- That the cone *is* a space of states: T6 shows it is exactly the shadow of one, by construction of the coordinates. That is a fact about the shape, not a reading of the theory.
- Why the cone is at 45°: T4 says what else holds exactly when it is, in the one-unit metric.
- That curves obeying the cone's rate exist and stay positive (a hypothesis of `arrow_cone_antitoneOn`), and the product-of-exponentials step: neither is in Lean.
- Anything round the axis beyond the ring run of finding 7.

## Questions for Will, in order

One at a time, each with the session's pick first, in plain words, and with his own words or the approved text wherever they bear on it. Question 1 was put to him on 2026-11-13 UTC in an earlier wording: it gave the consequence without the flat-slice conditions, and offered the pick's reason as if it were a deduction. The wording below corrects both, and is what he is told.

1. **How the surface takes in what arrives.** *Answered 2026-11-13 UTC by a click, "Yes, it adds them" (section above).*
   - *Pick, first: it adds up what arrives by the two arms.* This is a preference, not a deduction. Adding is the only one of the two readings under which the rule he agreed to holds as worded; if the surface keeps the arms apart, even continuous spreading creates hidden structure, and that rule would need rewording.
   - The question: every place outside the cone sends what it carries to the surface two ways, straight down and straight across. Does the surface add up what arrives, or keep track of which way each part came? He has left this open.
   - What hangs on it holds in one flat slice through the centre line, with surface places counted as half cells and spreading whose rates depend only on step length, run continuously or one direction at a time:
     - if the surface adds them, the spreading can only wash out the hidden link between how far something sits from the centre line and how deep it sits below the top point; it never creates it;
     - if it keeps them apart, the same spreading creates that link next to the surface, and some of it stays once everything has settled.
   - Round the centre line, in three dimensions, none of this is shown. A third possibility, keeping both amounts without knowing which arm brought which, has not been worked.
1a. **Counting round the centre line** (added after question 1 was answered and the round-the-axis check was run; put next). *Answered 2026-11-13 (added, agent-written, tracker #211):* W-098 (TC-041), all the way round the centre line, in the words he accepted. As this question told him, his stepping answer is then not shown on the theory's count; whether it stands as he gave it is his (TC-041, "What stays open").
   - *Pick, first: count round the centre line, because the cone is round.* The approved text says "the cone has unit height, base radius 1 and 45° sides". A flat slice is a simplification.
   - What hangs on it: in a flat slice, with spreading that is the same in every direction, the surface's blind spot can only shrink at 45°.
   - Round the centre line, rings further out hold more room. Even at 45°:
     - the blind spot grows for a while before it settles;
     - counted by amount, some of it stays at rest;
     - counted by how densely things sit, none stays at rest.
   - The agent-written records C-057 and C-059 list this as a choice the theory has not said. Which count does he mean: one flat slice through the centre line, or all the way round?
   - He is also told: on the adding measure his click picks, his stepping answer holds in a flat slice and not round the axis, so whether it stands as worded depends on this answer.
2. **The top point.**
   - *The picture, in plain words:* think of a fact as having three possible answers: is, isn't, and neither, where the question gets no grip. How much weight sits on "neither" gives a height. How the rest splits between is and isn't, and how the two mix, gives a place across. Every possible mix then lands inside or on the cone, exactly, with 45° sides and one top point.
   - *Pick, first: the top point is the case where all the weight is on "neither".* This needs nothing he ruled out.
   - He also said, typed in the exploratory session of 2026-11-12 (its transcript is not in the repository): "I think the constitutive end is just like there is no question or test. It is the test that projects itself onto the rest of the space, no?"
   - Taking the top point as the test itself would bring back, as a chance of a yes, the measure taken from the top point that he ruled out: "the angle test from A has no meaning. it does not belong in the theory." Which does he mean?
3. **What an expression is.**
   - *Pick, first: yes, it fits.*
   - His words: "i'm pretty sure that expression is still the word for what sits in the space. "cell" is the unit of space." The approved text: "A cell is located at a point outside the cone".
   - In the three-answer picture every possible mix sits inside or on the cone. A point outside is no possible mix: it lies outside by its departure, and the mix it would need has a weight below zero of half its departure.
   - So is what sits outside the cone what is expressed or claimed about a fact, rather than the fact's own mix? Does that fit his words, or does it change what "expression" means?
4. **Height.**
   - *Pick, first: it fits.*
   - The approved text: "Height is the continuum between materiality and constitutiveness" and "A is the constitutive end." On 11 November he asked why the vertical is "height" and "constitutive" at all.
   - In the three-answer picture, height is how much of the weight sits on "neither", that is, how little grip the question has, with the top point all "neither". Does that fit, or is it a new meaning?
5. **The two ways of mixing.**
   - *Pick, first: the same-sign and opposite-sign mixes only, which keeps the cone as it is.*
   - In the three-answer picture, is and isn't can mix with the same sign or with opposite signs, like two waves that reinforce or cancel. With only those, every possible mix lands exactly in this round cone.
   - If mixes can also carry the in-between phases that quantum physics uses (complex numbers), the picture needs one more direction: the shape becomes four-dimensional, and the cone is a slice of it. Which does he mean?
6. **The inside of the cone.**
   - *Pick, first: wait until question 3 is answered.*
   - His words on the inside: "that was only ever supposed to be a placeholder because i hadn't thought it through yet. the notion is that we could still map the surface even if we didn't yet have a theory of the interior."
   - The mirror that swaps the two arms pairs every place outside with one inside the cone. Should the inside be where the possible mixes of facts live?

## Gate 1: started by the session, and he can stop it

The session started Gate 1 on its own reading that his answer settled the question the gate raised. That reading is the session's, not his word; he has been told so, and that he can stop it. The parts running choose nothing about question 1, and each is stated on the adding surface's measure:

- the arrow in rate form, in Lean (its derivative along `netFlow halfRate` ≤ 0);
- at a folded product, the adding measure has zero first derivative and a second-order coefficient that vanishes at every folded product exactly when the two kinds of link carry one profile. On the told-apart measure the coefficient is positive even with one profile (f3);
- the general-metric form of T4, in Lean;
- check files from an environment scan.

Frozen test protocols for the predictions on synthetic worlds come after question 1.

### Gate 1 results (2026-11-13 UTC; reviewed by starscream, pass with changes, findings G1 to G7 in `review.md`, fixes applied)

Both modules were recompiled by the session: exit 0, no warnings, no gaps, and every axiom line within `propext`, `Classical.choice` and `Quot.sound`. Notes: `GATE1-A-NOTES.md`, `GATE1-B-NOTES.md`.

**The arrow in rate form and along curves** (`Obelisk/ArrowRate.lean`, 22 main theorems), on the adding surface's measure:
- Under C-072 item 5's conditions with nonnegative rates, the unfolding's shared information has rate of change ≤ 0 at every positive cone pattern (`arrow_cone_le`).
- Along any curve that obeys the cone's rate and stays positive on an interval, it never increases (`arrow_cone_antitoneOn`). That such a curve exists and stays positive is a hypothesis, not proved.
- The derivative is a genuine time derivative along curves (`hasDerivAt_sharedInfo`), not a formula alone. The rate form of data processing is written as an exact sum of link terms that are never positive (`rate_dpi`, `rate_dpi_identity`).
- At a positive pattern the derivative is zero in every direction exactly at products (`dShared_all_zero_iff`). The zero along the law at folded products (`arrow_cone_zero`) holds in every direction (`dShared_prod`), so the law plays no part in it: it is the classical fact that mutual information is stationary at independence.
- The real contrast with the gate's step is not the first derivative, which is zero along the step too (`FoldCondition.hasDerivAt_sharedInfo_step`). It is that, with one profile and from a folded product, continuous time keeps the adding measure at exactly zero. That follows from `arrow_cone_antitoneOn`, `HiddenInformation.sharedInfo_nonneg` and `sharedInfo_prod`; the reviewer composed it in scratch, and it is not yet in a module.
- This follows classically from the data-processing inequality. The Lean is new to the records, not to mathematics.

**The fold condition, exactly, and T4 in a general metric** (`Obelisk/FoldCondition.lean`, 31 main theorems):
- **T4 in a general metric.** In one vertical slice, the four conditions of `T4.md` are equivalent to each other and to slope² = depth weight (`four_conditions`; at unit weight, exactly 45°: `four_conditions_one`). The rate condition's two premises (length-only rates, no field or a mirror-symmetric one) are a definition (`rateRatio`), not derived. The general-weight form is the unit-weight statement carried over by rescaling depth, since each condition is stated in one metric.
- **At one profile** u (positive at every cell), the law's velocity at the folded product u ⊗ u is tangent to products on the unfolded square, which are the adding measure's zero set. It is tangent exactly when the difference between the two kinds of link carries zero net flow across every link at u (`tangent_iff_flux`).
- **At every profile** it is tangent exactly when the two kinds of link carry the same rates link by link (`tangent_all_iff`, with two explicit witness profiles). The "if" direction is C-072 item 5 (`TheWall.fold_netFlow`, through `vel_one_profile`); the new content is the "only if" and the flux form. The flux form is not a restatement of C-072 item 3.
- **The isotropic case with across rates s times down rates, s ≠ 1:** tangency fails at every folded product of a positive profile except where the profile is at rest for the one-line law, which is unique up to scale when the rates are positive (`isotropic_tangent_iff`, `kappa_isotropic_zero_iff`). The link from a slope other than 45° to s ≠ 1 is `rateRatio`, a definition.
- **At rest in that isotropic case**, the adding measure carries no hidden information (reviewer's probe: at most 2·10⁻²⁸ at s = ½, 2, 4, n = 3 to 5), while the told-apart measure is positive. Finding 8's resting value with two profiles holds for generic profiles, not for proportional ones.
- **The second-order coefficient κ** (defined as the falsifier's `kappa_H`) is ≥ 0, and it is zero exactly when the velocity is tangent (`kappa_nonneg`, `kappa_eq_zero_iff_tangent`, `kappa_all_zero_iff`).
- **Folded products are critical points** of the adding measure in every direction (`hasDerivAt_sharedInfo_prod`). This duplicates `ArrowRate.dShared_prod` and is the classical stationarity at independence.
- κ is the t² coefficient of the *normalised* measure; for the modules' unnormalised `sharedInfo` the coefficient is (Σu)²·κ. The zero set is the same.
- FoldCondition is new to the records: a computation on the records' own encoding (`TheWall.halfRate4`), not claimed new as mathematics.
- **Not reached in Lean:** that κ is literally the t² coefficient of the measure's growth from a folded product. This is checked in floats (relative differences of 2·10⁻⁶ and 9·10⁻⁶ at τ = 10⁻⁴), and an exact cross-check against `falsifier/cone_lib.py` for n = 2 to 6 found no failures.

**Check files** (`theory/proofs/lean/check/`): `HiddenInformationAxioms.lean` (91 declarations), `ConeStateSpaceAxioms.lean` (79), `ConeMirrorAxioms.lean` (89), `ArrowRateAxioms.lean` (68). Each was made by an environment scan. The method was validated by reproducing the repository's `check/TheWallAxioms.lean` exactly. `FoldConditionAxioms.lean` (116 declarations) by the same method, every line within the three standard axioms. Still for the bookkeeping lead: the `reproduce.sh` steps, the proof-checker registration and the claim-map counts (exact lines are in `GATE1-A-NOTES.md`), and `lake build`.

## Lapse on the web, tracker #212 (recorded 2026-11-13 13:03Z under the head's conduct rule of 2026-10-27)

*Agent-written 2026-11-13 by `skyfire` (Opus 5.5), subagent of the head session `b7231f99`, tracker #212.* Written here, outside the brief's "write only PRIOR-ART.md", because the standing conduct rule says every lapse is recorded in RESULTS.md as soon as it is noticed. What happened: to verify arXiv:2504.12487 I made two requests to arxiv.org, both with the user-agent `ClaudeCode-subagent/1.0 (Anthropic Claude Code agent; single metadata check, not a crawler)`. The first read `https://arxiv.org/robots.txt` (finished 13:02:07Z); it allows `/abs` and sets `Crawl-delay: 15` for all agents. The second read the one abstract page `https://arxiv.org/abs/2504.12487`, started at 13:02:18Z, about 11 seconds after the first: four seconds short of the crawl delay. Both returned 200; nothing else was requested, nothing was downloaded beyond those two pages, nothing was retried, no terms were accepted and nothing was signed into. No further request to arxiv.org is made in this task.
