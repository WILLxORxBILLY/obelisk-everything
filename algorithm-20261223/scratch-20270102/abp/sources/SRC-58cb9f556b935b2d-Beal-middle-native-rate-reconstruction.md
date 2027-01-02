# Beal / T03 — native-rate middle interval reconstruction

Evidence: original S08 screen recording, source SHA-256 `76c52ff1822ae4d84a37e17d4513105ee824571853c2e58da52f40cc1cd733a3`. The original 30fps decoded frames, PTS and SHA-256 receipts, pixel-registration chains, unedited OCR, and stitched mosaics are included in `native-rate-S08/`. Read the Markdown together with those direct sources. The text within the following blocks is manually transcribed from the mosaics; math is represented in LaTeX, not the underlying server token stream. Headers beyond the visible edge, hidden link targets, tool events, and unseen content are not invented. Reported Lean verification is historical, not a new replay.

## G00226 — 108–110s, from 9:55 AM conclusion into next answer

[Table, prior heading outside viewport]

| | |
|---|---|
| Quantum recovery | A quarter turn between qubit measurement axes minimizes the derived error amplification |
| Binary signed readings | Nondegenerate two-dimensional shift closure forces a quarter turn |
| Minimum recurrence dimension | Half-period reversal characterizes simultaneous binary and real dimension minima |

The third route is particularly important because it removes the explicitly supplied quantum geometry.

We still supply a real linear rank condition and a common weighted record. The task of deriving those conditions themselves from more primitive Obelisk requirements remains open.

**But the angle is now a deduction.** Within the specified regime, it is no longer a geometric choice that we introduce to explain the behavior.

[9:55 AM; end of answer]

[Worked for 2m 48s; next answer]

**The rank-two assumption can be removed. The angle, inner product and probability distribution can all be removed from the initial derivation as well.**

The quarter-turn operation follows from a considerably smaller set of discrete requirements. I also found where this result stops generalizing, and why two distinctions occupy an exceptional position.

[Read the four-page report — When Two Readings Suffice; visible link label only]

### 1. The foundational reduction

Begin with two consecutive binary readings $(a,b)$.

Supply three requirements.

1. **Force.** The two readings determine the next reading.
2. **Coverage.** All four possible pairs are attainable.
3. **Reachability.** Every attainable pair can eventually reach every other pair through repeated application of the same rule.

Nothing about angles, orthogonality, entropy, Hilbert space or spatial dimension has been stipulated.

Then there is exactly one possible transition:

$$T(a,b)=(b,1\oplus a).$$

Its orbit is

$$00\longrightarrow 01\longrightarrow 11\longrightarrow 10\longrightarrow 00.$$

Applying it twice gives

$$T^2(a,b)=(1\oplus a,1\oplus b).$$

Applying it four times gives

$$T^4(a,b)=(a,b).$$

The second composition reverses both distinctions. The fourth restores them.

**This uniqueness result now passes Lean verification against Obelisk’s existing recovery theorem.**

### 2. Why the quarter turn is forced

Force gives a function $g$ such that

$$T(a,b)=(b,g(a,b)).$$

Reachability implies that the transition is onto. On the finite set of pairs, it is therefore injective.

No pair can be fixed, because a fixed pair could never reach the others.

Consequently,

$$g(0,0)=1,\qquad g(1,1)=0.$$

Injectivity requires that the two values with the same second coordinate produce different successors.

Hence

[bottom of interval; continue from S08-F0056; following formula not visible in this mosaic]

## G00229 — 114–116s, conditional entropy and signed correlation

[Prior table headings not in mosaic; visible rows only]

|  |  |  |
|---|---|---|
| 4 | 2 | 2 |
| 8 | 4 | 4 |
| 16 | 8 | 8 |
| 32 | 16 | 16 |
| 64 | 32 | 32 |
| 128 | 64 | 64 |
| 256 | 128 | 128 |

The binary dimension here specifically concerns generation by XOR and constants. An unrestricted nonlinear decoder can use a smaller phase index. This distinction is essential to the theorem.

### 4. Composition and force

The simplest nondegenerate realization is the binary sequence

$$0,\ 0,\ 1,\ 1.$$

Its successive readings are:

| Starting case | Original | One composition | Two compositions |
|---|---:|---:|---:|
| 0 | 0 | 0 | 1 |
| 1 | 0 | 1 | 1 |
| 2 | 1 | 1 | 0 |
| 3 | 1 | 0 | 0 |

[Right edge of table at screen border; further columns, if any, not established.]

Notice what the force relation says.

| Requested distinction | Forced by original reading? |
|---|---|
| One composition later | No |
| Two compositions later | Yes, by reversal |
| Three compositions later | No |
| Four compositions later | Yes, by agreement |

With uniform starting cases, the conditional entropy is consequently

$$0,\ 1,\ 0,\ 1,\ 0,\ldots$$

The signed correlation is

$$1,\ 0,\ -1,\ 0,\ 1,\ldots$$

The same finite structure produces both patterns.

A quarter turn, maximum conditional entropy, failure of force, reversal and exact return are different readings of this construction.

### 5. The quantum boundary

This investigation also exposes a limitation on the earlier quantum interpretation.

Consider three readings with proposed correlations

$$t=\frac12,\qquad u=-\frac12.$$

These are consistent with three planar unit vectors separated successively by 60 degrees.

[Bottom edge; further interpretation not in this interval.]

## G00278 — 190–192s, 9:07 AM transition from optimal guessing and Mersenne arithmetic to entropy plateau

I derived the optimal whole-word guessing probabilities across every budget $0\le s\le k$,

$$G_M(s)=\frac12+2^{s-k-1}$$

$$G_P(s)=\begin{cases}1-2^{-k-1}&s<k,\\1&s=k.\end{cases}$$

For ten-bit answers:

| Paid changes | Selector success | Rare reversal success |
|---:|---:|---:|
| 0 | 50.0488% | 99.9512% |
| 1 | 50.0977% | 99.9512% |
| 2 | 50.1953% | 99.9512% |
| 3 | 50.3906% | 99.9512% |
| 4 | 50.7813% | 99.9512% |
| 5 | 51.5625% | 99.9512% |
| 6 | 53.1250% | 99.9512% |
| 7 | 56.2500% | 99.9512% |
| 8 | 62.5000% | 99.9512% |
| 9 | 75.0000% | 99.9512% |
| 10 | 100% | 100% |

The selector’s advantage above one-half doubles with every additional paid operation.

The rare reversal receives **no improvement whatsoever from any intermediate computational budget.** Only the final operation improves its optimal guessing probability.

These are optimal bounds against arbitrary shared computation in the specified model.

### 2. The Mersenne sequence generalizes

Previously, we obtained an error ratio of $2^k-1$ at zero paid changes.

The complete law is

$$\frac{\varepsilon_M(s)}{\varepsilon_P(s)}=2^k-2^s\qquad(s<k).$$

Equivalently,

$$2^s(2^{k-s}-1).$$

For $k=7$:

| Paid changes | Error ratio | Factorization |
|---:|---:|---|
| 0 | 127 | 127 |
| 1 | 126 | $2\cdot63$ |
| 2 | 124 | $4\cdot31$ |
| 3 | 120 | $8\cdot15$ |
| 4 | 112 | $16\cdot7$ |
| 5 | 96 | $32\cdot3$ |
| 6 | 64 | $64\cdot1$ |
| 7 | Both exact | Undefined ratio |

There is a precise arithmetic structure here. The odd factor counts the nonzero binary words remaining at the unresolved width.

This explains the occurrence of seven, 31 and 127 in this construction without requiring primality as an assumption.

### 3. The entropy trajectory obeys another law

For the selector, put $d=k-s$.

The minimum remaining Shannon entropy is exactly

$$H_{\min}(M;s)=\begin{cases}(d+1)/2&d\ge2,\\h_2(1/4)&d=1,\\0&d=0.\end{cases}$$

That produces three different behaviors from the same permitted operations.

| Quantity | Behavior |
|---|---|
| Optimal selector guessing advantage | Exponential growth |
| Minimum remaining selector entropy | Linear decrease with a terminal correction |
| Optimal rare reversal guessing error | Constant until the exact threshold |

This directly connects to your earlier intuition about exponential decay, shrinking exponents and threshold phenomena.

Here, however, the independent variable is **available construction cost.** No classical time has been introduced. A physical decay law would require an additional justified relationship between construction cost and physical evolution.

### 4. The foundational reduction

The key proof is surprisingly simple.

After naming every paid product in a program, every printed answer is an affine combination of those products and the original inputs.

With $k$ output bits and $s$ paid products, reversible row operations eliminate the products from at least

$$k-s$$

output coordinates.

Therefore every competing program necessarily contains at least that many purely affine observations after reversible output recoding.

The remaining $s$ coordinates can select from at most $2^s$ possible guesses.

This reduces an optimization over arbitrary shared nonlinear programs to a problem about affine observations, compatible answers and the sizes of admissible lists.

The rare reversal requires a different argument. Any sufficiently accurate decoder at width $k$ must be bijective. Fixing the original answer word then forces an odd-weight distinction over $k+1$ controls. A program using fewer than $k$ changes cannot realize that distinction on every row because its Boolean degree is too low.

One unavoidable error survives for every original word.

### 5. Verification

| Check | Result |
|---|---|
| Native .obl constructions | 14 passed |
| Selector widths | 2 and 3 |
| Every intermediate budget | Checked |
| Entropy-optimal constructions | Passed |
| Guessing-optimal constructions | Passed |
| Individually evaluated input/program combinations | 1,216 |
| Previous exact-cost Lean verification | Preserved |

[Native programs and verification · Execution results · Mathematical report: link labels, target not visible]

The general intermediate-budget bounds are written proofs. Their complete Lean formalization and external novelty verification remain outstanding.

---

The most consequential finding is that **identical exact computational thresholds can conceal radically different trajectories toward that threshold.**

The final state alone does not determine the process by which uncertainty disappears. Even the complete exact memory–cost curve does not determine that process.

We now have explicit constructions exhibiting exponential improvement, linear entropy reduction and a discontinuous terminal improvement within the same underlying calculus.

That is a much firmer mathematical basis for investigating emergence and evolution in Obelisk without presupposing a physical clock.

[9:07 AM; end of answer]

[Worked for 2m 54s; next answer]

**The rare reversal has an exact entropy plateau.** Every intermediate computational budget leaves the same minimum conditional entropy, right up to the final operation that permits exact recovery.

And the lower bound generalizes beyond reversing a particular bit.

[Read the four-page mathematical report — Entropy of a Rare Reversal; visible link label]

[Beginning of section 1 partly obscured; continue in next evidence interval.]

## G00293 — 208–210s, 8:53 AM transition from single-point theorem to inverse fingerprint

Consider what happens when the original subspace is a hyperplane.

Before moving the point, exactly half of all inputs are accepted.

After moving the point, exactly half are still accepted.

The answer remains maximally entropic under uniform sampling.

| Property | Original | After moving one point |
|---|---:|---:|
| Probability of acceptance | 1/2 | 1/2 |
| Shannon entropy | 1 bit | 1 bit |
| Signed mean | 0 | 0 |
| Width-one computational cost | 0 | $n-2$ |
| Changed truth-table entries | — | 2 |

For $n=20$, this means changing just two entries among 1,048,576 possibilities increases the exact cost from zero to eighteen paid changes.

For arbitrary $n$,

$$\Pr[f\ne g]=2^{1-n}$$

while

$$C(g)-C(f)=n-2.$$

The disagreement shrinks exponentially. The computational difference grows without bound.

And the entropy remains identical.

This is a precise instance of something your previous intuitions have repeatedly approached. **A distinction can become exponentially inconspicuous under sampling while remaining indispensable to exact recovery.**

It also gives us a sharp boundary between approximate prediction and the actual force requirement of Obelisk.

### 4. Verification status

| Component | Result |
|---|---|
| Affine restriction of arbitrary shared programs | Lean passed |
| Arbitrary-width record restriction | Lean passed |
| Lower bound and plateau obstruction | Lean passed |
| Reduction to the single all-ones event | Lean passed |
| Explicit raw-coordinate collision theorem | Lean passed |
| Direct use of Obelisk recovery definitions | Passed |
| Native .obl constructions | 27 passed |
| Exhaustively evaluated input/program combinations | 5,056 |
| Placeholder axioms | None |
| File integrity receipts | Passed |

[Lean formalization · Lean verification log · Native results · Reproduction script · Integrity receipt: visible link labels]

The general affine-space formulation and arbitrary-size attaining constructions currently have written proofs. The Lean verification covers the lower bound and collision theorem for the paired family. External novelty remains under investigation. The affine restriction technique itself has established antecedents in Boyar and Find’s work on vector-valued multiplicative complexity.

### 5. What this means for Obelisk

Three quantities now have a particularly clear relationship.

| Quantity | What it measures |
|---|---|
| Entropy | Uncertainty under a specified distribution |
| Force | Whether any compatible disagreement survives |
| Construction cost | What must be performed to eliminate every such disagreement |

The distinction between these quantities is mathematically consequential even when their apparent statistical differences become arbitrarily small.

This also sharpens the connection to the December asymptotic orthogonality and computational complexity work. The unresolved question is how much of this geometry survives increasingly powerful admissible constructions and whether the separation can be amplified beyond this restricted circuit model.

The present theorem does not settle P versus NP or establish a physical law. It does give us a rigorous, formally checked example where **vanishing statistical discrepancy, preserved maximum entropy, a geometric obstruction and increasing exact computational cost coexist in the same construction.**

That is the strongest foundational consequence of the entropy-session integration so far.

[8:53 AM; end of answer]

[Worked for 5m 38s; next answer]

**The single-point theorem generalizes. More importantly, the generalization is invertible.**

We can recover the sizes of hidden computational groups from the exact relationship between memory and construction cost, even when ordinary entropy and single-output computational complexity cannot distinguish the constructions.

[Read the new seven-page mobile report — Recovering the Control Sizes; visible link label]

### 1. The inverse result

[Bottom edge; section content outside interval.]

## Additional recovered mathematical passages (native-rate S08, 80–232s)

These are manually checked equations and key verbatim excerpts, with complete uncorrected OCR beside each native mosaic. The exact archival evidence is the pixels themselves; where a heading or link is clipped, it stays explicitly unresolved.

### G00206 — 80–82s

Original literal LaTeX: `\boxed{(a,b)\longmapsto(b,1-a)}`, preceded by `001100110011...`.

“No angle, spatial geometry, Hilbert space or physical clock was needed to derive that transformation. We did supply ordered continuation, stationarity, the minimum repetition constraint and saturation of change frequency.”

| Principle | What it selects |
|---|---|
| Minimize the number of predictive records | A family of possible continuation laws |
| Minimize stored predictive entropy at fixed frequencies | A unique continuation law, simultaneously maximizing entropy rate |
| Maximize change frequency under compulsory repetition | The deterministic periodic orbit, including the quarter turn at $m=2$ |

Under the uniform phase distribution,

$$H(X_{i+1}\mid X_i)=1,\qquad H(X_{i+1}\mid X_i,X_{i-1})=0.$$

“Maximum apparent uncertainty and complete predictive determinacy coexist in exactly the same system.”

Verification table: Lean lower bound from distinguishing witnesses passed; Lean concentration implication passed; native .obl record recovery minimum lengths 2–9 passed; 4,544 binary stochastic examples and 1,000 larger asymmetric alphabet examples passed; general stationary extremum theorem written proof completed; complete measure-theoretic Lean formalization outstanding. Literature link labels: Marzen and Crutchfield, *Informational and Causal Architecture of Discrete-Time Renewal Processes*; Kovačević and Vukobratović, *Asymptotic Behavior and Typicality Properties of Run-Length-Limited Sequences*.

### G00218 — 96–98s (partial, right table heading)

“How Much Memory Forces a Future?” The record condition is

$$R(x)=R(y)\implies b(T^jx)=b(T^jy)\quad \forall j\ge0.$$

The two possible strings are $\underbrace{00\ldots0}_{m}1$ and $\underbrace{11\ldots1}_{m}0$. The initial assumption is each value persists for $m$ readings and then changes. Distinct positions inside each run have distinct futures. Hence $|\operatorname{im}R|\ge2m$. Add the requirement that the length-$m$ runs can be entered immediately after the opposite value; if $|\operatorname{im}R|=2m$,

$$b(T^mx)=1-b(x),\qquad b(T^{2m}x)=b(x).$$

“The entire observable continuation is forced.” The table’s first three headings are Persistence $m$, Minimum predictive states, Reversal after; fourth heading starts “Re” and is cropped; visible rows $(1,2,1,2),(2,4,2,4),(3,6,3,6)$, with overlay on the third row's second value. Fourth heading unresolved.

### G00242 — 136–138s (partial)

“Variation within an input. The same input can give different outputs.” “Imbalance across outputs. Some outputs accumulate more input probability than others.” Both terms nonnegative; exact recovery requires both vanish under the equal-cardinality setup described by the report.

$$C=0\iff\text{the output forces the input}.$$

Reported Lean verification uses the existing Obelisk recovery theorem, applies to stochastic and deterministic maps; equal finite input/output cardinalities require a permutation.

For binary affine operations with independent noise uniformly distributed over a linear subspace,

$$H(X\mid Y)=\log_2\left(1+\frac{(N-1)C}{S}\right),\qquad
2^{H(X\mid Y)}-1=\frac{(N-1)C}{S}.$$

For 0 through 7 bits the ratio is 0,1,3,7,15,31,63,127. “The formula also holds more generally when conditional outputs are uniform on equally sized supports and the marginal output is uniform on its attained support. It does not hold for unrestricted probability distributions.” Progressive replacement: $S_j=2^{-\min(j,k)}$. Table continuation horizontally clipped.

### G00269 — 178–180s (partial)

“Number the word coordinates starting at zero. Flip the zeroth bit. For every subsequent active coordinate, XOR in the previous original coordinate.”

$$(u_0,u_1)\longmapsto(1\oplus u_0,\;u_1\oplus u_0),\qquad
00\to10\to01\to11\to00.$$

$$P^2(u_0,u_1)=(u_0,1\oplus u_1),\qquad P^4=I.$$

| Independent directions $r$ | Cycle length | Exact paid changes |
|---:|---:|---|
|1|2|$k$|
|2|4|$k+1$|
|3|4|$k+2$|
|4|8|$k+3$|
|5|8|$k+4$|
|6|8|$k+5$|
|7|8|$k+6$|
|8|16|$k+7$|
|15|16|$k+14$|
|16|32|$k+15$|

The cycle length is the smallest power of two strictly greater than $r$. “An order-four permutation alone does not establish a physical rotation.” Verification: four nonidentity permutation types (one transposition, one three-cycle, two transpositions, one four-cycle) checked 159,744 record representatives each, zero violations in visible right column; total 638,976. Five native .obl constructions, 448 input evaluations. General displacement bound, rigidity theorem and permutation entropy theorem written proofs; Lean formalization and external priority verification outstanding. Right heading “Bound violati…” cropped; raw diagram starts “Which words move” then “Entropy and prediction error” and continues below overlay.

### G00283/G00285 — 196–198s and 198–200s

Same unconditional entropy and complete exact cost curve; distinct conditional entropy after best admissible free partial observation. Two models have identical cost

$$C(w)=\begin{cases}k&w=k,\\\max(0,2k+1-w)&w>k,\end{cases}\qquad
C_{\mathrm{zero}}(w)=\begin{cases}2k-w&1\le w\le k,\\\max(0,2k+1-w)&w>k.\end{cases}$$

For $k=10$, widths 10,11,12,13,15,17,19,20,21 both have costs 10,10,9,8,6,4,2,1,0. “This falsifies an unrestricted extension of the previous inverse theorem.” Plateau locations recover group sizes within disjoint construction family but sharing conceals organizations. With free XOR/constants, unrestricted decoder, exactly $k$ record bits,

$$H_{\min}(M)=\frac{k+1}{2},\qquad H_{\min}(P)=h_2(2^{-k-1}).$$

| Answer width | Selector uncertainty | Rare reversal uncertainty |
|---:|---:|---:|
|2|1.500 bits|0.543564 bits|
|3|2.000 bits|0.337290 bits|
|5|3.000 bits|0.116115 bits|
|10|5.500 bits|0.006075 bits|
|20|10.500 bits|≈0.0000107 bits|
|50|25.500 bits|≈0.0000000000000233 bits|

$$G_M=\frac12+2^{-k-1},\quad G_P=1-2^{-k-1},\quad \frac{\varepsilon_M}{\varepsilon_P}=2^k-1.$$

| $k$ | Selector error | Rare reversal error | Exact ratio |
|---:|---:|---:|---:|
|2|37.5%|12.5%|3|
|3|43.75%|6.25%|7|
|4|46.875%|3.125%|15|
|5|48.4375%|1.5625%|31|
|7|49.609375%|0.390625%|127|
|10|49.95117%|0.04883%|1,023|
|13|49.99390%|0.00610%|8,191|

“The prime members are interesting, but the theorem holds equally for composite members. This result alone supplies no evidence of a special causal role for primes.” Objective distinction $k=2$: selector bit and first bit of $A$: 1.5000 bits remaining, 37.5% whole-answer success; both bits of $A$: 1.5488 bits, 62.5% success; same width and cost. Incompatibility reported for all $k\ge2$. G00283 last heading “Whole-answer su…” clipped, G00285 lower edge overlay where next table starts.

### G00294/G00295 — 210–212s and 212–214s

[8:47 AM close, new answer Worked for 6m 13s]

“The entropy connection has yielded a stronger theorem, a simpler proof, and a generalization into finite geometry. The previously outstanding computational lower bound now passes Lean against the actual Obelisk circuit definitions.”

One Event and the Cost of Recovery (five-page mobile report):

$$D=\prod_{j=1}^{b}x_j,\qquad Y_i=(u_i\oplus D)c_i,\qquad E=\prod_{i=1}^{d}Y_i.$$

“Are all the answers one?” With $n=b+2d$, positive record width $w$,

$$C_E(w)=\begin{cases}n-w-1&w\le2d,\\\max(0,n-w)&w>2d.\end{cases}$$

The full vector follows the same curve for $w\ge d$. For four controls/two answers, width 1–8 event costs 6,5,4,3,3,2,1,0; vector impossible at 1, followed by 5,4,3,3,2,1,0.

Take a $b$-dimensional affine subspace of an $n$-dimensional binary space; remove one point, insert one outside, ask membership. For $2\le b<n$,

$$C(w)=\begin{cases}n-w-1&1\le w\le n-b,\\\max(0,n-w)&w>n-b.\end{cases}$$

$$G=\{0\}\cup\{e+z:z\in Z,\ z\ne0\},\qquad e\notin Z.$$

Fix one factor of each change gate to its value at distinguished point. Record affine on a space of dimension at least $n-s$; record kernel $K$ has dimension at least $n-s-w$; every member of $K$ must be accepted. Two distinct nonzero accepted elements sum to rejected element; $\dim K\le1$. Remaining geometric argument rules out single surviving direction if $s<b-1$. “This is precisely the failure of force that produces the plateau.” The hyperplane example follows in G00293, which independently covers G00294 bottom overlay.

### G00311 — 232–234s

8:27 AM close: “The unrestricted P versus NP problem remains open. The present advance is an exact shared-computation theorem for the specified family and its explicit composition with the Fano, entropy and F18 results.”

Worked for 8m 49s. “The shared computational cost theorem is now formally proved in Lean, end to end within the specified circuit model.” Previous written argument plus eight supporting lemmas, concern arbitrary intermediate reuse and mixing now reported closed. *The Exact Shared Cost* seven-page mobile report; Complete Lean formalization; Independent signature and axiom audit (visible link labels).

Supply any finite collection of independent blocks of binary inputs, block $i$ with $m_i$ inputs and conjunction

$$Y_i=\prod_{j=1}^{m_i}x_{ij},\qquad Q=AY.$$

Original binary expression operations, `other` free and `change` paid:

$$MC(AY)=\sum_{i:A_{\cdot i}\ne0}\max(m_i-1,0).$$

Proof includes arbitrary finite numbers of blocks/output questions, unequal dimensions, arbitrary overlap, arbitrary sharing and reuse of intermediate computations, empty/repeated output rows, empty/singleton input blocks, lower bound and attaining construction. Final declaration displayed as `IsLeast` theorem; trailing sentence partly overlaid and not reconstructed here. This is a historical report, not an independently built certificate.
