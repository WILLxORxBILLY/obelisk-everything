import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Prod

/-! Suspension closure implies a common register, even if only a single
    memory value was originally present at each machine state. -/
set_option autoImplicit false
namespace ObeliskInterrupt
open Function
variable {S M A : Type} (R : S → M → Prop)
    (turn : A → S → S) (actor : S × M → A) (update : S × M → M)
def tick (z : S × M) := (turn (actor z) z.1,update z)
def Closed := ∀ s m, R s m → ∀ a, R (turn a s) m

theorem transport (invol : ∀ a, Involutive (turn a)) (closed : Closed R turn)
    (z : S × M) (n : ℕ) (m : M) :
    R ((tick turn actor update)^[n] z).1 m ↔ R z.1 m := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply']
    let t := (tick turn actor update)^[n] z
    change R (turn (actor t) t.1) m ↔ R z.1 m
    rw [← ih]
    constructor
    · intro h
      have hh := closed _ m h (actor t)
      rw [invol (actor t) t.1] at hh
      exact hh
    · intro h
      exact closed _ _ h (actor t)

theorem product (invol : ∀ a, Involutive (turn a)) (closed : Closed R turn)
    (e : S) (target : ∀ z : S × M, R z.1 z.2 → ∃ n : ℕ,
      ((tick turn actor update)^[n] z).1 = e)
    (s : S) (m : M) : R s m ↔ (∃ b, R s b) ∧ (∃ x, R x m) := by
  have eq (x : S) (b : M) (r : R x b) : R e m ↔ R x m := by
    obtain ⟨n,hit⟩ := target (x,b) r
    have h := transport R turn actor update invol closed (x,b) n m
    rw [hit] at h
    exact h
  constructor
  · intro h
    exact ⟨⟨_,h⟩,_,h⟩
  · rintro ⟨⟨b,r⟩,x,h⟩
    exact (eq s b r).mp ((eq x m h).mpr h)

/-- At least two distinct incident actors per flat, given a differing
    entrance and exit. Distinct flats cannot reuse an actor. -/
theorem actors {F : Type} [Fintype F] [Fintype A] (flat : A → F)
    (enter leave : F → A) (ein : ∀ i, flat (enter i) = i)
    (eout : ∀ i, flat (leave i) = i) (distinct : ∀ i, enter i ≠ leave i) :
    Fintype.card F * 2 ≤ Fintype.card A := by
  let put : F × Bool → A := fun x => if x.2 then enter x.1 else leave x.1
  have e (p : F × Bool) : flat (put p) = p.1 := by
    unfold put
    split <;> simp [ein,eout]
  have inj : Injective put := by
    rintro ⟨i,b⟩ ⟨j,c⟩ h
    have eq : i=j := (e (i,b)).symm.trans ((congrArg flat h).trans (e (j,c)))
    subst j
    cases b <;> cases c <;> simp_all [put,Ne.symm (distinct i)]
  simpa [Fintype.card_prod] using Fintype.card_le_of_injective _ inj

/-- A repeated single incident exchange would duplicate the curved state. -/
theorem no_bounce (invol : ∀ a, Involutive (turn a)) (a b : A) (s : S)
    (fresh : turn b (turn a s) ≠ s) : a ≠ b := by
  rintro rfl
  exact fresh (invol a s)

#print axioms transport
#print axioms product
#print axioms actors
#print axioms no_bounce
end ObeliskInterrupt
