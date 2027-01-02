import ObeliskV6.Bridges.ChartForced

/-!
# How much information fixes the rational meridian chart?

The target is the existing chart (r,d) ↦ k(d,r) for some k > 0.
Among rational linear maps, two input-output observations suffice and
any single observation can be matched by a map outside the target.
The four deletion witnesses below apply both to the existing hypotheses
and to their pointwise replacements, with linearity retained in each list.
This concerns the two scalar outputs only. No direction, norm or metric
is reconstructed or assumed here.
-/

namespace AxiomBackend.Meridian
open ObeliskV6.Bridges.ChartForced

abbrev Reading := Rat → Rat → Rat × Rat

def Fits (Φ : Reading) : Prop := ∃ k, 0 < k ∧ ∀ r d, Φ r d = Chart k r d
def Positive (Φ : Reading) : Prop := 0 < (Φ 0 1).1
def Axis (Φ : Reading) : Prop := (Φ 0 1).2 = 0
def Exchange (Φ : Reading) : Prop := Φ 1 0 = ((Φ 0 1).2, (Φ 0 1).1)

theorem chart_iff_original (Φ : Reading) :
    Fits Φ ↔ Linear Φ ∧ Respects Φ ∧ Swaps Φ ∧ AxisOmega Φ := by
  constructor
  · rintro ⟨k, hk, h⟩
    have he : Φ = Chart k := funext fun r => funext (h r)
    rw [he]
    obtain ⟨hl, hr, hs, ha, _⟩ := chart_works k hk
    exact ⟨hl, hr, hs, ha⟩
  · rintro ⟨hl, hr, hs, ha⟩
    exact chart_forced Φ hl hr hs ha

theorem positive_at_axis {Φ : Reading} (hr : Respects Φ) (ha : AxisOmega Φ) :
    Positive Φ := by
  have hi := ((hr 0 1 (by decide) (by decide)).1).mp (by decide)
  rw [ha 1] at hi
  exact hi

/-- Linearity and only the values at (0,1) and (1,0) suffice. -/
theorem chart_iff_two_probes (Φ : Reading) :
    Fits Φ ↔ Linear Φ ∧ Positive Φ ∧ Axis Φ ∧ Exchange Φ := by
  constructor
  · intro h
    obtain ⟨hl, hr, hs, ha⟩ := (chart_iff_original Φ).mp h
    exact ⟨hl, positive_at_axis hr ha, ha 1, hs 0 1⟩
  · rintro ⟨⟨a, b, c, e, hΦ⟩, hp, ha, hs⟩
    unfold Positive at hp
    unfold Axis at ha
    unfold Exchange at hs
    rw [hΦ] at hp ha
    rw [hΦ, hΦ] at hs
    simp only [Prod.mk.injEq] at hs
    refine ⟨b, by grind, fun r d => ?_⟩
    rw [hΦ]
    simp only [Chart, Prod.mk.injEq]
    constructor <;> grind

def skewed (a b : Rat) : Reading := fun u v => (a * u + b * v, u)

theorem skewed_fails (a b : Rat) (hne : a ≠ 0 ∨ b ≠ 1) :
    Linear (skewed a b) ∧ ¬ Fits (skewed a b) := by
  constructor
  · refine ⟨a, b, 1, 0, fun r d => ?_⟩
    simp only [skewed, Prod.mk.injEq]
    constructor <;> grind
  · rintro ⟨k, _, h⟩
    have h₁ := h 1 0
    have h₂ := h 0 1
    simp only [skewed, Chart, Prod.mk.injEq] at h₁ h₂
    grind

/-- Every single probe misses a non-chart linear map, even when the
observed output is exactly that of the unit chart. -/
theorem one_probe_insufficient (r d : Rat) :
    ∃ Φ : Reading, Linear Φ ∧ Φ r d = Chart 1 r d ∧ ¬ Fits Φ := by
  by_cases hr : r = 0
  · obtain ⟨hl, hn⟩ := skewed_fails 1 1 (Or.inl (by decide))
    refine ⟨skewed 1 1, hl, ?_, hn⟩
    simp only [skewed, Chart, Prod.mk.injEq]
    constructor <;> grind
  · obtain ⟨hl, hn⟩ := skewed_fails d (1 - r) (Or.inr (by grind))
    refine ⟨skewed d (1 - r), hl, ?_, hn⟩
    simp only [skewed, Chart, Prod.mk.injEq]
    constructor <;> grind

/-! Each witness satisfies all the other tests in both lists.
The missing test fails and no positive chart fits the witness. -/

theorem omit_linearity :
    ¬ Linear curved ∧ Respects curved ∧ Swaps curved ∧ AxisOmega curved ∧
    Positive curved ∧ Exchange curved ∧ Axis curved ∧ ¬ Fits curved := by
  obtain ⟨_, hs, ha, hr, _, hbad⟩ := curved_witness
  have hn : ¬ Fits curved := by
    rintro ⟨k, _, h⟩
    exact hbad k (h 1 2) (h 1 4)
  exact ⟨fun hl => hn (chart_forced curved hl hr hs ha), hr, hs, ha,
    positive_at_axis hr ha, hs 0 1, ha 1, hn⟩

theorem omit_axis :
    Linear boosted ∧ Respects boosted ∧ Swaps boosted ∧ ¬ AxisOmega boosted ∧
    Positive boosted ∧ Exchange boosted ∧ ¬ Axis boosted ∧ ¬ Fits boosted := by
  obtain ⟨hl, hr, hs, ha⟩ := boost_witness
  have hp : Positive boosted := by simp only [Positive, boosted]; grind
  have hn : ¬ Axis boosted := by simp only [Axis, boosted]; grind
  exact ⟨hl, hr, hs, ha, hp, hs 0 1, hn,
    fun h => ha ((chart_iff_original boosted).mp h).2.2.2⟩

def shear : Reading := fun r d => (r + d, 2 * r)

theorem omit_exchange :
    Linear shear ∧ Respects shear ∧ ¬ Swaps shear ∧ AxisOmega shear ∧
    Positive shear ∧ ¬ Exchange shear ∧ Axis shear ∧ ¬ Fits shear := by
  have hs : ¬ Exchange shear := by simp only [Exchange, shear, Prod.mk.injEq]; grind
  have hp : Positive shear := by simp only [Positive, shear]; grind
  have ha : AxisOmega shear := by intro d; simp only [shear]; grind
  refine ⟨⟨1, 1, 2, 0, fun r d => ?_⟩, fun r d _ _ => ?_, fun h => hs (h 0 1),
    ha, hp, hs, ha 1,
    fun h => hs ((chart_iff_two_probes shear).mp h).2.2.2⟩
  · simp only [shear, Prod.mk.injEq]
    constructor <;> grind
  · simp only [shear]
    constructor <;> constructor <;> intro h <;> grind

def collapsed : Reading := fun _ _ => (0, 0)

theorem omit_positivity :
    Linear collapsed ∧ ¬ Respects collapsed ∧ Swaps collapsed ∧ AxisOmega collapsed ∧
    ¬ Positive collapsed ∧ Exchange collapsed ∧ Axis collapsed ∧ ¬ Fits collapsed := by
  have hp : ¬ Positive collapsed := by unfold Positive; decide
  have ha : AxisOmega collapsed := fun _ => rfl
  refine ⟨⟨0, 0, 0, 0, fun r d => ?_⟩, fun h => hp (positive_at_axis h ha),
    fun _ _ => rfl, ha, hp, rfl, rfl,
    fun h => hp ((chart_iff_two_probes collapsed).mp h).2.1⟩
  simp only [collapsed, Prod.mk.injEq]
  constructor <;> grind

#print axioms chart_iff_original
#print axioms chart_iff_two_probes
#print axioms one_probe_insufficient
#print axioms omit_linearity
#print axioms omit_axis
#print axioms omit_exchange
#print axioms omit_positivity

end AxiomBackend.Meridian
