# What perfect pairings force

**Obelisk · 11 December 2026**  
[Lean source](Pairings.lean) · [Checked statements](lean.log) · [Finite checks](verify.log) · [Exact calculations](verify.py)

**A single count connects three parts of the question.** Take two possible pairs. Count how many members of the first are missing from the second. The answer is zero, one or two. Its parity tells you whether two Pauli operators anticommute. Its real bilinear extension on the smallest possible change of pairing has exactly one positive and three negative directions. Its zero set supplies a finite test for a spacetime metric.

There is also a decisive limit. Every comparison of two matchings admits a relabeling reversing the comparison. Any strict causal order on those matchings that respects all relabelings must therefore be empty. This gives a way to disprove the full claim even before discussing gravity.

## 1. The one axiom and the 21 verdicts

Take a finite nonempty set $X$ of occurrences and a function $p:X\to X$. The sole pairing rule can be written as one sentence.

$$
\boxed{\quad\forall i,j\in X,\quad p(i)=j\iff (p(j)=i\ \land\ i\ne j).\quad}
$$

This is equivalent to a fixed-point-free involution. It implies $N=\lvert X\rvert=2m$. Let $\mathcal M(X)$ be **all** its solutions on $X$. The distinction matters. One realized solution need never change. Comparing solutions, counting them and constructing representations are mathematical operations. The rule gives no guarantee that nature realizes every solution, every size, or any transition.

I use “intrinsic” for claims unchanged by renaming the occurrences. “Constructible” means that a specified mathematical operation produces the object, possibly up to isomorphism. A physical claim is forced only if it survives every physical interpretation preserving the stipulated observations.

**Reading guide.** Sections 2–3 prove the discrete claims. Section 4 connects distance and commutation to the local quadratic form. Sections 5–8 give the strongest conditional recoveries and the counterexamples. Sections 9–10 trace the sources and checks.

| # | Structure | Strongest conclusion |
|---|---|---|
| 1 | Relative distinction | Partner and nonpartner are intrinsic. Comparing two solutions also distinguishes agreement from change. |
| 2 | Closure and recurrence | Two applications return each occurrence. Alternation gives finite cycles. |
| 3 | Independent components | Exact decomposition into disjoint orbits. No statistical independence follows. |
| 4 | Relative shape | The unordered list of alternating half-lengths is intrinsic. |
| 5 | Complete classification of two-combination structures | That list is a complete invariant for two perfect matchings up to simultaneous relabeling. |
| 6 | Incidence geometry | All possible pairs and their containing matchings form a canonical incidence structure. |
| 7 | Points and lines of a finite geometry | At six occurrences it is the generalized quadrangle of order two. |
| 8 | Symmetry groups | Single and double stabilizers follow by counting the allowed permutations. |
| 9 | Minimal-disagreement adjacency | A minimal change replaces exactly two edges on four labels, when $N\ge4$. |
| 10 | Discrete distance | Unit flips give distance $m-c$, with $c$ overlay components. |
| 11 | Geodesics and multiple intermediates | A splitting algorithm gives shortest paths. A six-cycle has exactly three intermediates. |
| 12 | Symplectic representation | Even subsets modulo complements form a symplectic space of dimension $N-2$ over $\mathbb F_2$. |
| 13 | Quantum commutation geometry | Exact Pauli signs. All two-qubit maximal commuting contexts appear at six. |
| 14 | Obstruction to Euclidean realization | Flip distance fails a six-point Euclidean inequality for every $N\ge6$. |
| 15 | A unique physical metric | The omission count fixes one bilinear form. Nine null tests fix its conformal class in four dimensions. Physical calibration remains free. |
| 16 | Continuous space | A real completion exists. Finite, lattice and rational descriptions agree on the input. |
| 17 | Three spatial dimensions | Exactly three contrast directions per minimal change. A common physical three-space requires a gluing law. |
| 18 | Physical time | An invariant sum coordinate exists locally. An elapsed duration or clock does not follow. |
| 19 | Causal direction | Strict directed comparison of matchings is excluded by symmetry. A positive count cone can be oriented if growth is declared future. |
| 20 | Gravitational dynamics | Nine null stress equations suffice for Einstein's equation with conservation. Their physical validity is an additional law. |
| 21 | Full quantum mechanics | The complex Pauli algebra can be reconstructed after choosing the operator rules. The states, instruments, composition and dynamics are underdetermined. |

## 2. What changes when two pairings meet

**Rows 1–5 and 8.** Color the edges of $P$ and $Q$ differently. Keep both copies of each common edge. Every vertex has exactly one edge of each color. Following alternate colors therefore partitions $X$ into even cycles, including doubled edges of length two. They are exactly the orbits of the group generated by the two partner maps. Rules applied separately to disjoint components commute. A probability distribution could still correlate them perfectly.

Write the lengths as $2\lambda_1,\ldots,2\lambda_c$. The $\lambda_i$ partition $m$. On a component of length $2k$, the product of partner maps steps by two and has two orbits of length $k$. Its order on the whole set is the least common multiple of the $\lambda_i$. This is recurrence under iteration. It does not specify the time taken by a step.

Relabeling preserves the partition. Conversely, match equal-length cycles and follow the colors from any chosen starting vertices. This constructs a simultaneous relabeling. Every partition occurs by drawing its alternating cycles. This proves the classification in both directions.

One matching has symmetry group $C_2\wr S_m$. For two ordered matchings with $a_k$ components of half-length $k$, the common stabilizer has size

$$
\prod_{k\ge1}(2k)^{a_k}a_k!.
$$

A color-preserving map of one component has $2k$ choices for the image of a marked vertex and is then determined, including $k=1$. Equal components permute freely.

**The reversal theorem.** Rotate every alternating cycle by one vertex. This interchanges $P,Q$ simultaneously on the entire support, including common edges. Thus for any relation $R$ on matchings invariant under every relabeling,

$$
R(P,Q)\iff R(Q,P).
$$

In particular every asymmetric such relation is empty. The same holds for invariant transition weights on the full matching set, so an invariant Markov kernel there is symmetric and obeys detailed balance for the uniform distribution. For $m\ge2$, both the identity kernel and the uniform random choice of one of the $m(m-1)$ neighboring matchings respect every relabeling. Any mixture of them does too. The pairing rule cannot decide whether a step changes anything. A nonuniform initial condition can still give relaxation. Extra records, an ordered history or a distinguished background can change this result because they change the symmetry required.

## 3. Incidence, distance and a six-point obstruction

**Rows 6–7.** Call a two-element subset a point and a matching a line, with membership as incidence. There are $\binom{2m}{2}$ points and $(2m-1)!!$ lines by choosing the partner of the least remaining occurrence successively. Each line contains $m$ points. Each point is in $(2m-3)!!$ lines. Two distinct points occur together exactly when disjoint, then on $(2m-5)!!$ lines, with $(-1)!!=1$.

At six there are 15 points and 15 lines, three of each through or on the other. Two disjoint pairs determine the remaining pair uniquely. Given a point off a line, its two labels meet two different pairs of the line. Exactly one pair remains disjoint, proving the generalized quadrangle axiom. Its incidence automorphisms preserving the two sorts form $S_6$. Indeed the largest families of mutually intersecting pairs are the six stars of size five. A family containing $ab,ac$ and a pair missing $a$ is confined to the triangle $ab,ac,bc$. Thus the stars recover the labels and their intersections recover every point.

**Rows 9–11.** The smallest nontrivial alternating cycle has four vertices. Two different pairings of those four labels, with everything else fixed, are adjacent under minimal disagreement. A flip changes the number of components relative to a target by at most one, since cutting two edges cuts one cycle or joins two. In a nonsingleton component, insert a missing target edge by reconnecting the current two edges at its endpoints. This splits off one doubled edge and increases the component count by exactly one. Iterate to reach $m$ components. Consequently

$$
\boxed{d(P,Q)=m-c(P,Q).}
$$

This is the standard [perfect matching graph distance](https://arxiv.org/abs/1306.3611). On one six-cycle a common neighbor must retain one edge of each matching and these must be disjoint. Each of the three first edges has exactly one possible second edge. The last pair is forced. At four the graph is just a triangle.

**Row 14.** Split six labels into two triples. The six matchings going between triples are permutations of three objects. Separate even and odd permutations into triples $A,B$. Distinct members of a triple differ by a three-cycle and have distance two. Cross pairs differ by a transposition and have distance one. In Euclidean space, expanding squares gives

$$
\sum_{a\in A,b\in B}\|a-b\|^2
-\sum_{\{a,a'\}\subset A}\|a-a'\|^2
-\sum_{\{b,b'\}\subset B}\|b-b'\|^2
=\left\|\sum_A a-\sum_B b\right\|^2\ge0.
$$

The proposed distances give $9-6\cdot4=-15$. Even their square roots give $9-6\cdot2=-3$. Appending common pairs preserves the witness at every larger even size. At two and four there is no such obstruction. The ordinary Euclidean distance between matching incidence vectors is a different invariant metric, so the obstruction is specific to the specified distance.

## 4. One integer count, two representations

**Rows 12–13, 15 and 17.** The objects in the next formula are individual possible pairs, not whole matchings. Write $\chi_{ij}=e_i+e_j$ in the free coordinate space on $X$. For two pairs $e,f$ count omissions

$$
b(e,f)=\lvert e\setminus f\rvert=2-\lvert e\cap f\rvert.
$$

Every pair is available in some solution. For $N\ge3$ these counts have a **unique real bilinear extension**.

$$
\boxed{B_N(x,y)=\tfrac12\left(\sum_i x_i\right)\left(\sum_i y_i\right)-\sum_i x_i y_i.}
$$

Substitution proves existence. Since $2e_i=\chi_{ij}+\chi_{ik}-\chi_{jk}$ for distinct $i,j,k$, the pair vectors span, proving uniqueness in each slot. The same formula works over the rationals. The word “unique” applies to extending this count. Counting common members instead gives the ordinary positive definite dot product with exactly the same relabeling symmetry.

### The binary reading

On integer vectors of even total, the first term is even. Modulo two this leaves precisely the binary dot product. Passing to binary vectors first gives

$$
W=\{u\in\mathbb F_2^N:\sum u_i=0\},\qquad V=W/\langle\mathbf1\rangle.
$$

The form on $W$ is alternating because $u\cdot u=\sum u_i=0$. A vector orthogonal to every pair has all coordinates equal, hence the radical is exactly the constants. The quotient is symplectic of dimension $2(m-1)$.

Let $L_P$ consist of unions of edges of $P$, modulo complementation. The $m$ disjoint edge vectors are independent before quotienting, are mutually orthogonal, and sum to $\mathbf1$. Thus $L_P$ is maximal isotropic of dimension $m-1$. A binary vector constant on the pairs of both $P$ and $Q$ is constant on each connected component of the overlay. Both spaces contain $\mathbf1$, so

$$
\boxed{\dim(L_P\cap L_Q)=c-1,\qquad
d(P,Q)=\dim L_P-\dim(L_P\cap L_Q).}
$$

This identifies the flip distance with a dimension loss, without any quantum postulate.

Choose a symplectic basis, obtainable by repeatedly selecting two vectors paired to one and passing to their orthogonal complement. Write a vector as $(u,v)$ and assign $X^u Z^v$ on $m-1$ qubits, ignoring phases. Interchanging two operators gives sign $(-1)^{u\cdot v'+v\cdot u'}$, exactly $(-1)^{b(e,f)}$ on pairs. At four, complement identifies the six pairs in three complementary classes, giving three nonidentity Pauli classes. At six all 15 pairs represent different nonzero vectors. A commuting pair of distinct points is disjoint and determines the third point by addition modulo complement. These are all 15 maximal commuting triples, the [two-qubit commutation geometry](https://arxiv.org/pdf/quant-ph/0703154#page=5). At eight there are 28 pairs and 63 nonzero vectors, so the six-label exhaustiveness has a genuine size restriction.

### The real reading

Let $Jx=(\sum x_i)\mathbf1/2-x$. Then $B_N(x,y)=x\cdot Jy$ and $J\chi_e=\mathbf1-\chi_e$. For $N>2$ the sum line has eigenvalue $N/2-1$ and its zero-sum complement has eigenvalue $-1$. Direct multiplication gives

$$
J^2x=x+\frac{N-4}{4}\left(\sum_i x_i\right)\mathbf1.
$$

**Exactly four occurrences have all three properties together.** They support a minimal change with no spectators, the complement of each pair is itself a pair, and the linear complement operator is an involution. For larger sets the ordinary set complement is still an involution. The linear extension specified on pairs ceases to agree with set complement on sets of other sizes.

Write the four coefficients as $a,b,c,d$. Put

$$
\begin{pmatrix}t\\x\\y\\z\end{pmatrix}
=\frac12\begin{pmatrix}
1&1&1&1\\
1&1&-1&-1\\
1&-1&1&-1\\
1&-1&-1&1
\end{pmatrix}\begin{pmatrix}a\\b\\c\\d\end{pmatrix}.
$$

The last three rows are precisely the three partitions into two pairs, with a sign chosen for each. They are mutually perpendicular contrasts. Relabeling preserves the sum and permutes the contrast lines. In these coordinates

$$
\boxed{B_4(w,w)=t^2-x^2-y^2-z^2
=\det\begin{pmatrix}t+z&x-iy\\x+iy&t-z\end{pmatrix}.}
$$

The six pairs become $(1,\pm\hat x),(1,\pm\hat y),(1,\pm\hat z)$. Each matching of the four labels gives one axis with two ends. No initial projective line, imaginary unit or spacetime metric was needed to count those axes. The Hermitian notation is a subsequent representation. In the original coordinates $-2B_4(w,w)$ is the classical [Descartes quadratic form](https://arxiv.org/abs/math/0010298). The identity and its reflections have an existing mathematical history.

There is a converse. A relabeling-invariant symmetric form on four coordinates has constant diagonal $a_0$ and constant off-diagonal $b_0$. Nullity of one pair forces $2a_0+2b_0=0$, so it is a multiple of $B_4$. Even that nullity requirement makes a choice between counting omissions and counting overlaps.

## 5. Local dimension, global dimension and a ruler

**Rows 15–17.** A local result actually obstructs one natural attempt to deduce a universal four-dimensional arena.

Suppose every occurrence $i$ has a single vector $v_i$ in one common real space with one symmetric form $g$. Require the Gram matrix on every four-label subset $S$ to be $s_S B_4$, $s_S>0$. Because $g(v_i,v_i)=-s_S/2$, overlapping subsets have equal scale. The family of all four-subsets is connected by overlaps. Every two labels occur together, so every off-diagonal entry is $s/2$ and every diagonal entry is $-s/2$. The global Gram matrix is **forced** to be $sB_N$. Its rank is $N$ and its signature is $(1,N-1)$.

Thus at six the specified identification requires at least six dimensions, including five negative directions. A four-dimensional realization of all those overlapping charts with the same vectors is impossible. This result leaves open chart changes, restricted families of regions and maps into different tangent spaces. A law for how the pieces fit together would have to choose among such possibilities.

The finite data also admit the integer span of the pair indicators, its rational span and its real span. They have identical prescribed pair counts. The integer span is the even-total lattice since it contains $e_i-e_j$ and $2e_i$. Completing the rational span in its ordinary coordinate topology gives the real one. The rule specifies neither the availability of all limiting states nor a continuum of events.

### A minimal nine-direction metric test

Drop relabeling invariance of the unknown symmetric form $H$. In the original four coordinates take the six pair vectors and the following three additional vectors.

$$
(1,1,4,0),\qquad (1,4,1,0),\qquad (1,1,0,4).
$$

They arise from pair vectors by reflecting an unused coordinate $w_k\mapsto 2\sum_{i\ne k}w_i-w_k$. Expansion preserves $B_4(w,w)$. These are **constructed vectors**. Observing them as light signals is an additional test.

If $H$ vanishes on the first six vectors, writing $d_i=H_{ii}$ gives $2H_{ij}=-d_i-d_j$. On $\chi_{ij}+4e_k$ the value reduces to $4(2d_k-d_i-d_j)$. The first two extra equations imply $d_2=d_3=d_1$, and the third fixes $d_4=d_1$. Hence

$$
\boxed{H(w,w)=-2d_1 B_4(w,w)\quad\text{for all }w.}
$$

Nine is minimal for unrestricted symmetric forms tested by scalar null equations. There are ten coefficients and each test is one linear constraint. With eight or fewer tests a further independent perturbation survives, even among nearby Lorentzian forms. With nine tests a single calibration such as $H(\mathbf1,\mathbf1)=4$ fixes $H=B_4$. A metric field needs this scale at each point unless a transport law ties the scales together.

The [target reconstruction](/Users/will/Developer/obelisk-target/operational/operational-reconstruction.md#L457) gives uniqueness for a calibrated operational geometry. Its calibration and observable are part of that theorem. The [target square example](/Users/will/Developer/obelisk-target/GRAND-PLAN-COMPLETED-2026-12-11.md#L28) also checks why triangle information can leave a square undetermined. A continuum in the [target diffusion construction](/Users/will/Developer/obelisk-target/TARGET.md#L72) uses a prescribed diffusion setup.

## 6. The largest extension gives a qubit and a cone

There is a stronger connection between rows 15–19 and 21 than the determinant identity alone. Ask a precise extension question. **How far can the same omission readout extend over real linear combinations while keeping every answer between zero and two?** Allow signed coefficients with the original sum two. In the four-coordinate chart this slice consists of $(1,r)$ with $r\in\mathbb R^3$. For any proposed set $S$ on it,

$$
\boxed{\quad
0\le B_4((1,r),(1,s))\le2\ \ \forall r,s\in S
\quad\iff\quad S\subseteq\{r:\|r\|\le1\}.\quad}
$$

Indeed the readout is $1-r\cdot s$. Testing $s=r$ proves necessity. Adding and subtracting vectors and using $\|r\pm s\|^2\ge0$ proves sufficiency. Thus the ball is the **unique largest** compatible extension. Its sphere consists exactly of the vectors retaining zero self-omission. No isotropy, rotation group, matrix algebra or smoothness was assumed in that maximization.

Take nonnegative multiples of this largest slice. They are exactly the closed future Lorentz cone $t\ge\|r\|$. The very same slice is the trace-one positive Hermitian two-by-two matrices via

$$
\rho_r=\tfrac12(I+r_x X+r_y Y+r_z Z),\qquad
\operatorname{Tr}(\rho_r\rho_s)=1-\tfrac12 B_4((1,r),(1,s)).
$$

Here $X,Y,Z$ in the formula are Pauli matrices. The eigenvalues $(1\pm\|r\|)/2$ prove the state claim. For a unit $s$ the right side is exactly the probability assigned to a rank-one outcome. General qubit effects follow by spectral decomposition if classical randomization of the two outcomes is allowed.

Two choices are visible. The domain was extended to **signed real combinations**, and we asked for the **largest** compatible set. The vector $r=(-1,-1,-1)/\sqrt3$ is allowed by the ball even though its first original coefficient $(1-\sqrt3)/2$ is negative. Mixtures of actual pairs alone give only the octahedron $\sum |r_i|\le1$. The rule makes the maximal extension a uniquely answerable mathematical question. It does not say every such vector can be prepared.

### Time and direction

On the extended affine space define $u\preceq v$ when $v-u$ belongs to this cone. The cone contains zero, is closed under addition by the triangle inequality, and meets its negative only at zero. This gives a partial order. Positive mass selects one sheet in the count representation. Calling increasing mass the physical future requires a link between differences and events.

Every original pair vector has $t=1$. The difference of two distinct pair vectors has $t=0$ and is spacelike. Worse for a literal clock, the sum of all pair indicators in any complete matching is exactly $\mathbf1$. A linear total computed that way cannot even tell which complete matching is present. Section 2 excludes any strict invariant arrow on the matchings themselves, including nonlinear tests.

A clock needs further data. Even for the permutation matrix $U$ of one exchange, $P_-=(I-U)/2$ is a projector and

$$
e^{-i\pi P_-}=e^{-3i\pi P_-}=U.
$$

The intermediate motion and the generators differ. Replacing the step duration by any $\tau>0$ also changes the generator per unit time. See [the exchange clock calculation](/Users/will/Developer/obelisk-v6-wt/gravity-collisions/README.md#L36). The [earlier steering formulation](/Users/will/Developer/turn-master-1/history/STEERING_SESSION/record/turns/turn_086.md#L10) supplies an ordering. The [otherness correction](/Users/will/Developer/obelisk-v6-wt/otherness/CORRECTIONS.md#L30) removes an implicit use of previous states. The [energy orientation bridge](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/EnergyOrientation.lean#L12) uses a specified split and sign condition. These explain why a sum coordinate, an ordered cone, a clock reading and irreversible evolution are distinct claims.

## 7. How far the gravity argument goes

**Row 20.** Suppose there already is a connected smooth four-dimensional Lorentzian spacetime with a frame at each event identifying its metric with a positive multiple of $B_4$. Let $T$ be symmetric and covariantly conserved and let $\kappa$ be constant. Impose just nine scalar equalities per event, on the nine directions $k$ of section 5.

$$
\operatorname{Ric}(k,k)=\kappa T(k,k).
$$

Apply the nine-direction result to $H=\operatorname{Ric}-\kappa T$. It gives $H=\lambda g$ pointwise. Taking the divergence and using the contracted Bianchi identity gives $\partial_b\lambda=\tfrac12\partial_b R$. Hence $\Lambda=R/2-\lambda$ is constant. Substitution proves

$$
\boxed{\operatorname{Ric}-\tfrac12 Rg+\Lambda g=\kappa T.}
$$

The converse follows by testing on null directions. This is a finite test of the field equation up to the cosmological constant under the hypotheses given. It does not make the nine equalities consequences of counting. The [existing null tensor proof](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/NullVacuum.lean#L106) uses a different set of directions. The gain here is that integer vectors from the same four labels suffice.

**Where the physical input enters.** For a local equilibrium cut, suppose $A''/A=-\operatorname{Ric}(k,k)$ and $-\eta A''=(2\pi/\hbar)T(k,k)A$. Then $\kappa=2\pi/(\hbar\eta)$, giving $8\pi G$ at $\eta=1/(4G\hbar)$ in units $c=1$. This uses a horizon entropy density and a heat balance as in [Jacobson's argument](https://arxiv.org/abs/gr-qc/9504004). The [v6 nonlinear equilibrium result](/Users/will/Developer/obelisk-v6/OPEN.md#L1871) identifies the conformally flat calculation and the continuum inputs. A bound on free energy available under a specified reduction does not establish this local equality.

**Counterexample with the very same rays.** On $t>0$ let $\eta_0=\operatorname{diag}(1,-1,-1,-1)$. Compare $g=\eta_0$ and $\tilde g=t^{-2}\eta_0$. All null directions and their positive orientations agree. For the latter metric

$$
\Gamma^a_{bc}=-t^{-1}(\delta^a_b\delta^0_c+\delta^a_c\delta^0_b-\eta_{0,bc}\eta_0^{a0}).
$$

Substitution in the Ricci formula with derivative terms $\partial_a\Gamma^a_{bc}-\partial_c\Gamma^a_{ba}$ gives $\widetilde{\operatorname{Ric}}=-3\tilde g$. The scalar curvatures are zero and $-12$ in this convention. [Exact symbolic differentiation](verify.py) checks both. With $T=0$ and a fixed $\Lambda=0$ only the flat metric solves the equation. Even allowing $\Lambda$ to vary between models, a third metric $t^2\eta_0$ has Ricci components $(3,1,1,1)/t^2$ on its diagonal and is not proportional to the metric. For example $(1,1,0,0)$ is null in this spacetime chart and its Ricci reading is $4/t^2$.

### A second route to dimension four

The [gravity cells law](/Users/will/Developer/obelisk-v6-wt/gravity-cells/README.md#L15) gets $u=\beta k/n$ from a specified write and sharing rule. In the [dimension calculation](/Users/will/Developer/obelisk-v6-wt/gravity-cells/dimensions.md#L41), let $s$ denote angular dimension. Square counting with the chosen area ruler gives $u\propto r^{-s/2}$ at fixed input. In the stated round metric,

$$
R_{AB}=[(s-1)u+r\partial_r u]\sigma_{AB}
=(s/2-1)u\,\sigma_{AB}.
$$

Nonzero response and angular vacuum force $s=2$, hence spacetime dimension $s+2=4$. Different counting exponents change the result. The [clock and kinetic assumptions](/Users/will/Developer/obelisk-v6-wt/gravity-cells/dynamics.md#L70) and [choice of how to combine records](/Users/will/Developer/obelisk-v6-wt/gravity-complexity/consistency.md#L41) matter. This argument and the three local pairing contrasts reach compatible numbers by different hypotheses. Neither establishes the other's physical assumptions.

## 8. How much quantum theory is forced

**Row 21.** The commutation signs have an exact algebraic completion. Put $n=m-1$ and take a symplectic basis from section 4. Form the universal unital complex star algebra with two self-adjoint involutions $X_j,Z_j$ per basis pair, anticommuting within that pair and commuting across different pairs. Reordering and cancelling squares spans it by $4^n$ monomials. Tensor products of the ordinary Pauli matrices realize the relations and give $4^n$ trace-orthogonal monomials, hence the universal algebra is exactly $M_{2^n}(\mathbb C)$. The basis choice is expendable up to algebra isomorphism.

If all normalized positive functionals are allowed, the trace pairing represents each uniquely by a density matrix. Indeed positivity on rank-one projectors is exactly nonnegativity of every quadratic expectation, and the identity fixes trace one. If every effect $0\le E\le I$ is available the probability is $\operatorname{Tr}(\rho E)$. The choice of complex operator calculus, availability of positive states and effects, admissible transformations and continuous dynamics have not been proved by a sign table.

There is also an operational meaning for the distance from section 4 under this completion. For each maximal commuting context $L$ choose simultaneous eigenstates of its $n$ independent Hermitian Pauli generators. For two contexts $L_P,L_Q$,

$$
\boxed{\max_{\psi_P,\psi_Q}\lvert\langle\psi_P,\psi_Q\rangle\rvert^2
=2^{\dim(L_P\cap L_Q)-n}=2^{-d(P,Q)}.}
$$

To see this, choose independent generators for the intersection and extend that list separately in each context. Each joint eigenprojector is the product of the $n$ factors $(I\pm A_j)/2$. Its trace is one because every nonidentity term is traceless. Opposite eigenvalues on a shared generator give orthogonality. With matching shared eigenvalues only identical shared monomials survive the trace of the product, giving $2^{\dim(L_P\cap L_Q)}$ terms each of weight $2^{-n}$. All sign choices occur by the same trace-one argument. This is a maximum over choices for each comparison. It does not assert simultaneous compatibility of one choice across every context.

### Two explicit nonuniqueness tests

1. **Identical four-label observations.** Classically prepare a uniformly chosen member of a pair $e$ and test membership in $f$. The answer has probability $\lvert e\cap f\rvert/2$. Prepare instead the Pauli eigenstate at the end corresponding to $e$ and measure the projector corresponding to $f$. Section 6 gives the same number for all 36 tests. Resetting to the reported pair after each binary test also matches every sequence of those tests. The classical protocol and a full qubit allow different further preparations.
2. **Even exact local qubits leave a choice.** The [target composition obstruction](/Users/will/Developer/obelisk-target/operational/composition-obstructions.md#L475) compares the convex hull of product states with all two-qubit density matrices. Both support the same local quantum instruments and are locally tomographic. The projector on $(|00\rangle+|11\rangle)/\sqrt2$ has expectation at most $1/2$ on every product state by Cauchy–Schwarz, hence on its convex hull. It reaches one on the Bell state. Local data cannot choose the composite.

## 9. Which earlier results can be used

The four workspaces contain several distinct starting points. The following distinctions prevent a conditional theorem becoming a hidden premise in another proof.

| Source | What matters here |
|---|---|
| [Partner map analysis](/Users/will/Developer/obelisk-v6-wt/axiom-backend/README.md#L21) | The carrier is an input. The pairing rule is one sentence containing two independent requirements. Identity and a four-cycle respectively show that dropping either requirement enlarges the class. |
| [Historical geometry audit](/Users/will/Developer/turn-master-1/history/AUDIT_GEOMETRY_COMP_BRANCH/record/turns/turn_004.md#L1134) and [frontier](/Users/will/Developer/turn-master-1/FRONTIER.md#L11) | Three homogeneous coordinates in the earlier planar calculation leave two contrasts. The four-coordinate representation here uses all three pair partitions. Coupling is a separate question. |
| [System P](/Users/will/Developer/obelisk-v6/THEORY.md#L37) | P1–P4 specify projective structure, positivity and comparison. P5 adds complex scalars and P6 specifies composition. Section 4 above obtains a local real form by counting omissions without appealing to P5. |
| [PairingGram](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/PairingGram.lean#L46) and [C97](/Users/will/Developer/obelisk-v6/THEORY.md#L951) | An ordered noncrossing family and a loop weight enter the Ising Gram calculation. All perfect matchings on an unordered carrier are a different family. |
| [Cone and scale](/Users/will/Developer/obelisk-v6/OPEN.md#L1722) | Knowing null directions leaves a conformal factor. The ten-coefficient test in section 5 identifies the one remaining calibration. |
| [Earlier preparation proof](../one/Proof.md) and [four-state proof](../kernel/Kernel.md) | Symmetry of blank preparations in a given experiment and identities for readings inside every word are distinct premises. A partner map supplies neither the gates and probe nor those word identities. The two separate memory theorems cannot be imported as consequences of a bare involution. |

**The irreducible distinction.** Pairings determine which answers are possible in these mathematical constructions. A physical theory must still say which combinations can be prepared, how overlapping regions identify their observables, and what changes one preparation into another. The explicit rival models show where each choice matters. The reversal theorem alone precludes deriving all 21 requested claims as unconditional physical consequences.

## 10. Verification and scope

- [Pairings.lean](Pairings.lean) and [the 21 declaration reports](lean.log) cover the count formula, spanning argument for linear maps, complement, the four-only condition, signs, invariant partner reversal, coordinate identities, the reflected directions, the nine equations, a calibrated vanishing test, a Euclidean inequality and the maximal ball criterion. The proofs compile with warnings treated as errors. The count of declarations is independent of the number of rows.
- [Exact calculations](verify.py) and [results](verify.log) enumerate every matching against one origin through ten labels, enough by transitivity. They also check the six-label incidence and distance witnesses, all 225 commutation comparisons, all 36 four-label probabilities, all 225 ordered comparisons of two-qubit contexts, ranks of the probe systems and curvature examples.
- The general combinatorial proofs, algebra completion, stabilizer overlap, global rank argument and continuum implications are written arguments. The Lean results cover specific ingredients. No claim is made that Lean has formalized the whole chain or verified a physical interpretation.
- [Reproduction notes](README.md) give the toolchain and commands. Project links point to the local working files read for this analysis. The document can be read without those checkouts.

