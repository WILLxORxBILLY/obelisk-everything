import ObeliskV6.Bridges.PairingSelection
import ObeliskV6.Analysis.Substrate.Harmonic

/- Compare the actual four-cell loop form with the actual two-channel exchanges.
   The supplied recoupling model and interval matter. This is a local research proof. -/
namespace Recovery
open ObeliskV6.Bridges.PairingSelection
open Obelisk.Substrate

theorem positive_pairings_iff_exchange (d s : ℝ) (hd : 1 < d)
    (hφ : d ^ 2 < d + 1) (hs : s ^ 2 = d ^ 2 - 1) :
    (∀ v : Vec14 ℝ, 0 ≤ gram4Quad d v) ↔
    axisOp 1 0 * (recouplingOf d s * axisOp 1 0 * recouplingOf d s) * axisOp 1 0 =
      -(recouplingOf d s * axisOp 1 0 * recouplingOf d s) :=
  (four_cell_ising_psd_iff d hd hφ).trans
    (Harmonic.ising_selects_harmonic d s (by linarith) hs).symm

theorem one_test_iff_positive_pairings (d : ℝ) (hd : 1 < d) (hφ : d ^ 2 < d + 1) :
    0 ≤ gram4Quad d (jw4Vec d) ↔ (∀ v : Vec14 ℝ, 0 ≤ gram4Quad d v) := by
  refine ⟨fun h => (four_cell_ising_psd_iff d hd hφ).mpr ?_, fun h => h _⟩
  rw [jw4_quadForm] at h
  by_contra e
  have a : 0 < d ^ 2 - 1 := by nlinarith
  have b : 0 < d ^ 2 + d - 1 := by linarith
  have c : d ^ 2 - d - 1 < 0 := by linarith
  have k : 0 < (d ^ 2 - 2) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr e)
  have t : 0 < d ^ 2 * (d ^ 2 - 1) ^ 2 * (d ^ 2 - 2) ^ 2 := by positivity
  exact (not_lt_of_ge h) (mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg t c) b)

end Recovery
#print axioms Recovery.positive_pairings_iff_exchange
#print axioms Recovery.one_test_iff_positive_pairings
