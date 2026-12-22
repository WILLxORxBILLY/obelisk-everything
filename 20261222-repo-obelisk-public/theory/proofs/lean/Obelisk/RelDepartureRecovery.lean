import Obelisk.RelDeparture

/-!
# Recoverability of single-expression relative departure

Reuse the existing analytic formula, derivative, continuity, and single-expression
relative-departure theorem. No configuration or cone-geometry uniqueness is asserted.
-/

namespace Obelisk.Interior

open Real Obelisk

noncomputable section

/-- The single-expression interior share is strictly increasing on nonnegative relative
 departures, including the zero endpoint. -/
theorem strictMonoOn_F : StrictMonoOn F (Set.Ici (0 : ℝ)) := by
  have hG : StrictMonoOn G (Set.Ici (0 : ℝ)) := by
    apply strictMonoOn_of_deriv_pos (convex_Ici (0 : ℝ)) continuousOn_G
    intro ρ hρ
    have hpos : 0 < ρ := by
      simpa only [interior_Ici, Set.mem_Ioi] using hρ
    have ha0 := aOf_pos ρ hpos.le
    have ha1 := aOf_lt_one ρ hpos
    have hsq : aOf ρ ^ 2 < 1 := by
      rw [sq_lt_one_iff_abs_lt_one, abs_of_pos ha0]
      exact ha1
    have hsqrt : 0 < Real.sqrt (1 - aOf ρ ^ 2) :=
      Real.sqrt_pos.2 (sub_pos.mpr hsq)
    rw [deriv_G ρ hpos]
    positivity
  intro ρ₁ hρ₁ ρ₂ hρ₂ hlt
  rw [F_eq_G' ρ₁ hρ₁, F_eq_G' ρ₂ hρ₂]
  exact hG hρ₁ hρ₂ hlt

/-- The single-expression interior share is injective on nonnegative relative departures. -/
theorem injOn_F : Set.InjOn F (Set.Ici (0 : ℝ)) :=
  strictMonoOn_F.injOn

/-- Equal single-expression interior shares recover equal relative departures, without
requiring equal heights or directions. Zero departure is included. -/
theorem relDeparture_eq_of_interior_share_eq
    (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hph : p.height < 1) (hqh : q.height < 1)
    (hpd : 0 ≤ p.departure) (hqd : 0 ≤ q.departure)
    (hshare : iotaE {toPoint p} = iotaE {toPoint q}) :
    p.departure / (1 - p.height) = q.departure / (1 - q.height) := by
  apply injOn_F (div_nonneg hpd (sub_pos.mpr hph).le)
    (div_nonneg hqd (sub_pos.mpr hqh).le)
  rw [← interior_share_relDep p hp hph hpd, ← interior_share_relDep q hq hqh hqd]
  exact hshare

/-- At equal heights below one, equal single-expression interior shares recover equal
 departures. No configuration uniqueness is claimed. -/
theorem departure_eq_of_height_eq_of_interior_share_eq
    (p q : Place) (hp : p.Outside) (hq : q.Outside)
    (hph : p.height < 1) (hqh : q.height < 1)
    (hpd : 0 ≤ p.departure) (hqd : 0 ≤ q.departure)
    (hheight : p.height = q.height)
    (hshare : iotaE {toPoint p} = iotaE {toPoint q}) :
    p.departure = q.departure := by
  have hrel := relDeparture_eq_of_interior_share_eq p q hp hq hph hqh hpd hqd hshare
  rw [hheight] at hrel
  exact (div_left_inj' (sub_pos.mpr hqh).ne').mp hrel

end

end Obelisk.Interior
