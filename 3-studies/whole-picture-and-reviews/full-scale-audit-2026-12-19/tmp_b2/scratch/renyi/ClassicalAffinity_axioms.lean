import Mathlib.Analysis.MeanInequalities
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

open scoped BigOperators
open scoped Classical
open Finset

set_option autoImplicit false

namespace ClassicalAffinity

/-! The marginal row and the coordinate-reweighted rows interpolate to the
candidate affinity. Each reweighted row has mass at most one; generalized Hölder
then leaves only the marginal row's mass raised to its simplex weight. -/

/-- Finite generalized Hölder with positive simplex weights, including zero rows.
Normalize each row by its mass and apply weighted AM–GM in each column. -/
theorem weighted_holder {I X : Type*} [Fintype I] [Fintype X]
    (w : I → ℝ) (A : I → X → ℝ) (hw : ∀ i, 0 < w i)
    (hw₁ : ∑ i, w i = 1) (hA : ∀ i x, 0 ≤ A i x) :
    (∑ x, ∏ i, A i x ^ w i) ≤ ∏ i, (∑ x, A i x) ^ w i := by
  classical
  let m : I → ℝ := fun i => ∑ x, A i x
  change (∑ x, ∏ i, A i x ^ w i) ≤ ∏ i, m i ^ w i
  have hm : ∀ i, 0 ≤ m i := fun i => sum_nonneg fun x _ => hA i x
  by_cases hz : ∃ i, m i = 0
  · obtain ⟨i, hi⟩ := hz
    have hrow : ∀ x, A i x = 0 := by
      intro x
      exact (sum_eq_zero_iff_of_nonneg (fun y _ => hA i y)).mp hi x (mem_univ x)
    have hcol (x : X) : (∏ j, A j x ^ w j) = 0 :=
      prod_eq_zero (mem_univ i) (by rw [hrow, Real.zero_rpow (hw i).ne'])
    rw [sum_congr rfl (fun x _ => hcol x), sum_const_zero]
    exact prod_nonneg fun j _ => Real.rpow_nonneg (hm j) _
  · have hp (i : I) : 0 < m i := lt_of_le_of_ne (hm i) (fun hi => hz ⟨i, hi.symm⟩)
    let D : ℝ := ∏ i, m i ^ w i
    have hD : 0 < D := prod_pos fun i _ => Real.rpow_pos_of_pos (hp i) _
    have hnorm (i : I) : ∑ x, A i x / m i = 1 := by
      rw [← sum_div, ← show m i = ∑ x, A i x from rfl, div_self (hp i).ne']
    have hcol (x : X) : (∏ i, A i x ^ w i) / D ≤ ∑ i, w i * (A i x / m i) := by
      have ham := Real.geom_mean_le_arith_mean_weighted univ w (fun i => A i x / m i)
        (fun i _ => (hw i).le) hw₁ (fun i _ => div_nonneg (hA i x) (hm i))
      simpa only [Real.div_rpow (hA _ x) (hm _), prod_div_distrib, D] using ham
    have hmass : (∑ x, ∏ i, A i x ^ w i) / D ≤ 1 := calc
      _ = ∑ x, (∏ i, A i x ^ w i) / D := sum_div _ _ _
      _ ≤ ∑ x, ∑ i, w i * (A i x / m i) := sum_le_sum fun x _ => hcol x
      _ = 1 := by simp only [sum_comm (s := (univ : Finset X)), ← mul_sum, hnorm, mul_one, hw₁]
    simpa only [one_mul, D] using (div_le_iff₀ hD).mp hmass

/-- An exponent calculation for the interpolating rows at a single positive atom. -/
private theorem interpolate_atom {I : Type*} [Fintype I]
    (a b u v q m : ℝ) (d : I → ℝ) (hq : 0 < q) (hm : 0 < m)
    (hd : ∀ i, 0 < d i) (hs : u + (Fintype.card I : ℝ) * v = 1)
    (hc : v * a = u * b)
    (hmq : Real.log m = Real.log q - b * ∑ i, Real.log (d i)) :
    m ^ u * (∏ i, (q * d i ^ a) ^ v) = q := by
  have hh (i : I) : 0 < q * d i ^ a := mul_pos hq (Real.rpow_pos_of_pos (hd i) _)
  apply Real.log_injOn_pos
  · exact mul_pos (Real.rpow_pos_of_pos hm _) (prod_pos fun i _ => Real.rpow_pos_of_pos (hh i) _)
  · exact hq
  rw [Real.log_mul (Real.rpow_pos_of_pos hm _).ne'
      (prod_pos (fun i _ => Real.rpow_pos_of_pos (hh i) v)).ne', Real.log_rpow hm,
      Real.log_prod (fun i _ => (Real.rpow_pos_of_pos (hh i) v).ne'), hmq]
  have hterm (i : I) : Real.log ((q * d i ^ a) ^ v) =
      v * Real.log q + (v * a) * Real.log (d i) := by
    rw [Real.log_rpow (hh i), Real.log_mul hq.ne' (Real.rpow_pos_of_pos (hd i) _).ne',
      Real.log_rpow (hd i)]
    ring
  simp only [hterm, sum_add_distrib, sum_const, card_univ, nsmul_eq_mul, ← mul_sum, hc]
  linear_combination Real.log q * hs

/-- Marginal obtained by summing the joint mass on a fiber of a coordinate. -/
noncomputable def marginal {X Y : Type*} [Fintype X] (f : X → Y) (P : X → ℝ) (y : Y) : ℝ :=
  ∑ x : {x // f x = y}, P x

private theorem marginal_nonneg {X Y : Type*} [Fintype X] (f : X → Y) (P : X → ℝ)
    (hP : ∀ x, 0 ≤ P x) (y : Y) : 0 ≤ marginal f P y :=
  sum_nonneg fun x _ => hP x

private theorem le_marginal {X Y : Type*} [Fintype X] (f : X → Y) (P : X → ℝ)
    (hP : ∀ x, 0 ≤ P x) (x : X) : P x ≤ marginal f P (f x) := by
  classical
  exact single_le_sum (f := fun y : {y // f y = f x} => P y)
    (fun y _ => hP y) (mem_univ ⟨x, rfl⟩)

/-- Reweighting a joint mass by a candidate marginal divided by its true marginal
has mass at most one. A zero-marginal fiber contributes zero. -/
private theorem reweight_mass {X Y : Type*} [Fintype X] [Fintype Y]
    (f : X → Y) (P : X → ℝ) (S : Y → ℝ) (hS : ∀ y, 0 ≤ S y) (hS₁ : ∑ y, S y = 1) :
    (∑ x, P x * (S (f x) / marginal f P (f x))) ≤ 1 := by
  classical
  rw [← Fintype.sum_fiberwise f, ← hS₁]
  apply sum_le_sum
  intro y _
  calc
    (∑ x : {x // f x = y}, P x * (S (f x) / marginal f P (f x))) =
        marginal f P y * (S y / marginal f P y) := by
      change _ = (∑ x : {x // f x = y}, P x) * (S y / marginal f P y)
      rw [sum_mul]
      exact sum_congr rfl fun x _ => by rw [x.property]
    _ ≤ S y := by
      by_cases h : marginal f P y = 0
      · simpa only [h, zero_mul] using hS y
      · rw [mul_comm, div_mul_cancel₀ _ h]

/-- The affinity of two nonnegative masses of total mass at most one is at most one. -/
private theorem affinity_le_one {X : Type*} [Fintype X] (a : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ 1-a)
    (U V : X → ℝ) (hU : ∀ x, 0 ≤ U x) (hV : ∀ x, 0 ≤ V x)
    (hU₁ : ∑ x, U x ≤ 1) (hV₁ : ∑ x, V x ≤ 1) :
    (∑ x, U x ^ a * V x ^ (1-a)) ≤ 1 := calc
  _ ≤ ∑ x, (a * U x + (1-a) * V x) := sum_le_sum fun x _ =>
    Real.geom_mean_le_arith_mean2_weighted ha hb (hU x) (hV x) (by ring)
  _ = a * (∑ x, U x) + (1-a) * (∑ x, V x) := by
    rw [sum_add_distrib, mul_sum, mul_sum]
  _ ≤ 1 := by
    linarith [mul_le_mul_of_nonneg_left hU₁ ha, mul_le_mul_of_nonneg_left hV₁ hb]

section ProductSpace

variable {I T : Type*} {B : I → Type*} [Fintype I]

/-- Product reference mass on the joint alphabet `T × ∏ᵢ Bᵢ`. -/
noncomputable def reference (tau : T → ℝ) (S : ∀ i, B i → ℝ)
    (x : T × (∀ i, B i)) : ℝ := tau x.1 * ∏ i, S i (x.2 i)

private theorem reference_nonneg (tau : T → ℝ) (S : ∀ i, B i → ℝ)
    (ht : ∀ t, 0 ≤ tau t) (hS : ∀ i y, 0 ≤ S i y) (x : T × (∀ i, B i)) :
    0 ≤ reference tau S x := mul_nonneg (ht _) (prod_nonneg fun i _ => hS i _)

variable [Fintype T] [∀ i, Fintype (B i)]

/-- Classical affinity against a product reference. -/
noncomputable def affinity (a : ℝ) (P : T × (∀ i, B i) → ℝ) (tau : T → ℝ)
    (S : ∀ i, B i → ℝ) : ℝ := ∑ x, P x ^ a * (reference tau S x) ^ (1-a)

private theorem reference_mass (tau : T → ℝ) (S : ∀ i, B i → ℝ)
    (ht₁ : ∑ t, tau t = 1) (hS₁ : ∀ i, ∑ y, S i y = 1) :
    ∑ x, reference tau S x = 1 := by
  classical
  rw [Fintype.sum_prod_type]
  simp only [reference, ← mul_sum, ← Fintype.prod_sum S, hS₁, prod_const_one, mul_one, ht₁]

/-- Multipartite classical affinity bound, for arbitrary finite index and alphabet
 types and nonnegative probability masses. The exponent is `1 / (1 + k * ((1-a)/a))`
 with `k = Fintype.card I`; the marginals are the actual fibers of the joint mass. -/
theorem multipartite_bound (a : ℝ) (ha : 0 < a) (ha₁ : a < 1)
    (P : T × (∀ i, B i) → ℝ) (tau : T → ℝ) (S : ∀ i, B i → ℝ)
    (hP : ∀ x, 0 ≤ P x) (_hP₁ : ∑ x, P x = 1)
    (ht : ∀ t, 0 ≤ tau t) (ht₁ : ∑ t, tau t = 1)
    (hS : ∀ i y, 0 ≤ S i y) (hS₁ : ∀ i, ∑ y, S i y = 1) :
    affinity a P tau S ≤
      (affinity a P tau (fun i => marginal (fun x => x.2 i) P)) ^
        (1 / (1 + (Fintype.card I : ℝ) * ((1-a)/a))) := by
  classical
  let X := T × (∀ i, B i)
  let R (i : I) : B i → ℝ := marginal (fun x : X => x.2 i) P
  let V : X → ℝ := reference tau S
  let W : X → ℝ := reference tau R
  let d (i : I) (x : X) : ℝ := S i (x.2 i) / R i (x.2 i)
  let b : ℝ := 1-a
  let u : ℝ := 1 / (1 + (Fintype.card I : ℝ) * (b/a))
  let v : ℝ := (b/a) * u
  let A : Option I → X → ℝ := fun j x => match j with
    | none => P x ^ a * W x ^ b
    | some i => (P x * d i x) ^ a * V x ^ b
  let w : Option I → ℝ := fun j => match j with
    | none => u
    | some _ => v
  have hb : 0 < b := sub_pos.mpr ha₁
  have hue : 0 < 1 + (Fintype.card I : ℝ) * (b/a) := by positivity
  have hu : 0 < u := one_div_pos.mpr hue
  have hv : 0 < v := mul_pos (div_pos hb ha) hu
  have hs : u + (Fintype.card I : ℝ) * v = 1 := by
    change 1 / _ + _ * ((b/a) * (1 / _)) = 1
    field_simp [hue.ne']
  have hc : v*a = u*b := by
    dsimp only [v]
    rw [mul_comm (b/a) u, mul_assoc, div_mul_cancel₀ _ ha.ne']
  have hw (j : Option I) : 0 < w j := by cases j <;> assumption
  have hw₁ : ∑ j, w j = 1 := by
    rw [Fintype.sum_option]
    simpa only [w, sum_const, card_univ, nsmul_eq_mul] using hs
  have hR (i : I) (y : B i) : 0 ≤ R i y := marginal_nonneg _ _ hP _
  have hd (i : I) (x : X) : 0 ≤ d i x := div_nonneg (hS i _) (hR i _)
  have hV : ∀ x, 0 ≤ V x := reference_nonneg tau S ht hS
  have hW : ∀ x, 0 ≤ W x := reference_nonneg tau R ht hR
  have hA (j : Option I) (x : X) : 0 ≤ A j x := by
    cases j with
    | none => exact mul_nonneg (Real.rpow_nonneg (hP x) _) (Real.rpow_nonneg (hW x) _)
    | some i =>
        exact mul_nonneg (Real.rpow_nonneg (mul_nonneg (hP x) (hd i x)) _)
          (Real.rpow_nonneg (hV x) _)
  have hrow (i : I) : ∑ x, A (some i) x ≤ 1 :=
    affinity_le_one a ha.le hb.le (fun x => P x * d i x) V
      (fun x => mul_nonneg (hP x) (hd i x)) hV
      (reweight_mass (fun x : X => x.2 i) P (S i) (hS i) (hS₁ i))
      (reference_mass tau S ht₁ hS₁).le
  have hpoint (x : X) : P x ^ a * V x ^ b ≤ ∏ j, A j x ^ w j := by
    rcases (hP x).eq_or_lt with hp | hp
    · rw [← hp, Real.zero_rpow ha.ne', zero_mul]
      exact prod_nonneg fun j _ => Real.rpow_nonneg (hA j x) _
    rcases (hV x).eq_or_lt with hvs | hvs
    · rw [← hvs, Real.zero_rpow hb.ne', mul_zero]
      exact prod_nonneg fun j _ => Real.rpow_nonneg (hA j x) _
    have hr (i : I) : 0 < R i (x.2 i) := hp.trans_le (le_marginal _ _ hP x)
    have htpos : 0 < tau x.1 := by
      rcases (ht x.1).eq_or_lt with h | h
      · exact False.elim (hvs.ne' (by simp only [V, reference, ← h, zero_mul]))
      · exact h
    have hspos (i : I) : 0 < S i (x.2 i) := by
      rcases (hS i (x.2 i)).eq_or_lt with h | h
      · have hz : (∏ j, S j (x.2 j)) = 0 := prod_eq_zero (mem_univ i) h.symm
        exact False.elim (hvs.ne' (by simp only [V, reference, hz, mul_zero]))
      · exact h
    have hds (i : I) : 0 < d i x := div_pos (hspos i) (hr i)
    have hwm : 0 < W x := mul_pos htpos (prod_pos fun i _ => hr i)
    have hq : 0 < P x ^ a * V x ^ b :=
      mul_pos (Real.rpow_pos_of_pos hp _) (Real.rpow_pos_of_pos hvs _)
    have hma : 0 < P x ^ a * W x ^ b :=
      mul_pos (Real.rpow_pos_of_pos hp _) (Real.rpow_pos_of_pos hwm _)
    have hlog : Real.log (P x ^ a * W x ^ b) =
        Real.log (P x ^ a * V x ^ b) - b * ∑ i, Real.log (d i x) := by
      rw [Real.log_mul (Real.rpow_pos_of_pos hp a).ne' (Real.rpow_pos_of_pos hwm b).ne',
        Real.log_mul (Real.rpow_pos_of_pos hp a).ne' (Real.rpow_pos_of_pos hvs b).ne',
        Real.log_rpow hwm, Real.log_rpow hvs]
      have hlogs : Real.log (V x) - Real.log (W x) = ∑ i, Real.log (d i x) := by
        dsimp only [V, W, reference, d]
        rw [Real.log_mul htpos.ne' (prod_pos (fun i _ => hspos i)).ne',
          Real.log_mul htpos.ne' (prod_pos (fun i _ => hr i)).ne',
          Real.log_prod (fun i _ => (hspos i).ne'), Real.log_prod (fun i _ => (hr i).ne')]
        simp only [Real.log_div (hspos _).ne' (hr _).ne', sum_sub_distrib]
        ring
      rw [← hlogs]
      ring
    rw [Fintype.prod_option]
    change P x ^ a * V x ^ b ≤ (P x ^ a * W x ^ b) ^ u *
      ∏ i, ((P x * d i x) ^ a * V x ^ b) ^ v
    have hfactor (i : I) : (P x * d i x) ^ a * V x ^ b = (P x ^ a * V x ^ b) * d i x ^ a := by
      rw [Real.mul_rpow (hP x) (hd i x)]
      ring
    simp only [hfactor]
    exact (interpolate_atom a b u v _ _ (fun i => d i x) hq hma hds hs hc hlog).ge
  change (∑ x, P x ^ a * V x ^ b) ≤ (∑ x, P x ^ a * W x ^ b) ^ u
  calc
    _ ≤ ∑ x, ∏ j, A j x ^ w j := sum_le_sum fun x _ => hpoint x
    _ ≤ ∏ j, (∑ x, A j x) ^ w j := weighted_holder w A hw hw₁ hA
    _ ≤ (∑ x, P x ^ a * W x ^ b) ^ u := by
      rw [Fintype.prod_option]
      change (∑ x, P x ^ a * W x ^ b) ^ u * (∏ i, (∑ x, A (some i) x) ^ v) ≤ _
      refine mul_le_of_le_one_right (Real.rpow_nonneg (sum_nonneg fun x _ => hA none x) _) ?_
      exact prod_le_one₀ (fun i _ => Real.rpow_nonneg (sum_nonneg fun x _ => hA (some i) x) _)
        (fun i _ => Real.rpow_le_one (sum_nonneg fun x _ => hA (some i) x) (hrow i) hv.le)

end ProductSpace

section BinaryWitness

variable (I : Type*) [Fintype I]

private abbrev BinaryJoint := Bool × (I → Bool)

private def diagonal (b : Bool) : BinaryJoint I := (b, fun _ => b)

/-- The joint mass is supported on the all-true and all-false tuples. -/
private noncomputable def binaryMass (p : ℝ) (x : BinaryJoint I) : ℝ :=
  (if x = diagonal I true then p else 0) +
  (if x = diagonal I false then 1-p else 0)

private def deltaTrue (x : Bool) : ℝ := if x then 1 else 0

private theorem binary_marginal_true (p : ℝ) (i : I) :
    marginal (fun x : BinaryJoint I => x.2 i) (binaryMass I p) true = p := by
  let t : {x : BinaryJoint I // x.2 i = true} := ⟨diagonal I true, rfl⟩
  unfold marginal
  rw [sum_eq_single t]
  · simp [binaryMass, t, diagonal]
  · intro x _ hxt
    have htrue : x.val ≠ diagonal I true := fun h => hxt (Subtype.ext h)
    have hfalse : x.val ≠ diagonal I false := by
      intro h
      have hx := x.property
      rw [h] at hx
      exact Bool.noConfusion hx
    simp only [binaryMass, ite_eq_right htrue, ite_eq_right hfalse, add_zero]
  · simp only [mem_univ, not_true_eq_false, false_implies]

private theorem binary_affinity (a p : ℝ) (ha : 0 < a) (ha₁ : a < 1)
    (S : I → Bool → ℝ) :
    affinity a (binaryMass I p) deltaTrue S = p ^ a * (∏ i, S i true) ^ (1-a) := by
  classical
  unfold affinity
  rw [sum_eq_single (diagonal I true)]
  · simp [reference, binaryMass, deltaTrue, diagonal]
  · intro x _ hxt
    by_cases hxf : x = diagonal I false
    · subst x
      simp [reference, deltaTrue, diagonal, Real.zero_rpow (sub_pos.mpr ha₁).ne']
    · simp only [binaryMass, ite_eq_right hxt, ite_eq_right hxf, add_zero,
        Real.zero_rpow ha.ne', zero_mul]
  · exact fun hn => (hn (mem_univ _)).elim

/-- All alphabets can be binary. For every `0 < p < 1`, the two diagonal atoms
with masses `p` and `1-p`, and a reference concentrated on true at every coordinate,
give `Q_s = p^a`, `Q_m = p^(a+k*(1-a))`, and attain the bound. -/
theorem binary_equality (a p : ℝ) (ha : 0 < a) (ha₁ : a < 1) (hp : 0 < p) (hp₁ : p < 1) :
    ∃ (P : Bool × (I → Bool) → ℝ) (tau : Bool → ℝ) (S : I → Bool → ℝ),
      (∀ x, 0 ≤ P x) ∧ (∑ x, P x) = 1 ∧
      (∀ y, 0 ≤ tau y) ∧ (∑ y, tau y) = 1 ∧
      (∀ i y, 0 ≤ S i y) ∧ (∀ i, (∑ y, S i y) = 1) ∧
      affinity a P tau S = p ^ a ∧
      affinity a P tau (fun i => marginal (fun x => x.2 i) P) =
        p ^ (a + (Fintype.card I : ℝ) * (1-a)) ∧
      affinity a P tau S =
        (affinity a P tau (fun i => marginal (fun x => x.2 i) P)) ^
          (1 / (1 + (Fintype.card I : ℝ) * ((1-a)/a))) := by
  have hd (y : Bool) : 0 ≤ deltaTrue y := by cases y <;> norm_num [deltaTrue]
  have hd₁ : (∑ y, deltaTrue y) = 1 := by simp [deltaTrue]
  have hq : affinity a (binaryMass I p) deltaTrue (fun _ => deltaTrue) = p ^ a := by
    simp only [binary_affinity I a p ha ha₁, deltaTrue, ite_true, prod_const_one, Real.one_rpow,
      mul_one]
  have hm : affinity a (binaryMass I p) deltaTrue
      (fun i => marginal (fun x => x.2 i) (binaryMass I p)) =
      p ^ (a + (Fintype.card I : ℝ) * (1-a)) := by
    rw [binary_affinity I a p ha ha₁]
    simp only [binary_marginal_true, prod_const, card_univ]
    rw [Real.rpow_add hp, Real.rpow_natCast_mul hp.le]
  refine ⟨binaryMass I p, deltaTrue, fun _ => deltaTrue, ?_, ?_, hd, hd₁,
    fun _ => hd, fun _ => hd₁, hq, hm, ?_⟩
  · intro x
    unfold binaryMass
    exact add_nonneg (ite_nonneg hp.le le_rfl) (ite_nonneg (sub_nonneg.mpr hp₁.le) le_rfl)
  · simp [binaryMass, sum_add_distrib]
  · rw [hq, hm, ← Real.rpow_mul hp.le]
    have hpos : 0 < 1 + (Fintype.card I : ℝ) * ((1-a)/a) := by positivity
    have he : (a + (Fintype.card I : ℝ) * (1-a)) *
        (1 / (1 + (Fintype.card I : ℝ) * ((1-a)/a))) = a := by
      field_simp [ha.ne', hpos.ne']
    rw [he]

/-- Any strictly larger exponent fails for normalized binary distributions. -/
theorem binary_strict_counterexample (a c : ℝ) (ha : 0 < a) (ha₁ : a < 1)
    (hc : 1 / (1 + (Fintype.card I : ℝ) * ((1-a)/a)) < c) :
    ∃ (P : Bool × (I → Bool) → ℝ) (tau : Bool → ℝ) (S : I → Bool → ℝ),
      (∀ x, 0 ≤ P x) ∧ (∑ x, P x) = 1 ∧
      (∀ y, 0 ≤ tau y) ∧ (∑ y, tau y) = 1 ∧
      (∀ i y, 0 ≤ S i y) ∧ (∀ i, (∑ y, S i y) = 1) ∧
      (affinity a P tau (fun i => marginal (fun x => x.2 i) P)) ^ c < affinity a P tau S := by
  obtain ⟨P, tau, S, hP, hP₁, ht, ht₁, hS, hS₁, _, hm, heq⟩ :=
    binary_equality I a (1/2) ha ha₁ (by norm_num) (by norm_num)
  refine ⟨P, tau, S, hP, hP₁, ht, ht₁, hS, hS₁, ?_⟩
  rw [heq]
  refine Real.rpow_lt_rpow_of_exponent_gt ?_ ?_ hc
  · rw [hm]
    exact Real.rpow_pos_of_pos (by norm_num) _
  · rw [hm]
    exact Real.rpow_lt_one (by norm_num) (by norm_num) (by positivity)

end BinaryWitness

end ClassicalAffinity

#print axioms ClassicalAffinity.weighted_holder
#print axioms ClassicalAffinity.multipartite_bound
#print axioms ClassicalAffinity.binary_equality
#print axioms ClassicalAffinity.binary_strict_counterexample


#print axioms ClassicalAffinity.weighted_holder
#print axioms ClassicalAffinity.multipartite_bound
#print axioms ClassicalAffinity.binary_equality
#print axioms ClassicalAffinity.binary_strict_counterexample
