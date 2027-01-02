import Focus

/-! Test the reach of the invariant four-dimensional family.
Only four null contractions are needed to rule out nonzero curvature at vacuum. -/
namespace Review
open Focus

theorem no_tidal_vacuum (a : V)
    (h : ∀ k : V, g k k = 0 → ric a k k = 0) :
    a = o ∧ ∀ u v w, R a u v w = o := by
  have zero (k : V) (hk : g k k = 0) : g a k = 0 := by
    have he := h k hk
    rw [Focus.null a k hk] at he
    exact sq_eq_zero_iff.mp (by linarith)
  have p := zero ⟨1,1,0,0⟩ (by norm_num [g])
  have m := zero ⟨1,-1,0,0⟩ (by norm_num [g])
  have y := zero ⟨1,0,1,0⟩ (by norm_num [g])
  have z := zero ⟨1,0,0,1⟩ (by norm_num [g])
  have ha : a = o := by
    cases a
    simp [g] at p m y z
    simp only [o,V.mk.injEq]
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  refine ⟨ha, ?_⟩
  intro u v w
  rw [ha, curvature]
  simp [B,sm,o]

end Review
#print axioms Review.no_tidal_vacuum
