import Std
namespace Receipt15

theorem indistinguishable {S V T : Type} (see : S → V) (want : S → T) (x y : S)
    (same : see x = see y) (different : want x ≠ want y) :
    ¬ ∃ d : V → T, ∀ s, d (see s) = want s := by
  rintro ⟨d,h⟩
  exact different ((h x).symm.trans ((congrArg d same).trans (h y)))

theorem orderedSwap (a b z : Nat) :
    (z ^^^ a ^^^ b) = (z ^^^ b ^^^ a) := by
  rw [Nat.xor_assoc, Nat.xor_assoc, Nat.xor_comm a b]

theorem cancelled (a z : Nat) : z ^^^ a ^^^ a = z := by simp [Nat.xor_assoc]

theorem split (a b n : Nat) (h : a + b ≤ n) (m : n < 2 * a) : b < a := by omega

theorem pascalPush (a b c : Nat) (p : a ≤ b) (q : c ≤ b-a) : a+c ≤ b := by omega

theorem bindStep {α β : Type} (U : α → α) (inj : Function.Injective U) (read : α → β)
    (a b : α) (split : read a ≠ read b) : U a ≠ U b := by
  intro h
  exact split (congrArg read (inj h))

def dot (x y : Nat) : Nat :=
  ((x &&& y &&& 1) + ((x &&& y) >>> 1 &&& 1) + ((x &&& y) >>> 2 &&& 1)
       + ((x &&& y) >>> 3 &&& 1)) % 2

set_option maxHeartbeats 4000000
set_option maxRecDepth 5000
theorem fibres :
    ((List.range 16).map fun y => ((List.range 16).filter fun x => dot x y == 1).length)
     = [0,8,8,8,8,8,8,8,8,8,8,8,8,8,8,8] := by decide
def shift (a : Nat) := if a < 32 then 2*a else (2*a) ^^^ 67
def powers := ((List.range 63).foldl (fun r _ => shift (r.headD 1) :: r) ([1] : List Nat))
theorem field63 : (powers.take 63).eraseDups.length = 63 ∧
    powers.headD 0 = 1 ∧ (powers.all fun n => 0 < n && n < 64) = true := by decide
theorem bits : 2^9 < 1+63*15 ∧ 1+63*15 ≤ 2^10 ∧ 2^12 < 1+63*120 ∧ 1+63*120 ≤ 2^13 := by decide
theorem linearWidth : ∀ k : Nat, 946 ≤ 2^k → 10 ≤ k := by
  intro k h
  apply Nat.le_of_not_lt
  intro bad
  have a : k ≤ 9 := by omega
  have b := Nat.pow_le_pow_right (by decide : 0 < 2) a
  omega

theorem sparse : 1 + 63*15 + (63*62/2)*225 = 440371 ∧
    2^18 < 440371 ∧ 440371 ≤ 2^19 ∧ (63+1)*65/2 = 2080 := by decide

theorem largeAtom (p e r : Nat) (h : 2*e < r) (t : r ≤ p + e) : r < 2*p := by omega
theorem shortCycleEnd : 9*11+6*9*4 ≥ 7*44 ∧ (9+4)*8+4*6*(9-4) = 7*32 := by decide
theorem smallAtom (u v scale : Nat) (x : 4*u ≥ 9*scale) (y : 4*v ≥ 19*scale) :
    u+v ≥ 7*scale := by omega
theorem noNine : 9*8/2 < 37 ∧ 43*37 > 9*(11+36*4) := by decide
theorem stepCount : 42*64 = 2688 ∧ 18*64 = 1152 ∧ 48*64 = 3072 := by decide
theorem firstGrid : 6*37 = 222 ∧ 6*10 = 60 ∧ 6*8 = 48 := by decide
theorem fidelityBound : 7714^2*121 > (121-49)*10000^2 := by decide
theorem rise (V : Nat → Nat) (h : ∀ j, V j + 1 ≤ V (j+1)) (t : Nat) : t ≤ V t := by
  induction t with
  | zero => exact Nat.zero_le _
  | succ t ih => exact Nat.le_trans (Nat.succ_le_succ ih) (h t)
theorem endpoint : 1 + 63 * 6 = 379 ∧ 99^6 * 10 > 9*100^6 := by decide
end Receipt15
