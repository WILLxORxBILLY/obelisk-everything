# 39.1 · A kernel descent for rectangular isometry pencils

## What is forced

**Theorem 1.** A real-linear pencil $A:\mathbb R^{16}\to M_{q,r}(\mathbb C)$ satisfying $A(x)^*A(x)=|x|^2 I_r$ with $q\le32$ has $r\le25$. At $r=25$ one must have $q=32$. In a generic orthonormal frame its null directions have image dimension 16, two independent orthogonal null directions have image intersection 7 and kernel intersection 2. These are necessary conditions.

Thus **every** perfectly recovering sender at the five-qubit budget has actual retained rank between 8 and 25. The previous unrestricted upper limit on that rank was 28. This theorem uses a single real slot. The other slot is still required in the full problem.

## What is supplied

The [two-write reduction](../report-34/01-reduction.md) and [its group input](../report-34/02-group.md) give a common product chart for the existence question. With either real unit input fixed, each column array of the output has one common retained Gram $T$ up to transpose convention. Compress to its actual support and right-multiply by $T^{-1/2}$ **in the proof**. This gives the pencil above. In fact a fixed legal suffix and the first-slot signed pair tests already suffice for the one-pencil bound. The whitening is neither a gate nor advice. The dimension bound $qr\ge256$ uses isometry on the entire input.

We use the standard complex K-theory calculation in [32.2](../report-32/02-lower.md). A pencil with $k$ real variables, $a$ rows and $b$ columns embeds $b$ complexified tautological lines in the trivial $a$-bundle on $\mathbb{RP}^{k-1}$. Write
$$
 C_k(a)=\min\{j:0\le j\le a,\quad
  2^{1+\lfloor(k-1)/2\rfloor}\nmid \binom{a}{j} 2^{a-j}\}.
$$
Then $b\le C_k(a)$. The reduced line class $L-1$ has order $2^{\lfloor(k-1)/2\rfloor}$, $L^2=1$. The complementary exterior series $(1+t)^a/(1+Lt)^b$ ends at degree $a-b$. Substituting $L=-1$ modulo twice the order gives the divisibility test by expansion at $t=1$. Discarding unused rows before testing can matter.

## Minimum repair and proof

**The failed replacement.** Treating $A(z)$ at a complex input as an isometry would assert precisely the cross terms the real test never supplies. Instead extend the pencil complex linearly and use $z^tz=0$. Its image $V_z$ is orthogonal to $V_{\bar z}$, because $A(\bar z)^* A(z)=(z^tz)I$. Write $K_z=\ker A(z)$.

**Tangent lemma.** For a generic null line $z$ and any $v$ with $v^t z=0$,
$$
                  A(v)K_z\ \subseteq\ V_z.                         \tag{1}
$$
At a nonzero null point of maximum rank, that rank is constant locally along the smooth quadric. Continue any kernel vector along a curve on the quadric with velocity $v$ by solving in a fixed nonzero maximal minor. Differentiating $A(z(t))u(t)=0$ proves (1). Equivalently the component of the derivative from the kernel to the cokernel must vanish. No statement at a rank drop is needed.

Take an oriented orthonormal frame of 16 real vectors. Pair them and take the eight lines given by first vector plus $i$ times second, together with their conjugates. Use $p$ for the generic image dimension and $d$ for the generic intersection dimension of two images from different pairs, with either sign. These are simultaneous values. A nonzero null vector is a rescaled such pair, and any one or two specified signed pairs can be moved to any others by a real special orthogonal transformation. Ranks of the matrices and concatenations attain their maxima on dense open sets by real analyticity on the connected frame group. Intersect the finitely many sets. For intersections of more images use the ranks of the linear systems equating their outputs, subtracting the already fixed individual kernel dimensions.

For distinct pairs $z,w$, set $b=\dim(K_z\cap K_w)$. The following inequalities use the **same** pencil.
$$
 2p\le q,\qquad 2d\le p,\qquad r-p-b\le d,\qquad b\le C_{12}(d).      \tag{2}
$$
Indeed the two signed intersections inside $V_z$ are orthogonal. By (1), $A(w)K_z$ lies in $V_z\cap V_w$, giving the third inequality by rank-nullity. For the fourth, let $v$ range over the **twelve** real directions outside both pairs. By (1) at both points, $A(v)$ acts on the common kernel into the common image, still isometrically on the real unit sphere. This is the smaller pencil. Applying topology to this space instead of the ambient message is essential.

The tabulation also uses two consequences. We have $2b\le r-p$ because $K_w$ and $K_{\bar w}$ are orthogonal. Indeed for normalized paired directions with $w^*w=1$, the two positive column Grams add to $2I$, so their kernels belong to opposite eigenspaces. And (1) outside just the first pair gives $r-p\le C_{14}(p)$.

**The exceptional corner.** If $p=16,d=8$, then $q=32$. For every pair the two image projections of opposite signs are complementary. Every image splits as its two eight-dimensional intersections with either other pair. Hence the eight positive projections commute. Their simultaneous sign spaces sum to dimension 32. Generically all dimensions for patterns of the same parity are equal. Indeed any even set of conjugations is implemented by flipping the corresponding second real vectors, preserving orientation. This preserves the generic rank of the defining linear systems. Take the finite intersection of all generic sets before fixing the frame. A nonempty parity orbit therefore costs at least $2^7=128$ dimensions. Contradiction.

It follows that $d\le7$. The exterior caps $C_{12}(d)$ for $d=0,\ldots,7$ are $0,0,0,0,0,0,2,2$. Hence
$$
             r\le p+d+C_{12}(d)\le16+7+2=25 .
$$
At equality $A(w)K_z$ fills the entire common image. Moreover $V_z$ meets each of $V_w,V_{\bar w}$ in seven dimensions. Its remaining two dimensions have strictly intermediate principal angles with $V_w$. Thus the commutator of the two image projections has rank four by the two-projections decomposition. Replacing that commutator by zero would lose the outstanding case.

**General form.** For $2h\ge6$ real variables, the same proof gives (2) with $12$ replaced by $2h-4$. When $2p=q$ and $2d=p$, the same sign argument forces $2^{h-1}\mid q$. The first inequality alone is the ordinary splitting at a conjugate pair. The gain comes from transporting the kernel through all remaining real directions. [Exact finite optimization](data/descent.json) records the surviving integer triples and a second exterior computation.

**Sharpness controls.** With eight variables the real octonion left pencil has $p=4,d=2$ at the standard pairs. The [matrix check](split.py) verifies all tangent restrictions at these pairs. Exactly the eight odd sign patterns occur, once each. Requiring both parities would incorrectly reject this pencil. Conversely the one-column pencil $A(x)=(x_1+i x_2,\ldots,x_{15}+i x_{16})^t$ has a rank drop at $z=e_1+i e_2$. Its kernel is the whole column space and $A(e_3)$ is nonzero. Using (1) at an arbitrary nongeneric frame would give a false statement.

## Next irreducible reduction

For a single pencil these tests allow $(q,r,p,d,b)=(32,25,16,7,2)$. Existence even there does not follow. For the actual sender one needs an entire bilinear array of pencils in both slots with the original, unwhitened 256-column Gram equal to identity. No summing of separate one-slot prices is justified.
