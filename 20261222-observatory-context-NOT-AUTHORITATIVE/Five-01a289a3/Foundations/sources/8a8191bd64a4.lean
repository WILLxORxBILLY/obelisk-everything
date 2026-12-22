import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace Nonlinear
noncomputable section

theorem safe (u p e : ℝ) (hu : 0 < u) (um : u ≤ 1)
    (hp : 0 ≤ p) (hm : p < 1) (he : 0 ≤ e) (em : e ≤ 1)
    (cap : p ≤ e*u) :
    p*(1-u)/((1-p)*u+p*(1-u)) ≤ e := by
  have a : 0 < (1-p)*u+p*(1-u) := by
    have := mul_pos (sub_pos.mpr hm) hu
    linarith [mul_nonneg hp (sub_nonneg.mpr um)]
  rw [div_le_iff₀ a]
  have h : p ≤ u := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right cap (sub_nonneg.mpr um),
    mul_nonneg (mul_nonneg he hu.le) (sub_nonneg.mpr h),
    mul_nonneg (mul_nonneg he hp) (sub_nonneg.mpr um)]

theorem margin (a b r x : ℝ) (h : a ≤ b+r) (hc : x+r ≤ a) : x ≤ b := by
  linarith

theorem mass (risk miss radius : ℝ) (hr : 0 < radius)
    (h : miss * radius^2 ≤ risk) : 1-risk/radius^2 ≤ 1-miss := by
  have u := (le_div_iff₀ (pow_pos hr 2)).mpr h
  linarith

theorem gap (p m q u v : ℝ) (hp : p = 8/10^13) (hm : 4/100 < m)
    (hq : q < 8/10^15) (hu : 38*p*m ≤ u) (hv : v ≤ 49*q) :
    824/10^15 < u-v := by
  subst p
  linarith

theorem cap : let q : ℝ := 36*(1183744/236652769 + 4/5000)^7
    1/2^47 < q ∧ q < 8/10^15 := by norm_num

theorem lower (p : ℝ) (hp : 0 < p) (small : p ≤ 1/2^38) :
    38*p*Real.log 2 ≤ -p*Real.log p-(1-p)*Real.log (1-p) := by
  have u := Real.log_le_log hp small
  rw [Real.log_div (by norm_num) (by norm_num),Real.log_one,Real.log_pow] at u
  norm_num at u
  have h : 0 < 1-p := by linarith
  have g := Real.log_nonpos h.le (show 1-p ≤ 1 by linarith)
  nlinarith [mul_nonpos_of_nonneg_of_nonpos h.le g, mul_le_mul_of_nonneg_left u hp.le]

theorem upper (q : ℝ) (hq : 1/2^47 < q) (small : q < 1) :
    -q*Real.log q-(1-q)*Real.log (1-q) ≤ 49*q*Real.log 2 := by
  have h : 0 < q := by linarith
  have g : 0 < 1-q := by linarith
  have u := Real.log_le_log (by norm_num : (0:ℝ) < 1/2^47) hq.le
  rw [Real.log_div (by norm_num) (by norm_num),Real.log_one,Real.log_pow] at u
  norm_num at u
  have t := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (inv_pos.mpr g)) g.le
  rw [Real.log_inv,mul_sub,mul_inv_cancel₀ g.ne'] at t
  have b := Real.log_le_sub_one_of_pos (show (0:ℝ)<(2:ℝ)⁻¹ by norm_num)
  rw [Real.log_inv] at b
  nlinarith [mul_le_mul_of_nonneg_left u h.le,mul_le_mul_of_nonneg_left b h.le]

theorem radial (a b c : ℝ) (diagonal : a = c) (same : a = b) : b = c := by
  exact same.symm.trans diagonal

theorem gateCollision {Y : Type} (f : Bool → Y) (same : f false = f true)
    (u : Bool → ℝ) (hu : u true < u false) :
    ¬ ∃ d : {y // ∃ x, f x = y} → ℝ, ∀ x, d ⟨f x,x,rfl⟩ = u x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => hu.ne (h _ _ same).symm

theorem repair {Y Z : Type} (f : Bool → Y) (same : f false = f true)
    (u : Bool → ℝ) (hu : u true < u false) (g : Bool → Z) :
    (∃ d : {y // ∃ x, (f x,g x) = y} → ℝ, ∀ x, d ⟨(f x,g x),x,rfl⟩ = u x)
      ↔ g false ≠ g true := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => hu.ne (h false true (Prod.ext same e)).symm
  · intro h a b e
    have he := congrArg Prod.snd e
    cases a <;> cases b
    · rfl
    · exact (h he).elim
    · exact (h he.symm).elim
    · rfl

end
end Nonlinear
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Nonlinear.safe
#print axioms Nonlinear.margin
#print axioms Nonlinear.mass
#print axioms Nonlinear.gap
#print axioms Nonlinear.cap
#print axioms Nonlinear.lower
#print axioms Nonlinear.upper
#print axioms Nonlinear.radial
#print axioms Nonlinear.gateCollision
#print axioms Nonlinear.repair

-- An affine map preserving the directions of the axes and one diagonal is radial with a single scale.
theorem Nonlinear.affineRigidity (A B C D x y u v r a b : ℝ)
    (ha : a ≠ 0) (hb : b ≠ 0)
    (east : A+x = u) (west : -A+x = -u)
    (north : D+y = v) (south : -D+y = -v)
    (cross : B+x = 0) (other : C+y = 0)
    (dx : A*a+B*b+x = r*a) (dy : C*a+D*b+y = r*b) :
    u = v ∧ r = u := by
  have hx : x = 0 := by linarith
  have hy : y = 0 := by linarith
  have hB : B = 0 := by linarith
  have hC : C = 0 := by linarith
  rw [hx,hB,zero_mul,add_zero,add_zero] at dx
  rw [hy,hC,zero_mul,zero_add,add_zero] at dy
  have h1 := mul_right_cancel₀ ha dx
  have h2 := mul_right_cancel₀ hb dy
  constructor <;> linarith

theorem Nonlinear.rejectQuadratic (A B C x : ℤ) (a : 0 < A) (h : B*B ≤ A*C) :
    0 ≤ A*x*x+2*B*x+C := by
  apply nonneg_of_mul_nonneg_right _ a
  nlinarith [sq_nonneg (A*x+B)]

theorem Nonlinear.safeSector (v u s : ℝ) (_hs : 0 ≤ s)
    (h : v ≤ u+s) (_g : 0 ≤ u) :
    (9/10)*v^2 - 9*s^2 ≤ u^2 ∨ v < 0 := by
  by_cases k : v < 0
  · exact Or.inr k
  left
  have hv := mul_self_le_mul_self (le_of_not_gt k) h
  nlinarith [sq_nonneg (u-9*s)]

#print axioms Nonlinear.affineRigidity
#print axioms Nonlinear.rejectQuadratic
#print axioms Nonlinear.safeSector

theorem Nonlinear.binaryChoice (u : ℝ) (hu : 0 < u) (hm : u ≤ 1)
    (gate : Bool) (valid : gate = true → (4:ℝ)/10^9 ≤ u) :
    let p : ℝ := if gate then 8/10^13 else 0
    p*(1-u)/((1-p)*u+p*(1-u)) ≤ 1/5000 := by
  intro p
  apply Nonlinear.safe u p (1/5000) hu hm
  · unfold p; split <;> norm_num
  · unfold p; split <;> norm_num
  · norm_num
  · norm_num
  · unfold p
    split
    · rename_i h
      linarith [valid h]
    · linarith
#print axioms Nonlinear.binaryChoice
