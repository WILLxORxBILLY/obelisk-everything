# Obelisk search, gap L: pieces of a minimal dynamical law

Agent-written 2026-11-09. Read-only search of `/Users/wrm/Developer/obelisk-theory` (HEAD ef50064). Nothing in the repository was edited or run. Every arithmetic translation below is the agent's own, done by hand, and is marked as a translation.

Billy's mandate (verbatim, 2026-11-09): "see if it fills in any of the gaps we're still missing in terms of measurement options and the minimal law. again, your mandate is not to sit there and look at obelisk and say omg this needs updating or that is a confliction. we're finding out what's useful to our model here. when, if ever, it is time to totally reconcile the two, i'll handle that".

So this file lists only what our law can use. It lists no conflicts and recommends nothing for Obelisk. Measurement is another agent's job; it appears here only where a law needs it.

**How to read the status labels.**
- **Approved**: a row of `theory/APPROVALS.jsonl` (cited by file line and key), with Billy's words verbatim. In Obelisk he is "Will".
- **Proved**: a Lean theorem, named, with its module. "In build" means `theory/proofs/lean/Obelisk/`. "Draft" means `theory/formalization/draft/` (outside the build). "Origin" means the September archive under `origin/`.
- **Run**: a run record under `records/runs/`, with its result. Its law is the declared test-world law W-030 unless said otherwise.
- **Conjecture** or **proposed**: open records, or `EXTENSIONS.md` entries marked PROPOSED.
- **Repository text**: written by Obelisk's agents. It is never Billy's words.

## 0. The translation key (agent's arithmetic, used throughout)

Obelisk places a point at (x, h): h in [0, 1], A at h = 1, cone |x| ≤ 1 − h, slope 45°. Its cells sit outside the cone (W-016, W-018), which is where our reality's cells are. So for positions no reflection is needed. CROSSWALK's reflection J is needed only for Obelisk's pairing B.

| Obelisk | Ours (metric units, c = 1, round section) |
|---|---|
| 1 − h | depth D |
| \|x\| | lean ρ |
| departure d = \|x\| − (1 − h) | ρ − D. So the R9 gap \|q s*\| = d/√2, and σ² = ρ² − D² = d(d + 2D) |
| tilt ratio R = \|x\|/(1 − h) | ρ/D = 1/cos α |
| `halfWidth p` = arccos((1 − h)/\|x\|) | the R9(b) window α(q) = arccos(D/ρ) |
| `Reach q p` (q in p's 45° downward cone) | p ≼ q |
| the nearest point of the surface to a cell (Euclidean) | the setpoint s*. The ray from q to s* runs along (1, −u), which is Euclidean-perpendicular to the generator (1, u), so s* is the foot of the perpendicular |
| the gap integrand ½(R² − c²) at the envelope radius R (TC-018 line 16) | ½(ρ² − D²) = σ²/2 = 2 × Area(A, s*, q) of R9, at the envelope point |

Obelisk's slab stops at D = 1. Statements that are homogeneous in (D, ρ) extend by scaling. Statements about volume do not.

## L1. Obelisk's own laws of motion

Ranked by use to our law.

**L1.1. Quiet is maintained configuration; a cell whose loop stops ceases instead of reaching the surface.**
- Where: `theory/conjectures/C-036-quiescence-is-maintained-configuration.md` lines 20, 28 to 31.
- Billy's words (line 20, Discord 1561941287773536267, ruling Option A): "Option A is the right answer. people still go to work and go through the motions and run their progrommatic loops. it's really loops all the way down."
- Statement (repository text): nothing makes the configuration relax unforced to the cone. When the maintaining loop stops, the cell "leaves the configuration; it does not move to zero departure" (part 3). "Absence of activity is not attainment of fit" (part 4).
- Status: Billy ruled Option A (no relaxation structure). Parts 2 to 4 are conjecture.
- For us: the gap term of the law has no unforced decay; the gap falls only under work. A cell can exit reality, but it never reaches the cone. That is R4 and R9(d) seen from the side of the law. With R8(b), what the cell registered stays in the order after it exits [READING].
- Fit: as is.

**L1.2. State is what the next moment depends on; position carries no memory.**
- Where: `theory/changes/TC-016-state-is-what-the-next-moment-depends-on.md` lines 22, 46, 58. TC-018 lines 22, 28 to 39. TC-017 line 22.
- Billy's words (TC-016 line 22, session message m1188): "position has no inherent memory configuration, it is simply constrained by timespace. state is different, yes? are we talking about markov kernels here?" His ruling on option A (line 58): "A for sure". On TC-018 (line 28): "1".
- Statement: the state is predictively sufficient. Configuration and trace are named parts; a remainder is unknown; the law is a kernel on states. TC-018: the trace enters the transition law only, and the reading at fixed endpoints is a function of configuration.
- Status: applied (TC-016) and ruled (TC-017, TC-018).
- For us: a cell's state in reality is (position q, setpoint s*, picture Π, activation, trace). Memory lives in the state, never in position. This fits R3 (Π is trace) and Q2 (order positions are fixed points). Pictures enter the law, not the reading.
- Fit: as is.

**L1.3. The agent's target is distinct from the present configuration and from A.**
- Where: `theory/CURRENT-POSITION.md` line 35. APPROVALS line 89 (W-054). `theory/current.md` line 9.
- Billy's words: W-054 is "3", choosing "whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell" (the head's wording of his W-008 definition, per the row).
- Carrier text (line 35, from W-054 and S54): "The reference configuration is distinct from the present configuration and from A."
- Repository text (current.md line 9): "Agents' restoration targets are not automatically A".
- Status: approved (W-054). current.md line 9 is repository text.
- For us: this is R9's structure. A cell regulates toward s*, which lies on the cone and is neither A nor the cell.
- Fit: as is. In our model the target is a point (s*); in Obelisk it is a pattern of cells.

**L1.4. The field description of the envelope lacked a conserved transported quantity; R8 supplies one.**
- Where: `theory/conjectures/C-038-envelope-as-field-of-nested-loops.md` lines 16, 20 to 25.
- Billy's words (line 16): "what we're really talking about here is the envelope itself being something resembling idk fourier or navier stokes."
- Statement (part 5, repository text): Navier-Stokes "needs a transported, conserved momentum, which nothing in the theory supplies". Candidate field equation: complex Ginzburg-Landau. Part 4: regime shifts are preceded by rising variance and lag-1 autocorrelation.
- Status: conjecture.
- For us: R8(b) supplies exactly a conserved current, the order's content, moving along ≼. So a continuity equation is available to the field picture he asked for.
- Translation: the conserved quantity is order content, and it crosses one way only (reality into the order), not momentum.

**L1.5. A formal attractor test, a reference that is a cycle, a reference that drifts.**
- Where: `origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/EXTENSIONS.md` lines 30 to 63 (E1) and 244 to 256 (E8).
- Statement: GoalDirected iff some reference R (a state or a cycle) is Invariant, Stable and Attractive under a distance between configurations. E8: R(s) drifts more slowly than the pattern returns (allostasis).
- Status: proposed. TC-001 is "with-Will" and TC-003 is a draft.
- For us: an exact test of "the cell regulates toward s*". A slowly drifting s* is how a cell's setpoint can deepen over moments, which R9(d) needs for the gap to shrink on a level [READING].
- Fit: needs a distance. Use the gap |q s*|.

**L1.6. Markov on state, not on configuration; phase is state.**
- Where: `theory/conjectures/C-035-markov-on-state-not-on-configuration.md` lines 16 to 20 and 32. C-037 lines 18 to 22.
- Proved (draft): `StateProbability.lean`, `process_law_kernel_mismatch` (line 98) and a loss example. `StateKernel.lean`, `config_not_determining` (line 61) and `trace_reaches_distinct_configurations`.
- Status: conjecture, with draft Lean.
- For us: a configuration-only law of reality's cells loses the Markov property. Pictures, activation and phase must be state variables.
- Fit: as is.

**L1.7. The governing dynamics are a separate object from the reading.**
- Where: APPROVALS line 12 (S27).
- Billy's words: "L3 is the normalized signed change in residual volume (S26). The governing dynamics are a separate object: the law that drives that change."
- In Lean: `Dynamics` in `Core.lean` line 107, declared and never instantiated.
- Status: approved.
- For us: the law and any gap reading stay separate objects.
- Fit: as is.

No law of activation (L2) and no law of the gap (L3) is selected anywhere in Obelisk. W-050 (APPROVALS line 85, "The second") keeps the theory silent on motion.

## L2. Setpoint, regulation, control; how cells couple to the cone and to A

**L2.1. Measure from A, then triangulate to the surface: this is R9.**
- Where: APPROVALS line 57 (W-022) and line 58 (W-023). `records/WILLS-WORDS.md` line 269.
- Billy's words: W-022 (2026-10-22, cut off): "both can be true. We can use distance from A as the way to measure and then triangulate our way to "3". The row marks an elided first word. W-023: "We can still measure distance from the surface even if that isn't the reference point".
- Status: approved rows (TC-020).
- For us: through the key in §0, his "distance from the surface" is our gap |q s*| = d/√2. The surface point it is measured to is the setpoint s*. "Distance from A" is the third side of the triangle. So three weeks before R9 he had already asked for it: measure from A, then triangulate to the surface.
- Fit: needs the translation of §0 only.

**L2.2. The window is already a Lean theorem.**
- Where: `theory/proofs/lean/Obelisk/Wedges.lean`. `wedge` is at line 139, `halfWidth` at 197, `mem_wedge_iff_angle` at 211, `WedgesApart` at 261, `wedge_inter_wedge_eq_empty` at 268, `unionGap_union` at 442. `tanHalf` (the tangent half-spaces through A) is at line 57.
- Statement: `wedge p` = {y : (1 − h)‖y.1‖ < ⟪y.1, p.1⟫}, of half-width arccos((1 − h)/‖p.1‖). A cell's region outside the cone lies in its wedge. Wedges that are apart (half-widths add up to at most the angle between them) are disjoint, and the gaps of such cells add.
- Status: proved, in build. Registered proved, not in the claims register.
- For us: the wedge condition (1 − h)‖y‖ < ⟨y, x⟩ is ⟨k_θ, q⟩ > 0 for the null direction k_θ, which is exactly R9(b)'s window. `WedgesApart` is the negation of R9's two-cell overlap |θ_J − θ_K| < α_J + α_K. `unionGap_union` says cells whose windows do not overlap contribute independently.
- Fit: translation of §0. Round cone, c = 1.

**L2.3. The apex right angle is R9's Pythagoras.**
- Where: `theory/proofs/lean/Obelisk/Model.lean` line 104, `apex_right_angle` (T15). APPROVALS line 29 (S49).
- Billy's words (S49, on the 45° cone): "yes, the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew."
- Status: proved, in build. The meaning is approved as an open remark.
- For us (agent's arithmetic): the right angle at A between opposite generators makes the triangle (A, s*, q) right-angled at s* in the Euclidean drawing. Its legs are the setpoint depth (D + ρ)/√2 and the gap (ρ − D)/√2. Its area is (ρ² − D²)/4 = σ²/4. That is R9(c) and (d) in one line, and it gives the 45° angles one exact meaning: they make the cell's invariant a right triangle's area.
- Fit: as is, in metric units.

**L2.4. A controller acts only on what it senses.**
- Where: `theory/formalization/draft/Controller.lean`. `action_depends_only_on_observation` is at line 78, `same_law_of_state_independent_effector` at 84, and `Regulating` (a one-step Lyapunov condition) at 100.
- Statement: set point, sensor, controller and effector factor the transition kernel. Two states the sensor cannot tell apart get the same action.
- Status: proved, draft.
- For us: set sense = Π (the stale picture of R3, together with the field E of R8 at q), reference = s*, and distance = the gap. Then "a cell acts only on its picture" is a theorem, and `Regulating` is the one-step condition that the gap does not grow in expectation.
- Fit: needs that assignment, stated once.

**L2.5. What activation means: the salience of A, opposition included.**
- Where: APPROVALS line 128 (W-082) and line 129 (W-083). `theory/current.md` lines 15 to 17.
- Billy's words: W-082: "how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system, recognized as being a guiding reference for co-actors". Also: "a cell or agent's friction against or contribution towards the salience of the A". W-083: "nothing in the theory requires human domain".
- Status: approved.
- For us: activation is unsigned. A cell that opposes A strongly is highly activated. That fits R7(b) (activation separate from persuasiveness) and R8's open reading of activation as the strength of A's imprint at the cell. In a law, activation is a coupling magnitude, and a cell's stance toward A is a separate signed quantity [READING].

**L2.6. Activation as an input on [0, 1].**
- Where: APPROVALS line 24 (S44, G14), line 90 (W-055), line 123 (W-077).
- Billy's words: S44: "Yeah, receive. L2 is essentially the degree of possible expression, so it scales from zero to one." W-055: "Keep it given from outside". W-077: "Focusing on measuring L2 is a research priority".
- Status: approved.
- For us: the minimal law can take activation as an exogenous drive, bounded in [0, 1] and given per window, with no activation law of its own.

**L2.7. Activation as a clock: a common activation only rescales time.**
- Where: `records/runs/20261026-activation-speed/PACKET.md` lines 17, 25 to 31, 44 to 46.
- Statement: with a common activation x, position(t; x) = position(x·t; 1) and gap(t; x) = gap(x·t; 1) (T1, proved). Unequal activations change routes, not only timing (T3, computed). If activation sets the speed, multiplying the gap change by activation again counts it twice (T2).
- Status: run, proved under the W-030 law, reviewed. Not adopted. W-034 (APPROVALS line 69): "we can determine later".
- For us: activation can enter as the operational clock ds = a dt (version 8 P5) without changing paths, provided it is common to the cells. A reading of change must then be taken per unit of activation, or not multiplied by it.
- Fit: as is.

**L2.8. Approaching the reference makes a cell more material: R9's untested prediction, seen in test worlds.**
- Where: `records/runs/20261023-where-cells-go/PACKET.md` lines 21, 31 and 63.
- Statement (W1, W5): under gap descent a lone cell heads for the surface "always with a downward component". Line 63: "Reaching the reference costs constitutiveness; a cell far from the reference ends at the material end."
- Status: run. Proved for the tent and computed for the other drawings, under the W-030 law, which is for test worlds only.
- For us: this is R9's [READING] prediction that a small gap needs a deep setpoint. Lowering h raises D, which deepens s*.
- Fit: as is, but synthetic.

## L3. Conservation, flux, fields, potentials; the surface as a limit; the residual

**L3.1. His Stokes remark, and the gap as a flux from A.**
- Where: `records/runs/20261023-measurement-from-a/PACKET.md` lines 6 to 13, 21, 31 to 39 and 45.
- Billy's words, as preserved in the packet (line 11, from a Hermes report of 2026-10-22): "also I just saw this stokes theorem wow this is very close in some ways to what we're trying to do". Also (line 9, 2026-10-01): "without the axiom to orient, then there is no basis for quantifying the coordinates".
- Statement: the drawn region is star-shaped about A (T1). So gap = ∫ (ρ_σ(u)³ − ρ_K(u)³)/3 dω over directions u from A. A window's change is the moving-boundary form of the divergence theorem, summed direction by direction from A.
- Status: run, proved, reviewed. Not adopted.
- For us: this is the precedent, in his words, for R8's divergence intuition. It also gives a form: any total read from A can be written as an integral over directions from A. For R8 that suggests writing the order's content Q in polar form about A [READING].
- Translation: Obelisk integrates the region outside the cone; R8 integrates content inside it.

**L3.2. The gap's integrand is the triangle invariant.**
- Where: `theory/changes/TC-018-trace-enters-transition-law-only.md` line 16 (g = ∫∫ ½(R² − c²) dθ dh). APPROVALS line 56 (W-021).
- Billy's words (W-021, on a cell sliding along its ray from A): "Well yes L3 will have measurably changed but that's the point".
- For us (agent's arithmetic, §0): ½(R² − c²) = σ²/2 at the envelope point. So Obelisk's gap is the integral over the envelope of twice R9's triangle area. A gap built on σ² meets W-021, because sliding along a ray from A scales σ while it keeps α. A quantity built on tilt alone is blind to that motion: the interior share depends only on tilt (INVENTORY-LEAN §5).
- Status: TC-018 is ruled. The identity with σ² is the agent's.
- Fit: the integrand is frame-invariant point by point; the measure dθ dh is not.

**L3.3. A Lipschitz rate law never reaches zero (Grönwall). A dynamic form of R4 and R9(d).**
- Where, origin, research copy: `origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/lean-test/Obelisk/Research.lean` lines 216 (`gap_lower_bound`) and 247 (`H1_of_lipschitz`). Statement in `EXTENSIONS.md` lines 137 to 165 (E4).
- Where, origin, kernel-checked 2026-09-20: `origin/origin-2026-09/founding-downloads/Archive/obelisk-proof-2026-09-20_072235/workstreams/17-dynamics-certificate/DynamicsCertificate.lean`. `autonomous_equilibrium_rigidity` is at line 18, `autonomous_no_critical_point` at 56, `autonomous_no_reversal` at 69 and `positive_gap_barrier` at 85.
- Statement: if g′ = f(t, g), with f Lipschitz in g and f(t, 0) ≥ 0, then g(t) ≥ g(t₀)·e^(−L(t − t₀)) > 0. `positive_gap_barrier`: if g′ ≥ −k g, then g(t) ≥ g(a)·e^(−∫k) > 0.
- Status: proved (origin, outside the build). E4 is proposed (C-005, TC-007).
- For us: on a level of reality, ρ − D = σe^(−t) (R9(d)) is the equality case with k = 1 in rapidity. So "the gap shrinks and never vanishes" holds for every law whose restoring rate is at most linear in the gap. That is the condition our law must meet to keep R4.
- Fit: as is.

**L3.4. H1 and the residual.**
- Where: APPROVALS line 30 (S50). `Core.lean` line 122 (`H1_SurfaceAsymptoticLimit`).
- Billy's words (S50): "in the simplest terms, it is the difference in volume between the state space and the axiomatic domain space", and "my hypothesis is that the surface is an asymptotic limit".
- Status: approved as hypothesis. Encoded in Lean as "the gap is never zero", which does not encode the approach.
- For us: R4 proves H1 for the levels of reality, and L3.3 gives the matching dynamical condition.

**L3.5. The averaged gap exceeds the gap of the average.**
- Where: `theory/conjectures/C-039-second-order-envelope-gaussian-scale-space.md` lines 16, 22 to 27.
- Billy's words (line 16): "you have the absolute gap space, and then you have the gap space relative to what "regression to the mean" in a sense would be with respect to all the loops".
- Statement: ⟨½(R² − c²)⟩ = ½(R̄² − c²) + ½⟨R′²⟩ (part 4, an exact average). g = g_σ + P_σ + δ_σ (part 3).
- Status: conditional result inside a conjecture. Synthetic checks only.
- For us: because σ² is quadratic, fluctuating cells carry a larger mean triangle area than their mean position does. Pulsation adds to the gap.
- Fit: as is, applied to σ².

**L3.6. A cost of reducing the gap.**
- Where: `theory/CURRENT-POSITION.md` lines 193 to 195. APPROVALS line 15 (S30).
- Billy's words (S30): "Section 5 is accurate. Continue to section 6."
- Carrier text (line 195): "Density describes the energy required to reduce a unit of residual space." Also: "The same change in residual volume can require different work."
- Status: approved carrier text. No unit, rule or law is selected.
- For us: the law may carry a cost density for changing σ² (moving between levels). Work and gap change are separate quantities. Together with L1.1, the gap falls only through work.

**L3.7. The cone as positive semidefinite matrices.**
- Where: `records/runs/20261023-measurement-from-a/PACKET.md` line 45 (T2). `EXTENSIONS.md` line 230 (E7e: "departure = −λ_min of the point's 2×2 matrix").
- Statement: (x, y, t) ↦ [[t + x, y], [y, t − x]]; the cone is the PSD set, and det = t² − x² − y².
- Status: run identification, checked. E7e is numerical only.
- For us: det M_q = D² − ρ² = −σ². So 4·Area = −det M_q, and the sign of ⟨q, q⟩ (R1(b)) is the sign of −det. This is a one-line algebraic lemma for R1(b) and R9(c).

**L3.8. The cell as a geodesic of the order's levels.**
- Where: `research/threads/geometry.md` lines 13 to 19 and 26.
- Statement: each strict outside cell p gives a de Sitter unit normal n(p) = Jp/√(‖a‖² − b²). Its cut on the levels inside is a Klein chord. A cell on the surface has a null normal that "cannot be de Sitter-normalized".
- Status: scoped candidate theorem; finite diagnostics passed; not adopted.
- For us: this is R9(b)'s kinematic-space duality (a point of reality names a geodesic of each inside level). The surface case is R9(f): the window closes.
- Fit: needs J (CROSSWALK §1) for the side of the cut.

## L4. Communication, persuasion, two-way coupling

**L4.1. Stigmergy: coupling through a shared object, with no direct link.**
- Where: `theory/CURRENT-POSITION.md` lines 257 to 259. `EXTENSIONS.md` lines 169 to 192 (E5). C-006 and C-010.
- Carrier text (line 259): "Work changes a shared object or environment, and that change affects subsequent work." E5: σ_{k+1} = F(σ_k, w_k), w_k = Π(σ_k); "Shared: each agent g's work depends only on the shared state".
- Status: open conjecture in approved carrier text (S34). E5 is proposed and blocked on a form for work (TC-004).
- For us: this is the coupling R2 and R8 allow. Cells' events register facts in the order (R2(b)); the order's total acts back on every cell through the field (R8(a)). So cells are coupled through the order without any signal from the order.
- Translation: the shared object is the order. Per R8(e), its registered part may act back only through conserved totals. Cell-to-cell detail travels only through pictures (R3, R7).

**L4.2. Interaction gated by window overlap.**
- Where: Wedges.lean lines 261, 268 and 442 (see L2.2). `package/src/obelisk/worlds/rivals.py` line 326 (`hk_substep`, Hegselmann-Krause bounded confidence, labelled "made up, ours").
- Status: proved (Wedges); a rival in a run (HK).
- For us: cells whose windows do not overlap add independently. Bounded confidence couples agents only within a confidence bound ε. A minimal persuasion operator can take ε_JK = α_J + α_K, the geometric overlap of R9 [READING]. R7 then bounds what passes, and perceived persuadability gates its uptake.

**L4.3. A shared potential attracts in angle.**
- Where: `theory/proofs/lean/Obelisk/Attraction.lean` line 521 (`volume_pair_mono_angle`). `records/runs/20261026-attraction-map/PACKET.md` line 23 (T1).
- Statement: the drawn volume of two cells never decreases as the angle between them opens. So under gap descent two cells never push apart.
- Status: proved, in build. The motion is the W-030 law.
- For us: any coupling derived from descent on a shared gap is attractive in direction. That fixes the sign of a gradient-type coupling term.

**L4.4. Factions as locked loops; a latent catalyst of coupling.**
- Where: `theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md` lines 12, 18 to 22 and 30 to 34.
- Billy's words (line 12): "we really are yet to figure out a baseline for the model to represent systematic clustering of cells that then begin to activate in a mini collective".
- Synthetic run: coupling K = 0.4 locks 61 of 64 cells. The gap's standard deviation rises from 0.065 to 0.263 while its mean stays flat.
- Status: conjecture, exploratory run.
- For us: a two-way coupling form (Kuramoto). Its signature is in the variance of σ², not the mean. With R7(c), locking needs both cells persuadable [READING].

**L4.5. Activation is about co-actors.**
- W-082 (L2.5) defines activation through A as "a guiding reference for co-actors". This places coupling to other cells inside the meaning of activation, not beside it.

Obelisk has no information-theoretic account of persuasion. R7 stands alone.

## L5. Lean theorems usable as lemmas

| Lemma (module, line) | Status | Serves | Translation |
|---|---|---|---|
| `reach_refl`, `reach_trans`, `reachCl` (Interior.lean 1206, 1208, 1218) | in build | R2(a): the closed inside is a future set; J⁺(A) is a closure | `Reach q p` is p ≼ q, for the round section, c = 1 |
| `selfDual_iff`, `dual_roundCone_one` (Interior.lean 125, 121); `aperture_selfDual_iff` (Aperture.lean 33) | in build; aperture proved, not adopted (W-073) | R1, R9: c = 1 is the self-dual unit | metric units |
| `dual_trunc` (Interior.lean 195) | in build | the bounded slab does not change the dual | none |
| `apex_right_angle` (Model.lean 104) | in build (T15) | R9(c), (d) | L2.3 |
| `halfWidth`, `mem_wedge_iff_angle`, `WedgesApart`, `wedge_inter_wedge_eq_empty`, `unionGap_union` (Wedges.lean 197, 211, 261, 268, 442) | in build, not in register | R9(b) window; two-cell overlap; additivity | §0 |
| `lpair_eq_pair_reflectA`, `irvL_eq_irv` (WeekFacts.lean 417, 476) | in build | the Lorentz/Euclid dictionary | ⟨q, p̄⟩_M = −B(q, p) |
| `shadowOf_towardA_subset`, `volume_shadowOf_towardA_le` (Heredity.lean 313, 329) | in build | sliding toward A along a ray never enlarges a cell's region | the ray keeps α and scales σ |
| `volume_pair_mono_angle` (Attraction.lean 521) | in build | the sign of a shared-gap coupling (L4.3) | none |
| `Agents`, `Dynamics`, `H1_SurfaceAsymptoticLimit` (Core.lean 68, 107, 122) | in build (definitions) | target separate from configuration; H1 as never-zero | none |
| `gap_lower_bound`, `H1_of_lipschitz` (origin Research.lean 216, 247) | origin, research copy | R4 and R9(d) as dynamics (L3.3) | none |
| `positive_gap_barrier`, `autonomous_no_critical_point`, `autonomous_no_reversal` (origin DynamicsCertificate.lean 85, 56, 69) | origin, kernel-checked 2026-09-20 | the gap never hits zero and never reverses sign under a Lipschitz law | none |
| `action_depends_only_on_observation`, `Regulating` (draft Controller.lean 78, 100) | draft | R3 and R9: a cell regulates on its picture | L2.4 |
| `config_not_determining`, `process_law_kernel_mismatch` (draft StateKernel.lean 61, StateProbability.lean 98) | draft | a configuration-only law loses Markov | none |
| `wsum_small_gain` (draft Nested.lean 113) | draft | nested setpoints: aggregate departure bounded by tolerances | departure → gap |

Nothing in Obelisk's Lean touches R5 to R8 (information, Kolmogorov complexity, reversible rules, the divergence route).

## L6. Run results that constrain a law

1. **Speed equal to the pull reaches the surface in finite time; pull times departure never does.**
   - Where: `records/runs/20261023-where-cells-go/PACKET.md` line 47 (W2) and `records/runs/20261026-lean-proofs/PACKET.md` lines 66 to 68 (T4). APPROVALS line 71 (W-036, "Leave it").
   - Result: near the surface the pull is about (2/3)√(d/t). So d′ = −c√d lands at a finite time, while d′ = −c·d^(3/2) approaches as 1/t² and never lands.
   - Constraint: the restoring rate must vanish at least linearly in the gap (L3.3), or the law breaks R4.
2. **Descent on a gap, scored by gap reduction, checks only itself.**
   - Where: `research/arkenos-reviews/theory-audit.md` lines 47 and 110.
   - Repository text: "Synthetic descent alone passes only a simulation gate."
   - Constraint: our law must predict something observed separately from the gap it descends: an order of events, a sign, or a rival it beats.
3. **Activation as a clock** (L2.7). Unequal activations change routes; a product reading double counts.
4. **Precision bar.**
   - Where: `records/runs/20261025-ident-test-v4/RESULTS.md` (table in INVENTORY-RUNS-RESEARCH §1) and APPROVALS line 67 (W-032, "Ok").
   - Result: telling drawings apart from one cell's motion needs positions to about 0.01. At blur 0.03 the error is 19.8% (one timed window).
   - Constraint: any law scored on positions in reality inherits that bar.
5. **The one real-text test: AGAINST at the bar.**
   - Where: `records/runs/20261028-direction-check-run/` and `records/runs/20261029-real-text-close/LESSON.md`; Hold (W-058).
   - The failure was routed to the instrument, which was never qualified.
   - Constraint: qualify the instrument before scoring a law.
6. **Coupling shows in variance, not the mean** (C-037 run, L4.4).
7. **Asymmetry made nothing more fragile** under distance-decaying coupling (C-038 lines 33 to 37, negative). Constraint: R9's asymmetry needs its own mechanism before it predicts fragility.
8. **A Gaussian scale above the cycles makes change window-invariant** (C-039 lines 37 to 40, synthetic). Constraint on how any oscillating law is read.
9. **Sign predictions under gap descent.**
   - Where: `records/runs/20261029-predictions/PREDICTIONS.md` line 82 (candidate 3) and line 64 (candidate 2).
   - Result: distance from A never increases, proved from Lean plus one calculus step. A covered cell stands still (candidate 4).
   - Constraint: these separate descent from bounded confidence and drift. They are sign tests, ready for our law.

## Sketch of the smallest law (R1 to R9 plus the pieces above)

```
state of cell K in reality: q_K, s*_K, g_K = |q_K s*_K|, Π_K, a_K, trace      [R9; W-022/W-023; TC-016]
order:  dQ/dD = inflow from reality ≥ 0, deposited by cells' work            [R8(b); R2(b); stigmergy CP 259]
field:  E(q_K) from Q and A's imprint by Gauss; felt with weight a_K ∈ [0,1]  [R8(a),(f); W-082; S44 G14; W-055]
picture: Π_K changes only by J's signals with |θ_J−θ_K| < α_J+α_K,            [R3; R7(c),(d); R9(b); Wedges]
         at most min(I(F;O_J), π_K), used only if K perceives J persuadable
move:   K acts on (Π_K, E(q_K)) alone, clock ds = a_K dt, dg_K/ds ≥ −k g_K    [Controller.lean; activation-speed T1; E4]
level:  g_K · |A s*_K| = σ_K²/2: on a level, closing g_K deepens s*_K         [R9(d); T15; where-cells-go W1]
cost:   changing σ_K² takes work at a density; no work, no change in g_K      [CP §5, S30; C-036]
exit:   a cell whose loop stops leaves reality; what it registered stays      [C-036 part 3; R8(b)]
read:   change = normalized Δ∫σ²/2 over the envelope; a function of configuration [TC-018; W-021; S27]
```

## Gaps Obelisk does not fill

- **The field and its source (open item 3, first part).** Obelisk has no conserved current, no Gauss law, no flux theorem for content. Its only flux form is the moving-boundary volume identity of L3.1. What E is and what ρ counts stay open.
- **The picture term F(x, Π) (open item 3, second part).** Obelisk has no law for it, and nothing on persuasion beyond stigmergy (stated, not formalized) and the HK rival.
- **A law of activation.** Obelisk keeps L2 given from outside (W-055) and selects no law. Nothing computes a_K.
- **A law of motion.** W-050 keeps the theory silent. The only law ever run is W-030, for test worlds only. No speed law is chosen (W-034).
- **Information preservation (open item 1).** Nothing.
- **P-S (open item 2).** Nothing direct. Billy's October remark that the inside "cannot be observed directly, only approximated or constructed through some sort of interface" (`sources/primary/interior-author-remarks.md` line 5, not a ruling) fits R3. In October he called the inside "actual reality"; the usable property is the interface, not the label.
- **The shape (open item 4, D-5).** Obelisk's Lean is round only. `aperture` concerns slope, not shape.
- **Signalling and the domain of dependence (R2, R8(c) to (e)).** Beyond `reach_trans`, no causal-order result.
- **R5 to R8 in Lean.** None.
- **Real data for any law.** None: real text is on Hold (W-058).
