import Std

namespace GradeAudit
set_option autoImplicit false

/-- A comparison coordinate after multiplication by the inactive flag. -/
def keep (h p : Bool) := (!h) && p

theorem share (h p f : Bool) :
    keep h p = (f ^^ (h && p)) ^^ f ^^ p := by
  cases h <;> cases p <;> cases f <;> decide

theorem stable (h p hit : Bool) :
    keep h (p ^^ (h && hit)) = keep h p := by
  cases h <;> cases p <;> cases hit <;> decide

theorem detects (h p d : Bool) :
    keep h (p ^^ d) = keep h p ↔ keep h d = false := by
  cases h <;> cases p <;> cases d <;> decide

variable {I : Type}

def parity (forced : I → Bool) : List I → Bool
  | [] => false
  | i :: is => forced i ^^ parity forced is

theorem zero_tail (z : I → Bool) (is : List I) (h : ∀ i ∈ is, z i = false) :
    parity z is = false := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    have a := h i (by simp)
    have b := ih (by intro j hj; exact h j (by simp [hj]))
    simp [parity, a, b]

/-- Drop any one guard. Equal charge is the parity hypothesis.
The conclusion says all displacements are through active axes. -/
theorem recover (h p d : I → Bool) (first : I) (tail : List I)
    (charge : parity (fun i => keep (h i) (d i)) (first :: tail) = false)
    (same : ∀ i ∈ tail, keep (h i) (p i ^^ d i) = keep (h i) (p i)) :
    ∀ i ∈ first :: tail, keep (h i) (d i) = false := by
  have a : ∀ i ∈ tail, keep (h i) (d i) = false :=
    fun i hi => (detects _ _ _).mp (same i hi)
  have b := zero_tail (fun i => keep (h i) (d i)) tail a
  intro i hi
  rcases List.mem_cons.mp hi with eq | mem
  · subst i
    simpa [parity, b] using charge
  · exact a i mem

/-- If two invariant bits agree modulo an affine function with one
common directional derivative, their derivative agrees also at every
silent twin whenever it does at one active edge. -/
theorem common_derivative {X : Type} (u v : X → Bool) (step : X → X)
    (b : Bool) (aff : ∀ x, ((u x ^^ v x) ^^ (u (step x) ^^ v (step x))) = b)
    (y : X) (hu : u y = u (step y)) (hv : v y = v (step y))
    (x : X) : u x ^^ u (step x) = v x ^^ v (step x) := by
  have a := aff y
  rw [hu, hv] at a
  have h : b = false := by simpa using a.symm
  have c := aff x
  rw [h] at c
  revert c
  generalize u x = i
  generalize v x = j
  generalize u (step x) = k
  generalize v (step x) = l
  cases i <;> cases j <;> cases k <;> cases l <;> decide

#print axioms share
#print axioms stable
#print axioms detects
#print axioms zero_tail
#print axioms recover
#print axioms common_derivative
end GradeAudit
