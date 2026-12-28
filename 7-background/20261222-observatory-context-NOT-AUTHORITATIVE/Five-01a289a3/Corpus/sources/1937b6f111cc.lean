import Dual
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (R : V → ℤ)

theorem contact_iff (p : V) :
    A.contacts R p = 1 ↔ ∀ y, R y = 1 → A.b p y = -1 := by simp [contacts]
theorem flat_iff (p x : V) :
    A.flat R p x = 1 ↔ ∀ y, A.contacts R y = 1 → A.b x y = A.b x p := by simp [flat]

theorem flatSizes (p : V) (hp : A.contacts R p = 1) (nz : A.contacts R A.z = 0)
    (m : ℕ) (q : ℤ) (e : q = 2^m) (size : (Fintype.card V : ℤ) = q^2)
    (c : q < 2*(∑ x, A.contacts R x)) (r : 2*(∑ x, R x) = q)
    (u : ∀ x, R x = 0 ∨ R x = 1) :
    (∑ x, A.contacts R x) = q ∧ (∑ x, A.flat R p x) = q ∧
    (∑ x, A.flat R p x * A.b x p) = 0 ∧
    (∀ x, A.flat R p x = 1 → A.b x p = -1 → R x = 1) := by
  have pos : 0 < q := by rw [e]; exact pow_pos (by decide) _
  have ew (x : V) := A.contactWalsh R p hp x
  have prod := A.inv (A.contacts R) p
  have val (x : V) : A.W (A.contacts R) x * A.b p x =
      (∑ y, A.contacts R y)*A.flat R p x := by
    rw [ew,A.sym p x]
    rcases A.unit x p with t|t <;> rw [t] <;> ring
  change (∑ x, A.W (A.contacts R) x * A.b p x) = _ at prod
  simp only [val,←mul_sum,size,hp,mul_one] at prod
  have t := A.inv (A.contacts R) A.z
  change (∑ x, A.W (A.contacts R) x * A.b A.z x) = _ at t
  have bz (x : V) : A.b A.z x = 1 := by rw [A.sym,A.bz]
  simp only [bz,mul_one,nz,mul_zero,ew,←mul_sum] at t
  have z : (∑ x, A.flat R p x * A.b x p) = 0 := (mul_eq_zero.mp t).resolve_left (by omega)
  let f := fun x => A.flat R p x - A.flat R p x * A.b x p - 2*R x
  have nn (x : V) : 0 ≤ f x := by
    unfold f
    rcases u x with i|i
    · rw [i]; rcases A.unit x p with j|j <;> rw [j] <;> unfold flat <;> split <;> decide
    have v (y : V) (l : A.contacts R y = 1) : A.b x y = -1 := by
      rw [A.sym]; exact (A.contact_iff R y).mp l x i
    have w : A.flat R p x = 1 := (A.flat_iff R p x).mpr
      (fun y l => (v y l).trans (v p hp).symm)
    rw [w,v p hp,i]; decide
  have sums : ∑ x, f x = (∑ x, A.flat R p x) - q := by
    simp only [f,sum_sub_distrib,←mul_sum,z,r,sub_zero]
  have n := sum_nonneg (s := univ) (fun x _ => nn x)
  obtain ⟨a,b⟩ := forceSize m q _ _ e prod c (by omega)
  refine ⟨a,b,z,?_⟩
  intro x fx bx
  have l := single_le_sum (f := f) (fun y _ => nn y) (mem_univ x)
  rw [sums,b] at l
  unfold f at l
  rw [fx,bx] at l
  have := u x
  omega
end QB.Space
