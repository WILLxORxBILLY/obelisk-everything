import Origin

/-! The witnesses of one active profile in the completed comparison algebra.
These are all possible probes, not just the named generators. -/
set_option autoImplicit false
namespace Response.Algebra
open Recursive.Term
variable {W : Type} (B : Algebra W) {d x y : W}

def Sees (d x : W) := B.test d x = true
def Witnesses (d : W) := {x // B.Sees d x}
def entry (d : W) (a : B.Witnesses d) : W := a.val

theorem edge_iff (x y : W) :
    B.test x y = true ↔ B.Sees (B.join x y) x ∧ B.Sees (B.join x y) y := by
  simp [Sees,B.law,B.diag x,B.diag y,B.sym y x]

/-- Every profile is a witness or the difference of two witnesses.
The same witness can be used twice to recover silence. -/
theorem one_or_two (h : B.Active d) (t : W) :
    B.Sees d t ∨ ∃ a b, B.Sees d a ∧ B.Sees d b ∧ t = B.join a b := by
  cases e : B.test d t with
  | true => exact .inl e
  | false =>
    obtain ⟨a,ha⟩ := h
    refine .inr ⟨B.join t a,a,?_,ha,(B.cancel t a).symm⟩
    unfold Sees
    rw [B.second,e,ha]
    rfl

theorem family_generates (h : B.Active d) : B.Generates (B.entry d) := by
  intro t
  rcases B.one_or_two h t with ht | ⟨a,b,ha,hb,rfl⟩
  · exact ⟨atom ⟨t,ht⟩,rfl⟩
  · exact ⟨diff (atom ⟨a,ha⟩) (atom ⟨b,hb⟩),rfl⟩

theorem family_separates (h : B.Active d)
    (same : ∀ t, B.Sees d t → B.test x t = B.test y t) : x = y := by
  apply B.sep
  intro t
  rcases B.one_or_two h t with ht | ⟨a,b,ha,hb,rfl⟩
  · exact same t ht
  · rw [B.second,B.second,same a ha,same b hb]

/-- The all-yes profile on the witness table singles out d. -/
theorem common_iff (h : B.Active d) (a : W) :
    (∀ t, B.Sees d t → B.test a t = true) ↔ a = d := by
  constructor
  · exact fun p => B.family_separates h fun t ht => (p t ht).trans (Eq.symm ht)
  · rintro rfl t ht
    exact ht

theorem mate (hx : B.Sees d x) :
    B.Sees d (B.join x d) ∧ B.test x (B.join x d) = true ∧
    B.join x d ≠ x ∧ B.join x (B.join x d) = d := by
  unfold Sees at hx ⊢
  have e : B.test x (B.join x d) = true := by rw [B.second,B.diag,B.sym x d,hx]; rfl
  refine ⟨by rw [B.second,hx,B.diag]; rfl,e,?_,?_⟩
  · intro eq
    rw [eq,B.diag] at e
    contradiction
  · apply B.sep
    intro t
    rw [B.law,B.law]
    cases B.test x t <;> cases B.test d t <;> rfl

/-- The partner is recognizable using only comparisons among witnesses.
The defining profile d need not be one of the available rows. -/
theorem mate_iff (h : B.Active d) (x y : W) :
    (∀ t, B.Sees d t → B.test y t ≠ B.test x t) ↔ y = B.join x d := by
  constructor
  · intro k
    apply B.family_separates h
    intro t ht
    have ne := k t ht
    unfold Sees at ht
    rw [B.law,ht]
    revert ne
    cases B.test y t <;> cases B.test x t <;> decide
  · rintro rfl t ht
    unfold Sees at ht
    rw [B.law,ht]
    cases B.test x t <;> decide

/-- A possible witness can never be singled out from d alone. -/
theorem no_named_witness (hx : B.Sees d x) :
    ∃ f, B.IsAuto f ∧ f d = d ∧ f x ≠ x ∧
      (∀ t, ¬B.Sees d t → f t = t) ∧ (∀ t, f (f t) = t) := by
  refine ⟨B.flipAt d,B.flip_auto d,by simp [flipAt,B.diag d],?_,?_,B.twice d⟩
  · have moved := (B.mate hx).2.2.1
    unfold Sees at hx
    simpa [flipAt,B.sym x d,hx] using moved
  · intro t ht
    unfold Sees at ht
    simp [flipAt,B.sym t d,ht]

/-- A fixed partition into two roles cannot cover a positive pair
and all its composite comparisons. -/
theorem no_role_partition (h : B.Active d) (c : W → Bool) :
    ∃ a b, B.test a b = true ∧ c a = c b := by
  obtain ⟨x,hx⟩ := h
  obtain ⟨dy,xy,_⟩ := B.mate (d := d) (x := x) hx
  by_cases e : c d = c x
  · exact ⟨d,x,hx,e⟩
  by_cases f : c d = c (B.join x d)
  · exact ⟨d,B.join x d,dy,f⟩
  refine ⟨x,B.join x d,xy,?_⟩
  revert e f
  cases c d <;> cases c x <;> cases c (B.join x d) <;> decide

end Response.Algebra
#print axioms Response.Algebra.edge_iff
#print axioms Response.Algebra.one_or_two
#print axioms Response.Algebra.family_generates
#print axioms Response.Algebra.family_separates
#print axioms Response.Algebra.common_iff
#print axioms Response.Algebra.mate
#print axioms Response.Algebra.mate_iff
#print axioms Response.Algebra.no_named_witness
#print axioms Response.Algebra.no_role_partition
