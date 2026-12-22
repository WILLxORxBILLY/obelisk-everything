# Packet: measurement from A. The reach function, the direction-wise split of a window, the cone as the superpoint's first spacetime, and two pairings with one share

```text
owner: researcher (Fable research session, worktree cranky-ritchie-6f2cda)   reviewer: starscream
tracker: #19     branch: claude/research-packet-905ad9     base: main 1a773e1
inputs: Will's Hermes sitting report of 2026-10-22 (#obelisk-theory, session 20261022_223024),
  supplied 2026-10-23 with "Consider all of this also"; Will's words quoted from it:
  "The category theory stuff is exactly what we need to be able to measure things potentially";
  (2026-10-01) "without the axiom to orient, then there is no basis for quantifying the
  coordinates, because 2 vs 3 vs -1, etc, has no meaning without a local singularity";
  "also I just saw this stokes theorem wow this is very close in some ways to what we're trying
  to do"; and his earlier "We can use distance from A as the way to measure and then
  triangulate our way to "3"".  Also theory/CONNECTED-RESEARCH.md §8 (the 2x2 matrix form of
  the cone), the superpoint paper and transcript (1:57–2:02), the #10, #15, #17, #18 runs.
status: evidence for Will. Three theorems proved here in a few lines each, one exact
  identification with the superpoint tower, numbers by two methods (check.py). Nothing adopted.
```

## 1. The answer in two paragraphs

Will's three remarks, that measurement needs the axiom to orient it, that distance from A is "the way to measure" with the number then "triangulated", and that Stokes's theorem is "very close in some ways to what we're trying to do", can be read as pointing at one fact about the geometry, which is proved here: Under each of the three drawings examined (tent, sweep, sector; the fin is not covered) the drawn region is star-shaped about A: every point of it sees A along a straight line inside the region. So the whole region is described by one function on the sphere of directions from A, the *reach* ρ(u), how far out the region extends in direction u, and the gap is the integral over directions of (ρ³ − ρ_K³)/3, where ρ_K is the cone's own reach. A window's raw change is then the integral over directions of the change in ρ³/3, which is the moving-boundary form of the divergence theorem Will pointed at: the change of a volume is the sum over its surface of how far the surface moved outward. Check R1 recovers the three one-cell closed forms and two two-cell gaps from the reach function to within the grid's resolution. Check R2 splits the #10 move by direction: under the tent no direction gains and the loss is 0.021 (the straight-pull property, now seen direction by direction); under the sector some directions gain 0.0021 and others lose 0.0011 (closed form), so the net rise of 0.0010 is the difference of a gain twice its size and a loss about its size. This is the "opposing local changes cancel in an aggregate" caution of the Hermes report, made exact. And it recasts the drawing-rule choice once more: all three drawings are the same measurement from A, and they differ only in the reach each cell is given in each direction. A member's reach is its own distance in every direction it covers (sector: ρ_p(u) = s_p on its fan); the tent and the sweep let the reach exceed s_p toward the floor (#18).

The second half is an exact identification with the superpoint tower, and a consequence. The record already notes (CONNECTED-RESEARCH §8) that Obelisk's cone is the set of 2×2 real symmetric matrices [[t + x, y], [y, t − x]] that are positive semidefinite, with t the depth below A. Huerta and Schreiber's first step out of the superpoint is exactly this space: "the space times in these dimensions here, dimensions 3, 6, and 10, can equivalently be understood as being the Hermitian matrices with coefficients in the real numbers, the complex numbers, and the quaternions" (transcript 2:01). So Obelisk's cone is the future light cone of the three-dimensional spacetime that is the first thing to emerge from the superpoint. That spacetime carries its own pairing, the Lorentzian one, t_c t_p − x_c·x_p, against Obelisk's adopted Euclidean one, t_c t_p + x_c·x_p. Both make the cone self-dual. Proved here: the two pairings differ by the reflection of one argument through the axis, so for every configuration the Lorentzian carved region is the exact mirror image, through the axis, of the adopted carved region. Hence the accounted share ι, and every theorem about it (tilt dominance, zero exactly at zero departure, the half-cone bound), is the same under both pairings; what differs is only *where* the carving sits. The adopted pairing carves the far side of the cone from the cell ("opposes at more than a right angle"); the spacetime pairing carves the near side, the part of the cone next to the cell. Check R4: for a cell at departure 1 both carve 0.1955 of the cone, the adopted one entirely on the far side (0 of 10,204 sampled carved points on the cell's own side), the spacetime one entirely on the near side (10,341 of 10,341). The adopted interior result uses the Euclidean pairing and so carves the far side. What is true is that no number read from the interior so far (IRV, ι) differs between the two pairings.

## 2. Theorems

Notation as in the #18 packet. Directions u from A are unit vectors with downward component u_z > 0. The floor is at ρ = 1/u_z along u.

### T1. The reach function. [proved]

**Statement.** Under the tent, the sweep and the sector, for any configuration σ, the drawn region S(σ) is star-shaped about A. Consequently S(σ) = {A + ρu : 0 ≤ ρ ≤ ρ_σ(u)} for the reach ρ_σ(u) = sup{ρ : A + ρu ∈ S(σ)}, and

  gap(σ) = ∫ (ρ_σ(u)³ − ρ_K(u)³)/3 dω(u),  ρ_K(u) = 1/u_z for tilt ≤ 45°, else 0.

Under a union rule ρ_σ(u) = max(ρ_K(u), max_p ρ_p(u)): the reach in a direction is the farthest any one cell's region extends along it.

**Proof.** Each per-cell region contains A and is convex (tent: a convex hull containing K ∋ A; sweep: [A, p] + C, convex, contains A; sector: an intersection of a convex cone at A, a ball about A and the slab). A convex set containing A is star-shaped about A; a union of sets star-shaped about A is star-shaped about A; K is star-shaped about A. The volume formula is the polar-coordinate volume of a star-shaped set, and the maximum formula is set union read along one ray. ∎

**Corollary (the moving boundary).** For records at t′ and t, raw change = gap(t) − gap(t′) = ∫ (ρ_t(u)³ − ρ_t′(u)³)/3 dω. Every window's change is a sum over directions from A, each direction contributing the signed change of its reach cubed. This is the form the researcher reads Will's R7 and Stokes remark as pointing at: the measurement is made from A, direction by direction, and the number is assembled ("triangulated") from reaches.

**Checks R1, R2.** Reach by bisection along 8,100 directions (90 tilt bands × 90 azimuths): one cell (0.8, 0, 0.8): tent 0.1693 vs closed 0.1703; sweep 0.4146 vs 0.4156; sector 0.0663 vs 0.0665. Two cells of #17's Example 1: tent 0.9625 vs sections 0.9744; sector 2.0797 vs quadrature 2.0958 (the two-cell differences, about 1%, are the grid's resolution at the reach discontinuities). The #10 move p → q: tent, gained 0 in every direction, lost 0.0210 (closed form 0.0223); sector, gained 0.0021, lost 0.0011, net +0.0010 (closed form: gain (s_q³ − s_p³)Ω(R_q)/3 = 0.00214, loss s_p³(Ω(R_p) − Ω(R_q))/3 = 0.00110, net +0.00103; the 90 × 90 grid check gives 0.0023 / 0.0011 / +0.0013).

### T2. The cone is the first spacetime of the superpoint tower. [identification; the matrix form is already in the record]

**Statement.** The map (x, y, t) ↦ M = [[t + x, y], [y, t − x]] identifies Obelisk's solid cone (t ≥ √(x² + y²), 0 ≤ t ≤ 1) with the positive semidefinite 2×2 real symmetric matrices of trace at most 2, with A the zero matrix (CONNECTED-RESEARCH §8, REFERENCES 74). The space of all 2×2 real symmetric matrices, with det M = t² − x² − y² as its quadratic form, is three-dimensional Minkowski spacetime, and it is the first spacetime that emerges from the superpoint: Huerta and Schreiber's R^{0|2} → R^{2,1|2} step (paper §1 and §3; transcript 1:59–2:02: "the two independent, non-trivial, two co-cycles on R02 are exactly the information that encodes the information of the three-dimensional [Minkowski] space"). Obelisk's cone is that spacetime's future light cone, and Obelisk's slab is the slice 0 ≤ t ≤ 1 of it.

**Check R3.** 20,000 random points: positive semidefinite (det ≥ 0, trace ≥ 0) if and only if inside the cone by the angle test, 20,000 of 20,000.

**What this is and is not.** It is an exact coincidence of objects, not a derivation of Obelisk's axes from physics and not an identification of A's space with a physical spacetime; the record's own caution (CONNECTED-RESEARCH §8: "Exterior matrices are not density matrices") stands. What it does supply is a second natural pairing on the same cone, examined in T3.

### T3. Two pairings, one share, two sides. [proved]

**Statement.** Write c̄ = (−x_c, h_c) for the reflection of a point through the axis (its azimuthal antipode). The Lorentzian pairing η(c, p) = t_c t_p − x_c·x_p and the adopted pairing ⟨⟨c, p⟩⟩ = t_c t_p + x_c·x_p satisfy η(c, p) = ⟨⟨c̄, p⟩⟩. Hence for every configuration σ, the set of cone points opposed under η is the reflection through the axis of the set opposed under ⟨⟨·,·⟩⟩: carved_η(σ) = reflect(carved(σ)). Therefore IRV and ι are identical under the two pairings for every configuration, every theorem about ι transfers verbatim (reflection is a volume-preserving symmetry of the cone), and the two pairings differ only in which side of the cone a cell carves: under ⟨⟨·,·⟩⟩ the far side (the opposed directions are more than a right angle from the cell's), under η the near side (the cone points whose horizontal position lies along the cell's, beyond the chord at distance t/R from the axis).

**Proof.** η(c, p) = t_c t_p − x_c·x_p = t_c t_p + (−x_c)·x_p = ⟨⟨c̄, p⟩⟩. Reflection is a bijection of K onto K preserving volume and height. ∎ The near-side description: at depth τ the η-carved part of the disc of radius τ is {x : x·x_p > τ t_p}, the segment beyond a chord at distance τ t_p/|x_p| = τ/R from the centre, on the cell's side; its area is τ²·seg(1/R) with seg(a) = arccos a − a√(1 − a²), so the share is seg(1/R)/π, the record's circle-segment formula for ι.

**Check R4.** Cell (2, 0, 0), departure 1, R = 2: adopted share MC 0.1949 vs closed 0.1955, carved points on the cell's own side 0 of 10,204; Lorentzian share MC 0.1975 vs section integral 0.1955, on the cell's own side 10,341 of 10,341. Cell (0.9, 0, 0.7): 0.2915 / 0.2918 and 0.2899 / 0.2918, sides 0 of 15,263 and 15,178 of 15,178. Cell on the surface, departure 0: both carve nothing.

## 3. What this establishes

- All three drawings examined (tent, sweep, sector; the fin is not covered) are one measurement from A, a reach in each direction, and differ only in the reach a cell is given (T1). The drawing-rule question is "how far does a cell reach in each direction", and #18 showed the member/rule content of that.
- A window's change is a direction-by-direction sum, so gains and losses in different directions can cancel in the one number (R2). Whether the one number is the right reading, or the direction-wise profile should be kept, is a question for Will, not decided here.
- Obelisk's cone is the light cone of the superpoint's first spacetime (T2). With that spacetime's pairing, the carving is the mirror image of the adopted one; the share is the same, the side is opposite (T3). The adopted "opposes at more than a right angle" is one of two readings the cone's own duality allows. The adopted interior result uses the Euclidean pairing and so carves the far side. What is true is that no number read from the interior so far (IRV, ι) differs between the two pairings.

## 4. What it does not do

- Does not adopt the reach profile as a reading, the direction-wise split as a measurement, or the Lorentzian pairing as a replacement; the adopted interior result stands as adopted.
- Does not touch the exterior rules' dependence on the pairing: none of the three drawings uses the pairing, so T3 changes no exterior gap.
- Does not evaluate fins, and does not refine the reach grid beyond 90 × 90 (the two-cell checks agree to about 1%).
- Does not read the Hermes report's vector-field and streamline material beyond its own summary; no field is fitted or proposed.
- The identification in T2 is of mathematical objects; it is not a claim that Obelisk's geometry is physical spacetime or that semantic axes are Lorentzian.

## 5. The two pictures for Will

**Picture 1 (from T1 and R2).** Stand at A and look out in every direction. Each drawing says how far the system reaches in that direction. A window's number is the sum, over directions, of how much farther or nearer the reach moved, weighted by how far out it already was. In the #10 move the tent's reach moved nearer in some directions and farther in none; the sector's reach moved farther in some directions and nearer in others, and the number only shows the difference.

**Picture 2 (from T3).** A cell sits just outside the cone on one side. The adopted reading says it removes from the accounted inside the part of the cone *across* from it. The spacetime reading says it removes the part *next to* it. The two parts are mirror images, the same size exactly, and every number read so far from the inside is the same under both.

## Sources

Will's words as quoted above (from the Hermes report he supplied and from TC-020 R7). CONNECTED-RESEARCH §8 and REFERENCES 74, 79. Huerta and Schreiber, M-Theory from the Superpoint, §1 (pp. 6–8) and the TOE transcript 1:57:26–2:02:19. The evidence file §2 and §4; FINDINGS §2a; the #10, #17 and #18 runs. OpenStax Calculus 3 §6.8 (the divergence theorem) is named by the Hermes report and was not opened here; the moving-boundary volume formula used in T1's corollary is the polar-coordinate identity proved in T1, not Stokes's theorem.

## Reproduce

```bash
python3 records/runs/20261023-measurement-from-a/check.py
```

About 40 s, no third-party packages. Uses `in_minkowski_of` and `section_gap` from the #17 run folder.

## Review

Reviewed by starscream 2026-10-23 (pass with changes); required errata applied by the lead on the owner's behalf; see records/runs/20261023-research-packet-review/.
