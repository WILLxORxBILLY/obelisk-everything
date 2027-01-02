import Terms

/-! Does the initial carrier contain the derived open comparison? -/
set_option autoImplicit false
namespace Recursive
open Term
variable {A : Type} {D : A → A → Bool} {a b c : A}

def Represents (D : A → A → Bool) (a b c : A) :=
  ∀ t, D c t = xor (D a t) (D b t)

theorem rep_iff : Represents D a b c ↔ Same D (atom c) (diff (atom a) (atom b)) :=
  Iff.rfl

theorem inside (s : Sym D) (z : Diag D) (e : D a b = true)
    (h : Represents D a b c) : D c a = true ∧ D c b = true := by
  rw [h,h,z,z,s b a,e]
  exact ⟨rfl,rfl⟩

/-- For each test separately an old endpoint can give the open answer.
The choice of representative depends on the test. -/
theorem separate (s : Sym D) (z : Diag D) (e : D a b = true) (t : A)
    (test : t = a ∨ t = b) :
    ∃ c, (c = a ∨ c = b) ∧ D c t = xor (D a t) (D b t) := by
  rcases test with rfl|rfl
  · refine ⟨b,.inr rfl,?_⟩
    rw [z,s b t,e]; rfl
  · refine ⟨a,.inl rfl,?_⟩
    rw [z,e]; rfl

/-- The extra demand for one old representative over *all* probes
is very strong in the special case of ordinary inequality. -/
def neq [DecidableEq A] (a b : A) : Bool := decide (a ≠ b)

theorem exact_three [DecidableEq A] (ab : a ≠ b) :
    Represents neq a b c ↔ c ≠ a ∧ c ≠ b ∧ ∀ t, t = a ∨ t = b ∨ t = c := by
  constructor
  · intro h
    have pos : neq a b = true := decide_eq_true ab
    have s : Sym (neq (A := A)) := by
      intro u v
      by_cases eq : u = v
      · rw [eq]
      · simp [neq,eq,Ne.symm eq]
    have z : Diag (neq (A := A)) := by intro x; simp [neq]
    obtain ⟨ha,hb⟩ := inside s z pos h
    refine ⟨of_decide_eq_true ha, of_decide_eq_true hb, ?_⟩
    intro t
    by_cases x : t = a
    · exact .inl x
    by_cases y : t = b
    · exact .inr (.inl y)
    right; right
    have at_t := h t
    by_cases v : t = c
    · exact v
    · simp [neq,Ne.symm x,Ne.symm y,Ne.symm v] at at_t
  · rintro ⟨ca,cb,h⟩ t
    rcases h t with e|e|e <;> subst t <;>
      simp [neq,ab,Ne.symm ab,ca,cb,Ne.symm ca,Ne.symm cb]

theorem two_fails : ¬∃ c : Bool, Represents neq false true c := by
  rintro ⟨c,h⟩
  have p := (exact_three (by decide : false ≠ true)).mp h
  cases c
  · exact p.1 rfl
  · exact p.2.1 rfl

theorem three_works : Represents neq (0 : Fin 3) 1 2 :=
  (exact_three (by decide : (0 : Fin 3) ≠ 1)).mpr (by decide)

theorem four_fails : ¬∃ c : Fin 4, Represents neq 0 1 c := by
  rintro ⟨c,h⟩
  have p := (exact_three (by decide : (0 : Fin 4) ≠ 1)).mp h
  clear h
  revert p c
  decide

end Recursive
#print axioms Recursive.rep_iff
#print axioms Recursive.inside
#print axioms Recursive.separate
#print axioms Recursive.exact_three
#print axioms Recursive.two_fails
#print axioms Recursive.three_works
#print axioms Recursive.four_fails
