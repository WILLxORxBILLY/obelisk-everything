# Review of the cylinder investigation (tracker #225, second continuation)

Independent refuter (starscream), 2026-11-14. Agent-written. Reviewed commit `ba0fbf2e` on branch
`claude/stokes-hermitian-cone-c382c2` (working tree clean at the start of the review). Files:
[CYLINDER-AND-FOLD.md](CYLINDER-AND-FOLD.md), `verify_cylinder.py`, `vb_cylinder.py`,
`pic-cylinder.svg`, and the second-continuation section of `brief.md`.

## Verdict: pass with changes

The formulas, the numbers and the constructions are right. I recomputed every one of them by my
own routes and they agree: the volumes, the three maps (Archimedes' map A, the inside-out map A′,
the column-to-spoke map A″), the faces table and its two area factors, the laying table, the
densities, the cutting lines, the encoding remark, and the ratio in 8(c). The column-to-spoke
construction of statement 6 holds up. It keeps volume, is continuous on the whole cylinder, and
puts the interface on the dome the right way round. That is the real result here.

Four sentences say more than the statements prove: the uniqueness in 3(a), the "Yes" for a
continuous construction with a level cone, the plain-words reason ("every volume-keeping map …
onto the centre line"), and the headline "cannot be parts of one construction". Each one needs a
missing hypothesis put back, or narrower wording. None of them overturns a computation, so this
is not a hold.

## Findings, by severity

### 1. Major: statement 3(a), "exactly two" depth-keeping maps, is false as stated. A continuity hypothesis is missing.

*Place:* statement 3(a); the plain words, way 1 and way 2.

*What is wrong:* the listed hypotheses are: keep depth, keep volume, one-to-one, commute with turns
and mirrors. They do not force ρ to be smooth or monotone, and they do not force the same choice
at every depth. The proof step "ρ dρ = ± r dr" assumes both.

*Counterexamples (each meets every listed hypothesis):*
- (i) A at depths D < 1/2 and A′ at depths D ≥ 1/2. Each level is an area-keeping bijection of
  the annulus onto the half ball's disc at that depth that commutes with turns and mirrors. So the
  map keeps depth, keeps volume and is one-to-one.
- (ii) At every depth, swap two bands of the same area, for example r² − D² ∈ (0.1, 0.2) with
  r² − D² ∈ (0.3, 0.4), and keep A elsewhere.
- (iii) A followed by a half turn applied only on the band r² − D² < 0.2. Mirrors still commute,
  because a half turn commutes with every mirror through the axis.

There are infinitely many such maps.

*Fix:* add "continuous on the outside". With that added the proof goes through: a continuous
injection is monotone in r, the choice of sign cannot jump in D because ρ at the wall is either
√(1 − D²) or 0, and the half turn is constant. Also note that the twist allowed without mirrors
may depend on D as well as on r.

### 2. Major: for the level laying, the straight-line construction in 6(c) is torn at the bottom rim and crushes the whole wall. The section 3 row "with a level cone laid level as well: Yes" is not supported.

*Place:* statement 6(c) ("part of the wall is crushed along with the top face"); section 3,
row 5; the plain words, "What is not fixed".

*Evidence (my own computation; the cutting volume uses the owner's polygon formula and my own
root finding):* for the level laying, cos α = 1 − 3q² + 2q³, the cutting lines start on the wall
from q ≈ 0.583. Their start then runs all the way down the wall as q → 1:

| q | line's start on the wall (depth) | line's length | its image: a spoke at height z, of radius |
|---|---|---|---|
| 0.9 | 0.710 | 0.214 | z = 0.028, radius 0.9996 |
| 0.99 | 0.970 | 0.022 | z = 0.0003, radius 1.0 |
| 0.999 | 0.997 | 0.0022 | z = 3e-6, radius 1.0 |

So the whole wall, not part of it, goes to the centre line. A segment lying within 0.003 of the
bottom rim is spread over a full radius of the flat face. The map is not continuous at the bottom
rim: the bottom rim circle becomes the whole flat face. The reason is that the level laying
leaves only about 3πε² of volume beyond the line at q = 1 − ε, which forces the line into the
corner. For comparison, the even laying's lines end on the top face (start ≤ 0.9994), and its
limiting line is the wall itself, so that construction stays continuous.

I believe a continuous map for the level laying probably exists, with curved lines that hug the
wall, but the report does not show one.

*Fix:*
- In 6(c), say that the level laying's lines sweep the whole wall and that the construction is
  torn at the bottom rim.
- In section 3, change row 5 to "volume-keeping: yes; continuous: not shown".
- Adjust "What is not fixed" to match.
- Add a continuity test to CY-05: the line's length should not go to zero while its spoke stays
  long.

### 3. Major: the plain-words reason, and the picture's bottom caption, drop the turn-symmetry hypothesis.

*Place:* plain words, "The reason behind it is a fact about shape … every volume-keeping map of
the outside onto a half ball has to crush part of the outside's surface onto the centre line, or
tear. Which part is the only choice there is."; the bottom caption of the picture ("part of its
surface is always crushed onto the centre line").

*What is wrong:* "onto the centre line" follows only for maps that commute with turns (the
consequence paragraph of statement 2 rightly assumes this). Without that assumption it is false.

*Counterexample:* take A and compose it with the time-one flow of the field v = e_y × ∇ψ, where
ψ = z(1 − x² − y² − z²) and the half ball stands on z = 0. This field has no divergence and is
tangent to both the dome and the flat face. Its flow is a volume-keeping homeomorphism of the
closed half ball. On the axis, v_x = 1 − 3z² ≠ 0, so the flow moves the centre line onto a curved
arc. The composite keeps volume, is continuous on the closed outside, is one-to-one inside and
fills the half ball. It crushes the interface onto that arc, not onto the centre line.

The fact about shape that does hold without symmetry is this: the outside's interior is an open
solid torus (an open triangle in the (r, D) half-plane turned about an axis it does not touch).
So its image under a continuous one-to-one map is not the open half ball. Something of measure
zero must be crushed or torn to plug the hole, but where it lands is not fixed.

*Fix:* add "among maps that commute with turns" to the plain words and to the caption.

### 4. Major: the headline "cannot be parts of one construction" is broader than statement 4, which shows only that the two images cannot be placed one-to-one so that they meet.

*Place:* plain words, first paragraph; the first line of section 3.

*What is wrong:* the mission asked about one geometrical **and measure-theoretic** construction.
The interface has zero volume, so in the sense of measure it is invisible.

The pair (A carrying the outside's density into the half ball, the fold carrying the inside's
column totals onto a separate hemisphere) is a well-defined joint state. Statement 8's results
apply to it unchanged, because closure (RESULTS D1) does not depend on how the two parts are
drawn. A conserved exchange can also be written for it, as statement 7's third bullet itself says.

What statement 4 proves is narrower: no continuous drawing places both images one-to-one so that
each interface point has a single image. That needs the hemisphere to be placed one-to-one,
because the second paragraph of statement 4 shows that a non-injective placement glues trivially.

*Fix:* reword the headline along the lines of "cannot be drawn as one continuous picture in which
the interface has one image". State that the joint reduced state and a conserved exchange exist
for A with the hemisphere fold as well, only not as neighbours in one drawing. Say "placed
one-to-one" in statement 4.

### 5. Minor: the "consequence" in statement 2 does not follow from statement 2, and its hypotheses are loose.

*Place:* statement 2, second paragraph.

The conclusion follows from turn symmetry alone. A point of the half ball's centre line is fixed
by every turn, so every point of its preimage's turn orbit maps to it. The outside contains no
point of the axis, so each orbit is a whole circle. The fact that the outside is pinched plays no
part.

The hypotheses also need stating:
- "with the cylinder's symmetry" should be the equation f(turn x) = turn f(x), with the half
  ball's axis on the centre line;
- "one-to-one inside" should be "one-to-one on the interior";
- "fill" should be "onto the closed half ball".

That last one matters. The outside as defined in section 1 (D < r ≤ 1) does not contain the
interface, and A of that set misses the centre line entirely. The report moves between the closed
outside and this half-open one.

*Fix:* present the paragraph as a separate observation that rests on symmetry, use the closed
outside throughout, and spell out the hypotheses.

### 6. Minor: statement 3(d) and the plain words' "three ways".

*Place:* statement 3(d); plain words, "There are three ways to make the choice, and they decide
everything else".

- "Continuous at the top point **exactly** when the crushed face contains the top point": only
  the "only if" direction holds. Necessity is right: if the wall is crushed, the top point would
  have to go to a rim point fixed by turns, and no rim point is. Sufficiency is false for the
  class as stated. Counterexample: A followed, at each depth D, by a swap of the two bands
  ρ² ∈ (D/2, D) and ρ² ∈ (1 − D² − D, 1 − D² − D/2). Every face still goes whole to its part, yet
  points next to the top point land next to the rim.
- The class is not stated in full. The proof that exactly one face goes to each part needs a map
  that commutes with turns, is continuous, is one-to-one on the interior and is onto. The last
  two are what keep the interior's image inside the open half ball (invariance of domain).
- "In one of two directions" is unclear. I read it as the two ways of assigning the remaining two
  faces, which gives 3 × 2 = 6.
- "Three ways … decide everything else" contradicts the same section's "What is not fixed" (the
  laying is not decided). Statement 6(c) itself also gives maps outside the class, with the top
  face and the wall both crushed.

*Fix:* say "only if" instead of "exactly when", list the class's hypotheses, and in the plain
words say "three ways among maps that crush one whole face".

### 7. Minor: 6(c) calls "a volume-keeping map exists for every laying" known mathematics, and the cited theorems do not cover it.

*Place:* 6(c), last sentence; section 6 (Moser; Dacorogna and Moser).

Those theorems give volume-keeping diffeomorphisms between smooth domains with prescribed
boundary diffeomorphisms. Here the boundary data crush the top face to a line, the domains have
corners, and the two domains are not even homeomorphic (a pinched solid torus against a ball).

As a bare measure statement, the claim is trivial: the interface has zero volume. As a statement
about continuous maps, it is open as far as this report shows.

*Fix:* call it a conjecture, or prove it for strictly increasing smooth layings.

### 8. Minor: section 5's account of which statements use the cylinder is too generous.

*Place:* section 5, second bullet.

- "Statements 1, 7 and 8 do not use its shape at all": the area ratios in statement 7 (√2 q and
  (1 − z²)/(√2 q)) are specific to the cylinder.
- "Statement 2 uses only that the region does not reach above the cone's top point": the local
  argument also needs the outside to reach the top point all the way round. Take the region "the
  cone together with {D ≥ 1/2, r ≤ 1}". It stays between base and apex levels, but its outside
  never touches the top point, so statement 2's argument does not apply. The conclusion still
  holds there by the solid-torus argument of finding 3.

The quotation "stays between base and apex levels" is exact against `theory/CURRENT-POSITION.md`
line 77.

### 9. Minor: the premise of 8(c) is an approximation, not an exact closure.

*Place:* statement 8(c).

The ratio P/(1 − e^(−P)) is right: C4's rest profile is ∝ e^(Pw) with w = 1 at the top, and the
ratio is P e^P/(e^P − 1). But C4's rest profile has no flow through either end of the column,
while taking in and return are flows through its top end. So "each column keeps the rest profile"
can hold only approximately, in the limit where exchange within the column is fast.

*Fix:* say "approximately, when the column relaxes fast".

### 10. Minor: the checks have gaps.

*Place:* `vb_cylinder.py`.

- CY-06 contains no case with near-equal returns. Every non-closing case has |k_top − k_bottom| ≥ 1.
  So the wrong rules "closes when the two returns are within 1 of each other" and "… within 10
  per cent" both pass (my mutants R1 and R13).
- In CY-04, A″'s gluing is circular, because both sides are computed from `F.spoke_height`. The
  angle is never compared: the variable `th` is unused, and a fold that sends (q, θ) to θ + π
  would pass.
- The area factors and densities are tested only at 3 to 5 radii, so errors that vanish at those
  radii survive (R2, R5, R10). R7, an error in the cutting line's start only beyond q = 0.98,
  survives because the grid stops at 0.98.
- CY-05 checks only that the lines are ordered. It does not check that the map is volume-keeping
  or continuous, which is how finding 2 went unseen.
- "Checked: CY-01, CY-03" is cited for 3(a), but neither check tests the uniqueness.
- Statements 2, 3(d), the continuity in 6(a), and 7 are by hand. That is stated, and it is fine.

*Fix:*
- add near-equal and unequal-but-close return cases to CY-06;
- compare angles in CY-04;
- test the gluing for A″ against an independent root of the cap equation;
- add the continuity test of finding 2.

### Founder meanings (no finding)

- W-092 is quoted exactly ("No cylinder. No need for it", `theory/APPROVALS.jsonl`) and preserved.
- The paste's sentence about the intended setup is recorded as the paste's, not as a ruling.
- Nothing is adopted, no law is chosen, and no theory text is changed.
- One small omission: the brief's input `PAGE-DRAFT.md` item 8 has Will's own words on what he
  meant by the cylinder: "i think i meant to just talk about the implicit outer boundaries of the
  localized system." The "What is whose" table could cite them next to W-092, since they bear on
  section 5. This is not counted as a finding.

### The picture

The coordinates are right. The arcs hang or stand as the captions say. The A″ spoke sits at
height (200 − 137.4)/90 = 0.6956, which matches z(0.5) = 0.6955, and its tip is at
945 + 90·√(1 − z²) = 1009.7. The face colours match the faces table. The only fault is the bottom
caption's dropped symmetry hypothesis (finding 3).

## What I ran

Before reading `vb_cylinder.py`, I wrote my own scripts in the scratch folder `refuter2/`:

- **`own1.py`**:
  - volumes by quadrature;
  - A″ by brentq, with its Jacobian checked by finite differences in (r, D); ρ·|det| = r to 1e-9
    at five places;
  - continuity of A″ at the top point and the top rim;
  - both area factors, by finite differences and by embedding the dome surface directly;
  - the laying table and the densities. All the quoted numbers reproduce.
- **`own2.py`**: cutting lines for the even, the level and A″'s laying. All three are ordered.
  The level laying needs the wall for q > 0.583. A″'s lines are vertical.
- **`own3.py`**: the bottom-rim tear of finding 2.
- **By hand:** the encoding remark (with det = (S0² − r²)/4, √(r² − D²) = 2√(−det), and valid
  tables go to the centre line at their total: correct), the closure conditions of 8(b) (right,
  and necessary as well as sufficient for that family of laws), and the counterexamples in
  findings 1, 3 and 6.

**Owner's suite:** `verify_cylinder.py` gives 7 of 7 checks passing and 16 of 16 planted errors
caught, exit 0, 0.1 s.

**My planted errors:** 11 real ones in a copy, `vb_cylinder_copy.py`, run against all checks
(driver `mymut.py`), plus 2 controls.
- Caught: R6 (A″ reversed along the column, which moves the interface to the centre line), R8
  (table map without the factor 2), R9 (A″ claimed torn), R11 (the even laying claimed to need
  the wall), R12 (A″ claimed not to glue).
- Survived: R1 and R13 (wrong closure rules), R2, R5 and R10 (errors that vanish at the sampled
  radii), R7 (an error beyond q = 0.98).

## What I did not check

- I did not rebuild any Lean. There is no Lean in this part, and the brief forbids running `lake`.
- I did not open the outside sources of section 6. My judgement on Moser is from memory.
- I did not prove that a continuous map exists, or cannot exist, for the level laying.
- I did not review `FOLD-INFORMATION-MAP.md` or RESULTS C and D beyond the parts cited here.
- I did not render the picture. I read its coordinates.
