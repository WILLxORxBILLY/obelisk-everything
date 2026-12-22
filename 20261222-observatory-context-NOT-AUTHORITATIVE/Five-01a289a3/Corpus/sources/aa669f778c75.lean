import Saturate
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

theorem capacity (m : ℕ) (q : ℤ) (e : q = 2^m) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (ed : A.ExactEdits h g) (r : 2*(∑ x, del h g x) = q) :
    2*(∑ x, A.ins h g x) ≤ q := by
  by_contra! large
  let R := del h g
  let S := A.contacts R
  let P := A.ins h g
  have pos : 0 < q := by rw [e]; exact pow_pos (by decide) _
  have ru (x : V) : R x = 0 ∨ R x = 1 := by unfold R del; split <;> simp
  have pu (x : V) : P x = 0 ∨ P x = 1 := by unfold P ins; split <;> simp
  have su (x : V) : S x = 0 ∨ S x = 1 := by unfold S contacts; split <;> simp
  have rg (x : V) (i : R x = 1) : g x = 1 := by
    unfold R del at i; split at i <;> grind
  have pg (x : V) (i : P x = 1) : g x = -1 := by
    unfold P ins at i; split at i <;> grind
  have ps (x : V) (i : P x = 1) : S x = 1 :=
    (A.contact_iff R x).mpr (fun y j => ed.1 x y i j)
  have c : q < 2*∑ x, S x := by
    have l (x : V) : P x ≤ S x := by
      rcases pu x with t|t
      · have := su x; omega
      rw [ps x t,t]
    have := sum_le_sum (s := univ) (fun x _ => l x)
    change q < 2*∑ x, P x at large
    omega
  obtain ⟨y,ry⟩ : ∃ y, R y = 1 := by
    by_contra! no
    have l (x : V) : R x = 0 := (ru x).resolve_right (no x)
    change 2*(∑ x, R x) = q at r
    simp [l] at r
    omega
  have nz : S A.z = 0 := by
    rcases su A.z with i|i
    · exact i
    have l := (A.contact_iff R _).mp i y ry
    rw [A.sym,A.bz] at l
    contradiction
  obtain ⟨p,hp⟩ : ∃ p, S p = 1 := by
    by_contra! no
    have l (x : V) : S x = 0 := (su x).resolve_right (no x)
    simp [l] at c
    omega
  let D := A.flat R p
  obtain ⟨cs,_,zd,sat⟩ := A.flatSizes R p hp nz m q e size c r ru
  have eig (x : V) : A.W g x = q*g x := by
    have t (y : V) : g y*A.b x y = g x*g (A.add x y) := by
      rw [bg.2.2.1 x y]; rcases bg.2.1 x with l|l <;> rw [l] <;> ring
    simp only [W,t,←mul_sum,A.shift,bg.2.2.2,mul_comm q]
  have balance : (∑ x, S x * g x) = ∑ x, D x * A.b x p * g x := by
    apply mul_left_cancel₀ (show q ≠ 0 by omega)
    rw [mul_sum,mul_sum]
    have w (x : V) : A.W S x = q * (D x * A.b x p) := by
      unfold S D; rw [A.contactWalsh R p hp,cs]
    calc
      _ = ∑ x, S x * A.W g x := sum_congr rfl (fun x _ => by rw [eig]; ring)
      _ = ∑ x, g x * A.W S x := A.adj S g
      _ = _ := sum_congr rfl (fun x _ => by rw [w]; ring)
  have bad (x : V) (dx : D x = 1) (bx : A.b x p = 1) (gx : g x = -1) :
      S x = 1 ∧ P x = 0 := by
    have l (a : V) (ra : R a = 1) : R (A.add x a) = 1 ∧ A.b x a = -1 := by
      have v (t : V) (st : S t = 1) : A.b (A.add x a) t = -1 := by
        have w := (A.flat_iff R p x).mp dx t st
        rw [A.sym,A.mul,A.sym t x,w,bx,one_mul]
        exact (A.contact_iff R _).mp st a ra
      have j := sat (A.add x a) ((A.flat_iff R p _).mpr
        (fun t st => (v t st).trans (v p hp).symm)) (v p hp)
      have k := rg _ j
      rw [bg.2.2.1 _ _,gx,rg _ ra] at k
      exact ⟨j,by omega⟩
    refine ⟨(A.contact_iff R _).mpr (fun a t => (l a t).2),?_⟩
    exact (pu x).resolve_right (fun t => ed.2.1 x y t (l y ry).2 ⟨ry,(l y ry).1⟩)
  have point (x : V) : 2*P x ≤ S x - S x*g x +
      (D x * A.b x p * g x - D x * A.b x p) := by
    have du : D x = 0 ∨ D x = 1 := by unfold D flat; split <;> simp
    have a := su x
    have b := pu x
    have f := ps x
    have k := pg x
    have j := bad x
    have o (d : D x = 1) (v : A.b x p = -1) := rg _ (sat x d v)
    rcases bg.2.1 x with i|i <;> rcases A.unit x p with w|w <;> simp [i,w] at * <;> omega
  have t := sum_le_sum (s := univ) (fun x _ => point x)
  rw [←mul_sum,sum_add_distrib,sum_sub_distrib,sum_sub_distrib,balance] at t
  change ∑ x, S x = q at cs
  change ∑ x, D x * A.b x p = 0 at zd
  change q < 2*∑ x, P x at large
  omega
end QB.Space
