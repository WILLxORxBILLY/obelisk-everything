import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Algebra.Algebra.Operations
import Mathlib.Tactic.NoncommRing
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The converse of the contact-order criterion (result BK)

Checked with Lean 4.36.0 (leanprover/lean4:v4.36.0) and the Mathlib commit in lakefile.toml.  Written to build on Lean 4.15.0 /
Mathlib v4.15.0 as well: linear independence comes in through `Mathlib.LinearAlgebra.StdBasis` (its own files are split
differently in the two versions), and the span lemma is named after `open Submodule`, so it resolves to
`Submodule.mem_span_range_iff_exists_fun` here and to the root `mem_span_range_iff_exists_fun` in v4.15.

Setting: a field `K` with `2 ≠ 0`, a `K`-algebra `A`, a finite group `V` of grades with `v + v = 0`, and lifts `e : V → A`
that are linearly independent, square to 1, have `e 0 = 1`, multiply to a scalar times the lift of the sum, and commute up
to a sign `σ u v`.  The form is full: every grade `v ≠ 0` has a `u` with `σ u v = -1`.
* `center_scalar`: an element that commutes with every lift is a multiple of `e 0`.
* `coeff_const`: if `UV = κ VU` and the four products `x+z, x+w, y+z, y+w` are distinct, then `κ σ = 1` on all four cross pairs.
* `converse`: if the two orders UV and VU act alike on every lift and `x + y + z + w ≠ 0`, the cross matrix is constant.
-/

namespace Converse
open Finset

variable {K A V : Type*} [Field K] [Ring A] [Algebra K A] [AddCommGroup V]

theorem coeff_const (e : V → A) (σ : V → V → K)
    (hli : LinearIndependent K e) (hsq : ∀ v, e v * e v = 1)
    (hcomm : ∀ u v, e u * e v = σ u v • (e v * e u))
    (hprod : ∀ u v, ∃ c : K, e u * e v = c • e (u + v))
    (x y z w : V) (a b c d κ : K) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0)
    (d12 : x + z ≠ x + w) (d13 : x + z ≠ y + z) (d14 : x + z ≠ y + w)
    (d23 : x + w ≠ y + z) (d24 : x + w ≠ y + w) (d34 : y + z ≠ y + w)
    (hUV : (a • e x + b • e y) * (c • e z + d • e w) = κ • ((c • e z + d • e w) * (a • e x + b • e y))) :
    κ * σ z x = 1 ∧ κ * σ w x = 1 ∧ κ * σ z y = 1 ∧ κ * σ w y = 1 := by
  obtain ⟨p1, hp1⟩ := hprod x z
  obtain ⟨p2, hp2⟩ := hprod x w
  obtain ⟨p3, hp3⟩ := hprod y z
  obtain ⟨p4, hp4⟩ := hprod y w
  -- each product coefficient is nonzero: otherwise a lift would vanish
  have nz : ∀ (u v : V) (p : K), e u * e v = p • e (u + v) → p ≠ 0 := by
    intro u v p h hp
    rw [hp, zero_smul] at h
    have : e v = 0 := by rw [← one_mul (e v), ← hsq u, mul_assoc, h, mul_zero]
    exact hli.ne_zero v this
  have q1 := nz _ _ _ hp1; have q2 := nz _ _ _ hp2; have q3 := nz _ _ _ hp3; have q4 := nz _ _ _ hp4
  -- expand both orders in the four products
  have hL : (a • e x + b • e y) * (c • e z + d • e w)
      = (a * c * p1) • e (x + z) + (a * d * p2) • e (x + w) + (b * c * p3) • e (y + z) + (b * d * p4) • e (y + w) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, hp1, hp2, hp3, hp4, smul_smul]
    module
  have hR : (c • e z + d • e w) * (a • e x + b • e y)
      = (c * a * σ z x * p1) • e (x + z) + (d * a * σ w x * p2) • e (x + w)
        + (c * b * σ z y * p3) • e (y + z) + (d * b * σ w y * p4) • e (y + w) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, hcomm z x, hcomm w x, hcomm z y, hcomm w y,
      hp1, hp2, hp3, hp4, smul_smul]
    module
  rw [hL, hR] at hUV
  -- four distinct lifts are independent
  let g : Fin 4 → V := ![x + z, x + w, y + z, y + w]
  have ginj : Function.Injective g := by
    intro i j hij
    fin_cases i <;> fin_cases j <;>
      simp only [g, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons,
        Matrix.cons_val_three, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] at hij ⊢ <;>
      first | rfl | exact absurd hij (by assumption) | exact absurd hij.symm (by assumption)
  have hli4 := Fintype.linearIndependent_iff.mp (hli.comp g ginj)
  have key := hli4 ![a * c * p1 * (1 - κ * σ z x), a * d * p2 * (1 - κ * σ w x),
      b * c * p3 * (1 - κ * σ z y), b * d * p4 * (1 - κ * σ w y)] (by
    simp only [Fin.sum_univ_four, Function.comp, g, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
      Matrix.cons_val_two, Matrix.tail_cons, Matrix.cons_val_three]
    rw [← sub_eq_zero] at hUV
    linear_combination (norm := module) hUV)
  have k0 := key 0; have k1 := key 1; have k2 := key 2; have k3 := key 3
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons,
    Matrix.cons_val_three, mul_eq_zero, sub_eq_zero] at k0 k1 k2 k3
  refine ⟨?_, ?_, ?_, ?_⟩
  · rcases k0 with ((h | h) | h) | h <;> first | exact absurd h ha | exact absurd h hc | exact absurd h q1 | exact h.symm
  · rcases k1 with ((h | h) | h) | h <;> first | exact absurd h ha | exact absurd h hd | exact absurd h q2 | exact h.symm
  · rcases k2 with ((h | h) | h) | h <;> first | exact absurd h hb | exact absurd h hc | exact absurd h q3 | exact h.symm
  · rcases k3 with ((h | h) | h) | h <;> first | exact absurd h hb | exact absurd h hd | exact absurd h q4 | exact h.symm

section
variable [Fintype V]

/-- An element that commutes with every lift is a multiple of the lift of 0, when the form is full. -/
theorem center_scalar (e : V → A) (σ : V → V → K) (h2 : (2 : K) ≠ 0)
    (hli : LinearIndependent K e) (hsq : ∀ v, e v * e v = 1)
    (hcomm : ∀ u v, e u * e v = σ u v • (e v * e u))
    (hfull : ∀ v, v ≠ 0 → ∃ u, σ u v = -1)
    (f : V → K) (hZ : ∀ u, e u * (∑ v, f v • e v) = (∑ v, f v • e v) * e u) :
    ∀ v, v ≠ 0 → f v = 0 := by
  intro v hv
  obtain ⟨u, hu⟩ := hfull v hv
  -- conjugating by e u multiplies the coefficient of e v by σ u v
  have hconj : e u * (∑ w, f w • e w) * e u = ∑ w, (f w * σ u w) • e w := by
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl (fun w _ => ?_)
    rw [mul_smul_comm, smul_mul_assoc, hcomm u w, smul_mul_assoc, mul_assoc, hsq, mul_one, smul_smul]
  have hfix : e u * (∑ w, f w • e w) * e u = ∑ w, f w • e w := by
    rw [hZ u, mul_assoc, hsq, mul_one]
  have hzero : ∑ w, (f w * σ u w - f w) • e w = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib]
    rw [← hconj, hfix, sub_self]
  have := (Fintype.linearIndependent_iff.mp hli) _ hzero v
  rw [hu] at this
  have h2' : f v * (-2) = 0 := by linear_combination this
  rcases mul_eq_zero.mp h2' with h | h
  · exact h
  · exact absurd (neg_eq_zero.mp h) h2

variable [DecidableEq V]

/-- **The converse of the contact-order criterion.**  With a full form, if the two orders UV and VU of two contacts
have one signed action on every lift, and the four grades do not add up to nothing, then the cross matrix is constant. -/
theorem converse (e : V → A) (σ : V → V → K) (h2 : (2 : K) ≠ 0)
    (hli : LinearIndependent K e) (hsq : ∀ v, e v * e v = 1) (he0 : e 0 = 1)
    (hcomm : ∀ u v, e u * e v = σ u v • (e v * e u))
    (hprod : ∀ u v, ∃ c : K, e u * e v = c • e (u + v))
    (hfull : ∀ v, v ≠ 0 → ∃ u, σ u v = -1) (hV2 : ∀ v : V, v + v = 0)
    (x y z w : V) (hxy : σ x y = -1) (hzw : σ z w = -1)
    (a b c d : K) (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1) (hd : d * d = 1)
    (hsame : ∀ u, ((a • e x + b • e y) * (c • e z + d • e w)) * e u * ((c • e z + d • e w) * (a • e x + b • e y))
                = ((c • e z + d • e w) * (a • e x + b • e y)) * e u * ((a • e x + b • e y) * (c • e z + d • e w)))
    (hnz : x + y + z + w ≠ 0) :
    σ z x = σ w x ∧ σ z x = σ z y ∧ σ z x = σ w y := by
  set U := a • e x + b • e y with hU
  set W := c • e z + d • e w with hW
  have one_ne : (1 : A) ≠ 0 := by rw [← he0]; exact hli.ne_zero 0
  -- σ v v = 1, and σ u v σ v u = 1
  have hdiag : ∀ v, σ v v = 1 := by
    intro v
    have h := hcomm v v; rw [hsq] at h
    have : (σ v v - 1) • (1 : A) = 0 := by rw [sub_smul, ← h, one_smul, sub_self]
    rcases smul_eq_zero.mp this with h' | h'
    · exact sub_eq_zero.mp h'
    · exact absurd h' one_ne
  have hanti : ∀ u v, σ u v = -1 → σ v u = -1 := by
    intro u v huv
    have h1 := hcomm u v; rw [hcomm v u, smul_smul, huv] at h1
    have hne : e u * e v ≠ 0 := by
      intro h0
      have : e v = 0 := by rw [← one_mul (e v), ← hsq u, mul_assoc, h0, mul_zero]
      exact hli.ne_zero v this
    have : (-1 * σ v u - 1) • (e u * e v) = 0 := by rw [sub_smul, ← h1, one_smul, sub_self]
    rcases smul_eq_zero.mp this with h' | h'
    · linear_combination -h'
    · exact absurd h' hne
  -- squares of the contacts
  have hsqU : U * U = (a * a + b * b) • (1 : A) := by
    have hyx := hcomm y x; rw [hanti x y hxy] at hyx
    simp only [hU, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, hsq, smul_smul, hyx]
    module
  have hsqW : W * W = (c * c + d * d) • (1 : A) := by
    have hwz := hcomm w z; rw [hanti z w hzw] at hwz
    simp only [hW, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, hsq, smul_smul, hwz]
    module
  set N : K := (a * a + b * b) * (c * c + d * d) with hN
  have hNne : N ≠ 0 := by
    have h11 : (1 : K) + 1 = 2 := by norm_num
    rw [hN, ha, hb, hc, hd, h11]; exact mul_ne_zero h2 h2
  have hUWWU : (U * W) * (W * U) = N • (1 : A) := by
    rw [show (U * W) * (W * U) = U * (W * W) * U by noncomm_ring, hsqW, mul_smul_comm, mul_one, smul_mul_assoc, hsqU,
      smul_smul, hN, mul_comm]
  have hWUUW : (W * U) * (U * W) = N • (1 : A) := by
    rw [show (W * U) * (U * W) = W * (U * U) * W by noncomm_ring, hsqU, mul_smul_comm, mul_one, smul_mul_assoc, hsqW,
      smul_smul, hN]
  -- Z = (UW)^2 commutes with every lift
  set Z := (U * W) * (U * W) with hZ
  have hZc : ∀ u, e u * Z = Z * e u := by
    intro u
    have h : (U * W) * ((U * W) * e u * (W * U)) * (U * W) = (U * W) * ((W * U) * e u * (U * W)) * (U * W) := by
      rw [hsame u]
    have hl : (U * W) * ((U * W) * e u * (W * U)) * (U * W) = N • (Z * e u) := by
      rw [show (U * W) * ((U * W) * e u * (W * U)) * (U * W) = Z * e u * ((W * U) * (U * W)) by simp only [hZ]; noncomm_ring,
        hWUUW, mul_smul_comm, mul_one]
    have hr : (U * W) * ((W * U) * e u * (U * W)) * (U * W) = N • (e u * Z) := by
      rw [show (U * W) * ((W * U) * e u * (U * W)) * (U * W) = ((U * W) * (W * U)) * e u * Z by simp only [hZ]; noncomm_ring,
        hUWWU, smul_mul_assoc, smul_mul_assoc, one_mul]
    rw [hl, hr] at h
    exact (smul_right_injective A hNne h).symm
  -- Z lies in the span of the lifts
  have hspan_mul : ∀ p q, p ∈ Submodule.span K (Set.range e) → q ∈ Submodule.span K (Set.range e) →
      p * q ∈ Submodule.span K (Set.range e) := by
    intro p q hp hq
    have hle : Submodule.span K (Set.range e) * Submodule.span K (Set.range e) ≤ Submodule.span K (Set.range e) := by
      rw [Submodule.span_mul_span, Submodule.span_le]
      intro t ht
      obtain ⟨s1, ⟨u, rfl⟩, s2, ⟨v, rfl⟩, rfl⟩ := Set.mem_mul.mp ht
      obtain ⟨k, hk⟩ := hprod u v
      rw [hk]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨u + v, rfl⟩)
    exact hle (Submodule.mul_mem_mul hp hq)
  have hmem : ∀ v, e v ∈ Submodule.span K (Set.range e) := fun v => Submodule.subset_span ⟨v, rfl⟩
  have hUmem : U ∈ Submodule.span K (Set.range e) :=
    Submodule.add_mem _ (Submodule.smul_mem _ _ (hmem x)) (Submodule.smul_mem _ _ (hmem y))
  have hWmem : W ∈ Submodule.span K (Set.range e) :=
    Submodule.add_mem _ (Submodule.smul_mem _ _ (hmem z)) (Submodule.smul_mem _ _ (hmem w))
  have hZmem : Z ∈ Submodule.span K (Set.range e) :=
    hspan_mul _ _ (hspan_mul _ _ hUmem hWmem) (hspan_mul _ _ hUmem hWmem)
  obtain ⟨f, hf⟩ := (by open Submodule in exact (mem_span_range_iff_exists_fun K).mp hZmem :
    ∃ f : V → K, ∑ v, f v • e v = Z)
  have hf0 := center_scalar e σ h2 hli hsq hcomm hfull f (by intro u; rw [hf]; exact hZc u)
  have hZs : Z = f 0 • (1 : A) := by
    rw [← hf, ← he0]
    rw [Finset.sum_eq_single 0 (fun v _ hv => by rw [hf0 v hv, zero_smul]) (fun h => absurd (Finset.mem_univ 0) h)]
  -- so UW = κ WU
  have hUW : U * W = (f 0 / N) • (W * U) := by
    have h1 : Z * (W * U) = N • (U * W) := by
      rw [hZ, mul_assoc, hUWWU, mul_smul_comm, mul_one]
    rw [hZs, smul_mul_assoc, one_mul] at h1
    rw [div_eq_inv_mul, ← smul_smul, h1, smul_smul, inv_mul_cancel₀ hNne, one_smul]
  -- distinct products
  have hne : ∀ u v, σ u v = -1 → u ≠ v := by
    intro u v h huv; rw [huv, hdiag] at h
    have : (2 : K) = 0 := by linear_combination h
    exact h2 this
  have hxy' := hne _ _ hxy; have hzw' := hne _ _ hzw
  have cancel : ∀ p q r : V, p + q = p + r → q = r := fun p q r h => add_left_cancel h
  have d12 : x + z ≠ x + w := fun h => hzw' (cancel _ _ _ h)
  have d13 : x + z ≠ y + z := fun h => hxy' (add_right_cancel h)
  have d14 : x + z ≠ y + w := by
    intro h; apply hnz
    calc x + y + z + w = (x + z) + (y + w) := by abel
      _ = (y + w) + (y + w) := by rw [h]
      _ = 0 := hV2 _
  have d23 : x + w ≠ y + z := by
    intro h; apply hnz
    calc x + y + z + w = (x + w) + (y + z) := by abel
      _ = (y + z) + (y + z) := by rw [h]
      _ = 0 := hV2 _
  have d24 : x + w ≠ y + w := fun h => hxy' (add_right_cancel h)
  have d34 : y + z ≠ y + w := fun h => hzw' (cancel _ _ _ h)
  have nz : ∀ t : K, t * t = 1 → t ≠ 0 := fun t ht h0 => by rw [h0, zero_mul] at ht; exact zero_ne_one ht
  obtain ⟨k1, k2, k3, k4⟩ := coeff_const e σ hli hsq hcomm hprod x y z w a b c d (f 0 / N)
    (nz a ha) (nz b hb) (nz c hc) (nz d hd) d12 d13 d14 d23 d24 d34 hUW
  have hk : f 0 / N ≠ 0 := by intro h0; rw [h0, zero_mul] at k1; exact zero_ne_one k1
  refine ⟨?_, ?_, ?_⟩
  · exact mul_left_cancel₀ hk (k1.trans k2.symm)
  · exact mul_left_cancel₀ hk (k1.trans k3.symm)
  · exact mul_left_cancel₀ hk (k1.trans k4.symm)

end
end Converse

#print axioms Converse.center_scalar
#print axioms Converse.coeff_const
#print axioms Converse.converse
