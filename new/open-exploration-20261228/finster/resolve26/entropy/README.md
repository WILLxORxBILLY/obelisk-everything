# 166 · Sharp entropy thresholds for the 80 independent frame choices

[Geometric theorem 162](../../advance25/Reuse.md) · [Paths 159 §5](../../advance25/birth/README.md) · [Exact reader](read.py) · [Proof log](read.log) · [Scalar Lean controls](Frame.lean) · [Replay](verify.sh)

## 1. Two thresholds and a whole interval of ambiguity

Use exactly the C1 perturbations of 159 with exterior parameter p and ten-word base W. The frame f is a vector in $\{0,1,-1\}^5$ with exactly three nonzeros. Fix **any** frame distribution q. Select two frames **independently** from q, then draw one matrix independently from each corresponding path. This is a true iid mixture. We impose no uniformity, Gibbs law, stationarity, or relationship between matrix observations and how frames were obtained.

Write
$$
 d(f,g)=\sum_{i<j}\max(|f_i-g_i|,|f_j-g_j|),\quad
 D=q^tdq,\quad c=\sum q_f^2,\quad H_2=-\log_2 c.
$$
The right action derivative in p is $3(D-134/15)/1072$ by 162. In particular c is the probability that two fresh choices coincide. It does not state that an actual choice was reused.

Let $\ell$ be the unique root in $(45,46)$ of
$$
 P(x)=x^4-62x^3+808x^2-3168x+2432 ,
$$
and put
$$
 t=\frac{\ell^3+268\ell^2-6160\ell+28224}{4(7\ell^2-140\ell+608)},\quad
 c_0=\frac{t-134/15}{\ell},\qquad c_1=68/135 .
$$
We have $0.05350600249250<c_0<0.05350600249251$. Here is the **complete sign classification**, with the threshold inequalities in collision probability to avoid confusing their direction in entropy units.

| c | Possible signs of $S'(0+)$ |
|---|---|
| $[1/80,c_0)$ | positive |
| $c_0$ | positive or zero |
| $(c_0,c_1)$ | negative, zero or positive |
| $c_1$ | negative or zero |
| $(c_1,1]$ | negative |

At $c_1$ the only zero laws are two opposite frames with masses $(1\pm1/\sqrt{135})/2$. They also attain the **minimum Shannon entropy** among all selectors with nonnegative derivative, uniquely modulo symmetry. The minimum is the binary entropy of either mass. At $c_0$ there is a continuum of zero laws in a 28-site face, with a complete characterization below. Thus the two obstructions to sign reversal select quite different groups of actual frames. This describes an infinitesimal **action** response along the prescribed paths. It does not resolve the unrestricted price crossing or any measured physical time evolution.

## 2. The maximum and its lost information

The following identities hold on the entire probability simplex. Let $a$ range over $e_i+e_j,e_i-e_j$ for $i<j$, and $s=-1,0,1,2$. Put $b_{as}(q)=\Pr_q(a\cdot f\ge s)$ and let u be uniform. Since $2\max(|x|,|y|)=|x+y|+|x-y|$, d is one half the sum of the 80 cut distances on those threshold bits. Consequently
$$
 D=\sum b_{as}(q)(1-b_{as}(q))
   =243/20-\sum(b_{as}(q)-b_{as}(u))^2 .
$$
The linear term vanishes because every row of d sums to 972. This also follows by averaging over signed permutations. The upper endpoint captures all one-root histograms, equivalently all occupied signed pair masses
$$
 \Pr(f_i=\sigma,f_j=\tau)=3/40,\qquad i<j,\quad \sigma,\tau\in\{1,-1\}.
$$
Indeed the outer levels of the histograms give these events. Conversely each occupied signed vertex participates in exactly two pairs, so their masses give single marginals and hence the full two-coordinate tables.

This is a fractional triangle decomposition of the complete five-partite graph with two vertices per part. The vertices are signed coordinates, triangles are frames and the weights are $40q_f/3$, making every edge load one. Its affine dimension is 40. In fact a row relation of the 40-edge incidence matrix assigns edge values summing to zero on every triangle. On any transversal of the five parts take two vertices i,j. Subtract the triangles formed by fixing two of the other three vertices and adjoining i or j. The three differences of the edges to i and j have all pair sums zero, so each vanishes. Thus all edges on the transversal coincide and are zero. Every edge belongs to a transversal. Uniform positive weights give relative interior.

**Exactly 20 positive frames suffice and are necessary for this maximum.** Number parts modulo five. Put weight $1/3$ on every all-positive triangle. For each pair of negative vertices add the triangle with their positive midpoint (in $\mathbb Z/5$), with weight one. All occupied counts are correct. Conversely remove weight-one triangles. The residual graph has f edges, $f\equiv1\pmod3$, all nonzero degrees even and at least four because each remaining edge uses at least two fractional triangles. Thus $f\ge10$. At $f=10$ the graph is $K_5$, whose weights are forced to be $1/3$ by the transversal argument. At $f=13$ there are at most six incident vertices and all degrees at most four by parity, impossible. At $f=16$, eleven fractional triangles would give total incidence 33 and exactly one edge with three incidences, all others two. At each endpoint of that edge the sum of incidences would be odd, impossible. Thus at least twelve fractional triangles accompany eight integral triangles. For $f\ge19$ the lower bound $(40-f)/3+2f/3$ suffices. The exhibited law has $c=1/16$. Mixing with u keeps the same maximum while sweeping every collision from $1/80$ through $1/16$.

## 3. The sharp lower supporting line

The key result is
$$
                       D+\ell c\ge t.\tag{1}
$$
After sorting the mean $r=F^tq$ in decreasing nonnegative order by signed permutations, F the 80 by 5 matrix of frames, equality holds precisely as follows. Write $A=\{f:f_1+f_2+f_3+f_4>0\}$, of size 28, and
$$
 W=d+\ell I-t\mathbf1\mathbf1^t+2FF^t,\qquad
 Z_A=2 W_{AA}^{-1}F_A,\qquad Z_{A^c}=0 .
$$
Require $r_5=0$ and $q=Zr$. Conversely for **any** four-coordinate r with $r_5=0$, if $Zr$ is a probability, equality holds. To obtain exactly the zero laws at $c_0$ impose also $\|q\|^2=c_0$.

Here is a finite certificate over the reals. It uses only exact arithmetic, with no tolerance tests on the boundary. Independent signs and permutations reindex frames preserving d. The full signed permutation symmetry here is of the derivative matrix, requiring no new unitary operation. Let $J=\mathbf1\mathbf1^t$ and $g(x)=x(x+8)(x+12)(x+20)$. The [reader](read.py) verifies integer identities
$$
 F^tF=48I,\qquad dF=-120F,\qquad d\mathbf1=972\mathbf1,\qquad
 g(d)=g(972)J/80+g(-120)FF^t/48 .
$$
Thus W is positive definite. On the constants its eigenvalue is $972+\ell-80t>0$, on the five columns it is $\ell-24>0$, and on the orthogonal complement it is at least $\ell-20$. The quartic has opposite endpoint signs on the rational bracket in the reader. It is strictly increasing beyond 45 since its first three derivatives there start positive and its fourth derivative is positive.

For each r in the ordered cone and any nonnegative vector q consider
$$
 q^t Wq-4q^t F r+2r^tr .
$$
At $r=F^tq$ this is the desired expression homogeneous in q. On a cone find a linear y in r with $Wy\ge 2Fr$ componentwise. Then
$$
 q^t Wq-4q^tFr+2r^tr
 = (q-y)^tW(q-y) + 2q^t(Wy-2Fr) + 2r^tr-y^tWy .\tag{2}
$$
This works even when y has negative components.

**Plateau cones P.** Use $y=Zr$. With [plate.txt](plate.txt) the reader verifies exactly
$$
 (WZ)_A=2F_A,\qquad F^tZ=\operatorname{diag}(1,1,1,1,\alpha),\qquad \alpha<1 .
$$
These 28 rows each have four lines, giving the five numerator polynomials by ascending degree, over the common first-line denominator. Products are reduced modulo P. The intercept is checked by multiplying the given cubic representative by its defining denominator. The inequalities $(WZ-2F)r>0$ on the remaining 52 indices hold at every generating ray by rational lower endpoints. Thus the last term of (2) is $2(1-\alpha)r_5^2$, and equality requires $q=y$ and $r_5=0$. These same identities prove the converse for any feasible $Zr$ on that hyperplane.

**Strict cones N.** Each ray x has a nonnegative rational witness $y_x$ in [dual.txt](dual.txt), five ray integers followed by 80 values in units $(\sum x_i)/10^{13}$. Check $Wy_x>2Fx$ and $2x^tz>y_x^t W y_z$ for all pairs of generating rays x,z, including identical pairs. Thus on each such cone extend by linearity to make the last term of (2) strictly positive whenever $r\ne0$. At $r=0$, W alone proves strictness on nonzero q. The reader uses upper endpoints for $\ell$ and lower endpoints for t in this quadratic upper bound, reversed for the linear lower bound. All products multiplying these uncertain coefficients are nonnegative.

**Complete coverage.** Start with the five prefix vectors of ones. Each S tag in [tree.txt](tree.txt) splits the indicated two zero-based rays x,z by inserting the primitive ray along $(\sum z_i)x+(\sum x_i)z$. Replacing first x then z yields two cones covering the parent, by comparison of their coefficients after normalization. All combinations, including faces, are covered by 273 strict and 44 plateau leaves. The reader verifies the traversal to exhaustion with every listed dual ray used. The [log](read.log) gives the actual margins after dividing by the ray sums. An incomplete tree must fail.

**Sharpness at the sign transition.** For $r=(1,1,1,v,0)$ normalize $Zr$ to sum one. At $v=61/100$ and $v=1$ every coordinate on A is strictly positive by the rational tests, hence throughout. The two collisions respectively exceed and fall below $c_0$. Thus this segment crosses the target. These profiles attain (1) for every intermediate collision. There are continuously many zero laws. Indeed normalized images of the full hyperplane $r_5=0$ lie in an affine three-plane (rank four and one normalization). Near the crossing all 28 entries are positive. The collision sphere cuts this plane in a genuine two-sphere because the plane contains a point of smaller norm.

## 4. Both signs at identical entropy

Distinct frames have distance at most 18 with equality exactly on antipodes by the checked table. Hence $D\le18(1-c)$, attained throughout $1/2\le c\le1$ by mixing a frame with its opposite. For $c<1/2$, mix u with the uniform antipodal pair. The collision sweeps $[1/80,1/2]$ and concavity gives $D\ge9>134/15$. Thus positive derivative is possible exactly at $c<c_1$.

For a zero law at $c_0$ choose one of its largest atoms f. Its potential $(dq)_f\le D$ because $(dq)_i=t-\ell q_i$ on A, and $q_f\ge c_0$. Along the mixture with the point mass at f, D decreases strictly below its original value by the quadratic mixture formula. Collision increases continuously up to one. Consequently a negative derivative is possible exactly at $c>c_0$.

At a common collision strictly between the thresholds, take the negative and positive examples with the **same** largest label f, allowed by symmetry. On their segment the collision is at most c by convexity and f remains largest. From each segment point move towards the point mass at f until collision c is reached. This is a continuous path. Indeed collision increases strictly along each such radius since $q_f\ge\sum q_i^2$ and the point is not already a vertex. Compactness and uniqueness give continuity of the required fraction. The signs on the endpoints are opposite, so zero is attained.

For Shannon entropy fix a collision $c>1/2$ below one. At a minimum restrict to its positive support. The constraints have independent differentials since the weights are unequal. Lagrange multipliers give $-\log q_i-1=a+bq_i$, with at most two positive roots by strict convexity. Denote these by $x<y$. If x is repeated, the tangent direction moving mass between two small coordinates has strictly negative second derivative of the Lagrangian, since $b=-(\log y-\log x)/(y-x)>-1/x$. This is impossible at a minimum. The larger root also cannot repeat, or $c\le y\le1/2$. Thus the entropy minimum is binary and decreases strictly with c there. For $c\le1/2$, Jensen gives at least one bit. Applying the sharp upper collision threshold $c_1$ proves the Shannon assertion.

## 5. Scope, prior art and complexity

The cut expansion is an elementary instance of the negative-type distance framework (Schoenberg, *Metric spaces and positive definite functions*, 1938). Simplicial subdivision for copositivity is established, e.g. Bundfuss and Dür, *Algorithmic copositivity detection by simplicial partition*, 2008. The Shannon versus collision extremum is a special case of Harremoës and Topsøe, *Inequalities between entropy and index of coincidence derived from information diagrams*, 2001. The calculations particular to this experiment are the signed incidence fibre, the 20-site obstruction, the sharp quartic supporting line, the flat face and the attainable signs at a fixed collision. The proof imports the frame paths, iid sampling and action formula from 159 and 162. It does not identify Rényi entropy with stationary predictive memory or deduce a source law from the native comparisons.

For an explicit rational selector on n frames, direct evaluation uses $O(n^2)$ rational operations once the distance table is supplied. At B input bits per mass, clearing denominators with their product gives $O(nB+\log n)$-bit integers here. Exact comparison therefore has polynomial bit cost. Computing an implicitly specified record law is a separate task. This fixed certificate stores 75 vectors of 80 integers and 633 tree tags plus the algebraic plateau witness. At dimension m, n labels and L leaves, checking precomputed witnesses and this fixed-degree spectral identity needs $O(n^3 + Ln^2 m + Lnm^2)$ arithmetic operations, allowing for all ray pairs by precomputing matrix images. Bit lengths include the ray and coefficient encoding and algebraic separation precision. No polynomial discovery bound follows for other instances. Numerical NNLS in [create.py](create.py) proposes strict witnesses only. [plate.py](plate.py) solves the regularized block as a rational linear system in four coefficients.

Run `sh verify.sh` here. The proof reader is Python standard library only. [Frame.lean](Frame.lean) verifies the scalar dual, plateau, split, collision and sign steps with Lean and Mathlib 4.36, with [dependencies](lean.log). Matrix identities, interval tests and coverage are executable exact proofs. The global reduction and entropy argument are written mathematics. [Chart](frontier.csv) uses outward rational enclosures at scale $10^{-12}$. The maximum family interpolates between the uniform and 20-site selectors, opposite uses the stated mass on one of two antipodes, and flat uses the normalizing parameter v above.

For optional rediscovery, copy `create.py` and `plate.py` into a fresh scratch directory and run each there with `OPENBLAS_NUM_THREADS=1`. Python 3.12.14 with NumPy 2.3.5, SciPy 1.17.0 and SymPy 1.14.0 reproduced all three witness files byte-for-byte here. Different NNLS implementations may propose different witnesses. The standard-library reader decides their validity. To regenerate the data from the proof run `python3 -B read.py tree.txt frontier.csv`. Default replay checks the recorded table instead. [Verification record](verification.log) includes the deliberate incomplete coverage failure test.
