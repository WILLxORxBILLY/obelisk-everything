# Original inventory and discovery

[All threads](README.md)

01a2939b-863f-71b3-b1c9-31b1942085c9

### Related branches

[Manuscript comparison](branches/manuscripts.md) · [Archive discovery](branches/archives.md) · [Session coverage](branches/sessions.md) · [Main audit and literature trajectories](Portfolio.md)


<a id="entry-1"></a>

## Progress · 2026-12-20T13:19:37.735Z

I’ll search the local Obelisk projects, worktrees, and session archives, then trace each result to its strongest source. I’ll keep proofs, conjectures, experimental findings, and later corrections separate so you can see what’s ready to put forward.

---

<a id="entry-2"></a>

## Progress · 2026-12-20T13:20:55.183Z

I found nine manuscript folders, four standalone Lean packages, and a December 11 register with 369 entries. Several entries describe different versions of the same result. I’m checking them against later referee reports and work from December 17–20, where some bounds changed.

---

<a id="entry-3"></a>

## Progress · 2026-12-20T13:22:48.137Z

A second collection brings the total to 18 packaged manuscripts. Its index lists eight, but a ninth paper on Rényi entropy is present on disk. I also found a later 14-gate circuit that improves the 15-gate upper bound in the original package. I’ll show both versions with their sources.

---

<a id="entry-4"></a>

## Progress · 2026-12-20T13:24:26.630Z

The December 11 register’s prose says 369 entries, but its actual CSV has 378, including 143 provisional novelty flags. I’ll use the CSV and preserve the original IDs. I’m also checking which manuscript claims have formal support and which rely on written arguments or finite calculations.

---

<a id="entry-5"></a>

## Progress · 2026-12-20T13:27:41.401Z

I verified that all 18 manuscript sources exist. Eleven have PDFs at the expected paths, and all 74 files listed in the second collection’s checksum manifests matched. I also found a sharp 18-write recovery result that supersedes an earlier 18–20 range. I’m preserving those corrections alongside the older statements.

---

<a id="entry-6"></a>

## Progress · 2026-12-20T13:33:31.194Z

One correction changes the shortlist. A later audit found that 233 of 283 saved certificates for the nine-mode Clifford entropy claim fail after correcting a factor of two. I’m marking that extension open and keeping the through-eight-mode result, the all-dimension contraction theorem, and the projection bounds separate.

---

<a id="entry-7"></a>

## Progress · 2026-12-20T13:40:22.489Z

The reading list now has 100 entries, including the 18 manuscripts, 61 additional results, eight corrections or counterexamples, ten open or conditional claims, and three experiments. I’m checking the source links and adding filters for the larger register so you can search by claim, evidence type, or original ID.

---

<a id="entry-8"></a>

## Progress · 2026-12-20T13:44:28.770Z

Three independent checks passed. I verified both sharp constants in the six-reading theorem, recovered all 113 distinct future profiles in the Ramond-shadow example, and expanded the 14-gate circuit symbolically to the six target monomials. I’m now adding searchable excerpts for named results that appear in session answers.

---

<a id="entry-9"></a>

## Progress · 2026-12-20T13:52:03.090Z

I found five more relevant studies in worktrees that changed during the search. I’ll include them with their assumptions and flag where a finite calculation supports only part of a broader claim. I’m also checking the source links and line numbers across the register.

---

<a id="entry-10"></a>

## Progress · 2026-12-20T13:53:34.865Z

All 6,678 register entries now point to existing files, and the cited line numbers are within range. The entries overlap across manuscripts, audits and conversations. I’ve separated the 115 selected entries from the wider search results so the totals don’t inflate the number of discoveries.

---

<a id="entry-11"></a>

## Progress · 2026-12-20T13:55:13.140Z

I’ve added a publication review guide showing which claims look strongest, what each depends on, and where earlier work narrows the novelty claim. The most important correction is the nine-mode entropy result. The saved certificate fails after an exponent correction, while the inequality itself remains open.

---

<a id="entry-12"></a>

## Answer · 2026-12-20T13:57:47.962Z

I found a substantially larger body of Obelisk research than the nine manuscripts in the publication directory. There are results scattered across the older versions, frozen v7, experimental worktrees, Palomar, ArkenOS, archived conversations and independent mathematical studies.

I’ve assembled them into a single research register.

# [Open the complete Obelisk research register](../obelisk-results-20261220/index.html)

The register is searchable, works offline and links individual claims back to their original sources.

| Deliverable | Contents |
|---|---|
| [115 selected results, laid out individually](../obelisk-results-20261220/Results.md) | Statements, assumptions, proof status and original sources |
| [162 historical novelty candidates](../obelisk-results-20261220/Candidates.md) | Every candidate flagged in the two principal novelty registers |
| [Publication assessment and evidence](../obelisk-results-20261220/Evidence.md) | Strongest contributions, prior-art boundaries, corrections and verification |
| [Full research register](../obelisk-results-20261220/records.csv) | 2,654 structured records |
| [Recovered session statements](../obelisk-results-20261220/session-statements.csv) | 4,024 searchable excerpts from previous research conversations |
| [Source manifest](../obelisk-results-20261220/sources.csv) | 477 source and companion files with provenance |

**The 115 selected entries comprise 18 manuscripts, 74 additional mathematical results and constructions, eight corrections or counterexamples, 12 conjectures and hypotheses, and three empirical findings.**

The wider register preserves overlapping evidence and earlier formulations. I have kept those separate from the discovery count.

---

# I. The nine principal Obelisk manuscripts

These already exist as mathematical papers.

| ID | Paper | Central result |
|---|---|---|
| **M01** | Binary constraints and the price of Pauli realizations | A growing separation between unrestricted quantum dimension and Pauli dimension, realizing \(64^k\) versus \(128^k\). |
| **M02** | A twist invisible on every proper subgroup | A nonzero degree-four class on \(Q_8\times C_2\) vanishes on all 18 proper subgroups, yet changes a specified three-loop trace from \(+8\) to \(-8\). |
| **M03** | Sharp even Clifford contraction | Sharp even Schatten \(2\to q\) contraction thresholds for \(q=3,4\), alongside projection and transition bounds. |
| **M04** | Directed four-cycle parity | Nine nonlinear products are necessary. A subsequent construction reduces the upper bound to fourteen. |
| **M05** | Holonomy and shared wires | A rank-\(2r\) symplectic second difference forces at least \(2^r\) affine pieces in the specified cover model, while shared-wire circuits admit linear constructions. |
| **M06** | Supersaturation beyond a hyperbolic quadric | A sharp lower bound on hyperbolic lines outside a prescribed neighborhood of every hyperbolic singular set. |
| **M07** | Monitored memory and finite visibility | Separates the costs of hidden memory under different operator-algebra realizations and establishes a finite visibility criterion. |
| **M08** | Wyner common information of noisy parity | An exact scalar formula, an interior optimizer transition for every \(n\geq3\), and an asymptotic information cost. |
| **M09** | A sharp stabilizer ceiling for public records | An exact stabilizer ceiling of \(13148/78125\), exceeded by a three-qubit instrument with identical public statistics. |

## The one I would lead with mathematically

**M08 — Wyner common information of noisy parity.**

For \(n\) signs with uniform proper marginals and product mean \(\lambda\), put \(t=|\lambda|\) and

\[
f(a)=\ln 2-h\left(\frac{1+a}{2}\right),
\]

where \(h\) is binary entropy in nats.

The manuscript identifies a unique interior root \(a_n\) satisfying

\[
a_n\operatorname{atanh}(a_n)=nf(a_n).
\]

Writing \(z_n=a_n^n\), the common information is

\[
\boxed{
C_n(\lambda)=
\begin{cases}
\displaystyle \frac{nf(a_n)}{z_n}t-f(t),
&0\leq t\leq z_n,\\[6pt]
\displaystyle nf(t^{1/n})-f(t),
&z_n\leq t\leq1.
\end{cases}}
\]

The striking feature is the change in the optimal mechanism for creating correlation. Below the transition, intermittent use of a stronger common signal is optimal. Above it, the optimizer uses a single strength.

The asymptotic cost per sign approaches \(|\lambda|\) bits.

[Read the manuscript](../sources/local/ArkenOS/obelisk-v7-ship/pdfs/parity-wyner.pdf)

The many-variable common-information framework already exists in the literature, including [Xu, Liu and Chen](https://arxiv.org/abs/1301.2237). The specific noisy-parity evaluation, transition and optimizer are the contribution to assess for novelty.

---

# II. Nine additional mathematical manuscripts

I found another nine packaged manuscripts associated with the open-problem investigations. I have preserved their separate provenance because their relationship to the central Obelisk program and their authorship require individual attribution.

| ID | Subject | Result |
|---|---|---|
| **M10** | Contextuality of the 24-cell | Preparation and universal simplex thresholds both equal \(1/2\) under the full operational equivalences. |
| **M11** | Signed logical gates of the \(C_4\) helix | Exact residual logical Pauli corrections for five specified gadgets. |
| **M12** | Fermionic tripartite multi-entropy | Pure fermionic Gaussian states can exhibit nonzero genuine tripartite Rényi multi-entropy at replica order two. |
| **M13** | Twisted finite-group gauging | An orientation-sensitive character formula identifies the dual conjugacy-class projector. |
| **M14** | Sibson chain rules | Unbounded violation ratios for nine proposed conditional divergence variants at every finite positive order other than one. |
| **M15** | Pointed G-crossed zesting | A constructive extension from graded equivalence to G-crossed braided equivalence in the specified model. |
| **M16** | Quadratic Bell constraints | A structural reduction to stabilizer and subsystem-purity constraints under specified transformations. |
| **M17** | UDP and UDA separation | A sharp support-size obstruction to separating two forms of universal quantum-state uniqueness. |
| **M18** | Entanglement forced by classical copies | For every \(0<\alpha<1/2\), a classical two-copy problem whose optimizing joint references must have negative partial transpose. |

[Inspect all nine source packages](../local-paper-packages-2026-12-19)

All 74 listed companion-manifest checks matched. Eighteen of 22 companion Lean files matched full hashes in the earlier formal audit. Four lacked a corresponding match.

---

# III. The major discoveries outside those manuscripts

This is where much of the overlooked work resides.

## A. Quantum structure, dimension and information

| ID | Result | What was established |
|---|---|---|
| **D04** | Memory along a fixed algebra inclusion | Memory cost characterized relative to the specified inclusion. |
| **D05** | Local commutation tables | A determination theorem for the information contained in local commutation relations. |
| **D17** | Coherence versus complete measured history | A separation between coherent operation and the retained measured record. |
| **D18** | Six-reading reconstruction | Six fixed quadratic readings determine four real contrasts up to global sign, with sharp stability constants. |
| **D20** | Common Ramond representatives | Six minimal conflicting triples, nine minimal conflicting five-sets and exactly 113 predictive records. |
| **D23** | Weak measurement versus random discard | A setting where weak measurement outperforms randomized discarding. |
| **D25** | Hidden CSS realizations | Distinct realizations can share an ordinary histogram. |
| **D36** | One additional product | A single additional product requirement can double the necessary quantum resource. |
| **D40** | Two-copy completion gain | Two copies expose an advantage invisible to the single-copy comparison. |
| **D50** | Delayed anticommutation | A first anticommuting return at delay \(n\) forces a unital \(M_{2^n}\) subalgebra. |
| **D51** | Imperfect comparisons | A quantitative dimension bound for approximate versions of the comparison test. |
| **D52** | Odd periods | Odd-period constraints select full Clifford rank under the stated assumptions. |
| **D53** | Fault directions | A distinction between correcting ten and eleven fault directions, conditional on the equality model. |
| **D54** | Odd inertia | A restriction on the three-mode optimum. |
| **D55** | Shifted fourth moments | Bounds for restricted odd inputs. |
| **D61** | Rank-sixteen equality | Structural consequences of attaining the proposed rank-sixteen equality. |

### D50 deserves particular attention

Suppose a binary charge \(A\) is carried forward by a reversible operation \(T\),

\[
A_j=T^jAT^{-j}.
\]

Suppose its first \(n-1\) returns commute with the original charge,

\[
[A_0,A_j]=0,\qquad 1\leq j<n,
\]

and its \(n\)-th return anticommutes,

\[
\{A_0,A_n\}=0.
\]

Under the stated common-carrier assumptions, the generated operation algebra contains

\[
\boxed{M_{2^n}(\mathbb C)}
\]

and the finite-dimensional carrier has dimension divisible by \(2^n\).

The mechanism is successive halving of joint sectors by operations that exchange their two halves.

**A temporal pattern of comparisons forces an exponentially large algebraic structure.**

[Read the proof](../sources/worktree/fourth-moment-all-n/contact-return-generation/Proof.md)

---

## B. Reconstruction, observation and predictive memory

This collection contains some of the clearest mathematical expressions of the underlying Obelisk idea.

| ID | Result |
|---|---|
| **D08** | A single copying rule can eliminate every nonconstant reversible detector under the connectedness criterion. |
| **D09** | Exact feasibility criterion for reversible prediction. |
| **D10** | Visible replay at depth 56. |
| **D11** | Executability alone can demand quadratically many memory bits. |
| **D12** | Three timed permission changes recover a growing predictive boundary. Two leave unbounded ambiguity. |
| **D13** | Arbitrarily large width from strict generation. |
| **D14** | One incidence distinction can demand unbounded memory. |
| **D15** | A contact writes the permission for its own future return. |
| **D16** | Rank identification using joint-neighborhood counts. |
| **D19** | Persistent laws and freshly sampled laws require different probes. |
| **D27** | Folding rigidity across all grid sizes. |
| **D29** | A separation between identifying pairwise and triple interactions. |
| **D38** | Affine consistency can require hidden states. |
| **D44** | Exact characterization of action, firing and parity records. |
| **D45** | Complementary contact records. |
| **D46** | Six compatible records constructed from two smaller records. |
| **D47** | Tradeoff between backup bits and exchange budget. |
| **D48** | Strict handoff horizons. |
| **D49** | The last jump under two injective moves. |
| **D57** | Kernel preservation and a write-reset test. |
| **D58** | Operational quotient and coherent return. |
| **D59** | Six bits for the specified affine residual family. |
| **D65** | Adaptive windows collapse to a count test. |
| **D66** | Exact costs of deleting a recoverable question. |
| **D73** | A continuation-based criterion for safe erasure. |

Three of these belong together as a single research argument.

### D08 — Reversibility can prohibit copying

In the specified connected symplectic turn system, introducing a copying operation forces the collapse of every nonconstant reversible detector. Pure XOR retains \(2^d-1\) distinguishable states or dimensions.

[Proof and construction](../sources/worktree/Grand-Synthesis-01a28995/Bridge.md)

### D11 — The cost of knowing what can happen

The guarded crossing system admits

\[
2^{(n-2)(n-3)/2}
\]

distinguishable preparations with the same initially enabled location.

Consequently, an exact controller can need quadratically many bits simply to preserve which future operations are legal.

[Proof](../sources/worktree/forced-29078/Read.md)

### D15 — A relationship can store its own future permission

Two 235-vertex preparations follow disjoint, uniquely enabled, 48-contact cycles.

At time \(48n+42\), the difference resides on a single relationship. That difference determines the next lawful sender. Six contacts later, it returns to the original relationship.

This is a concrete construction of internally maintained recurrent memory under an explicit execution rule.

[Construction and formal evidence](../sources/worktree/fourth-moment-all-n/endogenous-enactment/README.md)

Together these results connect irreversible information loss, the cost of preserving future possibilities, and the physical location of a recurrent distinction within a finite system.

---

## C. Sharp reconstruction and mathematical geometry

### D18 — Six readings recover four real coordinates

This is one of the cleanest standalone results I found.

Let \(v,w\in\mathbb R^4\), and define

\[
D=\|v-w\|^2\|v+w\|^2.
\]

For the specified six quadratic readings and their weighted squared discrepancy \(S\),

\[
\boxed{3D\leq S\leq6D.}
\]

Both constants are sharp.

Equal readings imply \(D=0\), so

\[
v=w\quad\text{or}\quad v=-w.
\]

The lower equality witness is

\[
v=(1,0,0,0),\qquad
w=\frac13(1,2,2,0).
\]

The upper equality occurs with \(w=0\).

**I independently verified both polynomial identities and both sharp witnesses** using exact arithmetic on a determining set of 495 evaluations.

[Original result](../sources/local/ArkenOS/obelisk-v7-ship/palomar/.work/whole-corpus/RESULT.md) · [Independent verification](../obelisk-results-20261220/independent.py)

### Other geometric results

| ID | Result |
|---|---|
| **D01** | Every parity switch occurs through the last switch for sufficiently large squares, with a sharp asymptotic location. |
| **D02** | Rectangular parity maximizers, including exact three-label behavior. |
| **D03** | Classification into two extremal score-59 orbits in the reduced enumeration. |
| **D07** | Necessity of the bisector threshold. |
| **D24** | A local classification in dual polar space. |
| **D39** | A six-state simplex threshold. |
| **D42** | Extending a four-label ball can force negative probability. |
| **D56** | The Hadamard test and nine dualities. |
| **D62** | Sharp elliptic persistence at rank six. |
| **D68** | One defect controls three kinds of disagreement. |
| **D69** | Three-turn graph recognition. |

### D01 — Every switch up to the last

For the \(N\times N\) label-disagreement problem, the last switching index satisfies

\[
\boxed{
Q_N=
\frac{N}{
\log N-2\log\log N+c_N+o(1)
}}
\]

where

\[
c_N=
\begin{cases}
\log 2,&N\text{ even},\\
\log 4,&N\text{ odd}.
\end{cases}
\]

For sufficiently large \(N\), every increase from three labels onward changes the maximizing record until that final switch.

The number of switches is exactly \(Q_N-2\).

[Complete paper and census](../parity-transition/Switches.html)

### D62 — Elliptic persistence at rank six

For the specified rank-six binary comparison geometry with 36 distinct nonzero profiles, subject to the hyperbolic-distance and elliptic-defect conditions,

- The sharp minimum is **58 positive triples**.
- Exactly **six symplectic orbits** attain it.
- Restricting the minimum Walsh coefficient to \(-14\) raises the sharp minimum to **59**.

[Theorem and formal sources](../sources/worktree/location-completion/obelisk-quadratic-reduction/rank6-twentynine/kernel-cover/elliptic-persistence/bands/REPORT.md) · [Interactive geometric atlas](../location-completion/obelisk-quadratic-reduction/rank6-twentynine/kernel-cover/elliptic-persistence/bands/Bands.html)

---

# IV. A particularly strong pair of information-theoretic results

These appear to deserve their own paper.

## D63 — Adaptive sufficiency

Two unknown bits \(x,y\) are observed through questions with independent flip probability \(0<p<1/2\).

An observer can choose each question adaptively and may randomize.

For every fixed horizon \(n\), the optimal worst-case probability of incorrectly recovering the entire pair satisfies

\[
\boxed{
R_n(x,y)=R_n(x,y,x\oplus y)
}
\]

Allowing a direct noisy parity question produces exactly zero improvement in optimal whole-pair recovery.

The earlier Adaptive Sufficiency Conjecture has a written resolution and formal support for its value-function identities.

## D64 — The sixth-read theorem

Add a third unknown bit \(t\), retaining the extra parity question on the original two.

The two question menus remain tied through five reads.

At six reads, the extra question reduces optimal error by exactly

\[
\boxed{p(1-2p)(1-p)^4}.
\]

For \(p=0.2\), that is an improvement of **4.9152 percentage points**.

The new unknown changes the value of intermediate evidence. A question that provides no advantage for recovering the original pair can improve the allocation of observations across the larger system.

[Both proofs and the supporting computations](../sources/worktree/minimum-recovery/adaptive/README.md) · [Interactive explorer](../minimum-recovery/adaptive/index.html)

---

# V. Formation, emergence and self-maintaining systems

These are especially relevant to the original foundational ambition of Obelisk.

| ID | Finding |
|---|---|
| **D12** | All 64 allocation rules sustain the specified reciprocal crossing. Seventeen preserve all prepared distinctions. One minimizes changes. |
| **D15** | A relationship can write and regenerate its own future permission. |
| **D31** | A reaction–transport model compresses 16 microscopic states into nine controlled predictive states. |
| **D32** | Five scans recover the field equation under the specified comparison premises. |
| **D33** | A conditional residual-gravity model after a pulse. |
| **D34** | Matched clocks and the subdivision obstruction. |
| **D60** | Gravity under refinement, conditional on the model's assumptions. |
| **D70** | Different admissible constructions select allocation rules 021 and 230, which together generate all 24 permutations of a four-state record. |
| **D71** | A locally generated growing ladder survives paired erasures exactly when the erased subsets coincide. |
| **D74** | A precise separation between the original positivity statement, structural comparison assumptions and a law selecting actual dynamics. |

### D71 — Local growth turns private information into a survival condition

This result is particularly interesting.

Two identical sites generate a growing ladder. At an unbounded sequence of ordinary moments, the ladder has \(L\) vertical contacts.

Blocking any one of those contacts for one update eventually empties both rows.

A stronger result concerns private payloads. Erase arbitrary subsets \(A\) and \(B\) of the two rows' private information at one of the specified moments.

Then

\[
\boxed{\text{Growth continues forever}\iff A=B.}
\]

Neither row directly reads the opposing payload. A discrepancy manifests through a newborn site encountering empty space.

The theorem establishes existence under explicit local dynamics and costs. Its broader biological or physical interpretation remains a hypothesis.

[Read the construction](../sources/worktree/regeneration-285a9/Result.md)

---

# VI. The earlier physical and applied results

I also recovered work that predates the current formal mathematical program.

| ID | Finding |
|---|---|
| **D06** | Exact pulse cost. |
| **D21** | Sharp calibration thresholds of four signed visits per side or eight ordinary visits under the specified conditions. |
| **D22** | Fixed-reservoir obstruction. |
| **D26** | Linked-triangle information. |
| **D28** | Quarter-resistance thermal bound. |
| **D30** | A precision floor for exterior cap sensing. |
| **D35** | Purchasing and moving qubit capacity on the Petersen graph. |
| **D37** | A 26-triple memory census. |
| **D41** | A third-private-message separation. |
| **D43** | One additional additive bit. |
| **D67** | A direct NAND minimum. |
| **D72** | Concentration of two capacity upgrades onto a single edge under the cubic-graph routing assumptions. |

The early thermal result is especially compact. In the specified insulated passive network,

\[
\boxed{
\Delta T(t)\geq P\max\left(0,\frac{t}{C}-\frac R4\right)
}
\]

for connected calibrated footprints. Disconnected footprints have exactly zero response.

[Original v5 thermal investigation](../sources/supplement/.codex/worktrees/v5-research-landing/obelisk-v5/arena/fold_memory/one_pulse/cold-read.md)

The broader register also preserves the experimental work on feedback, information acquisition, interaction order, relay geometry, frequency-cache controls and held-out decisions.

---

# VII. The conjectures and hypotheses

These deserve to be preserved under their actual epistemic status.

| ID | Open proposition |
|---|---|
| **H01** | The coefficient-one entropy inequality for every even amplitude. |
| **H02** | Optimality of occupation-diagonal compression. |
| **H03** | The shifted fourth-moment inequality for general odd inputs. |
| **H04** | Ten exchanges with shared intermediates. |
| **H05** | The cone observability staircase. |
| **H06** | Exact multiplicative complexity of directed four-cycle parity. |
| **H07** | Fibonacci cable vanishing. |
| **H08** | Three-state optimality for two gates, conditional on the specified model. |
| **H09** | Physical forcing of the dualities. |
| **H10** | Equal differences as a physical law. |
| **H11** | Twist delay for anonymous ladders. |
| **H12** | Operational reconstruction of a generated third, extrapolated from the recorded algebraic distinction. |

I also preserved nine earlier candidate laws and the wider collection of 92 research-question records in the searchable register.

The foundational distinction matters here. The original statement that positivity exists, together with the instruction that the dualities emerge, should remain separate from subsequent choices of comparison structure, admissible transformations and autonomous execution laws.

---

# VIII. Corrections that materially change what can be published

I found several places where a later result changes the defensible statement.

| ID | Current position |
|---|---|
| **X01** | The saved nine-mode entropy certificate fails after correcting the exponent. |
| **X02** | Fourteen products suffice for directed four-cycle parity, improving the previous upper bound of fifteen. |
| **X03** | The sharp triangle recovery horizon is 18 writes, improving the earlier upper bound of 20. |
| **X04** | The proposed overlap cutoff fails at five modes. |
| **X05** | The specified pair correlations can be entirely classical. |
| **X06** | A single graded encoding can overestimate the memory requirement. |
| **X07** | Some proposed tests require additional assumptions to force an exchange. |
| **X08** | Signed counts can lose information needed to predict future subgroup behavior. |

### The most important correction

The nine-mode entropy proof used an incorrect exponent in its auxiliary estimate.

With the corrected exponent, **233 of 283 saved multiplier lists fail** the residual check.

The through-eight-mode result survives. The separate all-mode cubic norm theorem survives. The unrestricted nine-mode entropy claim remains unresolved by that argument.

[Read the mathematical audit](../sources/worktree/fourth-moment-all-n/session-foundations-01a283f2/Audit.md)

I also independently expanded the newer fourteen-gate four-cycle construction symbolically. It produces exactly the six required target monomials. The defensible interval is currently

\[
\boxed{9\leq J_1\leq14.}
\]

---

# IX. What I would prioritize for publication

My assessment, based on the specificity of the statement, available proof evidence, mathematical interest and ability to articulate a distinct contribution, is:

| Priority | Research package | Principal attraction |
|---:|---|---|
| 1 | **M08 — Noisy parity common information** | Exact formula, optimizer transition and asymptotic law. |
| 2 | **M01 — Quantum versus Pauli dimension** | Exponentially growing resource separation. |
| 3 | **D63–64 — Adaptive sufficiency and the sixth read** | An exact impossibility result paired with an exact positive separation. |
| 4 | **D18 — Six-reading reconstruction** | Short algebraic proof and two sharp constants. |
| 5 | **D50–52 — Delayed anticommutation** | A direct connection between temporal behavior and matrix-algebra dimension. |
| 6 | **D01–02 — Parity transitions** | A complete switching law with parity-dependent asymptotics. |
| 7 | **M06 and D62 — Extremal symplectic geometry** | Sharp inequalities, finite classifications and equality cases. |
| 8 | **M02 — Invisible subgroup twist** | A global distinction invisible under every proper restriction. |
| 9 | **M03 — Even Clifford contraction** | Sharp analytic bounds with a clearly separable unresolved entropy program. |
| 10 | **D08, D11 and D15 — Executable memory** | A coherent progression from reversibility obstruction to memory lower bounds to internally maintained permissions. |
| 11 | **M09 — Public-record stabilizer ceiling** | Exact classical-structure ceiling and explicit quantum separation. |
| 12 | **D12, D70 and D71 — Formation and survival** | Explicit mechanisms linking local execution, predictive distinctions and persistence. |

These are publication assessments. I would not claim worldwide priority for every entry from the local evidence alone. Several are close to established mathematical frameworks, and the precise novelty lies in the chosen restrictions, sharp constants, constructions or separation results.

---

# X. How far the search went

The research recovery included:

- **925,611** matching local paths and **141,387** additional text paths.
- **626,034** local file or archive-member reads.
- **60,480** additional mounted-backup file or member reads.
- **1,708 Codex session streams**, including compressed and archived sessions.
- **1,641 Claude project streams**.
- **1,769** additional historical Git blobs with research markers.
- **275** mathematical statement environments across the eighteen manuscripts.
- **16,068** entries from the frozen wall and **6,751** from its earlier proved archive.
- **168,048** declaration-header hits retained in a supplementary index, including duplicates, earlier versions and supporting material.

I independently checked three selected mathematical results, verified the reader's search and filtering controls, and checked the existence and line ranges of all 477 primary source and companion paths.

There are limits to the completeness claim. Some directories were inaccessible, some backup material received filename screening only, and the automated conversation recovery was selective. I have also preserved the distinction between discovering a proof file, independently verifying its argument, and establishing publication priority.

All new work is contained in one fresh directory. Frozen Obelisk inputs remain untouched.

**[Open the research register](../obelisk-results-20261220/index.html) · [Read all 115 selected entries](../obelisk-results-20261220/Results.md) · [Read all 162 historical novelty flags](../obelisk-results-20261220/Candidates.md)**

<oai-mem-citation>
<citation_entries>
MEMORY.md:1325-1333|note=[located the parity switching research]
rollout_summaries/2026-12-11T23-41-30-7Djq-philosophical_light_research_and_parity_switching_theorem.md:6-8|note=[located the later rank six worktree]
MEMORY.md:1976-1986|note=[located the v5 thermal bound and research worktree]
</citation_entries>
<rollout_ids>
01a2677b-b45f-7851-b9ee-fe721d2c3d28
01a24271-7a58-7533-a484-ec093b031192
</rollout_ids>
</oai-mem-citation>

---

<a id="entry-13"></a>

## Progress · 2026-12-20T13:57:52.434Z

I’ll check the existing register against the source files again, focusing on studies that appeared in the disk search but never made it into the reading edition. I’ll also check whether later corrections change any of the highlighted claims.

---

<a id="entry-14"></a>

## Progress · 2026-12-20T13:59:18.680Z

I found a separate set of theorem statements in the v7 blueprint and a later research volume covering GHZ records, signed production and recovery. I’ll add those with their source labels intact. I’m also using the PDF skill to check material that the first text search missed.

---

<a id="entry-15"></a>

## Progress · 2026-12-20T14:00:47.741Z

One recovered result gives three different costs for the same 28 signed operators. Seven readings determine every sign, nine starting operators are needed to regenerate the population under the stated rule, and an eleven-factor product recovers a missing operator with the rule hidden. I independently checked the product across all 4,320 origin and split combinations. I’ll now check the nine-operator minimum.

---

<a id="entry-16"></a>

## Progress · 2026-12-20T14:03:23.820Z

The nine-operator minimum held across every set of eight and nine starting operators. I also confirmed a later correction to the loss classification. Three cases preserve enough information to determine every sign and regenerate every missing operator, yet a single surviving operation still can’t distinguish two real states. Two operations resolve all three cases.

---

<a id="entry-17"></a>

## Progress · 2026-12-20T14:05:26.675Z

The expanded reading edition now has 36 more entries. They include the GHZ orientation bound, a sharp degree-four threshold for detecting order with nonnegative readings, and the distinction between a record that predicts future answers and one that identifies the underlying law. I’m linking each to its source and separating fresh calculations from previously recorded proofs.

---

<a id="entry-18"></a>

## Progress · 2026-12-20T14:07:41.593Z

I’ve now checked all three report families across their \(2^{21}\) possible patterns. They retain the same 21 independent bits, but their minimum distances are 4, 15 and 45. I’m putting that result alongside the loss classifications in one proof note so the different meanings of “recovery” are explicit.

---

<a id="entry-19"></a>

## Progress · 2026-12-20T14:10:14.349Z

The expanded register has 151 selected entries and 8,945 searchable records. I’ve checked the 639 cited source and companion paths and the local links in the reading documents. I’m rerunning the independent calculations against the saved outputs before handing over the update.

---

<a id="entry-20"></a>

## Answer · 2026-12-20T14:12:26.652Z

I recovered another **36 substantive Obelisk results** from the surrounding research volumes, including several that deserve to be considered alongside the original nine manuscripts.

The expanded register now contains **151 individually presented selections and 8,946 searchable research records**.

## Updated research collection

| Document | Contents |
|---|---|
| **[Interactive research register](../obelisk-results-20261220/index.html)** | Search across all 8,946 entries |
| **[151 selected results](../obelisk-results-20261220/Results.md)** | Individual statements, assumptions, evidence and sources |
| **[The 28-parent proof collection](../obelisk-results-20261220/Return.md)** | A newly integrated mathematical argument with independent checks |
| [273 blueprint statements](../obelisk-results-20261220/Blueprint.md) | All theorem, lemma, proposition and corollary statements in the six frozen blueprint chapters |
| [162 historical novelty candidates](../obelisk-results-20261220/Candidates.md) | Original novelty classifications |
| [Complete combined CSV](../obelisk-results-20261220/register.csv) | Structured research register |
| [Additional coverage and verification](../obelisk-results-20261220/Coverage.md) | Sources, verification boundaries and remaining limitations |

# The most significant additional discovery

## Seven, nine and eleven

This is a coherent mathematical research program that was distributed across several different Obelisk investigations.

Consider 28 signed operators in the specified six-dimensional binary geometry.

Three extraordinarily similar questions have different exact answers.

| Question | Exact minimum |
|---|---:|
| How many independent sign readings determine the entire coherent calibration? | **7** |
| How many starting operators suffice to regenerate the full population through direct commuting triples? | **9** |
| How many factors recover an absent operator when the elementary production rule has been forgotten? | **11** |

The last result admits a particularly concrete witness.

\[
\boxed{
L_{11}L_{15}L_{18}L_{19}L_{13}
L_{22}L_{23}L_{26}L_{25}L_{29}L_{30}=L_9
}
\]

The same expression works across every one of the **4,320 compatible elementary libraries**.

I independently verified the product across all 36 origins and 120 complementary splittings, including both orders of each split.

I also independently enumerated the population recovery problem.

| Initial operators | All possible sets examined | Sets regenerating all 28 |
|---:|---:|---:|
| 8 | 3,108,105 | **0** |
| 9 | 6,906,900 | **2,822,904** |

This establishes the sharp nine-operator minimum in the specified production model.

The mathematical significance is the separation between **knowing what an operator must be, possessing a mechanism that can produce it, and executing a universal product without knowing the mechanism**.

[Read the integrated argument and calculations](../obelisk-results-20261220/Return.md)

---

## The three distinct failures at twelve losses

The subsequent investigation makes the result even stronger.

When exactly twelve of the 28 operators disappear, there are 30,421,755 possible loss patterns.

They divide into four exhaustive classes.

| Loss classification | Count | Signs recoverable | Operators regenerable | Real state readable in one turn |
|---|---:|:---:|:---:|:---:|
| Information lost | 63 | No | No | Yes |
| Information retained, production stalled | 168 | Yes | No | Yes |
| Information and production retained, state hidden | 3 | Yes | Yes | No |
| All three capabilities retained | 30,421,521 | Yes | Yes | Yes |

**I independently reproduced this classification.**

The three exceptional cases in the third row are particularly interesting. Every sign is determined. Every missing operator can be regenerated. Nevertheless, two distinct real states remain indistinguishable under every surviving single turn.

Two successive turns resolve the ambiguity.

A further sharp result follows.

- Any fifteen losses still permit complete state identification using at most two turns.
- At sixteen losses, exactly nine exceptional surviving sets hide a direction permanently, regardless of continuation length.

[Original state-identification proof](../sources/worktree/Reduction-01a28995/Failure.md) · [Independent verification](../obelisk-results-20261220/lost_check.py)

---

## One information content, three different error tolerances

The same system provides another independently verified theorem.

| Measurement family | Named tests | Independent bits | Minimum distance | Known erasures tolerated |
|---|---:|---:|---:|---:|
| Elementary quartets | 28 | 21 | **4** | 3 |
| Commuting quartets | 105 | 21 | **15** | 14 |
| All zero-sum quartets | 315 | 21 | **45** | 44 |

Each family contains exactly the same 21 independent bits of calibration information.

Their resistance to damage differs by more than an order of magnitude.

I checked all \(2^{21}\) report patterns in each of the three families.

This connects the Obelisk distinctions between sufficiency, redundancy, physical availability and persistence in a single finite mathematical object.

---

# The other recovered results

## Quantum mechanics and GHZ order

| ID | Discovery |
|---|---|
| **RX01** | Minimum one-round GHZ communication networks are precisely two inward-directed stars. |
| **RX02** | Identical individual density matrices can conceal opposite joint orientation signals of \(±16/33\) at GHZ success probability \(43/44\). |
| **RX03** | Optimizing fresh-copy orientation at small positive GHZ loss selects a circular switching class, with a fourth-order diamond penalty of \(176/27\). |
| **RX04** | Preserving a previously acquired orientation signal imposes a sharp subsequent GHZ performance penalty. |
| **RX05** | Exact reuse of the original sharp questions selects a star or complete bipartite structure under the specified permissions. |
| **RX06** | The attainable classical and coherent memory profiles along an alternating-space flag are characterized by constrained unit walks. |

The sharp quantum envelope in RX02 is especially clean.

For the specified measurements, normalized score \(1/4\leq m\leq1\), and joint orientation expectation \(w\),

\[
\boxed{|w|\leq\frac43\sqrt{(1-m)(1+2m)}}
\]

Perfect GHZ score extinguishes this orientation signal. An arbitrarily small positive loss allows a nonzero signal.

[Original quantum proof](../sources/local/Developer/obelisk-v7/research/v7/maudlin/History.md)

## Emergence, signs and complementary fields

| ID | Discovery |
|---|---|
| **RX07** | An exact symmetry criterion forces a generated sign to propagate through subsequent eligible encounters. |
| **RX08** | A purely relationally constituted charge can determine an entire orientation frame. |
| **RX09** | Two different expansions of nine questions each produce 27 labels but share only 18. One closes at 36 and the other reaches 63. |
| **RX10** | Full parent return forces two complementary maximal singular subspaces in the supplied split geometry. |
| **RX11** | Optimal circular orientation and optimal signed production impose incompatible requirements under the specified identification. |
| **RX12** | Five reliable directions can certify complete return. No four-direction subset of the completed cases suffices. |
| **RX13** | Requiring both complementary families to regenerate reduces 128 local order assignments to exactly two global orders. |

### RX10 is foundationally important

Let \(d=2^m\), with \(m\geq3\). Let \(U\) be the family of singular directions whose signed parent products agree across every permitted route.

Then

\[
\boxed{|U|\leq2(d-1).}
\]

The following are equivalent in the specified model.

1. The bound is attained.
2. Every original parent can be returned through one round of positive pairing.
3. \(U\) consists of the nonzero parts of two complementary maximal totally singular subspaces.

This gives a precise mathematical sense in which **requiring regeneration can force a dual structure**.

The binary quadratic geometry and signed multiplication mechanism are premises of the theorem. The stronger question of whether those premises themselves follow from charge and otherness remains open.

[Read the proof](../sources/worktree/Grand-Recovery-01a28995/Return.md)

## Reconstruction and physical access

RX14–20 comprise the seven, nine, eleven and loss-classification results above.

**RX21** adds a further separation. Identifying 56 oriented turns requires three adaptively chosen local input settings, compared with four fixed settings. Among the specified full X/Z settings, the only optimal fixed menus are the two parity halves of the cube, precisely the two GHZ families.

[Original derivation](../sources/worktree/Reduction-01a28995/Access.md)

## Self-calibration, novelty and order

| ID | Discovery |
|---|---|
| **RX22** | The shortest graph reversal also determines an otherwise unknown binary reporting convention. |
| **RX23** | An unknown sign convention is recoverable exactly when an odd subset of transported linear questions sums to zero. |
| **RX24** | A finite observer with \(K\) accessible states must encounter ambiguity within \(K\) steps when the specified \(K+1\) report tails are distinct. |
| **RX25** | The sharp rolling-history threshold for a primitive \(N\)-cycle over \(a\) letters is \(N-a+1\), with an exact equality between forward and backward excess alternatives. |
| **RX26** | A signed, order-sensitive, pair-sufficient detector exists exactly when the generated group admits the specified integer shear quotient. |
| **RX27** | Globally nonnegative order detection first becomes possible at degree four in the group model. |

RX27 is another attractive standalone mathematical result. A signed function can detect order at degree two. Every globally nonnegative integer function of degree at most three is blind to swaps. Degree four attains the distinction.

[Formal source and derivation](../sources/worktree/condition-audit-1220/Result.md)

## Dynamics, causal reconstruction and information

| ID | Discovery |
|---|---|
| **RX28** | A graph update preserves the entire automorphism group while collapsing 504 possible pasts to 180, then 144, then 135 present graphs. |
| **RX29** | Exactly two nonlinear products suffice to reduce the one-step recovery tag from six affine bits to five general bits. |
| **RX30** | A five-bit predictor supports exact update and question-bank costs of 2, 5, 22 and 26 nonlinear products across the specified access models. |
| **RX31** | Six binary measurements embed the 48 physical sites into a six-bit cube with one affine four-plane removed. |
| **RX32** | Feedback timing changes the exact law-identification cost between six, seven and nine contacts. |
| **RX33** | The largest Cartesian box in a transitive uniform support determines its Wyner common information. |
| **RX34** | Two observation systems on the same 48-site orbit with identical joint cardinality require zero and four bits of shared information respectively. |
| **RX35** | A restricted alternating-form rank determines the exact number of indispensable Boolean core coordinates. |
| **RX36** | Five individually inexpensive tests can require all 32 available coordinates. Exactly 2,400 five-element subsets attain this extreme in the specified family. |

The RX33 formula is particularly useful.

For a finite uniform support \(\Omega\) admitting a transitive coordinatewise relabeling action, let \(b\) be the cardinality of its largest contained Cartesian box.

Then

\[
\boxed{C_W(Y)=\log|\Omega|-\log b.}
\]

The proof uses the support restriction imposed by conditional independence and an attaining construction from uniformly translated maximal boxes.

[Original proof and the 48-site applications](../sources/worktree/grand-synthesis-1218-d/IndexTheorem.md)

---

# What changes my publication assessment

I would now elevate three additional research packages into the first group for serious publication review.

1. **The 28-parent recovery and failure classification.** The exact separation of inference, production, fault tolerance and state identification is unusually well developed. Multiple independent finite checks now support it.
2. **GHZ orientation, retention and reuse.** This combines sharp quantum inequalities with different emergent geometries under different measurement permissions.
3. **Full return and the emergence of complementary planes.** This is among the strongest located mathematical connections to the original foundational ambition of Obelisk.

The latest pass also recovered all **273 blueprint statements**, including one that a missing LaTeX closing marker had caused the initial parser to merge with its predecessor. I separated those entries in the register and left the frozen source untouched.

The expanded register passed its reader tests, source-path checks and blueprint coverage checks. All four independent calculation programs reproduced their saved outputs.

**The remaining uncertainty concerns exhaustiveness and priority.** The 8,946 records include overlapping formulations, established background, supporting lemmas and historical conversations. The search has not established that every inaccessible or image-only source has been recovered, nor that every candidate is unprecedented in the worldwide literature.

[Open the expanded Obelisk register](../obelisk-results-20261220/index.html)

---

<a id="entry-21"></a>

## Progress · 2026-12-20T14:12:30.435Z

I’ll check the publication claims against the project’s own prior-art searches and referee reports. The main question now is which results have a specific case for novelty, which reuse known mathematics, and which need a narrower statement.

---

<a id="entry-22"></a>

## Progress · 2026-12-20T14:14:18.491Z

I found a substantial gap in the earlier register. The v3 theory index has 139 documents, including 76 labeled as proved theorems. They include a sharp threshold at \(2\sqrt2\) and a computer-assisted equality between the three- and four-mode optima at diameter three. I’ll reconcile those documents with their audits and distinguish the main results from supporting steps.

---

<a id="entry-23"></a>

## Progress · 2026-12-20T14:17:52.662Z

I recovered the original 95 conjecture files. Three entries are marked open in their own files but listed as adopted in the later position document. I’ll show both statuses. I also independently checked the arithmetic of the three-mode optimum to a bracket of width \(10^{-15}\). The four-mode equality has a separate archived audit.

---

<a id="entry-24"></a>

## Progress · 2026-12-20T14:21:44.936Z

I’m adding the original conjectures, the surface and interface results, and the v3 and v5 indexes to the same searchable reader. I’ll keep each source’s status and date visible so an early conjecture, a later proof, and a correction can be traced separately.

---

<a id="entry-25"></a>

## Progress · 2026-12-20T14:23:29.956Z

All 336 entries in the v5 Wall now resolve to their Lean source lines. I also found that seven of the 14 claims in the December 10 priority list were later classified as connections between known results. I’ll show that change alongside the original labels.

---

<a id="entry-26"></a>

## Progress · 2026-12-20T14:25:04.491Z

The expanded reader passed its search, filter, and link checks. It now holds 10,144 records across 1,071 cited paths. Those counts include multiple versions, reviews, and session excerpts. I’m writing the shorter reading guide around the claims that survive those comparisons.

---

<a id="entry-27"></a>

## Progress · 2026-12-20T14:27:23.891Z

I found the October research export behind several early pointer records. It includes five testable hypotheses and two rounds of proposals with critiques. I’ll pair each proposal with its critique and preserve the authors’ draft status.

---

<a id="entry-28"></a>

## Progress · 2026-12-20T14:29:56.236Z

The October material brings the register to 10,167 records. I’ve separated the original statements, v3 results, and December novelty comparisons into reading guides. I’m checking the counts and looking for the remaining eight source documents cited by early pointer files.

---

<a id="entry-29"></a>

## Progress · 2026-12-20T14:33:25.418Z

I recovered the three original Kant-session questions and found metadata or discussion for two more early files. Three entries still have only their original pointers. The publication guide now groups 57 records into 16 topics, with the assumptions and corrections that matter for each.

---

<a id="entry-30"></a>

## Progress · 2026-12-20T14:36:12.450Z

I found the October 15 ledger under an extensionless archive name. It records what happened to the last two handoffs and points to the integrated research document. I’ll link that evidence and flag the two original handoff files I couldn’t recover directly.

---

<a id="entry-31"></a>

## Answer · 2026-12-20T14:38:03.235Z

I found substantially more than dozens. I consolidated the Obelisk research across the local disk, historical repositories, worktrees, archived sessions, manuscript packages and mounted backups into a searchable research register.

**[Open the complete Obelisk research register](../obelisk-results-20261220/index.html)**

**[Read the publication guide](../obelisk-results-20261220/Guide.md)** · [151 selected results](../obelisk-results-20261220/Results.md) · [Download the complete register as CSV](../obelisk-results-20261220/register.csv)

## What I recovered

| Collection | Count |
|---|---:|
| Total indexed research records | **10,225** |
| Selected results, manuscripts, hypotheses and corrections | **151** |
| Publication-review shortlist | **57** |
| Developed manuscripts and companion paper packages | **18** |
| Historical novelty and candidate designations | **162** |
| Original numbered Obelisk conjectures | **95** |
| v3 theory documents | **139** |
| v3 documents classified as proved theorems | **76** |
| v5 Wall formal theorem declarations | **336** |
| v7 mathematical blueprint statements | **273** |
| Recovered session excerpts | **4,024** |
| Distinct cited source and companion paths checked | **1,119** |

These collections overlap. A single mathematical discovery may appear in a conjecture, a written proof, a Lean development, a manuscript, a referee report and multiple research sessions.

## The strongest publication candidates

I would begin with these sixteen mathematical programs. Each has identifiable statements, supporting research and a concrete question against which its novelty can be evaluated.

| # | Research program | Principal result |
|---|---|---|
| 1 | **Wyner common information of noisy parity** | Exact evaluation for the specified noisy parity distribution, including the transition between two optimizing regimes for \(n\ge3\). |
| 2 | **Quantum representation dimension** | A family separating minimum realization dimensions of \(64^k\) and \(128^k\), giving an exponentially growing resource gap. |
| 3 | **Six-reading reconstruction** | Six quadratic readings recover four real coordinates up to global sign, with sharp stability constants 3 and 6. |
| 4 | **Quantum acquisition overhead** | Exact transition at \(2\sqrt2\), distinct sharp asymptotic coefficients, and certified three- and four-mode optimization results. |
| 5 | **Recovery of missing operators** | Seven independent signs, nine reusable generating operators and eleven factors for recovery with a hidden rule. Three different operational minima. |
| 6 | **Delayed anticommutation** | A first anticommuting time translate at lag \(n\) forces a matrix algebra of size \(2^n\) under the stated commutation assumptions. |
| 7 | **Adaptive noisy diagnosis** | A redundant XOR question first improves the three-bit whole-state minimax decision at exactly six readings. |
| 8 | **Classical memory and Hadamard matrices** | Full-contrast realization with \(n+1\) states is equivalent to a Hadamard matrix of order \(n+1\). Nine dualities require eleven states. |
| 9 | **Parity switching** | Classification of successive maximizing parity records, with different even and odd asymptotic constants. |
| 10 | **Predictive closure rigidity** | Exact autonomous observation forces common affine slopes under the richness assumptions. Unequal relaxation rates impose a sum-of-ranks memory requirement. |
| 11 | **Reversible prediction and execution** | Irreversible copying can destroy reversible distinguishability. Guarded execution can require quadratically many bits of memory. |
| 12 | **Constrained sensing and interaction order** | Fold rigidity, finite-precision sensing obstructions and sharp pair-versus-triple separation of order \(\Theta(ca/K)\). |
| 13 | **GHZ communication and measurement reuse** | Minimum communication graphs characterized by two inward stars, alongside quantitative costs of preserving earlier measurements. |
| 14 | **Return geometry and orientation** | Sharp bounds on unanimous singular outputs and structural conditions for full return. |
| 15 | **Angular, temporal and relational measurement** | Odd-harmonic observability, exponential adaptive query separation and coupling signs recovered through time-dependent measurements. |
| 16 | **Clifford inequalities, circuit complexity and recovery horizons** | Sharp restricted contraction results, a fourteen-AND construction for four-cycle parity, and an eighteen-write recovery threshold. |

The [publication guide](../obelisk-results-20261220/Guide.md) links each program directly to its underlying evidence and qualifications.

## Several results deserve particular attention

### I. The acquisition theorem family

This was one of the most consequential recoveries from the earlier research.

For the calibrated Gaussian acquisition problem, with normalized spectral diameter \(\eta\), the contrast-only and full-pair overheads share the exact worst-case law

\[
F(\eta)=1+\eta^2
\]

precisely over

\[
0\leq\eta\leq2\sqrt2.
\]

Immediately above that transition, writing \(\delta=\eta^2-8\), the two objectives separate.

\[
F_q(\eta)=1+\eta^2+\frac{\delta^2}{384}+o(\delta^2)
\]

\[
F_{\mathrm{pair}}(\eta)=1+\eta^2+
\frac{\delta^2}{784}+o(\delta^2).
\]

At diameter three, the archived result establishes

\[
F_4(3)=F_3(3)
\]

with

\[
10.001174053854020
<
F_3(3)
<
10.001174053854021.
\]

**I independently checked the arithmetic of the three-mode enclosure**, using exact rational calculations and a separate polynomial subdivision method. The four-mode equality has an archived mathematical audit whose closing argument depends on earlier certificates.

[Full acquisition argument and proof reconstruction](../obelisk-results-20261220/Acquisition.md) · [Independent checker](../obelisk-results-20261220/gap_check.py) · [Verification output](../obelisk-results-20261220/gap-check.txt)

### II. Seven, nine and eleven

The 28-operator research establishes an especially interesting separation between knowing a relation, generating an operator and recovering a hidden system.

- **Seven** independent sign readings determine a coherent calibration.
- **Nine** surviving operators are necessary for exact reusable production in the specified construction.
- **Eleven** factors are necessary and sufficient for the specified fixed recovery word when the underlying rule is hidden.

At twelve losses, the research identifies three distinct failure mechanisms.

This is a coherent mathematical paper in its own right. I reconstructed the argument across the studies and independently checked the relevant finite enumeration.

[Read the complete 28-operator argument](../obelisk-results-20261220/Return.md)

### III. Six readings recover four coordinates

For two real configurations \(v,w\), let

\[
D=\|v-w\|^2\|v+w\|^2.
\]

For the specified weighted differences \(S\) of the six measurements, the result is

\[
\boxed{3D\leq S\leq6D.}
\]

Both constants are sharp. Equal readings force \(v=\pm w\).

I independently checked the quartic identities and both equality examples. This is among the shortest, cleanest results to prepare for external mathematical review.

[Proof summary and evidence](../obelisk-results-20261220/Results.md) · [Independent verification](../obelisk-results-20261220/independent.py)

### IV. The price of prediction

The early Obelisk research contains a substantial mathematical development connecting the original surface construction to predictive sufficiency.

Among its findings:

- Exact characterization of the invisible subspaces of two different landing operators.
- An intersection of those subspaces of dimension \((n-1)(n-2)/2\).
- A constrained relative-entropy projection identity for the out-and-back reconstruction.
- A rigidity theorem governing which nonlinear cell laws admit exact closure.
- A minimum predictive dimension determined by the sum of the ranks of distinct relaxation-rate groups.
- Interface depth lower bounds.
- Finite-accuracy prediction bounds that can remain independent of the grid size under fixed rate and horizon assumptions.

These results give considerable mathematical substance to the original question of when a surface record contains enough information to determine what follows.

[Read the integrated early theory](../obelisk-results-20261220/Heritage.md)

## The original conjectures and hypotheses

I recovered all **95 original numbered conjecture files**, including their recorded assumptions, proof qualifications and known-law discussions where available.

| Original classification | Count |
|---|---:|
| Marked proved | 52 |
| Marked open | 43 |
| Subsequently listed under adopted results | 55 |

Three entries — C-089, C-091 and C-095 — remain marked open in their individual files while appearing in the later adopted-results document. Both statuses are preserved.

I also recovered the five October hypotheses, the two rounds of sixteen proposed mathematical dossiers and their critiques, seventeen early proof families, ten reconciled conjecture sections and thirty-one original model clauses.

The historical development is available in three separate reading editions.

- **[Original statements, conjectures, hypotheses and critiques](../obelisk-results-20261220/Origins.md)**
- **[All 139 v3 theory documents and their recorded limitations](../obelisk-results-20261220/Third.md)**
- **[All 273 v7 mathematical blueprint statements](../obelisk-results-20261220/Blueprint.md)**

## What is actually novel?

I preserved the project's historical novelty judgments and reconciled them with later reviews.

The December 10 literature ledger identified fourteen particularly promising candidates. Seven subsequently retained a `NEW` chapter designation, while seven were classified as `JOIN`, meaning their potential contribution lies in connecting previously established mathematics.

I also recovered nine additional archived prior-art searches and three refinements of the reciprocal-return theory.

**[Read the novelty and priority reconciliation](../obelisk-results-20261220/Priority.md)** · [Inspect all 162 historical candidate designations](../obelisk-results-20261220/Candidates.md)

Important corrections survived the recovery as well.

- The nine-mode entropy certificate fails its corrected exponent check on 233 of 283 saved multiplier lists.
- The directed four-cycle parity construction now has an upper bound of fourteen AND gates. The exact minimum remains unresolved.
- The oriented-triangle recovery horizon is eighteen writes, superseding earlier upper bounds of twenty.
- Several earlier claims have known mathematical antecedents or depend on additional physical assumptions.

## Coverage and confidence

The search included over 1,700 Codex session streams, 1,641 Claude project streams, compressed archives, historical Git material, research worktrees, manuscript directories and mounted backup collections. I checked the registered source locations and display fields and performed independent mathematical checks on selected results.

The entire deliverable is contained in **[obelisk-results-20261220](../obelisk-results-20261220/README.md)**. All frozen research trees were preserved.

[Evidence and verification](../obelisk-results-20261220/Evidence.md) · [Detailed search coverage](../obelisk-results-20261220/Coverage.md) · [Source manifest](../obelisk-results-20261220/sources.csv)

Two original October handoff members remain unrecovered directly, although their archive dispositions and integrated research were located. Some backup material and conversations received screening rather than full close reading. I cannot guarantee that every inaccessible or unindexed artifact has been exhausted, or that every candidate will survive independent peer review and a comprehensive external priority search.

**My assessment is that Obelisk already contains a substantial mathematical publication program.** The most compelling immediate papers are noisy-parity common information, quantum representation dimension, six-reading reconstruction, acquisition overhead, delayed anticommutation, and the separation between sign inference and operator production.

Those six alone warrant serious independent mathematical review.

*Research run completed in approximately 1 hour 17 minutes, using 737,335 tokens.*

---

<a id="entry-32"></a>

## User · 2026-12-20T17:39:01.875Z

DEEPER SEARCH. ENSURE NOT ONE SINGLE POTENTIAL PAPER OR WRITTEN ONE IS LEFT UNRECOGNIZED OR UNACKNOWLEDGED. WHOLE COMPUTER AND INDEED BEYOND IF NEEDED. 3 SOL 6.2 SUBAGENTS MAXIMAL BREADTH AND DEPTH SURFACE EVERYTHING GO

---

<a id="entry-33"></a>

## Progress · 2026-12-20T17:39:05.571Z

I’ll use three parallel searches and compare their findings against the existing register. I’ll also check which agent models are available and whether any connected archives can fill the remaining gaps.

---

<a id="entry-34"></a>

## Progress · 2026-12-20T17:40:40.555Z

All three GPT‑6.2 Sol agents are running at ultra reasoning effort. I found 13 Obelisk-named GitHub repositories and a matching GitLab v3 project. I’m checking those alongside deleted branches, Git bundles, and studies created since the first register.

---

<a id="entry-35"></a>

## Progress · 2026-12-20T17:41:03.269Z

GitHub code search returned only three TeX paths, including a holonomy manuscript. The connector doesn’t offer a recursive GitHub tree listing, so I’ll use the read-only GitHub CLI for that check and compare file hashes with local copies.

---

<a id="entry-36"></a>

## Progress · 2026-12-20T17:44:56.767Z

The first register missed a 17-paper *Exchange and Reconstruction* collection, a September conjecture and proof inside a nested backup, and four November reports preserved in a local ChatGPT project. I’m checking which are distinct works, earlier versions, or additional evidence for results already listed.

---

<a id="entry-37"></a>

## Progress · 2026-12-20T17:48:21.946Z

I found an open GitHub pull request that changes the paper count. It splits two combined preprints into four articles and moves a sign-action calculation into a separate note. I’ll show the local and proposed versions side by side, including the claims the authors still call conjectures.

---

<a id="entry-38"></a>

## Progress · 2026-12-20T17:52:49.196Z

A December 19 note appears to close the six-mode fermionic entropy problem that an earlier draft left open. I’m checking its exact certificate independently and keeping the written argument that extends it to all fixed-parity states separate from the arithmetic check.

---

<a id="entry-39"></a>

## Progress · 2026-12-20T17:54:36.715Z

The six-mode check passed. I reconstructed all 78 polynomial terms, verified 60 positive principal minors across eight certificate blocks, and recovered \(23/128\) for both proposed optimizers. I also found separate evidence for the observability cases \(n=11,12\), beyond the frozen repository’s \(n=2\) through \(10\).

---

<a id="entry-40"></a>

## Progress · 2026-12-20T17:57:01.870Z

I’m linking the recovered drafts to earlier versions and later corrections. That matters for the paper count. The journal rewrite splits two combined preprints into four articles, and several archive copies preserve the same work under different titles.

---

<a id="entry-41"></a>

## Progress · 2026-12-20T17:58:29.663Z

The follow-up scan finished across 293,354 eligible document paths. It surfaced more material outside the main repositories, including a two-witness theorem for conic redundancy, a classification of joint records as signed stars, and a paper on when context-dependent memory choices pay off. I’ll include those with their assumptions and source locations.

---

<a id="entry-42"></a>

## Progress · 2026-12-20T17:59:54.412Z

The catalogue now has 269 source-linked entries. I verified that every local primary source and companion opens at its recorded path. I’m keeping the broader automated results searchable in separate sections so a proof draft, a historical correction, and a theorem heading don’t all count as papers.

---

<a id="entry-43"></a>

## Progress · 2026-12-20T18:02:22.211Z

All 159 manuscript files still match their recorded hashes. I also tested every catalogue permalink, the search filters, and pagination. Two October references remain unresolved, so their entries point to the surviving evidence and identify exactly which originals are missing.

---

<a id="entry-44"></a>

## Answer · 2026-12-20T18:06:28.646Z

# Obelisk — the expanded research library

**The previous inventory substantially understated how much has already been written.** It identified 18 packaged manuscripts. The deeper search has now identified **159 written research works and substantial editions**, alongside additional manuscripts on unpublished branches, recovered proofs, independent research notes, proposed papers and unresolved conjectures.

I ran the three requested GPT-6.2 Sol subagents at maximum reasoning depth, independently covering manuscripts, conversation histories and archives. I conducted the cross-repository search, additional discovery, mathematical checks and reconciliation.

## Open the complete collection

### [Search the entire Obelisk research library](../obelisk-paper-discovery-20261220/index.html)

The searchable reader contains **269 individually catalogued entries and 43,114 additional searchable evidence records**.

| Collection | Entries |
|---|---:|
| [Written manuscripts and substantial editions](../obelisk-paper-discovery-20261220/manuscripts/report.md) | 159 |
| [Additional GitHub manuscript editions](../obelisk-paper-discovery-20261220/branch-papers.json) | 13 |
| Additional mathematical results and paper candidates | 37 |
| [Recovered conversation research](../obelisk-paper-discovery-20261220/sessions/report.md) | 29 |
| [Historical and archival research](../obelisk-paper-discovery-20261220/archives/report.md) | 31 |
| **Total catalogued entries** | **269** |

Every entry includes its mathematical statement or abstract, evidence status, scope, and source location.

- **[Read all 269 entries consecutively](../sources/worktree/obelisk-paper-discovery-20261220/Catalogue.md)**
- **[Downloadable master CSV](../obelisk-paper-discovery-20261220/Papers.csv)**
- **[Mathematical findings and reconciled revisions](../obelisk-paper-discovery-20261220/Reconciliation.md)**
- [Source locations and SHA-256 checksums](../obelisk-paper-discovery-20261220/Locations.csv)
- [Complete search coverage and remaining gaps](../obelisk-paper-discovery-20261220/Coverage.md)

The 269 entries include overlapping research, distinct editions, collections and their constituent papers. Their inclusion acknowledges the work without artificially inflating the number of independent discoveries.

---

# The most consequential discoveries

## 1. The six-mode fermionic magic problem has a subsequent global proof

This materially changes the previous assessment.

The earlier research dossier described the twelve-Majorana result as proved only on a restricted five-term family. I found a subsequent December 19 manuscript supplying the missing global reduction.

**[Six modes: global fermionic magic optimum and the equality orbit](../sources/local/Downloads/Obelisk-Von-19Dec/N12-global.md)**

For normalized pure states of six complex fermionic modes with either fixed parity, the manuscript establishes

\[
\boxed{\min \nu_2=\frac{23}{128}}
\]

and consequently

\[
\boxed{\max M_2=\ln\frac{128}{23}}.
\]

It also identifies a single optimizing Spin(12) orbit within each parity, up to global phase.

I independently reconstructed and checked the finite polynomial calculation.

| Independent verification | Result |
|---|---|
| Laurent polynomial terms | 78 |
| Rational Gram certificate blocks | 8 |
| Positive leading principal minors | 60/60 |
| Polynomial coefficient identity | Exact match |
| Balanced cat optimizer | \(23/128\) |
| Four-word code optimizer | \(23/128\) |

[Independent checker](../obelisk-paper-discovery-20261220/six_modes.py) · [Verification receipt](../sources/worktree/obelisk-paper-discovery-20261220/six-mode-check.txt)

The normal-form argument and equality classification remain written mathematical proofs. I independently verified the certificate arithmetic.

**This deserves elevation in the publication portfolio.**

## 2. An additional quantum information paper was sitting beside it

**[When a discarded subsystem stops being free purification](../sources/local/Downloads/Obelisk-Von-19Dec/Side-channels.md)**

The manuscript derives the proposed exact channel law

\[
\boxed{R(N\otimes F)=
\max\{0,R(N)-\log_2m\}}
\]

for the specified projective measure-and-prepare side channels.

The interesting result is that the relevant purification resource is controlled by the smallest sector dimension among the **extreme points of the side-output convex hull**.

Interior output sectors can have smaller dimensions without determining the asymptotic cost.

This is a separately identifiable research paper with a written derivation.

## 3. Two additional observability cases already exist outside the frozen repository

The frozen record established the unconditional finite cases through \(n=10\).

I found the subsequent standalone certificates for both additional sizes.

| Size | Evidence |
|---|---|
| \(n=11\) | [KrylovPBHCertEleven.lean](../sources/local/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/KrylovPBHCertEleven.lean) |
| \(n=12\) | [KrylovPBHCertTwelve.lean](../sources/supplement/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/KrylovPBHCertTwelve.lean.gz) |

Both source hashes match their manifests. The accompanying [verification record](../sources/local/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/LANDING.md) reports successful standalone compilation.

The recovered evidence therefore extends the documented finite range through **\(n=12\)**. The general theorem remains conditional.

I also recovered the proposed averaged-faces counterexample at \(n=3\). Its smallest singular value is reported around \(1.2\times10^{-299}\). Exact algebraic rank loss remains unfinished, so I have preserved its numerical status.

## 4. There is an expanded journal manuscript collection on a nondefault GitHub branch

I found the [journal rewrite pull request](https://github.com/WILLxORxBILLY/obelisk-v7-ship/pull/1), which was open when inspected.

Its [manuscript tree](https://github.com/WILLxORxBILLY/obelisk-v7-ship/tree/df21893be803d4764f451caca28ea35aa1da62d9/papers) contains **eleven article sources, a conference edition and a companion mathematical note**.

Two formerly combined preprints have been separated into four independent articles.

| Article | Principal result |
|---|---|
| The \(2d+1\) Confinement Horizon of the Alternating Hexagon | Sharp horizon attained in every site dimension \(d\geq1\). |
| Carrier-Algebra Undercut and Fusion-Index Locking | Exact memory reduction from one bit to \(h_2(1/4)\), alongside a contrasting index-locked task. |
| Operator Value, Vector Value, and the Doubled Cube | Vector value remains at least \(1/\sqrt{29}\) while the operator bound vanishes with dimension. |
| A Stabilizer Ceiling for Publicly Recorded Qubits | An exact stabilizer ceiling beaten by an explicit nonflat instrument under identical public statistics. |

The publication inventory needs to preserve these separately.

## 5. Seventeen complete papers were embedded in a larger collection

The recovered **Exchange and reconstruction** collection contains seventeen standalone research papers, catalogued individually as MS022–MS038.

They cover charge, binary comparison structure, recovery, exchange, measurement, copying, composition, interaction order and subdivision.

I also located the independent archived sources for all seventeen.

[Alternate TeX source locations and hashes](../obelisk-paper-discovery-20261220/archives/exchange-alternate-sources.csv)

## 6. The original September and October research survives

The external archive search recovered the historical development considerably further back than the recent quantum manuscripts.

Among the recovered works are:

- The September 20 **Obelisk conjecture**.
- Its accompanying **eleven-theorem mathematical manuscript**.
- The September–October three-layer manuscript.
- The September 23 reproof and October 7 phase-two manuscript.
- The October 10 synthesis concerning changing feasibility floors.
- The October 19 shadow and density gap results.
- The late-October admissible-cell geometry and motion results.
- The measurement and identifiability research involving shared errors, calibration and target selection.

Twenty-eight original Seagate research objects were recovered and verified against their recorded byte counts and SHA-256 hashes.

[Read the recovered research files](../obelisk-paper-discovery-20261220/archives/recovered-seagate) · [Recovery manifest](../obelisk-paper-discovery-20261220/archives/seagate-recoveries.csv)

---

# Additional paper candidates deserving independent recognition

These are particularly important because several exist primarily as studies, proofs or session-derived research documents.

| Research result | Principal contribution |
|---|---|
| Acquisition from empty windows | Exact worst-case setting counts of \(n(n+3)/2\) with loops and \(n(n+1)/2\) without loops. |
| Recovery with one control direction missing | At dimension \(n-1\), exact recovery precisely when the missing normal has full support, under the specified model. |
| Critical differences of finite posets | Differences of ideals are exactly order-convex subsets. Every binary difference occurs iff there is no three-element chain. |
| Entropy of future permissions | A closed-form Shannon entropy identity for independently generated downward closures. |
| Signed rewrite ambiguity | A family of \(2^r\) signed actions sharing an unsigned endpoint and firing parity. |
| Eleven-site recovery | A 123-cut obstruction certificate and a sixteen-coset necessary condition. |
| Affine versus nonlinear completion | Exact optimum separation of 128 versus 64 under four mandatory rows. |
| Protected shared anchors | Moving a recoverable anchor under \(t\) substitutions requires at least \(2t+1\) observable differences. |
| Indispensable handoffs | Perfect transmission and indispensable links can coexist with zero mixed response. |
| The Paley direction bit | Five vertices under the original law and seventeen under full automorphism covariance. |
| The boundary theorem | Every grouping succeeds exactly when all prefix checksums are distinct. |
| Operational reconstruction | A binary operational ball derived under explicit spectral and reciprocity assumptions. |
| Adaptive identification | Three adaptive versus four fixed settings for distinguishing 56 oriented turns. |
| Operational closure | Finite stabilization and an exact equivalence criterion for all allowed future observation sequences. |
| Conic redundancy | A redundant target admitting a certificate involving at most two retained normals. |
| The internal observer | Complete nonzero joint records classified as signed spanning stars, giving \(1+n2^{n-1}\) records including zero. |
| Entropy-binding portfolios | Exact conditions under which context-dependent binding improves on every fixed choice. |
| Rotating polarity and the staircase theorem | \(\log_2N\) adaptive half-circle questions versus at least \(N/2\) fixed orientations. |
| Three-frame cancellation | An arbitrary-word cancellation identity with eight terminal readings and 81 optimal measurement panels. |
| Shadow versus density | Unbounded gap ratios in both directions at fixed bandwidth. |
| Full-pair ceiling | A sharp universal additive constant of two in the stated measurement bound. |
| Unknown-pattern acquisition | A paired-history protocol locating a single support with at most \(k\lceil\log_2N\rceil\) ideal group questions. |

Every one of these has a source-linked entry in the [master catalogue](../sources/worktree/obelisk-paper-discovery-20261220/Catalogue.md).

---

# How deep the search went

| Search surface | Coverage |
|---|---:|
| Eligible document paths in completed computer-wide pass | 293,354 |
| Directories traversed in that pass | 255,190 |
| TeX source paths independently screened | 3,890 |
| Targeted PDFs examined | 332 |
| Research-related local path matches | 181,568 |
| Distinct indexed research text hashes | 14,140 |
| Automatically extracted named claims and headings | 10,475 |
| Study locations | 983 |
| Codex streams screened | 1,711 |
| Compressed Codex segments included | 468 |
| Claude Code streams screened | 1,641 |
| Archive-container decisions | 4,354 |
| Mini-Dump manifest file records | 1,858,382 |
| Archive member entries screened | Approximately 1.88 million |
| Local Git object path records | 47,591 |
| GitHub repository trees | 19 |
| GitHub branch references | 450 |
| Selected branch records examined | 217 |
| GitHub issues and pull requests indexed | 136 |
| Additional GitLab repository | Obelisk v3 |
| Formal declarations extracted | 4,347 |

These counts overlap. They describe the breadth of the search.

The wider evidence register is available separately for unrestricted inspection.

- [14,140 indexed research texts](../obelisk-paper-discovery-20261220/works.csv)
- [10,475 named mathematical claims and headings](../obelisk-paper-discovery-20261220/named.csv)
- [983 study locations](../obelisk-paper-discovery-20261220/study-folders.csv)
- [4,347 formal declarations](../obelisk-paper-discovery-20261220/formal-declarations.csv)
- [Remote repository research leads](../obelisk-paper-discovery-20261220/leads.csv)
- [Previous 10,225-entry research register](../obelisk-results-20261220/index.html)

# What I cannot honestly certify

I cannot certify that literally no potential paper remains undiscovered.

Two historical references remain specifically unresolved.

- **C-017** — the October 13 reconciliation packet's original `OPEN-ITEMS.md`.
- **C-021** — the corresponding earlier handoff's `REMAINING-SCOPE.md` and `REMAINING-SCOPE.json`.

Both are acknowledged in the catalogue with their surviving corroborating evidence.

There were also deferred large archive streams, inaccessible or incomplete Git histories, corrupt containers, bounded conversation screening, and binary documents without general OCR. I documented these gaps individually. I have not performed a literature-wide novelty audit or independently verified every mathematical proof.

**All 159 manuscript primary hashes have been checked, all 424 local catalogue references have been verified, and all 269 catalogue permalinks have passed the reader tests.** The frozen repositories remain untouched.

My assessment is that the most important change here is the scale and diversity of the existing research portfolio. Obelisk already contains substantial independent bodies of work in quantum information, fermionic analysis, finite geometry, operational reconstruction, measurement theory, dynamical observability, mathematical foundations and the original theory of progress.

The collection now gives those bodies of work individual recognition, including the papers that were previously buried inside larger studies.

**[Open the expanded Obelisk research library](../obelisk-paper-discovery-20261220/index.html)**

<oai-mem-citation>
<citation_entries>
MEMORY.md:1-3|note=[located session reconstruction and evidence boundaries]
MEMORY.md:943-955|note=[identified the earlier cross session research comparison]
rollout_summaries/2026-12-18T18-03-34-0rf5-obelisk_grand_synthesis_session_derivation_book.md:1-8|note=[located the derivation book and its source thread]
rollout_summaries/2026-12-13T20-39-35-o6oP-obelisk_prior_art_cross_session_foundational_synthesis.md:1-4|note=[confirmed the cross session review identifier]
</citation_entries>
<rollout_ids>
01a28a52-d815-7833-9d40-0b5d77c96193
01a27121-e1d3-7c90-bca8-7a13e392a77b
</rollout_ids>
</oai-mem-citation>
