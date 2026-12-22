import Sensor
namespace Succession
open ObeliskV6.Bridges.QuaternionClass (Q mul)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X)
open Obelisk.Readings.MixedWrites.Persistent (F V)

def frame (x y u : Q) : Q :=
  match u.val with
  | 0 => 0 | 1 => x | 2 => y | 3 => mul x y
  | 4 => 4 | 5 => neg x | 6 => neg y | _ => neg (mul x y)
def Indep (x y : Q) := axis x ≠ 0 ∧ axis y ≠ 0 ∧ axis x ≠ axis y
def Neutral (p : Q → Q → Q → Bool) :=
  ∀ x y, Indep x y → ∀ a b c, p (frame x y a) (frame x y b) (frame x y c) = p a b c
def Exchange (p : Q → Q → Q → Bool) :=
  ∀ x y z, across x y z → p y x z = !(p x y z)

set_option maxHeartbeats 12000000
theorem neutral : Neutral ordered := by
  have h : ∀ x y : Q, axis x ≠ 0 → axis y ≠ 0 → axis x ≠ axis y →
      (∀ u v, frame x y (mul u v) = mul (frame x y u) (frame x y v)) ∧
      (∀ u v, frame x y u = frame x y v → u = v) := by decide +kernel
  intro x y t a b c
  obtain ⟨m,i⟩ := h x y t.1 t.2.1 t.2.2
  unfold ordered
  rw [← m]
  exact decide_eq_decide.mpr ⟨i _ _,congrArg (frame x y)⟩

theorem exchange : Exchange ordered := fun x y z t => (table x y z t).1

theorem uniqueOrder {p : Q → Q → Q → Bool} (n : Neutral p) (e : Exchange p)
    {x y z : Q} (t : across x y z) :
    p x y z = if ordered x y z then p 1 2 3 else !(p 1 2 3) := by
  have i : Indep x y := ⟨t.1,t.2.1,t.2.2.2.2⟩
  cases h : ordered x y z
  · have a := exchange x y z t
    rw [h] at a
    have v : mul y x = z := of_decide_eq_true a
    have w : p y x (mul y x) = p 1 2 3 :=
      n y x ⟨i.2.1,i.1,Ne.symm i.2.2⟩ 1 2 3
    rw [v,e x y z t] at w
    simp [← w]
  · have v : mul x y = z := of_decide_eq_true h
    have w : p x y (mul x y) = p 1 2 3 := n x y i 1 2 3
    rw [v] at w
    exact w

-- A coincident pair gives no exchange-covariant choice at all.
theorem equalSites (p : X → X → X → Bool) (x y : X) :
    p x x y ≠ !(p x x y) := by cases p x x y <;> decide
