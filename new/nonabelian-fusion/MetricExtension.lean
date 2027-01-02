import Chern
import Removable

/- The logarithmic cylinder of a punctured root disk. A scalar Schwarz
   estimate and an independent maximum principle for the positive metric.
   Both arguments work with periodic data on finite rectangles. -/
set_option autoImplicit false
noncomputable section
open Filter Real Set Topology
namespace Cusp

def Jet (f : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∃ p : ℝ → ℝ, p 0 = a ∧ (∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt f (p t) t) ∧
    HasDerivAt p b 0

namespace Jet
variable {f g : ℝ → ℝ} {a b c d : ℝ}

theorem congr (h : Jet f a b) (e : g =ᶠ[𝓝 0] f) : Jet g a b := by
  obtain ⟨p,rfl,fp,pb⟩ := h
  refine ⟨p,rfl,?_,pb⟩
  filter_upwards [fp,e.eventually_nhds] with t ht eq
  exact ht.congr_of_eventuallyEq eq

theorem max (h : Jet f a b) (m : IsLocalMax f 0) : b ≤ 0 := by
  obtain ⟨p,_,fp,pb⟩ := h
  exact (Curvature.secondSign fp pb m).2

theorem left (h : Jet f a b) (m : ∀ᶠ t in 𝓝[<] (0 : ℝ), f t ≤ f 0) : 0 ≤ a := by
  obtain ⟨p,rfl,fp,_⟩ := h
  apply ge_of_tendsto fp.self_of_nhds.tendsto_slope_zero_left
  filter_upwards [self_mem_nhdsWithin,m] with t ht le
  simp only [zero_add,smul_eq_mul]
  exact mul_nonneg_of_nonpos_of_nonpos (inv_nonpos.mpr (le_of_lt ht)) (sub_nonpos.mpr le)

theorem add (h : Jet f a b) (k : Jet g c d) :
    Jet (fun x => f x + g x) (a+c) (b+d) := by
  obtain ⟨p,rfl,fp,pb⟩ := h
  obtain ⟨q,rfl,gq,qd⟩ := k
  exact ⟨fun x => p x + q x,rfl,(fp.and gq).mono fun _ w => w.1.fun_add w.2,pb.fun_add qd⟩

theorem mul (h : Jet f a b) (k : Jet g c d) :
    Jet (fun x => f x * g x) (a*g 0+f 0*c) (b*g 0+a*c+(a*c+f 0*d)) := by
  obtain ⟨p,rfl,fp,pb⟩ := h
  obtain ⟨q,rfl,gq,qd⟩ := k
  exact ⟨fun x => p x * g x + f x * q x,rfl,(fp.and gq).mono fun _ w => w.1.fun_mul w.2,
    (pb.fun_mul gq.self_of_nhds).fun_add (fp.self_of_nhds.fun_mul qd)⟩

theorem scale (h : Jet f a b) (k : ℝ) : Jet (fun x => k*f x) (k*a) (k*b) := by
  obtain ⟨p,rfl,fp,pb⟩ := h
  exact ⟨fun x => k*p x,rfl,fp.mono fun _ w => w.const_mul k,pb.const_mul k⟩

theorem log (h : Jet f a b) (pos : 0 < f 0) :
    Jet (fun x => Real.log (f x)) (a/f 0) ((b*f 0 - a*a)/(f 0)^2) := by
  obtain ⟨p,rfl,fp,pb⟩ := h
  refine ⟨fun x => p x / f x,rfl,?_,pb.fun_div fp.self_of_nhds pos.ne'⟩
  filter_upwards [fp,fp.self_of_nhds.continuousAt.eventually (lt_mem_nhds pos)] with x h hx
  exact h.log (ne_of_gt hx)

theorem shift (x : ℝ) : Jet (fun t => x+t) 1 0 :=
  ⟨fun _ => 1,rfl,Eventually.of_forall fun t => (hasDerivAt_id' t).const_add x,
    hasDerivAt_const 0 1⟩

theorem const (x : ℝ) : Jet (fun _ => x) 0 0 :=
  ⟨fun _ => 0,rfl,Eventually.of_forall fun t => hasDerivAt_const t x,hasDerivAt_const 0 0⟩

end Jet

variable {F : ℝ → ℝ → ℝ} {l r P : ℝ}

theorem peak (le : l ≤ r) (per : 0 < P)
    (regular : ∀ x y, x ∈ Icc l r → ContinuousAt (fun z : ℝ × ℝ => F z.1 z.2) (x,y))
    (repeatY : ∀ x, x ∈ Icc l r → Function.Periodic (F x) P) :
    ∃ x ∈ Icc l r, ∃ y, ∀ a ∈ Icc l r, ∀ b, F a b ≤ F x y := by
  obtain ⟨⟨x,y⟩,h,m⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMaxOn
    (show (Icc l r ×ˢ Icc 0 (0+P)).Nonempty from ⟨(l,0),⟨le_rfl,le⟩,le_rfl,by linarith⟩)
    (f := fun z : ℝ × ℝ => F z.1 z.2) (fun z hz =>
      (regular z.1 z.2 hz.1).continuousWithinAt)
  refine ⟨x,h.1,y,?_⟩
  intro a ha b
  obtain ⟨b',hb,e⟩ := (repeatY a ha).exists_mem_Ico per b 0
  rw [e]
  exact m (show (a,b') ∈ Icc l r ×ˢ Icc 0 (0+P) from ⟨ha,hb.1,hb.2.le⟩)

/-- An inequality on the logarithm is only needed at positive values. -/
def Lap (F : ℝ → ℝ → ℝ) (x y b : ℝ) : Prop :=
  ∃ a c p q, Jet (fun t => F (x+t) y) a p ∧ Jet (fun t => F x (y+t)) c q ∧ b ≤ p+q


/-- E is the pulled-back energy on exp (-(x+i y)), hence periodic in y.
The scalar inequality in real Laplacian normalization has C=4/K. -/
structure Energy (E : ℝ → ℝ → ℝ) (C P : ℝ) : Prop where
  pos : 0 < C
  period : 0 < P
  cont : ∀ x y, 0 < x → ContinuousAt (fun z : ℝ × ℝ => E z.1 z.2) (x,y)
  repeatY : ∀ x, 0 < x → Function.Periodic (E x) P
  curv : ∀ x y, 0 < x → 0 < E x y → Lap (fun u v => log (E u v)) x y (C * E x y)

theorem interior {x y : ℝ} (hx : x ∈ Ioo l r)
    (peakX : ∀ a ∈ Icc l r, F a y * (a-l)^2 * (r-a)^2 ≤ F x y * (x-l)^2 * (r-x)^2)
    (peakY : ∀ b, F x b ≤ F x y) (pos : 0 < F x y)
    (continuous : ContinuousAt (fun t => F (x+t) y) 0)
    (vertical : ContinuousAt (fun t => F x (y+t)) 0)
    {B : ℝ} (lap : Lap (fun u v => log (F u v)) x y B) :
    B * (x-l)^2 * (r-x)^2 ≤ 2 * ((x-l)^2 + (r-x)^2) := by
  obtain ⟨a,c,p,q,H,V,le⟩ := lap
  have h1 : 0 < x-l := sub_pos.mpr hx.1
  have h2 : 0 < r-x := sub_pos.mpr hx.2
  have jl : Jet (fun t => x+t-l) 1 0 := by
    simpa only [sub_eq_add_neg,add_zero] using (Jet.shift x).add (Jet.const (-l))
  have jr : Jet (fun t => r-(x+t)) (-1) 0 := by
    simpa only [sub_eq_add_neg,neg_one_mul,zero_add,neg_zero] using (Jet.const r).add ((Jet.shift x).scale (-1))
  have jm := (H.add ((jl.log (by simpa using h1)).scale 2)).add ((jr.log (by simpa using h2)).scale 2)
  have hor : IsLocalMax (fun t => log (F (x+t) y) + 2*log (x+t-l) + 2*log (r-(x+t))) 0 := by
    have T : Tendsto (fun t => x+t) (𝓝 (0:ℝ)) (𝓝 x) := by
      have tt := ((hasDerivAt_id' (0:ℝ)).const_add x).continuousAt.tendsto
      rw [add_zero] at tt
      exact tt
    filter_upwards [T.eventually (Ioo_mem_nhds hx.1 hx.2),
      continuous.eventually (lt_mem_nhds (by simpa : 0 < F (x+0) y))] with t ht Ft
    have j1 : 0 < x+t-l := sub_pos.mpr ht.1
    have j2 : 0 < r-(x+t) := sub_pos.mpr ht.2
    have j0 : 0 < F (x+t) y := Ft
    have hh := Real.log_le_log (by positivity) (peakX (x+t) (Ioo_subset_Icc_self ht))
    rw [log_mul (by positivity) (by positivity), log_mul (by positivity) (by positivity),
      log_mul (by positivity) (by positivity), log_mul (by positivity) (by positivity)] at hh
    simpa only [log_pow,Nat.cast_ofNat,add_zero] using hh
  have ver : IsLocalMax (fun t => log (F x (y+t))) 0 := by
    filter_upwards [vertical.eventually (lt_mem_nhds (by simpa : 0 < F x (y+0)))] with t ht
    rw [add_zero]
    exact Real.log_le_log ht (peakY _)
  have i := jm.max hor
  have j := V.max ver
  simp only [add_zero,mul_one,zero_mul,mul_neg,neg_neg,← mul_div_assoc] at i
  norm_num at i
  rw [neg_div,neg_div] at i
  have h : B ≤ 2/(x-l)^2 + 2/(r-x)^2 := by linarith
  field_simp at h
  linarith

theorem strip {C L R : ℝ} (d : Energy F C P) (t u : ℝ) (pl : 0 < L)
    (iv : t ∈ Ioo L R) :
    C * (F t u * (t-L)^2 * (R-t)^2) ≤ 2*(R-L)^2 := by
  have up : 0 < C := d.pos
  by_cases hit : 0 < F t u
  · obtain ⟨x,hx,y,h⟩ := peak (F := fun a b => F a b * (a-L)^2 * (R-a)^2)
      (iv.1.trans iv.2).le d.period
      (by
        intro a b ha
        have reg := d.cont a b (pl.trans_le ha.1)
        exact (reg.mul ((continuous_fst.continuousAt.sub continuousAt_const).pow 2)).mul
          ((continuousAt_const.sub continuous_fst.continuousAt).pow 2))
      (by intro a ha b; dsimp only; rw [d.repeatY a (pl.trans_le ha.1) b])
    have low := h t (Ioo_subset_Icc_self iv) u
    have h0 : 0 < F x y * (x-L)^2 * (R-x)^2 := by
      have lt1 := sub_pos.mpr iv.1
      have lt2 := sub_pos.mpr iv.2
      exact lt_of_lt_of_le (by positivity) low
    have ix : x ∈ Ioo L R := by
      constructor
      · exact hx.1.lt_of_ne (by rintro rfl; simp at h0)
      · exact hx.2.lt_of_ne (by rintro rfl; simp at h0)
    have i1 := sub_pos.mpr ix.1
    have i2 := sub_pos.mpr ix.2
    have gt : 0 < F x y :=
      pos_of_mul_pos_left (pos_of_mul_pos_left h0 (sq_nonneg _)) (sq_nonneg _)
    have p : 0 < x := pl.trans ix.1
    have reg := d.cont x y p
    have bd := interior ix (fun a ha => h a ha y)
      (fun b => le_of_mul_le_mul_right (le_of_mul_le_mul_right (h x hx b)
        (by positivity)) (by positivity)) gt
      (by
        have c : ContinuousAt (fun z : ℝ × ℝ => F z.1 z.2) (x+0,y) := by simpa
        exact c.comp (f := fun t => (x+t,y)) (by fun_prop))
      (by
        have c : ContinuousAt (fun z : ℝ × ℝ => F z.1 z.2) (x,y+0) := by simpa
        exact c.comp (f := fun t => (x,y+t)) (by fun_prop))
      (d.curv x y p gt)
    apply (mul_le_mul_of_nonneg_left low up.le).trans
    linarith only [bd,show (x-L)^2 + (R-x)^2 ≤ (R-L)^2 by
      nlinarith [mul_pos i1 i2]]
  · have neg := mul_nonpos_of_nonneg_of_nonpos up.le (le_of_not_gt hit)
    rw [← mul_assoc,← mul_assoc]
    exact le_trans (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonpos_of_nonneg neg (sq_nonneg _)) (sq_nonneg _)) (by positivity)

/-- The sharp scalar estimate on the full cylinder. -/
theorem schwarz {C : ℝ} (d : Energy F C P) (t u : ℝ) (pos : 0 < t) :
    C * F t u * t^2 ≤ 2 := by
  have a : ContinuousAt (fun l : ℝ => C * F t u * (t-l)^2) 0 := by fun_prop
  have b : ContinuousAt (fun l : ℝ => 2 * (l*(t-l)+1)^2) 0 := by fun_prop
  have h : ∀ᶠ l in 𝓝[>] (0:ℝ), C * F t u * (t-l)^2 ≤ 2 * (l*(t-l)+1)^2 := by
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (gt_mem_nhds pos)] with l hl lt
    have pl : 0 < l := hl
    have cut := strip d t u pl (show t ∈ Ioo l (t+1/l) from
      ⟨lt,lt_add_of_pos_right t (by positivity)⟩)
    rw [add_sub_cancel_left] at cut
    field_simp at cut
    linarith only [cut]
  simpa using le_of_tendsto_of_tendsto (a.tendsto.mono_left nhdsWithin_le_nhds)
    (b.tendsto.mono_left nhdsWithin_le_nhds) h

/-- We use only the decay of the logarithmic radial derivative.
An inner boundary value or a bound on radial length is unnecessary. -/
theorem uniform {B M t u : ℝ} (hl : 0 < l) (per : 0 < P) (ht : l ≤ t)
    (reg : ∀ x y, l ≤ x → ContinuousAt (fun z : ℝ × ℝ => F z.1 z.2) (x,y))
    (rep : ∀ x, l ≤ x → Function.Periodic (F x) P)
    (jet : ∀ x y, l < x → ∃ a c p q,
      Jet (fun s => F (x+s) y) a p ∧ Jet (fun s => F x (y+s)) c q ∧
      0 ≤ p+q ∧ a*x ≤ B)
    (outer : ∀ y, F l y ≤ M) : F t u ≤ M := by
  by_contra! gt
  have tp := hl.trans_le ht
  obtain ⟨e,ep,es⟩ := exists_between (div_pos (sub_pos.mpr gt) tp)
  have small := (lt_div_iff₀ tp).mp es
  obtain ⟨R,big⟩ := exists_gt (max t (2*B/e))
  obtain ⟨tR,bR⟩ := max_lt_iff.mp big
  have large := (div_lt_iff₀ ep).mp bR
  have rp := tp.trans tR
  let k := e / (4*R)
  have kp : 0 < k := by unfold k; positivity
  have rel : 4*k*R = e := by unfold k; field_simp
  let G := fun x y => F x y + (-e)*x + k*(x*x)
  obtain ⟨x,hx,y,maxi⟩ := peak (F := G) (ht.trans tR.le) per
    (by
      intro a b ha
      exact ((reg a b ha.1).add (continuousAt_const.mul continuous_fst.continuousAt)).add
        (continuousAt_const.mul (continuous_fst.continuousAt.mul continuous_fst.continuousAt)))
    (by intro a ha b; dsimp [G]; rw [rep a ha.1 b])
  have lower : l < x := by
    apply hx.1.lt_of_ne
    intro eq
    have peakVal := maxi t ⟨ht,tR.le⟩ u
    dsimp [G] at peakVal
    rw [← eq] at peakVal
    have z := mul_le_mul_of_nonneg_left
      (mul_self_le_mul_self hl.le ht) kp.le
    linarith [outer y,mul_pos ep hl]
  obtain ⟨a,c,p,q,H,V,sub,rate⟩ := jet x y lower
  have J := (H.add ((Jet.shift x).scale (-e))).add
    (((Jet.shift x).mul (Jet.shift x)).scale k)
  have T : Tendsto (fun h => x+h) (𝓝 (0:ℝ)) (𝓝 x) := by
    have tt := ((hasDerivAt_id' (0:ℝ)).const_add x).continuousAt.tendsto
    rw [add_zero] at tt
    exact tt
  rcases hx.2.eq_or_lt with eq|lt
  · have bound : ∀ᶠ s in 𝓝[<] (0:ℝ), G (x+s) y ≤ G (x+0) y := by
      filter_upwards [self_mem_nhdsWithin,
        (T.eventually (lt_mem_nhds lower)).filter_mono nhdsWithin_le_nhds] with s hs above
      rw [add_zero]
      exact maxi (x+s) ⟨le_of_lt above,by linarith [show s < 0 from hs]⟩ y
    have left := J.left bound
    simp only [add_zero,mul_one,one_mul] at left
    rw [eq] at left rate
    linarith [mul_le_mul_of_nonneg_right (show e ≤ 2*a by linarith) rp.le]
  · have hor : IsLocalMax (fun s => G (x+s) y) 0 := by
      filter_upwards [T.eventually (Ioo_mem_nhds lower lt)] with s hs
      rw [add_zero]
      exact maxi _ (Ioo_subset_Icc_self hs) _
    have ver : IsLocalMax (fun s => F x (y+s)) 0 := by
      simp only [IsLocalMax,IsMaxFilter,add_zero]
      apply Eventually.of_forall
      intro s
      have k' := maxi x hx (y+s)
      dsimp [G] at k'
      linarith only [k']
    linarith only [J.max hor,V.max ver,sub,kp]

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- In an H-orthonormal frame, v is flat and w = A v, z = A* v.
The hypotheses are the two scalar derivative identities and the HS bound. -/
theorem pairing {f a b p q E : ℝ} (v w z : H) (value : f = ‖v‖^2)
    (adj : inner ℂ v w = inner ℂ z v)
    (real : a = -4 * (inner ℂ v w).re)
    (imag : b = 4 * (inner ℂ v w).im)
    (flat : p+q = 8 * (‖w‖^2 + ‖z‖^2)) (hs : ‖w‖^2 ≤ E*f) :
    a*a + b*b ≤ (p+q)*f ∧ a*a ≤ 16*E*f^2 := by
  have r : a*a+b*b = 16*‖inner ℂ v w‖^2 := by
    rw [real,imag,Complex.sq_norm,Complex.normSq_apply]
    ring
  have n : ‖inner ℂ v w‖^2 ≤ f*‖w‖^2 := by
    rw [value,← mul_pow]
    exact pow_le_pow_left₀ (norm_nonneg _) (norm_inner_le_norm _ _) _
  have m : ‖inner ℂ v w‖^2 ≤ ‖z‖^2*f := by
    rw [adj,value,← mul_pow]
    exact pow_le_pow_left₀ (norm_nonneg _) (norm_inner_le_norm _ _) _
  have fn : 0 ≤ f := by rw [value]; positivity
  constructor
  · rw [flat]; linarith
  · linarith [mul_le_mul_of_nonneg_left hs fn,mul_self_nonneg b]

/-- Uniform bound for the actual positive scalar metric on each flat vector,
from the two flat jet identities and the logarithmic curvature inequality. -/
theorem metric {E : ℝ → ℝ → ℝ} {C M t u : ℝ} (d : Energy E C P)
    (hl : 0 < l) (ht : l ≤ t)
    (reg : ∀ x y, l ≤ x → ContinuousAt (fun z : ℝ × ℝ => F z.1 z.2) (x,y))
    (rep : ∀ x, l ≤ x → Function.Periodic (F x) P)
    (pos : ∀ x y, l ≤ x → 0 < F x y)
    (jet : ∀ x y, l < x → ∃ a b p q, ∃ v w z : H,
      Jet (fun s => F (x+s) y) a p ∧ Jet (fun s => F x (y+s)) b q ∧
      F x y = ‖v‖^2 ∧ inner ℂ v w = inner ℂ z v ∧
      a = -4 * (inner ℂ v w).re ∧ b = 4 * (inner ℂ v w).im ∧
      p+q = 8 * (‖w‖^2 + ‖z‖^2) ∧ ‖w‖^2 ≤ E x y * F x y)
    (outer : ∀ y, F l y ≤ M) : F t u ≤ M := by
  apply (log_le_log_iff (pos t u ht) ((pos l u le_rfl).trans_le (outer u))).mp
  apply uniform (F := fun x y => log (F x y)) (B := √(32/C)) hl d.period ht
    (fun x y h => (reg x y h).log (pos x y h).ne')
    (fun x h y => congrArg log (rep x h y)) _ (fun y => log_le_log (pos l y le_rfl) (outer y))
  intro x y h
  obtain ⟨a,b,p,q,v,w,z,A,B,val,adj,rx,iy,flat,hs⟩ := jet x y h
  obtain ⟨sum,rad⟩ := pairing v w z val adj rx iy flat hs
  have f := pos x y h.le
  have Ax := A.log (by simpa using f)
  have By := B.log (by simpa using f)
  simp only [add_zero] at Ax By
  refine ⟨_,_,_,_,Ax,By,?_,?_⟩
  · rw [← add_div]
    exact div_nonneg (by linarith) (sq_nonneg _)
  · have px := hl.trans h
    have c := d.pos
    have rho : (a/F x y)^2 ≤ 16 * E x y := by
      rw [div_pow,div_le_iff₀ (sq_pos_of_pos f)]
      linarith
    apply Real.le_sqrt_of_sq_le
    rw [mul_pow,le_div_iff₀ c]
    have r := mul_le_mul_of_nonneg_right rho (sq_nonneg x)
    linarith [mul_le_mul_of_nonneg_right r c.le,schwarz d x y px]

#print axioms schwarz
#print axioms uniform
#print axioms pairing
#print axioms metric
end Cusp

namespace Cusp
variable {E : ℝ → ℝ → ℝ} {C P l D : ℝ}
variable {Y : Type} [NormedAddCommGroup Y] [NormedSpace ℝ Y]

def circle (F : ℂ → Y) (t u : ℝ) : Y := F (Complex.exp (-(t:ℂ) - u*Complex.I))

omit [NormedAddCommGroup Y] [NormedSpace ℝ Y] in
theorem unwind {F : ℂ → Y} {z : ℂ} (nz : 0 < ‖z‖) :
    circle F (-log ‖z‖) (-z.arg) = F z := by
  unfold circle
  have h : -((-log ‖z‖ : ℝ):ℂ) - ((-z.arg : ℝ):ℂ)*Complex.I = Complex.log z := by
    apply Complex.ext <;> simp [Complex.log_re, Complex.log_im]
  rw [h,Complex.exp_log (norm_pos_iff.mp nz)]

/-- Use ambient coordinates, e.g. the tuple of ordinary orthogonal
projectors representing a flag, and the induced distance on the image. -/
theorem oscillation {F : ℂ → Y} (d : Energy E C P) (hn : 0 ≤ D)
    (speed : ∀ x y, l < x → DifferentiableAt ℝ (circle F x) y ∧
      ‖deriv (circle F x) y‖^2 ≤ D * E x y)
    (δ : ℝ) (δp : 0 < δ) :
    ∃ r : ℝ, 0 < r ∧ ∀ z w : ℂ, 0 < ‖z‖ → ‖z‖ ≤ r →
      ‖z‖ = ‖w‖ → dist (F z) (F w) < δ := by
  let A := √(2*D/C)
  have ap : 0 ≤ A := Real.sqrt_nonneg _
  obtain ⟨t,ht⟩ := exists_gt (max l (max 0 (A*(2*π)/δ)))
  refine ⟨Real.exp (-t),Real.exp_pos _,?_⟩
  intro z w nz small eq
  let x := -log ‖z‖
  have tx : t ≤ x := by
    have ll := log_le_log nz small
    rw [log_exp] at ll
    exact neg_le_neg_iff.mp (by simpa [x] using ll)
  obtain ⟨lo,h⟩ := max_lt_iff.mp (ht.trans_le tx)
  obtain ⟨xp,s⟩ := max_lt_iff.mp h
  have cp := d.pos
  have bd (y : ℝ) : ‖deriv (circle F x) y‖ ≤ A/x := by
    rw [le_div_iff₀ xp]
    apply Real.le_sqrt_of_sq_le
    rw [mul_pow,le_div_iff₀ cp]
    have h1 := mul_le_mul_of_nonneg_right (speed x y lo).2 (sq_nonneg x)
    linarith only [mul_le_mul_of_nonneg_right h1 cp.le,
      mul_le_mul_of_nonneg_left (schwarz d x y xp) hn]
  have ang : ‖-z.arg - (-w.arg)‖ ≤ 2*π := by
    rw [Real.norm_eq_abs,abs_le]
    constructor <;> linarith [Complex.arg_le_pi z,Complex.arg_le_pi w,
      Complex.neg_pi_lt_arg z,Complex.neg_pi_lt_arg w]
  have mv := (convex_univ : Convex ℝ (univ : Set ℝ)).norm_image_sub_le_of_norm_deriv_le
    (f := circle F x) (fun y _ => (speed x y lo).1) (fun y _ => bd y)
    (mem_univ (-w.arg)) (mem_univ (-z.arg))
  have same : x = -log ‖w‖ := by unfold x; rw [eq]
  rw [show circle F x (-w.arg) = F w by rw [same]; exact unwind (nz.trans_eq eq),
      show circle F x (-z.arg) = F z by exact unwind nz] at mv
  rw [dist_eq_norm_sub]
  apply lt_of_le_of_lt (mv.trans (mul_le_mul_of_nonneg_left ang (div_nonneg ap xp.le)))
  rw [div_mul_eq_mul_div,div_lt_iff₀ xp]
  linarith only [(div_lt_iff₀ δp).mp s]

open RootExtension Metric

theorem extend {F : ℂ → Y} {K : Set Y} {B : ℝ}
    {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] [CompleteSpace V]
    (d : Energy E C P) (hn : 0 ≤ D)
    (speed : ∀ x y, l < x → DifferentiableAt ℝ (circle F x) y ∧
      ‖deriv (circle F x) y‖^2 ≤ D * E x y)
    (pos : 0 < B) (compact : IsCompact K)
    (image : ∀ z : ℂ, 0 < ‖z‖ → ‖z‖ ≤ B → F z ∈ K)
    (cont : ∀ z : ℂ, 0 < ‖z‖ → ‖z‖ ≤ B → ContinuousAt F z)
    (charts : ∀ p ∈ K, Window V F B p) :
    ∃ (p : Y) (_ : p ∈ K) (g : ℂ → V) (back : V → Y),
      AnalyticAt ℂ g 0 ∧ ‖g 0‖ ≤ 1 ∧ ContinuousOn back (closedBall 0 1) ∧
      (∀ᶠ z in 𝓝[≠] (0:ℂ), ‖g z‖ ≤ 1 ∧ back (g z) = F z) ∧
      Tendsto F (𝓝[≠] (0:ℂ)) (𝓝 p) :=
  shrink pos compact image cont (oscillation d hn speed) charts

#print axioms unwind
#print axioms oscillation
#print axioms extend
end Cusp

namespace Cusp
open Curvature
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- In the Hilbert-Schmidt space, v is the normalized lowering arrow.
L X = [X,v] and m = [v,v*]. R is the curvature on endomorphisms.
The trace identity is required only against J and m. -/
theorem commutator {v J m : H} {L R : H → H} {e K : ℝ} (unit : ‖v‖ = 1)
    (positive : 0 < e) (size : ‖J‖^2 ≤ K) (lower : L J = v)
    (grade : inner ℂ J m = inner ℂ (L J) v)
    (trace : inner ℂ m m = inner ℂ (L m) v)
    (flat : R v = -(e:ℂ) • L m) :
    e ≤ K * (-weight R v) := by
  have a := norm_inner_le_norm (𝕜 := ℂ) J m
  rw [grade,lower,inner_self_eq_norm_sq_to_K,unit] at a
  simp at a
  have b := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 1) a 2
  rw [one_pow,mul_pow] at b
  have c := b.trans (mul_le_mul_of_nonneg_right size (sq_nonneg _))
  have q : weight R v = -e * ‖m‖^2 := by
    unfold weight
    rw [flat,inner_smul_left,← trace]
    simp [← Complex.ofReal_pow]
  rw [q]
  linarith [mul_le_mul_of_nonneg_left c positive.le]

variable {F : ℝ → ℝ → ℝ} {x y K : ℝ}

theorem log_axis {f : ℝ → ℝ} {a b e : ℝ} (e0 : 0 < e)
    (axis : Twice f a b) : Jet (fun t => log (e*f t)) a (2*b-a*a) := by
  have v := axis.1
  have h : Jet f a (2*b) := axis.2
  have j := (h.scale e).log (by rw [v,mul_one]; exact e0)
  rw [v,mul_one] at j
  convert j using 1
  · field_simp
  · field_simp

theorem curvature {v d J m : H} {L R : H → H} (src : Sample H R v d)
    (unit : ‖v‖ = 1) (positive : 0 < F x y) (k : 0 < K)
    (size : ‖J‖^2 ≤ K) (lower : L J = v)
    (grade : inner ℂ J m = inner ℂ (L J) v)
    (trace : inner ℂ m m = inner ℂ (L m) v)
    (flat : R v = -(F x y:ℂ) • L m)
    (hor : ∀ᶠ t in 𝓝 0, F (x+t) y = F x y * src.fx t)
    (ver : ∀ᶠ t in 𝓝 0, F x (y+t) = F x y * src.fy t) :
    Lap (fun u w => log (F u w)) x y (4/K * F x y) := by
  obtain ⟨p,h⟩ := src.axes unit
  let j := normJet v d 0 (weight R v) p
  have hv := commutator unit positive size lower grade trace flat
  have per := perpendicular_nonneg v d unit
  have lev : j.levi = -weight R v + perpendicular v d := mixed _ _ _ _ _
  refine ⟨j.x,j.y,2*j.xx-j.x*j.x,2*j.yy-j.y*j.y,?_,?_,?_⟩
  · change Jet (fun t => log (F (x+t) y)) _ _
    exact (log_axis positive h.1).congr (hor.mono fun _ eq => congrArg log eq)
  · change Jet (fun t => log (F x (y+t))) _ _
    exact (log_axis positive h.2).congr (ver.mono fun _ eq => congrArg log eq)
  · unfold RawJet.levi at lev
    rw [div_mul_eq_mul_div,div_le_iff₀ k]
    linarith only [mul_le_mul_of_nonneg_left per k.le,hv,congrArg (fun a => K*a) lev]

#print axioms commutator
#print axioms curvature
end Cusp

namespace Cusp
open Curvature

/-- Local coefficients are needed only where the energy does not vanish. -/
structure AxisData (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (F : ℝ → ℝ → ℝ) (x y K : ℝ) where
  v : H
  d : H
  J : H
  m : H
  L : H → H
  R : H → H
  src : Sample H R v d
  unit : ‖v‖ = 1
  size : ‖J‖^2 ≤ K
  lower : L J = v
  grade : inner ℂ J m = inner ℂ (L J) v
  trace : inner ℂ m m = inner ℂ (L m) v
  flat : R v = -(F x y:ℂ) • L m
  hor : ∀ᶠ t in 𝓝 0, F (x+t) y = F x y * src.fx t
  ver : ∀ᶠ t in 𝓝 0, F x (y+t) = F x y * src.fy t

theorem fromAxes {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {F : ℝ → ℝ → ℝ} {P K : ℝ} (k : 0 < K) (per : 0 < P)
    (cont : ∀ x y, 0 < x → ContinuousAt (fun z : ℝ × ℝ => F z.1 z.2) (x,y))
    (rep : ∀ x, 0 < x → Function.Periodic (F x) P)
    (localData : ∀ x y, 0 < x → 0 < F x y → AxisData H F x y K) :
    Energy F (4/K) P := by
  refine ⟨by positivity,per,cont,rep,?_⟩
  intro x y p pos
  let a := localData x y p pos
  exact curvature a.src a.unit pos k a.size a.lower a.grade a.trace a.flat a.hor a.ver

def nineWeight (c : ℝ) :=
  (0-c)^2 + 6*(1-c)^2 + 10*(2-c)^2 + 4*(3-c)^2

theorem center (c : ℝ) : nineWeight c = 278/21 + 21*(c-38/21)^2 := by
  unfold nineWeight
  ring

theorem nine {F : ℝ → ℝ → ℝ} {P : ℝ} (e : Energy F (4/nineWeight (38/21)) P)
    (x y : ℝ) (h : 0 < x) : F x y * x^2 ≤ 139/21 := by
  have u := schwarz e x y h
  rw [center] at u
  norm_num at u
  linarith

#print axioms fromAxes
#print axioms center
#print axioms nine
end Cusp

namespace Cusp

/-- Equality is possible for the scalar differential inequality.
No realization as a flag map is claimed. -/
theorem saturated {C P : ℝ} (h : 0 < C) (p : 0 < P) :
    ∃ F : ℝ → ℝ → ℝ, Energy F C P ∧ ∀ x y, 0 < x → C*F x y*x^2 = 2 := by
  let F := fun (x : ℝ) (_ : ℝ) => (2/C)/x^2
  refine ⟨F,⟨h,p,?_,fun _ _ _ => rfl,?_⟩,?_⟩
  · intro x y px
    exact continuousAt_const.div (continuous_fst.continuousAt.pow 2) (by
      change x^2 ≠ 0
      positivity)
  · intro x y px _
    have J := (Jet.const (log (2/C))).add (((Jet.shift x).log (by simpa using px)).scale (-2))
    have first : Jet (fun t => log (F (x+t) y))
        (0 + -2 * (1 / (x + 0))) (0 + -2 * ((0 * (x+0) - 1*1)/(x+0)^2)) := by
      apply J.congr
      filter_upwards [lt_mem_nhds (show -x < 0 by linarith)] with t ht
      have a : -x < t := ht
      have b : 0 < x+t := by linarith
      unfold F
      rw [Real.log_div (by positivity) (by positivity),Real.log_pow]
      push_cast
      ring
    refine ⟨_,_,_,_,first,Jet.const (log (F x y)),?_⟩
    unfold F
    rw [add_zero,add_zero]
    apply le_of_eq
    field_simp
    ring
  · intro x y px
    unfold F
    field_simp

#print axioms saturated
end Cusp
