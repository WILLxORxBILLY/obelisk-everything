import Curvature
import Mathlib.Tactic.Ring

set_option autoImplicit false
open Filter Topology
namespace Curvature

-- A normalized second order expansion with a genuine vanishing remainder.
def Expansion (f : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∃ r : ℝ → ℝ, Tendsto r (𝓝 0) (𝓝 0) ∧
    ∀ᶠ t in 𝓝 (0 : ℝ), f t = 1 + a*t + (b+r t)*t^2

variable {f g h : ℝ → ℝ} {a b c d : ℝ}

theorem productExpansion (hf : Expansion f a b) (hg : Expansion g c d) :
    Expansion (fun t => f t * g t) (a+c) (b+d+a*c) := by
  obtain ⟨r,hr,fr⟩ := hf
  obtain ⟨s,hs,gs⟩ := hg
  refine ⟨fun t => r t + s t + t*(a*(d+s t) + c*(b+r t) + t*(b+r t)*(d+s t)),?_,?_⟩
  · have u := tendsto_const_nhds (x := b) |>.add hr
    have v := tendsto_const_nhds (x := d) |>.add hs
    have t : Tendsto (fun x : ℝ => x) (𝓝 0) (𝓝 0) := tendsto_id
    simpa using (hr.add hs).add (t.mul (((v.const_mul a).add (u.const_mul c)).add
      ((t.mul u).mul v)))
  · filter_upwards [fr,gs] with t f₁ g₁
    rw [f₁,g₁]
    ring

theorem maximumAxis (hf : Expansion f a b) (hg : Expansion g c d)
    (peak : ∀ᶠ t in 𝓝 (0 : ℝ), f t ≤ g t) : a = c ∧ b ≤ d := by
  obtain ⟨r,hr,fr⟩ := hf
  obtain ⟨s,hs,gs⟩ := hg
  let D := fun t : ℝ => (b + r t) - (d + s t)
  have hD : Tendsto D (𝓝 0) (𝓝 (b-d)) := by
    simpa using ((hr.const_add b).sub (hs.const_add d))
  have hL : Tendsto (fun t => a-c+D t*t) (𝓝 0) (𝓝 (a-c)) := by
    simpa using (hD.mul (show Tendsto (fun x : ℝ => x) (𝓝 0) (𝓝 0) from tendsto_id)).const_add (a-c)
  have q : ∀ᶠ t in 𝓝 (0:ℝ), (a-c+D t*t)*t ≤ 0 := by
    filter_upwards [fr,gs,peak] with t F G P
    rw [F,G] at P
    dsimp [D]
    linarith
  have up : a-c ≤ 0 := by
    apply le_of_tendsto (hL.mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0)))
    filter_upwards [q.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with t ht tp
    exact le_of_mul_le_mul_right (by simpa using ht) (show 0 < t from tp)
  have lo : 0 ≤ a-c := by
    apply ge_of_tendsto (hL.mono_left (nhdsWithin_le_nhds (s := Set.Iio 0)))
    filter_upwards [q.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with t ht tn
    exact le_of_mul_le_mul_right (by simpa using ht) (neg_pos.mpr (show t < 0 from tn))
  have eq := le_antisymm up lo
  refine ⟨sub_eq_zero.mp eq, sub_nonpos.mp ?_⟩
  apply le_of_tendsto (hD.mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0)))
  filter_upwards [q.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with t ht tp
  have ht' : 0 < t := tp
  rw [eq,zero_add] at ht
  exact le_of_mul_le_mul_right (le_of_mul_le_mul_right (by simpa using ht) ht') ht'

def TestAxis (a b c d e k : ℝ) : Prop :=
  ∃ f g h, Expansion f a b ∧ Expansion g c d ∧ Expansion h e k ∧
    ∀ᶠ t in 𝓝 (0 : ℝ), f t ≤ g t * h t

theorem axisSign {e k : ℝ} (test : TestAxis a b c d e k) :
    a = c + e ∧ b ≤ d+k+c*e := by
  obtain ⟨_,_,_,F,G,H,P⟩ := test
  exact maximumAxis F (productExpansion G H) P

theorem maximumLevi (n u v : RawJet)
    (x : TestAxis n.x n.xx u.x u.xx v.x v.xx)
    (y : TestAxis n.y n.yy u.y u.yy v.y v.yy) : n.levi - u.levi - v.levi ≤ 0 := by
  obtain ⟨ex,hx⟩ := axisSign x
  obtain ⟨ey,hy⟩ := axisSign y
  unfold RawJet.levi
  rw [ex,ey]
  linarith

#print axioms productExpansion
#print axioms maximumAxis
#print axioms axisSign
#print axioms maximumLevi
variable {U V W : Type} [NormedAddCommGroup U] [InnerProductSpace ℂ U]
    [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [NormedAddCommGroup W] [InnerProductSpace ℂ W]

theorem fromPeak
    (B : U → U → V) (C : U → V → W)
    (wedge : ∀ v w q, lower B C v (lower B C w q) = lower B C w (lower B C v q))
    (u : U) (b : V) (c : W) (hu : ‖u‖=1) (hb : ‖b‖=1) (hc : ‖c‖=1)
    (g : V → U) (h : W → V)
    (adB : ∀ y x, inner ℂ (g y) x = inner ℂ y (B u x))
    (adC : ∀ y x, inner ℂ (h y) x = inner ℂ y (C u x))
    (μ : ℝ) (pos : 0 < μ)
    (bound : ∀ w y, ‖C w y‖ ≤ μ * ‖w‖ * ‖y‖)
    (attained : C u b = (μ : ℂ) • c)
    (R₀ : ℂ → ℂ) (R₁ RT : U → U) (R₂ : V → V) (R₃ : W → W)
    (flat : ∀ q, grade R₀ R₁ R₂ R₃ q + lower B C u (raise g h u q) =
      raise g h u (lower B C u q))
    (evaluation : ∀ x, R₁ x = RT x + (R₀ 1) • x)
    (d e : W) (v : U) (y : V) (p q r : ℝ)
    (num base arg : RawJet)
    (numJet : num = normJet c d e (weight R₃ c) p)
    (baseJet : base = normJet u 0 v (weight RT u) q)
    (argJet : arg = normJet b 0 y (weight R₂ b) r)
    (peakX : TestAxis num.x num.xx base.x base.xx arg.x arg.xx)
    (peakY : TestAxis num.y num.yy base.y base.yy arg.y arg.yy) :
    ∀ w z, ‖C w z‖ ≤ ‖w‖ * ‖z‖ :=
  fromJets B C wedge u b c hu hb hc g h adB adC μ pos bound attained
    R₀ R₁ RT R₂ R₃ flat evaluation d e v y p q r num base arg numJet baseJet argJet
    (maximumLevi _ _ _ peakX peakY)

#print axioms fromPeak
end Curvature
