import Init
namespace Adder
def sum (a b c : Bool) := (a ^^ b) ^^ c
def direct (a b c : Bool) := (a && b) ^^ ((a ^^ b) && c)
def carry (a b c : Bool) := a ^^ ((a ^^ b) && (a ^^ c))
theorem exact (a b c : Bool) :
    direct a b c = carry a b c ∧
    (sum a b c).toNat + 2 * (carry a b c).toNat = a.toNat + b.toNat + c.toNat := by
  cases a <;> cases b <;> cases c <;> decide
-- Every XOR expression with variables and constants passes this square test.
inductive Aff : (Bool → Bool → Bool → Bool) → Prop where
  | x : Aff (fun a _ _ => a)
  | y : Aff (fun _ b _ => b)
  | z : Aff (fun _ _ c => c)
  | k (d : Bool) : Aff (fun _ _ _ => d)
  | add {p q} : Aff p → Aff q → Aff (fun a b c => p a b c ^^ q a b c)
def square (p : Bool → Bool → Bool → Bool) : Bool :=
 (p false false false ^^ p false true false) ^^ (p true false false ^^ p true true false)
theorem distributes (p q : Bool → Bool → Bool → Bool) :
 square (fun a b c => p a b c ^^ q a b c) = (square p ^^ square q) := by
  unfold square
  simp only [Bool.xor_left_comm, Bool.xor_comm]
theorem zero {p} (h : Aff p) : square p = false := by
  induction h with
  | x | y | z => decide
  | k d => cases d <;> decide
  | add _ _ ih jh => rw [distributes, ih, jh]; rfl
theorem needs_product : ¬ Aff carry := by
  intro h
  have wrong := zero h
  exact (by decide : square carry ≠ false) wrong
#print axioms exact
#print axioms needs_product
end Adder
