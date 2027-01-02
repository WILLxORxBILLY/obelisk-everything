/-
Threes.lean -- does anything in Obelisk count by threes, and what does it count?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace Threes

/-! ## 1. The law of threes, every size.
`turn a x` adds a to x when they are other (F18). Repeat "b, then a". -/
section Law
variable {V : Type} (add : V → V → V) (zero : V) (B : V → V → Bool)
def turn (a x : V) : V := if B a x = true then add x a else x
def step (a b x : V) : V := turn add B a (turn add B b x)
def rep (f : V → V) : Nat → V → V
  | 0, x => x
  | n + 1, x => f (rep f n x)

variable (comm : ∀ x y, add x y = add y x) (assoc : ∀ x y z, add (add x y) z = add x (add y z))
variable (self : ∀ x, add x x = zero) (addz : ∀ x, add x zero = x)
variable (sym : ∀ x y, B x y = B y x) (bself : ∀ x, B x x = false)
variable (lin : ∀ x y z, B x (add y z) = xor (B x y) (B x z))
include comm assoc self addz sym bself lin

/-- OTHER: three rounds bring everything back. -/
theorem other_three (a b : V) (h : B a b = true) (x : V) :
    step add B a b (step add B a b (step add B a b x)) = x := by
  have h' : B b a = true := by rw [sym]; exact h
  have k1 : ∀ p q, add (add p q) q = p := fun p q => by rw [assoc, self, addz]
  have k2 : ∀ p q r, add (add (add p q) r) q = add p r := fun p q r => by
    rw [assoc, comm r q, ← assoc, k1]
  cases p : B a x <;> cases q : B b x <;>
    simp [step, turn, lin, p, q, h, h', bself, k1, k2]

/-- SILENT: two rounds bring everything back. -/
theorem silent_two (a b : V) (h : B a b = false) (x : V) :
    step add B a b (step add B a b x) = x := by
  have h' : B b a = false := by rw [sym]; exact h
  have k1 : ∀ p q, add (add p q) q = p := fun p q => by rw [assoc, self, addz]
  have k2 : ∀ p q r, add (add (add p q) r) q = add p r := fun p q r => by
    rw [assoc, comm r q, ← assoc, k1]
  cases p : B a x <;> cases q : B b x <;>
    simp [step, turn, lin, p, q, h, h', bself, k1, k2]

/-- The cycle: a goes to b, b to a + b, a + b to a. -/
theorem cycle (a b : V) (h : B a b = true) :
    step add B a b a = b ∧ step add B a b b = add b a ∧ step add B a b (add b a) = a := by
  have h' : B b a = true := by rw [sym]; exact h
  have k1 : ∀ p q, add (add p q) q = p := fun p q => by rw [assoc, self, addz]
  have k3 : ∀ p q, add (add p q) p = q := fun p q => by rw [comm p q, k1]
  refine ⟨?_, ?_, ?_⟩ <;> simp [step, turn, lin, h, h', bself, k1, k3]

/-- **The law.** If a and b are other, n rounds return everything exactly when 3 divides n. -/
theorem other_iff_three (a b : V) (h : B a b = true) (n : Nat) :
    (∀ x, rep (step add B a b) n x = x) ↔ n % 3 = 0 := by
  have t := other_three add zero B comm assoc self addz sym bself lin a b h
  obtain ⟨c1, c2, _⟩ := cycle add zero B comm assoc self addz sym bself lin a b h
  have add3 : ∀ m x, rep (step add B a b) (m + 3) x = rep (step add B a b) m x := by
    intro m x
    induction m with
    | zero => exact t x
    | succ m ih => show step add B a b (rep _ (m + 3) x) = _; rw [ih]; rfl
  have red : ∀ q r x, rep (step add B a b) (r + 3 * q) x = rep (step add B a b) r x := by
    intro q; induction q with
    | zero => intro r x; rfl
    | succ q ih => intro r x; rw [show r + 3 * (q + 1) = (r + 3 * q) + 3 from by omega, add3, ih]
  have ab : b ≠ a := fun e => by rw [e, bself] at h; cases h
  have bab : add b a ≠ a := fun e => by
    have := lin a b a; rw [e, bself, h] at this; cases this
  have key : ∀ x, rep (step add B a b) n x = rep (step add B a b) (n % 3) x := fun x => by
    have := red (n / 3) (n % 3) x; rwa [show n % 3 + 3 * (n / 3) = n from by omega] at this
  constructor
  · intro hn
    have ha := (key a).symm.trans (hn a)
    have : n % 3 < 3 := Nat.mod_lt _ (by decide)
    match hr : n % 3, this with
    | 0, _ => rfl
    | 1, _ => rw [hr] at ha; exact absurd (c1.symm.trans ha) ab
    | 2, _ => rw [hr] at ha; exact absurd ((show rep (step add B a b) 2 a = add b a from by
        show step add B a b (step add B a b a) = _; rw [c1, c2]).symm.trans ha) bab
  · intro h0 x; rw [key, h0]; rfl
end Law

/-! ## 2. Reading copies. n copies of one thing, fused by XOR, show only whether n is odd (F7). -/
def fused (n : Nat) (v : Bool) : Bool := (List.replicate n v).foldl xor false
/-- one copy and three copies read the same, yet 3 divides only one of them -/
theorem one_reads_as_three : ∀ v : Bool, fused 1 v = fused 3 v := by decide
/-- a phase that counts by four (steps 5, 42) cannot count threes either: 3 and 7 agree -/
theorem fours_miss_threes : 3 % 4 = 7 % 4 ∧ 3 % 3 = 0 ∧ 7 % 3 ≠ 0 := by decide

/-! ## 3. Copies made by the process, one pair, starting with one of each meaning.
Actor and target kept apart: c becomes 2c^2 + 1. Each pair once: c becomes c^2 + 1. -/
def apart : Nat → Nat | 0 => 1 | n + 1 => 2 * (apart n * apart n) + 1
def once : Nat → Nat | 0 => 1 | n + 1 => once n * once n + 1
theorem apart_values : apart 1 = 3 ∧ apart 2 = 19 ∧ apart 3 = 723 := by decide
theorem once_values : once 1 = 2 ∧ once 2 = 5 ∧ once 3 = 26 := by decide

theorem sq_mod (c : Nat) : c * c % 3 = (c % 3) * (c % 3) % 3 := Nat.mul_mod _ _ _
/-- each pair once: the number of copies is NEVER a multiple of three -/
theorem once_never_threes : ∀ n, once n % 3 ≠ 0
  | 0 => by decide
  | n + 1 => by
      have s := sq_mod (once n)
      have : once n % 3 < 3 := Nat.mod_lt _ (by decide)
      show (once n * once n + 1) % 3 ≠ 0
      match h : once n % 3, this with
      | 0, _ => rw [h] at s; omega
      | 1, _ => rw [h] at s; omega
      | 2, _ => rw [h] at s; omega
/-- kept apart: three copies happen at round 1 and are gone at round 2, for good -/
theorem apart_grows : ∀ n, apart n < apart (n + 1) := by
  intro n; show apart n < 2 * (apart n * apart n) + 1
  rcases Nat.eq_zero_or_pos (apart n) with h | h
  · rw [h]; decide
  · have := Nat.mul_le_mul h (Nat.le_refl (apart n)); rw [Nat.one_mul] at this; omega

#print axioms other_three
#print axioms silent_two
#print axioms other_iff_three
#print axioms one_reads_as_three
#print axioms once_never_threes
#print axioms apart_grows
end Threes
