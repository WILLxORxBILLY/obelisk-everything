/-! # One pair, everyone acting at once

Agent-written, Dec 26, 2026. Lean 4.15.0 core only.

The labels of one pair are 0, a = 1, b = 2, a + b = 3 (XOR). A world holds `p` items meaning a, `q` meaning b
and `r` meaning a + b. If every item other to `x` adds itself to `x` at once, only the odd counts matter. -/
namespace Together
def B (x y : Fin 4) : Bool := x != 0 && y != 0 && x != y
def add (x y : Fin 4) : Fin 4 := ⟨(x.val ^^^ y.val) % 4, Nat.mod_lt _ (by decide)⟩
def act (odd : Bool) (a x : Fin 4) : Fin 4 := if odd && B x a then a else 0
/-- all at once; `p q r` say which counts are odd -/
def all (p q r : Bool) (x : Fin 4) : Fin 4 := add x (add (act p 1 x) (add (act q 2 x) (act r 3 x)))
def turn (a x : Fin 4) : Fin 4 := if B x a then add x a else x

/-- **All at once is safe only when at most one meaning has an odd count.** Then it is nothing, or the turn
by that meaning. Otherwise two different things become one. -/
theorem safe_iff : ∀ p q r : Bool,
    ((∀ x y, all p q r x = all p q r y → x = y) ↔ ((p && q) || (p && r) || (q && r)) = false) := by decide
theorem safe_is_a_turn :
    (∀ x, all false false false x = x) ∧ (∀ x, all true false false x = turn 1 x) ∧
    (∀ x, all false true false x = turn 2 x) ∧ (∀ x, all false false true x = turn 3 x) := by decide

/-- counts in the process of step 58: the start, plus one item for each ordered positive comparison -/
def next (s c : Nat × Nat × Nat) : Nat × Nat × Nat :=
  (s.1 + 2 * (c.2.1 * c.2.2), s.2.1 + 2 * (c.1 * c.2.2), s.2.2 + 2 * (c.1 * c.2.1))
def counts (s : Nat × Nat × Nat) : Nat → Nat × Nat × Nat
  | 0 => s
  | n + 1 => next s (counts s n)
theorem as_in_step_58 : (List.range 5).map (counts (1, 1, 0)) =
    [(1, 1, 0), (1, 1, 2), (5, 5, 2), (21, 21, 50), (2101, 2101, 882)] := by decide
/-- the process never changes which counts are odd -/
theorem odd_stays (s : Nat × Nat × Nat) (n : Nat) :
    (counts s n).1 % 2 = s.1 % 2 ∧ (counts s n).2.1 % 2 = s.2.1 % 2 ∧ (counts s n).2.2 % 2 = s.2.2 % 2 := by
  cases n with
  | zero => exact ⟨rfl, rfl, rfl⟩
  | succ n => refine ⟨?_, ?_, ?_⟩ <;> simp only [counts, next] <;> omega
def odd (n : Nat) : Bool := n % 2 == 1
/-- **From one x and one y, acting all at once always merges the two**, at every round. -/
theorem always_merges (n : Nat) :
    let c := counts (1, 1, 0) n
    all (odd c.1) (odd c.2.1) (odd c.2.2) 1 = all (odd c.1) (odd c.2.1) (odd c.2.2) 2 := by
  obtain ⟨h1, h2, h3⟩ := odd_stays (1, 1, 0) n
  have e1 : odd (counts (1, 1, 0) n).1 = true := by simp only [odd, h1]; rfl
  have e2 : odd (counts (1, 1, 0) n).2.1 = true := by simp only [odd, h2]; rfl
  have e3 : odd (counts (1, 1, 0) n).2.2 = false := by simp only [odd, h3]; rfl
  simp only [e1, e2, e3]; decide
end Together
#print axioms Together.safe_iff
#print axioms Together.safe_is_a_turn
#print axioms Together.as_in_step_58
#print axioms Together.odd_stays
#print axioms Together.always_merges
