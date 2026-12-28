import Equivalence
import Recover

/-! The same identity determines the observable, with no positivity or
calibration assumption. A silent input at the minimum selects the sharp case. -/
namespace Forcing.Reconstruction.Copies
noncomputable section

def response (w : Bag → ℝ) (v : Bag) := w v - w 0

def amplitude (u : V) (v : Bag) :=
  ComplexForm.braket (ComplexForm.encode u) (ComplexForm.encode (realize v))

theorem modulus (u : V) (v : Bag) :
    ‖amplitude u v‖^2 = transition u (realize v) := (ComplexForm.overlap _ _).symm

/-- The detector signal always has the Born form with a background and gain.
There is no real vector input, measurement bound, target or special outcome in Balance. -/
theorem single {w : Bag → ℝ} :
    Balance w ↔ ∃ (m M : ℝ) (u : V), m ≤ M ∧ n u = 1 ∧
      ∀ v, response w v = m*n (realize v) + (M-m)*‖amplitude u v‖^2 := by
  constructor
  · intro h
    obtain ⟨p,q,x,y,f⟩ := form h
    obtain ⟨m,M,u,le,unit,e,_⟩ := spectral_range p q x y
    refine ⟨m,M,u,le,unit,fun v => ?_⟩
    rw [response,f,e,modulus]
  · rintro ⟨m,M,u,_,_,f⟩
    apply iff_form.mpr
    obtain ⟨_,_,e⟩ := realizes u
    unfold detector at e
    generalize (u.a^2+u.c^2) = p at e
    generalize (u.b^2+u.d^2) = q at e
    generalize (u.a*u.b+u.c*u.d) = x at e
    generalize (u.a*u.d-u.b*u.c) = y at e
    refine ⟨m+(M-m)*p,m+(M-m)*q,(M-m)*x,(M-m)*y,fun v => ?_⟩
    change response w v = _
    rw [f,modulus,← e]
    simp only [n,score,dot,obs]; ring

theorem total {w : Bag → ℝ} (h : Balance w) : ∃ c : ℝ, ∀ v,
    response w v + response w (flipPair v) = c * n (realize v) := by
  obtain ⟨p,q,x,y,e⟩ := form h
  refine ⟨p+q,fun v => ?_⟩
  rw [response,response,e,e,flipped,trace_pair]

theorem norm_positive {v : Bag} (hv : v ≠ 0) : 0 < n (realize v) := by
  have nonzero : extend v ≠ 0 := by
    intro t
    apply hv
    funext i
    have a := congrFun t i
    simpa [extend] using a
  have eq : Raw.liftR (extend v) = realize v := by simp [extend,Raw.liftR,Raw.raw,realize]
  exact eq ▸ Raw.norm_pos nonzero

def normalize (v : Bag) := Pooling.scale (Real.sqrt (n (realize v)))⁻¹ (realize v)

theorem norm_one {v : Bag} (hv : v ≠ 0) : n (normalize v) = 1 := by
  have m (t : ℝ) (u : V) : n (Pooling.scale t u) = t^2 * n u := by
    simp only [n,dot,Pooling.scale]; ring
  unfold normalize
  rw [m,inv_pow,Real.sq_sqrt (norm_positive hv).le,inv_mul_cancel₀ (norm_positive hv).ne']

theorem sharp {w : Bag → ℝ} (h : Balance w) (floor : ∀ v, w 0 ≤ w v)
    (live : ∃ v, w 0 < w v) {z : Bag} (nz : z ≠ 0) (silent : w z = w 0) :
    ∃ c : ℝ, 0 < c ∧
      (∀ v, response w v + response w (flipPair v) = c * n (realize v)) ∧
      (∀ v, response w v = c * ‖amplitude (antipode (normalize z)) v‖^2) := by
  obtain ⟨p,q,x,y,e⟩ := form h
  have pos : ∀ v, 0 ≤ score (obs p q x y) v :=
    integer_nonneg fun a b c d => (sub_nonneg.mpr (floor ![a,b,c,d])).trans_eq (e _)
  have dark : score (obs p q x y) (normalize z) = 0 := by
    rw [normalize,Raw.scale_score,← e,silent,sub_self,mul_zero]
  obtain ⟨r,hr⟩ := live
  have nonzero : score (obs p q x y) (realize r) ≠ 0 := by rw [← e]; exact (sub_pos.mpr hr).ne'
  refine ⟨p+q,positive_trace pos ⟨_,nonzero⟩,fun v => ?_,fun v => ?_⟩
  · rw [response,response,e,e,flipped,trace_pair]
  · rw [response,e,modulus,sharp_ray pos (norm_one nz) dark]

/-- The relative reading on any nonempty input is now fixed. -/
theorem probability {w : Bag → ℝ} (h : Balance w) (floor : ∀ v, w 0 ≤ w v)
    (live : ∃ v, w 0 < w v) {z : Bag} (nz : z ≠ 0) (silent : w z = w 0)
    {v : Bag} (hv : v ≠ 0) :
    response w v / (response w v + response w (flipPair v)) =
      ‖ComplexForm.braket (ComplexForm.encode (antipode (normalize z)))
        (ComplexForm.encode (normalize v))‖^2 := by
  obtain ⟨c,hc,tot,g⟩ := sharp h floor live nz silent
  rw [tot,g,mul_div_mul_left _ _ hc.ne',modulus,← ComplexForm.overlap]
  change _ = transition (antipode (normalize z)) (normalize v)
  have m (u t r) : transition u (Pooling.scale t r) = t^2 * transition u r := by
    simp only [transition,Pooling.scale,dot]; ring
  unfold normalize
  rw [m,inv_pow,Real.sq_sqrt (norm_positive hv).le,div_eq_mul_inv,mul_comm]

end
end Forcing.Reconstruction.Copies
#print axioms Forcing.Reconstruction.Copies.single
#print axioms Forcing.Reconstruction.Copies.total
#print axioms Forcing.Reconstruction.Copies.sharp
#print axioms Forcing.Reconstruction.Copies.probability
