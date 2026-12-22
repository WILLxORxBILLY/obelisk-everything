# The third connection

**One invariant, one exact threshold · 11 December 2026**

Three labelled ports can have identical transition probabilities in every port-to-port experiment on a tree, require the same quantum memory, and differ in how many hidden messages they can read. The difference is a phase around the loop. Even the **minimum number of uses** of the closing connection follows from that phase.

This is a paper proof for the model below. The [independent numerical check](triangle.py) exercises the construction and inequalities. No priority claim or physical identification is intended.

## 1. The experiment

There is one copy of a three-level complex system with labelled basis $|1\rangle,|2\rangle,|3\rangle$. Initially all diagonal measurements are available. The encoder may choose any density matrices with the same diagonal, one for each message. No reference is present. The decoder must apply **one common finite sequence** of allowed gates followed by the port measurement and classical interpretation. There is no ancillary system, intermediate measurement, or additional phase gate.

On a pair $i,j$ the permitted operation fixes the third port and has the displayed block. Its angle $t$ is any real number. Its phase $\phi_{ij}$ is fixed by the connection.
$$
 R_{ij}(t,\phi_{ij})=
 \begin{pmatrix}
 \cos t & e^{i\phi_{ij}}\sin t\\
 -e^{-i\phi_{ij}}\sin t & \cos t
 \end{pmatrix}.
$$
A change of local phase convention by $\operatorname{diag}(e^{i\beta_j})$ changes $\phi_{ij}$ by $\beta_i-\beta_j$. This is a relabelling of both the preparations and the decoder. It leaves the old statistics unchanged. It gives no free physical phase gates.

The phases on any two edges can be removed, solving for the vertex phases successively along the tree. Thus any two-edge experiment prepared in a port and read out in ports has phase-independent probabilities, regardless of length. The third connection leaves
$$
 \phi=\phi_{13}-\phi_{12}-\phi_{23}\pmod {2\pi}.
$$
Gauge edges 12 and 23 to zero. Count only uses of 13, allowing the two original connections freely. Write $\delta=\operatorname{dist}(\phi,\pi\mathbb Z)\in[0,\pi/2]$. A phase shift by $\pi$ reverses the allowed signed angle. Thus the set of available controls sees a real closing connection at both $0$ and $\pi$.

The phase can be tested. Starting in port 1, apply $R_{12}(\pi/4,0)$, then $R_{23}(\pi/2,0)$, then $R_{13}(\pi/4,\phi)$. The return amplitude is $(1+e^{i\phi})/2$ and the probability $p=(1+\cos\phi)/2$. This single probability as a law identifies $\delta=\arccos |2p-1|$. A single trial does not estimate a probability exactly.

## 2. The answer

Set $\chi_*=\arcsin(1/\sqrt3)\approx35.26438968^\circ$. The maximum number of perfectly readable messages with identical old statistics, using at most $k$ closing gates, is
$$
 \boxed{
 K(k,\phi)=
 \begin{cases}
 2 & k\delta<\chi_* ,\\
 3 & k\delta\ge\chi_* .
 \end{cases}}
$$
In particular $k_{\min}=\lceil \chi_*/\delta\rceil$ for $\delta>0$. For $\delta=0$ no finite number suffices. This is a gate count. No speed, universal angle, or energetic cost of nature is asserted.

Two messages always work. Choose the two opposite equal superpositions of ports 1 and 2 and read through a real $45^\circ$ rotation. Four messages cannot fit three possible deterministic labels. For three to fit, each must give its own port with certainty. The input states must therefore be the three rank-one projections onto the conjugate rows of the decoding unitary $U$. Their diagonals are identical exactly when $|U_{ij}|=1/\sqrt3$ for every entry, by column normalization. Call such a unitary flat. Every gate has determinant one.

The old observer then sees a uniform distribution for all three inputs. A decoder constrained to real matrices cannot do this, since the inner product of two real flat rows is an odd sum of signs divided by three.

## 3. How to attain the threshold

Abbreviate $R_{ij}(t,0)$ to $R_{ij}(t)$. Free rotations on 12 and 23 also give every real plane rotation on 13 by conjugating a rotation with a real quarter turn. On the closing plane define
$$
 X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\quad
 J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\quad
 G(\chi)=\cos\chi\,I+i\sin\chi\,X .
$$
For $0<\chi\le\min(\delta,\chi_*)$, choose $\sin t=\sin\chi/\sin\phi$. The closing gate has real part $\cos t\,I+\sin t\cos\phi\,J=\cos\chi\,Q$ for a real plane rotation $Q$. Its imaginary part is $\sin\chi\,X$. Multiply on the left and right by the same real rotation $Q^{-1/2}$. Since $JX=-XJ$, the imaginary part stays fixed, and the result is exactly $G(\chi)$.

For $k\delta\ge\chi_*$ repeat with $\chi=\chi_*/k$. The $k$ factors add their angles. A flat target, reading products right to left, is
$$
 U=R_{12}(\pi/4)\,G_{13}(\chi_*)\,R_{23}(\pi/4).
$$
Write $s=\sin\chi_*$, $c=\cos\chi_*$. The corner entry has magnitude $s$, four entries have magnitude $c/\sqrt2$, and the remaining four have magnitude $|1\pm is|/2$. Each equals $1/\sqrt3$. This gives both the code and the decoder.

## 4. What every sequence must spend

For a unitary $V$ put $r(V)=\arcsin\|\operatorname{Im} V\|_{\rm op}$, using the entrywise imaginary part. This is the greatest spherical distance of $Vx$ from the real unit sphere over real unit vectors $x$. Indeed the largest real inner product with a real unit vector is $\|\operatorname{Re}Vx\|$. View the complex space as a real Euclidean space for this calculation.

Choosing a nearest real vector to $Wx$ and using that $V$ preserves spherical distance gives $r(VW)\le r(V)+r(W)$. Real controls contribute zero. A closing gate contributes $\arcsin|\sin t\sin\phi|\le\delta$. Thus every candidate word has $r(U)\le k\delta$.

It remains to prove that **every flat three-by-three unitary of determinant one has $r(U)\ge\chi_*$**. This is the part that rules out a better choice of message phases or a cleverer sequence of free rotations.

## 5. A lower bound for every flat target

Put $S=U^{\mathsf T}U$ and $z=\operatorname{tr}S$. The transpose is intentional. We give two incompatible bounds on $z$ under the hypothesis $r(U)<\chi_*$.

**Small imaginary part.** The symmetric unitary $S$ has eigenvalues $e^{i\gamma_j}$. Its entrywise real part equals $(S+S^*)/2$ and
$$
 (\operatorname{Im}U)^{\mathsf T}\operatorname{Im}U
 =\tfrac12(I-\operatorname{Re}S).
$$
The principal eigenangles therefore satisfy $|\gamma_j|<\alpha=2\chi_*$. Their sum is zero since $\det S=1$ and $3\alpha<2\pi$. Expanding the product of the three positive sines gives both inequalities
$$
 0<4\prod_j\sin\frac{\alpha\pm\gamma_j}{2}
 =\sin(\alpha/2)\operatorname{Re}z
 \mp\cos(\alpha/2)\operatorname{Im}z-\sin(3\alpha/2).
$$
Since $\sin(3\chi_*)/\sin\chi_*=5/3$ and $\cot\chi_*=\sqrt2$,
$$
 \operatorname{Re}z>\tfrac53+\sqrt2\,|\operatorname{Im}z|. \tag{1}
$$

**Flatness.** For a permutation $\sigma$ let $p_\sigma=\prod_i(\sqrt3\,U_{i,\sigma(i)})$. Each is a unit phase. Any even and odd pair of permutations in three letters share one entry. Expanding the cofactor at that entry gives
$$
 p_{\rm even}-p_{\rm odd}=3\sqrt3\,U_{ij}\overline{U_{ij}}=\sqrt3.
$$
Here the signed minor equals $\overline{U_{ij}}$ since $\det U=1$. All even values are consequently the same and all odd values are the same. The two unit phases have real parts $\sqrt3/2,-\sqrt3/2$ and a common imaginary part $\pm1/2$.

Rearrange the nine unit numbers $3U_{ij}^2$ into an array indexed by one even and one odd permutation, placing their common entry at their intersection. Each entry occurs once. With $b=\pi/3$, row products are $e^{ib}$ and column products $e^{-ib}$ after interchanging the two index sets if necessary. The sum of the entries is $3z$.

Choose arguments in $[-\pi,\pi]$. Some row sums to $-5b$ or some column sums to $5b$. Otherwise every row sum is at least $b$ and every column sum at most $-b$, contradicting equality of totals. Transpose and negate angles if necessary so there is a column with sum $5b$ and the row products remain $e^{ib}$. This may conjugate $z$, which leaves (1) unchanged.

Call the three arguments in that column $x_j$. Each belongs to $[-b,\pi]$ since the other two are at most $\pi$. Put
$$
 \lambda=\frac{5/2-\pi\sqrt3/3}{3\sqrt3/2-\pi/3},\quad
 f(x)=\cos x-\lambda\sin x,\quad
 g(x)=f(x)+2f((b-x)/2).
$$
Here $0<\lambda<1/\sqrt3$. The remaining two unit numbers in a row with selected argument $x$ have product $e^{i(b-x)}$. Their sum is $2e^{i(b-x)/2}$ times a real number in $[-1,1]$. As $f((b-x)/2)\ge0$, the sum of $f$ over this row is at most $g(x)$.

**The supporting line.** On $[-b,\pi]$ the graph of $g$ lies below its tangent at $b$, and that tangent also passes through $(\pi,g(\pi))$. For the second claim substitute
$$
 g(b)=5/2-\sqrt3\lambda/2,\quad
 g'(b)=-\sqrt3/2+\lambda/2,\quad
 g(\pi)=\sqrt3\lambda.
$$
The equality $g(\pi)=g(b)+(\pi-b)g'(b)$ gives precisely the chosen $\lambda$. For the first claim put $\eta=\arctan\lambda\in(0,\pi/6)$. After dividing by $\sqrt{1+\lambda^2}$ the second derivative is
$$
 -\cos(x+\eta)-\tfrac12\cos((b-x)/2+\eta).
$$
It is nonpositive up to $x=\pi/2-\eta>b$ and nonnegative from $x=2\pi/3-\eta$ onward. Between these points it increases strictly, since its derivative is at least $\sqrt3/2-1/4$. Thus $g$ is concave through $b$ and then convex after its sole change of concavity. The tangent dominates on the concave interval. On the remaining convex interval the difference from the tangent is bounded above by its endpoint values, both nonpositive.

Finally $\sum x_j=5b=2b+\pi$. Summing the tangent bound gives, for the possibly conjugated trace $z'$,
$$
 3(\operatorname{Re}z'-\lambda\operatorname{Im}z')
 \le\sum_j g(x_j)\le 2g(b)+g(\pi)=5 .
$$
This contradicts (1), proving the lower bound. Together with §3 it gives the exact integer count, including equality.

**Rigidity at equality.** At $r(U)=\chi_*$, inequality (1) becomes non-strict. The last bound and $\lambda<\sqrt2$ force $z=5/3$ real. Thus $S$ has characteristic polynomial $(x-1)(x^2-2x/3+1)$, since it is unitary with determinant one. Every radius-minimizing decoder has the same spectrum of $S$, namely $1,e^{\pm2i\chi_*}$. The real and imaginary parts of $S$ are commuting real symmetric matrices, hence simultaneously diagonalizable by a real rotation. Consequently any two minimizing decoders differ by real rotations on the left and right. Indeed first rotate on the right to make their $S$ matrices equal. Their remaining left quotient is both unitary and orthogonal, so it is real. These rotations are available from the tree by successive plane eliminations. If $k\delta=\chi_*$ exactly, each closing gate must also have $|\sin t|=1$, since any smaller value makes the sum of radii strictly too small. When the integer gate count leaves slack, this conclusion need not hold.

## 6. What the interaction law decides

The two real tree controls alone already force any **single exact quantum encoder** preserving all later sharp port questions on all states to preserve the entire complex $M_3$ algebra. To see this, include the three diagonal projections and their real $45^\circ$ rotations on the two edges. Subtraction yields $E_{12}+E_{21}$ and $E_{23}+E_{32}$. Sandwiching by diagonal projections isolates each directed matrix unit. Products then give $E_{13}$ and $E_{31}$. For the passage from a sharp question to product preservation, see the [multiplicative-domain proof](../irreducible-theorems/proof.tex#L234-L244). A memory of three complex dimensions suffices and a smaller one cannot even preserve the three certain port outcomes.

Nevertheless a real control word cannot read three hidden messages. Preservation of the generated algebra, the set of actually permitted decoders and the set of observable probabilities answer three distinct questions. For example $(|1\rangle\pm i|2\rangle)/\sqrt2$ remain indistinguishable to every real word. A nonreal closing phase makes their port probabilities distinguishable with appropriate mixing.

For background, [Shauro's spin-one control study](https://arxiv.org/abs/1410.5606) treats implementation times of selected qutrit gates under an NMR Hamiltonian. Here both the allowed control family and the objective are specified independently. We optimize over every flat decoder and count uses of one connection.

The model assumes three complex modes, coherent reversible pair mixing, arbitrary angles on each allowed edge, exact calibration and one final projective readout. The phase is invariant under a local change of basis. It was not derived from the metric-free incidence relation. Restricted angles, noisy gates, extra ancillas and approximate decoding define different questions.

<a id="field"></a>

## 7. The exact scalar obstruction

The concurrent [one-law construction](../one-law/Other.lean#L14) starts from a nonempty type on which $s(x)=y$ exactly when $x\ne y$. This already forces two elements. It constructs the signed exchange on rational functions. Its [coefficient calculation](../one-law/Scalar.lean#L1) makes the Gaussian rationals available. Passing to all complex angles in §1 grants additional operations. Here is a way of detecting that difference without assuming the gates of §1.

**Field criterion.** For a conjugation-closed subfield $F\subseteq\mathbb C$, a flat three-by-three unitary with entries in $F$ exists exactly when $F$ contains a nontrivial cube root of unity. Equivalently it contains a square root of $-3$. This is an existence statement with all such matrices available. Restricting to particular generators can introduce a further obstruction.

Take two rows of a flat unitary. Multiply each coordinate of the first by the conjugate coordinate of the second. These three nonzero numbers have the same modulus and sum to zero. Divide by the first. The result is
$$
 1+z+w=0,\qquad |z|=|w|=1.
$$
Then $|1+z|^2=1$ gives $\operatorname{Re}z=-1/2$. Thus $z^2+z+1=0$ and $(1+2z)^2=-3$. Conversely for such a root put $a=1/(1+2z)$. The matrix $(a z^{ij})_{0\le i,j<3}$ is flat and unitary by the three-term geometric sum. If determinant one is required, multiply one row by the inverse determinant. The same necessity holds for a flat basis specified only by projectors over $F$. The ratio of coordinates of a vector on a flat line is the ratio of entries in any one column of its projector.

In particular $\mathbb Q(i)$ fails. The imaginary part of the required $z$ would be rational and satisfy $(2\operatorname{Im}z)^2=3$. A single nonreal connection is therefore insufficient if the available matrices all have Gaussian rational entries. Even at $\phi=\pi/2$, restricting all sines and cosines to rational values prevents exact three-message decoding. Yet the formulas $\cos t=(1-u^2)/(1+u^2)$ and $\sin t=2u/(1+u^2)$ with rational $u$ approximate each needed rotation arbitrarily well. The exact obstruction disappears at any positive error tolerance for this target with unrestricted preparations. The criterion does not establish what field nature uses.

[ThirdRoot.lean](ThirdRoot.lean) verifies the normalized equations in real coordinates, irrationality obstruction over rational coordinates and the attaining pair. The [log](ThirdRoot.log) lists the dependencies. The passage from a flat decoder to the equations, the converse Fourier matrix and the gate count remain paper proofs. Run from the workspace root with the existing compiled dependencies.

~~~sh
cd chatgpt-intake
export LEAN_PATH=$(printf '%s:' .lake/build/lib/lean .lake/packages/*/.lake/build/lib/lean)
lean -j2 -DwarningAsError=true ../invariant-reduction/ThirdRoot.lean
~~~

The same polynomial $J^2+J+I=0$ appears in [the six-input triality theorem](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Games/EmergentTwoCellTriality.lean#L20). There $J$ acts on a four-dimensional binary quotient and is forced by a nondegenerate pencil of alternating forms. Here a scalar is forced by three equal-modulus terms cancelling. Both carry an order-three action. The hypotheses and coefficient fields differ. The common polynomial alone supplies no physical identification.
