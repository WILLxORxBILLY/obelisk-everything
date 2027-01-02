import Window

/-! ## Score -/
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

/-! ## Overlap -/
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)
noncomputable def twice (x y : V) :=
  A.ins h g x * (A.edge x y * (del h g y * del h g (A.add x y)))

set_option maxHeartbeats 4000000 in
theorem overCost (hu : UnitS h) (gu : UnitS g) (cl : A.Clean g) :
    tot (A.twice h g) + tot (A.score h g) ≤ 2*triples (A.Full h) := by
  let G := fun x y z => A.ins h g x * (A.edge x y * (del h g y * del h g z)) +
    A.ins h g x * (A.edge x y * (bits g y - del h g y - del h g z))
  have loc (x y : V) : A.orbit G x y ≤ 2*A.Full h x y := by
    have b1 := A.radd x y
    have b2 : A.b y (A.add x y) = A.b x y := by rw [A.comm,A.radd,A.sym]
    have b3 := (A.sym (A.add x y) x).trans b1
    have b4 := (A.sym (A.add x y) y).trans b2
    by_cases e : A.b x y = -1
    · obtain ⟨_,_,_,i,j,k⟩ := A.distinct e
      have v := A.law g gu cl x y e
      rcases hu x with p|p <;> rcases hu y with r|r <;> rcases hu (A.add x y) with s|s <;>
        rcases gu x with a|a <;> rcases gu y with b|b <;>
        norm_num [G,orbit,Full,line,allBit,edge,ins,del,bits,b1,b2,b3,b4,A.sym y x,
          i,j,k,e,p,r,s,v,a,b]
    · simp [G,orbit,Full,line,allBit,edge,b1,b2,b3,b4,A.sym y x,e]
  have l := sum_le_sum (s := univ) (fun x _ => sum_le_sum (s := univ) (fun y _ => loc x y))
  simp only [←mul_sum] at l
  change tot (A.orbit G) ≤ 2*tot (A.Full h) at l
  rw [A.orbitSum G,A.six _ (A.reg h).2] at l
  change 6*tot (fun x y => A.twice h g x y + A.score h g x y) ≤ _ at l
  simp only [tot,sum_add_distrib] at l ⊢
  omega
end QB.Space

/-! ## Thick -/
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

/-! ## Dense -/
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

/-! ## Crash -/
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

/-! ## Concentrate -/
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

/-! ## Columns -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (P R : V → ℤ)
theorem readColumns (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (pu : ∀ x, P x = 0 ∨ P x = 1) (ru : ∀ y, R y = 0 ∨ R y = 1)
    (pc : 2*(∑ x, P x) = q+2) (rc : 2*(∑ y, R y) = q)
    (cap : 8*(∑ y, R y * A.contacts P y) ≤ 3*q)
    (cheap : 4*tot (fun x y => P x * R y * (1+A.b x y)) ≤ q) :
    4*tot (fun x y => P x * R y * (1+A.b x y)) = q ∧
    ∃ e, P e = 1 ∧ ∀ x y, P x = 1 → R y = 1 → A.b x y = 1 → x = e := by
  let M := fun x y => P x * R y * (1+A.b x y)
  let L := fun y => (∑ x, M x y) - 2*(R y - R y * A.contacts P y)
  have non (x y : V) : 0 ≤ M x y := by
    unfold M
    rcases pu x with i|i <;> rcases ru y with j|j <;> rcases A.unit x y with w|w <;>
      rw [i,j,w] <;> decide
  have pos (y : V) : 0 ≤ L y := by
    have z := sum_nonneg (s := univ) (fun x _ => non x y)
    unfold L
    rcases ru y with ry|ry
    · rw [ry,zero_mul]; omega
    rw [ry,one_mul]
    by_cases b : A.contacts P y = 1
    · omega
    have zero : A.contacts P y = 0 := by unfold contacts at *; split_ifs at b ⊢ <;> omega
    rw [A.contact_iff] at b
    push Not at b
    obtain ⟨x,i,j⟩ := b
    have k : A.b x y = 1 := by rw [A.sym]; exact (A.unit y x).resolve_right j
    have l := single_le_sum (f := fun x => M x y) (fun x _ => non x y) (mem_univ x)
    have n : M x y = 2 := by unfold M; rw [i,ry,k]; decide
    omega
  have score : ∑ y, L y = tot M - 2*((∑ y, R y) - ∑ y, R y * A.contacts P y) := by
    simp only [L,sum_sub_distrib,←mul_sum,tot]
    rw [sum_comm]
  change 4*tot M ≤ q at cheap
  have nn := sum_nonneg (s := univ) (fun y _ => pos y)
  have full : 8*(∑ y, R y * A.contacts P y) = 3*q := by omega
  have few (y : V) (ry : R y = 1) : (∑ x, P x * (1+A.b x y)) ≤ 2 := by
    have l := single_le_sum (f := L) (fun x _ => pos x) (mem_univ y)
    have w : L y ≤ 0 := by omega
    simp only [L,M,ry,mul_one,one_mul] at w
    unfold contacts at w
    split at w <;> omega
  exact ⟨show 4*tot M = q by omega,A.concentrate P R q hq size pu ru pc rc full few⟩
end QB.Space

/-! ## Recognition -/
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

/-- Every observed line through a point outside the inserted set
contains an insertion in one of its two remaining places. -/
theorem oldDegree (q : ℤ) (bg : A.Base g q)
    (x : V) (old : A.ins h g x ≠ 1) :
    deg (A.Full h) x ≤ 2 * (∑ y, A.ins h g y) := by
  have point (y : V) : A.Full h x y ≤ A.ins h g y + A.ins h g (A.add x y) := by
    by_cases e : A.b x y = -1
    · obtain ⟨_,_,_,a,b,c⟩ := A.distinct e
      have t := bg.2.2.1 x y
      have u := bg.2.1 x
      have v := bg.2.1 y
      rcases u with i | i <;> rcases v with j | j <;>
        simp [Full,line,allBit,ins,a,b,c,e,t,i,j] at old ⊢ <;>
        split_ifs <;> grind
    · simp [Full,line,allBit,e,ins]
      split_ifs <;> omega
  have s := sum_le_sum (s := univ) (fun y _ => point y)
  rw [sum_add_distrib,A.shift] at s
  unfold deg
  omega

/-- Ordered incidence degree at an insertion equals twice its surviving line count.
A missed deletion gives one additional line. -/
theorem insertedDegree (q : ℤ) (size : (Fintype.card V : ℤ) = q^2)
    (hu : UnitS h) (bg : A.Base g q) (rc : 2*(∑ x, del h g x) = q)
    (ov : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
      ¬ (del h g y = 1 ∧ del h g (A.add x y) = 1))
    (it : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
      ¬ (A.ins h g y = 1 ∧ A.ins h g (A.add x y) = 1))
    (x : V) (px : A.ins h g x = 1) :
    4*deg (A.Full h) x = q^2 - 2*q + 4*(∑ y, del h g y * (1+A.b x y)) := by
  obtain ⟨nx,hx,gx⟩ : x ≠ A.z ∧ h x = 1 ∧ g x = -1 := by
    simpa [ins] using px
  have point (y : V) : A.Full h x y =
      A.edge x y * (bits g y - del h g y - del h g (A.add x y)) := by
    by_cases e : A.b x y = -1
    · obtain ⟨_,_,_,_,b,c⟩ := A.distinct e
      have t := bg.2.2.1 x y
      have u := ov x y px e
      have v := it x y px e
      rcases bg.2.1 y with i|i <;> rcases hu y with j|j <;>
        rcases hu (A.add x y) with l|l <;>
        revert u v <;> norm_num [Full,line,allBit,ins,del,edge,bits,b,c,e,t,hx,gx,i,j,l]
    · simp [Full,line,allBit,e,edge]
  have r := A.shift (fun y => A.edge x y * del h g y) x
  have k (y : V) : A.edge x (A.add x y) = A.edge x y := by simp [edge,A.radd]
  simp only [k] at r
  have w := (A.quadData g q bg).2 x
  rw [ite_eq_right (Ne.symm nx),gx] at w
  have bitsum := binarySum g bg.2.1
  rw [size,bg.2.2.2] at bitsum
  have a := A.weightSum (bits g) x
  have b := A.weightSum (del h g) x
  have m : (∑ y, del h g y*(1+A.b x y)) = (∑ y, del h g y) + A.W (del h g) x := by
    simp [W,mul_add,sum_add_distrib]
  rw [m]
  simp only [deg,point,mul_sub,sum_sub_distrib,r]
  omega

/-- With q known, the inserted population itself is identified by degrees. -/
theorem insertionFromDegree (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (hu : UnitS h) (bg : A.Base g q)
    (pc : 2*(∑ x, A.ins h g x) = q+2) (rc : 2*(∑ x, del h g x) = q)
    (ov : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
      ¬ (del h g y = 1 ∧ del h g (A.add x y) = 1))
    (it : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
      ¬ (A.ins h g y = 1 ∧ A.ins h g (A.add x y) = 1))
    (x : V) : A.ins h g x = 1 ↔ q+2 < deg (A.Full h) x := by
  constructor
  · intro px
    have t := A.insertedDegree h g q size hu bg rc ov it x px
    have v : 0 ≤ ∑ y, del h g y * (1 + A.b x y) := by
      apply sum_nonneg
      intro y _
      rcases A.unit x y with i|i <;> rw [i] <;> unfold del <;> split <;> decide
    nlinarith only [v,t,hq,sq_nonneg (q-16)]
  · intro hi
    by_contra! no
    have := A.oldDegree h g q bg x no
    omega

/-- The exceptional insertion is the unique maximum of the observed degrees,
with no base or rank used in the predicate. -/
theorem recognizeExceptional (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (hu : UnitS h) (bg : A.Base g q)
    (pc : 2*(∑ x, A.ins h g x) = q+2) (rc : 2*(∑ x, del h g x) = q)
    (ov : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
      ¬ (del h g y = 1 ∧ del h g (A.add x y) = 1))
    (it : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
      ¬ (A.ins h g y = 1 ∧ A.ins h g (A.add x y) = 1))
    (e : V) (pe : A.ins h g e = 1) (exc : 4*(∑ y, del h g y * (1+A.b e y)) = q)
    (others : ∀ x y, A.ins h g x = 1 → del h g y = 1 → A.b x y = 1 → x = e) :
    ∀ y, y ≠ e → deg (A.Full h) y < deg (A.Full h) e := by
  intro y ne
  by_cases py : A.ins h g y = 1
  · have ye := A.insertedDegree h g q size hu bg rc ov it y py
    have ee := A.insertedDegree h g q size hu bg rc ov it e pe
    have zero (x : V) : del h g x * (1 + A.b y x) = 0 := by
      rcases A.unit y x with i|i
      · have no : del h g x ≠ 1 := fun j => ne (others y x py j i)
        unfold del at *
        split <;> grind
      · simp [i]
    simp only [zero,sum_const_zero] at ye
    omega
  · have l := A.oldDegree h g q bg y py
    have u := (A.insertionFromDegree h g q hq size hu bg pc rc ov it e).mp pe
    omega

/-- The full-graph matrix discards labels of the third endpoint. It is the
two-point projection of the ternary incidence predicate on selected lines. -/
theorem fullFromIncidence (x y : V) :
    A.Full h x y =
      if ∃ z, A.b x y = -1 ∧ h x = 1 ∧ h y = 1 ∧ h z = 1 ∧ A.add x y = z
      then 1 else 0 := by
  simp [Full,line,allBit]

/-- Equivariance under arbitrary relabellings of the observed record.
No preservation of the original polar pairing is assumed. -/
theorem transportMax {W : Type} [Fintype W] (E : V → V → ℤ) (D : W → W → ℤ)
    (f : V ≃ W) (preserve : ∀ x y, D (f x) (f y) = E x y)
    (e : V) (high : ∀ y, y ≠ e → deg E y < deg E e) :
    ∀ z, z ≠ f e → deg D z < deg D (f e) := by
  have d (x : V) : deg D (f x) = deg E x := by
    unfold deg
    rw [←Equiv.sum_comp f (D (f x))]
    simp only [preserve]
  intro z ne
  obtain ⟨y,rfl⟩ := f.surjective z
  rw [d,d]
  exact high y (fun h => ne (congrArg f h))

omit [Fintype V] in
/-- A record can be replaced by any representation retaining incidence degrees.
Consequently a unique maximum costs zero additional bits. -/
theorem recoverExceptional {X : Type} (read : X → V → ℤ) (target : X → V)
    (high : ∀ x y, y ≠ target x → read x y < read x (target x)) :
    ∃ decode : {r // ∃ x, read x = r} → V, ∀ x, decode ⟨read x,x,rfl⟩ = target x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro a b same
  by_contra! no
  have ha := high a _ (Ne.symm no)
  have hb := high b _ no
  rw [same] at ha
  omega

end QB.Space

/-! ## Observed -/
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h : V → ℤ)

noncomputable def projected {W : Type} (I : W → W → W → Prop) (i j : W) : ℤ :=
  if ∃ k, I i j k then 1 else 0

/-- The record may contain only endpoints of observed positive lines, and may
name them arbitrarily. Its maximum is independent of absent points. -/
theorem observedMaximum {W : Type} [Fintype W] (I : W → W → W → Prop)
    (f : W → V) (inj : Function.Injective f)
    (complete : ∀ x y, A.Full h x y = 1 → ∃ j, f j = y)
    (lines : ∀ i j k, I i j k ↔ A.b (f i) (f j) = -1 ∧ h (f i) = 1 ∧
      h (f j) = 1 ∧ h (f k) = 1 ∧ A.add (f i) (f j) = f k)
    (e : V) (pos : 0 < deg (A.Full h) e)
    (high : ∀ y, y ≠ e → deg (A.Full h) y < deg (A.Full h) e) :
    ∃ i, f i = e ∧ ∀ j, j ≠ i → deg (projected I) j < deg (projected I) i := by
  have r := (A.reg h).2
  have yes (x y : V) (ne : A.Full h x y ≠ 0) : A.Full h x y = 1 :=
    ((r.2.2 x y).resolve_left ne).1
  have l (i j : W) : projected I i j = A.Full h (f i) (f j) := by
    have eq : (∃ k, I i j k) ↔ A.Full h (f i) (f j) = 1 := by
      constructor
      · rintro ⟨k,hk⟩
        obtain ⟨b,s,t,u,v⟩ := (lines i j k).mp hk
        simp [Full,line,allBit,b,s,t,u,v]
      · intro a
        obtain ⟨k,hk⟩ := complete _ _ ((r.2.1 _ _).trans a)
        refine ⟨k,(lines i j k).mpr ?_⟩
        rw [hk]
        simpa [Full,line,allBit] using a
    unfold projected
    rw [eq]
    rcases r.2.2 (f i) (f j) with v|⟨v,_⟩ <;> simp [v]
  have row (i : W) : deg (projected I) i = deg (A.Full h) (f i) := by
    simp only [deg,l]
    calc
      _ = ∑ y ∈ univ.image f, A.Full h (f i) y := (sum_image (fun _ _ _ _ t => inj t)).symm
      _ = _ := by
        apply sum_subset (subset_univ _)
        intro y _ absent
        by_contra! ne
        obtain ⟨j,hj⟩ := complete _ _ (yes _ _ ne)
        exact absent (mem_image.mpr ⟨j,mem_univ _,hj⟩)
  obtain ⟨i,hi⟩ : ∃ i, f i = e := by
    by_contra! none
    have z (x : V) : A.Full h e x = 0 := by
      by_contra! ne
      obtain ⟨i,hi⟩ := complete _ _ ((r.1 _ _).trans (yes _ _ ne))
      exact none i hi
    simp [deg,z] at pos
  refine ⟨i,hi,?_⟩
  intro j ne
  rw [row,row,hi]
  exact high _ (fun t => ne (inj (t.trans hi.symm)))
end QB.Space

/-! ## Structure -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

structure Corrected (q : ℤ) (e : V) : Prop where
  base : A.Base g q
  added : 2*(∑ x, A.ins h g x) = q+2
  removed : 2*(∑ x, del h g x) = q
  noRepeat : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
    ¬ (del h g y = 1 ∧ del h g (A.add x y) = 1)
  noInternal : ∀ x y, A.ins h g x = 1 → A.b x y = -1 →
    ¬ (A.ins h g y = 1 ∧ A.ins h g (A.add x y) = 1)
  inserted : A.ins h g e = 1
  misses : 4*(∑ y, del h g y * (1+A.b e y)) = q
  alone : ∀ x y, A.ins h g x = 1 → del h g y = 1 → A.b x y = 1 → x = e

theorem allMisses (e : V) (pe : A.ins h g e = 1)
    (other : ∀ x y, A.ins h g x = 1 → del h g y = 1 → A.b x y = 1 → x = e) :
    tot (fun x y => A.ins h g x * del h g y * (1+A.b x y)) =
      ∑ y, del h g y * (1+A.b e y) := by
  unfold tot
  rw [sum_eq_single e]
  · simp [pe]
  · intro x _ ne
    apply sum_eq_zero
    intro y _
    by_cases i : A.ins h g x = 1
    · by_cases j : del h g y = 1
      · have v := (A.unit x y).resolve_left (fun a => ne (other x y i j a))
        simp [v]
      · have l : del h g y = 0 := by unfold del at j ⊢; split_ifs at * <;> omega
        simp [l]
    · have l : A.ins h g x = 0 := by unfold ins at i ⊢; split_ifs at * <;> omega
      simp [l]
  · simp

theorem patternCost (q : ℤ) (e : V) (size : (Fintype.card V : ℤ) = q^2)
    (hu : UnitS h) (c : A.Corrected h g q e) : 16*triples (A.Full h) = q^3-2*q := by
  apply A.sharpCount h g q size c.base hu c.added c.removed _ c.noRepeat c.noInternal
  rw [A.allMisses h g e c.inserted c.alone,c.misses]

theorem enforce (m : ℕ) (q : ℤ) (eq : q = 2^m) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (bg : A.Base g q) (hu : UnitS h)
    (pc : 2*(∑ x, A.ins h g x) = q+2) (rc : 2*(∑ x, del h g x) = q)
    (few : 16*triples (A.Full h) ≤ q^3-2*q) :
    ∃ e, A.Corrected h g q e := by
  have pu (x : V) : A.ins h g x = 0 ∨ A.ins h g x = 1 := by unfold ins; split <;> simp
  have ru (x : V) : del h g x = 0 ∨ del h g x = 1 := by unfold del; split <;> simp
  have non : 0 ≤ tot (fun x y => A.ins h g x * del h g y * (1+A.b x y)) := by
    refine sum_nonneg fun x _ => sum_nonneg fun y _ => ?_
    dsimp only
    rcases pu x with i|i <;> rcases ru y with j|j <;> rcases A.unit x y with l|l <;>
      rw [i,j,l] <;> decide
  have cost := A.exactScore h g q size bg pc rc
  have cl := (A.quadData g q bg).1
  have o := A.overCost h g hu bg.2.1 cl
  obtain ⟨b,t⟩ := A.balanceEdits h g hu bg.2.1 cl
  have cap := A.denseLoss h g m q eq size bg (by omega) (by omega)
  obtain ⟨miss,e,pe,other⟩ := A.readColumns (A.ins h g) (del h g) q hq size pu ru pc rc cap (by omega)
  obtain ⟨ov,it⟩ := t.mp (by omega)
  rw [A.allMisses h g e pe other] at miss
  exact ⟨e,bg,pc,rc,ov,it,pe,miss,other⟩

theorem exceptional (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (hu : UnitS h) (e : V) (c : A.Corrected h g q e) :
    0 < deg (A.Full h) e ∧ ∀ y, y ≠ e → deg (A.Full h) y < deg (A.Full h) e := by
  have t := (A.insertionFromDegree h g q hq size hu c.base c.added c.removed c.noRepeat
    c.noInternal e).mp c.inserted
  exact ⟨by omega,A.recognizeExceptional h g q hq size hu c.base c.added c.removed
    c.noRepeat c.noInternal e c.inserted c.misses c.alone⟩
end QB.Space

/-! ## Affine -/
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)

theorem ordinaryFlat (m : ℕ) (q : ℤ) (eq : q = 2^m) (hq : 16 ≤ q)
    (size : (Fintype.card V : ℤ) = q^2) (e : V) (c : A.Corrected h g q e) :
    ∀ x, A.contacts (del h g) x = 1 ↔ A.ins h g x = 1 ∧ x ≠ e := by
  let R := del h g
  let S := A.contacts R
  let P := A.ins h g
  have pc : 2*(∑ x, P x) = q+2 := c.added
  have rc : 2*(∑ x, R x) = q := c.removed
  have ex : 4*(∑ x, R x * (1+A.b e x)) = q := c.misses
  have ru (x : V) : R x = 0 ∨ R x = 1 := by unfold R del; split <;> simp
  have pu (x : V) : P x = 0 ∨ P x = 1 := by unfold P ins; split <;> simp
  have su (x : V) : S x = 0 ∨ S x = 1 := by unfold S contacts; split <;> simp
  have f (x : V) (i : P x = 1) (j : x ≠ e) : S x = 1 :=
    (A.contact_iff R x).mpr (fun y v => (A.unit x y).resolve_left
      (fun t => j (c.alone x y i v t)))
  obtain ⟨a,ra,ea⟩ : ∃ a, R a = 1 ∧ A.b e a = 1 := by
    by_contra! no
    have v (a : V) : R a * (1+A.b e a) = 0 := by
      rcases ru a with i|i
      · rw [i,zero_mul]
      rw [(A.unit e a).resolve_left (no a i)]; ring
    simp [v] at ex
    omega
  obtain ⟨b,rb,eb⟩ : ∃ b, R b = 1 ∧ A.b e b = -1 := by
    by_contra! no
    have v (b : V) : R b * (1+A.b e b) = R b * 2 := by
      rcases ru b with i|i
      · rw [i,zero_mul,zero_mul]
      rw [(A.unit e b).resolve_right (no b i)]; ring
    simp only [v,←sum_mul] at ex
    omega
  have cap : 2*(∑ x, S x) ≤ q := by
    by_contra! many
    obtain ⟨p,hp⟩ : ∃ x, S x = 1 := by
      by_contra! no
      have v (x : V) : S x = 0 := (su x).resolve_right (no x)
      simp [v] at many
      omega
    have nz : S A.z = 0 := by
      refine (su _).resolve_right (fun i => ?_)
      have l := (A.contact_iff R _).mp i a ra
      rw [A.sym,A.bz] at l
      contradiction
    have sat := (A.flatSizes R p hp nz m q eq size many rc ru).2.2.2
    have lift (x : V) (i : R x = 1) : A.slice R p x = 1 := by
      have l (y : V) (j : S y = 1) : A.b x y = -1 := by
        rw [A.sym]; exact (A.contact_iff R _).mp j x i
      exact (A.slice_iff R p x).mpr ⟨(A.flat_iff R p x).mpr
        (fun y j => (l y j).trans (l p hp).symm),l p hp⟩
    have t (x : V) : R x = A.slice R p x := by
      rcases ru x with i|i
      · rw [i]; unfold slice; split
        · rename_i u
          have := sat x u.1 u.2
          omega
        · rfl
      rw [i,lift x i]
    let u := A.add a b
    have v (x : V) : R (A.add u x) * (1+A.b e (A.add u x)) = 2*R x - R x * (1+A.b e x) := by
      have d : R (A.add u x) = R x := by rw [t,t x]; exact A.sliceAffine R p a b (lift a ra) (lift b rb) x
      rw [d,A.mul,show A.b e u = -1 by unfold u; rw [A.mul,ea,eb,one_mul]]
      ring
    have s := A.shift (fun x => R x * (1+A.b e x)) u
    simp only [v,sum_sub_distrib,←mul_sum] at s
    omega
  let l := fun x => S x + (if e = x then 1 else 0) - P x
  have nn (x : V) : 0 ≤ l x := by
    have := su x
    unfold l
    split
    · have := pu x; omega
    rename_i y
    rcases pu x with i|i
    · omega
    rw [f x i (Ne.symm y),i]; decide
  have s : ∑ x, l x ≤ 0 := by
    simp only [l,sum_sub_distrib,sum_add_distrib,sum_ite_eq,mem_univ,ite_true]
    omega
  intro x
  refine ⟨fun i => ?_,fun ⟨i,j⟩ => f x i j⟩
  have d := single_le_sum (f := l) (fun t _ => nn t) (mem_univ x)
  change S x = 1 at i
  change P x = 1 ∧ x ≠ e
  have := pu x
  unfold l at d
  unfold l at s
  split at d
  · omega
  · rename_i hne; exact ⟨by omega,Ne.symm hne⟩
end QB.Space

/-! ## Attainment -/

/-! ## Seed -/
open Finset
namespace QB.LiftSeed

abbrev H := Bool × Bool
abbrev Four := H × H × H × H

def code (i : ℕ) : Four :=
  let d := fun n => (Nat.testBit i n, Nat.testBit i (n+4))
  (d 0,d 1,d 2,d 3)

def baseP : Finset Four := {code 137,code 152,code 139,code 154,code 141,code 156,code 143,code 158}
def extra := code 34
def allP := insert extra baseP
def remR : Finset Four := {code 10,code 14,code 130,code 134,code 155,code 159,code 8,code 12}
def noB : Finset Four := {code 8, code 12}
def zero : Four := code 0

def Q4 (a : Four) :=
  planeQ a.1 * (planeQ a.2.1 * (planeQ a.2.2.1 * planeQ a.2.2.2))
def B4 (a b : Four) :=
  planeB a.1 b.1 * (planeB a.2.1 b.2.1 * (planeB a.2.2.1 b.2.2.1 * planeB a.2.2.2 b.2.2.2))
def sum4 (a b : Four) : Four :=
  (pAdd a.1 b.1,pAdd a.2.1 b.2.1,pAdd a.2.2.1 b.2.2.1,pAdd a.2.2.2 b.2.2.2)

set_option maxRecDepth 6000
set_option maxHeartbeats 2000000
theorem sizes : baseP.card = 8 ∧ remR.card = 8 ∧ noB.card = 2 ∧ extra ∉ baseP := by decide
theorem positives : ∀ a ∈ allP, Q4 a = -1 := by
  simp only [allP,baseP,forall_mem_insert,mem_singleton,forall_eq]
  repeat' apply And.intro
  all_goals decide
theorem deletions : ∀ b ∈ remR, b ≠ zero ∧ Q4 b = 1 := by
  simp only [remR,forall_mem_insert,mem_singleton,forall_eq]
  repeat' apply And.intro
  all_goals decide
theorem badSub : noB ⊆ remR := by decide
theorem hits : ∀ a ∈ allP, ∀ b ∈ remR, B4 a b = 1 ↔ a = extra ∧ b ∈ noB := by
  simp only [allP,baseP,remR,forall_mem_insert,mem_singleton,forall_eq]
  repeat' apply And.intro
  all_goals decide
theorem external : ∀ a ∈ allP, ∀ b ∈ remR, B4 a b = -1 → sum4 a b ∉ remR := by
  simp only [allP,baseP,remR,forall_mem_insert,mem_singleton,forall_eq]
  repeat' apply And.intro
  all_goals decide
theorem internal : ∀ a ∈ allP, ∀ b ∈ allP, B4 a b = -1 → sum4 a b ∉ allP := by
  simp only [allP,baseP,forall_mem_insert,mem_singleton,forall_eq]
  repeat' apply And.intro
  all_goals decide
end QB.LiftSeed

/-! ## Blocks -/
open Finset
namespace QB.LiftSeed
variable {V : Type}
abbrev Big (V : Type) := H × H × H × H × V
def head4 (x : Big V) : Four := (x.1,x.2.1,x.2.2.1,x.2.2.2.1)
def rest (x : Big V) := x.2.2.2.2
def append (a : Four) (u : V) : Big V := (a.1,a.2.1,a.2.2.1,a.2.2.2,u)
def pack : Four × V ↪ Big V where
  toFun x := append x.1 x.2
  inj' := fun _ _ e => Prod.ext (congrArg head4 e) (congrArg rest e)
def block (X : Finset Four) (S : Finset V) := (X ×ˢ S).map pack
theorem blockCard (X : Finset Four) (S : Finset V) : (block X S).card = X.card*S.card := by
  rw [block,card_map,card_product]
theorem blockMem (X : Finset Four) (S : Finset V) (x : Big V) :
    x ∈ block X S ↔ head4 x ∈ X ∧ rest x ∈ S := by
  constructor
  · intro hx
    obtain ⟨u,g,rfl⟩ := mem_map.mp hx
    exact mem_product.mp g
  · rintro ⟨a,b⟩
    exact mem_map.mpr ⟨(head4 x,rest x),mem_product.mpr ⟨a,b⟩,rfl⟩
variable [Fintype V] {n : ℕ} (M : Model V n)
def raised := larger (larger (larger (larger M)))
theorem raisedQ (x : Big V) (s : M.h (rest x) = 1) : (raised M).h x = Q4 (head4 x) := by
  change _ * (_ * (_ * (_ * M.h (rest x)))) = _
  rw [s,mul_one]
  rfl
theorem raisedB (x y : Big V) (s : M.A.b (rest x) (rest y) = 1) :
    (raised M).A.b x y = B4 (head4 x) (head4 y) := by
  change _ * (_ * (_ * (_ * M.A.b (rest x) (rest y)))) = _
  rw [s,mul_one]
  rfl
theorem raisedAdd (x y : Big V) :
    head4 ((raised M).A.add x y) = sum4 (head4 x) (head4 y) := rfl
end QB.LiftSeed

/-! ## Solve -/
open Finset
namespace QB.Space
open scoped Classical
variable {V : Type} [Fintype V] (A : Space V)
theorem buildCorrection (g : V → ℤ) (q : ℤ) (bg : A.Base g q)
    (size : (Fintype.card V : ℤ) = q^2) (hq : 16 ≤ q)
    (k : ℕ) (big : 2*(k:ℤ) = q+2) (P R D : Finset V) (p : V)
    (pc : P.card = k) (rc : R.card + 1 = k) (dc : 8*(D.card:ℤ) = q)
    (pp : p ∈ P) (dr : D ⊆ R)
    (pg : ∀ x ∈ P, g x = -1) (rg : ∀ y ∈ R, y ≠ A.z ∧ g y = 1)
    (miss : ∀ x ∈ P, ∀ y ∈ R, A.b x y = 1 ↔ x = p ∧ y ∈ D)
    (ov : ∀ x ∈ P, ∀ y ∈ R, A.b x y = -1 → A.add x y ∉ R)
    (it : ∀ x ∈ P, ∀ y ∈ P, A.b x y = -1 → A.add x y ∉ P) :
    ∃ h, UnitS h ∧ h A.z = 1 ∧ (∑ x, h x) = q+2 ∧
      A.Beyond h q k ∧ 16*triples (A.Full h) = q^3-2*q := by
  let h := fun x => g x + (if x ∈ P then 2 else 0) - (if x ∈ R then 2 else 0)
  have z := bg.1
  have u := bg.2.1
  have hu : UnitS h := by
    intro x; specialize pg x; specialize rg x; specialize u x
    unfold h; split_ifs <;> grind
  have hz : h A.z = 1 := by
    specialize pg A.z; specialize rg A.z; unfold h; split_ifs <;> grind
  have hm : ∑ x, h x = q+2 := by
    simp [h,sum_sub_distrib,sum_add_distrib,bg.2.2.2,pc]; omega
  have i (x : V) : A.ins h g x = 1 ↔ x ∈ P := by
    specialize pg x; specialize rg x; specialize u x
    simp only [ins,h]; split_ifs <;> grind
  have j (x : V) : del h g x = 1 ↔ x ∈ R := by
    specialize pg x; specialize rg x; specialize u x
    simp only [del,h]; split_ifs <;> grind
  have d : dist h g = 2*(k:ℤ)-1 := by
    have l (x : V) : (if h x = g x then (0:ℤ) else 1) =
        (if x ∈ P then 1 else 0) + (if x ∈ R then 1 else 0) := by
      specialize pg x; specialize rg x
      unfold h; split_ifs <;> grind
    simp [dist,l,sum_add_distrib,pc]; omega
  have out : A.Beyond h q k := by
    intro v bv
    by_contra! short
    have same := A.uniqueBall q (2*(k:ℤ)-1) (by rw [size]; nlinarith) h v g bv bg
      (by omega) d.le
    rw [same] at short
    omega
  obtain ⟨a,b,_⟩ := A.editLaw h q k size hz hu hm g bg d
  refine ⟨h,hu,hz,hm,out,A.sharpCount h g q size bg hu (by omega) (by omega) ?_ ?_ ?_⟩
  · have l (x y : V) : A.ins h g x * del h g y * (1+A.b x y) =
        (if p = x then (if y ∈ D then 2 else 0) else 0) := by
      have e : A.ins h g x = 0 ∨ A.ins h g x = 1 := by unfold ins; split <;> simp
      have f : del h g y = 0 ∨ del h g y = 1 := by unfold del; split <;> simp
      by_cases px : x ∈ P
      · by_cases ry : y ∈ R
        · rw [(i x).mpr px,(j y).mpr ry]
          have := miss x px y ry
          rcases A.unit x y with t|t <;> rw [t] <;> split_ifs <;> grind
        · have o := f.resolve_right (fun e => ry ((j y).mp e))
          have nd : y ∉ D := fun v => ry (dr v)
          simp [o,nd]
      · have o := e.resolve_right (fun e => px ((i x).mp e))
        have ne : p ≠ x := by rintro rfl; exact px pp
        simp [o,ne]
    unfold tot
    simp only [l]
    rw [sum_comm]
    simp
    omega
  · rintro x y ix bxy ⟨dy,dz⟩
    exact ov _ ((i _).mp ix) _ ((j _).mp dy) bxy ((j _).mp dz)
  · rintro x y ix bxy ⟨iy,iz⟩
    exact it _ ((i _).mp ix) _ ((i _).mp iy) bxy ((i _).mp iz)
end QB.Space

/-! ## Lift -/
open Finset
namespace QB
open Space LiftSeed
open scoped Classical
theorem correctedWitness (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2) :
    ∃ I : Type, ∃ _ : Fintype I, ∃ T : Table I,
      T.Rank (2*m) ∧ T.profiles.card = Table.limit m + 1 ∧
      T.space.Beyond T.H ((2:ℤ)^m) k ∧
      16*triples (T.space.Full T.H) = ((2:ℤ)^m)^3-2*2^m := by
  have hm : 4 ≤ m := by
    by_contra! no
    have := pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 2) (show m ≤ 3 by omega)
    omega
  obtain ⟨n,rfl⟩ : ∃ n, m = n+4 := ⟨m-4,by omega⟩
  obtain ⟨V,ft,M,S,c,h,b⟩ := isotropicPool n
  obtain ⟨u,su⟩ := card_pos.mp (by rw [c]; exact pow_pos (by decide) _ : 0 < S.card)
  let N := raised M
  let p := LiftSeed.append extra u
  let P := insert p (block baseP S)
  let R := block remR S
  let D := block noB S
  have pn : p ∉ block baseP S := by
    intro hyp
    exact sizes.2.2.2 ((blockMem baseP S p).mp hyp).1
  have cf : ((2:ℤ)^(n+4)) = 16*S.card := by rw [c,pow_add]; push_cast; ring
  have pc : P.card = k := by
    unfold P
    rw [card_insert_of_notMem pn,blockCard,sizes.1]
    omega
  have rc : R.card+1 = k := by
    unfold R
    rw [blockCard,sizes.2.1]
    omega
  have dc : 8*(D.card:ℤ) = 2^(n+4) := by
    unfold D
    rw [blockCard,sizes.2.2.1]
    omega
  have pp : p ∈ P := mem_insert_self ..
  have dr : D ⊆ R := by
    intro y hy
    obtain ⟨i,j⟩ := (blockMem _ _ y).mp hy
    exact (blockMem _ _ y).mpr ⟨badSub i,j⟩
  have px (x : Big V) (e : x ∈ P) : head4 x ∈ allP ∧ rest x ∈ S ∧ (head4 x = extra ↔ x = p) := by
    rcases mem_insert.mp e with rfl|t
    · exact ⟨mem_insert_self ..,su,⟨fun _ => rfl,fun _ => rfl⟩⟩
    obtain ⟨i,j⟩ := (blockMem _ _ x).mp t
    have l : head4 x ≠ extra := fun w => sizes.2.2.2 (w ▸ i)
    have r : x ≠ p := fun w => pn (w ▸ t)
    exact ⟨mem_insert_of_mem i,j,iff_of_false l r⟩
  have pg (x : Big V) (e : x ∈ P) : N.h x = -1 := by
    obtain ⟨i,j,_⟩ := px x e
    exact (raisedQ M x (h _ j)).trans (positives _ i)
  have rg (y : Big V) (e : y ∈ R) : y ≠ N.A.z ∧ N.h y = 1 := by
    obtain ⟨i,j⟩ := (blockMem _ _ y).mp e
    obtain ⟨l,r⟩ := deletions _ i
    exact ⟨fun a => l (congrArg head4 a),(raisedQ M y (h _ j)).trans r⟩
  have miss (x : Big V) (e : x ∈ P) (y : Big V) (f : y ∈ R) :
      N.A.b x y = 1 ↔ x = p ∧ y ∈ D := by
    obtain ⟨i,j,a⟩ := px x e
    obtain ⟨l,r⟩ := (blockMem _ _ y).mp f
    change (raised M).A.b x y = 1 ↔ x = p ∧ y ∈ block noB S
    rw [raisedB M x y (b _ j _ r),hits _ i _ l,a,blockMem,and_iff_left r]
  have ov (x : Big V) (e : x ∈ P) (y : Big V) (f : y ∈ R)
      (t : N.A.b x y = -1) : N.A.add x y ∉ R := by
    intro l
    obtain ⟨i,j,_⟩ := px x e
    obtain ⟨a,r⟩ := (blockMem _ _ y).mp f
    have v := (raisedB M x y (b _ j _ r)).symm.trans t
    exact external _ i _ a v ((blockMem _ _ (N.A.add x y)).mp l).1
  have it (x : Big V) (e : x ∈ P) (y : Big V) (f : y ∈ P)
      (t : N.A.b x y = -1) : N.A.add x y ∉ P := by
    intro l
    obtain ⟨i,j,_⟩ := px x e
    obtain ⟨a,r,_⟩ := px y f
    have v := (raisedB M x y (b _ j _ r)).symm.trans t
    exact internal _ i _ a v (px _ l).1
  have bg : N.A.Base N.h ((2:ℤ)^(n+4)) := ⟨N.hzero,N.unit,N.law,N.mass⟩
  have sz : (Fintype.card (Big V) : ℤ) = ((2:ℤ)^(n+4))^2 := by
    rw [N.size,Nat.mul_comm 2 (n+4),pow_mul]; push_cast; rfl
  obtain ⟨t,unit,hz,mass,out,eq⟩ :=
    N.A.buildCorrection _ _ bg sz hq k big P R D p pc rc dc pp dr pg rg miss ov it
  let U : Sample _ (n+4) := ⟨N.A,t,unit,N.size,mass,hz⟩
  refine ⟨U.X,inferInstance,U.table,U.rank,U.count,U.preservesBeyond k out,?_⟩
  rw [U.transfer]
  exact eq
end QB

namespace QB
open Space
theorem correctedRankEight :
    ∃ I : Type, ∃ _ : Fintype I, ∃ T : Table I,
      T.Rank 8 ∧ T.profiles.card = 136 ∧
      (∀ g, T.space.Base g 16 → 15 < dist T.H g) ∧
      triples (T.space.Full T.H) = 254 := by
  obtain ⟨I,ft,T,r,c,o,t⟩ := correctedWitness 4 9 (by decide) (by decide)
  refine ⟨I,ft,T,r,c,o,?_⟩
  norm_num at t
  omega
end QB


/-! ## Theorem -/
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem correction (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    ((2:ℤ)^m)^3-2*2^m ≤ 16*triples (T.space.Full T.H) ∧
    (16*triples (T.space.Full T.H) = ((2:ℤ)^m)^3-2*2^m ↔
      ∃! w : (T.V → ℤ) × T.V, T.space.Corrected T.H w.1 ((2:ℤ)^m) w.2) ∧
    (∃ J : Type, ∃ _ : Fintype J, ∃ U : Table J,
      U.Rank (2*m) ∧ U.profiles.card = limit m + 1 ∧
      U.space.Beyond U.H ((2:ℤ)^m) k ∧
      16*triples (U.space.Full U.H) = ((2:ℤ)^m)^3-2*2^m) := by
  have rev (w : (T.V → ℤ) × T.V) (v : T.space.Corrected T.H w.1 ((2:ℤ)^m) w.2) :=
    T.space.patternCost T.H w.1 _ w.2 (T.size rank) T.hu v
  have att := correctedWitness m k hq big
  by_cases few : 16*triples (T.space.Full T.H) ≤ ((2:ℤ)^m)^3-2*2^m
  · obtain ⟨g,b,d,i,j⟩ := T.breakWindow m k hq big rank c out few
    obtain ⟨x,v⟩ := T.space.enforce T.H g m _ rfl hq (T.size rank) b T.hu
      (by omega) (by omega) few
    have a := rev (g,x) v
    refine ⟨a.ge,⟨fun _ => ⟨(g,x),v,?_⟩,fun ⟨w,l,_⟩ => rev w l⟩,att⟩
    rintro ⟨f,y⟩ s
    change T.space.Corrected T.H f _ y at s
    have r := s.removed
    have t := s.added
    have z : bits f T.space.z = 1 := by simp [bits,s.base.1]
    have dd := (T.space.counts T.H f T.hu s.base.2.1 T.h0).2.1
    have sz : 4*((2:ℤ)^m+1) < (Fintype.card T.V : ℤ) := by rw [T.size rank]; nlinarith
    have fg := T.space.uniqueBall _ _ sz T.H f g s.base b (by omega) (by omega)
    have mx := (T.space.exceptional T.H g _ hq (T.size rank) T.hu x v).2
    have my := (T.space.exceptional T.H f _ hq (T.size rank) T.hu y s).2
    apply Prod.ext fg
    change y = x
    by_contra ne
    exact (lt_asymm (mx y ne) (my x (Ne.symm ne)))
  exact ⟨by omega,⟨fun _ => by omega,fun ⟨w,l,_⟩ => rev w l⟩,att⟩

theorem incidenceAlone (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k)
    (optimal : 16*triples (T.space.Full T.H) = ((2:ℤ)^m)^3-2*2^m)
    {W : Type} [Fintype W] (L : W → W → W → Prop)
    (f : W → T.V) (inj : Function.Injective f)
    (complete : ∀ x y, T.space.Full T.H x y = 1 → ∃ j, f j = y)
    (lines : ∀ i j l, L i j l ↔ T.space.b (f i) (f j) = -1 ∧ T.H (f i) = 1 ∧
      T.H (f j) = 1 ∧ T.H (f l) = 1 ∧ T.space.add (f i) (f j) = f l) :
    ∃ i, (∀ j, j ≠ i → deg (projected L) j < deg (projected L) i) ∧
      (∃ g, T.space.Corrected T.H g ((2:ℤ)^m) (f i)) := by
  obtain ⟨⟨g,e⟩,s,_⟩ := (T.correction m k hq big rank c out).2.1.mp optimal
  obtain ⟨p,v⟩ := T.space.exceptional T.H g _ hq (T.size rank) T.hu e s
  obtain ⟨i,fi,l⟩ := T.space.observedMaximum T.H L f inj complete lines e p v
  exact ⟨i,l,g,by rw [fi]; exact s⟩

theorem firstCorrected16 (rank : T.Rank 8) (c : T.profiles.card = 136)
    (out : ∀ g, T.space.Base g 16 → 15 < dist T.H g) :
    254 ≤ triples (T.space.Full T.H) ∧ (triples (T.space.Full T.H) = 254 ↔
      ∃! w : (T.V → ℤ) × T.V, T.space.Corrected T.H w.1 16 w.2) := by
  obtain ⟨lo,eq,_⟩ := T.correction 4 9 (by decide) (by decide) rank c out
  norm_num at lo eq
  exact ⟨by omega,(show triples (T.space.Full T.H) = 254 ↔
    16*triples (T.space.Full T.H) = 4064 by omega).trans eq⟩
end QB.Table

/-! ## Difference -/
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem correctionInEighths (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    threshold ((2:ℤ)^m) k + 2^m ≤ 8*triples (T.space.Full T.H) ∧
    (8*triples (T.space.Full T.H) = threshold ((2:ℤ)^m) k + 2^m ↔
      ∃! w : (T.V → ℤ) × T.V, T.space.Corrected T.H w.1 ((2:ℤ)^m) w.2) := by
  obtain ⟨lo,t,_⟩ := T.correction m k hq big rank c out
  have d : 2*(threshold ((2:ℤ)^m) k + 2^m) = ((2:ℤ)^m)^3-2*2^m := by
    unfold threshold
    rw [mul_add,←mul_assoc,big,show 8*((k:ℤ)-1) = 4*2^m by omega]
    ring
  rw [←d] at lo t
  rw [←t]
  constructor <;> omega
end QB.Table

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms QB.Space.exactScore
#print axioms QB.Space.sharpCount
#print axioms QB.Space.overCost
#print axioms QB.Space.floorPow
#print axioms QB.Space.thickSizes
#print axioms QB.Space.slice_iff
#print axioms QB.Space.flatShift
#print axioms QB.Space.sliceAffine
#print axioms QB.Space.manyPairs
#print axioms QB.Space.denseQuad
#print axioms QB.Space.denseLoss
#print axioms QB.Space.contactSizeBound
#print axioms QB.Space.concentrate
#print axioms QB.Space.readColumns
#print axioms QB.Space.oldDegree
#print axioms QB.Space.insertedDegree
#print axioms QB.Space.insertionFromDegree
#print axioms QB.Space.recognizeExceptional
#print axioms QB.Space.fullFromIncidence
#print axioms QB.Space.transportMax
#print axioms QB.Space.recoverExceptional
#print axioms QB.Space.observedMaximum
#print axioms QB.Space.allMisses
#print axioms QB.Space.patternCost
#print axioms QB.Space.enforce
#print axioms QB.Space.exceptional
#print axioms QB.Space.ordinaryFlat
#print axioms QB.LiftSeed.sizes
#print axioms QB.LiftSeed.positives
#print axioms QB.LiftSeed.deletions
#print axioms QB.LiftSeed.badSub
#print axioms QB.LiftSeed.hits
#print axioms QB.LiftSeed.external
#print axioms QB.LiftSeed.internal
#print axioms QB.LiftSeed.blockCard
#print axioms QB.LiftSeed.blockMem
#print axioms QB.LiftSeed.raisedQ
#print axioms QB.LiftSeed.raisedB
#print axioms QB.LiftSeed.raisedAdd
#print axioms QB.Space.buildCorrection
#print axioms QB.correctedWitness
#print axioms QB.correctedRankEight
#print axioms QB.Table.correction
#print axioms QB.Table.incidenceAlone
#print axioms QB.Table.firstCorrected16
#print axioms QB.Table.correctionInEighths
