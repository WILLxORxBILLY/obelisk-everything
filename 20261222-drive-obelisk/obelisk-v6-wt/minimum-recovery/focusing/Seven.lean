import Readout

namespace Focus
noncomputable section

def ray (r : ℝ) : V :=
  ⟨1+r^2+r^4, 2*r, 2*r^2, 1-r^2-r^4⟩

theorem ray_null (r : ℝ) : g (ray r) (ray r) = 0 := by
  unfold g ray
  ring

def same (a b : V) (r : ℝ) := ric a (ray r) (ray r) = ric b (ray r) (ray r)
def seven (a b : V) :=
  same a b 0 ∧ same a b 1 ∧ same a b 2 ∧ same a b 3 ∧
  same a b 4 ∧ same a b 5 ∧ same a b 6

private theorem signs (a b : V) (r : ℝ) (h : same a b r) :
    g a (ray r) = g b (ray r) ∨ g a (ray r) = -g b (ray r) := by
  unfold same at h
  rw [null a _ (ray_null _),null b _ (ray_null _)] at h
  exact sq_eq_sq_iff_eq_or_eq_neg.mp (by linarith)

set_option maxHeartbeats 5000000 in
theorem recover (a b : V) (h : seven a b) : a = b ∨ a = sm (-1) b := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6⟩ := h
  have sig := signs a b
  have r0 := sig _ h0
  have r1 := sig _ h1
  have r2 := sig _ h2
  have r3 := sig _ h3
  have r4 := sig _ h4
  have r5 := sig _ h5
  have r6 := sig _ h6
  clear sig h0 h1 h2 h3 h4 h5 h6
  cases a
  cases b
  norm_num [g,ray,sm,V.mk.injEq] at *
  grind (splits := 30)

theorem restored (a b : V) (h : seven a b) (u v w : V) : R a u v w = R b u v w := by
  rcases recover a b h with h|h
  · rw [h]
  · rw [h,curvature,curvature]
    simp only [B,sm,V.mk.injEq]
    repeat' first | constructor | ring1

end
end Focus
#print axioms Focus.ray_null
#print axioms Focus.recover
#print axioms Focus.restored
