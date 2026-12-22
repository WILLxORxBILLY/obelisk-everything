# A separation on the entire complex pair shell

**The pair-shell lower bound is false.** Let $r\ge 1$, $n=2^{r+1}$. There is an explicit binary alternating form $B_r$ for which

$$
\boxed{\quad W_2(B_r)\ \ge\ 1/\sqrt{29},\qquad
G_2(B_r)\ \le\ \min\{1,(3/r)^{1/4}\}.\quad}
$$

The lower bound holds for **every distribution on all** $\binom n2$ **pairs**. The upper bound uses a distribution supported on the $nr/2$ incident pairs and holds for every signing. In particular $G_2\to 0$ at a fixed positive vector floor. No positive $\phi(1/\sqrt{29})$ works. These estimates separate strictly for $r>2523$. This is a sufficient threshold for the estimates. The smallest separating instance and the exact optima are undetermined.

[Interactive explorer](explore.html) · [Standalone Lean source](Pair.lean) · [Lean receipt](lean.txt) · [Exact checks](verify.txt) · [Engine receipts](engines.txt)

![Operator and vector bounds](limits.png)

## Input and model

Put $X=\mathbb F_2^r$, $m=2^r$. Take two copies of X, written $L_x,R_y$. Let $A_{xy}=1$ if $|x+y|=1$, and zero otherwise. In the left/right ordering choose

$$ B_r=\begin{pmatrix}0&A\\A^T&0\end{pmatrix}. $$

All additions of labels and all evaluations of B are binary. It is symmetric with zero diagonal. The comparison bit for requests $s=\{i,j\}$ and $t=\{k,l\}$ is $B_{ik}+B_{il}+B_{jk}+B_{jl}$. Equivalently restrict B to the even subgroup. A triangular part of B gives a bilinear sign cocycle, with each shift normalized over the complex numbers to square to the identity.

For probabilities q on the full shell let $g(q)=\max_\sigma\|\sum_s q_s\sigma_s U_s\|$ with independent signs and Hermitian involutions having the prescribed commutation bits. Let $w(q)$ be the maximum length of $\sum_s q_s v_s$ for real unit vectors orthogonal on comparisons with bit one. Then $G_2=\min_q g(q)$ and $W_2=\min_q w(q)$. All statements use the optimized weights of the [previous reduction](../shell/README.md).

For a concrete representation take $P_{L_x}=Z_x$ on m qubits and $P_{R_y}=\prod_{x:A_{xy}=1} X_x$. A request uses $P_iP_j$ when the generators commute and $iP_iP_j$ when they anticommute, with a fixed order. These operators have the required pair comparisons by swapping each of the four factors. Reversing the order changes at most a sign. The imaginary phase on incident pairs is essential. Requiring a real rephasing of all sign lifts would change the problem.

The [paired-word theorem](../../../README.md) allows the computation in this representation, including when generator relations are present. Briefly, in an even power of a signed sum, averaging over independent signs kills odd multiplicities. Sorting and deleting equal letters leaves a scalar determined by pair comparisons. Each even power is positive. Its averaged norm lies between the largest powered norm divided by the number of signings and that largest powered norm. Taking high roots recovers the same maximum in every representation at every fixed weighting. This step compares finite systems before taking any limit in r.

## Operator upper bound

### Imaginary correlations have sparse support

Choose an arbitrary unit state $u$. On the underlying real Hilbert space with scalar product $\operatorname{Re}\langle\cdot,\cdot\rangle$, put
$$T_{L_x}=P_{L_x},\qquad T_{R_y}=i P_{R_y}.$$
These are isometries, self-adjoint on the left and skew-adjoint on the right. Let H be the real Gram matrix of the $T_i u$. Set M equal to H across the two sides and zero within each side. A nonincident cross pair commutes, so its cross scalar product is its own negative by moving the two operators between the arguments. Hence M vanishes there. For an incident cross pair the entry equals the expectation of the Hermitian pair observable, up to sign.

Write $P=H-M$. Then $P+M=H$ and $P-M$ is H with right-side vectors negated. Both are positive semidefinite, and $\operatorname{tr}P=n$. In an orthonormal eigenbasis of M every absolute eigenvalue is bounded by the corresponding diagonal of P. Thus $\sum |\lambda_i|\le n$. This is the step absent from an arbitrary orthogonality representation of the pair requests. It couples all requests through **one vector for each physical coordinate**.

### Fourth moment

Let $S=\operatorname{tr}(M^2)=\sum_{ij}M_{ij}^2$. Hölder gives

$$S^3\le (\sum_i |\lambda_i|)^2\sum_i\lambda_i^4
\le n^2\operatorname{tr}(M^4).$$

Lean proves this directly by summing $3b^2 x^2\le 2b^3|x|+x^4$ at $b=S/n$. The difference is $(|x|-b)^2(x^2+2b|x|)$.

Each coordinate has r neighbors. Distinct coordinates share at most two, since two distinct same-side strings with a common neighbor must differ in exactly two positions and these give the only possible intermediates. Hence $|(M^2)_{ij}|\le2$ off the diagonal, and $0\le (M^2)_{ii}\le r$. Also

$$\sum_{ij}|(M^2)_{ij}|\le\sum_k(\sum_i |M_{ki}|)^2\le r S.$$

Squaring entries and separating the diagonal yields $\operatorname{tr}(M^4)\le rS+2rS=3rS$. Consequently $S\le n\sqrt{3r}$, including the case $S=0$. Cauchy on the at most nr directed entries now gives

$$
\frac{1}{nr}\sum_{ij}|M_{ij}|
\le\sqrt{S/(nr)}\le (3/r)^{1/4}.
$$

Each unordered edge occurs twice, so this is precisely the mean absolute expectation on the chosen uniform edge distribution. Every signed Hermitian sum has absolute expectation bounded by this expression for every unit u. The Hermitian norm equals the supremum of those absolute expectations. This proves the claimed G bound.

## Vector floor on all requests

![All four classes of the full shell](sectors.png)

Use four mutually orthogonal real subspaces. In each, construct unit vectors and a common direction h, possibly unnormalized, with $\langle h,v_s\rangle\ge1$. Different classes are automatically orthogonal. The squared lengths of the four directions add.

| Class | Requests | Squared direction length |
|---|---:|---:|
| Both left | $\binom m2$ | 1 |
| Both right | $\binom m2$ | 1 |
| Mixed at distance one | $mr$ | 9 |
| All other mixed pairs | $m(m-r)$ | 18 |

Each of the first two classes commutes within itself. Use a single unit vector per class. On mixed requests $(x,y),(z,w)$ the comparison is $A_{xw}\oplus A_{zy}$.

### Incident pairs

Write an edge as $(x,x+e_i)$. Draw independent bits $Z_k$ with probability $1/4$ of one. In real $L^2$ of this finite space define

$$ f_{x,i}(Z)=2\,1_{Z_i=1}(-1)^{Z\cdot x}. $$

Its squared norm is one. For edges $(x,i),(z,j)$ with odd comparison, exchange their roles if necessary so $|x+z+e_j|=1$ and $|x+z+e_i|\ne1$. Thus $x+z=e_j+e_k$ with i,j,k distinct. The correlation is exactly

$$4\,\mathbb E[1_{Z_i=Z_j=1}(-1)^{Z_j+Z_k}]=4\cdot(1/16)\cdot(-1)\cdot(1/2)=-1/8.$$

Take $v_{x,i}=(1/3,\sqrt8 f_{x,i}/3)$ and $h=(3,0)$. Then every required scalar product vanishes and every overlap with h is one.

### Mixed nonedges

Choose independent uniform tags $a_i$ from the three nonzero elements of $\mathbb F_2^2$. Write $H_a(x)=\sum_i x_i a_i$ and choose a uniform bucket $b\in\mathbb F_2^2$ independently. For each mixed nonedge use the normalized indicator of the event $H_a(x)=H_a(y)=b$.

Within a bucket there is no incident cross pair, since flipping one bit changes the label by a nonzero tag. Two requests with odd comparison therefore have disjoint events. The hit probability is $1/4$ when $x=y$. Otherwise there are at least two differing bits. Fix every tag except two of them. For any prescribed remaining sum in $\mathbb F_2^2$, at least two of the nine ordered choices give that sum. The hit probability is at least $(2/9)/4=1/18$. Taking h to be the constant $\sqrt{18}$ in this probability space gives overlap at least one.

The direct sum direction has squared norm $1+1+9+18=29$. Every probability average has projection at least $1/\sqrt{29}$ on its normalization. This controls all weights, even those concentrated entirely away from the edges.

## Extension and the block obstruction

The sequence $n=2^{r+1}$ already refutes the universal implication. For every n ≥ 4 take the largest such cube that fits, and duplicate any coordinate until n is reached. Copy its row and column, with zero comparison among twins. Every pair maps to an old pair or to the zero shift. Pull back the vector assignment, assigning the normalized common direction to the latter. The signed norm upper witness still uses the original coordinates. Thus the same conclusion holds along all n.

The [fixed-weight comparison](../shell/README.md) gives, for fixed even d and $\beta=(n-d+2)(n-d+1)/(n(n-1))$,

$$ W_d\ge 29^{-\binom d2/2},\qquad G_d\le (2/\beta)(3/r)^{1/4}. $$

In particular the new result survives completion at every fixed positive even weight. Under the [earlier operational sandwich](../../../../README.md) this also forces zero-storage visibility to vanish at the fixed operational parameters used there.

There are large isotropic sets on each side. **Two isotropic sets with a growing orthogonal Walsh cross matrix** are excluded. Here is a direct size bound on the unpadded cube. In any square coordinate submatrix H of order N with orthogonal sign rows, write w for the total number of minus signs. Distinct rows share at most two minus signs and have Hamming distance N/2. Summing their intersection sizes over unordered row pairs gives

$$ (N-1)w/2 - N^2(N-1)/8 \le N(N-1). $$

On the other hand the operator norm of H is $\sqrt N$, so $N^2-2w\le N^{3/2}$ by testing the all-ones vector. Together these force $N-2\sqrt N\le8$ for N > 1, hence **N ≤ 16**. Normalized Walsh rows with an all-positive row give N ≤ 8 directly from pair intersections for N ≥ 4. Duplicating coordinates cannot enlarge an orthogonal square since repeated rows or columns are impossible. The prior tensor argument likewise excludes unbounded such blocks among bounded-length XORs. Unbounded cliques in the pair graph itself are impossible because a clique of size t gives $W_2\le 1/\sqrt t$. If one were to forbid large isotropic subsets individually, that stronger condition would be incompatible with bounded anticommuting cliques by Ramsey's theorem.

## Verification and proof boundary

[Pair.lean](Pair.lean) is standalone against the preexisting read-only v7 library cache. It imports no previous research file. [The receipt](lean.txt) contains only standard axioms. The code checks the following chain.

| Lean declaration | Claim |
|---|---|
| PairShell.interpolation, fourth, collapse | Trace interpolation, fourth moment and directed mean bound for regular supports with at most two common neighbors |
| Cube.regular, codegree | These support hypotheses for the two copies of the cube |
| Cube.matrixBound, quantum, signedEstimate | Real Gram compression, vanishing cross correlations, bound for arbitrary signed products on unit vectors |
| Cube.threshold | $r\ge3k^4$ suffices for the signed estimate to give $1/k$ |
| Cube.edgeDot, closeBound | Signed character correlation and the incident-pair certificate |
| Cube.many, freq, remoteBound | Finite tag counting and the nonedge certificate |
| Cube.allPairs, vectorCertificate, Wfloor | Every unordered request has a representative, the four classes join, and $29\|\sum q_i v_i\|^2\ge1$ for any distribution |

The formal interface for the operator bound is a real inner product space with isometric actions of opposite adjoint parity commuting on cross nonedges. The passage from the complex Pauli realization to that interface, the Hermitian variational principle, representation independence, the all-n padding, the fixed-d application and the rectangle-size estimate are written arguments. The file does not define the original two extrema as Lean real numbers. The formal vector interface uses oriented representatives including harmless repeated internal endpoints. Restrict to one representative of each distinct unordered pair. The four-term XOR is invariant under either endpoint swap.

[verify.py](verify.py) checks exact combinatorial certificates for all pairs through r = 5, the independent symplectic comparison through r = 4 and the moment estimates on 36 integer complex states through r = 3. The largest finite shell checked contains 2,016 pairs. No large physical Hilbert space is simulated. The [visualization](explore.html) shows the analytic bounds and includes the entire 120-request table at r = 3. [test.js](test.js) is a mock-document control check.

[Canon query](records/canon.txt) · [Closed routes](records/closed.txt) · [Registered modules](records/modules.txt) · [Shared-port counterexample replay](records/adversarial.txt) · [Lean canon probe](records/probe.txt). The closed shared-port example warns against inferring joint anticommutation from separate local triples. Here every comparison follows from one alternating form. We never require within-class nonedges to be orthogonal.

Reproduce in this directory with the pinned cache. The engine driver also replays the native digests. The macOS sips calls export the static charts.

~~~sh
zsh check.sh
python3 -B verify.py
python3 -B engines.py
python3 -B draw.py
for f in limits sectors; do sips -s format png "$f.svg" --out "$f.png"; done
node test.js
shasum -a 256 -c previous.sha256
~~~

## 1. What the record forced

Once the commutator pattern and Hermitian normalization are supplied, the edge expectations are entries of one constrained Gram matrix. Its support and trace budget force the operator collapse. The four explicit real vector families certify a uniform positive handle independently of the optimizer's weights. The resulting gap grows at least as $(r/3)^{1/4}/\sqrt{29}$ in the ratio W₂/G₂.

## 2. What it did NOT force

A positive vector floor, dimension and binary rank together do not determine collapse. For an odd r use the cube and, as a control, the perfect matching on the same two sides with incidence x = y. Both coordinate forms have rank n. Indeed over the binary field the cube adjacency satisfies $A^2=rI$ since distinct rows share zero or two positions. The matching matrix is I. On restriction to the even hyperplane both ranks are n−2, since the orthogonal complement of a hyperplane for a nondegenerate alternating form is a line contained in it.

For the matching use one independent qubit per matched pair with coordinate operators Z and X. Take the product state with all three one-qubit Bloch coordinates equal to $1/\sqrt3$. Same-qubit requests give Y up to sign. Distinct-qubit requests have expectation 1/3. Every pair has absolute expectation at least 1/3, so aligning signs gives $W_2\ge G_2\ge 1/3$. On the cube with odd r ≥ 245 the upper bound is strictly below 1/3. The collision uses the common **threshold bit** $[W_2\ge1/\sqrt{29}]$, without requiring equality of the two exact W values.

## 3. Exact minimum repair

On these two cases take the target $[G_2\ge1/3]$. The record above gives the same read and opposite targets. Zero extra bits fail and the single bit “does the first coordinate have exactly one neighbor?” suffices. [Local recovery](records/collision.out.json), [analysis](records/analysis.out.json) and [native finite replay](records/paired-replay.out.json) check the supplied table. The [engine log](engines.txt) also checks the small binary ranks, opposite ZX and XZ signs and a separate two-axis quantum control. The large-case targets come from the proofs, not an engine optimization. Minimality is for this two-row collision.

## 4. Next foundational reduction

Determine the best operator exponent for this family. The fourth moment gives an upper rate of order $r^{-1/4}$. To isolate the missing estimate one can first restrict weights to the uniform incident edges. In the explicit Pauli realization, take each qubit with X expectation $\sqrt{1-1/r}$ and Y expectation $1/\sqrt r$. Every edge then has absolute expectation $r^{-1/2}(1-1/r)^{(r-1)/2}$ for r ≥ 2. This lower witness concerns that particular distribution. It does not lower-bound the optimized minimum without further work.
