# Which single physical object can answer all the futures?

The last question of B014 is more demanding than asking what distinguishes two states. It asks for **one system, obeying one update law, producing the whole family of comparisons**. J001 asks that every tested observable cross the same bottleneck. X004 asks that appearances share one realization. P029 asks about finite global predictive rank. C031 asks where the commands come from. O030 asks whether an apparent difference survives collective use. The proof below puts these demands into one finite feasibility problem whenever the required behavior has a finite linear description.

## 1. What the observer supplies

Choose initial preparations $i$, commands $a$, and finite visible outcomes $b$. Combine a command and its reported outcome into a letter $z=(a,b)$. A history $w$ is a sequence of such letters. Let $p_i(w)$ be the probability of exactly its outcomes when its prescribed commands are supplied. The experiment is causal when

$$
 p_i(\varnothing)=1,\quad p_i(w)\ge0,\quad
 \sum_b p_i(w(a,b))=p_i(w)
$$

for every next command. A policy can choose commands from earlier reports. Matching every fixed word also matches every adaptive transcript, because on each branch the policy supplies a specific command sequence. Randomized policies follow by averaging with the same policy randomness. No division by a rare prefix is required. A prefix of zero mass has no observable conditional continuation.

Actions may be endogenous. To test a genuinely closed generator, use just one external advance command, include its internal controller in the state, and treat any visible commands it emits as outcomes. Equating such a process to a device that can accept arbitrary interventions silently changes the word set. The five-site calculation measures the consequences of that change.

## 2. The exact linear reduction

Write $H_{(i,u),v}=p_i(uv)$. Its rows are unnormalized future laws after each past. Let their real span have dimension $r$. For each letter define $L_z H_{i,u}=H_{i,uz}$. This extends linearly because a zero combination of rows is zero at every column $zv$ as well. Let $\ell$ read the empty column and $s_i=H_{i,\varnothing}$. Then

$$
 p_i(z_1\cdots z_k)=\ell L_{z_k}\cdots L_{z_1}s_i .
$$

Conversely any linear realization of size $r'$ factors every finite submatrix through $\mathbb R^{r'}$. Thus $r$ is exactly the least unrestricted linear size. This argument is the probabilistic version of closing distinguishability under all substitutions. It uses a vector space, so cancellation of signed coefficients is legal. A positive machine must actually move through physical states.

A classical machine with $d$ states has $r\le d$. A complex quantum machine of dimension $D$ has $r\le D^2$ because its Hermitian matrices form a real space of that dimension. The second inequality becomes $r\le D(D+1)/2$ under a real symmetric realization. A full-support process with unbounded rank cannot be implemented in fixed finite dimension in either class. This transfers the unbounded-rank obstruction of P029–P030 to physical models even when each local operation is tiny.

## 3. A finite test for a stationary quantum realization

**Theorem.** Suppose a consistent target is given by a real linear representation of size $r$. Fix $D$. Take unknown density matrices $\rho_i$ on $\mathbb C^D$ and one unknown positive semidefinite Choi matrix $J_{ab}$ per letter, using input then output order. Require

$$
 \sum_b\operatorname{Tr}_{\rm out}J_{ab}=I_D,\qquad
 \Phi_{ab}(X)=\operatorname{Tr}_{\rm in}[(X^{\mathsf T}\otimes I_D)J_{ab}].
$$

Impose the following **finite** equations, with the same matrices reused at every occurrence.

$$
 \operatorname{Tr}\big(\Phi_{z_k}\cdots\Phi_{z_1}(\rho_i)\big)=p_i(w)
 \qquad (0\le k\le r+D^2-1).
$$

Feasibility is necessary and sufficient for exact agreement at every length by a stationary $D$-dimensional instrument with no persistent side memory. Fresh discarded environments are allowed by this model. If the initial preparations must be images of specified input states under a single channel, add its Choi constraint and require those images. If a common *closed* evolution is required instead, constrain the corresponding steps to be unitary and count all retained registers. One can likewise replace instruments by nonnegative substochastic matrices summing to a stochastic matrix per command for a classical test of length $r+d-1$.

**Proof.** A positive Choi matrix is a sum of rank-one outer products. Reshape their vectors into Kraus matrices with output rows and input columns. The trace formula gives the sum of their conjugations. The partial trace condition gives trace preservation after summing outcomes. Conversely, vectorizing any Kraus family constructs those Choi matrices. This establishes the physical equivalence of the variables and a family of instruments.

Use the direct sum of the target linear system and the candidate's Hermitian evolution. Set $N=r+D^2$. Begin with the span $W_0$ of the paired initial vectors $(s_i,\rho_i)$. Extend by

$$
 W_{k+1}=W_k+\sum_z(L_z\oplus\Phi_z)W_k.
$$

Induction identifies $W_k$ with the span of all paired histories of length at most $k$. Once there is equality at a step the span is invariant. Since $\dim W_0\ge1$ and dimension is bounded by $N$, all reachable vectors belong to $W_{N-1}$. The difference functional $(s,X)\mapsto\ell(s)-\operatorname{Tr}X$ vanishes on the specified histories, hence their span and every longer history. Necessity follows by restriction. This also proves the classical variant.

For algebraic data the entries can be split into real and imaginary parts. Hermiticity, positivity by principal minors and the finite word equalities give a real polynomial feasibility problem for each fixed dimension. The shared products make it generally nonconvex. A verified candidate can be tested by adding linearly independent vectors until closure, without listing all words. A feasible size gives an upper bound. Absence of a solution at one size does not rule out all larger sizes. The bound uses finite target rank as an input. A finite sample cannot certify that hypothesis for an arbitrary unseen continuation.

This criterion differs from individually factoring the numbers $H_{u,v}=\operatorname{Tr}(R_u E_v)$. A common factorization would still have to obey $R_{uz}=\Phi_z(R_u)$, with the same completely positive maps and the same normalization for every history. A different pair of instruments for each cut, suffix or branch loses precisely this condition.

## 4. From one bit to arbitrarily large exact dimension

Here is an explicit family linking the probability, clock, common-cut and partial-occupation questions. The endpoints of the report are completely reliable. Most phases of the clock need never have a deterministic report. Nevertheless **every possible phase requires its own orthogonal direction**.

Pick an integer $u\ge2$, let $n=u^2+1$, and use the clock $j\mapsto j+1$ modulo $n$. All initial phases are available. You may ask one binary question upon stopping. Its yes probability is

$$
 h(j)=\begin{cases}0&j\in A=\{0,1,\ldots,u-1\},\\
 1&j\in B=\{u,2u,\ldots,u^2\},\\
 1/2&\text{otherwise.}\end{cases}
$$

Without the advance operation a single qubit suffices, using diagonal preparations with the required probabilities and one binary measurement. One level cannot give both zero and one. With a common advance and a stopping time from zero through $n-1$, the exact minimum becomes $n$, even allowing noisy intermediate channels whose persistent memory is fully counted.

**Proof.** Differences $bu-a$ with $1\le b\le u$ and $0\le a<u$ exhaust $1,\ldots,u^2$ exactly once, by the consecutive intervals $[(b-1)u+1,bu]$. Given phases $i\ne j$, take their nonzero difference modulo $n$ and its unique such expression. Advance both by $a-i$ modulo $n$. The first has answer zero and the second one. Pulling back that measurement through the identical sequence gives a present effect with these expectations. Its zero and unit eigenspaces are orthogonal. Therefore all $n$ preparations have pairwise orthogonal nonzero supports. Conversely use an orthonormal phase basis, the cyclic shift, and the diagonal effect with entries $h$. This realizes all stopping times indefinitely. A classical cyclic register also attains $n$. The same lower bound holds if the non-designated probabilities are unconstrained.

A concrete case has $u=3$, ten phases, zero at 0, 1, 2 and one at 3, 6, 9. For starting phases 8 and 2 the positive difference is 4. Write $4=6-2$ and advance by four. They reach 2 and 6. Every other pair gets a witness by the same arithmetic. In the large family only $2u/(u^2+1)$ of the phases require definite answers. This fraction tends to zero.

**Near-minimal deterministic support.** If $a$ phases are pinned to zero and $b$ to one, the two directions of their differences cover at most $2ab$ nonzero residues. Certifying every pair this way needs $2ab\ge n-1$, hence $a+b\ge\sqrt{2(n-1)}$. Our assignment uses $2\sqrt{n-1}$, and is exactly optimal if each *ordered* pair must admit a shift putting the first in zero and the second in one. That stronger requirement gives $ab\ge n-1$ and equality here. The distinction mirrors the difference between one working orientation and simultaneous named orientations in O022 and X025.

## 5. An error-tolerant common-cut bound

Assume the yes probabilities at the pinned entries have additive error at most $\epsilon\le1/2$ uniformly over phases and stopping times. For each pair the separating effect now gives $p\le\epsilon$, $q\ge1-\epsilon$. Factor the overlap as
$$
 \sqrt{\rho_i}\sqrt{\rho_j}=\sqrt{\rho_i}E\sqrt{\rho_j}+\sqrt{\rho_i}(I-E)\sqrt{\rho_j}.
$$
Split $E$ into two square roots, likewise $I-E$. The triangle inequality and Hilbert–Schmidt Cauchy–Schwarz bound the trace norm by $\sqrt{pq}+\sqrt{(1-p)(1-q)}$. This is the cosine of the difference of two angles with squared cosines $p,q$, so it is at most $2\sqrt{\epsilon(1-\epsilon)}$. Squaring and bounding the squared Hilbert–Schmidt norm by the squared trace norm yields $\operatorname{Tr}\rho_i\rho_j\le4\epsilon(1-\epsilon)$.

Put $S=\sum_i\rho_i$. Its trace is $n$ and $\operatorname{Tr}S^2\le n+4n(n-1)\epsilon(1-\epsilon)$ because every individual purity is at most one. Cauchy–Schwarz on its eigenvalues gives
$$
 \boxed{D\ \ge\ \frac{n}{1+4(n-1)\epsilon(1-\epsilon)}.}
$$

The bound is sharp at zero. At fixed nonzero error it ceases to grow linearly with $n$. The argument does not establish the optimal noisy coding rate. It quantifies how pairwise evidence can impose a **joint** dimension constraint. With a different experiment for each pair, the same two basis vectors could have been reused. A single initialization per phase prevents that reuse.

There is a graph version for arbitrary partial commands and nonuniform tests. Give initial states weights $w_i\ge0$ and an upper bound $b_{ij}$ on each squared overlap obtained from the best permitted *common* continuation. Set $b_{ii}=1$ and use 1 for unknown pairs. The identical trace proof yields
$$
 D\ge\frac{(\sum_i w_i)^2}{\sum_{ij}w_iw_j b_{ij}} .
$$
A perfectly separated clique recovers its size. Isolated clusters can be favored by changing the weights. This is a necessary constraint, and cannot enforce instrument reuse or phases. The stationary feasibility theorem supplies those additional constraints. The five-site reversible recurrence imposes even more when discarded information is forbidden.

## 6. Three orders of quantifiers

1. For each pair one may find a different stopping time. The preceding proof permits that.
2. All such tests act on a **single family** of preparations. This forces the orthogonal packing.
3. Each longer test is generated by the **same physical transitions**. This is a common polynomial system. A simultaneous static table of effects alone omits its transition equations.

A shared finite-dimensional quantum implementation satisfying the third condition gives the second, which gives all required pairwise tests. The reverse directions require constructions. B014's optimal binary comparison curve fixes the demand for a specified pair. The difference construction shows why indexing the answer only by the worst pair can lose an unbounded factor. J001 additionally fixes a common encoder for an entire input algebra. X017 changes the admissible operator class. C034 concerns consistency of comparison maps on reassociation, an extra requirement beyond scalar word probabilities. None of these choices follows from a count of available answers.

## 7. The exact cyclic pure-state problem

The sparse example and the odd-prime experiment B013 are endpoints of one spectral design problem. Suppose the phase register must be a pure orbit $\psi_i=U^i\psi$ for a unitary with $U^n=I$. Specify zeros on $A$ and ones on $B$ and leave all other probabilities free. Each advance must give the fresh preparation at the resulting phase. Set $\Delta=B-A$ modulo $n$ and $\zeta=e^{2\pi i/n}$. Then the minimum dimension **in this orbit model** is
$$
 \min\left\{|\operatorname{supp}w|:\ w_j\ge0,\ \sum_{j=0}^{n-1}w_j=1,\
 \sum_{j=0}^{n-1} w_j\zeta^{jd}=0\ \text{for every }d\in\Delta\right\}.
$$

To see necessity, project $\psi$ onto each eigenspace of $U$ and let $w_j$ be the squared norm in eigenvalue $\zeta^j$. A deterministic zero and a deterministic one of the same effect require orthogonal vectors. Their inner product is the displayed Fourier coefficient at the difference of their phase indices. Each occupied eigenspace needs at least one dimension. For sufficiency use a basis indexed by positive weights, the diagonal unitary with these eigenvalues, and initial amplitudes $\sqrt{w_j}$. The span of the one states is orthogonal to every zero state. Projecting onto that span gives the desired effect. This is one implementation of all delays by construction.

If $\Delta$ contains all nonzero differences up to reversal, Hermitian symmetry and Fourier inversion force $w_j=1/n$ for all $j$. This recovers the dimension law above. With a single adjacent difference and odd $n\ge3$, two occupied roots could sum to zero with positive coefficients only if antipodal, which odd order forbids. Three suffice. Put equal weights $1/(2+2c)$ on the roots with arguments $\pm(\pi-\pi/n)$ and weight $c/(1+c)$ on 1, with $c=\cos(\pi/n)$. The imaginary parts cancel and the real sum vanishes. For even order two antipodal roots suffice. This is the spectral form of B013's three-dimensional construction. The original unrestricted odd-cycle lower bound additionally uses orthogonality around an odd cycle and survives dropping the pure-orbit premise.

The bridge to COPY is precise. Prescribed zero Fourier coefficients are linear constraints on one nonnegative weight vector. Prescribed joint sign balances in X029 force zero coefficients of **products of the same signs**. In each case one must impose all the vanishings on one realization. Only the orbit problem above reduces to support minimization of this one vector. Importing that reduction into the unrestricted eleven-site problem would discard its Boolean product constraints.
