import BasisFrame
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

omit [Fintype V] in
theorem frLeft (x y z : V) : A.b (A.add x y) z = A.b x z * A.b y z := by
  rw [A.sym,A.mul,A.sym z x,A.sym z y]

theorem frOrdinary (m : ℕ) (q : ℤ) (eq : q = 2^m) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (e : V) (c : A.Corrected h g q e) :
    2*(∑ x, A.contacts (del h g) x) = q := by
  have v (x : V) : A.ins h g x = A.contacts (del h g) x + (if e = x then 1 else 0) := by
    have f := A.ordinaryFlat h g m q eq hq size e c x
    have ins : A.ins h g x = 0 ∨ A.ins h g x = 1 := by unfold ins; split <;> simp
    have con : A.contacts (del h g) x = 0 ∨ A.contacts (del h g) x = 1 :=
      by unfold contacts; split <;> simp
    by_cases d : e = x
    · subst x; rw [c.inserted,ite_eq_left rfl]; grind
    rw [ite_eq_right d]; grind
  have t := c.added
  simp only [v,sum_add_distrib,sum_ite_eq,mem_univ,ite_true] at t
  omega

theorem frShift (F : V → ℤ) (u : V) (hu : ∀ x, F x = 1 → A.b u x = 1)
    (x : V) : A.contacts F (A.add u x) = A.contacts F x := by
  have t (y : V) (fy : F y = 1) : A.b (A.add u x) y = A.b x y :=
    by rw [A.frLeft,hu y fy,one_mul]
  unfold contacts; split_ifs <;> first | rfl | grind

theorem frGauss (R : V → ℤ) (p : V) (hp : A.contacts R p = 1)
    (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (bg : A.Base g q) (n : 2*(∑ x, A.contacts R x) = q)
    (nz : A.contacts R A.z = 0)
    (neg : ∀ x, A.contacts R x = 1 → g x = -1) :
    (∑ x, A.contacts (A.contacts R) x) = q ∧
    (∑ x, A.contacts (A.contacts R) x * g x) -
    (∑ x, (A.flat R p x - A.contacts (A.contacts R) x) * g x) = q := by
  let F := A.contacts R
  let E := A.contacts F
  let D := A.flat R p
  have ew (x : V) : A.W F x = (∑ y, F y) * (D x * A.b x p) := A.contactWalsh R p hp x
  change 2*(∑ x, F x) = q at n
  have prod := A.inv F p
  have val (x : V) : A.W F x * A.b p x = (∑ y, F y)*D x := by
    rw [ew,A.sym p x]
    rcases A.unit x p with t|t <;> rw [t] <;> ring
  change (∑ x, A.W F x * A.b p x) = _ at prod
  change F p = 1 at hp
  simp only [val,←mul_sum,size,hp,mul_one] at prod
  have cd : (∑ x, D x) = 2*q := by
    apply mul_left_cancel₀ (show (∑ x, F x) ≠ 0 by omega)
    rw [prod,←n]; ring
  have t := A.inv F A.z
  change (∑ x, A.W F x * A.b A.z x) = _ at t
  have bz (x : V) : A.b A.z x = 1 := by rw [A.sym,A.bz]
  change F A.z = 0 at nz
  simp only [bz,mul_one,nz,mul_zero,ew,←mul_sum] at t
  have z : (∑ x, D x * A.b x p) = 0 := (mul_eq_zero.mp t).resolve_left (by omega)
  have eig (x : V) : A.W g x = q*g x := by
    have t' (y : V) : g y*A.b x y = g x*g (A.add x y) := by
      rw [bg.2.2.1 x y]; rcases bg.2.1 x with l|l <;> rw [l] <;> ring
    simp only [W,t',←mul_sum,A.shift,bg.2.2.2,mul_comm q]
  have k (x : V) : 2*E x = D x - D x*A.b x p := by
    have iff : E x = 1 ↔ D x = 1 ∧ A.b x p = -1 := by
      rw [show E x = 1 ↔ ∀ y, F y = 1 → A.b x y = -1 from A.contact_iff F x]
      rw [show D x = 1 ↔ ∀ y, F y = 1 → A.b x y = A.b x p from A.flat_iff R p x]
      exact ⟨fun i => ⟨fun y hy => (i y hy).trans (i p hp).symm,i p hp⟩,
        fun ⟨i,j⟩ y hy => (i y hy).trans j⟩
    have du : D x = 0 ∨ D x = 1 := by unfold D flat; split <;> simp
    have eu : E x = 0 ∨ E x = 1 := by unfold E contacts; split <;> simp
    rcases du with i|i <;> rcases A.unit x p with j|j <;> rw [i,j] <;> grind
  have cc := sum_congr (s₁ := univ) rfl (fun x _ => k x)
  rw [←mul_sum,sum_sub_distrib,cd,z] at cc
  refine ⟨show (∑ x, E x) = q by omega,?_⟩
  change (∑ x, E x*g x) - (∑ x, (D x - E x)*g x) = q
  have s (x : V) : F x * A.W g x = -q*F x := by
    rw [eig]
    rcases show F x = 0 ∨ F x = 1 by unfold F contacts; split <;> simp with i|i
    · rw [i,zero_mul,mul_zero]
    rw [neg x i,i]; ring
  have l (x : V) : g x * A.W F x = (-(∑ y, F y))*(E x*g x-(D x-E x)*g x) := by
    rw [ew]
    rw [show D x * A.b x p = D x-2*E x by have := k x; omega]; ring
  have bal := A.adj F g
  simp only [s,l,←mul_sum,sum_sub_distrib] at bal
  apply mul_left_cancel₀ (show -(∑ x, F x) ≠ 0 by omega)
  rw [←bal]; ring
end QB.Space
