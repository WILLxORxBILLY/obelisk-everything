import Root

/-! The comparison of two residuals is the parity of the positive
perfect matchings on the chosen four names. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W A : Type} (B : Algebra W) {d p : W} {i : A → W}

def matching (d p x y : W) :=
  B.test x y ^^ ((B.test x d && B.test p y) ^^ (B.test x p && B.test d y))

private theorem by_names (h : B.Generates i) {x y : W}
    (k : ∀ a, B.test x (i a) = B.test y (i a)) : x = y := by
  apply B.sep
  intro w
  obtain ⟨s,rfl⟩ := h w
  induction s with
  | atom a => exact k a
  | diff s t hs ht => simp only [value,B.second,hs,ht]

private theorem in_cell (h : B.Generates i) (x : W)
    (m : ∀ b, B.matching d p x (i b) = false) : B.Cell d p x := by
  have e (b) : B.test x (i b) =
      ((B.test x d && B.test p (i b)) ^^ (B.test x p && B.test d (i b))) :=
    by simpa [matching] using m b
  cases f : B.test x d <;> cases g : B.test x p
  · left
    apply B.by_names h
    intro b
    simpa [f,g,B.law] using e b
  · right; left
    apply B.by_names h
    intro b
    simpa [f,g] using e b
  · right; right; left
    apply B.by_names h
    intro b
    simpa [f,g] using e b
  · right; right; right
    apply B.by_names h
    intro b
    simpa [f,g,B.law] using e b

theorem four_names (h : B.Generates i) (e : B.Sees d p) :
    (∃ a b, B.matching d p (i a) (i b) = true) ↔ ¬B.Requires d p := by
  constructor
  · rintro ⟨a,b,m⟩ k
    have u := (B.requires_iff e).mp k (i a)
    have dp : B.test d p = true := e
    have pd := (B.sym p d).trans dp
    rcases u with u|u|u|u <;> rw [u] at m <;>
      simp [matching,B.law,B.diag p,B.diag d,dp,pd] at m
  · intro ne
    apply Classical.byContradiction
    intro none
    have all (a) : B.Cell d p (i a) :=
      B.in_cell h (i a) (fun b => Bool.eq_false_iff.mpr fun m => none ⟨a,b,m⟩)
    apply ne
    apply (B.requires_iff e).mpr
    intro w
    obtain ⟨s,rfl⟩ := h w
    induction s with
    | atom a => exact all a
    | diff s t hs ht => exact (B.cell_internal e).1 _ _ hs ht

theorem root_from_table (h : B.Generates i) (e : B.Sees d p) :
    B.RootOn d ↔ ∃ a b, B.matching d p (i a) (i b) = true :=
  (B.root_iff e).trans (B.four_names h e).symm

end Response.Algebra
#print axioms Response.Algebra.four_names
#print axioms Response.Algebra.root_from_table
