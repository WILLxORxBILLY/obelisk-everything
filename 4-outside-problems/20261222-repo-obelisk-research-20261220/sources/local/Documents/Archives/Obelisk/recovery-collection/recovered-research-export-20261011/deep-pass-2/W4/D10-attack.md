# W4 attack on D10: the polar state space and the exchange law

**Status: PROPOSED research, deep pass 2, wave 4 (attack). Nothing here is Obelisk theory.** I did not build D10. I read CANON.md in full, the dossier `W3/D10.md`, `Deep2/G1.lean`, the pass-2 cluster file and the relevant parts of `Deep/Breakthrough.lean`.

**Verdict: REPAIRABLE. Score after attack: 4/10** (the dossier presents itself as roughly 6).

---

## 0. In plain words

- **What holds up.**
  - The Lean half builds, with 2 `sorry` and clean axioms.
  - The two size laws are true. I checked both proofs line by line and re-ran an independent numerical check.
  - S# really is the widest drawing that leaves the ruled interior unchanged.
- **What breaks or shrinks.**
  1. S# cannot draw every state the theory allows. S49 and A13 allow expressions at A's level, away from the apex. For those states S# has infinite volume. Calling the fix "ADDED" hides a change to a ruling. It needs Will's ruling (R-a), or S# must be stated as a partial candidate only.
  2. The headline "the recorded gap alone brackets the interior" is almost empty. The lower bound g·cos²ψ(3g) never exceeds **0.060**, which is ι ≤ 0.058, for any gap. It falls to 0 as the gap grows. So from the gap alone you only learn IRV ≤ 2g, and the gap-alone growth certificate can fire only when the start gap is below about 0.030.
  3. The exchange law has close prior art the dossier did not find. Florian's area-sum inequality covers exactly this setting: for a planar convex K containing the unit disk, |K| + |K°| ≥ 6. D10's 2|K| + |K°| ≥ 3π is a two-line weighted relative in the same family.
  4. The "exact pinning" κ_ex = M/(1−λ) is true by definition: λ and M were defined so that it holds. Its only content, M ≥ H⁻², is the reverse law restated.
  5. **Pathology (not stated in the dossier).** Under S#, an expression very near A's level with a tiny departure, so nearly fully compatible, makes a gap larger than the whole cylinder room. One far-departed expression at the base makes a gap about 14 times smaller. This sits badly with S51 ("departure measures compatibility").

---

## 1. Ruling conflicts

| # | Conflict | Severity |
|---|---|---|
| R1 | **A13 / S49 (review item 3).** Will reserved only the apex for A: "expressions may sit exactly on the surface, except at the apex". A point at height 1 with axis distance > 0 is a legal expression. Lean `polarDrawn_volume_top_of_level` shows S# then has volume ⊤, so A8 fails. A drawing rule (§12, G08/S50) must give a state space for every legal state. "ADDED: every expression strictly below A's level" is therefore **not an added assumption but a restriction of a ruled ontology**, i.e. a ruling change (D04's R-a). The dossier names the conflict but files the fix under ADDED (§7 item 2). The fix must be presented as a ruling question for Will, or S# must be stated as a *partial* candidate defined only on states below A's level. | high |
| R2 | **S45 cylinder candidate.** Under S#, the T10 check that n(x) = x/(2π/3) satisfies A11 fails: gap# exceeds 2π/3 for states inside the cylinder. The dossier states this (cost iii). It is not a conflict with theory, because the cylinder is a candidate. | low (disclosed) |
| R3 | **S51 / A12 in spirit.** Under S#, the gap is unbounded in a way that has nothing to do with absolute departure. Recomputed: depth s = 0.001, departure δ = 0.01 gives **gap# = 3.16**, more than 3× the cone volume and more than the room 2π/3. Depth 0.01 with δ = 0.05 gives 1.50. The base expression with δ = 1 (pass-1 place A) gives 0.228. No ruling says the gap must be monotone in departure, so this is not a formal conflict. But the theory's only ruled measure of "how far from A's ideal" is departure, and under S# that measure barely moves the gap compared with height near A. The dossier frames cost (ii) as "relative departure only" and does not state this consequence. | medium (undisclosed) |
| R4 | **CANON §0 rule 5 / §12: no drawing rule selected.** Respected. S# is labelled a candidate throughout. But "H1 settled across layers" (§5 item 3) and "open_items_closed: H1 encodings…" overstate: every result is conditional on a candidate drawing and on the R1 restriction. Nothing is closed. | low |
| R5 | S41 (A never computed), L2 never computed, ι/IRV/κ_ex kept out of L3/V/State Law (3b limits) | **no conflict found** |
| R6 | 3b "conditional theorems under dominance-respecting drawings" | correctly extended (Lean `polarCl_domResp`), no conflict |

## 2. Hidden assumptions not labelled ADDED

1. **The state space is independently measurable.** HY-D10a and HY-D10a′ need "an independently measured envelope / gap". The theory receives gaps in records. It has no rule that a state space is observable apart from a drawing rule (§12 leaves the drawing open, and §8 leaves measurement to the application). This measurement presupposition needs an ADDED label.
2. **"A system is polar-drawn" read as a fact about the system.** The hypotheses treat the drawing rule as an empirical property of a system. In the theory, the drawing rule is an open choice inside the theory. Testing "which drawing fits" turns a §12 theory choice into an application measurement. That is permissible, but it should be labelled ADDED.
3. **The same drawing at both records.** B3–B5 assume the application declares S# at both records of a window, and that both states stay below A's level. ADDED 5 covers declaration, but not constancy across the window.
4. **Lipschitz support function and integration by parts.** The area formula ½∫(h² − h′²) is used with h only Lipschitz: P has flat tangent edges, so h has kinks. It is valid, but it is used without comment. This is minor.
5. **"Unconditional" H1 transfer** still needs R1's restriction at every moment considered, and a fixed drawing across moments. Calling it "unconditional" (§1 table, consequences) is inaccurate.

## 3. Language

- "S# **reads** only directions from A", "its gap cannot **see** absolute departure", "the gap and L3 **see** relative departure only", "what one record **tells you**". These are perceptual or human verbs in candidate theory statements (S28 item 5; no-anthropomorphism rule). Replace them with "S# depends only on directions from A" and "gap# is a function of relative departures only".
- "Will's cylinder" in candidate statements. S34 item 8 says to attribute positions by ruling number (S45), not by name.
- No "feedback". No people, participants, receptors or "who" in theory statements. "Front", "swelling", "roughness" and "probe" are geometric or classical-physics words and acceptable.

## 4. Triviality: known results under new names (pass 1's failure mode)

| Claim | What it is |
|---|---|
| G1.2–G1.3 Galois pair, maximality, characterization | The antitone Galois connection of polarity: S ↦ dualIn S. `faithful_iff` and `polarDrawn_maximal` are its unit/counit. The proofs are 3–5 lines. This is the bipolar theorem restricted to a slab. Pass 1 already had dual cones; this is "dual of dual". |
| G1.5 S# = Cdir ∩ slab | Bipolar = closed conic hull. Pass 1 had Cdir as a closure operator and `cdir_domResp`. Cutting it at the slab is a small step. The proof is the longest in the file, but it is routine. |
| G1.6 polarCl DomResp | Immediate from pass-1 `cdir_domResp` (3 lines). |
| G1.12 exchange law | 2|P| + |P°| ≥ 3π for convex P ⊇ D. It follows from h⁻² ≥ 3 − 2h (the tangent line of a convex function) and A ≥ rL/2 with r = 1. This is two classical lines, in the same family as **Florian's area-sum inequality |K| + |K°| ≥ 6 for K ⊇ B²** (§6). |
| G1.13 reverse law | A pointwise comparison ρ_P ≤ h ≤ H. One line. |
| G1.16 κ_ex = M/(1−λ) | **Definitional.** With λ := ∫h′²/∫(h²−1) and M := ∫(1−h⁻²)/∫(h²−1), the identity is the quotient of two definitions. Its content, M ∈ [H⁻², 1], is G1.13 restated. It should not be listed as a theorem. |
| B1–B5 record layer | Each is `linarith` over the two sorried laws plus pass-1's ruled two-routes law, which they take as hypotheses. They are honest but shallow. |
| G1.14 bounds "by size alone" | True, but the lower half is nearly vacuous (§5). |

**What survives as non-trivial for the theory:** two things. (a) The identification that the widest interior-faithful drawing exists, equals the conic hull from A cut at the slab, and is admissible *exactly* below A's level, with both directions proved in Lean (`polarDrawn_subset_tube`, `polarDrawn_volume_top_of_level`). (b) The fact that under this drawing, and not under hull or shadow, the two residuals are comparable with sharp constants 2 and (1+ρ_max)². (b) is mathematically shallow, but it is a real discriminating fact between candidates (G1.19). So the cluster is **not trivial**. Most of its listed theorems are, though.

## 5. Independent checks (scratch: pure Python, 150 random states, 20,000-point θ grid; not in the record)

- max C/(2E) = 0.9935 ≤ 1 and max E/(H²C) = 0.576 ≤ 1. **Both size laws hold.** I re-derived the chart identities by hand (I1: q ∈ I ⟺ −u_q ∈ P°; I2: S# = cone from A over P = P°°), and they are correct. Volumes: IRV = (π − |P°|)/3 and gap# = (|P| − π)/3.
- **Gap-alone lower bound.** f(g) := g·cos²ψ_g, with tanψ_g − ψ_g = 3g, is **non-monotone, peaks at f ≈ 0.0604 near g ≈ 0.39, and tends to 0** as g grows (f(1) = 0.050, f(3) = 0.027). IRV ranges over [0, π/3 ≈ 1.047]. So:
  - "the recorded gap alone brackets IRV" gives a lower bound of at most ι ≈ 0.058;
  - the gap-alone growth certificate needs 2g₀ < f(g₁) ≤ 0.0604, so it **only fires if the start gap is below ≈ 0.030**, about 3% of the cone's volume.
  The dossier's consequence "A gap ratio above … 2/cos²ψ(3g) from the gap alone, certifies a growth event" is formally true but almost never applicable.
- φ(R) values reproduced: φ(1.0001) ≈ 2, φ(2) ≈ 0.90.
- R3 pathology numbers as in §1.

## 6. Prior art (4 searches, public literature; no project names in queries)

| Source | Verified | Overlap |
|---|---|---|
| Florian, "On the area sum of a convex set and its polar reciprocal" (Mathematica Pannonica); the K ⊇ B² case as cited in Böröczky–Makai, arXiv 2602.14750: for planar convex K ⊇ B², \|K\| + \|K°\| ≥ 6, equality for the circumscribed square | **verified as cited** (search results; Florian's original for the K ⊇ B² case not opened) | **Nearest prior work, missed by the dossier.** It is an additive (not product) area inequality between a body containing the disk and its polar. The dossier's claim that the known family is only product bounds is wrong. D10's 2\|K\| + \|K°\| ≥ 3π is a different weighting, with equality at the disk, and its proof is elementary. Novelty of the exchange law is low. |
| Mahler / Blaschke–Santaló product bounds (arXiv 1809.08943; Makai notes) | verified (search results) | Already cited by the dossier. |
| Cauchy perimeter L = ∫h and area ½∫(h² − h′²); A ≥ rL/2 for bodies with inradius r (tangential-polygon equality) | verified (search results, standard) | These are the tools of G1.12–G1.13. |
| Dual mixed-volume / dual Minkowski inequalities (Lutwak family; JIA 2012-90) | not verified for this exact form | The reverse law's pointwise comparison of radial and support functions belongs to this toolkit. |

## 7. Lean audit

- `leancheck.sh Obelisk/Deep2/G1.lean`: **EXIT_STATUS=0**. Warnings: 2 × "declaration uses sorry" (lines 431, 438) and a `push_neg` deprecation.
- **sorry count 2**: `irv_le_two_gapPolar` and `gapPolar_le_sq_mul_irv`. `#print axioms` shows `sorryAx` only for these two. Every other printed theorem uses only `propext`, `Classical.choice` and `Quot.sound`. The record-layer theorems take the laws as hypotheses and do not import the sorry. Confirmed.
- **Statements match the dossier.** One mismatch: the docstrings for the two sorried laws point to "§4.2" and "§4.3", but the proofs are in §4.1 and §4.2. G1.14–G1.18 and X1 are paper only, as reported.
- **Satisfiability.** The models are genuine. `model_polar_departing` gives finite volume, gap# > 0 and IRV > 0. `model_polar_surface` and `model_polar_level` are also genuine. The hypotheses `hE₀` and `hR₁` of B3–B5 are satisfiable: they follow from the laws with k = H⁻², which my numerics confirm. Nothing is vacuous. One caveat: `gapPolar` is defined through `toReal`, so on an infinite-volume S# it silently equals −π/3. Every theorem that uses `gapPolar` either assumes below-level finiteness or takes hypotheses. Still, `record_inconsistent` and `irv_lt_of_gap_ratio` have **no** finiteness hypothesis. At A's level their `gapPolar` is the junk value −π/3. They stay logically valid, because their hypothesis `hE` then forces irv ≤ −2π/3, which is false, so they are vacuous there. Adding the below-level hypothesis would make the scope explicit.
- No scratch Lean file was needed. The attack points are mathematical (§4–§5) and do not concern the Lean code's validity.

## 8. Required repairs

1. **R1:** present "no expression at A's level" as a ruling question (R-a) for Will, not as ADDED. Alternatively, restate S# as a partial drawing candidate defined only on states strictly below A's level, and state that it is not a drawing rule for all states the theory allows.
2. **Retract or qualify the gap-alone bracket.** State that sup_g g·cos²ψ_g ≈ 0.060 (ι ≈ 0.058), that it tends to 0 for large g, and that the gap-alone growth certificate needs a start gap below ≈ 0.030. Keep IRV ≤ 2g as the only useful gap-alone statement.
3. **Add Florian's area-sum inequality** (|K| + |K°| ≥ 6 for K ⊇ B²) as the nearest prior work. Remove "no additive inequality found". Downgrade the exchange law to "elementary weighted relative of a known additive family".
4. **Demote G1.16** from theorem to definitional identity. Keep only M ∈ [H⁻², 1], as a restatement of G1.13.
5. **State the R3 pathology as a cost.** A nearly fully compatible expression near A's level can produce a gap larger than the cylinder room and many times the gap of a far-departed base expression.
6. **Language:** replace "reads", "sees" and "tells you" with function-of statements. Cite S45, not "Will's cylinder", in candidate statements.
7. Label as ADDED: the independent measurability of the state space (HY-D10a, a′); the drawing as a property of a system; the same drawing and below-level condition at both records. Drop "unconditional" from the H1-transfer claim.
8. **Hypotheses:** note that HY-D10a is dominated by directly comparing the measured envelope with S# computed from the mapped expressions, which are needed anyway to compute IRV. Keep B2 (sample vs gap), which has real bite when only a sample is known.
9. Lean: fix the section references in the sorry docstrings. Add below-level hypotheses to `record_inconsistent` and `irv_lt_of_gap_ratio`, or note that they are vacuous at A's level.

## 9. Score

4/10.
- **For:** a well-defined, Lean-characterized third drawing candidate with an exact admissibility boundary, and a sharp, true discriminating size law that separates it from hull and shadow.
- **Against:** most listed theorems are known results under new names or definitional; the exchange law has close prior art; the gap-alone headline is nearly empty; a ruled-ontology conflict is filed as ADDED; and an undisclosed gap pathology near A's level.
