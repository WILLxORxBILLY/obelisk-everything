# R5 review: three new Lean modules (statement fidelity)

Reviewer: Starscream. Reference: fold-in 2026-11-10 (lead session 346801cb). No tracker issue, by the lead's decision.
Reviewed: untracked working-tree files `theory/proofs/lean/Obelisk/{WedgeLorentz,LevelMotionFacts,CandidateLawFacts}.lean`, as in the working tree on 2026-11-10. They are not in a commit, so this is a review of a working-tree version, not of a committed one.
I did not run `lake` (told not to; the lead's kernel and axiom results are taken as given). I did not re-derive proofs. This is a read of what each statement says, set against the Python and the prose.

Verdict: **pass with changes**. No finding blocks keeping the modules as research consequences. Seven wording fixes are needed, because several docstrings and names would let a reader take more away than the statements say.

## Findings, ranked

### Must-fix wording

**M1. `exchange_indep_of_unpersuadable` (P1(ii)) is about the exchange term with π held fixed. It is not "an unpersuadable cell does not influence others" in the law.**
- In `lawStep`, the new persuadability `newPi` of cell i reads `litN`, the count of lit neighbours, which is ungated (`excitation` uses `litN`; Python `lit_neighbours`). So a firing of the unpersuadable cell j changes π at j±1. That changes the gates `g(p_{j+1}, p_{j+2})` and so the exchange into j+1 and j+2.
- Cell j's firing also registers in the order (`register_unpersuadable=True`). Every cell reads it as `new_all` and `new_M`/`new_K`, scaled only by the reader's own π.
- The theorem fixes `p` and varies only `a`. It holds for that, and it is the right statement of "the gate cuts the direct link". It is not a statement about the trajectory, and the prose "P1(ii)" invites that reading.
- Fix: the docstring should say "given the persuadabilities p, the exchange current into any cell does not depend on a_j. Indirect influence through the lit-neighbour count in E and through the order is not covered."

**M2. The "admissible gate" statement is not composed with the exchange theorem.**
- `AdmissibleGate.zero_left` and `zero_right` give `g 0 b = 0` only for b ∈ [0,1].
- `exchange_indep_of_unpersuadable` and `exchange_self_zero` demand `hl : ∀ b, g 0 b = 0` and `hr : ∀ a, g a 0 = 0` over all reals.
- No theorem says "AdmissibleGate and p, a in range ⇒ exchange independent". Only `productGate` (zero for all reals) is covered.
- The header line "the general 'admissible gate' statement of UNIFIED §5.4" therefore reaches the exchange only through `hl` and `hr`, which the structure does not supply.
- Fix: either state `exchange_indep` with `p ∈ [0,1]` pointwise and use `AdmissibleGate`, or say "for any gate with g 0 b = g a 0 = 0 for all real a, b (e.g. the product)".

**M3. `badGate` is a counterexample to the letter of UNIFIED §5.4, not to its intent.**
- `badGate = 2·min − 1` is negative, so it is not a "conductance". The source and `integrated_law.py` call g a "mutual conductance".
- "UNIFIED §5.4 is missing a hypothesis" is fair. "The stated hypotheses do not give P1(ii)" is true. A reader could wrongly take it as "the source's theorem is false".
- Fix: say "§5.4 does not state g ≥ 0, which 'conductance' implies; without it P1(ii) fails". Make `AdmissibleGate` clearly the prover's repair, labelled ADDED.

**M4. `lawTraj_symmetric`, `lawTraj_flow_zero` and `lawStep_refl` are about a narrower law than "the law", and the default parameters of the Python do not satisfy the main hypothesis.**
- What is modelled: β = ∞; w_f = w_b (χ = 0); one nearest-neighbour link; endogenous π, close-then-open, multiplicative; two species; `register_unpersuadable=True`; per-cell θ, G, π₀ and an arbitrary symmetric gate.
- The Python default is χ = 0.5, and the stochastic default is a finite-β noisy field. So `lawTraj_symmetric` is a theorem about a non-default configuration.
- `hP : P.refl 0 = P` holds when θ, G, π₀ are constants (the scalar defaults), so it is satisfiable.
- It fails for the quadrant-valued constants of Ruling 3. `quadrant_cells` puts outer at {−3..2}, which is symmetric about j ↦ −1−j, not j ↦ −j. Mapping O to S then also forces v_O = v_S.
- A single-cell trigger at cell 0 is `rf 0`-symmetric, but not symmetric under the half-cell mirror c = −1 that the header mentions ("Fix 2"). So the c = −1 case needs a two-cell input.
- `lawTraj_flow_zero` follows from `lawTraj_symmetric` plus an algebraic identity. It adds nothing dynamical. The zero-flow statement is mere symmetry, not "no clockwise drift".
- Fix: the header says "T6 … default nearest-neighbour links" but not "χ = 0, which is not the Python default". Add that, and "uniform constants".

**M5. `piStep_mem_Icc`, `calRelax_mem_Icc` and `fatigue_bounded` are one-step or one-quantity invariants. They are not composed along `IsLawTraj`.**
- No theorem says "along a law trajectory π stays in [0,1]". That needs γF ≥ 0 (from `fatigue_bounded` with φ ≥ 0, τ ≥ 1) and αE ≥ 0.
- E ≥ 0 is only an explicit hypothesis, `lit + I ≥ 0` in `excitation_nonneg`. Python does not force it: a negative outside amplitude is accepted, and the Lean file says so.
- `fatigue_bounded` bounds one species at one cell by max(F₀, cτ). π uses F_M + F_K, which is bounded by twice that. The sum is not stated.
- Fix: say "one step, given the hypotheses listed". Do not say "along the law".

**M6. `LevelMotionFacts.gap_replace_le` (T7) is not about the level motion, and the header does not say so.**
- The level motion holds σ² and azimuth fixed and changes height. T7 holds height and azimuth fixed and shrinks departure (a different move: horizontal toward the cone). The T7 hypotheses `hh : q.height = p.height` and `hd : q.direction = p.direction` make that plain.
- A reader coming from the T6b "direction is not settled" will take T7 as the settlement. It is not.
- Where `DomResp` is proved: `Cdir`, `convexHull`, `shadowCl` (Interior.lean 1086, 1251, 1255). `reachCl` is proved not to be (1283).
- For `sectorCl` there is no `DomResp` theorem in the library. For sweep rules, none was found either (I grepped `DomResp` over `*.lean`). So `gap_replace_le` is instantiated only for hull and shadow (`hull_gap_replace_le`, `shadow_gap_replace_le`).
- "Any dominance-respecting rule" is correct as stated, but empty for sector and sweep until a `DomResp` proof exists.
- Fix: add "this is a different move from `Cell.move`; it does not decide the sign of the gap change under the level motion; DomResp is proved for hull and shadow only".

**M7. T6b's "the enclosure lemma cannot order these gaps" is proved only for singleton configurations.**
- `p ∉ drawn Dr {q}` does not imply `p ∉ drawn Dr (X ∪ {q})`: other places in X may cover p. With other places the enclosure could hold.
- The tent rule gets one direction only: the new place's shadow does not contain the old. The other direction is not claimed.
- Fix: "for a lone place under the sector rule neither encloses the other; under the tent rule the new does not enclose the old; with other places present nothing is shown."

### Notes

**N1. Fidelity of `CandidateLawFacts` definitions against the Python.** The reference is `integrated_law.py` / `field_law*.py` at the handoff copy.

| Lean | Verdict | Detail |
|---|---|---|
| `piStep` | FAITHFUL | Matches `update_pi`, `close_then_open`: close with F_M + F_K read before the update, relax to π₀, open by E. Floating-point versus ℝ only. |
| `excitation` | FAITHFUL | `(lit + ext)(1 + κπ·new_all)`, multiplicative form only. The additive form and the 13:56 `open_then_close` are covered separately (`piStepOpenThenClose`). |
| `calRelax` | FAITHFUL | `π₀ + q(π − π₀)`, q = (1−λ_cal)^dt. Not part of `lawStep`. |
| `productGate`, `exchange` | FAITHFUL for the single d = 1 link | Gate arguments in the right order (up-link `g(p_i, p_{i+1})` with w_f·a(i+1); down-link `g(p_{i−1}, p_i)` with w_b·a(i−1)). Dropped: longer links (Ruling 4), the 3D `ConeField.exchange` override, and π̂ perceived persuadability (UNIFIED §5.12, not in this Python). |
| `fatigueStep` | FAITHFUL | `F(1 − 1/τ) + φ·a`, with a the activity at the start of the moment (old a), as in the Python. |
| `refStep` | FAITHFUL | `ref = 0 ∧ fire` gives R; otherwise max(0, ref − 1). |
| `lawStep` | SIMPLIFIED | Order within a moment is right: the π update reads old a and F and the new reads, then the gates use the new π, then the margin uses the old a. Dropped: noise (β finite), the clock `GatedClock`, calendar relaxation, `register_unpersuadable=False`, links d > 1, the exogenous-π branch (`pi_fn`). The default χ = 0.5 is not modelled (w_f = w_b = w; in Python, w_f = 1 + χ). |
| `readR`, `newRead`, `depX`, `depAll` | FAITHFUL | Retarded sum `Q + Σ cum(s − d)`, initial `read_prev` (Q_A for all, 0 for M and K), and the deposit at s+1 from the new a. One generalisation: Lean allows a nonzero S 0, while Python starts at zero. |
| `IsLawTraj` | FAITHFUL, no existence theorem | `S(s+1) = lawStep (S s) (inputs from S ≤ s)`. By inspection `lawInputs` at s reads only S u for u ≤ s, so it is well-founded and inhabited. Lean has no theorem showing it. The symmetry theorem is not vacuous in principle. |
| `flow` | ENCODING | `Σ a_j(a'_{j−1} − a'_{j+1})`, "of Proposition 2". Not a flux defined in the Python. |
| `rateQ`, `lean`, `arrow` (T5) | Not about the code | Algebra of a 4-state circulant. It matches PROOF-DYNAMICS Thm 1 (checked: signs and (−i)^j). It says nothing about the coded field. |
| `share` (T4) | ENCODING | Abstract relation `rests`. Uses m/M, while the source's y = 2m/M − 1 is a monotone transform. Not tied to any Obelisk object. The "interior share" of Obelisk is a different thing with the same word. |

**N2. What each headline theorem establishes.**
- `piStep_mem_Icc`: one close-then-open step lands in [0,1] when γF ≥ 0, αE ≥ 0, λ, π₀, π ∈ [0,1]. It is not an invariant of the trajectory.
- `calRelax_mem_Icc`: a convex mix of two points of [0,1] stays in [0,1]. Trivial.
- `fatigue_bounded`: a single F obeying the coded recursion with a ∈ [0,1] stays in [0, max(F₀, cτ)] for τ ≥ 1, c ≥ 0.
- `RefTraj.silent`: a single unit's refractory counter, driven by an arbitrary decision stream, is silent for R moments after firing. It is stated of an abstract `RefTraj`, not tied to `lawStep` (the tie is by inspection).
- `exchange_indep_of_unpersuadable`: see M1 and M2.
- `lawStep_refl`, `lawTraj_symmetric`, `lawTraj_flow_zero`: see M4.
- `lean_rateQ`: algebra of the 4-state circulant. It says nothing about the code.
- `share_insert_*`, `share_mono`, `share_not_ratchet`: finite counting facts about an abstract share. "Not a ratchet" is shown by one concrete instance (rests = equality on Fin 2). Not tied to any rule or to Obelisk's `iotaE`.
- `exchange_badGate_depends`: a numeric instance on the ring of 3 showing P1(ii) fails for a negative gate. See M3.

**N3. `WedgeLorentz`.**
- `Precedes p q : ‖v_q − v_p‖ ≤ D_q − D_p` matches UNIFIED §3.7 and R1 ("A ≼ p iff p ∈ C_N", with p below A): the direction is right (q is deeper, "downstream").
- `lform_eq_neg_lpair` ties `lform` to the library's `lpair`, so the form is Obelisk's up to sign.
- The trichotomy is exhaustive and exclusive as stated, but only because σ_pσ_q > 0; it needs `OutBelow` on both points. Surface cells (D = ρ, so σ = 0) are excluded by hypothesis: `OutBelow` is strict, `halfWidth` is 0 there, and `nform` would divide by zero. This is stated in the header. Cells in `Cell` are strictly outside, so nothing real is lost, but `Place.Outside` of the library is not checked here against strictness.
- `wedgesApart_iff_fails_above_A` (h = 1.9, D < 0) concerns points above A. `Cell.depth_nonneg` and `Place.height_mem` put every cell and every `Place` at D ≥ 0, so the counterexample does not touch cells. It only shows the hypothesis `0 ≤ D` is needed for the `Point`-level theorem.
- `Apart`, `Crossing` and `Nested` are defined by the sign of L against σ_pσ_q. The set-level link is shown only one way: `wedge_subset_of_nested` goes from the angle inequality to inclusion, and `Apart ↔ WedgesApart` is proved. "Crossing means the wedges overlap and neither contains the other" is not proved as a statement about the sets `wedge p`, `wedge q`.
- Precedes is the light-cone reading (UNIFIED P-L), labelled not adopted. `precedes_nested` (L ≥ σ_pσ_q) is stronger than the source's "less than 90°". It follows from the source's own inequality, so it is a sound sharpening, not an inconsistency.
- None of these concern the coded law, whose links use window overlap, not ≼.

**N4. `LevelMotionFacts`.**
- `exitRate`: a sufficient total rate, not the exit time. `max 0 (log(d / min 1 (σ²/4)) / η)`; for η = 0 Lean's x/0 = 0 would give exitRate = 0, which is why the theorems demand `0 < η`.
- The default η_g = 0 in `cone_3d_law.py` means cells never move. The "leaves the slab" theorems (T2) have content only for η > 0.
- `applyRates` treats the rates as an arbitrary list of non-negative numbers. Nothing shows the coded rates π·u sum to `exitRate`, or are bounded below it.
- `LevelBelow`, `tilt` and `exitRate` are the prover's definitions and are not labelled ADDED.
- T6a (`iotaE_move_lt`) is about the singleton "interior share" of a lone place through `interior_share_relDep`. It needs the cell in the slab before and after.
- `tilt` is the tangent of the tilt (ρ/D), and the file calls it "tilt" in places and "tan(tilt)" in others. Naming is loose; the maths is right.

**N5. Unlabelled encodings (the prover's own choices, not marked ADDED).**
- `WedgeLorentz`: all new defs are labelled ADDED (`depthA`, `lform`, `sep`, `nform`, `OutBelow`, `Apart`, `Crossing`, `Nested`, `Precedes`). This is the best of the three.
- `LevelMotionFacts`: `LevelBelow`, `tilt`, `exitRate`. It depends on `Cell`, `move` and `applyRates` from `ConeDynamics.lean`, which is also untracked, not in this review, and imported by the modified `Obelisk.lean`. The header's "Obelisk's own objects" then holds for `Point`, `Place`, `halfWidth` and `drawn`, but not for `Cell`, which is the DYNAMICS-SPECIFICATION encoding.
- `CandidateLawFacts`: none of the following is labelled ADDED individually. The header says "candidate law, adopts nothing" globally, which helps. The list: `piStep`, `piStepOpenThenClose`, `excitation`, `calRelax`, `productGate`, `StatedGate`, `AdmissibleGate` (a repair), `badGate`, `exchange`, `fatigueStep`, `refStep`, `RefTraj`, `share`, `arrow`, `lean`, `rateQ`, `Sp`, `LawParams`, `LawState`, `LawInput`, `litN`, `newPi`, `drive`, `margin`, `lawStep`, `rf`, `refl`, `ringDist`, `cum`, `readR`, `depX`, `depAll`, `newRead`, `lawInputs`, `IsLawTraj`, `flow`.
- The name `lean` in `CandidateLawFacts` (a complex compass lean ℓ) collides in meaning with `Cell.lean` (distance ρ from the axis) in the other module. Different namespaces, but a reader will confuse them.

**N6. Headers and doc-comments.** I found no claim of adoption, approval, "original" or "verified". The headers say candidate, not adopted, not imported by `Obelisk.lean` (true for all three). Remaining over-reach:
- `CandidateLawFacts` header: "states consequences of a CANDIDATE law" is accurate, but individual docstrings say "as coded" (piStep, exchange, fatigueStep) and "**T6 (Proposition 2, deterministic form)**". The "as coded" is true for the single step; the "Proposition 2" label implies the source's statement is covered, but the source's is the ensemble statement at finite β, which is not modelled (the file says so).
- `LevelMotionFacts` header: "what the level motion does, measured on Obelisk's own objects" (see N5 on `Cell`).
- `WedgeLorentz`: "**Theorem C(b), as the source states it**" is accurate for the round section only, and stated so.
- Application leakage: none found. Simulation assumption promoted to theory: the one to watch is T2's "leaves the slab", which comes from the Python's unbounded D with no clamp; it is a property of the candidate move, not of Obelisk.

## Adversarial cases tried (by hand, no build)

- A gate with g(0, b) ≠ 0 for b > 1: `AdmissibleGate` does not exclude it, since it only constrains [0,1]², and `exchange_indep` would then not apply. Only a typing gap, because p ∈ [0,1] in the law (M2).
- A sector/sweep rule that is not dominance-respecting: `gap_replace_le` is silent about it, and the instance theorems exist only for hull and shadow (M6).
- Unpersuadable cell j firing next to a persuadable i, in the full `lawStep`: p_i depends on a_j through `litN`. So the "P1(ii) cut-off" does not hold for the trajectory (M1).
- Quadrant-valued θ with c = 0: `hP` fails, so `lawTraj_symmetric` does not apply (M4).

## Not checked

- No build or axiom check (lead did; I did not repeat it).
- The proofs themselves.
- `ConeDynamics.lean` (untracked, imported by `LevelMotionFacts` and by the modified `Obelisk.lean`): I did not read the whole file, only `Cell`, `move` and `applyRates`. It is not under this brief.
- `cone_3d_law.py`'s `ConeField` overrides (exchange, lit_neighbours, step) beyond the header, and `clock_gate.py` in full.
- Whether `Place.Outside` is strict (`Interior.lean` grep did not return the definition); relevant only to the surface-cell remark in N3.
- The AUDIT-REPORT claims (§2.1, §4.2, §4.5) beyond the lines needed to check what the Lean statements say.
- Float versus real behaviour of the Python (the Lean is over ℝ).
