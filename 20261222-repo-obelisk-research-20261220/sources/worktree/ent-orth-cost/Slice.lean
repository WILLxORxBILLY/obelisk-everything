import Mathlib
import ObeliskV6.Analysis.Record.PanelCost
import V8Core
namespace SinkTwo
abbrev K := ZMod 2
theorem bit (x : K) : x=0 ∨ x=1 := by revert x; decide +kernel
end SinkTwo
namespace ObeliskPvsNP.Cycle3
def subsetIncidence (m : ℕ) (u x : Fin m → Bool) : Bool :=
  decide (∀ i : Fin m, u i = true → x i = true)
end ObeliskPvsNP.Cycle3
namespace ObeliskPvsNP.Cycle4
open ObeliskV6.Analysis.Information.SignCircuitCut
def pairEquivZ2 (D : ℕ) : (Fin (2 * D) → ZMod 2) ≃ (Fin D → Bool) × (Fin D → Bool) where
  toFun z := (fun e => z2b (z ⟨e.val, by omega⟩), fun e => z2b (z ⟨D + e.val, by omega⟩))
  invFun p := fun idx =>
    if h : idx.val < D then b2z (p.1 ⟨idx.val, h⟩) else b2z (p.2 ⟨idx.val - D, by omega⟩)
  left_inv z := by
    funext idx
    by_cases h : idx.val < D
    · simp only [h, ↓reduceDIte, b2z_z2b]
    · simp only [h, ↓reduceDIte, b2z_z2b]
      congr 1; ext; dsimp; omega
  right_inv := fun ⟨α, u⟩ => by
    apply Prod.ext
    · funext e; simp [e.isLt, z2b_b2z]
    · funext e
      have h : ¬ (D + e.val < D) := by omega
      simp only [h, ↓reduceDIte]
      have heq : (⟨D + e.val - D, by omega⟩ : Fin D) = e := Fin.ext (by dsimp; omega)
      rw [heq, z2b_b2z]
end ObeliskPvsNP.Cycle4
set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace ObeliskPvsNP.Cycle5

open Finset BigOperators Matrix
open ObeliskV6.Analysis.Information.SignCircuitCut
open ObeliskPvsNP.Cycle3
open ObeliskPvsNP.Cycle4
/-! ## 2. Exact Multi-Output `PanelCost.J w` Width Curve (`J_w = 2D - min(w, 2D)`) -/

private lemma z2_eq_one_of_ne_zero {x : ZMod 2} (h : x ≠ 0) : x = 1 := by
  fin_cases x
  · exact False.elim (h rfl)
  · rfl

open Classical in
/-- **Multi-Output Affine Coset Pairing Theorem (`sum_decoder_affine_coset_eq_zero`)**:
    Whenever `w` Boolean output wires `q j` (`j : Fin w`) are affine on a coset `coset + S`
    of a `ZMod 2` subspace `S` with `w + 1 ≤ finrank S`, **every** unrestricted truth-table decoder
    `g : (Fin w → Bool) → Bool` sums to `0 ∈ ZMod 2` across `coset + S`. -/
theorem sum_decoder_affine_coset_eq_zero {d w : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (q : (Fin d → ZMod 2) → (Fin w → Bool))
    (hAff : ∀ j : Fin w, IsAffineOn S coset (fun z => b2z (q z j)))
    (hRank : w + 1 ≤ Module.finrank (ZMod 2) S)
    (g : (Fin w → Bool) → Bool) :
    (∑ u : S, b2z (g (q (coset + u.1)))) = 0 := by
  choose c₀ lin hEq using hAff
  let L : S →ₗ[ZMod 2] (Fin w → ZMod 2) :=
    LinearMap.pi (fun j : Fin w => (lin j).comp S.subtype)
  have hRangeLe : Module.finrank (ZMod 2) (LinearMap.range L) ≤ w := by
    have h1 := Submodule.finrank_le (LinearMap.range L)
    rw [Module.finrank_pi, Fintype.card_fin] at h1
    exact h1
  have hKerPos : 1 ≤ Module.finrank (ZMod 2) (LinearMap.ker L) := by
    have hRN := LinearMap.finrank_range_add_finrank_ker L
    omega
  have hCardKer : 2 ≤ Fintype.card ↥(LinearMap.ker L) := by
    rw [Module.card_eq_pow_finrank (K := ZMod 2) (V := ↥(LinearMap.ker L)), ZMod.card 2]
    exact le_trans (by decide : 2 ≤ 2 ^ 1) (Nat.pow_le_pow_right (by decide : 0 < 2) hKerPos)
  have hExKer : ∃ k : ↥(LinearMap.ker L), k.1 ≠ 0 := by
    by_contra hAll
    push Not at hAll
    have hLe1 : Fintype.card ↥(LinearMap.ker L) ≤ 1 :=
      Fintype.card_le_one_iff.mpr fun a b => Subtype.ext ((hAll a).trans (hAll b).symm)
    omega
  rcases hExKer with ⟨⟨k₀, hk₀Ker⟩, hk₀Ne⟩
  have hExCoord : ∃ i₀ : Fin d, k₀.1 i₀ ≠ 0 := by
    by_contra hAll0
    push Not at hAll0
    exact hk₀Ne (Subtype.ext (funext hAll0))
  rcases hExCoord with ⟨i₀, hi₀Ne⟩
  have hi₀1 : k₀.1 i₀ = 1 := z2_eq_one_of_ne_zero hi₀Ne
  have hCodeInv : ∀ u : S, q (coset + (u + k₀).1) = q (coset + u.1) := by
    intro u
    funext j
    have hLin0 : lin j k₀.1 = 0 := by
      have h0 := congrFun (LinearMap.mem_ker.mp hk₀Ker) j
      simpa [L] using h0
    have hB2z : b2z (q (coset + (u + k₀).1) j) = b2z (q (coset + u.1) j) := by
      have h1 : b2z (q (coset + (u + k₀).1) j) = c₀ j + lin j (u + k₀).1 :=
        hEq j (u + k₀).1 (u + k₀).2
      have h2 : b2z (q (coset + u.1) j) = c₀ j + lin j u.1 :=
        hEq j u.1 u.2
      rw [h1, h2]
      change c₀ j + lin j (u.1 + k₀.1) = c₀ j + lin j u.1
      rw [map_add, hLin0, add_zero]
    have hz := congrArg z2b hB2z
    simpa only [z2b_b2z] using hz
  let F₀ := (Finset.univ : Finset S).filter (fun u : S => u.1 i₀ = 0)
  let F₁ := (Finset.univ : Finset S).filter (fun u : S => ¬ (u.1 i₀ = 0))
  have hSplit := Finset.sum_filter_add_sum_filter_not
    (s := (Finset.univ : Finset S)) (p := fun u : S => u.1 i₀ = 0)
    (f := fun u : S => b2z (g (q (coset + u.1))))
  rw [← hSplit]
  have hBijEq :
      (∑ u ∈ F₀, b2z (g (q (coset + u.1)))) =
      (∑ v ∈ F₁, b2z (g (q (coset + v.1)))) := by
    refine Finset.sum_bij (fun u _ => u + k₀) ?_ ?_ ?_ ?_
    · intro u hu
      have hu0 : u.1 i₀ = 0 := (Finset.mem_filter.mp hu).2
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      change u.1 i₀ + k₀.1 i₀ ≠ 0
      rw [hu0, hi₀1, zero_add]
      exact one_ne_zero
    · intro u₁ _ u₂ _ hAdd
      exact add_right_cancel hAdd
    · intro v hv
      have hvNe : v.1 i₀ ≠ 0 := (Finset.mem_filter.mp hv).2
      have hv1 : v.1 i₀ = 1 := z2_eq_one_of_ne_zero hvNe
      refine ⟨v - k₀, ?_, sub_add_cancel v k₀⟩
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      change v.1 i₀ - k₀.1 i₀ = 0
      rw [hv1, hi₀1, sub_self]
    · intro u _
      rw [hCodeInv u]
  change (∑ u ∈ F₀, b2z (g (q (coset + u.1)))) + (∑ v ∈ F₁, b2z (g (q (coset + v.1)))) = 0
  rw [← hBijEq]
  exact CharTwo.add_self_eq_zero _

open Classical in
private theorem coset_hyperplane_split_c5 {d : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (lin : (Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    (v0 : S) (hv0 : lin v0.1 = 1)
    (G : (Fin d → ZMod 2) → ZMod 2) :
    ∃ S' : Submodule (ZMod 2) (Fin d → ZMod 2),
      S' ≤ S ∧
      Module.finrank (ZMod 2) S' + 1 = Module.finrank (ZMod 2) S ∧
      (∀ u ∈ S', lin u = 0) ∧
      (∑ u : S, G (coset + u.1)) =
        (∑ w : S', G (coset + w.1)) + (∑ w : S', G ((coset + v0.1) + w.1)) := by
  let linS : S →ₗ[ZMod 2] ZMod 2 := lin.comp S.subtype
  let K : Submodule (ZMod 2) S := LinearMap.ker linS
  let S' : Submodule (ZMod 2) (Fin d → ZMod 2) := K.map S.subtype
  have hSub : S' ≤ S := by rintro _ ⟨k, _, rfl⟩; exact k.2
  have hRankEq : Module.finrank (ZMod 2) S' = Module.finrank (ZMod 2) K := by
    have hEqRange : S' = LinearMap.range (S.subtype.comp K.subtype) := by
      ext x; simp [S', K]
    rw [hEqRange]
    exact LinearMap.finrank_range_of_inj
      ((Submodule.subtype_injective S).comp (Submodule.subtype_injective K))
  have hRange : Module.finrank (ZMod 2) (LinearMap.range linS) = 1 := by
    have hTop : LinearMap.range linS = ⊤ := by
      rw [eq_top_iff]
      intro z _
      refine ⟨z • v0, ?_⟩
      rw [map_smul, smul_eq_mul]
      change z * lin v0.1 = z
      rw [hv0, mul_one]
    rw [hTop, finrank_top, Module.finrank_self]
  have hRN : Module.finrank (ZMod 2) S' + 1 = Module.finrank (ZMod 2) S := by
    have h := LinearMap.finrank_range_add_finrank_ker linS
    change Module.finrank (ZMod 2) (LinearMap.range linS) + Module.finrank (ZMod 2) K =
      Module.finrank (ZMod 2) S at h
    omega
  have hZeroOn : ∀ u ∈ S', lin u = 0 := by rintro _ ⟨k, hk, rfl⟩; exact hk
  refine ⟨S', hSub, hRN, hZeroOn, ?_⟩
  have hSplit := Finset.sum_filter_add_sum_filter_not
    (s := (Finset.univ : Finset S)) (p := fun u : S => u ∈ K)
    (f := fun u : S => G (coset + u.1))
  rw [← hSplit]
  congr 1
  · symm
    refine Finset.sum_bij (fun (w : S') _ => (⟨w.1, hSub w.2⟩ : S)) ?_ ?_ ?_ ?_
    · intro w _
      rw [Finset.mem_filter]
      exact ⟨Finset.mem_univ _, hZeroOn w.1 w.2⟩
    · intro w1 _ w2 _ hEq
      exact Subtype.ext (congrArg (Subtype.val : S → _) hEq)
    · intro u hu
      have hk : u ∈ K := (Finset.mem_filter.mp hu).2
      exact ⟨⟨u.1, ⟨u, hk, rfl⟩⟩, Finset.mem_univ _, Subtype.ext rfl⟩
    · intro _ _; rfl
  · symm
    refine Finset.sum_bij (fun (w : S') _ => (⟨v0.1 + w.1, S.add_mem v0.2 (hSub w.2)⟩ : S))
      ?_ ?_ ?_ ?_
    · intro w _
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, fun hk => ?_⟩
      have h0 : lin (v0.1 + w.1) = 0 := hk
      rw [map_add, hv0, hZeroOn w.1 w.2, add_zero] at h0
      exact one_ne_zero h0
    · intro w1 _ w2 _ hEq
      exact Subtype.ext (add_left_cancel (congrArg (Subtype.val : S → _) hEq))
    · intro u hu
      have hnk : lin u.1 ≠ 0 := (Finset.mem_filter.mp hu).2
      have hu1 : lin u.1 = 1 := z2_eq_one_of_ne_zero hnk
      have hDiffK : u - v0 ∈ K := by
        change lin (u.1 - v0.1) = 0
        rw [map_sub, hu1, hv0, sub_self]
      refine ⟨⟨u.1 - v0.1, ⟨u - v0, hDiffK, rfl⟩⟩, Finset.mem_univ _, ?_⟩
      ext; simp [add_sub_cancel]
    · intro _ _; rw [add_assoc]

private theorem isAffineOn_snocWire_c5 {d m : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (w : (Fin d → ZMod 2) → (Fin m → Bool))
    (val : (Fin d → ZMod 2) → Bool)
    (hW : ∀ i : Fin m, IsAffineOn S coset (fun z => b2z (w z i)))
    (hVal : IsAffineOn S coset (fun z => b2z (val z)))
    (i : Fin (m + 1)) :
    IsAffineOn S coset (fun z => b2z (snocWire (w z) (val z) i)) := by
  by_cases hi : i.val < m
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (w z ⟨i.val, hi⟩)) := by funext z; simp [snocWire, hi]
    rw [hEq]; exact hW ⟨i.val, hi⟩
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (val z)) := by funext z; simp [snocWire, hi]
    rw [hEq]; exact hVal

open Classical in
/-- **Multi-Output Shared-DAG Schnorr / Coset-Splitting Induction**:
    For any `P : Prog m M`, `w`-wire output selector `outs : Fin w → Bool ⊕ Fin M`, and
    **any** truth-table decoder `g : (Fin w → Bool) → Bool`, if `P.changeCount + w + 1 ≤ finrank S`,
    then `g` composed with `outs` sums to `0 ∈ ZMod 2` across `coset + S`. -/
theorem sum_prog_decoder_eq_zero_of_changeCount_add_width_lt :
    {m M : ℕ} → (P : Prog m M) → {d w : ℕ} →
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) →
    (coset : Fin d → ZMod 2) →
    (inp : (Fin d → ZMod 2) → (Fin m → Bool)) →
    (hAff : ∀ i : Fin m, IsAffineOn S coset (fun z => b2z (inp z i))) →
    (outs : Fin w → Bool ⊕ Fin M) →
    (g : (Fin w → Bool) → Bool) →
    (hRank : P.changeCount + w + 1 ≤ Module.finrank (ZMod 2) S) →
    (∑ u : S, b2z (g (fun j : Fin w =>
      match outs j with
      | .inl b => b
      | .inr idx => evalProg P (inp (coset + u.1)) idx))) = 0
  | _, _, .nil _, _, _, S, coset, inp, hAff, outs, g, hRank => by
      apply sum_decoder_affine_coset_eq_zero S coset
        (fun z j => match outs j with | .inl b => b | .inr idx => inp z idx)
      · intro j
        cases outs j with
        | inl b => exact isAffineOn_const S coset (b2z b)
        | inr idx => exact hAff idx
      · simpa [Prog.changeCount] using hRank
  | m, _, .cons (.const b) rest, _, _, S, coset, inp, hAff, outs, g, hRank => by
      have hAff' := isAffineOn_snocWire_c5 S coset inp (fun _ => b) hAff
        (isAffineOn_const S coset (b2z b))
      exact sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S coset
        (fun z => snocWire (inp z) b) hAff' outs g (by simpa [Prog.changeCount] using hRank)
  | m, _, .cons (.other u v) rest, _, _, S, coset, inp, hAff, outs, g, hRank => by
      have hVal : IsAffineOn S coset (fun z => b2z (otherOp (inp z u) (inp z v))) := by
        have hEq : (fun z => b2z (otherOp (inp z u) (inp z v))) =
            (fun z => b2z (inp z u) + b2z (inp z v)) :=
          funext fun z => b2z_other (inp z u) (inp z v)
        rw [hEq]
        exact isAffineOn_add (hAff u) (hAff v)
      have hAff' := isAffineOn_snocWire_c5 S coset inp
        (fun z => otherOp (inp z u) (inp z v)) hAff hVal
      exact sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S coset
        (fun z => snocWire (inp z) (otherOp (inp z u) (inp z v))) hAff' outs g
        (by simpa [Prog.changeCount] using hRank)
  | m, _, .cons (.change u v) rest, _, w, S, coset, inp, hAff, outs, g, hRank => by
      let inp' := fun z => snocWire (inp z) (changeOp (inp z u) (inp z v))
      rcases hAff u with ⟨cu, linu, hUeq⟩
      dsimp only at hUeq
      by_cases hConst : ∀ z ∈ S, linu z = 0
      · have hVal : IsAffineOn S coset (fun z => b2z (changeOp (inp z u) (inp z v))) := by
          rcases isAffineOn_const_mul cu (hAff v) with ⟨cv, linv, hVeq⟩
          dsimp only at hVeq
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change, hUeq z hz, hConst z hz, add_zero]
          exact hVeq z hz
        have hAff' := isAffineOn_snocWire_c5 S coset inp
          (fun z => changeOp (inp z u) (inp z v)) hAff hVal
        have hRank' : rest.changeCount + w + 1 ≤ Module.finrank (ZMod 2) S := by
          simp only [Prog.changeCount] at hRank; omega
        exact sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S coset inp' hAff'
          outs g hRank'
      · push Not at hConst
        obtain ⟨z0, hz0S, hz0ne⟩ := hConst
        have hz01 : linu z0 = 1 := z2_eq_one_of_ne_zero hz0ne
        obtain ⟨S', hSub, hRN, hZeroOn, hSplitSum⟩ :=
          coset_hyperplane_split_c5 S coset linu ⟨z0, hz0S⟩ hz01
            (fun z => b2z (g (fun j =>
              match outs j with
              | .inl b => b
              | .inr idx => evalProg rest (inp' z) idx)))
        have hRank' : rest.changeCount + w + 1 ≤ Module.finrank (ZMod 2) S' := by
          simp only [Prog.changeCount] at hRank; omega
        have hW0 : ∀ j : Fin m, IsAffineOn S' coset (fun z => b2z (inp z j)) := by
          intro j
          have h0 := isAffineOn_mono hSub 0 S.zero_mem (hAff j)
          rw [add_zero] at h0; exact h0
        have hVal0 : IsAffineOn S' coset (fun z => b2z (changeOp (inp z u) (inp z v))) := by
          rcases isAffineOn_const_mul cu (hW0 v) with ⟨cv, linv, hVeq⟩
          dsimp only at hVeq
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change, hUeq z (hSub hz), hZeroOn z hz, add_zero]
          exact hVeq z hz
        have hAff0 := isAffineOn_snocWire_c5 S' coset inp
          (fun z => changeOp (inp z u) (inp z v)) hW0 hVal0
        have hW1 : ∀ j : Fin m, IsAffineOn S' (coset + z0) (fun z => b2z (inp z j)) :=
          fun j => isAffineOn_mono hSub z0 hz0S (hAff j)
        have hVal1 : IsAffineOn S' (coset + z0) (fun z => b2z (changeOp (inp z u) (inp z v))) := by
          rcases isAffineOn_const_mul (cu + 1) (hW1 v) with ⟨cv, linv, hVeq⟩
          dsimp only at hVeq
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change]
          have hUz : b2z (inp ((coset + z0) + z) u) = cu + 1 := by
            have h0 := hUeq (z0 + z) (S.add_mem hz0S (hSub hz))
            rw [add_assoc, h0, map_add, hz01, hZeroOn z hz, add_zero]
          rw [hUz]
          exact hVeq z hz
        have hAff1 := isAffineOn_snocWire_c5 S' (coset + z0) inp
          (fun z => changeOp (inp z u) (inp z v)) hW1 hVal1
        have hSum0 := sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S' coset inp'
          hAff0 outs g hRank'
        have hSum1 := sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S' (coset + z0)
          inp' hAff1 outs g hRank'
        change (∑ u : S, b2z (g (fun j =>
          match outs j with
          | .inl b => b
          | .inr idx => evalProg rest (inp' (coset + u.1)) idx))) = 0
        rw [hSplitSum, hSum0, hSum1, add_zero]

/-- **General Odd-Cube Linear-Width `PanelCost.J w` & `PanelCost.E = 1` Theorem**:
    Upgrades `panelCost_J_one_le_J_add_pow` from exponential `2^w` loss (`w = O(log d)`) to
    **exact linear `- w` subtraction (`d - w ≤ PanelCost.J w f`)** across **all** panel widths `w > 0`! -/
theorem odd_cube_panelCost_J_ge_sub_width {n d w : ℕ} (hw : 0 < w)
    (f : Perp.Question (PanelCost.Input n))
    (φ : (Fin d → ZMod 2) → PanelCost.Input n)
    (hAff : ∀ i : Fin n, IsAffineOn ⊤ 0 (fun z => b2z (φ z i)))
    (hOdd : (∑ z : Fin d → ZMod 2, b2z (f (φ z))) = 1) :
    (∀ Q : PanelCost.Encoder n w, PanelCost.exactRead Q f → d ≤ PanelCost.cost Q + w) ∧
    d - w ≤ PanelCost.J w f ∧
    (∀ budget : ℕ, budget + w < d → PanelCost.E budget w f = 1) := by
  have hEnc : ∀ Q : PanelCost.Encoder n w, PanelCost.exactRead Q f → d ≤ PanelCost.cost Q + w := by
    intro Q ⟨g, hg⟩
    by_contra hlt
    have hRank : Q.prog.changeCount + w + 1 ≤
        Module.finrank (ZMod 2) (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) := by
      rw [finrank_top, Module.finrank_pi, Fintype.card_fin]
      change PanelCost.cost Q + w < d at *
      omega
    have hZeroSub := sum_prog_decoder_eq_zero_of_changeCount_add_width_lt Q.prog ⊤ 0 φ hAff
      Q.outs g hRank
    let eTop : (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) ≃ (Fin d → ZMod 2) :=
      { toFun := Subtype.val
        invFun := fun u => ⟨u, Submodule.mem_top⟩
        left_inv := fun ⟨_, _⟩ => rfl
        right_inv := fun _ => rfl }
    have hZero' : (∑ z : Fin d → ZMod 2, b2z (f (φ z))) = 0 := by
      classical
      have hStep : (∑ z : Fin d → ZMod 2, b2z (f (φ z))) =
          ∑ u : (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)),
            b2z (g (fun j : Fin w =>
              match Q.outs j with
              | .inl b => b
              | .inr idx => evalProg Q.prog (φ (0 + u.1)) idx)) := by
        refine Fintype.sum_equiv eTop.symm _ _ fun z => ?_
        change b2z (f (φ z)) = b2z (g fun j =>
          match Q.outs j with
          | .inl b => b
          | .inr idx => evalProg Q.prog (φ (0 + z)) idx)
        rw [zero_add, ← hg (φ z)]
        congr 2
        funext j
        unfold PanelCost.read Decider.eval
        cases Q.outs j <;> rfl
      refine hStep.trans ?_
      rw [← hZeroSub]
      refine Finset.sum_congr (by ext x; simp) fun x _ => ?_
      congr 1
      apply congrArg g
      funext j
      cases Q.outs j with
      | inl _ => rfl
      | inr _ => rfl
    rw [hOdd] at hZero'
    exact one_ne_zero hZero'
  classical
  have hJ : d - w ≤ PanelCost.J w f := by
    obtain ⟨Q₀, hCost₀, hExact₀⟩ := (PanelCost.least hw f).1
    have hle := hEnc Q₀ hExact₀
    omega
  refine ⟨hEnc, hJ, fun budget hlt => ?_⟩
  rw [PanelCost.threshold budget hw f]
  omega

private def eVec (n : ℕ) (i : Fin n) : Fin n → ZMod 2 :=
  fun j => if j = i then 1 else 0

@[simp] private lemma eVec_same (n : ℕ) (i : Fin n) : eVec n i i = 1 := by
  simp [eVec]

private lemma eVec_ne (n : ℕ) {i j : Fin n} (h : j ≠ i) : eVec n i j = 0 := by
  simp [eVec, h]
def subStep (D : ℕ) (z : Fin (2 * D) → ZMod 2) :
    Option (Fin (2 * D)) → (Fin (2 * D) → ZMod 2)
  | some i => z + eVec (2 * D) i
  | none => if subsetIncidence D (pairEquivZ2 D z).1 (pairEquivZ2 D z).2 then z else 0

private theorem foldl_subStep_flips {D : ℕ} (d : Fin (2 * D) → ZMod 2) :
    ∀ (xs : List (Fin (2 * D))), xs.Nodup →
      ∀ (z : Fin (2 * D) → ZMod 2) (j : Fin (2 * D)),
        (((xs.filter (fun i => decide (d i = 1))).map Option.some).foldl (subStep D) z) j =
          z j + (if j ∈ xs ∧ d j = 1 then 1 else 0)
  | [], _, z, j => by simp
  | i :: rest, hNodup, z, j => by
      rcases List.nodup_cons.mp hNodup with ⟨hiNotMem, hRestNodup⟩
      by_cases hdi : d i = 1
      · have hdec : decide (d i = 1) = true := decide_eq_true hdi
        rw [List.filter_cons, hdec]
        simp only [↓reduceIte, List.map_cons, List.foldl_cons]
        rw [foldl_subStep_flips d rest hRestNodup (subStep D z (some i)) j]
        dsimp only [subStep, Pi.add_apply]
        by_cases hji : j = i
        · subst hji
          simp [eVec, hiNotMem, hdi]
        · simp [eVec, hji]
      · have hdec : decide (d i = 1) = false := decide_eq_false hdi
        rw [List.filter_cons, hdec]
        simp only [Bool.false_eq_true, ↓reduceIte]
        rw [foldl_subStep_flips d rest hRestNodup z j]
        by_cases hji : j = i
        · subst hji; simp [hdi]
        · simp [hji]

private lemma exists_flip_word_subStep {D : ℕ} (d : Fin (2 * D) → ZMod 2) :
    ∃ w : List (Option (Fin (2 * D))),
      ∀ z : Fin (2 * D) → ZMod 2, w.foldl (subStep D) z = z + d := by
  refine ⟨((List.finRange (2 * D)).filter (fun i => decide (d i = 1))).map Option.some, fun z => ?_⟩
  funext j
  rw [foldl_subStep_flips d (List.finRange (2 * D)) (List.nodup_finRange _) z j]
  simp only [List.mem_finRange, true_and, Pi.add_apply]
  congr 1
  rcases SinkTwo.bit (d j) with h0 | h1
  · simp [h0]
  · simp [h1]

private lemma sum_basis_zmod2 {n : ℕ} (z : Fin n → ZMod 2) :
    z = ∑ idx : Fin n, if z idx = 1 then eVec n idx else 0 := by
  funext j
  rw [Finset.sum_apply, Finset.sum_eq_single j]
  · rcases SinkTwo.bit (z j) with h0 | h1
    · simp [h0]
    · simp [h1]
  · intro b _ hbj
    by_cases hzb : z b = 1 <;> simp [hzb, eVec_ne n (Ne.symm hbj)]
  · intro hAbs; exact False.elim (hAbs (Finset.mem_univ j))

/-- **`V8` Congruence-Simplicity Theorem for `subStep D` (`2 ≤ D`, `4^D` Compulsory State Classes)**:
    For every `D ≥ 2` and every `V8.Stable (subStep D) r` and `V8.Live r` state reading
    `r : (Fin (2 * D) → ZMod 2) → C`, `r` is **injective** (`V8.Reads r id` and
    `2 ^ (2 * D) ≤ Fintype.card C`, matching `obelisk-cli quotient`!). -/
theorem v8_subsetIncidence_machine_congruence_simple {D : ℕ} (hD2 : 2 ≤ D)
    {C : Type} (r : (Fin (2 * D) → ZMod 2) → C)
    (hStab : V8.Stable (subStep D) r) (hLive : V8.Live r) :
    Function.Injective r ∧ V8.Reads r id := by
  let S := Fin (2 * D) → ZMod 2
  let subB : S → Bool := fun z => subsetIncidence D (pairEquivZ2 D z).1 (pairEquivZ2 D z).2
  have hShift : ∀ (u v t : S), r u = r v → r (u + t) = r (v + t) := by
    intro u v t huv
    obtain ⟨w, hw⟩ := exists_flip_word_subStep t
    have h := V8.along hStab w u v huv
    rwa [hw u, hw v] at h
  let K : Set S := { v : S | r v = r 0 }
  have hK0 : (0 : S) ∈ K := rfl
  have hKadd : ∀ {u v : S}, u ∈ K → v ∈ K → u + v ∈ K := by
    intro u v hu hv
    have h := hShift u 0 v hu
    rw [zero_add] at h
    exact h.trans hv
  have hRuleStar : ∀ {v z : S}, v ∈ K → subB z = true → subB (z + v) = false → z ∈ K := by
    intro v z hv hzT hzvF
    have h1 : r z = r (z + v) := by
      have h := hShift 0 v z hv.symm
      simpa only [zero_add, add_comm v z] using h
    have h2 := hStab z (z + v) h1 none
    dsimp only [subStep] at h2
    change r (if subB z then z else 0) = r (if subB (z + v) then z + v else 0) at h2
    rw [hzT, hzvF] at h2
    simp only [↓reduceIte, Bool.false_eq_true] at h2
    exact h2
  have hFromUCoord : ∀ (v : S) (e₀ : Fin D),
      v ∈ K → v ⟨D + e₀.val, by omega⟩ = 1 →
      ∀ (e : Fin D), e ≠ e₀ →
        eVec (2 * D) ⟨D + e.val, by omega⟩ ∈ K ∧
        eVec (2 * D) ⟨e.val, by omega⟩ ∈ K := by
    intro v e₀ hvK hve₀ e heNe
    let a₀ : ZMod 2 := v ⟨e₀.val, by omega⟩
    let iA₀ : Fin (2 * D) := ⟨e₀.val, by omega⟩
    let iU₀ : Fin (2 * D) := ⟨D + e₀.val, by omega⟩
    let iAe : Fin (2 * D) := ⟨e.val, by omega⟩
    let iUe : Fin (2 * D) := ⟨D + e.val, by omega⟩
    let z₀ : S := fun idx => if idx = iA₀ then 1 + a₀ else if idx = iU₀ then 1 else 0
    have hA0_ne_U0 : iA₀ ≠ iU₀ := ne_of_apply_ne Fin.val (by dsimp [iA₀, iU₀]; omega)
    have hSubZ0 : subB z₀ = true := by
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_true fun j hj => ?_
      by_cases hje : j = e₀
      · rw [hje]
        change z2b (z₀ iU₀) = true
        dsimp only [z₀]
        rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl]
        rfl
      · exfalso
        have h1 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iA₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iA₀]; exact fun h => hje (Fin.ext h))
        have h2 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iU₀]; omega)
        change z2b (z₀ ⟨j.val, by omega⟩) = true at hj
        dsimp only [z₀] at hj
        rw [ite_eq_right h1, ite_eq_right h2] at hj
        exact Bool.noConfusion hj
    have hFailAtE0 : ∀ (w : S), w iA₀ = z₀ iA₀ → w iU₀ = z₀ iU₀ → subB (w + v) = false := by
      intro w hwA hwU
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_false fun hall => ?_
      have haTrue : (pairEquivZ2 D (w + v)).1 e₀ = true := by
        change z2b (w iA₀ + a₀) = true
        rw [hwA]
        dsimp only [z₀]
        rw [ite_eq_left rfl]
        rcases SinkTwo.bit a₀ with h0 | h1
        · rw [h0]; rfl
        · rw [h1]; rfl
      have huTrue := hall e₀ haTrue
      change z2b (w iU₀ + v iU₀) = true at huTrue
      rw [hwU, hve₀] at huTrue
      dsimp only [z₀] at huTrue
      rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl] at huTrue
      exact Bool.noConfusion huTrue
    have hz₀K : z₀ ∈ K := hRuleStar hvK hSubZ0 (hFailAtE0 z₀ rfl rfl)
    let z₁ : S := z₀ + eVec (2 * D) iUe
    have hUe_ne_A0 : iUe ≠ iA₀ := ne_of_apply_ne Fin.val (by dsimp [iUe, iA₀]; omega)
    have hUe_ne_U0 : iUe ≠ iU₀ := ne_of_apply_ne Fin.val (by
      dsimp [iUe, iU₀]; intro h; exact heNe (Fin.ext (by omega)))
    have hAe_ne_A0 : iAe ≠ iA₀ := ne_of_apply_ne Fin.val (by
      dsimp [iAe, iA₀]; intro h; exact heNe (Fin.ext h))
    have hAe_ne_U0 : iAe ≠ iU₀ := ne_of_apply_ne Fin.val (by dsimp [iAe, iU₀]; omega)
    have hSubZ1 : subB z₁ = true := by
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_true fun j hj => ?_
      by_cases hje0 : j = e₀
      · rw [hje0]
        change z2b (z₀ iU₀ + eVec (2 * D) iUe iU₀) = true
        rw [eVec_ne _ hUe_ne_U0.symm, add_zero]
        dsimp only [z₀]; rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl]; rfl
      · exfalso
        have h1 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iA₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iA₀]; exact fun h => hje0 (Fin.ext h))
        have h2 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iU₀]; omega)
        have h3 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iUe :=
          ne_of_apply_ne Fin.val (by dsimp [iUe]; omega)
        change z2b (z₀ ⟨j.val, by omega⟩ + eVec (2 * D) iUe ⟨j.val, by omega⟩) = true at hj
        rw [eVec_ne _ h3, add_zero] at hj
        dsimp only [z₀] at hj
        rw [ite_eq_right h1, ite_eq_right h2] at hj
        exact Bool.noConfusion hj
    have hz₁K : z₁ ∈ K := hRuleStar hvK hSubZ1
      (hFailAtE0 z₁
        (by change z₀ iA₀ + eVec (2 * D) iUe iA₀ = z₀ iA₀; rw [eVec_ne _ hUe_ne_A0.symm, add_zero])
        (by change z₀ iU₀ + eVec (2 * D) iUe iU₀ = z₀ iU₀; rw [eVec_ne _ hUe_ne_U0.symm, add_zero]))
    have hSingleUe : eVec (2 * D) iUe ∈ K := by
      have hSum := hKadd hz₀K hz₁K
      have hCancel : z₀ + z₁ = eVec (2 * D) iUe := by
        funext idx
        change z₀ idx + (z₀ idx + eVec (2 * D) iUe idx) = _
        rw [← add_assoc, CharTwo.add_self_eq_zero, zero_add]
      rwa [hCancel] at hSum
    let z₂ : S := z₁ + eVec (2 * D) iAe
    have hAe_ne_Ue : iAe ≠ iUe := ne_of_apply_ne Fin.val (by dsimp [iAe, iUe]; omega)
    have hSubZ2 : subB z₂ = true := by
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_true fun j hj => ?_
      by_cases hje0 : j = e₀
      · rw [hje0]
        change z2b ((z₀ iU₀ + eVec (2 * D) iUe iU₀) + eVec (2 * D) iAe iU₀) = true
        rw [eVec_ne _ hUe_ne_U0.symm, eVec_ne _ hAe_ne_U0.symm, add_zero, add_zero]
        dsimp only [z₀]; rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl]; rfl
      · by_cases hje : j = e
        · rw [hje]
          change z2b ((z₀ iUe + eVec (2 * D) iUe iUe) + eVec (2 * D) iAe iUe) = true
          rw [eVec_same, eVec_ne _ hAe_ne_Ue.symm, add_zero]
          dsimp only [z₀]; rw [ite_eq_right hUe_ne_A0, ite_eq_right hUe_ne_U0, zero_add]; rfl
        · exfalso
          have h1 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iA₀ :=
            ne_of_apply_ne Fin.val (by dsimp [iA₀]; exact fun h => hje0 (Fin.ext h))
          have h2 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₀ :=
            ne_of_apply_ne Fin.val (by dsimp [iU₀]; omega)
          have h3 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iUe :=
            ne_of_apply_ne Fin.val (by dsimp [iUe]; omega)
          have h4 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iAe :=
            ne_of_apply_ne Fin.val (by dsimp [iAe]; exact fun h => hje (Fin.ext h))
          change z2b ((z₀ ⟨j.val, by omega⟩ + eVec (2 * D) iUe ⟨j.val, by omega⟩) +
            eVec (2 * D) iAe ⟨j.val, by omega⟩) = true at hj
          rw [eVec_ne _ h3, eVec_ne _ h4, add_zero, add_zero] at hj
          dsimp only [z₀] at hj
          rw [ite_eq_right h1, ite_eq_right h2] at hj
          exact Bool.noConfusion hj
    have hz₂K : z₂ ∈ K := hRuleStar hvK hSubZ2
      (hFailAtE0 z₂
        (by
          change (z₀ iA₀ + eVec (2 * D) iUe iA₀) + eVec (2 * D) iAe iA₀ = z₀ iA₀
          rw [eVec_ne _ hUe_ne_A0.symm, eVec_ne _ hAe_ne_A0.symm, add_zero, add_zero])
        (by
          change (z₀ iU₀ + eVec (2 * D) iUe iU₀) + eVec (2 * D) iAe iU₀ = z₀ iU₀
          rw [eVec_ne _ hUe_ne_U0.symm, eVec_ne _ hAe_ne_U0.symm, add_zero, add_zero]))
    have hSingleAe : eVec (2 * D) iAe ∈ K := by
      have hSum := hKadd hz₁K hz₂K
      have hCancel : z₁ + z₂ = eVec (2 * D) iAe := by
        funext idx
        change z₁ idx + (z₁ idx + eVec (2 * D) iAe idx) = _
        rw [← add_assoc, CharTwo.add_self_eq_zero, zero_add]
      rwa [hCancel] at hSum
    exact ⟨hSingleUe, hSingleAe⟩
  have hInj : Function.Injective r := by
    intro x₀ y₀ hEqXY
    by_contra hNeXY
    let d : S := x₀ + y₀
    have hdNe : d ≠ 0 := by
      intro hd0
      apply hNeXY
      funext idx
      have h0 : x₀ idx + y₀ idx = 0 := congrFun hd0 idx
      have hy := add_left_cancel (a := x₀ idx) (b := y₀ idx) (c := x₀ idx)
        (h0.trans (CharTwo.add_self_eq_zero (x₀ idx)).symm)
      exact hy.symm
    have hdK : d ∈ K := by
      have h := hShift x₀ y₀ x₀ hEqXY
      have hxx : x₀ + x₀ = 0 := funext fun idx => CharTwo.add_self_eq_zero _
      have hyx : y₀ + x₀ = d := add_comm y₀ x₀
      rw [hxx, hyx] at h
      exact h.symm
    have hExU : ∃ (vStar : S) (e₀ : Fin D), vStar ∈ K ∧ vStar ⟨D + e₀.val, by omega⟩ = 1 := by
      by_cases hHasU : ∃ e₀ : Fin D, d ⟨D + e₀.val, by omega⟩ ≠ 0
      · rcases hHasU with ⟨e₀, hne⟩
        exact ⟨d, e₀, hdK, z2_eq_one_of_ne_zero hne⟩
      · push Not at hHasU
        have hExIdx : ∃ idx : Fin (2 * D), d idx ≠ 0 := by
          by_contra hAll0; push Not at hAll0; exact hdNe (funext hAll0)
        rcases hExIdx with ⟨idx, hidxNe⟩
        have hltD : idx.val < D := by
          by_contra hge
          have hEqI : idx = ⟨D + (idx.val - D), by omega⟩ :=
            Fin.ext (by have := idx.isLt; dsimp; omega)
          rw [hEqI] at hidxNe
          exact hidxNe (hHasU ⟨idx.val - D, by have := idx.isLt; omega⟩)
        let e₀ : Fin D := ⟨idx.val, hltD⟩
        have hde₀ : d ⟨e₀.val, by omega⟩ = 1 := z2_eq_one_of_ne_zero hidxNe
        let e₁ : Fin D := if e₀.val = 0 then ⟨1, by omega⟩ else ⟨0, by omega⟩
        have he₁Ne : e₁ ≠ e₀ := by
          by_cases h0 : e₀.val = 0
          · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this
          · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this; exact h0 this.symm
        let iU₁ : Fin (2 * D) := ⟨D + e₁.val, by omega⟩
        let zU : S := eVec (2 * D) iU₁
        have hSubZU : subB zU = true := by
          dsimp only [subB]; unfold subsetIncidence
          refine decide_eq_true fun j hj => ?_
          have hne : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₁ :=
            ne_of_apply_ne Fin.val (by dsimp [iU₁]; omega)
          change z2b (eVec (2 * D) iU₁ ⟨j.val, by omega⟩) = true at hj
          rw [eVec_ne _ hne] at hj
          exact Bool.noConfusion hj
        have hSubZUd : subB (zU + d) = false := by
          dsimp only [subB]; unfold subsetIncidence
          refine decide_eq_false fun hall => ?_
          have hne1 : (⟨e₀.val, by omega⟩ : Fin (2 * D)) ≠ iU₁ :=
            ne_of_apply_ne Fin.val (by dsimp [iU₁]; omega)
          have hne2 : (⟨D + e₀.val, by omega⟩ : Fin (2 * D)) ≠ iU₁ :=
            ne_of_apply_ne Fin.val (by
              dsimp [iU₁]; intro h; exact he₁Ne (Fin.ext (by omega)))
          have haTrue : (pairEquivZ2 D (zU + d)).1 e₀ = true := by
            change z2b (eVec (2 * D) iU₁ ⟨e₀.val, by omega⟩ + d ⟨e₀.val, by omega⟩) = true
            rw [eVec_ne _ hne1, zero_add, hde₀]; rfl
          have huTrue := hall e₀ haTrue
          change z2b (eVec (2 * D) iU₁ ⟨D + e₀.val, by omega⟩ + d ⟨D + e₀.val, by omega⟩) = true at huTrue
          rw [eVec_ne _ hne2, hHasU e₀, add_zero] at huTrue
          exact Bool.noConfusion huTrue
        exact ⟨zU, e₁, hRuleStar hdK hSubZU hSubZUd, eVec_same _ iU₁⟩
    rcases hExU with ⟨vStar, e₀, hvStarK, hvStar1⟩
    let e₁ : Fin D := if e₀.val = 0 then ⟨1, by omega⟩ else ⟨0, by omega⟩
    have he₁Ne : e₁ ≠ e₀ := by
      by_cases h0 : e₀.val = 0
      · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this
      · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this; exact h0 this.symm
    have hE1 := hFromUCoord vStar e₀ hvStarK hvStar1 e₁ he₁Ne
    have hAllBasis : ∀ idx : Fin (2 * D), eVec (2 * D) idx ∈ K := by
      intro idx
      by_cases hlt : idx.val < D
      · let e : Fin D := ⟨idx.val, hlt⟩
        have hEq : idx = ⟨e.val, by omega⟩ := Fin.ext rfl
        rw [hEq]
        by_cases hee₀ : e = e₀
        · subst hee₀
          exact (hFromUCoord _ e₁ hE1.1 (eVec_same _ _) e he₁Ne.symm).2
        · exact (hFromUCoord vStar e₀ hvStarK hvStar1 e hee₀).2
      · have hIdxLt : idx.val < 2 * D := idx.isLt
        let e : Fin D := ⟨idx.val - D, by omega⟩
        have hEq : idx = ⟨D + e.val, by omega⟩ := Fin.ext (by dsimp [e]; omega)
        rw [hEq]
        by_cases hee₀ : e = e₀
        · subst hee₀
          exact (hFromUCoord _ e₁ hE1.1 (eVec_same _ _) e he₁Ne.symm).1
        · exact (hFromUCoord vStar e₀ hvStarK hvStar1 e hee₀).1
    have hSumInK : ∀ (T : Finset (Fin (2 * D))) (z : S),
        (∑ idx ∈ T, if z idx = 1 then eVec (2 * D) idx else 0) ∈ K := by
      intro T z
      induction T using Finset.induction_on with
      | empty => simpa using hK0
      | @insert a T ha ih =>
          rw [Finset.sum_insert ha]
          by_cases hza : z a = 1
          · simp only [hza, ↓reduceIte]
            exact hKadd (hAllBasis a) ih
          · simp only [hza, ↓reduceIte]
            simpa only [zero_add] using ih
    have hAllInK : ∀ z : S, r z = r 0 := by
      intro z
      have hm := hSumInK Finset.univ z
      rwa [← sum_basis_zmod2 z] at hm
    rcases hLive with ⟨s₁, s₂, hNeR⟩
    exact hNeR ((hAllInK s₁).trans (hAllInK s₂).symm)
  exact ⟨hInj, (V8.fibre r id).mpr fun x y h => hInj h⟩

/-- **`V8` Port-Label Injectivity (`2D + 1` Necessary Ports, Matching `obelisk-cli quotient`)**:
    For `2 ≤ D`, every port labeling `label : Option (Fin (2 * D)) → L` compatible with any
    `V8.Stable (subStep D) r` and `V8.Live r` reading is **injective** (`2 * D + 1 ≤ Fintype.card L`). -/
theorem v8_subsetIncidence_port_labels_injective {D : ℕ} (hD2 : 2 ≤ D)
    {C L : Type} (r : (Fin (2 * D) → ZMod 2) → C)
    (hStab : V8.Stable (subStep D) r) (hLive : V8.Live r)
    (label : Option (Fin (2 * D)) → L)
    (hUpdate : ∀ s a b, label a = label b → r (subStep D s a) = r (subStep D s b)) :
    Function.Injective label := by
  have hInj := (v8_subsetIncidence_machine_congruence_simple hD2 r hStab hLive).1
  intro a b hEq
  have hStep0 : subStep D 0 a = subStep D 0 b := hInj (hUpdate 0 a b hEq)
  have hSub0 : subsetIncidence D (pairEquivZ2 D 0).1 (pairEquivZ2 D 0).2 = true := by
    unfold subsetIncidence
    refine decide_eq_true fun j hj => ?_
    dsimp [pairEquivZ2] at hj; simp [z2b] at hj
  cases a with
  | none =>
      cases b with
      | none => rfl
      | some j =>
          dsimp [subStep] at hStep0
          rw [hSub0] at hStep0
          simp only [↓reduceIte, zero_add] at hStep0
          have hAtJ := congrFun hStep0 j
          rw [eVec_same] at hAtJ
          exact False.elim (zero_ne_one hAtJ)
  | some i =>
      cases b with
      | none =>
          dsimp [subStep] at hStep0
          rw [hSub0] at hStep0
          simp only [↓reduceIte, zero_add] at hStep0
          have hAtI := congrFun hStep0 i
          rw [eVec_same] at hAtI
          exact False.elim (one_ne_zero hAtI)
      | some j =>
          by_contra hNe
          have hneIJ : i ≠ j := fun h => hNe (congrArg Option.some h)
          dsimp [subStep] at hStep0
          simp only [zero_add] at hStep0
          have hAtI := congrFun hStep0 i
          rw [eVec_same, eVec_ne _ hneIJ] at hAtI
          exact one_ne_zero hAtI

#print axioms odd_cube_panelCost_J_ge_sub_width
#print axioms v8_subsetIncidence_machine_congruence_simple
#print axioms v8_subsetIncidence_port_labels_injective
end ObeliskPvsNP.Cycle5
