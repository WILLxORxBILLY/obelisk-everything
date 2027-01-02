/-
Ledger.lean -- follow Obelisk's own start and decisions: how many other pairs are there?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace Ledger

def bit (w i : Nat) : Nat := (w >>> i) % 2
/-- comparison on one pair, profiles 0..3 -/
def B (x y : Nat) : Bool := (bit x 0 * bit y 1 + bit x 1 * bit y 0) % 2 == 1

/-- Reading I: an item is a derivation. Start with the witnessed pair `a`, `b` (F2). -/
inductive Item | a | b | trace (u v : Item)
  deriving DecidableEq
open Item
/-- a trace has an old meaning: the fusion of the two it compares (F7) -/
def meaning : Item → Nat
  | a => 1 | b => 2 | trace u v => meaning u ^^^ meaning v
/-- the one bit kept beyond the profile: has a positive comparison acted? -/
def acted : Item → Bool
  | a => false | b => false | trace _ _ => true

theorem xor4 : ∀ x y : Fin 4, x.val ^^^ y.val < 4 := by decide
/-- 1. Every item ever made keeps a meaning of the first pair. No second pair appears, at any depth. -/
theorem stays_in_first_pair : ∀ i : Item, meaning i < 4
  | a => by decide
  | b => by decide
  | trace u v => xor4 ⟨_, stays_in_first_pair u⟩ ⟨_, stays_in_first_pair v⟩

/-- 2. Premise A is already true on ONE pair, for items: different, silent, neither is nothing. -/
theorem A_holds_for_items :
    a ≠ trace b (trace a b) ∧ B (meaning a) (meaning (trace b (trace a b))) = false ∧
    meaning a ≠ 0 ∧ meaning (trace b (trace a b)) ≠ 0 := by decide
/-- 3. and no comparison, with any item, tells those two apart. -/
theorem no_comparison_tells_them_apart (k : Item) :
    B (meaning k) (meaning a) = B (meaning k) (meaning (trace b (trace a b))) := rfl
/-- 4. although the kept bit does. -/
theorem the_bit_does : acted a ≠ acted (trace b (trace a b)) := by decide
/-- 5. For meanings, A is false on one pair: silent and real means the same meaning. -/
theorem A_fails_for_meanings : ∀ x y : Fin 4, x.val ≠ 0 → y.val ≠ 0 → B x y = false → x = y := by decide
/-- 6. Premise B is already true on one pair: is, isn't and both are all reached. -/
theorem B_holds : ∀ m : Fin 4, m.val ≠ 0 →
    meaning a = m.val ∨ meaning b = m.val ∨ meaning (trace a b) = m.val := by decide

/-- 6b. The loophole closes. In ANY frame a comparison reads a trace as the XOR of its reads of the
two things compared (F7, F8). No such reading can be the acted bit: two acted things would cancel. -/
theorem no_comparison_reads_the_bit (f : Item → Bool)
    (hf : ∀ u v, f (trace u v) = xor (f u) (f v)) : ¬ ∀ i, f i = acted i := by
  intro h
  have h1 := h (trace a b); have h2 := h (trace b (trace a b))
  have h3 := h (trace (trace a b) (trace b (trace a b)))
  rw [hf, h1, h2] at h3
  exact absurd h3 (by decide)
/-- that trace is a legal one: the two acted things compare positively -/
theorem legal : B (meaning (trace a b)) (meaning (trace b (trace a b))) = true := by decide
/-- 6c. In any frame, whatever reads 0 on the first pair reads 0 on everything ever made from it. -/
theorem outside_never_seen (f : Item → Bool) (hf : ∀ u v, f (trace u v) = xor (f u) (f v))
    (ha : f a = false) (hb : f b = false) : ∀ i, f i = false
  | a => ha
  | b => hb
  | trace u v => by rw [hf, outside_never_seen f hf ha hb u, outside_never_seen f hf ha hb v]; rfl

/-! 7. The reader lemma, any size. If a pair (p, q) cannot tell u from v but some w can,
then d = u + v and w' (w corrected by p and q) form a SECOND other pair, silent to the first. -/
section Reader
variable {V : Type} (add : V → V → V) (C : V → V → Bool) (s : Bool → V → V)
variable (sym : ∀ x y, C x y = C y x) (self : ∀ x, C x x = false)
variable (lin : ∀ x y z, C x (add y z) = xor (C x y) (C x z))
variable (sc : ∀ x c y, C x (s c y) = (c && C x y))
include sym self lin sc
theorem reader_forces_second_pair (p q u v w : V) (hpq : C p q = true)
    (hp : C p u = C p v) (hq : C q u = C q v) (hw : C w u ≠ C w v) :
    C p (add u v) = false ∧ C q (add u v) = false ∧
    C p (add w (add (s (C w q) p) (s (C w p) q))) = false ∧
    C q (add w (add (s (C w q) p) (s (C w p) q))) = false ∧
    C (add u v) (add w (add (s (C w q) p) (s (C w p) q))) = true := by
  have hqp : C q p = true := by rw [sym]; exact hpq
  have e1 : C p w = C w p := sym p w
  have e2 : C q w = C w q := sym q w
  have l2 : ∀ x, C (add u v) x = xor (C x u) (C x v) := fun x => by rw [sym, lin]
  have z : xor (C w u) (C w v) = true := by
    revert hw; cases C w u <;> cases C w v <;> simp
  refine ⟨by rw [lin, hp]; simp, by rw [lin, hq]; simp, ?_, ?_, ?_⟩
  · rw [lin, lin, sc, sc, self, hpq, e1]; cases C w q <;> cases C w p <;> rfl
  · rw [lin, lin, sc, sc, self, hqp, e2]; cases C w q <;> cases C w p <;> rfl
  · rw [lin, lin, sc, sc, l2 w, l2 p, l2 q, hp, hq, z]; cases C w q <;> cases C w p <;> simp
end Reader

#print axioms stays_in_first_pair
#print axioms A_holds_for_items
#print axioms no_comparison_tells_them_apart
#print axioms A_fails_for_meanings
#print axioms B_holds
#print axioms no_comparison_reads_the_bit
#print axioms outside_never_seen
#print axioms reader_forces_second_pair
end Ledger
