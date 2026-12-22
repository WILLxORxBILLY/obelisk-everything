/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 1. Imports: `Obelisk.WedgeLorentz` and `Obelisk.RightAngleLaw` (both outside the build root;
both read in full by p02 and checked by p02/verify against their line numbers).

What it formalises: R13 "the bridge" for the cast (p02 R13, p17 P-R13; confirmed): the separation
`sep` already in `WedgeLorentz` satisfies `sep² = d (d + 2D)` with `d` the common arm length of
the right-angle cast. Lean has the two halves (`RightAngleLaw.arm_eq_departure`,
`WedgeLorentz.place_sep_sq`) but no single statement for the cast (p02 Lean table). Also the
single-arm across length, which p02 S3b states without the full law; Lean's `acrossArm` asks for
`Law` but its proof uses only the across half.

Agent-added readings inherited: `Law`, `downPt`, `acrossPt` (ADDED candidate encoding of the
owner's statement, a statement not a ruling); `depthA`, `sep` (ADDED, "kept as quantities only:
no meaning and no constraint", ledger `dec-20261110-measures-from-a-kept-no-meaning`). R13 is
algebra only: it gives neither quantity a meaning (p17 R13). It does not use `lform_eq_neg_lpair`,
the one WedgeLorentz statement that rests on the removed angle test (W-091).
-/
import Obelisk.WedgeLorentz
import Obelisk.RightAngleLaw

namespace Obelisk.J4.CastBridge

open Obelisk Obelisk.Interior Obelisk.RightAngleLaw Obelisk.WedgeLorentz

noncomputable section

/-- The across arm's length is `‖x‖ - (1 - h)` as soon as the across arm reaches the cone (the
down arm need not). Same proof as `RightAngleLaw.acrossArm`, which uses only `h.2`. -/
theorem acrossArm_of_acrossMeets {p : Point} (h : AcrossMeets p) :
    ‖p.1 - (acrossPt p).1‖ = ‖p.1‖ - (1 - p.2) := by
  -- copy of `acrossArm` with `(acrossMeets_iff p).1 h` in place of `(acrossMeets_iff p).1 h.2`
  sorry

/-- **R13 for the cast.** For a place satisfying the right-angle predicate, with `d` the common
arm length (= `dist` to either landing point) and `D = depthA`, `sep² = d (d + 2D)`. -/
theorem cast_sep_sq (P : Place) (hP : P.Outside) (hL : Law (toPoint P)) :
    sep (toPoint P) ^ 2 =
      dist (toPoint P) (downPt (toPoint P)) *
        (dist (toPoint P) (downPt (toPoint P)) + 2 * depthA (toPoint P)) := by
  -- (dist_arms_equal hL).2 : dist p (downPt p) = ‖p.1‖ - (1 - p.2);
  -- arm_eq_departure P : that = P.departure;  depthA (toPoint P) = 1 - P.height (rfl);
  -- place_sep_sq P hP closes it.
  sorry

/-- The same with the across landing (the two arms are equal: `dist_arms_equal`). -/
theorem cast_sep_sq' (P : Place) (hP : P.Outside) (hL : Law (toPoint P)) :
    sep (toPoint P) ^ 2 =
      dist (toPoint P) (acrossPt (toPoint P)) *
        (dist (toPoint P) (acrossPt (toPoint P)) + 2 * depthA (toPoint P)) := by
  -- rewrite (dist_arms_equal hL).1 and use cast_sep_sq
  sorry

/-- The identity itself holds for all reals; the clamped root `sep` matches it exactly when
`‖x‖ ≥ |D|` (p02 R13, verified in exact rationals by p02/verify). -/
theorem sep_sq_iff (p : Point) :
    sep p ^ 2 = (‖p.1‖ - depthA p) * ((‖p.1‖ - depthA p) + 2 * depthA p) ↔
      |depthA p| ≤ ‖p.1‖ := by
  -- sep p ^ 2 = max (‖p.1‖^2 - D^2) 0 (Real.sq_sqrt / Real.sqrt_eq_zero'); RHS = ‖p.1‖^2 - D^2;
  -- equal iff ‖p.1‖^2 ≥ D^2 iff |D| ≤ ‖p.1‖ (sq_le_sq', abs_le).
  sorry

end

end Obelisk.J4.CastBridge
