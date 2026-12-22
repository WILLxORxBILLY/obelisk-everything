# State of the model, 2026-11-08

Agent-written. First written at the 21:35 CST freeze; rewritten whole at 22:40 to 23:15 CST on Billy's order "i don't trust you. go back and verify before i do any sort of handoff" (Raphael Rooms, 22:11 CST), resolving the four verification reports (§9). It says what Billy's cone model is now. Model folders and test bodies were read, never edited; only read-only scripts were run.

**Paths** are relative to `/Users/wrm/Developer/billy/` unless absolute; `zip:` paths are inside `/Users/wrm/Downloads/obelisk-theory-main.zip`. Short names:
- THE-SPACE = notes/cone-model/THE-SPACE.md (version 8); PLANE = notes/cone-model/PROOF-HORIZONTAL-PLANE.md; DYNAMICS = notes/cone-model/PROOF-DYNAMICS.md; FORMAL-MODEL = notes/cone-model/FORMAL-MODEL.md; CLOCKS = notes/ontology-handoff-20261107/RECONCILIATION-TWO-CLOCKS-20261108.md; PREREG = notes/cone-model/generalization/PREREGISTRATION.md.
- test_space, test_plane, test_dynamics, test_asymptote = the files of those names in notes/cone-model/py/.
- SURVEY = notes/cone-model/survey-20261108/SYNTHESIS.md; P2, P3 = notes/cone-model/survey-20261108/pass2-standing/SYNTHESIS.md, notes/cone-model/survey-20261108/pass3-primitives/SYNTHESIS.md.
- V1 to V4 = the four reports in handoffs/obelisk-handoff-20261108/verification/.

**Times.** Billy's words are quoted verbatim from the transcripts, in CST (UTC−6). Sessions: Three-axis (transcript f489dab1), Raphael Rooms (cf9ac02c), fork (bf9d51e7). A time without a date is 2026-11-08.

**Tags, one per claim:**
- **[RULED]** Billy's own words decide the claim; quoted, with time. A question, a rebuke, a shrug, or assent to something later superseded rules nothing.
- **[AGENT-READING]** an agent's interpretation of his words, which are quoted.
- **[DECLARED]** a convention, premise, page or build an agent chose.
- **[PROVED]** a proof in the named file and a named test whose body checks the claim.
- **[PROVED-UNTESTED]** a proof exists; no test checks it.
- **[PROVED-PARTIAL]** a proof exists, but the test checks less than the claim or the proof rests on a caveated step; both are stated.
- **[TESTED-SUPPORTED] / [TESTED-NOT-SUPPORTED] / [EXPLORATORY]** data results, with run, sizes and numbers checked against the result files.
- **[INTERPRETATION]** an agent's reading of a theorem.
- **[OPEN]** not settled.

## 1. The space (THE-SPACE, version 8)

- [AGENT-READING] One local system first. Billy, 17:07 (Three-axis): "The million dollar question. My hope has been that we can figure out the local model first before considering a world of many local models". A hope; THE-SPACE quotes only "figure out the local model first".
- [RULED] The standard: "what is not open for discussion is a mapping of the space that does not actually jive with the model" (16:35, Three-axis).

**Axes.**
- [RULED] y is how much else rests on the fact, so it cannot be tested from inside. Billy, 17:07, to "Is the vertical axis "how much else rests on this"?": "Yes precisely".
- [DECLARED] Its measure: the share of the system's facts that would become undefined, not false, if the fact failed, from material (−1) to constitutive (+1). P3's proposal, not his wording.
- [DECLARED] x and z are the compass of the exchange loop: outer E, input S, inner I, output O (Markov blanket, PLANE P1); shares p summing to 1 (P2); x = p_E − p_I, z = p_O − p_S; poles outer 0°, output 90°, inner 180°, input 270°. THE-SPACE tags it [S]. The only words on record are "Okay prove it then" (17:35), after the box asked "Is the horizontal plane the compass of the system's exchange loop, with A as its balance?". An order to prove is not assent.
- [PROVED] No quality that never increases downstream can centre A (PLANE Prop. 1; test_plane test_monotone_quality_puts_A_at_a_pole checks 200 random presupposition orders).
- [AGENT-READING] Firmness retired as x. Billy, 17:07, to "Should A sit in the middle of firmness and joint-ness, or wherever its own coordinates put it?": "A is the apex. So if the y axis is measuring firmness then the other two axes should not co move with firmness". The sentence is conditional; retiring the axis is the agent's step.
- [DECLARED] "Who bears it" retired as z, and "separable to joint" not adopted: to that question he answered "Idk" (17:07). Mind-dependence, the old y, is a label only.

**A.**
- [RULED] A is at the top and at the centre of the other two axes. Billy, 2026-11-07 16:46 (Raphael Rooms): "down. A is maximally constitutive and at the center of the other two axes" (when x and z were firmness and bearer); 17:07: "A is the apex".
- [PROVED-UNTESTED] y(A) = 1 because every fact presupposes A (P3 §1, item 2, listed as "to be re-checked before the model uses them").
- [PROVED] A's lean is 0: A, defined by the loop's structure (PLANE P3), is fixed by the half-turn, whose only fixed point is the centre (PLANE Thm 3; test_plane test_A_is_at_the_centre checks 300 half-turn-invariant share vectors).
- [OPEN] If A is a stored setpoint inside the system, Theorem 3 fails (PLANE, last section).
- [DECLARED] D = 1 − y is depth; (X, Z) = (x, z) the lean, of size ρ and direction θ.

**Reach.**
- [RULED] The light-cone reading. Billy, 16:12 (Three-axis), to "Take the light-cone reading as the model?": "Yes, take it". Its proposal said it replaces his "the outside of the cone is the hyperbolic space".
- [RULED] "and the ontology is determined downstream of the axiom." (15:10, Three-axis).
- [DECLARED] Reach as an inequality: if g is downstream of f, D_g − D_f ≥ (1/c)·|(X_g − X_f, Z_g − Z_f)|. THE-SPACE tags it [S]; the inequality and c are the agent's formalisation.
- [PROVED-UNTESTED] The vertical half: what rests on f sits no higher than f (P3 §1, item 1, same caveat).
- [PROVED-PARTIAL] The horizontal half: with a per-step lean bound c in every direction (PLANE P4), a fact k steps below A leans at most ck (PLANE Lemma 4, Thm 5). Checked: test_plane test_lean_is_one_lipschitz (Lemma 4, 2,000 cases); test_space test_reach_puts_downstream_facts_inside (chains of round-bounded steps end inside the cone). Not checked: test_plane test_reach_shape_under_bounded_transfer, cited for this claim before, checks the excluded square (corners 2c at the poles, √2·c at the links), not the disc. No test checks Theorem 5's disc directly.
- [AGENT-READING] The cone is round. PLANE P4 calls it "already ruled", citing Billy, 2026-09-30: "okay what i had in my head is that it is a perfect right cone, where the two acute angles are each 45 degrees" (zip:theory/sources/geometry-20260930/seal.md, under "Founder rulings, verbatim: None"), and "yeah that sounds right, this is consistent with relativity in timespace" (16:45, assent to a version 7 account with x as firmness and z as bearer). Asked "Which limit fits: content moving between parts of the loop, each axis separately, or one round limit?", he answered "If you proved it why are you still asking questions?" (17:40). He did not pick a shape; PLANE's last section says the shape "is a premise to choose".
- [PROVED] The two squares are recorded (PLANE Remark 6; test_plane test_per_axis_budget_gives_corners_at_the_links and test_reach_shape_under_bounded_transfer). Their exclusion rests on the round-cone reading; Remark 6 mislabels one square "(P4)".

**c, the metric and Obelisk's 45°.**
- [DECLARED] c = 1/2 in drawn units (cone meets the floor in the inscribed circle); theorems hold for any c > 0 (test_space test_cone_fits_the_cube).
- [DECLARED] Metric coordinates X′ = X/c, Z′ = Z/c, ⟨u, v⟩ = −D_u D_v + X′_u X′_v + Z′_u Z′_v. Reach becomes the Minkowski cone of slope 1. Here the 45° is a unit declaration (FORMAL-MODEL §13: "S10's round 45° cone is declared by the ruling, not read off the axes"). THE-SPACE's "the 45° of Obelisk (S8)" cites the wrong key: S8 is an unrelated staging ruling (V3 A19).
- [RULED] A proof exists in Obelisk. Billy, 20:27 (fork): "the 45 degrees part was painstakingly proven in legacy obelisk". His words verify that the proof exists.
- What the zip's Lean proves: `aperture_selfDual_iff` (zip:theory/proofs/lean/Obelisk/Aperture.lean), for s > 0, the full round cone {‖q.1‖ ≤ s·q.2} equals its dual under the Euclidean pairing iff s = 1. So the slope-1 round cone is the only self-dual round cone under that pairing, height and radius in one unit. The same theorem is `Interior.selfDual_iff` (zip:theory/proofs/lean/Obelisk/Interior.lean), with an approved copy, `Consequences.selfDual_only_slope_one` (zip:theory/proofs/lean/Obelisk/Consequences.lean), put into the approved Lean project by W-012; `aperture` is a W-073 copy, "proved under their stated assumptions, but not adopted".
- [OPEN] What the 45° means. The zip's approved text: "The meaning of the 45° angles stays OPEN. `restingInterior_iff` and `mirror_iff` show the 45° cone is its own dual interior only under the ruled pairing, which moves the question rather than answering it." (zip:theory/formalization/RULES.md §E4, line 157; CL-177 in zip:theory/CLAIMS.jsonl). Both stand: the proof exists, its meaning is open.
- [OPEN] The bridge to this model's Lorentzian form. `lpair_eq_pair_reflectA` (zip:theory/proofs/lean/Obelisk/WeekFacts.lean) is proved but labelled "candidate reading ... Not adopted", and zip:theory/current.md lists the correspondence under "Current research proposals, not adopted theory". The numerical identity (20,000 of 20,000) matches THE-SPACE's form only after rescaling to unit depth and c = 1, and standing is undefined on the surface and at A (V3 B4 to B6).

**Regions and levels.**
- [DECLARED] K = {D ≥ ρ/c}: inside ⟨p,p⟩ < 0; surface = 0, the ideal; outside > 0, unreachable from A (Def. 2.1).
- [RULED] Facts sit inside. Billy, 14:06 (Three-axis), to "Should I rework version 3 this way, so facts sit inside and their projected expressions sit on or outside the cone?": "yes. where the outside of the cone is the hyperbolic space". The second clause was replaced at 16:12.
- [PROVED] Every fact downstream of A is in K (Thm 2.2; test_space test_reach_puts_downstream_facts_inside, 500 chains).
- [PROVED-UNTESTED] Inside is necessary, not sufficient, for following from A (Cor. 2.3, from FORMAL-MODEL Lemma 2; see §4).
- [PROVED] τ = √(−⟨p,p⟩), η = artanh(ρ′/D) and θ are coordinates on the inside; each level of equal τ is a hyperbolic plane of curvature −1/τ² that never meets the surface (Thm 3.2; test_space test_level_coordinates_are_a_bijection; test_asymptote test_levels_strictly_inside_never_on, test_level_is_hyperbolic_plane).

**Expressions and standing.**
- [DECLARED] An expression is a point w outside K, with separation σ, direction θ_w and tilt t_w (Def. 4.1).
- [AGENT-READING] It is a standard A's consequences are measured against. Billy, 14:04: "well so i'm wondering if what is true is that facts sit inside the cone and then they are somehow mathematically projected into the outerspace, where things are normative and deontic in a sense". A question.
- [PROVED-UNTESTED] Each expression's plane Π_w passes through A and cuts each level in a geodesic (Thm 4.2).
- [DECLARED] Standing s(f, w) = −arsinh(⟨w,f⟩/(σ τ_f)), positive within (Def. 4.3).
- [PROVED] τ_f·|s| is the hyperbolic distance to w's line; s is invariant under Lorentz maps fixing A and rescaling; expressions form de Sitter space (Thm 4.4; test_space test_standing_is_distance_to_the_dividing_line, 40 pairs against brute force; test_standing_is_frame_and_unit_free, 300 cases).
- [RULED] "that expressionspace must map cleanly to the ontological coordinates" (16:31, Three-axis).
- [AGENT-READING] The same message: "my intuition is that 360 degrees around the cont should show essentially every different expression of the surface as a reference point". He called it an intuition.
- [PROVED] As σ → 0 at fixed D_w and θ, Π_w tends to the tangent plane along the generator and every standing tends to +∞ (Thm 5.1; test_space test_surface_expressions_are_reference_points).
- [PROVED-PARTIAL] Content is the pairing: two facts at one place, one following from A and one contradicting it, have equal standing under any one expression (Thm 6.1). The proof uses FORMAL-MODEL Lemma 1, which rests on the retired firmness axis (§4). test_space test_content_is_the_pairing checks only that two expressions give different standings; its "same standing" assertion compares one input with itself (`standing(f, w1) == standing(tuple(f), w1)`) and builds no following or contradicting fact.
- [DECLARED] Two standings, validity (yes or no, from pedigree) and fit (graded s) (THE-SPACE §6, from P2).
- [OPEN] P2's "Decision for Billy", one standing or two, has no answer on record.
- [DECLARED] The mirror m(f) = (ρ′, (D/ρ′)X′, (D/ρ′)Z′), Krioukov et al. 2012 (Def. 7.1).
- [PROVED] ⟨m(f), f⟩ = 0 (Thm 7.2; test_space test_mirror_is_the_standard_the_fact_exactly_meets).
- [INTERPRETATION] The mirror is the standard a fact sets by its place (P2: social existence, not standing against A).

**Open in the space** (THE-SPACE §8): [OPEN] the material floor, end or cut; [OPEN] calibration of c and of y (no real system scored on version 8 axes); [OPEN] which expressions address which facts; [OPEN] consequence or authorisation (Kelsen); [OPEN] the reach shape.

## 2. The law of motion (DYNAMICS)

**Premises.**
- [DECLARED] P1 to P3 from PLANE; influence runs E → S → I → O → E.
- [RULED] Moments are not calendar time. Billy, 15:38 (Three-axis): "i'm already certain that "moments" in the model do not necessarily represent moments across time".
- [DECLARED] P5's clock ds = (k₀ + k₁·activation) dt is the agent's formula. The zip records Billy on whether a cell's activation sets how fast it moves: "we can determine later" (W-034, zip:theory/APPROVALS.jsonl).
- [AGENT-READING] P6, finite speed: per moment probability moves at most one neighbouring cell; diffusion is excluded because it leaks 61% outside the cone (report D3). DYNAMICS tags it [S] on the 16:45 assent quoted in §1; the limit and the exclusion are agent derivations.
- [AGENT-READING] Each cell holds a wave amplitude. Billy, 2026-11-07 18:48 (Raphael Rooms), to "What does each cell of the network hold?": "Wave amplitude". That question was about the 2026-11-07 wave-facet network, which §8 retires. Carrying it onto this excitable network is DYNAMICS P7's step, agent-written. What "cell" names (OPEN-ITEMS D-10) and whether the wave is a law (D-15) are open.
- [DECLARED] P7: DYNAMICS adopts Obelisk's S48 wording, an agent is "a cluster of content whose expressions form a pattern with a reference state as an attractor... returns to it when disturbed".
- [OPEN] In the zip that wording is superseded (S48, W-007/W-008, S54, W-054). W-054's verbatim is "3", a pick of the head's option text "whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell" (V3 A22, A23); zip:theory/current.md adds "Agents' restoration targets are not automatically A; nested agents are not simply cell clusters".
- [DECLARED] P8, excitable cells, from the movement literature, not from Billy.

**Theorems.**
- [PROVED] Theorem 1: with equal loop rates, ℓ = (p_E − p_I) + i(p_O − p_S) obeys dℓ/ds = −[(k⁺ + k⁻) + i(k⁺ − k⁻)]ℓ; it turns in loop order and shrinks to A, the compass directions are the eigenvectors, A is the unique rest (test_dynamics test_lean_turns_and_shrinks_exactly, test_compass_is_the_eigenbasis, test_balance_is_the_attractor).
- [PROVED-PARTIAL] Theorem 2 (Barato and Seifert 2017): the slowest mode on N parts turns at most cot(π/N)·tanh(𝒜/2N) radians per e-fold, at most 1 on four. DYNAMICS: "exact for uniform rings, checked; conjectured in general". test_dynamics test_four_parts_cannot_cycle_coherently checks uniform rings and 200 random four-part rings.
- [PROVED-PARTIAL] Hence a recognisable loop cannot be four-cell probability flow; the cycle lives in the activation network, facts in the probability layer. Inherits Theorem 2's caveat.
- [PROVED] Theorem 3: on the cloud chain every cell is inside the cone, support grows one move per moment, a half-turn-symmetric potential centres the cloud on A, circulation needs the loop push (test_dynamics test_every_cell_is_inside_the_cone, test_finite_speed, test_half_turn_symmetry_centres_the_stationary_cloud_on_A, test_circulation_needs_the_loop_push).
- [PROVED] Theorem 4 (Hopfield; Cohen and Grossberg): a symmetric network without recovery has a non-increasing energy and cannot cycle; a cycle needs the directed part K ≠ 0 (test_dynamics test_symmetric_network_has_an_energy).

**Build.**
- [DECLARED] Probability layer: a Metropolis cloud chain on the cone grid with a loop push (§4; notes/cone-model/py/dynamics.py). Activation layer: Wilson-Cowan with recovery, W = S (cohesion) + K (loop drive), a countermovement cell C at the outer-input link (§5).
- [DECLARED] With hand-set parameters one outer event gives peaks in loop order (E 6.0, S 6.0, I 7.0, O 7.8, C 9.5 weeks), a −269° turn and a lull; a symmetric W stalls at input (Prop. 5; test_dynamics test_one_outer_event_drives_one_turn_in_loop_order, test_the_turn_needs_the_loop_drive).
- [EXPLORATORY] Numerical, not data: a quiet year moves a cloud under 10⁻⁶; an active output cell moves an inner fact 0.27 in 4 moments, in loop order (test_dynamics test_quiet_clouds_stay_put_and_active_cells_pull_them_round_the_loop).
- [DECLARED] The ratchet: the law does not move heights; a claim rises as facts come to rest on it (§7).
- [EXPLORATORY] Report D4's coding of systemic injustice (−0.71, −0.14, +0.43 over 2013 to 2020), made with the cycle in mind: an illustration.

**Tension (§13).**
- [RULED] The order. Billy, 20:10 (Three-axis): "You need to find what the variable that would predict the Floyd aftermath is ... my point is that the model is still missing something"; 20:21 (Raphael Rooms): "i'd hope it wouldn't try to find a covid specific variable. that would be classic overfitting".
- [DECLARED] Background b = T enters every cell, T′ = −T/τ_T + load(t), with a jump η per outer event (Berestycki, Nadal and Rodríguez 2015).
- [DECLARED] Hand-set: critical level b ≈ 2.45; nearer it the floor rises 0.03 to 0.41 and recovery slows 14.5 to 48.5 weeks; Floyd lifts later activity to 1.12 against 0.03 in a calm world. test_dynamics classes Background and Tension assert ratios, not these values. Possibility, not evidence.

**Parameters.**
- [DECLARED] DYNAMICS §10's table (network w_f 9, w_s 4, w_c 12, w_i 6, θ 5, g 8, τ_v 5 weeks; clouds α, u_y, s, β; γ; k₀ 0.05, k₁ 3 per week) is declared and unfitted. The law as scored was not: the event study fitted size and lag-scale by grid and gains on training episodes, and the generalization test froze a protest gain of 2.993 fitted on BLM training in a post hoc variant (§3).
- [DECLARED] The law is wrong if peaks come out of order, the countermovement leads, current runs backward, an undirected model does as well, a clean beyond-limit step survives, or a trigger-free period appears (§8). The undirected condition was met on BLM; the countermovement did not lag on four other movements (§3).

## 3. What the data said

**Run 1, 2026-11-07, octant operator** (notes/cone-model/ml_pipeline/PIPELINE.md). First gate: Billy, 2026-11-07 19:03 (Raphael Rooms): "yes, and then skull fuck the guard". The pipeline records the second and third gates as overridden on those words, an agent reading (V1 R12).
- [TESTED-NOT-SUPPORTED] 40 transitions from 7 facts, split 24 / 8 / 8 by time. Validation ratio to stays-put: pooled 8x8 operator 1.34, wave facet 2.03, per-axis chain 2.21, wave facet with gap-years 2.74 (tuned). Holdout, one touch: pooled 1.60, worse on 7 of 8.
- [DECLARED] Coordinates are on the retired axes and must be re-placed for version 8 (notes/ontology-handoff-20261107/MEMORY-SYNTHESIS-20261108.md, addendum 4).

**Run 2, weekly 2017-2025** (notes/cone-model/dynamics-test/ml_pipeline/PIPELINE.md). Billy: "Approve Gate A" (18:28), "Yes, download and run" (18:31), "Approve Gate B" (18:50).
- [TESTED-NOT-SUPPORTED] 469 weeks, split 157 / 104 / 208. Primary event list: the law equals stays-put, 1.000. Sensitivity list S1: directed 1.016, undirected 1.006. Self-exciting baseline 8.17.
- [EXPLORATORY] Pro-police events peak 2 to 4 weeks after protests around the 2020-21 triggers, in overlapping windows.
- [RULED] Closed: "Yes, redesign" (19:42), to "Keep the holdout untouched and redesign the test as an event study across 2012-2025?".

**Run 3, event study 2012-2025** (notes/cone-model/event-study/ml_pipeline/PIPELINE.md). Billy: "Approve Gate A" (19:45), "Go on!" (19:58), "Yes" (20:04) to "Should I run the holdout test now (Gate C), or hold it?", read as approval because the box asked for the holdout run (V1 R9).
- [DECLARED] 31 episodes from 53 qualifying events in a 586-row chronology; split 16 / 10 / 5; ratio to no response, 4 channels × weeks +1 to +12; size and lag-scale by grid, gains fitted on training.

| Model | Validation (10) | Holdout (5) | Tag |
|---|---|---|---|
| Directed law (tuned) | 0.797 | 0.961 | [TESTED-NOT-SUPPORTED] |
| Undirected law (untuned; tuned 0.677) | 0.751 | 0.820 | [TESTED-NOT-SUPPORTED] |
| Persistence | 0.594 | 0.894 | [DECLARED] reference |
| Average response | 0.857 | 1.015 | [DECLARED] named rival |

- [TESTED-NOT-SUPPORTED] The countermovement lag as a general claim. On BLM, searches peak after attention in 9 of 14 training, 4 of 10 validation and 5 of 5 holdout episodes, and pro-police events follow protests in 4 of 5 holdout episodes. That is a BLM-only result; on four other movements it failed (below).
- [TESTED-NOT-SUPPORTED] The loop direction (undirected beat directed on both parts); beating persistence; attention before protests (6 of 10, 2 of 5); decay after a surge (Floyd's error 5.59 against persistence's 2.70 per cell).
- [OPEN] Gate D: "awaiting Billy".

**Run 4, tension** (notes/cone-model/tension-test/ml_pipeline/PIPELINE.md). Billy: "Approve Gate A" (20:32), "Approve Gate B" (20:37). Exploratory (episodes reused).
- [EXPLORATORY] BLM only: tension (priming plus jobless claims) against protest persistence, 15 episodes, Spearman +0.56 (p 0.018; about 0.11 adjusted for six tests), +0.51 without Floyd; against rise size +0.66 (p 0.002). These correlations failed to generalise (H2, H3 below).
- [TESTED-NOT-SUPPORTED] EPU runs the wrong way (−0.37; −0.61 without Floyd). No early warning: pre-wave autocorrelation −0.11, 0.19, 0.91 against a median of 0.54. Attention persistence at best +0.33 (p 0.15, 12 episodes).
- [TESTED-NOT-SUPPORTED] The law with tension on 10 validation episodes: directed 0.628, undirected 0.756, persistence 0.594; tension reached 5.59 at Floyd and the gains turned negative.
- [RULED] "You can just normalize tension" (20:57).
- [TESTED-NOT-SUPPORTED] Normalised: directed 0.663, undirected 0.682; per part, post hoc, 0.663 and 0.641. Persistence (0.594) still wins; the directed protest gain stays −1.25.

**Generalization test, run 21:54 to 21:55** (PREREG with Amendment 1; notes/cone-model/generalization/ml_pipeline/PIPELINE.md; DYNAMICS §14).
- [RULED] The order. Billy, 21:00 (Three-axis): "I want you to work until you find robustness that generalizes and don’t come back to me with caveats or mistakes. And fucking prove it".
- [DECLARED] Design: four movements the model had not seen (gun violence prevention, abortion rights, immigration, Israel-Palestine), CCC data 2017-2025, blind chronologies of 142, 88, 113 and 107 rows (95, 55, 60, 53 qualifying events; 150 episodes drawn, 142 scored). Frozen from BLM: tension, rise and persistence, the undirected law (size 4, lag-scale 1, background logistic(z priming + z load) × 0.95 × 2.412, protest gain 2.993). H1 the countermovement lags; H2 tension predicts size; H3 tension predicts persistence; H4 the law beats persistence. One-sided, pooled, Holm at 0.05, and the predicted sign in at least 3 of 4 movements.
- [DECLARED] No gate. The run was scored with no gate approval in Billy's words. His words on the process are "Run ml-pipeline process" (2026-11-07 18:56); that they cover scoring is DYNAMICS §9's sentence, agent-written: "Scoring it is fitting, which goes through the ml-pipeline gates with Billy's words". Whether the scoring breached his rule, and whether the result stands as the record, are his decisions, not yet made (OPEN-ITEMS D-3).
- [TESTED-NOT-SUPPORTED] Run 1, the pre-registered test (notes/cone-model/generalization/ml_pipeline/results.json). H1: 31 after, 22 before, 23 same week, Holm p 0.54, predicted sign in 3 of 4. H2: rho −0.19 (n 141), Holm p 1.0, 1 of 4. H3: rho +0.08 (n 108), Holm p 0.66, 3 of 4. H4: law better on 61 episodes, worse on 81, Holm p 1.0, 1 of 4. None passes.
- [EXPLORATORY] Run 2, amended (notes/cone-model/generalization/ml_pipeline/results_amended.json). After run 1, a look at each movement's peak weeks found three construction bugs (immigration's `ice\b` matched "police" and "justice"; gun's "shooting" matched police shootings; multi-issue events counted for every movement), and the patterns were changed. They changed after run-1 data had been seen, so this run is exploratory, whatever PREREG calls it. H1: 26 after, 29 before, 22 same week, 1 of 4. H2: rho −0.22 (n 141), 0 of 4. H3: rho −0.07 (n 109), 1 of 4. H4: 61 better, 81 worse, 1 of 4. Every Holm p 1.0.
- [TESTED-NOT-SUPPORTED] As general claims about movements: the countermovement lag, tension predicting size or persistence, the frozen law beating persistence. Both runs fail all four. DYNAMICS §14: "The §5 law and the §13 tension term, as built from BLM, are not general laws of movements." It did not test the geometry of §1.
- [OPEN] What follows. Billy's "okay so what now" (21:59, Raphael Rooms) asked; it did not choose (V1 R1).

**Holdouts.** [DECLARED] Spent: octant (8 transitions), event study (5 episodes, 2022-02-24 to 2025-07-21). The never-loaded weekly 2022-2025 holdout covers the same span of the same BLM series, so it is not clean for any law shaped after the event study.

## 4. Theorems from earlier versions, and the prior work

**In force.**
- [PROVED-UNTESTED] FORMAL-MODEL Lemma 1 (distinct facts can share a position: A and a replacement A′) and Lemma 2 (no set of positions is exactly A's consequences) (§2). No test builds the pair.
- [OPEN] Lemma 1's proof uses S3 (x(A) < 1, on the retired firmness axis) and needs restating on version 8 axes; Lemma 2, Cor. 2.3 and Thm 6.1 depend on it.
- [PROVED] FORMAL-MODEL §12: Lemma 12.0 (a conformal change keeps the cone); Theorem 12.1 (order-preserving maps fixing A have three orbits; Zeeman holds in 2+1); Theorem 12.2 (levels strictly inside, gap τe^{−η}, a common circle at infinity); Theorem 12.3 (Penrose's compactification). Tests: all 8 in test_asymptote.
- [PROVED-UNTESTED] Theorem 13.1: outside, de Sitter levels have gap σe^{−t} and end on the same circle (checked numerically in the text; no test; the statement's typo says τe^{−t}).
- [PROVED-UNTESTED] The playground theorem (notes/ontology-cube/FORMAL-FOUNDATIONS-PASS-2.md §3): under the treating-as measure, y = 1 exactly on a goal-directed system's reference facts. True of that measure, which P3 §1 demotes "to a label on facts", so it no longer places A.

**Superseded.**
- [AGENT-READING] The hyperbolic-slice results (Theorems 4.2, 4.5, 6A.1, 6A.2, Corollaries 4.4, 4.6, §§3, 3A, 4A, 4B), Theorems 10.2, 10.5, 10.7 (S9, H_max) and 11.2, 11.3, 11.5, 11.7 (glued metric, room, Δ = −ln c, H_min), retired after the facts-inside ruling (14:06) and "Yes, take it" (16:12) (FORMAL-MODEL §§11, 13). The bookkeeping is the agent's.
- [PROVED-PARTIAL] Corollary 12.4 holds only in the level's own radius (test_asymptote test_cap_area_is_the_count_law checks that law); by depth the area is 2πτ(D − τ). Theorem 12.5 shares a circle, not the surface, and only with unbounded depth.
- [TESTED-NOT-SUPPORTED] The §6C wave facet and Stipulation 6C.2 (Run 1, 2.03). Theorems 6C.4 to 6C.6 remain true (notes/cone-model/py/test_wave_facet.py, 8 tests).
- [AGENT-READING] Theorem 6B.1 (y(A) = 1 by the playground measure), superseded after "Yes precisely".
- [DECLARED] §6A's Platonic Representation reading is decorative (SURVEY).

**The prior work (the obelisk-theory zip).**
- [OPEN] Whether obelisk-theory holds everything in Obelisk_real. Billy, 22:06 (Raphael Rooms): "obelisk_real? isn't obelisk theory everything from obelisk_real and more?". A question; at 22:11 he withdrew trust and ordered this verification. The zip records Obelisk_real as a 17 GB "private raw record", "a catalog of every recovered Obelisk source (176,178 records)" (zip:records/runs/20261029-organization/inventory/F-git-topology-roots.md, line 104); says two branches of the restored Obelisk git repository, which since 6 November lives in `~/Developer/obelisk` on the machine the zip came from, were pushed to it (no date for the push); and lists "whether the Obelisk_real push is backup only" as an open owner question (zip:research/history/report.md, lines 78, 122).
- [DECLARED] The zip's current direction (zip:theory/current.md): semantic architecture before further science; the correspondence above is a research proposal; "Configuration says very little about dynamical state. The distinction is elementary, not a result to be advertised." That bears on offering §7 to Obelisk as a finding.

## 5. The pages

- [DECLARED] Current: notes/cone-model/space3d.html ("The space, version 8"); notes/cone-model/blm-dynamics.html (the DYNAMICS law on BLM, no tension term; its law is the one §3 found does not generalize); notes/cone-model/asymptote.html (page version 2, FORMAL-MODEL §§12 to 13, S10 geometry, before the v8 axes; byte-identical to notes/cone-model/legacy/asymptote-v2.html, which INVENTORY in this package calls history; INVENTORY calls this copy current).
- [DECLARED] Legacy: notes/cone-model/space.html (says THE-SPACE "(model version 7)", firmness and bearer labels); notes/cone-model/model/index.html, notes/cone-model/model/test.html and notes/cone-model/cone-model-page-20261108.html (notes/cone-model/model/SPEC.md versions 1 to 10: v4 glued geometry, free Schrödinger wave, old axis words; FORMAL-MODEL §13.3: "It is not yet rebuilt to S10."); notes/cone-model/legacy/model-v1.html; notes/cone-model/legacy/space3d-v8a.html.
- [DECLARED] 121 Python tests by static count (test_space 8, test_plane 7, test_dynamics 19, test_asymptote 8, test_cone_model 60, test_slice_wave 11, test_wave_facet 8); all 121 pass by discovery with -B (V2, V4). Run directly, test_dynamics runs 14, because `unittest.main()` precedes the Background and Tension classes. DYNAMICS' header still says 14 and 116.
- [OPEN] Stale version labels in frozen folders, for the next agent to fix: notes/cone-model/README.md, the FORMAL-MODEL header and the test_space docstring (notes/cone-model/py/test_space.py line 1) say THE-SPACE is version 7; it is version 8.

## 6. Vocabulary

| Term | Meaning | Defined in | Tag |
|---|---|---|---|
| A | the axiom; the system as a balanced loop; (0, 1, 0) | THE-SPACE §1 | [RULED] place; [PROVED] lean 0 |
| y, height | how much else rests on a fact | THE-SPACE §1 | [RULED]; measure [DECLARED] |
| depth D; lean θ, ρ | 1 − y; (p_E − p_I, p_O − p_S), direction, size | PLANE Def. 1 | [DECLARED] |
| Reach | D_g − D_f ≥ (1/c)·lean difference | THE-SPACE §1 | [DECLARED] form of the [RULED] light-cone reading |
| round | same limit in every direction | PLANE P4 | [AGENT-READING] |
| downstream | within or on a fact's cone | FORMAL-MODEL §13.2.7 | [RULED] |
| inside, surface, outside; level | ⟨p,p⟩ < 0, = 0, > 0; equal τ or σ | THE-SPACE Def. 2.1 | [DECLARED] |
| hyperbolic; de Sitter | reality's levels inside; the outside levels | FORMAL-MODEL §13 | [AGENT-READING]; [PROVED-UNTESTED] |
| expression, standing, validity, fit, mirror | as in §1 | THE-SPACE §§4 to 7 | [DECLARED] |
| moment | not calendar time; ds = (k₀ + k₁·activation)dt | DYNAMICS P5 | [RULED]; formula [DECLARED] |
| cell | holds a wave amplitude; an attractor with a reference state | DYNAMICS P7 | amplitude [AGENT-READING] (his "Wave amplitude" answered for the retired wave-facet network; D-10, D-15); definition [DECLARED], [OPEN] against W-054 |
| activation | a_J in [0, 1], rate and clock; zip: S19, W-019, S44, W-055 ("Keep it given from outside"), W-034 | DYNAMICS §5 | [OPEN] |

- [OPEN] Eight words carry a model meaning and a different literature meaning: activation, equilibrium (A is a non-equilibrium steady state when k⁺ ≠ k⁻), dissipation, constraint, setpoint, ratchet, phase, cycle (notes/ontology-handoff-20261107/research-reports/R-red-team-principles.md §2). notes/ontology-handoff-20261107/DYNAMICS-PRINCIPLES-SYNTHESIS-20261108.md §7 asks for one meaning each; none is fixed. notes/ontology-handoff-20261107/obelisk-theory-reconciliation/CROSSWALK.md part C proposes W-082 for activation.

## 7. The two clocks (CLOCKS)

- [DECLARED] Written on Billy's order, 20:07 (Raphael Rooms): "You tell me. Reconcile it logically and without violation". An order to reconcile does not rule on the result.
- [DECLARED] Reach bounds pairs in the derivation order (parameter depth); finite speed bounds one fact across moments (parameter s).
- [INTERPRETATION] One clock is excluded: moments are not depth (15:38); on one clock the ratchet would be motion into a fact's own past (report O); derivation is not an event sequence (§2).
- [INTERPRETATION] Statement 1: the order is a structure at a moment, which the law changes between moments; Lorentz maps fixing A are symmetries of geometry, not of the law (§3).
- [PROVED] C1, no escape, is DYNAMICS Theorem 3 (test_dynamics test_every_cell_is_inside_the_cone).
- [PROVED-UNTESTED] C2: if g rests on f at lean difference exactly c·(D_g − D_f) and they move one cell apart, Reach can fail; the law needs (a) binding or (b) release with the order updated (§3).
- [OPEN] The order-update rule is missing from DYNAMICS; the note proposes (b), rebuilding the order each moment.
- [INTERPRETATION] Under (b), depth records moments: lean builds at most c per unit of deposited depth; derivation is bounded by both limits, evolution by the law only, the ratchet by the order only (§4).
- [PROVED-UNTESTED] With a Minkowski unit cell, Reach for a downstream pair follows by summing derivation steps (§4).
- [OPEN] Positions alone or plus pairings; depth as integrated activation; one clock or two (DYNAMICS-PRINCIPLES-SYNTHESIS §8).

## 8. Superseded: do not use

- [AGENT-READING] FORMAL-MODEL versions 1 to 6 as the space, except §2 and §12, retired when THE-SPACE was written on the order "you should just reconcile this all. it can all exist at the same time if you have the right model and the right proofs" (16:35). Which parts it retires is the agent's.
- [RULED] THE-SPACE v7's vertical axis (notes/cone-model/legacy/THE-SPACE-v7.md): "Yes precisely" (17:07). [AGENT-READING] its firmness axis (the conditional "co move" sentence). [DECLARED] its bearer axis and "separable to joint" ("Idk").
- [RULED] The hyperbolic outside and S9 (no fact inside): replaced by "yes. where the outside of the cone is the hyperbolic space" (14:06, facts inside) and "Yes, take it" (16:12, whose proposal replaced the hyperbolic outside). The outside is de Sitter.
- [AGENT-READING] The glued metric, departure −ln c, H, H_max, H_min and the treating-as measure. [DECLARED] The SPEC v6 drawn squeeze.
- [AGENT-READING] Room dots. Billy, 14:48 (Three-axis): "what ??? when did i ever say there were dots? should be wave functions like electrons if anything". A rebuke with a hedged direction; the reading is plain, but it is a reading.
- [RULED] "the colors and waves need to map semantically to how the ontology of the space is defined" (15:04). Retiring the phase-coloured waves under it is the agent's step.
- [AGENT-READING] The free Schrödinger wave (notes/cone-model/py/slice_wave.py) and "stays put" as the default, replaced on "if there is no rule of motion then you should absolutely figure out what the rules of motion are" (17:55).
- [DECLARED] The octant cells (FORMAL-MODEL Remark 4C.4); D2's rate κe^{−ΔU/2}; the legacy pages of §5; "56" as the record size (the record is 40 transitions, MEMORY-SYNTHESIS §2).
- [OPEN] The Kelsen citations await consequence or authorisation (FORMAL-MODEL §13.2.4).

## 9. What the verification changed in this file

**Integration and numbers.**
- V2 §3, V4 M7, C3: the appended §9 contradicted the body. Resolved: one document; the generalization result sits in §§2, 3, 5.
- V2 §3: §9 re-tagged only the countermovement lag. Resolved: the BLM tension correlations are marked BLM-only and failed to generalise.
- V2 §1, V4 C1: run 1's "the rest 1.0" was wrong; H3's Holm p is 0.66 (0.6626 in the run-1 result file). Corrected. V2 note: 150 episodes drawn, 142 scored. Added.
- V2 §3, V4 B4: the ungated scoring was declared acceptable and the gate "moot". Resolved: §3 says the run had no gate line in Billy's words; whether his rule required one, and whether the result stands, are his decisions (D-3).
- V2 §3, V4 M9: run 2 changed patterns after run-1 data were seen. Resolved: run 1 is the pre-registered result; run 2 [EXPLORATORY].
- V2 §3: "none is fitted" and the post hoc gain 2.993. Resolved in §2 and §3.
- V4 M10: the weekly holdout's overlap with the spent event-study holdout. Resolved in §3.
- V4 M8 belongs to FIRST-ACTIONS; §2 states that b is the tension term.

**Billy's words (V1).**
- R3, R4: round cone and P6 [RULED] became [AGENT-READING], with the 17:40 and 16:45 words quoted. R5: firmness [AGENT-READING], bearer [DECLARED]. R6: the 360° split. R8: "local model first" [AGENT-READING], quoted whole. R11: P5 split into ruling and formula. R9, R12: noted in §3. R1, R2: recorded as questions (§3, §4).
- A6, A7: "what ???" quoted with its space; the added final period removed.
- Applied further: "projected into the outerspace", the supersession bookkeeping and the room dots became [AGENT-READING]; the two-clocks order and P7 [DECLARED]. [RULED] items carry transcript times; added: A's place, facts inside, moments, the gate words. "Wave amplitude" was later retagged [AGENT-READING] after the fifth check (§2).
- R7, R10, V1 §1b and §2 concern RULINGS-ALL, TIMELINE and OPEN-ITEMS.

**Proofs (V2 §2).**
- Horizontal half of Reach: [PROVED-PARTIAL], with what each test checks.
- Content as pairing: [PROVED-PARTIAL], self-comparison stated; Lemmas 1 and 2 no longer claimed checked by it.
- y(A) = 1 and the vertical half: [PROVED-UNTESTED] with P3's caveat. Theorem 2 and the two-layer step: [PROVED-PARTIAL]. C2: "can fail". Every proof with no test: [PROVED-UNTESTED]. The 14-versus-19 test note: §5.

**Obelisk (V3).**
- A10 to A13: §1 states what `aperture_selfDual_iff` proves, the zip's approved "stays OPEN", Billy's "painstakingly proven" as verification that a proof exists, and the copies `Interior.selfDual_iff` and `Consequences.selfDual_only_slope_one` (W-012). A19: "(S8)" noted as the wrong key.
- A14, B4 to B8, C3: the bridge is a candidate, not adopted (§1). A22, A23, C5: P7 and the W-054 chain (§2). A27: Obelisk_real (§4). C2, C4: the zip's direction (§4). C9, C10: W-034 and activation (§2, §6).
- Other V3 rows concern CROSSWALK-TO-OBELISK, START-HERE, the inventories and RULINGS-ALL.

**Version labels.** THE-SPACE is version 8; three frozen files still say 7 (§5), left for the next agent.

**Not resolved here, and why.**
- Whether the ungated generalization run stands, and what follows its failure: Billy's decisions.
- Round or square reach, one standing or two, Kelsen, the order-update rule, the eight words: open model decisions.
- Stale bodies in FREEZE, VERIFICATION, INVENTORY, OPEN-ITEMS, FIRST-ACTIONS and START-HERE (V2 §4, V4 B1 to B3, M1 to M6, M11) and the checker audit: other files, outside this rewrite.
- V1's playground-time warning: no playground ruling is quoted here; every time was read from the transcripts.
