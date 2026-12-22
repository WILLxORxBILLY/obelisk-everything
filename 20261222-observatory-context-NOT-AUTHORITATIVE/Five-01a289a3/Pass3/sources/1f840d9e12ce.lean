import Mathlib.Tactic.Ring
import Obelisk
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.SplitIfs
open ObeliskSearch
namespace Joint
theorem future {H I : Type} (E : I → H → Prop) (irr : Irredundant E)
    (s t : H → Prop) (diff : ¬ SameFuture E s t) :
    ¬ (∀ i, Hit (E i) s ↔ Hit (E i) t) :=
  fun h => diff ((memory_iff irr s t).mpr h)
theorem necessary {X Y Z : Type} (r : X → Y) (t : X → Z) (x y : X)
    (diff : t x ≠ t y)
    (h : ∃ d : {b // ∃ a, r a = b} → Z, ∀ a, d ⟨r a,a,rfl⟩ = t a) :
    r x ≠ r y :=
  fun e => diff ((Obelisk.recovery_iff_constant_on_fibres r t).mp h x y e)
theorem balanced (mass cls qu : ℝ) (h : cls+qu=mass)
    (e : cls+3/2*qu=5/4*mass) : qu=mass/2 := by linarith
theorem noLeak (p q t : ℝ) (a : p/2=t) (b : q/2=t) : p=q := by linarith
theorem classicalRatio (r : ℝ) (e : r^2-4*r-3=0) :
    3*(r-1)*(2*r+1)+(r-1)*(r+2)=2*(r+2)*(2*r+1) := by nlinarith
theorem trineRatio (r : ℝ) :
    (r-1)^2*(r+2)^2-16*(r^2+r+1)=r^4+2*r^3-19*r^2-20*r-12 := by ring
theorem jointSize (a b c t : ℕ) (ha : 0<a) (hb : 0<b) (hc : 0<c) (ht : 0<t) :
    5 ≤ a+b+c+2*t := by omega
theorem entropySize (a b c t : ℕ) (hc : 0<c)
    (h1 : a=b) (h2 : b=c) (h3 : a+b+c=2*t) : 12 ≤ a+b+c+2*t := by omega
theorem moreReads (p q r : ℝ) (h : 0<q) (e : p=3*q)
    (n : ℕ) (bound : p^n ≤ r*q^n) : (3:ℝ)^n ≤ r := by
  rw [e, mul_pow] at bound
  exact le_of_mul_le_mul_right bound (pow_pos h n)
end Joint
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Joint.future
#print axioms Joint.necessary
#print axioms Joint.balanced
#print axioms Joint.noLeak
#print axioms Joint.classicalRatio
#print axioms Joint.trineRatio
#print axioms Joint.jointSize
#print axioms Joint.entropySize
#print axioms Joint.moreReads
