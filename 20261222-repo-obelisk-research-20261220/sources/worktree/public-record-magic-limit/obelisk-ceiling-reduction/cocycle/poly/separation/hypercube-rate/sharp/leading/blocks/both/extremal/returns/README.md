# Overlapping returns on the signed cube

**The unrestricted leading constant remains open.** There is a strict improvement on the previous upper endpoint, a negative return coefficient at orders proportional to the number of qubits, and an exact obstruction to predicting the eighth moment from the first six.

$$
 e^{-1/2}\le\liminf_{r\to\infty}\sqrt r\,G_2(B_r)
 \le\limsup_{r\to\infty}\sqrt r\,G_2(B_r)
 \le(1-10^{-10})\sqrt e.
$$

The improvement is only about $1.65\cdot10^{-10}$. Its significance is that **near saturation of the old rotation estimate is impossible**. The upper bound is a [written proof with Lean-checked inequalities](Bound.md). No persistent quantum advantage over $e^{-1/2}$ was constructed.

[Interactive six-panel experiment](explore.html) · [Return proofs](Paths.md) · [Unrestricted bound](Bound.md) · [Lean results](Probe.lean) · [Axiom audit](audit.txt)

![Square products and return signs](overview.png)

## Setting

In the complex-normalized game the law is chosen before the common unit state. $G_2(B_r)$ optimizes the law on the full shell. $E_r$ uses uniform incident edges. The [earlier comparison](../../../../README.md) gives $0\le E_r-G_2(B_r)\le60/r$ and $\sqrt r E_r\ge p_r=(1-1/r)^{(r-1)/2}$ for $r\ge2$. Odd $r$ suffice by the [dual reduction](../../README.md). For odd $r$ put $M=2^{r-1}$. The [one-component reduction](../README.md) gives three equal descriptions
$$
 \sqrt r E_r=\max_\sigma\frac{\|K_\sigma\|}{M\sqrt r}
 =\max_{\sigma,\|u\|=1}\frac{|\langle u,K_\sigma u\rangle|}{M\sqrt r}
 =\max_{\|u\|=1}\frac{\sum_{i\sim j}|\langle u,P_{ij}u\rangle|}{M\sqrt r}.
$$
Here $K_\sigma=\sum\sigma_{ij}P_{ij}$, $P_{ij}=X_i Z_{B_j\setminus\{i\}}$, and $B_j$ is the neighborhood of an odd vertex on the even side of the cube. All incidence signs are freely optimized. The state allows arbitrary entanglement. Loop queries and future sign flips belong to the separate recovery problem.

## Return length matters

| Length | Exact result for the quantum operator |
|---|---|
| 4 | Each face product contributes 24. |
| 6 | Face pairs sharing an edge contribute 96 each. An induced hexagon contributes zero. Only flat signings maximize this moment. |
| 8 | Two signings agree through length six but differ by $-466944$ at eight for every odd $r\ge5$. Omitting disjoint square pairs reverses the prediction. |
| 10 | A four-square boundary has coefficient $-7680$. Its two order counts are $1810560$ and $1818240$. |
| $16\le 2k\le\gamma M$ | For each fixed $0<\gamma<1$, every such even order has a negative coefficient for all sufficiently large odd $r$. |
| $2k/M\to s<\log2$ | For every signing the raw unnormalized trace root overestimates the norm by a factor bounded away from one, diverging when $s=0$. |

The signed adjacency test in [Bound.md](Bound.md) uses a different matrix on the labels. Its squares control the joint fourth and sixth moment deficits. A polynomial minorant gives mean singular value at least $0.62375+0.192/r^2$. A sequence saturating the rotation bound would have nearly constant edge magnitudes and force this mean down to at most $e^{-1/2}$.

## Verification and scope

[Lean version](lean.txt) · [32 new declarations and two imported checks](probe.txt) · [native operator and finite recovery](native.txt) · [five-direction collision](eight_native.txt) · [native requests and digests](overlap/) · [inherited replays](replay.log) · [canonical queries](canon.txt) · [signatures](sig.txt).

* [Packed.lean](Packed.lean) checks the sign recurrence on four-, six- and ten-edge examples by kernel reduction. [Probe.lean](Probe.lean) adds eighth-order counts, the potential and loop recovery equivalence, a scalar collision decoder, trace averaging and the two-step inequalities. [Moments.lean](Moments.lean) checks the spectral and stability arithmetic under explicit hypotheses. The combinatorial classifications, asymptotic packing, spectral translations and full operator bounds are written deductions.
* [Word recurrences](witness.txt), [signed adjacency checks](tests.log), [eighth-order enumeration](eight.txt), [direct integer Pauli propagation](direct8.txt), [packing](pack.txt) and [two-step checks](strip.txt) are computational evidence. The previous floating spectrum replay matched its saved output, including residuals. NumPy emitted warnings at an auxiliary orthogonality multiplication. [Independent exact integer checks](integer.txt) verified both identities. The conclusions use no floating eigensolver.
* [Run script](finish.sh) uses the read-only Lean cache, local outputs, one file per invocation, Python with NumPy and SciPy, Node and macOS sips. [Visual checks](visual.txt) use a mock DOM and exercise all 32 signatures, the Hilbert projections and both orders. The interactive page is self-contained.

## 1. What the record forced

With the cube and Pauli representation fixed, the indexed square products determine every loop sign and every signed trace. Operator order supplies a second sign for each word. At sixth order exactly the overlapping face pairs survive in addition to the constant and single-face terms. At arbitrary depth, explicit square contributions from the final two factors of the squared Hamiltonian are bounded after normalization by $3(r-1)/M$.

## 2. What it did NOT force

Face count loses adjacency. At $r=3$ two negative faces give $\tau K^4=360$ in either arrangement. Opposite negatives give $\tau K^6=12384$ and adjacent ones give $12768$. For the two parallel sign flips in [Paths.md](Paths.md) at $r=5$, both moment triples are $(80,16736,5002496)$ and the eighth moments are $1815659264$ and $1816126208$. Even with all faces known, the ten-letter monomial has both positive and negative operator orders. A negative Fourier coefficient does not establish nonflat optimality. The phase convention, probes, smoothing parameter, perturbation and trace length are supplied choices. The real Walsh rival uses a different phase restriction.

## 3. Exact minimum repair

For the three-dimensional fourth-to-sixth query one bit records whether the minority pair is opposite, with a fixed default for monochromatic classes. A collision rules out zero bits. For the two marked-edge instances the distance-three bit is likewise necessary and sufficient. The two native engines verify both finite problems.

For arbitrary future closed walks, the minimum record is the attained square-sign signature. With $Mr$ edges and $2M$ vertices the exact fixed-length cost is $Mr-2M+1$ bits. Fix a spanning tree by setting one root sign then propagating vertex multipliers. All non-tree bits remain free, and every assignment occurs. The fundamental loop at each non-tree edge recovers that bit. Decode by multiplying normalized edge signs along a query. Equivalently choose a basis of square rows by binary elimination, since the integration theorem shows that their common kernel is exactly the gauge group. The same lower bound holds for all future sign flips followed by a test for maximum sixth moment. Multiplying by one candidate's pattern singles out its gauge class. A present norm alone need not separate these classes.

## 4. Next foundational reduction

Let $k=Mr$, $\rho_k=K_\sigma^{2k}/\operatorname{Tr}K_\sigma^{2k}$. Keep the signs in this entire prefix. The [two-step grouping](Paths.md) gives an equivalent remaining target
$$
 \limsup_{r\to\infty,\ r\ \mathrm{odd}}\ \max_\sigma
 \frac{2}{M^2r}
 \sum_{\{(i,j),(h,l)\}: i\notin B_l,\ h\notin B_j}
 \sigma_{ij}\sigma_{hl}\operatorname{Tr}(\rho_k P_{ij}P_{hl})\le e^{-1}.
$$
The sum is over unordered edge pairs with both cross incidences absent. A fixed positive violation on an unbounded odd subsequence gives a nonvanishing advantage. The remaining question is how the signed long prefix correlates these commuting pairs.
