import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Exact black-box testing of a preservation claim and a finite bound for
    deletion protection. The query is hidden, the record and sample are known. -/
set_option autoImplicit false
namespace TestAudit
variable {U : Type} {B : Type}

def safe (R : U → B) (q : U → Bool) : Prop :=
  ∀ x y, R x = R y → q x = q y

def decides (R : U → B) (seen : U → Prop) : Prop :=
  ∀ f g : U → Bool, (∀ x, seen x → f x = g x) → (safe R f ↔ safe R g)

theorem support (R : U → B) (seen : U → Prop) :
    decides R seen ↔ ∀ x y, R x = R y → x ≠ y → seen x := by
  classical
  constructor
  · intro ok x y r ne
    by_contra miss
    let e := fun z : U => decide (z=x)
    have h : safe R e := (ok (fun _ => false) e (by
      intro z hz
      have zn : z ≠ x := by rintro rfl; exact miss hz
      simp [e,zn])).mp (by intro i j _; rfl)
    have contra := h x y r
    simp [e,Ne.symm ne] at contra
  · intro cover f g eq
    have go : ∀ a b : U → Bool, (∀ x, seen x → a x = b x) → safe R a → safe R b := by
      intro a b h holds x y r
      by_cases e : x=y
      · rw [e]
      · rw [← h x (cover x y r e),← h y (cover y x r.symm (Ne.symm e)),holds x y r]
    exact ⟨go f g eq,go g f (fun z hz => (eq z hz).symm)⟩

open Finset
variable [Fintype U]

/-- For each raw word the deletion price cannot exceed the number of its rows.
    The lower bounds furnished by an undominated test exhaust all available rows. -/
theorem all_tight (haveRows needRows price : U → ℕ)
    (total : ∑ u, haveRows u = ∑ u, needRows u)
    (upper : ∀ u, price u ≤ haveRows u) (lower : ∀ u, needRows u ≤ price u) :
    ∀ u, haveRows u = needRows u := by
  intro u
  have le (i : U) := Nat.le_trans (lower i) (upper i)
  by_contra ne
  have bad : (∑ i, needRows i) < ∑ i, haveRows i :=
    sum_lt_sum (fun i _ => le i) ⟨u,mem_univ _,lt_of_le_of_ne (le u) (Ne.symm ne)⟩
  exact (lt_irrefl _) (total ▸ bad : (∑ i, needRows i) < ∑ i, needRows i)

#print axioms support
#print axioms all_tight
end TestAudit
