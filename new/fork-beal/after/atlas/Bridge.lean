import Independent
namespace Passage.Promise.Independent
open Wrap Cap Packet
set_option autoImplicit false
variable {b k r c : Nat} {R : Type} {A : Family}

def projectOne (x : Domain b) (i : Fin (b+1)) : Domain 0 :=
  pull (b:=0) (fun y _ => y i) x

def both (x y : Domain b) : Row ((b+1)+b) :=
  Fin.addCases (m:=b+1) (n:=b+1) (motive:=fun _ => Domain 0) (projectOne x) (projectOne y)

theorem unpack {x y z w : Domain b} (h : labels (both x y) = labels (both z w)) :
    Y x = Y z ∧ Y y = Y w := by
  constructor
  · funext i
    simpa [labels,both,projectOne,transport] using congrFun h (i.castAdd (b+1))
  · funext j
    simpa only [labels,both,Fin.addCases_right,projectOne,transport] using congrFun h (Fin.natAdd (b+1) j)

def pair (P : Row r → R) (x y : Domain b) := array P (both x y)

theorem tight (P : Row r → R) (bound : Limit P ((b+1)+b) c)
    (v : Fin c ↪ Alphabet b) : Order.Tight v (pair P) := by
  intro x x' y' y labs eq
  by_contra diff
  let e : Fin (c+1) ≃ Option (Fin c) := Fintype.equivOfCardEq (by simp)
  let g : Option (Fin c) → Row ((b+1)+b)
    | none => both x' y'
    | some j => both x (y j)
  have same (i) : array P (g i) = pair P x' y' := by
    cases i with
    | none => rfl
    | some j => exact eq j
  apply bound (g ∘ e) (fun i j => (same _).trans (same _).symm)
  have inj : Function.Injective (fun i => labels (g i)) := by
    rintro (_|i) (_|j) h
    · rfl
    · exact (diff (unpack h.symm).1).elim
    · exact (diff (unpack h).1).elim
    · exact congrArg some (v.injective
        (((labs i).symm.trans (unpack h).2).trans (labs j)))
  exact inj.comp e.injective

/-- The antecedent on Q is forced by a minimum cap c = r+1
    at a width with room to fail. No time bound for obtaining witnesses. -/
theorem obstruction [Fintype R] (closed : Closed A) (ever : Ever A (r+1))
    (Q : Domain k → R) (bound : ¬ Big Q (r+2)) (room : r+2 ≤ 2^(k+1))
    (ok : Order.Allows A (pair (b:=b) (test r Q)))
    (v : Fin (r+1) ↪ Alphabet b) (a d : Fin (r+1)) (ne : a ≠ d) :
    ∃ x x' y : Nat → Domain b, ∀ i j,
      pair (test r Q) (x i) (y j) ≠ pair (test r Q) (x' i) (y j) ↔ i ≤ j := by
  obtain ⟨m,p⟩ := ever
  exact Order.triangle (prescribed closed p b) ok
    (tight _ (independent Q bound room _) v) a d ne

#print axioms unpack
#print axioms tight
#print axioms obstruction
end Passage.Promise.Independent
