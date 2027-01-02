import Pooled

/-! Two-point mixtures force a scalar readout to respect affine relations. -/
namespace Anon
open Forcing Obelisk
noncomputable section

abbrev Mix (X : Type) := X × X × Set.Icc (0 : ℝ) 1

def avg {X : Type} (f : X → ℝ) (m : Mix X) : ℝ :=
  (1 - m.2.2.val) * f m.1 + m.2.2.val * f m.2.1

/-- Interpolate the middle reading. Its target must be the same interpolation. -/
private theorem middle {X : Type} {f g : X → ℝ} (h : Recovers (avg f) (avg g))
    (a b c : X) (ab : f a ≤ f b) (bc : f b ≤ f c) (ac : f a < f c) :
    (f c - f a) * (g b - g a) = (f b - f a) * (g c - g a) := by
  have d := sub_pos.mpr ac
  let t : Set.Icc (0 : ℝ) 1 := ⟨(f b - f a) / (f c - f a),
    div_nonneg (sub_nonneg.mpr ab) d.le, (div_le_one d).mpr (by linarith)⟩
  have eq : avg f (b,b,t) = avg f (a,c,t) := by
    simp only [avg,t]
    field_simp
    ring
  have out := (recovery_iff_constant_on_fibres _ _).mp h _ _ eq
  simp only [avg,t] at out
  field_simp at out
  linear_combination out

/-- No regularity or injectivity of the decoder is assumed. -/
theorem flat {X : Type} {f g : X → ℝ} (h : Forcing.Recovers (avg f) (avg g))
    (x y z : X) (hxy : g x = g y) (hxz : g x ≠ g z) : f x = f y := by
  have exclude (a b : X) (eq : g a = g b) (ne : g a ≠ g z) (lt : f a < f b) : False := by
    have det : (f b - f a) * (g z - g a) = 0 := by
      rcases le_total (f z) (f a) with za | az
      · have e := middle h z a b za lt.le (za.trans_lt lt)
        rw [← eq] at e
        linear_combination -e
      rcases le_total (f z) (f b) with zb | bz
      · have e := middle h a z b az zb lt
        rw [← eq, sub_self, mul_zero] at e
        exact e
      · have e := middle h a b z lt.le bz (lt.trans_le bz)
        rw [← eq, sub_self, mul_zero] at e
        exact e.symm
    exact (mul_ne_zero (sub_ne_zero.mpr lt.ne') (sub_ne_zero.mpr ne.symm)) det
  rcases lt_trichotomy (f x) (f y) with lt | eq | gt
  · exact (exclude x y hxy hxz lt).elim
  · exact eq
  · exact (exclude y x hxy.symm (hxy ▸ hxz) gt).elim

theorem recover_affine {X : Type} {f g : X → ℝ} (u v : ℝ) (hv : v ≠ 0)
    (h : ∀ x, f x = u + v * g x) : Forcing.Recovers (avg f) (avg g) := by
  have lift (m : Mix X) : avg f m = u + v * avg g m := by
    unfold avg
    rw [h, h]
    ring
  rw [Recovers, recovery_iff_constant_on_fibres]
  intro m n e
  rw [lift, lift] at e
  exact mul_left_cancel₀ hv (add_left_cancel e)

end
end Anon
#print axioms Anon.flat
#print axioms Anon.recover_affine
