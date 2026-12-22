import Window
open Finset
namespace QB.Space
open scoped Classical

theorem floorPow (m : ℕ) (q a b : ℤ) (hq : q = 2^m) (prod : a*b = q^2)
    (lo : q < 2*a) (hi : q < 2*b) : q ≤ a := by
  have pos : 0 < q := hq.symm ▸ pow_pos (by decide : (0:ℤ) < 2) m
  have e : a.toNat * b.toNat = (2:ℕ)^(m*2) := by
    have h : (a.toNat:ℤ) * b.toNat = (2:ℤ)^(m*2) := by
      rw [Int.toNat_of_nonneg (by omega : 0 ≤ a),Int.toNat_of_nonneg (by omega : 0 ≤ b),
        prod,hq,pow_mul]
    exact_mod_cast h
  obtain ⟨k,_,ek⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp (show a.toNat ∣ 2^(m*2) from ⟨_,e.symm⟩)
  have ea : a = 2^k := by
    have x : (a.toNat:ℤ) = (2:ℤ)^k := by exact_mod_cast ek
    omega
  have l : m ≤ k := by
    by_contra! no
    have r := pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 2) (show k+1 ≤ m by omega)
    rw [pow_succ] at r
    omega
  rw [hq,ea]; exact pow_le_pow_right₀ (by decide) l

variable {V : Type} [Fintype V] (A : Space V) (R : V → ℤ)
theorem thickSizes (p : V) (hp : A.contacts R p = 1) (nz : A.contacts R A.z = 0)
    (m : ℕ) (q : ℤ) (e : q = 2^m) (size : (Fintype.card V : ℤ) = q^2)
    (c : q < 2*(∑ x, A.contacts R x)) (r : 3*q < 8*(∑ x, R x))
    (u : ∀ x, R x = 0 ∨ R x = 1) :
    (∑ x, A.contacts R x) = q ∧ (∑ x, A.flat R p x) = q ∧
    (∑ x, A.flat R p x * A.b x p) = 0 ∧
    (∀ x, R x = 1 → A.flat R p x = 1 ∧ A.b x p = -1) := by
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
  have sums : ∑ x, f x = (∑ x, A.flat R p x) - 2*(∑ x, R x) := by
    simp only [f,sum_sub_distrib,←mul_sum,z,sub_zero]
  have n := sum_nonneg (s := univ) (fun x _ => nn x)

  have hi : q < 2*∑ x, A.flat R p x := by omega
  have h := floorPow m q _ _ e (by rw [mul_comm]; exact prod) hi c
  obtain ⟨a,b⟩ := forceSize m q _ _ e prod c h
  refine ⟨a,b,z,?_⟩
  intro x i
  have v (y : V) (l : A.contacts R y = 1) : A.b x y = -1 := by
    rw [A.sym]; exact (A.contact_iff R y).mp l x i
  exact ⟨(A.flat_iff R p x).mpr (fun y l => (v y l).trans (v p hp).symm),v p hp⟩

noncomputable def slice (p x : V) : ℤ :=
  if A.flat R p x = 1 ∧ A.b x p = -1 then 1 else 0

theorem slice_iff (p x : V) :
    A.slice R p x = 1 ↔ A.flat R p x = 1 ∧ A.b x p = -1 := by simp [slice]
theorem flatShift (p u : V) (du : A.flat R p u = 1) (bu : A.b u p = 1) (t : V) :
    A.slice R p (A.add u t) = A.slice R p t := by
  have mv (a : V) (l : A.slice R p a = 1) : A.slice R p (A.add u a) = 1 := by
    obtain ⟨da,ba⟩ := (A.slice_iff R p a).mp l
    have bx (b : V) : A.b (A.add u a) b = A.b u b * A.b a b := by
      rw [A.sym,A.mul,A.sym b u,A.sym b a]
    apply (A.slice_iff R p _).mpr
    refine ⟨(A.flat_iff R p _).mpr ?_,by rw [bx,bu,ba,one_mul]⟩
    intro y hy
    rw [bx,bx,(A.flat_iff R p u).mp du y hy,(A.flat_iff R p a).mp da y hy]
  have i := mv t
  have j := mv (A.add u t)
  rw [A.cancel] at j
  unfold slice at i j ⊢
  split_ifs at * <;> omega

theorem sliceAffine (p x y : V) (cx : A.slice R p x = 1) (cy : A.slice R p y = 1)
    (t : V) : A.slice R p (A.add (A.add x y) t) = A.slice R p t := by
  obtain ⟨dx,bx⟩ := (A.slice_iff R p x).mp cx
  obtain ⟨dy,by'⟩ := (A.slice_iff R p y).mp cy
  apply A.flatShift
  · apply (A.flat_iff R p _).mpr
    intro a sa
    rw [A.sym,A.mul,A.sym a x,A.sym a y,(A.flat_iff R p x).mp dx a sa,
        (A.flat_iff R p y).mp dy a sa,A.sym (A.add x y) p,A.mul,A.sym p x,A.sym p y]
  · rw [A.sym,A.mul,A.sym p x,A.sym p y,bx,by']; decide
end QB.Space
