# Three-mode recovery under quadratic observations

The global mixed inequality is open. This folder supplies a sign collision for a precise quadratic projection of the first variation, a physical collision for recovery of the surplus, a spectral exclusion for two families of reservoirs and a physical failure of a proposed all-mode induction. Only the first collision uses indefinite matrices.

Throughout use signal-first fermionic ordering, local parity blocks, natural logarithms and
$$F=S(A)-S(B)-c(3-\langle H\rangle),\qquad c\in[1.078066172756,1.078066172757]\ln2.$$
The interval comes from the prior occupation certificate. $H$ is hopping as in [the previous reduction](../lowrank-three-closure/README.md). For a signed matrix the marginals here are still densities and the expression above is just a function of those marginals and a linear moment.

## The Fixed Reservoir Theorem

Let $J$ project onto the reservoir support with unrestricted signal. Write
$$K=\log A\otimes I-I\otimes\log B+(F+3c)I-cH$$
using logs on supports. Full first variation at a maximizing state requires $JKJ\ge0$, $K\rho=0$, and support in $J$. This implies that on the convex set of **physical** joint states with fixed $B$, that state maximizes $F$. Indeed the tangent upper bound at $A$ gives $F(\sigma)\le F(\rho)-\operatorname{Tr}K\sigma$ for every such $\sigma$. Two maximizers then have identical $A$ by strict concavity of signal entropy. Thus a physical collision of fully stationary points with the same full $B$ is impossible. The spectrum alone does not fix $B$.

There is a distinction even for signed matrices. If $K\rho=0$ and $\rho$ has nonzero rank in a parity sector then the corresponding compressed slack has a kernel of at least that dimension. This elementary condition will reject every pseudo-solution below. No full KKT collision is claimed.

## The Quadratic Stationarity Collision Theorem

Keep the two joint ranks, the reservoir parity spectra, hopping, the 66 quadratic Majorana expectations and the following feasibility tests. Retain Hermiticity, total parity, both positive marginals, support in $J$, zero leakage $(I-J)H\rho=0$, positive compressed slack, positive Majorana Gram matrix, and
$$\operatorname{Tr}QK\rho=0\qquad(Q=I\text{ or any quadratic Majorana word}).$$
These are the full first-order equations **tested against the indicated observables**. We remove joint positivity and the higher-degree tests of the kernel equation. This is stronger than keeping only stationarity under quadratic unitary variations. It is weaker than the full first-order matrix equation.

Every row below admits both signs of the surplus under these tests. Within each pair even the full matrix $B$ agrees. Bounds in the table are outward rounded in nats.

| Reservoir ranks | Joint ranks | First surplus | Second surplus |
|---|---|---|---|
| (3,4) | (4,4), (2,5) | (0.15475,0.15476) | (−0.02146,−0.02145) |
| (4,4) | (4,4), (2,5), (5,2) | (0.09840,0.09841) | (−0.07781,−0.07780) |

### Exact specification of the witnesses

Use local string lists $E=(0,3,5,6), O=(7,4,2,1)$, in the ordinary Fock basis. Put $v=(1,2,3,32)^T$, $V=I-2vv^T/(v^Tv)$. The blocks of $64B$ are $\mathrm{diag}(p)$ and $V\mathrm{diag}(q)V^T$ with
$$p=(25,4,3,0)\text{ or }(24,5,2,1),\qquad q=(25,4,2,1).$$
Both blocks of $64A$ are the same diagonal with entries $(9,8,8,7)$ or $(17,5,5,5)$. Aligned charge conjugation changes the odd coordinates by signs $(1,-1,1,-1)$. This preserves the test of commutation with diagonal $p$. The bracket is nonzero. Complementary signal weights cancel in all quadratic signal tests. Set $h=23/10$. All quadratic moments equal those of
$$A\otimes I/8+I/8\otimes B-I/64+hH/96.$$
This representative is used for moments only. $\operatorname{Tr}H^2=96$. Removing phases from the Majoranas does not affect absolute row sums of the Gram matrix, which is strictly diagonally dominant.

[solve.py](solve.py) defines the exact ordered bases $J_s$ of support with zero leakage by rational nullspaces, separately in the two total parities. The exact signed state on each sector is
$$\rho_s=J_s X_s\,\mathrm{diag}(1,\ldots,1,-1)X_s^T J_s^T.$$
Concatenate row-major factor entries as $x$. For the filename x followed by reservoir first rank, joint ranks and binary choice, read $x_0$ as the exact decimal vector in the txt file and $R$ as the integers in its R file divided by $10^{10}$. Define $x=x_0+Ry_*$ where $y_*$ is the unique fixed point in the closed Euclidean ball of radius $10^{-8}$ about zero of
$$y\longmapsto y-f(x_0+Ry).$$
This convergent definition gives the exact matrix for each allowed $c$, with no rounding of an eigenvalue or log treated as exact. Because $c$ and the logs are not specified as algebraic numbers, this is an interval-certified solution of quadratic equations with logarithmic coefficients, with no assertion that all entries are algebraic numbers over the rationals.

The residual $f$ lists the real symmetric parity marginal entries (one redundant reservoir diagonal removed), 18 real cross moments, and 54 quadratic first-variation tests in script order. Opposite local parity entries vanish. Real symmetry sets imaginary Hermitian cross moments to zero. Of 66 stationarity tests, 12 local real skew tests follow automatically. Their log commutators vanish by tracing against the corresponding marginal, and the hopping commutator has zero expectation since its cross moments are proportional to those of $H$. The identity test follows from the definition of $F$. Thus no stationarity row has been dropped on numerical rank grounds.

### Interval proof

[cert.py](cert.py) uses interval logs and an exact integer matrix $K_0$ scaled by $10^{14}$. After rescaling, the error is at most $10^{-11}$ in maximum absolute row sum and hence operator norm by symmetry. Fraction-free positive pivots on the compressed matrix prove $JKJ>0.05J$ on its support. Floating point proposes the centre and right inverse only. The printed decimals for the contraction bounds are for display. The acceptance comparisons use rational arithmetic.

In detail, let $T_i$ denote the marginal, cross or stationarity test matrix with rounded slack. Each has norm below 13 by the row sum bound for the symmetric slack and multiplication by signed permutations. The squared norm of each basis is at most 4. Hence each scalar quadratic form has Hessian norm at most $8\cdot13$. For at most 121 residuals the Euclidean bound costs a factor at most 11. With $\|x_0\|<4$ the slack error adds at most $11\cdot4\cdot16\cdot10^{-11}$ to the residual norm and $11\cdot8\cdot4\cdot10^{-11}\|R\|_F$ to the derivative error. The derivative variation on the ball costs at most $11\cdot8\cdot13\|R\|_F^2 10^{-8}$. The script bounds the remaining norms by integer sums of squares and verifies
$$\|f(x_0)\|/10^{-8}+\sup_y\|I-Df(x_0+Ry)R\|<1.$$
This gives both ball invariance and contraction. Positive definiteness of the centre column Gram matrices minus $10^{-4}I$, and displacement below $0.01$, ensure the exact ranks. [cert.log](cert.log) gives all ten checks. The folders first and quartic preserve preliminary runs that imposed an artificial quartic value. The final certificates impose no such value.

### Why fourth-order positivity rejects the witnesses

Choose local reservoir signs $Z_0,Z_1$ on the two lowest bits and the hopping Majorana involution $C$ specified in cert.py. It anticommutes with $Z_0$ and commutes with $Z_1$. All three words $Z_0,Z_1,Z_0 C$ are quadratic up to phase. Their real Gram matrix must be positive for any physical state. It is
$$\begin{pmatrix}1&z&e\\z&1&0\\e&0&1\end{pmatrix},\quad
 z=774027/957728,\quad e=23/30.$$
The determinant is $-49727223250009/206379657446400$. Equivalently the squared norm of $Z_0-z Z_1-e Z_0 C$ has negative expectation. This obstruction uses only the supplied full marginal and cross moment. On the coarser record with only reservoir spectra the same numerical value of $z$ need not follow. A single extra feasibility inequality cuts all ten cases. This does not certify feasibility of other cases.

## The Overlap Exclusion Theorem

For the two parity spectra above, **every physical state** with squared overlap of the leading aligned reservoir eigenvectors at least $4/5$ satisfies $F\le-0.08$ nats, with no joint rank or hopping restriction. In particular the quadratic covariance and labeled spectra used above force this bound on any physical realization, independently of the signed constructions.

Here is a general sufficient test. Put $\delta=0.08$, and
$$a_i=c/(3c-\ln(8\lambda_i^+)-\delta),\qquad b_j=c/(3c-\ln(8\lambda_j^-)-\delta)$$
for reservoir eigenvalues in decreasing order, using zero at missing eigenvalues. Assume the nonzero ratios lie in $(0,1)$. It suffices to show
$$I\otimes(3cI-\ln(8B)-\delta I)-cH\succeq0$$
on the reservoir support. The entropy bound $S(A)\le\ln 8$ gives the result directly. Use the hopping coordinates verified in [the previous study](../lowrank-three-closure/README.md) and replayed here.

In even total parity the off-diagonal hopping is twice a unitary between alternating two-tensors and zero on symmetric tensors. After weighting the two reservoir legs by the square roots of $a,b$, the resulting operator norm is at most $\sqrt{(a_1+a_2)(b_1+b_2)}$. Indeed the compression of $I\otimes a$ to the alternating plane basis has eigenvalues $(a_i+a_j)/2$, and likewise for $b$. Both products are below one.

In odd parity write $X,Y$ in the same left and right eigenbases of the aligned plus and minus reservoir blocks. The trace functional in each layer is represented by a unitary overlap matrix $U$. Divide the slack by $c$. Since hopping is $T(X)=\operatorname{tr}(X)I-X$, the positive cell matrices before the trace coupling are
$$D_{ij}=\begin{pmatrix}1/b_j&1\\1&1/a_i\end{pmatrix}.$$
Omit missing coordinates. The remaining trace contribution is $-2\Re(\overline{\operatorname{tr}X}\operatorname{tr}Y)$, bounded below by $-|\operatorname{tr}X+\operatorname{tr}Y|^2/2$. Weighted Cauchy–Schwarz using the inverse cell matrices therefore suffices if
$$\sum_{ij}|U_{ij}|^2\frac{a_i+b_j-2a_ib_j}{2(1-a_ib_j)}\le1.$$
The zero convention gives precisely the inverse on surviving coordinates. The doubly stochastic overlap weights are convex combinations of permutations. A direct argument repeatedly subtracts the smallest entry along a positive perfect matching, which exists since row mass forces at least as many neighboring columns as rows in any subset. The remaining equal row sums decrease and a positive entry is lost each time. The weight fixing index one is exactly $|U_{11}|^2$. [spectral.py](spectral.py) checks all 24 costs for each spectrum, below 0.963 when fixing that index and 1.130 otherwise. Their mixture is below 0.9964.

Finally the fifteen reservoir quadratics determine the traceless aligned block difference by the checked rank-15 identity. Sector traces fix its scalar part. For these records the squared Frobenius difference on scale 64 is below 8. In eigenbases it is $\sum_{ij}(p_i-q_j)^2|U_{ij}|^2$. Off the first entry in row one the squared gap is at least 400. Thus $1-|U_{11}|^2<8/400$. The exclusion is a continuous orientation bound, not a check only at the displayed rational rotation.


## The Three-Dimensional Adjugate Obstruction

The hopping map restricted to a common plane of dimension $d$ is $T_d(X)=\mathrm{tr}(X)I_d-X$. In dimension two this is a linear unitary anti-automorphism, so the two logarithmic layers can be put in a common basis without changing the coupling. For $d=3$ it has singular values 2 on the scalar line and 1 on the traceless space. No pair of independent unitary changes of coordinates turns this into an identity coupling. The compound matrix is quadratic. For $Z=\mathrm{diag}(1,1,-2)$, $\operatorname{adj}Z=\mathrm{diag}(-2,-2,1)$ while the derivative at the identity is $-Z$. Even restricting to singular $Z=\mathrm{diag}(1,-1,0)$ makes the ranks of $\operatorname{adj}Z$ and $T_3(Z)$ different. Every actual matrix in our factor constructions obeys the usual compound identities. Imposing those polynomial identities on the actual minors cannot exclude these projected cases. An argument that derives further constraints from a **full** kernel remains possible.

## The Physical Rank Collision Theorem

[spectral.py](spectral.py) also constructs two honest states at reservoir ranks $(3,4)$ and joint ranks $(2,5)$. Use the reservoir eigenbasis with even strings $E$ and odd strings $O$ rotated by the same $V$ as before. For each of the first three indices give the corresponding even and odd reservoir vectors equal weights respectively $4,3,2$ in units of $1/19$. Pair the first index with signal strings $(0,7)$, the second with $(4,3)$ and the third with either $(2,5)$ or $(4,3)$, in even then odd reservoir order. Pair the fourth odd vector with signal string 6 at weight $1/19$. Use a classical mixture of these product vectors.

The full reservoir and the two-body covariance agree, as the complementary signal pairs cancel and the cross moments vanish. Hopping is zero. The aligned bracket is nonzero. The signal count lists in [spectral.log](spectral.log) differ by merging 3 and 2 into 5 twice. The surplus difference is exactly $2(5\ln5-3\ln3-2\ln2)/19>0$. Both surpluses are negative since $\ln8<3c$. The two cases are outside full stationarity. One extra binary probe of whether signal string 2 has positive mass separates this promised menu.

## The Conditional Chain Collision Theorem

For any number of modes, the candidate per-mode inequality is
$$S(A_i|A_{<i})-S(B_i|B_{<i})\le c(1-\langle H_i\rangle).$$
Summing would suffice. It fails already at the third mode of a product $\rho=A\otimes B$ of two three-mode marginals. Use
$$64B=48|\phi\rangle\langle\phi|+\mathrm{diag}(0,2,2,2,2,0,1,7),\quad
 \phi=(|000\rangle+|101\rangle)/\sqrt2,$$
$$A_t(x)=\frac{1+t(-1)^{|x|}}8,\qquad 0\le t\le1.$$
The reservoir ranks are $(3,4)$, with squared charge commutator norm $225/65536$. All proper signal marginals are uniform and all pair hopping means vanish. The inputs agree on every proper signal marginal, the full reservoir and the quadratic covariance. The last signal conditional entropy is $h((1+t)/2)$ in nats. The last reservoir conditional entropy is about $-0.20910105$. At $t=0,3/4$ the last surpluses are respectively $+0.15498970$ and $-0.16138732$ nats. Both global surpluses are negative. See [chain.py](chain.py) and [chain.log](chain.log). This uses ordinary subsystem entropies of parity-preserving marginals in a fixed ordering.

Given single-mode entropies and hopping, the exact missing term in step $i$ is
$$D_i=I(B_i:B_{<i})-I(A_i:A_{<i}).$$
Indeed the conditional surplus equals the local surplus plus $D_i$. Thus on each original record fibre every successful refinement determines $D_i$ by subtraction, and adjoining $D_i$ attains exact recovery. If the target is only the sum, the coarsest correction is $\sum_i D_i$, the difference of total correlations. For two listed cases one bit is necessary and sufficient. On the continuous family $t\mapsto h((1+t)/2)$ is strictly decreasing, so continuum many extra labels are necessary for exact recovery. The parity bias $t$ attains that bound. This says nothing about finite-precision coding cost. The missing global inequality is precisely that the total correction cannot exceed the sum of the unused one-mode allowances.

## Verification and reproduction

The original reduction's rank table concerns minimal-rank global maximizers. Removing a corner of a rank rectangle leaves smaller rank pairs. No argument here treats that table as excluding every state in those reservoir sectors.

- [Native receipts](native.log) come from [native.py](native.py). Core operator compiles the sign, quantum reads actual diagonal signal states, finite checks the collision and repair. The checked request carries the native digest. The record encodes the fixed convention by index, the scaled Gram table, spectra, ranks and hopping. Target labels stand for the four disjoint certified surplus intervals at the common $c$. Local recovery checks the ten-row quotient. Local quantum compares occupation effects and the parity effect, with the latter used as an exact expectation. This does not allow perfect discrimination from a single copy. Problem flow composes the two finite controls. Quantum retention is a separate sign-grid control. The installed launcher returned [unknown tool](native/memory_pencils.schema) for memory_pencils. The available science_pencil was used only as a separate two-by-two comparison.
- [Lean proof](Probe.lean) and [axioms](lean.txt) cover the Boolean continuation, fibre refinement, rank arithmetic, plane count and weighted integer inequality. Direct imports avoid the earlier umbrella cache issue. No entropy theorem or interval certificate is represented as a Lean proof.
- [Prior checks](prior-check.log) and [replay](replay.log) cover the unchanged prior manifest, seven archived comparisons and prior exact verifier. The taper counterexample returned by the adjugate query concerns a different pencil and is not used as a Majorana fixture.
- The interactive [moment surface](moment.html) displays the exact Gram determinant formula, with browser arithmetic for illustration only. Its script passed a syntax check. No external assets are needed.

To check the saved witnesses run the commands below in this directory. The stored factor centres and right inverses are inputs. Running solve.py separately regenerates approximate centres and can change their last digits. Use the included files for the certificate replay.

~~~sh
export PYTHONDONTWRITEBYTECODE=1 TMPDIR="$PWD" OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
shasum -a 256 -c SHA256SUMS
python3 -B cert.py
python3 -B chain.py
python3 -B spectral.py
bash lean.sh
../obelisk-core/obelisk run < native/record.checked.in
~~~

### 1. What the record forced

Quadratic covariance and labeled reservoir spectra fix the aligned traceless contrast and the scalar trace difference. Together they certify the overlap exclusion on the two supplied spectral families. The projected first variation does not certify physical realizability.

### 2. What it did NOT force

The signed rank-matched witnesses split the sign after projection. The physical rank pair splits the value away from stationarity. The physical parity-bias pair splits the last step even when the entire reservoir and all proper signal marginals agree. The factor signatures, spectral lists, rotation, hopping and order of conditioning were supplied choices.

### 3. Exact minimum repair

One bit per ambiguous fibre suffices and is necessary on the finite menus. In the signed menu the first signal weight separates the choices. For the physical conditional step use parity bias, or on general fibres the difference of mutual informations above. One positivity inequality rejects all signed examples, which is a feasibility test separate from decoding.

### 4. Next foundational reduction

The [Odd Inertia Theorem](odd.md) applies even without a common eigenbasis. At odd rank five the base operator needs at least a triple zero, at odd rank four a double zero. The next problem is to exclude those multiplicities using the logarithmic marginal equations and the positive joint moment matrix. Rank two requires a separate argument. The sharp constant remains open.
