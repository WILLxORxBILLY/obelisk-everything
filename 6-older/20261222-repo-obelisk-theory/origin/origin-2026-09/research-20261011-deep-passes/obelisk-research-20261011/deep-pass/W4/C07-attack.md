# W4 attack on C07: the state space as the shared medium (F5.lean)

**Status:** PROPOSED research review. Nothing here is Obelisk theory (CANON §0 rule 1). I did not edit the finalist's files. My own Lean check is in `lean-test/Obelisk/Deep/W4C07Attack.lean`: EXIT_STATUS=0, no `sorry`, axioms `[propext, Classical.choice, Quot.sound]`.

**Verdict: REPAIRABLE. Score after attack: 4/10.** The mathematics is correct and checks in Lean. But almost every theorem is a standard order-theory fact under a new name. One plain-language premise (D6) is weaker than what the ratchet needs, and the Lean shows the gap (counterexample below). The hypothesis HY-C07a is automatic in the very systems named for testing it. The "measurement" and "drawing rule: served" claims overreach.

---

## 1. Lean audit

| Check | Result |
|---|---|
| Re-run `leancheck.sh Obelisk/Deep/F5.lean` | EXIT_STATUS=0, 0 errors (linter warnings only) |
| `sorry` count | 0 |
| `#print axioms` (22 lines) | all `[propext, Classical.choice, Quot.sound]` |
| No `axiom`, `opaque`, `unsafe` declarations | confirmed |

**Do the statements say what the dossier claims?** Mostly yes. The mismatches:

1. **D6 vs `stepMap` (material).** D6 and the "plain" summary define screening as "a cluster's next places depend on *everything else* only through the state space", which lets them depend on the cluster's *own* places: `P_g(k+1) = next_g(P_g(k), drawn(P(k)))`. The Lean dynamics is `Φ X = Rsp (drawn D X)`. That is **total** screening: the cluster's own places are also seen only through the state space, and every place not re-expressed is erased. The ratchet needs the total form. **Counterexample (my file, `own_screened_breaks_ratchet`, convex hull):** take `next(own, S) = g '' own`. It is monotone in own places, constant in S, and screened from everything else. Here g sends q0=(2,0|h=0) ↦ q1=(4,0|0) ↦ q2=(0,4|0). Step 0 keeps q0 enclosed (q0 ∈ hull({q1} ∪ cone)). Step 1 erases (q1 ∉ hull({q2} ∪ cone)). So the D6-screened monotone class does **not** carry `encl_after_ratchet` or `ratchet_up`. The dossier's ADDED item 3 ("the dynamics factors through the drawn state space") is the correct premise, but the plain text and D6 state a weaker one.
2. **`attracts_below_places` has no hypothesis `X₀ ⊆ X*`.** The Lean theorem holds for *every* start X₀, which is stronger than the dossier states. That reveals why it holds: `build_le_traj` puts the build from ∅ below every trajectory. "Re-occupation after removal" is therefore just "every trajectory dominates the build". The removal disturbance plays no role.
3. **Window theorems.** `window_L3_nonpos_after_ratchet` ties the records to steps i ≤ j only by hypothesis (`h0`, `h1`). Nothing links W.start < W.stop in M to i ≤ j, and the theorem never uses the window's verdict. Mathematically it amounts to "g_i ≤ g_j ⇒ n(g_i − g_j) ≤ 0". The phrase "on the State Law's own data" is a wrapper. This is correct but adds nothing beyond monotonicity of n (A11).
4. **`drawn D X` is not a `StateSpace`.** Nothing imposes measurability, the slab (A7), finite volume (A8, assumed via `hfin` only where needed), places on or beyond the surface and off the apex (A13), or places on their content's ray (A10). `Rsp` may output places inside the cone or at the apex. The universal theorems remain valid, because they range over a superset. But "the state space" is used for an object that may violate A7, A8 and A13, and the gap uses outer measure on possibly non-measurable sets.
5. **Not in Lean:** D14 `Stigmergic` and the `Screened` predicate (both prose only), and the claim that a cycle with unequal gaps reads positive (the dossier admits this one).

**Satisfiable hypotheses (non-vacuity).**
- Ratchet: satisfiable. In `deposit_build`, ∅ ⊆ drawn(anything) gives the enclosing step at k=0.
- Attraction and Kleene: satisfiable (`deposit_attracts`, `hull_chainUnion`, `hull_finite`).
- Swap cycle: satisfiable (`hull_swap_cycle`). The periodicity hypothesis `hper` of `cycle_comparable` is not instantiated in Lean, but it follows from `hull_swap_cycle`.
- `positive_needs_erasure_before`: **no Lean model with a positive reading is given**, so its premise is not witnessed. A witness exists on paper: a constant response {P}, started from a far place F with F ∉ hull({P} ∪ cone) and hull(F) larger. That needs a volume comparison the file does not attempt. The premise is not shown to be vacuous, and it is not shown to be inhabited.

## 2. Ruling conflicts (S10–S52, CANON §0, approved text)

- **Selection by the back door (rule 5, §12/S50, §8 "measurement ... open").** Consequence 4 and "Drawing rule (§12): served / Measurement: served" call the silence result "a measurement route that selects no rule". In fact:
  - `drawn_eq_of_silence` is circular as measurement. `Silent` is *defined* by observing the state space, so "silences determine the rule" says only that the rule determines the rule.
  - The non-circular results (`steer_certifies_outside`, `mem_drawn_iff_probe`) certify exteriority relative to **whatever region the system's responses factor through**. Identifying that region with the theory's state space (the representation drawn around the aggregate expression, C05/S50) operationally fixes the drawing rule as "the system's own screening closure".

  That is a candidate measurement method and a candidate drawing-rule criterion. It is acceptable only if labelled as such (ADDED/candidate). It must not be filed as "served" or "selects no rule".
- **Governing dynamics (S27).** `Φ X = Rsp(drawn X)` is a specific dynamics form: deterministic, synchronous, memoryless replacement, factored through the drawn region. It is labelled ADDED (D8), which is fine. But "Governing dynamics: served" overstates: the results constrain one ADDED dynamics class, not the open item.
- **S48.** Calling X* "half of S48's attractor property" overreaches. S48 defines an *agent* as a cluster with an attractor reference state. X* is the least fixed point of the joint step map, not tied to any cluster. The "return" is just Kleene iteration from below. The multi-agent form also calls the index g an "agent" without showing that any g has an attractor; it should say "cluster".
- **S41 (notation hazard).** The dossier and Lean name a sample place "A" (`ptA`; "the build ∅ → {A} → {A, B}"; "midpoint of A and B"). In Obelisk, A is the axiom at the apex. "{A} is expressed" or "the build reaches {A}" reads as placing or computing A. Rename the places (P, Q).
- **Interior item (§3 of CANON, Will's newest words).** Consequence 6 ("the cone's interior carries no coordination") is an artifact of construction. The cone is inside every drawn region (A5), so it is silent by definition. Do not offer it as bearing on the interior item.
- No conflict found with S41 proper (A is never set or computed), S45/A11 (all admissible n), S42/T4, or S46 (steps are an allowed choice).

## 3. Hidden laws or assumptions not labelled ADDED

1. **Total screening with full erasure** (own places seen only through the state space; nothing persists unless re-expressed). This is stronger than the labelled D6, and the ratchet depends on it (counterexample above).
2. **Synchronous replacement**: the whole configuration is replaced at each step. No persistence of traces in the medium. Stigmergy's shared object normally *persists* independently of the next step's expressions. Here the medium has no memory beyond the current places.
3. **Unconstrained places**: no A10/A13/A7 restriction on `Rsp` outputs or on X.
4. **Outer-measure gap**: no measurability of drawn regions.
5. Identification of the system's coordination medium with the theory's state space (see §2). This is partly covered by ADDED item 3 but used beyond it in the measurement claims.

## 4. Language (S28 item 5; rule 3)

- "feedback": not used. "who/someone/participant": not used.
- "agent responds" for the index g: use "cluster" (S48 reserves "agent" for clusters with an attractor).
- "stimulates" (Lean docstring of `depositRsp`), "inhibiting", "withdrawal", "positive stigmergy": acceptable only as quoted literature words. Map them to "the response's output grows with the drawn region" in theory statements.
- "silent", "steer", "probe/test expression": acceptable as geometric/physical, but "test expression" implies an intervention method. Label it application-side.
- Place named "A": collision (see §2).

## 5. Triviality

**Essentially yes: known results under new names.** The setting is new; the theorems are not.

| Claim | Known form |
|---|---|
| `silent_iff_mem`, `silentRegion_eq` | Any closure operator: x ∈ cl(Y) ⇔ cl(Y ∪ {x}) = cl(Y) (textbook; confirmed in search) |
| `exposed_iff` | The *definition* of an extreme point of a closure system: x ∈ A, x ∉ cl(A \ {x}) (convex geometries; confirmed in search) |
| `drawn_eq_of_silence`, `drawn_le_iff_silence_le` | Restatement of the above; circular as measurement |
| `steer_certifies_outside` | Contrapositive of function congruence given screening |
| `ratchet_up/down` | Monotone map on the preorder X ≤ Y :⇔ drawn X ⊆ drawn Y: x ≤ f(x) ⇒ the orbit increases |
| `positive_needs_erasure_before` | Contrapositive of the ratchet |
| `cycle_comparable`, `cycle_step_enclosed_fixed` | Standard: in a monotone system, comparable points on a periodic orbit coincide |
| `swap_cycle` | Monotone maps on non-total orders have non-trivial cycles (standard) |
| `self_consistent`, `joint_self_consistent` | Knaster–Tarski |
| `lfp_eq_iUnion_build`, `build_gap_tendsto` | Kleene (ω-continuity) plus continuity of measure from below |
| `attracts_below(_places)` | Squeeze between the bottom iterate and the lfp (the Milgrom–Roberts uniform bounds pattern) |
| `joint_residual_hull` | hull(X ∪ Y) ⊋ hull X ∪ hull Y (elementary) |

The only non-standard content is the readout: L3's sign through n's monotonicity. That step is immediate. The dossier's own "honest assessment" concedes most of this. Test 5 of the bar (new) is not met; test 2 is met only as conditional corollaries.

## 6. Testability (bar test 4)

- **HY-C07a is automatic in its own named test systems.** The systems named are "decay set exactly to zero", "construction without removal" and "irreversible attachment". In all of them, places persist. My Lean `accum_gap_mono` proves the result directly. For the accumulating dynamics X_{k+1} = X_k ∪ R(drawn X_k), with **any** response R (no monotonicity), the gap never decreases, so no window ever reads L3 > 0. In those systems the monotone-response premise does no work. The ratchet's content (an enclosing step locks the sign *despite* erasure) arises only in replacement dynamics with erasure, and none of the named systems has that.
- The dossier admits that a falsifier "refutes the application's premises". So HY-C07a tests whether the declared model fits the system (screening, monotonicity), not a law about the world. HY-C07c is likewise a direct test of the screening premise. That is legitimate, but it should be stated as a premise test, not a prediction.
- HY-C07b (termite breach repair) is a weak test bed. Real repair involves pheromone decay and removal, so it is neither monotone nor accumulating, and the dossier's own source notes that construction stimuli remain contested.

## 7. Prior art (5 web searches; public literature only)

| Source | Verified? | Overlap |
|---|---|---|
| Hirsch & Smith, "Monotone maps: a review", J. Difference Equ. Appl. 11 (2005) 379–398, DOI 10.1080/10236190412331335445 | Bibliographic record verified. The unordered-cycle statement was **not** found in the retrieved text | Cycle results (`cycle_comparable`): the standard monotone argument |
| Convex geometries / closure systems: extreme point = x ∈ A, x ∉ cl(A \ {x}); unique minimal spanning set = ex(C) under anti-exchange (arXiv 2506.24052 and survey sources returned by search) | Verified (definition text in the search results) | `exposed_iff` is this definition; `silent_iff_mem` is the closure identity |
| Milgrom & Roberts (Econometrica 1990); Vives (J. Math. Econ. 1990): least/greatest equilibria reached by iterating best responses; bounds uniform in x₀ (as cited by a later Tarski-based best-response paper) | Verified via secondary sources | `lfp_eq_iUnion_build`, `attracts_below`, the multi-agent form |
| Kleene / Cousot–Cousot iteration: bottom-up iterates of an ω-continuous monotone map stabilise at the lfp at ω | Verified (arXiv 2008.08828 and lecture sources) | `lfp_eq_iUnion_build` exactly (ChainUnion = ω-continuity) |
| "Ledger-State Stigmergy: a formal framework for indirect coordination ..." (arXiv 2604.03997) | Existence verified; content **not** read | Possible formal stigmergy model with a medium/trace operator; overlap unknown |

## 8. Required repairs

1. Replace D6 and the plain "screened" sentence with **total screening**: the next configuration depends on all places, own ones included, only through the drawn state space, and unexpressed places are erased. Label it ADDED. Cite `own_screened_breaks_ratchet` for why the weaker form fails.
2. Re-target HY-C07a to **replacement dynamics with erasure**, or state that in accumulating systems the result is automatic for any response (`accum_gap_mono`) and so tests nothing about monotone coordination.
3. Downgrade "Measurement: served" and "Drawing rule: served". State that `drawn_eq_of_silence` is circular as measurement, and that steering certifies exteriority only relative to the system's own screening closure. Label identifying that closure with the theory's state space as an ADDED candidate (rule 5).
4. Restate `attracts_below_places` honestly: it holds from any start, because every trajectory dominates the build. Drop "half of S48's attractor property", or tie X* to a cluster and prove a two-sided or neighbourhood property.
5. Rename the places `ptA/ptB` and "A, B" in the prose (S41 collision). Replace "agent" for the index g with "cluster".
6. Restrict `Rsp` outputs to places outside the cone and off the apex (A13), and drawn regions to the slab (A7), or state explicitly that the class is a superset of admissible state spaces. Note the outer-measure gap.
7. Drop consequence 6 (interior carries no coordination) as a by-construction artifact.
8. Either give a Lean witness of a positive reading (inhabiting `positive_needs_erasure_before`) and of a cycle with unequal gaps, or mark both as derived only.
9. Retitle as what it is: a conditional reading of Tarski/Kleene and monotone-cycle facts for a closure-type medium. It is not a new primitive or law.

## 9. Summary

C07/F5 is sound, fully checked Lean with honest ADDED labels on most premises. It correctly refutes the W2 claim that medium-carried cycles need non-monotone responses. As a breakthrough candidate it is weak:
- Each theorem is a textbook closure or monotone-map fact.
- The ratchet needs a stronger screening than the plain text states, which my Lean counterexample shows.
- The headline hypothesis holds automatically in the systems proposed to test it.
- The measurement/drawing-rule claims select a rule operationally while saying they select none.

It is repairable as a correct conditional note; it is not a new law.
