import Std
namespace ClosedPanel

-- Two identical right directions compose by adding the edge rows.
theorem subdivide (bit direction a b c : Bool) :
    ((bit ^^ (direction && (a ^^ b))) ^^ (direction && (b ^^ c))) =
    (bit ^^ (direction && (a ^^ c))) := by
  cases bit <;> cases direction <;> cases a <;> cases b <;> cases c <;> decide

-- Coordinate identity in the hyperplane extension. M p=p and l p=0
-- have already been substituted in this expression.
theorem liftDirection (v p l t : Bool) :
    ((v ^^ (p && (t ^^ l))) ^^ (p && l)) = (v ^^ (p && t)) := by
  cases v <;> cases p <;> cases l <;> cases t <;> decide

def parity : List Bool → Bool
  | [] => false
  | a :: as => a ^^ parity as

theorem oddObstruction (xs : List Bool) (allHit : ∀ a ∈ xs, a = true)
    (relation : parity xs = false) (odd : xs.length % 2 = 1) : False := by
  have eq : ∀ ys : List Bool, (∀ a ∈ ys, a = true) →
      parity ys = decide (ys.length % 2 = 1) := by
    intro ys
    induction ys with
    | nil => simp [parity]
    | cons b bs ih =>
      intro h
      have hb := h b (by simp)
      have tail := ih (by intro a ha; exact h a (by simp [ha]))
      simp only [parity, hb, tail, List.length_cons]
      by_cases e : bs.length % 2 = 1
      · have t : (bs.length+1)%2 ≠ 1 := by omega
        simp [e, t]
      · have t : (bs.length+1)%2 = 1 := by omega
        simp [e, t]
  rw [eq xs allHit, odd] at relation
  contradiction

-- If all directions coincide then the prefix acts on the common
-- nonzero direction by multiplying it by the incident mask bit.
theorem commonDirection {X : Type} (M : X → X) (zero v : X)
    (inj : Function.Injective M) (fixed : M zero = zero) (nz : v ≠ zero)
    (hit : Bool) (action : M v = if hit then v else zero) : hit = true := by
  cases hit
  · exact False.elim (nz (inj (action.trans fixed.symm)))
  · rfl

theorem normalized (base x : Bool) :
    ((base ^^ x) ^^ base) = x := by
  cases base <;> cases x <;> decide

theorem splitObservation (original error known : Bool) :
    (((original ^^ error) ^^ known) ^^ original) = (error ^^ known) := by
  cases original <;> cases error <;> cases known <;> decide

theorem tagBudget (m : Nat) (h : 3 ≤ m) (k : Nat)
    (capacity : k+m+1 ≤ 2^(m-1)) :
    (10 ≤ k → 5 ≤ m) ∧ (11 ≤ k → 6 ≤ m) := by
  by_cases t : 6 ≤ m
  · omega
  have cases : m = 3 ∨ m = 4 ∨ m = 5 := by omega
  rcases cases with rfl|rfl|rfl <;> simp at capacity <;> omega

#print axioms subdivide
#print axioms liftDirection
#print axioms oddObstruction
#print axioms commonDirection
#print axioms normalized
#print axioms splitObservation
#print axioms tagBudget
end ClosedPanel
