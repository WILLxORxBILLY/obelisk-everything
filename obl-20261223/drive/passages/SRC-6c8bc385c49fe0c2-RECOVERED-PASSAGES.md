# Supplemental recovery of load-bearing passages — sprint 30m

This text records the visible original Codex UI, not native backend bytes, invisible execution payloads, or newly replayed proofs. All quotations (including user-authored directives) are screen transcriptions. Equations are re-encoded into LaTeX to preserve mathematical content; source pixels remain authoritative for typography. Evidence locators and byte hashes are in EVIDENCE-RECEIPTS.csv. More complete prior transcript fragments are retained in the prior master and delta.

## Fork/T04, 9:57 AM final user handoff — G01174

Cross-recording S13 at 152–153.4 seconds and S09 native frame 154. The down-arrow overlay obscured a word in the static view; its shifted viewport exposes the line.

Attached session cards, displayed order: Finalize .obl language blueprint; find every one of the dozens of already solidified…; Beal.

> @Mathbox now read these three ongoing long running sessions. None of them are working on p vs np per se, but there are numerous real bridges that your work combined with their work and findings opens up. Do a genuinely thorough pass and forcibly using obelisk algorithm and rooted in .obl target and identify the bridges and opportunities for consequential advancement on p vs np or adjacent but significant to obelisk breakthroughs. You have so much opportunity right in front of you right now. TAKE IT

The preceding response footer was 8:17 AM. No response to the 9:57 AM handoff is visible. The exact user-facing titles of the cards are separately indexed; truncated title ellipsis is not expanded.

### Cross-recording partial bridge, G01177

The S13 154–156s rapid reverse scroll corresponds to S09 9.4–31.6s of the same full-cube and selector report. Native S13 frames 4632–4661 independently corroborate the sections. The statement immediately before the proof of Escape.wordCube remains clipped at the right edge in **both** original recordings. Do not expand it based on the mathematics.

The report's exact bounded-resource statement was

$$E(s,w)=k-\min\left(k,w,\left\lfloor\frac{s+w}{m}\right\rfloor\right).$$

This is proved in the specified independent-selector family; it is not a proof of P versus NP. For the budget $s=w(m-1)$, $m\ge 2$, $1\le w\le k$, when the program attains $E=k-w$, the report states:

> Every optimal program exposes a fixed subset of exactly $w$ original decisions, up to a reversible relabeling of the resulting record.

The lower-level graph-fold request reached the Core work limit, the characterization, cost and rigidity theorems had written proofs, and eight supporting lemmas passed Lean. The complete arguments had **not** been formalized end to end. Separate exact receipt table: 2 existing theorem dependencies, 8 new Lean-checked lemmas, 12 native selector statuses, 41,728 one-output functions up to complement, 2,080 affine two-output panels, 2,112 candidate deletion cases, 2,520 balanced two-output mappings, 131,072 general odd-block controls.

## Beal/T03

### G00260 — recurrence orders, cost and entropy

Visible formula (original n4976 and grid 00831–00832):

$$d_{\min}(n)=D(m)+L(a),\quad C_{\min}(n;k)=k+D(m)+L(a)-\mathbf1_{\{a>0\}},\qquad k\ge d_{\min}(n).$$

The report states that mixing the odd and power-of-two components in the same block cannot improve the minimum. Heading “The first sixteen recurrence orders”; rows visibly displayed are 2–16:

| Order | Minimum dimensions | Additional paid changes beyond $k$ |
|---:|---:|---:|
| 2 | 1 | 0 |
| 3 | 2 | 2 |
| 4 | 2 | 1 |
| 5 | 4 | 4 |
| 6 | 3 | 2 |
| 7 | 3 | 3 |
| 8 | 4 | 3 |
| 9 | 6 | 6 |
| 10 | 5 | 4 |
| 11 | 10 | 10 |
| 12 | 4 | 3 |
| 13 | 12 | 12 |
| 14 | 4 | 3 |
| 15 | 4 | 4 |
| 16 | 8 | 7 |

For every odd $m>1$, $C_{\min}(2m;k)=C_{\min}(m;k)$ whenever both fit. The report emphasizes that doubling odd period can require an additional dimension while imposing zero additional paid construction operations; that extra dimension permits a free translation under the specified model.

For four available word bits:

| Property | Period 7 | Period 14 |
|---|---:|---:|
| Available word bits | 4 | 4 |
| Minimum paid changes | 7 | 7 |
| Fixed words at the optimum | 2 | 0 |
| Fraction of words moved | 87.5% | 100% |

Every minimum-cost even-order realization is fixed-point-free. Every odd-order affine permutation has a fixed point. At minimum cost, the odd-order fixed count is determined by displacement rank. These are reported under the declared operation model, not arbitrary recurrence structures.

### G00280 — The Value of One More Change

> Selector M uses one distinction to select between two $k$-bit words.
>
> Rare reversal P reverses one distinction of a $k$-bit word precisely when all $k+1$ controls are zero.

Both return uniformly distributed answers. Both require exactly $k$ paid change operations for exact recovery with a $k$-bit record. For $0\le s\le k$:

$$G_M(s)=\frac12+2^{s-k-1},\qquad G_P(s)=\begin{cases}1-2^{-k-1}&s<k,\\1&s=k.\end{cases}$$

The 10-bit table header is “Paid changes | Selector success | Rare reversal success.” Table rows 0–8 clearly visible; rows 9–10 sit below/behind the initial viewport. They must not be imputed as exact displayed tokens from the formulas.

The prior answer's 9:05 AM conclusion:

> Exact force, entropy reduction and successful prediction are three distinct optimization problems that can diverge enormously inside the same underlying system.
>
> That conclusion requires neither a physical spacetime nor a Hilbert-space assumption. It is already present in the finite combinatorial structure.

### G00298 — shared control recovery law

For $b$ control bits and $d$ private pairs, the displayed law is

$$D=x_1x_2\cdots x_b,\quad Y_i=(u_i\oplus D)c_i.$$

Every answer shares the same $D$. Allow arbitrary reuse, free XOR, a record of $w$ bits, and an unrestricted final decoder. Count paid change operations.

$$C(b,d,w)=\begin{cases}
\infty&w<d,\\
b-1+2d-w & d\le w\le2d,\\
\max(0,b+2d-w)&w>2d.
\end{cases}$$

Seven controls and three answers, exact table:

| Available record bits | Minimum paid changes |
|---:|---:|
|2|Impossible|
|3|9|
|4|8|
|5|7|
|6|6|
|7|6|
|8|5|
|9|4|
|10|3|
|11|2|
|12|1|
|13|0|

> The seventh bit buys absolutely nothing. The eighth resumes the reduction.

The plateau occurs between $2d$ and $2d+1$. The proof also yields a lower bound for every Boolean control with odd truth-table weight. The contrasting XOR control $D'=x_1\oplus\dots\oplus x_b$ has identical answer distributions, joint entropy, correlations, Force relations, raw input count and essential dependence on every input. Yet at minimum record width, $C_{\rm AND}=b-1+d$, $C_{\rm XOR}=d$.

### G00301 — Exact Shared Cost, source-audit and scope

The visible declaration links include Shared.makeAll, Shared.optimal, Shared.threePairs, Shared.oddLower. These are **historically reported**, not reconstituted .lean source from the unavailable Mini.

The principal proofs reportedly passed with only propext, Classical.choice, Quot.sound. Source audit reports no sorry, admit, custom axioms, native_decide, or unsafe declarations.

| Test | Result |
|---|---|
| Original selector .obl program | Passed |
| Mixed-parity .obl program | Passed |
| Native receipt comparison with preceding study | Byte-for-byte match |
| Historical native response comparisons | 23 matched |
| Seven-question subsets | All 128 checked |
| Selector-to-F18 compositions | All 64 input cases matched |
| Signed denominator checks | All odd weights through nine variables |
| PDF navigation and internal destinations | Passed |
| Artifact integrity hashes | Passed |

> The Lean result proves the theorem within the defined binary shared-program model. The native .obl executions are independently checked examples. I have not proved a general equivalence between the production parser, compiler and the abstract Lean circuit semantics.

### G00380 — observer memory and strict Shannon bound

If $s=2m-N\ge 1$ turns are saved relative to complete restoration of both profile and observer, the report obtains

$$H(M_{\mathrm{final}}\mid Y)>s.$$

For a fixed final record, reverse observations distinguish at most $2^b$ original hidden inputs; its mass is at most $2^{b-m}$. Hence $H(M_{\mathrm{final}}\mid Y)\ge m-b$. If acquisition took more than $m$ turns, this already gives strictness. If exactly $m$, equality requires every occupied record to have the maximum probability.

> But at most one record can use its completely silent reverse pattern.
>
> The others necessarily fall below that maximum.
>
> The entropy inequality is therefore strict.

The report explicitly does not establish the exact minimum Shannon entropy for every saving; the fixed-width optimum is established. The attaining construction requires exactly $m$ observer bits, splits into $t$ retained hidden answers and $m-t$ cleared hidden answers, and the groups are mutually silent.

### G00462 / G00464 — stopping and signed convergence

The stationary distribution generating polynomial is

$$F_m(z)=\prod_{r=1}^m\frac{2^r+z}{2^r+1},\qquad \pi_j=\frac{C}{\prod_{r=1}^j(2^r-1)},\qquad C=0.4194224417951076\ldots.$$

Two constructions agree for the specified observable and formulation: static count of compatible reversible completions, dynamic repeated selection/enactment of one F18 turn.

$$\lambda_i=2^{-i}-\frac{2^i-1}{2^{m+1}},\qquad i=0,\dots,m.$$

With $Y_t=2^{J_t}$,

$$\mathbb E[Y_{t+1}\mid J_t]=\frac{1-2^{-m}}2Y_t+1,$$
$$\mathbb E[Y_t]=\frac{2}{1+2^{-m}}+\left(2^m-\frac{2}{1+2^{-m}}\right)\left(\frac{1-2^{-m}}2\right)^t.$$

With $Z_t=(-2)^{J_t}$,

$$\mathbb E[Z_t]=(-2)^m\left(-\frac12+\frac3{2^{m+1}}\right)^t.$$

| Requests | Positive | Alternating |
|---:|---:|---:|
|0|1|1|
|1|1/2|−1/2|
|2|1/4|1/4|
|3|1/8|−1/8|
|4|1/16|1/16|
|5|1/32|−1/32|

> The alternating sign and exponential contraction have emerged from the same comparison-derived transition probabilities.
>
> This is a concrete mathematical origin for halving and quartering in this formulation. A correspondence with physical rotation remains to be established.

For all sufficiently large $m$, the best fixed stopping length relative to the infinite target is $2m$, and the report gives $d_{\rm TV}(P_{2m},\pi)=\frac{2C}{3}2^{-m}+O(m4^{-m})$. The ratio to equilibrium error tends to $2/3$. Waiting for equilibrium increases leading error by 50% relative to optimum when targeting the infinite law; if targeting finite stationary law, continued convergence is desirable. Finite exact checks up to $m=8$ give $2m-1$, 9–64 give $2m$; the universal crossover at 9 remains unproved in the untested range.

### G00474 / G00476 / G00477 — finite maximum, shrinking exponent, and status chronology

In the later answer at the 7:16 AM divider, maximizer at every finite size is reported resolved by a computer-assisted mathematical proof. The reduced triple $(m,m)$ is unique; multiple original prescriptions may realize it. Earlier at G00477 it was explicitly OPEN. Do not conflate timestamps.

$$\Delta_m=\frac{2^{m(m+1)/2}}{\prod_{r=1}^m(2^r+1)}-C$$
$$\Delta_m=C\sum_{j=1}^{\infty}\frac{2^{-mj}}{\prod_{r=1}^j(2^r-1)}=C\left[2^{-m}+\frac{4^{-m}}3+\frac{8^{-m}}{21}+\frac{16^{-m}}{315}+\frac{32^{-m}}{9765}+\cdots\right].$$

The correction denominators are $1,3,21,315,9765,615195,\ldots$ (multiply by the next $2^r-1$). Let $c_j=1/\prod_{r=1}^j(2^r-1)$. Then

$$\frac{\Delta_{m+1}}{\Delta_m}=\frac{\sum_{j\ge1}c_j2^{-mj}2^{-j}}{\sum_{j\ge1}c_j2^{-mj}},\quad 0<\frac{\Delta_{m+1}}{\Delta_m}<\frac12,\quad \frac{\Delta_{m+1}}{\Delta_m}\nearrow\frac12.$$

Define $\lambda_m=-\log_2(\Delta_{m+1}/\Delta_m)$. Then $\lambda_m>1$ and $\lambda_m\searrow1$. Exact source passage:

> A shrinking effective exponent has emerged from the extremal counting law. It is generated by the coexistence of multiple exponential contributions whose relative weights change with the remaining dimension.
>
> No time coordinate, differential equation or exponential-decay assumption was supplied.
>
> The independent variable is still a dimension of remaining freedom. A physical interpretation would require establishing what physical operation corresponds to advancing that dimension.

Earlier report verification: admissible triples through $m=22$ incl empty: 1,222; two algorithms 1,222/1,222; 1,222 distinct exact distributions; zero unexpected negative dyadic zeros, violations of stopping point or first-moment reconstruction. Lean six-term cancellation, nonnegative-sum lemma, general stopping-point induction passed; deriving the recurrence hypotheses from general comparison remains a written proof. Priority unresolved.

### G00485 — exact signed cancellation and nullity

Let $J$ count additional independent fixed dimensions in a uniformly selected compatible transformation.

$$\mathbb E[(-2)^J]=\begin{cases}0&a>0,\\(-1/2)^m&a=0.\end{cases}$$

A single available positive pair forces cancellation. For positively related $a,b$, fusion generates $0,a,b,a+b$. The six invertible comparison-preserving transformations permute the three nonzero profiles.

> The proof isolates one such plane within the remaining available structure and considers all six transformations while holding the prescribed behavior fixed. The resulting possibilities fall into two cases.

| Case | Additional intersection dimension | Multiplicity | Signed contribution |
|---|---:|---:|---:|
| I | 0 | 2 | 2 |
| I | 1 | 3 | −6 |
| I | 2 | 1 | 4 |
| I | Total | 6 | 0 |
| II | 0 | 4 | 4 |
| II | 1 | 2 | −4 |
| II | Total | 6 | 0 |

Both force exact cancellation. The six-term cancellation was reported Lean checked, reduction from general space to plane written mathematically. In the fully silent family, compatible transformations are symmetric binary matrices. Enlarging by one row and column, nullity transition:

| Transition | Probability |
|---|---|
| $i\to i-1$ | $1-2^{-i}$ |
| $i\to i$ | $2^{-i-1}$ |
| $i\to i+1$ | $2^{-i-1}$ |

$$\mathbb E[(-2)^{J_{m+1}}\mid J_m]=-\tfrac12(-2)^{J_m},\qquad\mathbb E[(-2)^{J_m}]=(-1/2)^m.$$

### G00536 — foundation table

| Foundation | Meaning | What it licenses |
|---|---|---|
| F10–F11 — Logic and programs | Constructed queries | Boolean consequences and finite constructions |
| F12 — Formulation | $(X,S,T,A,C)$ | Explicitly identifies every supplied choice |
| F13–F14 — Derivation and equivalence | Justified constructions and equalities | What can be derived and in what sense it agrees |
| F15 — Preservation | $R\vdash q$ | Which distinctions survive |
| F16 — Force | $R=r\vdash q=y$ | What a particular retained value determines |
| F17 — Derivability | Available Boolean queries | Which consequences can be constructed |
| F18 — The turn | $T_a(v)=v+B(a,v)a$ | Reversible transformation |
| F19 — The crossing | $T_aT_bT_a=T_{T_a(b)}$ | Composition and rewriting of transformations |
| F20 — Trace | $h$ | Ordered enacted interactions |
| F21 — Trace becomes a query | $Q_h(t)=\mathrm{view}(ht)$ | Possible continuations become probes |
| F22 — State emerges | Equivalence of observable futures | State through preservation of future distinctions |

> The important dependency is that we can reach F22 without stipulating classical space, classical time, a physical particle, a wavefunction, or a probability distribution.
>
> F12 is particularly important. It is where we account for assumptions instead of allowing them to enter unnoticed.

## Atlas/T01

### G00058 / G00909 — 8:31 AM transition into the A75 fermionic result

For pure tripartite fermionic Gaussian states with a Majorana cross-covariance matrix between any two parties of rank at most two, historical reported inequality

$$0\le GM_2^{(3)}\le\frac12\log\frac{125}{81}.$$

All three parties can be arbitrarily large. Upper equality characterized via decoupled four-coordinate block in two-party marginal.

| Result | Grade | Score |
|---|---|---:|
| Sharp bounds at cross-covariance rank two | A | 75 |
| Exact bilateral dimension reduction | B | 68 |
| Equality forces a decoupled marginal block | B | 68 |
| Original smallest-party one-mode theorem | B | 65 |
| One-bit recovery from covariance magnitudes | B | 60 |
| Auxiliary Gaussian purity representation | B | 60 |
| Rank-dependent mixed-marginal bound | B | 60 |
| Sharp maximally mixed subsystem bound | B | 60 |

> The original one-mode theorem has moved from C65 to B65 following independent verification. The new reduction, equality analysis and sign-recovery argument are attributed separately to this review.

### G00828 — 4:13, 4:26 and 4:59 AM

The 4:13 AM response reports coverage of 3,917 existing records: 1,342 directly scored, 143 earlier decisions, 2,432 lacking individual scores (554 unassessed statements warrant attention); source audit separately tracks named providers and folders. At 4:26 AM the assistant reports 550 additional assessments prepared, seven reviewed claims and a correction to the three-cell game, not yet integrated or verified.

At 4:59 AM:

> I’ll check the saved assessments against the current atlas, then compare the strongest claims with published results and recent preprints. I’ll keep proof status, novelty, and publication value separate so you can see what each grade actually supports.

### G00851 — 6:55 AM

The response after the storage-bound result reports 704 surviving dimension-16 sign assignments in three orbits of size 16, 240, 448; 2,144 surviving qubit assignments with derived counts. The previous obscured third bullet:

> **Prime-power phase restriction – B · 64.** Derived a general restriction on squared triple-product phases that extends the divisibility arguments in the manuscript’s fourth- and sixth-root cases.

The 448-member orbit corresponds to a known bent-function family; prospective contribution is SIC positivity reduction/classification, independent priority unresolved.

### G00972 / G00973 — 10:40–10:49 AM and terminal capture

Cofactor Sign — Hinge and Bessel Routes is recovered as a second manuscript (reported in Downloads).

| Result | Grade | Score |
|---|---|---:|
| Exact normalized determinant formula for arbitrary grid size | B | 71 |
| Polynomial quotient characterization of kernel dimension | B | 68 |
| Complete four-site degeneracy criterion | B | 68 |
| Identification of a gap in the concavity argument | C | 53 |

Arbitrary-size reduction written, 76 rational cases including 32 direct full-grid comparisons. The optimized exact verification completed; the original slower verification remained outstanding. General curvature conjecture remained open: negating a positive concave sequence takes it outside positive domain required by proposed convexity proof.

Six Gemini Markdown clippings reconciled to two conversation IDs, 3,620 out of 3,622 nonblank shorter/alternate lines match longer exports in order; other two fragments contained no additional construction. This establishes the six-file coverage, NOT completeness of underlying Gemini histories; sixteen records title-only. At 10:49 AM response footer, later activity begins “I’ll check the outstanding verification and look for open-probs manuscripts whose results haven’t made it into the atlas.” Five command labels shown, collapsed and truncated; timeout displayed. Their original payloads and results remain unrecovered; see NONDISPLAYED-OBJECTS.csv.

