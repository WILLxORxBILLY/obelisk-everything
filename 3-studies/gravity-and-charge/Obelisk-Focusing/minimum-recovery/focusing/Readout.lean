import Focus
import PulseEntropy
import Algebra

/-! The angular frequency is measured from a bracket, independently
of the Levi-Civita curvature. Read the old pulse and the actual pooled bit. -/
namespace Focus
open Real Balance Filter
open scoped Topology
noncomputable section

theorem bracket_length (a k e : V) :
    g (B a k e) (B a k e) = 4*g (R a e k k) e := by
  rw [curvature, invariant]
  rw [alternating a e k]
  unfold g sm B
  ring

def speed (a k e : V) := √(g (B a k e) (B a k e))

theorem rate (a k e : V) (hk : g k k = 0) (he : g e k = 0) (hu : g e e = 1) :
    speed a k e ^ 2 = 2 * ric a k k := by
  rw [speed,bracket_length,screen a k e hk he hu,null a k hk,
    Real.sq_sqrt (by positivity)]
  ring

theorem unpooled (a k e : V) (hk : g k k = 0) (he : g e k = 0) (hu : g e e = 1) :
    deriv (deriv (PulseEntropy.entropy (speed a k e / 2))) 0 = -2 * ric a k k := by
  rw [(PulseEntropy.entropy_second _).deriv]
  linarith only [rate a k e hk he hu]

def turn (w t : ℝ) : Raw := ⟨sin (w*t),cos (w*t),0⟩
def prob (w t : ℝ) := (1 - sin (w*t)/3)/2
def slope (w t : ℝ) := -(w*cos (w*t))/6

theorem rotated (w t : ℝ) : dot (turn w t) (turn w t) = 1 := by
  simp [turn,dot,← sq,sin_sq_add_cos_sq]

theorem measured (w t : ℝ) : Reverse.read (turn w t) ex = binEntropy (prob w t)/log 2 := by
  rw [Reverse.formula]
  simp [ObeliskV6.Analysis.Information.FormEntropy.shannon,prob,turn,dot,ex]

theorem pd (w t : ℝ) : HasDerivAt (prob w) (slope w t) t := by
  have a : HasDerivAt (fun s => w*s) w t := by simpa using (hasDerivAt_id t).const_mul w
  exact (((a.sin.div_const 3).const_sub 1).div_const 2).congr_deriv (by unfold slope; ring)

theorem curvature_bits (w : ℝ) :
    deriv (deriv (fun t => Reverse.read (turn w t) ex)) 0 = -w^2/(9*log 2) := by
  have p := pd w 0
  have h := p.continuousAt
  have near : ∀ᶠ t in 𝓝 (0:ℝ), prob w t ≠ 0 ∧ prob w t ≠ 1 := by
    filter_upwards [h.eventually_ne (by norm_num [prob] : prob w 0 ≠ 0),
      h.eventually_ne (by norm_num [prob] : prob w 0 ≠ 1)] with t ht hu
    exact ⟨ht,hu⟩
  let F := fun t => (log (1-prob w t)-log (prob w t))*slope w t / log 2
  have eq : deriv (fun t => Reverse.read (turn w t) ex) =ᶠ[𝓝 (0:ℝ)] F := by
    filter_upwards [near] with t ht
    simp_rw [measured]
    exact (((hasDerivAt_binEntropy ht.1 ht.2).comp t (pd w t)).div_const (log 2)).deriv
  have a := (p.const_sub 1).log (by norm_num [prob])
  have b := p.log (by norm_num [prob])
  have c : HasDerivAt (fun s : ℝ => w*s) w 0 := by simpa using (hasDerivAt_id (0:ℝ)).const_mul w
  have d := ((c.cos.const_mul w).neg.div_const 6)
  have m : HasDerivAt F (-w^2/(9*log 2)) 0 := by
    refine (((a.sub b).mul d).div_const (log 2)).congr_deriv ?_
    norm_num [prob,slope]
    ring
  exact (m.congr_of_eventuallyEq eq).deriv

theorem pooled (a k e : V) (hk : g k k = 0) (he : g e k = 0) (hu : g e e = 1) :
    ric a k k = -(9*log 2/2) *
      deriv (deriv (fun t => Reverse.read (turn (speed a k e) t) ex)) 0 := by
  rw [curvature_bits, rate a k e hk he hu]
  have hn := (log_pos (by norm_num : (1:ℝ)<2)).ne'
  field_simp

end
end Focus
#print axioms Focus.rate
#print axioms Focus.unpooled
#print axioms Focus.curvature_bits
#print axioms Focus.pooled
