# The cone, its cylinder and the half ball: can Archimedes' map and the fold be one construction?

**tracker #225 (second continuation).** Checked numbers show the arithmetic is right; they do not show that any model here is your theory. Everything here is candidate mathematics. Nothing is adopted, no transfer law is chosen, and no text of the theory, no rule and no Lean module has changed.

Agent-written, 2026-11-14, by the worker session on branch `claude/stokes-hermitian-cone-c382c2`, on your third pasted mission of today (a paste; its wording is not yours). One investigator derived and checked everything here. One independent refuter reviewed it ([cylinder-review.md](cylinder-review.md): pass with changes, no blocking finding, 4 major, 6 minor); what was done about each is in the review log at the end. The changes made after the review have not been rechecked. This report stands alone; it follows [FOLD-INFORMATION-MAP.md](FOLD-INFORMATION-MAP.md), whose construction 4 is the map called A below.

Two words say how a statement is backed. **Checked**: a numbered check in [verify_cylinder.py](verify_cylinder.py) (7 checks, all pass; 16 planted errors, all caught). **By hand**: a proof written here and not machine checked. There is no Lean in this part: the statements are about shapes and volumes, and nothing here was a good candidate for it.

---

## The answer, in plain words

**As they stand, the two maps cannot be joined along the interface in one continuous picture.** Archimedes' map takes the outside (the cylinder with the cone removed) onto a solid half ball. It does so by crushing the shared interface, the cone's slanted side, onto the half ball's centre line: every level circle of the slanted side becomes one point. The fold takes the inside (the cone) onto a hemisphere by laying each vertical column on one point, and every point of that hemisphere is the top end of exactly one column, which is a point of the same slanted side. So the interface is a line for one map and a whole surface for the other. No way of placing the two images makes them meet along it. As bare amounts the pair can still be written down side by side, and a conserved exchange between them can be stated; what fails is that the interface is one place in the picture.

**The reason behind it is a fact about shape.** The outside is not a ball. It is a ring round the centre line that touches the centre line only at the cone's top point, where it is pinched. A half ball has no such point. So no map of the closed outside onto a closed half ball is both continuous and one-to-one. For maps that respect the turns about the centre line, more is true: part of the outside's surface is always crushed onto the half ball's centre line. Which part is the main choice.

**Three ways to make the choice are worked out here, one for each face of the outside.**

1. *Crush the interface* (Archimedes' map, which keeps every depth). Then the inside can only be folded onto the centre line too. It keeps how much sits at each distance from the centre line and nothing else. The hemisphere is lost.
2. *Crush the wall* (keep every depth, but turn each level inside out). The interface becomes the dome, and the fold can land on it. But the map is torn at the top point, and the fold is forced to lie inside out: the cone's centre line goes to the dome's rim and the cone's base rim to the dome's pole.
3. *Crush the cylinder's top face* (give up keeping depth). Then a continuous common construction exists. Each vertical column of the cylinder goes to one horizontal spoke of a half ball standing on the base: the part of the column above the cone spreads along the spoke, and the part inside the cone lands on the spoke's tip, on the dome. The interface becomes the dome the right way round, centre line to pole and base rim to rim.

![A slice through the centre line: the setup and the three ways](pic-cylinder.svg)

**What a common construction looks like, whenever there is one.** A solid half ball that carries the outside's amounts through its bulk, level to level, and the inside's folded amounts on its dome. The interface is the dome. An exchange across the interface is an exchange between the bulk and the dome at one and the same point, and the total is conserved. This joint state forgets exactly what the fold forgets, the depth inside the cone, and nothing of the outside.

**When that joint state predicts itself.** Two conditions, both of the earlier kind. Carrying along the inside must not depend on depth. And whatever flows back from the inside to the outside must flow back equally from every depth. Taking in alone never spoils it. A return that comes only from what sits at the interface does.

**What is not fixed.** In the third way, how the cone is laid on the dome is not forced. The column-to-spoke map lays it one way (close to the mission's even laying, not equal to it). Another volume-keeping, continuous map of the outside goes with the mission's even laying. Nothing in the geometry picks one. A level cone is laid level on the dome only by the level-to-level laying; for that laying the map built here is torn at the base rim, and whether a continuous one exists is not settled.

---

## What is whose

| Kind | What |
|---|---|
| **Yours** | "No cylinder. No need for it" (W-092, approved): the cylinder is not part of the model, and the approved text leaves open how the region that encloses the cone is drawn. Your sentence of 14 November about the cone enclosed in a cylinder, filed as a research direction. |
| **The paste's** | "The intended geometrical setup contains a cone, its enclosing cylinder, their complementary interior/exterior domains, and their shared interface." This is recorded as what the pasted mission says. It is not treated as a ruling and W-092 is unchanged. The cylinder below is the enclosing region the mission asked about. |
| **Proved** | Statements 1 to 8, each for the shapes and under the conditions it states. |
| **Would have to be chosen** | Which face of the outside is crushed. How the cone is laid on the dome. Any law for what crosses the interface. |
| **Mine** | The names A, A′, A″, "crushed", "torn", "spoke". The slice-crushing variant in statement 4. The examples of exchange in statement 8. |

---

## 1. The setup and the two maps as given

The cylinder has radius 1 and height 1. The cone has its top point at the centre of the cylinder's top face and its base on the cylinder's bottom face. A place is (r, θ, D): r the distance from the centre line, θ the angle round it, D the depth below the top face. The **inside** is the cone, r ≤ D. The **outside** is D < r ≤ 1. The **interface** is the slanted side, r = D. The outside has three faces: the interface, the **wall** r = 1, and the **top face** D = 0. Volumes: inside π/3, outside 2π/3, cylinder π, in the ratio 1 : 2 : 3; a half ball of radius 1 has 2π/3, the same as the outside. Checked: CY-01.

- **The fold** (RESULTS C, stage 3) lays the inside's vertical column over (q, θ) on one point of a hemisphere, at angle α(q) from the pole, for an increasing laying α with α(0) = 0 and α(1) = 90°. It adds up what lands together.
- **Archimedes' map A** (construction 4 of the previous report) sends the outside place (r, θ, D) to the point at the same depth and angle and at distance ρ = √(r² − D²) from the centre line. It is one-to-one, keeps volume, and fills the half ball that hangs from the top face.

## 2. The statements

### Statement 1. The fold lands on the interface

Every column of the cone has its top end on the slanted side, and each point of the slanted side is the top end of exactly one column. So folding the columns is the same as collapsing each column onto its top end; a laying on a hemisphere is a redrawing of the slanted side. The inside's folded state is a density on the shared interface. By hand (it is the definition, read once more).

### Statement 2. The outside is not a ball

Near the cone's top point the outside is the wedge 0 ≤ D ≤ r. A small sphere round the top point meets it in a band that runs all the way round the centre line, a ring. In a half ball every point has small neighbourhoods that stay in one piece without loops when the point is removed; the top point of the outside has none, because a loop round the centre line cannot be shrunk. So the closed outside cannot be mapped continuously and one-to-one onto a closed half ball. By hand.

A second fact, which follows from symmetry alone and not from the pinch. Take a map of the closed outside (D ≤ r ≤ 1) onto the closed half ball that commutes with turns about the centre line and is one-to-one off the outside's surface: a point of the half ball's centre line can only be the image of a point on the outside's surface, and the whole level circle through that point goes with it. So some part of the outside's surface is crushed onto the centre line. By hand.

### Statement 3. Keeping depth leaves two maps, and three faces can be crushed

**(a)** Among maps of the outside onto the hanging half ball that are continuous on the outside, keep depth, keep volume, are one-to-one, and commute with turns and with mirrors through the centre line, there are exactly two, up to a half turn of the half ball: A, with ρ² = r² − D², and A′, with ρ² = 1 − r² (each level turned inside out). *Proof.* On each level such a map is (r, θ) ↦ (ρ(r), θ), or that followed by a half turn, and it keeps area, so ρ dρ = ± r dr; the two signs, fitted to the ends, give the two maps. ∎ If mirrors are not asked for, each level may also be twisted by an angle depending on r, and the twisted map still keeps volume and commutes with turns. By hand; without continuity there are others (for instance A at some depths and A′ at the rest). CY-01 and CY-03 check that A, A′ and a twisted map have the stated properties; they do not test the uniqueness.

**(b)** What becomes of the three faces. Checked: CY-02.

| Map | Interface | Wall | Top face | At the top point |
|---|---|---|---|---|
| A (keeps depth) | crushed onto the centre line | the dome, areas kept | the flat face, unchanged | continuous |
| A′ (keeps depth, inside out) | the dome, one-to-one; areas scaled by 1/(√2 q) | crushed onto the centre line | the flat face, inside out | torn: the top point becomes the whole rim |
| A″ (column to spoke) | the dome, one-to-one; areas scaled by √2 q/(1 − z²) | the flat face | crushed onto the centre line | continuous |

**(c)** A″ is the map: the outside place (r, θ, D) goes to height z(r) above the flat face of a half ball standing on the base, and to distance ρ = √((1 − z²) D / r) from the centre line, where z(r) is the root between 0 and 1 of 3z − z³ = 2(1 − r³). The equation says that the outside within radius r has the volume of the cap above height z. It keeps volume, is one-to-one on the outside and continuous on the closed outside. By hand (the Jacobian is r). Checked: CY-01.

**(d)** Among maps that send each of the three faces as a whole to one of the three parts of the half ball's section (centre line, dome, flat face), exactly one face goes to the centre line, in one of two directions: six cases. The map can be continuous at the top point only if the crushed face contains the top point, that is, only if it is the interface or the top face. A, A′ and A″ are one case for each face. By hand.

### Statement 4. Archimedes' map cannot be glued to the hemisphere fold

Under A all interface points at one depth go to one point of the centre line. Under the fold they go to different points of the hemisphere. So there is no way to match the two images of the interface point by point: the outside's side of it is a line, the inside's side a surface. Checked: CY-04.

If the inside's fold is asked to agree with A on the interface, the column over (q, θ) has to go to the centre line at depth q, whatever θ is. The fold then lands on the centre line and keeps only the amount at each distance from the centre line. By hand.

A variant, not a column fold: crush each level slice of the cone to its centre. Together with A this is one continuous, depth-keeping map of the whole cylinder onto the half ball, (r, θ, D) ↦ (√(r² − D²) where that is real and 0 otherwise, θ, D). It keeps the inside's depth profile. In last week's encoding it sends a table to its total and, where its determinant is negative, to twice the root of minus the determinant from the centre line; every valid table goes to the centre line at its total. Checked: CY-01.

### Statement 5. Turning each level inside out forces an inside-out fold

With A′ the interface point at radius q goes to the dome at depth q. A column fold that agrees with it must send the column over (q, θ) there. That is a laying, but a reversed one: the cone's centre line goes to the dome's rim and the cone's base rim to the dome's pole, and the fold is torn along the centre line. A level cone is laid with q(1 − q) per unit of dome area: 0.09, 0.19, 0.25, 0.19, 0.09 at q = 0.1, 0.25, 0.5, 0.75, 0.9, and nothing at either end. Checked: CY-04, CY-07.

### Statement 6. Crushing the top face gives a continuous common construction

**(a)** With A″, define the map of the whole cylinder: outside places by A″; the inside's column over (q, θ) to the dome point at height z(q). On the interface the two agree, so the map is continuous on the whole cylinder. It sends the cone's centre line to the pole, its base rim to the dome's rim, the interface onto the dome one-to-one, the cylinder's wall onto the flat face and the cylinder's top face onto the centre line. In words: each vertical column of the cylinder goes to one spoke; its outside part spreads along the spoke and its inside part lands on the tip. Checked: CY-02, CY-04.

**(b)** The laying this forces is cos α = z(q), that is, 3 cos α − cos³α = 2(1 − q³). It is an increasing laying of the stage 3 kind, but neither of the two used there:

| q | 0.1 | 0.25 | 0.5 | 0.75 | 0.9 |
|---|---|---|---|---|---|
| A″ (degrees from the pole) | 13.08 | 26.35 | 45.94 | 65.92 | 79.47 |
| the mission's even laying | 9.0 | 22.5 | 45.0 | 67.5 | 81.0 |
| the level-to-level laying | 13.59 | 32.46 | 60.0 | 81.01 | 88.40 |
| a level cone's amount per unit of dome area under A″ | 0.230 | 0.295 | 0.258 | 0.139 | 0.054 |

A level outside goes to a level half ball. A level cone does not go to a level dome under this laying. Checked: CY-07.

**(c)** The laying is not forced by the geometry. Cut the outside by straight lines from each interface point to the top face (or, where needed, the wall), chosen so that the part cut off toward the top point has the volume of the cap above the dome point the laying assigns. If the lines are ordered they do not cross, and sending each line to the spoke at that height, keeping volume along it, is a volume-keeping map of the outside that agrees with the laying on the interface. For A″'s own laying the lines are the vertical ones. For the mission's even laying ordered lines from the top face exist as well. For the level-to-level laying ordered lines exist, but from radius 0.58 outward they start on the wall and their starts run down to the base rim, where very short lines are spread over whole spokes: that map keeps volume, crushes the whole wall and is torn at the base rim. By hand (two lines whose ends are ordered the same way on the outside's rim cannot cross). Checked: CY-05, which tests only that ordered lines exist, not continuity. Whether a continuous volume-keeping map exists for the level-to-level laying, or for every laying, is not settled here; the theorems that give such maps for ordinary regions do not apply, because a face is crushed.

### Statement 7. The exchange across the interface

No law is chosen. Take any rule that says how much crosses each point of the interface in each unit of time, with what leaves one side arriving on the other.

- In a construction that keeps the interface as the dome (statements 5 and 6), the amount leaves the solid through the dome point that the interface point goes to, and joins what lies on the dome at that same point. Per unit of dome area the rate is the rate per unit of interface area times the ratio of the areas: times √2 q under A′, times (1 − z²)/(√2 q) under A″. The total in the solid and on the dome changes only by what crosses the images of the wall and the top face, and the cone's base. By hand (a volume-keeping map carries a flow without sources to a flow without sources, and carries the amount crossing any surface to the amount crossing its image).
- With Archimedes' map and the fold onto the centre line (statement 4), the amount runs into the centre line at its own depth and joins the line's density there. The outside's image still shows the angle it came from; the inside's does not.
- With Archimedes' map and the hemisphere fold, the amount disappears at a point of the centre line and reappears at a point of the hemisphere. The rule can be written down, since the pair (depth, angle of approach) names the hemisphere point, but the two places are not next to each other in any drawing of the two images.

### Statement 8. The joint reduced state

**(a) What it is.** In a common construction, the image of the whole cylinder's density: a part spread through the solid (the outside, one-to-one) and a part on the dome (the inside's column totals). The two parts can be told apart, so it is a pair and not a blend. It forgets exactly the densities inside the cone that have zero total on every column, and nothing of the outside. By hand.

**(b) When it has a law of its own.** Exactly when the full law never turns what it cannot see into what it can (RESULTS D1). For a law made of carrying along the outside, carrying along the inside, exchange within each column, taking in across the interface and return across the interface, that comes to two conditions. Carrying along the inside must be the same at every depth; this is the fold's own condition, from RESULTS D2. And the return must be the same from every depth; this is new here. Taking in alone always passes. A return from the top of the column only does not. Checked: CY-06 (exact; 48 laws with carrying that does not depend on depth, so that only the return is tested; the total is conserved in every one).

**(c) A remark, by hand, and only approximate.** Taking in and return pass through the column's top end and disturb its profile, so this holds to the extent that the column settles faster than it exchanges. If each column keeps the rest profile of RESULTS C4 with a fixed push P, the top of the column holds P/(1 − e^(−P)) times the column's average, so a return from the top is then a fixed multiple of the column's total and the joint state has a law of its own. As a column folds completely, all of it is at the top and the same holds.

---

## 3. The obstruction, and the least that has to be given up

| Wanted | Possible? | What it costs |
|---|---|---|
| Archimedes' map A and the hemisphere fold, glued along the interface | No | The interface is a line for A and a surface for the fold (statement 4) |
| Any volume-keeping map of the outside onto a half ball that keeps all three faces whole | No | The outside is pinched at the top point (statement 2) |
| Keep depth, and have the fold land on a hemisphere | Only inside out, and torn | A′ and its forced laying (statement 5) |
| Continuous, interface whole, fold the right way round | Yes | Give up keeping depth; the top face is crushed onto the centre line (statement 6) |
| That, with a level cone laid level as well | Not settled | The map built here for that laying is torn at the base rim (statement 6c) |
| A single forced construction | No | The laying, and with it the outside's map, stays a choice |

## 4. What is kept and what is lost

| Construction | Outside | Inside | Interface | Exchange across it |
|---|---|---|---|---|
| A with the hemisphere fold | all kept | column totals | two different images | not next to each other |
| A with the fold onto the centre line | all kept | amount at each distance from the centre line | the centre line | at one depth; the inside loses the angle |
| A′ with its forced laying | all kept | column totals, laid inside out | the dome, torn at the top point | at one dome point |
| A″ with its forced laying, or another laying with its own map | all kept | column totals | the dome | at one dome point |

## 5. What this does not establish

- Anything about what you meant by the cylinder, or that there is one in the model. W-092 is unchanged.
- That the enclosing region is a cylinder. Statements 1 and 8 do not use its shape at all; statement 7 does not either, apart from its two area ratios. Statement 2 uses that the region does not reach above the cone's top point (the approved text says the enclosing region "stays between base and apex levels") and that it surrounds the top point on every side at that level. Statements 3 to 6 use the cylinder: Archimedes' identity is special to it.
- A law for the exchange, or for anything else.
- That a common construction is unique or natural. Statement 6c says it is not unique.
- The general form of statement 3d for maps that do not send each face as a whole to one part of the half ball's section, or anything about maps without the turn symmetry beyond statement 2's first paragraph.
- Anything about two-by-two tables beyond the one remark in statement 4. The previous report's results on tables are untouched by this one.

## 6. Known mathematics used, not opened (for skyfire)

Cited from memory. Archimedes' cone, sphere and cylinder, Cavalieri's principle, and the equal-area projection of the cylinder on the sphere. That a continuous one-to-one map between closed bounded sets is a homeomorphism, and that the local shape near a point is kept by one. Lumpability of Markov chains.

## 7. How this was made and checked

Derived in this session. Checked by [verify_cylinder.py](verify_cylinder.py) with [vb_cylinder.py](vb_cylinder.py): 7 checks, each computing its quantity by a route that does not use the claimed formula (Jacobians by differences, volumes by quadrature, exact arithmetic for statement 8), and 16 planted errors, each of which must make a named check fail. To run:

    /Users/will/Developer/obelisk/package/.venv/bin/python -B records/runs/20261114-stokes-fold-breakthrough/verify_cylinder.py

It takes under a second and exits non-zero on any failure. Reviewed by one independent refuter; see [cylinder-review.md](cylinder-review.md) and the log below.

## Review log

The refuter (starscream, on Opus) reviewed commit `ba0fbf2e`: **pass with changes**, no blocking finding, 4 major, 6 minor. It reproduced every number and formula by its own routes and confirmed the column-to-spoke construction. Its findings were about sentences that said more than was proved. What was done (not rechecked):

| # | Severity | Finding | What was done |
|---|---|---|---|
| 1 | major | "Exactly two" depth-keeping maps is false without continuity | Continuity added to statement 3(a); the checks cited no longer claimed for uniqueness |
| 2 | major | The straight-line map for the level-to-level laying is torn at the base rim and crushes the whole wall | Statement 6(c), the plain words and the table in section 3 now say so; "Yes" became "not settled" |
| 3 | major | The plain words and the picture dropped the turn symmetry; without it "crushed onto the centre line" is false | Both now carry the condition |
| 4 | major | "Cannot be parts of one construction" claimed more than statement 4 proves | The headline now says: cannot be joined along the interface in one continuous picture; as amounts side by side a joint state and a conserved exchange still exist |
| 5 | minor | Statement 2's second paragraph follows from symmetry, not the pinch; closed and half-open outside mixed | Reworded for the closed outside |
| 6 | minor | Statement 3(d) said "exactly when" for "only if"; "three ways decide everything" | Both fixed |
| 7 | minor | The existence of a map for every laying was called known mathematics; the theorems do not apply | Claim withdrawn; stated as not settled |
| 8 | minor | Section 5 too generous about what does not depend on the cylinder | Corrected |
| 9 | minor | Remark 8(c) holds only approximately | Marked so |
| 10 | minor | Gaps in the checks: no near-equal returns in CY-06; sparse radii; CY-05 tests order only; nothing tests uniqueness | CY-06 now includes near-equal returns. The others stand as limits: the checks sample a few radii, CY-05 tests only that ordered lines exist, and uniqueness in 3(a) is by hand |
