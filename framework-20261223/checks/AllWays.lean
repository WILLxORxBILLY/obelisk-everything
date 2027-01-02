import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Algebra.Ring.Commute
import Mathlib.Tactic
/-! # Let all act, in every way. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 474)
A round: every way in which each start thing acts at most once, and each way counts once with its sign. Two others can act in two orders, and u v + v u = 0 (`both_orders`): these ways go out against each other. What is left are the ways in which only things act that are silent to each other, and for these the order is no matter.
Here for starts without rounds, put together from a thing w and branches. For a branch with the thing u at its root: J is the sum of all ways without u, and N the sum of all ways without u and without the things next to u. So all ways are J + u N: u does not act, or u acts and the things next to it do not.
`star` undoes: it turns the order round and the sign of each thing.
1. `thing`   one thing alone. `join`: a thing w and one more branch, whose root u is other to w, and which is silent to w and to the other branches in all else, also when undone.
2. `all_ways_turn`   then for each start that is put together so, (J + u N) times what undoes it is a number: just how many ways are left, j + n. So a round is a turn, up to size, and no state gains on another. Nobody says who acts, or in which order. -/
set_option linter.unusedSectionVars false
namespace AllWays
variable {R : Type*} [Ring R] [StarRing R]
theorem both_orders (u v : R) (o : u * v = -(v * u)) : u * v + v * u = 0 := by rw [o]; exact neg_add_cancel _
/-- a start without rounds with the thing u at its root; j and n: how many ways J and N have -/
inductive Start : R → R → R → ℕ → ℕ → Prop
  | thing {u : R} : star u = -u → u * u = -1 → Start u 1 1 1 1
  | join {w J N u J' N' : R} {j n j' n' : ℕ} : Start w J N j n → Start u J' N' j' n' → w * u = -(u * w) → Commute w J' → Commute w N' →
      Commute J u → Commute J J' → Commute J N' → Commute N u → Commute N J' → Commute N N' → Commute J (star J') → Commute N (star J') → Commute N (star N') →
      Start w (J * (J' + u * N')) (N * J') (j * (j' + n')) (n * j')
/-- what holds at each root -/
structure Good (u J N : R) (j n : ℕ) : Prop where
  s : star u = -u
  q : u * u = -1
  c : Commute u N
  jj : J * star J = j
  nn : N * star N = n
  x : u * N * star J = J * star N * u
theorem cstar {a b : R} (h : Commute a b) : Commute (star a) (star b) := by
  have := congrArg star h.eq; simp only [star_mul] at this; exact this.symm
theorem flip {u N : R} (s : star u = -u) (c : Commute u N) : Commute u (star N) := by
  have := cstar c; rw [s] at this; exact (Commute.neg_left_iff).1 this
theorem number {u N : R} {n : ℕ} (nn : N * star N = n) (s : star u = -u) (q : u * u = -1) : u * N * (star N * star u) = (n : R) := by
  have c : u * (n : R) = n * u := (Nat.cast_commute n u).symm.eq
  rw [show u * N * (star N * star u) = u * (N * star N) * star u by noncomm_ring, nn, s, c, mul_assoc, mul_neg, q, neg_neg, mul_one]
theorem good {u J N : R} {j n : ℕ} (h : Start u J N j n) : Good u J N j n := by
  induction h with
  | thing s q => exact ⟨s, q, Commute.one_right _, by simp, by simp, by simp⟩
  | @join w J N u J' N' j n j' n' _ _ wu wJ wN Ju JJ JN Nu NJ NN Js Ns Nss a b =>
    have all : (J' + u * N') * star (J' + u * N') = ((j' + n' : ℕ) : R) := by
      have e : u * N' * (star N' * star u) = (n' : R) := number b.nn b.s b.q
      have f : J' * (star N' * star u) = -(u * N' * star J') := by rw [b.s, mul_neg, mul_neg, ← mul_assoc, ← b.x]
      rw [star_add, star_mul, add_mul, mul_add, mul_add, b.jj, e, f]; push_cast; abel
    have cJ : Commute J (J' + u * N') := JJ.add_right (Ju.mul_right JN)
    refine ⟨a.s, a.q, a.c.mul_right wJ, ?_, ?_, ?_⟩
    · rw [star_mul, show J * (J' + u * N') * (star (J' + u * N') * star J) = J * ((J' + u * N') * star (J' + u * N')) * star J by noncomm_ring, all, show J * ((j' + n' : ℕ) : R) = ((j' + n' : ℕ) : R) * J from (Nat.cast_commute _ J).symm.eq, mul_assoc, a.jj, ← Nat.cast_mul, mul_comm]
    · rw [star_mul, show N * J' * (star J' * star N) = N * (J' * star J') * star N by noncomm_ring, b.jj, show N * (j' : R) = j' * N from (Nat.cast_commute _ N).symm.eq, mul_assoc, a.nn, ← Nat.cast_mul, mul_comm]
    · -- the one thing to see: w goes past a branch and turns what it undoes into what it does
      have sJ' : Commute w (star J') := flip a.s wJ
      have sN' : Commute w (star N') := flip a.s wN
      have past : w * (J' * star (J' + u * N')) = (J' + u * N') * star J' * w := by
        rw [star_add, star_mul, b.s, mul_add, add_mul, add_mul, mul_add]
        have e1 : w * (J' * star J') = J' * star J' * w := by rw [← mul_assoc, wJ.eq, mul_assoc, sJ'.eq, mul_assoc]
        have e2 : w * (J' * (star N' * -u)) = J' * star N' * (u * w) := by
          rw [show w * (J' * (star N' * -u)) = -(w * J' * star N' * u) by noncomm_ring, wJ.eq, show J' * w * star N' * u = J' * (w * star N') * u by noncomm_ring, sN'.eq, show J' * (star N' * w) * u = J' * star N' * (w * u) by noncomm_ring, wu]; noncomm_ring
        rw [e1, e2, b.x, ← mul_assoc]
      have cN : Commute N (J' * star (J' + u * N')) := by
        rw [star_add, star_mul, b.s]; exact NJ.mul_right (Ns.add_right (Nss.mul_right (Nu.neg_right)))
      have cX : Commute J ((J' + u * N') * star J') := cJ.mul_right Js
      calc w * (N * J') * star (J * (J' + u * N')) = w * (N * (J' * star (J' + u * N'))) * star J := by rw [star_mul]; noncomm_ring
        _ = w * (J' * star (J' + u * N')) * (N * star J) := by rw [cN.eq]; noncomm_ring
        _ = (J' + u * N') * star J' * (w * N * star J) := by rw [past]; noncomm_ring
        _ = (J' + u * N') * star J' * J * star N * w := by rw [a.x]; noncomm_ring
        _ = J * (J' + u * N') * star (N * J') * w := by rw [← cX.eq, star_mul]; noncomm_ring
theorem all_ways_turn {u J N : R} {j n : ℕ} (h : Start u J N j n) : (J + u * N) * star (J + u * N) = ((j + n : ℕ) : R) := by
  have b := good h
  have e : u * N * (star N * star u) = (n : R) := number b.nn b.s b.q
  have f : J * (star N * star u) = -(u * N * star J) := by rw [b.s, mul_neg, mul_neg, ← mul_assoc, ← b.x]
  rw [star_add, star_mul, add_mul, mul_add, mul_add, b.jj, e, f]; push_cast; abel
end AllWays
#print axioms AllWays.both_orders
#print axioms AllWays.good
#print axioms AllWays.all_ways_turn
