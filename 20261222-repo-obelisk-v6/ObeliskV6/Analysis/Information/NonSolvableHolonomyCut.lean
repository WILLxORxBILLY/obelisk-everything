import Mathlib
import ObeliskV6.Bridges.BoundaryCharacters
import ObeliskV6.Bridges.ConeBoundaryGroup
import ObeliskV6.Bridges.ConeQuaternionMemory
import ObeliskV6.Analysis.Information.AreaLawN
import ObeliskV6.Analysis.Information.SignCircuitCut
import ObeliskV6.Analysis.Information.CommutatorHolonomyCut

/-!
# Exponential affine-coset separation, solvable `Q₈` nilpotency ceilings, and non-solvable `A₅`
# Barrington compiler and surface holonomy

Mathlib. Joins the shared-wire `(other, change)` circuit calculus of
`Analysis.Information.SignCircuitCut`, the symplectic form `AreaLawN.omega` of
`Analysis.Information.AreaLawN`, and the `Q₈` boundary commutator and triangulated surface
complexes of `Analysis.Information.CommutatorHolonomyCut`, `Bridges.ConeBoundaryGroup`,
`Bridges.BoundaryCharacters`, and `Bridges.ConeQuaternionMemory` to shifted affine-coset covers,
cross-cut seam wire width, solvable degree ceilings on `Q₈` word programs, and non-solvable
icosahedral `A₅` holonomy and 3-CNF group-equation compilation.

Proved:
1. **Basepoint-free symplectic collapse, exponential `2 ^ r` affine-coset cover lower bound vs
   linear `2 * L` DAG recombination, and `r`-wire seam-cut width (`delta2At_eq_zero_of_isAffineOn`,
   `shifted_affine_finrank_le`, `shifted_affine_coset_card_le`, `affine_coset_cover_card_ge`,
   `q8WordSignDecider_eval`, `q8ClosedFourLoop_exp_cover_vs_linear_dag`, `seam_cut_wires_ge`):**
   Whenever the basepoint-shifted second difference `delta2At F x₀ u v` equals `AreaLawN.omega r`
   at every `x₀`, every shifted affine coset `x₀ + W` on which `F` is affine is `omega`-isotropic
   (`finrank W ≤ r`, `card ≤ 2 ^ r`), so any deterministic or nondeterministic cover of
   `Fin (2 * r) → ZMod 2` by affine cosets on which `F` is affine requires at least `2 ^ r` cosets.
   On `K` concatenated closed `Q₈` four-loops (`12 * K` wires, `ab = 0`), every affine-coset cover
   requires `≥ 2 ^ (3 * K)` cosets while `q8WordSignDecider (4 * K)` computes `q8WordSign (4 * K)`
   across all `12 * K` wires using `8 * K` `.change` gates via shared-wire recombination. Across any
   factored left/right `(other, change)` circuit cut carrying `w` wires, pulling back `r` boundary
   commutator pairs forces `r ≤ w`.
2. **Sharp solvable `Q₈` nilpotency degree ceilings (`sum_cube_eq_zero_of_spanDegLE_lt`,
   `q8WordProg_deg_bounds`, `q8WordProg_no_conjAll3_recognition`,
   `q8WordProg_no_conjAll5_any_readout`, `q8WordProg_conjAll4_achievable`):**
   In any single-wire `Q₈` word program of arbitrary length `L`, the Klein coordinates have
   `ZMod 2` polynomial degree `≤ 1` and the central sign bit has degree `≤ 2`. Consequently, no
   `Q₈` word program of any length `L` computes 3-way `change` (`conjAll 3`) by `{+1, g_out}`
   recognition, and no `Q₈` word program of any length `L` with any arbitrary subset readout
   `R : Q → Bool` computes 5-way `change` (`conjAll 5`), whereas an explicit 6-step `Q₈` word
   program with readout `(· == 7)` computes `conjAll 4` (making both `d = 2` and `d = 4` sharp).
3. **Non-solvable perfect `A₅` (`|A₅| = 60`, `[A₅, A₅] = A₅`), universal abelian blindness,
   Barrington `(other, change)` formula compiler, and 6-wire chiral commutator bound
   (`a5_every_elem_is_commutator`, `a5_hom_to_commGroup_trivial`, `compileBarrington_correct`,
   `a5_computes_conjAll`, `a5ChiralComm6_changeCount_ge_five`):**
   Lehmer rank `12 * d₀ + 3 * d₁ + d₂` identifies `Fin 60` with the 60 even permutations of
   `Fin 5`. Every element of `A₅` is a single commutator `[u, v]`, forcing every homomorphism into
   any commutative group `H` to be identically `1`. Conjugate 5-cycles (`α = 16`, `[34, 23] = 16`)
   compile every `(other, change)` formula `SignFormula n`—and `conjAll d` for every `d : ℕ`—into
   a single-wire `{0, α}` `A₅` word program. On 6 wires, the chiral commutator predicate
   `[g(x), h(y)] == α` over an 8-element slice of `A₅` forces `5 ≤ D.changeCount` (vs `2` in `Q₈`).
4. **All-`N` delocalized `A₅` sphere holonomy, universal `T²` commutator formula, all-modulus
   `ℤ / ZMod m / ℚ`-LP blindness, and unrestricted-`A₅` 3-CNF equisatisfiability
   (`a5_sphereSys_defect_unsat`, `a5_sphereSys_punctured_sat`, `a5_heawoodTorus_all_defects_sat`,
   `a5Swap_exact_Z_marginals`, `a5Swap_exact_ZMod_marginals`, `a5Defect_uniform_LP_marginals`,
   `a5BoolDomainEq_iff`, `a5_3cnf_equisatisfiable`):**
   Across all `sphereSys N` (`2 * N + 4` faces), every non-identity `g ∈ A₅ \ {0}` (`59` defects)
   is globally unsatisfiable on `S²`, satisfiable on every single-face puncture via gauge
   conjugation `x₃⁻¹ · a(e) · x₃`, and satisfiable for all `60` elements on the genus-1 Heawood
   torus via one universal 21-edge commutator formula. Seven `13`-holonomy triples with weights
   `(+1, −1, +1, +1, −1, +1, −1)` match `(0, 0, 0)` over `ℤ` and `ZMod m` for every `m : ℕ`
   (alongside uniform `1 / 3600` rational LP marginals `1 / 60`), while the unrestricted `A₅`
   equations `w · 13 · w⁻¹ = 13 ∧ (16 · w)⁵ = 0` carve out `{0, 30}` inside `A₅` and compile
   arbitrary 3-CNF formulas equisatisfiably into unrestricted `A₅` group equations.
-/

namespace ObeliskV6.Analysis.Information.NonSolvableHolonomyCut

open scoped BigOperators
open Module
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open ObeliskV6.Bridges.QuaternionFourClass (ι)
open ObeliskV6.Bridges.BoundaryCharacters (ab)
open ObeliskV6.Bridges.ConeBoundaryGroup (toQ)
open ObeliskV6.Analysis.Information.SignCircuitCut
open ObeliskV6.Analysis.Information.CommutatorHolonomyCut

/-! ## 1. Shifted symplectic collapse, exponential `2 ^ r` affine-coset bound vs linear DAG, and seam width -/

private theorem zmod2_add_self (x : ZMod 2) : x + x = 0 := by
  revert x; decide

private theorem zmod2_mul_self (x : ZMod 2) : x * x = x := by
  revert x; decide

/-- Basepoint-shifted second-order difference of `F` at `x₀`. -/
def delta2At {d : ℕ} (F : (Fin d → ZMod 2) → ZMod 2) (x0 u v : Fin d → ZMod 2) : ZMod 2 :=
  F (x0 + u + v) + F (x0 + u) + F (x0 + v) + F x0

theorem delta2At_zero {d : ℕ} (F : (Fin d → ZMod 2) → ZMod 2) (u v : Fin d → ZMod 2) :
    delta2At F 0 u v = delta2 F u v := by
  simp [delta2At, delta2]

/-- `delta2At F x₀` vanishes on `W × W` whenever `F` is affine on the shifted coset `x₀ + W`. -/
theorem delta2At_eq_zero_of_isAffineOn {d : ℕ}
    {W : Submodule (ZMod 2) (Fin d → ZMod 2)} {x0 : Fin d → ZMod 2}
    {F : (Fin d → ZMod 2) → ZMod 2}
    (hAff : IsAffineOn W x0 F) {u v : Fin d → ZMod 2} (hu : u ∈ W) (hv : v ∈ W) :
    delta2At F x0 u v = 0 := by
  rcases hAff with ⟨c0, lin, hEq⟩
  have h0 := hEq 0 W.zero_mem
  have hU := hEq u hu
  have hV := hEq v hv
  have hUV := hEq (u + v) (W.add_mem hu hv)
  rw [add_zero, map_zero, add_zero] at h0
  rw [← add_assoc] at hUV
  rw [map_add] at hUV
  unfold delta2At
  rw [hUV, hU, hV, h0]
  have hc : c0 + c0 = 0 := zmod2_add_self c0
  have ha : lin u + lin u = 0 := zmod2_add_self (lin u)
  have hb : lin v + lin v = 0 := zmod2_add_self (lin v)
  calc (c0 + (lin u + lin v)) + (c0 + lin u) + (c0 + lin v) + c0
      = (c0 + c0) + (c0 + c0) + (lin u + lin u) + (lin v + lin v) := by ring
    _ = 0 := by rw [hc, ha, hb]; simp

/-- Every shifted affine subspace `x₀ + W` on which `F` is affine has `finrank W ≤ r` whenever
`delta2At F x₀` pulls back to `AreaLawN.omega r`. -/
theorem shifted_affine_finrank_le {r : ℕ}
    {F : (Fin (2 * r) → ZMod 2) → ZMod 2}
    (hOmega : ∀ x0 u v : Fin (2 * r) → ZMod 2,
      delta2At F x0 u v = AreaLawN.omega r (equivV r u) (equivV r v))
    (x0 : Fin (2 * r) → ZMod 2)
    (W : Submodule (ZMod 2) (Fin (2 * r) → ZMod 2))
    (hAff : IsAffineOn W x0 F) :
    finrank (ZMod 2) W ≤ r := by
  let U : Submodule (ZMod 2) (AreaLawN.V r) := W.map (equivV r).toLinearMap
  have hRankEq : finrank (ZMod 2) U = finrank (ZMod 2) W := by
    have hEqRange : U = LinearMap.range ((equivV r).toLinearMap.comp W.subtype) := by
      ext x
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ⟨⟨a, ha⟩, rfl⟩
      · rintro ⟨⟨a, ha⟩, rfl⟩
        exact ⟨a, ha, rfl⟩
    rw [hEqRange]
    exact LinearMap.finrank_range_of_inj
      ((equivV r).injective.comp (Submodule.subtype_injective W))
  have hIso : ∀ v ∈ U, ∀ w ∈ U, AreaLawN.omega r v w = 0 := by
    rintro _ ⟨u1, hu1, rfl⟩ _ ⟨u2, hu2, rfl⟩
    change AreaLawN.omega r (equivV r u1) (equivV r u2) = 0
    rw [← hOmega x0 u1 u2]
    exact delta2At_eq_zero_of_isAffineOn hAff hu1 hu2
  have hLeR : finrank (ZMod 2) U ≤ r := isotropic_finrank_le U hIso
  rwa [hRankEq] at hLeR

open Classical in
/-- Finite point set of the shifted affine coset `x₀ + W` inside `Fin d → ZMod 2`. -/
noncomputable def affineCoset {d : ℕ} (x0 : Fin d → ZMod 2)
    (W : Submodule (ZMod 2) (Fin d → ZMod 2)) : Finset (Fin d → ZMod 2) :=
  Finset.univ.image (fun w : W => x0 + w.1)

theorem mem_affineCoset_iff {d : ℕ} (x0 : Fin d → ZMod 2)
    (W : Submodule (ZMod 2) (Fin d → ZMod 2)) (z : Fin d → ZMod 2) :
    z ∈ affineCoset x0 W ↔ ∃ u ∈ W, x0 + u = z := by
  classical
  simp [affineCoset]

theorem affineCoset_card_eq {d : ℕ} (x0 : Fin d → ZMod 2)
    (W : Submodule (ZMod 2) (Fin d → ZMod 2)) :
    (affineCoset x0 W).card = 2 ^ finrank (ZMod 2) W := by
  classical
  unfold affineCoset
  have hInj : Function.Injective (fun w : W => x0 + w.1) := by
    intro w1 w2 hEq
    exact Subtype.ext (add_left_cancel hEq)
  rw [Finset.card_image_of_injective _ hInj, Finset.card_univ,
    Module.card_eq_pow_finrank (K := ZMod 2) (V := W), ZMod.card 2]

theorem shifted_affine_coset_card_le {r : ℕ}
    {F : (Fin (2 * r) → ZMod 2) → ZMod 2}
    (hOmega : ∀ x0 u v : Fin (2 * r) → ZMod 2,
      delta2At F x0 u v = AreaLawN.omega r (equivV r u) (equivV r v))
    (x0 : Fin (2 * r) → ZMod 2)
    (W : Submodule (ZMod 2) (Fin (2 * r) → ZMod 2))
    (hAff : IsAffineOn W x0 F) :
    (affineCoset x0 W).card ≤ 2 ^ r := by
  rw [affineCoset_card_eq]
  exact Nat.pow_le_pow_right (by omega) (shifted_affine_finrank_le hOmega x0 W hAff)

/-- **Exponential `2 ^ r` Nondeterministic Affine-Coset / Parity-Decision-Tree Lower Bound:**
Any cover of `Fin (2 * r) → ZMod 2` by `M` (possibly overlapping) affine cosets on each of which
`F` is affine requires `2 ^ r ≤ M`. -/
theorem affine_coset_cover_card_ge {r M : ℕ}
    {F : (Fin (2 * r) → ZMod 2) → ZMod 2}
    (hOmega : ∀ x0 u v : Fin (2 * r) → ZMod 2,
      delta2At F x0 u v = AreaLawN.omega r (equivV r u) (equivV r v))
    (x0s : Fin M → (Fin (2 * r) → ZMod 2))
    (Ws : Fin M → Submodule (ZMod 2) (Fin (2 * r) → ZMod 2))
    (hAff : ∀ m : Fin M, IsAffineOn (Ws m) (x0s m) F)
    (hCover : ∀ z : Fin (2 * r) → ZMod 2, ∃ m : Fin M, z ∈ affineCoset (x0s m) (Ws m)) :
    2 ^ r ≤ M := by
  classical
  have hSub : (Finset.univ : Finset (Fin (2 * r) → ZMod 2)) ⊆
      Finset.univ.biUnion (fun m : Fin M => affineCoset (x0s m) (Ws m)) := by
    intro z _
    obtain ⟨m, hm⟩ := hCover z
    exact Finset.mem_biUnion.mpr ⟨m, Finset.mem_univ m, hm⟩
  have hCardUniv : (Finset.univ : Finset (Fin (2 * r) → ZMod 2)).card = 2 ^ (2 * r) := by
    rw [Finset.card_univ, Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
  have hBound : 2 ^ (2 * r) ≤ M * 2 ^ r := by
    calc 2 ^ (2 * r)
        = (Finset.univ : Finset (Fin (2 * r) → ZMod 2)).card := hCardUniv.symm
      _ ≤ (Finset.univ.biUnion (fun m : Fin M => affineCoset (x0s m) (Ws m))).card :=
          Finset.card_le_card hSub
      _ ≤ ∑ m : Fin M, (affineCoset (x0s m) (Ws m)).card := Finset.card_biUnion_le
      _ ≤ ∑ _m : Fin M, 2 ^ r :=
          Finset.sum_le_sum (fun m _ => shifted_affine_coset_card_le hOmega (x0s m) (Ws m) (hAff m))
      _ = M * 2 ^ r := by simp [Finset.sum_const, smul_eq_mul]
  have hPow : 2 ^ (2 * r) = 2 ^ r * 2 ^ r := by
    rw [← pow_add]; congr 1; omega
  rw [hPow] at hBound
  exact Nat.le_of_mul_le_mul_right hBound (Nat.pos_of_ne_zero (by positivity))

/-- Constructive sequential shared-wire `(other, change)` program computing `(s, a₁, a₂)` of the
`t`-prefix of an `L`-step boundary quaternion product using `2 * t` `.change` gates. -/
def q8PrefixProg (L : ℕ) : (t : ℕ) → (ht : t ≤ L) →
    { R : Σ M : ℕ, Prog (3 * L) M × Fin M × Fin M × Fin M //
      R.2.1.changeCount = 2 * t ∧
      ∀ x : Fin (3 * L) → Bool,
        let p := q8WordProd t (fun i => wiresToQ8Word L x ⟨i.val, by omega⟩)
        evalProg R.2.1 x R.2.2.1 = q8SignBit p ∧
        evalProg R.2.1 x R.2.2.2.1 = (ab (ι p)).2.1 ∧
        evalProg R.2.1 x R.2.2.2.2 = (ab (ι p)).1 }
  | 0, _ =>
      ⟨⟨3 * L + 1, .cons (.const false) (.nil (3 * L + 1)),
        Fin.last (3 * L), Fin.last (3 * L), Fin.last (3 * L)⟩,
        rfl,
        fun _ => by
          simp only [evalProg, evalGate, snocWire_last, q8WordProd]
          decide⟩
  | t + 1, ht => by
      obtain ⟨⟨M, P, wS, wA1, wA2⟩, hChg, hP⟩ := q8PrefixProg L t (Nat.le_of_succ_le ht)
      have hM : 3 * L ≤ M := P.le
      let s2 : Fin M := ⟨3 * t, by omega⟩
      let b1 : Fin M := ⟨3 * t + 1, by omega⟩
      let b2 : Fin M := ⟨3 * t + 2, by omega⟩
      let cs2 (u : Fin M) : Fin (M + 2) := u.castSucc.castSucc
      let cs3 (u : Fin M) : Fin (M + 3) := (cs2 u).castSucc
      let cs4 (u : Fin M) : Fin (M + 4) := (cs3 u).castSucc
      let cs6 (u : Fin M) : Fin (M + 6) := (cs4 u).castSucc.castSucc
      let cs8 (u : Fin M) : Fin (M + 8) := (cs6 u).castSucc.castSucc
      let cs9 (u : Fin M) : Fin (M + 9) := (cs8 u).castSucc
      let g0 : Gate M := .other b1 b2
      let g1 : Gate (M + 1) := .other (Fin.last M) wA2.castSucc
      let g2 : Gate (M + 2) := .change (cs2 wA1) (Fin.last (M + 1))
      let g3 : Gate (M + 3) := .other (cs3 wA1) (cs3 b2)
      let g4 : Gate (M + 4) := .change (cs4 wA2) (Fin.last (M + 3))
      let g5 : Gate (M + 5) := .other (Fin.last (M + 2)).castSucc.castSucc (Fin.last (M + 4))
      let g6 : Gate (M + 6) := .other (cs6 wS) (cs6 s2)
      let g7 : Gate (M + 7) := .other (Fin.last (M + 6)) (Fin.last (M + 5)).castSucc
      let g8 : Gate (M + 8) := .other (cs8 wA1) (cs8 b1)
      let g9 : Gate (M + 9) := .other (cs9 wA2) (cs9 b2)
      let stepP : Prog M (M + 10) :=
        .cons g0 (.cons g1 (.cons g2 (.cons g3 (.cons g4
          (.cons g5 (.cons g6 (.cons g7 (.cons g8 (.cons g9 (.nil (M + 10)))))))))))
      refine ⟨⟨M + 10, P.trans stepP,
        (Fin.last (M + 7)).castSucc.castSucc,
        (Fin.last (M + 8)).castSucc,
        Fin.last (M + 9)⟩,
        ?_, fun x => ?_⟩
      · rw [Prog.changeCount_trans, hChg]
        change 2 * t + 2 = 2 * (t + 1); omega
      · obtain ⟨hS, hA1, hA2⟩ := hP x
        have hs2 : evalProg P x s2 = x ⟨3 * t, by omega⟩ :=
          evalProg_prefix P x ⟨3 * t, by omega⟩
        have hb1 : evalProg P x b1 = x ⟨3 * t + 1, by omega⟩ :=
          evalProg_prefix P x ⟨3 * t + 1, by omega⟩
        have hb2 : evalProg P x b2 = x ⟨3 * t + 2, by omega⟩ :=
          evalProg_prefix P x ⟨3 * t + 2, by omega⟩
        have hStepAlg : ∀ (q : Q) (vs2 vb1 vb2 : Bool),
            let qNext := mul q (toQ (vs2, (vb1, vb2)))
            otherOp (otherOp (q8SignBit q) vs2)
              (otherOp (changeOp (ab (ι q)).2.1 (otherOp (otherOp vb1 vb2) (ab (ι q)).1))
                       (changeOp (ab (ι q)).1 (otherOp (ab (ι q)).2.1 vb2))) = q8SignBit qNext ∧
            otherOp (ab (ι q)).2.1 vb1 = (ab (ι qNext)).2.1 ∧
            otherOp (ab (ι q)).1 vb2 = (ab (ι qNext)).1 := by
          decide
        let pPrev := q8WordProd t (fun i => wiresToQ8Word L x ⟨i.val, by omega⟩)
        have hAlg := hStepAlg pPrev (x ⟨3 * t, by omega⟩)
          (x ⟨3 * t + 1, by omega⟩) (x ⟨3 * t + 2, by omega⟩)
        simp only [evalProg_trans, stepP, g0, g1, g2, g3, g4, g5, g6, g7, g8, g9,
          cs2, cs3, cs4, cs6, cs8, cs9,
          evalProg, evalGate, snocWire_castSucc, snocWire_last,
          hS, hA1, hA2, hs2, hb1, hb2]
        exact hAlg

/-- Linear-size (`2 * L` `.change` gates) shared-wire `(other, change)` circuit computing
`q8WordSign L` across all `3 * L` input wires. -/
def q8WordSignDecider (L : ℕ) : Decider (3 * L) :=
  let ⟨⟨M, P, wS, _, _⟩, _, _⟩ := q8PrefixProg L L le_rfl
  ⟨M, P, .inr wS⟩

theorem q8WordSignDecider_eval (L : ℕ) :
    (q8WordSignDecider L).changeCount = 2 * L ∧
      ∀ x : Fin (3 * L) → Bool, (q8WordSignDecider L).eval x = q8WordSign L x := by
  unfold q8WordSignDecider
  obtain ⟨⟨M, P, wS, wA1, wA2⟩, hChg, hEval⟩ := q8PrefixProg L L le_rfl
  refine ⟨hChg, fun x => ?_⟩
  exact (hEval x).1

private def closedLoopBlock (b0 b1 b2 b3 b4 b5 : Bool) : Fin 12 → Bool
  | ⟨0, _⟩ => false
  | ⟨1, _⟩ => xor (xor (xor b0 b2) b3) b4
  | ⟨2, _⟩ => xor (xor (xor b1 b2) b3) b5
  | ⟨3, _⟩ => false
  | ⟨4, _⟩ => b2
  | ⟨5, _⟩ => b4
  | ⟨6, _⟩ => false
  | ⟨7, _⟩ => xor b3 b5
  | ⟨8, _⟩ => b5
  | ⟨9, _⟩ => false
  | ⟨10, _⟩ => xor (xor b0 b4) b5
  | ⟨11, _⟩ => xor (xor (xor b1 b2) b3) b4

/-- Explicit linear closed-loop wire parameterization `(Fin (2 * (3 * K)) → ZMod 2) → (Fin (3 * (4 * K)) → Bool)`
sending each 6-parameter block into a closed `Q₈` four-loop (`ab = (false, false, false)`). -/
def closedFourLoopMap (K : ℕ) (z : Fin (2 * (3 * K)) → ZMod 2) (idx : Fin (3 * (4 * K))) : Bool :=
  let base := 6 * (idx.val / 12)
  closedLoopBlock
    (z2b (z ⟨base + 0, by omega⟩))
    (z2b (z ⟨base + 1, by omega⟩))
    (z2b (z ⟨base + 2, by omega⟩))
    (z2b (z ⟨base + 3, by omega⟩))
    (z2b (z ⟨base + 4, by omega⟩))
    (z2b (z ⟨base + 5, by omega⟩))
    ⟨idx.val % 12, by omega⟩

private theorem closedFourLoop_single_block (b0 b1 b2 b3 b4 b5 : Bool) :
    (q8WordProd 4 (wiresToQ8Word 4 (closedLoopBlock b0 b1 b2 b3 b4 b5))).val % 4 = 0 ∧
      q8WordSign 4 (closedLoopBlock b0 b1 b2 b3 b4 b5) =
        xor (xor (xor (xor (b0 && b1) (b2 && b3)) (b4 && b5)) b0) b1 := by
  decide +revert

private theorem q8_central_mul_sign' (c q : Q) (hc : c.val % 4 = 0) :
    (mul c q).val % 4 = q.val % 4 ∧
      q8SignBit (mul c q) = otherOp (q8SignBit c) (q8SignBit q) := by
  decide +revert

private theorem q8_mul_assoc' (a b d : Q) : mul (mul a b) d = mul a (mul b d) := by
  decide +revert

private theorem q8WordProd_append_four' {L : ℕ} (g : Fin (L + 4) → Q)
    (hCentral : (q8WordProd L (fun i => g ⟨i.val, by omega⟩)).val % 4 = 0) :
    (q8WordProd (L + 4) g).val % 4 =
        (q8WordProd 4 (fun r : Fin 4 => g ⟨L + r.val, by omega⟩)).val % 4 ∧
      q8SignBit (q8WordProd (L + 4) g) =
        otherOp (q8SignBit (q8WordProd L (fun i => g ⟨i.val, by omega⟩)))
          (q8SignBit (q8WordProd 4 (fun r : Fin 4 => g ⟨L + r.val, by omega⟩))) := by
  let c := q8WordProd L (fun i => g ⟨i.val, by omega⟩)
  let q0 := g ⟨L, by omega⟩
  let q1 := g ⟨L + 1, by omega⟩
  let q2 := g ⟨L + 2, by omega⟩
  let q3 := g ⟨L + 3, by omega⟩
  have h0q : ∀ q : Q, mul 0 q = q := by decide
  have hUnfoldL : q8WordProd (L + 4) g = mul (mul (mul (mul c q0) q1) q2) q3 := by
    show mul (mul (mul (mul (q8WordProd L (fun i => g i.castSucc.castSucc.castSucc.castSucc))
      (g ⟨L, by omega⟩)) (g ⟨L + 1, by omega⟩)) (g ⟨L + 2, by omega⟩)) (g ⟨L + 3, by omega⟩) =
      mul (mul (mul (mul c q0) q1) q2) q3
    rfl
  have hUnfold4 : q8WordProd 4 (fun r : Fin 4 => g ⟨L + r.val, by omega⟩) =
      mul (mul (mul q0 q1) q2) q3 := by
    show mul (mul (mul (mul 0 q0) q1) q2) q3 = mul (mul (mul q0 q1) q2) q3
    rw [h0q q0]
  rw [hUnfoldL, q8_mul_assoc' c q0 q1, q8_mul_assoc' c (mul q0 q1) q2,
    q8_mul_assoc' c (mul (mul q0 q1) q2) q3, ← hUnfold4]
  exact q8_central_mul_sign' c _ hCentral

private theorem q8WordSign_closedFourLoopMap (K : ℕ) (z : Fin (2 * (3 * K)) → ZMod 2) :
    b2z (q8WordSign (4 * K) (closedFourLoopMap K z)) =
      ∑ t : Fin K,
        (z ⟨6 * t.val + 0, by omega⟩ * z ⟨6 * t.val + 1, by omega⟩ +
         z ⟨6 * t.val + 2, by omega⟩ * z ⟨6 * t.val + 3, by omega⟩ +
         z ⟨6 * t.val + 4, by omega⟩ * z ⟨6 * t.val + 5, by omega⟩ +
         z ⟨6 * t.val + 0, by omega⟩ + z ⟨6 * t.val + 1, by omega⟩) := by
  have hPref : ∀ (m : ℕ) (hm : m ≤ K),
      let gP : Fin (4 * m) → Q := fun s =>
        wiresToQ8Word (4 * K) (closedFourLoopMap K z) ⟨s.val, by omega⟩
      (q8WordProd (4 * m) gP).val % 4 = 0 ∧
        b2z (q8SignBit (q8WordProd (4 * m) gP)) =
          ∑ t : Fin m,
            (z ⟨6 * t.val + 0, by omega⟩ * z ⟨6 * t.val + 1, by omega⟩ +
             z ⟨6 * t.val + 2, by omega⟩ * z ⟨6 * t.val + 3, by omega⟩ +
             z ⟨6 * t.val + 4, by omega⟩ * z ⟨6 * t.val + 5, by omega⟩ +
             z ⟨6 * t.val + 0, by omega⟩ + z ⟨6 * t.val + 1, by omega⟩) := by
    intro m
    induction m with
    | zero =>
        intro _
        exact ⟨rfl, by simp [q8WordProd, q8SignBit, b2z]⟩
    | succ m ih =>
        intro hm
        obtain ⟨hC, hS⟩ := ih (Nat.le_of_succ_le hm)
        let gN : Fin (4 * m + 4) → Q := fun s =>
          wiresToQ8Word (4 * K) (closedFourLoopMap K z) ⟨s.val, by omega⟩
        have hStep := q8WordProd_append_four' (L := 4 * m) gN hC
        let b0 := z2b (z ⟨6 * m + 0, by omega⟩)
        let b1 := z2b (z ⟨6 * m + 1, by omega⟩)
        let b2 := z2b (z ⟨6 * m + 2, by omega⟩)
        let b3 := z2b (z ⟨6 * m + 3, by omega⟩)
        let b4 := z2b (z ⟨6 * m + 4, by omega⟩)
        let b5 := z2b (z ⟨6 * m + 5, by omega⟩)
        have hBlockEq : (fun r : Fin 4 => gN ⟨4 * m + r.val, by omega⟩) =
            wiresToQ8Word 4 (closedLoopBlock b0 b1 b2 b3 b4 b5) := by
          funext r
          dsimp only [gN, wiresToQ8Word, closedFourLoopMap]
          have hD0 : (3 * (4 * m + r.val)) / 12 = m := by omega
          have hM0 : (⟨(3 * (4 * m + r.val)) % 12, by omega⟩ : Fin 12) = ⟨3 * r.val, by omega⟩ :=
            Fin.ext (by dsimp; omega)
          have hD1 : (3 * (4 * m + r.val) + 1) / 12 = m := by omega
          have hM1 : (⟨(3 * (4 * m + r.val) + 1) % 12, by omega⟩ : Fin 12) =
              ⟨3 * r.val + 1, by omega⟩ :=
            Fin.ext (by dsimp; omega)
          have hD2 : (3 * (4 * m + r.val) + 2) / 12 = m := by omega
          have hM2 : (⟨(3 * (4 * m + r.val) + 2) % 12, by omega⟩ : Fin 12) =
              ⟨3 * r.val + 2, by omega⟩ :=
            Fin.ext (by dsimp; omega)
          simp only [hD0, hD1, hD2, hM0, hM1, hM2]
          rfl
        have hBlk := closedFourLoop_single_block b0 b1 b2 b3 b4 b5
        refine ⟨?_, ?_⟩
        · change (q8WordProd (4 * m + 4) gN).val % 4 = 0
          rw [hStep.1, hBlockEq]
          exact hBlk.1
        · change b2z (q8SignBit (q8WordProd (4 * m + 4) gN)) = _
          rw [hStep.2, b2z_other, hS, hBlockEq]
          have hSign4 : b2z (q8SignBit (q8WordProd 4
              (wiresToQ8Word 4 (closedLoopBlock b0 b1 b2 b3 b4 b5)))) =
              z ⟨6 * m + 0, by omega⟩ * z ⟨6 * m + 1, by omega⟩ +
                z ⟨6 * m + 2, by omega⟩ * z ⟨6 * m + 3, by omega⟩ +
                z ⟨6 * m + 4, by omega⟩ * z ⟨6 * m + 5, by omega⟩ +
                z ⟨6 * m + 0, by omega⟩ + z ⟨6 * m + 1, by omega⟩ := by
            change b2z (q8WordSign 4 (closedLoopBlock b0 b1 b2 b3 b4 b5)) = _
            rw [hBlk.2]
            change b2z (otherOp (otherOp (otherOp (otherOp
              (changeOp b0 b1) (changeOp b2 b3)) (changeOp b4 b5)) b0) b1) = _
            simp only [b0, b1, b2, b3, b4, b5, b2z_other, b2z_change, b2z_z2b]
          rw [hSign4, Fin.sum_univ_castSucc]
          rfl
  exact (hPref K le_rfl).2

/-- **Unconditional Exponential vs Linear Separation on `K` Closed `Q₈` Four-Loops:**
Every affine-coset cover (including every Parity Decision Tree with free `other` XOR tests and
affine leaf outputs, and every nondeterministic affine-coset cover) on the `6 * K`-parameter closed
`Q₈` four-loop family requires `2 ^ (3 * K) ≤ M` cosets, whereas the shared-wire `(other, change)`
DAG `q8WordSignDecider (4 * K)` computes `q8WordSign (4 * K)` across all `12 * K` wires with only
`8 * K` `.change` gates. -/
theorem q8ClosedFourLoop_exp_cover_vs_linear_dag (K M : ℕ)
    (x0s : Fin M → (Fin (2 * (3 * K)) → ZMod 2))
    (Ws : Fin M → Submodule (ZMod 2) (Fin (2 * (3 * K)) → ZMod 2))
    (hAff : ∀ m : Fin M, IsAffineOn (Ws m) (x0s m)
      (fun z => b2z (q8WordSign (4 * K) (closedFourLoopMap K z))))
    (hCover : ∀ z : Fin (2 * (3 * K)) → ZMod 2, ∃ m : Fin M, z ∈ affineCoset (x0s m) (Ws m)) :
    2 ^ (3 * K) ≤ M ∧
      (q8WordSignDecider (4 * K)).changeCount = 8 * K ∧
      ∀ x : Fin (3 * (4 * K)) → Bool,
        (q8WordSignDecider (4 * K)).eval x = q8WordSign (4 * K) x := by
  have hOmega : ∀ x0 u v : Fin (2 * (3 * K)) → ZMod 2,
      delta2At (fun z => b2z (q8WordSign (4 * K) (closedFourLoopMap K z))) x0 u v =
        AreaLawN.omega (3 * K) (equivV (3 * K) u) (equivV (3 * K) v) := by
    intro x0 u v
    dsimp only [delta2At]
    rw [q8WordSign_closedFourLoopMap, q8WordSign_closedFourLoopMap,
      q8WordSign_closedFourLoopMap, q8WordSign_closedFourLoopMap]
    simp only [← Finset.sum_add_distrib]
    have hTerm : ∀ t : Fin K,
        ((x0 + u + v) ⟨6 * t.val + 0, by omega⟩ * (x0 + u + v) ⟨6 * t.val + 1, by omega⟩ +
         (x0 + u + v) ⟨6 * t.val + 2, by omega⟩ * (x0 + u + v) ⟨6 * t.val + 3, by omega⟩ +
         (x0 + u + v) ⟨6 * t.val + 4, by omega⟩ * (x0 + u + v) ⟨6 * t.val + 5, by omega⟩ +
         (x0 + u + v) ⟨6 * t.val + 0, by omega⟩ + (x0 + u + v) ⟨6 * t.val + 1, by omega⟩) +
        ((x0 + u) ⟨6 * t.val + 0, by omega⟩ * (x0 + u) ⟨6 * t.val + 1, by omega⟩ +
         (x0 + u) ⟨6 * t.val + 2, by omega⟩ * (x0 + u) ⟨6 * t.val + 3, by omega⟩ +
         (x0 + u) ⟨6 * t.val + 4, by omega⟩ * (x0 + u) ⟨6 * t.val + 5, by omega⟩ +
         (x0 + u) ⟨6 * t.val + 0, by omega⟩ + (x0 + u) ⟨6 * t.val + 1, by omega⟩) +
        ((x0 + v) ⟨6 * t.val + 0, by omega⟩ * (x0 + v) ⟨6 * t.val + 1, by omega⟩ +
         (x0 + v) ⟨6 * t.val + 2, by omega⟩ * (x0 + v) ⟨6 * t.val + 3, by omega⟩ +
         (x0 + v) ⟨6 * t.val + 4, by omega⟩ * (x0 + v) ⟨6 * t.val + 5, by omega⟩ +
         (x0 + v) ⟨6 * t.val + 0, by omega⟩ + (x0 + v) ⟨6 * t.val + 1, by omega⟩) +
        (x0 ⟨6 * t.val + 0, by omega⟩ * x0 ⟨6 * t.val + 1, by omega⟩ +
         x0 ⟨6 * t.val + 2, by omega⟩ * x0 ⟨6 * t.val + 3, by omega⟩ +
         x0 ⟨6 * t.val + 4, by omega⟩ * x0 ⟨6 * t.val + 5, by omega⟩ +
         x0 ⟨6 * t.val + 0, by omega⟩ + x0 ⟨6 * t.val + 1, by omega⟩) =
        ∑ r : Fin 3,
          (u ⟨2 * (3 * t.val + r.val), by omega⟩ * v ⟨2 * (3 * t.val + r.val) + 1, by omega⟩ +
           u ⟨2 * (3 * t.val + r.val) + 1, by omega⟩ * v ⟨2 * (3 * t.val + r.val), by omega⟩) := by
      intro t
      simp only [Pi.add_apply, Fin.sum_univ_three]
      dsimp only [Fin.isValue, Fin.val_zero, Fin.val_one]
      have hv2 : ((2 : Fin 3) : ℕ) = 2 := rfl
      simp only [hv2]
      have e0 : (⟨2 * (3 * t.val + 0), by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 0, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      have e1 : (⟨2 * (3 * t.val + 0) + 1, by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 1, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      have e2 : (⟨2 * (3 * t.val + 1), by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 2, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      have e3 : (⟨2 * (3 * t.val + 1) + 1, by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 3, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      have e4 : (⟨2 * (3 * t.val + 2), by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 4, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      have e5 : (⟨2 * (3 * t.val + 2) + 1, by omega⟩ : Fin (2 * (3 * K))) = ⟨6 * t.val + 5, by omega⟩ :=
        Fin.ext (by dsimp; omega)
      rw [e0, e1, e2, e3, e4, e5]
      -- In characteristic 2, 2 * X = 0 for every ZMod 2 term!
      have hTwo : (2 : ZMod 2) = 0 := by decide
      have hFour : (4 : ZMod 2) = 0 := by decide
      ring_nf
      simp only [hTwo, hFour, mul_zero, add_zero, zero_add]
    rw [Finset.sum_congr rfl (fun t _ => hTerm t), AreaLawN.omega_apply]
    let G : Fin K × Fin 3 → ZMod 2 := fun p =>
      u ⟨2 * (3 * p.1.val + p.2.val), by omega⟩ * v ⟨2 * (3 * p.1.val + p.2.val) + 1, by omega⟩ +
        u ⟨2 * (3 * p.1.val + p.2.val) + 1, by omega⟩ * v ⟨2 * (3 * p.1.val + p.2.val), by omega⟩
    change (∑ t : Fin K, ∑ r : Fin 3, G (t, r)) = _
    rw [← Fintype.sum_prod_type G]
    let eIdx : Fin K × Fin 3 ≃ Fin (3 * K) :=
      { toFun := fun ⟨t, r⟩ => ⟨3 * t.val + r.val, by omega⟩
        invFun := fun i => (⟨i.val / 3, by omega⟩, ⟨i.val % 3, by omega⟩)
        left_inv := fun ⟨t, r⟩ => by (ext <;> simp); omega
        right_inv := fun i => by ext; simp; omega }
    exact Fintype.sum_equiv eIdx G _ (fun ⟨_, _⟩ => rfl)
  obtain ⟨hDecChg, hDecEval⟩ := q8WordSignDecider_eval (4 * K)
  refine ⟨affine_coset_cover_card_ge hOmega x0s Ws hAff hCover, ?_, hDecEval⟩
  omega

/-- Evaluate a shared-wire `(other, change)` circuit factored across a `w`-wire seam cut between
left inputs `Fin nL → Bool` and right inputs `Fin nR → Bool`. -/
def evalSeamCut {nL ML w nR : ℕ} (PL : Prog nL ML) (cutWires : Fin w → Fin ML)
    (DR : Decider (w + nR)) (xL : Fin nL → Bool) (xR : Fin nR → Bool) : Bool :=
  let wL := evalProg PL xL
  DR.eval (fun j : Fin (w + nR) =>
    if h : j.val < w then wL (cutWires ⟨j.val, h⟩) else xR ⟨j.val - w, by omega⟩)

/-- **Seam-Cut Wire Width Lower Bound:** Any shared-wire `(other, change)` circuit factored across
`w` seam wires whose evaluation pulls back on `r` left/right boundary pairs to the inner-product
commutator `∑ i : Fin r, b2z (u i) * b2z (v i)` satisfies `r ≤ w` (regardless of arbitrary internal
wire copying or gate count inside `PL` and `DR`). -/
theorem seam_cut_wires_ge {nL ML w nR r : ℕ}
    (PL : Prog nL ML) (cutWires : Fin w → Fin ML) (DR : Decider (w + nR))
    (ψL : (Fin r → Bool) → (Fin nL → Bool))
    (ψR : (Fin r → Bool) → (Fin nR → Bool))
    (hPair : ∀ u v : Fin r → Bool,
      b2z (evalSeamCut PL cutWires DR (ψL u) (ψR v)) =
        ∑ i : Fin r, b2z (u i) * b2z (v i)) :
    r ≤ w := by
  let summary : (Fin r → Bool) → (Fin w → Bool) :=
    fun u k => evalProg PL (ψL u) (cutWires k)
  have hInj : Function.Injective summary := by
    intro u1 u2 hEq
    funext j
    let ej : Fin r → Bool := fun i => decide (i = j)
    have hSameOut : evalSeamCut PL cutWires DR (ψL u1) (ψR ej) =
        evalSeamCut PL cutWires DR (ψL u2) (ψR ej) := by
      dsimp only [evalSeamCut]
      congr 1; funext idx
      by_cases hlt : idx.val < w
      · simp only [hlt, ↓reduceDIte]
        exact congrFun hEq ⟨idx.val, hlt⟩
      · simp only [hlt, ↓reduceDIte]
    have hZ := congrArg b2z hSameOut
    rw [hPair u1 ej, hPair u2 ej] at hZ
    have hUnit : ∀ u : Fin r → Bool,
        (∑ i : Fin r, b2z (u i) * b2z (ej i)) = b2z (u j) := by
      intro u
      rw [Finset.sum_eq_single j]
      · simp [ej, b2z]
      · intro i _ hne
        have hf : ej i = false := decide_eq_false hne
        simp [hf, b2z]
      · intro hAbs; exact False.elim (hAbs (Finset.mem_univ j))
    rw [hUnit u1, hUnit u2] at hZ
    have hB := congrArg z2b hZ
    simpa using hB
  have hCard := Fintype.card_le_of_injective summary hInj
  simp only [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at hCard
  exact (Nat.pow_le_pow_iff_right (by omega : 1 < 2)).mp hCard

/-! ## 2. Sharp solvable `Q₈` nilpotency degree ceilings (`d = 2` and `d = 4`) -/

/-- `f : (Fin d → ZMod 2) → ZMod 2` lies in the `ZMod 2` span of multilinear monomials of degree
at most `k`. -/
def SpanDegLE (d k : ℕ) (f : (Fin d → ZMod 2) → ZMod 2) : Prop :=
  ∃ coeff : Finset (Fin d) → ZMod 2,
    (∀ S : Finset (Fin d), k < S.card → coeff S = 0) ∧
    ∀ z : Fin d → ZMod 2, f z = ∑ S : Finset (Fin d), coeff S * ∏ i ∈ S, z i

theorem spanDegLE_const (d k : ℕ) (c : ZMod 2) : SpanDegLE d k (fun _ => c) := by
  classical
  refine ⟨fun S => if S = ∅ then c else 0, fun S hS => ?_, fun z => ?_⟩
  · have hNe : S ≠ ∅ := by intro h; subst h; simp at hS
    simp [hNe]
  · rw [Finset.sum_eq_single ∅]
    · simp
    · intro S _ hNe; simp [hNe]
    · intro hAbs; exact False.elim (hAbs (Finset.mem_univ ∅))

theorem spanDegLE_var {d k : ℕ} (hk : 1 ≤ k) (i : Fin d) :
    SpanDegLE d k (fun z => z i) := by
  classical
  refine ⟨fun S => if S = {i} then 1 else 0, fun S hS => ?_, fun z => ?_⟩
  · have hNe : S ≠ {i} := by intro h; subst h; simp at hS; omega
    simp [hNe]
  · rw [Finset.sum_eq_single {i}]
    · simp
    · intro S _ hNe; simp [hNe]
    · intro hAbs; exact False.elim (hAbs (Finset.mem_univ {i}))

theorem spanDegLE_mono {d k1 k2 : ℕ} (hle : k1 ≤ k2)
    {f : (Fin d → ZMod 2) → ZMod 2} (hf : SpanDegLE d k1 f) :
    SpanDegLE d k2 f := by
  rcases hf with ⟨c, hZero, hEq⟩
  exact ⟨c, fun S hS => hZero S (Nat.lt_of_le_of_lt hle hS), hEq⟩

theorem spanDegLE_add {d k : ℕ} {f g : (Fin d → ZMod 2) → ZMod 2}
    (hf : SpanDegLE d k f) (hg : SpanDegLE d k g) :
    SpanDegLE d k (fun z => f z + g z) := by
  rcases hf with ⟨cf, hf0, hfeq⟩
  rcases hg with ⟨cg, hg0, hgeq⟩
  refine ⟨fun S => cf S + cg S, fun S hS => by dsimp only; rw [hf0 S hS, hg0 S hS, add_zero],
    fun z => ?_⟩
  dsimp only
  rw [hfeq z, hgeq z, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun S _ => by ring)

private theorem prod_union_zmod2 {d : ℕ} (S1 S2 : Finset (Fin d)) (z : Fin d → ZMod 2) :
    (∏ i ∈ S1, z i) * (∏ j ∈ S2, z j) = ∏ i ∈ S1 ∪ S2, z i := by
  classical
  have hSplit := Finset.prod_union_inter (s₁ := S1) (s₂ := S2) (f := fun i => z i)
  have hIdemp : ∀ T : Finset (Fin d), (∏ i ∈ T, z i) * (∏ i ∈ T, z i) = ∏ i ∈ T, z i :=
    fun T => zmod2_mul_self _
  have hSub : S1 ∩ S2 ⊆ S1 ∪ S2 := Finset.inter_subset_union
  have hDecomp := (Finset.prod_sdiff hSub (f := fun i => z i)).symm
  calc (∏ i ∈ S1, z i) * (∏ j ∈ S2, z j)
      = (∏ x ∈ S1 ∪ S2, z x) * (∏ x ∈ S1 ∩ S2, z x) := hSplit.symm
    _ = ((∏ x ∈ (S1 ∪ S2) \ (S1 ∩ S2), z x) * (∏ x ∈ S1 ∩ S2, z x)) * (∏ x ∈ S1 ∩ S2, z x) := by
          rw [hDecomp]
    _ = (∏ x ∈ (S1 ∪ S2) \ (S1 ∩ S2), z x) * ((∏ x ∈ S1 ∩ S2, z x) * (∏ x ∈ S1 ∩ S2, z x)) := by
          rw [mul_assoc]
    _ = (∏ x ∈ (S1 ∪ S2) \ (S1 ∩ S2), z x) * (∏ x ∈ S1 ∩ S2, z x) := by
          rw [hIdemp (S1 ∩ S2)]
    _ = ∏ i ∈ S1 ∪ S2, z i := hDecomp.symm

theorem spanDegLE_mul {d k1 k2 : ℕ} {f g : (Fin d → ZMod 2) → ZMod 2}
    (hf : SpanDegLE d k1 f) (hg : SpanDegLE d k2 g) :
    SpanDegLE d (k1 + k2) (fun z => f z * g z) := by
  classical
  rcases hf with ⟨cf, hf0, hfeq⟩
  rcases hg with ⟨cg, hg0, hgeq⟩
  let coeff (T : Finset (Fin d)) : ZMod 2 :=
    ∑ p ∈ Finset.univ.filter (fun p : Finset (Fin d) × Finset (Fin d) => p.1 ∪ p.2 = T),
      cf p.1 * cg p.2
  refine ⟨coeff, fun T hT => ?_, fun z => ?_⟩
  · apply Finset.sum_eq_zero
    intro p hp
    have hU : p.1 ∪ p.2 = T := (Finset.mem_filter.mp hp).2
    have hCard : T.card ≤ p.1.card + p.2.card := by rw [← hU]; exact Finset.card_union_le p.1 p.2
    by_cases h1 : k1 < p.1.card
    · rw [hf0 p.1 h1, zero_mul]
    · have h2 : k2 < p.2.card := by omega
      rw [hg0 p.2 h2, mul_zero]
  · dsimp only
    rw [hfeq z, hgeq z, Finset.sum_mul]
    simp_rw [Finset.mul_sum]
    let H : Finset (Fin d) × Finset (Fin d) → ZMod 2 :=
      fun p => (cf p.1 * ∏ i ∈ p.1, z i) * (cg p.2 * ∏ j ∈ p.2, z j)
    change (∑ S1 : Finset (Fin d), ∑ S2 : Finset (Fin d), H (S1, S2)) = _
    rw [← Fintype.sum_prod_type H]
    have hTerm : ∀ p : Finset (Fin d) × Finset (Fin d),
        H p = (cf p.1 * cg p.2) * ∏ i ∈ p.1 ∪ p.2, z i := by
      intro p
      dsimp only [H]
      calc (cf p.1 * ∏ i ∈ p.1, z i) * (cg p.2 * ∏ j ∈ p.2, z j)
          = (cf p.1 * cg p.2) * ((∏ i ∈ p.1, z i) * (∏ j ∈ p.2, z j)) := by ring
        _ = (cf p.1 * cg p.2) * ∏ i ∈ p.1 ∪ p.2, z i := by rw [prod_union_zmod2]
    simp_rw [hTerm]
    symm
    simp only [coeff, Finset.sum_mul]
    have hRewriteT : ∀ T : Finset (Fin d),
        (∑ p ∈ (Finset.univ : Finset (Finset (Fin d) × Finset (Fin d))).filter
            (fun p => p.1 ∪ p.2 = T), (cf p.1 * cg p.2) * ∏ i ∈ T, z i) =
        (∑ p ∈ (Finset.univ : Finset (Finset (Fin d) × Finset (Fin d))).filter
            (fun p => p.1 ∪ p.2 = T), (cf p.1 * cg p.2) * ∏ i ∈ p.1 ∪ p.2, z i) := by
      intro T
      refine Finset.sum_congr rfl (fun p hp => ?_)
      rw [(Finset.mem_filter.mp hp).2]
    simp_rw [hRewriteT]
    exact Finset.sum_fiberwise_of_maps_to
      (s := (Finset.univ : Finset (Finset (Fin d) × Finset (Fin d))))
      (t := (Finset.univ : Finset (Finset (Fin d))))
      (g := fun p => p.1 ∪ p.2)
      (fun p _ => Finset.mem_univ (p.1 ∪ p.2))
      (fun p => (cf p.1 * cg p.2) * ∏ i ∈ p.1 ∪ p.2, z i)

/-- Every polynomial over `ZMod 2` of degree `k < d` sums to `0` over the entire `d`-cube. -/
theorem sum_cube_eq_zero_of_spanDegLE_lt {d k : ℕ} (hlt : k < d)
    {f : (Fin d → ZMod 2) → ZMod 2} (hf : SpanDegLE d k f) :
    (∑ z : (Fin d → ZMod 2), f z) = 0 := by
  classical
  rcases hf with ⟨coeff, hZero, hEq⟩
  simp_rw [hEq]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro S _
  by_cases hCard : k < S.card
  · simp [hZero S hCard]
  · push Not at hCard
    rw [← Finset.mul_sum]
    suffices hMonom : (∑ z : (Fin d → ZMod 2), ∏ i ∈ S, z i) = 0 by
      rw [hMonom, mul_zero]
    have hNotUniv : ∃ j : Fin d, j ∉ S := by
      by_contra hAll
      push Not at hAll
      have hEqU : S = Finset.univ := Finset.eq_univ_iff_forall.mpr hAll
      have hC : S.card = d := by rw [hEqU, Finset.card_univ, Fintype.card_fin]
      omega
    obtain ⟨j, hjNot⟩ := hNotUniv
    have hSplit := (Finset.sum_filter_add_sum_filter_not
      (s := (Finset.univ : Finset (Fin d → ZMod 2)))
      (p := fun z => z j = 0)
      (f := fun z => ∏ i ∈ S, z i)).symm
    rw [hSplit]
    -- Bijection `z ↦ Function.update z j 1` from `{z | z j = 0}` onto `{z | z j ≠ 0}`
    let S0 := Finset.univ.filter (fun z : Fin d → ZMod 2 => z j = 0)
    let S1 := Finset.univ.filter (fun z : Fin d → ZMod 2 => ¬ z j = 0)
    have hBij : (∑ z ∈ S1, ∏ i ∈ S, z i) = ∑ z ∈ S0, ∏ i ∈ S, z i := by
      symm
      refine Finset.sum_bij (fun z _ => Function.update z j 1) ?_ ?_ ?_ ?_
      · intro z _
        simp only [S1, Finset.mem_filter, Finset.mem_univ, true_and, Function.update_self]
        decide
      · intro z1 hz1 z2 hz2 hUpd
        have h10 : z1 j = 0 := (Finset.mem_filter.mp hz1).2
        have h20 : z2 j = 0 := (Finset.mem_filter.mp hz2).2
        funext i
        by_cases hij : i = j
        · subst hij; exact h10.trans h20.symm
        · have h := congrFun hUpd i
          simpa [Function.update, hij] using h
      · intro z hz1
        have hzj1 : z j = 1 := by
          have hne : z j ≠ 0 := (Finset.mem_filter.mp hz1).2
          have h01 : ∀ v : ZMod 2, v ≠ 0 → v = 1 := by decide
          exact h01 (z j) hne
        refine ⟨Function.update z j 0, ?_, ?_⟩
        · simp [S0]
        · funext i
          by_cases hij : i = j
          · subst hij; simp [hzj1]
          · simp [Function.update, hij]
      · intro z _
        refine Finset.prod_congr rfl (fun i hi => ?_)
        have hij : i ≠ j := fun h => hjNot (h ▸ hi)
        simp [Function.update, hij]
    change (∑ z ∈ S0, ∏ i ∈ S, z i) + (∑ z ∈ S1, ∏ i ∈ S, z i) = 0
    rw [hBij]
    exact zmod2_add_self _

/-- Single-wire group branching / word program over group carrier `G` on `n` Boolean inputs
(`none` represents a constant step; `some i` branches on `x i`). -/
abbrev GroupWordProg (n : ℕ) (G : Type*) := List (Option (Fin n) × G × G)

def evalWordStep {n : ℕ} {G : Type*} (s : Option (Fin n) × G × G) (x : Fin n → Bool) : G :=
  match s.1 with
  | none => s.2.1
  | some i => if x i then s.2.2 else s.2.1

def evalGroupWordProg {n : ℕ} {G : Type*} (e : G) (mulG : G → G → G) :
    GroupWordProg n G → (Fin n → Bool) → G
  | [], _ => e
  | s :: rest, x => mulG (evalWordStep s x) (evalGroupWordProg e mulG rest x)

private theorem q8_reconstruct_sab (q : Q) :
    toQ (q8SignBit q, ((ab (ι q)).2.1, (ab (ι q)).1)) = q := by
  revert q; decide

private theorem single_step_bool_spanDegLE1 {d : ℕ} (s : Option (Fin d) × Q × Q)
    (proj : Q → Bool) :
    SpanDegLE d 1 (fun z : Fin d → ZMod 2 => b2z (proj (evalWordStep s (fun i => z2b (z i))))) := by
  rcases s with ⟨optI, g0, g1⟩
  cases optI with
  | none =>
      exact spanDegLE_const d 1 (b2z (proj g0))
  | some i =>
      -- `f z = b2z (proj g0) + (b2z (proj g1) + b2z (proj g0)) * z i`
      have hEq : (fun z : Fin d → ZMod 2 => b2z (proj (evalWordStep (some i, g0, g1) (fun j => z2b (z j))))) =
          (fun z : Fin d → ZMod 2 =>
            b2z (proj g0) + (b2z (proj g1) + b2z (proj g0)) * z i) := by
        have hLin : ∀ (b0 b1 : Bool) (v : ZMod 2),
            (if z2b v then b2z b1 else b2z b0) = b2z b0 + (b2z b1 + b2z b0) * v := by
          decide
        funext z
        dsimp only [evalWordStep]
        have hPush : b2z (proj (if z2b (z i) then g1 else g0)) =
            if z2b (z i) then b2z (proj g1) else b2z (proj g0) := by
          cases z2b (z i) <;> rfl
        exact hPush.trans (hLin (proj g0) (proj g1) (z i))
      rw [hEq]
      refine spanDegLE_add (spanDegLE_const d 1 (b2z (proj g0))) ?_
      have hMul := spanDegLE_mul (k1 := 0) (k2 := 1)
        (spanDegLE_const d 0 (b2z (proj g1) + b2z (proj g0))) (spanDegLE_var le_rfl i)
      simpa using hMul

/-- **Solvable `Q₈` Nilpotency Degree Invariant:** For **every** single-wire `Q₈` word program `P`
of **arbitrary** length `L`, its Klein coordinates have `ZMod 2` degree `≤ 1` and its central sign
bit has `ZMod 2` degree `≤ 2`. -/
theorem q8WordProg_deg_bounds {d : ℕ} (P : GroupWordProg d Q) :
    SpanDegLE d 2 (fun z => b2z (q8SignBit (evalGroupWordProg 0 mul P (fun i => z2b (z i))))) ∧
      SpanDegLE d 1 (fun z => b2z ((ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).2.1)) ∧
      SpanDegLE d 1 (fun z => b2z ((ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).1)) := by
  induction P with
  | nil =>
      exact ⟨spanDegLE_const d 2 _, spanDegLE_const d 1 _, spanDegLE_const d 1 _⟩
  | cons s rest ih =>
      obtain ⟨hS2, hA2, hB2⟩ := ih
      have hS1 := spanDegLE_mono (by omega : 1 ≤ 2) (single_step_bool_spanDegLE1 s q8SignBit)
      have hA1 := single_step_bool_spanDegLE1 s (fun q => (ab (ι q)).2.1)
      have hB1 := single_step_bool_spanDegLE1 s (fun q => (ab (ι q)).1)
      have hMulQ : ∀ u v : Q,
          b2z (q8SignBit (mul u v)) =
            b2z (q8SignBit u) + b2z (q8SignBit v) +
              b2z (ab (ι u)).2.1 * b2z (ab (ι v)).2.1 +
              b2z (ab (ι u)).2.1 * b2z (ab (ι v)).1 +
              b2z (ab (ι u)).1 * b2z (ab (ι v)).1 ∧
          b2z (ab (ι (mul u v))).2.1 = b2z (ab (ι u)).2.1 + b2z (ab (ι v)).2.1 ∧
          b2z (ab (ι (mul u v))).1 = b2z (ab (ι u)).1 + b2z (ab (ι v)).1 := by
        decide
      refine ⟨?_, ?_, ?_⟩
      · have hEqS : (fun z : Fin d → ZMod 2 =>
            b2z (q8SignBit (evalGroupWordProg 0 mul (s :: rest) (fun i => z2b (z i))))) =
          (fun z =>
            b2z (q8SignBit (evalWordStep s (fun i => z2b (z i)))) +
            b2z (q8SignBit (evalGroupWordProg 0 mul rest (fun i => z2b (z i)))) +
            b2z (ab (ι (evalWordStep s (fun i => z2b (z i))))).2.1 *
              b2z (ab (ι (evalGroupWordProg 0 mul rest (fun i => z2b (z i))))).2.1 +
            b2z (ab (ι (evalWordStep s (fun i => z2b (z i))))).2.1 *
              b2z (ab (ι (evalGroupWordProg 0 mul rest (fun i => z2b (z i))))).1 +
            b2z (ab (ι (evalWordStep s (fun i => z2b (z i))))).1 *
              b2z (ab (ι (evalGroupWordProg 0 mul rest (fun i => z2b (z i))))).1) := by
          funext z; exact (hMulQ _ _).1
        rw [hEqS]
        exact spanDegLE_add
          (spanDegLE_add
            (spanDegLE_add (spanDegLE_add hS1 hS2) (spanDegLE_mul hA1 hA2))
            (spanDegLE_mul hA1 hB2))
          (spanDegLE_mul hB1 hB2)
      · have hEqA : (fun z : Fin d → ZMod 2 =>
            b2z (ab (ι (evalGroupWordProg 0 mul (s :: rest) (fun i => z2b (z i))))).2.1) =
          (fun z =>
            b2z (ab (ι (evalWordStep s (fun i => z2b (z i))))).2.1 +
            b2z (ab (ι (evalGroupWordProg 0 mul rest (fun i => z2b (z i))))).2.1) := by
          funext z; exact (hMulQ _ _).2.1
        rw [hEqA]; exact spanDegLE_add hA1 hA2
      · have hEqB : (fun z : Fin d → ZMod 2 =>
            b2z (ab (ι (evalGroupWordProg 0 mul (s :: rest) (fun i => z2b (z i))))).1) =
          (fun z =>
            b2z (ab (ι (evalWordStep s (fun i => z2b (z i))))).1 +
            b2z (ab (ι (evalGroupWordProg 0 mul rest (fun i => z2b (z i))))).1) := by
          funext z; exact (hMulQ _ _).2.2
        rw [hEqB]; exact spanDegLE_add hB1 hB2

/-- **1. `{+1, g_out}` Recognition Ceiling (`d = 3` Impossible at Every Length `L`):** No
single-wire `Q₈` word program `P` of any length `L` can recognize `conjAll 3` via any non-identity
output element `g_out ∈ Q₈ \ {0}`. -/
theorem q8WordProg_no_conjAll3_recognition (P : GroupWordProg 3 Q) (g_out : Q) (hg : g_out ≠ 0) :
    ¬ (∀ x : Fin 3 → Bool, evalGroupWordProg 0 mul P x = if conjAll 3 x then g_out else 0) := by
  intro hComp
  obtain ⟨hS, hA, hB⟩ := q8WordProg_deg_bounds P
  have hSum1 : (∑ z : (Fin 3 → ZMod 2), b2z (conjAll 3 (fun i => z2b (z i)))) = 1 := by
    decide
  by_cases hg4 : g_out = 4
  · subst hg4
    have hEq : (fun z : Fin 3 → ZMod 2 =>
        b2z (q8SignBit (evalGroupWordProg 0 mul P (fun i => z2b (z i))))) =
        (fun z => b2z (conjAll 3 (fun i => z2b (z i)))) := by
      funext z
      rw [hComp]
      cases conjAll 3 (fun i => z2b (z i)) <;> rfl
    rw [hEq] at hS
    have hZero := sum_cube_eq_zero_of_spanDegLE_lt (by omega : 2 < 3) hS
    rw [hZero] at hSum1
    exact zero_ne_one hSum1
  · have hNonCentralAll : ∀ q : Q, q ≠ 0 → q ≠ 4 → (ab (ι q)).2.1 = true ∨ (ab (ι q)).1 = true := by
      decide
    rcases hNonCentralAll g_out hg hg4 with hA1 | hB1
    · have hEq : (fun z : Fin 3 → ZMod 2 =>
          b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).2.1) =
          (fun z => b2z (conjAll 3 (fun i => z2b (z i)))) := by
        funext z
        rw [hComp]
        cases conjAll 3 (fun i => z2b (z i))
        · rfl
        · simp [hA1, b2z]
      rw [hEq] at hA
      have hZero := sum_cube_eq_zero_of_spanDegLE_lt (by omega : 1 < 3) hA
      rw [hZero] at hSum1
      exact zero_ne_one hSum1
    · have hEq : (fun z : Fin 3 → ZMod 2 =>
          b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).1) =
          (fun z => b2z (conjAll 3 (fun i => z2b (z i)))) := by
        funext z
        rw [hComp]
        cases conjAll 3 (fun i => z2b (z i))
        · rfl
        · simp [hB1, b2z]
      rw [hEq] at hB
      have hZero := sum_cube_eq_zero_of_spanDegLE_lt (by omega : 1 < 3) hB
      rw [hZero] at hSum1
      exact zero_ne_one hSum1

/-- **2. Arbitrary-Readout Ceiling (`d = 5` Impossible at Every Length `L`):** Even allowing an
arbitrary subset readout `R : Q → Bool`, no single-wire `Q₈` word program `P` of any length `L`
computes `conjAll 5`. -/
theorem q8WordProg_no_conjAll5_any_readout (P : GroupWordProg 5 Q) (R : Q → Bool) :
    ¬ (∀ x : Fin 5 → Bool, R (evalGroupWordProg 0 mul P x) = conjAll 5 x) := by
  intro hComp
  obtain ⟨hS, hA, hB⟩ := q8WordProg_deg_bounds P
  -- Expand any `R : Q → Bool` as an indicator sum over the 8 elements of `Q`, each of degree ≤ 4
  have hInd : ∀ q : Q,
      b2z (R q) =
        ∑ q0 : Q, b2z (R q0) *
          ((b2z (q8SignBit q) + b2z (!q8SignBit q0)) *
           (b2z (ab (ι q)).2.1 + b2z (!(ab (ι q0)).2.1)) *
           (b2z (ab (ι q)).1 + b2z (!(ab (ι q0)).1))) := by
    intro q
    have hDelta : ∀ q1 q0 : Q,
        (b2z (q8SignBit q1) + b2z (!q8SignBit q0)) *
          (b2z (ab (ι q1)).2.1 + b2z (!(ab (ι q0)).2.1)) *
          (b2z (ab (ι q1)).1 + b2z (!(ab (ι q0)).1)) =
          if q1 = q0 then 1 else 0 := by
      decide
    simp_rw [hDelta q]
    rw [Finset.sum_eq_single q]
    · simp
    · intro q0 _ hne; simp [hne.symm]
    · intro hAbs; exact False.elim (hAbs (Finset.mem_univ q))
  have hDegR : SpanDegLE 5 4
      (fun z : Fin 5 → ZMod 2 =>
        b2z (R (evalGroupWordProg 0 mul P (fun i => z2b (z i))))) := by
    have hFun : (fun z : Fin 5 → ZMod 2 =>
        b2z (R (evalGroupWordProg 0 mul P (fun i => z2b (z i))))) =
      (fun z =>
        ∑ q0 : Q, b2z (R q0) *
          ((b2z (q8SignBit (evalGroupWordProg 0 mul P (fun i => z2b (z i)))) + b2z (!q8SignBit q0)) *
           (b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).2.1 + b2z (!(ab (ι q0)).2.1)) *
           (b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).1 + b2z (!(ab (ι q0)).1)))) := by
      funext z; exact hInd _
    rw [hFun]
    -- Finite sum over `q0 : Q` of degree-≤4 terms
    have hEach : ∀ q0 : Q, SpanDegLE 5 4
        (fun z : Fin 5 → ZMod 2 =>
          b2z (R q0) *
            ((b2z (q8SignBit (evalGroupWordProg 0 mul P (fun i => z2b (z i)))) + b2z (!q8SignBit q0)) *
             (b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).2.1 + b2z (!(ab (ι q0)).2.1)) *
             (b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).1 + b2z (!(ab (ι q0)).1)))) := by
      intro q0
      have tS := spanDegLE_add hS (spanDegLE_const 5 2 (b2z (!q8SignBit q0)))
      have tA := spanDegLE_add hA (spanDegLE_const 5 1 (b2z (!(ab (ι q0)).2.1)))
      have tB := spanDegLE_add hB (spanDegLE_const 5 1 (b2z (!(ab (ι q0)).1)))
      have tSA := spanDegLE_mul tS tA
      have tSAB := spanDegLE_mul tSA tB
      have tScaled := spanDegLE_mul (k1 := 0) (k2 := 2 + 1 + 1)
        (spanDegLE_const 5 0 (b2z (R q0))) tSAB
      simpa using tScaled
    let term (q0 : Q) (z : Fin 5 → ZMod 2) : ZMod 2 :=
      b2z (R q0) *
        ((b2z (q8SignBit (evalGroupWordProg 0 mul P (fun i => z2b (z i)))) + b2z (!q8SignBit q0)) *
         (b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).2.1 + b2z (!(ab (ι q0)).2.1)) *
         (b2z (ab (ι (evalGroupWordProg 0 mul P (fun i => z2b (z i))))).1 + b2z (!(ab (ι q0)).1)))
    have hSumFn : SpanDegLE 5 4 (∑ q0 ∈ (Finset.univ : Finset Q), term q0) :=
      Finset.sum_induction term (fun f => SpanDegLE 5 4 f)
        (fun _ _ hf hg => spanDegLE_add hf hg)
        (spanDegLE_const 5 4 0)
        (fun q0 _ => hEach q0)
    have hPt : (∑ q0 ∈ (Finset.univ : Finset Q), term q0) =
        (fun z : Fin 5 → ZMod 2 => ∑ q0 : Q, term q0 z) := by
      funext z; simp [Finset.sum_apply]
    rwa [hPt] at hSumFn
  have hEq5 : (fun z : Fin 5 → ZMod 2 =>
      b2z (R (evalGroupWordProg 0 mul P (fun i => z2b (z i))))) =
      (fun z => b2z (conjAll 5 (fun i => z2b (z i)))) := by
    funext z; rw [hComp]
  rw [hEq5] at hDegR
  have hZero := sum_cube_eq_zero_of_spanDegLE_lt (by omega : 4 < 5) hDegR
  have hSum5 : (∑ z : (Fin 5 → ZMod 2), b2z (conjAll 5 (fun i => z2b (z i)))) = 1 := by
    decide
  rw [hZero] at hSum5
  exact zero_ne_one hSum5

/-- **3. Sharpness of `d = 4` for Arbitrary `Q₈` Readout:** The 6-step word `[i^{x₀}, j^{x₁}] i^{x₂} j^{x₃}`
tested against `7 = −k` computes `conjAll 4` on all 16 inputs. -/
def q8And4Prog : GroupWordProg 4 Q :=
  [(some 0, 0, 1), (some 1, 0, 2), (some 0, 0, 5), (some 1, 0, 6), (some 2, 0, 1), (some 3, 0, 2)]

theorem q8WordProg_conjAll4_achievable (x : Fin 4 → Bool) :
    decide (evalGroupWordProg 0 mul q8And4Prog x = 7) = conjAll 4 x := by
  have hAll : ∀ b0 b1 b2 b3 : Bool,
      decide (evalGroupWordProg 0 mul q8And4Prog ![b0, b1, b2, b3] = 7) =
        conjAll 4 ![b0, b1, b2, b3] := by
    decide
  have hx : x = ![x 0, x 1, x 2, x 3] := by funext i; fin_cases i <;> rfl
  rw [hx]; exact hAll (x 0) (x 1) (x 2) (x 3)

/-! ## 3. Non-solvable perfect `A₅` (`|A₅| = 60`), universal abelian blindness, and Barrington compiler -/

/-- Carrier of the alternating group `A₅` (`60` even permutations of `Fin 5` in Lehmer order). -/
abbrev A5 := Fin 60

/-- Balanced depth-6 base-8 lookup (`p₀ + 8 p₁ + 64 p₂ + 512 p₃ + 4096 p₄`) of the 60 even
permutations of `Fin 5` in Lehmer order `12 * d₀ + 3 * d₁ + d₂`. -/
private def a5PermCode (n : ℕ) : ℕ :=
  if n < 30 then
    if n < 15 then
      if n < 7 then
        if n < 3 then
          (if n < 1 then 18056 else (if n < 2 then 10440 else 13576))
        else
          (if n < 5 then (if n < 4 then 14416 else 17104) else (if n < 6 then 5904 else 17496))
      else
        if n < 11 then
          (if n < 9 then (if n < 8 then 6296 else 8984) else (if n < 10 then 9824 else 12960))
        else
          (if n < 13 then (if n < 12 then 5344 else 14465) else (if n < 14 then 17601 else 9985))
    else
      if n < 22 then
        if n < 18 then
          (if n < 16 then 17937 else (if n < 17 then 2257 else 12561))
        else
          (if n < 20 then (if n < 19 then 10265 else 16537) else (if n < 21 then 1305 else 13345))
      else
        if n < 26 then
          (if n < 24 then (if n < 23 then 1697 else 8417) else (if n < 25 then 17986 else 6338))
        else
          (if n < 28 then (if n < 27 then 13058 else 14346) else (if n < 29 then 16586 else 1802))
  else
    if n < 45 then
      if n < 37 then
        if n < 33 then
          (if n < 31 then 16922 else (if n < 32 then 2138 else 4378))
        else
          (if n < 35 then (if n < 34 then 5666 else 12386) else (if n < 36 then 738 else 10307))
      else
        if n < 41 then
          (if n < 39 then (if n < 38 then 17027 else 5379) else (if n < 40 then 17419 else 2187))
        else
          (if n < 43 then (if n < 42 then 8459 else 6163) else (if n < 44 then 16467 else 787))
    else
      if n < 52 then
        if n < 48 then
          (if n < 46 then 8739 else (if n < 47 then 1123 else 4259))
        else
          (if n < 50 then (if n < 49 then 13380 else 5764) else (if n < 51 then 8900 else 9740))
      else
        if n < 56 then
          (if n < 54 then (if n < 53 then 12428 else 1228) else (if n < 55 then 12820 else 1620))
        else
          (if n < 58 then (if n < 57 then 4308 else 5148) else (if n < 59 then 8284 else 668))

private def a5CodeAt (code i : ℕ) : ℕ :=
  match i with
  | 0 => code % 8
  | 1 => (code / 8) % 8
  | 2 => (code / 64) % 8
  | 3 => (code / 512) % 8
  | _ => (code / 4096) % 8

private def invParity5 (p0 p1 p2 p3 p4 : Fin 5) : Bool :=
  let cnt :=
    (if p0.val > p1.val then 1 else 0) + (if p0.val > p2.val then 1 else 0) +
    (if p0.val > p3.val then 1 else 0) + (if p0.val > p4.val then 1 else 0) +
    (if p1.val > p2.val then 1 else 0) + (if p1.val > p3.val then 1 else 0) +
    (if p1.val > p4.val then 1 else 0) + (if p2.val > p3.val then 1 else 0) +
    (if p2.val > p4.val then 1 else 0) + (if p3.val > p4.val then 1 else 0)
  decide (cnt % 2 = 0)

/-- Decode `g : A5` (`12 * d₀ + 3 * d₁ + d₂`) into its even permutation `Fin 5 → Fin 5`. -/
def a5ToPerm (g : A5) (i : Fin 5) : Fin 5 :=
  let v := a5CodeAt (a5PermCode g.val) i.val
  if h : v < 5 then ⟨v, h⟩ else 0

private def lehmerTripleToA5 (p0 p1 p2 : ℕ) : A5 :=
  let d1 := p1 - (if p0 < p1 then 1 else 0)
  let d2 := p2 - (if p0 < p2 then 1 else 0) - (if p1 < p2 then 1 else 0)
  let idx := 12 * p0 + 3 * d1 + d2
  if h : idx < 60 then ⟨idx, h⟩ else 0

/-- Encode an even permutation `f : Fin 5 → Fin 5` back to `A5` by its first three values. -/
def permToA5 (f : Fin 5 → Fin 5) : A5 :=
  lehmerTripleToA5 (f 0).val (f 1).val (f 2).val

/-- Check that `f : Fin 5 → Fin 5` is a bijection with an even number of inversions. -/
def isEvenPerm5 (f : Fin 5 → Fin 5) : Bool :=
  let p0 := f 0; let p1 := f 1; let p2 := f 2; let p3 := f 3; let p4 := f 4
  decide (p0 ≠ p1 ∧ p0 ≠ p2 ∧ p0 ≠ p3 ∧ p0 ≠ p4 ∧
          p1 ≠ p2 ∧ p1 ≠ p3 ∧ p1 ≠ p4 ∧
          p2 ≠ p3 ∧ p2 ≠ p4 ∧ p3 ≠ p4) &&
    invParity5 p0 p1 p2 p3 p4

/-- Group multiplication in `A₅` via permutation composition. -/
def a5Mul (a b : A5) : A5 :=
  let ca := a5PermCode a.val
  let cb := a5PermCode b.val
  lehmerTripleToA5
    (a5CodeAt ca (a5CodeAt cb 0))
    (a5CodeAt ca (a5CodeAt cb 1))
    (a5CodeAt ca (a5CodeAt cb 2))

/-- Group inverse in `A₅`. -/
def a5Inv (a : A5) : A5 :=
  let c := a5PermCode a.val
  let v0 := a5CodeAt c 0
  let v1 := a5CodeAt c 1
  let v2 := a5CodeAt c 2
  let v3 := a5CodeAt c 3
  let invAt (y : ℕ) : ℕ :=
    if v0 = y then 0
    else if v1 = y then 1
    else if v2 = y then 2
    else if v3 = y then 3
    else 4
  lehmerTripleToA5 (invAt 0) (invAt 1) (invAt 2)

/-- Group commutator `[u, v] = (u · v) · (u⁻¹ · v⁻¹)` in `A₅`. -/
def a5Comm (u v : A5) : A5 :=
  a5Mul (a5Mul u v) (a5Mul (a5Inv u) (a5Inv v))

/-- Group conjugation `c · g · c⁻¹` in `A₅`. -/
def a5Conj (c g : A5) : A5 :=
  a5Mul (a5Mul c g) (a5Inv c)

theorem a5_left_inv (g : A5) : permToA5 (a5ToPerm g) = g := by
  revert g; decide

theorem a5ToPerm_injective : Function.Injective a5ToPerm := by
  intro a b h
  rw [← a5_left_inv a, ← a5_left_inv b, h]

theorem a5ToPerm_isEvenPerm5 (g : A5) : isEvenPerm5 (a5ToPerm g) = true := by
  revert g; decide

theorem a5ToPerm_mul (a b : A5) :
    a5ToPerm (a5Mul a b) = (fun i => a5ToPerm a (a5ToPerm b i)) := by
  have hPt : ∀ x y : A5, ∀ i : Fin 5, a5ToPerm (a5Mul x y) i = a5ToPerm x (a5ToPerm y i) := by
    decide
  funext i; exact hPt a b i

theorem a5Mul_assoc (a b c : A5) : a5Mul (a5Mul a b) c = a5Mul a (a5Mul b c) := by
  apply a5ToPerm_injective
  simp only [a5ToPerm_mul]

theorem a5Mul_zero_left (a : A5) : a5Mul 0 a = a := by
  revert a; decide

theorem a5Mul_zero_right (a : A5) : a5Mul a 0 = a := by
  revert a; decide

theorem a5Mul_inv_right (a : A5) : a5Mul a (a5Inv a) = 0 := by
  revert a; decide

theorem a5Mul_inv_left (a : A5) : a5Mul (a5Inv a) a = 0 := by
  revert a; decide

theorem a5Inv_zero : a5Inv 0 = 0 := by decide

theorem a5Inv_inv (a : A5) : a5Inv (a5Inv a) = a := by
  revert a; decide

theorem a5Inv_mul (a b : A5) : a5Inv (a5Mul a b) = a5Mul (a5Inv b) (a5Inv a) := by
  have h1 : a5Mul (a5Mul a b) (a5Mul (a5Inv b) (a5Inv a)) = 0 := by
    rw [a5Mul_assoc, ← a5Mul_assoc b (a5Inv b) (a5Inv a), a5Mul_inv_right,
      a5Mul_zero_left, a5Mul_inv_right]
  calc a5Inv (a5Mul a b)
      = a5Mul (a5Inv (a5Mul a b)) 0 := (a5Mul_zero_right _).symm
    _ = a5Mul (a5Inv (a5Mul a b)) (a5Mul (a5Mul a b) (a5Mul (a5Inv b) (a5Inv a))) := by rw [h1]
    _ = a5Mul (a5Mul (a5Inv (a5Mul a b)) (a5Mul a b)) (a5Mul (a5Inv b) (a5Inv a)) := by
          rw [← a5Mul_assoc (a5Inv (a5Mul a b)) (a5Mul a b) (a5Mul (a5Inv b) (a5Inv a))]
    _ = a5Mul (a5Inv b) (a5Inv a) := by rw [a5Mul_inv_left, a5Mul_zero_left]

/-- Explicit single-commutator witness table `(u, v)` (`[u, v] = g`) for all 60 elements of `A₅`. -/
def a5CommWitness (g : A5) : A5 × A5 :=
  if g.val < 30 then
    if g.val < 15 then
      if g.val < 7 then
        if g.val < 3 then
          (if g.val < 1 then (0, 0) else (if g.val < 2 then (2, 12) else (1, 12)))
        else
          (if g.val < 5 then (if g.val < 4 then (1, 6) else (1, 24)) else (if g.val < 6 then (2, 24) else (2, 36)))
      else
        if g.val < 11 then
          (if g.val < 9 then (if g.val < 8 then (1, 36) else (1, 9)) else (if g.val < 10 then (1, 48) else (2, 48)))
        else
          (if g.val < 13 then (if g.val < 12 then (1, 3) else (7, 37)) else (if g.val < 14 then (4, 24) else (5, 24)))
    else
      if g.val < 22 then
        if g.val < 18 then
          (if g.val < 16 then (3, 12) else (if g.val < 17 then (1, 42) else (2, 54)))
        else
          (if g.val < 20 then (if g.val < 19 then (1, 57) else (6, 49)) else (if g.val < 21 then (2, 30) else (2, 45)))
      else
        if g.val < 26 then
          (if g.val < 24 then (if g.val < 23 then (9, 37) else (1, 33)) else (if g.val < 25 then (3, 24) else (1, 30)))
        else
          (if g.val < 28 then (if g.val < 27 then (2, 33) else (1, 39)) else (if g.val < 29 then (1, 15) else (2, 15)))
  else
    if g.val < 45 then
      if g.val < 37 then
        if g.val < 33 then
          (if g.val < 31 then (4, 37) else (if g.val < 32 then (6, 25) else (5, 25)))
        else
          (if g.val < 35 then (if g.val < 34 then (5, 49) else (9, 26)) else (if g.val < 36 then (4, 26) else (1, 45)))
      else
        if g.val < 41 then
          (if g.val < 39 then (if g.val < 38 then (4, 48) else (2, 42)) else (if g.val < 40 then (2, 18) else (1, 18)))
        else
          (if g.val < 43 then (if g.val < 42 then (1, 51) else (5, 12)) else (if g.val < 44 then (4, 13) else (3, 14)))
    else
      if g.val < 52 then
        if g.val < 48 then
          (if g.val < 46 then (9, 50) else (if g.val < 47 then (3, 26) else (7, 49)))
        else
          (if g.val < 50 then (if g.val < 49 then (2, 57) else (5, 36)) else (if g.val < 51 then (1, 54) else (1, 21)))
      else
        if g.val < 56 then
          (if g.val < 54 then (if g.val < 53 then (2, 21) else (1, 27)) else (if g.val < 55 then (4, 12) else (5, 14)))
        else
          (if g.val < 58 then (if g.val < 57 then (3, 13) else (6, 38)) else (if g.val < 59 then (3, 25) else (7, 12)))

/-- **Ore's Property / Perfectness of `A₅` (`[A₅, A₅] = A₅`):** Every element of `A₅` is a single
commutator `[u, v]`. -/
theorem a5_every_elem_is_commutator (g : A5) :
    a5Comm (a5CommWitness g).1 (a5CommWitness g).2 = g ∧ ∃ u v : A5, a5Comm u v = g := by
  have hWit : ∀ x : A5, a5Comm (a5CommWitness x).1 (a5CommWitness x).2 = x := by decide
  exact ⟨hWit g, (a5CommWitness g).1, (a5CommWitness g).2, hWit g⟩

/-- **Universal Abelian Character Blindness:** Every group homomorphism from `A₅` into **any**
commutative group `H` is identically `1` on all 60 elements of `A₅`. -/
theorem a5_hom_to_commGroup_trivial {H : Type*} [CommGroup H]
    (φ : A5 → H) (hHom : ∀ a b : A5, φ (a5Mul a b) = φ a * φ b) (g : A5) :
    φ g = 1 := by
  have hId : φ 0 = 1 := by
    have h := hHom 0 0
    rw [a5Mul_zero_left] at h
    exact mul_left_cancel (h.symm.trans (mul_one (φ 0)).symm)
  have hInv : ∀ x : A5, φ (a5Inv x) = (φ x)⁻¹ := by
    intro x
    have h := hHom x (a5Inv x)
    rw [a5Mul_inv_right, hId] at h
    exact eq_inv_of_mul_eq_one_right h.symm
  obtain ⟨_, u, v, rfl⟩ := a5_every_elem_is_commutator g
  unfold a5Comm
  rw [hHom, hHom, hHom, hInv u, hInv v]
  calc (φ u * φ v) * ((φ u)⁻¹ * (φ v)⁻¹)
      = (φ u * (φ u)⁻¹) * (φ v * (φ v)⁻¹) := by
          rw [mul_assoc, ← mul_assoc (φ v), mul_comm (φ v) (φ u)⁻¹, mul_assoc, ← mul_assoc]
    _ = 1 := by simp

/-- Canonical 5-cycle `(0 1 2 3 4)` (`![1, 2, 3, 4, 0]`, index `16`) for Barrington's compiler. -/
def barAlpha : A5 := 16

/-- Boolean `(other, change)` formula syntax for Barrington compilation over `A₅`. -/
inductive SignFormula (n : ℕ) where
  | const : Bool → SignFormula n
  | var : Fin n → SignFormula n
  | not : SignFormula n → SignFormula n
  | other : SignFormula n → SignFormula n → SignFormula n
  | change : SignFormula n → SignFormula n → SignFormula n

def SignFormula.eval {n : ℕ} : SignFormula n → (Fin n → Bool) → Bool
  | .const b, _ => b
  | .var i, x => x i
  | .not F, x => !(F.eval x)
  | .other F G, x => otherOp (F.eval x) (G.eval x)
  | .change F G, x => changeOp (F.eval x) (G.eval x)

def conjA5Prog {n : ℕ} (c : A5) (P : GroupWordProg n A5) : GroupWordProg n A5 :=
  P.map (fun s => (s.1, a5Conj c s.2.1, a5Conj c s.2.2))

def evalA5Prog {n : ℕ} (P : GroupWordProg n A5) (x : Fin n → Bool) : A5 :=
  evalGroupWordProg 0 a5Mul P x

private theorem evalA5Prog_append {n : ℕ} (P Q : GroupWordProg n A5) (x : Fin n → Bool) :
    evalA5Prog (P ++ Q) x = a5Mul (evalA5Prog P x) (evalA5Prog Q x) := by
  induction P with
  | nil => simp [evalA5Prog, evalGroupWordProg, a5Mul_zero_left]
  | cons s rest ih =>
      simp only [List.cons_append, evalA5Prog, evalGroupWordProg] at ih ⊢
      rw [ih, a5Mul_assoc]

private theorem a5Conj_mul (c a b : A5) :
    a5Conj c (a5Mul a b) = a5Mul (a5Conj c a) (a5Conj c b) := by
  unfold a5Conj
  rw [a5Mul_assoc (a5Mul c a) (a5Inv c) (a5Mul (a5Mul c b) (a5Inv c)),
    ← a5Mul_assoc (a5Inv c) (a5Mul c b) (a5Inv c),
    ← a5Mul_assoc (a5Inv c) c b, a5Mul_inv_left, a5Mul_zero_left,
    ← a5Mul_assoc (a5Mul c a) b (a5Inv c), a5Mul_assoc c a b]

private theorem a5Conj_zero (c : A5) : a5Conj c 0 = 0 := by
  unfold a5Conj; rw [a5Mul_zero_right, a5Mul_inv_right]

private theorem evalA5Prog_conj {n : ℕ} (c : A5) (P : GroupWordProg n A5) (x : Fin n → Bool) :
    evalA5Prog (conjA5Prog c P) x = a5Conj c (evalA5Prog P x) := by
  induction P with
  | nil => simp [conjA5Prog, evalA5Prog, evalGroupWordProg, a5Conj_zero]
  | cons s rest ih =>
      simp only [conjA5Prog, List.map_cons, evalA5Prog, evalGroupWordProg] at ih ⊢
      have hStep : evalWordStep (s.1, a5Conj c s.2.1, a5Conj c s.2.2) x =
          a5Conj c (evalWordStep s x) := by
        rcases s with ⟨optI, g0, g1⟩
        cases optI with
        | none => rfl
        | some i => dsimp only [evalWordStep]; cases x i <;> rfl
      rw [hStep, ih, ← a5Conj_mul]

def barNotProg {n : ℕ} (P : GroupWordProg n A5) : GroupWordProg n A5 :=
  conjA5Prog 11 P ++ [(none, barAlpha, barAlpha)]

def barChangeProg {n : ℕ} (P Q : GroupWordProg n A5) : GroupWordProg n A5 :=
  conjA5Prog 3 P ++ conjA5Prog 2 Q ++ conjA5Prog 8 P ++ conjA5Prog 7 Q

def barOtherProg {n : ℕ} (P Q : GroupWordProg n A5) : GroupWordProg n A5 :=
  barNotProg (barChangeProg
    (barNotProg (barChangeProg P (barNotProg Q)))
    (barNotProg (barChangeProg (barNotProg P) Q)))

/-- Compile any `(other, change)` Boolean formula `SignFormula n` into a single-wire `A₅` word
program evaluating to `{0, barAlpha}`. -/
def compileBarrington {n : ℕ} : SignFormula n → GroupWordProg n A5
  | .const b => [(none, if b then barAlpha else 0, if b then barAlpha else 0)]
  | .var i => [(some i, 0, barAlpha)]
  | .not F => barNotProg (compileBarrington F)
  | .change F G => barChangeProg (compileBarrington F) (compileBarrington G)
  | .other F G => barOtherProg (compileBarrington F) (compileBarrington G)

private theorem barNotProg_correct {n : ℕ} (P : GroupWordProg n A5) (x : Fin n → Bool) (b : Bool)
    (hP : evalA5Prog P x = if b then barAlpha else 0) :
    evalA5Prog (barNotProg P) x = if !b then barAlpha else 0 := by
  unfold barNotProg
  rw [evalA5Prog_append, evalA5Prog_conj, hP]
  have hTail : evalA5Prog ([(none, barAlpha, barAlpha)] : GroupWordProg n A5) x = barAlpha :=
    a5Mul_zero_right barAlpha
  rw [hTail]
  cases b <;> decide

private theorem barChangeProg_correct {n : ℕ} (P Q : GroupWordProg n A5)
    (x : Fin n → Bool) (a b : Bool)
    (hP : evalA5Prog P x = if a then barAlpha else 0)
    (hQ : evalA5Prog Q x = if b then barAlpha else 0) :
    evalA5Prog (barChangeProg P Q) x = if changeOp a b then barAlpha else 0 := by
  unfold barChangeProg
  rw [evalA5Prog_append, evalA5Prog_append, evalA5Prog_append,
    evalA5Prog_conj, evalA5Prog_conj, evalA5Prog_conj, evalA5Prog_conj, hP, hQ]
  cases a <;> cases b <;> decide

/-- **Barrington `(other, change)` Compiler Correctness over `A₅`:** Every Boolean formula
`F : SignFormula n` compiles into a single-wire `A₅` word program taking value `barAlpha` (`16`)
when `F.eval x = true` and `0` (`id`) when `F.eval x = false`. -/
theorem compileBarrington_correct {n : ℕ} (F : SignFormula n) (x : Fin n → Bool) :
    evalA5Prog (compileBarrington F) x = if F.eval x then barAlpha else 0 := by
  induction F with
  | const b =>
      simp only [compileBarrington, SignFormula.eval, evalA5Prog, evalGroupWordProg,
        evalWordStep, a5Mul_zero_right]
      rfl
  | var i =>
      simp only [compileBarrington, SignFormula.eval, evalA5Prog, evalGroupWordProg,
        evalWordStep, a5Mul_zero_right]
      rfl
  | not F ih =>
      exact barNotProg_correct (compileBarrington F) x (F.eval x) ih
  | change F G ihF ihG =>
      exact barChangeProg_correct (compileBarrington F) (compileBarrington G)
        x (F.eval x) (G.eval x) ihF ihG
  | other F G ihF ihG =>
      unfold compileBarrington barOtherProg
      have hNQ := barNotProg_correct _ x (G.eval x) ihG
      have hNP := barNotProg_correct _ x (F.eval x) ihF
      have hL := barNotProg_correct _ x _ (barChangeProg_correct _ _ x _ _ ihF hNQ)
      have hR := barNotProg_correct _ x _ (barChangeProg_correct _ _ x _ _ hNP ihG)
      have hTop := barNotProg_correct _ x _ (barChangeProg_correct _ _ x _ _ hL hR)
      rw [hTop]
      change _ = if otherOp (F.eval x) (G.eval x) then barAlpha else 0
      cases F.eval x <;> cases G.eval x <;> rfl

/-- Formula representation of `conjAll d` (`d`-way `changeOp`). -/
def conjFormula (d : ℕ) : SignFormula d :=
  (List.finRange d).foldl (fun acc i => .change acc (.var i)) (.const true)

theorem conjFormula_eval (d : ℕ) (x : Fin d → Bool) :
    (conjFormula d).eval x = conjAll d x := by
  unfold conjFormula conjAll
  have hFold : ∀ (L : List (Fin d)) (init : SignFormula d),
      (L.foldl (fun acc i => SignFormula.change acc (.var i)) init).eval x =
        (init.eval x && L.all (fun i => x i)) := by
    intro L
    induction L with
    | nil => intro init; simp
    | cons i rest ih =>
        intro init
        simp only [List.foldl_cons, ih, SignFormula.eval, changeOp, List.all_cons, Bool.and_assoc]
  rw [hFold, SignFormula.eval, Bool.true_and]
  by_cases hAll : ∀ i : Fin d, x i = true
  · rw [decide_eq_true hAll]
    exact List.all_eq_true.mpr (fun i _ => hAll i)
  · rw [decide_eq_false hAll]
    apply Bool.eq_false_iff.mpr
    intro hT
    apply hAll
    intro i
    exact List.all_eq_true.mp hT i (List.mem_finRange i)

/-- **Non-Solvable Escape from `Q₈` Degree Ceilings:** Over `A₅`, single-wire `{0, barAlpha}` word
programs compute `conjAll d` for **every** `d : ℕ` (including `d = 3` and `d = 5`, both impossible
over `Q₈`). -/
theorem a5_computes_conjAll (d : ℕ) :
    ∃ P : GroupWordProg d A5, ∀ x : Fin d → Bool,
      evalA5Prog P x = if conjAll d x then barAlpha else 0 :=
  ⟨compileBarrington (conjFormula d), fun x => by
    rw [compileBarrington_correct, conjFormula_eval]⟩

/-- Eight-element generator slice of `A₅` (`{0, 1, 2, 3, 13, 16, 23, 34}`) encoded on 3 bits. -/
def a5Slice8 (b0 b1 b2 : Bool) : A5 :=
  match b0, b1, b2 with
  | false, false, false => 0
  | true,  false, false => 1
  | false, true,  false => 2
  | true,  true,  false => 3
  | false, false, true  => 13
  | true,  false, true  => 16
  | false, true,  true  => 23
  | true,  true,  true  => 34

/-- 6-wire chiral commutator test `[g(x₀,x₁,x₂), h(x₃,x₄,x₅)] == barAlpha` (`16⁻¹ = 48 ≠ 16`). -/
def a5ChiralComm6 (x : Fin 6 → Bool) : Bool :=
  decide (a5Comm (a5Slice8 (x 0) (x 1) (x 2)) (a5Slice8 (x 3) (x 4) (x 5)) = barAlpha)

/-- **6-Wire Chiral Commutator `changeCount` Separation (`A₅` `≥ 5` vs `Q₈` `= 2`):** Because
`barAlpha⁻¹ = 48 ≠ barAlpha`, `a5ChiralComm6` fires on a unique pair `(34, 23)` across the `64`
6-wire inputs (full `ZMod 2` degree `6`), forcing `5 ≤ D.changeCount` on every shared-wire
`(other, change)` circuit `D : Decider 6` computing `a5ChiralComm6` (whereas `q8PairSignDecider`
computes `Q₈` pair multiplication in `2` `.change` gates). -/
theorem a5ChiralComm6_changeCount_ge_five (D : Decider 6)
    (hComputes : ∀ x : Fin 6 → Bool, D.eval x = a5ChiralComm6 x) :
    5 ≤ D.changeCount := by
  have hAff : ∀ i : Fin 6,
      IsAffineOn (⊤ : Submodule (ZMod 2) (Fin 6 → ZMod 2)) 0 (fun z => b2z (z2b (z i))) :=
    fun i => ⟨0, LinearMap.proj i, fun _ _ => by simp⟩
  have hOdd : (∑ u : (Fin 6 → ZMod 2), b2z (a5ChiralComm6 (fun i => z2b (u i)))) = 1 := by
    let e2 : Fin 2 ≃ ZMod 2 :=
      { toFun := fun k => (k.val : ZMod 2)
        invFun := fun z => ⟨z.val, z.val_lt⟩
        left_inv := fun k => by fin_cases k <;> rfl
        right_inv := fun z => by fin_cases z <;> rfl }
    -- Evaluate sum over `Fin 6 → ZMod 2` via 6 nested `ZMod 2` sums of size 2
    have h6 : (∑ u : (Fin 6 → ZMod 2), b2z (a5ChiralComm6 (fun i => z2b (u i)))) =
        ∑ z0 : ZMod 2, ∑ z1 : ZMod 2, ∑ z2 : ZMod 2,
          ∑ z3 : ZMod 2, ∑ z4 : ZMod 2, ∑ z5 : ZMod 2,
            b2z (a5ChiralComm6 ![z2b z0, z2b z1, z2b z2, z2b z3, z2b z4, z2b z5]) := by
      let eVec : (Fin 6 → ZMod 2) ≃
          ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 :=
        { toFun := fun u => (u 0, u 1, u 2, u 3, u 4, u 5)
          invFun := fun ⟨z0, z1, z2, z3, z4, z5⟩ => ![z0, z1, z2, z3, z4, z5]
          left_inv := fun u => by funext i; fin_cases i <;> rfl
          right_inv := fun ⟨_, _, _, _, _, _⟩ => rfl }
      rw [Fintype.sum_equiv eVec _
        (fun t => b2z (a5ChiralComm6
          ![z2b t.1, z2b t.2.1, z2b t.2.2.1, z2b t.2.2.2.1, z2b t.2.2.2.2.1, z2b t.2.2.2.2.2]))
        (fun u => by
          congr 2; funext i; fin_cases i <;> rfl)]
      simp only [Fintype.sum_prod_type]
    rw [h6]
    decide
  have hGe := odd_cube_changeCount_ge (by omega : 1 ≤ 6) D (fun u i => z2b (u i)) hAff
    (by simp_rw [hComputes]; exact hOdd)
  omega

/-! ## 4. All-`N` delocalized `A₅` holonomy, universal `T²` formula, all-modulus blindness, & 3-SAT compilation -/

def a5EvalOrientedEdge {E : ℕ} (a : Fin E → A5) (es : Fin E × Bool) : A5 :=
  if es.2 then a es.1 else a5Inv (a es.1)

def a5FaceHol {E F : ℕ} (sys : TriSystem E F) (a : Fin E → A5) (f : Fin F) : A5 :=
  let tf := sys f
  a5Mul (a5Mul (a5EvalOrientedEdge a tf.1) (a5EvalOrientedEdge a tf.2.1))
    (a5EvalOrientedEdge a tf.2.2)

def a5SphereTarget (N : ℕ) (g : A5) (f : Fin (2 * N + 4)) : A5 :=
  if f.val = 2 * N + 3 then g else 0

private theorem a5_tri_solve_mid (x y z : A5) (h : a5Mul (a5Mul x y) (a5Inv z) = 0) :
    y = a5Mul (a5Inv x) z := by
  have h2 : a5Mul x y = z := by
    have hDirect : a5Mul (a5Mul (a5Mul x y) (a5Inv z)) z = a5Mul 0 z :=
      congrArg (fun w => a5Mul w z) h
    rwa [a5Mul_assoc, a5Mul_inv_left, a5Mul_zero_right, a5Mul_zero_left] at hDirect
  have hL : a5Mul (a5Inv x) (a5Mul x y) = a5Mul (a5Inv x) z :=
    congrArg (fun w => a5Mul (a5Inv x) w) h2
  rwa [← a5Mul_assoc, a5Mul_inv_left, a5Mul_zero_left] at hL

private theorem a5_tri_solve_mid_inv (x y z : A5) (h : a5Mul (a5Mul x (a5Inv y)) (a5Inv z) = 0) :
    y = a5Mul (a5Inv z) x := by
  have hInvY := a5_tri_solve_mid x (a5Inv y) z h
  have hI := congrArg a5Inv hInvY
  rwa [a5Inv_inv, a5Inv_mul, a5Inv_inv] at hI

private theorem a5_faceHol_sphereSys_succ_lt (N : ℕ) (a : Fin (3 * (N + 1) + 6) → A5)
    (f : Fin (2 * (N + 1) + 4)) (hf : f.val < 2 * N + 3) :
    a5FaceHol (sphereSys (N + 1)) a f =
      a5FaceHol (sphereSys N) (fun e => a ⟨e.val, by omega⟩) ⟨f.val, by omega⟩ := by
  change a5FaceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold a5FaceHol subdivideSphere
  simp only [hf, ↓reduceDIte, a5EvalOrientedEdge]

private theorem a5_faceHol_sphereSys_succ_eq0 (N : ℕ) (a : Fin (3 * (N + 1) + 6) → A5)
    (f : Fin (2 * (N + 1) + 4)) (hf0 : f.val = 2 * N + 3) :
    a5FaceHol (sphereSys (N + 1)) a f =
      a5Mul (a5Mul (a5EvalOrientedEdge (fun e => a ⟨e.val, by omega⟩)
                     ((sphereSys N) ⟨2 * N + 3, by omega⟩).1)
                   (a ⟨3 * N + 7, by omega⟩))
            (a5Inv (a ⟨3 * N + 6, by omega⟩)) := by
  have hlt : ¬ (2 * N + 3 < 2 * N + 3) := by omega
  change a5FaceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold a5FaceHol subdivideSphere
  simp only [hf0, hlt, ↓reduceDIte, ↓reduceIte, a5EvalOrientedEdge]; rfl

private theorem a5_faceHol_sphereSys_succ_eq1 (N : ℕ) (a : Fin (3 * (N + 1) + 6) → A5)
    (f : Fin (2 * (N + 1) + 4)) (hf1 : f.val = 2 * N + 4) :
    a5FaceHol (sphereSys (N + 1)) a f =
      a5Mul (a5Mul (a5EvalOrientedEdge (fun e => a ⟨e.val, by omega⟩)
                     ((sphereSys N) ⟨2 * N + 3, by omega⟩).2.1)
                   (a ⟨3 * N + 8, by omega⟩))
            (a5Inv (a ⟨3 * N + 7, by omega⟩)) := by
  have hlt : ¬ (2 * N + 4 < 2 * N + 3) := by omega
  have hne0 : ¬ (2 * N + 4 = 2 * N + 3) := by omega
  change a5FaceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold a5FaceHol subdivideSphere
  simp only [hf1, hlt, hne0, ↓reduceDIte, ↓reduceIte, a5EvalOrientedEdge]; rfl

private theorem a5_faceHol_sphereSys_succ_eq2 (N : ℕ) (a : Fin (3 * (N + 1) + 6) → A5)
    (f : Fin (2 * (N + 1) + 4)) (hf2 : f.val = 2 * N + 5) :
    a5FaceHol (sphereSys (N + 1)) a f =
      a5Mul (a5Mul (a5EvalOrientedEdge (fun e => a ⟨e.val, by omega⟩)
                     ((sphereSys N) ⟨2 * N + 3, by omega⟩).2.2)
                   (a ⟨3 * N + 6, by omega⟩))
            (a5Inv (a ⟨3 * N + 8, by omega⟩)) := by
  have hlt : ¬ (2 * N + 5 < 2 * N + 3) := by omega
  have hne0 : ¬ (2 * N + 5 = 2 * N + 3) := by omega
  have hne1 : ¬ (2 * N + 5 = 2 * N + 4) := by omega
  change a5FaceHol (subdivideSphere N (sphereSys N)) a f = _
  unfold a5FaceHol subdivideSphere
  simp only [hf2, hlt, hne0, hne1, ↓reduceDIte, ↓reduceIte, a5EvalOrientedEdge]; rfl

/-- **Van Kampen `S²` Closure over Non-Solvable Centerless `A₅` for All `N`:** -/
theorem a5_sphereSys_van_kampen_closure :
    ∀ (N : ℕ) (a : Fin (3 * N + 6) → A5),
      (∀ f : Fin (2 * N + 4), f.val < 2 * N + 3 → a5FaceHol (sphereSys N) a f = 0) →
      a5FaceHol (sphereSys N) a ⟨2 * N + 3, by omega⟩ = 0
  | 0, a, hPrev => by
      have h0 := hPrev 0 (by decide)
      have h1 := hPrev 1 (by decide)
      have h2 := hPrev 2 (by decide)
      have he3 : a 3 = a5Mul (a5Inv (a 0)) (a 1) := a5_tri_solve_mid (a 0) (a 3) (a 1) h0
      have he5 : a 5 = a5Mul (a5Inv (a 1)) (a 2) := a5_tri_solve_mid (a 1) (a 5) (a 2) h1
      have he4 : a 4 = a5Mul (a5Inv (a 0)) (a 2) := a5_tri_solve_mid_inv (a 2) (a 4) (a 0) h2
      change a5Mul (a5Mul (a 4) (a5Inv (a 5))) (a5Inv (a 3)) = 0
      rw [he3, he5, he4, a5Inv_mul, a5Inv_inv, a5Inv_mul, a5Inv_inv]
      -- `((a0⁻¹ a2) * (a2⁻¹ a1)) * (a1⁻¹ a0) = 0`
      rw [a5Mul_assoc (a5Inv (a 0)) (a 2) (a5Mul (a5Inv (a 2)) (a 1)),
        ← a5Mul_assoc (a 2) (a5Inv (a 2)) (a 1), a5Mul_inv_right, a5Mul_zero_left,
        a5Mul_assoc (a5Inv (a 0)) (a 1) (a5Mul (a5Inv (a 1)) (a 0)),
        ← a5Mul_assoc (a 1) (a5Inv (a 1)) (a 0), a5Mul_inv_right, a5Mul_zero_left,
        a5Mul_inv_left]
  | N + 1, a, hPrev => by
      let aOld : Fin (3 * N + 6) → A5 := fun e => a ⟨e.val, by omega⟩
      have hOld : ∀ f : Fin (2 * N + 4), f.val < 2 * N + 3 →
          a5FaceHol (sphereSys N) aOld f = 0 := by
        intro f hf
        have hNew := hPrev ⟨f.val, by omega⟩ (by dsimp; omega)
        rwa [a5_faceHol_sphereSys_succ_lt N a ⟨f.val, by omega⟩ hf] at hNew
      have hLastOld := a5_sphereSys_van_kampen_closure N aOld hOld
      have hSub0 := hPrev ⟨2 * N + 3, by omega⟩ (by dsimp; omega)
      have hSub1 := hPrev ⟨2 * N + 4, by omega⟩ (by dsimp; omega)
      rw [a5_faceHol_sphereSys_succ_eq0 N a ⟨2 * N + 3, by omega⟩ rfl] at hSub0
      rw [a5_faceHol_sphereSys_succ_eq1 N a ⟨2 * N + 4, by omega⟩ rfl] at hSub1
      let tf := (sphereSys N) ⟨2 * N + 3, by omega⟩
      let x1 := a5EvalOrientedEdge aOld tf.1
      let x2 := a5EvalOrientedEdge aOld tf.2.1
      let x3 := a5EvalOrientedEdge aOld tf.2.2
      let d1 := a ⟨3 * N + 6, by omega⟩
      let d2 := a ⟨3 * N + 7, by omega⟩
      let d3 := a ⟨3 * N + 8, by omega⟩
      have hd2 : d2 = a5Mul (a5Inv x1) d1 := a5_tri_solve_mid x1 d2 d1 hSub0
      have hd3 : d3 = a5Mul (a5Inv x2) d2 := a5_tri_solve_mid x2 d3 d2 hSub1
      rw [hd2] at hd3
      have hOldProd : a5Mul (a5Mul x1 x2) x3 = 0 := hLastOld
      -- From `(x1 * x2) * x3 = 0`, `x3 * (x1 * x2) = 0` via left-conjugation by `x3`:
      have hRotProd : a5Mul (a5Mul x3 x1) x2 = 0 := by
        have h1 : a5Mul (a5Mul x3 (a5Mul (a5Mul x1 x2) x3)) (a5Inv x3) =
            a5Mul (a5Mul x3 0) (a5Inv x3) :=
          congrArg (fun w => a5Mul (a5Mul x3 w) (a5Inv x3)) hOldProd
        rw [a5Mul_zero_right, a5Mul_inv_right,
          a5Mul_assoc x3 (a5Mul (a5Mul x1 x2) x3) (a5Inv x3),
          a5Mul_assoc (a5Mul x1 x2) x3 (a5Inv x3),
          a5Mul_inv_right, a5Mul_zero_right, ← a5Mul_assoc] at h1
        exact h1
      rw [a5_faceHol_sphereSys_succ_eq2 N a ⟨2 * (N + 1) + 3, by omega⟩ (by dsimp; omega)]
      change a5Mul (a5Mul x3 d1) (a5Inv d3) = 0
      rw [hd3, a5Inv_mul, a5Inv_mul, a5Inv_inv, a5Inv_inv]
      -- `(x3 * d1) * ((d1⁻¹ * x1) * x2) = (x3 * x1) * x2 = 0`
      rw [a5Mul_assoc (a5Inv d1) x1 x2,
        a5Mul_assoc x3 d1 (a5Mul (a5Inv d1) (a5Mul x1 x2)),
        ← a5Mul_assoc d1 (a5Inv d1) (a5Mul x1 x2),
        a5Mul_inv_right, a5Mul_zero_left, ← a5Mul_assoc]
      exact hRotProd

/-- **1. All-`N` `S²` Unsatisfiability for Every Non-Identity `A₅` Defect (`59 / 59` Defects):** -/
theorem a5_sphereSys_defect_unsat (N : ℕ) (g : A5) (hg : g ≠ 0) :
    ¬ ∃ a : Fin (3 * N + 6) → A5,
      ∀ f : Fin (2 * N + 4), a5FaceHol (sphereSys N) a f = a5SphereTarget N g f := by
  rintro ⟨a, ha⟩
  have hPrev : ∀ f : Fin (2 * N + 4), f.val < 2 * N + 3 → a5FaceHol (sphereSys N) a f = 0 := by
    intro f hf
    have h := ha f
    have hne : f.val ≠ 2 * N + 3 := by omega
    simpa [a5SphereTarget, hne] using h
  have hZero := a5_sphereSys_van_kampen_closure N a hPrev
  have hLast := ha ⟨2 * N + 3, by omega⟩
  simp only [a5SphereTarget, ↓reduceIte] at hLast
  exact hg (hLast.symm.trans hZero)

private theorem a5Conj_inv (h x : A5) : a5Inv (a5Conj h x) = a5Conj h (a5Inv x) := by
  unfold a5Conj
  rw [a5Inv_mul, a5Inv_inv, a5Inv_mul, a5Mul_assoc]

private theorem a5FaceHol_conj {E F : ℕ} (sys : TriSystem E F) (h : A5)
    (a : Fin E → A5) (f : Fin F) :
    a5FaceHol sys (fun e => a5Conj h (a e)) f = a5Conj h (a5FaceHol sys a f) := by
  have hEdge : ∀ es : Fin E × Bool,
      a5EvalOrientedEdge (fun e => a5Conj h (a e)) es =
        a5Conj h (a5EvalOrientedEdge a es) := by
    intro ⟨e, b⟩
    cases b
    · simp [a5EvalOrientedEdge, a5Conj_inv]
    · rfl
  unfold a5FaceHol
  dsimp only
  rw [hEdge, hEdge, hEdge, ← a5Conj_mul, ← a5Conj_mul]

private def a5TetraPuncturedAssign (f_skip : Fin 4) (g : A5) (e : Fin 6) : A5 :=
  match f_skip.val, e.val with
  | 0, 3 => a5Inv g
  | 1, 5 => a5Inv g
  | 2, 4 => g
  | _, _ => 0

private theorem a5TetraPuncturedAssign_sat (g : A5) (f_skip f : Fin 4) (hfNe : f ≠ f_skip) :
    a5FaceHol (sphereSys 0) (a5TetraPuncturedAssign f_skip g) f = a5SphereTarget 0 g f := by
  decide +revert

/-- **2. All-`N` Maximal `(2 * N + 3)`-Local Punctured Satisfiability for Every `g : A5`:**
Deleting **any** single face `f_skip : Fin (2 * N + 4)` makes `a5SphereTarget N g` satisfiable on
`sphereSys N` via closed-form gauge conjugation `x₃⁻¹ · a(e) · x₃`. -/
theorem a5_sphereSys_punctured_sat (N : ℕ) (g : A5) (f_skip : Fin (2 * N + 4)) :
    ∃ a : Fin (3 * N + 6) → A5,
      ∀ f : Fin (2 * N + 4), f ≠ f_skip → a5FaceHol (sphereSys N) a f = a5SphereTarget N g f := by
  induction N with
  | zero =>
      exact ⟨a5TetraPuncturedAssign f_skip g, fun f hfNe =>
        a5TetraPuncturedAssign_sat g f_skip f hfNe⟩
  | succ N ih =>
      by_cases hSkipOld : f_skip.val < 2 * N + 3
      · obtain ⟨aRaw, hRaw⟩ := ih ⟨f_skip.val, by omega⟩
        let tf := (sphereSys N) ⟨2 * N + 3, by omega⟩
        let x3Raw := a5EvalOrientedEdge aRaw tf.2.2
        -- Gauge-conjugate `aRaw` by `x3Raw⁻¹` so `(x3' * x1') * x2' = (x1Raw * x2Raw) * x3Raw = g`!
        let aOld : Fin (3 * N + 6) → A5 := fun e => a5Conj (a5Inv x3Raw) (aRaw e)
        let x1 := a5EvalOrientedEdge aOld tf.1
        let x2 := a5EvalOrientedEdge aOld tf.2.1
        let x3 := a5EvalOrientedEdge aOld tf.2.2
        let aNew : Fin (3 * (N + 1) + 6) → A5 := fun e =>
          if h : e.val < 3 * N + 6 then aOld ⟨e.val, h⟩
          else if e.val = 3 * N + 6 then 0
          else if e.val = 3 * N + 7 then a5Inv x1
          else a5Inv (a5Mul x1 x2)
        have hOldFun : (fun e : Fin (3 * N + 6) => aNew ⟨e.val, by omega⟩) = aOld := by
          funext e; simp [aNew, e.isLt]
        have hN6 : aNew ⟨3 * N + 6, by omega⟩ = 0 := by simp [aNew]
        have hN7 : aNew ⟨3 * N + 7, by omega⟩ = a5Inv x1 := by simp [aNew]
        have hN8 : aNew ⟨3 * N + 8, by omega⟩ = a5Inv (a5Mul x1 x2) := by simp [aNew]
        have hx1Def : a5EvalOrientedEdge aOld ((sphereSys N) ⟨2 * N + 3, by omega⟩).1 = x1 := rfl
        have hx2Def : a5EvalOrientedEdge aOld ((sphereSys N) ⟨2 * N + 3, by omega⟩).2.1 = x2 := rfl
        have hx3Def : a5EvalOrientedEdge aOld ((sphereSys N) ⟨2 * N + 3, by omega⟩).2.2 = x3 := rfl
        refine ⟨aNew, fun f hfNe => ?_⟩
        by_cases hf : f.val < 2 * N + 3
        · have hOldNe : (⟨f.val, by omega⟩ : Fin (2 * N + 4)) ≠ ⟨f_skip.val, by omega⟩ := by
            intro hEq; exact hfNe (Fin.ext (Fin.mk.inj hEq))
          have hEqRaw := hRaw ⟨f.val, by omega⟩ hOldNe
          have hNotLastOld : f.val ≠ 2 * N + 3 := by omega
          have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
          simp only [a5SphereTarget, hNotLastOld, ↓reduceIte] at hEqRaw
          simp only [a5SphereTarget, hNotLastNew, ↓reduceIte]
          rw [a5_faceHol_sphereSys_succ_lt N aNew f hf, hOldFun]
          have hOldEta : aOld = (fun e => a5Conj (a5Inv x3Raw) (aRaw e)) := rfl
          rw [hOldEta, a5FaceHol_conj, hEqRaw, a5Conj_zero]
        · by_cases hf0 : f.val = 2 * N + 3
          · have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
            simp only [a5SphereTarget, hNotLastNew, ↓reduceIte]
            rw [a5_faceHol_sphereSys_succ_eq0 N aNew f hf0, hOldFun, hN7, hN6, hx1Def,
              a5Mul_inv_right, a5Inv_zero, a5Mul_zero_left]
          · by_cases hf1 : f.val = 2 * N + 4
            · have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
              simp only [a5SphereTarget, hNotLastNew, ↓reduceIte]
              rw [a5_faceHol_sphereSys_succ_eq1 N aNew f hf1, hOldFun, hN8, hN7, hx2Def,
                a5Inv_mul, a5Inv_inv, ← a5Mul_assoc x2 (a5Inv x2) (a5Inv x1),
                a5Mul_inv_right, a5Mul_zero_left, a5Mul_inv_left]
            · have hf2 : f.val = 2 * N + 5 := by omega
              have hfLast : f.val = 2 * (N + 1) + 3 := by omega
              simp only [a5SphereTarget, hfLast, ↓reduceIte]
              have hLastNe : (⟨2 * N + 3, by omega⟩ : Fin (2 * N + 4)) ≠ ⟨f_skip.val, by omega⟩ := by
                intro hEq; have hv := Fin.mk.inj hEq; omega
              have hRawLast := hRaw ⟨2 * N + 3, by omega⟩ hLastNe
              simp only [a5SphereTarget, ↓reduceIte] at hRawLast
              rw [a5_faceHol_sphereSys_succ_eq2 N aNew f hf2, hOldFun, hN6, hN8, hx3Def,
                a5Mul_zero_right, a5Inv_inv]
              have hEdgeConj : ∀ es : Fin (3 * N + 6) × Bool,
                  a5EvalOrientedEdge aOld es =
                    a5Conj (a5Inv x3Raw) (a5EvalOrientedEdge aRaw es) := by
                intro ⟨e, b⟩
                cases b
                · simp [a5EvalOrientedEdge, aOld, a5Conj_inv]
                · rfl
              have hx3Eq : x3 = x3Raw := by
                have hx3Unf : x3 = a5EvalOrientedEdge aOld tf.2.2 := rfl
                have hx3RawUnf : a5EvalOrientedEdge aRaw tf.2.2 = x3Raw := rfl
                rw [hx3Unf, hEdgeConj, hx3RawUnf]
                unfold a5Conj
                rw [a5Mul_inv_left, a5Mul_zero_left, a5Inv_inv]
              have hx12Eq : a5Mul x1 x2 =
                  a5Conj (a5Inv x3Raw)
                    (a5Mul (a5EvalOrientedEdge aRaw tf.1) (a5EvalOrientedEdge aRaw tf.2.1)) := by
                have hx1Unf : x1 = a5EvalOrientedEdge aOld tf.1 := rfl
                have hx2Unf : x2 = a5EvalOrientedEdge aOld tf.2.1 := rfl
                rw [hx1Unf, hx2Unf, hEdgeConj, hEdgeConj, ← a5Conj_mul]
              rw [hx3Eq, hx12Eq]
              unfold a5Conj
              rw [a5Inv_inv, ← a5Mul_assoc x3Raw (a5Mul (a5Inv x3Raw) _) x3Raw,
                ← a5Mul_assoc x3Raw (a5Inv x3Raw) _, a5Mul_inv_right, a5Mul_zero_left]
              exact hRawLast
      · -- `f_skip` is one of the 3 new faces `2*N+3, 2*N+4, 2*N+5`: all old edges = 0!
        let d1Choice : A5 := if f_skip.val = 2 * N + 3 then g else 0
        let d3Choice : A5 := if f_skip.val = 2 * N + 4 then a5Inv g else 0
        let aNew : Fin (3 * (N + 1) + 6) → A5 := fun e =>
          if e.val < 3 * N + 6 then 0
          else if e.val = 3 * N + 6 then d1Choice
          else if e.val = 3 * N + 7 then 0
          else d3Choice
        have hOldZero : (fun e : Fin (3 * N + 6) => aNew ⟨e.val, by omega⟩) = (fun _ => 0) := by
          funext e; simp [aNew, e.isLt]
        have hEdge0 : ∀ es : Fin (3 * N + 6) × Bool, a5EvalOrientedEdge (fun _ => 0) es = 0 := by
          intro ⟨_, b⟩; cases b <;> simp [a5EvalOrientedEdge, a5Inv_zero]
        have hN6 : aNew ⟨3 * N + 6, by omega⟩ = d1Choice := by simp [aNew]
        have hN7 : aNew ⟨3 * N + 7, by omega⟩ = 0 := by simp [aNew]
        have hN8 : aNew ⟨3 * N + 8, by omega⟩ = d3Choice := by simp [aNew]
        refine ⟨aNew, fun f hfNe => ?_⟩
        by_cases hf : f.val < 2 * N + 3
        · have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
          simp only [a5SphereTarget, hNotLastNew, ↓reduceIte]
          rw [a5_faceHol_sphereSys_succ_lt N aNew f hf, hOldZero]
          unfold a5FaceHol; dsimp only
          rw [hEdge0, hEdge0, hEdge0, a5Mul_zero_left, a5Mul_zero_left]
        · by_cases hf0 : f.val = 2 * N + 3
          · have hSkipNe3 : f_skip.val ≠ 2 * N + 3 := fun hEq => hfNe (Fin.ext (by omega))
            have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
            simp only [a5SphereTarget, hNotLastNew, ↓reduceIte]
            rw [a5_faceHol_sphereSys_succ_eq0 N aNew f hf0, hOldZero, hEdge0, hN7, hN6]
            simp only [d1Choice, hSkipNe3, ↓reduceIte, a5Inv_zero, a5Mul_zero_left]
          · by_cases hf1 : f.val = 2 * N + 4
            · have hNotLastNew : f.val ≠ 2 * (N + 1) + 3 := by omega
              simp only [a5SphereTarget, hNotLastNew, ↓reduceIte]
              rw [a5_faceHol_sphereSys_succ_eq1 N aNew f hf1, hOldZero, hEdge0, hN8, hN7]
              have hSkipNe4 : f_skip.val ≠ 2 * N + 4 := fun hEq => hfNe (Fin.ext (by omega))
              simp only [d3Choice, hSkipNe4, ↓reduceIte, a5Inv_zero, a5Mul_zero_left]
            · have hf2 : f.val = 2 * N + 5 := by omega
              have hfLast : f.val = 2 * (N + 1) + 3 := by omega
              have hSkipNe5 : f_skip.val ≠ 2 * N + 5 := fun hEq => hfNe (Fin.ext (by omega))
              simp only [a5SphereTarget, hfLast, ↓reduceIte]
              rw [a5_faceHol_sphereSys_succ_eq2 N aNew f hf2, hOldZero, hEdge0, hN6, hN8,
                a5Mul_zero_left]
              by_cases hSkip3 : f_skip.val = 2 * N + 3
              · have h34 : ¬ (2 * N + 3 = 2 * N + 4) := by omega
                simp only [d1Choice, d3Choice, hSkip3, h34, ↓reduceIte, a5Inv_zero,
                  a5Mul_zero_right]
              · have hSkip4 : f_skip.val = 2 * N + 4 := by omega
                have h43 : ¬ (2 * N + 4 = 2 * N + 3) := by omega
                simp only [d1Choice, d3Choice, hSkip4, h43, ↓reduceIte, a5Inv_inv,
                  a5Mul_zero_left]

/-- Universal 21-edge formula in `(u, v)` realizing face holonomies `(0, …, 0, [u, v])` on the
14-face genus-1 Heawood torus triangulation `heawoodTorusSys`. -/
def heawoodCommAssign (u v : A5) (e : Fin 21) : A5 :=
  match e.val with
  | 0  => u
  | 1  => a5Mul u v
  | 2  => a5Mul u v
  | 7  => v
  | 9  => a5Inv u
  | 10 => a5Mul (a5Inv u) (a5Inv v)
  | 14 => a5Mul (a5Inv v) (a5Inv u)
  | 15 => a5Inv v
  | 17 => a5Inv v
  | 20 => a5Inv v
  | _  => 0

/-- **3. Genus-1 Torus Handle Reversal for All `60 / 60` Elements of `A₅`:** Every defect `g : A5`
is satisfiable on `heawoodTorusSys` (`g` on face `13`, `0` on faces `0..12`). -/
theorem a5_heawoodTorus_all_defects_sat (g : A5) :
    let uv := a5CommWitness g
    ∀ f : Fin 14,
      a5FaceHol heawoodTorusSys (heawoodCommAssign uv.1 uv.2) f =
        if f.val = 13 then g else 0 := by
  have hCheck : ∀ (x : A5) (f : Fin 14),
      a5FaceHol heawoodTorusSys
        (heawoodCommAssign (a5CommWitness x).1 (a5CommWitness x).2) f =
        if f.val = 13 then x else 0 := by
    decide
  exact hCheck g

/-- Seven-term `{−1, 0, +1}` signed combination of `13`-holonomy triples in `A₅³` matching the
unit total weight and all three single-slot marginals of `(0, 0, 0)`. -/
def a5SwapWeight (t : A5 × A5 × A5) : ℤ :=
  if t = (0, 0, 13) ∨ t = (4, 30, 15) ∨ t = (6, 24, 0) ∨ t = (13, 6, 4) then 1
  else if t = (4, 6, 13) ∨ t = (6, 30, 4) ∨ t = (13, 24, 15) then -1
  else 0

private def a5SwapSupport : Finset (A5 × A5 × A5) :=
  {(0, 0, 13), (4, 6, 13), (4, 30, 15), (6, 24, 0), (6, 30, 4), (13, 6, 4), (13, 24, 15)}

private theorem sum_univ_a5Swap {α : Type*} [AddCommMonoid α]
    (F : A5 × A5 × A5 → α) (hZero : ∀ t, a5SwapWeight t = 0 → F t = 0) :
    (∑ t : A5 × A5 × A5, F t) = ∑ t ∈ a5SwapSupport, F t := by
  symm
  refine Finset.sum_subset (Finset.subset_univ a5SwapSupport) (fun t _ hNotMem => ?_)
  apply hZero
  unfold a5SwapWeight
  simp only [a5SwapSupport, Finset.mem_insert, Finset.mem_singleton, not_or] at hNotMem
  rcases hNotMem with ⟨h1, h2, h3, h4, h5, h6, h7⟩
  simp [h1, h2, h3, h4, h5, h6, h7]

theorem a5Swap_supported_on_defect13 :
    (13 : A5) ≠ 0 ∧ a5Mul (a5Mul (0 : A5) 0) 0 = 0 ∧
      ∀ t : A5 × A5 × A5, a5SwapWeight t ≠ 0 → a5Mul (a5Mul t.1 t.2.1) t.2.2 = 13 := by
  refine ⟨by decide, by decide, fun t hNe => ?_⟩
  have hCases :
      t = (0, 0, 13) ∨ t = (4, 6, 13) ∨ t = (4, 30, 15) ∨ t = (6, 24, 0) ∨
        t = (6, 30, 4) ∨ t = (13, 6, 4) ∨ t = (13, 24, 15) := by
    by_contra hNot
    apply hNe
    unfold a5SwapWeight
    push Not at hNot
    rcases hNot with ⟨h1, h2, h3, h4, h5, h6, h7⟩
    simp [h1, h2, h3, h4, h5, h6, h7]
  rcases hCases with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

/-- **Exact `ℤ` Marginal Indistinguishability over `A₅`:** -/
theorem a5Swap_exact_Z_marginals :
    (∑ t : A5 × A5 × A5, a5SwapWeight t) = 1 ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5, if t.1 = q then a5SwapWeight t else 0) =
        if q = 0 then 1 else 0) ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5, if t.2.1 = q then a5SwapWeight t else 0) =
        if q = 0 then 1 else 0) ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5, if t.2.2 = q then a5SwapWeight t else 0) =
        if q = 0 then 1 else 0) := by
  have h0 : (∑ t : A5 × A5 × A5, a5SwapWeight t) = ∑ t ∈ a5SwapSupport, a5SwapWeight t :=
    sum_univ_a5Swap _ (fun _ h => h)
  have h1 : ∀ q : A5, (∑ t : A5 × A5 × A5, if t.1 = q then a5SwapWeight t else 0) =
      ∑ t ∈ a5SwapSupport, if t.1 = q then a5SwapWeight t else 0 :=
    fun q => sum_univ_a5Swap _ (fun _ h => by simp [h])
  have h2 : ∀ q : A5, (∑ t : A5 × A5 × A5, if t.2.1 = q then a5SwapWeight t else 0) =
      ∑ t ∈ a5SwapSupport, if t.2.1 = q then a5SwapWeight t else 0 :=
    fun q => sum_univ_a5Swap _ (fun _ h => by simp [h])
  have h3 : ∀ q : A5, (∑ t : A5 × A5 × A5, if t.2.2 = q then a5SwapWeight t else 0) =
      ∑ t ∈ a5SwapSupport, if t.2.2 = q then a5SwapWeight t else 0 :=
    fun q => sum_univ_a5Swap _ (fun _ h => by simp [h])
  simp only [h0, h1, h2, h3]
  decide

/-- **Universal All-Modulus (`ZMod m` for Every `m : ℕ`, Including Every Prime `𝔽_p`) Marginal
Indistinguishability over `A₅`:** -/
theorem a5Swap_exact_ZMod_marginals (m : ℕ) :
    (∑ t : A5 × A5 × A5, (a5SwapWeight t : ZMod m)) = 1 ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5, if t.1 = q then (a5SwapWeight t : ZMod m) else 0) =
        if q = 0 then 1 else 0) ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5, if t.2.1 = q then (a5SwapWeight t : ZMod m) else 0) =
        if q = 0 then 1 else 0) ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5, if t.2.2 = q then (a5SwapWeight t : ZMod m) else 0) =
        if q = 0 then 1 else 0) := by
  obtain ⟨hTot, hM1, hM2, hM3⟩ := a5Swap_exact_Z_marginals
  have hCastIte : ∀ (P : Prop) [Decidable P] (v : ℤ),
      ((if P then v else 0 : ℤ) : ZMod m) = if P then (v : ZMod m) else 0 := by
    intro P _ v; split_ifs <;> simp
  refine ⟨?_, fun q => ?_, fun q => ?_, fun q => ?_⟩
  · have h := congrArg (Int.cast : ℤ → ZMod m) hTot
    simpa [Int.cast_sum] using h
  · have h := congrArg (Int.cast : ℤ → ZMod m) (hM1 q)
    simp only [Int.cast_sum, hCastIte] at h
    simpa using h
  · have h := congrArg (Int.cast : ℤ → ZMod m) (hM2 q)
    simp only [Int.cast_sum, hCastIte] at h
    simpa using h
  · have h := congrArg (Int.cast : ℤ → ZMod m) (hM3 q)
    simp only [Int.cast_sum, hCastIte] at h
    simpa using h

/-- **Exact Uniform Rational LP Cover (`1 / 3600` per `g`-triple, `1 / 60` per edge state for
Every `g : A5`):** -/
theorem a5Defect_uniform_LP_marginals (g : A5) :
    (∑ t : A5 × A5 × A5,
      if a5Mul (a5Mul t.1 t.2.1) t.2.2 = g then (1 / 3600 : ℚ) else 0) = 1 ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5,
        if a5Mul (a5Mul t.1 t.2.1) t.2.2 = g ∧ t.1 = q then (1 / 3600 : ℚ) else 0) = 1 / 60) ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5,
        if a5Mul (a5Mul t.1 t.2.1) t.2.2 = g ∧ t.2.1 = q then (1 / 3600 : ℚ) else 0) = 1 / 60) ∧
      (∀ q : A5, (∑ t : A5 × A5 × A5,
        if a5Mul (a5Mul t.1 t.2.1) t.2.2 = g ∧ t.2.2 = q then (1 / 3600 : ℚ) else 0) = 1 / 60) := by
  have hSolveC : ∀ a b c : A5,
      (a5Mul (a5Mul a b) c = g) ↔ (c = a5Mul (a5Inv (a5Mul a b)) g) := by
    intro a b c
    constructor
    · intro h
      have hL : a5Mul (a5Inv (a5Mul a b)) (a5Mul (a5Mul a b) c) =
          a5Mul (a5Inv (a5Mul a b)) g :=
        congrArg (fun w => a5Mul (a5Inv (a5Mul a b)) w) h
      rwa [← a5Mul_assoc, a5Mul_inv_left, a5Mul_zero_left] at hL
    · rintro rfl
      rw [← a5Mul_assoc, a5Mul_inv_right, a5Mul_zero_left]
  have hSolveA : ∀ a b c : A5,
      (a5Mul (a5Mul a b) c = g) ↔ (a = a5Mul g (a5Inv (a5Mul b c))) := by
    intro a b c
    rw [a5Mul_assoc]
    constructor
    · intro h
      have hR : a5Mul (a5Mul a (a5Mul b c)) (a5Inv (a5Mul b c)) =
          a5Mul g (a5Inv (a5Mul b c)) :=
        congrArg (fun w => a5Mul w (a5Inv (a5Mul b c))) h
      rwa [a5Mul_assoc, a5Mul_inv_right, a5Mul_zero_right] at hR
    · rintro rfl
      rw [a5Mul_assoc, a5Mul_inv_left, a5Mul_zero_right]
  have hSum3 : ∀ F : A5 × A5 × A5 → ℚ,
      (∑ t : A5 × A5 × A5, F t) = ∑ a : A5, ∑ b : A5, ∑ c : A5, F (a, b, c) := by
    intro F
    rw [Fintype.sum_prod_type]
    exact Finset.sum_congr rfl (fun _ _ => Fintype.sum_prod_type _)
  refine ⟨?_, fun q => ?_, fun q => ?_, fun q => ?_⟩
  · rw [hSum3]
    simp_rw [hSolveC]
    simp [Finset.sum_const]
    norm_num
  · rw [hSum3]
    simp_rw [hSolveC]
    have hInner : ∀ a : A5,
        (∑ b : A5, ∑ c : A5,
          if c = a5Mul (a5Inv (a5Mul a b)) g ∧ a = q then (1 / 3600 : ℚ) else 0) =
        if a = q then (60 / 3600 : ℚ) else 0 := by
      intro a
      by_cases ha : a = q
      · subst ha; simp [Finset.sum_const]; norm_num
      · simp [ha]
    simp_rw [hInner]
    simp
    norm_num
  · rw [hSum3]
    simp_rw [hSolveC]
    have hInner : ∀ a b : A5,
        (∑ c : A5,
          if c = a5Mul (a5Inv (a5Mul a b)) g ∧ b = q then (1 / 3600 : ℚ) else 0) =
        if b = q then (1 / 3600 : ℚ) else 0 := by
      intro a b
      by_cases hb : b = q
      · subst hb; simp
      · simp [hb]
    simp_rw [hInner]
    simp [Finset.sum_const]
    norm_num
  · rw [hSum3]
    have hSwapBC : ∀ a : A5,
        (∑ b : A5, ∑ c : A5,
          if a5Mul (a5Mul a b) c = g ∧ c = q then (1 / 3600 : ℚ) else 0) =
        (∑ c : A5, ∑ b : A5,
          if a5Mul (a5Mul a b) c = g ∧ c = q then (1 / 3600 : ℚ) else 0) :=
      fun _ => Finset.sum_comm
    simp_rw [hSwapBC]
    rw [Finset.sum_comm]
    have hSwapAB : ∀ c : A5,
        (∑ a : A5, ∑ b : A5,
          if a5Mul (a5Mul a b) c = g ∧ c = q then (1 / 3600 : ℚ) else 0) =
        (∑ b : A5, ∑ a : A5,
          if a5Mul (a5Mul a b) c = g ∧ c = q then (1 / 3600 : ℚ) else 0) :=
      fun _ => Finset.sum_comm
    simp_rw [hSwapAB]
    simp_rw [hSolveA]
    have hInner : ∀ c b : A5,
        (∑ a : A5,
          if a = a5Mul g (a5Inv (a5Mul b c)) ∧ c = q then (1 / 3600 : ℚ) else 0) =
        if c = q then (1 / 3600 : ℚ) else 0 := by
      intro c b
      by_cases hc : c = q
      · subst hc; simp
      · simp [hc]
    simp_rw [hInner]
    simp [Finset.sum_const]
    norm_num

/-! ### Unrestricted-`A₅` Boolean-domain equation and 3-CNF equisatisfiability -/

def a5Pow5 (x : A5) : A5 :=
  a5Mul (a5Mul (a5Mul x x) (a5Mul x x)) x

/-- Two pure `A₅` equations with constants `13` and `16 = barAlpha` that carve out `{0, 30}` from
all `60` elements of `A₅` without any domain restriction. -/
def a5BoolDomainEq (w : A5) : Prop :=
  a5Conj w 13 = 13 ∧ a5Pow5 (a5Mul barAlpha w) = 0

instance (w : A5) : Decidable (a5BoolDomainEq w) := by
  unfold a5BoolDomainEq; infer_instance

theorem a5BoolDomainEq_iff (w : A5) : a5BoolDomainEq w ↔ (w = 0 ∨ w = 30) := by
  revert w; decide

/-- Group term mapping `{0, 30}` onto `{0, barAlpha}` (`false ↦ 0`, `true ↦ 16`). -/
def a5ToAlphaBit (w : A5) : A5 :=
  a5Conj 4 (a5Comm w 3)

def a5NotAlpha (v : A5) : A5 :=
  a5Mul (a5Conj 11 v) barAlpha

def a5AndAlpha (u v : A5) : A5 :=
  a5Comm (a5Conj 3 u) (a5Conj 2 v)

def a5LitAlpha {n : ℕ} (w : Fin n → A5) (lit : Fin n × Bool) : A5 :=
  if lit.2 then a5ToAlphaBit (w lit.1) else a5NotAlpha (a5ToAlphaBit (w lit.1))

def a5ClauseAlpha {n : ℕ} (w : Fin n → A5)
    (cl : (Fin n × Bool) × (Fin n × Bool) × (Fin n × Bool)) : A5 :=
  a5NotAlpha (a5AndAlpha
    (a5AndAlpha (a5NotAlpha (a5LitAlpha w cl.1)) (a5NotAlpha (a5LitAlpha w cl.2.1)))
    (a5NotAlpha (a5LitAlpha w cl.2.2)))

def evalClause3 {n : ℕ} (x : Fin n → Bool)
    (cl : (Fin n × Bool) × (Fin n × Bool) × (Fin n × Bool)) : Bool :=
  (if cl.1.2 then x cl.1.1 else !(x cl.1.1)) ||
    (if cl.2.1.2 then x cl.2.1.1 else !(x cl.2.1.1)) ||
    (if cl.2.2.2 then x cl.2.2.1 else !(x cl.2.2.1))

private theorem a5ToAlphaBit_eval (b : Bool) :
    a5ToAlphaBit (if b then 30 else 0) = if b then barAlpha else 0 := by
  cases b <;> decide

private theorem a5NotAlpha_eval (b : Bool) :
    a5NotAlpha (if b then barAlpha else 0) = if !b then barAlpha else 0 := by
  cases b <;> decide

private theorem a5AndAlpha_eval (a b : Bool) :
    a5AndAlpha (if a then barAlpha else 0) (if b then barAlpha else 0) =
      if (a && b) then barAlpha else 0 := by
  cases a <;> cases b <;> decide

private theorem a5LitAlpha_eval {n : ℕ} (x : Fin n → Bool) (lit : Fin n × Bool) :
    a5LitAlpha (fun i => if x i then 30 else 0) lit =
      if (if lit.2 then x lit.1 else !(x lit.1)) then barAlpha else 0 := by
  rcases lit with ⟨i, p⟩
  cases p <;> simp [a5LitAlpha, a5ToAlphaBit_eval, a5NotAlpha_eval]

private theorem a5ClauseAlpha_eval {n : ℕ} (x : Fin n → Bool)
    (cl : (Fin n × Bool) × (Fin n × Bool) × (Fin n × Bool)) :
    a5ClauseAlpha (fun i => if x i then 30 else 0) cl =
      if evalClause3 x cl then barAlpha else 0 := by
  unfold a5ClauseAlpha evalClause3
  rw [a5LitAlpha_eval, a5LitAlpha_eval, a5LitAlpha_eval,
    a5NotAlpha_eval, a5NotAlpha_eval, a5NotAlpha_eval,
    a5AndAlpha_eval, a5AndAlpha_eval, a5NotAlpha_eval]
  generalize (if cl.1.2 then x cl.1.1 else !(x cl.1.1)) = l1
  generalize (if cl.2.1.2 then x cl.2.1.1 else !(x cl.2.1.1)) = l2
  generalize (if cl.2.2.2 then x cl.2.2.1 else !(x cl.2.2.1)) = l3
  cases l1 <;> cases l2 <;> cases l3 <;> rfl

/-- **Unrestricted-`A₅` 3-CNF Group-Equation Equisatisfiability:** Any `n`-variable 3-CNF formula
`clauses` is Boolean-satisfiable if and only if the corresponding system of unrestricted `A₅`
group equations (`a5BoolDomainEq (w i)` for each variable and `a5ClauseAlpha w cl = barAlpha` for
each clause, with `w : Fin n → A5` ranging over all 60 elements of `A₅`) is satisfiable. -/
theorem a5_3cnf_equisatisfiable {n : ℕ}
    (clauses : List ((Fin n × Bool) × (Fin n × Bool) × (Fin n × Bool))) :
    (∃ x : Fin n → Bool, ∀ cl ∈ clauses, evalClause3 x cl = true) ↔
      (∃ w : Fin n → A5,
        (∀ i : Fin n, a5BoolDomainEq (w i)) ∧
        (∀ cl ∈ clauses, a5ClauseAlpha w cl = barAlpha)) := by
  constructor
  · rintro ⟨x, hx⟩
    let w : Fin n → A5 := fun i => if x i then 30 else 0
    refine ⟨w, fun i => ?_, fun cl hcl => ?_⟩
    · rw [a5BoolDomainEq_iff]
      cases x i <;> simp [w]
    · have hEv := a5ClauseAlpha_eval x cl
      change a5ClauseAlpha w cl = if evalClause3 x cl then barAlpha else 0 at hEv
      rw [hEv, hx cl hcl]
      rfl
  · rintro ⟨w, hDom, hCl⟩
    let x : Fin n → Bool := fun i => decide (w i = 30)
    have hwEq : w = (fun i => if x i then (30 : A5) else 0) := by
      funext i
      rcases (a5BoolDomainEq_iff (w i)).mp (hDom i) with h0 | h30
      · simp [x, h0]
      · simp [x, h30]
    refine ⟨x, fun cl hcl => ?_⟩
    have hVal := hCl cl hcl
    rw [hwEq, a5ClauseAlpha_eval x cl] at hVal
    cases hEv : evalClause3 x cl
    · rw [hEv] at hVal
      exact absurd hVal (by decide)
    · rfl

end ObeliskV6.Analysis.Information.NonSolvableHolonomyCut
