# Generalizations and unification

[All threads](README.md) · [Parent discussion](Portfolio.md)

01a295ee-338b-7250-9a31-c01c37232854

### Related branches

[Reversible rate](branches/ratecheck.md) · [Noisy sums](branches/ternarycheck.md) · [Classical memory](branches/classicalcheck.md)


<a id="entry-1"></a>

## User · 2026-12-21T00:10:55.026Z

NOW ASSESS THE WHOLE PICTURE AND FIND THE HUGE OPPORTUNITIES FOR UNIFICATION AND GENERALIZATION WHERE WE CAN PULL OFF FOUNDATIONAL REDUCTIONS THAT RENDER OUR NOVEL BREAKTHROUGHS MORE BROAD AND CONSEQUENTIAL FOR OBELISK AND GLOBAL SCIENCE

---

<a id="entry-2"></a>

## Progress · 2026-12-21T00:11:02.322Z

I’ll look for places where one theorem could replace several separate arguments, then test the strongest candidates against the source proofs and external literature. I’ll distinguish what I can prove here from what would still need a new idea.

---

<a id="entry-3"></a>

## Progress · 2026-12-21T00:13:55.524Z

I found a promising link between reversible memory and quantum information. If a device must answer questions about the latest command after any prefix, its memory cost can grow even when the answer is a single bit. I’m checking whether that growth rate is exactly a channel capacity, and where the answer changes if you demand zero error.

---

<a id="entry-4"></a>

## Progress · 2026-12-21T00:14:05.069Z

I’m using the math proof-audit and literature-check skills to stress-test the proposed theorem. The main risk is that a construction might quietly use extra randomness, discard an old register, or assume it knows future commands. Each of those would change the problem.

---

<a id="entry-5"></a>

## Progress · 2026-12-21T00:17:15.024Z

Two results survived the first attack. For a device that reversibly updates its memory, the cost of reproducing the latest quantum state with vanishing error equals a Holevo capacity. For a reader who later chooses which pair to distinguish, the exact cost instead leads to graph coloring and quantum subspaces. I’m writing the proofs and counterexamples into a phone-readable report using the PDF skill.

---

<a id="entry-6"></a>

## Progress · 2026-12-21T00:22:19.490Z

The noisy-parity argument now extends to positive correlations over every finite abelian group. The proof gives a concrete prediction for three-symbol pairs, where the optimizer changes at \(t=1/4\). I’m checking whether the same formula survives when the group operation depends on order.

---

<a id="entry-7"></a>

## Progress · 2026-12-21T00:24:31.295Z

The group calculation works without commutativity. The proof replaces scalar Fourier coefficients with singular values of permutation matrices. I also found a direct link to B03a. Its logical permutations force a quantitative memory lower bound even with small readout errors. That bound concerns simulator dimension, so the physical code-length converse remains open.

---

<a id="entry-8"></a>

## Progress · 2026-12-21T00:26:24.948Z

The strongest connection appeared when I combined the two proofs. In the three-bit example, a generator that minimizes Wyner common information can require about 1.86 bits of reversible memory growth per update, even as the correlation tends to zero. A different generator for the same distribution drives that rate toward zero. I’m putting the precise assumptions and the proof of this separation at the front of the report.

---

<a id="entry-9"></a>

## Progress · 2026-12-21T00:30:26.927Z

The 76-page report is assembled. I checked the group construction on all 216 triples for both the cyclic group of order six and the noncommutative permutation group on three symbols. All ten numerical inequalities used in the proof passed rational interval checks. The report separates those checks from the general arguments and identifies the claims that still need outside review.

---

<a id="entry-10"></a>

## Answer · 2026-12-21T00:33:46.987Z

# Obelisk — The foundational reductions

**The biggest opportunity I found is a mathematical theory of the cost of preserving future capabilities.**

After reconsidering all 64 ranked programs, I would change the research strategy substantially. Several results that previously appeared to be independent discoveries in information theory, quantum memory, combinatorics and reversible computing can now be connected by actual mathematical reductions.

I developed those reductions, worked through their proofs, attacked their assumptions and obtained several additional candidate theorems.

The most consequential finding is that **the representation that minimizes the information needed to generate a phenomenon can be arbitrarily worse, in relative terms, than another representation of the same phenomenon when both must support reversible execution.**

That gives Obelisk a substantially stronger mathematical thesis.

## The complete new research report

**76 pages of mathematical derivations, generalizations, counterexamples, verification and publication strategy.** Formatted for iPhone, with tappable chapters.

[Obelisk-Reductions.pdf](../obelisk-reductions-20261220/output/pdf/Obelisk-Reductions.pdf)

| Chapter | PDF page |
|---|---:|
| The separation between optimal generation and optimal execution | 2 |
| The reversible quantum capacity theorem | 10 |
| General theory of permitted future questions | 21 |
| Exact combinatorial and quantum memory costs | 27 |
| Sharp quantum dynamics and robust memory growth | 36 |
| Generalized Wyner common information | 46 |
| Extension to arbitrary finite groups | 60 |
| Unification of all 64 research programs | 65 |
| Verification and external antecedents | 72 |

These are newly developed written mathematical arguments. They deserve serious independent scrutiny before being represented as established external breakthroughs. I have distinguished them from the earlier formalized results throughout the report.

---

# 1. The opportunity matrix

I would now organize the portfolio around the following research opportunities.

The scores below are my **prospective valuations of the unified results**, conditional on the arguments surviving external mathematical and priority review. They are separate from the original publication matrix.

| Rank | Unified research opportunity | Novelty | Hardness | Global importance | Obelisk importance |
|---:|---|---:|---:|---:|---:|
| **1** | Optimal generation versus reversible execution | **10** | 9 | **10** | **10** |
| **2** | Reversible memory equals quantum information capacity | 9 | **9** | **10** | **10** |
| **3** | Wyner common information over arbitrary finite groups | **9** | **9** | 9 | 8 |
| **4** | Universal growth rate of reversible sharp quantum memory | 9 | 9 | 9 | **10** |
| **5** | General mathematical theory of future questions | 9 | 8 | 9 | **10** |
| **6** | Exact classical–quantum streaming separations | 8 | 8 | 9 | **10** |
| **7** | Pauli observability and robust quantum memory | 8 | 7 | 9 | **10** |
| **8** | Universal logical action versus code distance | 9 | **10** | **10** | 8 |
| **9** | Exact memory–computation–entropy frontier | 8 | 9 | 9 | **10** |
| **10** | Acquisition and the physical cost of learning | 8 | 9 | 9 | **10** |
| **11** | Nonlinear dynamics, conserved distinctions and entropy | 8 | 9 | 9 | **10** |
| **12** | Uniform computational indistinguishability and complexity | 7 | **10** | **10** | 9 |

The first seven have new mathematical developments in this pass. The remaining five include substantial unresolved research objectives.

The reason the first three rise so high is that their combination produces a genuinely different question from the one any individual manuscript originally addressed.

---

# 2. The biggest result — Optimal generation and optimal execution can pull in opposite directions

**Unifies 01, 11, F03, F07, D10, J11 and J17.**

This is the result I would put in front of a mathematically sophisticated external audience first.

## Start with an elementary phenomenon

Take three bits, each individually uniform.

With probability \(1-t\), generate them independently.

With probability \(t\), enforce even parity.

The joint distribution is

\[
P_t(x_1,x_2,x_3)
=
\frac18\left(1+t(-1)^{x_1+x_2+x_3}\right).
\]

As \(t\) approaches zero, the bits become almost completely independent.

The original Wyner manuscript asks how much common information is required to generate this distribution.

Now introduce a second question.

Suppose the internal generator consists of conditional product distributions indexed by a label \(w\). An external controller can choose those labels in any order. The machine must update reversibly and remain capable of producing the correct conditional distribution whenever it is stopped.

How much physical memory growth does that require?

These questions produce radically different answers.

## The three costs

Let

- \(C_W(t)\) be the minimum Wyner common information.
- \(R_W(t)\) be the reversible execution rate of a generator achieving that minimum.
- \(R_*(t)\) be the best reversible execution rate among **all** admissible product generators for the same distribution.

The new derivation gives, for fixed \(n\geq3\), as \(t\downarrow0\),

\[
\boxed{
C_W(t)=\Theta(t)
}
\]

\[
\boxed{
R_*(t)=\Theta(t^{2/n})
}
\]

while

\[
\boxed{
R_W(t)=\Theta(1).
}
\]

The last quantity approaches a strictly positive constant from the positive-correlation side.

At exactly zero, a single uniform generator suffices and all three costs vanish.

**Three different asymptotic regimes emerge from the same distribution.**

## A concrete numerical example

For three bits, the transition occurs at

\[
t_*=0.8521310304\ldots
\]

Below that transition, every Wyner-optimal generator has the same worst-case reversible execution rate.

| Correlation \(t\) | Minimum common information | Alternative execution rate | Execution of Wyner optimum |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0.0001 | 0.000291 | 0.004664 | **1.859151** |
| 0.001 | 0.002908 | 0.021676 | **1.859151** |
| 0.01 | 0.029016 | 0.101166 | **1.859151** |
| 0.1 | 0.283658 | 0.477380 | **1.859151** |
| 0.5 | 1.265698 | 1.374574 | **1.859151** |

All entries are in bits, with the execution columns measured per update in the long-horizon limit. The alternative column is a constructive upper bound on the optimal execution rate.

At \(t=0.001\), an alternative realization of the same distribution is **more than 85 times cheaper to execute reversibly**.

At \(t=0.0001\), the factor exceeds 398.

The ratio diverges as the signal weakens.

## Why this happens

The information-optimal generator relies on increasingly rare but strongly structured events.

Their rarity makes them inexpensive under the average source law.

A machine that must retain the ability to execute those events on demand cannot rely on their rarity. The controller can invoke them consecutively.

A different generator distributes the required dependence across weaker events. It reveals more information on average, but requires less worst-case reversible memory.

That is the mathematical mechanism.

## Why this matters beyond Obelisk

It identifies a specific failure mode of optimizing representations purely according to an average information objective.

Potential domains of application include:

- Generative models with controllable latent states.
- Quantum state preparation.
- Reversible computers.
- Stateful communication protocols.
- Scientific instruments supporting multiple future interventions.
- Representations that must survive changes in control or ownership.

The result requires the controller to have access to the supported conditional commands. If only the unconditional output distribution must be reproduced, a decoder can ignore the entire command history. That distinction is essential.

**This is my strongest candidate for a new foundational Obelisk paper.**

---

# 3. Reversible memory equals information capacity

**Unifies 11, S1, D10, J11, F07 and quantum channel theory.**

The preceding separation rests on a more general theorem developed during this pass.

Consider an alphabet of commands \(x\), each associated with a desired quantum state \(\rho_x\).

Build a device with:

- One initial memory state.
- One fixed unitary operation \(U_x\) for each command.
- A fixed output channel.
- No intermediate disposal of memory.
- No fresh randomness injected during execution.
- The requirement that it can be stopped after any permitted prefix.

At that stop, the device must reproduce the quantum state associated with the most recent command.

Let \(D_T\) be the required Hilbert-space dimension for horizon \(T\).

The proposed theorem identifies the optimal asymptotic rate with the Holevo capacity of the command ensemble.

\[
\boxed{
R_{\mathrm{rev}}
=
\max_p
\left[
S\left(\sum_xp_x\rho_x\right)
-
\sum_xp_xS(\rho_x)
\right].
}
\]

Here the rate is measured by \(\log_2 D_T/T\), with worst-case output error tending to zero.

This is a remarkably economical reduction.

The physical price of preserving reversible execution becomes an information-capacity optimization over a single family of states.

## Why the lower bound works

Draw the next command according to a chosen probability law.

Each individual command is unitary, so conditional entropy is preserved.

Averaging over different commands increases the entropy of the memory by the Holevo information of the resulting ensemble.

The device must retain enough distinguishability to decode the requested output.

Consequently, that entropy increase is at least the information carried by the induced output ensemble.

Sum over time.

\[
\log_2 D_T
\geq
T C-o(T).
\]

The binary serial-encoding precedent is [Nayak's Theorem 2.3](https://arxiv.org/pdf/quant-ph/9904093#page=2). The relative-entropy center used in the construction comes from [Schumacher and Westmoreland's optimal signal ensembles](https://arxiv.org/pdf/quant-ph/9912122#page=8).

## Why the upper bound is the significant part

A conventional compression argument can quietly discard unwanted information or depend on knowing the complete future input.

Neither is permitted here.

The construction developed during this review instead uses:

1. A deterministic partition of a hidden rank register.
2. A reversible embedding into the appropriate signal eigenvectors.
3. A common spectral subspace defined using the capacity center.
4. Separate storage for every discarded-looking but physically retained failure component.
5. An internal clock.
6. A finite family of fixed choices selected to work simultaneously over every permissible input history.

Every register is included in the dimension accounting.

The resulting proposed upper bound is

\[
D_T\leq 2^{TC+o(T)}.
\]

If this survives external review, the two bounds coincide.

## The fixed-error generalization

For a prescribed positive trace-distance error \(\varepsilon\), the argument extends to

\[
\boxed{
R(\varepsilon)=
\min_{\substack{\tau_x\\
\Delta(\tau_x,\rho_x)\leq\varepsilon}}
\max_p \chi(p,\{\tau_x\}).
}
\]

The construction permits arbitrary finite signal families, including noncommuting mixed states.

## An extraordinary discontinuity

Suppose the target states are pure.

Under exact reproduction the rate is

\[
R_{\mathrm{exact}}
=
\log_2\dim\operatorname{span}\{|\psi_x\rangle\}.
\]

Under vanishing error, the proposed capacity theorem applies instead.

Two distinct but almost identical pure qubit states require exactly one bit of logarithmic dimension growth per update when perfection is mandatory.

Their vanishing-error rate can be arbitrarily close to zero.

That difference deserves its own experimental and theoretical investigation.

**Publication priority:** Extremely high, following a dedicated external audit of the simultaneous reversible upper-bound construction.

---

# 4. Noisy parity generalizes to arbitrary finite groups

**This substantially changes my valuation of Program 01.**

The original result was formulated for binary parity.

I previously identified the \(q\)-ary extension as a serious mathematical challenge because of the additional Fourier moments.

The new work supplies a candidate general formula covering:

- Arbitrary numbers of terminals.
- Arbitrary alphabet sizes \(q\geq2\).
- Finite abelian groups.
- Finite nonabelian groups.
- Positive mixture parameters throughout the full interval.
- Optimizing conditional distributions and minimum optimizer support.

## The general source

Let \(G\) be any finite group of order \(q\).

Choose \(n\geq2\).

Define

\[
P_t(x_1,\ldots,x_n)
=
q^{-n}
\left[
1-t+qt\,\mathbf1_{\{x_1\cdots x_n=e\}}
\right].
\]

The order of multiplication is retained.

The source is a mixture of the uniform independent distribution and the uniform distribution constrained by a group product.

Define

\[
f_q(r)=
\frac{
(1+(q-1)r)\ln(1+(q-1)r)
+
(q-1)(1-r)\ln(1-r)
}{q}.
\]

Let \(\phi_{q,n}\) be the lower convex envelope of

\[
u\mapsto f_q(u^{1/n}).
\]

The proposed general theorem is

\[
\boxed{
C_W(P_t)=n\phi_{q,n}(t)-f_q(t).
}
\]

This expression is in nats.

## The surprising conclusion

The common-information value depends only on

\[
\boxed{q,\ n,\ t.}
\]

The group's internal multiplication structure disappears from the answer within this source family.

For example, the cyclic group of order six and the noncommutative permutation group \(S_3\) have the same predicted common-information law.

That does not follow merely from equal cardinalities. The proof uses the regular permutation representation, Schatten norm inequalities, an entropy extremum and control of the optimizing distributions.

## The phase transition

The critical radius is the nonzero solution of

\[
a f_q'(a)=n f_q(a).
\]

The transition occurs at

\[
t_*=a^n.
\]

| Alphabet size | Terminals | Transition |
|---:|---:|---:|
| 2 | 2 | No linear branch |
| 2 | 3 | 0.852131 |
| 2 | 4 | 0.962969 |
| 3 | 2 | **0.250000** |
| 3 | 3 | 0.911812 |
| 4 | 2 | 0.444444 |
| 4 | 3 | 0.940465 |
| 8 | 3 | 0.978559 |
| 16 | 3 | 0.992966 |

The binary two-terminal source is exceptional among these cases.

## The optimizing representation

The number of distinct conditional product distributions required by an information-optimal generator is

\[
|\mathcal W|_{\min}=
\begin{cases}
1,&t=0,\\
1+q^{n-1},&0<t<t_*,\\
q^{n-1},&t\geq t_*,\ t>0.
\end{cases}
\]

An additional inactive component is required in the intermittent regime.

This links directly to the reversible execution separation in Section 2.

## What was checked

- All ten finite inequalities in the general analytic argument were checked using rational interval arithmetic.
- Another 49,800 parameter pairs were screened numerically.
- The cyclic and noncommutative groups of order six were checked independently.
- All 216 triple-output probabilities for each group were reconstructed exactly at the tested radius.
- The singular-moment inequality was challenged on 24,000 sampled distributions across the two groups.

The general proof uses the fixed-entropy extremal theorem of [Sakai and Iwata, Theorem 1](https://arxiv.org/pdf/1601.07678#page=24), together with additional localization and perturbation arguments.

The full historical scope of [Witsenhausen's two-variable result](https://epubs.siam.org/doi/10.1137/0131026) still needs to be cleared before claiming novelty for that special case.

The strongest prospective contribution is the multi-terminal generalization, particularly the noncommutative extension.

**This has moved Program 01 into the deepest mathematical development tier of the portfolio.**

---

# 5. The universal rate of reversible memory growth

**Unifies Program 11, D10, J11, D11, U5 and the quantum operator-algebra work.**

Previously the portfolio distinguished:

- Constant memory.
- Polynomial memory growth.
- Exponential memory growth.

The new derivation gives a precise exponential growth rate for a large class of sharp quantum dynamical systems.

## The reduction

Take the algebra generated by every permitted future sharp measurement.

After stabilization, decompose it into matrix blocks.

\[
\mathcal A
\cong
\bigoplus_i M_{d_i}(\mathbb C).
\]

Every admitted operation induces a matrix describing how these blocks restrict into one another.

From these matrices construct the independent-row family \(\mathcal R\).

The proposed rate theorem is

\[
\boxed{
\lim_{T\to\infty}
\frac{\log_2D_T}{T}
=
\log_2
\max_{R\in\mathcal R}\rho(R).
}
\]

Here \(\rho(R)\) denotes spectral radius.

The same exponent survives when the permitted worst-case measurement error vanishes.

The established spectral antecedent is the independent-row theory of [Blondel and Nesterov](https://doi.org/10.1137/080723764). The additional contribution is the reduction from reversible sharp quantum simulation and the robust reverse-history argument.

## What this means

The memory rate is determined by the multiplicity structure of histories flowing into future-observable sectors.

Different histories can become observationally identical while still carrying information that a reversible implementation must preserve.

That is the source of the growth.

## The Fibonacci controller becomes an exact rate theorem

The recovered J11 experiment had 32 observable states.

Adding a hidden reset created the sequence

\[
46,\ 76,\ 122,\ 198,\ 320,\ 518,\ 838,\ldots
\]

The relevant multiplicity recursion is

\[
\begin{pmatrix}
u'\\v'
\end{pmatrix}
=
\begin{pmatrix}
1&1\\
1&0
\end{pmatrix}
\begin{pmatrix}
u\\v
\end{pmatrix}.
\]

Therefore its reversible execution rate is

\[
\boxed{
\log_2\left(\frac{1+\sqrt5}{2}\right)
=
0.6942419\ldots
}
\]

bits per update.

The system continues to have only 32 observable classes.

The reversible implementation nevertheless accumulates an unbounded memory requirement.

This gives a precise mathematical law connecting **forgetting, hidden history, observation and physical storage**.

---

# 6. The question chosen later determines the mathematics

**Unifies J17, F02, Program 11, U2, U5, Program 08 and the incidence-geometry work.**

Suppose a device receives a command.

Only later does the user specify which distinction must be recovered.

Construct a graph in which:

- Each vertex represents a possible command.
- Two vertices are adjacent if some permitted future question requires different answers under identical available side information.

Then the exact classical problem is governed by graph coloring.

The quantum problem is governed by orthogonal subspaces.

The newly derived reversible streaming rates are

\[
\boxed{
R_{\mathrm C}=\log_2\chi_f(G)
}
\]

and

\[
\boxed{
R_{\mathrm Q}=\log_2\xi_f(G),
}
\]

where \(\chi_f\) is fractional chromatic number and \(\xi_f\) is projective rank.

There are substantial existing mathematical antecedents here, including [Cubitt et al., Theorem 27](https://arxiv.org/pdf/1310.7120#page=13) and [Meng and Ramamoorthy's static side-information formulation](https://arxiv.org/pdf/2402.01549#page=16).

The interesting further question is what occurs when the same physical updates and decoders must work over every prefix.

## A new exact finite-horizon separation

Consider the graph \(KG(6,2)\).

There are 15 possible commands corresponding to the unordered pairs of six objects.

A permitted question presents two disjoint pairs and asks which was supplied.

The resulting finite-horizon formulas are

\[
\boxed{
D_T^{\mathrm C}
=
D_T^{\mathrm Q}
=
\frac{3^{T+1}-1}{2}.
}
\]

The corresponding static suffix-informed encoding problem requires

\[
\boxed{
A_T=4\cdot3^{T-1}.
}
\]

| Horizon | Static encoding | Reversible execution |
|---:|---:|---:|
| 1 | 4 | 4 |
| 2 | 12 | **13** |
| 3 | 36 | **40** |
| 4 | 108 | **121** |
| 5 | 324 | **364** |
| 6 | 972 | **1,093** |
| 7 | 2,916 | **3,280** |
| 8 | 8,748 | **9,841** |
| 9 | 26,244 | **29,524** |

Their ratio tends to

\[
\boxed{\frac98}.
\]

The additional cost is caused by requiring the representation to be realizable by a consistent sequence of reversible updates.

The proof uses nested reachable subspaces and a rigidity argument. The classical construction was checked through horizon nine.

This is a concrete separation between **the cost of representing a completed history and the cost of being able to live through it**.

That is extraordinarily relevant to Obelisk.

---

# 7. An exponential quantum advantage in preserving future distinctions

The same framework also produces a natural family where classical and quantum memory requirements separate dramatically.

Take sign vectors of length \(m\), where \(m\) is an appropriate power of two.

A permitted late question presents two orthogonal sign vectors and asks which was supplied.

For the quantum implementation,

\[
\boxed{
D_T^{\mathrm Q}=m^T.
}
\]

Its memory rate is

\[
R_{\mathrm Q}=\log_2m.
\]

For the classical implementation, a forbidden-intersection argument yields

\[
R_{\mathrm C}
\geq
\left(1-h_2(1/4)\right)m-O(\log m).
\]

Thus

\[
\boxed{
R_{\mathrm C}=\Omega(m),
\qquad
R_{\mathrm Q}=\Theta(\log m).
}
\]

The corresponding carrier dimensions have an exponential separation as a function of the sign-vector length.

This transfers established Hadamard graph and forbidden-intersection results into a sequential reversible-memory model. The underlying combinatorial phenomenon has established antecedents in the [Hadamard graph literature](https://arxiv.org/pdf/quant-ph/0509047#page=2).

### The adversarial qualification

The graph advantage depends critically on the demanded error regime.

With fixed positive error, a randomized classical machine can hash the possible commands and retain a much smaller label.

The separation can collapse.

That is valuable because it identifies exactly which experimental conditions would demonstrate a genuine resource advantage.

---

# 8. Critical binary exponentials become a quantum memory theorem

**Unifies F01, F02, Program 11, Program 06, S3 and B03a.**

This is where I think some of the earlier foundational Obelisk work becomes particularly powerful.

The classical detector result gives

\[
M_T=2^{\dim L_T},
\]

where \(L_T\) is the span of future-readable binary distinctions.

Now suppose that those distinctions correspond to Pauli observables.

Their mutual commutation structure supplies additional information.

Let

\[
b=\dim L_T
\]

and let the symplectic commutator form restricted to \(L_T\) have rank

\[
2r.
\]

The new exact finite-horizon reduction gives

\[
\boxed{
D_T=2^{b-r}.
}
\]

All classical labels are charged. The device is required to support the permitted sharp tests after the specified Clifford dynamics on arbitrary quantum inputs.

## The meaning of the formula

Every independent distinction contributes to the logarithmic dimension.

Every independent anticommuting pair reduces the required exponent by one relative to the corresponding classical phase-space count.

| Independent labels \(b\) | Symplectic rank | Classical patterns | Quantum dimension |
|---:|---:|---:|---:|
| 4 | 0 | 16 | 16 |
| 4 | 2 | 16 | 8 |
| 4 | 4 | 16 | 4 |
| 8 | 0 | 256 | 256 |
| 8 | 4 | 256 | 64 |
| 8 | 8 | 256 | 16 |
| 16 | 16 | 65,536 | 256 |

These are different experimental representation models. The quantum system need not supply simultaneous classical values for incompatible measurements.

The exact result follows from matrix-block decomposition, trace-preserving representation equivalence and reversible implementation of the partial observable actions.

I checked all **1,072 combinations** of two-qubit binary subspaces and single transvection axes against the corresponding maximal isotropic dimension count.

## Robustness to measurement errors

The new argument also gives a lower bound when the required readouts are approximate.

For an appropriate maximal commuting subspace \(W\),

\[
\boxed{
D\geq
\sum_{w\in W}
\left(1-2\varepsilon\ell_w^2\right)_+^2,
}
\]

where \(\ell_w\) is the minimum number of permitted primitive factors needed to synthesize the corresponding Pauli label.

The proof uses approximate intertwining, dilation and matrix-valued Fourier analysis.

This deserves particular attention because it works with individually promised measurements. A common joint decoder is unnecessary.

---

# 9. B03a now connects directly to the foundations

I previously regarded B03a primarily as an exceptional external quantum-coding result.

There is a deeper connection.

Suppose the physical code permutations implement the entire logical binary linear group on \(k\) logical bits.

A single nonzero logical \(Z\)-parity measurement can then be transported into every nonzero logical \(Z\)-parity measurement.

The new framework gives the bound

\[
\boxed{
D\geq
1+(2^k-1)(1-2\varepsilon)_+^2.
}
\]

For exact operation,

\[
\boxed{D=2^k.}
\]

The physical permutation action determines which future distinctions must remain recoverable. The orbit of a single observable determines the necessary memory.

That connects:

- Code automorphisms.
- Logical gate universality.
- Future observability.
- Critical binary exponential growth.
- Quantum representation dimensions.
- Approximate reconstruction.

**This is a genuine operational consequence of the code symmetry.**

It does not establish an exponential lower bound on the number of physical qubits. Hilbert-space dimension and physical block length are separate resources.

The unrestricted optimal code-distance tradeoff remains unresolved.

### The most ambitious next coding theorem

Develop a unified inequality involving

\[
\left(
\text{logical orbit},
\text{physical locality},
\text{distance},
\text{incidence},
\text{length}
\right).
\]

The new Pauli theorem supplies the orbit-to-information reduction.

The missing argument would convert the requirement to preserve that orbit under local, fault-tolerant, low-incidence physical operations into a sufficiently strong block-length obstruction.

That is a more focused direction for another attack on Problem 6.2.

---

# 10. The deeper architecture — What actually reduces to what?

The whole research portfolio becomes considerably clearer when organized according to the following sequence.

| Layer | Fundamental question | Mathematical object |
|---|---|---|
| **1. Distinction** | What can differ? | Binary relations and observable effects |
| **2. Continuation** | Which differences can matter later? | Pullback orbits and reachable observations |
| **3. Sufficiency** | Which histories may be identified? | Predictive quotient |
| **4. Permissions** | Which distinctions must each reader recover? | Confusion graph or measurement system |
| **5. Representation** | What is the smallest carrier? | Dimension, coloring, algebraic rank |
| **6. Acquisition** | Can that representation actually be learned? | Adaptive experiment and preparation complexity |
| **7. Computation** | What does producing the representation cost? | Circuit complexity and nonlinear gates |
| **8. Execution** | Can the representation evolve reversibly? | Multiplicity growth and capacity |
| **9. Distribution** | Which events are probable? | Shannon, Wyner and quantum information |
| **10. Control** | Who selects future operations? | Worst-case distributions and admissible policies |

These layers cannot generally be collapsed into a single scalar.

The more promising foundational theory would determine **when one layer determines another, what additional assumptions are necessary, and the exact price of crossing between them**.

## The canonical mathematical starting point

Let \(H\) be possible histories.

Let \(\mathcal A\) be permitted operations.

Let \(\mathcal Q\) be potential observations.

Define equivalence at horizon \(T\) by

\[
h\sim_T h'
\]

if and only if

\[
q(a_w h)=q(a_w h')
\]

for every permitted word \(w\) of length at most \(T\) and every relevant observation \(q\).

The canonical predictive state is

\[
\boxed{
S_T=H/{\sim_T}.
}
\]

This starting point has established antecedents in automata theory, observability and predictive-state representations.

The distinctive opportunity lies in the resource laws developed after that reduction.

Depending on the physical and informational constraints, the resulting mathematical expressions include

\[
|S_T|,
\]

\[
2^{\dim L_T},
\]

\[
2^{\dim L_T-\operatorname{rank}(B|_{L_T})/2},
\]

\[
\log\chi_f(G),
\]

\[
\log\xi_f(G),
\]

\[
\log\max_{R\in\mathcal R}\rho(R),
\]

and

\[
\max_p\chi(p,\rho).
\]

The report specifies the different hypotheses under which each formula applies.

That is the beginning of a general mathematical classification of predictive resources.

---

# 11. Where I would push hardest next

## Opportunity A — The complete generation–execution frontier

**Potential importance: 10/10**

We now have a strict separation, exact endpoint formulas and a sharp small-correlation order.

The remaining objective is to determine the entire tradeoff.

For a fixed target distribution \(P\), define

\[
\mathcal R_P(c)
=
\inf
\left\{
\max_\nu I_\nu(W;X)
:
I_\pi(W;X)\leq c,\ 
\sum_w\pi_wQ_w=P
\right\},
\]

with the \(Q_w\) restricted to product distributions.

This measures how much additional execution capacity must be provided under a constraint on generation information.

The most important unresolved region is the interior below the noisy-parity transition.

A complete solution would connect common information, channel capacity, generative representation and reversible computing in a single optimization problem.

**This is my first choice for further foundational research.**

## Opportunity B — The general stateful capacity theorem

**Potential importance: 10/10**

The reversible capacity theorem developed here handles the latest commanded state.

The sector-growth theorem handles the stable sharp dynamical case.

What remains between them is the general problem of reproducing a history-dependent, nonsharp quantum experiment under reversible operations.

The ultimate objective would be a variational principle determining the minimum memory-growth rate directly from the permitted experimental process.

That could subsume both the spectral-radius result and the capacity result.

The major difficulty is that a representation minimizing the current cost may destroy the information required by a subsequent transition.

That difficulty is precisely where Obelisk's emphasis on future capability becomes mathematically consequential.

## Opportunity C — Exact memory, entropy and nonlinear computation

**Potential importance: 9/10**

The existing F08 theorem gives

\[
2^{b+1}-1
\]

permitted states and exact nonlinear encoding cost

\[
b-1
\]

at minimum width for equal coordinate spaces.

The next objective is the complete function

\[
G_{a,b}(m)
=
\min
\{\text{AND gates in an injective }m\text{-bit encoder}\}.
\]

Then incorporate entropy and physical acquisition.

A particularly valuable result would exhibit a family where the information-optimal representation is provably expensive to compute, while a slightly larger memory representation is computationally cheap.

This would be the computational counterpart of the generation–execution separation.

The unrestricted unequal-level frontier remains open.

## Opportunity D — Sharp acquisition complexity

**Potential importance: 9/10**

For the irreversible spanning experiment in U2, the fixed-design cost is

\[
N_{\mathrm{fixed}}(d)
=
\binom d{\lfloor d/2\rfloor}.
\]

The current adaptive bound is

\[
\frac{\lfloor d^2/4\rfloor}{\log_2(d+1)}
\leq
N_{\mathrm{adaptive}}(d)
\leq
d+\lfloor d^2/4\rfloor.
\]

Closing this logarithmic gap matters.

Then generalize to acquisitions with incompatible measurements, destructive interventions and charged preparations.

The goal is a theorem showing when a compact sufficient representation is actually accessible to a physical learner.

## Opportunity E — Entropy production and the origin of memory growth

**Potential importance: 9/10**

Combine:

- U1's orbit-wise entropy law.
- J11's Fibonacci memory growth.
- The new reversible capacity theorem.
- The sharp quantum spectral exponent.
- Program 04's acquisition threshold.

The question is whether one can characterize information lost from an observable process and the physical memory required to realize that apparent loss without irreversibility.

There are immediate connections to stochastic dynamics and information thermodynamics.

The current results do not establish a universal thermodynamic work law. That requires explicit treatment of heat baths, work reservoirs, energy constraints and operational entropy.

## Opportunity F — General computational indistinguishability

**Potential importance: 10/10 if the central obstruction is resolved**

The P-orthogonality program becomes meaningful when the predictive quotient is constrained to be uniformly computable.

The existing criterion characterizes the existence of a polynomial-time, polynomial-width live/dead-preserving prefix representation.

What remains is an actual computational lower bound ruling out such a representation.

The gate-width tradeoffs offer concrete restricted models in which to develop lower-bound methods.

The unrestricted P versus NP question remains open. None of the information-theoretic reductions above establishes the necessary general complexity lower bound.

---

# 12. Revised publication and development strategy

I would now divide the research into four principal manuscripts and several independent priority releases.

## Flagship I — Common information on finite groups

**Proposed title**

*Wyner Common Information of Noisy Group Products*

Include:

- The original binary theorem.
- Arbitrary alphabet sizes.
- Abelian groups.
- Nonabelian groups.
- Exact phase transitions.
- Characterization of optimizing conditional distributions.
- Minimum optimizer support.
- The broader entropy-deficit inequality.

**Target:** IEEE Transactions on Information Theory.

**Action:** Independent proof review immediately, particularly the scalar localization and noncommutative extension.

---

## Flagship II — Information capacity of reversible execution

**Proposed title**

*The Memory Rate of Reversible Simulation*

Include:

- The single-letter rate theorem.
- Arbitrary mixed and noncommuting target states.
- Exact pure-state simulation.
- The fixed-positive-error tradeoff.
- The distinction between exact and vanishing error.
- The general reduction for permitted measurement menus.

**Target:** IEEE Transactions on Information Theory / Quantum.

**Action:** Highest-priority independent audit of the reversible upper bound.

---

## Flagship III — Optimal generation versus optimal execution

**Proposed title**

*The Separation Between Common Information and Reversible Implementation Cost*

Include:

- The two preceding theorems as foundations.
- The precise execution objective.
- The discontinuous positive limiting execution rate.
- The alternative low-execution-cost construction.
- The three distinct small-correlation regimes.
- The full generation–execution tradeoff if subsequently resolved.

**Target:** Leading information-theory or theoretical-computer-science venue, depending on how far the general tradeoff can be developed.

**Action:** Develop as the most distinctive cross-disciplinary consequence. Consider incorporating it into Flagship II if the independent manuscript would rely too heavily on shared material.

---

## Flagship IV — The mathematical foundations of Obelisk

**Proposed title**

*Predictive Sufficiency, Acquisition and Reversible Memory*

Include:

- Critical binary exponentials.
- Minimal predictive quotients.
- Sharp quantum memory.
- Observation and action orbits.
- Classical and quantum graph representations.
- Nested realizability constraints.
- Spectral growth rates.
- Robust Pauli memory.
- Adaptive acquisition.
- Computational cost.
- Late-reader information requirements.
- Reversible implementations of apparent forgetting.

**Target:** A substantial mathematical foundations manuscript, potentially divided between quantum information and theoretical computer science.

**Action:** Protect this synthesis while the narrower results establish external credibility.

---

## Independent priority releases

These should continue regardless of the architectural publication schedule.

| Priority | Result | Decision |
|---:|---|---|
| 1 | B03a | Protect attainability and the ordinary-product separation |
| 2 | S1 | Release the conjecture counterexample |
| 3 | B03b + B03c | Combine optimal lengths and uniqueness |
| 4 | S2 | Close the corrected equality proof |
| 5 | S10 | Protect the six-mode extremal result |
| 6 | 04 | Publish the uniform Fisher transition |
| 7 | S8 | Release the corrected finite-order obstruction |
| 8 | 16 + S3 | Preserve the valid analytic results and exclude the failed extension |

---

# 13. What I think Obelisk is actually discovering

The original portfolio contains results about parity, Clifford algebras, quantum codes, entropy, future states, reversible execution, phase retrieval, hidden identities and acquisition.

Their strongest common mathematical feature is the distinction between **having an answer now and preserving the capability to provide answers under future conditions**.

A system may have:

- Almost no present uncertainty.
- Exponentially many relevant future distinctions.
- A compact mathematical representation.
- A prohibitively expensive acquisition procedure.
- An optimal statistical generator.
- An arbitrarily inefficient reversible realization of that generator.
- A fixed number of observable states.
- Unbounded hidden memory growth.

The new derivations give explicit mathematical examples of these separations.

The next foundational question is therefore:

> **What is the minimum physical and computational structure required to preserve a specified set of future capabilities under every permitted continuation?**

That question can be made precise in classical, quantum, deterministic, stochastic and computational settings.

It also exposes exactly where those settings cease to agree.

---

## Final assessment

I would elevate three developments above everything else produced in this particular pass.

| Finding | My assessment |
|---|---|
| **The separation between optimal generation and optimal reversible execution** | Highest conceptual and cross-disciplinary upside |
| **The reversible capacity theorem** | Strongest candidate for a general mathematical foundation |
| **The arbitrary finite-group common-information theorem** | Strongest generalization of an existing Obelisk breakthrough |

The graph, spectral and Pauli results reinforce that foundation, with exact finite examples that can be inspected independently.

The report contains the proofs, dependencies and mathematical boundaries. The finite checks passed, including the rational interval checks for the group argument. The new universal results have not received complete Lean formalization or independent external peer review. The targeted literature work establishes several important antecedents, but does not yet establish exclusive priority for the new combinations.

**My strategic judgment has changed.** I would still protect B03a and S1 immediately. But I would now devote the largest share of foundational research effort to reversible capacity, generalized common information and the separation between statistical efficiency and executable capability.

That combination has the strongest prospect of turning several exceptional individual Obelisk results into a broadly consequential mathematical theory.
