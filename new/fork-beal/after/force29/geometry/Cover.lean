import Std
namespace Repair29
variable {V : Type}
def hits (p : V → Bool) : List V → Nat
 | [] => 0
 | x::xs => (if p x then 1 else 0) + hits p xs

theorem dominates (p r : V → Bool) (h : ∀ x, p x → r x) (xs : List V) :
    hits p xs ≤ hits r xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    simp only [hits]
    have hh := h x
    cases hx : p x <;> cases hy : r x <;> simp_all <;> omega

theorem distance (p r : V → Bool) (h : ∀ x, p x → r x)
    (xs : List V) (d : Nat) (hd : d ≤ hits p xs) : d ≤ hits r xs :=
  Nat.le_trans hd (dominates p r h xs)

-- For each candidate column, any excess dual load over price must be paid
-- only once when a position can appear at most once.
def bill : List (Nat × Nat × Bool) → Nat
 | [] => 0
 | (_,c,y)::xs => (if y then c else 0) + bill xs
def load : List (Nat × Nat × Bool) → Nat
 | [] => 0
 | (w,_,y)::xs => (if y then w else 0) + load xs
def slack : List (Nat × Nat × Bool) → Nat
 | [] => 0
 | (w,c,_)::xs => (w-c) + slack xs

theorem clip (xs : List (Nat × Nat × Bool)) :
    load xs ≤ bill xs + slack xs := by
  induction xs with
  | nil => simp [load,bill,slack]
  | cons a xs ih =>
    obtain ⟨w,c,y⟩ := a
    cases y <;> simp [load,bill,slack] <;> omega

theorem paid (xs : List (Nat × Nat × Bool)) (due : Nat)
    (h : due ≤ load xs) : due - slack xs ≤ bill xs := by
  have := clip xs
  omega
end Repair29
#print axioms Repair29.distance
#print axioms Repair29.clip
#print axioms Repair29.paid
