import Window
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (G C : V → ℤ)

theorem manyPairs (gu : ∀ x, G x = 0 ∨ G x = 1) (cu : ∀ x, C x = 0 ∨ C x = 1)
    (sub : ∀ x, G x = 1 → C x = 1) (u : V) (stable : ∀ x, C (A.add u x) = C x) :
    2*(∑ x, G x) - (∑ x, C x) ≤ ∑ x, G x * G (A.add u x) := by
  have l (x : V) : G x + G (A.add u x) - C x ≤ G x * G (A.add u x) := by
    rcases gu x with i|i <;> rcases gu (A.add u x) with j|j
    · have := cu x; rw [i,j]; omega
    · rw [i,j,←stable x,sub _ j]; decide
    · rw [i,j,sub _ i]; decide
    · rw [i,j,sub _ i]; decide
  have v := sum_le_sum (s := univ) (fun x _ => l x)
  rw [sum_sub_distrib,sum_add_distrib,A.shift] at v
  omega

theorem denseQuad (gu : ∀ x, G x = 0 ∨ G x = 1) (cu : ∀ x, C x = 0 ∨ C x = 1)
    (sub : ∀ x, G x = 1 → C x = 1)
    (aff : ∀ x y, C x = 1 → C y = 1 → ∀ t, C (A.add (A.add x y) t) = C t)
    (many : 3*(∑ x, C x) < 4*(∑ x, G x)) (f : V → ℤ)
    (pol : ∀ x, A.Good f x) (fg : ∀ x, G x = 1 → f x = 1) :
    ∀ x, C x = 1 → f x = 1 := by
  intro x cx
  have c : 0 ≤ ∑ t, C t := sum_nonneg (fun t _ => by have := cu t; omega)
  obtain ⟨y,gy⟩ : ∃ y, G y = 1 := by
    by_contra! no
    have z (t : V) : G t = 0 := (gu t).resolve_right (no t)
    simp [z] at many
    omega
  let u := A.add x y
  let J := fun t => G t * G (A.add u t)
  have ju (t : V) : J t = 0 ∨ J t = 1 := by
    rcases gu t with i|i <;> rcases gu (A.add u t) with j|j <;> simp [J,i,j]
  have hit (t : V) (j : J t = 1) : G t = 1 ∧ G (A.add u t) = 1 := by
    unfold J at j
    rcases gu t with i|i <;> rcases gu (A.add u t) with l|l <;> rw [i,l] at j ⊢ <;> omega
  have js (t : V) (j : J t = 1) : C t = 1 := sub t (hit t j).1
  have eq (t : V) (j : J t = 1) : f u * A.b u t = 1 := by
    obtain ⟨i,l⟩ := hit t j
    have a := pol u t
    rw [fg t i,fg _ l,mul_one] at a
    exact a.symm
  have dense : (∑ t, C t) < 2*(∑ t, J t) := by
    have l := A.manyPairs G C gu cu sub u (aff x y cx (sub y gy))
    unfold J
    omega
  obtain ⟨z,jz⟩ : ∃ z, J z = 1 := by
    by_contra! no
    have l (t : V) : J t = 0 := (ju t).resolve_right (no t)
    simp [l] at dense
    omega
  let v := A.add y z
  have b := A.manyPairs J C ju cu js v (aff y z (sub y gy) (js z jz))
  obtain ⟨w,jw,jv⟩ : ∃ w, J w = 1 ∧ J (A.add v w) = 1 := by
    by_contra! no
    have l (t : V) : J t * J (A.add v t) = 0 := by
      rcases ju t with i|i
      · rw [i,zero_mul]
      rw [(ju _).resolve_right (no t i),mul_zero]
    simp only [l,sum_const_zero] at b
    omega
  have m := eq _ jv
  rw [A.comm v w,A.mul,←mul_assoc,eq _ jw,one_mul] at m
  have h : A.add u y = x := by unfold u; rw [A.comm x y,A.comm _ y,A.cancel]
  have e : A.add z v = y := by unfold v; rw [A.comm y z,A.cancel]
  rw [←h,pol u y,fg y gy,mul_one,←e,A.mul,m,mul_one,eq z jz]
end QB.Space
#print axioms QB.Space.manyPairs
#print axioms QB.Space.denseQuad
#print axioms Obelisk.recovery_iff_constant_on_fibres
