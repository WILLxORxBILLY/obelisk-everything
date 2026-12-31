import Std
namespace Prefix
variable {X Q : Type}

-- A path may have been chosen adaptively. Agreement with its realized
-- question / answer list is all that matters for following the same path.
def follows (answer : Q → X → Bool) (x : X) (path : List (Q × Bool)) : Prop :=
  ∀ z ∈ path, answer z.1 x = z.2

theorem forced (answer : Q → X → Bool) (valid : X) (falseRows : List X)
    (cap : Nat) (bound : ∀ q, (falseRows.filter (fun x => answer q x != answer q valid)).length ≤ cap)
    (path : List (Q × Bool)) (test : X → Bool)
    (kept : ∀ x, test x = true → follows answer x path)
    (large : cap < (falseRows.filter test).length) :
    follows answer valid path := by
  intro z hz
  apply Classical.byContradiction
  intro ne
  have aux (l : List X) :
      (l.filter test).length ≤ (l.filter (fun x => answer z.1 x != answer z.1 valid)).length := by
    induction l with
    | nil => exact Nat.le_refl 0
    | cons x xs ih =>
      cases h : test x with
      | false =>
        cases t : answer z.1 x != answer z.1 valid <;>
          simp [List.filter, h, t] <;> omega
      | true =>
        have u : (answer z.1 x != answer z.1 valid) = true := by
          rw [kept x h z hz]
          simp [Ne.symm ne]
        simp [List.filter, h, u, ih]
  exact Nat.not_lt.mpr (Nat.le_trans (aux falseRows) (bound z.1)) large

theorem collision (counts : List Nat) (k : Nat)
    (small : ∀ x ∈ counts, x ≤ k) :
    (counts.map (fun a => a*a)).sum ≤ counts.sum*k := by
  induction counts with
  | nil => simp
  | cons a as ih =>
    have o := Nat.mul_le_mul_left a (small a (by simp))
    have p := ih (by intro x hx; exact small x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    exact Nat.add_le_add o p

#print axioms forced
#print axioms collision
end Prefix
