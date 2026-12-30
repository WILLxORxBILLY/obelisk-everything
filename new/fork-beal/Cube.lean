import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Powerset

/- Independent reconstruction from the visible G00551 argument.
   The original theorem line was cropped. -/
namespace Passage
open Finset
set_option autoImplicit false
abbrev K := ZMod 2
variable {X I : Type} [Fintype X] [DecidableEq I]

theorem bit (x : K) : x = 0 ∨ x = 1 := by decide +revert
theorem cancel (x : K) : x + x = 0 := by decide +revert
theorem testEq (x b : K) : x + (1+b) = if x = b then 1 else 0 := by decide +revert

def moment (g : X → K) (f : X → I → K) (s : Finset I) :=
  ∑ x, g x * ∏ i ∈ s, f x i

def cell (g : X → K) (f : X → I → K) (s : Finset I) (b : I → K) :=
  ∑ x, g x * ∏ i ∈ s, (f x i + (1+b i))

variable (g : X → K) (f : X → I → K) (s : Finset I)

theorem expand (b : I → K) :
    cell g f s b = ∑ t ∈ s.powerset, moment g f t * ∏ i ∈ s \ t, (1+b i) := by
  simp only [cell, moment, prod_add _ _ s, mul_sum, sum_mul, mul_assoc]
  rw [sum_comm]

theorem wordCube (odd : moment g f s = 1)
    (minim : ∀ t, t ⊂ s → moment g f t = 0) (b : I → K) :
    cell g f s b = 1 := by
  rw [expand, sum_eq_single s]
  · simp [odd]
  · intro t ht ne
    rw [minim t (Finset.ssubset_iff_subset_ne.mpr ⟨mem_powerset.mp ht, ne⟩), zero_mul]
  · simp

omit [DecidableEq I] in
theorem attained (b : I → K) (odd : cell g f s b = 1) :
    ∃ x, g x = 1 ∧ ∀ i ∈ s, f x i = b i := by
  by_contra! h
  have z : cell g f s b = 0 := by
    unfold cell
    apply sum_eq_zero
    intro x _
    rcases bit (g x) with a|a
    · rw [a,zero_mul]
    · obtain ⟨i,hi,ne⟩ := h x a
      rw [prod_eq_zero hi (by rw [testEq,ite_eq_right ne]),mul_zero]
  exact zero_ne_one (z.symm.trans odd)

theorem recordCube (odd : moment g f s = 1)
    (minim : ∀ t, t ⊂ s → moment g f t = 0) (b : I → K) :
    ∃ x, g x = 1 ∧ ∀ i ∈ s, f x i = b i :=
  attained g f s b (wordCube g f s odd minim b)

omit [DecidableEq I] in
theorem recordExpansion {J : Type} [DecidableEq J] (q : X → J → K)
    (w : Finset J) (r : J → K) :
    moment (fun x => g x * ∏ j ∈ w, (q x j + (1+r j))) f s =
    ∑ t ∈ w.powerset, moment (fun x => g x * ∏ i ∈ s, f x i) q t *
                       ∏ j ∈ w \ t, (1+r j) := by
  rw [← expand]
  unfold moment cell
  apply sum_congr rfl
  intro x _
  dsimp only
  ac_rfl

#print axioms wordCube
#print axioms attained
#print axioms recordCube
#print axioms recordExpansion
end Passage
