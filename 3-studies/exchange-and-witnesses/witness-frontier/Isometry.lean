import Gates

/-! On the actual witness set the representative Y preserves every
raw comparison. This does not assert that every isometry is executable. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {d c a b t s : W}

theorem diagonal_preserves (hc : B.test d c = false)
    (ht : B.Sees d t) (hs : B.Sees d s) :
    B.test (B.step d c c t) (B.step d c c s) = B.test t s := by
  have hp := B.step_closed hc c hs
  unfold Sees at ht hp
  rw [B.step_read,hp,B.sym t,B.sym c,B.step_read,B.step_read,B.diag c,hc,ht,B.sym s t,B.sym c t]
  generalize B.test t c = u
  generalize B.test s c = v
  generalize B.test t s = k
  revert u v k
  decide +kernel

/-- The only ambiguity for an isometry with the prescribed effect on
partner classes is a global partner reversal. -/
theorem lift_unique (hc : B.test d c = false) (hd : B.Active d) (f : W → W)
    (shift : ∀ z, B.Sees d z → f z = B.join z c ∨ f z = B.join (B.join z c) d)
    (iso : ∀ z w, B.Sees d z → B.Sees d w → B.test (f z) (f w) = B.test z w) :
    (∀ z, B.Sees d z → f z = B.step d c c z) ∨
    (∀ z, B.Sees d z → f z = B.join (B.step d c c z) d) := by
  obtain ⟨p,hp⟩ := hd
  have options (z) (hz : B.Sees d z) :
      f z = B.step d c c z ∨ f z = B.join (B.step d c c z) d := by
    cases e : B.test z c
    · simpa [step,e] using shift z hz
    · simpa [step,e,B.cancel] using Or.symm (shift z hz)
  have no_mixed (z w) (hz : B.Sees d z) (hw : B.Sees d w)
      (u : f z = B.step d c c z) (v : f w = B.join (B.step d c c w) d) : False := by
    have r := iso w z hw hz
    rw [v,u,B.law,B.diagonal_preserves hc hw hz,show B.test d (B.step d c c z) = true
      from B.step_closed hc c hz] at r
    cases a : B.test w z <;> rw [a] at r <;> contradiction
  rcases options p hp with h|h
  · exact Or.inl (fun z hz => (options z hz).resolve_right (no_mixed p z hp hz h))
  · exact Or.inr (fun z hz => (options z hz).resolve_left (fun u => no_mixed z p hz hp u h))

theorem profile_axis (ha : B.test d a = false) (hb : B.test d b = false)
    (ab : B.test a b = true) (ht : B.Sees d t) (hs : B.Sees d s) :
    let Y := B.step d (B.join a b) (B.join a b)
    Y (Y t) = t ∧ B.test (Y t) (Y s) = B.test t s ∧
    Y (B.join t a) = B.join (B.join (Y t) a) d ∧
    Y (B.shear d b t) = B.join (B.shear d b (Y t)) d := by
  have hc : B.test d (B.join a b) = false := by rw [B.second,ha,hb]; rfl
  have h := B.third_axis ha hb ab t
  exact ⟨h.1,B.diagonal_preserves hc ht hs,h.2⟩

end Response.Algebra
#print axioms Response.Algebra.diagonal_preserves
#print axioms Response.Algebra.lift_unique
#print axioms Response.Algebra.profile_axis
