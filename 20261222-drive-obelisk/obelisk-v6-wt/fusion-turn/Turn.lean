import ObeliskV6.Analysis.Substrate.PairingSpace

/-! A proposed use of the existing real pairing law for a first-harmonic sensor.
The hypotheses refer to an ideal angular response. No biological identification is assumed.
The labels left and right are choices of orientation. -/
namespace ObeliskTurn
open Obelisk.Substrate
noncomputable section

def reading (p : Spin3) (c s : ℝ) := p.1 + p.2.1 * c + p.2.2 * s
def front (p : Spin3) := reading p 1 0
def back (p : Spin3) := reading p (-1) 0
def left (p : Spin3) := reading p 0 1
def right (p : Spin3) := reading p 0 (-1)
def admissible (p : Spin3) : Prop := 0 ≤ p.1 ∧ 0 ≤ spin3Law.norm p

/-- A unit vector (u,v) probes the doubled direction (u²-v²,2uv). -/
theorem quadratic_read (p : Spin3) (u v : ℝ) (h : u^2 + v^2 = 1) :
    reading p (u^2 - v^2) (2*u*v) =
      u*(pairingOp p 0 0*u + pairingOp p 0 1*v) +
      v*(pairingOp p 1 0*u + pairingOp p 1 1*v) := by
  simp [reading, pairingOp]
  linear_combination -p.1 * h

theorem nonnegative (p : Spin3) (hp : admissible p) (c s : ℝ) (h : c^2 + s^2 = 1) :
    0 ≤ reading p c s := by
  have ht : (p.2.1*c + p.2.2*s)^2 + (p.2.1*s - p.2.2*c)^2 =
      p.2.1^2 + p.2.2^2 := by
    linear_combination (p.2.1^2 + p.2.2^2) * h
  obtain ⟨ha, hd⟩ := hp
  change 0 ≤ p.1^2 - (p.2.1^2 + p.2.2^2) at hd
  have hb : (p.2.1*c + p.2.2*s)^2 ≤ p.1^2 := by
    linarith [sq_nonneg (p.2.1*s - p.2.2*c)]
  unfold reading
  by_contra! he
  have hh : p.2.1*c + p.2.2*s < -p.1 := by linarith
  nlinarith [mul_pos_of_neg_of_neg (show p.2.1*c + p.2.2*s + p.1 < 0 by linarith)
    (show p.2.1*c + p.2.2*s - p.1 < 0 by linarith)]

/-- Only two pairs of readings are identified. The full repair transformation is a reflection. -/
theorem two_pairings (p : Spin3) :
    front p = pairingOp p 0 0 ∧ back p = pairingOp p 1 1 ∧
    left p = (recoupling * pairingOp p * recoupling) 0 0 ∧
    right p = (recoupling * pairingOp p * recoupling) 1 1 := by
  rw [← pairingOp_repair]
  simp [front, back, left, right, reading, pairingOp, repair_apply, sub_eq_add_neg]

theorem contrast_identity (p : Spin3) :
    4 * front p * back p - (left p - right p)^2 = 4 * (pairingOp p).det := by
  rw [← pairingOp_det]
  simp [front, back, left, right, reading, spin3Law]
  ring

theorem sharp_bound (p : Spin3) (hp : admissible p) :
    (left p - right p)^2 ≤ 4 * front p * back p ∧
    ((left p - right p)^2 = 4 * front p * back p ↔ spin3Law.norm p = 0) := by
  have h := contrast_identity p
  rw [← pairingOp_det] at h
  constructor
  · linarith [hp.2]
  · constructor <;> intro he <;> linarith

/-- For every nonnegative front/back pair both signs of maximal contrast are available. -/
theorem attainable (f b : ℝ) (hf : 0 ≤ f) (hb : 0 ≤ b) (t : ℝ) (ht : t^2 = 1) :
    ∃ p : Spin3, admissible p ∧ front p = f ∧ back p = b ∧
      left p - right p = 2*t*Real.sqrt (f*b) ∧ spin3Law.norm p = 0 := by
  have hz : (t * Real.sqrt (f*b))^2 = f*b := by
    rw [mul_pow, ht, Real.sq_sqrt (mul_nonneg hf hb), one_mul]
  have hd : ((f+b)/2)^2 - (((f-b)/2)^2 + (t * Real.sqrt (f*b))^2) = 0 := by
    rw [hz]
    ring
  refine ⟨((f+b)/2, (f-b)/2, t * Real.sqrt (f*b)), ⟨?_, le_of_eq hd.symm⟩, ?_, ?_, ?_, hd⟩
  · change 0 ≤ (f+b)/2
    positivity
  all_goals
    simp [front, back, left, right, reading]
    ring

/-- The two mirrored full-contrast scenes are scaled recoupled channel projectors. -/
theorem mirrored_channels :
    let p := (2 : ℝ) • repair chanOne
    let q := (2 : ℝ) • repair chanPsi
    spin3Law.norm p = 0 ∧ spin3Law.norm q = 0 ∧
    (front p, back p) = (1,1) ∧ (front q, back q) = (1,1) ∧
    (left p, right p) = (2,0) ∧ (left q, right q) = (0,2) := by
  norm_num [front, back, left, right, reading, spin3Law, repair_apply, chanOne, chanPsi,
    Prod.smul_mk, smul_eq_mul]

theorem examples :
    (admissible (1,1,0) ∧ spin3Law.norm (1,1,0) = 0 ∧ left (1,1,0) = right (1,1,0)) ∧
    (admissible (1,0,1/2) ∧ 0 < spin3Law.norm (1,0,1/2) ∧
       left (1,0,1/2) - right (1,0,1/2) = 1) := by
  norm_num [left, right, reading, admissible, spin3Law]

end
#print axioms quadratic_read
#print axioms nonnegative
#print axioms two_pairings
#print axioms contrast_identity
#print axioms sharp_bound
#print axioms attainable
#print axioms mirrored_channels
#print axioms examples
end ObeliskTurn
