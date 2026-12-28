import Refinement
import ObeliskV6.Analysis.Information.FormEntropy

/-! Explicit bridge to the archived v6 geometry. The experiment/chart relation is
a premise. No azimuth, dynamic or execution law is inferred. -/
set_option autoImplicit false
namespace EntropyFrontier
open Real ObeliskV6.Analysis.Information

theorem shannon_eq (x : ℝ) : FormEntropy.shannon x = G x := by
  unfold FormEntropy.shannon G
  rw [show (1-x)/2 = 1 - (1+x)/2 by ring, binEntropy_one_sub]

theorem recordChart {ι Θ : Type} [Fintype ι] {w b : ι → ℝ} {q : ℝ}
    (pt : Obelisk.Pt ℝ Θ) (p : Law w b (1-pt.h) q)
    (h0 : 0 ≤ pt.h) (h1 : pt.h < 1) (hr : 0 ≤ pt.r)
    (chart : pt.r^2 + q = 1 + (1-pt.h)^2) :
    Obelisk.IsCell pt ∧
    (Obelisk.OnLateralInterface pt ↔ bits w b = 0) ∧
    (G pt.r = G (1-pt.h) ↔ ∀ i, |b i| = 1) ∧
    (pt.r = 1 ↔ ∀ i, b i = 1-pt.h) := by
  obtain ⟨hfloor, hfloor'⟩ := momentFloor p
  obtain ⟨htop, htop'⟩ := momentTop p
  have hx : 1 - pt.h ≤ pt.r := by nlinarith
  have hr1 : pt.r ≤ 1 := by nlinarith
  have hcone : Obelisk.OnLateralInterface pt ↔ q = 1 := by
    unfold Obelisk.OnLateralInterface
    exact ⟨fun h => by nlinarith [h.2.2], fun h => ⟨h0, h1, by nlinarith⟩⟩
  have hg := (FormEntropy.entropies_mark_boundary pt h0 h1 hr hr1).1
  rw [shannon_eq, shannon_eq] at hg
  refine ⟨?_, hcone.trans ?_, hg.symm.trans (hcone.trans htop'), ?_⟩
  · exact ⟨⟨h0, h1, hx⟩, ⟨h0, h1.le, by change 0 ≤ 1 - pt.h; linarith, le_rfl⟩,
      ⟨by change 0 ≤ 1 - pt.r; linarith, by change 1 - pt.r ≤ 1; linarith, hr,
        by change pt.r ≤ 1 - (1 - pt.r); linarith⟩⟩
  · constructor
    · intro h
      rw [fixedMagnitude p (htop'.mp h), G_one, zero_div]
    · intro h
      linarith [(floorFlat p).1]
  · rw [← hfloor']
    constructor <;> intro h <;> nlinarith

#print axioms shannon_eq
#print axioms recordChart
end EntropyFrontier
