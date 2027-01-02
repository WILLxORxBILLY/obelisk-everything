/-
Sums.lean -- what turns single words into the sums that the strong force's algebra needs?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
Two pairs. Bits of a profile: 0 = X1, 1 = Z1, 2 = X2, 3 = Z2. So Z1 = 2, Z2 = 8, Z1Z2 = 10.
-/
set_option maxRecDepth 100000
namespace Sums

def bit (w i : Nat) : Nat := (w >>> i) % 2
def B (x y : Nat) : Bool :=
  (bit x 0 * bit y 1 + bit x 1 * bit y 0 + bit x 2 * bit y 3 + bit x 3 * bit y 2) % 2 == 1

/-! ## 1. Single words are not enough. -/
/-- a word silent to the whole silent set {Z1, Z2, Z1Z2} is already in it (or is nothing) -/
theorem words_alone : ∀ w : Fin 16, B w.val 2 = false → B w.val 8 = false →
    w.val = 0 ∨ w.val = 2 ∨ w.val = 8 ∨ w.val = 10 := by decide

/-! ## 2. The pool. Add the three silent words with equal weight and read it on the four sharp states. -/
/-- reading of Z on a bit: +1 or -1 -/
def z (b : Nat) : Int := 1 - 2 * (b : Int)
def read (w1 w2 w3 : Int) (s : Nat) : Int :=
  w1 * z (bit s 0) + w2 * z (bit s 1) + w3 * (z (bit s 0) * z (bit s 1))
theorem pool_reads : read 1 1 1 0 = 3 ∧ read 1 1 1 1 = -1 ∧ read 1 1 1 2 = -1 ∧ read 1 1 1 3 = -1 := by decide

/-- 3. The three states 1, 2, 3 read alike exactly when the three weights are equal. -/
theorem alike_iff_equal_weights (a b c : Int) :
    ((-a + b - c = a - b - c) ∧ (a - b - c = -a - b + c)) ↔ (a = b ∧ b = c) := by omega
/-- the formulas above are the readings -/
theorem readings (a b c : Int) : read a b c 0 = a + b + c ∧ read a b c 1 = -a + b - c ∧
    read a b c 2 = a - b - c ∧ read a b c 3 = -a - b + c := by
  simp only [read, z, show bit 0 0 = 0 from rfl, show bit 0 1 = 0 from rfl, show bit 1 0 = 1 from rfl,
    show bit 1 1 = 0 from rfl, show bit 2 0 = 0 from rfl, show bit 2 1 = 1 from rfl,
    show bit 3 0 = 1 from rfl, show bit 3 1 = 1 from rfl]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-! ## 4. No priority forces equal weights: two moves keep every comparison and mix the three words. -/
def m1 (w : Nat) : Nat := bit w 0 + 2 * ((bit w 1 + bit w 3) % 2) + 4 * ((bit w 2 + bit w 0) % 2) + 8 * bit w 3
def m2 (w : Nat) : Nat := (bit w 0 + bit w 2) % 2 + 2 * bit w 1 + 4 * bit w 2 + 8 * ((bit w 3 + bit w 1) % 2)
theorem moves_keep_comparison : ∀ x y : Fin 16,
    B (m1 x.val) (m1 y.val) = B x.val y.val ∧ B (m2 x.val) (m2 y.val) = B x.val y.val := by decide
theorem moves_mix : m1 2 = 2 ∧ m1 8 = 10 ∧ m1 10 = 8 ∧ m2 8 = 8 ∧ m2 2 = 10 ∧ m2 10 = 2 := by decide
theorem equal_weights_forced (f : Nat → Int) (h1 : ∀ w, f (m1 w) = f w) (h2 : ∀ w, f (m2 w) = f w) :
    f 2 = f 8 ∧ f 8 = f 10 := by
  have a : f 10 = f 8 := h1 8
  have b : f 10 = f 2 := h2 2
  exact ⟨b.symm.trans a, a.symm⟩

/-! ## 5. What is silent to the pool: exactly the tables that keep state 0 apart and mix 1, 2, 3 freely. -/
def d (i : Fin 4) : Int := if i = 0 then 3 else -1
theorem silent_to_pool (M : Fin 4 → Fin 4 → Int) :
    (∀ i j, d i * M i j = M i j * d j) ↔ (∀ j, j ≠ 0 → M 0 j = 0 ∧ M j 0 = 0) := by
  constructor
  · intro h j hj
    have a := h 0 j; have b := h j 0
    simp only [d, hj, if_true, if_false] at a b
    constructor <;> omega
  · intro h i j
    by_cases hi : i = 0 <;> by_cases hj : j = 0
    · subst hi; subst hj; exact Int.mul_comm _ _
    · subst hi; rw [(h j hj).1]; simp
    · subst hj; rw [(h i hi).2]; simp
    · simp only [d, hi, hj, if_false]; exact Int.mul_comm _ _

/-- 6. Example: XX is not silent to the pool, YY is not, and their equal sum is. -/
def XX : Fin 4 → Fin 4 → Int := fun i j => if i.val + j.val = 3 then 1 else 0
def YY : Fin 4 → Fin 4 → Int := fun i j => if i.val + j.val = 3 then (if i = 0 ∨ j = 0 then -1 else 1) else 0
def silent (M : Fin 4 → Fin 4 → Int) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    if hi : i < 4 then if hj : j < 4 then d ⟨i, hi⟩ * M ⟨i, hi⟩ ⟨j, hj⟩ == M ⟨i, hi⟩ ⟨j, hj⟩ * d ⟨j, hj⟩ else true else true
theorem only_the_sum : silent XX = false ∧ silent YY = false ∧ silent (fun i j => XX i j + YY i j) = true := by decide

/-- 7. On r pairs an equal pool of a full silent set leaves 2^r - 1 states alike. That is three only at r = 2. -/
theorem three_only_at_two : ∀ r : Nat, 2 ^ r - 1 = 3 ↔ r = 2
  | 0 => by decide
  | 1 => by decide
  | 2 => by decide
  | r + 3 => by
      have : 1 ≤ 2 ^ r := Nat.one_le_two_pow
      have e : 2 ^ (r + 3) = 8 * 2 ^ r := by rw [Nat.pow_add, Nat.mul_comm]
      constructor
      · intro h; rw [e] at h; omega
      · intro h; omega

#print axioms words_alone
#print axioms pool_reads
#print axioms readings
#print axioms alike_iff_equal_weights
#print axioms moves_keep_comparison
#print axioms equal_weights_forced
#print axioms silent_to_pool
#print axioms only_the_sum
#print axioms three_only_at_two
end Sums
