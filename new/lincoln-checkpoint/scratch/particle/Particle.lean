/-
Particle.lean -- what in Obelisk meets the physicist's test for a particle?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace Particle

def bit (w i : Nat) : Nat := (w >>> i) % 2
def B (x y : Nat) : Bool :=
  (bit x 0 * bit y 1 + bit x 1 * bit y 0 + bit x 2 * bit y 3 + bit x 3 * bit y 2) % 2 == 1
def turn (a x : Nat) : Nat := if B a x then x ^^^ a else x

/-! ## 1. One thing alone holds no distinction; it takes a pair. -/
theorem alone_is_silent : ∀ x : Fin 16, B x.val x.val = false := by decide

/-! ## 2. One kind. On one pair any real meaning can be turned into any other, and never into nothing. -/
theorem one_kind : ∀ x y : Fin 4, x.val ≠ 0 → y.val ≠ 0 →
    (x = y ∨ turn (x.val ^^^ y.val) x.val = y.val) := by decide
theorem never_nothing : ∀ a x : Fin 16, x.val ≠ 0 → turn a.val x.val ≠ 0 := by decide

/-! ## 3. One pair cannot be split into two parts that leave each other alone. Two pairs can. -/
theorem one_pair_does_not_split : ∀ x y : Fin 4, x.val ≠ 0 → y.val ≠ 0 → x ≠ y → B x.val y.val = true := by decide
/-- actors inside the first pair never touch the second pair, and the other way round -/
theorem two_pairs_leave_each_other_alone : ∀ a x : Fin 4,
    turn a.val (4 * x.val) = 4 * x.val ∧ turn (4 * a.val) x.val = x.val := by decide

/-! ## 4. The sign needs two states. With one state (plain numbers) XZ = -ZX is impossible. -/
theorem one_state_cannot (x z : Int) (hx : x * x = 1 ∨ x * x = -1) (hz : z * z = 1 ∨ z * z = -1) :
    x * z ≠ -(z * x) := by
  intro h
  rw [Int.mul_comm z x] at h
  have h0 : x * z = 0 := by omega
  rcases Int.mul_eq_zero.mp h0 with e | e
  · subst e; simp at hx
  · subst e; simp at hz

/-- 2 x 2 tables of whole numbers -/
structure T where (a b c d : Int) deriving DecidableEq
def mul (m n : T) : T := ⟨m.a*n.a + m.b*n.c, m.a*n.b + m.b*n.d, m.c*n.a + m.d*n.c, m.c*n.b + m.d*n.d⟩
def neg (m : T) : T := ⟨-m.a, -m.b, -m.c, -m.d⟩
def scale (k : Int) : T := ⟨k, 0, 0, k⟩
def X : T := ⟨0, 1, 1, 0⟩
def Z : T := ⟨1, 0, 0, -1⟩
def J : T := mul X Z
theorem two_states_can : mul X Z = neg (mul Z X) ∧ mul X X = scale 1 ∧ mul Z Z = scale 1 ∧ mul J J = scale (-1) := by decide

/-! ## 5. The half. Q = 1 + J is a quarter turn times the square root of 2.
Four of them bring every word back but leave the state with the sign -1. Eight bring the state back. -/
def Q : T := ⟨1 + J.a, J.b, J.c, 1 + J.d⟩
def pow (m : T) : Nat → T | 0 => scale 1 | n + 1 => mul m (pow m n)
theorem state_after_four : pow Q 4 = scale (-4) := by decide   -- (sqrt 2)^4 = 4, so the sign is -1
theorem state_after_eight : pow Q 8 = scale 16 := by decide    -- (sqrt 2)^8 = 16, so the sign is +1
/-- on words: after two quarter turns X has become -X; after four it is X again -/
theorem word_after_two : mul (pow Q 2) X = neg (mul X (pow Q 2)) := by decide
theorem word_after_four : mul (pow Q 4) X = mul X (pow Q 4) := by decide

/-! ## 6. More kinds appear only when something is kept. Keep meaning 1: it is one kind, 2 and 3 another. -/
theorem keeping_makes_kinds : turn 1 1 = 1 ∧ turn 1 2 = 3 ∧ turn 1 3 = 2 ∧
    (∀ a : Fin 4, turn a.val 1 = 1 → a.val = 0 ∨ a.val = 1) := by decide

#print axioms one_kind
#print axioms never_nothing
#print axioms one_pair_does_not_split
#print axioms two_pairs_leave_each_other_alone
#print axioms one_state_cannot
#print axioms two_states_can
#print axioms state_after_four
#print axioms word_after_four
#print axioms keeping_makes_kinds
end Particle
