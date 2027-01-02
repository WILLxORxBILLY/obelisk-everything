import Obelisk
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.SplitIfs
open ObeliskSearch
namespace Sixteen
variable {Y : Type}
theorem concealed (read : Bool → Y) (eq : read true = read false) :
    ¬ ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro h
  have a : true = false := h true false eq
  cases a

theorem repair (read : Bool → Y) (sep : read true ≠ read false) :
    ∃ d : {y // ∃ b, read b = y} → Bool, ∀ b, d ⟨read b,b,rfl⟩ = id b := by
  rw [Obelisk.recovery_iff_constant_on_fibres read id]
  intro a b same
  cases a <;> cases b <;> simp_all

theorem future {H I : Type} (E : I → H → Prop) (irr : Irredundant E)
    (s t : H → Prop) (agree : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff irr s t).mpr agree

theorem gain (h h' l l' z : ℝ)
    (hp : 0 < h) (hz : 13/100 ≤ z) (angle : l ≤ 2/100*h)
    (head : z*(112/1000*h - 27/10*l) ≤ h')
    (tail : l' ≤ 12/100000*(h+l)) :
    75/10000*h ≤ h' ∧ l' ≤ 2/100*h' := by
  have b : 0 ≤ (z-13/100)*h := mul_nonneg (sub_nonneg.mpr hz) hp.le
  have c : 0 ≤ z*(2/100*h-l) :=
    mul_nonneg (by linarith) (sub_nonneg.mpr angle)
  constructor <;> linarith

theorem nonsingular (s : ℝ)
    (bound : 69/10000 ≤ s*(1+1000/139)+46/100000) :
    78/100000 < s := by linarith

theorem phaseBudget (d n r : ℕ) (h : n ≤ 1 + d*r) (b : r ≤ 6) :
    n ≤ 1 + 6*d := by
  have k := Nat.mul_le_mul_left d b
  rw [Nat.mul_comm d 6] at k
  omega

theorem escape {V : Type} (L I : V → Prop) (firstMap tail : V → V)
    (x : V) (stay : ∀ v, I v → L (tail v)) (hit : ¬ L (tail (firstMap x))) :
    ¬ I (firstMap x) := fun e => hit (stay _ e)

theorem cutFactor {F : Type} [Field F] {A B : Type}
    (u : A → F) (v : B → F) (a c : A) (b d : B) :
    (u a*v b)*(u c*v d) = (u a*v d)*(u c*v b) := by ac_rfl

theorem renewalConflict (p lower upper : ℝ)
    (bright : lower ≤ p) (dark : p ≤ upper) (separate : upper < lower) :
    False := (not_le.mpr separate) (bright.trans dark)

end Sixteen
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Sixteen.concealed
#print axioms Sixteen.repair
#print axioms Sixteen.future
#print axioms Sixteen.gain
#print axioms Sixteen.nonsingular
#print axioms Sixteen.phaseBudget
#print axioms Sixteen.escape
#print axioms Sixteen.cutFactor
#print axioms Sixteen.renewalConflict
