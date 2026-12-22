# Results: the cone as the valid tables, a boundary that keeps them valid, a fold that drives itself, and when the boundary's view predicts itself

**tracker #225.** Checked numbers show the arithmetic is right; they do not show that any model here is your theory. Everything here is candidate mathematics. Nothing is adopted, and no text of the theory, no rule and no existing Lean module has changed.

Agent-written, 2026-11-14, by the worker session on branch `claude/stokes-hermitian-cone-c382c2` (base `c0ac4efc`), on your pasted mission of today (a paste; its wording is not yours). The Lean was written by the Lean specialist (alpha-trion, on Opus) to the statement list in [LEAN-BRIEF.md](LEAN-BRIEF.md), which was written here; everything else was derived and checked in this session. The independent review is [review.md](review.md) (pass with changes: no blocking finding, 5 major, 11 minor). It read commit `56200055`; this file is the state after its findings were applied, and what was done about each is in the review log at the end.

*Continued (2026-11-14, second mission):* whether the fold gives a two-by-two table at all is taken up in [FOLD-INFORMATION-MAP.md](FOLD-INFORMATION-MAP.md). Nothing below is changed by it; it sharpens the last sentence of section 7 (the one bit belongs to the closed surface's two sheets, not to the solid cone) and explains why the pictures listed under "Which picture each result lives in" have to stay separate.

Three words are used for how a statement is backed. **Lean**: compiled in [StokesCone.lean](../../../theory/proofs/lean/Obelisk/StokesCone.lean) (90 theorems) or [FoldClosure.lean](../../../theory/proofs/lean/Obelisk/FoldClosure.lean) (15 theorems), no `sorry`, standard axioms only. **Checked**: a numbered check in [verify_breakthrough.py](verify_breakthrough.py) (66 checks, all pass; 69 planted errors, all caught). **By hand**: a proof written here and not machine checked.

## In plain words

### 1. The cone, read as "which tables give no negative value"

Take four numbers: a total, and an arrow with three components. They can be written as a two-by-two table of numbers (the formula is in section A). Feed the table any pair of weights and it gives back a value. Call the table valid when that value is never negative. The result is that the table is valid exactly when the arrow is no longer than the total. Draw the total downward from A and the arrow's length outward from the centre line, and the valid tables are your cone with its 45° side. On the centre line the arrow has no length. On the side the arrow is exactly as long as the total. Outside, the arrow is longer than the total and the table gives a negative value, whose worst case is minus half the departure. With the total set to 1 − h this is last week's result (the cone as the tables of a fact with three outcomes) with one more sideways direction for the arrow. The old picture is one flat slice of the new one, and nothing about its shape changes.

The cone then has five kinds of point, each a different kind of table: at A's own level with no arrow, the table of all zeros; on the centre line, the perfectly even table; inside, a table whose two values are both positive; on the side, a table with one value zero, which is the same as a table built from a single pair of numbers; outside, a table with a negative value. All of this is in Lean. One thing differs from last week: there, the side also held some mixed tables. Here the side is exactly the single-pair tables and nothing else.

### 2. The two arms and the mirror, as arithmetic on the table

![One flat slice: a place outside the cone, its two arms, the nearest valid table and the mirror point](pic-arms.svg)

Take the place at depth 0.5 and distance 0.8, departure 0.3. Its table has the values 0.65 and −0.15. The arm straight down adds the same amount to both values until the negative one reaches zero: it raises the total by 0.3 and leaves the arrow alone. The arm straight across shortens the arrow by 0.3 until the negative value reaches zero and leaves the total alone. So the two arms are the two pure ways of repairing an invalid table, each costs exactly the departure in its own direction, and that equal cost is the 45°. Three more exact facts came out. Half the sum of the two landings is the place's own table with its negative value set to zero, and that is also the valid table nearest to it; this is what the even split of the two arms amounts to. (The formula for the half sum is in Lean. That it is the table with the negative value removed is one line of algebra by hand. That it is the nearest valid table is a standard fact, checked here by a direct search.) The mirror point of last week (swap distance and depth) is the table with the sign of the negative value flipped (Lean). And the table's total is the depth below A, the sum of the sizes of its two values is the distance from the centre line, so the departure is the second minus the first (Lean for the totals; the sum of sizes by hand).

### 3. Two different 45° angles

The 45° of the cone's side says that on the side the arrow is as long as the total. That is true of every single-pair table, whichever way its arrow points. The other 45° is one particular single pair: equal parts of two components that stand at right angles to each other. Its arrow does not sit at 45° to anything in the cone. It sits at 90° to the axis of the two components, because the angle between components doubles when it is drawn as an arrow: 0° stays 0°, 45° becomes 90°, and two components at right angles become opposite arrows. So the two 45°s are different statements: one is about every point of the side, the other is about where one state sits on it.

### 4. What one reading axis sees, and what it cannot

Pick a reading axis. All it can see of a state is the arrow's shadow on it: the arrow's length (relative to the total) times the cosine of the angle between them. Two entropies come apart. The entropy the axis sees is that of a coin with bias set by the shadow. The state's own entropy is that of a coin with bias set by the arrow's full length. The state's own entropy is never more than what the axis sees, and neither exceeds one bit. The gap between them is zero exactly when the arrow lies along the axis (either way) or there is no arrow, and it is one whole bit exactly when a full-length arrow lies at right angles to the axis. The mission's pair shows it. One is a single-pair table with equal parts of both components, so its arrow has full length and lies at right angles to the reading axis (call it the sideways state). The other is the perfectly even table, with no arrow (the even mixture). Both look like a fair coin to the axis (one bit each), while the first has no entropy of its own and the second has one bit. A state between: arrow of relative length 0.8 at 60° to the axis is seen with 0.881 bits, holds 0.469, and hides 0.412. This theorem is in Lean. The gap is also, exactly, the standard measure of how far one state is from another (it is called relative entropy), taken between the state and what is left of it when its sideways part is removed.

If the headline number is read as that shadow, length times cosine (the mission's candidate reading; it is not approved, and activation stays given from outside), then a zero has three different causes that the number alone cannot tell apart: nothing there at all; something there with no arrow; an arrow at right angles to the axis. The approved text already keeps such cases apart in its own way: it gives no reading when activation is zero, and says of a zero reading that it "does not establish that no dynamics occurred". What this adds is a size for the third case. With the shadow at zero, what is hidden is 1 minus the entropy of a coin with bias (1 + sideways length)/2: nothing when there is no arrow, rising steadily to one bit for a full-length sideways arrow.

### 5. Is the cone only a drawing, or does it move?

It depends on what the boundary acts on, and the answer is exact both ways.

Suppose, as a candidate model and not as yours, that what meets the boundary is a wave with two components, and that the table at a boundary point records how much of each component the inside holds there and how the two hang together. If the boundary acts on the wave itself (it sends back part of each component, takes in part, loses part, in any proportions and with any mixing between the two components), and the inside loses and turns the wave in the same way, then the inside's table stays valid, for as long as the law has a solution, without any clipping. This holds whatever arrives, as long as what arrives is itself a valid table, and it holds when the boundary and the losses depend on the inside's own state in any way at all. In that sense the cone is not only a drawing: this kind of coupling cannot leave it. In this law what arrives equals what is sent back plus what is taken in plus what is lost at the boundary, each part never negative. That is bookkeeping, true by the way the last part is defined, and not evidence for anything.

If instead the law is written on amounts (a rate for the total, rates for the arrow), the cone is kept exactly when a stated inequality holds. In the plainest case it reads: the arrow must fade at least as fast as the total. A law that drains the total faster than the arrow pushes the state out through the side at a time that can be written down (from relative length 0.5, with the total fading at rate 1 and the arrow at 0.7, at time 2.31). The instrument used in the records has no arrow, so for it the question never arises.

Two cautions. Staying in the cone is weaker than being built from wave-level steps: there are laws that keep every table valid and still cannot be built that way (fading one component of the arrow and leaving the rest alone is the simplest), and the exact line between the two is a triangle rule on the fading rates. And an outside place's own table, landed as it is, takes the inside out of the cone (at once if the inside starts empty; from a start strictly inside the cone, after a finite time, written down in B6 for one case); its two cast landings never do. In this encoding the 90° cast is exactly what turns something outside the cone into something a boundary can take in. That last sentence is a reading of mine.

### 6. The two L3 sentences under this flow

The mission asked how two candidate readings of L3 behave under the flow: a contrast of fluxes over a window, and a lean of the state read at one moment. They are readings of two different channels of one flow, and the flow gives three exact rules for when numbers of the two kinds agree.

First, at the boundary. Suppose the boundary takes in a share u of the part of the arrival that leans along its axis and a share v of the part that leans against it, and sends the rest back. Then (taken in − sent back)/(arrived) = (u + v − 1) + (u − v) × (the arrival's lean), where the lean is relative arrow length times cosine. A boundary that treats the two parts alike reads nothing of the direction. A boundary that takes in all of one part and none of the other reads the lean itself, and for a full-length arrow the lean is the cosine. That is the one case where a flux contrast and a direction cosine are the same number.

Second, inside. With even fading, the lean of the inside's state at one moment equals the contrast of what came in through the two ports, weighed over the inside's own fading memory. So a reading at a single moment and a reading over a window are the same number when the window is the inside's own memory: the state is the running, fading sum of what came in.

Third, in against out. What was taken in minus what was lost, over a window, is the change of the inside's total between the two ends of the window. Divided by the throughput it is a signed, normalised change between two records, which is the form of the approved L3. It is zero at rest. The lean is not zero at rest.

They part in known ways. If the inside turns the arrow about an axis across the reading axis (turning rate w, fading rate k), then at rest the inside's arrow, taken relative to its total, is the arrival's relative arrow turned through the angle whose tangent is w/k and, across the turning axis, shortened by k/√(k² + w²). For an arrival that leans only along the reading axis this makes the lean at rest k²/(k² + w²) times the arrival's; in general the arrival's lean in the third direction, at right angles to both axes, comes in as well (the formula is in B8). If the arrow fades faster than the total by g, the lean at rest is k/(k + g) times the arrival's. And a plain reflected share is the same from either side of a step, so it cannot carry the sign of an asymmetry; the reflected amplitude can.

So the flow does not make the two sentences on your page one statement. It says exactly how a number read from one configuration and a number read from two records are tied, and where they come apart. Nothing here chooses between them. One identity is recorded without proposing it as anything: the two landing distances of a place, D = 1 − h and r, have the contrast (r − D)/(r + D), which is zero exactly on the boundary, positive outside, negative inside, stays between −1 and 1, and equals minus the ratio of the table's least value to its greatest.

### 7. The fold

The mission's formula for the density on the hemisphere is right, for one particular way of laying the cone on the hemisphere: distance from the centre line going evenly to angle from the pole. The amount is conserved for every starting density at every stage of the fold, and no constant such as 0.8 enters anywhere. Under that laying a level cone does not become a level hemisphere: the density is 0.405 (in units of R times the cone's density) at the pole and falls to nothing at the rim. There is exactly one laying that sends a level cone to a level hemisphere, and then the density is one sixth everywhere. If "density perfectly distributed on one hemisphere" is meant of a level cone, it holds for that laying and not for the mission's.

What the fold forgets is depth. Two densities fold to the same thing exactly when they hold the same amount in every vertical column, whichever laying is used. The information lost is the uncertainty about depth given the column; for a fold that lays two things on one, that is at most one bit, and exactly one when the two are equally likely.

### 8. A fold that drives itself

To let the fold come out of a law instead of being prescribed, the simplest law that can gather a field at a boundary was used: in each column the field is pushed toward the boundary and spreads back. That law is a candidate, not yours (your "diffusion being the countervailing force i guess?" was a question). Inside it, the following is exact.

The fold coordinate (0 for a level column, 1 for everything at the boundary) at rest is coth(P/2) − 2/P, where P is the push measured against the spreading. It is 0.31 at P = 2, 0.67 at 6, 0.83 at 12, 0.95 at 40, and below 1 at every finite push. The work stored in a fold is the column's distance from level, and it grows without bound: once the fold is strong, each further halving of what is still unfolded costs the same fixed amount, ln 2 ≈ 0.69 per unit of amount. (Doubling the push halves the unfolded part only for a strong fold; doubling it costs 0.33 at push 2 and 0.68 at push 6, in the same units.) So no finite drive folds a freely spreading inside completely. The hemisphere picture is the limit, approached and not reached.

The mission asked for the drive at which the system folds by itself. There is none unless the push feeds on the fold. If the boundary takes in no more as the field gathers at it, there is exactly one resting fold for every drive and it rises smoothly with the drive. If the push grows in proportion to the fold already there, a fold appears from rest exactly when the slope of push against fold passes 6, and grows like a square root past that point. If the push grows faster (as the square of the fold), rest stays stable and a folded state appears suddenly at a finite size: at drive 13.24 with fold 0.64 in the worked case, with rest and fold both holding above it. This is the lesson of 2.8 on your page again, in a different model: one resting state, unless what the boundary takes in rises steeply as the inside builds. Which of these nature does is not for anyone here to pick.

### 9. When the boundary's view predicts itself, and how much leaks when it does not

One statement covers the lattice, the fold and the reading axis, and it is in Lean: what is seen has a law of its own exactly when the full law never turns a hidden pattern into a seen one. The three cases that follow are worked out by hand and checked in exact arithmetic. For the lattice it comes to this. Call a place's pace the rate at which its sending settles, and call the surface place of a band the place that sits on the boundary itself at that band. The arrivals at the bands follow their own law exactly when every place has the pace of the surface place of each band it lands on. For the landing on the two cast points, and for the landings that spread a place's sending over the stretch between them (the shadows), that means one pace for all places. Last night's result was that one pace is enough; this adds that nothing else is. For the fold: exactly when carrying along the boundary does not depend on depth. For the reading axis, with even fading and with the arrow feeding the total only along that axis: exactly when the inside turns only about that axis.

When it fails, two states that look the same today part in what is seen later, starting at a rate given by the part of the law that mixes hidden into seen. A later reading with some random error in it (noise) then carries information about which state it was: for small separations, (separation/noise)² / (8 ln 2) bits. Three worked cases. Two places with one total and paces 1 and 2, differing by half a unit each way: their totals part by at most 0.25, at time ln 2. The mission's pair: after the inside makes a quarter turn about an axis across the reading axis, one reading tells the sideways state from the even mixture by 0.311 bits, and by nothing if the turn is about the reading axis. Carrying that depends on depth: the trace it leaves on the boundary is an extra spreading, 1/120 of the shear squared for a level column, falling as the fourth power of the unfolded part as the column folds, 87 times smaller at fold 0.83.

That last case joins the stages. The more a field has gathered itself at the boundary, the less its depth can leak into what the boundary sees later. A fully folded field would be exactly self-predicting, and by section 8 that is a limit.

### 10. What did not hold

- The gap is zero for arrows along the axis either way, and for no arrow; the mission's "parallel" needs both added.
- "The pair (L2, L3) resolves the two zeros of V": under the mission's candidate reading of L2 and L3 as length and cosine (not approved), there are three zeros, and the third (nothing there) is not a state at all.
- "Do the two-field boundary dynamics naturally induce a positivity-preserving evolution": only a boundary that acts on the wave does so by itself. A law on amounts needs the inequality of section 5. And a "valid Mueller, Kraus or GKSL flow" is a stronger thing than staying in the cone.
- The two L3 readings do not coincide in general. They are tied by the three rules of section 6.
- The hemisphere density formula is right, but a level cone does not fold to a level hemisphere under it.
- There is no drive at which a freely spreading inside folds completely. A sudden fold needs the push to feed on the fold, and then it is partial.
- "The exact formula for the predictive information": for a law with no noise and a continuous reading it is infinite whenever it is not zero, so it has to be stated with a noisy reading or a discrete outcome; it is, in section D.
- For continuous laws, "the generator keeps the kernel" is the right condition for the families used here, but for general unbounded operators the condition has to be put on the evolution itself. Section D says which is proved where.

## What is whose

| Kind | What |
|---|---|
| **Yours** (your typed sentences, as quoted in the approved text and on the model page) | "… whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure" (W-095, the end of the sentence; your intended meaning, not a stipulated law). "there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone." (W-100). "what is spread over the system is an interior field of notional factspace with its own dynamics and quasi boundary (what you had been referring to as surface)." "the exterior is the expressionspace with its own dynamics." "the cone enclosed in a cylinder perfectly folds down to a sphere with density perfectly distributed on one hemisphere. shannon entropy. a quantum bit essentially" (a research direction you named). The two L3 statements on the model page. "i'm not trying to create my own physics here i will be guided by the way things work in the natural world". |
| **Proved** (each with what it holds for, sections A to D) | Sections 1 to 4 and 7 above; the closure statement of section 9; the identities of section 6. These are mathematics about the stated objects. |
| **Nature's** (candidate laws; derived consequences are exact inside each, none is chosen) | The wave-level boundary law of section 5. The push-and-spread column law of section 8 and every closure of the push. The laws on amounts of section 5. The noise in the leak formulas. |
| **Mine** (readings made here, to be struck if wrong) | Calling the arms "repairs". Reading the cast as what makes an outside table something the boundary can take in. Reading the arrow's relative length as the State Law's L2 and the cosine as L3 is the mission's candidate, carried here only to state section 4; it is not approved and activation stays given from outside. |

## Which picture each result lives in

No result here mixes pictures except B6, which joins the table picture and the wave picture and says so.

- **The table picture** (sections 1 to 4, A, B1): nothing is spread over space. The cone is the set of valid tables drawn in (total, arrow) coordinates. A point outside it is a table with a negative value. Setting the total to 1 − h and the arrow's length to the distance from the centre line is last week's encoding (candidate, adopts nothing); the arithmetic is true whatever that encoding means.
- **The wave picture** (section 5, B2 to B8): a two-component wave on both sides of a boundary; what is spread is wave amplitude; it is sent back, taken in and lost linearly; at each boundary point the inside holds a table, which is a point of the table picture's cone. Arrivals are valid tables. The only bridge to the table picture is B6 (what an outside place lands).
- **The density picture** (sections 7 and 8, C): a non-negative density over the solid cone, pushed and spreading along the depth of each column.
- **Bare linear algebra** (section 9, D1): no picture. Its three instances each sit in one of the pictures above.

---

## A. Stage 1: the matrix, the cone, the two angles, the entropy gap

Notation: S = (S0, S1, S2, S3) real, s = (S1, S2, S3), r = |s|, and

    J(S) = (1/2) [[S0 + S3, S1 − i S2], [S1 + i S2, S0 − S3]] = (S0·1 + S1 σ1 + S2 σ2 + S3 σ3)/2.

**A1 (the form).** For a pair u = (u0, u1) of complex numbers, u*Ju = (S0 |u|² + s·η(u))/2 with η(u) = (2 Re(ū0 u1), 2 Im(ū0 u1), |u0|² − |u1|²) and |η(u)| = |u|². Hence over unit pairs the least and greatest values of u*Ju are (S0 − r)/2 and (S0 + r)/2, both attained, and these are the only eigenvalues. Trace S0, determinant (S0² − r²)/4, J² = S0 J − det(J)·1.

**A2 (the cone).** J has no negative value exactly when r ≤ S0, and is strictly positive exactly when r < S0.

**A3 (five regions, for S0 ≥ 0; exactly one holds).**

| Region | Numbers | The matrix |
|---|---|---|
| Top level, no arrow | S0 = 0, r = 0 | J = 0 |
| Centre line | S0 > 0, r = 0 | J = (S0/2)·1 |
| Inside | 0 < r < S0 | strictly positive, not a multiple of 1 |
| Boundary | r = S0 > 0 | no negative value, det = 0, J ≠ 0; equivalently J = v v* for one non-zero pair v |
| Outside | r > S0 | least value (S0 − r)/2 < 0 |

With S0 = 1 − h and r a place's distance from the centre line, the least value is minus half its departure (`Place.departure`). With S2 = 0 the matrix and its form are last week's block (`ConeStateSpace.blockM`, `blockQ`).

**A4 (two angles).** For every pair (a, b), the matrix (a, b)(a, b)* has S0 = |a|² + |b|², S1 + i S2 = 2 ā b, S3 = |a|² − |b|², and r = S0: the slope-one relation holds for every pair. The pair (cos θ, sin θ) has arrow (sin 2θ, 0, cos 2θ): the angle θ between components is the angle 2θ of the arrow from the third axis. So (1, 0) has arrow (0, 0, 1); the 45° pair has arrow (1, 0, 0), at 90° to the third axis; the pair (1, i)/√2 has arrow (0, 1, 0); and the orthogonal partner (−b̄, ā) of (a, b) has the opposite arrow. (In Lean the 90° statement is `jones_diag`, which gives the arrow (1, 0, 0), together with the arithmetic clause of `two_angles`.)

**A5 (shadow and entropy).** Let h2 be the entropy of a coin in bits and g(x) = h2((1 + x)/2). For a state with S0 > 0 write ŝ = s/S0, m = |ŝ| ≤ 1, and for a unit axis n, c = ŝ·n. The entropy seen on the axis is H_n = g(c) (the reading gives the two outcomes with chances (1 ± c)/2, by Tr(J P_n) = (S0 + s·n)/2); the state's own entropy is S = g(m) (its eigenvalues over S0 are (1 ± m)/2). Then

    0 ≤ S ≤ H_n ≤ 1,    H_n − S = 0 ⟺ ŝ = c n,    H_n − S = 1 ⟺ m = 1 and c = 0.

*Proof.* g is even, equals 1 at 0 and 0 at ±1, and is strictly decreasing on [0, 1]; |c| ≤ m by Cauchy–Schwarz with equality exactly when ŝ = c n. ∎ Further: (i) H_n − S = D(ρ ‖ Δ_n ρ), the relative entropy between ρ = J/S0 and Δ_n ρ = P_n ρ P_n + P_−n ρ P_−n, whose numbers are (1, c n) (by hand: log Δ_n ρ is diagonal in the axis basis, so Tr ρ log Δ_n ρ = Tr Δ_n ρ log Δ_n ρ; checked); (ii) at a fixed shadow c, the gap is strictly increasing in the sideways length t = √(m² − c²) and runs over the whole of [0, g(c)]; at c = 0 it is 1 − g(t).

| Statement | Lean | Checked |
|---|---|---|
| A1 | `stokesJ_isHermitian`, `stokesJ_trace`, `stokesJ_det`, `hopf_sq`, `stokesJ_quad`, `stokesQ_ge_hom`, `stokesQ_le_hom`, `stokesQ_isLeast`, `stokesQ_isGreatest`, `stokesJ_eigen_min`, `stokesJ_eigen_max`, `stokesJ_sq`, `stokesJ_eigenvalue` | S1-00 to S1-03 |
| A2 | `stokesJ_posSemidef_iff`, `stokesJ_posDef_iff` | S1-04 |
| A3 | `apex_iff`, `axis_iff`, `interior_iff`, `boundary_iff`, `boundary_iff_rankOne`, `exterior_iff`, `regions_exhaustive`, `place_isLeast_complex`, `place_outside_least_nonpos`, `stokesJ_real_slice`, `stokesQ_real_slice` | S1-05, S1-06 |
| A4 | `jones_outer`, `jones_on_cone`, `jones_rad`, `jones_linear`, `jones_horizontal`, `jones_diag`, `jones_circular`, `two_angles`, `jones_perp` | S1-07 |
| A5 | `shadowH_*`, `shadow_entropy_scalar`, `gap_eq_zero_iff`, `gap_eq_one_iff`, `abs_inner_eq_iff`, `shadow_entropy`, `shadow_gap_zero_iff`, `shadow_gap_one_iff`, `pure_mixed_example`, `gap_strictMono_transverse`, `gap_at_zero_shadow`, `trace_mul_projN`, `projN_idem`, `dephase` | S1-08 to S1-13 |

In Lean the two entropies are the function g applied to the two numbers; that they are the entropies of the matrix rests on `stokesJ_eigenvalue` and `trace_mul_projN`, and the matrix entropy itself is not formalised. Item (i) is checked, not in Lean.

## B. Stage 2: a boundary coupling, the exact condition, and the readings of L3

**B1 (arms, mirror, absolute value; table picture).** For a unit n and r ≥ D ≥ 0 let J = J(D, r n), N = (r − D)/2, P_n = J(1, n). Then: the arm down lands at J(r, r n) = J + N·1; the arm across lands at J(D, D n) = J − N n·σ; half their sum is ((r + D)/2) P_n, which is J with its negative eigenvalue set to zero and is the positive semidefinite matrix nearest to J; the mirror J(r, D n) equals down + across − J, has the same square as J and no negative value, so it is |J|; Tr J = D, the sum of the absolute eigenvalues of J is r, and the departure is their difference. The contrast (r − D)/(r + D) is minus the ratio of J's least to its greatest eigenvalue. Lean: `down_eq`, `across_eq`, `mirror_eq`, `half_arms_eq` (the half sum is ((r + D)/2) P_n), `mirror_sq_eq`, `mirror_posSemidef`, `mirror_eq_abs` (the mirror is |J|), `mirror_trace`, `departure_eq_trace_diff`, `mirror_least`. By hand: that the half sum is J with its negative eigenvalue set to zero (J = ((D + r)/2) P_n + ((D − r)/2) P_−n), and that the sum of the absolute eigenvalues is r. Standard, and checked by a direct search: that the half sum is the nearest matrix with no negative value. Checked: S2-01, S2-02.

**B2 (the boundary's balance; wave picture).** A boundary point is a pair of complex 2 × 2 matrices R (sent back) and T (taken in) with R*R + T*T ≤ 1. For an arrival C with no negative value: Tr C = Tr(R C R*) + Tr(T C T*) + Tr((1 − R*R − T*T) C), each term ≥ 0, and T C T* has no negative value. Checked: S2-03.

**B3 (the inside stays in the cone).** Let the inside's matrix obey dJ/dt = T C T* − (K J + J K*) + Σ_k (B_k J B_k* − ½{B_k*B_k, J}), where C(t) has no negative value and T, K, B_k are any continuous functions of time and of J. If J(0) has no negative value, neither has J(t), for as long as the solution exists. (It need not exist for all time when the coefficients grow with J: T = (1 + Tr J)·1, C = 1, K = 0 blows up at t = 1.) *Proof (by hand).* Along a solution the coefficients are functions of time. Without the B terms, with V' = −K V, V(0) = 1: J(t) = V(t) [J(0) + ∫₀ᵗ V(s)⁻¹ T C T* V(s)⁻* ds] V(t)*, a congruence of a sum of matrices with no negative value. With the B terms, first move −½{B_k*B_k, J} into K (K becomes K + ½ Σ B_k*B_k); what is left, Σ B_k J B_k*, is a positive map of J, and the series obtained by iterating the same formula has only terms with no negative value. ∎ Lean covers two finite pieces: one step T C T* + K J K* has no negative value (`step_posSemidef`), and at a matrix with a zero value the law points inward (`tangent_inward`). Checked: S2-04 (six runs with the boundary and the losses answering the inside), S2-05 (the formula).

**B4 (the exact condition for a law on amounts).** Write the law as dS/dt = G S + q on the four numbers, Q = diag(1, −1, −1, −1), and K for the cone S0 ≥ |s|. The flow never leaves K exactly when q ∈ K and x·QGx ≥ 0 for every x on the cone's surface, and that holds exactly when some real ξ makes QG + GᵀQ − ξQ have no negative value. More is true: the largest least eigenvalue of QG + GᵀQ − ξQ over ξ equals the least value of x·QGx over the surface rays x = (1, ŝ). For G = [[−k0, aᵀ], [a, −Γ]] plus any turning of the arrow, the condition is: the least eigenvalue of the symmetric part of Γ is at least k0 (the arrow fades at least as fast as the total). Every wave-level law of B3 without B terms sits exactly on the edge: QG + GᵀQ = −Tr(K + K*)·Q. A law with total fading at k0 and the whole arrow at γ < k0 leaves the cone from relative length m0 at t = ln(1/m0)/(k0 − γ). The first equivalence is the tangent condition for a closed cone and the second is the S-lemma; both are standard and cited from memory (see "Known law"); the symmetric case is by hand (x·QGx = ŝ·Γŝ − k0 on the surface). Checked: S2-06, S2-08 (60 random laws; the three tests agree to rounding error), S2-09.

**B5 (staying in the cone is not the same as being built from wave-level steps).** For the law that fades the total at k0 and the three arrow components at g1, g2, g3: it keeps the cone exactly when every g ≥ k0; it is a mixture of wave-level maps at every time exactly when g_i + g_j − g_k ≥ k0 for all three choices (by hand: the four eigenvalues of the generator's Choi matrix). Example of the gap: k0 = 0, g = (1, 0, 0). Checked: S2-10.

**B6 (what may arrive; the one place where the table picture and the wave picture are joined).** If an outside place lands its own matrix steadily (least value −N < 0) on an inside that fades at rate κ, the inside leaves the cone: at once from an empty inside, and from a start c·1 at time ln(1 + κc/N)/κ (1.47 for c = ½, κ = 1 and the place of section 2). If it lands its cast, the matrices of B1, the inside never leaves. Checked: S2-14.

**B7 (congruence and the cone's form).** det(T J T*) = |det T|² det J, so a wave-level step multiplies S0² − |s|² by |det T|². The linear maps that keep this form are a classical group, and this correspondence is standard in the optics of polarised light. It is a statement about the cone of valid tables in (total, arrow) coordinates. Nothing here is a statement about space and time, and none is claimed. Lean: `congr_det`, `hermitian_eq_stokesJ`. Checked: S2-07.

**B8 (readings of L3 under the flow).**

1. *At the boundary.* With T = √t₊ P_n + √t₋ P_−n and R = √(1 − t₊) P_n + √(1 − t₋) P_−n (nothing lost at the boundary), for an arrival with relative arrow ĉ: (absorbed − reflected)/incident = (t₊ + t₋ − 1) + (t₊ − t₋) ĉ·n. Checked: S2-15.
2. *Inside, even loss.* With dJ/dt = Q(t) − κJ − i[H, J], H any turning about n, J(0) = 0: s(t)·n / S0(t) = ∫₀ᵗ e^{−κ(t−u)} (q₊ − q₋) du / ∫₀ᵗ e^{−κ(t−u)} (q₊ + q₋) du, with q± = Tr(Q P_±n). At rest under steady arrivals it is (q₊ − q₋)/(q₊ + q₋). Checked: S2-11.
3. *In against out.* With a = ∫_W Tr Q and b = ∫_W κ Tr J: a − b = S0(end) − S0(start), so (a − b)/(a + b) is a signed change between two records over the throughput; it tends to 0 at rest. Checked: S2-12.
4. *Where they part.* Turning at rate ω about a unit axis e across n, with even fading κ (ds/dt = q − κs + ω e × s, steady arrival with arrow q and total q0): at rest the part of the arrow along e is the arrival's, and the part across e is the arrival's turned about e through the angle arctan(ω/κ) and shortened by κ/√(κ² + ω²). So the lean at rest is κ(κ q·n + ω q·(n × e))/((κ² + ω²) q0). For an arrival with no part along n × e this is κ²/(κ² + ω²) times the arrival's lean. The first version of this item gave that case as if it were general (review finding 1: with arrow (0, 0.5, 0.6), n = z, e = x, κ = 1, ω = 0.7 the lean at rest is 0.638, not 0.403). Extra fading γ of the arrow only: κ/(κ + γ) times the arrival's lean. At rest under even loss the lean is the cosine times the relative length, so it equals the cosine only for a full-length arrow. Checked: S2-12 (arrivals in every direction).
5. *A reflected share cannot carry a sign.* At a step between Z1 and Z2 the reflected share is ((Z2 − Z1)/(Z2 + Z1))², the same from either side; the amplitude (Z2 − Z1)/(Z2 + Z1) changes sign. Checked: S2-13.

## C. Stage 3: the fold, its kernel, and a fold coordinate that comes out of a law

Coordinates on the cone of base radius R and height R: q ∈ [0, 1] is the distance from the centre line over R, θ the angle round it, w ∈ [0, 1] the height within the vertical column over (q, θ), whose length is R(1 − q); w = 1 is the slanted boundary. The volume per dq dθ dw is R³ q (1 − q).

**C1 (the fold conserves the amount).** Let α be an increasing map of [0, 1] onto [0, π/2] (the laying). The fold at parameter λ sends (q, θ, w) to the point at distance R[(1 − λ) q + λ sin α(q)] from the centre line and height R[(1 − λ)(1 − q) w + λ cos α(q)]. For λ < 1 it is one to one with volume ratio J_λ = (1 − λ) [(1 − λ) q + λ sin α] [(1 − λ) + λ α′ cos α] / q, so ρ_λ = ρ0/J_λ carries the same amount as ρ0 in every region, for every ρ0. By hand (change of variables). Checked: S3-01 (against a numerical determinant), S3-02 (integrated in physical coordinates, for a density that is not level, with three overall factors, 0.8 among them). The finite version is Lean: `push_total`.

**C2 (the limit, and two layings).** As λ → 1 the folded measure tends to the measure on the hemisphere with density

    σ(q, θ) = R q (1 − q) ρ̄(q, θ) / (sin α(q) α′(q)),    ρ̄ = ∫₀¹ ρ0(q, θ, w) dw,

and the distance to the limit shrinks in proportion to 1 − λ. For α = πq/2 this is the mission's formula; a level cone then gives 4Rρ/π² at the pole and 0 at the rim. For cos α = (1 − q)²(1 + 2q), which is the laying with sin α · α′ = 6q(1 − q), σ = R ρ̄/6: level goes to level, and it is the only laying that does this. Checked: S3-03, S3-04.

**C3 (kernel, and what is lost).** The fold P: ρ0 ↦ σ is onto, and Pδ = 0 exactly when δ has zero total in every column; this kernel does not depend on the laying. For a fold Y = f(X), H(X) = H(Y) + H(X | Y): the loss is H(X | Y), at most one bit for a two-to-one fold, exactly one bit when the two preimages are equally likely. For densities, the distance to any reference splits into what the fold keeps plus the average distance within columns, which it erases. Lean (finite): `push_eq_zero_iff`, `push_fst`, `pushL_surjective`. Checked: S3-05, S3-06.

**C4 (the column law; candidate).** In each column, ∂ρ/∂t = ∂/∂w (D ∂ρ/∂w − v ρ), no flow through either end; P = v/D with the column's length as unit. Inside this law:

- At rest ρ ∝ e^{P w}, and the fold coordinate λ = 2⟨w⟩ − 1 equals coth(P/2) − 2/P. It is below 1 for every finite P, with 1 − λ → 2/P. It also equals 1 − 2 × (transport distance from the profile to "everything at the boundary").
- The modes fade at rates D((nπ)² + P²/4), n = 1, 2, …, with shapes e^{P w/2}(cos nπw + (P/2nπ) sin nπw).
- For any law of this conserving kind, dλ/dt = 2 × (total flux)/(amount).
- The work of a slow fold, push times displacement, equals the distance of the rest profile from level, Φ(P) = P⟨w⟩ − ln((e^P − 1)/P) (in units of the spreading's energy per unit amount). Φ grows without bound; Φ(2P) − Φ(P) → ln 2 (it is 0.33 at P = 2 and 0.68 at P = 6); at stored work x the unfolded part is (2/e) e^{−x}, up to terms exponentially small in P. For the level layer of thickness 1 − λ of the prescribed fold the same distance is ln(1/(1 − λ)).

Checked: S3-07, S3-08, S3-09, S3-11.

**C5 (resting folds when the push depends on the fold).** Let the push be P = Ψ(I, λ) for a drive I. Resting folds are the solutions of λ = coth(Ψ/2) − 2/Ψ. If Ψ does not increase with λ there is exactly one, for every I. If Ψ = gIλ, rest (λ = 0) is always a solution and a second appears exactly when gI > 6, with λ² ≈ (5/3)(gI/6 − 1) just above; the column itself, with the push fed back from its own fold coordinate, ends at rest for gI = 5 and at λ = 0.600 for gI = 8. If Ψ = Iλ², a folded state appears suddenly at I = 2/max_x (L(x)²/x) = 13.24 with λ = 0.64, where L(x) = coth x − 1/x. Checked: S3-10.

**C6 (how this reads W-095).** If absorbed power charges the stored work and the stored work leaks at rate 1/τ, then at rest Φ(P) = τ × (absorbed power) in the same units, so the unfolded part falls off exponentially in the absorbed power and never reaches zero. This is one way to read "absorbed energy is work that then changes the interior structure" in this law; it is a candidate closure, and C5 shows what changes if the absorbed share itself depends on the fold.

## D. Stage 4: closure, and the leak

**D1 (closure).** Let P be a linear map of the full states onto what is seen and L a linear law. A law L̄ on the seen part with P L = L̄ P exists exactly when L sends every x with P x = 0 to an x′ with P x′ = 0; L̄ is then unique, P L^k = L̄^k P for every k, and P e^{tL} = e^{tL̄} P. The same holds for any family of maps in place of the powers, and for a law that is not linear: a law f̄ on the seen part with P f(x) = f̄(P x) exists exactly when P f(x + k) = P f(x) for every x and every k with P k = 0. Lean: `closure_iff` and `closure_unique` (one map), `closure_pow` (its powers), `family_closure_iff` (any family of maps: each has a law for the seen part exactly when each keeps the kernel), `projectable_iff` (a law that is not linear). By hand, in finite dimension: P e^{tL} = e^{tL̄} P, from the powers and the series; and that e^{tL} keeps the kernel for every t exactly when L does (differentiate at t = 0 one way, sum the series the other). Neither of those two steps is in Lean; no exponential is. Checked: S4-01. For the continuous column law the statement is verified on the law itself in D2, not deduced from a general theorem about unbounded operators.

**D2 (three instances).**

- *The lattice* (any landing K in which a surface place lands wholly on its own band; seen = arrivals K^T(a∘e); law = each place fading at its own pace τ, with any reply read only through the arrivals): closed exactly when τ at a place equals τ at the surface place of every band the place lands on. For the two-point landing, the even-share shadow and the flat shadow of `ShadowKernel.lean` this means one pace for all. When open, two states with the same arrivals part at the initial rate −K^T(a∘τ∘difference), and any common pace drops out. Checked: S4-02 (exact, 360 lattices), S4-08 (with a non-linear reply).
- *The fold* (seen = column totals): closed exactly when carrying along the boundary does not depend on depth; any exchange within a column is allowed. Lean has one direction and one counterexample: a law that acts alike at every depth closes (`depth_independent_closes`), and a carrying that acts at one depth only does not (`shear_breaks_closure`, `shear_no_closure`). The "exactly when", and the freedom to exchange within a column, are by hand and checked: S4-03.
- *The reading axis* (seen = total and the arrow's part along n; law G = [[−k0, aᵀ], [b, −Γ + Ω×]]): closed exactly when a lies along n and the part of Γᵀn across n equals n × Ω. With even fading and a along n (or zero): exactly when the turning is about n. Checked: S4-04 (exact; 40 of its cases have the second condition without the first).

**D3 (the leak).** For a linear law with Gaussian noise: let the state now have spread Σ, let Z = P x be seen now and Y = P U x + noise (covariance N) be seen later. Then

    I(state now ; seen later | seen now) = (1/2) log det(1 + N⁻¹ B Σ_h Bᵀ),    B = P U,    Σ_h = Σ − Σ Pᵀ (P Σ Pᵀ)⁻¹ P Σ,

where Σ_h is the spread of what is hidden given what is seen. It is zero for every Σ, every N and every later time exactly when the law is closed, and for a small departure ε from a closed law it grows as ε². By hand (I = h(Y | Z) − h(Y | x)). For two equally likely states separated in the later reading by δ, read through noise s: I = 1 − E log2(1 + e^{−d(g + d/2)}) bits with d = δ/s and g standard normal; d²/(8 ln 2) for small d, one bit for large. Checked: S4-05 (against direct conditioning of the joint distribution), S4-06.

**D4 (three worked leaks).**

- *Two paces.* Two places with one total and paces g1 < g2, differing by ±h: the totals part by 2h |e^{−g1 t} − e^{−g2 t}|, most at t = ln(g2/g1)/(g2 − g1); for a small spread of paces the bits a reading carries grow as its square. Checked: S4-07.
- *Hidden coherence.* The coherent sideways state and the even mixture, equally likely, same reading today; after a turn φ about an axis across the reading axis one reading carries h2((2 + sin φ)/4) − ½ h2((1 + sin φ)/2) − ½ bits: 0.311 at a quarter turn, sin²φ/(8 ln 2) for small turns, and 0 for a turn about the reading axis. Checked: S4-10.
- *Carrying that depends on depth.* With carrying speed u(w) along the boundary and the column law of C4 at rest profile π: the extra spreading it leaves on the boundary is κ = (1/D) ∫₀¹ G(w)²/π(w) dw with G(w) = ∫₀ʷ (u − ū) π; for u = u′w this is u′²/(120 D) for a level column and → 2u′²/(D P⁴) = u′²(1 − λ)⁴/(8D) as the column folds. To first order in the shear, a hidden depth pattern ψ shows on the boundary as −ik (u·ψ)(1 − e^{−g t})/g for wavenumber k and the pattern's own fading rate g. A turning rate that varies with depth as ω′w washes out the folded sideways part by the factor P(e^{P + ix} − 1)/((P + ix)(e^P − 1)), x = ω′t, which for a folded column falls to 1/√2 at time P/ω′ = 2/(ω′(1 − λ)). Checked: S4-09, S4-11.

**D5 (the stages join).** By C4 and D4, as a column folds its leak into the boundary's view falls as (1 − λ)⁴ and the time its folded coherence lasts grows as 1/(1 − λ). Exact closure is the limit λ → 1.

---

## What failed or broke under test

**From the mission.**

| The mission's wording | What holds |
|---|---|
| H_n − S = 0 ⟺ s ∥ n | Zero exactly when ŝ = (ŝ·n) n: along the axis either way, or no arrow (A5) |
| The pair (L2, L3) resolves the two zeros of V | Three zeros; and the reading of L2 and L3 as length and cosine is a candidate, not approved (section 4) |
| The two-field boundary dynamics naturally induce a positivity-preserving evolution | A wave-level boundary does, for any feedback (B3). A law on amounts does exactly under B4. A "Mueller / Kraus / GKSL flow" is a stronger property than keeping the cone (B5) |
| Exterior places as "unsettled exterior expression/tension outside the state cone" | The arithmetic of a matrix with a negative value is proved (B1). Calling it a state of anything joins two pictures and is not done here |
| The two readings of L3, to see "when they coincide" | Tied by three exact rules; they coincide only for a boundary that splits by direction and a full-length arrow, or when the window is the inside's own memory (B8) |
| The fold "collapsing ... onto the upper hemisphere with surface density σ" | The formula is right for α = πq/2; a level cone is then not level on the hemisphere (C2) |
| "the threshold of exterior drive at which the system spontaneously folds (λ_eff → 1)" | No finite drive reaches 1. A fold from rest needs a self-feeding push and is partial (C4, C5) |
| P∘U_t = Ū_t∘P iff L(ker P) ⊆ ker P, for the lattice and the continuous fold | In Lean for one linear map, its powers and any family of maps. The step from the generator L to the evolution e^{tL} is by hand, in finite dimension, and checked. For the continuous law it is verified on the law (D1) |
| "the exact formula ... for the conditional predictive information" | Infinite, when not zero, for a noiseless law and a continuous reading; exact with a noisy reading (D3) or a discrete outcome (D4) |
| The files named `01_SHADOW_KERNEL_THEOREM.md`, `02_BOUNDARY_IMPEDANCE_DERIVATION.md`, `03_PREDICTIVE_SUFFICIENCY.md` | The filed names are `01_DEC_HODGE_SHADOW_KERNEL.md`, `02_COUPLED_CONE_INTERFACE.md`, `05_PREDICTIVE_SUFFICIENCY_DT.md` |
| A new worktree and branch `stokes-fold-breakthrough` | The app had opened this session in its own worktree, cut from a commit that lacked the baseline. The session's branch was fast-forwarded to the base the mission named and the work is here |

**This session's own errors, found on the way.**

1. A planted error (the cone's form with all plus signs) was first reported as caught when it was not: the check it "failed" was failing for another reason at the time, and the function it targeted was reading the unmutated formula. Both are fixed; the rule now is that no planted error counts unless every check passes without it.
2. The first set of random laws for B4 was lopsided (7 keeping the cone, 53 not). Rebalanced to 26 and 34.
3. The first count of resting folds counted rest itself as a crossing. Fixed, and the threshold 6 is now found by a direct count as well.
4. The distance-from-level formula overflowed for strong pushes; rewritten.
5. A quadrature for the two-state bits was good to 2·10⁻⁸ only; replaced.
6. The first-order formula for a hidden depth pattern's trace was tested outside its range (k·t = 0.15, error 7 to 11%); it is first order in the shear and is now tested for k·t ≤ 0.01.
7. The in-against-out identity was first tested with a crude integral and missed its own tolerance; now integrated properly.
8. Found by the review: the turning rule of B8.4 was stated for every arrival and is right only for an arrival with no part in the third direction; the check had tested only that case. Corrected to the general rule and tested in every direction.
9. Found by the review: three statements were labelled as in Lean when only part of each is (the nearest valid table, the evolution e^{tL}, the fold's "exactly when"). Relabelled.
10. Found by the review: this file said the run index had been regenerated, and that the tool tests passed, before the index was regenerated. It is regenerated now and the tests pass.
11. Found by the review: two sentences read your words for you ("smoothed", and "your balance"). Both are removed.
12. Found by the review: six tolerances were far looser than the agreement actually reached, so five wrong constants and one dropped clause passed. Tightened; the reviewer's six planted errors are now in the suite and are caught.

## Hypotheses and tests for anything proposed

- **Wave-level boundary law (B2, B3).** Hypothesis: the boundary and the inside act linearly on a two-component wave. Tests that could fail: the fading rates of the inside's state obey g_i + g_j − g_k ≥ k0 (B5); a measured state never needs clipping; the absorbed-minus-reflected contrast is affine in the arrival's lean with slope t₊ − t₋ (B8.1). One violation refutes it.
- **Law on amounts (B4).** No hypothesis is proposed; B4 is the condition any such law must meet to keep the cone.
- **Push-and-spread column law (C4).** Hypothesis: along each column the field is pushed toward the boundary at a speed set by what is absorbed and spreads back. Tests that could fail: the rest profile along depth is exponential; the fold coordinate follows coth(P/2) − 2/P against the push; disturbances fade at π² + P²/4 (in units of the spreading); the unfolded part falls as 2/P and never reaches zero.
- **Push fed back from the fold (C5).** Three closures are worked as examples. None is proposed. The test that separates them is whether a fold appears from rest smoothly, at a square-root onset, or suddenly with a range where rest and fold both hold.
- **The fold coordinate, the entropy gap, the leak coefficient κ, the landing contrast (r − D)/(r + D).** Plain quantities outside the model. No hypothesis about what they measure is proposed.
- **The arrow's relative length as L2 and the cosine as L3.** The mission's candidate. Not proposed here; it differs in kind from the approved L3 (one record against two), as the model page already records.

## What this does not establish

- Anything about your theory or the world. There is no empirical content.
- That the cone of the theory is a set of tables, that an outside place is a table with a negative value, or that anything inside the cone is a coherency matrix. Those are encodings.
- Which boundary law holds: wave-level or on amounts; which sign of feedback; whether the inside spreads.
- A meaning for A, for the 45° angle, for departure, for activation, for L3 or for V. The final form of L3 is yours and is not asked.
- The matrix entropy in Lean (the entropies there are the coin entropy of the two proved numbers), item (i) of A5 in Lean, B3 to B5 in Lean beyond the two finite pieces named, and all of C4 to C6 and D3 to D5 in Lean.
- The closure theorem for general unbounded operators.
- A Lake build. The two modules are outside the build root (not imported by `Obelisk.lean`) and are registered as out-of-root candidates the way tracker #203's were: `check_proofs.py`'s two lists, `claim-map.json`, an axiom report file each under `theory/proofs/lean/check/`, and steps in `reproduce.sh`. `lake build` and `reproduce.sh` were not run: this worktree has no Lake build and the main checkout's is not to be written. By the standing rule a proof counts as done after `lake build`; until then: compiled standalone, modules and axiom reports alike.

## Known law, not opened (for skyfire)

Cited from memory; no source was opened in this run, and no novelty is claimed for any of it. The 2 × 2 Hermitian matrices with no negative value as the cone S0 ≥ |s| (Stokes parameters, the Poincaré and Bloch spheres), the doubling of angles, and the correspondence between wave-level steps and the maps keeping S0² − |s|² are standard in the optics of polarised light. The entropy gap as a relative entropy is the relative entropy of coherence (Baumgratz, Cramer and Plenio, 2014). Flows that keep a cone: the tangent condition (Nagumo; for linear flows on cones, cross-positivity, Schneider and Vidyasagar, 1970) and its form for this cone (Stern and Wolkowicz, 1991); the S-lemma with equality, in the form that makes the value exact (Polyak, 1998). Maps that keep validity but are not mixtures of wave-level maps: positive against completely positive maps; for the fading law, the triangle rule on the rates (Gorini, Kossakowski and Sudarshan, 1976). The Jordan parts of a Hermitian matrix, its absolute value, its nearest positive semidefinite matrix. The rest profile of a pushed, spreading column is the barometric law; coth x − 1/x is the Langevin function and λ = L(a + bλ) is the Curie–Weiss equation; work of slow compression equal to the entropy removed is the isothermal work law (and Landauer's bound per bit). Spreading from shear across a column is Taylor–Aris dispersion; 1/120 is its value for a linear shear. Closure of a projected linear law exactly when the kernel is kept is lumpability (Kemeny and Snell). The chain rule for entropy and for relative entropy; the conditional information of jointly Gaussian variables; the information of a two-point input through Gaussian noise.

## How this was made and checked

1. **Read** (at `c0ac4efc`): the model page and its proposed changes; `ConeStateSpace`, `ConeMirror`, `HiddenInformation`, `ArrowRate`, `FoldCondition`, `Geometry` and the T3 to T6 notes; the foundations run's summary, shadow-kernel and predictive-sufficiency documents and `ShadowKernel.lean`; the interior-field results and specification; sections 3 and 4 of the approved text.
2. **Derive**: sections A to D, in this session.
3. **Lean**: one specialist, to the statement list of [LEAN-BRIEF.md](LEAN-BRIEF.md). Its build record is [LEAN-NOTES.md](LEAN-NOTES.md). The owning session recompiled both modules from a clean scratch folder (exit 0, no errors, no warnings, 105 axiom reports in the modules, all within `propext`, `Classical.choice`, `Quot.sound`; file hashes as in the notes) and read every statement against the list. Nothing in the list had to be weakened. The owning session then wrote the two axiom report files (97 and 20 names: every definition and theorem the sources declare, read off the sources and not from an environment scan) and compiled them the same way: 97 of 97 and 20 of 20 reports, standard axioms only.
4. **Check**: [verify_breakthrough.py](verify_breakthrough.py) with [vb_common.py](vb_common.py), [vb_stage1.py](vb_stage1.py), [vb_stage2.py](vb_stage2.py), [vb_stage3.py](vb_stage3.py), [vb_stage4.py](vb_stage4.py), [vb_pins.py](vb_pins.py). Exact claims in rational arithmetic (no symbolic algebra system is installed here); the rest in floating point with stated tolerances. Every number quoted in "In plain words" is pinned by a check in `vb_pins.py`.
5. **Break**: 69 planted errors, one wrong formula each (a flipped sign, a dropped factor, a reversed inequality, a constant a few per cent off); each must make a named check fail, and all do. Six of them are the reviewer's own, which the first tolerances let through.
6. **Review**: one independent reviewer (starscream, on Opus), who wrote its own checks before reading these, reran the suite and the Lean, and planted fifteen errors of its own; see [review.md](review.md) and the review log below.

To run:

    /Users/will/Developer/obelisk/package/.venv/bin/python -B records/runs/20261114-stokes-fold-breakthrough/verify_breakthrough.py
    sh records/runs/20261114-stokes-fold-breakthrough/leanc.sh <a scratch folder>

The first takes about half a minute and exits non-zero on any failure. The second compiles the two modules with plain `lean` against the main checkout's prebuilt libraries and writes only into the scratch folder (about a minute).

Limits. One reviewer. The Lean covers stage 1, the algebra of stage 2 and the closure statement; stages 3 and 4 beyond that are by hand and checked. In `theory/` this run added the two modules and their two axiom report files and appended their registration to `claim-map.json` and `reproduce.sh`; outside it, four lines in `.github/scripts/check_proofs.py` and the regenerated `records/runs/INDEX.md`. Nothing else outside this folder was touched.

**The repository's own checks, run in this worktree with the files staged, against the same checks on an untouched copy of the base commit.** `check_proofs.py`: passes (it failed until the modules were registered). `check_docs.py`: passes. `check_governance.py`: passes. The tool tests (`python3 -m unittest discover -s tests`, 108 tests): pass, with `records/runs/INDEX.md` regenerated by its own script (they fail on the one index test until it is). Four checks fail here and fail identically on the untouched base, so they are not from this run: `tools/verify_repository.py` (34 broken local links in files this run did not touch), `tools/operating_state.py check`, `claims_register.py check --statements` (32 differences: the register is not yet rebuilt after TC-044), and `check_research.mjs` (a Node package is not installed in a worktree). The package tests (241, 2 skipped) pass against this worktree's source, run with the main checkout's virtual environment.

## Review log

The review ([review.md](review.md)) read commit `56200055`. Its verdict: pass with changes, 16 findings, none blocking. It reproduced the suite (63 of 63, 62 of 62 at that commit) and the Lean (exit 0, standard axioms only), and its own checks agreed with every number it tried except the one in finding 1. What was done about each finding:

| # | Finding (severity) | What was done |
|---|---|---|
| 1 | The turning rule in B8.4 and section 6 was false as worded (major) | Rewritten to the general rule; S2-12 now tests arrivals in every direction; the old form is planted error M2-o and is caught; the reviewer's counterexample is pinned (PIN-13) |
| 2 | Lean coverage overstated in three places and in D2's fold instance (major) | Section 2, B1, D1, D2 and the row in "What failed" now say which part is Lean, which by hand and which checked. No Lean was added |
| 3 | Two of your words were read for you: "smoothed" and "your balance" (major) | Both sentences removed. The balance is now described as bookkeeping by definition |
| 4 | This file said the run index was regenerated and the tool tests passed when neither was so (major) | The index was regenerated by its own script in commit `56200055`; the tool tests (108) pass; the last paragraph of "How this was made" now reports what was actually run, the package tests included |
| 5 | No commit existed (major) | Commit `56200055` holds exactly the files the review hashed, with the review and the regenerated index. The fixes are the commit after it |
| 6 | Tolerances far looser than the agreement reached; a sub-check that tested no flow (minor) | Tightened to the agreement reached (S3-03, S3-09, S3-10, S4-09); S2-12's arithmetic sub-check replaced by one on the rest state of the flow; the reviewer's five surviving planted errors are now M3-p, M3-q, M3-r, M4-s, M4-t, and are caught |
| 7 | The even-fading rule for the reading axis needs the arrow to feed the total only along the axis (minor) | Added in section 9 and D2; S4-04 now has 40 cases with one condition and not the other; the reviewer's planted error is M4-r and is caught |
| 8 | "Out of the cone at once" holds only from an empty inside (minor) | Section 5 and B6 corrected, with the exit time; S2-14 tests it; planted error M2-s |
| 9 | B3: "for all t" and the proof's wording about the B terms (minor) | "For as long as the solution exists", with the reviewer's blow-up example; the proof now moves the anticommutator into K first |
| 10 | "No result mixes pictures" against B6 (minor) | The sentence now names B6 as the exception, and B6's heading says it |
| 11 | A candidate reading without its qualifier in section 10 (minor) | Qualifier added |
| 12 | The "Yours" row was not quoted as on the model page (minor) | The row now says "as quoted in the approved text and on the model page", and the cut in the W-095 sentence is marked |
| 13 | "Each halving costs the same" holds only for a strong fold (minor) | Section 8 and C4 say so, with the two finite values, which are pinned (PIN-14) |
| 14 | A stale Lean docstring, and a clause of `two_angles` that is plain arithmetic (minor) | Both docstrings corrected, comments only; both modules recompiled; A4 says where the 90° statement rests |
| 15 | Registration consistent with tracker #203's (no change asked) | None needed. `lake build` and `reproduce.sh` remain not run, as stated |
| 16 | Unexplained terms in the plain words; a forward reference (minor) | Terms explained where first used; the wave is introduced as a candidate model; the reference now points at this log |

After these changes: 66 checks pass and 69 planted errors are caught.

**Recheck.** The reviewer rechecked the fixes at commit `e44e7fbb` ([review.md](review.md), "Recheck"): pass, all sixteen findings closed, its six surviving planted errors and seven fresh ones all caught, its own Lean recompile matching line for line. It raised two new minor findings, both applied in the commit after `e44e7fbb`: N1, the parenthesis in section 8 mixed halving the unfolded part with doubling the push (reworded as it suggested); N2, the run index had to be regenerated once more because the review file grew (done). Four smaller remarks from the recheck were also taken up: "relative arrow" in section 6, a label for the three cases in section 9, the wording about a start inside the cone in section 5, and D1's heading. These last edits are wording only and were not themselves rechecked.
