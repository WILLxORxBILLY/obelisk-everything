# Odd outputs and the two deficits

Use the notation of [the even proof](even.md). Set
$$
 v(B)=\sum_{k\ {\rm odd}}3^{(k-1)/2}\|B_k\|_2^2,\quad
 D_o(B)=v(B)^2-\tau B^4,\quad D_e(A)=u(A)^2-\tau A^4
$$
for Hermitian odd $B$ and Hermitian even $A$.
All statements here allow arbitrarily many generators.

## A plane of generators with arbitrary even coefficients

**Proposition.** If there is a plane of orthonormal Majoranas $g,h$
such that $Y$ anticommutes with $i g h$, then O4 holds for the odd
Hermitian output $Y$. In particular both coefficients on this plane
can have arbitrary degrees and arbitrary simultaneous flip families
on all the remaining modes.

Indeed orthogonal changes of Majoranas preserve each degree and the
trace inner product. This follows by antisymmetrizing a product of
mutually orthogonal vectors, which gives the corresponding exterior
product. Conjugation by $i g h$ negates exactly the words containing
one member of the plane. Thus
$$
 Y=g U+h V
$$
with even Hermitian $U,V$ on the perpendicular space. Conversely
every such $Y$ anticommutes with the sign. Since $g,h$ commute with
both coefficients,
$$
 Y^2=U^2+V^2+gh[U,V],\qquad
 \tau Y^4=\tau (U^2+V^2)^2+\|[U,V]\|_2^2.
$$
Put $C=U+iV$. Then $C^* C=U^2+V^2+i[U,V]$ and the cross trace vanishes
by cyclicity. Consequently
$$
 \tau Y^4=\|C\|_4^4\le\|T^{-1} C\|_2^4
 =(u(U)+u(V))^2=v(Y)^2
$$
by the complex even theorem. The middle cost is additive since the
inner product of two Hermitian matrices is real.

For example, let $h$ be an old direction avoided by $A$ and contained
in every word of $B$. Write $B=hV$. The odd family
$B+t gA$ with $g$ fresh has exactly the preceding form for every
real $t$. This needs no common diagonalization or condition on the
overlap of the remaining words. More generally the same conclusion
holds if $B$ and $A$ both anticommute with the same old plane sign,
as $g$ commutes with that sign.

For clarity the connection to the question uses the polynomial
$$
 D_o(B+t g A)=D_o(B)+2t^2(uv-J)+t^4D_e(A),\qquad
 J=2\tau A^2B^2-\tau ABAB.
$$
Terms with one or three occurrences of $g$ have trace zero and
$g B g=-B$, giving the negative alternating term. The leading
coefficient is nonnegative by the even theorem. Nonnegativity for
all $t$ gives $D_o(B)\ge0$ and
$J\le uv+\sqrt{D_e(A)D_o(B)}$ by minimizing over $t^2\ge0$,
including the linear case $D_e=0$. In particular for **any** two
even Hermitian $U,V$ we have
$$
 2\tau U^2V^2-\tau UVUV
 \le u(U)u(V)+\sqrt{D_e(U)D_e(V)}.
$$

## Recursion on planes that meet every word

In fact a plane may also occur **twice** in a word. Suppose no
word avoids a specified plane. Write
$$
 Y=L+Z C,\qquad L=gU+hV,\qquad Z=igh,
$$
with $U,V$ even and $C$ odd Hermitian on the orthogonal complement.
If $D_o(C)\ge0$, then
$$
 \boxed{D_o(Y)\ge D_o(L)+D_o(C)+8v(C)^2.}
$$
To prove this, conjugate by $Z$ to negate $L$ and fix $Z C$.
Only even powers of $L$ survive the trace. For Hermitian $L,H$
the six mixed terms total $4\tau L^2H^2+2\tau LHLH$, bounded by
$6\sqrt{\tau L^4\tau H^4}$ by trace Cauchy. Take $H=Z C$ and
apply the preceding proposition to $L$. As $v(Y)=v(L)+3v(C)$
and $H^4=C^4$, subtraction proves the assertion.

This gives an unconditional family. Fix an ordered list of orthogonal
planes. Each word may contain both letters of any initial segment,
then **one** letter in the next plane, then an arbitrary even word
on the remaining axes. The initial segment may vary from word to
word, and every word must reach such a single letter. In other
words the output is a sum of terms
$$
 Z_1\cdots Z_{j-1}(g_j U_j+h_j V_j)
$$
with arbitrary even Hermitian coefficients on the axes after plane
$j$. Apply the estimate successively to the double components,
ending with zero. This permits arbitrary shared flip differences
among the coefficients on every remaining space.

In the mixed problem this proves the full two-deficit estimate
whenever $B=hV$, $A=U+ihC$ and $C$ is any odd output already
known to satisfy O4, including the family just described.
Indeed the double component of $B+t gA$ is $tZ C$. In the other
direction, a smallest-dimensional O4 counterexample would have to
have a **nonzero avoiding component in every rotated plane**, by
the same estimate and minimality of dimension.

## The exact obstruction after the even proof

For arbitrary odd $Y$ put $X=T^{-1}Y$ and form $\xi,W,V,U$ as
in (4) of the even proof, where $V,U$ here denote the local matrices.
When $Y\ne0$ the exact test for O4 is
$$
 \frac{\|\xi-V^{\otimes m}\xi\|^2+
             \|\bar W-U^{\otimes m}W\|^2}{\|\xi\|^2}\ \ge\ \frac43 .
$$
This criterion sees the alternating contribution even when both
off-diagonal square projections vanish. Neither a general lower
bound of this size nor a violation is proved here.

A sufficient condition using only the rotation term is
$\xi^t V^{\otimes m}\xi\le\|\xi\|^2/3$. For instance take a
sum of odd monomials on mutually disjoint nonempty supports of
common length $k$, with real normalized input coefficients $x_j$
and $\sum_j x_j^2=1$. For two distinct supports the rotation can
keep both copies or exchange them. In the exchange the sign from
reordering the two odd words cancels the sign from the negative
sine entries. A repeated support contributes one. Thus
$$
 \xi^t V^{\otimes m}\xi=
 \sum_j x_j^4 + (s^{2k}+r^{2k})(1-\sum_j x_j^4).
$$
For $k=5$ and five equal coefficients this is
$1/5+(4/5)(33/243)<1/3$. On the other hand for a single normalized
linear input the rotation fixes $\xi$ and the second squared norm
alone is $4/3$. Thus the first term cannot suffice universally.

## If the rotation fixes the input

Here is a second case in which the new test can be resolved, including
a characterization of equality in the Hermitian even theorem.
Suppose $x\ne0$ and $V^{\otimes m}\xi=\xi$. Then O4 holds if $x$ is
odd. The only odd inputs fixed in this sense that give equality in
O4 are linear. The only Hermitian even inputs giving equality in E4
are scalars.

To see this, $Q$ has rotation angle of magnitude $\theta$ with
$\cos 2\theta=1/3$. No positive multiple of $\theta$ is an integer
multiple of $\pi$, since otherwise $2\cos 2\theta=2/3$ would be a
rational algebraic integer. Equivalently the recurrence
$P_0=2$, $P_1=t$, $P_{j+1}=tP_j-P_{j-1}$ would give a monic
integer polynomial $P_j(t)-2$ with root $2/3$. Diagonalizing the
two-dimensional rotation over $\mathbb C$ shows that on the tensor
power only frequency zero can be fixed. Thus $\xi$ is fixed by
every angle.

Write $c_i$ for exterior multiplication on the left by $e_i$ and
$d_i$ for contraction by $e_i$. Differentiating this continuous
rotation in copy order gives, up to a common sign,
$$
 \sum_i (c_i x\otimes d_i x+d_i x\otimes c_i x)=0.            \tag{5}
$$
Indeed the generator transfers one particle between the copies with
opposite signs. On the second copy both exterior operations carry
the first-copy parity sign. In a transfer from the first copy this
sign is applied after the removal, reversing the relative sign.

Let $k$ be the smallest occupied degree and $z=x_k$. If $k>0$,
project the first factor in (5) to degree $k-1$. It follows that
$w\wedge x=0$ for every $w=\sum_i\langle f,d_i z\rangle e_i$,
with $f$ an arbitrary $(k-1)$-form. The span $E$ of these vectors
has perpendicular space $\{v:d_v z=0\}$, so $z\in\Lambda^k E$
and $\dim E\ge k$. Every monomial of $x$ in adapted axes must
contain every basis vector of $E$, so $\dim E=k$. For $k=0$ take
$E=0$. We have $x=e_1\wedge\cdots\wedge e_k\wedge y$ after a
rotation, with $y$ even on the complement and $y_0\ne0$.

The same equation (5) holds for $y$, since terms on $E$ vanish
and the two signs for passing the occupied factors cancel. Test
the first tensor factor against $e_j$ and put $\omega=y_2/y_0$.
Then
$$
 d_j y=(d_j\omega)\wedge y .
$$
It follows by the exterior product rule that every contraction of
$\exp(-\omega)\wedge y$ vanishes. Thus $y=y_0\exp(\omega)$,
where the exponential is a finite exterior sum. Real skew normal
form now writes $\omega$ as a sum of multiples $b_j$ of disjoint
basis pairs. In the Hermitian word convention $X$ is a scalar times
a fixed Hermitian word of length $k$ times
$\prod_j(1+b_j Z_j)$ on disjoint occupation signs. This gives
$$
 \frac{\tau((TX)^4)}{\|X\|_2^4}
 =3^{-k}\prod_j
 \frac{1+2b_j^2+b_j^4/9}{(1+b_j^2)^2}
 \le 3^{-k}.
$$
Each factor is strictly below one unless $b_j=0$.
This proves the assertions because equality in E4 forces rotation
invariance by (4). It also locates any possible O4 failure strictly
between the two cases of this note, with
$1/3<\xi^t V^{\otimes m}\xi/\|\xi\|^2<1$.

## A weighted extension and a failed monotonicity test

For real noise parameters $z_j\in[0,1]$ let $S_z$ multiply a word on
$I$ by $\prod_{j\in I}z_j$. There is a family of polynomial bounds
in every dimension for either fixed parity and Hermitian $Y$,
$$
 \tau(Y^2 S_z(Y^2))\le
 \left(\sum_I |y_I|^2\prod_{j\in I}\sqrt{1+2z_j^2}\right)^2,    \tag{6}
$$
where $y_I$ are its Hermitian word coefficients.
To see this, apply the proof of (1)–(4) separately at each site.
Use $x_I=y_I\prod_{j\in I}(1+2z_j^2)^{1/4}$.
For the site's parameter $z$ put
$$
 a=1/\sqrt{1+2z^2},\quad b=za,\quad c=\sqrt{a^2+b^2}.
$$
The extra factor from $S_z$ is $z$ just when the last two copies
in the original order have different bits. Thus in the order
$(1,3,2,4)$ the factor is $z$ when the second and fourth bits
differ. The matrix $M$ becomes
$$
 \begin{pmatrix}1&ib\\ib&a^2\end{pmatrix}
 \oplus\begin{pmatrix}-a&-b\\ b&-a\end{pmatrix}.
$$
In $L,P,Q$ replace $r,s$ by $b,c$ and use
$R=c^{-1}\left(\begin{smallmatrix}a&b\\-b&a\end{smallmatrix}\right)$.
The identities follow from $c^2-b^2=a^2$ and $c^2+b^2=1$.
In particular the two squares in (4) still apply with the indicated
site-dependent tensor products. This bound already retains every
cross term of the square.

A tempting stronger approach to the shifted estimate would take
a common $z$, an odd input $X$ and
$Y_z=(1+2z^2)^{-(N-1)/4}X$. The function
$G(z)=\tau(Y_z^2 S_z(Y_z^2))$ starts at $\|X\|_2^4$, and the
desired endpoint is $G(1)\le G(0)$. **Monotone decrease fails.**
Take the six-letter Hermitian cubic with coefficients $1,-1,-1,-1$
on masks $21,26,38,41$ respectively, all divided by two
(the least significant bit is the first generator). The square has
constant term one and a degree-four part of squared norm three.
Hence
$$
 G(z)=\frac{1+3z^4}{(1+2z^2)^2},\qquad
 G'(1)=4/27>0,\qquad G(1)=4/9.
$$
This eliminates that pathwise derivative assertion while leaving the
odd endpoint intact on the example.
