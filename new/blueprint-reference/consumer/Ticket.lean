import Init

/- No caller inputs apart from the final reference, the one-bit receipt
   and the externally specified number of invocations. No proof of issue. -/
namespace ConsumerTicket
set_option autoImplicit false
set_option maxRecDepth 3000
set_option maxHeartbeats 2000000

def axis (x : Nat) : Nat :=
  if x.testBit 1 then 1 else if x.testBit 0 then 2 else
  if x.testBit 3 then 4 else if x.testBit 2 then 8 else
  if x.testBit 5 then 16 else if x.testBit 4 then 32 else 0

def step (x : Nat) : Nat := x ^^^ axis x

def tag (x : Nat) : Bool :=
  axis x == 2 || axis x == 8 || axis x == 32

def back (b : Bool) (z : Nat) : Nat :=
  if b then z ^^^ (2 * axis z) else step z

theorem six :
    (List.range 64).all (fun x =>
      (back (tag x) (step x) == x) &&
      (step (step (step x)) == step x)) = true := by decide

theorem law {x : Nat} (hx : x < 64) :
    back (tag x) (step x) = x ∧ step (step (step x)) = step x := by
  have h := List.all_eq_true.mp six x (List.mem_range.mpr hx)
  simpa using h

def applyN (x : Nat) : Nat → Nat
| 0 => x
| n+1 => step (applyN x n)

theorem period {x : Nat} (hx : x < 64) (n : Nat) :
    applyN x (n+3) = applyN x (n+1) := by
  induction n with
  | zero => exact (law hx).2
  | succ n ih => exact congrArg step ih

def unroll (t : Bool) (z : Nat) : Nat → Nat
| 0 => back t z
| n+1 => unroll t (step z) n

theorem restored {x : Nat} (hx : x < 64) (n : Nat) :
    unroll (tag x) (applyN x (n+1)) n = x := by
  induction n with
  | zero => exact (law hx).1
  | succ n ih =>
    change unroll (tag x) (applyN x (n+3)) n = x
    rw [period hx n]
    exact ih

theorem twins (n : Nat) : applyN 1 (n+1) = applyN 2 (n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => exact congrArg step ih

theorem need_receipt (n : Nat) (decoder : Nat → Nat) :
    ¬ (∀ x : Nat, x < 64 → decoder (applyN x (n+1)) = x) := by
  intro h
  have fail := h 1 (by decide)
  rw [twins n, h 2 (by decide)] at fail
  exact (by decide : (2 : Nat) ≠ 1) fail

#print axioms six
#print axioms law
#print axioms period
#print axioms restored
#print axioms twins
#print axioms need_receipt
end ConsumerTicket
