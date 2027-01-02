import Window
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (R : V → ℤ)
theorem contactSizeBound (p : V) (hp : A.contacts R p = 1) (nz : A.contacts R A.z = 0)
    (q : ℤ) (pos : 0 < q) (size : (Fintype.card V : ℤ) = q^2)
    (r : 8*(∑ x, R x) = 3*q)
    (u : ∀ x, R x = 0 ∨ R x = 1) :
    3*(∑ x, A.contacts R x) ≤ 4*q := by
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
  have z : (∑ x, A.flat R p x * A.b x p) = 0 := (mul_eq_zero.mp t).resolve_left (by intro o; rw [o,zero_mul] at prod; nlinarith)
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
  have sums : ∑ x, f x = (∑ x, A.flat R p x) - 2*(∑ x, R x) := by
    simp only [f,sum_sub_distrib,←mul_sum,z,sub_zero]
  have n := sum_nonneg (s := univ) (fun x _ => nn x)

  have fs : 3*q ≤ 4*(∑ x, A.flat R p x) := by omega
  have nn' : 0 ≤ ∑ x, A.contacts R x := by
    apply sum_nonneg
    intro x _
    unfold contacts
    split <;> decide
  by_contra! no
  nlinarith only [prod,mul_le_mul_of_nonneg_left fs nn',mul_pos pos (sub_pos.mpr no)]

theorem concentrate (P D : V → ℤ) (q : ℤ) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2)
    (pu : ∀ x, P x = 0 ∨ P x = 1) (ru : ∀ y, D y = 0 ∨ D y = 1)
    (pc : 2*(∑ x, P x) = q+2) (rc : 2*(∑ y, D y) = q)
    (full : 8*(∑ y, D y * A.contacts P y) = 3*q)
    (few : ∀ y, D y = 1 → (∑ x, P x * (1+A.b x y)) ≤ 2) :
    ∃ e, P e = 1 ∧ ∀ x y, P x = 1 → D y = 1 → A.b x y = 1 → x = e := by
  let C := fun y => D y * A.contacts P y
  let S := A.contacts C
  have cu (x : V) : C x = 0 ∨ C x = 1 := by
    unfold C contacts; rcases ru x with i|i <;> rw [i] <;> split <;> simp
  have su (x : V) : S x = 0 ∨ S x = 1 := by
    unfold S contacts; split <;> simp
  have ps (x : V) (h : P x = 1) : S x = 1 := by
    apply (A.contact_iff C x).mpr
    intro y cy
    rw [A.sym]
    apply (A.contact_iff P y).mp _ x h
    unfold C at cy
    rcases ru y with i|i <;> simp [i] at cy
    exact cy
  have nz : S A.z = 0 := by
    obtain ⟨y,h⟩ : ∃ y, C y = 1 := by
      by_contra! no
      have l (y : V) : C y = 0 := (cu y).resolve_right (no y)
      change 8*(∑ y, C y) = 3*q at full
      simp [l] at full
      omega
    rcases su A.z with i|i
    · exact i
    have l := (A.contact_iff C _).mp i y h
    rw [A.sym,A.bz] at l
    contradiction
  obtain ⟨a,r,pa,dr,ar⟩ : ∃ a r, P a = 1 ∧ D r = 1 ∧ A.b a r = 1 := by
    by_contra! no
    have l (r : V) : D r * A.contacts P r = D r := by
      rcases ru r with i|i
      · rw [i,zero_mul]
      have c : A.contacts P r = 1 := by
        apply (A.contact_iff P r).mpr
        intro x u
        rw [A.sym]
        exact (A.unit x r).resolve_left (no x r u i)
      rw [c,mul_one]
    simp only [l] at full
    omega
  have cap : 3*(∑ x, S x) ≤ 4*q :=
    A.contactSizeBound C a (ps a pa) nz q (by omega) size full cu
  have nn : 0 ≤ ∑ x, S x := sum_nonneg (fun x _ => by have := su x; omega)
  have nonneg (x t : V) (px : P x = 1) (hit : A.b x t = 1) : 0 ≤ A.W S t := by
    unfold S
    rw [A.contactWalsh C x (ps x px),A.sym t x,hit,mul_one]
    unfold flat
    split
    · rw [mul_one]; exact nn
    · rw [mul_zero]
  refine ⟨a,pa,?_⟩
  intro b s pb ds bs
  by_contra ne
  have sa : A.b a s = -1 := by
    rcases A.unit a s with e|e
    · have l (x : V) : (if a = x then (2:ℤ) else 0) + (if b = x then 2 else 0) ≤
          P x*(1+A.b x s) := by
        split_ifs with i j
        · exact (ne (j.trans i.symm)).elim
        · subst x; rw [pa,e]; decide
        · subst x; rw [pb,bs]; decide
        rcases pu x with u|u <;> rcases A.unit x s with v|v <;> rw [u,v] <;> decide
      have m := sum_le_sum (s := univ) (fun x _ => l x)
      simp only [sum_add_distrib,sum_ite_eq,mem_univ,ite_true] at m
      have := few s ds
      omega
    exact e
  have rs : A.W S (A.add r s) ≤ 0 := by
    unfold S
    rw [A.contactWalsh C a (ps a pa),A.sym _ a,A.mul,ar,sa]
    unfold flat
    split <;> simp only [mul_zero,mul_neg,mul_one,neg_zero,le_refl]
    exact neg_nonpos.mpr nn
  have l (x : V) : 4*P x ≤ S x - S x*A.b r x - S x*A.b s x + S x*A.b (A.add r s) x +
      2*(P x*(1+A.b x r)) + 2*(P x*(1+A.b x s)) := by
    rw [A.sym r x,A.sym s x,A.sym (A.add r s) x,A.mul]
    rcases pu x with i|i
    · rcases su x with j|j <;> rcases A.unit x r with k|k <;> rcases A.unit x s with h|h <;>
        rw [i,j,k,h] <;> decide
    rcases A.unit x r with k|k <;> rcases A.unit x s with h|h <;>
      rw [i,ps x i,k,h] <;> decide
  have t := sum_le_sum (s := univ) (fun x _ => l x)
  simp only [sum_add_distrib,sum_sub_distrib,←mul_sum] at t
  have fr := few r dr
  have fs := few s ds
  have wr := nonneg a r pa ar
  have ws := nonneg b s pb bs
  unfold W at rs wr ws
  omega

end QB.Space
#print axioms QB.Space.contactSizeBound
#print axioms QB.Space.concentrate
#print axioms Obelisk.recovery_iff_constant_on_fibres
