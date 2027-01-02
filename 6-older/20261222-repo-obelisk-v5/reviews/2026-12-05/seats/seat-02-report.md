# Seat 2 report: quantum decision theory, coherence, measures (2026-12-05)

Marks: **read** = opened at source (arXiv id and section given); **computed** = calculated in this seat (numpy/sympy one-shots); **recalled** = memory, not opened; **inferred** = my own step. The predecessor's fetches mostly failed; every source below was re-read from arXiv LaTeX source in this seat.

## 1. Verdict

Under H1 the program's object is, exactly and without extra choices, the space of binary Bayes decision problems with 0-1 loss: a cell is a problem where measuring beats guessing from the prior, the interior is where it does not, Γ is the indifference surface (Hunter's theorem), departure is twice the value of measuring and equals the distance from the cell to the cone, and the two setpoints are the two break-even points of "look or don't look", one reached by adding noise at fixed prior, the other by strengthening the prior at fixed measurement. H7 is exact on the exterior but its label is wrong globally: the vertical setpoint reads the eigenvalue spread (the value of the best sharp measurement), which equals the trace norm only on cells, and that is the reading under which the mirror becomes "swap the value of looking with the value of not looking". The strongest rival is that all of this is classical (a binary symmetric channel plus a prior) for one cell; the quantum content sits only in how cells at different θ relate and in the Alberti–Uhlmann order theory, which transfers as a proved theorem.

## 2. Dictionary

Notation: M = ½(D·1 + r·n(θ)·σ), real symmetric; λ± = (D ± r)/2; p = (1+D)/2, q = (1−D)/2.

| Object here | Established object | Status | Mark |
|---|---|---|---|
| cell (D, r, θ) | Helstrom operator pρ₁ − qρ₂ with p+q = 1, p−q = D | exact; p, q are forced by D, only (ρ₁, ρ₂) is free | computed; bound read (Bae–Kwek 1707.02571 §2.2.1 eq. helbd) |
| D = x | prior bias p − q = Tr M; success of guessing = ½(1+D) | exact | computed |
| r = y | eigenvalue spread λ₊ − λ₋ = ‖M − ½(Tr M)·1‖₁ = 2·(success of best rank-one projective measurement) − 1, for every D | exact everywhere | computed (sharp optimum 0.85 = (1+r)/2 at D = 0.1, 0.5, 0.9 with r = 0.7) |
| r on cells only | trace norm ‖M‖₁; Helstrom success ½(1+r) | exact on D ≤ r, false in interior (there ‖M‖₁ = D) | computed |
| height h = 1 − D | 2·(Bayes error of guessing) = 2 min(p,q) | exact | computed |
| height of P_v, 1 − r | 2·(Helstrom minimum error) | exact | computed |
| Γ (r = D) | indifference: no measurement beats guessing iff pρ₁ − qρ₂ ≥ 0 | exact | read (Hunter, quant-ph/0211148, eq. conNM and text after it) |
| interior r < D | M > 0: guessing optimal | exact | read (same) |
| departure d = y − x | 2·(value of measuring), 0-1 loss = 2·Tr M₋ = 2·(trace-norm distance from M to the PSD cone); signed in interior | exact | computed |
| mirror Φ | swap (value of guessing, value of best sharp measurement); on cells M ↦ \|M\| | exact | computed |
| A | M = 0: fair prior and useless data | exact | computed |
| outer wall r = 1 | orthogonal pure pair; decomposition unique | exact | computed (proof: ‖w_M‖ = p‖w₁‖ + q‖w₂‖ forces w₁ = −w₂ = n) |
| r ≤ 1 at all | triangle inequality ‖pρ₁ − qρ₂‖₁ ≤ p + q | exact | computed |
| horizontal inward motion | depolarizing (any trace-preserving linear map acts as M ↦ cM + (1−c)(Tr M)/2·1); data processing can only move a cell inward at fixed D; every r' ≤ r, any θ', is reachable | exact | computed (measure-and-prepare construction); monotonicity read (1205.0641 §5, trace norm non-increasing under positive TP maps) |
| P_r = (D,θ,h) | D·Π₊ = Φ_{c*}(M), c* = D/r: the depolarizing break-even | exact | computed |
| P_v = (r,θ,1−r) | r·Π₊: prior at which the canonical channel (below) stops paying | exact given the canonical decomposition | computed |
| vertical line through a cell | prior sweep of the antipodal pair (ρ, 1−ρ), i.e. a classical binary symmetric channel with crossover (1−r)/2 | exact | computed |
| x/y uniform, −log Exp(1) | c* is the break-even depolarizing factor; under unit-rate depolarizing the time to indifference is Exp(1), independent of r | exact given the declared volume | computed (simulation mean 0.9997, var 0.9992) |
| contraction (cx, cy) | H1/H2: label erasure (with prob 1−c reset to fair coin plus fixed state); H3: depolarizing | exact, but different in the two charts | computed |
| declared volume | Lebesgue on 2×2 real symmetric matrices; ring weight = Vandermonde \|λ₁ − λ₂\| (H8) | exact; Jacobian r/4 | computed |
| H1 as a map | similarity: Frobenius metric = ½·Euclidean (diag(½, ½, r²/2)) | exact | computed |
| PSD cone of 2×2 real symmetric | Lorentz cone in R³; det M = (D² − r²)/4 (H4) | exact | computed; isometry recalled as standard |
| rebit dichotomy, prior swept | straight segment from −ρ₂ (cap D = −1) to ρ₁ (cap D = +1) of the trace-norm cylinder | exact | computed |
| H3 chart | volume-preserving onto upper half Bloch ball = HS measure = induced measure K = N = 2, conditioned on ⟨Z⟩ > 0 | exact off Γ; Γ collapses to the z-segment | computed; read (Życzkowski–Sommers quant-ph/0012101 abstract and §"N=2: Measures in the Bloch ball") |
| H3 "lost" | C_rel = S(Δρ) − S(ρ) | exact given H3 | read (BCP 1311.0275 eq. after abstract) |
| 1-bit ledger | complete complementarity relation P_vn + C_re + S_vn = log d | exact, any dimension, any state | read (Basso–Maziero 2005.00930 eq. cre_) |
| H3 squared coherence | −det of the cell's own M = ¼(r² − D²) | exact; the same quadratic form as H1 det and H4 interval | computed |
| H3 state ↔ H1 operator | M = ρ − ⟨1\|ρ\|1⟩·1 = pρ − q(1 − ρ) with p = ⟨0\|ρ\|0⟩ | exact for (D, r); the two θ's are different angles | computed |
| H7 | P_r = D·Π₊, P_v = r·Π₊ (Π₊ the top eigenprojector of M); P_r + P_v = 2M₊ | exact; "r = ‖M‖₁" only on cells, globally r is the spread | computed |
| eigen-line around the axis | Möbius bundle: eigenvectors change sign once round the degeneracy axis r = 0 | exact, but shared by the cylinder | recalled (Herzberg–Longuet-Higgins 1963) |

## 3. Theorems that transfer

**T1. Holevo–Helstrom.** P_succ = ½ + ½‖q₁ρ₁ − q₂ρ₂‖₁, attained by projecting onto the positive part. Source: Bae, Kwek, "Quantum state discrimination and its applications", 2017, arXiv:1707.02571, §"Two-state discrimination", eqs. helbd and optm2 (read). Hypotheses: two states, any priors; met. Gives the whole column "success = ½(1+r)".

**T2. When measuring is useless.** For a set of states with priors, guessing ρ_j without measuring is optimal iff p_jρ_j − p_kρ_k ≥ 0 for all k. Source: Hunter, "Measurement does not always aid state discrimination", 2002, arXiv:quant-ph/0211148, main text eq. (conNM) (read). Met with two states. Gives: the solid cone is exactly the no-value set and Γ the indifference surface. This is a conical fact the cylinder lacks: the cylinder is the feasibility set (trace-norm ball), the cone is the value-zero set.

**T3. Alberti–Uhlmann.** For qubit states, a channel with T(ρᵢ) = ρ'ᵢ exists iff ‖ρ₁ − tρ₂‖₁ ≥ ‖ρ'₁ − tρ'₂‖₁ for all t > 0, equivalently iff the Helstrom error is no larger for every prior. False for qutrits (explicit counterexample); the classical version holds in all dimensions (Ruch et al., Torgersen). Source: Heinosaari, Jivulescu, Reeb, Wolf, "Extending quantum operations", 2012, arXiv:1205.0641, §5 Theorem "Alberti-Uhlmann Theorem", eq. statediscrinterpret, Proposition counterexampleprop (read). Hypotheses: d, d' ≤ 2; rebits are qubits, so met. Gives: a pair of states is a straight segment; its invariant is the distance-from-axis function r(D) = |u + Dv| along the segment; one dichotomy can be processed into another iff its function is pointwise at least as large. Equivalence classes are segments up to rotation about A's axis (three invariants |u|, |v|, u·v; computed). This is a complete, proved order theory for what a cell's experiment can be turned into, and it is genuinely two-level: it stops at qubits.

**T4. Data processing for the trace norm.** ‖Φ(X)‖₁ ≤ ‖X‖₁ for positive trace-preserving Φ (cited in 1205.0641 §5, read). With Tr fixed this gives: departure never increases under any channel applied to the experiment; cells move only horizontally inward.

**T5. Induced measure and its moments.** K = N induced measure = Hilbert–Schmidt; for N = 2 it covers the Bloch ball uniformly; ⟨Tr ρ²⟩_{N,K} = (N+K)/(NK+1). Source: Życzkowski–Sommers, arXiv:quant-ph/0012101, abstract, §N=2, eq. rhokn (read). Mean entropy S_{m,n} = Σ_{k=n+1}^{mn} 1/k − (m−1)/(2n): Page, arXiv:gr-qc/9305007, abstract (read by predecessor; proof by others recalled). Mean relative entropy of coherence = (m−1)/(2n): L. Zhang, arXiv:1607.02294, Theorem "Average coherence" (read). Gives for the H3 chart under the declared volume: r has density 3r²; purity density 3√(2P−1) on [½, 1], mean 4/5; E[S] = 1/3 nat = 0.4809 bit; E[S(Δρ)] = 7/12 nat; E[C_rel] = 1/4 nat = 0.3607 bit; E[returned] = 1 − 7/(12 ln 2) = 0.1584 bit; E[l₁ coherence] = 3π/16; E[d] = 3/8 (all computed; the three means agree with T5). The cell law factorizes: r and D/r are independent (computed from r dr dθ dD = r² dr du dθ with u = D/r), so the Exp(1) ratio law and the purity/entropy laws are separate coordinates.

**T6. Coherence monotones.** C_rel and C_l1 are monotone under incoherent operations (BCP, arXiv:1311.0275, conditions C1–C3 and main text, read); C_rel equals distillable coherence (Streltsov–Adesso–Plenio, arXiv:1609.02439, §Distillable coherence, read). For qubits the robustness of coherence equals C_l1 = √(r² − D²) and measures advantage in phase discrimination (Napoli et al., arXiv:1601.03781, Fig. 1 caption and §phase discrimination, read). These come free in the H3 chart only.

**T7. Classical value of information** (DeGroot 1962; Blackwell 1953; Torgersen): recalled; its qubit case is T3.

## 4. False friends

- **Departure as a coherence quantity (H3).** In the chart d = 2(λ_max(ρ) − ⟨0|ρ|0⟩). It is not monotone under incoherent operations: 1,193 violations in 26,297 random incoherent channels, worst increase 0.35 (computed); it is not convex (two states with d = 0.2 mix to d = 0.6, computed). Departure is a monotone of decision theory (T4), not of coherence theory. The two charts share the algebra and disagree on free operations.
- **Holevo χ, accessible information, Chernoff exponent as cell functions.** Not determined by the cell: across decompositions of one cell (D = 0.3, r = 0.7) χ ranges 0.324–0.496 bit (computed). Only 0-1-loss quantities are cell functions. On the canonical (vertical-chord) decomposition the Chernoff exponent is −½ ln(1 − r²), a function of r alone (computed).
- **"Vertical setpoint needs a two-copy SWAP test."** Purity is degree 2, so two copies' data are needed, but random single-copy measurements suffice (van Enk–Beenakker, arXiv:1112.1027, abstract, read). In H2 the vertical setpoint's value is attained by one sharp measurement on one copy.
- **"Contraction = depolarizing"** holds in H3 only. In H1/H2 depolarizing is horizontal motion and contraction is label erasure.
- **Squared coherence as a resource.** ¼(r² − D²) is the determinant/interval; BCP show the squared off-diagonal norm is not a monotone (qutrit counterexample; qubits unchecked).
- **The 1-bit ledger as a law of this geometry.** It is the telescoping complete complementarity relation, true for every state in every dimension; the cone adds nothing to it.
- **H1's θ and H3's θ.** H1's θ is the eigenframe angle (doubled); H3's θ is the phase of ρ₀₁ about a reference axis. H3 loses θ on Γ entirely, so it cannot carry H11's holonomy on Γ.
- **"Trace norm" for the vertical setpoint in the interior.** There ‖M‖₁ = D, so it would equal the radial setpoint.

## 5. Strongest rival reading of the best finding

Best finding: cells are binary 0-1-loss decision problems, Γ is the indifference surface, departure is the value of measuring and the distance to the cone, and the setpoints are the two break-even points.

The rival: for one cell this is entirely classical. Every cell has a canonical commuting decomposition (antipodal pair, i.e. a binary symmetric channel with crossover (1−r)/2 and a prior), and λ± are just a two-point signed measure with a frame label θ. Nothing quantum is needed to state any row of the table for a single cell. Second rival: the Lorentzian reading (H4) carries the same cone with no decision content, since the 2×2 PSD cone is the Lorentz cone. What separates them: (i) H2 derives the outer wall (triangle inequality on p + q = 1) and the finite height (h = 2·Bayes error ∈ [0, 1]), which H4 imposes by hand; (ii) the quantum content appears exactly where cells meet at different θ: the best sharp measurement of one cell used on another succeeds with ½(1 + r cos(θ₁ − θ₂)) (computed), and T3 orders whole segments only up to dimension 2. A test that does not involve two cells at different θ cannot tell H2 from its classical rival.

## 6. Three next steps

1. **Lean, no Mathlib.** Over a commutative ordered ring, for M = [[a,b],[b,c]], D = a + c, R = (a − c)² + 4b², and u₁² + u₂² = 1: prove R − (2uᵀMu − D)² = ((a−c)·2u₁u₂ − 2b(u₁² − u₂²))² (a Lagrange identity). That is: the best sharp measurement's value is independent of the prior. Corollary: an isotropic u exists iff D² ≤ R. Success: both theorems, zero sorry.
2. **Finite-host experiment.** On the sealed host, add a readout of Tr M₋ (value of measuring, the trace-norm distance to the cone) beside the existing linear trace readout. Rival host: the sealed cylinder with the same seal, sites and sensor. Success: the cylinder still ties on traces but separates on Tr M₋. If it also ties on Tr M₋, the decision reading adds nothing measurable.
3. **Founder's choice.** Is D the cell's own prior (H2: A is the fair coin; free moves are all channels; departure can only fall) or the population in A's axis basis (H3: free moves are incoherent operations; departure can rise)? The choice decides which monotonicity theorems the program inherits (T3–T4 versus T6).

## 7. Sources

Opened (LaTeX source or abstract page, arXiv):
arXiv.org/abs/ + 1707.02571, quant-ph/0211148, 1205.0641, quant-ph/0012101, gr-qc/9305007 (predecessor), 1311.0275, 1609.02439, 1601.03781, 1112.1027, 2005.00930, 1607.02294 (sections as cited above). Local: theory/lenses/setpoint-coherence-ledger.md; lean/Lenses/QubitChart.lean (header, theorem list).

Recalled, not opened: Helstrom 1976; Holevo 1973; DeGroot 1962; Blackwell 1953; Torgersen 1991; Alberti–Uhlmann 1980; Herzberg–Longuet-Higgins 1963; Winter–Yang 2016; the 2×2 PSD cone is a Lorentz cone; M₊ is the nearest PSD matrix in trace norm.
