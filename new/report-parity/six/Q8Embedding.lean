import CarryPair
import Arbitrary

/-!
The nontrivial twisted relations give an actual subgroup isomorphic to
Mathlib's quaternion group of order eight. The ambient group is arbitrary.
-/
set_option autoImplicit false
namespace Q8Embedding
open QuaternionGroup
variable {G : Type*} [Group G] {x y t : G}

abbrev Q8 := QuaternionGroup 2

/-- Every nontrivial kernel in Q8 contains the central involution. -/
theorem faithful (f : Q8 →* G) (h : f (a 2) ≠ 1) : Function.Injective f := by
  have elements : ∀ q : Q8, q = 1 ∨ q = a 2 ∨ q^2 = a 2 := by decide +kernel
  have trivial (q : Q8) (hq : f q = 1) : q = 1 := by
    rcases elements q with one | centre | sq
    · exact one
    · exact (h (centre ▸ hq)).elim
    · exact (h (by rw [← sq,map_pow,hq,one_pow])).elim
  intro u v eq
  exact mul_inv_eq_one.mp (trivial (u*v⁻¹) (by rw [map_mul,map_inv,eq,mul_inv_cancel]))

/-- Mathlib's a(1) maps to x, xa(0) to y, and a(2) to t. -/
theorem embedding (hx : x^2 = t) (hy : y^2 = t) (ht : t^2 = 1)
    (rel : x*y = t*(y*x)) (nt : t ≠ 1) :
    ∃ f : Q8 →* G, Function.Injective f ∧ f (a 1) = x ∧ f (xa 0) = y ∧ f (a 2) = t := by
  have order : x^(2*2:ℕ) = 1 := by rw [pow_mul,hx,ht]
  have central : Commute t y := hy ▸ (Commute.refl y).pow_left 2
  have inv : t*x = x⁻¹ := by
    apply mul_right_cancel (b := x)
    rw [mul_assoc,← pow_two,hx,← pow_two,ht,inv_mul_cancel]
  have conjugate : x*y = y*x⁻¹ := by rw [rel,← mul_assoc,central.eq,mul_assoc,inv]
  have powers (k : ℕ) : x^k*y = y*(x^k)⁻¹ := by
    induction k with
    | zero => simp
    | succ n ih =>
      rw [pow_succ',mul_assoc,ih,← mul_assoc,conjugate]
      rw [show x*x^n = x^n*x from (Commute.refl x).pow_right n, mul_inv_rev,mul_assoc]
  let r (i : ZMod (2*2)) := x^i.val
  have add (i j : ZMod (2*2)) : r (i+j) = r i * r j := by
    unfold r
    rw [ZMod.val_add,← pow_add]
    conv_rhs => rw [← Nat.mod_add_div (i.val+j.val) (2*2),pow_add,pow_mul,order,one_pow,mul_one]
  have sub (i j : ZMod (2*2)) : r (j-i) = (r i)⁻¹ * r j := by
    apply mul_left_cancel (a := r i)
    rw [← add,add_sub_cancel,mul_inv_cancel_left]
  have rzero : r 0 = 1 := by simp [r]
  have rone : r 1 = x := by
    unfold r
    rw [show (1 : ZMod (2*2)).val = 1 by decide,pow_one]
  have rtwo : r 2 = t := by
    change x^((2 : ZMod (2*2)).val) = t
    rw [show (2 : ZMod (2*2)).val = 2 by decide,hx]
  let eval : Q8 → G
    | a i => r i
    | xa i => y * r i
  have mul : ∀ u v : Q8, eval (u*v) = eval u * eval v := by
    rintro (i | i) (j | j)
    · exact add i j
    · change y * r (j-i) = r i * (y * r j)
      rw [sub,← mul_assoc,← powers, mul_assoc]
    · change y * r (i+j) = y * r i * r j
      rw [add,mul_assoc]
    · change r (↑(2:ℕ)+j-i) = y*r i * (y*r j)
      have e : (↑(2:ℕ) : ZMod (2*2)) + j - i = 2 + (j-i) := by push_cast; abel
      rw [e,add,rtwo,sub,← hy,pow_two]
      have turn : r i * y = y * (r i)⁻¹ := powers i.val
      rw [mul_assoc y (r i),← mul_assoc (r i),turn]
      simp only [mul_assoc]
  let f : Q8 →* G := { toFun := eval, map_one' := rzero, map_mul' := mul }
  have ft : f (a 2) = t := rtwo
  refine ⟨f,faithful f (ft ▸ nt),rone,?_,ft⟩
  change y * r 0 = y
  rw [rzero,mul_one]

/-- The two exact returns yield the embedding if their common square
is nontrivial. -/
theorem of_returns (hx : x*y*x = y) (hy : y*x*y = x) (nt : x^2 ≠ 1) :
    ∃ f : Q8 →* G, Function.Injective f ∧ f (a 1) = x ∧ f (xa 0) = y ∧ f (a 2) = x^2 := by
  obtain ⟨sq,_,ord,_,_,rel⟩ := CarryPair.carry hx hy
  exact embedding rfl sq ord rel nt

/-- A nontrivial central twist and the two kernel-fixing transports
give a genuine copy of Q8 on centrally adjusted lifts. -/
theorem of_automorphisms (K : Subgroup G) (central : K ≤ Subgroup.center G)
    (hx : x^2 ∈ K) (hy : y^2 ∈ K) (ht : CentralLifts.twist x y ∈ K)
    (F H : G ≃* G) (fixF : ∀ z ∈ K, F z = z) (fixH : ∀ z ∈ K, H z = z)
    (toF : (x*y)⁻¹ * F x ∈ K) (toH : (x*y)⁻¹ * H y ∈ K)
    (nt : CentralLifts.twist x y ≠ 1) :
    ∃ c ∈ K, ∃ d ∈ K, ∃ f : Q8 →* G, Function.Injective f ∧
      f (a 1) = x*d ∧ f (xa 0) = y*c ∧ f (a 2) = CentralLifts.twist x y := by
  obtain ⟨c,hc,d,hd,ord,sx,sy,_,rel⟩ :=
    CentralLifts.from_automorphisms K central hx hy ht F H fixF fixH toF toH
  exact ⟨c,hc,d,hd,embedding sx sy ord rel nt⟩

#print axioms faithful
#print axioms embedding
#print axioms of_returns
#print axioms of_automorphisms
end Q8Embedding
