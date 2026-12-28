import Reconstruct
import Sectors

/-! The original symmetries and calibration permit a nonlinear detector
response even when reversal exchanges complementary outcomes. -/
namespace Forcing.Reconstruction.Control
noncomputable section
open Pooling

def h (t : ℝ) := 3*t^2 - 2*t^3
def w (u v : V) := n v * h (transition u v / n v)

theorem flips (t : ℝ) : h t + h (1-t) = 1 := by unfold h; ring

private theorem nonneg {t : ℝ} (ht : t ≤ 1) : 0 ≤ h t := by
  have e : h t = t^2 * (3 - 2*t) := by unfold h; ring
  rw [e]
  exact mul_nonneg (sq_nonneg _) (by linarith)

theorem bounded {u : V} (hu : n u = 1) : BoundedWeight (w u) := by
  intro v
  obtain ⟨a,b⟩ := (born_valid hu).1 v
  have c : 0 ≤ n v := a.trans b
  change 0 ≤ w u v ∧ w u v ≤ n v
  rcases c.eq_or_lt with z|p
  · simp [w,← z]
  have t : transition u v / n v ≤ 1 := (div_le_one p).mpr b
  have d := nonneg (show 1 - transition u v / n v ≤ 1 by linarith [div_nonneg a c])
  refine ⟨mul_nonneg c (nonneg t),mul_le_of_le_one_right c ?_⟩
  linarith only [d,flips (transition u v / n v)]

theorem calibrated {u : V} (hu : n u = 1) : Calibrated u (w u) := by
  obtain ⟨_,y,z⟩ := born_valid hu
  exact ⟨bounded hu,by norm_num [w,hu,y,h],by norm_num [w,z,h]⟩

theorem order {u : V} (hu : n u = 1) : OrderTest (w u) := by
  intro F G f g v
  have test := ((born_rule hu).mpr rfl).compare F G f g v
  unfold w
  rw [test]
  simp only [n,f.1 _ _,g.1 _ _]

theorem reciprocal {u v : V} (hu : n u = 1) (hv : n v = 1) : w u v = w v u := by
  have e : transition u v = transition v u := by simp only [transition,dot,K]; ring
  rw [w,w,e,hu,hv]

theorem complement {u : V} (hu : n u = 1) (v : V) :
    w u v + w u (antipode v) = n v := by
  have e : transition u (antipode v) = n v - transition u v := by
    have a : transition u (antipode v) + transition u v = n u * n v := by
      simp only [transition,n,K,dot,antipode]; ring
    rw [hu] at a
    linarith
  unfold w
  rw [(antipode_values v).1,e,← mul_add]
  by_cases z : n v = 0
  · simp [z]
  rw [sub_div,div_self z,flips,mul_one]

private theorem flat {u : V} {Q : V → V} (f : Flat (transition u) Q) :
    Flat (w u) Q := by
  obtain ⟨r,a⟩ := f
  refine ⟨h r,fun v e => ?_⟩
  rw [w,a v e]
  by_cases z : n v = 0
  · simp [z]
  rw [mul_div_cancel_right₀ _ z,mul_comm]

theorem settled {u : V} (hu : n u = 1) : Settled (w u) := by
  have test : DetectorAt u (transition u) := (born_rule hu).mpr rfl
  obtain ⟨a,b,c⟩ := (settled_iff test.bound test.pool).mpr test.compare
  exact ⟨flat a,flat b,flat c⟩

theorem scale_sq (u v : V) (t : ℝ) : w u (scale t v) = t^2 * w u v := by
  have m : n (scale t v) = t^2 * n v := by simp only [scale,n,dot]; ring
  have e : transition u (scale t v) = t^2 * transition u v := by
    simp only [transition,scale,dot]; ring
  unfold w
  rw [m,e,mul_assoc]
  by_cases z : t^2 = 0
  · simp [z]
  rw [mul_div_mul_left _ _ z]

theorem on_exchanges (u v : V) : w (X u) (X v) = w u v ∧ w (Z u) (Z v) = w u v := by
  have a : n (X v) = n v := by simp only [n,X,dot]; ring
  have b : n (Z v) = n v := by simp only [n,Z,dot]; ring
  have c : transition (X u) (X v) = transition u v := by simp only [transition,K,X,dot]; ring
  have d : transition (Z u) (Z v) = transition u v := by simp only [transition,K,Z,dot]; ring
  simp [w,a,b,c,d]

theorem fails : ¬ Parallelogram (w e₁) := by
  intro pool
  have e := pool e₁ ⟨0,2,0,0⟩
  norm_num [w,plus,minus,n,dot,transition,h,K,e₁] at e

theorem fails_shift :
    ∃ x y, w e₁ (plus x y) + w e₁ (minus x y) ≠
      w e₁ (plus x (K y)) + w e₁ (minus x (K y)) := by
  refine ⟨⟨1,1,0,0⟩,e₁,?_⟩
  norm_num [w,plus,minus,n,dot,transition,h,K,e₁]

theorem countermodel :
    Calibrated e₁ (w e₁) ∧ OrderTest (w e₁) ∧ Settled (w e₁) ∧ Six (w e₁) ∧
    (∀ v, w e₁ v + w e₁ (antipode v) = n v) ∧ ¬ Parallelogram (w e₁) := by
  have u : n e₁ = 1 := by norm_num [n,dot,e₁]
  exact ⟨calibrated u,order u,settled u,six_of_settled (settled u),complement u,fails⟩

end
end Forcing.Reconstruction.Control
#print axioms Forcing.Reconstruction.Control.countermodel
#print axioms Forcing.Reconstruction.Control.scale_sq
#print axioms Forcing.Reconstruction.Control.reciprocal
#print axioms Forcing.Reconstruction.Control.on_exchanges
#print axioms Forcing.Reconstruction.Control.fails_shift
