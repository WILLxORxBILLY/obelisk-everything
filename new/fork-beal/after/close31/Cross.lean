import Std

namespace Crossing
def corner (u v c i j : Bool) := ((u ^^ i) && (v ^^ j)) ^^ c

theorem missing (u v c : Bool)
    (a : corner u v c true false = false)
    (b : corner u v c false true = false)
    (d : corner u v c true true = false) :
    u = true ∧ v = true ∧ c = false ∧ corner u v c false false = true := by
  cases u <;> cases v <;> cases c <;> simp_all [corner]

-- An idempotent on a direct sum with no within-block component is zero.
-- Here each summand may include unrelated coordinates sent to zero.
theorem offDiagonal {A B : Type} [Zero A] [Zero B]
    (f : A → B) (g : B → A) (hf : f 0 = 0) (hg : g 0 = 0)
    (hid : ∀ x y, (g (f x), f (g y)) = (g y, f x)) :
    (∀ x, f x = 0) ∧ (∀ y, g y = 0) := by
  constructor
  · intro x
    have h := congrArg Prod.snd (hid x 0)
    simpa [hg,hf] using h.symm
  · intro y
    have h := congrArg Prod.fst (hid 0 y)
    simpa [hg,hf] using h.symm

theorem opposite (r s u v : Bool) :
    (((u ^^ r) && (v ^^ s)) ^^ (u && v)) =
      (((r && v) ^^ (s && u)) ^^ (r && s)) := by
  cases r <;> cases s <;> cases u <;> cases v <;> decide

-- Three attained h values identify an affine slope.
def lin (a b c i j : Bool) := ((a && i) ^^ (b && j)) ^^ c
theorem slopes (a b c : Bool)
    (x : lin a b c false true = false)
    (y : lin a b c true false = false)
    (z : lin a b c true true = false) :
    a = false ∧ b = false ∧ c = false := by
  cases a <;> cases b <;> cases c <;> simp_all [lin]

-- A full image together with an actual extra point defeats parity.
theorem extra {A X : Type} (p : A → X) (f : A → Bool) (c : X → Bool)
    (E : X → Prop) (onto : ∀ x, ∃ a, p a = x)
    (support : ∀ a, E (p a) → f a = false)
    (graded : ∀ a, c (p a) = !(f a))
    (w : X) (hw : E w) (he : c w = false) : False := by
  obtain ⟨a,ha⟩ := onto w
  have h := graded a
  rw [support a (by rw [ha]; exact hw), ha, he] at h
  contradiction

theorem price (n : Nat) (floor : 4453 ≤ n) (excluded : n ≠ 4453)
    (attained : n ≤ 90 + 4225 + 8 + 131) : n = 4454 := by omega
end Crossing
#print axioms Crossing.missing
#print axioms Crossing.offDiagonal
#print axioms Crossing.opposite
#print axioms Crossing.slopes
#print axioms Crossing.extra
#print axioms Crossing.price
