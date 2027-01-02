import Maximum
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.LocalExtr.Basic

/- An independent route to the last-arrow inequality. No matrix Taylor
   expansion and no assumed sign for the second derivative at a maximum. -/
set_option autoImplicit false
noncomputable section
open Filter Set Topology
namespace Curvature

theorem secondSign {f p : ℝ → ℝ} {q : ℝ}
    (first : ∀ᶠ t in 𝓝 (0:ℝ), HasDerivAt f (p t) t)
    (second : HasDerivAt p q 0) (peak : IsLocalMax f 0) : p 0 = 0 ∧ q ≤ 0 := by
  have e := peak.hasDerivAt_eq_zero first.self_of_nhds
  refine ⟨e, ?_⟩
  by_contra! pos
  have rise : ∀ᶠ t in 𝓝[>] (0:ℝ), 0 < p t := by
    filter_upwards [second.tendsto_slope_zero_right.eventually (lt_mem_nhds pos),
      self_mem_nhdsWithin] with t h ht
    simp only [zero_add, e, sub_zero, smul_eq_mul] at h
    exact pos_of_mul_pos_right h (inv_nonneg.mpr (le_of_lt ht))
  obtain ⟨r,hr,up⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp rise
  obtain ⟨l,u,hu,H⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (first.and (show ∀ᶠ t in 𝓝 (0:ℝ), f t ≤ f 0 from peak))
  obtain ⟨t,ht,lt⟩ := exists_between (lt_min (show 0 < r from hr) hu.2)
  have sub : Icc 0 t ⊆ Ioo l u :=
    fun _ hx => ⟨hu.1.trans_le hx.1, hx.2.trans_lt (lt_min_iff.mp lt).2⟩
  obtain ⟨w,hw,hw'⟩ := exists_hasDerivAt_eq_slope f p ht
    (fun _ hx => (H (sub hx)).1.continuousAt.continuousWithinAt)
    (fun _ hx => (H (sub (Ioo_subset_Icc_self hx))).1)
  have hwpos : 0 < p w := up ⟨hw.1,hw.2.trans (lt_min_iff.mp lt).1⟩
  rw [hw'] at hwpos
  exact hwpos.not_ge (div_nonpos_of_nonpos_of_nonneg
    (sub_nonpos.mpr (H (sub ⟨ht.le,le_rfl⟩)).2) (sub_nonneg.mpr ht.le))

def Twice (f : ℝ → ℝ) (a b : ℝ) : Prop :=
  f 0 = 1 ∧ ∃ p : ℝ → ℝ, p 0 = a ∧ (∀ᶠ t in 𝓝 (0:ℝ), HasDerivAt f (p t) t) ∧
    HasDerivAt p (2*b) 0

theorem twicePeak {f g h : ℝ → ℝ} {a b c d e k : ℝ}
    (F : Twice f a b) (G : Twice g c d) (H : Twice h e k)
    (peak : ∀ᶠ t in 𝓝 (0:ℝ), f t ≤ g t * h t) : a = c + e ∧ b ≤ d+k+c*e := by
  obtain ⟨f0,p,rfl,F,P⟩ := F
  obtain ⟨g0,q,rfl,G,Q⟩ := G
  obtain ⟨h0,r,rfl,H,R⟩ := H
  have max : IsLocalMax (fun t => f t - g t*h t) 0 := by
    filter_upwards [peak] with t ht
    simp only [f0,g0,h0,one_mul,sub_self]
    exact sub_nonpos.mpr ht
  obtain ⟨a,b⟩ := secondSign (p := fun t => p t - (q t*h t + g t*r t))
    (by filter_upwards [F,G,H] with t hf hg hh; exact hf.fun_sub (hg.fun_mul hh))
    (P.fun_sub ((Q.fun_mul H.self_of_nhds).fun_add (G.self_of_nhds.fun_mul R))) max
  simp only [g0,h0,one_mul,mul_one] at a b
  exact ⟨sub_eq_zero.mp a, by linarith⟩

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- S models smooth sections on a disk, ev evaluates at the origin.
X,Y differentiate in the real coordinate directions, hx,hy are the
real parts of the Hermitian pairings restricted to the axes. -/
structure Disc (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E] where
  S : Type
  [add : AddCommGroup S]
  [mod : Module ℂ S]
  ev : S →ₗ[ℂ] E
  X : S →ₗ[ℂ] S
  Y : S →ₗ[ℂ] S
  hx : S → S → ℝ → ℝ
  hy : S → S → ℝ → ℝ
  x0 : ∀ s t, hx s t 0 = (inner ℂ (ev s) (ev t)).re
  y0 : ∀ s t, hy s t 0 = (inner ℂ (ev s) (ev t)).re
  metricX : ∀ s t, ∀ᶠ u in 𝓝 (0:ℝ), HasDerivAt (hx s t) (hx (X s) t u + hx s (X t) u) u
  metricY : ∀ s t, ∀ᶠ u in 𝓝 (0:ℝ), HasDerivAt (hy s t) (hy (Y s) t u + hy s (Y t) u) u

attribute [instance] Disc.add Disc.mod

theorem twiceMetric {S : Type} [AddCommGroup S] [Module ℂ S] (ev : S →ₗ[ℂ] E)
    (X : S →ₗ[ℂ] S) (H : S → S → ℝ → ℝ)
    (val : ∀ s t, H s t 0 = (inner ℂ (ev s) (ev t)).re)
    (metric : ∀ s t, ∀ᶠ u in 𝓝 (0:ℝ), HasDerivAt (H s t) (H (X s) t u + H s (X t) u) u)
    (s : S) (unit : ‖ev s‖ = 1) :
    Twice (H s s) (2 * (inner ℂ (ev s) (ev (X s))).re)
      (‖ev (X s)‖^2 + (inner ℂ (ev s) (ev (X (X s)))).re) := by
  refine ⟨by rw [val,weightSelf,unit,one_pow],fun t => H (X s) s t + H s (X s) t,
    ?_,metric s s,?_⟩
  · dsimp only; rw [val,val, weightSymm _ (ev s), two_mul]
  · have t := (metric (X s) s).self_of_nhds.fun_add (metric s (X s)).self_of_nhds
    rw [val,val,val,weightSelf,weightSymm _ (ev s)] at t
    convert t using 1
    ring

/-- Dbar s = 0 on the disk. R = [Dz,Dbar] = i[X,Y]/2 at the origin. -/
structure Sample (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (R : E → E) (v d : E) where
  D : Disc E
  s : D.S
  atZero : D.ev s = v
  slope : D.ev (D.X s) = d
  hol : D.Y s = Complex.I • D.X s
  comm : Complex.I • D.ev (D.X (D.Y s) - D.Y (D.X s)) = (2:ℂ) • R v

namespace Sample
variable {R : E → E} {v d : E} (a : Sample E R v d)

theorem trace :
    a.D.ev (a.D.X (a.D.X a.s)) + a.D.ev (a.D.Y (a.D.Y a.s)) = -((2:ℂ) • R v) := by
  rw [← a.comm, a.hol]
  simp only [map_sub,map_smul,smul_sub,smul_smul,Complex.I_mul_I,neg_smul,one_smul]
  abel

def fx := a.D.hx a.s a.s
def fy := a.D.hy a.s a.s

theorem axes (unit : ‖v‖ = 1) :
    ∃ p, let j := normJet v d 0 (weight R v) p
         Twice a.fx j.x j.xx ∧ Twice a.fy j.y j.yy := by
  have norm : ‖a.D.ev a.s‖ = 1 := by rw [a.atZero,unit]
  have x := twiceMetric _ _ _ a.D.x0 a.D.metricX a.s norm
  have y := twiceMetric _ _ _ a.D.y0 a.D.metricY a.s norm
  rw [a.atZero,a.slope] at x
  rw [a.atZero,show a.D.ev (a.D.Y a.s) = Complex.I • d by
      rw [a.hol,map_smul,a.slope]] at y
  have t := congrArg (fun w => (inner ℂ v w).re) a.trace
  simp only [inner_add_right,inner_neg_right,inner_smul_right,Complex.add_re,
    Complex.neg_re,Complex.mul_re,Complex.re_ofNat,Complex.im_ofNat] at t
  rw [weightSymm v (R v)] at t
  refine ⟨(inner ℂ v (a.D.ev (a.D.X (a.D.X a.s)))).re + weight R v,?_⟩
  simp only [fx,fy,normJet,neg_zero,inner_zero_right,Complex.zero_re,mul_zero,add_zero,weight]
  constructor
  · convert x using 1; ring
  · convert y using 1; linarith

#print axioms trace
#print axioms axes
end Sample
#print axioms secondSign
#print axioms twicePeak
#print axioms twiceMetric

variable {U V W : Type} [NormedAddCommGroup U] [InnerProductSpace ℂ U]
    [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [NormedAddCommGroup W] [InnerProductSpace ℂ W]

theorem fromDisc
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
    (d : W) (n : Sample W R₃ c d) (t : Sample U RT u 0) (a : Sample V R₂ b 0)
    (peakX : ∀ᶠ x in 𝓝 (0:ℝ), n.fx x ≤ t.fx x * a.fx x)
    (peakY : ∀ᶠ y in 𝓝 (0:ℝ), n.fy y ≤ t.fy y * a.fy y) :
    ∀ w z, ‖C w z‖ ≤ ‖w‖ * ‖z‖ := by
  obtain ⟨p,hx,hy⟩ := n.axes hc
  obtain ⟨q,tx,ty⟩ := t.axes hu
  obtain ⟨r,ax,ay⟩ := a.axes hb
  obtain ⟨ex,bx⟩ := twicePeak hx tx ax peakX
  obtain ⟨ey,by'⟩ := twicePeak hy ty ay peakY
  refine fromJets B C wedge u b c hu hb hc g h adB adC μ pos bound attained
    R₀ R₁ RT R₂ R₃ flat evaluation d 0 0 0 p q r _ _ _ rfl rfl rfl ?_
  unfold RawJet.levi
  rw [ex,ey]
  linarith only [bx,by']

#print axioms fromDisc
end Curvature

namespace Curvature
variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

def Disc.Hol (D : Disc E) (s : D.S) := D.Y s = Complex.I • D.X s

/-- Holomorphic sections span the fiber. Multiplication by the coordinate
preserves holomorphicity, vanishes at zero and has first derivative one. -/
structure Chart (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    (R : E → E) extends Disc E where
  curvature : ∀ s, Complex.I • ev (X (Y s) - Y (X s)) = (2:ℂ) • R (ev s)
  span : ∀ v : E, ∃ s, toDisc.Hol s ∧ ev s = v
  coord : ∀ s, toDisc.Hol s → ∃ t, toDisc.Hol t ∧ ev t = 0 ∧ ev (X t) = ev s

theorem prescribed {R : E → E} (D : Chart E R) (v d : E) :
    ∃ s, D.toDisc.Hol s ∧ D.ev s = v ∧ D.ev (D.X s) = d := by
  obtain ⟨s,h,e⟩ := D.span v
  obtain ⟨p,hp,ep⟩ := D.span (d - D.ev (D.X s))
  obtain ⟨t,k,f,r⟩ := D.coord p hp
  refine ⟨s+t,?_,by rw [map_add,e,f,add_zero],?_⟩
  · unfold Disc.Hol at *
    rw [map_add,map_add,h,k,smul_add]
  · rw [map_add,map_add,r,ep]; abel

theorem sample_exists {R : E → E} (D : Chart E R) (s : D.S) (hol : D.toDisc.Hol s)
    (v d : E) (ev : D.ev s = v) (der : D.ev (D.X s) = d) :
    ∃ a : Sample E R v d, a.fx = D.hx s s ∧ a.fy = D.hy s s := by
  exact ⟨⟨D.toDisc,s,ev,der,hol,ev ▸ D.curvature s⟩,rfl,rfl⟩

variable {U V W : Type} [NormedAddCommGroup U] [InnerProductSpace ℂ U]
    [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [NormedAddCommGroup W] [InnerProductSpace ℂ W]

theorem fromChart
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
    (T : Chart U RT) (A : Chart V R₂) (N : Chart W R₃)
    -- Φ is the holomorphic last arrow divided by the peak norm μ.
    (Φ : T.S → A.S → N.S)
    (fiber : ∀ s t, (μ : ℂ) • N.ev (Φ s t) = C (T.ev s) (A.ev t))
    (hol : ∀ s t, T.toDisc.Hol s → A.toDisc.Hol t → N.toDisc.Hol (Φ s t))
    (peakX : ∀ s t, ∀ᶠ x in 𝓝 (0:ℝ), N.hx (Φ s t) (Φ s t) x ≤ T.hx s s x * A.hx t t x)
    (peakY : ∀ s t, ∀ᶠ y in 𝓝 (0:ℝ), N.hy (Φ s t) (Φ s t) y ≤ T.hy s s y * A.hy t t y) :
    ∀ w z, ‖C w z‖ ≤ ‖w‖ * ‖z‖ := by
  obtain ⟨s,hs,es,ds⟩ := prescribed T u 0
  obtain ⟨t,ht,et,dt⟩ := prescribed A b 0
  have ec : N.ev (Φ s t) = c := by
    apply smul_right_injective W (show (μ:ℂ) ≠ 0 by exact_mod_cast pos.ne')
    dsimp only; rw [fiber,es,et,attained]
  obtain ⟨n,nx,ny⟩ := sample_exists N _ (hol s t hs ht) _ _ ec rfl
  obtain ⟨a,ax,ay⟩ := sample_exists T _ hs _ _ es ds
  obtain ⟨z,zx,zy⟩ := sample_exists A _ ht _ _ et dt
  refine fromDisc B C wedge u b c hu hb hc g h adB adC μ pos bound attained
    R₀ R₁ RT R₂ R₃ flat evaluation _ n a z ?_ ?_
  · rw [nx,ax,zx]; exact peakX s t
  · rw [ny,ay,zy]; exact peakY s t

#print axioms prescribed
#print axioms sample_exists
#print axioms fromChart
end Curvature
