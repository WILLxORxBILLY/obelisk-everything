import Cohen
import Obelisk.Primitives
import ObeliskV6.Analysis.Information.BlochBall

/-! The physical input is the Bloch ball, two independent preparations
and the same dichotomic test on both. Only the probability of unequal
answers survives. The target is the six v6 classifications at every height. -/
namespace Pooled
open Forcing Obelisk ObeliskV6.Analysis.Information.BlochBall
noncomputable section

structure Ball where
  x : ℝ
  y : ℝ
  z : ℝ
  r : ℝ
  lo : 0 ≤ r
  hi : r ≤ 1
  norm : r ^ 2 = x ^ 2 + y ^ 2 + z ^ 2

def other (u v : ℝ) := (1+u)/2 * ((1-v)/2) + (1-u)/2 * ((1+v)/2)

theorem common_reversal (u v : ℝ) : other (-u) (-v) = other u v := by
  unfold other
  ring

structure Weights where
  a : ℝ
  b : ℝ
  c : ℝ
  ha : 0 ≤ a
  hb : 0 ≤ b
  hc : 0 ≤ c
  total : a + b + c = 1

def fair : Weights := ⟨1/3, 1/3, 1/3, by norm_num, by norm_num, by norm_num, by norm_num⟩
def comparePair (w : Weights) (s t : Ball) : ℝ :=
  w.a * other s.x t.x + w.b * other s.y t.y + w.c * other s.z t.z
def rate (w : Weights) (s : Ball) : ℝ := comparePair w s s

theorem overlap (s t : Ball) :
    3 - 6 * comparePair fair s t = s.x*t.x + s.y*t.y + s.z*t.z := by
  unfold comparePair fair other
  ring

theorem radius (s : Ball) : 3 - 6 * rate fair s = s.r ^ 2 := by
  rw [rate, overlap, s.norm]
  ring

theorem determinant (s : Ball) :
    det4 (state4 s.x s.y s.z) = (3 * rate fair s - 1) / 2 := by
  rw [det4_state _ _ _ _ s.norm, ← radius s]
  ring

abbrev Height := {h : ℝ // 0 ≤ h ∧ h ≤ 1}
def point (r : ℝ) (h : Height) : Pt ℝ Unit := ⟨r, (), h.val⟩
def facts (p : Pt ℝ Unit) : Prop × Prop × Prop × Prop × Prop × Prop :=
  (p.r = 0 ∧ p.h = 1, InInterior p, OnLateralInterface p, IsExteriorSite p, InCone p, IsCell p)
def profile (s : Ball) (h : Height) := facts (point s.r h)

theorem decode (s : Ball) : profile s = fun h => facts (point (Real.sqrt (3 - 6 * rate fair s)) h) := by
  rw [radius, Real.sqrt_sq s.lo]
  rfl

theorem boundary (s : Ball) (h : Height) :
    InCone (point s.r h) ↔ h.val ≤ 1 - s.r := by
  simp only [point, InCone, h.property.1, h.property.2, s.lo, true_and]
  constructor <;> intro m <;> linarith

theorem same_profile (s t : Ball) : profile s = profile t ↔ s.r = t.r := by
  constructor
  · intro eq
    have cut (h : Height) : h.val ≤ 1 - s.r ↔ h.val ≤ 1 - t.r := by
      rw [← boundary, ← boundary]
      exact Iff.of_eq (congrArg (fun v => v.2.2.2.2.1) (congrFun eq h))
    have hs := (cut ⟨1 - s.r, sub_nonneg.mpr s.hi, sub_le_self _ s.lo⟩).mp le_rfl
    have ht := (cut ⟨1 - t.r, sub_nonneg.mpr t.hi, sub_le_self _ t.lo⟩).mpr le_rfl
    change 1 - s.r ≤ 1 - t.r at hs
    change 1 - t.r ≤ 1 - s.r at ht
    linarith
  · intro e
    unfold profile
    rw [e]

/-- The rate is exactly as informative as the entire family, for every reading. -/
theorem minimal {A : Type} (read : Ball → A) :
    Recovers read profile ↔ Recovers read (rate fair) := by
  unfold Recovers
  rw [recovery_iff_constant_on_fibres, recovery_iff_constant_on_fibres]
  constructor
  · intro h s t e
    have u := (same_profile s t).mp (h s t e)
    have k := radius s
    rw [u, ← radius t] at k
    linarith
  · intro h s t e
    rw [decode s, decode t, h s t e]

/-- A collision for any unequal pair of weights, including zero. -/
theorem forced_weights (w : Weights) :
    Recovers (rate w) profile ↔ w = fair := by
  constructor
  · intro ok
    have h := (recovery_iff_constant_on_fibres _ _).mp ok
    have ha := w.ha
    have hb := w.hb
    have hc := w.hc
    have ht := w.total
    have root (u : ℝ) (hu : u ≤ 1) : Real.sqrt u ≤ 1 := by
      simpa using Real.sqrt_le_sqrt hu
    let s : Ball := ⟨Real.sqrt w.b, 0, 0, Real.sqrt w.b, Real.sqrt_nonneg _, root _ (by linarith), by ring⟩
    let t : Ball := ⟨0, Real.sqrt w.a, 0, Real.sqrt w.a, Real.sqrt_nonneg _, root _ (by linarith), by ring⟩
    let u : Ball := ⟨0, 0, Real.sqrt w.a, Real.sqrt w.a, Real.sqrt_nonneg _, root _ (by linarith), by ring⟩
    let v : Ball := ⟨Real.sqrt w.c, 0, 0, Real.sqrt w.c, Real.sqrt_nonneg _, root _ (by linarith), by ring⟩
    have ab : rate w s = rate w t := by
      simp only [s,t,rate,comparePair,other]
      linear_combination w.b / 2 * Real.sq_sqrt ha - w.a / 2 * Real.sq_sqrt hb
    have ac : rate w v = rate w u := by
      simp only [u,v,rate,comparePair,other]
      linear_combination w.c / 2 * Real.sq_sqrt ha - w.a / 2 * Real.sq_sqrt hc
    have e : Real.sqrt w.b = Real.sqrt w.a := (same_profile s t).mp (h s t ab)
    have f : Real.sqrt w.c = Real.sqrt w.a := (same_profile v u).mp (h v u ac)
    have eb := Real.sq_sqrt hb
    have ec := Real.sq_sqrt hc
    rw [e, Real.sq_sqrt ha] at eb
    rw [f, Real.sq_sqrt ha] at ec
    have ea : w.a = 1/3 := by linarith
    have eb' : w.b = 1/3 := by linarith
    have ec' : w.c = 1/3 := by linarith
    cases w
    simp only at ea eb' ec'
    simp [fair, ea, eb', ec']
  · rintro rfl
    apply (minimal _).mpr
    exact (recovery_iff_constant_on_fibres _ _).mpr (fun _ _ e => e)

theorem split (w : Weights) :
    Function.Surjective (differs (r := rate w) profile) ↔ w ≠ fair := by
  rw [split_iff, forced_weights]
end
end Pooled
#print axioms Pooled.overlap
#print axioms Pooled.determinant
#print axioms Pooled.minimal
#print axioms Pooled.forced_weights
#print axioms Pooled.split
