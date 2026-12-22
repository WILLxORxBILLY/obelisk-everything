import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.Convex.SpecificFunctions.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

set_option autoImplicit false

namespace PinchingColumns

private theorem mul_div_rpow (b : ℝ) {x n : ℝ} (hx : 0 ≤ x) (hn : 0 < n) :
    n * (x / n) ^ b = n ^ (1 - b) * x ^ b := by
  have hn' := Real.rpow_pos_of_pos hn b
  have hsplit : n = n ^ (1 - b) * n ^ b := by
    rw [← Real.rpow_add hn, sub_add_cancel, Real.rpow_one]
  rw [Real.div_rpow hx hn.le]
  rw [← mul_div_assoc, div_eq_iff hn'.ne']
  calc
    n * x ^ b = (n ^ (1 - b) * n ^ b) * x ^ b := congrArg (· * x ^ b) hsplit
    _ = (n ^ (1 - b) * x ^ b) * n ^ b := by ring

/-- Finite Jensen for a nonempty column, with the column size made explicit. -/
private theorem column_jensen {Y : Type*} [Fintype Y] (b : ℝ) (hb : 0 ≤ b) (hb₁ : b ≤ 1)
    (hn : 0 < Fintype.card Y) (t : Y → ℝ) (ht : ∀ y, 0 ≤ t y) :
    (∑ y, t y ^ b) ≤ (Fintype.card Y : ℝ) ^ (1 - b) * (∑ y, t y) ^ b := by
  let n : ℝ := Fintype.card Y
  have hn' : 0 < n := Nat.cast_pos.mpr hn
  have hweight : (∑ _ : Y, 1 / n) = 1 := by
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    exact mul_one_div_cancel hn'.ne'
  have hJ := (Real.concaveOn_rpow hb hb₁).le_map_sum
    (t := Finset.univ) (w := fun _ : Y => 1 / n) (p := t)
    (fun _ _ => (one_div_pos.mpr hn').le) hweight (fun y _ => ht y)
  simp only [smul_eq_mul, one_div, inv_mul_eq_div, ← Finset.sum_div] at hJ
  have hs : 0 ≤ ∑ y, t y := Finset.sum_nonneg fun y _ => ht y
  calc
    _ ≤ n * ((∑ y, t y) / n) ^ b := (div_le_iff₀ hn').mp hJ |>.trans_eq (mul_comm _ _)
    _ = _ := mul_div_rpow b hs hn'

private theorem rank_exponent_mul {b g : ℝ} (hg : 0 < g) (hbg : b < g) :
    (g * (1 - b) / (g - b)) * (1 - b / g) = 1 - b := by
  field_simp [hg.ne', (sub_pos.mpr hbg).ne']

/-- The conjugate-rank Hölder step for nonnegative column sums under the power budget.
The sizes can be any nonnegative reals at this step. -/
theorem column_sums_bound {I : Type*} [Fintype I] (b g : ℝ)
    (hb : 0 < b) (hbg : b < g) (n s : I → ℝ)
    (hn : ∀ i, 0 ≤ n i) (hs : ∀ i, 0 ≤ s i) (hbudget : (∑ i, s i ^ g) ≤ 1) :
    (∑ i, n i ^ (1 - b) * s i ^ b) ≤
      (∑ i, n i ^ (g * (1 - b) / (g - b))) ^ (1 - b / g) := by
  have hg := hb.trans hbg
  let d : ℝ := b / g
  let e : ℝ := 1 - d
  let h : ℝ := g * (1 - b) / (g - b)
  have hd : 0 < d := div_pos hb hg
  have he : 0 < e := sub_pos.mpr ((div_lt_one hg).mpr hbg)
  have hde : e + d = 1 := sub_add_cancel 1 d
  have hh : h * e = 1 - b := rank_exponent_mul hg hbg
  have hge : g * d = b := by dsimp [d]; field_simp
  have H := Real.inner_le_Lp_mul_Lq_of_nonneg (s := Finset.univ)
    (f := fun i => (n i ^ h) ^ e) (g := fun i => (s i ^ g) ^ d)
    (Real.holderConjugate_one_div he hd hde)
    (fun i _ => Real.rpow_nonneg (Real.rpow_nonneg (hn i) _) _)
    (fun i _ => Real.rpow_nonneg (Real.rpow_nonneg (hs i) _) _)
  have hLeft (i : I) : (n i ^ h) ^ e = n i ^ (1 - b) := by
    rw [← Real.rpow_mul (hn i), hh]
  have hRight (i : I) : (s i ^ g) ^ d = s i ^ b := by
    rw [← Real.rpow_mul (hs i), hge]
  have hNorm {x a : ℝ} (hx : 0 ≤ x) (ha : a ≠ 0) : (x ^ a) ^ (1 / a) = x := by
    rw [← Real.rpow_mul hx, mul_one_div_cancel ha, Real.rpow_one]
  have hNormN (i : I) : ((n i ^ h) ^ e) ^ (1 / e) = n i ^ h :=
    hNorm (Real.rpow_nonneg (hn i) _) he.ne'
  have hNormS (i : I) : ((s i ^ g) ^ d) ^ (1 / d) = s i ^ g :=
    hNorm (Real.rpow_nonneg (hs i) _) hd.ne'
  simp only [hNormN, hNormS, one_div_div, div_one] at H
  simp only [hLeft, hRight] at H
  have hs' : 0 ≤ ∑ i, s i ^ g := Finset.sum_nonneg fun i _ => Real.rpow_nonneg (hs i) _
  have hmono : (∑ i, s i ^ g) ^ d ≤ 1 :=
    (Real.rpow_le_rpow hs' hbudget hd.le).trans_eq (Real.one_rpow d)
  have hn' : 0 ≤ ∑ i, n i ^ h := Finset.sum_nonneg fun i _ => Real.rpow_nonneg (hn i) _
  calc
    _ ≤ (∑ i, n i ^ h) ^ e * (∑ i, s i ^ g) ^ d := H
    _ ≤ (∑ i, n i ^ h) ^ e * 1 := mul_le_mul_of_nonneg_left hmono (Real.rpow_nonneg hn' _)
    _ = _ := mul_one _

/-- For arbitrary finite columns of positive sizes, entrywise nonnegativity and a
unit power budget on their sums imply the sharp scalar column bound. -/
theorem column_bound {I : Type*} [Fintype I] {C : I → Type*} [∀ i, Fintype (C i)]
    (b g : ℝ) (hb : 0 < b) (hbg : b < g) (hg₁ : g < 1)
    (hn : ∀ i, 0 < Fintype.card (C i))
    (t : ∀ i, C i → ℝ) (ht : ∀ i y, 0 ≤ t i y)
    (hbudget : (∑ i, (∑ y, t i y) ^ g) ≤ 1) :
    (∑ i, ∑ y, t i y ^ b) ≤
      (∑ i, (Fintype.card (C i) : ℝ) ^ (g * (1 - b) / (g - b))) ^ (1 - b / g) := by
  refine (Finset.sum_le_sum fun i _ =>
    column_jensen b hb.le (hbg.trans hg₁).le (hn i) (t i) (ht i)).trans ?_
  exact column_sums_bound b g hb hbg (fun i => Fintype.card (C i)) (fun i => ∑ y, t i y)
    (fun i => Nat.cast_nonneg _) (fun i => Finset.sum_nonneg fun y _ => ht i y) hbudget

/-- The explicit uniform-within-column array attains the bound for every nonempty
family of positive column sizes. Its power budget is exactly one. -/
theorem column_attainment {I : Type*} [Fintype I] [Nonempty I]
    {C : I → Type*} [∀ i, Fintype (C i)] (b g : ℝ) (hb : 0 < b) (hbg : b < g)
    (hn : ∀ i, 0 < Fintype.card (C i)) :
    let h := g * (1 - b) / (g - b)
    let Z := ∑ i, (Fintype.card (C i) : ℝ) ^ h
    let t : ∀ i, C i → ℝ := fun i _ =>
      (((Fintype.card (C i) : ℝ) ^ h / Z) ^ (1 / g)) / Fintype.card (C i)
    (∀ i y, 0 ≤ t i y) ∧ (∑ i, (∑ y, t i y) ^ g) = 1 ∧
      (∑ i, ∑ y, t i y ^ b) = Z ^ (1 - b / g) := by
  have hg := hb.trans hbg
  let n (i : I) : ℝ := Fintype.card (C i)
  let h := g * (1 - b) / (g - b)
  let Z := ∑ i, n i ^ h
  let u (i : I) := n i ^ h / Z
  let s (i : I) := u i ^ (1 / g)
  let t : ∀ i, C i → ℝ := fun i _ => s i / n i
  change (∀ i y, 0 ≤ t i y) ∧ (∑ i, (∑ y, t i y) ^ g) = 1 ∧
    (∑ i, ∑ y, t i y ^ b) = Z ^ (1 - b / g)
  have hn' (i : I) : 0 < n i := Nat.cast_pos.mpr (hn i)
  have hZ : 0 < Z := Finset.sum_pos
    (fun i _ => Real.rpow_pos_of_pos (hn' i) _) Finset.univ_nonempty
  have hu (i : I) : 0 ≤ u i := div_nonneg (Real.rpow_nonneg (hn' i).le _) hZ.le
  have hs (i : I) : 0 ≤ s i := Real.rpow_nonneg (hu i) _
  have hsum (i : I) : (∑ y, t i y) = s i := by
    simp only [t, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    change n i * (s i / n i) = s i
    rw [← mul_div_assoc, mul_comm (n i), mul_div_cancel_right₀ _ (hn' i).ne']
  have hsg (i : I) : s i ^ g = u i := by
    dsimp only [s]
    rw [← Real.rpow_mul (hu i), one_div_mul_cancel hg.ne', Real.rpow_one]
  refine ⟨fun i _ => div_nonneg (hs i) (hn' i).le, ?_, ?_⟩
  · simp only [hsum, hsg, u, ← Finset.sum_div]
    exact div_self hZ.ne'
  have hexp : 1 - b + h * (b / g) = h := by
    have hh : h * (1 - b / g) = 1 - b := rank_exponent_mul hg hbg
    rw [← hh]
    ring
  have hpoint (i : I) : (∑ y, t i y ^ b) = n i ^ h / Z ^ (b / g) := by
    simp only [t, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    change n i * (s i / n i) ^ b = _
    rw [mul_div_rpow b (hs i) (hn' i)]
    dsimp only [s, u]
    rw [← Real.rpow_mul (hu i), one_div_mul_eq_div,
      Real.div_rpow (Real.rpow_nonneg (hn' i).le _) hZ.le,
      ← mul_div_assoc, ← Real.rpow_mul (hn' i).le, ← Real.rpow_add (hn' i), hexp]
  simp only [hpoint, ← Finset.sum_div]
  change Z / Z ^ (b / g) = Z ^ (1 - b / g)
  rw [Real.rpow_sub hZ, Real.rpow_one]

/-- The specialization `b = a`, `g = a / (1 - a)` for `0 < a < 1/2`. -/
theorem column_bound_half {I : Type*} [Fintype I] {C : I → Type*} [∀ i, Fintype (C i)]
    (a : ℝ) (ha : 0 < a) (ha₂ : a < 1 / 2) (hn : ∀ i, 0 < Fintype.card (C i))
    (t : ∀ i, C i → ℝ) (ht : ∀ i y, 0 ≤ t i y)
    (hbudget : (∑ i, (∑ y, t i y) ^ (a / (1 - a))) ≤ 1) :
    (∑ i, ∑ y, t i y ^ a) ≤ (∑ i, (Fintype.card (C i) : ℝ) ^ ((1 - a) / a)) ^ a := by
  have ha₁ : 0 < 1 - a := by linarith
  have hlt : a < a / (1 - a) := by
    rw [lt_div_iff₀ ha₁]
    nlinarith [sq_pos_of_pos ha]
  have hlt₁ : a / (1 - a) < 1 := (div_lt_one ha₁).mpr (by linarith)
  have hE : 1 - a / (a / (1 - a)) = a := by
    field_simp [ha.ne', ha₁.ne']
    ring
  have hH : (a / (1 - a)) * (1 - a) / (a / (1 - a) - a) = (1 - a) / a := by
    field_simp [ha.ne', ha₁.ne', (sub_pos.mpr hlt).ne']
    ring
  simpa only [hE, hH] using column_bound a (a / (1 - a)) ha hlt hlt₁ hn t ht hbudget

/-- Natural ranks give the columns `Fin (n i)`, with no restriction on how they vary. -/
theorem column_bound_fin {I : Type*} [Fintype I] (n : I → ℕ) (hn : ∀ i, 1 ≤ n i)
    (b g : ℝ) (hb : 0 < b) (hbg : b < g) (hg₁ : g < 1)
    (t : ∀ i, Fin (n i) → ℝ) (ht : ∀ i y, 0 ≤ t i y)
    (hbudget : (∑ i, (∑ y, t i y) ^ g) ≤ 1) :
    (∑ i, ∑ y, t i y ^ b) ≤
      (∑ i, (n i : ℝ) ^ (g * (1 - b) / (g - b))) ^ (1 - b / g) := by
  have hcard (i : I) : 0 < Fintype.card (Fin (n i)) := by
    simpa only [Fintype.card_fin] using (Nat.succ_le_iff.mp (hn i))
  simpa only [Fintype.card_fin] using column_bound b g hb hbg hg₁ hcard t ht hbudget

end PinchingColumns

#print axioms PinchingColumns.column_sums_bound
#print axioms PinchingColumns.column_bound
#print axioms PinchingColumns.column_attainment
#print axioms PinchingColumns.column_bound_half
#print axioms PinchingColumns.column_bound_fin
