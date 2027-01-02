import Thick
import Dense
import Overlap
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)


theorem denseLoss (m : ℕ) (q : ℤ) (e : q = 2^m) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (large : q < 2*(∑ x, A.ins h g x))
    (small : 4*tot (A.twice h g) ≤ q) :
    8*(∑ x, del h g x * A.contacts (A.ins h g) x) ≤ 3*q := by
  by_contra! r
  let P := A.ins h g
  let R := fun x => del h g x * A.contacts P x
  let S := A.contacts R
  change 3*q < 8*(∑ x, R x) at r
  have pos : 0 < q := by rw [e]; exact pow_pos (by decide) _
  have ru (x : V) : R x = 0 ∨ R x = 1 := by
    unfold R del contacts; split_ifs <;> decide
  have parts (x : V) (i : R x = 1) : del h g x = 1 ∧ A.contacts P x = 1 := by
    unfold R del contacts at i; unfold del contacts; split_ifs at i ⊢ <;> first | contradiction | decide
  have pu (x : V) : P x = 0 ∨ P x = 1 := by unfold P ins; split <;> simp
  have su (x : V) : S x = 0 ∨ S x = 1 := by unfold S contacts; split <;> simp
  have rg (x : V) (i : R x = 1) : g x = 1 := by
    have j := (parts x i).1
    unfold del at j; split at j <;> grind
  have pg (x : V) (i : P x = 1) : g x = -1 := by
    unfold P ins at i; split at i <;> grind
  have ps (x : V) (i : P x = 1) : S x = 1 :=
    (A.contact_iff R x).mpr (fun y j => (A.sym x y).trans ((A.contact_iff P y).mp (parts y j).2 x i))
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
  obtain ⟨cs,cd,zd,sat⟩ := A.thickSizes R p hp nz m q e size c r ru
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

  let C := A.slice R p
  have cu (x : V) : C x = 0 ∨ C x = 1 := by unfold C slice; split <;> simp
  have du (x : V) : D x = 0 ∨ D x = 1 := by unfold D flat; split <;> simp
  have ct (x : V) : 2*C x = D x - D x * A.b x p := by
    change 2*(if D x = 1 ∧ A.b x p = -1 then (1:ℤ) else 0) = _
    rcases du x with i|i <;> rcases A.unit x p with j|j <;> rw [i,j] <;> decide
  have cc := sum_congr (s₁ := univ) rfl (fun x _ => ct x)
  rw [←mul_sum,sum_sub_distrib] at cc
  change (∑ x, D x) = q at cd
  change (∑ x, D x * A.b x p) = 0 at zd
  have sub (x : V) (i : R x = 1) : C x = 1 := (A.slice_iff R p x).mpr (sat x i)
  have cg := A.denseQuad R C ru cu sub (A.sliceAffine R p) (by omega) g bg.2.2.1 rg
  have nn (x y : V) : 0 ≤ A.twice h g x y := by
    unfold twice ins edge del
    split_ifs <;> decide
  have bad (x : V) (dx : D x = 1) (bx : A.b x p = 1) (gx : g x = -1) :
      S x = 1 ∧ P x = 0 := by
    have l (a : V) (ra : R a = 1) : A.b x a = -1 := by
      have v := cg _ (show C (A.add x a) = 1 by
        unfold C; rw [A.flatShift R p x dx bx]; exact sub a ra)
      rw [bg.2.2.1 _ _,gx,rg _ ra] at v
      omega
    refine ⟨(A.contact_iff R _).mpr l,(pu x).resolve_right ?_⟩
    intro px
    have pair := A.manyPairs R C ru cu sub x (A.flatShift R p x dx bx)
    have v (a : V) : R a * R (A.add x a) ≤ A.twice h g x a := by
      rcases ru a with i|i
      · rw [i,zero_mul]; exact nn _ _
      rcases ru (A.add x a) with j|j
      · rw [j,mul_zero]; exact nn _ _
      change A.ins h g x = 1 at px
      simp [twice,edge,l a i,px,(parts _ i).1,(parts _ j).1,i,j]
    have v1 := sum_le_sum (s := univ) (fun a _ => v a)
    have v2 := single_le_sum (f := fun a => ∑ b, A.twice h g a b)
      (fun a _ => sum_nonneg fun b _ => nn a b) (mem_univ x)
    unfold tot at small
    omega
  have point (x : V) : 2*P x ≤ S x - S x*g x +
      (D x * A.b x p * g x - D x * A.b x p) := by
    have du : D x = 0 ∨ D x = 1 := by unfold D flat; split <;> simp
    have a := su x
    have b := pu x
    have f := ps x
    have k := pg x
    have j := bad x
    have o (d : D x = 1) (v : A.b x p = -1) := cg _ ((A.slice_iff R p x).mpr ⟨d,v⟩)
    rcases bg.2.1 x with i|i <;> rcases A.unit x p with w|w <;> simp [i,w] at * <;> omega
  have t := sum_le_sum (s := univ) (fun x _ => point x)
  rw [←mul_sum,sum_add_distrib,sum_sub_distrib,sum_sub_distrib,balance] at t
  change ∑ x, S x = q at cs
  change q < 2*∑ x, P x at large
  omega
end QB.Space
