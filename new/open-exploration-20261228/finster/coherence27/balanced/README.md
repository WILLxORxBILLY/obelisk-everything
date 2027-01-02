# 175 · A price proof on 222 rays without a joint projection law

[Charged bank 164](../../resolve26/charged/README.md) · [Two-star transport 16](../../support/codes/README.md) · [One-star certificate 170](../../resolve26/rays/README.md) · [30-site obstruction 173](../../resolve26/sharp/README.md) · [Native judgments](Six.obl) · [Gluing](glue.py) · [Proof replay](verify.sh)

## 1. What is forced

Fix one orthonormal basis $e_0,\ldots,e_5$ in the real six-space of [07](../../structure/planes/README.md). Take **all six** stars with these centers. Their allowed unit bivectors are
$$
 \pm e_i\wedge e_j,\qquad
 e_i\wedge\sum_{j\ne i}s_j e_j/\sqrt5,\quad s_j=\pm1.
$$
There are 30 signed axes and 192 signed corners. In the trace-four convention choose $X=I+\sqrt a\,H(U)$ with **any** of these directions U, $1\le a<\infty$. Allow arbitrary joint dependence of direction, radius and positive trace. The price uses two independent draws from the same probability. As in 170 the original condition on physical matrices is integrable mean trace one, with this shape restriction on the positive part only.

**Theorem.** At $\kappa=7/172$ every such law has $S+\kappa T\ge47/2752$. The only equality laws are the uniform signed axes W of a single star at $a=2$ or one of its two uniform demicubes D at $a=5/2$, all at physical trace one. Thus in the fixed coordinates there are six W and twelve D laws. Allowing a common simultaneous unitary just rotates the theorem. D beats W below this multiplier. W is uniquely optimal modulo unitary on this family above it through the directed endpoint of [155](../../advance25/global/README.md), by interpolation.

The 222 rays span the full 15-dimensional traceless space. **Even three complete stars admit no single map to the five-dimensional sphere of directions preserving the inner products of all incident planes.** The wording means the unit sphere in $\mathbb R^5$, namely $S^4$. We prove the price using positive quadratic forms which agree between each pair of stars through degree four. Their natural degree-five extension has a negative eigenvalue. No law on transported configurations is inferred.

## 2. Original comparison and the obstruction to common transport

In the actual charged binary bank of 164 take $d=6$, $x=(0,1,2,10,17,112)$ in mask coordinates and use
$$
 y_{ij}=x_i+x_j+[i>j]d,\qquad i\ne j.
$$
Addition is profile otherness. All thirty are distinct charged grades. Comparison B on distinct unoriented edges is one just when they meet. Indeed the five nonzero $x_i$ have all off-diagonal pairings one and d is orthogonal to every $x_i$ and singular. The F18 hit turn adds the actor on incident edges and fixes disjoint ones. On unsigned edges it is just the transposition of the actor endpoints. The six five-edge frames are exactly the maximum intersecting families. Two intersecting edges determine a center unless a third closes their triangle, and then no fourth meets all three. Thus these six are the full frame family of this quotient. The matrix lift and radius are supplied as in 07 and 164.

Use a charged reader a with $B(a,d)=1$. Its oriented signs are $(-1)^{B(a,y_{ij})}$. They reverse on the two ends of any edge. The record at any one star determines the entire fifteen-edge reading, by otherness of the two signs through that center and the known order convention. Every sign row at one star occurs twice in the 64 sensitive grades by 164 and this invertible change of the five bits. Their product is
$$
 P_i=(-1)^{B(a,\sum x_j)+i}.
$$
Exactly three products are positive, three negative. Hence a demand $P_iP_j=-1$ on each of the fifteen pairs necessarily fails on **six**, the minimum for any six signs since $\binom n2+\binom{6-n}2=6+(n-3)^2$. A common reader is optimal for this count. Independent uniform sensitive readers give $15/2$ failures in expectation. A uniform random permutation of the balanced assignment makes the worst pair failure $2/5$, optimal by averaging, but requires that additional randomization. Reading all six products still loses the row. [Six.obl](Six.obl) reuses all 112 productions of 164, computes otherness, comparison, change and force, confirms the six reconstructions on the full bank and refutes the parity-only recovery. [Native replay](native.py) reverses all 21 judgments separately. The paid starting ports, retention and order convention are explicit. This does not enact the matrix readout.

### Pairwise projection with no common image

Choose any one chart for each axis, resolving its two possible centers by a fixed convention. In a single star i identify $e_i\wedge v$ with v on the five coordinates other than i. For distinct i,j transport from i to j by sending the coordinate j to **minus** coordinate i. On the remaining four coordinates use a uniform perfect matching with, independently on each matched pair, one of the two skew signed swaps. Thus a matrix R on those four coordinates satisfies $R^t=-R,\ R^tR=I$. The reflected common edge and the four residual signs give the impossible product demand above.

If $U=e_i\wedge(xe_j+v), V=e_j\wedge(ye_i+w)$, the projected dot is $c=-xy+\langle Rv,w\rangle$. Its mean is $m=U\cdot V=-xy$ and $|c-m|\le d=|U\wedge V|=|v\wedge w|$, by skewness and norm preservation. The same-chart rule has $c=m,d=0$. Use [16 §1](../../support/codes/README.md) with $b=7/50$, $g=(a-1)(a'-1)$,
$$
 f(c)=[(1+\sqrt{aa'}\,c)^2-g]_+,\qquad
 r(c)=\max(\sqrt g,|1+\sqrt{aa'}\,c|).
$$
In units $C=64(S+\kappa T)/(1+4\kappa)$ the actual pair cost is
$$
 bg+\tfrac12(f(m+d)+f(m-d))+\tfrac{9}{50}(r(m+d)-r(m-d))^2 .
$$
Since f is convex this is at least the averaged transported cost $bg+\mathbb E_R f(c)$, retaining the full last square. The draws of matrices remain from one common law. Averaging the lower comparison separately for each pair does not yet prove positivity after integration.

In fact no arbitrary map of three complete stars into $S^4$ can preserve **even just** all incident products. In each chart the five basis axes determine an orthogonal identification $T_i:e_i^\perp\to\mathbb R^5$. Every other direction there is forced by its dots with that basis. The shared edge gives $T_i e_j=-T_j e_i$. Consequently the residual transition on the other four coordinates is orthogonal. The common-index planes $e_i\wedge e_k,e_j\wedge e_k$ force zero diagonal there. With residual sign vector v the planes $e_i\wedge(e_j+v), e_j\wedge(e_i+v)$, normalized, intersect along $e_i+e_j+v$. Hence the residual bilinear form vanishes at $(v,v)$ for all sign vectors. Taking its two-sign Walsh coefficients forces skew symmetry. Now set
$$
 A_i z=(z_i,T_i(z-z_ie_i))\in\mathbb R^6 .
$$
These are orthogonal and $A_i^t A_j$ is skew for all different i,j. Three such charts give two anticommuting orthogonal skew matrices $J=A_0^t A_1,K=A_0^t A_2$ after relabeling. For each unit v the four vectors $v,Jv,Kv,JKv$ are orthonormal with invariant span and invariant orthogonal complement. Six is not divisible by four. Two charts do work by the explicit transport. This is a sharp failure for the actual sign rows, extending 16's unequal-coordinate obstruction.

## 3. Which positive forms survive?

Let N be any even number of centers, with $N-1$ incident coordinates per chart. Keep the same pairwise signed transport. For each degree k use a basis indexed by k-subsets of the coordinates, taking products of the signs under transport. Each diagonal chart block is the identity. Each off-diagonal block is the **expectation** of this signed permutation on subsets.

**Gluing theorem.** For $k=2s$ or $2s+1$, set
$$
 p_s=\binom{(N-2)/2}{s}/\binom{N-2}{2s},\quad
 \alpha=(-1)^{k-s}p_s,\quad
 q=\begin{cases}N-2s&k=2s,\\ 2s+2&k=2s+1.\end{cases}
$$
The joint chart matrix splits into blocks of size q with diagonal one and every other entry $\alpha$. Its eigenvalues per block are $1+(q-1)\alpha$ and $1-\alpha$ on the constant and centered subspaces. It is PSD except for the top degree $k=N-1$ at $N\equiv2\pmod4,\ N>2$.

Indeed an unmatched half of a residual swap cancels by its random sign. A surviving subset of $2s$ residual coordinates is a union of s complete swaps with probability $p_s$ by counting the unions in each matching. Each swap contributes minus one. In even degree the common edge must be absent. The block is indexed by a fixed subset of $2s$ vertices and the possible centers outside it. In odd degree the common edge must be present and supplies another minus sign. The block is indexed by the union of center and subset and all centers in this union. For $0<s<(N-2)/2$, $p_s\le 1/(N-3)$ by symmetry and the successive ratio $(2s+1)/(N-3-2s)$. In this range $q-1\le N-3$. At the endpoints direct substitution gives the exceptions claimed.

| N=6 degree | q | Off diagonal | Eigenvalue on constants | Centered |
|---|---:|---:|---:|---:|
| 1 | 2 | −1 | 0 | 2 |
| 2 | 4 | −1/3 | 0 | 4/3 |
| 3 | 4 | 1/3 | 2 | 2/3 |
| 4 | 2 | 1 | 2 | 0 |
| 5 | 6 | −1 | **−4** | 2 |

**Exact resource law at six centers.** All these averaged operators are unchanged if the twelve signed matchings are restricted to the six of one Pfaffian. In other words, order the residual coordinates. Require the product of the two signs on the ascending pairs times the sign of the list of pairs to be +1. One can still negate both signs. This cancels any terms involving an odd number of residual coordinates. Products on a full pair or the whole residual set are unchanged. For two residual coordinates spanning different pairs the two matchings sending them to their complementary set have opposite sign products, since interchanging the two destinations reverses the list parity. Conversely the degree-two transport coefficient on each residual pair forces its matching probability to be $1/3$. The degree-one coefficients force the two signs of a specified matched edge to occur equally. A given coordinate's image is therefore uniform on six possibilities. The minimum support among these exact transports is six and the minimum Shannon entropy is $\log_2 6$. Finite fixed numbers of independent uniform sensitive-reader draws alone cannot supply this selection deterministically, by the factor three in the denominator. The proof sums these six settings and requires no random sampling.

### Stronger impossibility in higher dimension

A joint law of signed chart identifications with the **specified pairwise transports** exists exactly for N equal to 2, 4 or 8. Indeed one realization would give the $A_i$ above and $N-1$ anticommuting orthogonal skew matrices on $\mathbb R^N$. The first $N-2$ have $2^{N-2}$ orthogonal products including the identity, in the trace inner product. Every nonempty product of an even number anticommutes with a member, and of an odd number anticommutes with an outside generator. This forces zero trace and gives pairwise orthogonality by symmetric difference. Hence $2^{N-2}\le N^2$, impossible for every even $N\ge10$. Six is excluded above.

For existence, index the N basis vectors by binary strings of length $\log_2 N$. Take real signed shifts $J_{xz}e_i=(-1)^{z\cdot i} e_{i+x}$, with binary masks written as integers. Use successively the lists for N=2,4,8
~~~
(1,1)
(1,1) (2,3) (3,2)
(1,1) (2,3) (3,6) (4,7) (5,4) (6,5) (7,2)
~~~
Each satisfies $x\cdot z=1$ and distinct pairs satisfy $x\cdot z'+z\cdot x'=1$. Thus the J's are orthogonal skew matrices anticommuting in pairs. Use $T_i v=(\langle J_s e_i,v\rangle)_s$ on $e_i^\perp$. These are signed permutations. The bilinear map $B(u,v)=(\langle J_s u,v\rangle)_s$ has squared norm $|u|^2 |v|^2-\langle u,v\rangle^2$ by orthogonality of the $J_s u$. Polarizing in u gives skewness of the residual transition on each pair of charts. Relabel all vertices by a uniform permutation and give each vertex an independent uniform sign, multiplying each edge by the product of endpoint signs. Each residual matching is now uniform by permutation symmetry. Its swap signs are independent uniform conditional on that matching, by the independent signs on disjoint residual pairs. This constructs the required joint law. At **N=12 every averaged Walsh degree is PSD but joint realizability fails**. This uses the classical Hurwitz–Radon mechanism, without claiming novelty of its dimension theorem.

## 4. A radial certificate using exactly the degrees that glue

Use the constants, polynomials, scaling and tests in [170 §3](../../resolve26/rays/README.md) but **replace** all matrices by [the new rational blocks](matrices.txt), in the same order $U,W_2,a_1,b_4,p_2,r_3,z_5,X_0$, each four lines divided by 100000. Here the subscript indicates an angular degree for the five sign terms. The old certificate uses $z_5\ne0$, so its formal extension by the pairwise projections fails PSD. Indeed a signed test on all sign labels with coefficients proportional to the fivefold character at the same nonnominal radius in each star isolates this negative block. Our new $z_5$ vanishes identically. This repairs precisely the missing degree in this proof strategy. It makes no claim that all remedies must be of this form.

For a transported pair with directions U',V' in one chart put $h=2$ on axes, $h=5/2$ on sign rows, $x=\sqrt{h/a}$ and similarly $k,y$. Write $o=\sqrt{hk}\,U'\cdot V'$ and $v(x)=(1,x-1,(x-1)^2,(x-1)^3)^t$. Define
$$
 H=kx^2+hy^2+2oxy-hk+o^2,\qquad
 L_0=\tfrac{47}{50}x^2 y^2-\tfrac7{50}(h-x^2)(k-y^2).
$$
The exact transported excess times $x^2y^2$ equals $[H]_+-L_0$. Here is the full lower kernel, given as $v(x)^t Jv(y)$. For axes, s denotes signed dot. For an axis and a sign row it is the sign there with the axis orientation. The axis is placed first. For two sign rows put $W_k(s,t)=\sum_{|I|=k}\prod_{i\in I}s_i t_i$.

| Pair | J |
|---|---|
| Axes | $4sU+4(s^2-1/5)W_2$ |
| Mixed | $sX_0$ |
| Signs | $(5/8)(W_1 a_1 + W_2(s,t) p_2 + W_3 r_3 + W_4 b_4)$ |

Here $W_2$ in the first row is the second radial matrix, whereas the sign row uses elementary symmetric polynomials in the products of signs. The exact checked inequalities are
$$
 [H]_+-L_0-v(x)^tJv(y)\ \ge\ \frac1{1000}
 \begin{cases}
 (x-1)^2+(y-1)^2&\text{two axes or two sign rows of matching transported parity},\\
 1&\text{otherwise}.
 \end{cases}
$$
Every radial matrix except the identically zero fifth-degree block and the nonsymmetric cross block is positive definite, as is $\begin{pmatrix}4U& X_0\\ X_0^t& (5/8)a_1\end{pmatrix}$.

**Why the averaged kernel is PSD on the 222 rays.** In degree one use the signed unit axis or the five signs, with separate radial coordinates coupled by this last block. Under a transport their inner product is precisely the corresponding signed comparison. In degrees two, three and four of the sign rows use their subset products. In each case the matrix on chart and subset indices after averaging is the one in §3. Tensoring with the corresponding positive radial matrix therefore gives a PSD kernel. Division by $x^2 y^2$ is absorbed into the features.

The remaining term on axes is a different representation, the **centered unsigned index**. For underlying edges e,f its averaged value before the factor $4W_2$ is
$$
 M_{ef}=\begin{cases}4/5&e=f,\\-1/5&\text{meeting and distinct},\\ 2/15&\text{disjoint}.\end{cases}
$$
Indeed the matching probability on disjoint edges is $1/3$ and a shared edge cannot be paired with another edge. With unsigned vertex-edge incidence matrix B this is exactly
$$
 M=\tfrac43(I-B^t(BB^t)^{-1}B),\qquad BB^t=4I+\mathbf1\mathbf1^t.
$$
Thus this term too is PSD, regardless of the choice of chart on shared axes. In particular the full lower kernel integrates nonnegatively against **one common law** by squaring its feature means. All means exist for finite price by the determinant floor, which forces finite mean a. The 30-site Pauli control has mean zero in every projected channel because its signed means vanish and its unsigned weights lie in the row space of B.

**Conclusion and equality.** Integrating gives the threshold plus the whole quadratic remainder, radial reserve, Jensen surplus and last square from §2. In the 30-site control at $a=2$ only disjoint pairs contribute a gap from transport, of size
$$
 (4+.18(3-1)^2)-4/3=254/75 .
$$
Their probability is $12/30$. On every transported axis pair at nominal radius the radial comparison is tight by direct substitution. Thus the complete argument gives $47/50+(2/5)(254/75)=1721/750$ exactly, repairing the lost price in 173 by actual common-frame information.

At equality all radii are nominal by the reserve, and mixing axes and signs is impossible. In the axis case disjoint pairs have strictly positive surplus. Thus the edges lie in a star or triangle. In a triangle the cost is $.14+8\sum p_i^2\ge .14+8/6$ since there are at most six signed sites. In a star it is the same formula on at most ten sites and forces uniform W.

For two sign directions in distinct charts, $5m=\pm1$ and $25d^2=16-(\sum_{l\ne i,j}s_l t_l)^2$ is 0, 12 or 16. When $d>0$,
$$
 r(m+d)\ge 1-1/2+\sqrt3,\qquad r(m-d)=3/2 .
$$
Thus the last square pays at least $\tfrac9{50}(\sqrt3-1)^2$ there. At equality every pair must be incident. If two distinct charts occur, each contains at most four sign rows. Indeed the residual four signs are fixed up to a common reversal by any fixed row in a different chart, leaving one additional edge sign. With a third distinct chart this bound drops to **two** per chart, since each of two overlapping four-subsets is fixed up to reversal and their three common entries tie the reversals. Consequently two charts have at most eight sites and three through six charts at most twelve. Yet even dropping off-diagonal angular costs gives $.14(3/2)^2+10\sum p_i^2$, requiring at least sixteen. All signs therefore lie in one chart, and matching parity and the same diagonal bound force uniform D. Conversely those three types per star attain by their product costs.

For the general physical law discard nonpositive traces, normalize each positive trace t to one and tilt its mass by $t^2$. The homogeneity multiplier is the square of the integral of $t_+^2$, at least one by Jensen with equality only for trace one almost surely. Use increasing truncations if this integral diverges. This proves the claimed statement.

## 5. Replay, cost and limits

The old [continuous $1/16$ barrier](../../structure/shell/README.md) rules out a continuous PSD pair certificate for **every direction** even under a common spectrum. The present certificate is on a fixed finite union of rays with continuous radii. Its averaged correction is PSD on that union only. There is no group average over independently changing bases between the two draws. For example, a simultaneous unitary can carry a prescribed pair in a star to one of these pairs only if its angle is among the allowed values. Free continuous orientations, arbitrary spectral splitting and the unrestricted crossing remain open.

The exploratory [solver](discover.py) uses CVXPY with Clarabel, arguments 36 and 4. The 18-point trial failed on relation zero. The second search still reported a numerical accuracy warning. The solver and its objective value play no role in acceptance. The [integer generator](check.py) and [independent rational reader](replay.py) adapt the endpoint-safe tests of 170, substituting the new zero fifth-degree matrix and two recomputed contact slopes. **3,704** dyadic rectangles cover all eleven transported relations. The reader checks exact prefix coverage, reconstructs the polynomials by rational interpolation, tests the Bernstein coefficients after minorizing the hinge by zero, H or an admissible affine multiple of H, and validates the centered quadratic remainder at touching leaves. The two readers check positive definiteness by principal minors and rational elimination respectively. A removed cell must be rejected. [Gluing check](glue.py) enumerates all Walsh transfers through eight centers, tests the 465 six-center rows again on the six-setting subdesign, verifies the signed matrix constructions and computes the exact cross-chart wedges. The [CSV](degrees.csv) gives sizes and eigenvalues through 64 centers. [Lean](Lift.lean) checks scalar block identities, convexity, parity and the 30-site calculation. The spectral reduction and arbitrary-measure proof are written mathematics.

Run from this directory with B and the parent Lean/Mathlib and Python dependencies available.
~~~sh
sh verify.sh > my.log
cmp verification.log my.log
~~~
The numerical search is optional. Matrices and exact roots use constant-size operations at fixed dimension, with bit cost depending on input representation. The first four sign degrees have $5+10+10+5=30$ features per chart before radial expansion, with explicit charts as data. One does not need all 222 labels to be occupied. The quadratic lower comparison can be evaluated with streaming sums of these features, while evaluating every actual product directly on n sites still costs $O(n^2)$ fixed-size operations. In dimension N the chart count is N, but sign configurations are exponential and unrestricted Walsh degrees use exponentially many coordinates. The transport average is a proof operation. It does not implement a hidden common sampler, a physical unitary or a new rule of occurrence.

## 6. Exact Beal acquisition reverses the best parity cut

The parity count in §2 would favor a balanced three-against-three division. For a specific acquired frame law, the iid **geometric** cost instead forces a two-against-four division. Fix all sign radii at $5/2$. Choose a star i with mass $m_i$, then a parity with conditional probabilities of choice and then a uniform sign row of that parity. Every draw starts afresh. For two stars and parities the exact pair-averaged excess of C over $47/50$ is

| Stars | Equal parity | Opposite parity |
|---|---:|---:|
| Same | 0 | $5/8$ |
| Distinct | $A=97/80+3\sqrt3/4$ | $B=213/100+7\sqrt3/100$ |

To verify the second line, among the four residual sign products let k be the number negative. They are independent fair signs since the fifth coordinate is set by parity. Thus k has weights $(1,4,6,4,1)/16$. For parities $P,Q$ the two coordinates are $5m=-PQ(-1)^k,\ 25d^2=16-(4-2k)^2$. Substitute into §2. In one star the five sign products are uniform given their parity, with d zero. [Exact verification](cuts.py) enumerates all 256 ordered products in each entry, including both orders and both absolute parities. Put $\Delta=A-B>0$.

Let $z_i$ be the absolute probability of star i with positive parity minus that with negative parity, so $|z_i|\le m_i$. The iid excess is
$$
 \tfrac5{16}\sum_i(m_i^2-z_i^2)
 +\frac{A+B}2(1-\sum_i m_i^2)
 +\frac{\Delta}2\left((\sum_i z_i)^2-\sum_i z_i^2\right).
$$
The last bracket is affine in each single variable. Thus the objective is strictly concave separately and every occupied star must choose a fixed parity at a minimum. With $z_i=\pm m_i$, the minimum is
$$
 A(1-\sum_i m_i^2)-\frac\Delta2(1-\min_{\sigma_i=\pm1}|\sum_i\sigma_i m_i|^2).
$$

Use the [original two-pair F18 frame experiment and sharp bias theorem](../../frames/README.md) with the exact $m=2$ intersection law. It supplies $m_0=(1+5\lambda)/6$, each other $m_i=(1-\lambda)/6$, and $1/7<\lambda\le4/13$. Here $\lambda$ is frame bias. Fix parity at 0. If k of the other five oppose it the absolute discrepancy is $|1-k(1-\lambda)/3|$. The closest integer to $3/(1-\lambda)$ is **always four**, since $7/2<3/(1-\lambda)\le13/3$. Conversely every four-opposite assignment attains. At the unattained limit $1/7$ the three-opposite tie would first appear. The chirality pattern from a single fixed sensitive reader in §2 therefore has **strict** extra cost
$$
 \frac\Delta{18}(1-\lambda)(7\lambda-1).
$$
Exactly one additional star parity reversal is necessary and sufficient, by changing a noninitial star currently of the initial parity. This is one change to a decoder table. Physical access to an additional signed orientation or its execution is not proved.

Among the exact selectors this optimum decreases strictly with bias. Indeed $\sum m_i^2=(1+5\lambda^2)/6$ and the squared best discrepancy is $(4\lambda-1)^2/9$. The derivative is $-5A\lambda/3+4\Delta(4\lambda-1)/9<0$ by $16\Delta<15A$. Thus the maximal bias $4/13$ attains the smallest price in this experiment. One such count law on zero through three requests is $(3,0,24,64)/91$. The [native actor experiment](../../frontier24/beal/README.md) uses at most three actor requests, mean $240/91$ and mean $180/91$ enacted subspace changes per draw. Star moves have another count, mean $(5/16)(240/91)=75/91$, since five of sixteen uniform actors move each star. These two projected actions must not be identified. In addition to the supplied independent count, each actor request consumes four independent fair bits in this implementation. The conditional uniform D choice costs exactly four fresh fair bits when independently implemented, by entropy and filling the remaining sign from parity. If a hidden star and parity are retained between both samples, each conditional D price equals $47/50$ and all the cross terms disappear. That joint law is different from the iid population just optimized.
