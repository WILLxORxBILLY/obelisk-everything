# Uniform edges are asymptotically optimal

**Uniform edge law — proved. Unrestricted leading constant — open.** Write $E_r$ for the value of the uniform incident-edge law and $G_r=G_2(B_r)$ for the minimum over the entire complex pair shell. For $r\ge1$,

$$
\frac{E_r}{1+20E_r}\le G_r\le E_r\le\sqrt{3/r},
\qquad 0\le E_r-G_r\le 60/r .
$$

Consequently $E_r/G_r\to1$ and $\sqrt r(E_r-G_r)\to0$. This is a relative asymptotic statement. Exact finite optimality does not follow.

Define $p_r=(1-1/r)^{(r-1)/2}$ with $p_1=1$. The exact maximum of $\sqrt r$ times the uniform-edge payoff over arbitrary pure product states is $p_r$. The same limiting coefficient holds for block product states with block sizes $o(r)$. For the unrestricted problem,

$$
\frac{p_r}{1+20p_r/\sqrt r}\le\sqrt r G_r\le\sqrt r E_r\le\sqrt3,
\qquad
e^{-1/2}\le\liminf\sqrt r G_r\le\limsup\sqrt r G_r\le\sqrt3 .
$$

The lower endpoint is about 0.606531. The upper endpoint is about 1.732051. Neither convergence nor equality with either endpoint has been established for unrestricted states.

[Interactive experiment](explore.html) · [Kernel receipts](lean.txt) · [Finite integer certificates](certificates.txt) · [Main theorem file](Leading.lean)

![Weight optimization and entangled witnesses](bounds.png)

## Record, operations and quantifiers

Use the [fixed complex Pauli realization](../Pauli.lean) on $m=2^r$ qubits, indexed by the left cube. The $2m$ coordinates are $L_x$ and $R_y$ with operators $Z_x$ and $\prod_{x\sim y}X_x$. Adjacency means exactly one bit differs. Distinct pairs are requests. Normalize an anticommuting product by i. The record is the cube comparison pattern and chosen law q. A single common unit state is allowed for the whole menu, with a separate sign per request.

The three descriptions are the supremum of the signed Hermitian operator norm over signings, the supremum of absolute signed Rayleigh expectations over signings and unit states, and

$$g(q)=\sup_{\|u\|=1}\sum_{ij}q_{ij}|\langle P_i u,P_j u\rangle|.$$

The first equality is the Hermitian variational principle. The [signed bridge](../Signing.lean) proves the second in the given representation. Operator-norm interpretation and the earlier [representation-independence argument](../../../complex-pair-shell/README.md) are written bridges. Ordered laws have zero diagonal, nonnegative weights and total mass one. A pair's two orientations have equal absolute value, so splitting mass between orientations has no effect. There are no future observations or changes of state within a menu. The infimum over laws precedes the state optimization. In Lean, sequence index n always means $r=n+1$, and the cube direction type is Fin (n+1).

## Why moving mass off the edges saves only second order

Put $p=q(\text{incident})$. Cube translations and coordinate permutations act transitively on oriented left-to-right edges and act by permutations on the qubit register. Right-to-left requests have the same payoff after endpoint exchange. Average a fixed state's translates and rotated copies. Each edge receives exactly the original uniform edge payoff, while all remaining contributions are nonnegative. Taking the supremum gives $pE_r\le g(q)$. No invariance of q or attainment of the supremum is needed.

The two same-side sectors each have mass at most $g(q)$ by the all-zero and all-plus states. For mixed nonedges, tag each direction independently by one of the three nonzero two-bit labels. Choose one of four colors b uniformly. A vertex's color is the XOR of its tags at positions where its bit is one. Prepare zero at every left vertex of color b and plus elsewhere. If x and y both have color b, then x is fixed by its Z and all neighbors of y have plus states. The mixed correlation is one. Neighboring vertices cannot have the same color. Every nonedge hits a common chosen bucket with probability at least $1/18$ by the registered Cube.freq count. Thus mixed nonedges cost at most $18g(q)$ in mass, and

$$ 1-p\le20g(q),\qquad E_r\le (1+20E_r)g(q). $$

This is the critical distinction between a commuting vector cover and a quantum witness. Here every bucket is realized by one explicit tensor state. In particular any law whose value is $O(r^{-1/2})$ places $1-O(r^{-1/2})$ mass on edges.

## Sharpening the spectral estimate

The [prior proof](../Sharp.lean) gives a symmetric Gram cross block M, $P\pm M\succeq0$, $P_{ii}=1$, and support with codegree at most two. For any symmetric test A of row norm at most one on this support, $(A^4)_{ii}\le3$. Clip at $L=\sqrt3/2$ instead of one. The residual has row norm squared at most $3/(16L^2)=1/4$. The dual pairing supremum satisfies $D\le L\operatorname{tr}P+D/2$. Therefore $D\le\sqrt3\operatorname{tr}P$. Applying the sign test divided by $\sqrt r$ proves the upper endpoint. Haagerup and Musat obtain the related Rademacher constant in Theorem 2.11 and Proposition 2.12 of [On the best constants in noncommutative Khintchine-type inequalities](https://arxiv.org/pdf/math/0611160). Our kernel proof derives the support estimate directly with the local codegree hypothesis. No optimality of this clipping method for the Pauli problem is assumed.

## Solving the product optimization exactly

For a product input, write $s_i=|\langle X_i\rangle|$ and $t_i=|\langle Y_i\rangle|$. Each satisfies $s_i^2+t_i^2\le1$. Each right vertex y contributes a star with r neighbors. Its sum of absolute correlations is exactly

$$ T=\sum_{i\sim y}t_i\prod_{j\sim y,\ j\ne i}s_j. $$

Set $b=\sum s_i^2/r$ within that star. Cauchy and the elementary symmetric mean estimate proved in [Star.lean](Star.lean) give

$$
 T^2 \le \Big(\sum t_i^2\Big)\Big(\sum_i\prod_{j\ne i}s_j^2\Big)
 \le r^2(1-b)b^{r-1}\le r p_r^2.
$$

For the symmetric mean estimate, remove one entry, apply induction to the product and the sum of products with one omission, and use the one-exception arithmetic-geometric mean inequality. Equality in the bound on T is attained simultaneously at all stars by the normalized spinor $(1,s+it)/\sqrt2$ with $s=\sqrt{1-1/r}$ and $t=1/\sqrt r$. Independent choice of local spinors cannot improve this. The product optimum converges after scaling to $\sqrt{\exp(-1)}$. Convexity gives the same upper estimate for classical mixtures.

## A finite obstruction at every dimension above one

Here is a written two-qubit construction, with [checked scalar comparison](Dimer.lean). Locally rotate axes so the spectators read Z and the distinguished site reads X, absorbing the common sign into the signing. Pair each qubit x with $x\oplus e_1\oplus e_2$. Each star contains exactly one full pair, at directions 1 and 2. All remaining sites are in distinct pairs with partners outside the star.

Use real orthonormal spinors u and v with diagonal expectations $(Z,X)=(s,t)$ on u, their negatives on v, and off-diagonals $(-t,s)$. Take

$$
d=\frac{1}{2(r-1)^2},\quad c=\sqrt{1-d^2},\quad h=d/(1+c),\quad
|\phi\rangle=\frac{|uu\rangle-h|vv\rangle}{\sqrt{1+h^2}} .
$$

Single-site expectations are $cs,ct$. On a full pair $\langle ZZ\rangle=s^2-dt^2$ and $\langle XZ\rangle=\langle ZX\rangle=st(1+d)$. The two distinguished terms in a star have sum $2st(1+d)(cs)^{r-2}$. Each of the other $r-2$ terms contributes $ct(s^2-dt^2)(cs)^{r-3}$ when present. The ratio to the product optimum becomes

$$ R_r=c^{r-2}(1+d/(r-1)),\qquad 1<R_r\le1+1/(r-1). $$

This gives strict improvement at every $r\ge2$, with $R_r\to1$. It refutes the finite product-optimality shortcut. The explicit tensor contraction and the matching geometry here are written deductions. Lean proves the ratio identity, strict scalar inequalities and limit. [Validation](validate.txt) separately checks exact rational inequalities and the floating-point two-qubit matrices.

### Larger finite witnesses

The edge graph has two disconnected isomorphic components, distinguished by parity. Their Hamiltonians use disjoint sets of qubits. For one component delete the last bit on each side. With $m'=2^{r-1}$ labels, each neighbor mask $N_j$ contains j and its $r-1$ flips. In the computational basis, the all-positive Hamiltonian is $iA$, where

$$
 (Av)(z)=\sum_j(r-2|z\cap N_j|) v(z\oplus N_j).
$$

The real matrix A is skew. The binary span of the masks is invariant. [certify.py](certify.py) uses integer iteration within this orbit to select v. Put $a=\|Av\|^2$, $b=\|v\|^2$. The normalized state proportional to $v+iAv/d$ certifies $E_r\ge 2ad/((d^2 b+a)m'r)$ by direct expansion. Copying it on the other component gives the full uniform-edge witness. The script checks indexing, skew signs, integer ranges, norms and the strict comparison using exact fractions. The displayed decimals are rounded.

| r | Orbit dimension | Certified lower bound on √r E | Exact product optimum, rounded |
|---:|---:|---:|---:|
| 1 | 2 | 1 | 1 |
| 2 | 2 | 1.414214 | 0.707107 |
| 3 | 16 | 0.989739 | 0.666667 |
| 4 | 16 | 1 | 0.649519 |
| 5 | 65,536 | 0.753257 | 0.640000 |
| 6 | 65,536 | 0.751209 | 0.633938 |

These are lower witnesses for E. They do not optimize signings, prove a limit near 0.75 or lower-bound G by the same numbers. The separate [floating exploration](edge.py) samples signings, including signings with lower norms. It plays no role in the proof.

## How large must entangled groups be?

The spectral proof yields a stronger estimate on exceptional edges. Let $d_i=\sum_j M_{ij}^2$ and $D_{ii}=\sqrt{12+d_i}$. Apply the dual estimate to $DMD,DPD$ with test $A_{ij}=2\sqrt3 M_{ij}/(D_{ii}D_{jj})$. Its squared row norms are at most $d_i/(12+d_i)$. Thus for N physical coordinates,

$$
2\sqrt3\sum_i d_i\le\sqrt3(12N+\sum_i d_i),\quad \sum_i d_i\le12N.
$$

Discarding the reverse orientation bounds the squared edge correlations by $24m$. Cauchy then bounds the scaled contribution of any fraction $\delta$ of exceptional edges by $\sqrt{24\delta}$.

The exact formal hypothesis [Cube.good](Sparse.lean) asks for a separate pair of nonnegative arrays s,t at each star, with $s_i^2+t_i^2\le1$ and correlation bounded by $t_i\prod_{j\ne i}s_j$ on the unexceptional incident edges. Each site may name up to k other sites as partners. Mark an incidence exceptional if another partner of that site also occurs in that star. Each pair shares at most two stars. Consequently $\delta\le2k/r$, and the scaled payoff is at most

$$ p_r+\sqrt{48k/r}. $$

**Physical specialization, written.** For any tensor product across blocks of size at most $k+1$, take all block-mates as partners. At each star, sites occurring singly in their block have local one-qubit expectations s,t satisfying the Bloch inequality, even if their reduced states are mixed. For every site of a block occurring repeatedly set $s=1,t=0$. On any good edge the center occurs singly. All repeated blocks contribute spectator products of norm at most one. Factorization between blocks now proves Cube.good. Mixtures follow by convexity. Lean proves the correlation-level premise for pure product states and the theorem for all inputs satisfying that premise, without a general Hilbert-space block factorization library.

If the scaled gain is at least $\eta>0$, every such block representation has $k\ge\eta^2 r/48$. In particular the coefficient $e^{-1/2}$ is sharp for sublinear block sizes. The unrestricted case allows blocks as large as $2^r$.

## Evidence and replay

All 13 new files passed one at a time under Lean 4.36.0 with warnings as errors and only standard axioms. There are no new axioms, native decisions, placeholders or Lake builds. [Lean receipt](lean.txt) · [canonical queries](canon.txt) · [adversarial replay](replay.txt) · [visual checks](visual.txt).

| File | Kernel result |
|---|---|
| [Probe](Probe.lean), [Cover](Cover.lean) | Recovery, color-class states, mass off the edges |
| [Symmetry](Symmetry.lean), [Optimal](Optimal.lean) | Unitary relabeling, oriented edge averages, sandwich and limits |
| [Lower](Lower.lean), [Upper](Upper.lean) | Exact spinor lower witness and optimized spectral clipping |
| [Star](Star.lean), [Product](Product.lean) | Exact optimum among arbitrary normalized one-qubit factors |
| [Energy](Energy.lean), [Sparse](Sparse.lean) | Squared correlation bound, exceptions and necessary partner count |
| [Threshold](Threshold.lean), [Dimer](Dimer.lean) | Sublinear partner limit, scalar gain and limit |
| [Leading](Leading.lean) | Finite bounds, threshold and signed transfer |

Run inside this folder with the saved parent objects and shared cache. The native replays use read-only executables. Optional visualization checks use Python with NumPy, Node and macOS sips.

~~~sh
bash finish.sh > lean.txt
bash replay.sh > replay.txt
python3 rank29.py > rank29.txt
python3 -Werror certify.py > certificates.txt
python3 -Werror validate.py > validate.txt
python3 diagram.py
node test.js > visual.txt
sips -s format png bounds.svg --out bounds.png
~~~

**Self-review.** The uniform comparison, scaled product optimum and exceptional-edge estimates passed kernel verification. The unrestricted constant is incomplete. The finite witnesses are computationally certified only for the stated sizes. The two-qubit and physical block specializations have written proofs. The old Walsh counterexample uses different cross signs. The shared-port failure is avoided by constructing actual common states. The adaptive tree cut records signatures on an unrelated logical circuit. The [old cube](verify.txt), [Walsh](walsh.txt), [marked](marked.txt), [stationary](stationary.txt), [cut](obstruction.txt) and [native](engines.txt) controls were kept separate from the new proof.

## 1. What the record forced

Uniform incident weights are asymptotically optimal, even in ratio. The signed and absolute-correlation definitions share the same conclusion. The old vector floor $1/\sqrt{29}$ now exceeds the certified operator upper bound at every $r\ge88$. This is a sufficient threshold.

## 2. What it did NOT force

Restricting to product states changes the finite maximum, even if the product input may vary from site to site. Its limiting coefficient is a lower endpoint for unrestricted inputs. Rank and the coarse vector-floor bit still admit a collision. At r = 29 cube adjacency squares to the identity over the binary field, since distinct flips cancel in pairs. The matching also has full rank. Both have the vector-floor bit, but the cube has $G_2\le\sqrt{3/29}<1/3$ while the matching's equal-Bloch-coordinate product state gives $G_2\ge1/3$. The input, normalization and independent signs were supplied throughout.

## 3. Exact minimum repair

For these two cases and target $[G_2\ge1/3]$, zero extra bits fail. The bit testing degree one at the first coordinate attains the minimum. Return that bit as the decoder. [Local](rank29/collision.out.json) and [native](rank29/paired-replay.out.json) checked the supplied rows with [receipt](rank29.txt). The engines were given the mathematically determined targets. The one-bit claim concerns only this collision.

## 4. Next foundational reduction

Let $a_r=\sqrt r E_r-p_r$. Lean's Cube.signedLeading proves, for every real c, that $\sqrt r G_r\to c$ if and only if $a_r\to c-e^{-1/2}$. Determining the constant requires controlling this unrestricted entanglement gain. Any fixed positive excess needs partner counts of order at least r in the stated model. The next concrete test is a construction using blocks of size proportional to r with a positive limiting excess, or a stronger upper bound excluding it for all such states. Excluding that scale alone would still leave larger blocks.
