# The joint law on a named random panel

**Result.** With the edge names retained, a single copy of the conditional physical state for a random panel of up to $c r\log r$ signs, $0<c<1/e$, is asymptotically equivalent, for decision problems about those signs, to a classical channel. Draw one fair orientation, then pass the entire uniform sign string through independent binary channels with common signed bias $\pm B_r/\sqrt r$. The orientation stays hidden. Error here is average trace distance, equivalently total variation after the sufficient measurement below. This is a written theorem. [Lean](Probe.lean) and [Tail](Tail.lean) check individual steps identified below. They do not certify the entire theorem.

The coefficient $c$ is a **sufficient panel length parameter** in this proof. Its numerical resemblance to the proposed upper bound has no evidentiary value. The theorem works with the *actual* unknown $B_r$.

## 1. Formulation and exactly retained information

Use [the previous normalization](../Proof.md). $r\ge5$ odd, $M=2^{r-1}$, $N=rM$, $d=2^M$, and $A$ is the site by center biadjacency of the binary cube. $AA^t=I$ over the binary field by counting common neighbors. On edge $e=(i,j)$ put $P_e=-\mathrm iY_i Z^{A_j}$, a real symmetric involution. Let
$$
 T_\sigma=\frac{\sqrt r}N\sum_e\sigma_eP_e,\quad
 B=B_r=\max_\sigma\|T_\sigma\|,\quad h=N\lceil\log r\rceil.
$$
$\sigma$ ranges over all signings. A case contains the signing and a physical system. Supply the positive trace rule. The density on this direct sum is
$$
 \Omega=\bigoplus_\sigma T_\sigma^{2h}/\sum_s\operatorname{Tr}T_s^{2h}.
$$
Its block masses are $\nu_h$, its normalized blocks $\rho_{\sigma,h}$. Write $\phi$ for expectation in this state. Put $D_e=\bigoplus_\sigma\sigma_eP_e$, $A_e=D_e/\sqrt M$ and $T=\sum_e A_e/\sqrt N$. These operator symbols are distinct from the binary matrix $A$. If $\lambda$ has the $\Omega$-weighted spectral law of $T$, it is symmetric and
$$
 J_h=\phi(T^2)=\frac{\sum_\sigma\operatorname{Tr}T_\sigma^{2h+2}}{\sum_\sigma\operatorname{Tr}T_\sigma^{2h}},
 \qquad \Pr(|\lambda|<(1-t)B)\le 2^{N+M}e^{-2th}.
$$
Keep a single top eigenvalue in the denominator. Taking $t=1/\lceil\log r\rceil$ gives $J_h=B^2+O(1/\log r)$ by the [uniform bound](../../../../Proof.md). See jointSqueeze. This uses a ratio of sums.

For a mask $F$, let $U_F$ be the descending product. Sort signed words using one minus per conflicting inversion. Write $a_t(F)$ for their integer imbalance at length $t$ and edge parity $F$. Then
$$
 \sum_\sigma \nu_h(\sigma)\chi_F(\sigma)\rho_{\sigma,h}
 =\frac{a_{2h}(F)}{d\,a_{2h}(0)}U_F. \tag{1}
$$
Expand the numerator and pair signs on any differing bit (kill). Here $\chi_F=\prod_{e\in F}\sigma_e$. Equation (1) includes the empty mask. Thus the physical marginal is exactly $I/d$. A skew word has zero coefficient by transposition. For a Hermitian word, the optimal bias for predicting this parity with a single physical copy is the absolute coefficient ratio. Indeed the score is the trace pairing with a Hermitian contraction, maximized by the signed word itself. A nonzero bias need not force the answer.

Call an ordered panel good when its edges form an induced matching. Sample $k$ uniform edges with replacement independently of the case. Conditional on one edge, the fraction forbidden for another is at most $2r/M$ by the two cross incidences. Failure costs at most $k(k-1)r/M$. For a good panel all words commute and every nonempty subword is traceless by its distinct X sites. Thus the selected signs $s$ are **uniform**. Fourier inversion of (1) says the conditional density given $s$ is diagonal in the simultaneous $P_e$ measurement and scalar within each joint eigenspace. Every eigenspace has rank $d/2^k$ by expanding its projector. One can reconstruct the density by preparing the maximally mixed state in the reported space. Consequently even collective measurements on this copy give no further information about $s$ (simulator). The measurement outcome $y$ is uniform and independent of the error string $z=s y$ in sign notation, whose Walsh coefficients are
$$
 \widehat q_E(F)=\phi\big(\prod_{i\in F}D_{e_i}\big).
$$
These are conditional on the actual names $E$. There is no erasure of names in the estimate.

## 2. Controlling many observables together

Two inputs from the earlier work are essential. Every state on the direct sum satisfies
$$
 \sum_e \langle A_e\rangle^2\le e_{\rm nat}=\exp(1)=:C
$$
by the [weighted rotation argument](../../../../Proof.md) and convexity over blocks. Every edge conflicts with at most $\Delta=2(r-1)(r-2)$ others. Hence for unit real coefficient vectors $u,v$, $X_u=\sum u_e A_e$ satisfies
$$
 \|X_u\|\le\sqrt C,\qquad \|[X_u,X_v]\|\le\gamma=2\Delta/M.
$$
For the second inequality use the row and column sums of the conflict matrix.

**Collective estimate.** For any orthonormal family of $l=\exp(o(r))$ such vectors,
$$
 \Big\|\sum_{j=1}^l X_j^2\Big\|\le C+e^{-\Omega(r)}=:C_* . \tag{2}
$$
Here and below the exponential error is uniform for the explicit rank bound used in §3. To prove it, measure each $X_j$ in sequence with Gaussian operators
$K_y=(2\pi s^2)^{-1/4}\exp(-(y-X_j)^2/(4s^2))$, $s=M^{-1/4}$. Their squared integral is identity. The averaged channel $\Phi_j$ multiplies matrix elements in that basis by $\exp(-(x-x')^2/(8s^2))$, hence is conjugation averaged over centered Gaussian times of variance $1/(4s^2)$. Integrating the derivative gives $\|\Phi_j(H)-H\|\le\|[X_j,H]\|/(2s)$. In particular any string of at most $l$ such channels changes $X_i$ by at most $l\gamma/(2s)$ and $X_i^2$ by at most $l\sqrt C\gamma/s$, by telescoping and contraction.

Let $m_i$ be the expectation of $X_i$ in the final posterior and $y_i$ the pointer. Pointwise $\sum_i(2y_i m_i-y_i^2)\le\sum_i m_i^2\le C$ (pointerBudget). Just before step $i$ let $b_i$ be the unconditional second moment of $X_i$. Then $\mathbb E y_i^2=b_i+s^2$. Evaluating $m_i$ immediately after its own measurement instead gives $\mathbb E y_i m_i^{\rm immediate}=b_i$ by scalar Gaussian integration. The later channels change this cross moment by at most $\sqrt{C+s^2}\,l\gamma/(2s)$ by conditioning on the prefix and averaging over the future. This proves (2) in every initial state with excess at most
$l s^2+l^2(\sqrt C+\sqrt{C+s^2})\gamma/s$.

## 3. Why the nonconstant modes disappear

Let $G_{ef}=\phi(A_eA_f)$. This is real symmetric positive semidefinite, trace $r$. Even cube translations and permutations of directions preserve it, since they permute sites, centers and all signings. The constant unit vector $u$ has eigenvalue $J_h$. Every eigenvalue on $u^\perp$ has multiplicity at least $r-1$ there. Indeed edges are indexed by an even vertex and a direction. Fourier transform the vertex. Nonconstant characters are subsets modulo complement, with unique smaller representative since $r$ is odd. A nonempty orbit has at least $r$ members with identical block spectra. The constant vertex block has constant diagonal and constant off-diagonal by permutation symmetry.

Put $L=\lfloor r^b\rfloor$, $Cc<b<1$, and $\alpha=r^{-2L-4}$. Project onto $u$ and all eigenvectors of $G$ above $\alpha$, a space $P$ of dimension at most $1+r/\alpha=\exp(o(r))$. By (2) its trace mass is at most $C_*$. Thus the largest nonconstant eigenvalue is at most $C_* /(r-1)+\alpha$ (nonconstantMode).

Consider the ordered tensor $V_m(i_1,\ldots,i_m)=\phi(A_{i_1}\cdots A_{i_m})$. Its constant coefficient is $\phi(T^m)$. For $1\le m\le L$,
$$
 \|V_m-\phi(T^m)u^{\otimes m}\|_2^2
 \le m\left[(C_* /(r-1)+\alpha)C_*^{m-1}
       +2\alpha r^{m-1}+8m^2r^m\Delta/N\right]. \tag{3}
$$
To see this, move a chosen slot to the front. Each adjacent swap changes the tensor in squared norm by at most $4r^m\Delta/N$ by counting conflicting pairs and bounding each entry by $M^{-m/2}$. A move costs at most $m$ such errors in norm. With the first slot in $I-P$, Bessel's inequality in the state inner product bounds the sum of squared entries over this slot by $\alpha\phi(H^*H)$ for suffix product $H$. Indeed the vectors $X_j\Omega^{1/2}$ for a Gram eigenbasis are orthogonal with squared norms the eigenvalues. Summing over all suffixes gives $r^{m-1}$ by $\sum A_i^2=rI$. Union over slots and use $(x+y)^2\le2x^2+2y^2$. Inside $P^{\otimes m}$, partition by first nonconstant slot. For a slot away from the front, the preceding constant factors are powers of $T$. **They must be handled.** Since $[T,\Omega]=0$, cycle the preceding $T$ factors to the end without any swap error. Apply the same Bessel bound with the largest nonconstant eigenvalue. The sum of suffix squared norms is bounded by $C_*^{m-1}$ by repeated (2), also for the fixed factors $T$ since $T^2\le C_* I$. This gives (3).

## 4. No truncation assumption on the channel

Compare $q_E$ to the mixture $q_*$ of independent signs of common bias $\lambda/\sqrt r$ with the actual weighted spectral law. Its order-$m$ coefficients are $r^{-m/2}\phi(T^m)$. For good panels, Parseval applied to densities relative to uniform gives a sum of squared coefficient differences. Averaging its degrees $1$ through $L$ with the good indicator costs at most
$$
 \sum_{m=1}^{\min(k,L)}\binom km r^{-m}\|V_m-\phi(T^m)u^{\otimes m}\|^2=o(1).
$$
Drop the indicator only after squaring. The first term of (3) costs $O((k/r)\exp(C_* k/r)/r)$, the second at most $2k\alpha (1+k)^L$ and the last $\exp(o(r))\Delta/N$. All vanish for $k\le c r\log r$.

For the tail, extend the experiment to bad lists by sequential projective measurements of the $D_e$. For any past record the next-bit conditional bias $b_e$ in the posterior obeys $\mathbb E_e b_e^2\le C/r$. If the density of the prefix relative to fair bits is $p$, the extended densities are $p(1\pm b_e)$. Thus the mean square density at length $j$ is at most $(1+C/r)^j$ (posteriorGrowth). Walsh energy involving the last coordinate is at most $(C/r)(1+C/r)^{k-1}$ by taking the half difference. On good lists the order is immaterial. Keep the good indicator, permute any chosen coordinate to the end, then drop the indicator. Summing over coordinates bounds degrees above $L$ by
$$
 \frac{k C}{r L}(1+C/r)^{k-1}=o(1)
$$
(tail). The same estimate holds for $q_*$ since $B^2\le C$. The squared distance of the tails is at most twice their combined energy (splitBound). Cauchy–Schwarz now gives vanishing mean total variation. The symmetry of the posterior is only needed on good lists.

Finally replace $|\lambda|$ by $B$ using the concentration in §1. A single coin's square-root probability vector changes by $O(t/\sqrt r)$ off the exceptional event, since the probabilities stay away from zero. Tensoring multiplies squared Hellinger distance by at most $k$ by the product formula for affinity. Total variation is bounded by the Euclidean norm of the square-root difference by Cauchy–Schwarz. Thus the extra cost is $O(t\sqrt{k/r})+o(1)=o(1)$. This proves the named-panel theorem.

## 5. Operational threshold and its circuit cost

Here the decision compares the true joint record $(E,s,y)$ with the product of its sign and physical marginals for the same names. It does **not** test two advertised mathematical conjectures by force. Condition on good panels throughout, at vanishing cost. An arbitrary measurement may depend on the panel. The simultaneous measurement is sufficient. Circuits below see classical inputs, and any sign-dependent postprocessing is charged. Supplying the desired decision as a measurement control would change this model.

* For $k=o(r)$ even the optimal statistical test loses its advantage. Relative to fair signs the likelihood of $z$ with $a$ positive and $b$ negative is
$$
 L=\tfrac12[(1+x)^a(1-x)^b+(1-x)^a(1+x)^b],\qquad x=B/\sqrt r.
$$
Its second moment is $((1+x^2)^k+(1-x^2)^k)/2$ by multiplying independent coordinates (mixtureSquare). This tends to one. For any fixed $k$ the optimal ideal test accepts when $L>1$, an outward threshold by outward.
* At *any* allowed panel length, a Boolean output with $s_0$ shared change nodes factors through at most $2s_0+1$ affine parities of its inputs. Expand each gate operand and the final wire in original inputs and preceding products. Condition on the names and on the uniform independent $y$ in the ideal experiment. This leaves at most that many parities of $z$. By row elimination $l$ independent rows give $l$ pivot bits XOR a function of disjoint remaining bits. Conditional on the orientation this is a noisy translation of $l$ independent biased bits. Uniform stays uniform. Total variation contracts (garble), and Cauchy–Schwarz gives at most $\frac12\sqrt{(1+B^2/r)^l-1}$. This vanishes for $s_0=o(r)$. Mixture and the proved simulation preserve the bound up to $o(1)$.
* Use $k=2r$. Take the two majority bits on disjoint halves of $z$ and report agreement. Given the hidden orientation the two votes are independent. Along any subsequence $B\to b$, each sum divided by $\sqrt r$ tends to a unit-variance normal with mean $\pm b$ by the bounded triangular-array CLT (each centered summand divided by $\sqrt r$ is at most $2/\sqrt r$). Hence the signed contrast $2\Pr(\text{agree})-1$ tends to
$$
 f(b)=(2\Phi(b)-1)^2=\operatorname{erf}(b/\sqrt2)^2.
$$
The exact null contrast is zero. The product witness keeps $B$ bounded away from zero. Each full adder consumes three equal-weight bits, replacing them by a sum and carry with one change (fullAdder). Compress to two rows, ripple through $O(\log r)$ columns, and compare with $(r+1)/2$ by adding a fixed offset. Thus $O(r)$ changes suffice. This proves the **sharp order** for a nonzero gap over independence. It gives no lower bound on preparing the state.
* Since $f$ is continuous and strictly increasing on the positive axis, the unrestricted conjecture is equivalent to $\limsup(2\Pr(\text{agree})-1)\le f(1/\sqrt e)$. This is one uniform family of Boolean queries on actual outcomes. The extra panel length allows consistent estimation of $B$ from a single physical copy given the corresponding signs. For $k=\lfloor c r\log r\rfloor$, use $\sqrt r|\sum z_i|/k$. In the ideal experiment its squared error has expectation at most $r/k$. Transfer the probability of each fixed error event by total variation. This is an information statement conditional on a supplied joint sample.

## 6. Exact force, finite memory and crossing cost are three different questions

**Exact densities.** $\rho_{\sigma,h}$ as a complete mathematical table determines $T_\sigma^2$ by the unique positive $h$-th root and normalization $\tau(T_\sigma^2)=1/M$. Two edges $e,f$ forming an induced matching have a unique unordered pair product label. Indeed the X mask identifies both sites and the Z mask after removing those sites identifies both centers by invertibility of $A$. The alternative pairing is absent. Thus the coefficient in the square relative to $P_e P_f$ is $2r\sigma_e\sigma_f/N^2$. Join every such pair in a graph on the $N$ incidences. The forbidden neighborhood including self has size at most $2r^2$. Two vertices have a common neighbor when $M>4r$. Hence for all odd $r\ge7$ the density identifies the signing up to one global flip. Conversely the flip preserves it. There are exactly $2^{N-1}$ classes, and the parities on a spanning tree give a minimal $N-1$ bit description. This statement concerns an exact table, far stronger access than one sample.

**Signed prefix memory.** For arbitrary words and arbitrary suffixes, the terminal query asks for a signed parity return, giving zero off the empty mask. The state $(F,s)$ is the edge mask and sorting sign. An append toggles its edge and multiplies by the sign of the crossed letters. Each action is an involution. Both signs at each mask are reachable by an extra conflicting commutator. A suffix cancelling a given mask separates it from every other mask and distinguishes the two signs. Exactly $2^{N+1}$ future classes are forced, versus $2^N$ for the unsigned return. This includes general continuations, with no restriction to a single fixed horizon. [Future.obl](Future.obl) checks 8 and 4 on a conflicting pair. It uses the positive-return indicator, which has the same signed future classes since a cancelling suffix can choose its sign.

**Cost of an inversion read.** Restrict a word of length $n$ to two conflicting letters. Write $x_i=1$ for X, and sort Z before X. Then $q=\bigoplus_{i<j}x_i(1+x_j)$. The quadratic part is the second binary digit of the weight, since it counts unordered pairs modulo two. Process two bits at a time with one carry and retain the low bit. At odd length initialize with the first bit. Exactly $\lfloor n/2\rfloor$ changes suffice. For necessity its polar form has matrix $I+\mathbf1\mathbf1^t$ over the binary field, of rank $2\lfloor n/2\rfloor$. A circuit with $s$ products is affine on a nonempty affine subspace of codimension at most $s$. At each gate fix a nonconstant operand to zero on the current subspace, or skip if an operand is already constant. All earlier outputs remain affine. On this subspace the polar form vanishes on direction pairs. Modulo its radical an isotropic subspace has dimension at most half the rank by orthogonal-complement dimension. This proves the lower bound even with arbitrary sharing. The same argument applied to the direct sum of two three-bit majority polar forms gives exact cost two for [Vote.obl](Vote.obl). This is a word-level theorem, with no automatic cost lower bound for the sum over words.

**Limit of the reduction.** For each $0<b<\sqrt C$, the hidden-orientation coin model is positive, exchangeable and has the same full finite support for large $r$. Every posterior next-sign squared bias is at most $b^2/r$. Choosing $b=1$ passes these conditions and exceeds $1/\sqrt e$. Even the response budget and all Boolean force answers on this experiment alone cannot certify the constant. This comparison law has no demonstrated simultaneous extension to the original overlapping Pauli system. It is not a physical counterexample.

## 7. Exact joint cost of composing arbitrary prefixes

There is a stronger cost theorem for the original cube. The inputs are the two full edge-parity vectors $x,y$ and their central sign bits. We permit any fixed choice of **real sign** representative for each mask. Only these input wires, constants, free affine operations and shared two-input changes are available. The result is the concatenated mask and its central sign in that same convention. For odd $r\ge3$,
$$
 \boxed{\min_{\text{sign conventions}} c_{\wedge}(\text{concatenation})=M-1.}
$$
This concerns two independently variable prefixes with arbitrary lengths. It excludes nonlinear supplementary wires, history-dependent encodings, and extra phases.

**Upper bound.** Use the actual signed Pauli normal form. A mask $x$ has site and center boundary vectors $a,b$, and positive representative $X^aZ^z$ with $z=a+Ab$. The physical letters have exactly this form. Concatenation requires one scalar $z(x)\cdot a(y)$ in addition to affine wires. Since $z$ is even,
$$
 z(x)\cdot a(y)=\bigoplus_{i<M} z_i(x)\,\big(a_i(y)\oplus a_M(y)\big)
$$
with indices starting at one. Exactly $M-1$ changes suffice. [Fusion.lean](Fusion.lean) checks this elimination by induction. This representation retains the full mask even when two different masks give the same physical label.

**Rank.** Connectedness makes the image of the incidence boundary all $(a,b)$ of equal parity. A path realizes a pair of odd endpoints, and such pairs span the even subspace. Because $A$ is invertible and parity preserving, the labels $(a,z)$ therefore range over arbitrary $a$ and arbitrary even $z$. The commutator pairing $z\cdot a'+z'\cdot a$ has radical exactly $z=0$, $a$ constant on sites. Its pullback to masks has rank $2M-2$. Equivalently the quotient coordinates are $(a_i+a_M,z_i)_{i<M}$, with the usual nondegenerate alternating pairing.

**Lower bound independent of gauge.** Rechoosing signs by an arbitrary function $q$ adds $q(x)+q(y)+q(x+y)$ to the crossing bit $c(x,y)$ over the binary field. Hence $c(x,y)+c(y,x)$ always equals the commutator $x^t G y$ (invariant). If concatenation costs $s$ changes, set incoming central signs to zero and use the circuit twice in opposite orders. This computes the commutator with at most $2s$ changes. As a quadratic function in the combined variables its polar matrix has off-diagonal blocks $G,G^t$, hence rank $4M-4$. The affine-subspace argument in §6 gives $2s\ge2M-2$. The rank and circuit argument here is a written proof. The kernel checks gauge cancellation, removal of one coordinate and the last scalar implication. [Fusion.obl](Fusion.obl) computes the compressed dot product at $r=3$. [Independent checks](ranks.txt) exhaust all $2^{24}$ pairs of masks there and compute the binary ranks through $r=9$.

**Weighted future.** If the present record represents a mixture of signed traces, take as target the unnormalized signed return after any specified suffix. Its exact minimal linear record is the vector of net signed masses by mask. Each suffix reads, up to a known sign, precisely one coordinate. Every coordinate has such a suffix. This proves necessity even for arbitrary encodings in the sense of equality of fibres. For signed linear combinations the linear rank is $2^N$. For positive-return *probabilities* instead, positive and negative masses must be separated. For a single-word signed record the reversible $N+1$ bits of §6 suffice. None of these three claims is a complexity lower bound on computing just $J_h$ at a prescribed clock.
