/-
Chance.lean -- how likely is an answer? With two answers the weight is free. With three or more it is forced.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
F a is the weight of an answer whose share of the record is a out of N. A full set of silent sharp answers has
shares that add to N, and exactly one of the answers happens, so their weights add to the whole weight `one`.
Weights live in any system G where adding is commutative and can be cancelled (whole numbers, fractions, reals).
-/
namespace Chance

class Weights (G : Type) extends Add G, Zero G where
  comm : ∀ a b : G, a + b = b + a
  assoc : ∀ a b c : G, a + b + c = a + (b + c)
  zero_left : ∀ a : G, 0 + a = a
  cancel : ∀ a b c : G, a + b = a + c → b = c
open Weights
variable {G : Type} [Weights G]
instance : Std.Commutative (α := G) (· + ·) := ⟨comm⟩
instance : Std.Associative (α := G) (· + ·) := ⟨assoc⟩
def times : Nat → G → G | 0, _ => 0 | n + 1, g => times n g + g

/-- three answers are enough: every split a + b + c = N adds to the whole weight -/
def ThreeAnswers (N : Nat) (F : Nat → G) (one : G) : Prop := ∀ a b c, a + b + c = N → F a + F b + F c = one
/-- two answers: only a + b = N -/
def TwoAnswers (N : Nat) (F : Nat → G) (one : G) : Prop := ∀ a b, a + b = N → F a + F b = one

theorem adds (N : Nat) (F : Nat → G) (one : G) (h : ThreeAnswers N F one) (z : F 0 = 0) (a b : Nat) (l : a + b ≤ N) :
    F (a + b) = F a + F b := by
  have e1 := h a b (N - (a + b)) (by omega)
  have e2 := h (a + b) 0 (N - (a + b)) (by omega)
  rw [z, comm (F (a + b)) 0, zero_left] at e2
  apply cancel (F (N - (a + b)))
  rw [comm _ (F (a + b)), e2, ← e1]; exact comm _ _
/-- **With three or more answers the weight is the share.** N equal steps make the whole, and a steps make F a. -/
theorem weight_is_share (N : Nat) (F : Nat → G) (one : G) (h : ThreeAnswers N F one) (z : F 0 = 0) :
    (∀ a, a ≤ N → F a = times a (F 1)) ∧ times N (F 1) = one := by
  have k : ∀ a, a ≤ N → F a = times a (F 1) := by
    intro a; induction a with
    | zero => intro _; exact z
    | succ a ih => intro l; rw [adds N F one h z a 1 (by omega), ih (by omega)]; rfl
  refine ⟨k, ?_⟩
  have e := h N 0 0 (by omega)
  rw [z, comm (F N) 0, zero_left, comm, zero_left] at e
  rw [← k N (Nat.le_refl N), e]
/-- whole numbers, out of N times: N * F a = a * one -/
instance : Weights Int := ⟨Int.add_comm, Int.add_assoc, Int.zero_add, fun a b c h => by omega⟩
theorem times_int : ∀ (n : Nat) (g : Int), times n g = n * g
  | 0, g => by simp [times]
  | n + 1, g => by simp only [times, times_int n g]; rw [Int.ofNat_succ, Int.add_mul]; omega
theorem share_int (N : Nat) (F : Nat → Int) (one : Int) (h : ThreeAnswers N F one) (z : F 0 = 0) (a : Nat) (l : a ≤ N) :
    (N : Int) * F a = a * one := by
  obtain ⟨k, e⟩ := weight_is_share N F one h z
  rw [k a l, ← e, times_int, times_int, Int.mul_left_comm]
/-- **With two answers it is free.** Shares out of 4, weights out of 16: the usual rule (4a), and a cubic one
(step 41's (1 + t^3) / 2) both give 0, one half, 1 where they must, both add up, and they differ at a = 3. -/
def usual (a : Nat) : Int := 4 * a
def cubic (a : Nat) : Int := 8 + (2 * a - 4) ^ 3 / 8
theorem two_is_free : (∀ a : Fin 5, ∀ b : Fin 5, a.val + b.val = 4 → usual a + usual b = 16 ∧ cubic a + cubic b = 16) ∧
    usual 0 = cubic 0 ∧ usual 2 = cubic 2 ∧ usual 4 = cubic 4 ∧ usual 3 = 12 ∧ cubic 3 = 9 := by decide
theorem cubic_fails_three : cubic 1 + cubic 1 + cubic 2 ≠ 16 := by decide

#print axioms adds
#print axioms weight_is_share
#print axioms share_int
#print axioms two_is_free
end Chance
