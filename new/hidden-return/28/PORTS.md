# 28.14 · Eventual necessity for every fixed state count

Write $P=\pi/k$, $3\le k\le m$, $\delta=\pi/m$. Let $S_\eta$ reflect across the line at angle $\eta$. The two responses evolve by $aS_0,aS_\delta$. Demand both mean coordinates after every silent word, with signed axis preparations at any common contrast in $(0,1/2]$. Use **arbitrary** stochastic preparations, fixed stochastic gates and bounded means on at most $k$ points.

**Theorem.** For each $k$, the v6 rule
$$
 a\le A(\delta)=\frac{\cos P}{\cos(\max(\delta,P-\delta))}
$$
is necessary and sufficient throughout computable one-sided neighborhoods of **both** $0$ and $P$ in the continuous angle model. Thus for fixed $k$ the entire integer problem reduces effectively to **finitely many exact algebraic tests**, even to verify the rule for all $m$ or exhibit a failure. At positive angles sufficiently near either end, every device attaining the bound has the regular-cycle gate tables up to permutation and choice of reflection, even on the hidden points. No global response polygon on the $k$ states is assumed. We do not have a uniform theorem over the remaining middle as $k$ varies.

**Sufficiency.** Use a regular unit $k$-gon at phase $\delta/2$ on the small-angle side and $(\delta-P)/2$ on the other. Reflection images miss the nearest vertices by $\min(\delta,P-\delta)$. The radial bound of the polygon gives exactly $A$. It contains the half diamond since its inradius is $\cos P$. Resolve each image and each preparation into convex weights. The two bounded coordinates are the probes. At $\delta=P$ use a vertex permutation. The construction is v6's regular placement.

**Why revisit necessity?** A device might intertwine the plane only on reachable distributions. A simplex section can have too many generators. For example a balance of two versus three coordinates at total one gives a segment times a triangle with six vertices in five states. We work with a nested pair of invariant spaces instead.

<!-- page -->

## 28.15 · Quotient and a sector squeeze

Call the two row-stochastic matrices $U,V$. Let $N$ be the annihilator of the span of all reachable rows and $W$ its sum with the span of the two mean columns. These spaces are invariant because each one-step error is annihilated by every reachable row. $W/N$ carries the two reflections with scale and does not contain the constant. In particular $UV$ carries a simple pair **on the quotient** with
$$
             \lambda=a^2 e^{2i\delta},\quad\bar\lambda .
$$
Pad smaller devices by unused states. Suppose contrary to 28.14 there is a sequence of noncanonical devices with $a\ge A$, angles approaching an endpoint from inside. Take subsequences with all limiting matrices, dimensions and nested subspaces fixed. We use complexifications. The limit of $N$ cannot contain the constant since some prepared probability row survives.

Here is the sector argument at zero. For a right $\lambda$ eigenvector the convex hull of its complex entries contains its $\lambda$ multiple. It contains zero in its interior by iteration and rotation. Normalize maximum modulus to one. For each successive pair of vertices let $g_i$ be their positive angular gap and $x_i$ the signed angle from the first radius to the outward edge normal. Both $x_i$ and $g_i-x_i$ lie in $(-\pi/2,\pi/2)$. Testing the first vertex under $\lambda$ against that edge gives
$$
 \tan x_i\le \tan T=\frac{a^{-2}-\cos(2\delta)}{\sin(2\delta)} .
$$
Use the principal $T$. For $G=-\log\cos$, equal projection at an edge gives a telescoping sum
$$
 0=\sum_i[G(g_i-x_i)-G(x_i)]\ge
 \tan T\sum_i(g_i-2T)+\tfrac12\sum_i(g_i-2T)^2 .
$$
Indeed each difference decreases strictly in $x_i$ since the two tangent terms have positive sum. Substitute $T$ and use $G''\ge1$.

<!-- page -->

## 28.16 · Which cycle survives?

Thus $T\ge P$. As $\delta\downarrow0$, $a\ge A$ gives $\limsup T\le P$. There must eventually be $k$ vertices and $g_i\to2P$. Each $x_i\to P$ by strict decrease (the derivative magnitude is at least $\sin g_i$), so radii converge to one. Write $\omega=e^{2iP}$, $Cz(j)=z(j+1)$ on cyclic indices and $D=C-I$. Label the limiting entries as $z(j)=\omega^j$ after rotation.

Then $UV\to I$, since each vertex is extreme. In fact
$$
 (UV-I)/\delta\ \longrightarrow\ cD,\qquad c=2/\sin(2P).
$$
The off-diagonal masses in each row are $O(\delta)$ by projection on the limiting radius, since all other vertices are strictly separated and the complex displacement is $O(\delta)$. The limiting displacement divided by $\delta$ is $(-2\tan P+2i)z(j)$ by $T\to P$. This is exactly $c(z(j+1)-z(j))$. The boundary ray of the tangent cone allows only that neighbor. This proves the limit on **all states**.

At the other end $\delta\uparrow P$ the limit has eigenvalue $\omega$. Its eigenvector at a maximal coordinate forces successors of full modulus with phase increased by $2P$, hence all $k$ coordinates and the permutation $C$. At either end the limiting gate matrices must be permutations because their product is one.

The limiting flag $N\subset W$ is invariant under $C$ (at zero use the rescaled product). The simple Fourier spectrum means it consists of mode subsets. Its difference consists of modes $\pm1$, by the quotient eigenvalues, rescaled at zero. On the quotient $U$ exchanges these two lines since $U^{-1}(UV)U=VU=a^4(UV)^{-1}$ there. This persists for the separated limiting modes, using the rescaled eigenspaces at zero. The limiting permutation is unitary and preserves the flag, so acts on the orthogonal difference itself. It must be a reflection $J:j\mapsto s-j$.

<!-- page -->

## 28.17 · A Fourier rigidity lemma

Use coordinates centered on the reflection so $z_n(j)=\exp(2iP n(j-s/2))$. The indices may be lifted to integers. Crossing a period only multiplies a mode by a real sign. For real row weights $\alpha$, write $X=\operatorname{diag}(\alpha)D$, and denote the Fourier coefficients of $\alpha$ by $a_h$ in this basis, $a_{-h}=\bar a_h$. Put $d_n=\omega^n-1$.

**Lemma.** If $X+JXJ$ preserves the limiting flag and vanishes on its quotient, then $\alpha=0$. If instead
$$
                [D,JXJ]+[X,JDJ]
$$
has these properties, then $\alpha$ is constant. Replacing $D$ everywhere by $C^{-1}-I$ also works.

For $l=n+h$, the first matrix entry from $n$ to $l$ is $a_h d_n+\bar a_h\bar d_n$. For $n=\pm1$ and $a_h\ne0$ its vanishing requires $a_h/\bar a_h=\omega^{-n}$. The reverse entry, if $l\ne0\bmod k$, vanishes only at ratio $\omega^l$. At least one entry must vanish. Indeed a target outside $W$ or in the quotient forces the forward entry zero and a target in $N$ forces the reverse zero. For the constant, the forward entry must vanish. For both $n=1,-1$ the allowed exponents therefore lie in
$$
       \{-1,h+1\}\ \cap\ \{1,h-1\}\pmod k ,
$$
impossible for $h\ne0$. The diagonal forces zero mean since $\Re d_1\ne0$.

For the commutator the entry is
$$
 (\omega^l-\omega^n)\bar a_h\bar d_n+
 (\bar\omega^n-\bar\omega^l)a_h d_n .
$$
For $h\ne0$ the forward condition is now ratio $\omega^l$, the reverse $\omega^{-n}$. The same intersection rules it out. Reversing the cycle is just relabeling.

<!-- page -->

## 28.18 · Two gates cannot split a saturated cycle unevenly

Near zero, write $U=(I+E)J$, $V=J(I+F)$. Then $E,F$ have nonnegative off-diagonals and zero row sums. They are $O(\delta)$, since for $i\ne j$ each off-diagonal in the product dominates the corresponding entry times an opposite diagonal tending to one. By 28.16, along a subsequence
$$
 E/\delta\to\operatorname{diag}(\alpha)D,\quad
 F/\delta\to\operatorname{diag}(\beta)D,\quad \alpha+\beta=c .
$$
The operator $(U^2-V^2)/\delta$ preserves the flag and vanishes on the quotient for every device. Its limit is the first operator in 28.17 for $\alpha-\beta$. Thus the two limits are **both** $(c/2)D$.

This only proves a first-order result. To exclude arbitrarily small gains, subtract the exact reference
$$
 E_0=F_0=tD,\quad t=A\sin\delta/\sin(2P),\qquad
 1+t d_1=A e^{i\delta}.
$$
Write $b$ for the largest absolute entry of either deviation. If zero, the product near mode one forces $a=A$ and the device has the asserted gates. Otherwise $b=o(\delta)$. Pass to limits $X,Y$ of the deviations divided by $b$. At least one has an entry of modulus one. Outside the diagonal and next neighbor entries they are nonnegative.

**Projection.** Let $w$ be a unit eigenvector for $\lambda$ with phase chosen to converge to normalized $z_1$. Multiply the difference from the reference product on the left by the unit Fourier row $z_1^*/\sqrt k$ and on the right by $w$. After division by $b$, the limit is
$$
 \langle z_1,(X+Y)z_1\rangle/k
      =\lim (a^2-A^2)e^{2i\delta}/b\ge0 .
$$
This notation denotes a real nonnegative limit. Its existence follows from the left side and the overlap tending to one.

<!-- page -->

## 28.19 · Closing the smaller scales

Each off-diagonal step $j\to j+r$ contributes its weight times $(\omega^r-1)/k$ to the last projection. The real functional $L(z)=\Re z+\tan P\Im z$ vanishes on the next-neighbor generator and is strictly negative on all other nonzero steps. The projected value is nonnegative, so there are no such other steps in either limit. Thus $X,Y$ are weighted $D$'s, and their mean weights sum to zero. The reference squares coincide. Apply 28.17 to $(U^2-V^2)/b$ to obtain $X=Y$.

Now $UV$ and $VU$ commute on the quotient. The reference products commute on the full space. In the commutator $[UV,VU]$ subtract identities from both factors. Their reference first terms are $c\delta D,c\delta JDJ$ and their deviations are $2bX+o(b),2bJXJ+o(b)$. Hence
$$
 \lim\frac{[UV,VU]}{2c\delta b}
       =[D,JXJ]+[X,JDJ].
$$
The lemma forces $X$ constant in row weight. Its mean is zero, contradicting normalization. This proves the small-angle statement, including arbitrary singular preparations and invisible extensions. The use of the commutator at the **deviation scale** is essential to this proof. Sector tangency by itself gives only asymptotic equality of bounds.

**Warning on limits.** Throughout, “vanishes on the quotient” means mapping $W$ into $N$. This passes to any finite matrix limit with the converging flags. No bound on a changing basis for the original response readout is needed. For the product eigenvectors, the limiting scaled product is normal with simple spectrum. Restriction to the moving orthogonal representatives of the quotient gives the same two limiting eigenlines, because the limiting flag reduces that normal operator. The same reasoning applies without scaling at $P$.

<!-- page -->

## 28.20 · The other endpoint and the finite reduction

Near $P$ use $U=(I+E)J,\ V=J(I+F)C$, with
$$
 D'=C^{-1}-I,\quad E_0=F_0=tD',\quad
 t=A\sin(P-\delta)/\sin(2P).
$$
The reference product is $(I+tD')^2C$ with first eigenvalue $A^2e^{2i\delta}$. Again normalize by the largest deviation $b\to0$. The projection argument after dividing out $\omega$ gives the same nonnegative limit test on $X+Y$. Use the reflected functional to force weighted $D'$ and zero total mean. The reference squares coincide and are circulant. The limits of
$$
                [UV,U^2]/b,\qquad [UV,V^2]/b
$$
are respectively $[C,X+JXJ]$ and $[C,Z+J'ZJ']$ with $J'=JC$, $Z=C^{-1}YC$. Indeed $J(I+F)C=J'(I+C^{-1}FC)$, so in the second formula the weight matrix is **shifted** to $C^{-1}YC$ in place of $Y$. The commutator multiplies off-diagonal entries by nonzero differences of eigenvalues. The first lemma's off-diagonal proof thus forces each weight constant. The limit of $(U^2-V^2)/b$ on mode one then forces the constants equal, so both vanish. This contradicts normalization.

**Effective cutoff.** For fixed $k$, use variables $\sin\delta,\cos\delta$ and algebraic constants for $P$. Test existence of a violating device on a rational half-angle interval at either end by real closed field elimination. Test words through length $k-2$ as explained below. Halve the interval until empty, which now terminates. Alternatively extract the endpoint cells of one elimination. Compare algebraic angles by their monotone sines and increase $m$ until inside the small-angle interval. Check every remaining integer individually. This is an algorithm, with potentially prohibitive elimination cost. We claim no practical bound on that cost or computed middle classification for general $k$.
