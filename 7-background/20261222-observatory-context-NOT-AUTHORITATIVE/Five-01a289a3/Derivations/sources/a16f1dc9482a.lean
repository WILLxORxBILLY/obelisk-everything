import Obelisk
import Obelisk.Readings.Continuations
import Mathlib.Tactic.Linarith

namespace Intrinsic
def Sign {X : Type} (p : X → ℚ) := ∀ x, p x = 1 ∨ p x = -1
def Flat {X : Type} (S : X → Prop) (p : X → ℚ) :=
  ∀ x y, S x → S y → p x = p y
def Both {X : Type} (S : X → Prop) (p : X → ℚ) :=
  ∃ x y, S x ∧ S y ∧ p x = 1 ∧ p y = -1

theorem dichotomy {X : Type} (u v p : X → ℚ) (a b : ℚ)
    (hp : Sign p) (linear : ∀ x, p x = a * u x + b * v x)
    (x y : X) (ax : u x = 1) (bx : v x = 1)
    (ay : u y = 1) (by' : v y = -1) : a = 0 ∨ b = 0 := by
  have e := linear x
  have d := linear y
  rw [ax,bx] at e
  rw [ay,by'] at d
  rcases hp x with h|h <;> rcases hp y with g|g
  · right; linarith
  · left; linarith
  · left; linarith
  · right; linarith

theorem two_fibres {X : Type} (u v p : X → ℚ) (a b : ℚ)
    (hp : Sign p) (linear : ∀ x, p x = a * u x + b * v x)
    (x y : X) (ax : u x = 1) (bx : v x = 1)
    (ay : u y = 1) (by' : v y = -1)
    (S T : X → Prop) (hu : Flat S u) (hv : Flat T v) :
    ¬ (Both S p ∧ Both T p) := by
  rintro ⟨⟨i,j,hi,hj,pi,pj⟩,⟨k,l,hk,hl,pk,pl⟩⟩
  rcases dichotomy u v p a b hp linear x y ax bx ay by' with h|h
  · have eq : p k = p l := by rw [linear k,linear l,h,hv k l hk hl]; simp
    linarith
  · have eq : p i = p j := by rw [linear i,linear j,h,hu i j hi hj]; simp
    linarith

/-- A true product survives testing against every linear functional killing
    the admissible space. This is the pure-tensor witness in the relaxation. -/
theorem tensor_witness {X : Type} (K : (X → ℚ) → Prop)
    (f g p : X → ℚ) (hp : K p) (prod : ∀ x, f x * g x = p x)
    (T : (X → ℚ) → ℚ) (kill : ∀ z, K z → T z = 0) :
    T (fun x => f x * g x) = 0 := by
  rw [show (fun x => f x * g x) = p from funext prod]
  exact kill p hp

theorem square_witness {X : Type} (f : X → ℚ) (h : Sign f)
    (x y : X) : f x * f x = f y * f y := by
  rcases h x with hx|hx <;> rcases h y with hy|hy <;> rw [hx,hy] <;> norm_num

theorem no_both {X Y : Type} (read : X → Y) (p : X → ℚ)
    (h : ∃ d : {y // ∃ x, read x = y} → ℚ, ∀ x, d ⟨read x,x,rfl⟩ = p x)
    (y : Y) : ¬ Both (fun x => read x = y) p := by
  rintro ⟨x,z,hx,hz,px,pz⟩
  have e := (Obelisk.recovery_iff_constant_on_fibres read p).mp h x z (hx.trans hz.symm)
  linarith

open ObeliskSearch
theorem reusable {I P : Type} (E : I → P → Prop) (h : Irredundant E)
    (s t : P → Prop) (same : ∀ i, Hit (E i) s ↔ Hit (E i) t) :
    SameFuture E s t := (memory_iff h s t).mpr same

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms dichotomy
#print axioms two_fibres
#print axioms tensor_witness
#print axioms square_witness
#print axioms no_both
#print axioms reusable
end Intrinsic
