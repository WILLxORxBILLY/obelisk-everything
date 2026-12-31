import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Basic
set_option autoImplicit false
namespace Three
noncomputable section

/-- Unresolved mass in a single cell with positive and negative masses p and q. -/
def mixed (p q : ℝ) := 4*p*q/(p+q)
def error (d u : ℝ) := 3*(d^2+u)^2 - 64*u

theorem same {d u v : ℝ} (hu : d^2+u ≤ 1) (hv : d^2+v ≤ 1)
    (h : error d u = error d v) : u = v := by
  have h' : (u-v) * (3*((d^2+u)+(d^2+v))-64) = 0 := by
    unfold error at h
    linarith only [h]
  exact sub_eq_zero.mp ((mul_eq_zero.mp h').resolve_right (by linarith))

theorem exchange {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (h : mixed x y = mixed x z) : y = z := by
  unfold mixed at h
  have a := (div_eq_div_iff (add_pos hx hy).ne' (add_pos hx hz).ne').mp h
  have b : 4*x*x*(y-z) = 0 := by linarith only [a]
  exact sub_eq_zero.mp ((mul_eq_zero.mp b).resolve_left (by positivity))

theorem asymmetric {x y : ℝ} (hx : 0 < x) (hy : 0 < y)
    (h : mixed (4*x) (4*y) = mixed (6*x) (3*y)) : x = y := by
  unfold mixed at h
  have a := (div_eq_div_iff (by positivity) (by positivity)).mp h
  have b : 96*x*y*(x-y) = 0 := by linarith only [a]
  exact sub_eq_zero.mp ((mul_eq_zero.mp b).resolve_left (by positivity))

theorem scale {x : ℝ} (hx : 0 < x) (bound : 286*x < 1)
    (h : error (1-42*x) (8*x) = 0) : x = 1/294 := by
  let t : ℝ := (1-42*x)^2+8*x
  have ht : 0 < t := by unfold t; positivity
  have aa : (x-1/294)*((1764*x-70)*3*(t+16/21)-512) = 0 := by
    unfold error at h
    unfold t
    linarith only [h]
  have hb : 1764*x-70 < 0 := by linarith only [bound]
  exact sub_eq_zero.mp ((mul_eq_zero.mp aa).resolve_right (by
    have bb : 0 < t + 16/21 := by positivity
    linarith only [mul_neg_of_neg_of_pos hb bb]))

theorem triangle {x a b c : ℝ} (ab : a+b=x) (bc : b+c=x) (ca : c+a=x) :
    a=x/2 ∧ b=x/2 ∧ c=x/2 := by
  constructor
  · linarith
  constructor <;> linarith

/-- A split into two cells on the counted point must obey this equation. -/
theorem binary {t s q : ℝ} (hs : 0 < s) (ht : s < t)
    (h : 4*(q-s/14)^2/(s*(t-s)) = 5/21) :
    3*(s-14*q)^2 = 35*s*(t-s) := by
  have he := (div_eq_iff (mul_pos hs (sub_pos.mpr ht)).ne').mp h
  linarith only [he]

private theorem halve {x z t : ℤ} (h : 3*z^2=35*x*(4*t-x)) :
    2 ∣ x ∧ 2 ∣ z := by
  have ee : ∀ a b c : ZMod 4, 3*b^2=35*a*(4*c-a) → 2*a=0 ∧ 2*b=0 := by decide
  have ff := ee x z t (by simpa only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat, Int.cast_sub] using congrArg (fun r : ℤ => (r : ZMod 4)) h)
  have gg : (4:ℤ) ∣ 2*x := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (by push_cast; exact ff.1)
  have jj : (4:ℤ) ∣ 2*z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (by push_cast; exact ff.2)
  omega

private theorem seventh {x z t : ℤ} (h : 3*z^2=35*x*(7*t-x)) :
    7 ∣ x ∧ 7 ∣ z := by
  have ee : ∀ a b c : ZMod 7, 3*b^2=35*a*(7*c-a) → b=0 := by decide
  have zz : (7:ℤ) ∣ z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (ee x z t (by simpa only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat, Int.cast_sub] using congrArg (fun r : ℤ => (r : ZMod 7)) h))
  refine ⟨?_,zz⟩
  obtain ⟨v,hv⟩ := zz
  rw [hv] at h
  have hh : 21*v^2=5*x*(7*t-x) := by linarith only [h]
  have ff : ∀ a b c : ZMod 7, 21*b^2=5*a*(7*c-a) → a=0 := by decide
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (ff x v t (by simpa only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat, Int.cast_sub] using congrArg (fun r : ℤ => (r : ZMod 7)) hh))

private theorem sixth {x z : ℤ} (h : 3*z^2=35*x*(6-x)) (lo : 0<x) (hi : x<6) :
    False := by
  have ee : ∀ a b : ZMod 3, 3*b^2=35*a*(6-a) → a=0 := by decide
  have xx : (3:ℤ) ∣ x := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp (ee x z (by simpa only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat, Int.cast_sub] using congrArg (fun r : ℤ => (r : ZMod 3)) h))
  have hh : x=3 := by omega
  rw [hh] at h
  have hh' : z^2=105 := by linarith only [h]
  have ff : ∀ b : ZMod 9, b^2≠105 := by decide
  exact ff z (by simpa only [Int.cast_mul, Int.cast_pow, Int.cast_ofNat, Int.cast_sub] using congrArg (fun r : ℤ => (r : ZMod 9)) hh')

theorem noTwo (k : ℕ) (x z : ℤ) (lo : 0<x) (hi : x<294*2^k)
    (h : 3*z^2=35*x*(294*2^k-x)) : False := by
  induction k generalizing x z with
  | zero =>
    norm_num at hi h
    obtain ⟨⟨a,ha⟩,⟨b,hb⟩⟩ := seventh (t:=42) h
    rw [ha,hb] at h
    have hh : 3*b^2=35*a*(42-a) := by linarith only [h]
    obtain ⟨⟨c,hc⟩,⟨d,hd⟩⟩ := seventh (t:=6) hh
    rw [hc,hd] at hh
    exact sixth (x:=c) (z:=d) (by linarith only [hh]) (by omega) (by omega)
  | succ k ih =>
    rw [pow_succ (2:ℤ) k] at hi h
    rw [show (294:ℤ)*(2^k*2)=4*(147*2^k) by ring] at h
    obtain ⟨⟨a,ha⟩,⟨b,hb⟩⟩ := halve h
    rw [ha,hb] at h
    exact ih a b (by omega) (by linarith only [hi,ha]) (by linarith only [h])

#print axioms same
#print axioms exchange
#print axioms asymmetric
#print axioms scale
#print axioms triangle
#print axioms binary
#print axioms noTwo
end
end Three
