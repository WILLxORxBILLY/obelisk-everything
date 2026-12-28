import Mathlib

/-!
Normalizing lifts over an arbitrary central kernel. Only two transports
of cosets are needed. They need not be compatible as a group action.
The conclusion includes the commuting case t = 1.
-/
set_option autoImplicit false
namespace CentralLifts
open Subgroup
variable {G : Type*} [Group G] {x y t c d : G}

def twist (x y : G) := x*y*(y*x)⁻¹

theorem swap (x y : G) : x*y = twist x y * (y*x) := by
  simp [twist,mul_assoc]

/-- Centrality of one square already forces the twist to square to one. -/
theorem twist_square (hx : x^2 ∈ center G) (ht : t ∈ center G)
    (rel : x*y = t*(y*x)) : t^2 = 1 := by
  apply mul_right_cancel (b := y*x^2)
  calc
    t^2 * (y*x^2) = t*((t*(y*x))*x) := by simp only [pow_two,mul_assoc]
    _ = t*((x*y)*x) := by rw [← rel]
    _ = (x*t)*(y*x) := by
      rw [mul_assoc x y x,← mul_assoc,← mem_center_iff.mp ht x]
    _ = x*(x*y) := by rw [mul_assoc,← rel]
    _ = 1*(y*x^2) := by rw [one_mul,mem_center_iff.mp hx y,pow_two,mul_assoc]

theorem product_square (hx : x^2 ∈ center G) (rel : x*y = t*(y*x)) :
    (x*y)^2 = t * (x^2 * y^2) := by
  calc
    (x*y)^2 = t * (y*x^2*y) := by
      rw [pow_two]
      calc
        x*y*(x*y) = t*(y*x)*(x*y) := congrArg (· * (x*y)) rel
        _ = _ := by simp only [pow_two,mul_assoc]
    _ = t * (x^2 * y^2) := by rw [mem_center_iff.mp hx y,mul_assoc (x^2),pow_two y]

theorem central_square (x : G) (hc : c ∈ center G) : (x*c)^2 = x^2*c^2 :=
  (show Commute x c from mem_center_iff.mp hc x).mul_pow 2

theorem slide (x y c : G) (hd : d ∈ center G) :
    (x*d)*(y*c) = (x*y)*(d*c) := by
  rw [mul_assoc,← mul_assoc d,← mem_center_iff.mp hd y,mul_assoc y,← mul_assoc]

theorem adjust_swap (rel : x*y = t*(y*x)) (hc : c ∈ center G) (hd : d ∈ center G) :
    (x*d)*(y*c) = t*((y*c)*(x*d)) := by
  rw [slide x y c hd,slide y x d hc,rel,mul_assoc,mem_center_iff.mp hc d]

/-- Equalities of squares suffice. The correction from transporting x
adjusts y, and conversely. -/
theorem normalize (hx : x^2 ∈ center G) (hy : y^2 ∈ center G) (ht : t ∈ center G)
    (rel : x*y = t*(y*x)) (hc : c ∈ center G) (hd : d ∈ center G)
    (fx : x^2 = (x*y*c)^2) (fy : y^2 = (x*y*d)^2) :
    t^2 = 1 ∧ (x*d)^2 = t ∧ (y*c)^2 = t ∧ ((x*d)*(y*c))^2 = t ∧
      (x*d)*(y*c) = t*((y*c)*(x*d)) := by
  have tt := twist_square hx ht rel
  have sq := product_square hx rel
  have cancel (z : G) (e : t*z = 1) : z = t := by
    apply mul_left_cancel (a := t)
    rw [e, ← pow_two,tt]
  have yy : (y*c)^2 = t := by
    apply cancel
    apply mul_left_cancel (a := x^2)
    rw [mul_one,central_square y hc]
    calc
      x^2 * (t*(y^2*c^2)) = t*(x^2*y^2)*c^2 := by
        rw [← mul_assoc,← mem_center_iff.mp hx t]
        simp only [mul_assoc]
      _ = x^2 := by rw [← sq,← central_square _ hc,← fx]
  have xx : (x*d)^2 = t := by
    apply cancel
    apply mul_left_cancel (a := y^2)
    rw [mul_one,central_square x hd]
    calc
      y^2 * (t*(x^2*d^2)) = t*(x^2*y^2)*d^2 := by
        rw [← mul_assoc,← mem_center_iff.mp hy t,mul_assoc t,
          ← mul_assoc (y^2),← mem_center_iff.mp hy (x^2)]
        simp only [mul_assoc]
      _ = y^2 := by rw [← sq,← central_square _ hd,← fy]
  have rel' := adjust_swap rel hc hd
  refine ⟨tt,xx,yy,?_,rel'⟩
  have central : (x*d)^2 ∈ center G := xx.symm ▸ ht
  rw [product_square central rel',xx,yy,← pow_two,tt,mul_one]

/-- K may be any central subgroup. The automorphisms fix its elements
pointwise and carry the indicated cosets to the product coset. -/
theorem from_automorphisms (K : Subgroup G) (central : K ≤ center G)
    (hx : x^2 ∈ K) (hy : y^2 ∈ K) (ht : twist x y ∈ K)
    (F H : G ≃* G) (fixF : ∀ z ∈ K, F z = z) (fixH : ∀ z ∈ K, H z = z)
    (toF : (x*y)⁻¹ * F x ∈ K) (toH : (x*y)⁻¹ * H y ∈ K) :
    ∃ c ∈ K, ∃ d ∈ K, (twist x y)^2 = 1 ∧
      (x*d)^2 = twist x y ∧ (y*c)^2 = twist x y ∧ ((x*d)*(y*c))^2 = twist x y ∧
      (x*d)*(y*c) = twist x y * ((y*c)*(x*d)) := by
  refine ⟨_,toF,_,toH,normalize (central hx) (central hy) (central ht) (swap x y)
    (central toF) (central toH) ?_ ?_⟩
  · rw [mul_inv_cancel_left,← map_pow,fixF _ hx]
  · rw [mul_inv_cancel_left,← map_pow,fixH _ hy]

#print axioms twist_square
#print axioms product_square
#print axioms adjust_swap
#print axioms normalize
#print axioms from_automorphisms
end CentralLifts
