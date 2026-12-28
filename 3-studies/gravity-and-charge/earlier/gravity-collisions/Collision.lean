import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The finite collision step. Slopes may be nonlinear in each occupation.
    Input: vanishing collision four-vector for every positive population.
    Output: one constant on all six positive half-lines. -/
set_option autoImplicit false
noncomputable section
namespace Collision

abbrev V := ℝ × ℝ × ℝ × ℝ

def A (a b : ℝ) : V := (40*a+10*b,40*a-10*b,0,0)
def B (c d : ℝ) : V := (25*c+25*d,15*c+15*d,20*c-20*d,0)
def C (e f : ℝ) : V := (25*e+25*f,15*e+15*f,0,12*e-12*f)

def Balance (r s : ℝ) (U V W : Collision.V) : Prop :=
  r*(U.1-V.1) + s*(W.1-V.1) = 0 ∧
  r*(U.2.1-V.2.1) + s*(W.2.1-V.2.1) = 0 ∧
  r*(U.2.2.1-V.2.2.1) + s*(W.2.2.1-V.2.2.1) = 0 ∧
  r*(U.2.2.2-V.2.2.2) + s*(W.2.2.2-V.2.2.2) = 0

theorem left {r : ℝ} (hr : r ≠ 0) {U V W : Collision.V}
    (h : Balance r 0 U V W) : U=V := by
  simp only [Balance, zero_mul, add_zero, mul_eq_zero, hr, false_or, sub_eq_zero] at h
  exact Prod.ext h.1 (Prod.ext h.2.1 (Prod.ext h.2.2.1 h.2.2.2))

theorem right {s : ℝ} (hs : s ≠ 0) {U V W : Collision.V}
    (h : Balance 0 s U V W) : W=V := by
  simp only [Balance, zero_mul, zero_add, mul_eq_zero, hs, false_or, sub_eq_zero] at h
  exact Prod.ext h.1 (Prod.ext h.2.1 (Prod.ext h.2.2.1 h.2.2.2))

theorem equalAB {a b c d : ℝ} (h : A a b = B c d) :
    a=c ∧ b=c ∧ d=c := by
  simp only [A,B,Prod.mk.injEq] at h
  obtain ⟨hu,hv,hw,_⟩ := h
  exact ⟨by linarith,by linarith,by linarith⟩

theorem equalCB {e f c d : ℝ} (h : C e f = B c d) :
    e=c ∧ f=c ∧ d=c := by
  simp only [C,B,Prod.mk.injEq] at h
  obtain ⟨hu,_,hw,hz⟩ := h
  exact ⟨by linarith,by linarith,by linarith⟩

def Compatible (p q : ℝ) (a b c d e f : ℝ → ℝ) : Prop :=
  ∀ x y u v z w : ℝ, 0<x → 0<y → 0<u → 0<v → 0<z → 0<w →
    Balance (p*(x*y-u*v)) (q*(z*w-u*v))
      (A (a x) (b y)) (B (c u) (d v)) (C (e z) (f w))

theorem universal {p q : ℝ} (hp : p ≠ 0) (hq : q ≠ 0)
    {a b c d e f : ℝ → ℝ} (h : Compatible p q a b c d e f) :
    ∃ k : ℝ, ∀ x : ℝ, 0<x →
      a x = k ∧ b x = k ∧ c x = k ∧ d x = k ∧ e x = k ∧ f x = k := by
  have ab (x y u v : ℝ) (hx : 0<x) (hy : 0<y) (hu : 0<u) (hv : 0<v)
      (hne : x*y ≠ u*v) : a x = c u ∧ b y = c u ∧ d v = c u := by
    have hh := h x y u v u v hx hy hu hv hu hv
    rw [sub_self, mul_zero] at hh
    exact equalAB (left (mul_ne_zero hp (sub_ne_zero.mpr hne)) hh)
  have cb (z w u v : ℝ) (hz : 0<z) (hw : 0<w) (hu : 0<u) (hv : 0<v)
      (hne : z*w ≠ u*v) : e z = c u ∧ f w = c u ∧ d v = c u := by
    have hh := h u v u v z w hu hv hu hv hz hw
    rw [sub_self, mul_zero] at hh
    exact equalCB (right (mul_ne_zero hq (sub_ne_zero.mpr hne)) hh)
  refine ⟨c 1, ?_⟩
  intro x hx
  have hx1 : 0<x+1 := by linarith
  have hx2 : 0<x+2 := by linarith
  have g := ab x x 1 (x*x+1) hx hx zero_lt_one (by nlinarith) (by linarith)
  have r := cb x x 1 (x*x+1) hx hx zero_lt_one (by nlinarith) (by linarith)
  have s := ab (x+1) 1 x 1 hx1 zero_lt_one hx zero_lt_one (by linarith)
  have t := ab (x+1) 1 1 1 hx1 zero_lt_one zero_lt_one zero_lt_one (by linarith)
  have j := ab (x+2) 1 1 x hx2 zero_lt_one zero_lt_one hx (by linarith)
  exact ⟨g.1,g.2.1,s.1.symm.trans t.1,j.2.2,r.1,r.2.1⟩

theorem calibrated {p q : ℝ} (hp : p ≠ 0) (hq : q ≠ 0)
    {a b c d e f : ℝ → ℝ} (h : Compatible p q a b c d e f) (ha : a 1 = 1) :
    ∀ x : ℝ, 0<x →
      a x = 1 ∧ b x = 1 ∧ c x = 1 ∧ d x = 1 ∧ e x = 1 ∧ f x = 1 := by
  obtain ⟨k,hk⟩ := universal hp hq h
  have hk1 := (hk 1 zero_lt_one).1.symm.trans ha
  rw [hk1] at hk
  exact hk

#print axioms universal
#print axioms calibrated
end Collision
