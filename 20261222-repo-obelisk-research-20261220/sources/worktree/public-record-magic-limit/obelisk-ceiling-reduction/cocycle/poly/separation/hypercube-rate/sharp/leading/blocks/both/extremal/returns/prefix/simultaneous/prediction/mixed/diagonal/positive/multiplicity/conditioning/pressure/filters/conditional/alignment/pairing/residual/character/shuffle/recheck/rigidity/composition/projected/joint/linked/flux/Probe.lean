import Obelisk
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace Flux
set_option maxHeartbeats 1200000
theorem hidden :
    ¬ ∃ d : {y // ∃ _x : Bool, () = y} → Bool, ∀ x : Bool, d ⟨(),x,rfl⟩ = x := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ())
    (fun x => x)).mp h false true rfl
  exact Bool.noConfusion e
theorem mirror (x y z : Bool) : (((x ^^ y) ^^ y) ^^ false) = x ∧
    ((x ^^ z) ^^ (z ^^ y)) = (x ^^ y) := by
  cases x <;> cases y <;> cases z <;> decide

-- Scalar part of a simultaneous Gaussian pointer bound.
theorem simultaneous (P B E d c : ℝ) (hp : 0 ≤ P) (hd : 0 ≤ d)
    (posterior : P^2 ≤ c+E^2) (diff : B ≤ P+d) (loss : E ≤ 2*d)
    (he : 0 ≤ E) (hb : 0 ≤ B) (small : c+4*d^2 ≤ 4) :
    B^2 ≤ c+4*d+5*d^2 := by
  have k : E^2 ≤ 4*d^2 := by nlinarith
  have t : P ≤ 2 := by nlinarith
  have x : B^2 ≤ (P+d)^2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right t hd]

theorem momentTail (c d m b t u : ℝ) (hd : 0 ≤ d) (ht : 0 ≤ t)
    (h : d ≤ t) (hm : 0 ≤ m)
    (total : b ≤ c + d^2*m) (scale : m ≤ u) :
    b ≤ c + t^2*u := by
  nlinarith [mul_le_mul_of_nonneg_right (show d^2 ≤ t^2 by nlinarith) hm,
    mul_le_mul_of_nonneg_left scale (sq_nonneg t)]

theorem radial (j a b x : ℝ) (h : 0 ≤ x) (u : x ≤ 1)
    (ha : a=j+x^4*b) (hb : 0 ≤ b) :
    j ≤ a ∧ a ≤ j+b := by
  have e : x^2 ≤ 1 := by nlinarith
  have f : x^4 ≤ 1 := by nlinarith [sq_nonneg x]
  constructor
  · nlinarith [mul_nonneg (sq_nonneg (x^2)) hb]
  · nlinarith [mul_le_mul_of_nonneg_right f hb]

-- Q is one joint signed quantity. R is the scaled star mass.
theorem project (j s r p q u S V U N : ℝ)
    (a : S = r*s-p) (b : V=p-q) (c : U=p-u)
    (d : N = j^2*S+(1+j)^2*V+2*j*(1+j)*U) :
    N = j^2*(r*s)+(1+4*j+2*j^2)*p-(1+j)^2*q-2*j*(1+j)*u := by
  rw [d,a,b,c]
  ring

-- Finite inversion of the radial second moment.
theorem twoStep (r s p f m err : ℝ)
    (hr : 1 < r) (walk : m = (1+(r-1)*s)/r+(r-1)*f)
    (e : err = (r-1)*(f-p)-p+(1-s)/r) :
    r*p = m-s-err := by
  rw [walk,e]
  have h : 0 < r := by linarith
  field_simp
  ring

theorem band (r s B p C t : ℝ) (hs : s ≤ 1)
    (lo : 0 ≤ B) (hi : B ≤ C+t*(1+(r-1)*s))
    (err : -1 ≤ p-(B-s) ∧ p-(B-s) ≤ 1) (small : -1 ≤ s) :
    -2 ≤ p ∧ p ≤ C+2+t*(1+(r-1)*s) := by
  constructor <;> linarith

-- The angular witness of degree four and its error certificate.
theorem fourth (J m q e : ℝ) (mass : J ≤ m) (h : m-q ≤ e) : J ≤ q+e := by
  linarith

theorem split (J x K h R d t : ℝ) (a : J ≤ x+40*K+h)
    (b : K ≤ R+d) (c : R ≤ t) :
    J ≤ x+40*(t+d)+h := by linarith

theorem qScale (x a r s L t : ℝ) (h : x-a*(r*s) ≤ L+t*(r*s))
    (k : -(L+t*(r*s)) ≤ x-a*(r*s)) :
    (a-t)*(r*s)-L ≤ x ∧ x ≤ (a+t)*(r*s)+L := by
  constructor <;> linarith

theorem finiteRepair (a t L x r s : ℝ) (ha : t < a)
    (h : (a-t)*(r*s)-L ≤ x) :
    r*s ≤ (x+L)/(a-t) := by
  apply (le_div_iff₀ (by linarith : 0 < a-t)).mpr
  linarith
end Flux
#print axioms Flux.hidden
#print axioms Flux.mirror
#print axioms Flux.simultaneous
#print axioms Flux.momentTail
#print axioms Flux.radial
#print axioms Flux.project
#print axioms Flux.twoStep
#print axioms Flux.band
#print axioms Flux.fourth
#print axioms Flux.split
#print axioms Flux.qScale
#print axioms Flux.finiteRepair
namespace Flux
theorem collective (P B E d c : ℝ) (hd : 0 ≤ d)
    (hp : 0 ≤ P) (hb : 0 ≤ B) (he : 0 ≤ E)
    (initial : B ≤ P+2*d) (final : E ≤ 2*d)
    (retrodiction : P^2 ≤ c+E^2) (small : c+4*d^2 ≤ 4) :
    B^2 ≤ c+8*d+8*d^2 := by
  have q : E^2 ≤ 4*d^2 := by nlinarith
  have bnd : P ≤ 2 := by nlinarith
  have a : B^2 ≤ (P+2*d)^2 := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right bnd hd]
theorem starScale (j s t q m : ℝ)
    (a : 1/3 ≤ j) (c : t ≤ 1/50)
    (h : (j^2/(1+2*j)^2-t)*s-m ≤ q) (d : 0 ≤ s) :
    s ≤ 50*(q+m) := by
  have e : 1/25 ≤ j^2/(1+2*j)^2 := by
    apply (le_div_iff₀ (by positivity : 0 < (1+2*j)^2)).mpr
    nlinarith [mul_nonneg (show 0 ≤ 3*j-1 by linarith) (show 0 ≤ 7*j+1 by linarith)]
  have k : 1/50 ≤ j^2/(1+2*j)^2-t := by linarith
  linarith [mul_le_mul_of_nonneg_right k d]
end Flux
#print axioms Flux.collective
#print axioms Flux.starScale
