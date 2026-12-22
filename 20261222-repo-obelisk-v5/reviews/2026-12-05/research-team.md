# Research team, 4–5 December 2026: what the cone does and does not show

Nine agents worked in parallel on separate fields, read-only: two referees and five researchers, then one adversary, one slope-family arena and one replication. Grades: **Lean** (core, in PR #26), **proved** (on paper, checked by a second member), **computed** (script in the team folder, reproduced by the lead where marked), **post hoc** (seen after the fact, not yet pre-registered and replicated).

## 1. Which December 4 rivals were really rivals

- **The sealed cylinder is the cone (computed by the lead and both referees, n = 2–64).** Cutting the matched cylinder on the diagonal gives the cone host site for site, because the cone and the cell domain fill the unit cylinder and the cut is Γ. Codex presented it as a rival in PRs #21 and #23. Main was corrected in PR #25; the PRs carry review comments.
- **The directional materials are exact pullbacks (proved; adversary confirmed).** The material that tied the four-bin energy experiment is the slope-k cone in the 45° chart (η = 1/k²), up to one constant. The surface-terminal and generated-setpoint materials are the cone metric pushed forward. The READMEs already called these coordinate changes, so this was not a misreading. The energy ratios detect the effective slope k/√η. That becomes the half-angle only if the field law is declared isotropic, which is part of the open law choice.
- **The weighted table is a reduction of the cone only under the locked law** (infinite partner exchange). Under the native law the two differ (3.2×10⁻² at t = 1, n = 4).
- **Ties came from three mechanisms:** gauge, knob fitting, and observables that are blind to the invariant. Examples of the last:
  - two flat sheets with rates 2 and 1 give exactly the cone's fold ranks 9/35/135/527;
  - the flat meridian reproduces the first-time write/reset pattern;
  - cones of every slope tie on the uniform-ring profile ratio.

## 2. The ceiling, stated at its true strength

- **Proved, and computed twice independently.** Take a finite host with positive masses and symmetric conductances, and one reciprocal port (drive and read at the same place) whose response has an atom at zero. Under heat, undamped wave, static, or Schrödinger evolution with a declared energy reference, every protocol at that port is reproduced exactly by a 1-D chain with positive masses and conductances. For k equally spaced heat reads plus the normalization, ⌈k/2⌉ + 1 nodes suffice (Gauss–Radau, C4(a) of the identifiability derivation); for k arbitrary linear readings, at most k + 1 (C4(b)). On Cone3D, FlatMeridian and MatchedCylinder at 16 and 32 bins, a 5-node chain reproduces the eight aperture reads of the independently diagonalized host to 3.9×10⁻¹⁶; those host values differ from the frozen record by up to 3.7×10⁻¹⁴, and the chain matches those reads, not later ones. A fitted 3-node chain stays inside the noise floor, so that protocol carries only about four numbers. The zero atom is essential: a signed port orthogonal to the constants has zero equilibrium return, which no conservative chain's nodal port gives.
- **Outside the theorem.**
  - A drive and a read at different sites can defeat the scalar-chain construction with its prescribed port maps.
  - Prepared interior states.
  - Two-port protocols. Numerically, a different positive host matches all 24 two-port readings to 3.3×10⁻¹⁵ in that experiment. A later [hand proof](../research-frontiers/pairing-theorem.md#different-send-and-receive-ports-a-block-chain-is-exact-on-the-reachable-space) realizes all fixed-port histories on a full block chain. Its signed block coordinates need not be ordinary nodes of a transformerless network. A single cell can drive at one pad and read at the other without comparing cells.
- **PR #23's mode count is real but generic.** Anisotropic flat sheets at rates 2:1 and cones of other slopes reach it. A model with one state per pair matches every reading to 10⁻¹⁵.
- **Consequence.**
  - With the material left free: neither finite readings nor a full single-port trace certifies any geometric invariant.
  - With the medium fixed by declared choices: finite readings can certify qualitative facts.
  - Numeric parameters such as the half-angle: certified only against a declared family, by an observable that is injective on that family and resolves the parameter within the stated error. Counting readings against dimensions is neither necessary nor sufficient.

## 3. What 45° is

- **The Euclidean conditions; this is one face of 45°, not all of it** (the light-cone, state, qubit, Timaeus and deficit readings are listed in OPEN.md and decisions item 19). In the metric dr² + c·dh², four conditions hold exactly when m² = c: equal metric arms, self-duality of the signed slice under the metric pairing, the mirror being an isometry, and the cell domain's slices being round about A. Lean proves the arms, the self-duality and the round slices for every c, and the isometry for c = 1 with Euclidean distance; the general isometry follows by algebra.
- **The partner is the reflection only at 45° (Lean, SlopeFamily).** The partner defined by a cell's two setpoints is the geometric mirror image only at 45°.
- **The new 45° theorem (proved on paper by the slope-family member; key identities verified by the lead).** Under the sealed isotropic heat law, for smooth axisymmetric mirror-symmetric lifts with the diagonal seal and a no-flow outer wall, a cone of slope m admits a nonconstant pattern that both fields can share with no initial hidden motion **only at m = 1**. There the class is infinite-dimensional: the functions of distance from A that are constant on the outer annulus. At every other slope it is the constants alone. An open cylinder keeps an infinite class at every slope, so 45° is the one slope where the sealed cone and the open cylinder agree on fold memory.
  - **The mechanism.** The hidden-motion generator is (1 − m⁻²)(∂xx − ∂yy) + m⁻²(y⁻¹∂y − x⁻¹∂x). At 45° it is first order: the derivative around circles centred on A. At every other slope it is a wave operator. The bulk then keeps one symmetric polynomial in each even degree (x⁴ + 8x²y² + y⁴ at m = 2), and the diagonal seal and the outer wall together force constants. The seal alone does not: at m² = 3/2, (x² − y²)² is kept by the bulk and meets the seal. (Corrected 5 December after the PR #52 review; computed with sympy through degree 8.)
- **Generic in the slope.** Every exact count on a finite grid is generic: hidden rank, port order, transfer onset order, lattice pooled order, and the pooled gap at t = 1. On a finite grid 45° is never singled out, and some grid conventions even fake an extremum near it.
- **Special at 45° only in the continuum or under scaling:**
  - the fold-safe class above;
  - single-cell hidden motion vanishing as N⁻² (O(1) at other slopes);
  - the pooled onset becoming second order (first order elsewhere);
  - partner pairs sharing shells of equal distance from A (0 of 496 pairs differ, against 173–438 at other slopes).
- **The caveat.** These effects come from the mirror being an isometry, and the flat slice shares most of them. What the 3D cone adds at 45° is which class survives: patterns centred on A.
- **The test drives are tied to 45°.** Main's fixed sum and product drives satisfy the seal only at 45°. Off 45° their hidden/visible ratio grows like N, so they cannot be used to compare slopes.
- **Pair language (computed).** 45° means the cell's two setpoints behave like equal-mass particles. The flat slice is a valid null for the cone only at 45°.

## 4. What A is, and when a cell can see it

- **Plain transmission gives the welded response** (with equal coefficients; a conductivity contrast or a finite contact conductance exposes A, [decisions](../../decisions.md) item 1, added by the December 5 deep review). A continuous trace alone leaves room for an interface operator that changes the readings. A bounded zeroth-order strength in the continuous-trace flux law gives the welded tangent law at leading order under apex rescaling. With a Neumann top its first sector-one exponent is 1. A scale-free continuous-trace contact with outward derivative sum c u/ρ survives that rescaling and moves the exponent continuously along the first real branch. At 45° the computed sector-one exponent is 1.1438 for c = −1. The welded column in §9a refers to plain transmission and to the leading tangent exponents for those bounded strengths.
- **Sealing reveals A (computed three times independently).** If the fields are sealed at Γ, the field near A scales with non-integer exponents that no change of coordinates alters:
  - **Interior:** the first exponent for fields winding once around the axis is **2 exactly, and only at 45°.** Proved: the exponent falls strictly as the cone opens.
  - **Exterior:** the first such exponent is **0.72179**, below 1. A rival with smooth geometry and material, regular boundary conditions, regular data and an elliptic law cannot produce an exponent below 1; mixed Dirichlet and Neumann conditions alone can give a half-power on a smooth wall. A second exponent separates the cone from a tuned edge.
  - **What reads it:** a family of cells approaching A, driving at P_v and reading at P_r.
- **Under heat or static clocks** the apex contributes nothing a single cell can isolate. Its influence is suppressed until the base and walls mix in.
- **Under a wave clock (independent pre-registered replication: partly passed).**
  - **Geometry.** At exactly 45°, every cell's echo from P_r to P_v passes through A and arrives at ρ_r + ρ_v. Below 45° there is an earlier genuine reflection; above 45° only weak apex diffraction arrives.
  - **Before the replication: three of the four original forecasts failed.** The team's first pass froze four echo forecasts before computing.
    - E1 passed: the link-kernel sum |D(L)| grew like L^{3/2} at 45° (fitted slope 1.53) and stayed bounded at 40° and 50°.
    - E2 failed: the 45° time-domain slope, 0.60, fell inside its band [0.5, 0.95], but 40° (0.66) and 50° (0.52) fell outside theirs, so the slopes did not separate the regimes.
    - E3 failed: in the gated low-frequency spectrum, 40° fell outside its band and 45° was not strictly between 40° and 50°. The 45° value was −0.499 on k ∈ [12, 40], inside its band [−0.5, −0.05], and −0.563 on k ∈ [26, 40], outside it.
    - E4 failed: in the gated high-frequency spectrum (k = 80–170) the exponents were +0.460, −0.214 and −0.123 at 40°, 45° and 50°. The 45° value was inside its band, but not between the other two.
    - The replication below was pre-registered because of these failures. Its code was independent; its knowledge was not. Before writing its procedure, the replicator read the first pass's notes, for setup only and without running their code. Those notes included a post-hoc 45° exponent of −0.39, and the band it then froze, [−0.35, −0.15], excluded that value.
    - Sources: team archive `20261205-claude-research-team/team/s1-spectral/notes.md` and `team/b3-echo/notes.md` (outside the repo). Commit 108c3e1 removed this disclosure when it upgraded the grade; it is restored here.
  - **Replication.** Independent code; procedure frozen before computing; k = 100–400; three pad pairs.
    - 40° passes, with exponent ≈ 0, a reflection matching geometric optics in absolute size.
    - 50° passes, with exponent ≈ −1, diffraction.
    - 45° gives −0.35 to −0.37. That narrowly misses the forecast band [−0.35, −0.15] but does not trigger the stated failure criterion [−0.45, −0.10].
  - **After the fact.** An echo-only sum extended to k = 5000 converges to the forecast k^{−1/4}: the local exponent is −0.248 − 1.16/Λ, and that correction accounts for the miss.
  - **Grade after the grazing-A control: k^{−1/4} is a law of grazing A, not of 45°.** The forecasts were frozen before any amplitude was computed.
    - **50° cone, pads placed so their one-bounce path grazes A** (Δθ = 90.49°): window exponent −0.359 and −0.357, against −0.358 at 45°. The grazing hypothesis passes and the 45°-signature hypothesis fails. The leading grazing amplitude is the same at every half-angle for one-bounce paths (proved: the mirror kick 2cot(ℓ/2) does not depend on α), and the 50° amplitude is within 4.2–5.3% of the 45° one over the window, a gap that closes like 0.73/Λ.
    - **45° law with its 1/Λ term, frozen from one pad ratio and tested on ratios 4 and 8: passes** (amplitude within 0.5%, window exponents −0.344 and −0.339 against −0.341 and −0.336 predicted, extrapolated exponent −0.248, coefficient 1.15). The 45° regime's quantitative law is therefore now a frozen-forecast result. Its form, A ∝ k^{−1/4}(1 + O(1/Λ)), is the grazing law.
    - **What remains 45°-specific.** 45° is the one half-angle at which every cell's two pads, lying on one generator, graze A through a single bounce, all at once. Same-generator grazing also occurs at other angles with more bounces, for example three chords at cos²α = 2/3 (35.26°).
    - **Failures, recorded.** The 60° grazing test was inconclusive: its extrapolation failed its validity gate because nearby paths crowd it. Both lit non-grazing controls failed their bands, because pads on different generators also receive a creeping, whispering-gallery family along the concave wall. That flaw is in the control's design and is a real effect for any cell whose pads are on different generators.
  - **Access.** A wave clock, and echoes read across a family of cells. The ceiling theorem allows a single reciprocal trace to be faked. A law across cells, or a drive and a read at different pads of one cell, lies outside it; whether either certifies the geometry is open.
- **The α parameter of the shelved apex extension is not conical (proved).** Every interior point and every smooth Neumann boundary point of a 3D domain admits the same extension.

## 5. Exact structure from established mathematics

Lean core (PR #26) certifies over the rationals the half-ball inequalities, the shell polynomial and the upper Gelfand–Tsetlin interlacing. The Hilbert–Schmidt pushforward and the flat Duistermaat–Heckman identification are hand derivations with a Monte Carlo check. The physical readings of the endpoint operations are interpretations.

- **The cell domain is half the Bloch ball.** With its volume measure it is half the qubit state ball with Hilbert–Schmidt measure. The map is: depth below A gives m, distance from A gives j.
- **A cell is a U(2) Gelfand–Tsetlin pattern.**
  - P_v is the spectrum, the diagonalised state.
  - P_r is full dephasing.
  - The mirror is the Schwinger change of variables.
  - The endpoint totals are the separate laws of j and m, and the pairing is their joint law.
- **Where the pairing lives.** On the rotation-invariant (hat-box) class, either total determines the joint law. The pairing lives entirely in the anisotropic part.
- **The mirror link.** A cell's chart coherence equals the determinant at its partner, through the interlacing gaps.
- **Not cone-specific.** The flat table is also a Duistermaat–Heckman measure (the Hopf map).
- **Rival for the local setpoint quantities.** The setpoint curvature and the one-cell tan β identity are matched by an osculating cylinder or by a surface of revolution that equals the cone near both pads. Only analyticity excludes those, so the apex exponents remain the robust invariant.

## 6. Mechanisms for the pairing

- **Closure identity (computed symbolically).** Pooled totals evolve as ∂ₜ(a+b) = (a+b)″ + (B − ∂²)b. The pairing reaches the totals only through the product of two factors: the ring weight, which makes the setpoints distinguishable, and the exchange current at the sealed surface, which is collisions. That accounts for every row of the Wall's pooled table.
- **Contact law (Lean for finite parameters).** An exchange-symmetric contact law, under the plain value swap, is two Robin parameters, one for the mirror-even sector and one for the mirror-odd. Sealed versus welded is Neumann versus Dirichlet in the odd sector; welding is the infinite-parameter limit, outside the Lean statement.

## 7. What died

- The apex extension parameter α as a cone effect.
- The pooled mode count as a cone fingerprint.
- The Codex near-contact kernel as an apex effect: it is Γ's local shape.
- The equilibrium "late signal": it is volume arithmetic.
- Aperture detection against fitted homogeneous rivals.
- The 4-bin cross-ratio, which failed under refinement.

## 8. Decisions that are Will's

1. **How the fields touch at Γ.** The open choices are sealed, welded or bounded zeroth-order continuous-trace coupling, and scale-free continuous-trace contact c/ρ. Sealing gives separate apex exponents for the two fields. Plain welding and a bounded zeroth-order contact share the leading welded sector-one exponent, while a scale-free contact allows the exponent to depend on both half-angle and c. The choice also determines whether the half-angle at A is measurable at realistic precision. With c prescribed the angle is the only unknown in the scale-free family. In the simulated two-sector test with c unknown, separating 5° required about 0.003 per exponent in the continuum and about 0.0084% precision in adjacent read differences at 1,024 bins under the sampled bias allowance. At 0.1% difference error, 40–50° remained compatible at every mesh. The test used sector-selective ring readings and tabulated gaps between powers. The top boundary condition also matters. With a Dirichlet top the sealed exterior sector-one exponent at 45° becomes 2.
2. **Whether the clock is a wave.** Only a wave clock gives a cell an echo through A. The k^{−1/4} amplitude is the law of one-bounce paths grazing A at both half-angles tested, 45° and 50° (frozen control, §4 and §9 g); the 60° test was inconclusive. What a wave clock adds at 45° is that every same-generator cell grazes A through a single bounce at once. That is a statement about all cells together, readable only as a law across a family of cells.
3. **Whether the field law is isotropic.** If it is, the four-bin energy experiment already distinguishes cone angles. If it is not, a directional material is the same geometry in other coordinates.
4. **What "depends on the conical geometry" means.**
   - A rival counts only if it differs from the cone in an invariant.
   - The rival class is declared before the data, with its dimension.
   - The natural rival family for 45° is cones of other slopes, with the same law, coupling and instrument.

**Files.** Every member's scripts, outputs and derivations, together with the lead's checks, are archived on Will's Mac in `~/Developer/obelisk-replay-archives/20261205-claude-research-team/` (5.4 MB; `team/<member>/` and `lead/`). The exact Lean parts are in PR #26.

## 9. Reconciliation with the parallel 13-seat programme

A second Claude session ran thirteen research seats the same night without seeing this team's results. Its synthesis and the thirteen seat reports are copied in [seats/](seats/). The two programmes meet at seven points. Each number below that this page relies on was recomputed by the lead from Legendre functions or sympy (scripts in the archive's `lead/`).

### a. Apex exponents: one table

The November 14 v1 study already tabulated the sealed 45° apex exponents. Its interior Neumann cap gives exact 2 for m = 1, and its exterior region with zero slope on both Γ and the apex plane gives 0.721788. The table below credits those values and includes the v5 recomputations and slope comparisons. [v1 apex table, November 14](https://github.com/WILLxORxBILLY/obelisk-theory/blob/3a067ad6f04b13d9929b88047bd31e958665df5f/records/runs/20261114-foundations-onslaught/03_VORTEX_VACUUM_SUPERRADIANCE.md)

Field u = ρ^s Y(angle) e^{imθ} near A, with Neumann on Γ (the sealed law). The interior is the cap of half-angle α about the axis. The exterior is the zone from α to 90°, with the top plane h = 1 Neumann unless stated. A flat Neumann wall and the open cylinder both have a half-space tangent at A. Plain transmission and bounded zeroth-order continuous-trace contact have the welded law at leading order. A scale-free continuous-trace contact c/ρ can shift the apex exponent (§4).

| Sector | Region and conditions | 45° cone | 30° | 40° | 50° | 60° | Flat wall, open cylinder, welded |
|---|---|---|---|---|---|---|---|
| m = 0 | interior, first nonconstant | 4.40533 | 6.83540 | 5.01200 | 3.92070 | 3.19569 | 2 |
| m = 0 | interior, second | 8.44711 | | | | | 4 |
| m = 1 | interior, first | **2** (exact only here) | 3.11960 | 2.27540 | 1.78338 | 1.46799 | 1 |
| m = 1 | interior, second | 6.33389 | | | | | 3 |
| m = 2 | interior, first | 3.63324 | 5.49283 | 4.09047 | 3.27397 | 2.75259 | 2 |
| m = 0 | exterior, Neumann top, first nonconstant | 3.61178 | 2.67483 | 3.23001 | 4.09553 | 5.56735 | 2 |
| m = 1 | exterior, Neumann top | **0.72179** | 0.81728 | 0.74949 | 0.69804 | 0.66120 | 1 |
| m = 2 | exterior, Neumann top | 1.77561 | 1.91924 | 1.82467 | 1.72991 | 1.65426 | 2 |
| m = 0 | exterior, Dirichlet top | 1.69533 | | | | | |
| m = 1 | exterior, Dirichlet top | 2 | | | | | |

- **The m = 1 interior value of 2 is a proved fact.** On x² + y² = k²z², ∇(xz)·∇(x² + y² − k²z²) = −2xz(k − 1)(k + 1), and xz is harmonic, so xz is a Neumann field of the solid cone exactly when k² = 1 (sympy). The exponent decreases strictly in the half-angle (spectral member, proved).
- [Lean certificates](../../Obelisk/Bridges/SealedApex.lean) verify harmonicity and whole-wall zero flux for the polynomial above. On the interior sector-one lattice its radial amplitude times depth has zero stiffness away from the base with equal halves. With integrated triangle volumes the diagonal stiffness there is −1/(12n). The spectral ordering remains a separate paper result.
- **The exterior m = 1 value 0.72179 is below 1 at every slope tested.** It separates the cone from the flat wall and the open cylinder at every slope, and it identifies 45° only through its value.
- **All entries were recomputed by the lead** from Legendre functions (the m = 2 rows with order −m functions, to avoid a spurious ν = 1 root). The 45° values agree with the spectral and coupling members.
- **Access.** Every exponent needs a family of cells approaching A, or a scaling limit. Sector 0 can be driven and read through uniform rings; every sector m ≥ 1 also needs an angular drive and readout with profile cos mφ.
- **Measured on finite hosts ([sector hosts](../../arena/sectors/README.md), forecast committed first).** Sector hosts (the meridian host plus m²/r²) reproduce all six 45° values from a family of cells approaching A: static response, drive at P_v, read at P_r, 2048 bins, within 5%, on the equal-half diagonal. An [independent review](https://github.com/WILLxORxBILLY/obelisk-v5/pull/30#pullrequestreview-6200823219) reproduced every frozen verdict. With integrated triangle volumes the 45° exterior m = 1 row fails the frozen convergence rule.

  | Sheet | m = 0 | m = 1 | m = 2 |
  |---|---|---|---|
  | Exterior | 3.6154 | 0.7432 | 1.8416 |
  | Interior | 4.4080 | 2.0011 | 3.6340 |

  - Four of twenty rival rows missed their own frozen bands, because a close next exponent contaminated the frozen fit window. A labelled post-hoc two-exponent fit recovers every value within 0.3%.
  - **The reading.** In sector 1 the cone splits the open cylinder's single exponent 1 into 0.72 (exterior) and 2 (interior). Only the 2 is special to 45°; the exterior value moves smoothly with slope.
  - **The instrument.** These hosts drive and read one chosen angular sector through a ring with profile cos mφ. A uniform ring has zero overlap with every sector m ≠ 0. Whether the cell's two point setpoints give that access, and whether a held-out host can be identified with the original cell instrument, is the open point-pad experiment.

### b. Fold: "records the law" and "only at 45°" are one statement

- **Seat 3:** for any constant transport metric on the meridian whose inverse is mirror-symmetric, [[α, β], [β, α]], the fold's leak-free patterns are exactly the functions of that metric's invariant α(x² + y²) − 2βxy. So the fold kernel records the law, not the cone.
- **This team:** under the sealed heat law, a nonconstant fold-safe class exists only on the 45° cone.
- **Both hold.** Seat 3 assumes the law's metric is mirror-symmetric. For the Euclidean law in a cone's own pair coordinates the inverse metric is diag(1, m⁻²), which is mirror-symmetric exactly when m = 1. So "the kernel records the law's metric" and "the 45° cone is the only slope where primitive 2's Euclidean law (provisional pending decision 19) is mirror-symmetric" are the same condition. At other slopes the generator gains the wave part (1 − m⁻²)(∂xx − ∂yy), and the seal and the outer wall together force constants (§3).
- **Two different questions.**
  - Seats 6 and 12 ask about exact lumpability for every state, in the Rogers–Pitman (weak lumpability) sense: no partner split makes the cone's fold Markov, and only weight r² or the m = ½ sector would.
  - This team asks about zero initial hidden motion for a class of patterns.
  - Both are true. The first concerns the whole semigroup; the second concerns the first time-derivative on a class. They also use different folds. The first splits amplitudes: each sheet's field is compared after removing the weight w^{p/2}. The second folds volume-weighted densities, which is the fold P behind the arena's fold-memory results. Weight r² and the m = ½ sector remove the bulk residual only in the first. Under P, weight r² keeps the same kernel as weight r, so the same patterns leak, and at m = ½ even A-centred patterns leak. *(Amended by the December 5 deep review: the earlier wording said "on every preparation" and did not distinguish the folds. [Record](deep-review.md))*
  - **Measured ([sector hosts](../../arena/sectors/README.md)).** The seats' bulk forecast passes: the Rogers–Pitman residual falls like n⁻² at m = ½ and stays at its nonzero limit at m = 0 and m = 3/2. Two qualifications:
    - The m = ½ cancellation is of row sums, not matrix entries.
    - Boundary rows keep memory in every sector (at Γ identically across sectors).
  - FlatMeridian has zero residual exactly, so the m = ½ bulk result is not cone-specific.

### c. Real or complex: not a choice within the declared volume

- **The declared volume dV = r dr dθ dh already carries both laws, read in two charts.**
  - **Solid cone as real symmetric 2×2 matrices with free trace:** the gap density is ∝ r, so β = 1 (rebit).
  - **Cells under the Archimedes chart** (depth x as L_z, distance y from A as |L|): Lebesgue measure on the Bloch half-ball, which is the Hilbert–Schmidt measure. Integrating x over the Gelfand–Tsetlin interval [0, y] gives a radius density ∝ y², so β = 2 (qubit).
  - Computed by the lead; Bloch-ball identification Monte-Carlo checked by the Archimedes member.
- **Seat 12's weight r² is a different body.** In pair coordinates it means the radial variable lives in ℝ³: complex Hermitian 2×2 with free trace, a four-dimensional body. It would change primitive 2's volume. It is not a reading of it.
- **The fold residual is not a β mismatch between the charts** (computed). It equals the difference of the two sheets' Liouville potentials, V = Δ√w/√w: −1/(4y²) on the exterior (weight y) minus −1/(4x²) on the interior (weight x). That is ±(x² − y²)/(4x²y²), seat 12's residual. The fold compares the two sheets pointwise, where both weights are β = 1 in their own radial variable. The β = 2 law of the cells' chart appears only after integrating over the Gelfand–Tsetlin interval, which the fold does not do. With weight r² on both sheets the residual is 0 (computed).
- **What goes to Will is therefore not "r or r²".** The question is whether the body stays three-dimensional (declared), or becomes Hermitian with free trace (one more dimension). The qubit reading is available without any change.

### d. Contact at A: a candidate that needs Will's ruling

- **Sealed alone decouples the fields at A.** The sealed operator alone (Friedrichs on both sides) reflects totally.
- **Joining them needs a chosen contact.** The two fields can be joined at A by a chosen self-adjoint contact, a U(2) family. Seat 5's scale-free contacts are the two decoupled ones and a circle with s-wave reflection amplitude cos 2t. Only the selected isotropic and conductive pair, and their sign-reversed partners, reflect with amplitude ±0.414214 = ±tan(π/8) and transmit a flux fraction 0.828427 = 2√2 − 2. Seat 5 allows such contacts under wave or Hamiltonian laws; the obstruction concerns Markov heat on the original volume and the specified unshifted clocks.
- **Freedom exists only in modes whose exponent is below ½.** Deficiency needs link eigenvalue μ < ¾, which here means only the constant modes (spectral member, computed).
- **The exponents need no choice.** The exterior m = 1 exponent 0.72179 lies outside that range, so the table in (a) is fixed without choosing a contact.
- **Any transmitting contact makes A a source.** It puts a 1/ρ term at A, and Will has corrected an assistant before for treating the apex as an emitter.
- **Status:** a candidate law, recorded with its cost. It is not a result.

### e. Turn around the axis (seat 13's top candidate)

- **The arithmetic is exact.** A field carrying a direction on Γ, transported once round the axis, returns turned by the deficit 2π(1 − sin 45°) = (2 − √2)π ≈ 1.8403 rad, at every depth. On a cylinder or a flat sheet it returns unturned. The coupling member's link eta, −(1 − 1/√2), is the same deficit divided by 2π.
- **A direction field on Γ is not a primitive.** The candidate connects to Will's "its just polarity", whose full sentence continues to the is/isn't symmetry and what radiality means; v1 and v3 formalized it as a sign flip and a winding number, so the reading needs his ruling (decisions item 7).
- **Rivals:**
  - other slopes (one alias at 17.03° for p = 1, separated by the setpoint-line axle);
  - a flat ring with an Aharonov–Bohm flux, exposed by the scalar exponent spacing (√2 against 1);
  - a spherical cap of equal total curvature, exposed by reading at two depths.

### f. Wording

Write "self-dual under the metric pairing" everywhere; the Lean already says so. Order self-duality holds at every slope, so a bare "45° = self-duality" is wrong. This page is corrected accordingly (§3).

### g. The echo: 45° or grazing A? (answered)

- **The control was run with its forecasts frozen first:** a 50° cone with pads placed so their one-bounce path grazes A. It gives the same window exponent as 45° (−0.359 against −0.358). So k^{−1/4} belongs to grazing A, and the 45° content is only that every same-generator cell grazes A at once through one bounce.
- **The 1/Λ term is a frozen-forecast pass.** The 45° law with its 1/Λ term, frozen from one pad ratio, passes on ratios 4 and 8. It is not yet derived analytically.
- Details are in §4.
