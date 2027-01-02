import Std
namespace Selective
abbrev V := BitVec 8
def b (x : V) (i : Nat) := x.getLsbD i
def charge (x : V) :=
  b x 0 ^^ b x 1 ^^ b x 2 ^^ b x 3 ^^ b x 4 ^^ b x 5 ^^ b x 6 ^^ b x 7 ^^
  (b x 0 && (b x 1 ^^ b x 2 ^^ b x 4)) ^^ (b x 1 && (b x 3 ^^ b x 5)) ^^
  (b x 2 && (b x 3 ^^ b x 6)) ^^ (b x 3 && b x 7) ^^
  (b x 4 && (b x 5 ^^ b x 6)) ^^ (b x 5 && b x 7) ^^ (b x 6 && b x 7)
def c1 (x : V) := b x 1 ^^ b x 2 ^^ b x 4
def c6 (x : V) := b x 5 ^^ b x 6
def c7 (x : V) := c1 x ^^ c6 x
def joint (x : V) := c1 x && c7 x
def turn (a : V) (f : V → Bool) (x : V) := if f x then x ^^^ a else x
def step (a : V) (f : V → Bool) (z : V × V) := (turn a f z.1, turn a f z.2)
def condK (z : V × V) := (turn 6 joint z.1, if joint z.1 then turn 7 c7 (turn 1 c1 z.2) else z.2)
def helper (x : V) :=
  let a := step 81 (fun v => b v 0 ^^ b v 1 ^^ b v 5 ^^ b v 6 ^^ b v 7) (x,6)
  let d := step 5 (fun v => b v 0 ^^ b v 1 ^^ b v 2 ^^ b v 3 ^^ b v 4 ^^ b v 6) (condK a)
  let f := step 188 (fun v => b v 2 ^^ b v 4 ^^ b v 6) (condK d)
  step 42 (fun v => b v 0 ^^ b v 2 ^^ b v 3 ^^ b v 4 ^^ b v 5) f

set_option maxRecDepth 40000 in
set_option maxHeartbeats 8000000 in
theorem unique : ∀ i : Fin 256,
    let x := BitVec.ofFin i
    charge x = true →
    ((joint x && joint (helper x).1 && c6 (helper x).2) = true ↔ x = 112) := by
  decide +kernel

theorem witness : helper 112 = (112,193) ∧ charge 112 = true := by decide

def original (x : V) :=
  let p0 := step 2 (fun v => b v 0 ^^ b v 3 ^^ b v 5) (x,6)
  let p1 := step 32 (fun v => b v 1 ^^ b v 4 ^^ b v 7) p0
  let p2 := condK p1
  let p3 := step 64 (fun v => b v 2 ^^ b v 4 ^^ b v 7) p2
  let p4 := step 16 (fun v => b v 0 ^^ b v 5 ^^ b v 6) p3
  p4

set_option maxRecDepth 40000 in
set_option maxHeartbeats 8000000 in
theorem uniqueFour : ∀ i : Fin 256,
    let x := BitVec.ofFin i
    charge x = true →
    ((joint x && joint (original x).1 && c6 (original x).2) = true ↔ x = 4) := by
  decide +kernel

theorem witnessFour : original 4 = (2,33) ∧ charge 4 = true := by decide

-- Sign of the X read, then feed-forward on the two controls.
theorem erase (j d m : Bool) :
    ((m && (j && d)) ^^ (m && j && d)) = false := by
  cases j <;> cases d <;> cases m <;> rfl

-- The involution U X_j U† swaps branches, applying J or J⁻¹ when d.
-- Encode powers of J in Z/4.
def expo (j d : Bool) : Fin 4 := if d then (if j then 3 else 1) else 0
def diff (f : Bool → Fin 4) (d : Bool) := f d - f (!d)
theorem obstruction (j d : Bool) : diff (diff (expo j)) d = 2 := by
  cases j <;> cases d <;> decide
theorem diagonalSign (f : Bool → Bool) (d : Bool) :
    diff (diff (fun x => if f x then 2 else 0)) d = 0 := by
  cases d <;> simp only [diff, Bool.not_true, Bool.not_false] <;>
    cases f true <;> cases f false <;> decide
end Selective
#print axioms Selective.unique
#print axioms Selective.witness
#print axioms Selective.erase
#print axioms Selective.obstruction
#print axioms Selective.diagonalSign
#print axioms Selective.uniqueFour
#print axioms Selective.witnessFour
