import Feed
open Module LinearMap Filter Topology ConfinementClock ConfinementClock.Device
open scoped InnerProductSpace ComplexConjugate
noncomputable section
namespace Motion
lemma drift (z : Phase) : ∃ w : ℕ → Phase, Tendsto (fun n => (w n).val) atTop (𝓝 z.val) ∧
    ∀ n, conj z.val * (w n).val - 1 ≠ 0 := by
  let t (n : ℕ) : ℝ := 1 / (n+1:ℝ)
  have tp (n) : 0 < t n := by unfold t; positivity
  have tl : Tendsto t atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let a (n) := (1:ℂ) + (t n:ℂ) * Complex.I
  have an (n) : a n ≠ 0 := by
    intro h
    have e := congrArg Complex.re h
    simp [a] at e
  have bn (n) : conj (a n) ≠ 0 := (map_ne_zero _).mpr (an n)
  have neq (n) : a n ≠ conj (a n) := by
    intro h
    have e := congrArg Complex.im h
    simp [a] at e
    linarith [tp n]
  have one (n) : conj (z.val * (a n / conj (a n))) * (z.val * (a n / conj (a n))) = 1 := by
    rw [map_mul,map_div₀,starRingEnd_self_apply,mul_mul_mul_comm,z.property,one_mul]
    rw [← inv_div (a n) (conj (a n)),inv_mul_cancel₀ (div_ne_zero (an n) (bn n))]
  refine ⟨fun n => ⟨_,one n⟩,?_,?_⟩
  · have al : Tendsto a atTop (𝓝 1) := by
      simpa using (tendsto_const_nhds (x := (1:ℂ))).add ((Complex.continuous_ofReal.continuousAt.tendsto.comp tl).mul_const Complex.I)
    have bl := (continuous_star.continuousAt.tendsto.comp al)
    change Tendsto (fun n => z.val * (a n / conj (a n))) atTop _
    have b : Tendsto (fun n => conj (a n)) atTop (𝓝 1) := by
      rw [star_one] at bl;exact bl
    simpa using (al.div b one_ne_zero).const_mul z.val
  · intro n
    change conj z.val * (z.val * (a n / conj (a n))) - 1 ≠ 0
    rw [← mul_assoc,z.property,one_mul]
    exact sub_ne_zero.mpr (fun e => neq n ((div_eq_one_iff_eq (bn n)).mp e))
#print axioms drift
