/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. `sorry` marks a sketched proof. Nothing here is adopted.

Layer 1. Imports: `Obelisk.RightAngleLaw` (which brings `Obelisk.Expressionspace`,
`Obelisk.MoveKinds`, `Obelisk.Interior`, `Obelisk.Geometry`).

What it formalises: R14 / S3 "two places share surface only if they have the same direction",
in the corrected form of p02/verify and p06/verify: for places with height ≤ 1 the strips of two
different directions meet at most at A, and A is in a strip only for a place at height exactly
1. Since the approved cell domain is height < 1 (CURRENT-POSITION line 27, [APPROVED]; Lean
`MoveKinds.IsCell`), the strips of two cells in different directions are disjoint (p11 C2c
reaches the same conclusion from the other side: the apex is read by no cell).

Existing declarations used: `Geometry.Place`, `Geometry.apexPt`, `Interior.dirVec`,
`Interior.norm_dirVec`, `Interior.toPoint`, `RightAngleLaw.coneSurface`, `RightAngleLaw.downPt`,
`RightAngleLaw.acrossPt`, `RightAngleLaw.Law`, `MoveKinds.IsCell`.

Agent-added readings inherited: `toPoint`/`dirVec` (F2 encoding of a place as a point; Interior
§5); `coneSurface` (ADDED: "on the cone" = slanted surface); the strip under (R-wedge) (p02's
reading, not the owner's); the right-angle predicate `Law` (ADDED candidate encoding of a
statement, not a ruling). The case where the brief's reading lets wedge rays cross the axis
(places above A, p02/verify) is outside `Place` (height ≤ 1) and is not legislated here.
-/
import Obelisk.RightAngleLaw

namespace Obelisk.J4.Directions

open Obelisk Obelisk.Interior Obelisk.RightAngleLaw Obelisk.MoveKinds

noncomputable section

/-- ADDED candidate encoding, adopts nothing. The lit strip of a place under (R-wedge): the
surface points of its own direction between heights `1 - r` (down landing) and `h` (across
landing). Hypothesis: the cast stays in the place's own half-plane (p02 R14). Test: a cast that
lights surface in another direction refutes the reading (p02 hypothesis 2). -/
def castStrip (P : Place) : Set Point :=
  {q | ∃ t : ℝ, 1 - P.axisDist ≤ t ∧ t ≤ P.height ∧ 0 ≤ t ∧ q = ((1 - t) • dirVec P.direction, t)}

/-- Every point of a strip is on the slanted surface. -/
theorem castStrip_subset (P : Place) : castStrip P ⊆ coneSurface := by
  -- q = ((1-t)•u, t), ‖u‖ = 1, 0 ≤ t ≤ height ≤ 1 ⇒ ‖q.1‖ = 1 - t
  sorry

/-- Under the right-angle predicate the two landing points lie in the strip (for `r > 0`). -/
theorem landings_mem (P : Place) (hr : 0 < P.axisDist) (hL : Law (toPoint P)) :
    downPt (toPoint P) ∈ castStrip P ∧ acrossPt (toPoint P) ∈ castStrip P := by
  -- downPt = (r • u, 1 - r): t = 1 - r.  acrossPt = ((1-h)/r • (r • u), h) = ((1-h) • u, h): t = h.
  -- the bounds 1 - r ≤ t ≤ h come from `law_iff` (r ≤ 1, OnOrOutside).
  sorry

/-- `dirVec` is injective on angles. -/
theorem dirVec_injective : Function.Injective dirVec := by
  -- dirVec θ = dirVec φ gives cos θ = cos φ and sin θ = sin φ (Real.Angle);
  -- Real.Angle.cos_eq_iff_eq_or_eq_neg gives θ = φ ∨ θ = -φ; in the second case sin θ = -sin φ =
  -- sin φ forces sin φ = 0, so φ ∈ {0, π} and -φ = φ.  (Mathlib lemma names to be checked.)
  sorry

/-- A non-negative multiple of one unit direction equals a non-negative multiple of another, with
the directions different, only when both multiples are zero. -/
theorem smul_dir_eq {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) {θ φ : Real.Angle} (hne : θ ≠ φ)
    (h : a • dirVec θ = b • dirVec φ) : a = 0 ∧ b = 0 := by
  -- norms: a = b (norm_dirVec); if a > 0 then dirVec θ = dirVec φ, contradicting injectivity.
  sorry

/-- **R14 (corrected).** Strips of places in different directions meet at most at A. -/
theorem strips_meet_only_at_apex (P Q : Place) (hne : P.direction ≠ Q.direction) :
    castStrip P ∩ castStrip Q ⊆ {apexPt} := by
  -- q = ((1-t)•u, t) = ((1-t')•u', t') ⇒ t = t'; smul_dir_eq ⇒ 1 - t = 0 ⇒ q = (0, 1) = apexPt.
  sorry

/-- A is in a place's strip only if the place is at height exactly 1. -/
theorem apex_mem_castStrip_iff (P : Place) :
    apexPt ∈ castStrip P ↔ P.height = 1 := by
  -- apexPt = (0, 1) needs t = 1 ≤ height ≤ 1 (`P.height_mem`); 1 - r ≤ 1 from `P.dist_nonneg`.
  sorry

/-- **Corollary for cells (approved domain height < 1).** Two cells in different directions
light disjoint strips: through the surface alone, nothing passes between directions. -/
theorem cells_disjoint (P Q : Place) (hP : IsCell P) (hQ : IsCell Q)
    (hne : P.direction ≠ Q.direction) : Disjoint (castStrip P) (castStrip Q) := by
  -- by strips_meet_only_at_apex any common point is apexPt, whose height 1 would need
  -- P.height = 1, contradicting hP.2 : P.height < 1.
  sorry

end

end Obelisk.J4.Directions
