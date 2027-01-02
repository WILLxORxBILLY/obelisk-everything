# p02-cast-geometry: the cast geometry (S3, R13, R14)

Agent-written, 2026-11-11. Unfiled exploratory work in a scratch folder. Nothing here is the
owner's ruling; the only owner words used are W1 (and, for the open question on landing on
"nothing", the sentence quoted in brief rule 8). Every number below comes from
`cast_checks.py` (output `cast_checks.out`) or `edge_cases.py` (output `edge_cases.out`) in this
folder, run with
`cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python cast_checks.py`
(about 3.5 minutes) and the same for `edge_cases.py` (seconds).

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| S3a landing points | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Down arm lands at (r, 1-r, θ) iff r ≤ 1; across arm lands at (1-h, h, θ) iff 0 ≤ h ≤ 1 (place on or outside the cone). |
| S3b equal lengths d | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | When both land, both arms have length d = r + h − 1; each arm that lands has length d by itself. |
| S3c only at 45° | HOLDS | [PROVED] [COMPUTED] | For a cone of half-angle a (apex fixed), down length = cot(a) × across length for every outside point; equal for some strictly outside point iff a = 45°. |
| S3d lit strip | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | If the place sends along every ray inside its right angle (in its own half-plane), the rays land exactly on the surface segment between heights 1 − r and h, direction θ; with only the two arms, the "strip" is the segment between the two landing points. |
| S3e 90° receiving wedge | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | A surface point s = (ρ, 1−ρ, θ), ρ > 0, is lit by exactly the places with r ≥ ρ, h ≥ 1−ρ in its half-plane: a closed quarter-plane with corner s. Under the two-arms-only reading it is lit only by the two edges of that quarter-plane. |
| S3f receives back from its strip | HOLDS UNDER STATED CONDITIONS (repaired wording) | [PROVED] [COMPUTED] | Under mirror reflection, the surface points from which reflected light can reach x are exactly x's strip; but the light x receives there is mostly other places' light (from the "swapped" line), and x's own light returns only from one point, the foot of the perpendicular, at height h − d/2. |
| S3g swap on reflection | HOLDS | [PROVED] [COMPUTED] | The 45° mirror sends down → out, across → up, and in general swaps the radial and vertical components: (−sinψ, −cosψ) → (cosψ, sinψ); the azimuthal part is unchanged. Not defined at A (no tangent plane). |
| R14 same-direction overlap | HOLDS UNDER STATED CONDITIONS | [PROVED] [COMPUTED] | Two strips meet only if the places have the same θ, with one exception: two places at height exactly 1 share the single point A whatever their θ. Same θ: they meet iff max(1−r₁, 1−r₂) ≤ min(h₁, h₂). Rests on the cast being confined to the place's own half-plane. |
| R13 bridge | HOLDS (identity); HOLDS UNDER STATED CONDITIONS (with σ as a square root) | [PROVED] [COMPUTED] | r² − (1−h)² = d(d + 2(1−h)) for all real r, h; with σ = √(r² − (1−h)²) as in the Lean, σ² = d(d + 2(1−h)) iff r ≥ |1 − h|. d is the cast length only where the arms land. |
| Lean status | see the table in "What rests on what" | [SOURCE: repository Lean files read in full; build not rerun] | Landing points, landing conditions, equal lengths = `Place.departure`, d ≤ h, and R13 are in Lean under agent-added readings; 45° uniqueness, the strip, the receiving wedge, reflection, receive-back and R14 are not. |

## Exact statements

**Common setting and readings (agent's, adopt nothing).** Cylindrical coordinates (r, h, θ),
r ≥ 0. The slanted surface Σ = {(r, h, θ): r = 1 − h, 0 ≤ h ≤ 1}, apex A (h = 1) and rim
(h = 0) included. A place x = (r, h, θ) is on or outside the cone when r ≥ 1 − h; write
d = r + h − 1 ≥ 0 (the Lean's `Place.departure`). The meridian half-plane of x is
Π_θ = {(r', h', θ)}; points in it are written (r', h'). W1 is read as:

- (R-down) the arm "straight down" is the vertical ray {(r, h − t, θ): t ≥ 0};
- (R-across) the arm "straight across" is the horizontal segment from x toward the axis inside
  Π_θ, {(r − t, h, θ): 0 ≤ t ≤ r};
- (R-land) an arm "reaches the cone" if it meets Σ;
- (R-wedge, only for the strip) the place casts along every ray from x in Π_θ whose direction
  lies inside the right angle between the two arms: v_ψ = (−sin ψ, −cos ψ), 0 ≤ ψ ≤ π/2 (ψ = 0
  is down, ψ = π/2 is across);
- (R-mirror, only for reflection) a ray meeting Σ at a point other than A leaves it by specular
  reflection in the tangent plane of Σ.

Remark on (R-across). W1's "90 degree angle" alone does not single out the radial direction: every
horizontal direction is at 90° to the vertical. The radial direction is singled out by any of: (i)
the right angle lies in one vertical plane through the axis; (ii) the across arm is the shortest
horizontal segment from x to Σ (proof in P1); (iii) it is the only horizontal direction whose arm
has length d, so it is the only one for which S3b holds.

**S3a (landing).** Let x be on or outside the cone. The down arm meets Σ iff r ≤ 1, and then at
the single point (r, 1 − r, θ). The across arm meets Σ iff 0 ≤ h ≤ 1, and then at the single
point (1 − h, h, θ) (which is A when h = 1).

**S3b (lengths).** Whenever the down arm lands, its length is d; whenever the across arm lands,
its length is d. Hence when both land (r ≤ 1, 0 ≤ h ≤ 1), they are equal, both d, and d ≤ h.

**S3c (45° only).** Replace Σ by Σ_k = {r = k(1 − h), 0 ≤ h ≤ 1}, k = tan a > 0 (apex kept at
height 1). For a point on or outside Σ_k whose two arms land, L_down = (1/k) L_across. Hence the
arms are equal at one strictly outside point iff they are equal at all of them iff k = 1 (a = 45°).
On the surface both lengths are 0 for every k.

**S3d (strip).** Under (R-wedge), for x on or outside with r ≤ 1 and 0 ≤ h ≤ 1, every ray
v_ψ meets Σ exactly once, at height η(ψ) = h − d/(1 + tan ψ) (η(π/2) = h), after length
t(ψ) = d/(sin ψ + cos ψ). η is continuous and strictly increasing (if d > 0) from 1 − r to h, so
the set lit is the segment S(x) = {(1 − η, η, θ): 1 − r ≤ η ≤ h}: height extent d, slant length
√2·d. Every point s of S(x) satisfies (r − r_s) + (h − h_s) = d. The shortest ray is ψ = 45°, of
length d/√2, landing at height h − d/2 (the foot of the perpendicular from x to Σ). Under the
two-arms-only reading, S(x) is defined as the same segment (the part of Σ between the two landing
points) but only its endpoints receive anything.

**S3e (receiving wedge).** Let s = (ρ, 1 − ρ, θ_s) ∈ Σ with 0 < ρ ≤ 1. Under (R-wedge), x lights
s (s ∈ S(x)) iff θ_x = θ_s, r_x ≥ ρ and h_x ≥ 1 − ρ: the closed quarter-plane Q(s) in Π_{θ_s}
with corner s, bounded by the vertical ray up from s and the horizontal ray outward from s
("everything higher and farther out"). Q(s) lies on or outside the cone, touching Σ only at s.
The vertical edge is exactly the set of places whose down arm lands at s; the horizontal edge is
exactly the set whose across arm lands at s. Restricted to places whose arms both land
(r ≤ 1, h ≤ 1), Q(s) is the rectangle [ρ, 1] × [1 − ρ, 1], of area ρ(1 − ρ). At s = A (ρ = 0),
the senders are all places at height exactly 1, in every direction θ.

**S3g (swap).** At s ∈ Σ \ {A}, the unit normal is n = (e_r + e_z)/√2. For an incoming direction
v = a·e_r + b·e_z + c·e_θ, the reflected direction is R v = −b·e_r − a·e_z + c·e_θ. In
particular down (−e_z) → out (e_r); across (−e_r) → up (e_z); v_ψ → (cos ψ, sin ψ) in Π_θ.

**S3f (receiving back), repaired.** Under (R-wedge) and (R-mirror), let x be on or outside with
r ≤ 1, 0 ≤ h ≤ 1. (i) A reflected ray leaving s ∈ Σ \ {A} can pass through x iff s ∈ S(x).
(ii) For s ∈ S(x) with x − s = (Δr, Δh), the reflected rays from s that reach x are exactly the
reflections of rays cast by places on the swapped line {s + τ(Δh, Δr): τ > 0}, which lies in Q(s).
(iii) x receives its own light back at exactly one surface point, the foot at height h − d/2
(Δr = Δh = d/2). (iv) Arm partners: the down arm of x and the across arm of x* = (r + d, h − d)
land at the same point (r, 1 − r) with the same length d, and its reflection runs up through x;
symmetrically the across arm of x and the down arm of x** = (r − d, h + d) land together at
(1 − h, h). x* has height 1 − r ∈ [0, 1]; x** has height h + d, which exceeds 1 when h + d > 1.
Under the two-arms-only reading, x receives reflected light only at its two landing points: at
(r, 1 − r) the reflections of the across arms of all places on the horizontal line outward from
that point, at (1 − h, h) the reflections of the down arms of all places directly above that point;
never its own light unless d = 0.

**R14 (overlap).** Under (R-down), (R-across) and, if used, (R-wedge), with S(x) as above:
for θ₁ ≠ θ₂ (mod 2π), S(x₁) ∩ S(x₂) ⊆ {A}, and A ∈ S(x₁) ∩ S(x₂) iff h₁ = h₂ = 1. For θ₁ = θ₂,
S(x₁) ∩ S(x₂) is the set of surface points at heights [max(1 − r₁, 1 − r₂), min(h₁, h₂)], nonempty
iff max(1 − r₁, 1 − r₂) ≤ min(h₁, h₂). The reflected traffic of S3f stays in the same half-plane
too, so in this geometry nothing passes between directions except through A.

**R13 (bridge).** For all real r, h, with D = 1 − h and d = r − D = r + h − 1:
r² − D² = d(d + 2D) = (r − D)(r + D). With σ := √(r² − D²) read as the real square root clamped
at 0 (as Lean's `Real.sqrt`), σ² = d(d + 2D) iff r ≥ |D|. For a place with both arms landing,
d is the common arm length, so σ² = d(d + 2D) ties the arm length to the Lean's `sep`. Also
tan(α/2) = d/σ with α = arccos(D/r) (the Lean's `halfWidth`) for 0 ≤ D < r.

## Proofs and computations

**P1 (S3a, S3b).** [PROVED] Down arm: a point (r, h − t, θ), t ≥ 0, is on Σ iff r = 1 − (h − t)
and 0 ≤ h − t ≤ 1, i.e. t = r + h − 1 = d and 0 ≤ 1 − r ≤ 1. Since x is on or outside, t = d ≥ 0
is admissible; 1 − r ≤ 1 holds as r ≥ 0; so the arm lands iff r ≤ 1, at (r, 1 − r, θ), length d,
and the solution t is unique. Across arm: (r − t, h, θ), 0 ≤ t ≤ r, is on Σ iff r − t = 1 − h and
0 ≤ h ≤ 1, i.e. t = d, which needs 0 ≤ d ≤ r: d ≥ 0 holds, d ≤ r iff h ≤ 1. So it lands iff
0 ≤ h ≤ 1, uniquely at (1 − h, h, θ), length d. Under both, d ≤ h because d = h − (1 − r) and
1 − r ≥ 0. Remark (ii): at height h ≤ 1 the section of Σ is the circle of radius ρ₀ = 1 − h; for
x at horizontal distance r ≥ ρ₀ from its centre, the nearest point of the closed disc is the
radial one at distance r − ρ₀ = d, and a horizontal ray at angle φ ≠ 0 from the inward radial
direction meets the circle (iff r sin φ ≤ ρ₀) at distance r cos φ − √(ρ₀² − r² sin² φ) > r − ρ₀
when r > ρ₀ (the nearest point of a disc is unique). [COMPUTED] `cast_checks.py` §1: 4416 grid
places on or outside the cone (r ∈ [0, 1.6], h ∈ [−0.3, 1.3], step 0.02), both arms cast by
marching and bisection against Σ: zero disagreements with "down lands iff r ≤ 1, across lands iff
0 ≤ h ≤ 1"; landing points within 2.2e−16 and lengths within 4.4e−16 of the closed forms.

**P2 (S3c).** [PROVED] On Σ_k, the down arm from (r, h) lands where r = k(1 − h'), so
L_down = h − h' = h − 1 + r/k; the across arm lands at r' = k(1 − h), L_across = r − k(1 − h).
Then L_down = (r − k(1 − h))/k = L_across / k. For a strictly outside point L_across > 0, so
L_down = L_across iff k = 1. [COMPUTED] §2: for half-angles 20°, 30°, 40°, 44°, 45°, 46°, 50°, 60°,
70° (110 to 267 random outside points each, lengths found by bisection), the ratio down/across
equals cot a to 9 digits at every point; the difference is 1.1e−16 at 45° and at least 1.7e−2 at
44° and 46°.

**P3 (S3d).** [PROVED] Along v_ψ the sum r + h decreases at rate sin ψ + cos ψ ≥ 1, from
1 + d to 1, so the ray meets the slant line r + h = 1 exactly once, at t(ψ) = d/(sin ψ + cos ψ),
height η(ψ) = h − t cos ψ = h − d/(1 + tan ψ). η is continuous on [0, π/2] (value h at π/2),
strictly increasing when d > 0, η(0) = h − d = 1 − r. Since 1 − r ≥ 0 and h ≤ 1, every hit lies
on Σ (0 ≤ η ≤ 1, radius 1 − η ≥ 0). So the lit set is S(x), height extent d, slant length √2·d.
For s ∈ S(x): r − r_s + h − h_s = (r + h) − 1 = d. sin ψ + cos ψ = √2 sin(ψ + π/4) is maximal at
ψ = π/4, so the shortest ray is d/√2 (the Lean's `Cell.gap = d/√2` in `ConeDynamics.lean`
line 164), landing at h − d/2. [COMPUTED] §3: 200 random places, 721 rays each: endpoints within
1.1e−16 of 1 − r and h, no monotonicity failure, largest gap between consecutive hits 2.2e−3·d
(the hits fill the segment), ray lengths within 3.3e−16 of d/(sin ψ + cos ψ), shortest at 45° with
length d/√2.

**P4 (S3e).** [PROVED] By P3, s ∈ S(x) iff θ_x = θ_s (strips lie in Π_{θ_x}; Σ meets Π_θ ∩ Π_θ'
for θ ≠ θ' only on the axis, at A, excluded by ρ > 0) and 1 − r_x ≤ 1 − ρ ≤ h_x, i.e. r_x ≥ ρ and
h_x ≥ 1 − ρ. In Q(s), r + h ≥ ρ + (1 − ρ) = 1 with equality only at s. By P1, the down arm of x
lands at s iff r_x = ρ (and h_x ≥ 1 − ρ), the across arm iff h_x = 1 − ρ (and r_x ≥ ρ): the two
edges. Area of [ρ, 1] × [1 − ρ, 1] is (1 − ρ)·ρ. [COMPUTED] §4: 12 random surface points × a grid of
places (step 0.05, r up to 1.55): 5230 pairs, each place's 181 rays cast by brute force; zero
disagreements with "r_x ≥ ρ and h_x ≥ 1 − ρ" (pairs within 0.006 of an edge skipped).
`edge_cases.py`: grid areas 0.0495, 0.1895, 0.2520, 0.1895, 0.0494 against ρ(1 − ρ) = 0.0475,
0.1875, 0.25, 0.1875, 0.0475 for ρ = 0.05 … 0.95 (difference is the grid's edge counting).

**P5 (S3g).** [PROVED] In Cartesian form Σ is F = √(x² + y²) + z − 1 = 0, ∇F = e_r + e_z ≠ 0
away from the axis, so n = (e_r + e_z)/√2. R v = v − 2(v·n)n with v·n = (a + b)/√2 gives
R v = v − (a + b)(e_r + e_z) = −b e_r − a e_z + c e_θ. At A, ∇F does not exist (the cone has a
point there), so (R-mirror) gives no rule at A. [COMPUTED] §5: 500 random surface points, normal
taken by numerical gradient of F in 3D: maximum error of down → out, across → up and
(sin, cos) → (cos, sin) is 4.6e−10 (finite-difference size), out-of-meridian component of a
reflected meridian ray at most 2.6e−10.

**P6 (S3f).** [PROVED] By P4 the rays arriving at s ∈ Σ \ {A} come from senders in Q(s), so their
directions are v = −(a, b)/|(a, b)| with a, b ≥ 0 (pointing down and in), and by P5 they leave in
directions (b, a)/|(a, b)|, pointing up and out. A ray leaving s in direction u passes through x
iff x − s is a positive multiple of u; hence (i) x can be reached from s iff x − s has both
components ≥ 0 (and is nonzero), i.e. x ∈ Q(s), i.e. s ∈ S(x) by P4. (ii) If x − s = (Δr, Δh),
the leaving direction must be ∝ (Δr, Δh), so the incoming direction is ∝ −(Δh, Δr), and the sender
lies on {s + τ(Δh, Δr): τ > 0} ⊂ Q(s). (iii) The sender is x itself iff (Δh, Δr) ∝ (Δr, Δh), i.e.
Δr = Δh; with Δr + Δh = d (P3) that is Δr = Δh = d/2, the foot. (iv) x* = (r + d, h − d) has
d(x*) = 2r + h − 1 + 1 − r − 1 = d, height h − d = 1 − r, so by P1 its across arm lands at
(1 − (1 − r), 1 − r) = (r, 1 − r), the landing point of x's down arm; by P5 its reflection goes up
(e_z) through x. Likewise x** = (r − d, h + d) = (1 − h, h + d) has d(x**) = d and its down arm
lands at (1 − h, h). Two-arms-only: at a landing point only the two directions down and across
arrive, leaving out and up; the up ray through x leaves (r, 1 − r) and is fed by across arms from
the horizontal line outward; the out ray through x leaves (1 − h, h) and is fed by down arms from
the vertical line above. (i)'s condition also needs at least one place on the swapped line within
the domain; for s ≠ A and h_s < 1 there are such points arbitrarily close to s. [COMPUTED] §6:
2460 sender places (grid step 0.025, r ≤ 2, 0 ≤ h ≤ 1), 91 rays each, 147480 reflected rays. For
five test places, the reflected rays passing within 0.004 of x leave Σ at heights exactly
spanning the strip [1 − r, h] (error 1.1e−16 at the ends); the sender of each such ray lies on the
swapped line to within sine 0.022 (the 0.004 tolerance of "passing through x"); the only rays
carrying x's own light back leave from height h − d/2. For 1000 random places, the partner
landings for x* and x** coincide with x's to 3.1e−16.

**P7 (R14).** [PROVED] S(x) ⊂ Π_{θ_x}. Two distinct half-planes through the axis meet only on the
axis; Σ meets the axis only at A = (0, 1). So for θ₁ ≠ θ₂ the strips can share only A, and
A ∈ S(x) iff its height 1 lies in [1 − r, h], i.e. h = 1. Same θ: both are height intervals
[1 − rᵢ, hᵢ] on one generator, whose intersection is [max(1 − rᵢ), min(hᵢ)]. By P6 every
reflected exchange at s also stays inside Π_{θ_s}. [COMPUTED] §7: 400 random pairs with different
θ, strips sampled in 3D: below height 1 the minimum distance between the two strips was always
positive (smallest ratio of distance to 1 − higher height 0.083); 56 pairs with both places at
height 1 shared exactly A; 2000 same-θ pairs: zero disagreements with the interval criterion.

**P8 (R13).** [PROVED] (r − D)(r + D) = r² − D², and r + D = (r − D) + 2D = d + 2D. The clamped
root gives σ² = max(r² − D², 0), equal to d(d + 2D) iff r² ≥ D², i.e. r ≥ |D|. With D ≥ 0 this is
"on or outside" (r ≥ 1 − h). For 0 ≤ D < r put α = arccos(D/r): r cos α = D, r sin α = σ, and
tan(α/2) = (1 − cos α)/sin α = (r − D)/σ = d/σ. Reading: in the (r, D) plane with A at the origin,
d = r − D and d + 2D = r + D are the two "light-cone" coordinates of the form r² − D², so σ² is
their product; note that in that plane the null lines are the lines parallel and perpendicular to
the surface, while the two arms (vertical and horizontal) are at 45° to them [INFERENCE: a reading,
not a claim of the model]. [COMPUTED] §8: 200000 random (r, h) including inside and out of range:
polynomial residual ≤ 1.3e−15; clamped σ² = d(d + 2D) on 100% of points with r² ≥ D² and on 0% of
the others; tan(α/2) = d/σ to relative 9.8e−14 on 74975 points.

**P9 (edge cases: arms that do not land; enumerated, not legislated).** [PROVED] from P1 and
[COMPUTED] (`cast_checks.py` §1, `edge_cases.py`). The owner has left open whether a cast may land
on "nothing" (brief rule 8); below each case is listed with what four candidate conventions would
imply. The conventions: **(N) nothing** (an arm or ray that misses Σ delivers nothing; the rest of
the cast stands); **(E) extend** (a virtual landing on the continuation of the slant line r + h = 1
beyond Σ, which lies off the fixed cone); **(C) clamp** (a missing ray is reassigned to the nearest
end of Σ, rim or apex, which breaks "straight down/across"); **(L) law-only** (a place whose two
arms do not both land casts nothing at all: the Lean's `Law` read as a requirement, which the Lean
explicitly does not do).

| case | down | across | (N) lit heights | (E) | (C) | (L) |
|---|---|---|---|---|---|---|
| r ≤ 1, 0 ≤ h ≤ 1 (example 0.7, 0.6) | lands at 1 − r | lands at h | [1−r, h] | same | same | same |
| r > 1, 0 ≤ h ≤ 1 (1.4, 0.5) | misses: passes outside the rim, meets h = 0 at radius r > 1 | lands at h | [0, h]: the strip is cut at the rim; 57% of wedge rays land | [1−r, h], 1 − r < 0 below the base | [0, h], the down arm's share piled on the rim | nothing |
| r > 1, h = 0 (1.3, 0) | misses | lands on the rim, length r − 1 | the rim point only | [1−r, 0] | rim | nothing |
| h > 1, r ≤ 1 (0.5, 1.2) | lands at 1 − r, length d | misses: passes over A | [1−r, 1]: reaches A; 76% land | [1−r, h], above A off the cone | [1−r, 1], across share piled on A | nothing |
| h = 1, 0 < r ≤ 1 (0.6, 1) | lands at 1 − r | lands at A | [1−r, 1] | same | same | same |
| r > 1, h > 1 (1.3, 1.2) | misses | misses | [0, 1] by middle wedge rays only (75% land); neither arm lands | [1−r, h] | [0, 1] | nothing |
| h < 0, any r (1.5, −0.2) | misses | misses | nothing at all | [1−r, h], entirely below the base | rim | nothing |
| on the axis above A (0, h > 1) | lands on A, length h − 1 | no direction (r = 0) | A only | [1, h] | A | nothing |
| on the surface (d = 0) | length 0, at x | length 0, at x | the point x | same | same | same |

Consequences. (1) Arm equality: under (N) and (C) the two arms are no longer both length d when
one misses (one has no landing, or a landing not reached straight); (E) keeps both lengths d but
the landing is off the cone. (2) Receiving wedge: under (N), (E) and (C), places with r > 1 still
light s through their across arm and middle rays, so the senders of s are Q(s) ∩ {h ≤ 1},
unbounded outward; if places are allowed out to r ≤ R, its area is ρ(R − ρ) (`edge_cases.py`:
0.7540 against ρ(2 − ρ) = 0.75 at ρ = 0.5, R = 2), which grows toward the rim. Under (L) it is the
rectangle of area ρ(1 − ρ), largest at mid-height and vanishing at A and at the rim. So the choice
of convention decides whether the material end receives from everything far out or from almost
nothing. (3) R14: under (N) a place with h > 1 and r ≤ 1 lights A, so it joins the apex exception
(it shares A with every such place and every place at height 1, whatever θ); under (L) the apex is
shared only by places at height exactly 1 with r ≤ 1. (4) Under (C) the rim and apex receive point
masses, which would single out those two circles/points. (5) Places with r > 1 at height 0 ≤ h ≤ 1
satisfy d > h, so the bound d ≤ h (Lean `law_bound`) holds exactly under (L) and fails otherwise.
No convention is preferred here.

## Testable hypotheses

All are geometric consequences, so they test an implementation of the cast against these readings
rather than the world; each can be tested in a synthetic world.

1. **Receiving profile.** Measure, in a simulation with places spread uniformly over the outside
   region with both arms landing (r ≤ 1, 0 ≤ h ≤ 1), and every place casting along its whole right
   angle with no loss, the number of places lighting each surface point. Predicted: with places
   uniform in (r, h) within each direction, proportional to ρ(1 − ρ) (h(1 − h) in height), largest
   at mid-height; with places uniform in space (weight r dr dh), proportional to
   ∫ from 1−ρ to 1 dh ∫ from ρ to 1 r dr = ρ(1 − ρ²)/2 [PROVED by this integral; not computed],
   largest at ρ = 1/√3 (height ≈ 0.42); zero at A and at the rim in both. Refuted by a
   different profile (then the implementation or a reading differs). Under convention (N) with
   places out to radius R, predicted ρ(R − ρ) instead, largest toward the rim. Synthetic: yes.
2. **No cross-direction coupling.** In a simulation with casting plus mirror reflection, measure
   the transfer matrix between places. Predicted: entries between places of different θ are zero,
   except via A for places at height 1 (and, under (N), above 1). Refuted by any nonzero
   off-direction entry; that would mean the cast has azimuthal width (a reading not taken here).
   Synthetic: yes.
3. **Own light returns only at the foot.** Measure where a single place's own reflected light
   reaches it. Predicted: only from height h − d/2; under the two-arms-only reading never (for
   d > 0). Refuted by own-return from any other height. Synthetic: yes.
4. **Arm partners.** On a square lattice aligned with the cone (spacing 1/n, so d is a multiple of
   1/n), measure which pairs of places land arms on the same surface point. Predicted: x and
   x* = (r + d, h − d) for the down arm of x, x and x** = (r − d, h + d) for its across arm, both
   with the same d; x* is on the lattice whenever x is. Refuted by a mismatch. Synthetic: yes.
5. **45° fingerprint.** In a synthetic world where the cone's half-angle is a free parameter (a
   counterfactual only; the model's cone is fixed), measured down/across arm ratio = cot a at every
   place. Refuted by any place-dependence of the ratio. Synthetic: yes (as a check of an
   implementation, not of the model).

## What rests on what

- Everything rests on W1 [OWNER] ("there is only the law that the points in expressionspace are
  cones which must cast a 90 degree angle straight down and straight across to reach two points on
  the cone") plus the fixed cone r = 1 − h (brief rule 8), plus the readings (R-down), (R-across),
  (R-land). S3d, S3e and R14's statement for interior points need (R-wedge); S3f and S3g need
  (R-mirror). Mirror reflection is not in the owner's words quoted in the brief; W6 says only
  "getting some reflected projection back" [OWNER], so specular reflection is one reading of it.
- S3b depends on S3a; S3c is independent of the rest; S3e depends on S3d; S3f depends on S3d, S3e,
  S3g; R14 depends on S3d (and S3f for reflected traffic); R13 is pure algebra and depends on S3b
  only for calling d "the cast length". R14 bears on W7 only under the reading "sharing = lighting
  the same surface"; the owner's "the same space" may be wider.
- The edge-case table depends on the open question the owner left open; nothing here settles it.

**What is already in Lean** [SOURCE: repository files `theory/proofs/lean/Obelisk/RightAngleLaw.lean`
and `WedgeLorentz.lean`, read in full by me; neither contains `sorry`; the RightAngleLaw build
(exit 0, axioms only propext, Classical.choice, Quot.sound) is recorded in
`records/runs/20261110-inventory/right-angle-RESULTS.md` lines 129–152; I did not rebuild (brief
rule 1)]. Both modules are outside the build root (built by `theory/proofs/reproduce.sh` lines
198–201 and 226–229).

| fact | in Lean? | where | under which agent-added readings |
|---|---|---|---|
| down lands at (r, 1 − r), unique | yes | `RightAngleLaw` `downPt` l.121, `downPt_mem` l.243, `downPt_unique` l.251, `downPt_eq` l.292 | `coneSurface` (slanted surface with apex and rim, l.92); `downRay` vertical ray, point included (l.99); `Law` a predicate only (l.114); `Point` = ℝ² × ℝ, θ implicit as the direction of the horizontal vector |
| across lands at (1 − h, h), own side, unique | yes | `acrossPt` l.125, `acrossPt_mem` l.257, `acrossPt_unique` l.272, `acrossPt_dir` l.285 | `acrossRay` = segment from p to the axis, stopping there (l.103); 0/0 = 0 at the axis |
| landing conditions | yes | `dropMeets_iff` l.135 (r ≤ 1 and on/over the surface below; includes h > 1), `acrossMeets_iff` l.148 (0 ≤ h ≤ 1 and on/outside), `law_iff` l.171, `law_height_zero/one` l.217/225, `law_on_axis` l.233, `not_law_of_one_lt` l.372 | same; `law_iff_cylinder` l.181 names the cylinder, which the owner has since removed from the model (W-092: "No cylinder. No need for it"); as mathematics it is just the set r ≤ 1, 0 ≤ h ≤ 1 |
| equal lengths = d = `Place.departure`; d ≤ h | yes | `arms_equal` l.312, `dist_arms_equal` l.323 (product metric = max; fine because each arm is axis-parallel), `arm_eq_departure` l.343, `law_bound` l.353 | lengths proved only under `Law` (both land); the single-arm statement (each landing arm has length d alone) is `downArm` l.295 unconditionally, and for across only under `Law` |
| equality only at 45° | no | — | the Lean cone is fixed (`coneRadius h = 1 − h`, `Geometry.lean` l.48) |
| lit strip, shortest ray d/√2 | strip no; d/√2 appears as `Cell.gap` | `ConeDynamics.lean` l.164 `gap_mul_sqrt_two` | not connected to the cast in Lean |
| 90° receiving wedge | no | — | caution: `Wedges.lean` `wedge p` (l.177) and `WedgeLorentz` are a different object, a horizontal angular wedge of half-width α = arccos((1 − h)/r) around p's direction; under that object places in different directions do overlap, so it must not be cited for S3e or R14 |
| mirror reflection, swap, receive-back, arm partners | no | — | — |
| R14 | no | — | — |
| R13 | yes, for 0 ≤ D ≤ r | `WedgeLorentz` `sep_sq_eq_departure` l.373, `place_sep_sq` l.400 (`Place.Outside`), `tan_half_halfWidth` l.378, `place_tan_half` l.410 | `depthA`, `sep` ADDED (l.98, l.104), kept "as quantities only: no meaning and no constraint" (ledger `dec-20261110-measures-from-a-kept-no-meaning`). The link "d is the arm length" is a separate Lean theorem (`arm_eq_departure`); no single Lean theorem states R13 for the cast, though it is the composition of the two |

## Not done

- No Lean was written or built (brief rule 1). The facts marked "no" above are proved here on
  paper and checked numerically only.
- The 3D reading of "the points in expressionspace are cones" (each place casting a full solid
  90° cone of rays around the 45° bisector, with azimuthal width) was not worked out. It would
  break R14 (neighbouring directions would overlap) and change the strip into a 2D patch. The Lean
  also leaves it unencoded; the brief lists "a place's cone has an inside" as withdrawn, and I did
  not test whether this reading collides with that.
- Reflection at A (no tangent plane) and at the rim (a crease with the base disc if the base is
  counted as surface) is left without a rule; only enumerated.
- Places inside the cone (r < 1 − h) were not treated: they are factspace, not places that cast.
- Intensities, attenuation, smearing (S6) and the conservation rule (S2) were not used; every
  statement here is about which surface points are reached, not how much arrives.
- The numerical receive-back check (§6) uses a tolerance of 0.004 for "passes through x", so its
  sender-line agreement is only to sine 0.022; the exact statement rests on the proof P6.
