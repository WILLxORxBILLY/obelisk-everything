import Std

namespace Synthesis

-- alpha and beta are the two evaluations on the original prepared state.
-- With u=a+b and u(v)=0, the second turn receives the same control bit.
theorem two_turn_read (alpha beta : Bool) :
    (beta ^^ (alpha ^^ beta)) = alpha := by
  cases alpha <;> cases beta <;> decide

-- Pointwise action, including the normally hidden dual component.
def step (u v : Bool) (c : Bool) (x : Bool × Bool) : Bool × Bool :=
  (x.1 ^^ (c && u), x.2 ^^ (c && v))

theorem clean_return (u v c s : Bool) :
    step u v c (step u false c (false,s)) = (false,s ^^ (c && v)) ∧
    step u false c (step u v c (step u v c (step u false c (false,s)))) =
        (false,s) := by
  cases u <;> cases v <;> cases c <;> cases s <;> decide

-- If a linear functional u is zero on v then u(s+u(s)v)=u(s).
theorem control_stable (s v : X) (plus : X → X → X) (u : X → Bool)
    (lin : ∀ x y, u (plus x y) = (u x ^^ u y)) (hv : u v = false) :
    u (if u s then plus s v else s) = u s := by
  cases e : u s <;> simp [lin, hv, e]

-- Slice capacity of a decision tree after charging the small yes branch.
def cap (c leaf : Nat) : Nat → Nat
  | 0 => leaf
  | j+1 => cap c leaf j + min c (2^j * leaf)

theorem cap_small (c leaf : Nat) (h : c ≤ leaf) (j : Nat) :
    cap c leaf j = leaf + j*c := by
  induction j with
  | zero => simp [cap]
  | succ j ih =>
    have h1 : 1 ≤ 2^j := Nat.one_le_two_pow
    have h2 : c ≤ 2^j * leaf :=
      Nat.le_trans h (by simpa using Nat.mul_le_mul_right leaf h1)
    rw [cap, ih, Nat.min_eq_left h2, Nat.succ_mul, Nat.add_assoc]

theorem cap_unsaturated (j leaf : Nat) (h : j ≤ d) :
    cap (2^d * leaf) leaf j = 2^j * leaf := by
  induction j with
  | zero => simp [cap]
  | succ j ih =>
    have hj : j ≤ d := by omega
    have hp : 2^j ≤ (2:Nat)^d := Nat.pow_le_pow_right (by decide) hj
    rw [cap, ih hj, Nat.min_eq_right (Nat.mul_le_mul_right leaf hp), Nat.pow_succ,
        Nat.mul_right_comm (2^j) 2 leaf, Nat.mul_two]

theorem cap_tail (d j leaf : Nat) :
    cap (2^d * leaf) leaf (d+j) = (j+1) * (2^d * leaf) := by
  induction j with
  | zero => simp [cap_unsaturated]
  | succ j ih =>
    have hp : 2^d ≤ (2:Nat)^(d+j) := Nat.pow_le_pow_right (by decide) (by omega)
    rw [← Nat.add_assoc, cap, ih, Nat.min_eq_left (Nat.mul_le_mul_right leaf hp),
        Nat.succ_mul (j+1)]

-- No adaptive tree beats the tail threshold in normalized leaf units.
theorem call_floor (d h j : Nat)
    (fits : 2^h * 2^d ≤ cap (2^d * 1) 1 (d+j)) :
    2^h ≤ j+1 := by
  rw [cap_tail, Nat.mul_one] at fits
  exact Nat.le_of_mul_le_mul_right fits (by exact Nat.two_pow_pos _)

#print axioms two_turn_read
#print axioms clean_return
#print axioms control_stable
#print axioms cap_small
#print axioms cap_unsaturated
#print axioms cap_tail
#print axioms call_floor
end Synthesis
