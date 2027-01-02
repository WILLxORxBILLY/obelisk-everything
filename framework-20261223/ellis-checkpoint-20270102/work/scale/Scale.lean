import Mathlib
/-! # Is the law of the lengths the same on a coarse net as on a fine one? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Scale
/-! ## The register's act -/
section act
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- x turned by y (F18) -/
def turn (y x : V) : V := x + B x y • y
/-- **1. The act closes on every scale.** x, y, c are any things, single places or whole regions. How c reads x turned by y follows from how the three read each other, by the same rule for all. -/
theorem act_closes (x y c : V) : B (turn B y x) c = B x c + B x y * B y c := by
  unfold turn; rw [map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, smul_eq_mul]
end act
/-! ## The store -/
/-- **2. Where nothing is bent, cutting costs nothing.** Cut a link with a gap into parts. The gap is the same on each part, and new links have no gap. Then the store is as before. -/
theorem cut_flat {ι κ : Type*} (s : Finset ι) (t : Finset κ) (part : ι → ℝ) (len : κ → ℝ) (L gap : ℝ) (whole : ∑ i ∈ s, part i = L) : ∑ i ∈ s, part i * gap + ∑ k ∈ t, len k * 0 = L * gap := by
  rw [← Finset.sum_mul, whole]; simp
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
/-- **3. Settle the fine lengths, and the coarse law never disagrees.** S (x, y) is the store of the fine net: x the lengths that the coarse net has too, y the others. Let y = g x be settled: no small change of y costs anything. Then the store S (x, g x), read as a law for x alone, asks of x just what the fine law asks. -/
theorem settled {S : E × F → ℝ} {g : E → F} {x : E} {S' : E × F →L[ℝ] ℝ} {g' : E →L[ℝ] F} (hS : HasFDerivAt S S' (x, g x)) (hg : HasFDerivAt g g' x) (inner : ∀ v, S' (0, v) = 0) :
    HasFDerivAt (fun x => S (x, g x)) (S'.comp (ContinuousLinearMap.inl ℝ E F)) x := by
  have h := hS.comp x ((hasFDerivAt_id x).prod hg)
  have e : S'.comp ((ContinuousLinearMap.id ℝ E).prod g') = S'.comp (ContinuousLinearMap.inl ℝ E F) := by
    ext w; have : ((w, g' w) : E × F) = (w, 0) + (0, g' w) := by simp
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.prod_apply, ContinuousLinearMap.id_apply, ContinuousLinearMap.inl_apply]
    rw [this, map_add, inner, add_zero]
  rw [e] at h; exact h
/-- so the coarse law is content with x just when the fine law is content with x and all the rest -/
theorem same_answers {S' : E × F →L[ℝ] ℝ} (inner : ∀ v, S' (0, v) = 0) : S'.comp (ContinuousLinearMap.inl ℝ E F) = 0 ↔ S' = 0 := by
  constructor
  · intro h; refine ContinuousLinearMap.ext fun p => ?_
    obtain ⟨w, v⟩ := p; have a := congrArg (fun f => f w) h; simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.inl_apply, ContinuousLinearMap.zero_apply] at a
    have : ((w, v) : E × F) = (w, 0) + (0, v) := by simp
    rw [this, map_add, inner, a]; simp
  · intro h; rw [h]; simp
/-! ## Area times gap on two nets round one body -/
/-- how far the number b of `SHELLS.md` is below 1/2; u = a third of (link / distance)² -/
noncomputable def off (u : ℝ) : ℝ := 3 * u / (4 - 3 * u) + u / (2 * (1 - u))
/-- **4. On no net round a body is it nothing.** -/
theorem never (u : ℝ) (h0 : 0 < u) (h1 : u < 1) : 0 < off u := by
  unfold off; have a : 0 < 4 - 3 * u := by linarith
  have b : 0 < 1 - u := by linarith
  positivity
/-- **5. Halve every link, and it falls to less than a quarter.** So area × gap says something else on the fine net than on the coarse one. -/
theorem quarter (u : ℝ) (h0 : 0 < u) (h1 : u < 1) : off (u / 4) < off u / 4 := by
  unfold off
  have a : 0 < 4 - 3 * u := by linarith
  have b : 0 < 1 - u := by linarith
  have c : 0 < 4 - 3 * (u / 4) := by linarith
  have d : 0 < 1 - u / 4 := by linarith
  have p : 3 * (u / 4) / (4 - 3 * (u / 4)) < 3 * u / (4 - 3 * u) / 4 := by
    rw [div_div, div_lt_div_iff₀ c (by positivity)]; nlinarith [mul_pos h0 h0]
  have q : u / 4 / (2 * (1 - u / 4)) < u / (2 * (1 - u)) / 4 := by
    rw [div_div, div_div, div_lt_div_iff₀ (by positivity) (by positivity)]; nlinarith [mul_pos h0 h0]
  linarith
end Scale
#print axioms Scale.act_closes
#print axioms Scale.cut_flat
#print axioms Scale.settled
#print axioms Scale.same_answers
#print axioms Scale.never
#print axioms Scale.quarter
