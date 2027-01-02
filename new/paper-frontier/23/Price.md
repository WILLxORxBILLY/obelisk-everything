# How much certainty costs

## Exact scores on the original eight

[Integer character calculation](query.g) on the generated permutation group, with [class representatives and multiplicities](counts.txt), gives the following squared-degree supports. Entries count each irreducible once if present. GAP computes the irreducibles. For each class of size $c$ with $f$ fixed masks its contribution to multiplicity is $cf^j\overline{\chi}/|H_z|$. Total degrees with multiplicity must give $256^j$. Every multiplicity is tested integral and nonnegative.

| $j$ | full $O$ | charged stabilizer | singular nonzero stabilizer |
|---:|---:|---:|---:|
|0|1|1|1|
|1|10,782|2,670|2,655|
|2|5,604,624|336,656|327,407|
|3|156,733,692|2,398,476|2,189,068|
|4|343,403,452|2,902,550|2,579,696|
|5|348,364,016|2,903,040|2,580,480|
|6|348,364,800|2,903,040|2,580,480|

In particular, $W$ is the **only** missing type at five full factors. The thresholds also follow without these character tables by the [geometric proof](Collision.md). At eleven calls both scores top out at $1-\delta$, where $\delta=784/348364800$. At twelve write $p$ for the zero-sector weight. With the remaining energy allocated proportionally to 120 and 135, the simultaneous frontier is
$$
 P_g=1-p\delta,\quad
 P_s=\frac{(\sqrt{p(1-\delta)}+\sqrt{255(1-p)})^2}{256},
 \qquad 0\le p\le\frac{1-\delta}{256-\delta}.
$$
Larger $p$ is dominated. This follows by taking the scalar product of two unit vectors along the first quadrant. For a grade error tolerance $\tau$, take $p=\min(\tau/\delta,(1-\delta)/(256-\delta))$. The exact-grade endpoint gets only $255/256$ signed. At the other endpoint the signed error is $784/89181388800$, about 8.79 parts per billion. Even after optimal parallel preparation and detection the latter is strictly positive. At thirteen both scores reach one.

## Every proper linear sign request with grade costs twelve

Fix a representative $U_F$ and write the unknown as $U_F J_b$ up to scalar. After $F$ is known, any requested signs of specified **input** grades reduce to $B(b,x)$ with known offsets. At twelve calls, require $F$ and any **predeclared** proper linear image of $b$. Choose a coset of the span of the desired character labels that avoids zero. Superpose all total grades in that coset uniformly. For each $z$ the stabilizer construction coherently recovers $F$ in orthogonal states. Use a known controlled isometry on each $z$ to leave $|z,F\rangle$ with its $U_F$ phase removed. Orthogonality follows from distinct output totals for a common $F$ and from orthogonal learned frames within a branch. Known input $z$ may be retained in a spectator register. The remaining phases are $(-1)^{B(b,z)}$. Fourier readout recovers the requested bits exactly. A uniform superposition over **all nonzero** labels and Fourier readout attains $255/256$.

Thus any seven independent signed readings together with all grades cost exactly twelve. A single reusable preparation supporting two later choices whose spans together fill the eight-space costs thirteen. Even with a destructive read chosen afterwards, exact different outcomes require orthogonal supports. Every pair of fine labels differs on at least one of the two possible readouts, so a joint fine decoder exists. This is the composition obstruction.

A stronger necessary condition applies to nonlinear requests accompanying exact $F$. For any purified successful grade protocol the vectors for different $F$ have mutually orthogonal spans. Their averages over $b$ lie in the zero coefficient sector as functions of $F$. If any such vector were nonzero, taking its inner product would produce a point mass in that proper invariant coefficient space. Transitivity would then give the whole regular space. Hence each sum over $b$ vanishes. Within a frame, every exactly distinguished answer class must separately sum to zero, excluding even **one** singleton. For example the single Boolean question “is $b=0$?” alongside grade costs thirteen, while seven linear bits can cost twelve. No sufficiency for arbitrary partitions is assumed.

## Exact all-size family

Take a split $2m$-space $V=L\oplus L^*$, $q(u,v)=v(u)$, $m\ge2$. Promise only grade shears $(u,v)\mapsto(u+Av,v)$ for binary alternating $m\times m$ matrices $A$ and the full kernel. These exist in the real monomial model by quadratic sign gates in the appropriate basis, or by products of the two-direction shears in the full isometry bank. In the original eight choose $L$ spanned by $9,6,96,144$ or use the first three directions with a passive hyperbolic complement and full kernel.

The grade group is additive $\Lambda^2 L$. On a tuple with second coordinates spanning $Y\subset L^*$ the stabilizer is $\Lambda^2 Y^\circ$, where $Y^\circ$ is the annihilator. Its orbit contains exactly the characters trivial there. A character is an alternating form on $L$, and triviality means $Y^\circ$ is totally isotropic. A rank $2r$ form has maximal isotropic dimension $m-r$ by splitting off the radical and using symplectic pairs. Thus the character first occurs at **exactly $j=r$**. With $s_m(j)$ the fraction of forms of rank at most $2j$,
$$
 s_m(j)=2^{-\binom m2}\sum_{0\le r\le\min(j,\lfloor m/2\rfloor)}
 \frac{\prod_{i=0}^{2r-1}(2^m-2^i)}
 {2^{r^2}\prod_{i=1}^r(4^i-1)}.
$$
Count surjections to a fixed symplectic space modulo changes of symplectic basis. The denominator counts ordered symplectic bases by choosing a nonzero vector, its partner with pairing one, and recursing on their perpendicular.

The grade stabilizer has parameter $m$ if $v=0$ and $m-1$ otherwise. The restricted tuple argument still uses arbitrary functionals on the smaller space. Therefore at $2j+1$ both scores are $s_m(j)$, at $2j+2$ the two component scores are $s_m(j),s_{m-1}(j)$ with weights $2^{-m},1-2^{-m}$. Insert these in the simultaneous frontier. **Grade costs $m$ and signed costs $2\lfloor m/2\rfloor+1$.** An extra call is needed exactly at even $m$. A passive complement multiplies all orbit populations equally and does not affect the formula. [Exact tests](check.py) independently generate reachable character XOR sets through $m=6$ and check the threshold arithmetic through 100.

## Scaling beyond this family

The same singular-subspace mechanism gives a constructive upper bound for any full split bank, $m\ge2$. Put $c=\lceil m/2\rceil$, $j=2m-c$. For every $c$-space $W\subset L$ take an ordered basis of $W^\perp$. Its pointwise stabilizer is $\Lambda^2 W$ by the alternating-correction proof. Every irreducible of $O$ restricts to some character of $\Lambda^2 L$. The corresponding alternating form admits a $c$-dimensional isotropic subspace $W$, so that irreducible has a vector fixed by this tuple stabilizer. It therefore occurs in the tuple orbit by reciprocity. Hence $b\le j$.

For grade alone fix nonzero $z\in L$. The same bases may begin with $z$. Apply the argument in $H_z$ with the remaining $j-1$ positions. Thus grade takes at most $2j$ and signed at most $2j+1$. This sharpens the trivial free-basis construction, and is sharp at $m=4$. The shear subpromise gives linear lower bounds. No all-rank equality for the full orthogonal groups follows.

An alternative grade upper test uses a single charged flag. Inside its perpendicular take a maximal singular $(m-1)$-space and repeat with $c'=\lceil(m-1)/2\rceil$. The singular flag can be cheaper in the odd case. Confusing singular and charged flags could lose two calls in that proof.

## Resource ledger and prior work

For the original eight the physical assumption is stable forward access to one unknown four-qubit unitary channel on arbitrary entangled inputs. The construction uses 48 or 52 query qubits in parallel, general noiseless controls, a measurement and a 29- or 37-bit classical label. No outside entangled reference is required at those thresholds. In fact the [multiplicity minima](results.txt) at $j=5$ on the supported subspaces are $341,65472,100254$ times the constituent dimension, exceeding the required orbit sizes $1,120,135$ for regular multiplicity. For $j=6$ the full group ratio is at least 212226, exceeding 16. Thus the simultaneous twelve-call probe fits as well. The covariant measurement is a compression of a group-coordinate measurement. Extend the prepared subspace into that many coordinates in the same large registers. This counts coherent data width, excluding control hardware.

Even twelve four-qubit registers span $2^{48}$ dimensions. One dense double-complex state vector alone costs 4 PiB. A generic unitary on $k$ qubits can be synthesized with $O(4^k)$ arbitrary rotations and elementary gates via recursive cosine-sine decomposition, ignoring precision. The orbit construction instead admits classical tables of subgroup transversals and permutations on occupied labels. Listing $N$ grade matrices at eight bytes each already uses about 2.79 GB. No low-depth preparation, robustness to noise, physical occurrence or access to the original causal bearer follows. Dropping stability can erase all signed information by redrawing the kernel at each use. A fixed grade-only read service cannot learn it at any budget. No information about the scalar $\pm I$ is acquired.

[Low, Theorem 6](https://arxiv.org/abs/0907.2833) uses both a Clifford operation and its inverse. [Copeland and Pommersheim](https://arxiv.org/abs/1812.09428v3) give the individual finite-group query optima. Real Pauli reduction, exterior powers, finite-group induction, rank enumeration and the Weyl model are standard ingredients. This checkpoint derives the common allocation law, the collision-line obstruction, the promised-bank prices and the certainty boundary in this setting. The literature check is targeted. No priority or general speedup is claimed.
