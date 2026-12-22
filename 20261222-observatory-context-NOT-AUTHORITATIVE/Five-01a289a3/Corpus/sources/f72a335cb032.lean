import Mathlib
import ObeliskV6.Bridges.Games.CHSH
open ObeliskV6.Bridges.Games.CHSH

/-- No rational squares to 8. -/
theorem no_rat_sq_eight (S : ℚ) : S * S ≠ 8 := by
  intro h
  have hsq : IsSquare (8 : ℚ) := ⟨S, h.symm⟩
  rw [Rat.isSquare_iff] at hsq
  have : ¬ IsSquare ((8 : ℚ).num) := by
    show ¬ IsSquare (8 : ℤ)
    rintro ⟨r, hr⟩
    have h1 : r.natAbs * r.natAbs = 8 := by
      have := congrArg Int.natAbs hr; simpa [Int.natAbs_mul] using this.symm
    have h2 : r.natAbs ≤ 3 := by nlinarith
    interval_cases r.natAbs <;> omega
  exact this hsq.1

/-- So the hypothesis of `optimum_anticommute` is never satisfied. -/
theorem optimum_anticommute_vacuous (u0 u1 v0 v1 : Rat × Rat) :
    ¬ ((dot u0 (v0.1 + v1.1, v0.2 + v1.2) + dot u1 (v0.1 - v1.1, v0.2 - v1.2)) *
      (dot u0 (v0.1 + v1.1, v0.2 + v1.2) + dot u1 (v0.1 - v1.1, v0.2 - v1.2)) = 8) :=
  no_rat_sq_eight _

#print axioms optimum_anticommute_vacuous
