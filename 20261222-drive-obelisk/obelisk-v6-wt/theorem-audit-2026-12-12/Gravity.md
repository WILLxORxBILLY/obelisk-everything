# From comparison graphs to control costs and gravity

December 12, 2026, Chicago. This pass checks selected implications against the exact models in 18 source bundles. The proofs added here are written arguments. No claim of historical priority is made.

## 1. Which originals are indispensable determines an exact physical cost

Use [Composition Cost, lines 13–38](../composition-cost/README.md#L13). Data labels are nonzero vectors in the binary symplectic space of dimension $2n$ representing Hermitian $n$-qubit Paulis up to phase. A fixed word uses pulses
$$
 e^{i\theta P_s\otimes H},\qquad s\in S,\quad H=H^*,\quad H^2=I .
$$
The supplied model allows arbitrary auxiliary dimension, a fixed pure auxiliary input, free auxiliary unitaries, disposal and classical mixtures of fixed words. It excludes adaptive selection of later data axes and free data operations. Write $M$ for the matrix of installed data columns and $w=\min_{Mz=v}|z|$ for the fewest columns summing to nonzero $v$. An absent representation gives infinite width.

**Correction to the scope of line 38.** Under *these* rules every finite-width target has exact quarter-turn cost
$$
 K_S(v)=2w-1 .
$$
The stated sufficient condition on the running anticommutators is redundant. The suggestion that some finite-width menus might cost more or fail is false with the permitted coupling. The example about commuting **unassisted** pulses remains correct. No prior paper was needed to find this scope error.

### Proof of the upper bound

Take any shortest list. Start with the first axis coupled to an auxiliary $X$. Maintain the signed joint generator of the rotation built so far, whose auxiliary factor is $X$ or $Y$ up to sign. For the next axis use

| Its relation to the running data Pauli | Auxiliary factor for this pulse |
|---|---|
| Anticommutes | $I$ |
| Commutes | $Z$ |

The new joint generator $Q$ always anticommutes with the running one $A$. Conjugate the current rotation by $e^{i\pi Q/4}$. The new generator is $iQA$. It has the XOR data label and retains an $X$ or $Y$ auxiliary factor up to sign. This uses the standard conjugation identity in [Smith, Cautrès, Stephen and Poulsen Nautrup, arXiv 2408.03294v3, equations 12–13](https://arxiv.org/pdf/2408.03294v3#page=4). Their Theorem 2 concerns generation on the data alone. Its $2n+1$ lower bound for full Lie generation does not apply to this extension.

The final signed auxiliary Pauli is computable in advance. Prepare its $+1$ eigenstate, or keep a fixed $+X$ input by starting with $Y$ if the number of auxiliary toggles is odd and correcting the central rotation sign. The action on the data is exact even with a reference, the auxiliary is returned unchanged, and the word uses one central rotation plus two pulses per additional label. For example $ZI,IZ$ suffice for $ZZ$ in three assisted pulses. The two local data factors alone could only give product unitaries.

### Lower bound and every rotation angle

The key estimate in [Composition Cost, lines 40–83](../composition-cost/README.md#L40) survives rechecking. For $k\le2w-2$ write $U=\sum_x P_x\otimes C_x$. Then
$$
 \|C_0\|+\|C_v\|\le1 .
$$
For clarity, maximize $|T|-2r(T)$ over the pulse positions, taking the empty set on a zero maximum. Rank is computed modulo $v$. The span $W$ of the chosen original labels cannot contain $v$, since then $r(T)\ge w-1$ while $|T|>2r(T)$. After contracting $W$ as well, every remaining sublist has size at most twice its rank by maximality. [Edmonds, Minimum Partition of a Matroid into Independent Subsets, 1965, pp. 67–69](https://nvlpubs.nist.gov/nistpubs/jres/69B/jresv69Bn1-2p67_A1b.pdf) gives two independent lists in this quotient. Keeping the $T$ pulses intact, expand only those two lists. Their two subset-sum maps are injective in the quotient, so relevant branches form a partial matching. Each branch is a scalar times a unitary supported on one coset of $W$, hitting at most one of $0,v$. The normalized partial trace coefficient of a unitary has norm at most one. Cauchy–Schwarz on the two lists of absolute sine/cosine products, each of squared norm one, gives the bound. This proof uses fixed axes and scalar angles. [Packing](../composition-cost/Packing.lean) and [Match](../composition-cost/Match.lean) formalize parts of it.

**Extension.** For the target $e^{i\theta P_v}$ set $c=|\cos\theta|,s=|\sin\theta|$. The optimum half diamond error is
$$
 d(k)=
 \begin{cases}
 s & k<w,\\
 cs & w\le k<2w-1,\\
 0 & k\ge2w-1.
 \end{cases}
$$
Infinite width uses only the first branch. Below width the output Choi state has no support on the target Pauli vector. Compress to the identity and target two-plane, sending everything outside to the identity vector. This fixes the ideal Choi state while collapsing the actual state to the idle one. The resulting trace distance is $s$, attained in diamond distance by idling since every pure input has overlap magnitude at least $c$.

In the middle range let $p_0,p_v,z$ be the two diagonal entries and cross entry of the normalized output Choi state on that plane. For a single word,
$$
 2|z|\le 2\sqrt{p_0p_v}\le 1-p_0-p_v .
$$
The last step follows from the coefficient bound. The inequality persists under mixing. Pinch away cross terms with the orthogonal complement, of mass $h=1-p_0-p_v$. The two-plane difference has trace norm at least twice its off-diagonal magnitude, hence half the full trace norm is at least $cs-|z|+h/2\ge cs$. Mixing idle and $P_v$ with probabilities $c^2,s^2$ attains this even with a reference, since the remaining channel difference is a commutator times $i\sin\theta\cos\theta$. The conjugation construction gives the final branch. At $\theta=\pi/4$ the original three plateaus hold for **every** menu. The same coefficient estimate bounds process fidelity by $1/2$ below the exact cost.

### Composition with the original-object deletion theorem

For a spanning menu the worst quarter-turn cost is $2R(\ker M)-1$. Here $R$ is the binary Hamming covering radius, because syndrome classes are precisely the cosets of the kernel. This last equivalence is classical [Graham and Sloane, On the Covering Radius of Codes, p. 8](https://www.math.ucsd.edu/~ronspubs/85_01_covering_radius.pdf#page=8). The capacity optimization therefore reduces exactly to minimizing covering radius at fixed redundancy $2n$ over allowed menus. The earlier asymptotic upper bound also follows by taking the budget in place of $|S|$ and installing every nonzero vector on each disjoint block of $\lfloor\log_2(|S|/n)\rfloor$ binary coordinates in the stated growing regime. The auxiliary handles interblock commutation.

Take exactly $2n+1$ distinct nonzero spanning original labels. Let $q$ count originals whose deletion drops span in [Reciprocity, exact alternatives](../minimum-recovery/reciprocity/README.md#L46). There is a unique nonzero dependence $z$. An original is indispensable exactly at a zero of $z$. Any syndrome has two representatives interchanged on the support of $z$, identical elsewhere. To maximize the smaller weight, fill all $q$ fixed positions and balance the other positions. Hence
$$
 R=q+\lfloor(2n+1-q)/2\rfloor=n+\lceil q/2\rceil,\qquad
 \boxed{K_{\rm worst}=2n-1+2\lceil q/2\rceil.}
$$
If $B$ is the matrix of the pairing, the comparison matrix $D=M^tBM$ has the same kernel as $M$ by surjectivity and nondegeneracy. Thus $q=0$ iff **every graph degree is even**, since this is $D\mathbf1=0$. A basis plus the sum of its vectors attains this minimum. With a basis alone the worst cost is $4n-1$. For five originals in dimension four the [three examples](../minimum-recovery/identity/README.md#L25) give the same completed algebra but the five-cycle costs three pulses in the worst case, the path and triangle example five. Distinguishing which axes are installed is essential. This combines a deletion test and an execution theorem under explicit physical rules.

## 2. How much of the comparison graph survives

* [Recursive terms](../minimum-recovery/recursive-otherness/README.md), [identity](../minimum-recovery/identity/README.md), [origin](../minimum-recovery/origin/README.md), [witness](../minimum-recovery/witness/README.md) and [relation](../minimum-recovery/relation/README.md) have a common finite description. For a symmetric zero-diagonal table $D$, open disagreement questions modulo equal profiles give $V=\mathbb F_2^m/\ker D$, with pairing $x^tDy$. This uses permission to compare answers at a common probe. Witness sets are complements of kernels of nonzero linear functionals. Retaining a spanning set suffices to distinguish all completed objects. Original representatives and allowed preparations remain additional data. [Realization](../minimum-recovery/realization/README.md) gives two 96-row lists with pair counts 12 per equal ordered pair and 4 per unequal pair, yet 10 versus 16 realized input pairs. [Double orthogonality](../minimum-recovery/perp/README.md) expresses constancy on record fibers without assuming linearity.
* **A shorter global test.** If there are $m>0$ distinct rows and binary rank $r$, closure on these objects is equivalent to $m=2^r$. The row set then exhausts its span. Conversely nonempty XOR closure forces a vector space. With twins, apply this to the distinct rows and drop uniqueness of named representatives. [Edge Parity](../minimum-recovery/balance/README.md) supplies a local counting criterion under exact half-distance. It must include repeated triples. Its order-36 counterexample is a normalized Latin-square construction already in [Bussemaker and Seidel, 1970, §2](https://pure.tue.nl/ws/files/1804543/252823.pdf#page=5). The active graph at minimal rank is closely related to the Peeters characterization in [Abiad and Haemers, Theorem 1.1](https://arxiv.org/pdf/1412.2945v2). Neither citation proves the positive-edge-only triple test. The order-64 failed triangle test and order-36 failed closure were reproduced.
* [Grouping](../forcing/grouping/README.md) needs a reference producing every reply. Its three-block criterion yields a common abelian law after recoding. Forgetting parentheses alone fails by the two-block collision. [Transfer](../forcing/transfer/README.md) adds an explicit commutator program. [Shears](../forcing/transfer/Shears.lean#L32) is exactly the integer Heisenberg group via upper entries $a,b,c$ in slots $12,23,13$. Matrix multiplication produces the central cross term $ab'$, whence the commutator is $ab'-a'b$. Compare [Banerjee and Merel, §2](https://pure.mpg.de/pubman/item/item_3598303_2/component/file_3598304/2210.04439.pdf#page=4). The four-cell rigidity and five-symbol compiler have extra constraints. The bare algebra has no preference between distinct positive scalar weights preserving silence.
* [Charge separation](../charge-separation/README.md#L92) concerns first influence under transvections on a specified menu and transfer of a signed frame. The pulse theorem above allows an auxiliary and asks for one rotation on every input. The models differ. With full symplectic symmetry all nonzero labels are equivalent and there is no distinguished long distance.
* [Petersen menus](../pair-memory/Menus.md) have a concrete prior match. The six ten-line obstructions are exactly the six spread complements, called two-spreads in [Muller et al., arXiv 2305.10225v3, §5.5](https://arxiv.org/pdf/2305.10225v3#page=14). Their odd sign and contextuality degree one for two qubits are already known. That work fixes the Pauli realization. The project's 4/8/16 common local dimension classification allows arbitrary detectors calibrated across all offsets plus reuse at zero. The seven-dimensional exclusion relies on matching irreducible blocks at every offset, beyond a sign obstruction. The 32,768-menu enumeration, representative lift and commutation certificates replayed. I found no contradiction there. The lower bound for arbitrary detectors remains a written argument.

### What changes when the labels of paired rows disappear

[Routes](../pair-memory/Routes.md) applies the Walsh transform to a permutation matrix. Omitting its Fourier diagonal can only leave differences depending on displacement. Two distinct compatible permutations must then be translations. The exact one-use count $m!-m+1$ becomes $m!$ on permitting an optional fixed nonidentity transvection that exposes translations via [Single Exchange](../pair-memory/README.md#L38). In contrast [local memory](../pair-memory/Quantum.md#L15) fixes a joint moment table at every offset. The block bound $m p_j\le b_j^2$ gives $2n\le S(\sigma)+E_F(\rho)$ by taking logs and averaging over occupied blocks. These resource counts require different input and output contracts.

**Extension to arbitrary pooled menus.** In the classical stable-population model of [Pooled Ambiguity](../pair-memory/pooling/The-cost-of-losing-the-pair.md#L18), take any nonempty collection of simultaneous linear settings used in parallel at both stations. Let $U$ be the union of their binary row spaces, including zero, and $A$ the real span of the corresponding characters $\chi_x(d)=(-1)^{B(x,d)}$. The maximum gap in match probability between two populations with the same full histograms is
$$
 2\min_{f\in A}\|\mathbf1_{\{0\}}-f\|_\infty .
$$
Indeed, the histogram of differences for a setting is equivalent by finite Fourier inversion to those character means. Conversely any two difference laws sharing the covered means give identical full histograms by making the first profile independently uniform and the second its translate by the difference. Hence the optimization is over differences of probability vectors annihilating $A$. These are precisely the annihilators of $\ell_1$ norm at most two, because the constant belongs to $A$ and the two parts can be padded with identical mass. Finite-dimensional norm duality gives the displayed formula. Rational linear programming gives rational optimal probability vectors, realized by finite lists. This reduces arbitrary overlaps to one linear program. It gives zero exactly at full coverage by independence of all characters and the nonzero coefficient of the point indicator at every character. In a partition into $2^n+1$ disjoint maximal settings away from zero, the study's $1/k$ ambiguity for $1\le k\le 2^n$ follows from its explicit extremal populations. A common nonzero invisible difference instead gives ambiguity one. This test concerns pooled classical records and does not treat a single unknown quantum state as a list of preassigned responses.

## 3. Gravity and neutral records

[Jacobson, arXiv 1505.04753v4, Appendix A, A2–A5](https://arxiv.org/pdf/1505.04753v4#page=5) supplies the small-ball relation, tracing it to earlier work. At a spatial exponential slice with zero central extrinsic curvature the normalized deficit is $D(u)=G(u,u)$. This leaves the detector hypothesis independent. [Gravity Identity](../gravity-identity/README.md) needs unbounded midpoint boosts with a fixed hard threshold. [Five Circles](../gravity-five-circles/README.md#L67) instead uses ideal rates with common response continuous at zero separating opposites, or arbitrarily large pre-threshold accumulation. For a sensitive rate curve, opposite settings perpendicular to the input force the geometric signal to vanish. Hence each circle has proportional coefficient vectors. Input intervals overlap around zero and iteration of any strict ratio of gains forces local constancy, a contradiction. This yields a single gain. Bianchi plus stress conservation and connectedness make the metric remainder constant. The 316-disagreement calculation is conditional on the selected statistical alternative. None of these statements identifies vacuum tidal curvature.

**Extension of the measurement bound.** In spacetime dimension $d\ge3$, on arbitrary symmetric forms modulo metric, exactly $d$ midpoint velocities and $\lceil[d(d+1)/2-1]/2\rceil$ fixed rest-plane circles suffice and are minimal for the analogous response model. Use a spatial regular simplex at a common nonzero subluminal speed. The $d$ independent unit timelike velocities have common mutual inner product $-a<-1$. At $u_i$ probe along the projection $u_j-au_i$. On the residual form the kernel constraint is $X_{ij}=aX_{ii}$. Cover every unordered edge and double a spanning path. Reciprocal edges identify all diagonal entries. This leaves just the metric and uses $d(d+1)/2-1$ directional constraints.

Pair outgoing constraints into planes. For $d\ge4$ the complement of the path is connected. Orient the remaining edges arbitrarily, then correct odd outdegrees leaf-to-root on a spanning tree of that complement by reversing the parent edge when needed. Only the root can stay odd. At $d=3$ there is already exactly one odd outdegree. Pair a leftover direction with any independent direction. The lower bounds follow from two coefficients per plane and the invisible square of a covector annihilating all midpoints when fewer than $d$ are used. This concerns the algebraic scans. [Orthogonality](../minimum-recovery/gravity/README.md) instead asks for full curvature from angular accelerations and a volume reading. [Puetzfeld and Obukhov, arXiv 1901.06258v1, Fig. 3](https://arxiv.org/pdf/1901.06258v1#page=6) count test bodies under acceleration measurements. The counts do not conflict.

[Gravity Fusion](../gravity-fusion/README.md#L9) explicitly defeats an unconditional energy decoder. Flat time-space times a unit two-sphere with parallel positive dust gives identical energy gaps and geometric gaps $0$ and $165/(4\sqrt{66})$. For actual regular joins [Mars and Senovilla, gr-qc/0201054v1, equation 86](https://arxiv.org/pdf/gr-qc/0201054v1#page=31) prove zero normal Einstein-tensor jump. Three independent tangent contacts force an increment on the packet tensor line. Distinct velocities give independent lines, so commuting insertions remove cross-velocity spectator dependence. Comoving spectators still need tests. Without them the binomial multiplicity correction in [§4](../gravity-fusion/README.md#L104) survives. Global realization of all alternative joins is open.

[Neutral records](../neutral-records/README.md#L77) inherits the complementary dimension $r2^n$ directly from [Braunstein and Pati, gr-qc/0603046v1, equations 2–4](https://arxiv.org/pdf/gr-qc/0603046v1#page=2) when the entire output marginal of rank $r$ is fixed on every input. One flux is insufficient. [Charge removal](../charge-removal/README.md#L17) reduces a definite-word calibrated outlet to a Schur multiplier by its Gram matrix, as in [Levick, Kribs and Pereira, arXiv 1709.01752v1, §3](https://arxiv.org/pdf/1709.01752v1#page=3). With sharp charge and all internal comparisons retained, only balanced simultaneous reversals remain ambiguous.

**Extension.** The Half-Distance bound there is also the half diamond distance. On adding a reference, each ambiguous pair contributes a block with off-diagonal $c_s\rho_{s,-s}$ and its adjoint. Its half trace norm is $|c_s|\,\|\rho_{s,-s}\|_1$. Positivity via a purification and Cauchy–Schwarz bounds the latter norm by the geometric mean of the two diagonal probabilities. Summing over disjoint pairs gives $\max |c_s|/2$, attained without a reference. The rotated-release geometric conclusion still needs two distinct tensor directions, supplied by contacts and covariance.

## Evidence boundary

[Replay log](gravity_replays.txt) lists archive hashes, compares the Markdown, Lean, Python and TeX source entries with their working copies and records 25 successful Python replays. [Additional checks](gravity_check.py) and [output](gravity_check.txt) cover all 22,905 ordered independent lists in four binary dimensions, 24 floating-point matrix examples, all 2,688 spanning five-label menus there, and scan constructions for dimensions 3–24. The count is $\binom{15}{5}-15\binom75$, since every nonspanning five-set lies in a unique three-dimensional subspace. 

External comparisons used live primary PDFs and targeted web searches in English for Pauli control, covering codes, symplectic graphs, contextuality, Schur channels and gravity measurement. The checks establish specific overlaps and limitations. They do not exhaust prior art, rerun the Lean builds, or independently verify every auxiliary lemma, empirical interpretation, or bundle attachment.
