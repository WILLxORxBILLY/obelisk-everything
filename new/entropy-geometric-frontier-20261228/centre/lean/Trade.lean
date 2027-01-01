import Congruence
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Group.Int.Defs

/-! Integer comparisons before any real realization. Balanced is the vanishing
    of every signed fibre sum. This is the kernel of the incidence pushforward. -/
namespace C42
open Finset
open scoped Classical
noncomputable section
variable {X O S A M : Type*} [Fintype X]

def fibre (r : X → O) (o : O) := univ.filter fun x => r x = o
def Balanced [AddCommMonoid M] (r : X → O) (w : X → M) : Prop :=
  ∀ o, ∑ x ∈ fibre r o, w x = 0

theorem collapse [AddCommMonoid M] (r : X → O) (s : X → S)
    (h : Covers r s) (w : X → M) (o : S) :
    ∑ j ∈ (fibre s o).image r, ∑ x ∈ fibre r j, w x =
      ∑ x ∈ fibre s o, w x := by
  apply sum_image' w
  intro i hi
  apply sum_congr _ (fun _ _ => rfl)
  ext x
  have ho : s i = o := (mem_filter.mp hi).2
  simp only [fibre,mem_filter,mem_univ,true_and]
  exact ⟨fun e => ⟨(h x i e).trans ho,e⟩,fun e => e.2⟩

theorem hidden [AddCommMonoid M] (r : X → O) (s : X → S)
    (h : Covers r s) (w : X → M) (b : Balanced r w) : Balanced s w := by
  intro o
  rw [← collapse r s h w o]
  exact sum_eq_zero fun i _ => b i

def twinTrade (x y z : X) : ℤ := (if z = x then 1 else 0) - (if z = y then 1 else 0)

theorem trade (r : X → O) (x y : X) :
    Balanced r (twinTrade x y) ↔ r x = r y := by
  have a (o : O) : ∑ z ∈ fibre r o, twinTrade x y z =
      (if r x = o then 1 else 0) - (if r y = o then 1 else 0) := by
    unfold twinTrade
    rw [sum_sub_distrib]
    simp [fibre]
  constructor
  · intro h
    by_contra hxy
    have z := h (r y)
    simp [a,hxy] at z
  · intro e o
    simp [a,e]

theorem annihilator (r : X → O) (s : X → S) :
    Covers r s ↔ ∀ w : X → ℤ, Balanced r w → Balanced s w := by
  constructor
  · exact hidden r s
  · intro h x y e
    exact (trade s x y).mp (h _ ((trade r x y).mpr e))

theorem needs_repair (δ : A → X → Option X) (r : X → O) :
    Stable δ r ↔
      ∀ w : X → ℤ, Balanced r w → Balanced (future δ r) w := by
  rw [← annihilator]
  constructor
  · exact fun h => least δ r r h (fun _ _ e => e)
  · intro h x y e a
    have ht := right_congruence δ r _ _ (h x y e) a
    cases hx : δ a x <;> cases hy : δ a y <;> simp [hx,hy] at ht ⊢
    exact old_read δ r _ _ ht

theorem full_width [AddCommMonoid M] (δ : A → X → Option X) (r : X → O)
    (k : ℕ) (w : X → M) :
    (∃ s : X → Fin k, Stable δ (joint r s) ∧ Balanced (joint r s) w) ↔
    (∀ o, width δ r o ≤ k) ∧ Balanced (future δ r) w := by
  constructor
  · rintro ⟨s,hs,hb⟩
    exact ⟨lower δ r k s hs, hidden _ _ (least δ r (joint r s) hs
      (fun _ _ e => congrArg Prod.fst e)) _ hb⟩
  · rintro ⟨h,b⟩
    obtain ⟨s,hs,he⟩ := realize δ r k h
    exact ⟨s,hs,hidden _ _ he _ b⟩

end
end C42

#print axioms C42.collapse
#print axioms C42.hidden
#print axioms C42.trade
#print axioms C42.annihilator
#print axioms C42.needs_repair
#print axioms C42.full_width
