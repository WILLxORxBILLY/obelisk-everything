# Signed extremal states on one odd-cube component

**The unrestricted constant is still open.** The new unrestricted Lean bound is
$$
\boxed{e^{-1/2}\le\liminf\sqrt r\,G_2(B_r)
\le\limsup\sqrt r\,G_2(B_r)\le e^{1/2}.}
$$
The upper endpoint drops from $\sqrt3=1.732051\ldots$ to $\sqrt e=1.648721\ldots$. The finite result is $p_r\sqrt r E_r\le1$ for every $r\ge1$, with $E_r$ the uniform incident-edge optimum and $p_r=(1-1/r)^{(r-1)/2}$, $p_1=1$.

The component reduction is exact in both directions. For a new entangled family containing a gate on **every pair at distance two**, the optimal gain over the scaled product value is $p_r/(4r)+O(r^{-2})$ even after optimizing over every real angle. This is a written theorem for the family. It rules out a persistent gain from that circuit.

[Interactive signed graph, future probes, 3D Hilbert projection and circuit](explore.html) · [All-angle proof](Layer.md) · [Lean reduction](Reduction.lean) · [Final theorems](Probe.lean) · [Audit](audit.txt)

![Unrestricted interval and finite witness](overview.png)

## Definitions and inherited facts

$r=n+1$ in the Lean files. The full register has $2^r$ qubits with $Z_i$ on the left and $X_{H_y}$ on the right, where $H_y$ is the open neighborhood in the binary $r$-cube. An edge requests an anticommuting pair $i\in H_y$. A single unit state is common to all requests, with modulus of each inner product as its response. For the full pair game the law is chosen before the state and may assign mass to any distinct pair. No changes of state or further observations are available inside a play.

The [previous comparison](../../../README.md) gives $0\le E_r-G_2(B_r)\le60/r$ and a product witness with scaled uniform payoff $p_r$. The [preceding reduction](../README.md) shows odd $r$ suffice for convergence to $\alpha=e^{-1/2}$. It also shows that requiring full depth in both descriptions preserves the odd-dimensional supremum. All new results below use the complex-normalized game. The real fixed-weight Walsh collapse has a different comparison and phase constraint.

## A universal rotation bound

**Lean** · [Walk.lean](Walk.lean), [Ceiling.lean](Ceiling.lean).

In the realification of the Hilbert space put $L_x=Z_x u$ and $R_y=i X_{H_y}u$. Both lists are unit vectors, and $\langle L_x,R_y\rangle_{\mathbb R}$ vanishes off edges. Its absolute value on each edge is exactly the desired response. The next inequality needs only this support and the unit norms.

Start arrays $A=0,B=R$. Process each direction $j$ once. For $y=x\oplus e_j$ rotate the pair $A_x,B_y$ by
$$
(A_x,B_y)\longmapsto(cA_x+t\sigma_{xj}B_y,
                          cB_y-t\sigma_{xj}A_x),\qquad c^2+t^2=1,
$$
where $\sigma_{xj}$ aligns $\langle L_x,R_y\rangle$. Each step preserves the total squared norm of both arrays. In $A_x$ a path from the initial $R$ list has switched arrays an odd number of times. Its switched directions are all distinct. To contribute to the projection on $L_x$ it must have switched exactly once. The kernel implements this by induction on a finite set of directions, controlling the projections at every pair of labels that agree on already processed coordinates. Hence
$$
\sum_x\langle L_x,A_x\rangle
=c^{r-1}t\sum_{x,j}|\langle L_x,R_{x\oplus e_j}\rangle|
\le 2^r .
$$
For the last inequality expand $\sum_x\|L_x-A_x\|^2+\sum_x\|B_x\|^2\ge0$. Take $t=1/\sqrt r$, $c=\sqrt{1-1/r}$. This proves the finite bound for every state, signing and dimension. The uniform law gives the upper bound on the optimized law, and $p_r\to\alpha$. The proof uses no assumption about factorization or entanglement.

## From the eigenvector to a single real operator

**Lean** · [Gauge.lean](Gauge.lean), [Split.lean](Split.lean), [Reduction.lean](Reduction.lean), [Probe.lean](Probe.lean).

For odd $r$ let $A$ be binary adjacency. Over $\mathbb F_2$, $A^2=I$ by counting common neighbors. Multiplication by $A$ permutes basis labels. Transform a wavefunction by $f(x)=i^{|x|}u(Ax)$. A move $X_{H_y}$ becomes a flip of bit $y$. The ratio of phases cancels the imaginary Pauli normalization, leaving a real coefficient independent of the flipped bit. The theorem `extremalEquation` starts from the attained signed eigenvalue of [Peak.lean](../Peak.lean) and proves the transformed eigenvector equation including nonzeroness.

Split labels by cube parity and delete one coordinate on each side. A component has $M=2^{r-1}$ qubits indexed by $I=\{0,1\}^{r-1}$. Its stars are $B_i=\{i\}\cup\{i\oplus e_j:1\le j<r\}$. Writing $S\subseteq I$ for a configuration, the real component matrix is
$$
 (K_\sigma f)(S)=\sum_i W_i(S) f(S\triangle\{i\}),\qquad
 W_i(S)=\sum_{j\in B_i}\sigma_{ij}(-1)^{|S\cap(B_j\setminus\{i\})|}.
$$
All $Mr$ signs are freely chosen. The sign convention in Lean is $\sigma=-i b$ for $b\in\{i,-i\}$. Independence of $S_i$ makes $K$ symmetric. The full transformed matrix acts as a sum of two copies on distinct factors, with independently restricted signings. The exact normalization in three equal descriptions is
$$
 \sqrt r E_r
 =\frac{\max_\sigma\|K_\sigma\|}{M\sqrt r}
 =\frac{1}{M\sqrt r}\max_{\sigma,f\ne0}
   \frac{|\sum_S\overline{f(S)}(K_\sigma f)(S)|}{\sum_S |f(S)|^2}.
$$
The spectral norm reading uses the Hermitian variational principle. Lean proves the two-way bound for the quadratic form. The upper direction sums over the slices of a possibly entangled extremal vector. The reverse direction copies any half signing and lifts $f\otimes f$ through the inverse permutation and phase. The quadratic form doubles after normalization. The proof applies even to unnormalized $f$, including zero. In `exactHalf`, `count (Dim n)` equals $2Mr$. The final theorem `equivalence` gives convergence to $\alpha$ **if and only if** for each $a>\alpha$, eventually on every odd dimension all component forms obey the bound $aM\sqrt r\|f\|^2$.

## Exact finite checks

| $r$ | Product maximum | Earlier certified power witness | New certified scaled uniform result |
|---:|---:|---:|---:|
| 3 | 0.66666667 | 0.989739 | **1 exactly** |
| 5 | 0.64000000 | 0.753257 | **strictly above 0.75622963** |

These are uniform-edge results. The earlier entries are from [the replayed certificates](certificates.txt). They do not determine the finite optimum over laws.

**Three directions.** Independent row and column sign changes act by unitary conjugations. A row sign change uses a diagonal character $(-1)^{S_i}$. A column sign change uses translation by $B_j$ followed by row corrections, since the component incidence matrix $I+A_{r-1}$ squares to the identity over the binary field. Fix a spanning tree of the bipartite incidence graph to positive. The remaining $12-8+1=5$ signs classify the 4,096 signings into 32 classes of size 128. [certify.py](certify.py) enumerates all signings, constructs each representative matrix and checks $48I-K^2\succeq0$ by exact rational elimination. A zero pivot requires a zero remaining row. The matrix is singular in exactly one class. Thus $\max\|K\|^2=48=M^2r$. [Pivots and representatives](three.json).

**Five directions.** The all-positive matrix commutes with translations by even vertices and coordinate permutations. The orbit calculation verifies the parity masks under generators and constructs a 151-dimensional invariant space. Ordinary powers starting at the origin mix two nearly degenerate complement sectors. An integer Chebyshev recurrence $v_{t+1}=2Kv_t-729v_{t-1}$, $v_0=e_0$, $v_1=Ke_0$, then projection under complement selects the larger lower bound in the odd sector. A rounded integer vector gives [the witness](five.json). The decimal search has no role in the final comparison.

[direct.py](direct.py) independently expands the vector, undoes the gauge, and sums each of the 80 original Pauli terms on all 65,536 amplitudes with integers. All imaginary parts vanish. Every numerator is identical. The exact unscaled Rayleigh quotient is
$$
 \frac{665129784507339338922663044000}{24583726730311870179071435293}.
$$
Dividing by $16\sqrt5$ gives $0.756229633292528\ldots$. [Direct receipt](direct.txt) · [filter history](certify.txt). Lean checks the final scalar inequality in `scalarFive`. The matrix enumeration and witness evaluation are Python certificates. The [SciPy experiments](spectra.txt) include residuals in [spectra.json](spectra.json) and support no claim of global optimality at $r=5$.

## Why absolute matrix powers fail at short lengths

**Lean.** [Frontier.lean](Frontier.lean) and [Component.lean](Component.lean) give a signed test function supported on the configurations at distance exactly $k$ from the origin whose flipped sites have disjoint stars. Each valid walk to such an endpoint uses each of these sites once. Previously flipped bits cannot affect the next coefficient. Thus all orders have identical product sign. The terminal sign cancels it. A path that backtracks cannot arrive in time. An invalid set cannot become valid by adding elements.

Each previously used site excludes at most $r^2$ sites. For nonnegative $C,b$ with
$$ b+kr^2 C\le\sum_i\min(C,|W_i(\varnothing)|), $$
`componentBarrier` gives $|f|\le1$ and $(K^kf)(\varnothing)\ge b^k$. In particular `positiveOrigin` for the flat signing gives
$$
 \frac{\|K^k\|_{\infty\to\infty}^{1/k}}{M\sqrt r}\ge\frac{\sqrt r}{2}
 \quad(1\le k,\ 2kr^2\le M).
$$
The displayed norm interpretation follows by testing the constructed bounded vector. Thus even taking absolute row sums **after** an exponentially long signed power can give a useless upper estimate.

**Stronger written consequence, all signings.** Write $|K^k|$ for entrywise absolute value after taking the signed power. Average its row sums over a uniform origin. At each origin all orders of a valid endpoint contribute with the same sign. The syndrome bits $((-1)^{|S\cap B_j|})_j$ are independent uniform signs by binary invertibility. For centers with disjoint stars the absolute initial weights are therefore independent copies of $|\epsilon_1+\cdots+\epsilon_r|$ with independent fair $\epsilon_i$. Their mean is $\mu_r=r\binom{r-1}{(r-1)/2}/2^{r-1}$ by conditioning on all but one bit and using symmetry. Greedily there are at least $(M-kr^2)^k$ ordered choices provided $kr^2<M$. Testing the symmetric absolute matrix against the constant vector gives
$$
 \frac{\rho(|K^k|)^{1/k}}{M\sqrt r}\ge
 (1-kr^2/M)\frac{\mu_r}{\sqrt r}.
$$
For $k=o(M/r^2)$ the lower limit of this **upper estimator** is at least $\sqrt{2/\pi}=0.79788456\ldots$ by the central binomial asymptotic. This is no lower bound on the actual signed optimum. It also rules out sharp positive diagonal reweightings of the absolute power in this range, because any such row bound dominates its spectral radius.

## A circuit using all distance-two pairs

[Layer.md](Layer.md) contains the construction, exact contraction, all-angle localization and remainder proof. In the real basis start from the tilted product optimizer, use its rotated frame and apply the commuting pair gates $\exp(i\theta A_iA_j)$ with $A=(X+Y)/\sqrt2$ on every distance-two pair. Each star has internal interactions on every pair and couples to the outside through every triple. With $\theta=a/r^2$, the signed scaled value is $p_r[1+(a-a^2)/r]+O(r^{-2})$ uniformly for bounded $a$. Optimizing over all real angles forces the folded $a$ to approach $1/2$. This gives an order $1/r$ improvement, while the [earlier dimer formula](../../../README.md) gives order $1/r^3$. The improvement vanishes.

![Angle-dependent gain and asymptotic correction](layer.png)

The new kernel lemma `pairLayer` handles a finite scalar Taylor bound. The all-angle theorem and circuit calculations are written mathematics. [Numerical contractions](layer.txt) and [angle checks](angles.txt) include independent state-vector checks at $r=3,5$ and numerical samples through $r=201$. The local searches on $[0,2]$ are illustrations. The global claim follows from the proof.

## Verification

[Lean 4.36.0](lean.txt) · [source audit](audit.txt) · [axiom receipts](probe.txt) · [prior fixture replay](replay.txt) · [canonical queries](canon.txt) · [native core](flux.txt) · [native local](native.txt) · [visual tests](visual.txt).

Run `bash finish.sh` from this directory with the shared read-only caches, NumPy, SciPy, Node and macOS sips. Each Lean invocation checks one file with one worker and warnings as errors, with local objects only. All eight files passed. The 61 new theorem and lemma checks use standard axioms only. The inherited fixture replays include the real Walsh rival, short-moment counterexamples, rank and law controls, prior block and dual constructions, and both native engines. The native local engine initially hit its 15-second limit on the 32-row repair. The [six-row lower witness](reduced.txt) passed and [both full-table retries](native.txt) passed. The visualization tests run the embedded JavaScript with a mock DOM. Its 3D panel displays the orthogonal projection onto the first three real Krylov vectors and reports the missing squared norm.

## 1. What the record forced

A common state and the cross-support zeros force the universal rotation bound. For odd dimensions the signed extremal eigenvector equation reduces to the real one-component quadratic test, with the product lift giving the reverse implication. In the single-angle family the two competing contributions to the first correction are $+a$ from the internal pairs and $-a^2$ from the external triples.

## 2. What it did NOT force

For the calibration problem take the record to be the per-coordinate histogram of absolute move weights at $r=3$. Every class has twelve ones and four threes per coordinate. The positive class attains scaled value 1 and the representative with a single non-tree sign switched fails. [flux.py](flux.py) checks the common histograms and [all square signs](flux.json). A histogram discards configuration labels. Keeping the full absolute table is stronger. At odd $r$, let $w=|W_i(\varnothing)|>0$. The comparison of $|W_i(B_j)|^2$ with $w^2+4$ recovers $\sigma_{ij}$ relative to the sign of the row sum, since the squared value is $w^2+4-4\sigma_{ij}\sum_l\sigma_{il}$. The remaining row ambiguity acts by conjugation.

The architecture, freely chosen incidence signs, law, fixed axis and angle, search vector and permitted future flips are supplied. The cutoff on absolute powers concerns one estimation method. An unrestricted obstruction or persistent advantage does not follow.

## 3. Exact minimum repair

For the two displayed classes with a present yes/no target, one distinguishing square sign suffices and zero bits fail. For the reusable problem allow every subsequent pattern of incidence sign flips and ask whether the resulting scaled uniform signed norm equals one. Under these operations the six square products multiply coordinatewise. Their product is positive, and the enumeration verifies the first five attain all 32 bit strings once. The target is true exactly when the future class equals the current class. Thus every pair of distinct classes can be separated by a future action. A refinement must have at least 32 values and five bits attain it. Decode by comparing the recorded five signs to the future five signs. Lean `minimalRepair` and `decodeMenu` prove this abstract cardinal and decoding claim via Obelisk recovery. Exact elimination and both engines verify the physical menu and the supplied finite labels separately.

## 4. Next foundational reduction

The remaining quantified question is whether for every $a>e^{-1/2}$, all sufficiently large odd $r$ and **all** signings have $\|K_\sigma\|\le aM\sqrt r$. A failure for a fixed $a$ on an unbounded subsequence gives a positive limsup gap by the earlier law comparison. The short-power result specifies a scale at which a proof using absolute matrices loses necessary cancellation. A way forward is to keep signs through overlapping return paths and exploit their square products before bounding absolute values. The angle theorem removes the entire equal-angle distance-two family from the search for a positive limiting gain. General correlated amplitudes and sign patterns remain unrestricted.
