import Loss
/-! Exact oblique tests and the impossibility of learning the side from its entropy. -/
namespace Otherness.Sensor
open ObeliskTurn Obelisk.Substrate ObeliskV6.Analysis.FoldBit Real
noncomputable section
variable {f b : ℝ}

theorem angular_error (hf : 0 ≤ f) (hb : 0 ≤ b) (φ : ℝ) :
    IsLeast {e | Fits (@observed f b) (probe (cos φ) (sin φ)) e}
      (√(f*b)*|sin φ|) :=
  ⟨(probe_radius hf hb _ _ _).mpr le_rfl, fun _ h => (probe_radius hf hb _ _ _).mp h⟩

/-- The projection of a full-turn phase reference is essential. These equalities
concern the first harmonic, without a dynamical law. -/
theorem four_sample_recovery (p : Spin3) (c s : ℝ) (hu : c^2+s^2=1) :
    let d₁ := (reading p c s - reading p (-c) (-s))/2
    let d₂ := (reading p (-s) c - reading p s (-c))/2
    (c*d₁ - s*d₂, s*d₁ + c*d₂) = p.2 := by
  dsimp only [reading]
  apply Prod.ext
  · dsimp
    linear_combination p.2.1 * hu
  · dsimp
    linear_combination p.2.2 * hu

/-- The two mirrored completions have identical spectra and diagonal. -/
theorem same_loss (p q : Scene f b) (hm : side p = -side q) :
    full p = full q ∧ deficit p = deficit q ∧ fold (density p) = fold (density q) := by
  have same : full p = full q := by
    unfold full radiusAt
    rw [hm, mul_neg, neg_div, neg_sq]
  exact ⟨same, by unfold deficit; rw [same], by rw [erasure,erasure]⟩

theorem extremes (hf : 0 ≤ f) (hb : 0 ≤ b) :
    ∃ p q : Scene f b, side p = √(f*b) ∧ side q = -√(f*b) := by
  have hp := mul_nonneg hf hb
  obtain ⟨p,hp'⟩ := (side_complete hf hb (√(f*b))).mpr (sq_sqrt hp).le
  obtain ⟨q,hq'⟩ := (side_complete hf hb (-√(f*b))).mpr (by rw [neg_sq,sq_sqrt hp])
  exact ⟨p,q,hp',hq'⟩

/-- Even an added exact entropy value cannot reduce the worst error on the side. -/
theorem entropy_still_blind (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    IsLeast {e | Fits (fun p : Scene f b => (observed p, deficit p)) contrast e} (err f b) := by
  constructor
  · apply (fits_iff _ _ _).mpr
    intro p q eq
    exact (fits_iff _ _ _).mp (contrast_radius hf hb hs).1 p q (congrArg Prod.fst eq)
  · intro e he
    obtain ⟨p,q,hp,hq⟩ := extremes hf hb
    have hl := (same_loss p q (by rw [hp,hq,neg_neg])).2.1
    have h := (fits_iff _ _ _).mp he p q (Prod.ext (record_equal p q) hl)
    have c : contrast p = err f b := by rw [contrast_eq, hp]; rfl
    have d : contrast q = -err f b := by rw [contrast_eq, hq, mul_neg, neg_div]; rfl
    rw [c,d] at h
    linarith [(abs_sub_le_iff.mp h).1]

/-- Sharp uncertainty in the entropy cost itself using only the two populations. -/
theorem cost_radius (hf : 0 ≤ f) (hb : 0 ≤ b) (hs : 0 < f+b) :
    IsLeast {e | Fits (@observed f b) deficit e} (upperLoss (err f b)/2) := by
  constructor
  · apply (fits_iff _ _ _).mpr
    intro p q _
    obtain ⟨a,b₁⟩ := deficit_bounds p hf hb hs
    obtain ⟨c,d⟩ := deficit_bounds q hf hb hs
    rw [abs_sub_le_iff]
    constructor <;> linarith
  · intro e he
    obtain ⟨p,q,hp,_⟩ := extremes hf hb
    obtain ⟨r,hr⟩ := (side_complete hf hb 0).mpr (by simpa using mul_nonneg hf hb)
    have h := (fits_iff _ _ _).mp he p r (record_equal p r)
    have high := (max_loss_iff p hf hb hs).mpr (by rw [hp,sq_sqrt (mul_nonneg hf hb)])
    rw [high, (loss_zero_iff r hs).mpr hr] at h
    linarith [(abs_sub_le_iff.mp h).1]

/-- A single angle recovers all completions exactly when it sees the transverse
component or the fixed diagonal already determines it. -/
theorem probe_injective_iff (hf : 0 ≤ f) (hb : 0 ≤ b) (c s : ℝ) :
    Function.Injective (probe c s : Scene f b → ℝ) ↔ s ≠ 0 ∨ f*b = 0 := by
  constructor
  · intro inj
    by_cases h : s = 0
    · right
      obtain ⟨p,q,hp,hq⟩ := extremes hf hb
      have eq := inj (show probe c s p = probe c s q by simp [probe_eq,h])
      rw [eq,hq] at hp
      have hzero : √(f*b) = 0 := by linarith
      have he := Real.sq_sqrt (mul_nonneg hf hb)
      rwa [hzero,zero_pow (by decide : 2 ≠ 0),eq_comm] at he
    · exact .inl h
  · rintro (h|h) p q eq
    · obtain ⟨g,hg⟩ := one_probe (f:=f) (b:=b) c s h
      exact (hg p).symm.trans ((congrArg g (Subtype.ext eq)).trans (hg q))
    · have z : ∀ r : Scene f b, side r = 0 := by
        intro r
        have hr := side_sq r
        rw [h] at hr
        nlinarith
      apply Subtype.ext
      rw [coords p, coords q,z p,z q]

/-- On a fixed front/back fibre, an angular probe can decode the entire scene
exactly in the following cases. The angle itself is supplied by the apparatus. -/
theorem exact_probe_criterion (hf : 0 ≤ f) (hb : 0 ≤ b) (φ : ℝ) :
    let R : Scene f b → ℝ := probe (cos φ) (sin φ)
    (∃ d : Set.range R → Scene f b, ∀ p, d ⟨R p,p,rfl⟩ = p) ↔
      sin φ ≠ 0 ∨ f*b = 0 := by
  dsimp only
  refine Iff.trans (Obelisk.recovery_iff_constant_on_fibres
    (probe (cos φ) (sin φ) : Scene f b → ℝ) id) ?_
  exact probe_injective_iff hf hb _ _

#print axioms angular_error
#print axioms four_sample_recovery
#print axioms same_loss
#print axioms extremes
#print axioms entropy_still_blind
#print axioms cost_radius
#print axioms probe_injective_iff
#print axioms exact_probe_criterion
end
end Otherness.Sensor
