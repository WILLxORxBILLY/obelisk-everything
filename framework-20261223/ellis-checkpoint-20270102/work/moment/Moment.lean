import Mathlib
/-! # What does the news do when the links are cut? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
A cut makes more lengths out of fewer. What a law with m conditions says about n numbers. -/
open Real MeasureTheory
namespace Moment
/-- **1. The law leaves numbers open.** m conditions on n numbers leave at least n - m of them open. -/
theorem open_numbers (n m : ℕ) (law : (Fin n → ℝ) →ₗ[ℝ] (Fin m → ℝ)) : n - m ≤ Module.finrank ℝ (LinearMap.ker law) := by
  have h := LinearMap.finrank_range_add_finrank_ker law
  have r : Module.finrank ℝ (LinearMap.range law) ≤ m := by simpa using Submodule.finrank_le (LinearMap.range law)
  rw [Module.finrank_fin_fun] at h; omega
/-- The case that the program finds: 216 numbers after the cut, 112 conditions. 104 stay open, two for each of the 52 new places. -/
theorem two_each (law : (Fin 216 → ℝ) →ₗ[ℝ] (Fin 112 → ℝ)) : 2 * 52 ≤ Module.finrank ℝ (LinearMap.ker law) := open_numbers 216 112 law
/-- **2. There is no way back for most news.** If coarse news has fewer numbers than fine news, then some fine news comes from no coarse news. -/
theorem no_way_back (m n : ℕ) (h : m < n) (f : (Fin m → ℝ) →ₗ[ℝ] (Fin n → ℝ)) : ∃ y, ∀ x, f x ≠ y := by
  by_contra c; push_neg at c
  have s : LinearMap.range f = ⊤ := LinearMap.range_eq_top.mpr c
  have r := LinearMap.finrank_range_le f
  rw [s, finrank_top, Module.finrank_fin_fun, Module.finrank_fin_fun] at r; omega
/-- **3. If least energy chooses, it chooses one.** Two choices that are both as small as any, and whose middle is allowed too, are the same. -/
theorem least_is_one {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (K : Set E) (mid : ∀ x ∈ K, ∀ y ∈ K, (1 / 2 : ℝ) • (x + y) ∈ K) (x y : E) (hx : x ∈ K) (hy : y ∈ K) (lx : ∀ z ∈ K, ‖x‖ ≤ ‖z‖) (ly : ∀ z ∈ K, ‖y‖ ≤ ‖z‖) : x = y := by
  have e : ‖x‖ = ‖y‖ := le_antisymm (lx y hy) (ly x hx)
  have m := lx _ (mid x hx y hy); rw [norm_smul] at m; norm_num at m
  have p := parallelogram_law_with_norm ℝ x y
  have h0 : ‖x - y‖ * ‖x - y‖ ≤ 0 := by nlinarith [norm_nonneg x, norm_nonneg (x + y)]
  have : ‖x - y‖ = 0 := by nlinarith [norm_nonneg (x - y)]
  exact sub_eq_zero.mp (norm_eq_zero.mp this)
/-- **3b. No open number is free of charge.** If each wave has a beat greater than nothing, then only stillness has no energy. So no open number is a mere move of places. -/
theorem no_free_move (n : ℕ) (beat a : Fin n → ℝ) (h : ∀ i, 0 < beat i) (e : ∑ i, beat i * a i ^ 2 = 0) : ∀ i, a i = 0 := by
  intro i
  have z := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => mul_nonneg (h i).le (sq_nonneg (a i)))).mp e i (Finset.mem_univ i)
  exact pow_eq_zero_iff (two_ne_zero) |>.mp ((mul_eq_zero.mp z).resolve_left (h i).ne')
/-- **4. All later cuts together cost little more than the first.** After each cut the wave is three times as many links long. If a cut costs c / links², all of them cost 9/8 of the first. -/
theorem all_cuts (c l : ℝ) : HasSum (fun n : ℕ => c / (l * 3 ^ n) ^ 2) (9 / 8 * (c / l ^ 2)) := by
  have g := (hasSum_geometric_of_lt_one (r := (1 / 9 : ℝ)) (by norm_num) (by norm_num)).mul_left (c / l ^ 2)
  have e : (fun n : ℕ => c / (l * 3 ^ n) ^ 2) = fun n : ℕ => c / l ^ 2 * (1 / 9 : ℝ) ^ n := by
    funext n; rw [mul_pow, ← pow_mul, mul_comm n 2, pow_mul, one_div, inv_pow]; norm_num; rw [div_mul_eq_div_div, div_eq_mul_inv]
  rw [e]; convert g using 1; norm_num; ring
/-- **5. With acts of a size, an open number has no value that is more likely than another.** Each value comes with a turn e^(iS), and that has size 1. -/
theorem evenly (S : ℝ → ℝ) (q : ℝ) : ‖Complex.exp (S q * Complex.I)‖ = 1 := Complex.norm_exp_ofReal_mul_I (S q)
/-- **6. Then its mean square has no bound,** and the energy goes with that. -/
theorem no_bound (M : ℝ) : ∃ L > 0, M < (1 / (2 * L)) * ∫ q in (-L)..L, q ^ 2 := by
  refine ⟨|M| * 3 + 3, by positivity, ?_⟩
  rw [integral_pow]; have h : (0 : ℝ) < |M| * 3 + 3 := by positivity
  have e : (1 / (2 * (|M| * 3 + 3))) * (((|M| * 3 + 3) ^ (2 + 1) - (-(|M| * 3 + 3)) ^ (2 + 1)) / ((2 : ℕ) + 1)) = (|M| * 3 + 3) ^ 2 / 3 := by field_simp; ring
  rw [e]; nlinarith [abs_nonneg M, le_abs_self M]
/-- 7. A new place on an old link has the bend e of that link on both sides of it. The law asks that the bends round a place, each times its length, add up to nothing. Told by the old places alone, that holds only if there is no bend. -/
theorem told_fails (b e : ℝ) (hb : 0 < b) : b * e + b * e = 0 ↔ e = 0 := by
  constructor
  · intro h; have : b * e = 0 := by linarith
    exact (mul_eq_zero.mp this).resolve_left hb.ne'
  · rintro rfl; ring
end Moment
#print axioms Moment.open_numbers
#print axioms Moment.two_each
#print axioms Moment.no_way_back
#print axioms Moment.least_is_one
#print axioms Moment.no_free_move
#print axioms Moment.all_cuts
#print axioms Moment.evenly
#print axioms Moment.no_bound
#print axioms Moment.told_fails
