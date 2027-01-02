# One experiment, two obligations

## A simultaneous frontier for finite groups

An unknown stable $g$ in a finite group $G$ supplies one ordinary forward call $U(g)$ per use, a finite-dimensional unitary representation. Allow clean ancillas, known gates, arbitrary interleaving and measurement, a fixed maximum $t$ calls and no postselection. A shorter branch can waste calls on a discarded register. No controlled access to the unknown unitary or free inverse. Report one label $\hat g$. Score both the exact label and the right-subgroup ambiguity $gH$ (a left coset), for any subgroup $H$. The same result allows two readouts chosen after the last call. All budgets below concern uses of the same device.

Let $C\subset\mathbb C^G$ be the span of coefficients of $U^{\otimes t}$, with counting inner product. It is invariant under both translations. Split it into right $H$ isotypic components $C_i$ for irreducibles of dimensions $d_i$, ignoring empty ones. Set
$$
 a_i=\frac{\dim C_i}{|G|},\qquad
 w_i=\frac{d_i^2}{|H|},\qquad s_i=a_i/w_i .
$$
**Simultaneous theorem.** The upper boundary is the nondominated part of
$$
 P_{\rm coset}=\sum_i p_i s_i,\qquad
 P_{\rm full}=\left(\sum_i\sqrt{p_i a_i}\right)^2,
 \quad p_i\ge0,\quad\sum_i p_i=1.
$$
Every protocol is bounded in both coordinates by one such point. Every displayed point is attained by one parallel probe and one measurement with these same two scores for **every** input. This gives the same frontier for uniform average or componentwise worst case. Uniform averaging here is a proof of the minimax bound. No source probability follows.

Maximizing one coordinate gives the established individual symmetric and coset discrimination formulas of [Copeland and Pommersheim, arXiv:1812.09428v3](https://arxiv.org/abs/1812.09428v3), Theorems 2.1, 4.2, 5.1 and Corollary 5.8. Indeed $\dim C_i=d_i\sum_{\lambda\ {\rm present}}\dim(\lambda)[\lambda|_H:i]$ by the regular bimodule decomposition. Here we retain the same energy allocation across both scores. The proof below is independent. No normality assumption.

## Proof by occupied amplitudes

Purify an adaptive algorithm through its last call. Expanding paths through the fixed interleavings shows that each coordinate of the final vector $f(g)$ belongs to $C$, since each term has one matrix entry per invocation. The same holds after applying any fixed linear map to the vector. Write $f=\sum f_i$ by projecting the function coordinate, and $p_i=\sum_g\|f_i(g)\|^2/|G|$. These sum to one even though individual branch norms can vary with $g$.

Write $\Pi_i$ for orthogonal projection onto $C_i$. It commutes with all left translations and all right translations by $H$. Each diagonal is $a_i$ by transitivity. Thus single-point evaluation on $C_i$ has squared norm $a_i$. For an exact-label POVM $E_x$, apply that inequality to $\sqrt{E_x} f_i$ at $x$, sum over $x$, and use $\sum E_x=I$. The vector of correct amplitudes for component $i$, normalized by $\sqrt{|G|}$, has norm at most $\sqrt{a_i p_i}$. The triangle inequality gives the full score bound.

Let $R$ restrict functions to one coset $xH$. Identify the block with $H$ via $h\mapsto xh$. The compression $R\Pi_i R^*$ commutes with left and right $H$ (use conjugated left translations), and is supported on the right type $i$. On the regular block that type is irreducible as a bimodule. Thus compression is scalar on its $d_i^2$ coordinates, zero elsewhere. Its trace $|H|a_i$ proves the scalar is $s_i\le1$. Hence restriction has squared norm $s_i$ on $C_i$. Different types remain orthogonal on each coset. Apply this bound separately to $\sqrt{E_{xH}} f_i$ on its correct block. Summing proves the coset bound. These two arguments use the same $p$, even for independently chosen final measurements.

## Construction and projective labels

Use the states
$$
 \psi_g=\sum_i\sqrt{p_i/a_i}\,\Pi_i\delta_g .
$$
They have norm one and constitute a left orbit. Under left translation each constituent present in $C$ is present in $U^{\otimes t}$ up to the convention for matrix coefficients. More precisely, use **conjugated** coefficient functions for this orbit if left translation acts by $f(x)\mapsto f(g^{-1}x)$. Then it contains $U$ types instead of their duals, with all projectors and type labels complex conjugated. Entry norms and both scores are unchanged. An ancilla supplies any missing multiplicities. Prepare the embedded identity state, query in parallel and measure in group coordinates by an isometry and a projective measurement. The correct diagonal gives the full formula. Restrict to the correct coset. The components stay orthogonal and $\|R\Pi_i\delta_g\|^2=s_i a_i$ by the compression identity squared, giving the other formula.

For a central scalar subgroup $Z\subseteq H$, report $gZ$ and $gH$. The proof works directly on representatives for **real signs** with $Z=\{\pm I\}$. Identify each parity function with its values on representatives, normalized isometrically. Translation becomes signed permutation, point evaluation now uses $|G/Z|$ in the denominator. The block is the prescribed parity part of the regular $H$ bimodule, so replace $|H|$ by $|H/Z|$ as well, retaining only types of that parity. This also follows by summing the two equal fine probabilities over the physically identical labels. Scalar sign cannot be learned by this access.

In particular a grade-perfect protocol can allocate energy only to components with $s_i=1$. Its exact full success is at most the sum of their $a_i$, attained with proportional allocation. This certainty constraint can be much more expensive than optimizing the fine score alone.

## Signed real banks

Take a nondegenerate binary grade space $V$ of order $D^2$, a real orthogonal error basis $J_x$ of $D$ by $D$ matrices with $J_0=I$, $J_x J_y=(-1)^{\eta(x,y)}J_{x+y}$ and nonsingular commutator form $B$. Assume a finite real bank acting by
$U J_x U^{-1}=\epsilon_U(x)J_{Fx}$, containing all $\pm J_x$. Write $O$ for its actual grade image, $N=|O|$. Over each $F$ all signs differ by a character because they respect the same product. Every character occurs by right multiplication by $J_b$. Only scalar matrices commute with the basis. Thus there are exactly $D^2N$ projective labels. We use $H=\{\pm J_x\}$ and $Z=\{\pm I\}$ above.

Let $P$ be permutation on **all** grades including zero. Put $H_z=\operatorname{Stab}_O(z)$, $n_z=N/|H_z|$ and
$$
 M_z(j)=\sum_{\rho\ \mathrm{present\ in}\ P^{\otimes j}|_{H_z}}(\dim\rho)^2,\qquad
 S_z(j)=M_z(j)/|H_z|.
$$

* At $2j+1$ calls both optimal scores are $S_0(j)$.
* At $2j+2$ calls use one component per orbit of $z$ with $s=S_z(j)$ and $a=n_z S_z(j)/D^2$. Hence the separate maxima are $\max S_z(j)$ for grade and $\sum n_z S_z(j)/D^2$ for signed. The simultaneous theorem prices all shared choices. At zero calls the scores are the reciprocal label counts.

To prove this, identify two real calls with conjugation by vectorization. On $|x\rangle=J_x/\sqrt D$ they apply the signed grade permutation. At odd length absorb the signs into the last vector by the known change of basis
$|x_1,\ldots,x_j\rangle v\mapsto |x_1,\ldots,x_j\rangle J_{x_1}\cdots J_{x_j}v$.
The result is $P^{\otimes j}\otimes U$. The only odd type of $H$ is the defining one since its matrices span the full algebra and already exhaust the odd dimension. Tensoring each grade irreducible with $U$ gives distinct irreducibles by the same commutant argument. Their squared degrees give the odd formula.

## Even pairs and the exact threshold

At even length, reindex the $j+1$ grades by their sum $z$ and the first $j$ entries. Rephase by the sign of the ordered product relative to $J_z$. Multiplication shows that only $\epsilon_U(z)$ survives. The representation is now signed grade permutation tensored with $P^{\otimes j}$. The $H/Z$ character $b\mapsto(-1)^{B(b,z)}$ identifies each input block. Its stabilizer acts by a known line twist tensored with $P^{\otimes j}|_{H_z}$. Each occurring $\rho$ extends by this twist and induces an irreducible of degree $n_z\dim\rho$. Indeed intertwining must respect the distinct character blocks, is determined on one by transitivity and there intertwines exactly $\rho$. Distinct orbit or constituent gives disjoint support. The right type at one $z$ consequently has dimension $n_z M_z(j)$. Dividing by $N$ gives its $s$. Equal scores within an orbit allow merging by Cauchy–Schwarz with proportional weights at equality.

Let $b$ be the first $j$ for which $P^{\otimes j}$ contains every irreducible of $O$. Faithfulness gives a finite such $j$ by using the orbit of a basis. **Signed cost is $2b+1$.** At $2b$ the zero sector is deficient, and fewer calls cannot help. Grade cost for nontrivial $O$ is either $2b$ or $2b+1$ according as some $S_z(b-1)=1$ or none does. At $2b-1$ even grade is deficient. This dichotomy includes the possibility of no extra call. A real orthogonal basis and the complete character kernel are essential hypotheses of this derivation. Quaternionic or incomplete banks require their own reduction.
