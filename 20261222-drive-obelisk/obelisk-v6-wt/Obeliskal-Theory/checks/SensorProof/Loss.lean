import Bearing
import ObeliskV6.Analysis.FoldBit

/-! The same diagonal controls both the minimax error and the interval of possible
binary entropy gains. Entropies are in nats. This is a statement in the chosen chart. -/
namespace Otherness.Sensor
open Obelisk.Substrate ObeliskV6.Analysis.FoldBit Real
noncomputable section

variable {f b : ℝ}

def depth (f b : ℝ) := |(f-b)/(f+b)|
def radiusAt (f b y : ℝ) := √(depth f b ^ 2 + (2*y/(f+b))^2)
def full (p : Scene f b) := radiusAt f b (side p)
def deficit (p : Scene f b) := loss (depth f b) (full p)
def upperLoss (e : ℝ) := binEntropy ((1 + √(1-e^2))/2)

/-- Normalize the actual Obelisk real pairing operator by the two readings. -/
def density (p : Scene f b) : Matrix (Fin 2) (Fin 2) ℝ :=
  (f+b)⁻¹ • pairingOp p.val

theorem density_eq (p : Scene f b) :
    density p = !![f/(f+b), side p/(f+b); side p/(f+b), b/(f+b)] := by
  unfold density
  rw [coords p]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [pairingOp] <;> ring

theorem unit_trace (p : Scene f b) (hs : 0 < f+b) : (density p).trace = 1 := by
  rw [density_eq, Matrix.trace_fin_two]
  simp
  field_simp

theorem erasure (p : Scene f b) :
    fold (density p) = !![f/(f+b),0;0,b/(f+b)] := by
  rw [fold_eq,density_eq]
  rfl

theorem full_sq (p : Scene f b) :
    full p ^ 2 = depth f b ^ 2 + (2*side p/(f+b))^2 :=
  Real.sq_sqrt (by positivity)

/-- Characteristic polynomial before deletion of the off-diagonal reading. -/
theorem spectrum (p : Scene f b) (hs : 0 < f+b) (t : ℝ) :
    (t • (1 : Matrix (Fin 2) (Fin 2) ℝ) - density p).det =
      (t - (1+full p)/2) * (t - (1-full p)/2) := by
  rw [density_eq, Matrix.det_fin_two]
  simp
  rw [show (t-(1+full p)/2)*(t-(1-full p)/2) =
       (t-1/2)^2 - (full p)^2/4 by ring, full_sq]
  unfold depth
  rw [sq_abs]
  field_simp
  ring

/-- Characteristic polynomial after the native FoldBit fold. -/
theorem folded_spectrum (p : Scene f b) (hs : 0 < f+b) (t : ℝ) :
    (t • (1 : Matrix (Fin 2) (Fin 2) ℝ) - fold (density p)).det =
      (t - (1+depth f b)/2) * (t - (1-depth f b)/2) := by
  rw [erasure, Matrix.det_fin_two]
  simp
  rw [show (t-(1+depth f b)/2)*(t-(1-depth f b)/2) =
       (t-1/2)^2 - (depth f b)^2/4 by ring]
  unfold depth
  rw [sq_abs]
  field_simp
  ring

theorem depth_err (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    depth f b ^ 2 + err f b ^ 2 = 1 := by
  unfold depth err
  rw [sq_abs, div_pow, div_pow, mul_pow, Real.sq_sqrt (mul_nonneg hf hb)]
  field_simp
  ring

theorem radius_bounds (p : Scene f b) (hs : 0 < f+b) :
    0 ≤ depth f b ∧ depth f b ≤ full p ∧ full p ≤ 1 := by
  have n : 0 ≤ full p := Real.sqrt_nonneg _
  refine ⟨abs_nonneg _,Real.le_sqrt_of_sq_le (by exact le_add_of_nonneg_right (sq_nonneg _)),?_⟩
  apply (sq_le_sq₀ n zero_le_one).mp
  rw [full_sq]
  unfold depth
  rw [sq_abs]
  field_simp
  nlinarith [side_sq p]

theorem depth_from_error (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    depth f b = √(1 - err f b ^ 2) := by
  rw [show 1 - err f b ^ 2 = depth f b ^ 2 by linarith [depth_err hf hb hs],
      Real.sqrt_sq (show 0 ≤ depth f b from abs_nonneg _)]

theorem upper_eq (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    upperLoss (err f b) = loss (depth f b) 1 := by
  unfold upperLoss
  rw [← depth_from_error hf hb hs]
  simp [loss]

theorem deficit_bounds (p : Scene f b) (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    deficit p ∈ Set.Icc 0 (upperLoss (err f b)) := by
  obtain ⟨h0,h1,h2⟩ := radius_bounds p hs
  refine ⟨loss_nonneg h0 h1 h2, ?_⟩
  rw [upper_eq hf hb hs]
  have other := loss_nonneg (h0.trans h1) h2 le_rfl
  unfold deficit loss
  unfold loss at other
  linarith

theorem loss_zero_iff (p : Scene f b) (hs : 0 < f+b) :
    deficit p = 0 ↔ side p = 0 := by
  obtain ⟨h0,h1,h2⟩ := radius_bounds p hs
  unfold deficit
  rw [loss_eq_zero_iff h0 h1 h2]
  constructor
  · intro eq
    have hz : (2*side p/(f+b)) ^ 2 = 0 := by nlinarith [full_sq p]
    have u := sq_eq_zero_iff.mp hz
    field_simp at u
    linarith
  · intro hy
    unfold full radiusAt
    rw [hy]
    simp [Real.sqrt_sq h0]

theorem max_loss_iff (p : Scene f b) (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    deficit p = upperLoss (err f b) ↔ side p ^ 2 = f*b := by
  obtain ⟨h0,h1,h2⟩ := radius_bounds p hs
  rw [upper_eq hf hb hs]
  have eq : deficit p = loss (depth f b) 1 ↔ loss (full p) 1 = 0 := by
    unfold deficit loss
    constructor <;> intro h <;> linarith
  rw [eq,loss_eq_zero_iff (h0.trans h1) h2 le_rfl]
  have step : full p = 1 ↔ full p ^ 2 = 1 := by
    constructor
    · intro e
      rw [e,one_pow]
    · intro e
      nlinarith [h0.trans h1]
  rw [step,full_sq]
  unfold depth
  rw [sq_abs]
  field_simp
  constructor <;> intro h <;> nlinarith

/-- No gap in the loss interval. All values between the extreme spectra occur. -/
theorem deficit_range (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    Set.range (@deficit f b) = Set.Icc 0 (upperLoss (err f b)) := by
  ext z
  constructor
  · rintro ⟨p,rfl⟩
    exact deficit_bounds p hf hb hs
  · intro hz
    let g : ℝ → ℝ := fun y => loss (depth f b) (radiusAt f b y)
    have cg : Continuous g := by
      unfold g loss radiusAt
      have cont : Continuous (fun y : ℝ => (1 + √(depth f b ^ 2 + (2*y/(f+b))^2))/2) := by
        fun_prop
      exact continuous_const.sub (Real.binEntropy_continuous.comp cont)
    obtain ⟨p,hp⟩ := (side_complete hf hb 0).mpr (by simpa using mul_nonneg hf hb)
    obtain ⟨q,hq⟩ := (side_complete hf hb (√(f*b))).mpr (Real.sq_sqrt (mul_nonneg hf hb)).le
    have g0 : g 0 = 0 := by
      have eq : g (side p) = 0 := (loss_zero_iff p hs).mpr hp
      rwa [hp] at eq
    have g1 : g (√(f*b)) = upperLoss (err f b) := by
      rw [← hq]
      exact (max_loss_iff q hf hb hs).mpr (by rw [hq,Real.sq_sqrt (mul_nonneg hf hb)])
    have hz' : z ∈ Set.Icc (g 0) (g (√(f*b))) := by rwa [g0,g1]
    obtain ⟨y,hy,hyz⟩ := intermediate_value_Icc (Real.sqrt_nonneg (f*b)) cg.continuousOn hz'
    have hy' : y ∈ Set.range (@side f b) := by
      rw [side_range hf hb]
      exact ⟨le_trans (neg_nonpos.mpr (Real.sqrt_nonneg _)) hy.1, hy.2⟩
    obtain ⟨r,rfl⟩ := hy'
    exact ⟨r,hyz⟩

/-- One and the same error parameter fixes the attainable loss interval exactly. -/
theorem joint_theorem (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    IsLeast {e | Fits (@observed f b) contrast e} (err f b) ∧
    Set.range (@deficit f b) = Set.Icc 0 (binEntropy ((1 + √(1 - err f b ^ 2))/2)) :=
  ⟨contrast_radius hf hb hs, deficit_range hf hb hs⟩

#print axioms density_eq
#print axioms unit_trace
#print axioms erasure
#print axioms full_sq
#print axioms spectrum
#print axioms folded_spectrum
#print axioms depth_err
#print axioms radius_bounds
#print axioms depth_from_error
#print axioms upper_eq
#print axioms deficit_bounds
#print axioms loss_zero_iff
#print axioms max_loss_iff
#print axioms deficit_range
#print axioms joint_theorem
end
end Otherness.Sensor
