# Where does the bit go?

[Interactive experiment](Figures.html) · [Entropy proof](Entropy.lean) · [Exact register](Register.lean) · [Diagnosis](Probe.lean) · [Numerical and exact checks](audit.log)

**Result.** No evasion under complete joint accounting. For N reports at conditional TV tolerance 1/5000 and m = N−1, the optimal peak P on the charged degrees of freedom satisfies

    1 − 704^(−m/2) ≤ P ≤ 1 − h₂(p / 1024ᵐ) < 1,
    p = 1 / (1 + 4999 × 1024ᵐ).

The bounds are uniform over all finite dimensions. They establish exponential convergence. The optimal exponent remains open. The result also holds for a smaller, explicitly specified charge on ordinary irreversible maps. Neither conclusion proves the unaugmented marginal-only conjecture in [the previous study](../REPORT.md).

![Interactive experiment including register rotation and costs](Overview.png)

## 1. What counts as an environment?

A reported quantum operation can send information to a system that the predictor never sees again. We count it even if it can never help the predictor. The prediction target and the physical accounting boundary are different choices.

**Record.** Use the original [five commands and four reports](../../../../../../REPORT.md). Input histories supply their predictive ray at the start. At every possible prefix of length less than N, each of the five next report laws must be within total variation ε = 1/5000 of its target. No outcome is discarded from the requirement. The prefix can be chosen adaptively. Every target elementary event has probability ≥ 1/2050 > ε.

**Charge.** Take a fixed finite physical capacity D for one device. Different horizons and competitors may use different D. The joint state ω includes the memory M, all nonpublic degrees B, any auxiliaries already available, and every discarded output or copy of an internal outcome. Charge the maximum of

    L(ω) = log₂ D − S(ω)

over initial histories and every prefix up to m. The only public variables are the specified commands and four-valued reports. We condition on those variables. Any extra distinguishable microscopic label in the reporting apparatus belongs in B. A dimension for future work cannot disappear from the denominator after it is occupied. Used slots may be overwritten only with the displaced information also accounted for. No cost of preparing the public commands, source or experiments is claimed.

This extends the previous uniform-display cost to the joint capacity. The inequalities hold regardless of the joint diagonal. All attaining devices here also have a fixed uniform display. This is an information resource, not heat, energy or an assumption about a universal physical entropy law.

**Operations.** A reduced branch can be any completely positive instrument branch, including one that destroys information in M. Write it as Φ_y(X) = Σ_a K_{ya} X K_{ya}†. Before forgetting the hidden output its explicit linear representation is

    W_y = Σ_a K_{ya} ⊗ |a⟩,     W_y† W_y = Σ_a K_{ya}† K_{ya}.

Tracing the index reproduces Φ_y, and Σ_y W_y† W_y = I. This construction needs no inverse for a branch. When a register comes already mixed we can instead include it as an input and output of the joint operation. It need not be pure or independent in the main theorem. With all nonpublic outputs kept at the chosen boundary, conditioning on a single public report leaves one linear map on that full space. A word gives a product of such maps. For a sequence of reduced channels, storing the successive indices coherently and leaving the older ones untouched gives this representation by direct expansion. Pad unused slots in advance. If the environment actually feeds back, include it in the state on which the next map acts.

**Scope.** This is the explicit no-unaccounted-output convention used here. Coherent retention is bookkeeping. It gives no right to consult hidden outputs when executing the reduced predictor. It does impose that globally unrecorded mixing is not a free operation. A primitive erasure/dephasing applied to the *entire* declared system with nothing accounting for its lost information lies outside that convention. No deduction from the observed law alone rules out such a postulate. Section 4 gives an alternative using a scalar charge for arbitrary CP maps without constructing a physical global inverse or a particular bath. Both conventions and their distinction from the old marginal problem are essential.

## 2. The finite two-preparation witness

Only one word is needed for the lower bound. Alternate W(0,0) and W(π/4,1), reading report (+,0) each time. In local coordinates rotated by π/4 on odd cuts the branch is, up to sign,

    A / √207050,       A = [[320,32],[−1,10]],     det A = 3232.

For the bright preparation start at (1,0). The slope t in (1,t) evolves by (10t−1)/(320+32t) and stays in [−1/250,0]. Its target event probability is at least .493. For the dark preparation specify (0,1) at the last charged cut and use adj A to pull back m times. In (s,1) coordinates the backward update is (10s−32)/(s+320), preserving [−.11,0]. The forward event probability on this trajectory is at most .0005. See the [replayed exact intervals](../Peak.lean) and [local audit](audit.py). The test uses finite input descriptions whose angular precision may increase with m. It makes no assertion about sample complexity.

The rival's dark and bright probabilities p_d and q_b for this word satisfy

    p_d/q_b ≤ [(.0005+.0002)/(.493−.0002)]ᵐ = 704⁻ᵐ.

No observer needs to guess which input was used. This is a constraint imposed by asking for the conditional laws on both inputs. The all-history version uses them directly. For an essential supremum over stationary histories, full support lets one approach either ray by good histories. In each fixed rival dimension pass to convergent subsequences of the initial states. Finite products, positive denominators and entropy continuity preserve the bounds. This does not require continuity of the encoding or an infinite continuation test.

## 3. The joint peak theorem and a stronger support inequality

Fix any prefix of length t ≤ m. Suppose that the joint states reachable there lie in one common subspace of dimension r ≤ D. The target products are invertible, so every target ray needed for the remaining test has a preimage at the root. The next k = m−t reports can implement the same contrast. At the root we can always take r = D.

Let σ, ρ be the dark and bright joint inputs on this r-dimensional space. Let W be the remaining word's complete branch, restricted to that space. Define E = W†W, p_d = tr(Eσ), q_b = tr(Eρ), and τ = WρW†/q_b. Diagonalize E there. In that basis put

    xᵢ = σᵢᵢ,      bᵢ = ρᵢᵢ,      eᵢ = Eᵢᵢ/q_b,      yᵢ = eᵢ bᵢ.

Then x, b, y are probability vectors. The nonzero spectrum of τ equals that of √E ρ √E/q_b by polar decomposition, including rectangular and singular W. Thus S(σ) ≤ H(x), S(τ) ≤ H(y). The diagonal entropy bound follows from concavity applied to squared entries of a unitary change of basis.

Let z = (x+y)/2. A fair binary label observed through x or y has residual entropy

    F = Σᵢ zᵢ h₂(xᵢ/(xᵢ+yᵢ)) ≤ Σᵢ √(xᵢ yᵢ)
      ≤ √(Σᵢ xᵢ eᵢ) √(Σᵢ bᵢ) = √(p_d/q_b).

Ignore zero-weight entries. The first inequality follows from the homogeneous binary entropy inequality. To check it, put the smaller weight equal to the larger times u². For 0 < u ≤ 1 the derivative of

    [(1+u²)ln(1+u²) − u² ln(u²)] / u

is nonnegative, by ln v ≤ v−1 applied to 1+u² and u². Its maximum is 2 ln 2. [Entropy.lean](Entropy.lean) proves the calculus, both orders, zeros, and the finite sum by Cauchy–Schwarz.

Counting the joint entropy of the label and coordinate in two orders gives

    1 + (H(x)+H(y))/2 = H(z)+F ≤ log₂ r + F.

Subtract the two actual entropies from the full log capacity. This proves

    [L(σ)+L(τ)]/2 ≥ 1 + log₂(D/r) − 704^(−k/2).                  (1)

The peak dominates this average of two charged cuts, which need not lie on the same input trajectory. There is no step replacing a reduced many-Kraus output with a filtered state of equal entropy. The equality of nonzero spectra applies to the complete output. For t=0 and r=D we get the stated dimension-independent exponential lower bound. With exact output laws the same proof replaces 704 by 986. The finite upper construction below uses positive tolerance.

**What if the device compresses its reachable space?** Any selected prefix whose joint operator has rank r satisfies (1). In particular, a rival with peak at most one must have r/D ≥ 2^(−704^(−k/2)) for every early prefix. This is a constraint on reachable subspace dimension, not an assertion of near-uniform eigenvalues.

## 4. The cost of entropy restoration for arbitrary reduced maps

For a reduced word channel Φ on d-dimensional memory, bright input ρ and E = Φ*(I), use

    τ = Φ(ρ)/q_b,       Fρ = √E ρ √E/q_b,       g = S(τ) − S(Fρ).

The letter Fρ denotes a density operator, distinct from the binary entropy F in §3. The old calculation used G = S(τ) − H(y), so G ≤ g. The number g depends on the input and word. It is well-defined without choosing Kraus coordinates.

**A smaller accounting rule.** At each root-to-cut word charge

    L_eff = L(τ) + max(0,g) = max{L(τ), log₂ d − S(Fρ)}.           (2)

For the empty word g = 0. This rule charges only positive restoration relative to that whole word's filter, never a separate fee for each step. The proof of §3 applies to the dark root and the bright filtered state. Consequently the peak in (2) also obeys 1−704^(−m/2) for *arbitrary* CP instruments. This is a defined charge. The following calculation explains its physical justification and its limits.

**Mixed environment, including a reused bath.** Assume only for this comparison that the initial bath state η on b dimensions is independent of the memory at the starting cut. It may become correlated and feed back arbitrarily over the word. Let Ω_MB be the postselected joint state from the complete word implementation. Put

    K = L(Ω_MB) − L(τ)
      = log₂ b − S(B) + I(M:B)
      = log₂ b + S(τ) − S(MB).                                    (3)

This identity holds also for correlated inputs. Both the bath deficit log₂ b − S(B) and the mutual information are nonnegative. To bound entropy of a joint state by the sum of marginal entropies, dephase in the product of their eigenbases and apply the classical entropy inequality. These mathematical uses of dephasing are not free physical operations in the device.

Purify ρ into M,R and η into B,B′ only for the calculation. On the selected word the full state on M,B,R,B′ is pure. The reduced state on R is the transpose of √ρ E √ρ/q_b in the Schmidt basis, by expanding the branch. Its spectrum is that of Fρ. Complementary reductions of a pure vector have the same nonzero spectrum by singular value decomposition. Thus

    S(MB) = S(RB′) ≤ S(Fρ) + log₂ b,
    K = g + log₂ b − S(B′) + I(R:B′) ≥ max(0,g).                 (4)

So even optimizing over arbitrary mixed-bath implementations of that reduced map cannot make the joint charge smaller than (2). There is no need to add reference registers as physical resources. They are a proof device. The product hypothesis is unnecessary for the direct joint theorem. If history and bath already share information one cannot silently substitute a history-independent reduced map into (4).

**Pure bath.** With a pure independent auxiliary input, S(MB) = S(Fρ). Then K = log₂ b + g. Also g ≤ S(B) ≤ log₂ b, by subadditivity on the purification's complementary pair. Hence K ≥ 2g for g positive. A single known input mapped to one half of a Bell pair attains g=1 and K=2. A fair mixed bit swapped with a known input instead attains g=1 and K=1. Correlation alone can also attain the mixed-bath bound, as below.

**If the local observer appears cheaper.** If every local cost is ≤ 1−δ, write K_d and K_b for the omitted charges (3) at the two witness cuts. Equation (1) gives

    K_d + K_b ≥ 2(δ − 704^(−m/2)).                                (5)

This is a sum across two specified cuts. It is not an amount of heat or an additive fee every time the device runs. If the initial bath is independent and maximally mixed, K_d=0, so the entire lower bound in (5) is due at the bright output. At N=7 and δ=10⁻⁶ this exceeds 1.9942679 × 10⁻⁶ bits.

## 5. Sharp witness for the old tag reset

Take a tag bit T and an auxiliary bit B, initially I₄/4. The predictive ray is held separately. Read T in the Z basis to obtain the target's fair tag j. Conditional on j, the two sign operators on the ray are √2 G_{j,s}, whose effects sum to I. The hidden operation after reading j is the isometry

    V_η |b⟩ = (|0⟩ + η (−1)ᵇ |1⟩)/√2 ⊗ |b⟩,     η = +1 or −1.

Here η labels two implementations, distinct from the initial bath state of §4. The complete tag operator is A_{η,j} = V_η(⟨j| ⊗ I). Its effect is |j⟩⟨j| ⊗ I. The full W report operator is √2 G_{j,s} ⊗ A_{η,j}. The U command leaves the pair alone.

After either tag the normalized pair is

    Ω_η = (I₄ + η X_T ⊗ Z_B)/4.

The next Z_T read gives either tag with probability 1/2 and the partner conditioned on that tag remains I/2. Applying V_η produces Ω_η again. The same two fixed bits suffice for every finite sequence. The pair state is separable, a mixture of two orthogonal product vectors. Entanglement is unnecessary for this example. A fixed Z×Z display on the pair is flat, and the imaginary display on the real target plane is flat.

The [exact Lean matrices](Register.lean) use √2 A and 4Ω so that every entry is integral. They prove completeness, the sharp effect, the first update, invariance for all tag words, complementary sectors, orthogonality, the scaled projector and both marginal identities. [audit.py](audit.py) independently checks the eight-dimensional tensor branches including the target sign, with exact integer arithmetic. This is the correct reset on all reached histories of the allowed task. No claim is made about preserving a reset channel under arbitrary added operations on the bath.

| Cut on the selected branch | S(T) | S(B) | S(TB) | I(T:B) | L(TB) |
|---|---:|---:|---:|---:|---:|
| Independent initial pair | 1 | 1 | 2 | 0 | 0 |
| Immediately after reading j, before restoring | 0 | 1 | 1 | 0 | 1 |
| Restored and ready to act again | 1 | 1 | 1 | 1 | 1 |

The middle line illustrates the inside of a branch. The main proof charges only the ordinary cuts. The completed device has exactly one bit of predictive cost on the ray and one additional bit in the relation after W. Both marginal registers are fair. A sum of local deficits would miss the entire additional bit. In this example the relation is not predictive information required by the target. Leaving T alone and generating the tag by the original instrument realizes the same target more cheaply.

**Exact minimum repair for this reset task.** Require a sharp read of a separate two-level T, a fair returned T after every tag and a closed accessory TB with no other hidden output. On a fixed tag the operator vanishes off the corresponding b-dimensional input sector. The output rank is at most b. Its deficit in dimension 2b is therefore ≥ 1. With b=1 the output is pure so T cannot be fair as a density matrix. The explicit b=2 construction attains both lower bounds, one auxiliary two-level system and one bit of peak accessory deficit. Merely requiring a fair *next measurement* would allow a pure superposition and would invalidate the b≥2 claim.

**Stronger bound for the full device.** Even if the predictive and auxiliary systems interact arbitrarily, if a specified W event is supported on a sharp tag half of the *full* input space, the selected first report has rank at most D/2. By (1), for N ≥ 2 the charged peak is at least

    2 − 704^(−(N−2)/2).

For N=7 this is approximately 1.99999992396 bits. The explicit exact construction pays 2. This second bit is a cost of the sharp hidden-tag architecture. The five-command target alone admits a one-bit implementation.

**Collision and decoder.** The η = ±1 devices have equal marginals, identical public histories and identical responses for all permitted continuations. Their joint states have orthogonal supports. One additional binary test of X_T ⊗ Z_B recovers η with certainty on the restored pair. In the two joint measurement bases the answers agree in one sector and disagree in the other. Zero extra symbols of distinction cannot work because of the equal record. A binary label with the parity decoder attains the minimum. [Probe.lean](Probe.lean) uses the recovery criterion and the irredundant-pairs continuation theorem for a bank of such diagnostic questions. The new measurement is a calibration intervention outside the five commands. The prepared initial pair is identical in both devices, so read only after the first W.

## 6. Finite attainment and sharp scope

Take the original predictive plane and start once at

    ρ_u = (1−p)uuᵀ + p (Ju)(Ju)ᵀ,       p = 1/(1+4999 × 1024ᵐ).

Here Ju is the orthogonal ray. Use the original instruments, with one linear operator for each report. No noisy reset, ancillary flag, bath or hidden index is required. Every elementary matrix has condition number at most 32. The odds of the second component after t reports are at most p 1024ᵗ/(1−p) ≤ ε/(1−ε) on all charged prefixes. Hence every next report law is within ε. For any product A up to depth m, the smallest eigenvalue of the normalized Aρ_u A† is at least p s_min(A)²/s_max(A)² ≥ p/1024ᵐ. The entropy is at least h₂(p/1024ᵐ). This proves the strict upper bound at every charged cut. If the terminal cut is charged too, use m=N in the preparation and its upper bound. The lower-bound proof also works with N factors by using the last report.

### Preserving distinctions even between different prefixes

The map with constant p is injective on distinct target rays after a *common* prefix. Initial radial contraction is nonzero, normalized congruence by an invertible product is injective, and the two tagged contrasts span the real Bloch coordinates. Distinct real trace-one matrices therefore differ on at least one allowed next-report probability. This continues to hold after every further common branch. However, two *different* prefixes can cause a collision. Here is the obstruction and a finite repair.

**Actual collision.** Compare a W branch with a U branch. In their singular coordinates the relative transformation C is diag(32,1) up to scale. Write R(u,s) for the preparation above with p replaced by s. Set

    a = (1/33 − p)/(1−2p),    u = (√a, √(1−a)),    v = (√(1−a), √a).

Then C R(u,p) Cᵀ has trace 32, and dividing by 32 gives R(v,p). But Cu and v are distinct rays since a ≠ 1/33. The same formulas work in the actual input frames by rotating u and v back separately. [Exact check](crossing.log) covers 64 horizons and 128 changes of radius for this pair.

**Repair for every pair.** List the finitely many prefix products up to m, including the identity. Consider two such products A and B and put C = B⁻¹A. Equality of the normalized outputs from u and v with common p would imply

    C R(u,p) Cᵀ = |det C| R(v,p).

This follows by taking determinants. If C is proportional to an orthogonal matrix then Cu and v represent the same target ray, by the unique leading eigenvector. Otherwise the equation

    (1−2p) uᵀ CᵀC u + p tr(CᵀC) = |det C|

has at most two real projective solutions u, because the two eigenvalues are distinct. Take the union of these exceptional rays over every ordered product pair. The set is finite.

Leave all other preparations unchanged. Process each exceptional u once. Choose s in [(1−ξ)p,p] with any fixed 0 < ξ < 1. For each A,B avoid

    (det C)² s(1−s) = p(1−p) [tr(C R(u,s) Cᵀ)]².

This excludes equality with every unmodified output by the normalized determinant. The polynomial is nonzero at s=0. For each earlier modified input exclude equality to each of its outputs, which forbids at most one s per product pair by injectivity. Finally compare A and B on this same u. When their target rays differ, the normalized outputs differ at s=0, so equality can occur only at finitely many roots after clearing the positive affine denominators. A rational s avoiding the finite list exists. All directions and polynomial coefficients in this construction are algebraic in the original rational coordinates. The exceptions can be specified at initialization. No future prefix is supplied to the predictor.

This gives a single fixed encoder for each horizon. Every pair of different current target rays, even at different tested prefixes, remains distinguishable by the allowed next-report law. An explicit mathematical decoder given the response table recovers the real density by the two contrasts, inverts each candidate prefix, checks the preparation rule on its leading ray, and propagates that ray. All valid candidates give the same target. This decoder uses exact probabilities, with no claim of robustness or single-shot readout. The construction can refine equivalences between equal target rays. It assumes arbitrary initial preparations, potentially discontinuous at a finite set, and the same unrestricted preparation precision as the optimization.

The worst saving is at least h₂((1−ξ)p/1024ᵐ). Letting ξ decrease to zero gives the same upper bound on the **infimum** as before. One can instead fix ξ = 1/2 for a single strict finite saving. The table below uses the constant-p preparation for the tolerance-only task.

**Exact laws.** If exact probabilities or preservation of the entire original equality relation is essential, use p=0. The original observer costs one and the lower bound for exact laws strengthens to 1−986^(−m/2). No assertion of exact equality of the optimum with one at each finite N follows from that sandwich.

| N | Maximum possible saving under joint charge | Saving guaranteed by mixed initial state |
|---:|---:|---:|
|2|3.769 × 10⁻²|6.435 × 10⁻⁹|
|4|5.354 × 10⁻⁵|1.279 × 10⁻²⁰|
|7|2.866 × 10⁻⁹|2.013 × 10⁻³⁸|
|12|2.179 × 10⁻¹⁶|2.775 × 10⁻⁶⁸|
|17|1.657 × 10⁻²³|3.125 × 10⁻⁹⁸|

Both columns are rounded, computed as savings directly. In particular the last column is a bound on what a construction saves, not the optimum. The exact logarithmic rate remains open.

## 7. Evidence and limits

- [Read-only preflight](routes.log) and [prior replay](prior.log). The agent-environment relay in OPEN.md is a distinct finite example. The sharp Kraus intertwining signature requires a sharp pullback. We did not infer it from an approximate predictor. The earlier tag, noise, classical, nonlinear, weak-register, finite-word and pinned fixtures were replayed in scratch. The pinned receipt does not revise the previously recorded live source discrepancy.
- [Entropy](entropy.log), [register](register.log), [recovery](probe.log). Twenty-five new Lean statements. The entropy proof checks the calculus, the finite overlap inequality and the peak implication from explicit scalar entropy and ratio premises, plus the accounting identities and inequalities. The matrix formalization covers the actual paired-bit witness. The general spectral reduction, entropy inequalities for bipartite states, mixed-bath purification argument and tag rank deduction remain written proofs. No claim of a complete Lean formalization.
- [Engine receipts](engines.log), [digest-checked native result](native-checked.json) and [local suite](local-result.json). Exact parity probabilities, marginal collisions and ignored-tag channels are checked on reduced matrices. Rational duplicate operators A_scaled/2 twice per j implement the same summed channel as A_scaled/√2 once. These duplicates are arithmetic factorizations, not new physical branches in the design. The 3-state local continuation check is a separate diagnostic automaton, not a lower bound on the number of quantum states.
- [Arithmetic](audit.log). 2,080 exact likelihood comparisons through depth 64, 320 rational eight-dimensional conditional updates, 42,105 command comparisons for the four-report mixed witness at one rational input and 192 numerical mixed/pure environment checks. The numerical checks do not certify the general bound.
- [UI checks](ui.log). The three-dimensional chart uses the orthonormal Hermitian basis I/2, Z_T/2 and X_T Z_B/2. For a selected + tag, the intermediate state is (I + cos(2θ)Z_T + η sin(2θ)X_T Z_B)/4. The partial rotation is an inspection of one physical branch. Only θ = π/4 completes the prescribed reset. The simulator below it always uses complete resets.
- In this study run bash verify.sh for the new evidence, or bash verify.sh --prior for the copied ancestor fixtures as well. Zero Lake builds. The supplied command/report interface is the only public side channel. Charging a thermodynamic environment, changing the public alphabet or permitting fundamental unrecorded entropy creation defines a different question.
