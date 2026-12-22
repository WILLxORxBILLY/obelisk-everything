import Cells
import Origin

/-! Distinguishability by a probe versus direct positive comparison.
The two coincide for active profiles precisely in one comparison cell. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)

def ActiveFixed : Prop :=
  ∀ a b, B.Active a → B.Active b →
    (B.test a b = true ↔ ∃ t, B.Active t ∧ B.test a t ≠ B.test b t)

def FullFixed : Prop :=
  ∀ a b, B.test a b = true ↔ ∃ t, B.test a t ≠ B.test b t

/-- A separating probe is necessarily active. -/
theorem active_probe_iff (a b : W) :
    (∃ t, B.Active t ∧ B.test a t ≠ B.test b t) ↔ a ≠ b := by
  constructor
  · rintro ⟨_,_,ne⟩ rfl
    exact ne rfl
  · intro ne
    apply Classical.byContradiction
    intro no
    apply ne
    apply B.sep
    intro t
    by_cases h : B.Active t
    · exact Classical.byContradiction fun diff => no ⟨t,h,diff⟩
    · have off (x : W) : B.test x t = false := by
        rw [B.sym]
        exact Bool.eq_false_iff.mpr fun hit => h ⟨x,hit⟩
      exact (off a).trans (off b).symm

private theorem silent_zero (d : W) : ¬B.Active (B.join d d) := by
  rintro ⟨t,hit⟩
  simp [B.law] at hit

/-- The silent profile is distinguishable from an active profile
even though the two never compare positively. -/
theorem full_not_fixed (live : ∃ d, B.Active d) : ¬B.FullFixed := by
  rintro fixed
  obtain ⟨d,t,h⟩ := live
  have diff : B.test (B.join d d) t ≠ B.test d t := by simp [B.law,h]
  exact B.silent_zero d ⟨d,(fixed _ _).mpr ⟨t,diff⟩⟩

/-- An outside profile would have to detect the three members d, x, x+d.
The last answer is the disagreement of the first two. -/
theorem active_fixed_iff_cell (live : ∃ d, B.Active d) :
    B.ActiveFixed ↔ ∃ d x, B.test d x = true ∧ ∀ t, B.Cell d x t := by
  constructor
  · intro fixed
    obtain ⟨d,x,h⟩ := live
    refine ⟨d,x,h,?_⟩
    intro t
    apply Classical.byContradiction
    intro out
    have ht : B.Active t := by
      apply Classical.byContradiction
      intro off
      exact out (.inl (B.same_silent off (B.silent_zero d)))
    have sees (v : W) (hv : B.Active v) (m : B.Cell d x v) : B.test v t = true := by
      apply (fixed v t hv ht).mpr
      apply (B.active_probe_iff v t).mpr
      intro e
      exact out (e ▸ m)
    have dt := sees d ⟨x,h⟩ (.inr (.inl rfl))
    have xt := sees x ⟨d,(B.sym _ _).trans h⟩ (.inr (.inr (.inl rfl)))
    have edge := (B.mate (d := d) (x := x) h).2.1
    have yt := sees (B.join x d) ⟨x,(B.sym _ _).trans edge⟩ (.inr (.inr (.inr rfl)))
    rw [B.law,xt,dt] at yt
    contradiction
  · rintro ⟨d,x,h,all⟩ a b ha hb
    rw [B.active_probe_iff]
    constructor
    · rintro e rfl
      rw [B.diag] at e
      contradiction
    · intro ne
      have three (t : W) (ht : B.Active t) :
          t = d ∨ t = x ∨ t = B.join x d := by
        rcases all t with e|other
        · exact False.elim (B.silent_zero d (e ▸ ht))
        · exact other
      obtain ⟨dy,xy,_⟩ := B.mate (d := d) (x := x) h
      unfold Sees at dy
      rcases three a ha with ea|ea|ea <;>
        rcases three b hb with eb|eb|eb <;>
        rw [ea,eb] at ne ⊢ <;>
        first | exact False.elim (ne rfl) | exact h | exact dy | exact xy |
                exact (B.sym _ _).trans h | exact (B.sym _ _).trans dy |
                exact (B.sym _ _).trans xy

end Response.Algebra
#print axioms Response.Algebra.active_probe_iff
#print axioms Response.Algebra.full_not_fixed
#print axioms Response.Algebra.active_fixed_iff_cell
