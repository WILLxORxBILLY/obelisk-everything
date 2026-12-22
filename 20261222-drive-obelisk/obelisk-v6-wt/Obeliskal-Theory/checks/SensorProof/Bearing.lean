import Turn
import Minimax

/-! Work directly in the earlier first-harmonic reading of the Obelisk pairing operator. -/
namespace Otherness.Sensor
open ObeliskTurn Obelisk.Substrate
noncomputable section

/-- An admissible completion of a given front and back. -/
def Scene (f b : ℝ) := {p : Spin3 // admissible p ∧ front p = f ∧ back p = b}

variable {f b : ℝ}

def observed (p : Scene f b) := (front p.val,back p.val)
def side (p : Scene f b) := p.val.2.2
def probe (c s : ℝ) (p : Scene f b) := reading p.val c s
def contrast (p : Scene f b) := (left p.val - right p.val) / (f+b)
def err (f b : ℝ) := 2 * Real.sqrt (f*b) / (f+b)

theorem record_equal (p q : Scene f b) : observed p = observed q := by
  simp [observed, p.property.2.1, q.property.2.1, p.property.2.2, q.property.2.2]

theorem coords (p : Scene f b) :
    p.val = ((f+b)/2, (f-b)/2, side p) := by
  have h := p.property.2
  simp [front, back, reading] at h
  apply Prod.ext
  · change p.val.1 = (f+b)/2
    linarith [h.1,h.2]
  · apply Prod.ext
    · change p.val.2.1 = (f-b)/2
      linarith [h.1,h.2]
    · rfl

theorem contrast_eq (p : Scene f b) : contrast p = 2 * side p / (f+b) := by
  simp [contrast, side, left, right, reading]
  ring

theorem probe_eq (c s : ℝ) (p : Scene f b) :
    probe c s p = (f+b)/2 + (f-b)/2*c + side p*s := by
  unfold probe
  rw [coords p]
  rfl

theorem side_sq (p : Scene f b) : side p ^ 2 ≤ f*b := by
  have hd := (sharp_bound p.val p.property.1).1
  rw [p.property.2.1, p.property.2.2] at hd
  have eq : left p.val - right p.val = 2 * side p := by
    simp [left,right,reading,side]
    ring
  rw [eq] at hd
  nlinarith

theorem side_complete (hf : 0 ≤ f) (hb : 0 ≤ b) (y : ℝ) :
    (∃ p : Scene f b, side p = y) ↔ y^2 ≤ f*b := by
  constructor
  · rintro ⟨p,rfl⟩
    exact side_sq p
  · intro hy
    refine ⟨⟨((f+b)/2,(f-b)/2,y),⟨?_,?_⟩,?_,?_⟩,rfl⟩
    · change 0 ≤ (f+b)/2
      positivity
    · change 0 ≤ ((f+b)/2)^2 - (((f-b)/2)^2 + y^2)
      nlinarith
    · simp [front, reading]
      ring
    · simp [back, reading]
      ring

theorem side_range (hf : 0 ≤ f) (hb : 0 ≤ b) :
    Set.range (@side f b) = Set.Icc (-Real.sqrt (f*b)) (Real.sqrt (f*b)) := by
  ext y
  change (∃ p : Scene f b, side p = y) ↔ -Real.sqrt (f*b) ≤ y ∧ y ≤ Real.sqrt (f*b)
  rw [side_complete hf hb, ← abs_le, Real.le_sqrt (abs_nonneg _) (mul_nonneg hf hb),sq_abs]

/-- Any affine scalar question of the missing entry has the exact same minimax law.
The two extremal witnesses have determinant zero in the native pairing chart. -/
theorem affine_radius (hf : 0 ≤ f) (hb : 0 ≤ b) (a k e : ℝ) :
    Fits (@observed f b) (fun p => a + side p * k) e ↔
      Real.sqrt (f*b) * |k| ≤ e := by
  have hfb := mul_nonneg hf hb
  constructor
  · intro h
    obtain ⟨p,hp⟩ := (side_complete hf hb (Real.sqrt (f*b))).mpr (Real.sq_sqrt hfb).le
    obtain ⟨q,hq⟩ := (side_complete hf hb (-Real.sqrt (f*b))).mpr (by rw [neg_sq,Real.sq_sqrt hfb])
    have gap := (fits_iff _ _ _).mp h p q (record_equal p q)
    change |a + side p*k - (a + side q*k)| ≤ 2*e at gap
    rw [hp,hq,show a + Real.sqrt (f*b)*k - (a + -Real.sqrt (f*b)*k) =
      (2 * Real.sqrt (f*b))*k by ring,abs_mul, abs_of_nonneg (by positivity : 0 ≤ 2 * Real.sqrt (f*b))] at gap
    linarith
  · intro h
    refine ⟨fun _ => a, ?_⟩
    intro p
    change |a-(a+side p*k)| ≤ e
    rw [show a-(a+side p*k) = -(side p*k) by ring, abs_neg, abs_mul]
    have m : |side p| ≤ Real.sqrt (f*b) := by
      rw [Real.le_sqrt (abs_nonneg _) hfb, sq_abs]
      exact side_sq p
    exact le_trans (mul_le_mul_of_nonneg_right m (abs_nonneg k)) h

theorem probe_radius (hf : 0 ≤ f) (hb : 0 ≤ b) (c s e : ℝ) :
    Fits (@observed f b) (probe c s) e ↔ Real.sqrt (f*b)*|s| ≤ e := by
  rw [show (probe c s : Scene f b → ℝ) = fun p => (f+b)/2 + (f-b)/2*c + side p*s
       from funext (probe_eq c s)]
  exact affine_radius hf hb _ _ _

theorem contrast_radius (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    IsLeast {e | Fits (@observed f b) contrast e} (err f b) := by
  have h : ∀ e, Fits (@observed f b) contrast e ↔ err f b ≤ e := by
    intro e
    have idc : (@contrast f b) = fun p => 0 + side p * (2/(f+b)) := by
      funext p
      rw [contrast_eq]
      ring
    rw [idc, affine_radius hf hb, abs_of_pos (by positivity : 0 < 2/(f+b))]
    unfold err
    ring_nf
  exact ⟨(h _).mpr le_rfl,fun e he => (h e).mp he⟩

/-- Any one additional probe with nonzero sine recovers the whole allowed scene. -/
theorem one_probe (c s : ℝ) (hs : s ≠ 0) :
    ∃ g : Set.range (probe c s : Scene f b → ℝ) → Scene f b,
      ∀ p, g ⟨probe c s p,p,rfl⟩ = p := by
  apply (Obelisk.recovery_iff_constant_on_fibres (probe c s : Scene f b → ℝ) id).mpr
  intro p q eq
  rw [probe_eq, probe_eq] at eq
  have v : side p = side q := mul_right_cancel₀ hs (add_left_cancel eq)
  apply Subtype.ext
  exact (coords p).trans (by rw [v]; exact (coords q).symm)

/-- On the determinant boundary one extra sign suffices, including the dark-port case. -/
theorem sign_suffices (p q : Scene f b)
    (hp : spin3Law.norm p.val = 0) (hq : spin3Law.norm q.val = 0)
    (same : 0 ≤ side p ↔ 0 ≤ side q) : p = q := by
  rw [coords p] at hp
  rw [coords q] at hq
  change ((f+b)/2)^2 - (((f-b)/2)^2 + side p^2) = 0 at hp
  change ((f+b)/2)^2 - (((f-b)/2)^2 + side q^2) = 0 at hq
  have equal : |side p| = |side q| := by
    apply le_antisymm <;> apply sq_le_sq.mp <;> linarith
  have sideEq : side p = side q := by
    by_cases h : 0 ≤ side p
    · rwa [abs_of_nonneg h, abs_of_nonneg (same.mp h)] at equal
    · have h' : ¬ 0 ≤ side q := fun hq' => h (same.mpr hq')
      rw [abs_of_neg (lt_of_not_ge h),abs_of_neg (lt_of_not_ge h')] at equal
      exact neg_injective equal
  apply Subtype.ext
  exact (coords p).trans (by rw [sideEq]; exact (coords q).symm)

#print axioms record_equal
#print axioms coords
#print axioms contrast_eq
#print axioms probe_eq
#print axioms side_sq
#print axioms side_complete
#print axioms side_range
#print axioms affine_radius
#print axioms probe_radius
#print axioms contrast_radius
#print axioms one_probe
#print axioms sign_suffices
end
end Otherness.Sensor
