import Reconstruct

/-! Every real Hermitian score is an affine rescaling of a transition
on unit preparations. The two extrema are attained at opposite inputs.
The scalar case is included and has no preferred direction. -/
namespace Forcing.Reconstruction
noncomputable section

private theorem radial_direction (a b c : ℝ) :
    ∃ (d : ℝ) (u : V), 0 ≤ d ∧ n u = 1 ∧ d*rx u = a ∧ d*ry u = b ∧ d*rz u = c := by
  let d := Real.sqrt (a^2+b^2+c^2)
  have hd : d^2 = a^2+b^2+c^2 := Real.sq_sqrt (by positivity)
  have dn : 0 ≤ d := Real.sqrt_nonneg _
  by_cases z : d = 0
  · rw [z] at hd
    have ha : a = 0 := by nlinarith [sq_nonneg b,sq_nonneg c]
    have hb : b = 0 := by nlinarith [sq_nonneg a,sq_nonneg c]
    have hc : c = 0 := by nlinarith [sq_nonneg a,sq_nonneg b]
    exact ⟨0,e₁,by norm_num [ha,hb,hc,n,dot,e₁]⟩
  have sphere_eq : (a/d)^2+(b/d)^2+(c/d)^2 = 1 := by
    rw [div_pow,div_pow,div_pow,← add_div,← add_div,← hd,div_self (pow_ne_zero 2 z)]
  obtain ⟨u,hu,hx,hy,hz⟩ := sphere_onto _ _ _ sphere_eq
  refine ⟨d,u,dn,hu,?_,?_,?_⟩
  · rw [hx,mul_div_cancel₀ _ z]
  · rw [hy,mul_div_cancel₀ _ z]
  · rw [hz,mul_div_cancel₀ _ z]

theorem spectral_range (p q x y : ℝ) :
    ∃ (m M : ℝ) (u : V), m ≤ M ∧ n u = 1 ∧
      (∀ v, score (obs p q x y) v = m*n v + (M-m)*transition u v) ∧
      (∀ v, n v = 1 → m ≤ score (obs p q x y) v ∧ score (obs p q x y) v ≤ M) ∧
      score (obs p q x y) u = M ∧ score (obs p q x y) (antipode u) = m := by
  obtain ⟨d,u,dn,hu,hx,hy,hz⟩ := radial_direction (2*x) (2*y) (p-q)
  let m := (p+q-d)/2
  let M := (p+q+d)/2
  have span : M-m = d := by unfold m M; ring
  have form (v : V) : score (obs p q x y) v = m*n v + (M-m)*transition u v := by
    have expansion : 2*score (obs p q x y) v =
        (p+q)*n v + 2*x*rx v + 2*y*ry v + (p-q)*rz v := by
      simp only [score,obs,n,rx,ry,rz,X,Y,Z,dot]; ring
    have k := congrArg (fun t : ℝ => d*t) (overlap u v)
    change d*(2*transition u v) = d*(n u*n v + rx u*rx v + ry u*ry v + rz u*rz v) at k
    rw [hu,one_mul,mul_add,mul_add,mul_add,← mul_assoc d (rx u),
      ← mul_assoc d (ry u),← mul_assoc d (rz u),hx,hy,hz] at k
    rw [span]
    unfold m
    linarith only [expansion,k]
  obtain ⟨bd,hi,lo⟩ := born_valid hu
  refine ⟨m,M,u,by linarith only [span,dn],hu,form,?_,?_,?_⟩
  · intro v hv
    obtain ⟨a,b⟩ := bd v
    rw [hv] at b
    rw [form,hv,mul_one,span]
    constructor
    · exact le_add_of_nonneg_right (mul_nonneg dn a)
    · linarith only [span,mul_le_of_le_one_right dn b]
  · rw [form,hu,hi]; ring
  · rw [form,(antipode_values u).1,hu,lo]; ring

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.spectral_range
