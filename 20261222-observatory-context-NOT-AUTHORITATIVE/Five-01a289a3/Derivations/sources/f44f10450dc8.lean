import NineEditBoundary
import Mathlib.Data.Nat.Prime.Basic

/-! ## Frontier -/
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (g h : V → ℤ)
theorem twistedMass (q : ℤ) (pos : 2 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g) (a : V) (neg : g a = -1) (hi : 2 < A.W g a) : (∑ x, g x) = -q := by
  let f := fun x => g x * A.b a x
  have u : UnitS f := by
    intro x
    rcases gu x with i|i <;> rcases A.unit a x with j|j <;> simp [f,i,j]
  have z : f A.z = 1 := by simp [f,gz,A.bz]
  have c : A.Clean f := by
    intro x y
    by_cases b : A.b x y = -1
    · have l : f (A.add x y) = -(f x * f y) := by
        unfold f
        rw [A.mul,A.law g gu cl _ _ b]
        ring
      rcases u x with i|i <;> rcases u y with j|j <;> simp [Bad,line,oddBit,b,l,i,j]
    · simp [Bad,line,oddBit,b]
  obtain ⟨p,m⟩ := A.cleanMass f z u c hi q (by omega) size
  have fa : f a = -1 := by simp [f,neg,A.alt]
  have l := (A.twist f p q m a fa).2.1
  have e : (fun x => f x * A.b a x) = g := by
    funext x
    rcases A.unit a x with i|i <;> simp [f,i]
  rwa [e] at l

theorem nextCost (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (gz : g A.z = 1) (gu : UnitS g) (cl : A.Clean g)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (near : dist h g ≤ q+5) (low : ∑ x, g x ≤ 2) :
    q^3 ≤ 16*triples (A.Full h) := by
  obtain ⟨c,d,nn⟩ := A.counts h g hu gu hz
  have z : bits g A.z = 1 := by simp [bits,gz]
  let a := ∑ x, A.ins h g x
  let b := ∑ x, del h g x
  have i : q ≤ 2*a := by unfold a; omega
  have j : 2*b ≤ 2*a-q := by unfold a b; omega
  have l : a ≤ q+5 := by unfold a; omega
  have v := binarySum g gu

  have w (x : V) (nx : x ≠ A.z) (ng : g x = -1) :
      2 * A.W (bits g) x ≤ 2 + (2*a-q) := by
    have t := A.cleanWalshCap g q (by omega) size gz gu cl x
    have l' : A.W g x ≤ 2 + (2*a-q) := by
      by_cases u : 2 < A.W g x
      · have := A.twistedMass g q (by omega) size gz gu cl x ng u
        unfold a; omega
      omega
    have e (y : V) : 2 * (bits g y * A.b x y) = A.b x y + g y * A.b x y := by
      rcases gu y with s|s <;> simp [bits,s]; ring
    unfold W at *
    have r := sum_congr (s₁ := univ) rfl (fun y _ => e y)
    rw [←mul_sum,sum_add_distrib,A.orth x nx] at r
    omega
  have s (x : V) : -b ≤ A.W (del h g) x := by
    unfold b
    rw [←sum_neg_distrib]
    apply sum_le_sum
    intro y _
    rcases A.unit x y with e|e <;> unfold del <;> split <;> rw [e] <;> decide
  let L := q^2+5*q-10*a
  have p (x : V) : L * A.ins h g x ≤ 2 * (A.ins h g x *
      ((∑ y, bits g y) - A.W (bits g) x - 2*(∑ y, del h g y) + 2*A.W (del h g) x)) := by
    unfold ins
    split
    · rename_i e
      have wx := w x e.1 e.2.2
      have sx := s x
      unfold L a
      unfold a b at j
      unfold a at wx
      unfold b at sx
      omega
    · simp
  have t := sum_le_sum (s := univ) (fun x _ => p x)
  rw [←mul_sum,←mul_sum,←A.scoreSum h g] at t
  have u := (A.balanceEdits h g hu gu cl).1

  have step : 0 ≤ q^2-10*a := by nlinarith
  have t' : L*a ≤ 8*triples (A.Full h) := by unfold a; omega
  unfold L at t'
  nlinarith only [t',mul_nonneg (sub_nonneg.mpr i) step]

theorem nextLocate (q : ℤ) (hq : 16 ≤ q) (size : (Fintype.card V : ℤ) = q^2)
    (even : ∃ w : ℤ, q^2 = 2*w) (hz : h A.z = 1) (hu : UnitS h)
    (mass : ∑ x, h x = q+2) (few : 16*triples (A.Full h) ≤ q^3-4*q) :
    ∃ g, A.Base g q ∧ dist h g ≤ q+5 := by
  let r := (q+5).toNat
  have er : (r:ℤ) = q+5 := by unfold r; omega
  have u := A.upper h hu hz q (by omega) size mass
  rw [A.six _ (A.reg h).1,A.six _ (A.reg h).2] at u
  have cost : reserve r r (Fintype.card V) (triples (A.Bad h)) := by
    unfold reserve
    rw [size,er]
    nlinarith only [u,few,hq,sq_nonneg (q-16)]
  have sz : 12*(r:ℤ)+4 ≤ (Fintype.card V : ℤ) := by rw [size,er]; nlinarith
  rw [←size] at even
  obtain ⟨g,z,w,c,d⟩ := A.decodeRadius h r r le_rfl sz even hz hu cost
  rw [er] at d
  have high : 2 < ∑ x, g x := by
    by_contra! low
    have := A.nextCost g h q hq size z w c hz hu mass d low
    omega
  obtain ⟨p,m⟩ := A.cleanMass g z w c high q (by omega) size
  exact ⟨g,⟨z,w,p,m⟩,d⟩

theorem nextClose (q : ℤ) (k : ℕ) (hq : 16 ≤ q) (big : 2*(k:ℤ) = q+2)
    (size : (Fintype.card V : ℤ) = q^2) (even : ∃ w : ℤ, q^2 = 2*w)
    (hz : h A.z = 1) (hu : UnitS h) (mass : ∑ x, h x = q+2)
    (few : 8*triples (A.Full h) ≤ threshold q k) :
    ∃ g, A.Base g q ∧ dist h g ≤ 2*(k:ℤ)-1 := by
  unfold threshold at few

  have top : 16*triples (A.Full h) ≤ q^3-4*q := by
    have e : 2*((k:ℤ)*(q^2+2*q-8*((k:ℤ)-1))) = q^3-4*q := by
      rw [←mul_assoc,big]
      have : 8*((k:ℤ)-1) = 4*q := by omega
      rw [this]; ring
    omega
  obtain ⟨g,b,d⟩ := A.nextLocate h q hq size even hz hu mass top
  refine ⟨g,b,?_⟩
  obtain ⟨i,j,_⟩ := A.counts h g hu b.2.1 hz
  rw [b.2.2.2] at i
  have z : bits g A.z = 1 := by simp [bits,b.1]
  have l := (A.simpleBound h g q b hu).1
  rw [size] at l
  let a := ∑ x, A.ins h g x
  have e : (∑ x, del h g x) = a-1 := by unfold a; omega
  rw [e] at l
  have r : 2*a ≤ q+6 := by unfold a at *; omega
  have s : 0 < q^2+2*q+8-8*(a+k) := by nlinarith
  have y : a ≤ k := by
    by_contra! no
    change a * _ ≤ _ at l
    nlinarith only [mul_pos (sub_pos.mpr no) s,l,few]
  unfold a at *
  omega
end QB.Space

/-! ## Dual -/
open Finset
namespace QB.Space
open scoped Classical

theorem forceSize (m : ℕ) (q a b : ℤ) (hq : q = 2^m) (prod : a*b = q^2)
    (lo : q < 2*a) (hi : q ≤ b) : a = q ∧ b = q := by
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
  have j : q ≤ a := by rw [hq,ea]; exact pow_le_pow_right₀ (by decide) l
  constructor <;> nlinarith

variable {V : Type} [Fintype V] (A : Space V) (R : V → ℤ)
noncomputable def contacts (x : V) : ℤ := if ∀ r, R r = 1 → A.b x r = -1 then 1 else 0
noncomputable def flat (p x : V) : ℤ :=
  if ∀ y, A.contacts R y = 1 → A.b x y = A.b x p then 1 else 0

theorem contactWalsh (p : V) (hp : A.contacts R p = 1) (x : V) :
    A.W (A.contacts R) x = (∑ y, A.contacts R y) * (A.flat R p x * A.b x p) := by
  unfold flat
  split
  · rename_i u
    rw [one_mul,sum_mul]
    apply sum_congr rfl
    intro y _
    by_cases e : A.contacts R y = 1
    · rw [u y e]
    · have z : A.contacts R y = 0 := by unfold contacts at *; split_ifs at * <;> simp_all
      rw [z,zero_mul,zero_mul]
  · rename_i no
    push Not at no
    obtain ⟨y,hy,d⟩ := no
    have neg : A.b x (A.add y p) = -1 := by
      rw [A.mul]
      rcases A.unit x y with i|i <;> rcases A.unit x p with j|j <;> simp_all
    have u (z : V) : A.contacts R (A.add (A.add y p) z) = A.contacts R z := by
      have eq (r : V) (hr : R r = 1) : A.b (A.add (A.add y p) z) r = A.b z r := by
        have v (t : V) (h : A.contacts R t = 1) : A.b r t = -1 := by
          unfold contacts at h
          split at h
          · rename_i a; rw [A.sym]; exact a r hr
          · contradiction
        rw [A.sym,A.mul,A.mul,v y hy,v p hp,A.sym z r]
        ring
      unfold contacts
      split_ifs <;> first | rfl | grind
    have l := A.shift (fun t => A.contacts R t * A.b x t) (A.add y p)
    have nb (t : V) : A.b x (A.add (A.add y p) t) = -A.b x t := by rw [A.mul,neg,neg_one_mul]
    simp only [u,nb,mul_neg,sum_neg_distrib] at l
    rw [zero_mul,mul_zero]
    unfold W
    omega
end QB.Space

/-! ## Saturate -/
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

/-! ## Cap -/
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

/-! ## Break -/
open Finset
namespace QB.Table
open QB.Space
variable {I : Type} [Fintype I] (T : Table I)

theorem firstBreak (m k : ℕ) (hq : 16 ≤ (2:ℤ)^m) (big : 2*(k:ℤ) = 2^m+2)
    (rank : T.Rank (2*m)) (c : T.profiles.card = limit m + 1)
    (out : T.space.Beyond T.H ((2:ℤ)^m) k) :
    threshold ((2:ℤ)^m) k < 8*triples (T.space.Full T.H) := by
  by_contra! few
  have even : ∃ w : ℤ, ((2:ℤ)^m)^2 = 2*w := by
    cases m with
    | zero => norm_num at hq
    | succ n => exact ⟨2*((2:ℤ)^n)^2,by rw [pow_succ]; ring⟩
  have mass := T.onePastMass m rank c
  obtain ⟨g,b,d⟩ := T.space.nextClose T.H _ k hq big (T.size rank) even T.h0 T.hu mass few
  obtain ⟨i,j,_⟩ := T.space.counts T.H g T.hu b.2.1 T.h0
  rw [b.2.2.2] at i
  have z : bits g T.space.z = 1 := by simp [bits,b.1]
  have u := out g b
  have r : dist T.H g = 2*(k:ℤ)-1 := by omega
  obtain ⟨l,s,a,t⟩ := T.space.editLaw T.H _ k (T.size rank) T.h0 T.hu mass g b r
  have cap := T.space.capacity T.H g m _ rfl (T.size rank) b (t.mp (le_antisymm few a)) (by omega)
  omega

theorem rankEightBreak (rank : T.Rank 8) (c : T.profiles.card = 136)
    (out : ∀ g, T.space.Base g 16 → 15 < dist T.H g) :
    253 ≤ triples (T.space.Full T.H) := by
  have t := T.firstBreak 4 9 (by decide) (by decide) rank c out
  norm_num [threshold] at t
  omega
end QB.Table

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms QB.Space.twistedMass
#print axioms QB.Space.nextCost
#print axioms QB.Space.nextLocate
#print axioms QB.Space.nextClose
#print axioms QB.Space.forceSize
#print axioms QB.Space.contactWalsh
#print axioms QB.Space.contact_iff
#print axioms QB.Space.flat_iff
#print axioms QB.Space.flatSizes
#print axioms QB.Space.capacity
#print axioms QB.Table.firstBreak
#print axioms QB.Table.rankEightBreak
