import Window
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)
theorem exactScore (q : ℤ) (size : (Fintype.card V : ℤ) = q^2) (bg : A.Base g q)
    (pc : 2*(∑ x, A.ins h g x) = q+2) (rc : 2*(∑ x, del h g x) = q) :
    8*tot (A.score h g) = q^3-4*q+8*tot (fun x y => A.ins h g x * del h g y * (1+A.b x y)) := by
  have wt := (A.quadData g q bg).2
  have m := binarySum g bg.2.1
  rw [bg.2.2.2] at m
  let L := fun x y => A.ins h g x * del h g y * (1+A.b x y)
  have k (x : V) : 4*(∑ y, L x y) =
      2*(A.ins h g x *((∑ y, bits g y) - A.W (bits g) x -
        2*(∑ y, del h g y) + 2*A.W (del h g) x)) -
      A.ins h g x*((Fintype.card V : ℤ)+2*q-8*(∑ y, del h g y)) := by
    have l : ∑ y, L x y = A.ins h g x*((∑ y, del h g y)+A.W (del h g) x) := by
      simp [L,W,mul_add,mul_assoc,sum_add_distrib,mul_sum]
    rw [l]
    by_cases v : A.ins h g x = 1
    · obtain ⟨i,_,j⟩ : x ≠ A.z ∧ h x = 1 ∧ g x = -1 := by simpa [ins] using v
      have w := wt x
      rw [ite_eq_right i.symm,j] at w
      rw [v]; linarith
    · have z : A.ins h g x = 0 := by unfold ins at *; split_ifs at * <;> omega
      rw [z]; ring
  have l := sum_congr (s₁ := univ) rfl (fun x _ => k x)
  rw [sum_sub_distrib,←mul_sum,←mul_sum,←sum_mul,←A.scoreSum] at l

  unfold tot at *
  unfold L at l
  rw [size] at l
  have rb : 8*(∑ x, del h g x) = 4*q := by omega
  rw [rb] at l
  linear_combination -2*l + (q^2+2*q-4*q)*pc

theorem sharpCount (q : ℤ) (size : (Fintype.card V : ℤ) = q^2) (bg : A.Base g q) (hu : UnitS h)
    (pc : 2*(∑ x, A.ins h g x) = q+2) (rc : 2*(∑ x, del h g x) = q)
    (miss : 4*tot (fun x y => A.ins h g x * del h g y * (1+A.b x y)) = q)
    (ov : ∀ x y, A.ins h g x = 1 → A.b x y = -1 → ¬ (del h g y = 1 ∧ del h g (A.add x y) = 1))
    (it : ∀ x y, A.ins h g x = 1 → A.b x y = -1 → ¬ (A.ins h g y = 1 ∧ A.ins h g (A.add x y) = 1)) :
    16*triples (A.Full h) = q^3-2*q := by
  have s := A.exactScore h g q size bg pc rc
  have l := (A.balanceEdits h g hu bg.2.1 (A.quadData g q bg).1).2.mpr ⟨ov,it⟩
  omega
end QB.Space
#print axioms QB.Space.sharpCount
#print axioms QB.Space.exactScore
