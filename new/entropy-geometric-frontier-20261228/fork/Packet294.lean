import PacketSpectrum

/-! Conditional phase computations for the three visible sign parities and
one hidden triple in the 294-context lift. Context weights are not assigned. -/
noncomputable section
set_option autoImplicit false
namespace Packet294
open PacketSpectrum Complex Filter Topology

def phase (t : ℝ) (w : Word) : ℂ := exp (((t:ℂ) * raw w) * I)

def group (v : Bool) (f : Word → ℂ) :=
  (f [false,false,v] + f [false,true,!v] + f [true,false,!v] + f [true,true,v])/4

def conditional (a b c : Bool) (f : Word → ℂ) :=
  group a (fun u => group b (fun v => group c (fun w =>
    avg 3 (fun h => f (u ++ (v ++ (w ++ h)))))))

def factor (v : Bool) (t : ℝ) :=
  (Real.cos t:ℂ)^3 - I * sign v * (Real.sin t:ℂ)^3

theorem append (t : ℝ) (u v : Word) :
    phase t (u ++ v) = phase t u * phase t v := by
  simp only [phase, phase_word, List.map_append, List.prod_append]

theorem grouped (v : Bool) (t : ℝ) : group v (phase t) = factor v t := by
  cases v <;> simp [group,phase,phase_word,factor,sign] <;> ring_nf <;>
    simp [show I^3 = -I by rw [pow_succ,I_sq]; ring]; ring

theorem independent (v : Bool) (t : ℝ) (z : ℂ) :
    group v (fun w => phase t w * z) = factor v t * z := by
  rw [← grouped]
  unfold group
  ring

theorem response (a b c : Bool) (t : ℝ) :
    conditional a b c (phase t) =
    factor a t * (factor b t * (factor c t * (Real.cos t:ℂ)^3)) := by
  have base (z : ℂ) :
      avg 3 (fun h => z * phase t h) = z * (Real.cos t:ℂ)^3 := by
    rw [avg_scale]
    exact congrArg (z * ·) (phase_mean 3 t)
  have tail (u v w : Word) :
      avg 3 (fun h => phase t (u ++ (v ++ (w ++ h)))) =
      phase t u * (phase t v * (phase t w * (Real.cos t:ℂ)^3)) := by
    simp only [append]
    rw [avg_scale, avg_scale, base]
  unfold conditional
  simp_rw [tail]
  have scale (x : Bool) (z : ℂ) (g : Word → ℂ) :
      group x (fun w => z * g w) = z * group x g := by unfold group; ring
  simp_rw [scale]
  simp_rw [independent]

theorem strength (v : Bool) (t : ℝ) :
    normSq (factor v t) = Real.cos t^6 + Real.sin t^6 := by
  unfold factor
  rw [← Complex.ofReal_pow, ← Complex.ofReal_pow]
  rw [show Real.cos t ^ 6 = (Real.cos t ^ 3)^2 by ring,show Real.sin t ^ 6 = (Real.sin t ^ 3)^2 by ring]
  generalize Real.cos t ^ 3 = x, Real.sin t ^ 3 = y
  cases v <;> simp [sign,normSq_apply] <;> ring

def loss (a b c : Bool) (t : ℝ) := 1 - normSq (conditional a b c (phase t))

theorem defect (a b c : Bool) (t : ℝ) :
    loss a b c t = 1 - Real.cos t^6 * (Real.cos t^6 + Real.sin t^6)^3 := by
  simp only [loss,response,normSq_mul,strength,map_pow,normSq_ofReal]
  ring

theorem terminal (a b c : Bool) : loss a b c (Real.pi/2) = 1 := by
  simp [defect, Real.cos_pi_div_two]

def gap (a b c : Bool) (t : ℝ) :=
    (1 - (Real.cos t^12)^2) - loss a b c t

def rest (t : ℝ) :=
  Real.cos t^6 * (3*Real.cos t^12 + 3*Real.cos t^6 * Real.sin t^6 + Real.sin t^12)

theorem gap_formula (a b c : Bool) (t : ℝ) :
    gap a b c t = Real.sin t^6 * rest t := by
  rw [gap,defect,rest]
  ring

theorem strict_gap (a b c : Bool) (t : ℝ) (h : 0 < t) (u : t < Real.pi/2) :
    0 < gap a b c t := by
  have hs := Real.sin_pos_of_pos_of_lt_pi h (by linarith)
  have hc := Real.cos_pos_of_mem_Ioo (show t ∈ Set.Ioo (-(Real.pi/2)) (Real.pi/2)
    from ⟨by linarith,u⟩)
  rw [gap_formula,rest]
  positivity

theorem gap_limit (a b c : Bool) :
    Tendsto (fun t : ℝ => gap a b c t / t^6) (𝓝[≠] 0) (𝓝 3) := by
  have cr : Continuous rest := by unfold rest; fun_prop
  have r0 : rest 0 = 3 := by norm_num [rest]
  have hr : Tendsto rest (𝓝[≠] 0) (𝓝 3) := r0 ▸ (cr.continuousAt (x:=0)).continuousWithinAt
  have h := (Real.tendsto_sin_div_nhdsNE_zero.pow 6).mul hr
  simp only [one_pow, one_mul] at h
  apply h.congr'
  exact Eventually.of_forall fun t => by dsimp; rw [gap_formula]; ring

theorem tangent (a b c : Bool) :
    Tendsto (fun t : ℝ => loss a b c t / t^2) (𝓝[≠] 0) (𝓝 12) := by
  have ht : Tendsto (fun t : ℝ => t^4) (𝓝[≠] 0) (𝓝 0) := by
    have h0 : Tendsto (fun t : ℝ => t) (𝓝[≠] 0) (𝓝 0) := tendsto_id.mono_right nhdsWithin_le_nhds
    simpa using h0.pow 4
  have h := (PacketSpectrum.tangent 12).sub ((gap_limit a b c).mul ht)
  norm_num at h
  apply h.congr'
  filter_upwards [self_mem_nhdsWithin] with t ht
  have nz : t ≠ 0 := ht
  dsimp [gap]
  field_simp
  ring

#print axioms append
#print axioms grouped
#print axioms independent
#print axioms response
#print axioms strength
#print axioms defect
#print axioms terminal
#print axioms gap_formula
#print axioms strict_gap
#print axioms gap_limit
#print axioms tangent
end Packet294
