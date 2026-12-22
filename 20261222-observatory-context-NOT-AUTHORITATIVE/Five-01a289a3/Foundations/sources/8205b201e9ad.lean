import Mathlib.Tactic.Ring
import Obelisk
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.SplitIfs
open ObeliskSearch
namespace Separation
theorem future {H I : Type} (E : I → H → Prop) (irr : Irredundant E)
    (s t : H → Prop) (diff : ¬ SameFuture E s t) :
    ¬ (∀ i, Hit (E i) s ↔ Hit (E i) t) :=
  fun h => diff ((memory_iff irr s t).mpr h)
theorem necessary {X Y Z : Type} (r : X → Y) (t : X → Z) (x y : X)
    (diff : t x ≠ t y)
    (h : ∃ d : {b // ∃ a, r a = b} → Z, ∀ a, d ⟨r a,a,rfl⟩ = t a) :
    r x ≠ r y :=
  fun e => diff ((Obelisk.recovery_iff_constant_on_fibres r t).mp h x y e)
theorem pairRepair {Y : Type} (r : Bool → Y) (h : r true ≠ r false) :
    ∃ d : {b // ∃ a, r a = b} → Bool, ∀ a, d ⟨r a,a,rfl⟩ = id a := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a b same
  cases a <;> cases b <;> simp_all
theorem prefixBound (p q a b D : ℝ) (h : q ≤ p) (hb : 0 ≤ b)
    (prefixGap : p-q ≤ D) (jointGap : p*a-q*b ≤ D) :
    max (p-q) (p*(a-b)) ≤ D := by
  apply max_le prefixGap
  linarith [mul_nonneg (sub_nonneg.mpr h) hb]
theorem prefixAttain (p q d : ℝ) (h : q ≤ p) (hd : 0 ≤ d)
    (hp : 0 ≤ p) :
    (|p*d| + |p*(1-d)-q| + |(1-p)-(1-q)|)/2 = max (p-q) (p*d) := by
  rw [abs_of_nonneg (mul_nonneg hp hd), abs_of_nonpos (show (1-p)-(1-q) ≤ 0 by linarith)]
  rcases le_total (p*d) (p-q) with h1|h1
  · rw [max_eq_left h1,abs_of_nonneg (show 0 ≤ p*(1-d)-q by linarith)]
    linarith
  · rw [max_eq_right h1,abs_of_nonpos (show p*(1-d)-q ≤ 0 by linarith)]
    linarith
theorem spread (a b : ℝ) (h : b ≤ a) :
    b*(1-a)*(1+(a-b))^2 ≤ a*(1-b)*(1-(a-b))^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (sq_nonneg (1-a-b))]
theorem equalitySpread (a b : ℝ) (h : a+b=1) :
    b*(1-a)*(1+(a-b))^2 = a*(1-b)*(1-(a-b))^2 := by
  rw [show b=1-a by linarith]
  ring
theorem node (t x y u v : ℝ) :
    max (max (x-t*y) 0) (max (u-t*v) 0) = max (max (x-t*y) (u-t*v)) 0 := by
  simp [max_assoc, max_left_comm]
end Separation
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Separation.future
#print axioms Separation.necessary
#print axioms Separation.pairRepair
#print axioms Separation.prefixBound
#print axioms Separation.prefixAttain
#print axioms Separation.spread
#print axioms Separation.equalitySpread
#print axioms Separation.node
