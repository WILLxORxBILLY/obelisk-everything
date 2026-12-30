import Std
namespace Frame

-- Signed action of U(a,c) and J on a coordinate (r,s).
def phase (a c r s : Bool) := r && (if s then a else c)
def chosen (a c s : Bool) := c ^^ (s && (a ^^ c))

theorem shared : ∀ a c r s : Bool,
    (r && chosen a c s) = phase a c r s ∧
    (r && (chosen a c s ^^ (a ^^ c))) = phase c a r s := by decide

theorem exchange : ∀ a c r s : Bool,
    phase a c r s = phase c a r (!s) := by decide

theorem square : ∀ s : Bool, ((!s) ^^ (!(!s))) = true := by decide

theorem action : ∀ a c d e r s : Bool,
    phase (a ^^ d) (c ^^ e) r s = (phase a c r s ^^ phase d e r s) := by decide

-- The hidden source is an input label for this finite control test only.
def dest (_i j _a _c : Bool) := j
theorem collision : ∀ j a c : Bool,
    dest false j a c = dest true j a c := by decide

-- Among ten copies of a fixed plus command, the first sign has
-- nine plus outcomes at origin zero and five at origin one.
theorem projection_counts :
    14*6 = 84 ∧ 2*84 = 9*4+5*5*4+32 ∧ 84*84 = 4*1764 := by decide

-- Integer denominator for the pure-product error estimate.
def pairSum : List Bool → Nat
  | [] => 1
  | _ :: xs => 3 * pairSum xs + 5 * pairSum xs
theorem overlap_sum (xs : List Bool) : pairSum xs = 8 ^ xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [pairSum, ih, List.length_cons, Nat.pow_succ, Nat.mul_comm _ 8]
    omega

-- n t² = 4096, with ln 2 below 7/10. Final bit comparisons clear denominators.
theorem separation :
    (2^48 : Nat) = 4096*(2^18)^2 ∧ 2*4096*10 > 321*7*36 ∧
    192*10^12 < 366546*2^32 ∧
    (3*2^60 + 3*2^30 + 6)*10^12 < 11907779*2^78 := by decide

#print axioms separation
#print axioms shared
#print axioms exchange
#print axioms square
#print axioms action
#print axioms collision
#print axioms projection_counts
#print axioms overlap_sum
end Frame
