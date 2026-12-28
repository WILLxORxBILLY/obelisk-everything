import Obelisk
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
open Obelisk Finset
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace Joint
abbrev F := ZMod 2
variable {A B : Type} [Fintype A] [Fintype B]
theorem vanishes (f h : A → F) (g p : B → F)
    (zero : ∑ b, g b * p b = 0) :
    ∑ a, ∑ b, f a * h a * (g b * p b) = 0 := by
  apply sum_eq_zero
  intro a _
  rw [← mul_sum, zero, mul_zero]
#print axioms vanishes
omit [Fintype A] [Fintype B] in
theorem compression (ctrl : A → B) (obs : B → F) (h : ∀ a a', ctrl a = ctrl a' → obs (ctrl a) = obs (ctrl a')) :
    ∃ d : {r // ∃ x, ctrl x = r} → F, ∀ x, d ⟨ctrl x,x,rfl⟩ = obs (ctrl x) :=
  (recovery_iff_constant_on_fibres ctrl (fun x => obs (ctrl x))).mpr h
#print axioms compression
theorem twoDirections {V : Type} [Fintype V] (h : Fintype.card V = 65536)
    (read : V → Fin 14 → Bool)
    (small : ∀ x, (univ.filter fun y => read y = read x).card ≤ 2) : False := by
  classical
  let D (w : Fin 14 → Bool) := univ.filter fun y => read y = w
  have bound (w : Fin 14 → Bool) : (D w).card ≤ 2 := by
    by_cases hw : ∃ x, read x = w
    · obtain ⟨x,rfl⟩ := hw
      exact small x
    · have he : D w = ∅ := by ext y; simp [D, show read y ≠ w from fun hy => hw ⟨y,hy⟩]
      simp [he]
  have eq : (univ : Finset V) = univ.biUnion D := by ext x; simp [D]
  have lt := calc
    (univ : Finset V).card = (univ.biUnion D).card := congrArg Finset.card eq
    _ ≤ ∑ w, (D w).card := card_biUnion_le
    _ ≤ ∑ _w : Fin 14 → Bool, 2 := sum_le_sum (fun w _ => bound w)
  rw [card_univ,h,sum_const,card_univ,Fintype.card_fun,Fintype.card_bool,Fintype.card_fin] at lt
  change 65536 ≤ 16384 * 2 at lt
  omega
#print axioms twoDirections
end Joint
