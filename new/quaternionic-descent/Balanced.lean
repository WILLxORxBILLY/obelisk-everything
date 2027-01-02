import Std
/-! Real fourth-root filter and the finite communication bound.
A member of Fin 3 encodes route difference minus one, zero, or one
by indices 0,1,2. Displacements are invariant under the shift. -/
namespace Balanced

def rot (i : Nat) : Int × Int :=
  match i % 4 with
  | 0 => (1,0)
  | 1 => (0,1)
  | 2 => (-1,0)
  | _ => (0,-1)

def phase (a b : Fin 3) : Int × Int :=
  ([0,1,2,3] : List Nat).foldl (fun s m =>
    let t := rot (m * (a.val + 4 - b.val))
    (s.1+t.1,s.2+t.2)) (0,0)

theorem filter : ∀ a b : Fin 3, phase a b = if a=b then (4,0) else (0,0) := by
  decide

def live (last : Fin 3) : List (Fin 3) → Prop
| [] => True
| x::xs => phase last x ≠ (0,0) ∧ live x xs

theorem arbitraryLength (d : Fin 3) (xs : List (Fin 3)) :
    live d xs ↔ ∀ x ∈ xs, x = d := by
  induction xs generalizing d with
  | nil => simp [live]
  | cons x xs ih =>
    rw [live, filter, ih]
    by_cases h : d=x
    · subst d
      simp
    · simp [h, Ne.symm h]

-- Given per-arm Bessel budgets, no-response can spend them only once.
-- We use integer units of mass to avoid an external analysis library.
structure Row where
  e0 : Nat
  e1 : Nat
  score : Nat

theorem total (rows : List Row) (h : ∀ r ∈ rows, 2*r.score ≤ r.e0+r.e1) :
    2*(rows.map Row.score).sum ≤ (rows.map Row.e0).sum+(rows.map Row.e1).sum := by
  induction rows with
  | nil => simp
  | cons r rs ih =>
    have a := h r (by simp)
    have b := ih (by intro t ht; exact h t (by simp [ht]))
    simp only [List.map_cons,List.sum_cons]
    omega

theorem noResponse (rows : List Row) (M : Nat)
    (h : ∀ r ∈ rows, 2*r.score ≤ r.e0+r.e1)
    (h0 : (rows.map Row.e0).sum ≤ M) (h1 : (rows.map Row.e1).sum ≤ M) :
    (rows.map Row.score).sum ≤ M := by
  have t := total rows h
  omega

theorem prices : 2^12 < 6720 ∧ 6720 ≤ (2^13:Nat) ∧
    (2^6)^2 < 6720 ∧ 6720 ≤ (2^7:Nat)^2 ∧
    (64+4*165+6554)*71680 = 1213*64*6720 := by decide

#print axioms filter
#print axioms arbitraryLength
#print axioms noResponse
#print axioms prices
end Balanced
