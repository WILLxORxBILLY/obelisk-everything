import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module

/-!
Two real symmetric actions, a record projection and a signed comparison.
The proofs require neither a basis nor a probability law.
-/
set_option autoImplicit false
noncomputable section
open scoped RealInnerProductSpace
namespace ForkGeometry

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

structure Carrier (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] where
  P : E →ₗ[ℝ] E
  T : E →ₗ[ℝ] E
  pp : ∀ x, P (P x) = P x
  tt : ∀ x, T (T x) = x
  ps : ∀ x y, ⟪P x, y⟫ = ⟪x, P y⟫
  ts : ∀ x y, ⟪T x, y⟫ = ⟪x, T y⟫

namespace Carrier
variable (c : Carrier E)

def A (x : E) := c.P (c.T (c.P x))
def L (x : E) := c.T (c.P x) - c.A x
def D (x : E) := c.P x - c.A (c.A x)
def J (x : E) := c.P x + c.P x - x
def R (x : E) := c.J (c.T x)

/-- The whole space is the sum of the visible space and its image by T.
Use this hypothesis only for the implication from compression to anticommutation. -/
def Minimal := ∀ x : E, ∃ u v, c.P u = u ∧ c.P v = v ∧ x = u + c.T v

theorem visible (x : E) : c.P (c.A x) = c.A x := c.pp _
theorem invisible (x : E) : c.P (c.L x) = 0 := by
  rw [L, map_sub, c.visible]
  exact sub_self _

theorem orthogonal {u v : E} (hu : c.P u = u) (hv : c.P v = 0) : ⟪u,v⟫ = 0 := by
  rw [← hu, c.ps, hv, inner_zero_right]

theorem orthogonal_iff {v : E} : (∀ u, c.P u = u → ⟪u,v⟫ = 0) ↔ c.P v = 0 := by
  refine ⟨fun h => ?_, fun hv _ hu => c.orthogonal hu hv⟩
  apply (inner_self_eq_zero (𝕜 := ℝ)).mp
  rw [← c.ps, c.pp]
  exact h _ (c.pp _)

theorem symmetric (x y : E) : ⟪c.A x,y⟫ = ⟪x,c.A y⟫ := by
  rw [A,A,c.ps,c.ts,c.ps]

theorem isometry (x y : E) : ⟪c.T x,c.T y⟫ = ⟪x,y⟫ := by
  rw [c.ts,c.tt]

theorem defect (x : E) : c.D x = c.P (c.T (c.L x)) := by
  rw [L, map_sub, c.tt, map_sub, c.pp, D, show c.A (c.A x) = c.P (c.T (c.P (c.A x))) from rfl, c.visible]

/-- Equality of bilinear forms is the full operator identity D = L* L. -/
theorem gram (x y : E) : ⟪x,c.D y⟫ = ⟪c.L x,c.L y⟫ := by
  rw [c.defect, ← c.ps, ← c.ts]
  rw [show c.L x = c.T (c.P x) - c.A x from rfl, inner_sub_left,
      c.orthogonal (c.visible x) (c.invisible y), sub_zero]

theorem defect_zero : (∀ x, c.D x = 0) ↔ (∀ x, c.L x = 0) := by
  constructor
  · intro h x
    apply (inner_self_eq_zero (𝕜 := ℝ)).mp
    rw [← c.gram, h, inner_zero_right]
  · intro h x
    rw [c.defect,h,map_zero,map_zero]

theorem full_defect : (∀ x, c.D x = c.P x) ↔ (∀ x, c.A x = 0) := by
  constructor
  · intro h x
    have sub : c.A (c.A x) = 0 := sub_eq_self.mp (h x)
    apply (inner_self_eq_zero (𝕜 := ℝ)).mp
    rw [c.symmetric,sub,inner_zero_right]
  · intro h x
    rw [D,h (c.A x),sub_zero]

theorem reflect (x : E) : c.J (c.J x) = x := by
  simp only [J,map_sub,map_add,c.pp]
  abel

theorem visible_reflect {x : E} (h : c.P x = x) : c.J x = x := by
  rw [J,h,add_sub_cancel_right]

theorem hidden_reflect {x : E} (h : c.P x = 0) : c.J x = -x := by
  rw [J,h,zero_add,zero_sub]

theorem reflect_add (x y : E) : c.J (x+y) = c.J x + c.J y := by
  simp only [J,map_add]
  abel

theorem reflect_neg (x : E) : c.J (-x) = -c.J x := by
  simp only [J,map_neg]
  abel

theorem quarter_iff : (∀ x, c.R (c.R x) = -x) ↔ (∀ x, c.J (c.T x) = -c.T (c.J x)) := by
  constructor
  · intro h x
    have y := congrArg c.J (h (c.T x))
    simp only [R, c.tt, c.reflect, c.reflect_neg] at y
    exact (neg_eq_iff_eq_neg.mp y.symm)
  · intro h x
    change c.J (c.T (c.J (c.T x))) = _
    rw [h, c.reflect, c.tt]

theorem anti_zero (h : ∀ x, c.J (c.T x) = -c.T (c.J x)) (x : E) : c.A x = 0 := by
  have r := h (c.P x)
  rw [c.visible_reflect (c.pp x),J] at r
  have s : c.A x + c.A x = 0 := by
    rw [← sub_add_cancel (c.A x + c.A x) (c.T (c.P x))]
    exact (congrArg (· + c.T (c.P x)) r).trans (neg_add_cancel _)
  have t : (2 : ℝ) • c.A x = 0 := (two_smul ℝ _).trans s
  exact (smul_eq_zero.mp t).resolve_left two_ne_zero

theorem zero_anti (m : c.Minimal) (h : ∀ x, c.A x = 0) (x : E) :
    c.J (c.T x) = -c.T (c.J x) := by
  obtain ⟨u,v,hu,hv,rfl⟩ := m x
  have zero {w} (hw : c.P w = w) : c.P (c.T w) = 0 := by
    simpa only [A, hw] using h w
  rw [map_add, c.tt, c.reflect_add, c.hidden_reflect (zero hu), c.visible_reflect hv,
      c.reflect_add, c.visible_reflect hu, c.hidden_reflect (zero hv), map_add, map_neg, c.tt]
  abel

theorem full_quarter (m : c.Minimal) : (∀ x, c.D x = c.P x) ↔ (∀ x, c.R (c.R x) = -x) := by
  rw [c.full_defect, c.quarter_iff]
  exact ⟨c.zero_anti m,c.anti_zero⟩

theorem leak_free_iff : (∀ x, c.L x = 0) ↔ (∀ x, c.P (c.T x) = c.T (c.P x)) := by
  constructor
  · intro h x
    have eq (y : E) : c.T (c.P y) = c.A y := sub_eq_zero.mp (h y)
    have row (z : E) : ⟪z,c.P (c.T x)⟫ = ⟪z,c.T (c.P x)⟫ := by
      rw [← c.ps,← c.ts,eq,eq,c.symmetric]
    apply sub_eq_zero.mp
    apply (inner_self_eq_zero (𝕜 := ℝ)).mp
    rw [inner_sub_right,row,sub_self]
  · intro h x
    rw [L,A,h,c.pp,sub_self]


/-- The first three moments of the visible compression at a visible unit vector.
In the occurrence model these are the raw moments of the conditional sign mean. -/
def m (e : E) : ℝ := ⟪e,c.A e⟫
def q (e : E) : ℝ := ⟪c.A e,c.A e⟫
def b (e : E) : ℝ := ⟪c.A e,c.A (c.A e)⟫
def U (e : E) : ℝ := 1 - c.q e
def V (e : E) : ℝ := c.q e - (c.m e)^2

/-- Preserve the visible reference vector e, take the second unit vector
from the hidden space, and read the two-by-two compression of T itself. -/
def Exact (e : E) (s : ℝ) : Prop :=
  ∃ w : E, c.P w = 0 ∧ ⟪w,w⟫ = 1 ∧ ⟪c.T e,w⟫ = s ∧ ⟪w,c.T w⟫ = -c.m e

variable {e : E}

theorem mean (he : c.P e = e) : ⟪e,c.T e⟫ = c.m e := by
  rw [m,A,he,← c.ps,he]

theorem leakage_sq (he : c.P e = e) (hn : ⟪e,e⟫ = 1) : ⟪c.L e,c.L e⟫ = c.U e := by
  rw [← c.gram,D,he,inner_sub_right,hn,← c.symmetric]
  rfl

theorem visible_sq (hn : ⟪e,e⟫ = 1) :
    ⟪c.A e - c.m e • e,c.A e - c.m e • e⟫ = c.V e := by
  rw [inner_sub_left, inner_sub_right, inner_sub_right, real_inner_smul_right,
    real_inner_smul_left, real_inner_smul_left, real_inner_smul_right, hn,
    real_inner_comm e (c.A e)]
  unfold m V q m
  ring

theorem third (he : c.P e = e) : ⟪c.L e,c.T (c.L e)⟫ = c.b e - c.m e := by
  have ha : ⟪c.A e,c.T (c.A e)⟫ = c.b e := by
    rw [b,show c.A (c.A e) = c.P (c.T (c.P (c.A e))) from rfl, c.visible, ← c.ps, c.visible]
  rw [L,he,map_sub,c.tt, inner_sub_left,inner_sub_right,inner_sub_right,c.isometry,
      ha,real_inner_comm e (c.T e),c.mean he,real_inner_comm e (c.A e)]
  unfold m
  ring

theorem aligns (he : c.P e = e) {w : E} (hw : c.P w = 0) :
    ⟪c.L e,w⟫ = ⟪c.T e,w⟫ := by
  rw [L,he,inner_sub_left,c.orthogonal (c.visible e) hw,sub_zero]

theorem saturated (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) {w : E} (hw : c.P w = 0) (hw' : ⟪w,w⟫ = 1)
    (hc : ⟪c.T e,w⟫ = s) : c.L e = s • w := by
  apply sub_eq_zero.mp
  apply (inner_self_eq_zero (𝕜 := ℝ)).mp
  rw [inner_sub_left,inner_sub_right,inner_sub_right,real_inner_smul_left,
      real_inner_smul_right,real_inner_smul_left,real_inner_smul_right,hw',
      real_inner_comm (c.L e) w,c.leakage_sq he hn,c.aligns he hw,hc,← hs]
  ring

theorem residual_test (he : c.P e = e) {s : ℝ} (hs : s^2 = c.U e)
    {w : E} (h : c.L e = s • w) :
    s^2 * (⟪w,c.T w⟫ + c.m e) = c.b e - c.m e * c.q e := by
  have a := c.third he
  rw [h,map_smul,real_inner_smul_left,real_inner_smul_right] at a
  rw [U] at hs
  linear_combination a + c.m e * hs

theorem exact_iff (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hpos : 0 < s) (hs : s^2 = c.U e) :
    c.Exact e s ↔ c.b e = c.m e * c.q e := by
  constructor
  · rintro ⟨w,hw,hw',hc,ht⟩
    have a := c.residual_test he hs (c.saturated he hn hs hw hw' hc)
    rw [ht,neg_add_cancel,mul_zero] at a
    exact sub_eq_zero.mp a.symm
  · intro h
    have nz := hpos.ne'
    let w : E := s⁻¹ • c.L e
    have hL : c.L e = s • w := (smul_inv_smul₀ nz _).symm
    have hw : c.P w = 0 := by rw [show w = _ from rfl, map_smul, c.invisible, smul_zero]
    have hw' : ⟪w,w⟫ = 1 := by
      have a := c.leakage_sq he hn
      rw [hL, real_inner_smul_left, real_inner_smul_right, ← hs, pow_two] at a
      apply mul_left_cancel₀ nz
      apply mul_left_cancel₀ nz
      rwa [mul_one]
    refine ⟨w,hw,hw',?_,?_⟩
    · rw [← c.aligns he hw,hL,real_inner_smul_left,hw',mul_one]
    · have a := c.residual_test he hs hL
      rw [h,sub_self] at a
      exact eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp a).resolve_left (pow_ne_zero 2 nz))


/-- Keeping the visible compression keeps the three moments. -/
theorem fixed_visible (d : Carrier E) (e : E) (h : ∀ x, d.A x = c.A x) :
    d.m e = c.m e ∧ d.q e = c.q e ∧ d.b e = c.b e := by
  simp only [m,q,b,h,and_self]

/-- The extra components needed for any exact reading of the sign. -/
def Front (e w : E) (s : ℝ) := c.T e - (c.m e • e + s • w)
def Back (e w : E) (s : ℝ) := c.T w - (s • e - c.m e • w)

theorem front_eq (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) {w : E} (hw : c.P w = 0) (hw' : ⟪w,w⟫ = 1)
    (hc : ⟪c.T e,w⟫ = s) : c.Front e w s = c.A e - c.m e • e := by
  have a := c.saturated he hn hs hw hw' hc
  rw [L,he] at a
  rw [Front,← a]
  abel

theorem exterior (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) {w : E} (hw : c.P w = 0) (hw' : ⟪w,w⟫ = 1)
    (hc : ⟪c.T e,w⟫ = s) (ht : ⟪w,c.T w⟫ = -c.m e) :
    let u := c.Front e w s
    let v := c.Back e w s
    ⟪e,u⟫ = 0 ∧ ⟪e,v⟫ = 0 ∧ ⟪w,u⟫ = 0 ∧ ⟪w,v⟫ = 0 ∧
    ⟪u,v⟫ = 0 ∧ ⟪u,u⟫ = c.V e ∧ ⟪v,v⟫ = c.V e := by
  have ew := c.orthogonal he hw
  have we := (real_inner_comm e w).trans ew
  have et := c.mean he
  have te := (real_inner_comm e (c.T e)).trans et
  have ew' := (c.ts e w).symm.trans hc
  have we' := (real_inner_comm e (c.T w)).trans ew'
  have wt := (real_inner_comm (c.T e) w).trans hc
  have tw := (real_inner_comm w (c.T w)).trans ht
  have tt := c.isometry e w
  have ee := c.isometry e e
  have ww := c.isometry w w
  unfold U at hs
  simp only [Front,Back,V,inner_sub_left,inner_sub_right,inner_add_left,inner_add_right,
    real_inner_smul_left,real_inner_smul_right,ew,we,et,te,ew',we',wt,tw,ht,hc,tt,ee,ww,hn,hw']
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> linarith

theorem exterior_action (e w : E) (s : ℝ) (hs : s^2 = c.U e) :
    let u := c.Front e w s
    let v := c.Back e w s
    c.T u = c.V e • e - c.m e • u - s • v ∧
    c.T v = c.V e • w - s • u + c.m e • v := by
  have a : c.V e = 1 - s^2 - (c.m e)^2 := by rw [hs,U,V]; ring
  simp only [a,Front,Back,map_sub,map_add,map_smul,c.tt]
  constructor <;> module

/-- The centered defect is the visible part of the second external vector. -/
theorem centered (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) {w : E} (hw : c.P w = 0) (hw' : ⟪w,w⟫ = 1)
    (hc : ⟪c.T e,w⟫ = s) :
    c.D e - c.U e • e = s • c.P (c.Back e w s) := by
  rw [c.defect,c.saturated he hn hs hw hw' hc,Back,map_smul,map_smul,
      map_sub,map_sub,map_smul,map_smul,he,hw,smul_zero,sub_zero,
      smul_sub,smul_smul,← pow_two,hs]

theorem pythagoras (x : E) : ⟪c.P x,c.P x⟫ + ⟪x-c.P x,x-c.P x⟫ = ⟪x,x⟫ := by
  rw [inner_sub_left,inner_sub_right,inner_sub_right,
    c.ps x (c.P x),c.pp,real_inner_comm x (c.P x)]
  ring

def spread (x : E) : ℝ := ⟪c.D x - c.U x • x, c.D x - c.U x • x⟫

theorem spread_formula (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) {w : E} (hw : c.P w = 0) (hw' : ⟪w,w⟫ = 1)
    (hc : ⟪c.T e,w⟫ = s) :
    let v := c.Back e w s
    c.spread e = c.U e * ⟪c.P v,c.P v⟫ := by
  rw [spread,c.centered he hn hs hw hw' hc,real_inner_smul_left,real_inner_smul_right,
      ← mul_assoc,← pow_two,hs]

theorem spread_complement (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) {w : E} (hw : c.P w = 0) (hw' : ⟪w,w⟫ = 1)
    (hc : ⟪c.T e,w⟫ = s) (ht : ⟪w,c.T w⟫ = -c.m e) :
    let v := c.Back e w s
    c.U e * c.V e - c.spread e = c.U e * ⟪v - c.P v, v - c.P v⟫ := by
  have hh := (c.exterior he hn hs hw hw' hc ht).2.2.2.2.2.2
  dsimp only
  rw [c.spread_formula he hn hs hw hw' hc, ← mul_sub, ← hh, ← c.pythagoras (c.Back e w s),
      add_sub_cancel_left]

/-- Orthogonality and idempotence force a projected vector that stays in the
four directions to be either the whole vector or zero. -/
theorem split {u v w : E} (he : c.P e = e) (hw : c.P w = 0) (hu : c.P u = u)
    (hev : ⟪e,v⟫ = 0) (hwv : ⟪w,v⟫ = 0) (huv : ⟪u,v⟫ = 0) :
    (∃ a b d f : ℝ, c.P v = a • e + b • w + d • u + f • v) ↔
    c.P v = 0 ∨ c.P v = v := by
  constructor
  · rintro ⟨a,b,d,f,h⟩
    have hvv : ⟪c.P v,c.P v⟫ = ⟪c.P v,v⟫ := by rw [← c.ps,c.pp]
    have h1 : ⟪c.P v,v⟫ = f * ⟪v,v⟫ := by
      rw [h]
      simp only [inner_add_left,real_inner_smul_left,hev,hwv,huv,mul_zero,zero_add]
    have h2 : ⟪c.P v,v⟫ = f * ⟪c.P v,v⟫ := by
      have hh := congrArg c.P h
      rw [c.pp,map_add,map_add,map_add,map_smul,map_smul,map_smul,map_smul,he,hw,hu] at hh
      calc
        _ = ⟪a • e + b • (0 : E) + d • u + f • c.P v,v⟫ := by rw [← hh]
        _ = _ := by simp only [inner_add_left,real_inner_smul_left,inner_zero_left,
                          hev,huv,mul_zero,zero_add]
    by_cases hz : ⟪c.P v,v⟫ = 0
    · exact Or.inl ((inner_self_eq_zero (𝕜 := ℝ)).mp (hvv.trans hz))
    · have hf : f = 1 := mul_right_cancel₀ hz (h2.symm.trans (one_mul _).symm)
      rw [hf,one_mul] at h1
      right
      apply Eq.symm
      apply sub_eq_zero.mp
      apply (inner_self_eq_zero (𝕜 := ℝ)).mp
      have hp := c.pythagoras v
      linarith
  · rintro (h|h)
    · exact ⟨0,0,0,0,by simp [h]⟩
    · exact ⟨0,0,0,1,by simp [h]⟩

theorem stable_iff (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) (hs' : 0 < s) {w : E} (hw : c.P w = 0) (hw' : ⟪w,w⟫ = 1)
    (hc : ⟪c.T e,w⟫ = s) (ht : ⟪w,c.T w⟫ = -c.m e) :
    let u := c.Front e w s
    let v := c.Back e w s
    (∃ a b d f : ℝ, c.P v = a • e + b • w + d • u + f • v) ↔
      c.spread e = 0 ∨ c.spread e = c.U e * c.V e := by
  have hh := c.exterior he hn hs hw hw' hc ht
  have hu : c.P (c.Front e w s) = c.Front e w s := by
    rw [c.front_eq he hn hs hw hw' hc,map_sub,c.visible,map_smul,he]
  have nz : c.U e ≠ 0 := hs ▸ (sq_pos_of_pos hs').ne'
  dsimp only
  rw [c.split he hw hu hh.2.1 hh.2.2.2.1 hh.2.2.2.2.1]
  apply or_congr
  · rw [c.spread_formula he hn hs hw hw' hc,mul_eq_zero,or_iff_right nz,inner_self_eq_zero]
  · rw [eq_comm (a := c.spread e), ← sub_eq_zero (a := c.U e * c.V e),
        c.spread_complement he hn hs hw hw' hc ht,mul_eq_zero,or_iff_right nz,
        inner_self_eq_zero,sub_eq_zero,eq_comm]

/-- Complete recovery gives commutation with the record reflection, and conversely. -/
theorem commutes_iff : (∀ x, c.J (c.T x) = c.T (c.J x)) ↔ (∀ x, c.D x = 0) := by
  rw [c.defect_zero,c.leak_free_iff]
  constructor
  · intro h x
    have hx := h x
    rw [J,J,map_sub,map_add] at hx
    apply sub_eq_zero.mp
    have q : (2 : ℝ) • (c.P (c.T x) - c.T (c.P x)) = 0 := by
      rw [two_smul]
      rw [← sub_eq_zero] at hx
      rw [← hx]
      abel
    exact (smul_eq_zero.mp q).resolve_left two_ne_zero
  · intro h x
    rw [J,J,map_sub,map_add,h]

/-- In the four-direction closure, the visible ratio is bounded by one. -/
theorem spread_bounds (he : c.P e = e) (hn : ⟪e,e⟫ = 1)
    {s : ℝ} (hs : s^2 = c.U e) (readout : c.Exact e s) :
    0 ≤ c.spread e ∧ c.spread e ≤ c.U e * c.V e := by
  obtain ⟨w,hw,hw',hc,ht⟩ := readout
  constructor
  · rw [spread,real_inner_self_eq_norm_sq]
    exact sq_nonneg _
  · apply sub_nonneg.mp
    rw [c.spread_complement he hn hs hw hw' hc ht,real_inner_self_eq_norm_sq,← hs]
    exact mul_nonneg (sq_nonneg _) (sq_nonneg _)

#print axioms visible
#print axioms invisible
#print axioms orthogonal
#print axioms orthogonal_iff
#print axioms symmetric
#print axioms isometry
#print axioms defect
#print axioms gram
#print axioms defect_zero
#print axioms full_defect
#print axioms reflect
#print axioms visible_reflect
#print axioms hidden_reflect
#print axioms reflect_add
#print axioms reflect_neg
#print axioms quarter_iff
#print axioms anti_zero
#print axioms zero_anti
#print axioms full_quarter
#print axioms leak_free_iff
#print axioms mean
#print axioms leakage_sq
#print axioms visible_sq
#print axioms third
#print axioms aligns
#print axioms saturated
#print axioms residual_test
#print axioms exact_iff
#print axioms fixed_visible
#print axioms front_eq
#print axioms exterior
#print axioms exterior_action
#print axioms centered
#print axioms pythagoras
#print axioms spread_formula
#print axioms spread_complement
#print axioms split
#print axioms stable_iff
#print axioms commutes_iff
#print axioms spread_bounds

end Carrier
end ForkGeometry
