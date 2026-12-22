# The hypercube pair game in both Pauli descriptions

**The unrestricted constant remains open.** The new Lean results show exactly why imposing full entanglement depth in both descriptions cannot settle it. That restriction preserves the whole state supremum on every odd cube, even for a nonuniform pair law. Odd dimensions suffice for the asymptotic problem. A stronger restriction on coherent expansions gives the sharp optimized limit $e^{-1/2}$.

**Every exact uniform maximizer would have to pass an exponential overlap test** if there were a fixed scaled improvement. I constructed a family that passes the test against products in both descriptions and has correlations bounded away from zero across every cut. Its limiting scaled signal is $e^{-1/2-2\lambda}$ for $\lambda\ge0$. Even at $\lambda=0$ the state stays far from products in both descriptions. The construction gives a failure of sufficiency for this two-description test. Its analysis below is a written proof.

[Interactive phase, 3D state, matching and cost plots](explore.html) · [Lean reduction](Probe.lean) · [Optimizer theorem](Peak.lean) · [Axiom audit](audit.txt) · [Exact phase data](exact.json)

![Finite phase collisions and the necessary coefficient cost](overview.png)

## Game and inherited inputs

Let $r=n+1$ in Lean, $m=2^r$, and $H_y$ be the $r$ neighbors of $y$ on the binary $r$-cube. There are $m$ physical qubits. The two lists of observables are $P_{0,i}=Z_i$ and $P_{1,y}=X_{H_y}$, where $X_S$ flips the bits in $S$. A single pure unit state serves every pair. The record consists of absolute pair entries $|\langle P_i u,P_j u\rangle|$. A law $w$ on distinct pairs is chosen before the state. The payoff is its weighted average. No further measurements or state changes are assumed. Signs for the Hermitian pair operators can be selected independently. This is the complex-normalized game.

Write $g(w)$ for the state supremum, $G_r=G_2(B_r)=\inf_w g(w)$ and $E_r$ for $g$ at the uniform law on the $M=mr$ incidences $(i,y)$ with $i\in H_y$. The [earlier comparison](../../README.md) gives

$$
0\le E_r-G_r\le 60/r,\qquad
p_r=(1-1/r)^{(r-1)/2}\le\sqrt r E_r\le\sqrt3,
\qquad p_r\to\alpha=e^{-1/2}.
$$

Here $p_1=1$. The exact scaled product maximum for uniform edges is $p_r$. Complex phases and unrestricted signings are allowed. The operator norm interpretation of the signed variational definition uses the Hermitian variational principle. The [earlier block result](../README.md) allowed arbitrary partitions with $\log K=o(r^{1/6})$ for the block size cap $K$. It cannot be applied directly to the new superpositions.

## Full depth in both descriptions costs nothing in supremum

**Lean.** [Parity](Parity.lean), [Active](Active.lean), [Depth](Depth.lean), [Walsh](Walsh.lean) and [Probe](Probe.lean), especially `twinMax` and `twinShell`.

Let $J=c Z_S X_{\rm all}$, where $S$ is the whole cube for odd $r$ and the plane $x_a=1$ for even $r$. Take $c=1$ for even $|S|$ and $c=\mathrm i$ otherwise. Each star meets $S$ oddly. Thus $J$ is a unitary involution anticommuting with every single observable. It preserves all pair entries. Projection onto one of $u\pm Ju$ preserves any strict lower bound on the weighted payoff after normalization, by the triangle inequality and the parallelogram identity. Individual entries can change during projection.

Within that sector every one-point mean vanishes. If a same-side entry vanishes, replace $u$ by $u+tP_iP_j u$. The two operators commute, their product preserves the sector, and the new unnormalized entry is $2t\|u\|^2$. One can keep all earlier nonzeros and the strict payoff test by taking $t>0$ sufficiently small. A finite induction gives nonzero entries on **every** same-side pair. For a product across a cut, the left entry across it would be the product of two zero means. The kernel proves this implication directly from the two-copy swap definition of block factorization.

For odd $r$ the binary adjacency matrix $A$ satisfies $A^2=I$ over $\mathbb F_2$. A diagonal entry counts $r$ walks, and between distinct sites the count is zero or two. The unitary involution

$$ D_{z,w}=2^{-m/2}(-1)^{z^T A w} $$

interchanges $Z_i$ and $X_{H_i}$. The right entries therefore give the same cut test on $Du$. This proves for every law that restricting to states with one necessary block of size $m$ in **both** descriptions preserves $g(w)$. This is equality of suprema. It gives no positive uniform separation from product cuts and does not assert attainment under this restriction.

**Even dimensions.** [Slice](Slice.lean) proves $E_{r+1}\le E_r$ for odd $r$. On the face with first coordinate zero, write a basis label in two layers as $(z,w+Az)$. A face star at $y$ changes $z$ by $Ae_y$ and the other layer by $e_y$, keeping $w$ fixed. The restricted operators on each sheet are exactly the smaller game. The triangle inequality sums the bounds with weights given by squared sheet norms. Averaging the face over cube automorphisms gives uniform edges. After scaling the extra cost is at most $\sqrt3/\sqrt r$. Hence an upper limit of $\alpha$ on odd cubes suffices. There is no inverse-adjacency assumption on even cubes.

## Coherent superpositions and exact optimizers

**Lean.** [Scan](Scan.lean), [Moment](Moment.lean), [Locality](Locality.lean), [SigningEdge](SigningEdge.lean), [Extent](Extent.lean), [Cost](Cost.lean), [Game](Game.lean) and [Peak](Peak.lean).

Let $H_b=\sum_{i\in H_y,y} b_{iy}Z_iX_{H_y}$ with $b_{iy}=\pm\mathrm i$. The sum runs over all incidences. For every state some signing attains $|\langle v,H_bv\rangle|=M\,\mathrm{payoff}_{\rm edge}(v)$. A branch is a product of unit spins followed by any complex linear isometry $U$ such that for every signing $b$ there is a signing $c$ with $H_b U=U H_c$. This includes the identity and, for odd $r$, $D$, which exchanges the endpoints and reverses signs. Let a normalized state have a finite expansion $v=\sum_a b_a u_a$ in such branches with $L=\sum_a|b_a|$. No orthogonality is needed. $L$ is a coefficient cost, distinct from the number of terms.

For $s>0$ set
$$
\theta(s)=\frac{s^2}4\log\frac{1+3s}{1+2s},\qquad
T_r(s)=\theta(s)\frac{2^r}{r^3}.
$$
Whenever $2r^3/2^r\le s^2$, the following hold.

* **Any state.** A uniform scaled payoff at least $p_r+3s$ implies $\log L\ge T_r(s)$ for every such expansion. See `barrier`.
* **Every exact uniform maximizer.** If $\sqrt r E_r\ge p_r+3s$, then every maximizing $x$ satisfies $|\langle x,u\rangle|\le e^{-T_r(s)}$ simultaneously for all branches $u$. See `attained`, `peakEigen` and `peakOverlap`. This conclusion requires optimality.

For the second claim, choose the signing aligned with $x$. The signed expectation at any unit vector has magnitude at most the unsigned optimum. Thus $x$ is an extremum of this Hermitian quadratic form and an eigenvector with eigenvalue of modulus $M E_r$. This step uses the Rayleigh theorem in Mathlib. Testing its powers against a branch yields an overlap bound even when no expansion of the optimizer is given.

### Proof of the common moment estimate

For a product branch before applying $U$, write $\mu_e$ for the modulus of its single edge expectation. The product theorem gives $\sum_e\mu_e\le M p_r/\sqrt r$. Each support is one star. At most $d=r^3$ edges meet it, by choosing a shared site, another center and a tip. In a word of length $q$, a position is isolated when no other support meets it. The absolute expectation of the word is at most the product of $\mu_e$ over isolated positions. The Lean proof tracks each spin under the entire word, including repeats.

For $t>0$, scan the word in each direction. At a position use factor $\mu_e+t$, adding $1/t$ if it conflicts with an earlier position in that scan. The two factors multiply to at least $\mu_e^2$ at an isolated position and at least one elsewhere. AM–GM bounds the word by the average of the two scan products. At each extension there are at most $qd$ charged choices. Reversal preserves the word sum. Hence
$$
\sum_{|w|=q}|\langle f,H_w f\rangle|
\le (\textstyle\sum_e\mu_e+Mt+qd/t)^q.
$$
Use $q=2k$ and Hermiticity. Intertwining gives the same bound on the norm of $H_b^k u$ for every branch, with exponent $k$. For $k$ a power of two, repeated Cauchy–Schwarz bounds $|\langle v,H_bv\rangle|^k$ by $\|H_b^k v\|$. Take $t=s/\sqrt r$ and the largest dyadic $k\le ms^2/(2r^3)$. The branch norm is at most $[m\sqrt r(p_r+2s)]^k$. The winning expectation is at least $m\sqrt r(p_r+3s)$. Apply the triangle inequality for expansions or move the power to the exact eigenvector for overlaps. The ratio to power $k$ is at least $e^{T_r(s)}$ since $p_r\le1$ and $k\ge ms^2/(4r^3)$.

### Optimized law and remaining equivalence

Let $G_{r,L}$ be the infimum of the restricted state supremum over **all** laws. For $L\ge1$, the earlier product seeds for nonincidences and the two axis products for same-side requests are admissible. In Lean `blockRest` charges total nonedge mass at most 20 times the restricted supremum. The equal spinor realizes $p_r/\sqrt r$ on every incidence. Thus
$$ \sqrt r G_{r,L}\ge p_r/(1+20p_r/\sqrt r). $$
The uniform law supplies the upper bound. The theorem `sharpCoherent` proves
$$
1\le L_r,\quad \log L_r=o(2^r/r^3)
\quad\Longrightarrow\quad \sqrt r G_{r,L_r}\longrightarrow e^{-1/2}.
$$
The same limit for the restricted uniform law follows by squeezing. `exactTest` proves the following equivalence in the unrestricted signed game. The limit is $\alpha$ if and only if for every $s>0$, eventually on odd cubes there is no unit vector that simultaneously

1. has full depth in both descriptions,
2. has no allowed expansion with $L\le e^{T_r(s)/2}$,
3. achieves scaled uniform payoff strictly above $p_r+3s$.

The second property follows from the third for sufficiently large $r$. The equivalence isolates the unresolved states. It does not exclude them.

### Extension to coherent sums of entangled blocks

**Written consequence.** Allow each branch its own partition of block size at most $K$, arbitrary entanglement in each block and the same isometries as before. A star touches at most $rK$ sites after adjoining all their blocks. At most $Kr^3$ other edges can share a block with this star. Isolation in this enlarged relation factors the expectation across blocks exactly. Use the prior block upper bound $\alpha+o(1)$ in place of $p_r$ and replace $d$ by $Kr^3$. At fixed positive gap the dyadic order is now $\Omega(m/(Kr^3))$. The same argument gives the optimized limit $\alpha$ whenever $\log K=o(r^{1/6})$ and $Kr^3\log L=o(m)$. This also gives an exponentially small overlap requirement against individual such blocks at a putative optimal excess, with exponent of order $m/(Kr^3)$. The Lean branch predicate above uses single spins.

## Finite phase collisions

**Integer replay and a Lean scalar check.** Let $P=((1,h)/\sqrt2)^{\otimes m}$ with $h=(s+\mathrm i t)/c$. For these odd dimensions $J=Y^{\otimes m}$ and it commutes with $D$. Normalize
$$
P+\sigma JP+\zeta(D\bar P+\sigma JD\bar P).
$$
All one-point means vanish and every same-side pair entry is nonzero. The table reports $\sqrt r$ times this state's **uniform** payoff. These are lower witnesses for $E_r$ only. No finite optimality over laws or all states is inferred.

| $r$ | $(s,t,c)$ | $\sigma$ | $\zeta$ | score | score with $-\zeta$ | product maximum |
|---|---|---|---|---:|---:|---:|
| 3 | (4,3,5) | −1 | −1 | 0.85862043 | 0.43252007 | 0.66666667 |
| 5 | (273,136,305) | +1 | (−3+4i)/5 | 0.64038401 | 0.63960228 | 0.64000000 |

[exact.py](exact.py) uses integers and fractions for each decision. Delete the parity coordinate to identify either half with an $(r-1)$-cube, of size $h_0=m/2$. Then $D$ swaps the halves and applies the smaller Walsh kernel with matrix $A_0=I+A_{r-1}$ to each. Both halves of each branch coincide. With common scale $(2c)^{h_0}$ their amplitudes at $a$ are
$$
2^{h_0/2}c^{h_0-|a|}(s+\mathrm i t)^{|a|},\qquad
(c+s-\mathrm i t)^{h_0-|A_0a|}(c-s+\mathrm i t)^{|A_0a|}.
$$
Applying $J$ on a half complements the input and multiplies by $(-1)^{|a|}$ here. The full matrix elements are products of the half matrix elements. This reduces the largest enumeration to $2^{16}$ labels. Cube isometries make the edges equivalent. For same-side tests in one half, the distinct distances are 2 for $r=3$ and 2 or 4 for $r=5$. Across halves the matrix elements only require one-point matrices from each half. The smallest absolute pair entries on the winning rows exceed 0.1257 and 0.1649 respectively. [Probe](Probe.lean) checks the four rational inequalities against $p_r^2$ after squaring. The matrix enumeration is in Python.

[The dense calculation](four.py) checks the smaller cube. [half.py](half.py) uses the ideal product angle $\arcsin(1/\sqrt r)$ and numerical generalized eigenvalues. Its projected maxima at that angle are 0.87061519 and 0.64039310. The [interactive plot](explore.html) uses these matrices. Its rotatable Bloch coordinates come from Gram–Schmidt on the two sector vectors. They describe the entire state in their two-dimensional span.

## An entangled family beyond the two product descriptions

**Written proof, with numerical and combinatorial checks.** For odd $r$ tending to infinity choose a fixed translation $a$ of weight four and match $i$ with $i+a$. Partners are in the same parity half and no star contains both. This is deliberate. All uniform edge operators act inside a single half. Entanglement solely between halves can be discarded by taking reduced states. The two halves give identical games, so a product of two maximizing half states attains the full uniform maximum by convexity on the marginals.

Put $t=1/\sqrt r$, $s=\sqrt{1-1/r}$, $f=(1,s+\mathrm i t)/\sqrt2$ and $g=Zf$. With $p=\lambda/r+1/r^2$, $\lambda\ge0$ fixed, take $A_1=\sqrt{1-p}$, $B_1=\sqrt p$. For all sufficiently large odd $r$ define
$$
F=\bigotimes_{\text{matched pairs}} (A_1 f\otimes f+B_1 g\otimes g),\qquad
w=\frac{(I+J)(F+D\bar F)}{\|(I+J)(F+D\bar F)\|}.
$$
The single spins have $X,Y,Z$ means $x=(1-2p)s,(1-2p)t,0$. Within a pair the $ZZ,XX,YY$ means are $2A_1B_1$, $q=s^2-2A_1B_1t^2$, $y=t^2-2A_1B_1s^2$. Since each star meets separate pairs, every diagonal branch gives the same scaled signed signal $p_r(1-2p)^r$ for $-\mathrm i Z_iX_{H_y}$. Duality exchanges endpoints and reverses the sign, complex conjugation cancels this reversal, and $J$ preserves every pair operator.

To control interference, consider any Pauli of support at most $2r$ needed for the norm or pair tests. For a branch and its $J$ partner, at least $m/2-2r$ untouched pairs give a bound $|y|^{m/2-2r}$, using duality first for the dual pair of branches. In the $X$ basis the amplitude 1-norm of $F$ is at most $[(A_1+B_1)(1+t)]^{m/2}$ by the triangle inequality on each pair. The maximum amplitude of $D\bar F$ in this basis is at most $[(A_1+B_1)/2]^{m/2}$ since its entries are permuted computational amplitudes. Paulis act by phases and permutations in this basis. Write
$$
\beta=(A_1+B_1)^2(1+t)/2,\qquad
\eta=3\max\{|y|^{m/2-2r},\beta^{m/2}\}.
$$
The norm squared divided by four differs from one by at most $\eta$, and the normalized unscaled expectation differs from the diagonal mean by at most $2\eta/(1-\eta)$. Here $\beta\to1/2$ and $y\to0$. The absolute value is 1-Lipschitz. Therefore
$$
\sqrt r\,\mathrm{payoff}_{\rm edge}(w)\longrightarrow e^{-1/2-2\lambda}.
$$

**Quantitative depth.** All one-point means vanish by $J$. For any two distinct left sites the primal diagonal $ZZ$ contributions are nonnegative. Dual diagonals give $X$ on a symmetric difference of two stars. Each whole pair there contributes $q$, each single contributes $x$, with at most $2r$ spins total. The same estimate holds on the right. Thus both absolute same-side correlations are at least
$$
\tfrac12\min(x^{2r},q^r)-2\eta/(1-\eta)
\longrightarrow \tfrac12 e^{-1-4\lambda}>0.
$$
If a unit product across a cut were at vector distance $d$ then its two single means across the cut would be at most $2d$ in absolute value, bounding the state's correlation by $2d+4d^2$. This gives a fixed positive distance from every product cut in each description.

**Simultaneously small product overlaps.** For $F$ itself, overlap with any product is at most $A_1^{m/2}$ by the two Schmidt coefficients of each pair. For $D\bar F$ take centers $i$ greedily so that their stars, enlarged by all matched partners, are disjoint. A chosen center forbids only differences $e_k+e_l$ and $a+e_k+e_l$, at most $2r^2$ choices. There are at least $m/(2r^2)$ centers. Write $j=i+e_1$. The enlarged stars at the corresponding $j$ are also mutually disjoint by translation.

On each center choose one binary measurement, either $Z_j$ or $Z_{H_i}$. In $D\bar F$ the respective means are $x^r$ and $x$ since the pullbacks are $X_{H_j}$ and $X_i$. The selected outcomes are independent for every fixed list of choices. Before pullback each mask is inside its own $H_i$. After pullback each is inside $H_j$, including the singleton $i$, with distinct underlying pairs across centers. A candidate product has independent outcomes as well. If its $Z_j$ mean has modulus above $0.8$, measure $Z_j$. Otherwise its star mean has modulus at most $0.8$, so measure the star. Since $x^r\to e^{-1/2-2\lambda}$ and $x\to1$, each chosen mean differs by at least $0.1$ for large $r$.

For binary probabilities the total variation is then at least $0.05$. Cauchy–Schwarz on the sum and difference of square roots bounds the classical affinity by $\sqrt{1-0.05^2}\le e^{-1/800}$. The quantum overlap is bounded by the classical affinity by resolving the identity into outcome projectors and applying Cauchy–Schwarz to each term. Independence multiplies the affinities. Thus any product has overlap with $D\bar F$ at most $e^{-m/(1600r^2)}$. The other two terms follow because $J$ preserves products. Also $Dw=\bar w$ since $D$ is real and commutes with $J$. As a result, in **either** description the maximum overlap with a product is at most
$$
\frac{A_1^{m/2}+e^{-m/(1600r^2)}}{\sqrt{1-\eta}}=e^{-\Omega(m/r^2)}
\quad\text{in the sense of an upper bound.}
$$
Taking the inner product of $w$ with its own expansion shows that $\log L=\Omega(m/r^2)$ for the dictionary of primal and dual products. This estimate concerns those two classes only. It does not cover every isometry allowed by `branch`. The state is a sum of four transformed **pair-block** products, so the written block extension also excludes a persistent gain.

[internal.py](internal.py) checks the disjoint tests and pullbacks for odd dimensions 5 through 17 and checks mean gaps for selected parameters. [paired.py](paired.py) computes the common diagonal and error bounds and separately checks a matching of weight one between halves on the small cube. For that control the parity-cut Schmidt bound on each branch is $A_1^{m/2}$ since $D$ swaps halves up to local unitaries. Its `logcost` column refers specifically to that control. Both matchings have the same displayed diagonal and correlation bounds. Values printed as zero for tiny errors can be floating-point underflow.

**Independent finite test.** [component.py](component.py) uses a fast Walsh transform on all 65,536 amplitudes of each identical half for $r=5$. It checks the dual pullback means, centering, the four diagonal expectations and every edge for six parameters. My initial numerical check assumed that all combined edge signals agreed. The fixed weight-four translation breaks that symmetry. The corrected check distinguishes 64 edges in the four translation directions and 16 in the fifth. At $p=0.04$ their scaled scores are 0.42097037 and 0.42133229. Their weighted average is 0.42104276. [Raw values](component.json) use floating point. The analytic error bound applies separately to each edge and requires no equality of the combined signals. The earlier phase menu without a fixed matching retains its full symmetry.

![Matched pairs, star, and the two observed interference terms](matching.png)

## Verification and provenance

Run `bash finish.sh` in this directory with the shared read-only caches, Python with NumPy, Node and macOS sips. [check.sh](check.sh) runs only single-file Lean 4.36.0 with one worker and warnings as errors. [audit.txt](audit.txt) records the 14 source digests and 129 new theorem and lemma checks. [probe.txt](probe.txt) prints dependencies including Obelisk recovery and the earlier comparison. [lean.txt](lean.txt) records the toolchain. No Lake build was run. The files in queries are working notes, outside the proof chain.

The [canon and closed-route search](canon.txt) and [replay driver](replay.sh) cover the prior Walsh, marked, moment, cube, block and native controls. The new argument uses isolated positions in arbitrary operator words and signed variational maxima. It does not infer a phase-independent bound from the real Walsh replay. [Replay receipt](replay.txt) · [Native collision receipt](controls.txt) · [Exact comparisons](exact.txt) · [Selection checks](internal.txt) · [Visualization tests](visual.txt). The visualization tests execute the page script against a mock DOM. The plots run offline.

## 1. What the record forced

The whole pair record determines every weighted payoff. A centered record with all same-side correlations nonzero forces full depth in both descriptions on odd cubes. Such records suffice for all strict payoff tests. A persistent scaled gain would force exponential coefficient cost, and at an exact uniform optimizer exponentially small overlap with every allowed branch.

## 2. What it did NOT force

Full depth, centering, dimension, base spin, sector and the four unnormalized coefficient magnitudes coincide within each finite pair of examples. Reversing the relative phase changes which side of the finite product bound the score occupies. Those coarse records omit phase. Even uniform separation from cuts and exponentially small product overlaps in both descriptions can coexist with convergence to the benchmark. The cube geometry, state space, pair law, independent signs, chosen translations, branch dictionary and phase menu are supplied choices.

## 3. Exact minimum repair

For each displayed two-row phase menu, one additional bit is necessary and sufficient to decide whether the uniform score beats $p_r$. Return true exactly when $\operatorname{Re}\zeta<0$. Zero bits fail on the coincident coarse records. [controls.py](controls.py) feeds both engines the rows and the exact gain labels. The kernel checks the constant-record collision via `Obelisk.recovery_iff_constant_on_fibres` and the one-bit decoder. A separately supplied control spin proportional to $(1,\zeta)$ has the same $Z+$ probability $1/2$ in both rows and $X+$ probabilities 0 versus 1 or $1/5$ versus $4/5$. These are probabilities. One physical shot need not identify the row. The repair is exact for the stated menus only.

## 4. Next foundational reduction

On odd cubes one can work in just one parity component with adjacency $I+A_{r-1}$. The remaining problem is to exclude, or construct, signed extremal eigenvectors with eigenvalue exceeding the scaled product benchmark by a fixed amount. A successful exclusion could lower-bound their overlap with some transformed small-block state by $\exp(-o(m/(Kr^3)))$ for an eligible $K$. The eigenvector hypothesis matters. The internal matching defeats an approach based solely on two product-overlap tests and depth. Neither unrestricted convergence nor a nonvanishing advantage has been proved.
