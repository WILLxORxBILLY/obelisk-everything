import Mathlib

namespace Ports
variable {X Y L Z : Type*}

/-- A supplied deterministic update and current observation descend to attained records. -/
theorem present (p : X → Y) (read : X → Z) (step : X → L → X) :
    (∃ r : Set.range p → Z, ∃ s : Set.range p → L → Set.range p,
      ∀ x, r ⟨p x, x, rfl⟩ = read x ∧ ∀ l, (s ⟨p x, x, rfl⟩ l).val = p (step x l)) ↔
    (∀ x y, p x = p y → read x = read y ∧ ∀ l, p (step x l) = p (step y l)) := by
  constructor
  · rintro ⟨r,s,h⟩ x y he
    have e : (⟨p x, x, rfl⟩ : Set.range p) = ⟨p y, y, rfl⟩ := Subtype.ext he
    constructor
    · rw [← (h x).1, ← (h y).1, e]
    · intro l
      rw [← (h x).2 l, ← (h y).2 l, e]
  · intro h
    choose a ha using (fun b : Set.range p => b.property)
    refine ⟨fun b => read (a b), fun b l => ⟨p (step (a b) l), _, rfl⟩, ?_⟩
    intro x
    exact h (a ⟨p x, x, rfl⟩) x (ha _)

/-- The five profile columns have only one nonempty relation. -/
def bit (x : Bool) (i : BitVec 4) : BitVec 4 := if x then i else 0

theorem columns : ∀ a b c d e : Bool,
    (bit a 1 ^^^ bit b 2 ^^^ bit c 7 ^^^ bit d 11 ^^^ bit e 15 = 0) ↔
    a = b ∧ b = c ∧ c = d ∧ d = e := by decide

theorem six_needed (p q r s : ℕ) (hp : 0<p) (hq : 0<q) (hr : 0<r) (hs : 0<s)
    (h1 : (p+q)%2=1) (h2 : (r+s)%2=1) : 6 ≤ p+q+r+s := by omega

theorem tilt (t : ℝ) :
    (2*t/(1+t^2))^2 + ((1-t^2)/(1+t^2))^2 = 1 := by
  have h : 1+t^2 ≠ 0 := by positivity
  field_simp
  ring

theorem oriented_pair (x y : ℝ) (h : x^2+y^2=1) :
    (x+y)^2 + (x-y)^2 = 2 := by nlinarith

def quarter (z : ℤ × ℤ) : ℤ × ℤ := (z.2, -z.1)
theorem period (z : ℤ × ℤ) :
    quarter (quarter z) = (-z.1,-z.2) ∧ quarter (quarter (quarter (quarter z))) = z := by
  simp [quarter]

theorem no_unsigned (f : Fin 2 → ℤ) (pos : f 0 = 1) (neg : f 0 = -1) : False := by omega

#print axioms present
#print axioms columns
#print axioms six_needed
#print axioms tilt
#print axioms oriented_pair
#print axioms period
#print axioms no_unsigned
end Ports
