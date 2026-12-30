import Mathlib
/-! # A check of a claim from another session: on a row the register's own turn gives the act "new = the two neighbours - old". Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
A meaning is a set of places (true = it is in). The item i-j is the pair {i, j}. Two meanings are other when they share an odd number of places. The turn by an item adds it to each meaning that is other to it. -/
namespace Row
/-- the turn of a by the item i-j -/
def turn {P : Type*} [DecidableEq P] (i j : P) (a : P → Bool) : P → Bool := fun x => xor (a x) ((xor (a i) (a j)) && (decide (x = i) || decide (x = j)))
/-- 1. The turn swaps the places i and j in every meaning, and does nothing else. -/
theorem turn_is_swap {P : Type*} [DecidableEq P] (i j : P) (a : P → Bool) : turn i j a = a ∘ Equiv.swap i j := by
  funext x; simp only [turn, Function.comp]
  by_cases h : x = i
  · subst h; rw [Equiv.swap_apply_left]; cases a x <;> cases a j <;> simp
  · by_cases k : x = j
    · subst k; rw [Equiv.swap_apply_right]; cases a i <;> cases a x <;> simp
    · rw [Equiv.swap_apply_of_ne_of_ne h k]; simp [h, k]
/-- at the beat t each place x changes with its partner: x + 1 if x + t is even, x - 1 if it is odd -/
def partner (t x : ℤ) : ℤ := if (x + t) % 2 = 0 then x + 1 else x - 1
theorem partner_back (t x : ℤ) : partner t (partner t x) = x := by unfold partner; split_ifs <;> omega
/-- 2. The wave. Whatever stands at the places at first: if at every beat all partners swap, then F(t+2, x) = F(t+1, x-1) + F(t+1, x+1) - F(t, x). -/
theorem wave (F : ℤ → ℤ → ℤ) (h : ∀ t x, F (t + 1) x = F t (partner t x)) (t x : ℤ) : F (t + 2) x = F (t + 1) (x - 1) + F (t + 1) (x + 1) - F t x := by
  rw [show t + 2 = t + 1 + 1 by ring, h (t + 1) x, h t (x - 1), h t (x + 1), h t (partner (t + 1) x)]
  unfold partner; split_ifs <;> first | omega | (ring_nf; try omega)
/-- 3. But no more than that: the turn only carries things. Nothing that stands at a place is ever spread over two. So on a row a mark at one place stays one mark. -/
theorem one_mark (t x y : ℤ) (h : partner t x = partner t y) : x = y := by rw [← partner_back t x, h, partner_back]
end Row
#print axioms Row.turn_is_swap
#print axioms Row.wave
#print axioms Row.one_mark
