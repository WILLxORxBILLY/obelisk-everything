import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Two occurrences of the input in the ternary table suffice for the full
quarter-turn translation.  The point at infinity is 'none'. All arithmetic
in the terms below is confined to named constants. The assumptions specify
only the harmonic table entries used by the terms.
-/
namespace Obelisk.Recursion.Twice
noncomputable section
open Classical

abbrev Table (K : Type*) := Option K → Option K → Option K → Option K

variable {K : Type*} [Field K]

/-- Harmonic exchange at infinity and at a pair of opposite finite anchors. -/
structure Rules (S : Table K) : Prop where
  skip : ∀ x, S none none x = x
  refl_inf : ∀ c, S none (some c) none = none
  refl : ∀ c x, S none (some c) (some x) = some (2*c-x)
  inv_inf : ∀ a, a ≠ 0 → S (some a) (some (-a)) none = some 0
  inv_zero : ∀ a, a ≠ 0 → S (some a) (some (-a)) (some 0) = none
  inv : ∀ a x, a ≠ 0 → x ≠ 0 → S (some a) (some (-a)) (some x) = some (a^2/x)

def r (S : Table K) (c : K) (p : Option K) := S none (some c) p
def j (S : Table K) (c : K) (p : Option K) := S (some c) (some (-c)) p

/-- Two occurrences of p, once as an anchor and once as a probe. -/
def D (S : Table K) (p : Option K) : Option K :=
  r S 0 (S none p (j S 2 (j S 1 p)))

def F (S : Table K) (p : Option K) : Option K :=
  r S (-1/2) (r S 0 (D S (j S 1 (r S (1/2) p))))

def translate : Option K → Option K
  | none => some (-1)
  | some x => if 1-x = 0 then none else some ((1+x)/(1-x))

def J (S : Table K) (p : Option K) : Option K := F S (r S 0 p)

def reverseTranslate : Option K → Option K
  | none => some (-1)
  | some x => if 1+x = 0 then none else some ((1-x)/(1+x))

variable [NeZero (2 : K)] {S : Table K}

theorem four (h : Rules S) (x : K) :
    j S 2 (j S 1 (some x)) = some (4*x) := by
  unfold j
  by_cases hz : x = 0
  · rw [hz,h.inv_zero _ one_ne_zero,h.inv_inf _ two_ne_zero,mul_zero]
  rw [h.inv _ _ one_ne_zero hz, h.inv _ _ two_ne_zero (div_ne_zero (pow_ne_zero _ one_ne_zero) hz)]
  congr 1
  field_simp
  ring

theorem double (h : Rules S) : D S = Option.map (fun x : K => 2*x) := by
  funext p
  cases p with
  | none =>
    unfold D j r
    rw [h.inv_inf _ one_ne_zero,h.inv_zero _ two_ne_zero,h.skip,h.refl_inf]
    rfl
  | some x =>
    unfold D r
    rw [four h,h.refl,h.refl]
    simp only [Option.map_some]
    congr 1
    ring

theorem translation (h : Rules S) : F S = translate := by
  funext p
  unfold F
  rw [double h]
  unfold r j
  cases p with
  | none =>
    rw [h.refl_inf,h.inv_inf _ one_ne_zero,Option.map_some,h.refl,h.refl]
    rw [mul_div_cancel₀ _ two_ne_zero]
    simp only [translate]
    congr 1
    ring
  | some x =>
    rw [h.refl,mul_div_cancel₀ _ two_ne_zero]
    by_cases hz : 1-x = 0
    · rw [hz,h.inv_zero _ one_ne_zero,Option.map_none,h.refl_inf,h.refl_inf]
      simp [translate,hz]
    rw [h.inv _ _ one_ne_zero hz,Option.map_some,h.refl,h.refl]
    rw [mul_div_cancel₀ _ two_ne_zero]
    simp only [translate,ite_eq_right hz]
    congr 1
    field_simp
    ring

/-- The act/stay swap is obtained with the same two input occurrences. -/
theorem swap (h : Rules S) : J S = reverseTranslate := by
  funext p
  unfold J r
  rw [translation h]
  cases p with
  | none => rw [h.refl_inf]; rfl
  | some x =>
    rw [h.refl, mul_zero, zero_sub]
    simp only [translate, reverseTranslate, sub_neg_eq_add, ← sub_eq_add_neg]

end
end Obelisk.Recursion.Twice
#print axioms Obelisk.Recursion.Twice.four
#print axioms Obelisk.Recursion.Twice.double
#print axioms Obelisk.Recursion.Twice.translation
#print axioms Obelisk.Recursion.Twice.swap
