## 26.4 · The fixed number and the arithmetic test

Use the chronological product $M_{vw}=M_w M_v$ of
$$
 M_A=u\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 M_B=b\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad e=(1,0)^t.
$$
The normalized Hare–Morris–Sidorov–Theys pair has exactly the parameters of [24.9–14](../24/SWITCHING.md). In particular $0.709<u<0.710$, $0.531<b<0.532$. Set $\gamma=(3-\sqrt5)/2$. The differences of $\lfloor n\gamma\rfloor$ give $L=AABAABAB\ldots$ with B for one. Ceiling differences give $H$. Write $L=Az,H=Bz$. Use first-letter-outermost slope maps $A(x)=x/(1+x)$ and $B(x)=1+x$ to define $\sigma$. Then
$$
 r=\sigma(L),\quad C=1/(1+r(1-r)),\quad E=C/16,\quad m=1/2+E.
$$
For $a_w=e^tM_we$, the test law is $p(w)=1/2+a_w/8$. [25.4–8](../25/ATTAIN.md) prove $0<a_w<C$ off the empty word, and optimality requires exactly
$$
             -(C-a_w)/8\ \le q(w)-m\ \le a_w/8 .
$$

Define $\mathcal D_L$ using finite rational matrices and vectors of arbitrary size. For $v=v_1\cdots v_n$ write $D[v]=D_{v_1}\cdots D_{v_n}$, **first letter on the left**. Include all numbers
$$
       \sum_{n\ge0} f(L[:n]),\qquad f(v)=cD[v]d,\qquad
         |f(v)|\le K\lambda^{|v|}\quad(0<\lambda<1)
$$
with the bound for **all** words. We reduce the two attainment questions to $m\in\mathcal D_L$. This is one scalar equality with no device inequalities. It remains an arithmetic question.

<!-- page -->

## 26.5 · A ceiling for every late history

**Replacement theorem.** For any fixed finite quantum device, every cluster channel along words of diverging length is also a limit along words with $M_w\to0$. The replacement can preserve any prescribed finite depth at both ends.

Here and below classical stochastic devices are included by a diagonal channel (the empty product remains identity). Write $\Phi_w$ for the physical wait product on real Hermitian space. Its trace-norm operator bound is one. If the target matrices already have a zero subsequential limit we are done. Otherwise work along a subsequence bounded away from zero in the extremal norm of [24.9](../24/SWITCHING.md).

At each fixed length $k$ only boundedly many disjoint subblocks can have norm less than one. Indeed there are finitely many blocks and norms multiply submultiplicatively. Arbitrarily long interiors of norm one therefore occur by tiling, leaving diverging padding on both sides. Centering and taking a limit gives a bi-infinite extremal tape whose factors occur arbitrarily deeply on the subsequence. This remains true in its orbit closure. Lift to norming trajectories by finite-segment compactness as in 24.10 and take a minimal subsystem.

Apply [24.20–23](../24/UNIFORM.md) on this subsystem. There exist actual factors $v_j$ and powers $k_j$ with
$$
 \|\Phi_{v_j}-\Phi_{v_j^{k_j}}\|\to0,\qquad \|M_{v_j^{k_j}}\|\to0.
$$
Choose successively later occurrences, with the requested padding, and substitute those powers. Bounded outer products prove the claim. Neither the original history nor its probability is preserved by this mathematical comparison.

For a device at error $E$ the upper strip bound now forces **all** late forecast limits to be at most $m$. The high returns of [25.5](../25/ATTAIN.md) force equality somewhere. Consequently
$$
                 \limsup_{n\to\infty}\max_{|w|=n}q(w)=m.
$$
This extends the interval argument for two states without assuming that the waits forget their initial condition.

<!-- page -->

## 26.6 · A finite graph retaining the surviving directions

The next argument handles arbitrary rational quantum devices, including rotations with no finite period. We need a finite graph for the proof. Restricting the experiment to its paths would change the problem.

Use the compact minimal decorated shift $Z$ of [24.20–22](../24/UNIFORM.md). Recall the two properties we use.

1. Every long-factor cluster matrix has the same rank $s\ge1$. Consequently exterior powers of degree $s+1$ are uniformly small on sufficiently long factors.
2. At each cut there is a tuple of positive and negative parts of a finite net of vectors in an $s$-frame. The parts propagate linearly under the physical maps, and each opposite pair has zero product. Preserving these polynomial equations on the transported tuple preserves trace norm on the net. By the bounds of 24.21–22 this keeps the frame uniformly injective.

Take a nonempty open patch with minimal real Zariski closure of its tuple values. Every smaller nonempty open patch has this closure. Its **forward** translates cover $Z$ by minimality and recurrence. Split them by the intervening finite word. Every resulting open chart has the same closure property, since the map on tuples for that word is linear and the shift is a homeomorphism. Take a finite subcover. Overlapping charts have identical closures by considering the open intersection. The closure labels thus form a finite clopen partition.

Draw a labeled edge for each occurring one-step transition of labels. Its map carries the whole source variety into the destination variety by polynomial pullback on the open transition patch. Refine the labels further by a window of letters so every path of length $N$ reads a genuine length-$N$ factor. For example remember the next $N$ letters and use occurring overlaps. The graph is strongly connected since every nonempty open cell is visited recurrently by one dense orbit.

<!-- page -->

## 26.7 · Uniform estimates on all graph paths

Choose $N$ so every length-$N$ factor contracts the $(s+1)$st exterior power by at least a factor of two in a fixed Euclidean operator norm. Use zero for exterior powers above the ambient dimension. The graph in 26.6 gives constants $K<\infty$, $0<\theta<1$ such that
$$
    \|\wedge^{s+1}\Phi_v\|\le K\theta^{|v|}
$$
for every path by blocking. All ordinary products remain uniformly bounded. Throughout, constants may depend on the candidate.

A nonempty loop $v$ acts on its starting variety, so every power preserves the orthogonality equations. Apply the net bound at any point in the starting cell. Every cluster of powers has rank at least $s$. Boundedness excludes peripheral Jordan growth. Thus at least $s$ eigenvalues have modulus one, counted with multiplicity. Applying the exterior estimate to powers gives exactly $s$, with every remaining eigenvalue of modulus at most $\theta^{|v|}$.

Write $P_X$ for the spectral projection of a loop matrix $X$ onto these peripheral modes, along the decaying modes. It is a limit of powers by simultaneous phase return, hence uniformly bounded. On its image the inverse action is also uniformly bounded, by limits of positive powers. These statements include complex conjugate eigenvalues and do not require diagonalizability inside the decaying block.

There is a cell $o$ through which arbitrarily long central windows read $L$ backwards on the left and $H$ forwards on the right. Indeed [24.27](../24/MINIMAX.md) places all these windows, and compactness gives one point with the full context. Choose its cell. The graph and $o$ are finite witnesses. There is no need to decide the limiting rank algorithmically to prove existence of the reduction.

<!-- page -->

## 26.8 · Removing phase with a rational polynomial

For a square matrix $X$ write $e_j(X)$ for the coefficient of $t^j$ in $\det(I+tX)$. Use the polynomial
$$
 B(X)=e_s(X)\sum_{j=1}^s(-1)^{j-1}e_{s-j}(X)X^j .
$$
On a rank-$s$ map $D$ with invertible restriction to its image and determinant $\pm1$ there, $B(D)$ is the projection onto that image along its kernel. On the image use Cayley–Hamilton. On the kernel every term vanishes. The second copy of the determinant removes its sign.

For any long loop $X=\Phi_v$, $D=XP_X$ has these properties over real space. Moreover
$$
          \|X-D\|=O(\theta^{|v|}),\qquad
          B(X)=P_X+O(\theta^{|v|}).
$$
To see the first estimate, apply $X$ to an orthonormal frame of its peripheral image wedged with a unit vector in the stable kernel of $P_X$. The frame volume stays one. The distance of the last output to the image is bounded by the exterior estimate. The bounded complementary projection bounds its whole norm. Apply the bounded projector once more for arbitrary inputs. Polynomial Lipschitz continuity on bounded sets proves the second estimate.

**Two shared ends.** If two loops $X,Y$ share the same final $n$ letters, their peripheral images are within $O(\theta^n)$ in subspace gap. Indeed the shared final product sends bounded preimages onto an orthonormal frame of either image, using the bounded peripheral inverse of each whole loop and its bounded preceding product. Wedging that frame with the image of any other bounded preimage gives the claim. For a shared first $n$ letters transpose the products and apply the same argument. The transpose images are the annihilators of the original kernels. With both ends shared this gives
$$
                     P_X-P_Y=O(\theta^n).
$$
Explicitly bound $(I-P_Y)P_X$ by the first gap and $P_Y(I-P_X)$ by the transposed gap, and subtract.

<!-- page -->

## 26.9 · A rational series for the forced reading

For a nonempty string $v$ beginning with A let $v^+$ change its first letter to B. Call $v$ valid if $v^+$ labels a path out of $o$ and $\operatorname{rev}v$ a path into $o$. Include the empty word. This is a prefix-closed regular test using two sets of possible vertices, one in the reversed graph. Every prefix of $L$ passes.

Choose a fixed bridge for each pair of nonempty endpoint sets, selecting one endpoint from each. Close the loop
$$
                  v^+\ \cdot\ \mathrm{bridge}\ \cdot\ \operatorname{rev}v .
$$
For its physical product $X(v)$ put $F(v)=h B(X(v))p_0$ on valid nonempty words, zero elsewhere. Here $p_0$ and $h$ represent the preparation and the effect. All coordinates can be rational in the real Hermitian basis of matrix units, symmetric pairs and imaginary skew pairs. This convention needs no square roots.

$F$ is a rational recognizable series, meaning it has a finite matrix product representation over $\mathbb Q$. Both end products update linearly, one on each side. Their entries and bridge choices use finite sums, products and finite automata. Tensor products implement pointwise products. The polynomial in 26.8 is therefore allowed. The increments
$$
          f(v)=1_{\rm valid}(v)\big(F(v)-F(v[:-1])\big),\quad f(\varnothing)=0
$$
are recognizable too, by a one-letter delay. They are uniformly exponentially small by 26.8, since consecutive loops share both ends. Invalid extensions contribute zero.

At the central point take the returns of 24.22–23 in successively smaller neighborhoods of that very point. Every neighborhood inside its cell has the required closure property on tuples by 26.6. The channel limit along a subsequence is an idempotent $T$ of rank $s$ and the target limit is the high projection of 25.5. Thus $hTp_0=m$ at optimum and $B(T)=T$. These return loops share arbitrarily deep ends with the chosen bridges. Section 26.8 implies $F(L[:n])\to m$. Telescoping proves **necessity**.
