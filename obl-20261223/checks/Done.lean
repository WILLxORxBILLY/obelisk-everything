/- Agent-written, 2026-12-26. Can a ring know that it is done? No names at the ports, and no clock.
Holders sit on a ring and all act by one rule: each new state comes from its own state and the states at its two ports.
A ring of n holders is the line of all integers, repeating every n (`ring_is_line`). What one holder can have heard after t
rounds depends only on the holders within t of it (`light_cone`). So for any rule, at any time, a ring where nothing more
can come and a larger ring where something can come far away look the same to that holder (`cannot_tell`). -/
import Init
set_option autoImplicit false
set_option linter.deprecated false
namespace Done
variable {S : Type}
/-- One round: each holder's new state from the state at its left port, its own, and the state at its right port.
One rule for all: no names -/
def step (F : S → S → S → S) (c : Int → S) : Int → S := fun j => F (c (j - 1)) (c j) (c (j + 1))
def run (F : S → S → S → S) (c : Int → S) : Nat → Int → S
  | 0 => c
  | t + 1 => step F (run F c t)

/-- **What one holder has after t rounds depends only on those within t of it** -/
theorem light_cone (F : S → S → S → S) (c d : Int → S) (t : Nat) (j : Int)
    (same : ∀ k : Int, j - t ≤ k → k ≤ j + t → c k = d k) : run F c t j = run F d t j := by
  induction t generalizing j with
  | zero => exact same j (by omega) (by omega)
  | succ t ih =>
    show F _ _ _ = F _ _ _
    rw [ih (j - 1) (fun k a b => same k (by omega) (by omega)), ih j (fun k a b => same k (by omega) (by omega)),
      ih (j + 1) (fun k a b => same k (by omega) (by omega))]

/-- **A ring is the line, repeating.** If the start repeats every n, so does every round -/
theorem ring_is_line (F : S → S → S → S) (c : Int → S) (n : Int) (per : ∀ k, c (k + n) = c k) (t : Nat) :
    ∀ k, run F c t (k + n) = run F c t k := by
  induction t with
  | zero => exact per
  | succ t ih =>
    intro k; show F _ _ _ = F _ _ _
    have a : k + n - 1 = (k - 1) + n := by omega
    have b : k + n + 1 = (k + 1) + n := by omega
    rw [a, b, ih (k - 1), ih k, ih (k + 1)]

/-- **No rule can tell.** Whatever a holder does with what it has (for example say "done"), at any time t it does the
same in every ring that agrees with its own within t of it, however large that ring is and whatever is far away -/
theorem cannot_tell (F : S → S → S → S) (declare : S → Bool) (c d : Int → S) (t : Nat)
    (same : ∀ k : Int, -(t : Int) ≤ k → k ≤ t → c k = d k) : declare (run F c t 0) = declare (run F d t 0) := by
  rw [light_cone F c d t 0 (fun k a b => same k (by omega) (by omega))]

/-- **What a known bound repairs.** If every ring has at most N holders, a holder may wait N rounds. Then every holder
of its ring is within reach (`light_cone` then covers the whole repeating start), and no larger ring is allowed -/
theorem bound_reaches (n : Nat) (t : Nat) (h : n ≤ t) (k : Int) (hk : 0 ≤ k) (hk' : k < n) :
    -(t : Int) ≤ k ∧ k ≤ t := by omega
/-- **Nothing picks a cut.** Holders that start alike stay alike under one rule, round after round. So no rule can make
one of them the place where passing stops, the cut, and not the others. This is `24-NoPick` and `no_invariant_choice`
again: when the target is symmetric, no rule prefers one -/
theorem all_alike (F : S → S → S → S) (c : Int → S) (alike : ∀ k, c k = c 0) (t : Nat) :
    ∀ k, run F c t k = run F c t 0 := by
  induction t with
  | zero => exact alike
  | succ t ih => intro k; show F _ _ _ = F _ _ _; rw [ih (k - 1), ih k, ih (k + 1), ih (0 - 1), ih (0 + 1)]
theorem none_picked (F : S → S → S → S) (c : Int → S) (alike : ∀ k, c k = c 0) (t : Nat) (cut : S → Bool) (k : Int) :
    cut (run F c t k) = cut (run F c t 0) := by rw [all_alike F c alike t k]

/-- **A larger ring that agrees within reach.** For a ring repeating every n, and any time t, there is a ring repeating
every m = n(2t+3), the same within t of holder 0, with something else at holder t+1 and every m holders after -/
def larger (c : Int → S) (n : Int) (t : Nat) (s : S) : Int → S :=
  fun k => if k % (n * (2 * t + 3)) = t + 1 then s else c k
theorem larger_same (c : Int → S) (n : Int) (hn : 0 < n) (t : Nat) (s : S) (k : Int) (a : -(t : Int) ≤ k) (b : k ≤ t) :
    larger c n t s k = c k := by
  have hm : (2 * t + 3 : Int) ≤ n * (2 * t + 3) := by
    have : (1 : Int) * (2 * t + 3) ≤ n * (2 * t + 3) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    omega
  have hm0 : 0 < n * (2 * t + 3) := by omega
  unfold larger
  rw [if_neg]
  intro e
  by_cases k0 : 0 ≤ k
  · rw [Int.emod_eq_of_lt k0 (by omega)] at e; omega
  · have h1 : k % (n * (2 * t + 3)) = k + n * (2 * t + 3) := by
      rw [show k = (k + n * (2 * t + 3)) - n * (2 * t + 3) by omega, Int.sub_emod, Int.emod_self, Int.sub_zero,
        Int.emod_emod_of_dvd _ (Int.dvd_refl _), Int.emod_eq_of_lt (by omega) (by omega)]
      omega
    omega
theorem larger_repeats (c : Int → S) (n : Int) (per : ∀ k, c (k + n) = c k) (t : Nat) (s : S) (k : Int) :
    larger c n t s (k + n * (2 * t + 3)) = larger c n t s k := by
  have pc : ∀ (j : Nat) (k : Int), c (k + n * j) = c k := by
    intro j; induction j with
    | zero => intro k; simp
    | succ j ih => intro k; rw [show k + n * ((j + 1 : Nat) : Int) = (k + n * j) + n by push_cast; rw [Int.mul_add, Int.mul_one, Int.add_assoc]]; rw [per, ih]
  unfold larger
  have e1 : (k + n * (2 * t + 3)) % (n * (2 * t + 3)) = k % (n * (2 * t + 3)) := by
    rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod_of_dvd _ (Int.dvd_refl _)]
  have e2 : c (k + n * (2 * t + 3)) = c k := by
    have := pc (2 * t + 3) k; push_cast at this; exact this
  rw [e1, e2]
end Done
#print axioms Done.light_cone
#print axioms Done.ring_is_line
#print axioms Done.cannot_tell
#print axioms Done.all_alike
#print axioms Done.none_picked
#print axioms Done.larger_same
#print axioms Done.larger_repeats
