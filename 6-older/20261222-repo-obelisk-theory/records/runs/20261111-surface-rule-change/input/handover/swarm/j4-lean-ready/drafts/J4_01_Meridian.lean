/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Every `sorry` marks a proof that is only sketched in the comment
above it. Nothing here is adopted; nothing here is theory text. This file is not in the
repository and must not be copied there without the lead's and the owner's word.

Layer 0. Imports: Mathlib only, plus (section 7) `Obelisk.RightAngleLaw` for the 3D surface.

What it formalises (all from p02-cast-geometry, confirmed by p02/verify; p17 P-S3, P-R3; p05
N4(a) distance step and N4(c) homothety as proved by p05/verify; p13 S2-d):
  S3a/S3b  landing points and arm lengths in the meridian half-plane
  S3c      the arms are equal only at 45 degrees (a counterfactual slope k; the model's cone is
           fixed at k = 1, brief rule 8)
  S3d      the lit strip under the (R-wedge) reading, without trigonometry
  S3e      the 90 degree receiving wedge, and its area t(1 - t) (p17 P-R3, p02 hypothesis 1)
  S3g      the 45 degree mirror swaps the radial and vertical components
  S3f      receive-back under (R-mirror): reflected light through x comes only from x's strip;
           x's own light returns only from the foot at height h - d/2; the arm partners
  N4(c)    the dilation about A maps the surface to itself and scales departure
  N4(a)    every surface point is at Euclidean distance at least d / sqrt 2 from a place
           (the shortest ray; same number as `ConeDynamics.Cell.gap`)

Agent-added readings this file inherits (none is the owner's; W1 is a statement, not a ruling):
  (R-down) the down arm is the vertical ray; (R-across) the across arm is the horizontal segment
  toward the axis in the place's own half-plane; (R-land) "reaches the cone" = meets the slanted
  surface r + h = 1, 0 <= h <= 1 (the reading of `RightAngleLaw.coneSurface`); (R-wedge) the
  place casts along every direction inside its right angle; (R-mirror) specular reflection.
  The open question of casts landing on "nothing" is NOT legislated: every statement carries the
  hypothesis under which the arm lands (the law region), or is about the whole line r + h = 1.
-/
import Mathlib

namespace Obelisk.J4.Meridian

open Real MeasureTheory

noncomputable section

/-! ## 0. Coordinates of one meridian half-plane: `x = (r, h)`, `r` distance from the axis. -/

/-- The cast length (= `Place.departure` for a place): `d = r + h - 1`. -/
def dep (x : ℝ × ℝ) : ℝ := x.1 + x.2 - 1

/-- The slanted surface in the half-plane: `r + h = 1`, `0 ≤ h ≤ 1`. -/
def surf : Set (ℝ × ℝ) := {s | s.1 + s.2 = 1 ∧ 0 ≤ s.2 ∧ s.2 ≤ 1}

/-- On or outside the cone (the half-plane form of `RightAngleLaw.OnOrOutside`). -/
def OnOrOut (x : ℝ × ℝ) : Prop := 0 ≤ dep x

/-- Both arms land (p02 S3a; the half-plane form of `RightAngleLaw.law_iff`, stated without the
word the owner removed, W-092). -/
def LawReg (x : ℝ × ℝ) : Prop := 0 ≤ x.1 ∧ x.1 ≤ 1 ∧ 0 ≤ x.2 ∧ x.2 ≤ 1 ∧ 0 ≤ dep x

/-- The surface point at height `t`. -/
def sAt (t : ℝ) : ℝ × ℝ := (1 - t, t)

/-- x's lit strip, as a set of surface heights: from the down landing `1 - r` to the across
landing `h` (p02 S3d). -/
def strip (x : ℝ × ℝ) : Set ℝ := Set.Icc (1 - x.1) x.2

/-! ## 1. S3a/S3b: landing points and lengths -/

/-- The down arm `(r, h - t)`, `t ≥ 0`, meets the line `r + h = 1` exactly at `t = d`; the landing
height is `1 - r`. -/
theorem down_hits (x : ℝ × ℝ) (t : ℝ) : (x.1, x.2 - t).1 + (x.1, x.2 - t).2 = 1 ↔ t = dep x := by
  -- linear: r + h - t = 1 ↔ t = r + h - 1
  simp only [dep]; constructor <;> intro h <;> linarith

/-- The across arm `(r - t, h)` meets the line exactly at `t = d`; landing height `h`. -/
theorem across_hits (x : ℝ × ℝ) (t : ℝ) : (x.1 - t, x.2).1 + (x.1 - t, x.2).2 = 1 ↔ t = dep x := by
  simp only [dep]; constructor <;> intro h <;> linarith

/-- In the law region both landings are on the surface segment and the arms have the common
length `d ≤ h` (p02 S3b; Lean already has the 3D form: `RightAngleLaw.arms_equal`,
`arm_eq_departure`, `law_bound`). -/
theorem landings_on_surf {x : ℝ × ℝ} (hx : LawReg x) :
    (x.1, 1 - x.1) ∈ surf ∧ (1 - x.2, x.2) ∈ surf ∧ dep x ≤ x.2 := by
  obtain ⟨h0, h1, h2, h3, h4⟩ := hx
  refine ⟨⟨by ring, by linarith, by linarith⟩, ⟨by ring, h2, h3⟩, by simp only [dep]; linarith⟩

/-! ## 2. S3c: equal arms only at 45 degrees (COUNTERFACTUAL slope `k`; the cone is fixed, k = 1) -/

/-- For the surface `r = k (1 - h)` (apex kept at height 1), the down arm has length
`(r - k(1-h))/k` and the across arm `r - k(1-h)`; so `L_down = L_across / k`. -/
theorem arms_ratio (k : ℝ) (hk : 0 < k) (x : ℝ × ℝ) :
    (x.2 - (1 - x.1 / k)) = (x.1 - k * (1 - x.2)) / k := by
  field_simp; ring

/-- At a strictly outside point (positive across length) the two lengths agree iff `k = 1`. -/
theorem arms_equal_iff_45 (k : ℝ) (hk : 0 < k) (x : ℝ × ℝ) (hout : 0 < x.1 - k * (1 - x.2)) :
    (x.2 - (1 - x.1 / k)) = (x.1 - k * (1 - x.2)) ↔ k = 1 := by
  -- rewrite with `arms_ratio`; L/k = L with L > 0 iff k = 1
  sorry

/-! ## 3. S3d: the lit strip under (R-wedge), without trigonometry

A direction inside the right angle is `-(a, b)` with `a, b ≥ 0`, `a + b > 0` (`a = sin ψ` radial,
`b = cos ψ` vertical in p02's notation). -/

/-- Along `x - t (a, b)` the sum `r + h` falls at rate `a + b`, so the ray meets the line
`r + h = 1` exactly once, at `t = d / (a + b)`. -/
theorem wedge_hit (x : ℝ × ℝ) {a b : ℝ} (hab : 0 < a + b) (t : ℝ) :
    (x.1 - t * a) + (x.2 - t * b) = 1 ↔ t = dep x / (a + b) := by
  -- field_simp; linarith both ways
  sorry

/-- Its landing height is `h - d b/(a+b)`, which lies in the strip `[1 - r, h]` when `d ≥ 0`. -/
theorem wedge_height_mem (x : ℝ × ℝ) (hx : OnOrOut x) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : 0 < a + b) : x.2 - dep x / (a + b) * b ∈ strip x := by
  -- b/(a+b) ∈ [0,1]; h - d·s ∈ [h - d, h] = [1 - r, h]
  sorry

/-- Every height of the strip is hit by some direction of the right angle: the set lit is exactly
the strip (p02 S3d). Witness for `η ∈ [1-r, h]`: `a = η - (1 - r)`, `b = h - η` (sum `d`); when
`d = 0` take `a = 1, b = 0`. -/
theorem wedge_lights_strip (x : ℝ × ℝ) (hx : OnOrOut x) (η : ℝ) (hη : η ∈ strip x) :
    ∃ a b : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ 0 < a + b ∧ x.2 - dep x / (a + b) * b = η := by
  sorry

/-- The Euclidean length of the ray to the surface is `d sqrt(a²+b²)/(a+b) ≥ d / sqrt 2`, with
equality iff `a = b` (the 45 degree ray, landing at height `h - d/2`; `Cell.gap = d / sqrt 2`). -/
theorem wedge_len_ge (d : ℝ) (hd : 0 ≤ d) {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 0 < a + b) :
    d / Real.sqrt 2 ≤ d * Real.sqrt (a ^ 2 + b ^ 2) / (a + b) := by
  -- (a+b)^2 ≤ 2(a^2+b^2) ⇒ (a+b)/sqrt 2 ≤ sqrt(a^2+b^2)
  sorry

/-! ## 4. S3e: the receiving wedge -/

/-- The surface point at height `t` is in x's strip iff x is "higher and farther out":
`r ≥ 1 - t` and `h ≥ t` (p02 S3e). Its two edges: `r = 1 - t` (down arm lands there),
`h = t` (across arm lands there). -/
theorem mem_strip_iff (x : ℝ × ℝ) (t : ℝ) : t ∈ strip x ↔ 1 - t ≤ x.1 ∧ t ≤ x.2 := by
  simp only [strip, Set.mem_Icc]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Restricted to the law region, the places lighting height `t` fill the rectangle
`[1-t, 1] × [t, 1]`, of area `t (1 - t)`: largest at mid-height, zero at A and at the rim
(p02 hypothesis 1; p17 P-R3). -/
theorem receivers_area (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    (volume (Set.Icc (1 - t) 1 ×ˢ Set.Icc t 1 : Set (ℝ × ℝ))).toReal = t * (1 - t) := by
  -- Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, ENNReal.toReal_mul
  sorry

/-- The same weighted by distance from the axis (places spread evenly in space, weight `r`):
`(1 - t) (1 - (1 - t)²) / 2`, largest at `t = 1 - 1/sqrt 3` (p02 hypothesis 1, verified;
p17 P-R3). -/
theorem receivers_weighted (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    (∫ r in (1 - t)..1, r) * (1 - t) = (1 - (1 - t) ^ 2) / 2 * (1 - t) := by
  -- integral_id
  sorry

/-! ## 5. S3g: the 45 degree mirror (p02 S3g; p07 P07-12; p13 S2-d) -/

/-- The unit normal of `r + h = 1` in the half-plane. -/
def nrm : ℝ × ℝ := (1 / Real.sqrt 2, 1 / Real.sqrt 2)

/-- Householder reflection in the surface. -/
def refl (v : ℝ × ℝ) : ℝ × ℝ := v - (2 * (v.1 * nrm.1 + v.2 * nrm.2)) • nrm

/-- It swaps and negates the two components: down `(0,-1)` goes to out `(1,0)`, across `(-1,0)` to
up `(0,1)`. With an azimuthal component `c`, `c` is unchanged (the normal has none). -/
theorem refl_eq (v : ℝ × ℝ) : refl v = (-v.2, -v.1) := by
  -- 2 (v1+v2)/sqrt2 · 1/sqrt2 = v1 + v2; Real.mul_self_sqrt
  sorry

theorem refl_down : refl (0, -1) = (1, 0) := by rw [refl_eq]; norm_num
theorem refl_across : refl (-1, 0) = (0, 1) := by rw [refl_eq]; norm_num

/-- Both arms meet the surface at 45 degrees and are mirror images of each other through the
normal line (p13 S2-d): their inner products with the inward normal are equal. -/
theorem arms_incidence : ((0:ℝ) * (-nrm.1) + (-1) * (-nrm.2)) = ((-1) * (-nrm.1) + (0:ℝ) * (-nrm.2)) := by
  simp [nrm]

/-! ## 6. S3f: receive-back under (R-mirror), repaired wording (p02 S3f, confirmed by exact
back-tracing in p02/verify) -/

/-- (i) A reflected ray leaving the surface point at height `t` (direction `(b, a)` with
`a, b ≥ 0`, the mirror of an arriving `-(a, b)`) passes through `x` iff `x - sAt t` has both
components non-negative and is non-zero, i.e. iff `t` is in x's strip and `x` is off the
surface. -/
theorem reflected_reaches_iff (x : ℝ × ℝ) (t : ℝ) (hx : 0 < dep x) :
    (∃ a b τ : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ 0 < a + b ∧ 0 < τ ∧ x = sAt t + τ • (b, a)) ↔ t ∈ strip x := by
  -- (→) components τ b ≥ 0, τ a ≥ 0 give r ≥ 1 - t, h ≥ t; (←) take b = r - (1-t), a = h - t,
  -- τ = 1; a + b = d > 0.
  sorry

/-- (iii) x's own light comes back to x only from the foot of the perpendicular: if x sends along
`-(a,b)` to the surface point `s` and the mirror ray from `s` passes through `x`, then `a = b` and
`s` is at height `h - d/2`. -/
theorem own_light_only_at_foot (x : ℝ × ℝ) (hx : 0 < dep x) {a b t₁ t₂ : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : 0 < a + b) (ht₁ : 0 < t₁) (ht₂ : 0 < t₂)
    (hsend : (x.1 - t₁ * a) + (x.2 - t₁ * b) = 1)
    (hback : x = (x.1 - t₁ * a, x.2 - t₁ * b) + t₂ • (b, a)) :
    a = b ∧ x.2 - t₁ * b = x.2 - dep x / 2 := by
  -- from hback: t₁ a = t₂ b and t₁ b = t₂ a ⇒ t₁(a² - b²) = t₂(ab - ab)... ⇒ (a - b)(a + b)(t₁ + t₂) = 0
  -- ⇒ a = b; then hsend gives 2 t₁ a = d and the height h - t₁ b = h - d/2.
  sorry

/-- (iv) The arm partners: `x* = (r + d, h - d)` has cast length `d` and its across arm lands where
x's down arm lands (height `1 - r`); `x** = (r - d, h + d)` has cast length `d` and its down arm
lands where x's across arm lands (height `h`). -/
theorem arm_partners (x : ℝ × ℝ) :
    dep (x.1 + dep x, x.2 - dep x) = dep x ∧ (x.2 - dep x) = 1 - x.1 ∧
    dep (x.1 - dep x, x.2 + dep x) = dep x ∧ 1 - (x.1 - dep x) = x.2 := by
  simp only [dep]; refine ⟨by ring, by ring, by ring, by ring⟩

/-! ## 7. The narrow end: homothety about A (p05/verify, N4(c) height dependence, PROVED there) -/

/-- The dilation about A by `k`: `(r, z) ↦ (k r, 1 - k (1 - z))`. -/
def dil (k : ℝ) (x : ℝ × ℝ) : ℝ × ℝ := (k * x.1, 1 - k * (1 - x.2))

/-- It maps the line `r + h = 1` to itself and multiplies the cast length by `k`; directions are
unchanged, so a cast from a dilated place is the dilated cast (as long as nothing reaches the
base). Hence the departure at which a cast at height `h` stops landing whole is `c (1 - h)`. -/
theorem dil_dep (k : ℝ) (x : ℝ × ℝ) : dep (dil k x) = k * dep x := by
  simp only [dep, dil]; ring

end

end Obelisk.J4.Meridian

/-! ## 8. In 3D: every surface point is at least `d / sqrt 2` away (p05 N4(a), distance step,
confirmed by p05/verify). Uses the repository's `Point` and the ADDED `RightAngleLaw.coneSurface`.
`Point`'s own `dist` is the max of the two parts (product metric), so the Euclidean distance is
written out. -/

-- import Obelisk.RightAngleLaw   -- (in a real module this import goes at the top)

namespace Obelisk.J4.SurfaceDistance

open Obelisk Obelisk.RightAngleLaw

/-- Euclidean squared distance in the ambient space. -/
def eucSq (p q : Point) : ℝ := ‖p.1 - q.1‖ ^ 2 + (p.2 - q.2) ^ 2

/-- For a point on or outside the cone with cast length `d = ‖x‖ - (1 - h)` and any point `q` of
the slanted surface: `eucSq p q ≥ d² / 2`. -/
theorem surface_far (p q : Point) (hp : OnOrOutside p) (hq : q ∈ coneSurface) :
    (‖p.1‖ - (1 - p.2)) ^ 2 / 2 ≤ eucSq p q := by
  -- ‖p.1 - q.1‖ ≥ |‖p.1‖ - ‖q.1‖| (norm_sub_norm_le / abs_norm_sub_norm_le), ‖q.1‖ = 1 - q.2;
  -- with u = ‖p.1‖ - ‖q.1‖, v = p.2 - q.2: u + v = ‖p.1‖ - (1 - p.2) = d; u² + v² ≥ (u+v)²/2.
  sorry

end Obelisk.J4.SurfaceDistance
