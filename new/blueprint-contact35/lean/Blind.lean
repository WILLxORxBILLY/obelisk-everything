import Std

namespace Blind
abbrev P := Bool × Bool
def a : P := (true, false)
def b : P := (false, true)
def cmp (u v : P) : Bool := (u.1 && v.2) ^^ (u.2 && v.1)
def act (u v : P) : P := if cmp u v then (u.1 ^^ v.1,u.2 ^^ v.2) else v
def W (u : P) := act b (act a u)
def back (u : P) := act a (act b u)
def charge (u : P) : Bool := u.1 || u.2

theorem localHit (u : P) : cmp u (W u) = charge u := by
  rcases u with ⟨i,j⟩
  cases i <;> cases j <;> decide +kernel

theorem cycle (u : P) : W (W (W u)) = u ∧ back (W u) = u ∧ cmp (W u) (W u) = false := by
  rcases u with ⟨i,j⟩
  cases i <;> cases j <;> decide +kernel

def hit : List P → Bool
  | [] => false
  | u::us => cmp u (W u) ^^ hit us

def parity : List P → Bool
  | [] => false
  | u::us => charge u ^^ parity us

theorem chargeHit (xs : List P) : hit xs = parity xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [hit,parity,localHit,ih]

theorem restored (xs : List P) : (xs.map W).map back = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,ih,(cycle x).2.1]

-- Each entry is the relative comparison with the initial left after a new plane.
def readings : Bool → List P → List Bool
  | _, [] => []
  | z, u::us => let r := z ^^ cmp u (W u)
                r :: readings r us

theorem exposed (xs : List P) :
    (readings false xs).any id = xs.any charge := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : charge x <;> simp [readings, localHit, h, ih]

-- grade-invisible sign receipt when current actor is charged.
theorem doubleSign (target actor eta : Bool) :
    (((target ^^ actor) ^^ eta) ^^ actor) ^^ (!eta) = (!target) := by
  cases target <;> cases actor <;> cases eta <;> decide +kernel

#print axioms localHit
#print axioms cycle
#print axioms chargeHit
#print axioms restored
#print axioms exposed
#print axioms doubleSign
end Blind
