import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Card

namespace Aperture
set_option autoImplicit false

-- Arithmetic AND, sum and carry as used by the held-table source.
theorem carry (x y c : Bool) :
    x.toNat + y.toNat + c.toNat =
      (xor (xor x y) c).toNat +
      2 * (xor x (xor x y && xor x c)).toNat := by
  cases x <;> cases y <;> cases c <;> decide

-- Projection onto the actual recipient difference. The three columns carry
-- tags (1,0,0), (1,1,0), (1,0,1). A closed actor is removed before this test.
def header (a b c : Bool) : Bool × Bool × Bool :=
  if xor (xor a b) c then (true,b,c) else (false,false,false)

theorem first (a b c : Bool) :
    header a b c = (true,false,false) ↔ (a,b,c)=(true,false,false) := by
  cases a <;> cases b <;> cases c <;> decide
theorem second (a b c : Bool) :
    header a b c = (true,true,false) ↔ (a,b,c)=(false,true,false) := by
  cases a <;> cases b <;> cases c <;> decide
theorem third (a b c : Bool) :
    header a b c = (true,false,true) ↔ (a,b,c)=(false,false,true) := by
  cases a <;> cases b <;> cases c <;> decide
theorem silent (a b c : Bool) :
    header a b c = (false,false,false) ↔ xor (xor a b) c = false := by
  cases a <;> cases b <;> cases c <;> decide

theorem restore (r x p : Bool) :
    xor (xor r (p && x)) (p && x) = r := by
  cases r <;> cases x <;> cases p <;> decide

-- Affine transcript criterion on a full fault cube. Translation by the target
-- turns a collision anywhere into a collision on the intended service.
variable {n w : ℕ}
abbrev Vec (n : ℕ) := Fin n → Bool
def plus {m : ℕ} (x y : Vec m) : Vec m := fun i => xor (x i) (y i)
def Affine (f : Vec n → Vec w) : Prop :=
  ∀ a b c, f (plus (plus a b) c) = plus (plus (f a) (f b)) (f c)
theorem singleton (f : Vec n → Vec w) (a : Vec n) (hf : Affine f) :
    (∀ b, f b = f a → b = a) ↔ Function.Injective f := by
  constructor
  · intro h x y eq
    have H : plus (plus x y) a = a := by
      apply h
      rw [hf,eq]
      funext i
      simp [plus]
    funext i
    have hi := congrFun H i
    unfold plus at hi
    cases h₁ : x i <;> cases h₂ : y i <;> cases h₃ : a i <;> simp_all
  · intro h b eq
    exact h eq

theorem width (f : Vec n → Vec w) (a : Vec n) (hf : Affine f)
    (h : ∀ b, f b = f a → b = a) : n ≤ w := by
  have hcard := Fintype.card_le_of_injective f ((singleton f a hf).mp h)
  simp [Vec] at hcard
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hcard

theorem copy {X V : Type} {r : X → V} {paid : X → Bool} (x y : X)
    (e : r x = r y) (ne : paid x ≠ paid y) :
    ¬ ∃ g : V → Bool, ∀ z, g (r z) = paid z := by
  rintro ⟨g,h⟩
  exact ne ((h x).symm.trans ((congrArg g e).trans (h y)))

#print axioms carry
#print axioms first
#print axioms second
#print axioms third
#print axioms silent
#print axioms restore
#print axioms singleton
#print axioms width
#print axioms copy
end Aperture
