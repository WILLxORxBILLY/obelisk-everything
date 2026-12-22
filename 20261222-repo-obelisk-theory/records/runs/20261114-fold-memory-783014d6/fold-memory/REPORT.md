# Observing through the fold: when the folded density forgets, and what its memory shows

Agent-written, 2026-11-14, by Claude Code session 783014d6, on a pasted mission of 2026-11-14 (a paste; its wording is not Will's). **Not filed.** It lives only in this session's scratch folder, by Will's note of 2026-11-14 (an image he sent): keep the report and scripts in the scratch folder, put nothing on `main`, and park the work with tracker #225 and #226 for the head. There is no tracker issue and nothing is committed. One adversarial check was run; see the end.

This is candidate mathematics only. It adopts nothing, changes no theory text, and gives no meaning to A, depth, the hemisphere or any reading. The dynamics used are test generators chosen to probe the fold. They are not proposed physics. No exchange law across any surface is considered: every wall here lets nothing through. That keeps this work clear of #226's subject, physical two-sided interface exchange. The geometry and the fold are taken as already established in [the fold audit](../fold-state-audit/REPORT.md) and are not redesigned.

How each statement is backed:
- **Lean:** compiled in [FoldMemory.lean](FoldMemory.lean) with plain `lean` against the main checkout's prebuilt Mathlib, using [leanc.sh](leanc.sh). Exit 0, no errors, no warnings, no `sorry`. All eight `#print axioms` lines show only `propext`, `Classical.choice` and `Quot.sound`. The log is [lean.out](lean.out).
- **Checked:** a numbered check in [fold_memory_checks.py](fold_memory_checks.py). All 61 lines pass; the output is [checks.out](checks.out). A "planted" line is a wrong statement that the check must reject, and it is rejected. Checks D4, G1b, G6, I5 and the present form of H4 were added after the adversarial check.
- **On paper:** proved here and not machine checked.

## The answer, in plain words

**When is the folded density Markovian?** "Markovian" here means its future follows from its present alone, by a fixed law. On the solid cone, it never is for natural local motion. The reason is geometric, and it sits in one place: the cone's slanted side.
- A column over the point u runs from the side, at depth |u|, down to the flat base. Motion sideways at a fixed depth can always leave a column through its flat base end. At the side end it cannot: next to it, on the outer side, the neighbouring column has not yet begun.
- So the rate at which content leaves a column depends on where in the column it sits. Content at the side end is held back.
- That single fact is the whole source of memory. At every instant, the hidden arrangement inside the columns changes the folded density's rate of change through one number per column only: the **side excess**, how much the density at the side exceeds the column's average. Other hidden rearrangements reach the folded density later, once motion along the column has carried them to the side.
- A cylinder, whose columns all have flat ends, folds with no memory at all under the same motion, whatever happens inside the columns. Neither conservation nor unequal exchange rates make memory by themselves. Memory needs the visible motion to depend on the hidden position. On the cone, the side supplies that dependence.

**How much memory, and for how long?** Suppose content mixes along each column much faster than it moves sideways, with ratio κ_v/κ_h of the two rates.
- The hidden information stays relevant for about the time content needs to cross a column. For the column over u that is w²/(π²κ_v), where w = 1 − |u| is the column's length. It is shortest near the rim and longest on the axis.
- For the folded density, the memory is only apparent once a brief transient has passed. A corrected law exists that is exactly self-contained. To first order in κ_h/κ_v it lowers sideways spreading along the radius by the factor 1 − κ_h/(3κ_v).
- What the hidden start leaves behind is a one-time shift of the starting folded density, plus a transient lasting a few column-crossing times. From a start already spread evenly along each column, that shift is of second order in κ_h/κ_v. After the transient, the corrected law is exact (checked to 10⁻¹⁰).
- The memory that persists shows only in the statistics of paths. Measured as information, I(future ; past | present) is the expected gain in log-loss from knowing the past, over the best predictor that knows only the present. It is fourth order: it falls like (κ_h/κ_v)⁴ (slopes −4.05 and −4.04 for the cones checked).

**When does it vanish exactly?** For dynamics with detailed balance (reversible), four things coincide (Lean for the algebra):
- the folded density has a self-contained law for every starting density;
- the folded process at equilibrium is Markov;
- the one-step conditional mutual information is zero;
- the second moment closes: "fold, run twice" equals "fold-run, twice".

So for reversible dynamics, any memory at all shows up already in a single computable second-moment defect. On the cone none of the four holds.

Without detailed balance the equivalence fails, and a counterexample shows it. A ring has a hidden compass bit in each column. Its folded process at equilibrium is exactly Markov, yet its folded density is not self-contained.

**What does the memory reveal about the hidden structure?** Less than one might hope, and in two different measures:
- **The folded density's memory kernel** shows the relaxation rates the coupling touches, with their weights. For the cone these are:
  - the ladder of rates n²π²κ_v/w², whose start fixes w²/κ_v;
  - a half-order onset at short lags;
  - the coefficient 1/3.

  It does not show them column by column. In a two-column example, columns with one hidden cell each (rates 1.3 and 5.0) and columns with two hidden cells each give exactly the same folded-density law.
- **The statistics of paths** show more. In that same example the three-time laws differ.
- **What no measurement can show.** A column with a branched hidden interior and its unbranched equivalent give identical folded processes in every finite-time law, with memory present.

How much of each column the path statistics pin down is not settled here.

**What is the least extra information that restores a self-contained law?**
- *For every starting density, at all times:* every hidden number on the lattice cone, M² of them for M depth levels. None is invisible. In the continuum this is infinitely many.
- *Once the brief transient has passed (fast mixing):* none. A one-time shift of the starting folded density, one number per column, absorbs the hidden start.
- *At leading order:* the side excess, one number per column.

---

## 1. Setting

The notation follows the fold audit.
- **The cone.** Ω = {(u, d) : |u| ≤ d ≤ 1}, with u ∈ ℝ² horizontal and d the depth below A. The column over u is c(u) = {(u, d) : |u| ≤ d ≤ 1}, of length w(u) = 1 − |u|. Its upper end lies on the lateral surface L, where d = |u|. Its lower end lies on the base B, where d = 1.
- **The fold.** P = p_* pushes a density on Ω onto the disc 𝔻 by integrating along each column: p(u) = ∫_{|u|}^{1} ρ(u, d) dd.
- **The hemisphere.** A laying 𝔻 → H is a fixed one-to-one relabelling of the folded value. It changes none of the following: whether the folded process is Markov, the conditional mutual informations, and the memory kernels (which change only by the change of coordinates). Everything is therefore stated on the disc.

**Dynamics.** G is a forward generator of a conservative Markov evolution, dρ/dt = Gρ, with no flux through any wall.
- **Local motion** means horizontal motion at fixed depth, plus any motion along the column.
- **In the continuum:** ∂_t ρ = ∇_u·(κ_h ∇_u ρ) + (any conservative motion along each column), with no flux through ∂Ω.
- **On the lattice** (the meridian slice, for checks):
  - The cells are (i, j) with |i| ≤ j ≤ M, so column i has N_i = M − |i| + 1 cells.
  - Hops go to horizontal and vertical neighbours.
  - The **side cell** of column i is (i, |i|). For i ≠ 0 it is the only cell in its column with no horizontal neighbour on the outward side. For i = 0 it is the apex cell, which has no horizontal neighbour at all.

  Facts about the direction along the column do not depend on whether the horizontal space has one or two dimensions. Only the metric of the horizontal drift does.

**The eliminated-variable bookkeeping.** These definitions hold for any fold, any generator and any lift.
- A **lift** R spreads a folded density back over the columns by fixed profiles, with PR = I. The natural one for a chain with stationary law π is the stationary column profile, R_π = D_π Pᵀ D_π̄⁻¹.
- Q = I − RP projects onto the hidden directions. Its range is exactly ker P.
- The **folded drift** is Ḡ = PGR.
- The **in-coupling** (hidden → visible) is N = PGQ.
- The **out-coupling** (visible → hidden) is M = QGR.
- The **hidden generator** is H = QGQ.

## 2. The exact eliminated-variable law (known: Zwanzig 1961, Mori 1965)

For every starting density ρ₀, the folded density obeys exactly

  dp/dt = Ḡ p + ∫₀ᵗ K(s) p(t − s) ds + f(t),  with K(s) = N e^{Hs} M and f(t) = N e^{Ht} Q ρ₀.

- Ḡ p is the self-contained drift.
- The integral is the memory, with kernel K(s).
- f(t) is the contribution of the unresolved hidden start.

(Checked A1, in the Laplace domain, to 6 × 10⁻¹⁷. Dropping f is rejected.)

The memory needs **both** couplings: the visible part must stir the hidden part (M ≠ 0), and the hidden part must feed back (N ≠ 0). There are two classical exact closures:

- **N = 0** (Dynkin's criterion, strong lumpability; Kemeny and Snell 1960). The law is self-contained for every starting density, with no memory and no initial term. Equivalently, PG = Ḡ'P for some Ḡ' (Lean: `lumpable_iff_intertwines`). This holds for every lift (checked A2).
- **M = 0** (Rogers and Pitman 1981, intertwining). The lifted profiles are carried into lifted profiles. The memory is then zero, and the initial term vanishes whenever the start is a lifted profile.

## 3. Where the cone's memory comes from (Theorem 1)

**3.1 The exact folded flux (on paper; lattice version checked D1).**

Conservation along a column gives ∂_t p + ∇·J̄ = 0 exactly. Here J̄ = ∫ J_h dd is the column-integrated horizontal flux. The no-flux condition on the side cancels the boundary terms. For depth-independent κ_h, Leibniz's rule then gives:

  J̄ = −κ_h (∇p + ρ(u, |u|) û), û = u/|u|, which splits as J̄ = −κ_h w ∇(p/w) − κ_h θ û.

The two terms:
- **−κ_h w ∇(p/w)** is the Fick–Jacobs flux. As a folded law it is diffusion with an entropic drift toward the axis, of velocity κ_h ∇ log w. Its stationary density is p̄ ∝ w = 1 − |u|, which is the even fill of the solid cone pushed down, as before.
- **θ(u) = ρ(u, |u|) − p(u)/w(u)** is the side excess. It is the only channel by which hidden structure reaches the folded density.

On the lattice the identity is exact. The flux from column i to column i + 1 (for i ≥ 0) equals κ_h(p_i − p_{i+1} − s_i), where s_i is the content of the side cell of the longer column (checked D1, to 2 × 10⁻¹⁵).
- A hidden rearrangement that leaves every side cell's content unchanged does not change the folded rate of change at that instant.
- It does reach the folded density later, once motion along the column brings it to the side: every hidden direction is eventually seen (check K1).
- Every rearrangement that moves side content changes the folded rate at once (checked D2).

**3.2 Theorem 1 (obstruction).**
1. *Continuum (on paper).* Take horizontal diffusion whose rate does not depend on depth, with any conservative motion along the columns and no-flux walls. The fold has a self-contained law for every starting density **if and only if both ends of every column are flat**. Equivalently, the depths a(u) and b(u) of the two ends satisfy κ_h∇a = κ_h∇b = 0.

   *Proof.* For ρ ∈ ker P, PGρ = ∇·(κ_h (ρ(u, a)∇a − ρ(u, b)∇b)). The traces at the two ends can be chosen freely while keeping every column's integral zero. On the cone a = |u| and b = 1, and the claim then reduces to the following: a compactly supported radial field g û with ∇·(g û) = (1/r)∂_r(r g) = 0 must vanish. Since |∇a| = 1 away from the apex, the cone's fold is never self-contained. ∎
2. *Lattice (on paper; checked D3, D4).* Take nearest-neighbour horizontal hops at fixed depth with any positive rates, including rates that depend on depth. Then:
   - with any motion within columns, the fold is **never** strongly lumpable (Dynkin);
   - with any motion within columns, **no strictly positive column profile is preserved**;
   - if the motion within each column can carry content from every cell to the side cell (true for the symmetric vertical exchange used throughout), **no column profile at all is preserved**, so the Rogers–Pitman route is closed.

   *Proof.*
   - Dynkin: the side cell of column k cannot hop to the outer column o. So the rate from column k to column o is not constant over column k (it is zero at the side).
   - Rogers–Pitman: what arrives in column k from column o lands only on cells shared with column o, never on k's side cell. So GR = RḠ forces the lifted profile r_k to vanish at the side cell. At a cell where r_k = 0, the profile's rate of change is the inflow from the column's own cells, which is ≥ 0 and must equal r_k·Ḡ_kk = 0. So r_k vanishes on every cell that feeds that cell. Going backwards, r_k vanishes on every cell from which the side cell can be reached, so r_k ≡ 0 when the side can be reached from every cell. That contradicts r_k summing to 1. ∎

   The reachability condition is needed. With no motion along the columns, or motion only toward the base, the lift that puts each column's content on its base cell is preserved exactly (checked D4).
3. *Reversible case.* If the motion is reversible, even the equilibrium folded process is not Markov (Theorem 2 below; checked H1, where the CMI is positive at every rate tried).

**Controls (checked D3).**
- A cylinder whose columns all have flat ends is exactly self-contained for any motion inside the columns, including random asymmetric vertical rates, as long as the horizontal rate does not depend on depth.
- Once the horizontal rate depends on depth, the cylinder is no longer self-contained.

**3.3 What does not create memory.** Conservation alone does not, and neither do unequal exchange rates or unequal relaxation times.
- In the two-layer ring of §4.2, with equal layer diffusivities and exchange rates 0.3 and 4.0, the fold is exactly self-contained (checked F2).
- Memory appears only when the visible motion depends on the hidden coordinate: different layer diffusivities, or a slanted side.

## 4. Exactly soluble cases, and how they relate to the continuous fold

**4.1 The four-cell cone (M = 1), the two-depth-layer discretisation (checked E1–E4).**

The cells are:
- the apex (0, 0);
- the centre of the base (0, 1);
- the two rim cells (±1, 1).

Hops between base cells run at rate κ_h. The apex and the base centre exchange at rate κ_v. The lower layer, the apex, cannot move sideways at all; this is how the slanted side appears in a two-layer model. Exactly:
- **drift:** Ḡ = κ_h [[−1, ½, 0], [1, −1, 1], [0, ½, −1]], which is Fick–Jacobs on the lattice;
- **kernel:** K(s) = c dᵀ e^{−(2κ_v + κ_h)s}, with c = κ_h(−1, 2, −1) and d = −(κ_h/2)(1, −1, 1);
- **unresolved start:** f(t) = c θ₀ e^{−(2κ_v + κ_h)t}, where θ₀ is the apex excess.

One number, the apex excess, restores a self-contained law. The kernel is weighted-symmetric and non-negative, as Theorem 2 requires.

**4.2 Two layers on a ring, the translation-invariant two-layer model (checked F1–F3).**

The layers diffuse at rates D₁ and D₂. Layer 1 passes to layer 2 at rate α, and layer 2 passes back at rate β. The equilibrium layer weights are π₁ = β/(α + β) and π₂ = α/(α + β). For the lattice wave k, with λ_k = 2 − 2cos(2πk/N):
- **drift:** −λ_k D̄, with D̄ = π₁D₁ + π₂D₂;
- **kernel:** K_k(s) = λ_k² π₁π₂ (D₁ − D₂)² e^{−(α + β + λ_k D̃)s}, with D̃ = π₂D₁ + π₁D₂.

So the **size** of the memory is set by the difference in diffusivity squared, times the variance π₁π₂ of the layer occupation. The exchange rates only set **how long** it lasts. The minimal completion is N − 1 numbers: the total layer imbalance summed over the ring is never seen (observable hidden dimension 6 of 7).

**4.3 From the lattice to the continuous fold (checked G1, J1–J4; continuum on paper).**

*Lattice.* For the M-level lattice cone with fast mixing along the columns, the first-order correction is exact (checked G1 to 4 × 10⁻¹⁶).
- **Off the axis**, it acts link by link. The flux from a longer column of N cells across its side link is multiplied by

  1 − (κ_h/κ_v)(2N − 1)/(6N),

  because the pseudo-inverse of the column's path Laplacian at its side cell is (N − 1)(2N − 1)/(6N) exactly (checked J1). As N → ∞ the factor tends to 1 − κ_h/(3κ_v).
- **On the axis**, the apex is the side cell of both of the apex column's links, so the two links share one correction. A step that is symmetric about the axis gets twice the per-link correction, and an antisymmetric step gets none (checked G1b).

*Continuum (on paper).* Solve the column profile to first order. With fast vertical mixing, the side excess is θ ≈ −(κ_h w/(3κ_v)) û·∇(p/w). Hence

  ∂_t p = κ_h ∇·( w (I − (κ_h/(3κ_v)) û ûᵀ) ∇(p/w) ) + O((κ_h/κ_v)²).

This is the known form of the first correction to Fick–Jacobs for a channel with one sloped wall. Zwanzig's w′²/12 for two symmetric walls, plus the term from the sloped midline, gives s²/3 for a single wall of slope s; here s = 1. I recall the asymmetric-channel form and did not check it against the papers.

*Relation of the two.*
- **Off-axis 2-cell columns (M ≥ 2).** These give the per-link coefficient 1/4 in place of 1/3: right in sign and order.
- **The four-cell cone.** Its only 2-cell column is the apex column. There the factor is 1 − (κ_h/κ_v)/2 for steps symmetric about the axis and 1 for antisymmetric ones (checked G1b: correction over base flux −1/2 and 0 at κ_h = κ_v). So the coarsest two-layer model is right in order but not in its angular structure.
- **One-pole kernels.** A one-pole (two-layer) kernel matching the continuum's first two moments would need exchange rate 15κ_v/w², above the slowest true rate π²κ_v/w² ≈ 9.87κ_v/w² (checked J4). The continuum kernel is not one exponential (§6).

## 5. Theorem 2: for reversible dynamics, the four conditions are one (Lean for the algebra)

Take a finite chain in detailed balance with its stationary law π > 0, folded by a partition into columns, with the stationary lift R = R_π. The following are equivalent:

- **(a)** the equilibrium folded process is Markov;
- **(a′)** at some sampling step h > 0, the equilibrium one-step conditional mutual information I(Z₂ ; Z₀ | Z₁) is zero;
- **(b)** the folded law is self-contained for every starting density: N = PGQ = 0, equivalently PG = Ḡ'P;
- **(c)** the out-coupling vanishes: M = QGR = 0;
- **(d)** the second moment closes: PG²R = (PGR)².

Three structural facts go with it:

- **The two couplings are adjoint:** N = D_π̄ Mᵀ D_π⁻¹ (Lean `in_eq_adjoint_out`; checked B1).
- **The second-moment defect is the kernel at zero lag:** PG²R − (PGR)² = NM = K(0) (Lean `second_moment`; checked B2). It is non-zero for generic reversible chains.
- **The memory kernel is completely monotone.** It is a sum of decaying exponentials whose weights are non-negative matrices in the weighted inner product (checked B3, B4). Its total satisfies

  K(0)/(fastest hidden rate) ≤ ∫₀^∞ K ≤ K(0)/(slowest hidden rate)

  in the weighted order (checked B5). So the computable defect K(0), together with the hidden relaxation rates, pins the size of the memory from both sides.

*Proof.*
- (b) ⇔ (c) ⇔ (d) for any matrix in detailed balance with positive weights and any fold with weighted-orthogonal rows. This is Lean `reversible_second_moment_iff` and `reversible_second_moment_iff_out`. For a partition fold it is `partition_reversible_closure`, together with `partition_gram` and `colWeight_pos`. The core step: (d) says NM = 0, and NM = D_π̄ (Mᵀ D_π⁻¹ M). The weighted Gram matrix Mᵀ D_π⁻¹ M vanishes only if M does (`gram_zero`).
- (b) ⇒ (a) is Dynkin's criterion. (a) ⇒ (a′) is immediate.
- (a′) ⇒ (b). Write P_h = e^{hG}. Zero conditional mutual information at step h means PP_hQ D_{z₁} P_h R e_{z₀} = 0 for all z₀, z₁. Summing over z₁ gives PP_hQP_hR = 0, which is (d) for the matrix P_h. P_h is itself in detailed balance with π, so the Lean theorem applies to it and gives P_h(ker P) ⊆ ker P. G is reversible, so its eigenvalues are real and λ ↦ e^{hλ} is one to one on them. Hence G is a polynomial in P_h, and G(ker P) ⊆ ker P, which is (b). ∎ (on paper, using the Lean core)

**In the continuum**, the same argument runs with the bounded self-adjoint semigroup P_h. If P_h leaves ker P invariant, it reduces it, so Q commutes with every function of P_h and hence with the whole semigroup. So reversible diffusion on the cone (no-flux walls, uniform equilibrium) has an equilibrium folded process that is never Markov, by Theorem 1.1 (on paper).

**Reversibility is needed (checked C1–C4): the compass ring.** Three columns sit on a ring. Each holds a hidden bit:
- bit 0 steps clockwise and bit 1 steps anticlockwise, both at rate κ;
- the bit flips at rates a and b;
- every step lands with a freshly drawn bit.

Then:
- the out-coupling is zero (|M| ≈ 5 × 10⁻¹⁶), so the equilibrium folded process is exactly Markov, with conditional mutual information 2 × 10⁻³²;
- the second-moment defect is zero;
- but the in-coupling is not zero (|N| = 0.95), and from a known hidden bit the folded density leaves the self-contained law (by 0.045).

So for non-reversible dynamics, zero memory at equilibrium does not mean a self-contained folded law.

## 6. Theorem 3: fast mixing along the columns, so timescale, size, and what is absorbable

Write G = γA + B. A moves content within columns and has spectral gap at least λ within each column; B moves it between columns. Let ε = ‖B‖/(γλ). **The lift R must be the lift by A's column equilibria (AR = 0).** For reversible G whose stationary law does not depend on γ, as in every check here, this is the stationary lift. For non-reversible G the stationary lift differs from it at order 1/γ, and the formula in item 2 then fails at first order (the adversarial check found residual slope −1.04 against −2.0). Everything below is on paper; the lattice-cone checks G2–G6 use M = 3 with κ_v from 50 to 800.

1. **How long memory lasts.** The hidden modes decay at rates of at least γλ − O(‖B‖), and the gap widens in proportion to κ_v (checked G2). For a column of length w with diffusion rate κ_v along it:
   - **the timescale:** the slowest hidden rate is π²κ_v/w² (checked J4), so the memory time is w²/(π²κ_v).
   - **the onset:** the column's own kernel at the side starts as (πκ_v s)^{-1/2} − 1/w (checked J3, to 0.6%). This half-order onset at short lags means no finite sum of exponentials represents the continuum memory.
   - **on the lattice:** every hidden direction is both stirred by and seen in the folded density (checked K1: M² of M², for M = 1 to 4).
2. **Apparent memory, of order ε, is absorbable.** The spectrum splits, and the slow invariant subspace is a graph over the folded densities. On it the folded law is **exactly** self-contained, with generator

   L_s = Ḡ + γ⁻¹ PBQ(−QAQ)⁻¹QBR + O(γ⁻²).

   Here L_s − Ḡ falls off as 1/κ_v (slope −1.02), and L_s − Ḡ − (correction) as 1/κ_v² (slope −2.01) (checked G3).
3. **For the folded density, no memory persists; there is a second-order slip and a transient.** From a column-equilibrated start:
   - the folded density follows e^{tL_s} to within O(ε²) uniformly in time (slope −2.03; 1.1 × 10⁻⁶ at κ_v = 800; checked G5);
   - it departs from the naive averaged law e^{tḠ} by O(ε) (slope −1.00; 1.7 × 10⁻⁴; checked G5);
   - the O(ε²) gap is entirely the initial slip, which is O(ε²) (slope −2.03; checked G4).

   Start the slow law from the slipped folded density instead. Then, after ten fast relaxation times, the gap is at most 1.4 × 10⁻¹⁰, and 4 × 10⁻¹³ at κ_v = 800 (checked G6). The memory that persists lives only in the statistics of paths (§7).
4. **What survives of a hidden start.** After the transient, a hidden start Qρ₀ matters only through m numbers, one per column. These are the slip γ⁻¹PB(−QAQ)⁻¹Qρ₀, which is O(ε) and is checked to within O(ε²) (checked G4). Nothing else about the hidden start is ever predictive again.

**How the result depends on the geometry.** The first-order correction depends on the hidden structure only through the Green value at the coupling site:
- w/(3κ_v) on the continuum cone;
- (N − 1)(2N − 1)/(6N) cells on the lattice.

The geometry enters only through the column length and the side's slope (here 1). The next order needs the second inverse moment of the coupling's spectral measure, w³/(45κ_v²) on the cone (checked J2; these are 2ζ(2)/π² = 1/3 and 2ζ(4)/π⁴ = 1/45). It also needs the hidden-to-hidden transport QBQ. So low orders depend on a few structural invariants, not on the detailed geometry.

## 7. Theorem 4: memory as information

Let Z be the equilibrium folded process sampled at step h. I(future ; past | present) is the expected log-loss regret of the best Markov predictor relative to the best predictor that uses the past. Below, I_χ² is χ²-information (the χ² form of mutual information).

1. **The product bound** (on paper; checked H2):

   I(Z_future ; Z_past | Z₀) ≤ Σ_b π̄(b) · I_χ²(Z_past ; X₀ | Z₀ = b) · I_χ²(X₀ ; Z_future | Z₀ = b).

   It holds for windows of any length, with no factor for alphabet size.

   *Proof.* Given Z₀ = b, the chain past → X₀ → future is Markov. The χ²-information of a pair equals the squared Hilbert–Schmidt norm of its centred conditional-expectation operator. That operator factors as T_{past,X}T_{X,fut}, and ‖ST‖_HS ≤ ‖S‖_HS‖T‖_op ≤ ‖S‖_HS‖T‖_HS. Finally, KL ≤ log(1 + χ²) ≤ χ². ∎

   In words: memory is at most (what the past leaves in the hidden present) × (what the hidden present says about the future).
2. **Reversible case.**
   - When the past and future windows have the same length, time reversal makes the two factors equal (checked H2b). The bound becomes Σ_b π̄(b) I_χ²(X₀ ; Z_future | b)².
   - Asymptotically the quantity itself is ½ Σ_b π̄(b) Σ_i s_i(b)⁴, where s_i(b) are the singular values of the hidden-to-future operator. So the bound is sharp to within the factor ½ when one hidden direction per column dominates.
   - On the cone that direction is the side excess. Observed: the ratio of the information to the bound tends to 0.50 for M = 1 and 2 (checked H2).
3. **Fast mixing.**
   - Each factor is O(ε²), because the starting position within a column affects the future only for a time of order 1/(γλ).
   - So I(future ; past | present) = O(ε⁴). For the cones checked, with κ_h = h = 1 and κ_v from 8 to 256, the factor slopes are −2.03 and −2.02, and the information slopes are −4.05 (M = 1) and −4.04 (M = 2) (checked H3).
   - Is this a precision artefact? The adversarial check repeated it in 60-digit arithmetic, and the local slopes converge to −4.00.
   - Longer windows add nothing measurable at these rates. With two past and two future observations, the value equals the one-step value to 2 × 10⁻⁷ relative, because the memory is shorter than one sampling step. The code does separate the two where the memory is longer (checked H4).
   - The size: 4.4 × 10⁻⁸ nats for the four-cell cone at κ_v = 8, and 5.4 × 10⁻⁷ for M = 2.
4. **When it vanishes.** For reversible dynamics it vanishes exactly when the folded law is self-contained (Theorem 2), and on the cone never. Without reversibility it can vanish at equilibrium while the folded law is not self-contained (the compass ring).

None of this says information is destroyed. The fold hides it: it stays in the full state, and the motion along the columns makes it irrelevant for prediction at the rates given.

## 8. Theorem 5: what the memory reveals, and what it cannot

Two different objects must be kept apart: the **folded-density law** (one-time marginals) and the **folded process law** (all multi-time statistics).

1. **The folded-density law (known: Kalman 1963, Ho and Kalman 1966).** From column-equilibrated starts it is exactly the transfer function P(z − G)⁻¹R. Equivalently, it is the pair (Ḡ, K̂), with K̂(z) = N(z − H)⁻¹M.
   - K̂ determines the minimal realisation of the hidden dynamics up to a change of hidden coordinates. That realisation belongs to the system as a whole, not to its columns one by one.
   - The least number of extra variables that gives such starts a self-contained law is the rank of the Hankel matrix [K^{(i+j)}(0)].
   - For reversible dynamics, K is fixed by one matrix-valued spectral measure: the hidden relaxation rates the coupling touches, with their weights.
2. **The density law does not fix each column, and does not fix the process law (checked I5; found by the adversarial check).** Two columns are joined through their visible cells.
   - **Compared:** (i) one hidden cell per column, rates 1.3 and 5.0, against (ii) two hidden cells per column, each with both rates.
   - **Same:** the transfer functions agree to 3 × 10⁻¹⁵, and so do the drift, the kernel and the two-time laws.
   - **Different:** the three-time laws differ by 1.7 × 10⁻³, and the conditional mutual informations are 1.95 × 10⁻³ and 1.45 × 10⁻³.
   - **Also:** swapping the two columns' rates in (i) leaves the density law unchanged as well.
   - **So:** with two columns the density law sees only the sum of the visible cells' resolvents. The path statistics carry more.
   - **Not settled:** whether the stationary process law fixes each column's unbranched representative.
3. **What nothing can reveal (checked I1–I4).** Take a column whose visible cell has two hidden neighbours (branched). Lanczos's method builds an unbranched column, a path, with the same spectral measure at the visible cell.
   - **Why the two are indistinguishable (on paper).** In the symmetrised generators, the Lanczos change of basis is orthogonal within each column and fixes the visible cell and the column's stationary vector. So it carries one whole system onto the other while commuting with the fold. Every finite-time law of the folded process therefore agrees.
   - **The check.** Three columns of each kind give identical five-time laws (to 7 × 10⁻¹⁷) and identical transfer functions, with memory present (CMI 3.5 × 10⁻⁴).
   - **So:** for hidden structures coupled through one visible cell, nothing in the folded process distinguishes a column from its unbranched representative (unique, as a Jacobi matrix with positive off-diagonals). This is the discrete counterpart of Krein's theorem on strings.
4. **The cone's signature in the memory kernel.**
   - rates n²π²κ_v/w² (n = 1, 2, …): the ladder 1 : 4 : 9 of a one-dimensional column, whose start fixes w²/κ_v (the column length once κ_v is known);
   - the half-order onset (πκ_v s)^{-1/2};
   - the coefficients 1/3 and 1/45.

   On the cone these come summed over the columns the coupling joins, as in item 2. Item 3's limit is proved for structures coupled through one visible cell. The cone lattice is not of that kind, because its non-side cells also move sideways, so for the cone how much of each column the path statistics reveal is open.

## 9. The least completion (the mission's option C)

| What must be predicted | Extra information needed | Backing |
|---|---|---|
| Every starting density, at all times | every hidden direction that is seen: all M² hidden numbers on the lattice cone (none is invisible); infinitely many in the continuum | checked K1, at one pair of rates; continuum on paper |
| Column-equilibrated starts, at all times | the stirred-and-seen hidden dimension: M², equal to the seen dimension by reversibility | checked K1, at one pair of rates |
| After the transient, fast mixing | none: an exactly self-contained slow law, plus a one-time slip of one number per column | checked G3–G6 |
| Leading order in κ_h/κ_v | the side excess θ, one number per column | on paper, checked G1 |
| Four-cell cone / two-layer ring | the apex excess / N − 1 layer imbalances | checked E, F3 |

## 10. The two results asked for

**Strongest positive result.** For reversible dynamics, every form of exact memorylessness of a fold collapses to one computable algebraic test, PG²R = (PGR)² (Theorem 2; the matrix core is in Lean). When that test fails, as it must on the cone (Theorem 1), memory has a hierarchy:
- *The folded density's memory is transient.* An exactly self-contained corrected law exists, differing from the naive averaged law at O(κ_h/κ_v). The hidden start leaves only a one-time slip: one number per column, O((κ_h/κ_v)²) from column-equilibrated starts. There is also a transient of a few column-crossing times (Theorem 3).
- *The memory that persists is in the statistics of paths.* It is O((κ_h/κ_v)⁴) as information, bounded by the square of what the hidden present says about the future (Theorem 4).

At every instant, all of it enters through the side excess of each column. It lasts about w²/(π²κ_v).

**Strongest counterexamples.**
1. *The compass ring.* Without detailed balance, the equilibrium folded process can be exactly Markov while the folded density has no self-contained law. So "zero conditional mutual information" does not imply "autonomous" in general.
2. *Different columns, the same density law.* Hidden columns with different rates or different numbers of cells can give identical folded-density laws, though their path statistics differ (I5).
3. *Branched against unbranched.* A branched hidden column and its unbranched equivalent give identical folded processes in every finite-time law.

Memory therefore identifies hidden structure only partly. How far the path statistics go beyond the density law is open.

**Relation to predictive sufficiency** (the fold audit, §6). Its statement "closure iff the law maps ker P into itself" is (b) here. For reversible dynamics it is equivalent to the single-time-step information test (a′) and to the second-moment test (d).

**Hysteresis.** Not investigated. All laws here are linear and their hidden modes decay. Under a periodic drive, any response loop closes up as the drive slows: the memory is lag, not hysteresis.

## 11. Known results used, and what is new here

**Known, and used as such:**
- Mori–Zwanzig projection (Zwanzig 1961; Mori 1965);
- strong lumpability (Kemeny and Snell 1960);
- intertwining (Rogers and Pitman 1981);
- adiabatic elimination and averaging (Khasminskii; Papanicolaou);
- Fick–Jacobs and its corrections (Jacobs 1935; Zwanzig 1992; Reguera and Rubí 2001; Kalinay and Percus 2006; Martens et al. 2011, arXiv 1102.4808);
- mobile–immobile and Taylor-type two-layer models;
- realisation theory (Kalman; Ho and Kalman);
- maximal correlation and χ² information (Rényi; Witsenhausen 1975);
- higher-order lumpability and its entropic criteria (Geiger and Temmel, arXiv 1212.4375).

**New computations here (not found in a short search of arXiv):**
- the cone-specific results: the side-excess identity, the obstruction for any rates, the 1/3 and (2N − 1)/(6N) coefficients, the memory time w²/(π²κ_v), and the half-order onset;
- the reversible equivalence as stated, including the one-step information test (a′);
- the product information bound and its reversible squared form;
- the ε, ε², ε⁴ hierarchy.

The equivalence and the bound are short consequences of standard tools and may well be known in some form.

## 12. Limits

- The continuum statements in §3.1, §4.3 and §6 are on paper. They assume smooth solutions and use first-order asymptotics in κ_h/κ_v. Only their lattice counterparts are machine checked.
- The lattice is the two-dimensional meridian slice, not the full three-dimensional cone. The facts along the column carry over, but the horizontal metric differs.
- The information results are for equilibrium processes sampled at a fixed step. They do not treat continuous-time path laws.
- The identifiability result in §8.3 is for hidden structures coupled through a single visible cell. The cone lattice is not of that kind, because its non-side cells all couple sideways. Whether the folded process law fixes each column's unbranched representative is open (§8.2).
- Theorem 3's formulas need the lift by A's column equilibria. They are checked only for reversible lattice cones.
- The full observability count (K1) was checked at one pair of rates.
- The dynamics are illustrative generators. Nothing here says which motion, if any, the theory should use.
- One investigator, with the one adversarial check recorded below.

## Adversarial check

A single mathematical adversary, a separate subagent on Opus 5.5, attacked the first version of this report. Its report is [ADVERSARY.md](ADVERSARY.md), and its test scripts are the `adv_*.py` files beside it. I reran `adv_identif.py`, `adv_lattice.py`, `adv_slip.py` and `adv_slowlaw.py` myself and got its numbers. Its findings, and what was done:

1. **Error.** The old §8.3 said the memory determines each column's unbranched representative. A two-column counterexample with identical kernels and transfer functions but different three-time laws refutes that. **Done:** §8 rewritten, check I5 added.
2. **Error.** "Hidden rearrangements away from the side are never seen" was true only of the instantaneous rate. **Done:** §3.1 and D2 corrected; K1 shows every hidden direction is eventually seen.
3. **Overstated.** "No column profile is preserved" holds for strictly positive profiles, or when column motion can reach the side cell. It fails with motion only toward the base. **Done:** Theorem 1.2 restated, the proof extended, check D4 added.
4. **Overstated.** "Exact link by link" fails on the apex column's two links, so the four-cell coefficient is not 1/4. **Done:** §4.3 corrected, check G1b added.
5. **Gap.** Theorem 3 needs the lift by A's column equilibria. **Done:** the hypothesis is stated.
6. **Overstated.** "Genuine memory of order ε², uniformly in time" was all initial slip. **Done:** item 3, the summary and §10 rewritten, check G6 added.
7. **Overstated.** H4's slope was the same number as the one-step value. **Done:** H4 now checks and states that.
8. **Wording.** Four fixes: the drift's sign, "fixes w²/κ_v", equal window lengths in the reversible equality, and K1 checked at one pair of rates. **Done.**

**What it tried and could not break:**
- Theorem 2, including (a′) ⇒ (b), and the correspondence between the Lean statements and the report (it recompiled the file: exit 0, the same axioms);
- the continuum flux identity and obstruction;
- the Dynkin part of the lattice obstruction;
- the product bound, its reversible squared form and the factor ½;
- the ε⁴ law, confirmed in 60-digit arithmetic;
- the first-order continuum coefficient 1/3 and the constants 1/45, 15 and the half-order onset;
- the compass ring;
- the branched/unbranched indistinguishability.

No second review was run on this corrected version.
