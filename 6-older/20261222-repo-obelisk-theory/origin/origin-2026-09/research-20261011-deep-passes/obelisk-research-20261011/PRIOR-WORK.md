# Prior work: what existing science says about the structures Obelisk uses

**Draft 1, 2026-10-11.** Written on Will's order of 2026-10-11 (BRIEF.md). Nothing here is Obelisk's theory.

**How to read this file**
- **Prior work is evidence about other theories.** It is never Obelisk's theory, and it adds nothing to it. §7 applies: "This origin does not establish that a law from one discipline applies unchanged to every represented system." S31 also applies: compatibility is not entailment, and an analytical law added for a construction does not enter the general theory.
- **Each entry has five parts:**
  - the source, with the citation's verification status;
  - what the source actually says;
  - the kind of correspondence;
  - where it differs (always given);
  - whether the record already has it.
- **There are three kinds of correspondence:**
  - **SAME STRUCTURE:** provably equivalent under a stated mapping. The mapping is given, and so is what it does *not* carry over.
  - **ANALOGY:** a similar shape, but a different object.
  - **INSPIRATION:** historical influence only.
- **Citation status:**
  - **VERIFIED:** the bibliographic details were confirmed against a publisher, DOI or index listing.
  - **PARTLY VERIFIED:** the work exists, but one stated detail could not be confirmed. That detail is named.
  - **UNVERIFIED:** not confirmed. Do not rely on it.
- **"Derived" facts** are mathematical facts this session worked out about the approved geometry. They are labelled DERIVED and checked numerically. Those marked "Proved in Lean" are also proved in the research copy of the Lean project. They add no theory: they follow from the approved definitions alone.
- **Theory words:** where a source's own vocabulary differs from the theory's (e.g., "feedback", "organism", "belief"), it is quoted as the source's word and then mapped into the theory's words. It never enters a theory statement.

**Citation verification (2026-10-11):** every source has a status in CITATIONS.md: VERIFIED, PARTLY (with the unconfirmed detail named), or UNVERIFIED. One source is UNVERIFIED, Heylighen's attractor account of goal-directedness (PW19), because the web-search budget ran out before it could be checked.
- The checks corrected five of this file's first-draft claims:
  - Archimedes never gave the slice argument;
  - Minkowski never states 45°;
  - von Fritz argues for the pentagon, not the square;
  - "web of belief" is not in "Two Dogmas";
  - HSV hue is measured along hexagons, not circles.
- The text below reflects those corrections.

**Lean (2026-10-11):** the DERIVED facts marked "proved in Lean" are proved in a research copy of the Lean project (`lean-test/Obelisk/Research.lean`, this folder). The proofs build with no `sorry` and only Lean's three standard axioms. The approved project in the formalization folder was not modified.

**Ruling numbers:** the 2026-10-11 G-rulings are recorded as S44–S52 (RULINGS.jsonl, 2026-10-12 00:37 UTC), so both numbers are cited. G01–G06, G13, G14 and G16 are S44; G11 and G12 are S45; G04 is S46; G07 and G21 are S47; G27 is S48; G09, G10, G18, G29 and review item 3 are S49; G08 and G25 are S50; G24 is S51; the encoding approval is S52.

---

## Contents

| # | Obelisk element | Prior work | Kind |
|---|---|---|---|
| PW1 | The cone and its 45° sides (G10; Will's open remark) | Archimedes' sphere and cylinder; Cavalieri: the room under the cylinder has a hemisphere's slices | SAME STRUCTURE (volumes) |
| PW2 | The 45° cone | The second-order (Lorentz) cone: self-dual only at 45° | SAME STRUCTURE (geometry) |
| PW3 | The 45° cone, departure | 2×2 symmetric positive semidefinite matrices; the qubit (Bloch) cone | SAME STRUCTURE (3D real case); ANALOGY (quantum) |
| PW4 | The 45° cone | Minkowski's light cone | SAME SET, different metric: ANALOGY |
| PW5 | The 45° cone | Pythagoras: the isosceles right triangle, √2, incommensurability | INSPIRATION / historical fact |
| PW6 | Height, direction, departure as coordinates; three axes with two poles each | Color solids: Gärdenfors's color spindle, Hering's opponent axes, the HSV hexcone | ANALOGY |
| PW7 | True scales (G18, G29) | Stevens's scale types; representational measurement; meaningfulness | SAME STRUCTURE (G18's argument) |
| PW8 | Content, expression, regions of a space | Gärdenfors's conceptual spaces | ANALOGY |
| PW9 | Departure; compatibility falls with departure (G24) | Distance to a convex cone; Shepard's generalization gradient; Zadeh's graded membership | SAME STRUCTURE (distance); ANALOGY (the rest) |
| PW10 | Compatibility is not entailment (S31) | Consistency versus logical consequence | INSPIRATION / standard logic |
| PW11 | The gap: residual volume (G08, T9) | The symmetric-difference (Fréchet–Nikodym) distance between sets | SAME STRUCTURE |
| PW12 | Drawing rule for the state space (§12 open) | Convex hulls, alpha shapes | Candidate methods (prior work for an open item) |
| PW13 | L3's sign: positive when the gap shrinks (G12) | Lyapunov functions; relative entropy decreasing | ANALOGY |
| PW14 | L2: one system-level number (S19, G14) | Order parameters (Landau, Haken, Kuramoto) | ANALOGY |
| PW15 | Missing is not zero (§3; S28) | Codd's nulls; Rubin's missing data | SAME STRUCTURE (encoding) |
| PW16 | Windows cut at every change of L1 (S42; G28; T16) | Switched systems: finitely many switches on bounded intervals | SAME STRUCTURE (T16's condition) |
| PW17 | A defines its space; change A, change the space (S10, S23) | Non-Euclidean geometry; Hilbert's axiomatics | ANALOGY / INSPIRATION |
| PW18 | Agent: a pattern with a reference state as an attractor (G27) | Lyapunov stability; Milnor's attractor | SAME STRUCTURE (under a stated mapping) |
| PW19 | Agent: goal-directed means the same thing | Teleonomy and goal-directedness: Rosenblueth–Wiener–Bigelow, Sommerhoff, Pittendrigh, Mayr, Nagel, McShea; Heylighen (UNVERIFIED) | ANALOGY (closest checked: McShea) |
| PW20 | Agent: the reference holds | Homeostasis (Cannon); allostasis and rheostasis (moving reference) | ANALOGY |
| PW21 | Agents may nest | Simon's hierarchies; Holland's meta-agents; nested Markov blankets | ANALOGY |
| PW22 | Agents, wider | Autopoiesis; Ashby's ultrastability; Hopfield attractors; Friston's attracting sets | ANALOGY |
| PW23 | Stigmergy (retained open conjecture) | Grassé; Theraulaz–Bonabeau; Heylighen; Werfel et al.; niche construction | Same wording as Heylighen's definition; formal equivalence not yet statable |
| PW24 | Internal motion, circulation, endogenous cycles (retained) | Limit cycles; chemical oscillations; dissipative structures; biological rhythms | ANALOGY |
| PW25 | H1: the surface is an asymptotic limit (G25) | ODE uniqueness and finite-time stability; the third law's unattainability; the Carnot and Landauer limits | SAME STRUCTURE (under a stated condition); ANALOGY (the rest) |
| PW26 | Work, energy and residual; density (§5; S30) | Landauer, Bennett, Szilard; exergy; nonequilibrium free energy; Schrödinger | ANALOGY, with a warning about direction |
| PW27 | Persistence against disorder | Prigogine's dissipative structures; Friston's free-energy principle | ANALOGY |
| PW28 | §7 roots: collective consciousness | Durkheim's *conscience collective* | INSPIRATION at most |
| PW29 | The falsifiability *application* (S39), not the theory | Popper; Lakatos; Quine | ANALOGY, for the application only |

---

## Part 1. The cone and its 45° sides

Will's open remark under G10 (2026-10-11, verbatim): "yes, the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew." PW1–PW5 report **candidates only**. None is a meaning of the theory, and none is proposed as one.

One preliminary fact. "45°" only makes sense if a unit of height and a unit of distance from the axis are the same unit. G10's ruled sides (radius 1 − h at height h) therefore already fix one common unit for height and horizontal distance. Every candidate below depends on that common unit.

### PW1. The room under the cylinder has a hemisphere's slices (Archimedes, Cavalieri)

- **Obelisk element:** the cone (G10/S49) and Will's cylinder candidate (G11/S45; T10: the room is 2π/3).
- **Source:**
  - T. L. Heath (ed.), *The Method of Archimedes* (Cambridge UP, 1912), Prop. 2, pp. 18–21 [VERIFIED];
  - T. L. Heath, *The Works of Archimedes* (Cambridge UP, 1897), *On the Sphere and Cylinder* I.34 and Corollary [VERIFIED];
  - B. Cavalieri, *Geometria indivisibilibus continuorum* (1635) [VERIFIED: title and date].
- **What it says:**
  - Archimedes proved that a sphere is two-thirds of its circumscribing cylinder, and four times a certain cone (Method Prop. 2, by a balancing argument; SC I.34, by exhaustion).
  - He credits cone = ⅓ cylinder to Eudoxus (Euclid XII.10).
  - Cavalieri's principle: solids with equal slice areas at every height have equal volumes.
  - **Correction:** neither Archimedes nor any confirmed source gives the slice argument "hemisphere = cylinder minus cone" in that form. It is presented here as a standard Cavalieri-principle demonstration (DERIVED below), not as Archimedes' own argument.
- **DERIVED fact (checked numerically):**
  - At height h the cylinder's slice has area π and the cone's has area π(1 − h)².
  - So the room between them has area π(1 − (1 − h)²).
  - Measure depth below the apex level, z = 1 − h. The room's slice is then π(1 − z²). That is exactly the area of the slice, at distance z from the center, of a ball of radius 1.
  - So, slice by slice, the room has the same area as a hemisphere of radius 1 whose flat face is at the apex level. By Cavalieri's principle (equal slices, equal volumes), the room's volume is the hemisphere's: 2π/3. T10 proved the number; the hemisphere reading is new.
  - **Proved in Lean** (research copy): `room_slice_eq_hemisphere_slice`, `volume_hemisphere`, `volume_room_eq_hemisphere`.
  - Only the 45° cone does this. With base radius 1 and height H ≠ 1, the room's slices are those of a half-ellipsoid with vertical semi-axis H, not of a round hemisphere.

  ```
  room(h) := π − π(1 − h)²          the room's slice area at height h
  ball(z) := π(1 − z²)              a unit ball's slice area at distance z from its center
  room(h) = ball(1 − h), 0 ≤ h ≤ 1  equal areas at every height
  vol(cylinder \ cone) = 2π/3       = the unit hemisphere's volume (Cavalieri)
  ```

- **Kind:** SAME STRUCTURE for the volumes, slice by slice.
- **Where it differs:**
  - The shapes differ. Each slice of the room is a ring (between radius 1 − h and 1); each slice of the hemisphere is a disk. They are equal in *area*, not in shape. The room is not a hemisphere.
  - It is a fact about measure, not a meaning. The theory gives the hemisphere no role.
  - The cylinder itself is a candidate, "a chosen cutoff" (Will, G11 and Q20c), not theory.
- **In the record?** T10 has the number 2π/3. The hemisphere equality is not in the record.

### PW2. The second-order cone: the 45° cone is the only round cone that is its own dual

- **Obelisk element:** the cone (G10/S49).
- **Source:**
  - S. Boyd & L. Vandenberghe, *Convex Optimization* (Cambridge UP, 2004), Ex. 2.3, 2.25 and Exercise 5.43(b) [VERIFIED];
  - J. Zhou & J.-S. Chen, "Properties of circular cone and spectral factorization associated with circular cone", *J. Nonlinear Convex Anal.* (2013), Thm 2.1(c) [PARTLY: volume and pages];
  - A. Ben-Tal & A. Nemirovski, *Lectures on Modern Convex Optimization* (SIAM, 2001), Ex. 2.7 [VERIFIED].
- **What it says:**
  - The second-order cone, also called the Lorentz or "ice-cream" cone, {(x, t) : ‖x‖ ≤ t}, is self-dual.
  - The dual of the round cone with half-angle θ is the round cone with half-angle 90° − θ (Zhou–Chen). The 45° cone is the second-order cone.
- **DERIVED mapping:**
  - Turn height upside down: s = 1 − h, the depth below A.
  - The cone becomes {(x, s) : ‖x‖ ≤ s, 0 ≤ s ≤ 1}, where x is the horizontal position. That is the standard second-order ("Lorentz", "ice-cream") cone, cut off at s = 1, with A at its tip.
- **Fact:**
  - A cone's dual is the set of directions that make no obtuse angle with any direction in the cone.
  - The dual of a round cone with half-angle α is the round cone with half-angle 90° − α. So the 45° cone is the only round cone equal to its own dual.
  - **Proved in Lean** (research copy): `dual_roundCone` (slope k ↦ slope 1/k), `dual_roundCone_one`, `selfDual_iff` (self-dual ⇔ k = 1, i.e. 45°), and `mem_cone_iff_roundCone` (the Obelisk cone, read downward from A, is the slope-1 cone cut off at the base).
- **Plain reading:** seen from the tip, the directions "never pointing against the cone" form the very same cone again. This holds only at 45°, and only with one common unit for height and distance.
- **Kind:** SAME STRUCTURE (pure geometry, after the flip h ↦ 1 − h and the cut at s = 1).
- **Where it differs:**
  - Duality needs an inner product on the whole space. The rulings give the common unit (G10), but the theory uses no inner product and no dual cone.
  - The candidate meaning would be a balance: at 45°, the vertical (constitutive) direction and the horizontal plane enter the reference surface symmetrically. That is an observation about the shape, not theory.
- **In the record?** No.

### PW3. 2×2 symmetric matrices: departure is a distance from positive semidefiniteness

- **Obelisk element:** the cone (G10/S49); departure (G09/S49).
- **Source:**
  - H. Fawzi, "On representing the positive semidefinite cone using the second-order cone", *Math. Program.* 175 (2019) 109–118, doi:10.1007/s10107-018-1233-0, eq. (1) [PARTLY: named and read by the checker];
  - Ben-Tal & Nemirovski (2001), eq. (3.3.34) [VERIFIED];
  - M. A. Nielsen & I. L. Chuang, *Quantum Computation and Quantum Information* (Cambridge UP, 2000) [PARTLY: exercise number].
- **What it says:**
  - The three-dimensional second-order cone is linearly isomorphic to the cone of 2×2 real symmetric positive semidefinite matrices (Fawzi).
  - Qubit states are the Bloch ball, ρ = (I + r·σ)/2 with |r| ≤ 1 (Nielsen–Chuang).
  - The four-dimensional Lorentz-cone statement for unnormalized qubit matrices is a derivation, checked, not taken from the book.
- **DERIVED mapping (checked numerically on 2,000 random points):** give each point the symmetric matrix

  ```
  M(x, y, h) := [[1 − h + x, y], [y, 1 − h − x]]      the matrix of a point
  M ⪰ 0  ⇔  √(x² + y²) ≤ 1 − h                        no negative eigenvalue ⇔ inside or on the cone
  eigenvalues of M = (1 − h) + r  and  (1 − h) − r     r = distance from the axis
  departure = r − (1 − h) = −λ_min(M)                  departure is minus the smaller eigenvalue
  departure = Frobenius distance from M to the PSD set   for points on or outside the surface
  ```

  - The apex A maps to the zero matrix. The base maps to the matrices with trace 2.
  - Direction around the axis maps to the orientation of M's eigenvectors (half the angle).
- **Quantum mechanics (§7 root):** the same construction with complex Hermitian 2×2 matrices gives a four-dimensional cone. Its slice of trace 1 is the Bloch ball of qubit states, ρ = (I + r·σ)/2 with |r| ≤ 1. The Obelisk cone is the real, three-dimensional case.
- **Kind:**
  - SAME STRUCTURE for the real three-dimensional case: a linear map takes the cone exactly onto the positive semidefinite 2×2 real symmetric matrices with trace at most 2.
  - ANALOGY for quantum mechanics.
- **Where it differs:**
  - In quantum mechanics the meaningful region is *inside* the cone: those are the valid states. Obelisk's expressions lie *outside* (S13), where the matrices are not states.
  - The map is a change of coordinates. It says nothing about what expressions are.
  - The record warns against transferring physics: older CONJECTURE says physical quantities "are not interchangeable" (history), and §7 applies.
- **In the record?** Quantum mechanics is a named root (§7). The matrix correspondence is not in the record.

### PW4. Minkowski's light cone

- **Obelisk element:** the cone (G10/S49).
- **Source:**
  - H. Minkowski, "Raum und Zeit", lecture of 21 Sep 1908, printed in *Jahresber. DMV* 18 (1909) [PARTLY: the *Phys. Z.* 10:104–111 printing is unconfirmed];
  - E. C. Zeeman, "Causality implies the Lorentz group", *J. Math. Phys.* 5 (1964) 490–493, doi:10.1063/1.1704140 [VERIFIED].
- **What it says:**
  - Minkowski describes the cone c²t² − x² − y² − z² = 0, splits it into past and future cones (*Vorkegel*, *Nachkegel*), and notes that units can be chosen so that c = 1. **He never states 45°.** The 45° follows from c = 1, and is this file's inference.
  - Zeeman shows that the order defined by the light cone determines the Lorentz group, with translations and dilatations, in more than one space dimension.
- **DERIVED mapping:**
  - Read height as a time coordinate and distance from the axis as distance in space, with speed 1.
  - The cone is then exactly the past light cone of the apex event, cut off at time 0.
  - The reference surface is the light-like (null) cone. Every expression, being outside, is "spacelike" to the apex.
  - The 45° is the familiar convention c = 1: one unit of time trades for one unit of distance.
- **Kind:** ANALOGY. The set of points is the same; the structure on it differs.
- **Where it differs:**
  - Minkowski geometry uses the Lorentzian interval. Obelisk uses Euclidean volume (G08) and horizontal departure (G09).
  - Height is not time. Moments are a separate linear order, and they are not a fourth axis (G04).
  - The apex is A (S39), not an event.
  - The theory uses no order defined by the cone (Zeeman's result concerns that order).
  - The older record corrected a black-hole analogy: "The event horizon is not the perfect cone" (older CONJECTURE; IA817, history).
- **In the record?** Theoretical physics is a named root (§7). Light cones are not cited.

### PW5. Pythagoras: the isosceles right triangle and √2

- **Obelisk element:** the cone's cross-section (T15: apex angle 90°, slant √2).
- **Source:**
  - Aristotle, *Prior Analytics* I.23, 41a26–27, tr. A. J. Jenkinson [VERIFIED: Bekker location];
  - K. von Fritz, "The discovery of incommensurability by Hippasus of Metapontum", *Ann. Math.* 46 (1945) 242–264, doi:10.2307/1969021 [VERIFIED];
  - A. Wasserstein, *Classical Quarterly* 8 (1958) 165–179 [PARTLY].
- **What it says:**
  - Aristotle gives, as his model proof by contradiction, that the diagonal of a square is incommensurable with its side, "because odd numbers are equal to evens" otherwise.
  - Tradition credits the discovery of incommensurability to the Pythagorean Hippasus.
  - **Correction:** von Fritz argues that the first case was the regular pentagon, not the square. Wasserstein disputes the tradition itself. Who found it first, and with which figure, is unsettled.
- **Fact:**
  - The cone's cross-section through its axis is an isosceles right triangle, and its slant is √2 (T15).
  - The side and the diagonal of a square are the leg and the hypotenuse of exactly this triangle. Aristotle's proof shows they have no common unit: √2 is irrational.
  - So the cone's height and its slant are incommensurable.
- **Kind:** INSPIRATION / historical fact. It bears on "Maybe Pythagorus knew" only in this sense: this triangle carries the classic incommensurable pair, and the Pythagorean tradition is linked to that discovery, though the first figure may have been the pentagon.
- **Where it differs:** no theory claim follows. Incommensurability concerns lengths; the theory's quantities are heights, angles, departures and volumes.
- **In the record?** G10/S49 (Will's open remark, not theory); T15.

**Summary of Part 1, for Will's remark (candidates, not meanings):**
1. At 45°, the room between the cone and Will's cylinder has, slice by slice, the area of a round half-ball (PW1).
2. The 45° cone is the only round cone that is its own dual (PW2).
3. At 45°, departure is the distance of a matrix from being positive semidefinite (PW3).
4. 45° is the light cone with c = 1: height and horizontal distance in one unit (PW4).
5. Its cross-section is the isosceles right triangle, whose height and slant are incommensurable. This is the classic case in Aristotle and the Pythagorean tradition (PW5).
6. One more DERIVED reading: departure = (r + h) − 1. The cone is the set where height plus distance from the axis is at most 1, so height and distance trade one for one.

---

## Part 2. Coordinates, scales and the space

### PW6. Color solids: three axes, two poles each, coordinates around a vertical axis

- **Obelisk element:** three axes with two poles each (S13, S15–S17); direction around the axis, with the four horizontal poles a quarter-turn apart (G09/S49, G29/S49); height (G18/S49); distance from the axis (G09/S49).
- **Source:**
  - E. Hering, *Outlines of a Theory of the Light Sense*, tr. Hurvich & Jameson (Harvard UP, 1964), from work of 1872–1878 and 1905–1911 [PARTLY];
  - L. M. Hurvich & D. Jameson, *Psychol. Rev.* 64 (1957) 384–404, doi:10.1037/h0041403 [VERIFIED];
  - A. Hård & L. Sivik, "NCS—Natural Color System", *Color Res. Appl.* 6 (1981) 129–138, doi:10.1002/col.5080060303 [PARTLY: geometry via secondary sources];
  - A. H. Munsell, *A Color Notation* (1905) [VERIFIED];
  - A. R. Smith, "Color gamut transform pairs", *Comput. Graph.* 12(3) (1978) 12–19 [VERIFIED];
  - P. Gärdenfors, *Conceptual Spaces* (MIT Press, 2000) [PARTLY].
- **What it says:**
  - Hering describes every color by three opponent pairs: white–black, red–green, yellow–blue.
  - NCS builds on Hering's six elementary colors. White and black lie on the vertical axis. The four chromatic elementary colors sit at the cardinal points of the hue circle, with opposed pairs opposite each other, in a double cone. The quarter-turn spacing is a notational convention, not equal perceptual spacing.
  - Munsell places hue around, value up the axis, and chroma outward; he describes a sphere.
  - Smith's HSV hexcone measures hue and saturation along hexagons, "not along circles".
  - Gärdenfors uses the color spindle (hue circular, brightness vertical, intensity radial) as his central example.
- **Kind:** ANALOGY. It is a close one in coordinate form:
  - three axes, each with two opposed poles;
  - one vertical axis;
  - two horizontal axes read as directions around it, with the four poles a quarter-turn apart;
  - distance from the axis as a separate coordinate.
- **Where it differs:**
  - In a color solid the meaningful region is the *inside* (the colors that exist). In Obelisk, expressions lie *outside* the cone, and the interior is theoretical (§2).
  - The color axes belong to one sensory domain. Obelisk's axes must extend to any system (S28 item 5).
  - Color has no apex axiom and no residual volume.
  - Color solids are double cones, cylinders or irregular solids. Obelisk's is a single right cone with A at the apex.
- **In the record?** No.

### PW7. Measurement theory: what a "true scale" is

- **Obelisk element:** height as a true scale (G18/S49), and direction and departure as true scales (G29/S49).
- **Source:**
  - S. S. Stevens, "On the theory of scales of measurement", *Science* 103 (1946) 677–680, doi:10.1126/science.103.2684.677 [VERIFIED];
  - P. Suppes & J. L. Zinnes, "Basic measurement theory", in *Handbook of Mathematical Psychology* I (Wiley, 1963) 1–76, §1.3 p. 11 and Def. 33 p. 66 [VERIFIED];
  - D. H. Krantz, R. D. Luce, P. Suppes & A. Tversky, *Foundations of Measurement* I (Academic Press, 1971) [VERIFIED: bibliographic].
- **What it says:**
  - A scale's type is fixed by which re-labellings leave it equally valid:
    - nominal: any one-to-one re-labelling;
    - ordinal: any order-preserving one;
    - interval: x ↦ ax + b, with a > 0;
    - ratio: x ↦ ax, with a > 0;
    - absolute: the identity only.
  - A statement is *meaningful* only if its truth is constant under admissible scale transformations (Suppes & Zinnes, Def. 33).
  - An absolute scale admits only the identity (§1.3).
- **Kind:** SAME STRUCTURE for G18's argument. Under G18, if height were only ordinal, then every order-preserving re-labelling of heights would be admissible, yet residual volumes, and even L3's sign, would change under it. So on an ordinal height, statements about the gap would not be meaningful. That is exactly the meaningfulness criterion.
- **DERIVED consequences** (not ruled; they bear on QUESTIONS):
  - **Height.** It has two fixed, meaningful ends: 0 is the material end and 1 is A (G18). Any x ↦ ax + b other than the identity moves an end. In Stevens's terms, height is therefore an **absolute** scale, like probability.
  - **Direction.** "Which pole sits at 0° is labelling only" (G29), so rotations are admissible. Reflections are not, since one would swap input and output. Direction is a circular scale, fixed up to rotation.
  - **Departure.** Its zero (the surface) is meaningful, and its unit is fixed by the cone. So it is absolute too.
- **Where it differs:**
  - Measurement theory is about mapping observations to numbers through an empirical structure.
  - The theory's scales are theoretical. Where an expression lands is each application's mapping (G18).
- **In the record?** G18/S49 and G29/S49 (Will's "true scale"). Not cited.

### PW8. Gärdenfors's conceptual spaces

- **Obelisk element:** a space whose dimensions carry meaning; content placed in it; distance carries a graded relation.
- **Source:**
  - P. Gärdenfors, *Conceptual Spaces: The Geometry of Thought* (MIT Press, 2000) [PARTLY: the book's pages were not seen; content via review notes and his 2014 slides];
  - *The Geometry of Meaning* (MIT Press, 2014) [VERIFIED].
- **What it says:**
  - Concepts are represented geometrically through quality dimensions (some circular, such as hue) grouped into domains.
  - A natural property is a convex region of a domain.
  - Similarity decays with distance, following Shepard.
  - The 2014 book extends this to word meaning.
- **Kind:** ANALOGY.
- **Where it differs:**
  - Gärdenfors's spaces represent a cognizer's concepts. Obelisk's local space is defined by an axiom A and concerns any system (S28 item 5).
  - He has no reference cone, no apex axiom and no residual volume.
  - Convex regions are his criterion for natural properties. Obelisk uses none, though the convex hull is one candidate drawing rule (PW12).
  - His similarity is between two points. Obelisk's compatibility is between an expression and A, through departure (G24).
- **In the record?**
  - History only: `canonicle-desk/oversight/research/obelisk/sources/IDEATE1.md`, the older "Obeliscal semantics" source, lists "Gärdenfors's conceptual spaces" among "shape-and-rotation cousins".
  - That file marks the lineage "REPORTED and not checked". The canon-object scheme is not the foundation (companion §9, S36).

### PW9. Departure as a distance; compatibility as a graded relation

- **Obelisk element:** departure (G09/S49); compatibility strictly falls with departure, and is full at zero (G24/S51; A12; T12).
- **Source:**
  - R. N. Shepard, *Science* 237 (1987) 1317–1323, doi:10.1126/science.3629243 [VERIFIED];
  - L. A. Zadeh, "Fuzzy sets", *Inf. Control* 8 (1965) 338–353 [VERIFIED];
  - L. A. Zadeh, "The concept of a linguistic variable … I", *Inf. Sci.* 8 (1975) 199–249 [PARTLY: phrase confirmed in the 1973 memo];
  - L. A. Zadeh, "Fuzzy sets as a basis for a theory of possibility", *Fuzzy Sets Syst.* 1 (1978) 3–28, doi:10.1016/0165-0114(78)90029-5 [VERIFIED].
- **What it says:**
  - Shepard: the probability of generalizing from one stimulus to another decays exponentially with their distance in a psychological space.
  - Zadeh gives membership grades in [0, 1].
  - Zadeh calls the function that grades how well a value fits a linguistic term a **"compatibility function"**, c : U → [0, 1].
  - Zadeh reads a membership grade as "the compatibility of u with F".
  - Possibility is distinct from probability.
- **DERIVED (checked numerically):**
  - Within A's space (0 ≤ h ≤ 1), an expression's departure is √2 times its straight-line distance to the cone's surface, extended beyond the base.
  - Departure is measured horizontally, along the content's ray, rather than at right angles to the 45° surface. Hence the √2.
  - So departure is a true distance to the reference, up to the constant √2. In the matrix picture (PW3) it is exactly the distance from positive semidefiniteness.
- **Kind:**
  - SAME STRUCTURE for departure as a distance (DERIVED).
  - ANALOGY for compatibility. Like Shepard's gradient and Zadeh's graded membership, compatibility is a number in (0, 1], full at the reference and strictly falling with distance.
  - Zadeh's own word for a graded fit to a reference is "compatibility". That is a coincidence of vocabulary, not evidence of the same structure.
- **Where it differs:**
  - Shepard's law is an empirical law about learners, with a specific form (roughly exponential). The theory selects no formula (G24).
  - Zadeh's membership is a degree of belonging to a set. Obelisk's compatibility is a degree of fit to A, and it never becomes entailment (S31; Q20c line 6).
  - Shepard's distances come from data. Obelisk's departure is fixed by the cone.
- **In the record?** G24/S51 (Will's criterion). Not cited.

### PW10. Compatibility is not entailment: consistency versus consequence

- **Obelisk element:** S31, "Compatibility is not entailment".
- **Source:** H. B. Enderton, *A Mathematical Introduction to Logic*, 2nd ed. (Harcourt/Academic Press, 2001), ISBN 978-0-12-238452-3 [VERIFIED: bibliographic; section not confirmed].
- **What it says:** in standard logic, a sentence is *satisfiable together with* a theory if the two have a common model, and is *logically implied* if every model of the theory satisfies it. Most such sentences are not implied.
- **Kind:** INSPIRATION / standard logic. G24 settled compatibility geometrically and dropped the Statement and Follows predicates, so there is no formal correspondence now.
- **Where it differs:**
  - Logical consistency is all or nothing. Obelisk's applicability is all or nothing (Q20c line 5), but its compatibility is graded by departure (line 4).
  - A's content is never stated, so nothing can be shown to follow from A (G24).
- **In the record?** S31; older M8 (the Ω_A set picture, editor-proposed, history).

### PW11. The gap is a distance between sets

- **Obelisk element:** residual space and residual volume (S26; G08/S50; T9).
- **Source:** P. R. Halmos, *Measure Theory* (Van Nostrand, 1950), §40 "Measure rings", p. 168 [VERIFIED].
- **What it says:**
  - On sets of finite measure, ρ(E, F) = μ(E Δ F) is a metric once sets differing by measure zero are identified.
  - On the sets themselves it is a pseudometric.
  - The ring operations and μ are uniformly continuous in it (Thm 40.A).
- **DERIVED (no new assumptions):** the cone lies inside every state space (A5), so the symmetric difference of a state space and the cone is just the residual space. Hence:

  ```
  d(X, Y) := vol((X \ Y) ∪ (Y \ X))           volume of what is in one set but not the other
  cone ⊆ S  ⇒  d(S, cone) = vol(S \ cone)      the gap is the distance from the state space to the cone
  rawChange(W) = d(S_t′, cone) − d(S_t, cone)   how much closer to the cone the state space came
  |gap(σ₁) − gap(σ₂)| ≤ d(S₁, S₂)               the gap changes by no more than the state space itself moved
  gap(σ) = 0  ⇔  S = cone up to zero volume
  ```

  The fourth line is the triangle inequality. It is a theorem of the current rules.
  - **Proved in Lean** (research copy): `symmDiff_cone_eq_residual`, `residualVolume_eq_symmDiff`, `gap_change_le`.
- **Kind:** SAME STRUCTURE (an identity, given A5).
- **Where it differs:**
  - This distance ignores *where* the residual sits (height, direction). Very different state spaces can have the same gap. That fits S26, which keeps the aggregate distinct from single departures.
  - Other set distances, such as the Hausdorff distance (the farthest point), would give different numbers. None is ruled.
- **In the record?** G08/S50 and T9. The metric reading is not in the record.

### PW12. How to draw the state space: convex hulls and alpha shapes

- **Obelisk element:** the drawing rule for the state space, OPEN (§12; G08/S50). The only requirements are:
  - it contains the cone and every expression point;
  - it lies between heights 0 and 1;
  - it has finite volume.
- **Source:**
  - H. Edelsbrunner, D. G. Kirkpatrick & R. Seidel, *IEEE Trans. Inf. Theory* 29 (1983) 551–559, doi:10.1109/TIT.1983.1056714 [VERIFIED];
  - H. Edelsbrunner & E. P. Mücke, *ACM Trans. Graph.* 13 (1994) 43–72, doi:10.1145/174462.156635 [VERIFIED].
- **What it says:**
  - Alpha shapes generalize the convex hull.
  - A parameter α sets the level of detail, from the convex hull ("crude" shape) down to "fine" shapes that follow hollows in the point set.
- **DERIVED checks** (for EXTENSIONS, not theory):
  - The convex hull of the cone together with the expression points meets all three requirements. The layer 0 ≤ h ≤ 1 is convex, so the hull stays inside it, and the hull is bounded.
  - Moving an expression outward along its ray never shrinks the hull. The old point lies on the segment from the new point to the axis, and the axis is inside the cone.
- **Kind:** candidate methods for an open item. No correspondence is claimed.
- **Where it differs:**
  - The hull fills every hollow, so one far expression enlarges the state space over a wide region.
  - Alpha shapes follow hollows, but they need a chosen radius.
  - Either one would be a selected drawing rule, which §12 leaves open.
- **In the record?** §12 (open). The older record has the radial-boundary formula, the pyramid reference and cylinder envelopes (M19, M26; history).

---

## Part 3. Readings: L2, L3, V and the State Law

### PW13. L3's sign: Lyapunov functions and decreasing relative entropy

- **Obelisk element:** L3 > 0 exactly when the gap shrank (G12/S45; T6).
- **Source:**
  - H. K. Khalil, *Nonlinear Systems*, 3rd ed. (Prentice Hall, 2002), §4.1 [VERIFIED via course notes];
  - T. M. Cover & J. A. Thomas, *Elements of Information Theory*, 2nd ed. (Wiley, 2006), §4.4, p. 81 [PARTLY].
- **What it says:**
  - A Lyapunov function is zero at the reference point, positive elsewhere, and never increases along the motion. Its existence shows stability.
  - For Markov chains, the relative entropy to the stationary distribution never increases.
- **Kind:** ANALOGY.
  - The gap is zero only at the cone (PW11) and positive otherwise, and L3 > 0 exactly when it fell.
  - If the gap never grew along any history of some system, it would serve as a Lyapunov function for the cone as reference.
  - The theory claims nothing of the kind. The gap may grow (L3 < 0), and the governing dynamics are unselected (S27).
- **Where it differs:** a Lyapunov function is a property of a dynamics. L3 is a reading between two records, defined whatever the dynamics.
- **In the record?** The older record's r = −dg/dt (M3) and decaying q trajectory (M13); history.

### PW14. L2 as one system-level number: order parameters

- **Obelisk element:** L2 is the system-level scalar (S19), in [0, 1] (G03/S44), received and never computed (G14/S44). Will's explanation, not theory wording (G27/S48): "L2 is the collective expression of the collective content."
- **Source:**
  - L. D. Landau, *Zh. Eksp. Teor. Fiz.* 7 (1937) 19 [PARTLY: end page; he introduced the concept, the term is unconfirmed];
  - H. Haken, *Synergetics: An Introduction* (Springer, 1977), doi:10.1007/978-3-642-96363-6 [VERIFIED];
  - Y. Kuramoto, *Chemical Oscillations, Waves, and Turbulence* (Springer, 1984) [VERIFIED];
  - S. H. Strogatz, *Physica D* 143 (2000) 1–20, doi:10.1016/S0167-2789(00)00094-4 [VERIFIED].
- **What it says:**
  - Landau: a quantity that is zero in the symmetric phase and non-zero in the ordered phase.
  - Haken: long-living (slow) collective modes govern short-living ones.
  - Kuramoto and Strogatz: the order parameter r measures the phase coherence of a population of oscillators, near 1 when they move together and near 0 when they are scattered.
  - That many configurations give the same r (for example, rotating all phases together) is DERIVED here, not quoted.
- **Kind:** ANALOGY. Like an order parameter, L2 is one number for a whole system, and "different patterns can produce the same L2" (§3; S19), as many configurations give the same synchrony value.
- **Where it differs:**
  - L2 is received per window and never computed (G14). Order parameters are computed from the parts.
  - L2 = 0 with L1 = 1 is incompatible (S28 item 3). A zero order parameter is a legitimate state of a working system.
  - L2 belongs to an axiom A. Order parameters have no axiom.
  - Order parameters often have their own dynamics (Haken). L2 has none in the theory.
- **In the record?** §7 roots. Not cited.

### PW15. Missing is not zero: nulls and missing data

- **Obelisk element:**
  - §3: "Known zero and missing evidence are not interchangeable."
  - S28 item 2: "absence has no number."
  - Σ-0.2: known-or-missing encoded as `Option`.
- **Source:**
  - E. F. Codd, *ACM TODS* 4 (1979) 397–434, doi:10.1145/320107.320109 [PARTLY: null treatment confirmed via Biskup 1983];
  - D. B. Rubin, *Biometrika* 63 (1976) 581–592, doi:10.1093/biomet/63.3.581 [VERIFIED].
- **What it says:**
  - Codd's model marks a missing value with a null ("value at present unknown"), which is not any value.
  - Rubin gives the conditions ("missing at random", "observed at random") under which the process that caused missingness can be ignored in inference.
- **Kind:** SAME STRUCTURE for the encoding. A missing value is a separate marker, never a default 0.
- **Where it differs:**
  - Rubin's theory is about inference when data are missing, such as imputation. The theory forbids repairing missing evidence by invention (§3) and offers no imputation.
  - Codd's nulls bring a three-valued logic. The State Law instead gives typed verdicts with no number: Absent, Inoperative, Unsigned.
- **In the record?** §3, S28 and Σ-0.2. Not cited.

### PW16. Windows cut at switches: switched systems

- **Obelisk element:** windows are cut at every change of L1 (S42). T16 needs finitely many switches in every bounded stretch (G28).
- **Source:**
  - D. Liberzon, *Switching in Systems and Control* (Birkhäuser, 2003) [VERIFIED, via his 2023 review];
  - J. P. Hespanha & A. S. Morse, *Proc. 38th IEEE CDC* (1999) 2655–2660, doi:10.1109/CDC.1999.831330 [VERIFIED].
- **What it says:**
  - Liberzon states the standard convention: finitely many switches on every bounded interval.
  - Hespanha and Morse's average-dwell-time class implies it, without stating it separately.
- **Kind:** SAME STRUCTURE for T16's condition. It is the standard "finitely many switches on every bounded interval" assumption.
- **Where it differs:**
  - In control theory, switching selects among dynamics. L1's switching only says whether A is operative, with no dynamics attached.
  - The theory does not assume the condition. It is stated where used (G28).
- **In the record?** G28 and T16.

### PW17. A defines its space: geometry from axioms

- **Obelisk element:** S10, S23 ("If the axiom under operative observation changes, so too does the interior space, definitionally"); A1 (proved in Lean).
- **Source:**
  - R. Bonola, *Non-Euclidean Geometry* (Open Court, 1912) [VERIFIED];
  - E. Beltrami, *Giorn. Mat.* 6 (1868) 284–312 [VERIFIED];
  - D. Hilbert, *Grundlagen der Geometrie* (Teubner, 1899) [VERIFIED].
- **What it says:**
  - Replacing the parallel postulate yields Lobachevsky–Bolyai geometry.
  - Beltrami gave a Euclidean model of it, from which relative consistency follows. That was not his stated aim.
  - Hilbert's axioms implicitly define their primitives *up to structure*: any system of objects satisfying them counts. They do not fix what the objects are.
- **Kind:** ANALOGY / INSPIRATION. In geometry, changing one axiom (the parallel postulate) gives a different space. One does not keep the old space under a new axiom.
- **Where it differs:**
  - In geometry the axioms are sentences, and the space is a model of them. In Obelisk, A is one local axiom whose content the theory never states (G24).
  - Every local space carries the same reference cone (G10), and cross-axiom comparison is deferred.
- **In the record?** S10, S11, S23 and A1. Not cited.

---

## Part 4. Agents

### PW18. Lyapunov stability and Milnor's attractor: the agent definition

- **Obelisk element:** G27/S48, Will's formal wording (2026-10-11): "an agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed."
- **Source:**
  - A. M. Lyapunov, "The general problem of the stability of motion" (1892), tr. A. T. Fuller, *Int. J. Control* 55(3) (1992) 531–772, doi:10.1080/00207179208934253 [PARTLY: his own term for asymptotic stability is unconfirmed];
  - J. Milnor, "On the concept of attractor", *Commun. Math. Phys.* 99 (1985) 177–195, doi:10.1007/BF01212280, with correction 102 (1985) 517–519 [VERIFIED];
  - H. K. Khalil, *Nonlinear Systems*, 3rd ed. (2002), Def. 4.1 [VERIFIED via course notes].
- **What it says:**
  - An equilibrium is *stable* if motions starting near it stay near it, and *asymptotically stable* if they also converge to it (Khalil, Def. 4.1).
  - Milnor defines an attractor as a closed set whose "realm of attraction" (the points whose motion ends up in it) has positive measure, and which is minimal in that respect.
  - Attractors may be points, closed cycles or more complex sets.
  - Milnor notes that Lyapunov stability alone is not enough to make something an attractor.
- **Mapping:**
  - Let x(t) be the configuration of the agent's cluster at moment t, that is, the places of its expressions.
  - Let r be the reference state.
  - "Tends toward that state" is attractivity.
  - "Returns to it when disturbed" is stability together with attractivity after a disturbance.
  - Both together make *asymptotic stability*:

  ```
  Stable(r)     := ∀ε>0 ∃δ>0: d(x(t₀), r) < δ ⇒ ∀t ≥ t₀, d(x(t), r) < ε    start close enough, stay close
  Attractive(r) := ∃δ>0: d(x(t₀), r) < δ ⇒ d(x(t), r) → 0              start close enough, converge
  GoalDirected  ⟺  Stable(r) ∧ Attractive(r)                          asymptotic stability, under the mapping
  ```

- **Kind:** SAME STRUCTURE under this mapping, but only once three things are supplied that the theory does not yet supply:
  - (a) a dynamics that generates the pattern (S27 leaves it unselected; Σ-S16);
  - (b) a distance d between configurations of expressions (none is ruled);
  - (c) moments with enough structure for convergence (G04 allows any linear order).
- **Where it differs:**
  1. **"A reference state" is a single state.** Milnor's attractors also include closed cycles and more complex sets. As worded, the definition covers point attractors only. This goes to Will as **Q1**.
  2. In the theory, GoalDirected is primitive and has no test (Σ-P14). Lyapunov theory gives a test only once (a)–(c) are supplied.
  3. A state is *all* expressions at a moment (G21). An agent's reference concerns only its own cluster's expressions, so the mapping needs a state restricted to a cluster (ADDED).
  4. The definition does not say how large a disturbance the agent survives, i.e. its basin. Lyapunov theory separates local from global stability.
- **In the record?** G27/S48. Not cited.

### PW19. Goal-directedness without purpose: from "teleology" to "teleonomy"

- **Obelisk element:** "'Goal-directed' means the same thing" (G27/S48). Will's Q10 explanation: "things across all domains express some sort of intention or goal directedness. this says nothing of consciousness."
- **Source:**
  - A. Rosenblueth, N. Wiener & J. Bigelow, *Philos. Sci.* 10 (1943) 18–24, doi:10.1086/286788 [VERIFIED];
  - G. Sommerhoff, *Analytical Biology* (Oxford UP, 1950) [VERIFIED];
  - C. S. Pittendrigh, in *Behavior and Evolution* (Yale UP, 1958) 390–416 [VERIFIED];
  - E. Mayr, *Boston Stud. Philos. Sci.* 14 (1974) 91–117 [PARTLY: the "program" wording is confirmed from his later versions];
  - E. Nagel, *J. Philos.* 74 (1977) 261–279, doi:10.2307/2025745 [VERIFIED];
  - D. W. McShea, *Biol. Philos.* 27 (2012) 663–684, doi:10.1007/s10539-012-9326-2 [VERIFIED];
  - D. W. McShea, *Stud. Hist. Philos. Biol. Biomed. Sci.* 58 (2016) 64–72 [VERIFIED];
  - G. Babcock & D. W. McShea, *Synthese* 199 (2021) 8755–8780 [VERIFIED];
  - **F. Heylighen, an attractor-based account of goal-directedness: UNVERIFIED** (known only from McShea, *Synthese* 201:178, 2023; title, year and venue not checked).
- **What it says:**
  - Rosenblueth, Wiener and Bigelow: purposeful behavior is behavior directed to "a final condition". Within purposeful behavior they separate kinds by a mechanism, in their word "feed-back".
  - Sommerhoff: "directive correlation" as an objective criterion for goal-directedness.
  - Pittendrigh coined "teleonomic" (p. 394), for end-directedness without purpose.
  - Mayr: a teleonomic process owes its goal-directedness to a program.
  - Nagel: a goal-directed process is *persistent* and *plastic*, and its controlling variables are mutually independent over their normal range.
  - McShea defines persistence as returning to past trajectories after errors, and plasticity as reaching the same trajectory from different starting points. He explains both by "upper direction": a larger containing structure, later called a field, that directs the entity. He uses "return" language, not attractors, and in 2023 contrasts his view with Heylighen's attractor-based one.
- **Kind:** ANALOGY.
  - McShea's persistence ("returning … after errors") and plasticity ("from different starting points") are close to "returns to it when disturbed" and "tends toward that state".
  - The closest match in form is probably Heylighen's attractor account, which is UNVERIFIED here and must be checked before it is relied on.
  - This literature, like Will's wording, moves goal-directedness from purpose to dynamics.
- **Where it differs:**
  - Mayr requires a program. Obelisk requires none.
  - Rosenblueth, Wiener and Bigelow define purpose by the goal, then sort purposeful behavior by a mechanism. Their word for it, "feed-back", is barred from theory statements. Obelisk's definition names no mechanism.
  - McShea puts the cause in an enclosing field. Obelisk's definition says nothing about the cause. McShea's "upper direction" has only a structural echo in nested agents (ANALOGY).
  - Nagel's third condition, independent controlling variables, has no counterpart in Obelisk.
  - These works concern organisms and artifacts. Obelisk's definition, stated through attractors, extends to any system (S28 item 5).
- **In the record?** G27/S48. Not cited.

### PW20. A reference that holds, moves, or cycles: homeostasis, allostasis, rheostasis

- **Obelisk element:** the agent's reference state (G27/S48).
- **Source:**
  - W. B. Cannon, *Physiol. Rev.* 9 (1929) 399–431, doi:10.1152/physrev.1929.9.3.399 [VERIFIED];
  - W. B. Cannon, *The Wisdom of the Body* (Norton, 1932) [VERIFIED];
  - P. Sterling & J. Eyer, in *Handbook of Life Stress, Cognition and Health* (Wiley, 1988) 629–649 [VERIFIED];
  - P. Sterling, *Physiol. Behav.* 106 (2012) 5–15, doi:10.1016/j.physbeh.2011.06.004 [VERIFIED];
  - N. Mrosovsky, *Rheostasis* (Oxford UP, 1990) [VERIFIED via secondary];
  - M. C. Moore-Ede, *Am. J. Physiol.* 250 (1986) R737–R752 [PARTLY].
- **What it says:**
  - Cannon coined "homeostasis" in 1926 and defined it in 1929: coordinated processes that maintain steady states.
  - Sterling and Eyer: allostasis is "stability through change", with shifting set points. Sterling (2012) frames it as predictive regulation.
  - Mrosovsky: rheostasis, regulated levels that change.
  - Moore-Ede: predictive homeostasis, i.e. responses timed by the daily clock to anticipate predictable challenges. His abstract does not say that the reference itself oscillates.
- **Kind:** ANALOGY.
  - Homeostasis matches an agent whose reference state holds.
  - Allostasis and rheostasis match a reference that itself moves.
  - Circadian, predictive regulation suggests, without stating it, a reference that repeats in a daily cycle.
- **Where it differs:** these are physiological, and usually explained by a mechanism the theory does not use. They raise two questions the definition leaves open:
  - Can an agent's reference move over time?
  - Can it be a cycle? (Q1.)
- **In the record?** No.

### PW21. Agents within agents

- **Obelisk element:** "Agents may contain smaller agents"; "the theory names no smallest unit" (G27/S48, Q10b).
- **Source:**
  - H. A. Simon, *Proc. Am. Philos. Soc.* 106 (1962) 467–482, jstor.org/stable/985254 [VERIFIED];
  - J. H. Holland, *Daedalus* 121(1) (1992) 17–30 [VERIFIED];
  - J. H. Holland, *Hidden Order* (Addison-Wesley, 1995) [PARTLY: "meta-agents" via secondary sources];
  - M. Kirchhoff, T. Parr, E. Palacios, K. Friston & J. Kiverstein, *J. R. Soc. Interface* 15 (2018) 20170792, doi:10.1098/rsif.2017.0792 [VERIFIED].
- **What it says:**
  - Simon: complex systems tend to be hierarchic, built of subsystems that are themselves hierarchic, and "nearly decomposable".
  - Holland: aggregation of agents into higher-level agents.
  - Kirchhoff et al.: Markov blankets of Markov blankets, nested from cells to organisms.
- **Kind:** ANALOGY. Simon is the closest "system architecture" root (§7).
- **Where it differs:** each source nests by a different criterion, and Obelisk's is none of them:
  - Simon nests by strength of interaction.
  - Holland nests rule-following adaptive agents.
  - Kirchhoff et al. nest statistical boundaries.
  - Obelisk nests only by each level showing its own attractor pattern.
- **In the record?** G27/S48 (Q10b). Not cited.

### PW22. Other attractor accounts of persistent systems

- **Obelisk element:** agents (G27/S48).
- **Source:**
  - F. G. Varela, H. R. Maturana & R. Uribe, *BioSystems* 5 (1974) 187–196 [VERIFIED];
  - H. R. Maturana & F. J. Varela, *Autopoiesis and Cognition* (Reidel, 1980) [VERIFIED];
  - W. R. Ashby, *Design for a Brain* (Chapman & Hall, 1952) [VERIFIED];
  - J. J. Hopfield, *PNAS* 79 (1982) 2554–2558, doi:10.1073/pnas.79.8.2554 [VERIFIED];
  - K. Friston, "Life as we know it", *J. R. Soc. Interface* 10 (2013) 20130475, doi:10.1098/rsif.2013.0475 [VERIFIED].
- **What it says:**
  - Autopoiesis: a network of processes that produces its own components and, by specifying "the topological domain of its realization", its own boundary.
  - Ashby: adaptive behavior keeps essential variables within limits. Ultrastability is the second-order mechanism that switches parameters until it does.
  - Hopfield: stored memories are stable states, and the network's motion is "dominated by attractors" while an energy decreases.
  - Friston: under ergodicity, a system with a Markov blanket has a random global attractor; living systems "revisit a limited number of states".
- **Kind:** ANALOGY.
- **Where it differs:**
  - Autopoiesis requires a system to produce its own components and boundary, much more than an attractor does.
  - Ashby's ultrastability is a two-level mechanism.
  - Hopfield networks are one specific dynamics with an energy (Lyapunov) function. They are the clearest neural-systems root (§7).
  - Friston's account is statistical. It needs probability densities, a Markov blanket and a generative model.
  - Obelisk's agent needs none of these.
- **In the record?** Neural systems are named as a root (§7). Not cited.

---

## Part 5. Open items: stigmergy, cycles, H1, work

### PW23. Stigmergy

- **Obelisk element:** the retained open conjecture (S34; S37): "Work changes a shared object or environment, and that change affects subsequent work. Its formal integration and proof remain open."
- **Source:**
  - P.-P. Grassé, *Insectes Sociaux* 6 (1959) 41–80, doi:10.1007/BF02223791 [VERIFIED];
  - G. Theraulaz & E. Bonabeau, *Science* 269 (1995) 686–688 [VERIFIED];
  - G. Theraulaz & E. Bonabeau, *Artificial Life* 5 (1999) 97–116, doi:10.1162/106454699568700 [VERIFIED];
  - F. Heylighen, *Cogn. Syst. Res.* 38 (2016) 4–13, doi:10.1016/j.cogsys.2015.12.002 [VERIFIED];
  - E. Bonabeau, M. Dorigo & G. Theraulaz, *Swarm Intelligence* (Oxford UP, 1999) [VERIFIED];
  - J. Werfel, K. H. Petersen & R. Nagpal, *Science* 343 (2014) 754–758, doi:10.1126/science.1245842 [VERIFIED];
  - F. J. Odling-Smee, K. N. Laland & M. W. Feldman, *Niche Construction* (Princeton UP, 2003) [VERIFIED].
- **What it says:**
  - Grassé coined "stigmergy" for termite nest building, where coordination comes from the construction itself rather than from the workers. A secondary extract gives his line "L'ouvrier ne dirige pas son travail, il est guidé par lui."
  - Theraulaz and Bonabeau (1995): simple agents on a lattice build coherent structures by reacting to local configurations of what is already built. In 1999 they distinguish quantitative from qualitative stigmergy.
  - Heylighen defines stigmergy as a mechanism of indirect coordination in which "the trace left by an action in a medium stimulates a subsequent action".
  - Werfel et al.: robots coordinate "via the shared environment", and their low-level rules guarantee production of a specified structure.
  - Niche construction: organisms modify sources of selection in their environment, and the modified environment is inherited.
- **Kind:**
  - The conjecture's wording has the same structure as Heylighen's general definition, with "work" for "action" and "shared object or environment" for "medium".
  - Grassé is the term's origin (INSPIRATION). The record itself names the connection stigmergy (companion §10, S37).
  - A *formal* equivalence cannot yet be stated, because the theory has no form for work (S34, S41; LEAN.md §4).
- **Where it differs:**
  - The conjecture's "shared object or environment" is not yet tied to anything in the theory. The state space is one candidate (EXTENSIONS).
  - The literature specifies response rules, such as thresholds and templates. The theory has none.
  - Niche construction acts across generations, through selection. It is a slower analog.
- **In the record?** C21; S34; S37; companion §10.

### PW24. Endogenous cycles and internal motion

- **Obelisk element:** retained statement (S34): "Internal motion, directional circulation, and endogenous cycles appear as strong unproved implications in the source. Their mapping remains unresolved."
- **Source:**
  - S. H. Strogatz, *Nonlinear Dynamics and Chaos* (1994; 2nd ed. 2015), ch. 7 [PARTLY];
  - A. M. Zhabotinsky, *Chaos* 1 (1991) 379–386, doi:10.1063/1.165848 [VERIFIED];
  - I. Prigogine, *Science* 201 (1978) 777–785 [VERIFIED];
  - A. T. Winfree, *The Geometry of Biological Time* (Springer, 1980) [VERIFIED];
  - L. Glass & M. C. Mackey, *From Clocks to Chaos* (Princeton UP, 1988) [VERIFIED].
- **What it says:**
  - A limit cycle is an isolated closed trajectory. A stable one attracts nearby motion and models a self-sustained oscillation.
  - Chemical oscillations (Belousov–Zhabotinsky) are sustained only in an open flow reactor; in a closed one they die out.
  - Winfree treats biological rhythms as attracting cycles. Caveat: a critically timed stimulus can abolish the rhythm, so return holds only within the cycle's basin.
- **Kind:** ANALOGY.
- **Where it differs:**
  - These are dynamics with selected laws. Obelisk has none (S27).
  - The literature suggests one precise place for endogenous cycles: as attractors that are cycles rather than points (PW18; Q1).
- **In the record?** C20; S34; companion §10.

### PW25. H1: approached, never reached

- **Obelisk element:** H1 (Will, G25/S50): "the surface is an asymptotic limit", encoded in Lean as "the gap is never zero".
- **Source:**
  - S. P. Bhat & D. S. Bernstein, *SIAM J. Control Optim.* 38 (2000) 751–766, doi:10.1137/S0363012997321358 [PARTLY: full text blocked];
  - G. Teschl, *Ordinary Differential Equations and Dynamical Systems* (AMS, 2012), §6.3 [VERIFIED];
  - H. K. Khalil (2002), Thm 3.1 [VERIFIED via course notes];
  - L. Masanes & J. Oppenheim, *Nat. Commun.* 8 (2017) 14538, doi:10.1038/ncomms14538 [VERIFIED];
  - W. Nernst (1906; 1926) [VERIFIED], and Nernst (1912) [PARTLY];
  - F. L. Curzon & B. Ahlborn, *Am. J. Phys.* 43 (1975) 22–24 [VERIFIED];
  - N. Shiraishi, K. Saito & H. Tasaki, *Phys. Rev. Lett.* 117 (2016) 190601 [PARTLY];
  - A. Bérut et al., *Nature* 483 (2012) 187–189, doi:10.1038/nature10872 [VERIFIED].
- **What it says:**
  - With a Lipschitz rate law, solutions are unique (Khalil, Thm 3.1), and different orbits never meet. So a motion that is not at rest never reaches a rest point (Teschl §6.3).
  - Bhat and Bernstein: arriving at an equilibrium in finite time requires a rate law that is *not* Lipschitz there. That is necessary, not sufficient.
  - Masanes and Oppenheim: absolute zero cannot be reached in finitely many steps or finite time, and they bound how close one can get.
  - Curzon and Ahlborn: an engine run at maximum power has efficiency below Carnot. Shiraishi, Saito and Tasaki: an engine with non-zero power never reaches Carnot efficiency.
  - Bérut et al.: the heat of erasing a bit "saturates at the Landauer bound in the limit of long erasure cycles".
- **DERIVED (standard ODE theory):** suppose the gap obeys a rate law that never changes infinitely sharply. Then a positive gap can never reach zero:

  ```
  g′(t) = f(t, g(t))                      the gap's rate depends on the moment and the gap
  |f(t, a) − f(t, b)| ≤ L·|a − b|         the rate changes at most proportionally as the gap changes
  f(t, 0) ≥ 0                             at zero gap the gap cannot turn negative (forced by T9, gap ≥ 0)
  ⇒ g(t₀) > 0 → g(t) ≥ g(t₀)·e^(−L(t−t₀)) > 0 for all t ≥ t₀     H1 holds
  ```

  The proof: f(t, g) ≥ −L·g, so g·e^(Lt) never decreases. Finite-time arrival needs a rate that is not Lipschitz at zero; for example, g′ = −c√g reaches zero at t = 2√g₀ / c.
  - **Proved in Lean** (research copy): `gap_lower_bound` and `H1_of_lipschitz`. All their conditions are hypotheses of the theorem; none is asserted.
- **Kind:**
  - SAME STRUCTURE under that condition. H1 follows for every gap history of that kind. It can fail only if the rate law is not Lipschitz at zero, or if the gap jumps.
  - ANALOGY for the third law, the Carnot limit and the Landauer limit. Each is a limit that is approached but not attained with finite time or cost.
- **Where it differs:**
  - The ODE argument needs moments to be real numbers and the gap to change continuously. Those are application choices; G04 allows any linear order. With step-by-step moments, one step can jump to zero unless the step law forbids it.
  - The physical limits concern temperature, efficiency and heat. No physical quantity is identified with the gap (S30; §7).
- **In the record?**
  - G25 (H1).
  - Older M6 (history): "strictly positive gap at every finite modeled time … A limit may approach 0 without any finite state reaching it."
  - IA817 (history): the black-hole analogy corrected to asymptotic approach.

### PW26. Work, energy and residual: the costs of ordering

- **Obelisk element:** §5 (S30):
  - "Density describes the energy required to reduce a unit of residual space."
  - "The same change in residual volume can require different work."
- **Source:**
  - R. Landauer, *IBM J. Res. Dev.* 5 (1961) 183–191, doi:10.1147/rd.53.0183 [PARTLY: kT ln 2 seen via secondary sources];
  - C. H. Bennett, *Int. J. Theor. Phys.* 21 (1982) 905–940, doi:10.1007/BF02084158 [VERIFIED];
  - L. Szilard, *Z. Phys.* 53 (1929) 840–856 [PARTLY];
  - Z. Rant, *Forsch. Ingenieurwes.* 22(1) (1956) 36–37 [VERIFIED];
  - E. Sciubba & G. Wall, *Int. J. Thermodynamics* 10 (2007) 1–26 [VERIFIED];
  - M. Esposito & C. Van den Broeck, *EPL* 95 (2011) 40004, doi:10.1209/0295-5075/95/40004 [VERIFIED];
  - E. Schrödinger, *What Is Life?* (Cambridge UP, 1944) [PARTLY].
- **What it says:**
  - Landauer: logically irreversible operations have a minimum heat cost, about kT ln 2 per erased bit.
  - Bennett: logically reversible computation can approach zero dissipation; erasure is the irreversible step. Szilard had put the cost on measurement; Bennett moved it to erasure.
  - Exergy, Rant's word: the maximum useful work obtainable as a system comes to equilibrium with a reference environment. It is zero at that reference, and destroyed by irreversibility.
  - Esposito and Van den Broeck: a non-equilibrium state's free energy exceeds the equilibrium value by kT times its relative entropy to equilibrium.
  - Schrödinger: an organism "feeds upon negative entropy".
- **Kind:** ANALOGY.
- **A warning about direction:**
  - In thermodynamics, moving *toward* the reference state (equilibrium) releases work, and moving *away* costs work.
  - In Obelisk, reducing the residual space, i.e. moving toward the surface, is what *requires* energy (S30).
  - So the reference surface is not like an equilibrium that a system falls into. The closer thermodynamic analog runs the other way: reducing residual resembles ordering or erasing, which costs work (Landauer, Szilard, Schrödinger).
  - If a thermodynamic map is ever named, this direction must be checked first.
- **Where it differs:**
  - The theory selects no energy unit, aggregation rule or driving law (S30).
  - Older M7 (history): "No physical entropy law is obtained by naming intellectual effort energy."
  - The record already scopes Landauer: it "applies to specified irreversible physical erasure, not every bit change" (canonicle-desk `reviews/prior-artifacts.md`, history).
- **In the record?** S30; older M7; prior-artifacts review (history).

### PW27. Persistence against disorder

- **Obelisk element:** whether keeping the gap small needs continuing work (§5 leaves it open); agents as patterns that keep returning (G27/S48).
- **Source:**
  - I. Prigogine, *Science* 201 (1978) 777–785 [VERIFIED];
  - G. Nicolis & I. Prigogine, *Self-Organization in Nonequilibrium Systems* (Wiley, 1977) [VERIFIED];
  - I. Prigogine, *Introduction to Thermodynamics of Irreversible Processes* (1955) [PARTLY];
  - K. Friston, *Nat. Rev. Neurosci.* 11 (2010) 127–138, doi:10.1038/nrn2787 [VERIFIED].
- **What it says:**
  - Prigogine: far from equilibrium, irreversible processes can create ordered "dissipative structures", which are kept up by exchanges of energy and matter.
  - Minimum entropy production holds only near equilibrium, and only approximately.
  - Friston: systems that persist "resist a natural tendency to disorder" by minimizing a variational free energy, which bounds surprise. Such systems occupy a small number of states.
- **Kind:** ANALOGY.
- **Where it differs:**
  - Both are physical or statistical theories with selected laws and quantities. Obelisk selects none (S27, S30).
  - Friston's "free energy" is information-theoretic and concerns a system's model of its world. Obelisk's agents need no model.
- **In the record?** Thermodynamics and neural systems are named roots (§7). Not cited.

---

## Part 6. Roots and applications

### PW28. "Collective consciousness"

- **Obelisk element:** §7 names collective consciousness as a root. Will's G27/S48 explanation (not theory wording): "L2 is the collective expression of the collective content."
- **Source:** É. Durkheim, *De la division du travail social* (Alcan, 1893), Book I, ch. 2 [VERIFIED].
- **What it says:**
  - The *conscience collective* is the totality of beliefs and sentiments common to the average members of a society. It forms a system with its own life.
  - Simpson translated it "collective or common conscience"; later translations give "consciousness".
- **Kind:** INSPIRATION at most.
- **Where it differs:**
  - Durkheim writes about human societies and their beliefs. Theory language may not use beliefs or people (S28 item 5).
  - "'Consciousness' says nothing about what is conscious" (S28 item 5).
- **In the record?** §7.

### PW29. Falsifiability: prior work for the *application*, not the theory

- **Obelisk element:** the causal-logical application (S39). In it:
  - height is read as inverse falsifiability;
  - falsifiability is Inapplicable at the apex.
- **Source:**
  - K. R. Popper, *The Logic of Scientific Discovery* (Hutchinson, 1959), ch. VI, §§32–33 [VERIFIED];
  - I. Lakatos, in *Criticism and the Growth of Knowledge* (Cambridge UP, 1970) 91–196 [PARTLY];
  - W. V. O. Quine, "Two dogmas of empiricism", *Philos. Rev.* 60 (1951) 20–43, doi:10.2307/2181906 [VERIFIED].
- **What it says:**
  - Popper compares degrees of falsifiability through classes of potential falsifiers.
  - Lakatos: a research programme has a hard core shielded from refutation, and a protective belt that takes the tests.
  - Quine: knowledge is a "field of force" that meets experience at the periphery, with general laws "relatively centrally located". The phrase "web of belief" is from Quine & Ullian (1970), not from this essay.
- **Kind:** ANALOGY, for the application only.
  - An apex beyond falsification resembles Lakatos's hard core.
  - Low, most testable heights resemble Quine's periphery.
  - Popper supplies degrees of falsifiability.
- **Where it differs:**
  - These concern scientific theories and beliefs.
  - S39: "Falsifiability is not the theory's definition of height." Nothing here enters the theory.
- **In the record?** S39; applications companion; older M1, M5, M30, M31 (history).
