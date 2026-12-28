/-
Copies.lean -- can two copies of one meaning ever differ, and can that give exactly three?
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
set_option maxRecDepth 100000
namespace Copies

/-! ## 1. No reading built from comparisons tells copies apart. Any size, any depth. -/
section Read
variable {V I : Type} (B : V → V → Bool) (m : I → V)
/-- every question Obelisk can write: compare with an item, constants, `other` and `change` -/
inductive Q (I : Type) | input (k : I) | const (c : Bool) | other (p q : Q I) | change (p q : Q I)
def ask : Q I → I → Bool
  | .input k, i => B (m k) (m i)
  | .const c, _ => c
  | .other p q, i => xor (ask p i) (ask q i)
  | .change p q, i => ask p i && ask q i
theorem copies_read_alike (i j : I) (h : m i = m j) : ∀ q : Q I, ask B m q i = ask B m q j
  | .input k => by simp [ask, h]
  | .const c => rfl
  | .other p q => by simp [ask, copies_read_alike i j h p, copies_read_alike i j h q]
  | .change p q => by simp [ask, copies_read_alike i j h p, copies_read_alike i j h q]
/-- they also act alike: a turn by either copy does the same thing to everything -/
theorem copies_act_alike (add : V → V → V) (i j : I) (h : m i = m j) (x : V) :
    (if B (m i) x then add x (m i) else x) = (if B (m j) x then add x (m j) else x) := by rw [h]
end Read

/-! ## 2. The sign. "a then b" and "b then a" make two copies of one meaning with opposite signs. -/
structure T where (a b c d : Int) deriving DecidableEq
def mul (m n : T) : T := ⟨m.a*n.a + m.b*n.c, m.a*n.b + m.b*n.d, m.c*n.a + m.d*n.c, m.c*n.b + m.d*n.d⟩
def neg (m : T) : T := ⟨-m.a, -m.b, -m.c, -m.d⟩
def X : T := ⟨0, 1, 1, 0⟩
def Z : T := ⟨1, 0, 0, -1⟩
def E : T := ⟨1, 0, 0, 1⟩
def all : List T := [E, neg E, X, neg X, Z, neg Z, mul X Z, mul Z X]
/-- what a comparison sees of a signed word: does it swap with X, does it swap with Z -/
def meaning (w : T) : Bool × Bool := (mul w X != mul X w, mul w Z != mul Z w)
theorem two_orders_one_meaning : meaning (mul X Z) = meaning (mul Z X) ∧ mul Z X = neg (mul X Z) ∧ mul X Z ≠ mul Z X := by decide
theorem closed : ∀ p ∈ all, ∀ q ∈ all, mul p q ∈ all := by decide
/-- every meaning has exactly two signed forms, never three -/
theorem two_signs : ∀ p ∈ all, (all.filter fun q => meaning q == meaning p).length = 2 := by decide

/-! ## 3. A hidden second pair. Bits 0,1 = the pair that is read; bits 2,3 = the hidden pair. -/
def bit (w i : Nat) : Nat := (w >>> i) % 2
def B (x y : Nat) : Bool :=
  (bit x 0 * bit y 1 + bit x 1 * bit y 0 + bit x 2 * bit y 3 + bit x 3 * bit y 2) % 2 == 1
def turn (a x : Nat) : Nat := if B a x then x ^^^ a else x
/-- the read pair cannot tell the four hidden values apart -/
theorem hidden_unseen : ∀ a v h k : Fin 4, B a.val (v.val + 4 * h.val) = B a.val (v.val + 4 * k.val) := by decide
/-- the hidden pair can: the four split into the blank one and three of one kind -/
theorem one_plus_three : ∀ v h k : Fin 4, h.val ≠ 0 → k.val ≠ 0 →
    (∀ a : Fin 4, turn (4 * a.val) v.val = v.val) ∧
    (h = k ∨ turn (4 * (h.val ^^^ k.val)) (v.val + 4 * h.val) = v.val + 4 * k.val) := by decide

/-! ## 4. Every clean count is a power of two, so three only comes from four with one left out. -/
theorem never_three : ∀ s : Nat, 2 ^ s ≠ 3
  | 0 => by decide
  | 1 => by decide
  | s + 2 => by
      have : 1 ≤ 2 ^ s := Nat.one_le_two_pow
      have e : 2 ^ (s + 2) = 4 * 2 ^ s := by rw [Nat.pow_add, Nat.mul_comm]
      omega
theorem four_less_one : ∀ s : Nat, 4 ^ s - 1 = 3 ↔ s = 1
  | 0 => by decide
  | 1 => by decide
  | s + 2 => by
      have : 1 ≤ 4 ^ s := Nat.pos_pow_of_pos s (by decide)
      have e : 4 ^ (s + 2) = 16 * 4 ^ s := by rw [Nat.pow_add, Nat.mul_comm]
      constructor
      · intro h; rw [e] at h; omega
      · intro h; omega

/-! ## 5. Masses. If one hidden meaning is kept, three different masses are possible (here 0, 2, 3). -/
def M : Fin 3 → Fin 3 → Int := fun i j => if i = 0 ∨ j = 0 then 1 else if i = j then 2 else 0
def app (v : Fin 3 → Int) (i : Fin 3) : Int := M i 0 * v 0 + M i 1 * v 1 + M i 2 * v 2
def sw : Fin 3 → Fin 3 := fun i => if i = 1 then 2 else if i = 2 then 1 else 0
def u0 : Fin 3 → Int := fun i => if i = 0 then 2 else -1
def u2 : Fin 3 → Int := fun i => if i = 0 then 0 else if i = 1 then 1 else -1
theorem three_masses : (∀ i j, M (sw i) (sw j) = M i j) ∧
    (∀ i, app u0 i = 0 * u0 i) ∧ (∀ i, app u2 i = 2 * u2 i) ∧ (∀ i, app (fun _ => 1) i = 3 * 1) := by decide

#print axioms copies_read_alike
#print axioms copies_act_alike
#print axioms two_orders_one_meaning
#print axioms two_signs
#print axioms hidden_unseen
#print axioms one_plus_three
#print axioms never_three
#print axioms four_less_one
#print axioms three_masses
end Copies
