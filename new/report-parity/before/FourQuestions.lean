import Budget
namespace FourQuestions
open Budget
set_option autoImplicit false

/-- Positive masks on the seven-position path, in the order of Seven.obl. -/
def bank : List Nat := (List.range 7).flatMap fun w =>
  (List.range (7-w)).map fun i => (2^(w+1)-1)*2^i

/-- Constant one, then the seven old comparison columns. -/
def cols (i : Fin 8) (s : Nat) : Bool :=
  if i.val = 0 then true else
    (if i.val = 1 then false else s.testBit (i.val-2)) ^^ s.testBit i.val

def extra (s : Nat) := s.testBit 6

def total : List Nat → SumBit Nat
  | [], _ => false
  | x::xs, g => g x ^^ total xs g

theorem linear (l : List Nat) : Linear (total l) := by
  intro p q
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [total,total,total,ih]
    unfold add
    cases p x <;> cases q x <;> cases total l p <;> cases total l q <;> rfl

theorem odd : total bank extra = true := by decide +kernel

def check (i j k : Fin 8) :=
  !(total bank (fun x => cols i x && (cols j x && (cols k x && true))))

set_option maxHeartbeats 6000000 in
theorem test : ((List.finRange 8).all fun i => (List.finRange 8).all fun j =>
    (List.finRange 8).all fun k => check i j k) = true := by decide +kernel

theorem even : Moments cols (total bank) 3 := by
  have h := test
  simp only [List.all_eq_true,List.mem_finRange,forall_const] at h
  intro i j k
  simpa [check, Moments, weight, one] using h i j k

theorem at_least_four {g : Nat → Bool} (t : Tree cols 3 g) :
    ¬ ∀ x, x ∈ bank → g x = extra x := by
  intro h
  have zero := obstruction ⟨0,rfl⟩ (linear bank) even t
  have same (l : List Nat) (eq : ∀ x, x ∈ l → g x = extra x) :
      total l g = total l extra := by
    induction l with
    | nil => rfl
    | cons x l ih =>
      rw [total,total,eq x (by simp),ih (fun y v => eq y (by simp [v]))]
  rw [same bank h,odd] at zero
  contradiction

def decoder (x : Nat) : Bool :=
  let d := cols 4 x
  let e := cols 5 x
  let f := cols 6 x
  let g := cols 7 x
  let a := d ^^ e ^^ f ^^ g
  let b := e ^^ f ^^ g
  let c := f ^^ g
  let ab := a && b
  let cd := c && g
  (ab && (c ^^ g)) ^^ (cd && (a ^^ b)) ^^ (ab && cd)

theorem four_suffice : ∀ x, x ∈ bank → decoder x = extra x := by
  have ok : (bank.all fun x => decoder x == extra x) = true := by decide +kernel
  simpa only [List.all_eq_true,beq_iff_eq] using ok

#print axioms linear
#print axioms odd
#print axioms test
#print axioms even
#print axioms at_least_four
#print axioms four_suffice
end FourQuestions
