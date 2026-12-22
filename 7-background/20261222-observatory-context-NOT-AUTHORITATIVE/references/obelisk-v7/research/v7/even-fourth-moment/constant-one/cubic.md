# The sharp even Clifford 2 to 3 endpoint in all dimensions

Let $\gamma_1,\ldots,\gamma_m$ be Hermitian involutions anticommuting
in distinct indices. Use the trace $\tau$ equal to one on $I$ and
zero on every nonempty ordered word, and let $N$ count letters.
An unused generator can be added for odd $m$. Use
$\|X\|_p=(\tau |X|^p)^{1/p}$, $\langle X,Y\rangle=\tau X^*Y$,
and $\operatorname{Ent}_\tau(R)=\tau R\ln R-\tau R\ln(\tau R)$
for $R\ge0$ with $0\ln0=0$.
Write $S_r=r^N$, $T_q=(q-1)^{-N/4}$, and let $X$ belong to the complex even algebra.
The result here is
$$
 \boxed{\|2^{-N/4}X\|_3\le\|X\|_2,\qquad
        \|2^{-N/4}X\|_2\le\|X\|_{3/2}.}                    \tag{1}
$$
As a consequence, in every dimension and for Hermitian even $X$,
$$
 \operatorname{Ent}_\tau(X^2)
 \le \tfrac32\ln 2\,\tau(XN(X)),\qquad C_Q\le\tfrac32
$$
where the compression statement uses the project's entropy-difference
variational definition in bits. This leaves a factor $1.03972077\ldots$
relative to the proposed entropy constant one.

## Matching the two damping parameters

The needed weighted fourth moment for even Hermitian $Y$ is
$$
 \tau(Y^2 S_{1/\sqrt2}(Y^2))
 \le \left(\sum_I 2^{|I|/2}|y_I|^2\right)^2.                \tag{2}
$$
Here $y_I$ are the real coefficients of the orthonormal Hermitian
words $i^{|I|/2}\gamma_I$, in increasing order. This is the parent's
variable-noise formula at $z=1/\sqrt2$. A direct proof is given below.

Take $X\ge0$, $Y=2^{-N/4}X$. Heat is a mixture of independent sign
changes of the letters and hence completely positive. Thus $Y\ge0$.
Both the right side of (2) and the inverse multiplier in the following
Cauchy inequality use exactly the same cost.
$$
 \begin{aligned}
 \|Y\|_3^3
 &=\langle Y^2,Y\rangle
 =\langle 2^{-N/4}(Y^2),2^{N/4}Y\rangle\\
 &\le\sqrt{\tau(Y^2 S_{1/\sqrt2}(Y^2))}\ \|2^{N/4}Y\|_2
 \le\|X\|_2^3 .
 \end{aligned}                                             \tag{3}
$$
In general the squared norm cost in the weighted inequality is
$(1+2z^2)^{|I|/2}$ and the inverse multiplier costs $z^{-|I|}$.
Their unique positive matching point satisfies $z^2(1+2z^2)=1$.

For complex $X$ apply heat entrywise to the positive block with
diagonal $|X^*|,|X|$ and upper-right entry $X$. Both diagonal entries
are even. The resulting upper-right block factors through a contraction
between the square roots of the diagonal blocks, by the Schur complement
after adding $\epsilon I$ and taking a limit. Hölder bounds its
3-norm by the geometric mean of their 3-norms. This proves the first
bound in (1). The second follows by trace duality and self-adjointness
of heat. For $X=1+t i\gamma_1\gamma_2$ and a per-letter multiplier
$u$, comparison of the $t^2$ coefficients of the cubes gives
$3u^4\le3/2$, showing optimality.

## Local proof of (2)

Set $a=1/\sqrt2$, $b=1/2$, $c=\sqrt3/2$ and
$x_I=a^{-|I|/2}y_I$. In the site order $00,11,10,01$ for two
exterior copies, take the real vector
$$
 \xi_{I,J}=(-1)^{\#\{(j,k)\in I\times J:j>k\}}x_I x_J .
$$
Its squared norm is $(\sum_I x_I^2)^2$.
Use the matrices
$$
 M=\begin{pmatrix}1&ib\\ib&a^2\end{pmatrix}\oplus
 \begin{pmatrix}-a&-b\\b&-a\end{pmatrix},\qquad
 L=\begin{pmatrix}1&ib\\0&c\end{pmatrix}\oplus\sqrt c I_2,
 \qquad U=I_2\oplus c^{-1}\begin{pmatrix}-a&-b\\b&-a\end{pmatrix}.
$$
Then the left side of (2) is $\xi^t M^{\otimes m}\xi$, where $m$
is the number of Majoranas. To check signs, sort the four words
stably by site. Nonzero traces have even occupation at each site.
Swap copies two and three before sorting. Because whole words
are even, this changes the sorting sign only at sites hit by both.
Write $j,h,k,l$ for the bits in the new order $1,3,2,4$.
The local weight, including the swap, is
$(ia)^{(j+h+k+l)/2} a^{h\mathbin\oplus l}(-1)^{hk}$.
Indeed the noise on the original last two words acts on their XOR.
The two within-pair sorting signs are in $\xi$. If $d$ sites have
odd occupation in both pairs, then $d$ is even and the remaining
sign is $(-1)^{\binom d2}=i^d$. Multiplying locally by
$i^{j\mathbin\oplus h}$ gives exactly $M$.

Since $c^2=a^2+b^2$ and $c^2+b^2=1$, one has $M=L^t U L$ with
$U$ real orthogonal. Cauchy on the complex vector $L^{\otimes m}\xi$
and its conjugate bounds the trace by $\xi^t P^{\otimes m}\xi$ with
$$
 P=L^*L=\begin{pmatrix}1&ib\\-ib&1\end{pmatrix}\oplus c I_2 .
$$
Reorder $j,h,k,l$ to $j,l,k,h$. Remove the old cross sign, include
the reversals of the last three slots, and restore the new cross
sign. A factor $(-1)^l$ at each site multiplies to one since slot
$l$ is an even word. The entire local identity is
$$
 P_{jh,kl}(-1)^{hk+hl+kl+l} i^{(j\mathbin\oplus l)-(j\mathbin\oplus h)}
 =V_{jl,kh},\qquad
 V=I_2\oplus\begin{pmatrix}c&b\\-b&c\end{pmatrix}.
$$
Here $\oplus$ between individual bits means XOR. The four coefficient
lists agree, so the result is $\xi^t V^{\otimes m}\xi\le\|\xi\|^2$
by orthogonality, proving (2).

For a normalized positive input the proof retains the exact remainder.
Put $W=L^{\otimes m}\xi$ and $Z=2^{-N/4}(Y^2)$ with $\|X\|_2=1$.
Then
$$
 2(1-\tau Y^3)=
 \tfrac12\|\xi-V^{\otimes m}\xi\|^2+
 \tfrac12\|\bar W-U^{\otimes m}W\|^2+\|X-Z\|_2^2.
$$
Indeed the first two terms add to $1-\|Z\|_2^2$ and
$\langle X,Z\rangle=\tau Y^3$.

## Differentiation and compression

For $0\le\theta\le1$ the strip $2^{-zN/4}$ gives
$$
 \|2^{-\theta N/4}X\|_{6/(3-\theta)}\le\|X\|_2 .
$$
On the two boundaries the imaginary factors are unitary in
Hilbert–Schmidt norm before applying the identity or (1).
Explicitly with $p=6/(3-\theta)$, $p_*=p/(p-1)$, use a norming dual
$H|Z|$ of $p_*$-norm one and apply three lines to
$\tau(|Z|^{p_*(1/2+z/6)}H^* 2^{-zN/4}X)$, setting powers to zero
on the kernel. The boundary dual exponents are $2,3/2$.
The derivative of the output exponent at zero is $2/3$.
For Hermitian $X$, differentiating the squared norm at equality gives
$$
 \tfrac13\operatorname{Ent}_\tau(X^2)-
 \tfrac12(\ln2)\tau XN(X)\le0.
$$
The exponent derivative of the squared norm at two is half the
entropy by the scalar eigenvalue formula, including zero eigenvalues.

For the compression convention of the parent manuscript write the
hopping operator as $H=\tfrac12\sum_{j=1}^{2n} g_j\otimes f_j$
for local Majorana lists. Explicitly, for
$H=\sum_k (A_k^* B_k+B_k^* A_k)$ take $x=c+c^*$,
$y=i(c^*-c)$ and the ordered pairs $u=(-y_A,x_A)$, $v=(x_B,y_B)$.
Then $H=(i/2)\sum u_j v_j$. With the signal first in the tensor
order, $u_j=\tilde u_j\otimes I$, $v_j=P_A\otimes\tilde v_j$
and $P_A$ is signal parity. Use $g_j=i\tilde u_j P_A$ and
$f_j=\tilde v_j$. A pure parity eigenstate admits a Schmidt
decomposition in local parity bases. With local marginals $\rho$
let $X=\sqrt{2^n\rho}$ on each side. The matrices $X$ are even and
have unit normalized squared norm. Apply $\Re(ab)\le(|a|^2+|b|^2)/2$
to each pair of Schmidt-basis entries, weighted by the two nonnegative
Schmidt coefficients. This bounds $\langle H\rangle$ by the average
of $\tau X(n-N)X$ on the two sides, since
$\sum_j g_j X g_j/2=(n-N)X$ and likewise for $f_j$.
Both entropies of $X^2$ are $n\ln2-S(\rho_B)$.
The inequality therefore bounds this deficit by
$\tfrac32\ln2\,(n-\langle H\rangle)$.
Concavity of reservoir entropy and $S(\rho_A)\le n\ln2$ extend the
bound on $S(\rho_A)-S(\rho_B)$ to parity-invariant mixtures.
Taking the supremum of $(S(\rho_A)-S(\rho_B))/((n-\langle H\rangle)\ln2)$
over these states with positive energy gives $C_Q\le3/2$.
The identification of this variational bound with the coding
coefficient is taken from the project's reduction.

## Why the same last step breaks below three

Let $q=2+\alpha$, $0<\alpha<1$, $Y=T_q X$ for $X>0$, and
$z=\sqrt{\alpha/2}$. This is the parameter for which the weighted
fourth-moment bound gives $\|S_{\sqrt z}Y^2\|_2\le\|X\|_2^2$.
Writing $\tau Y^q=\langle Y^2,Y^\alpha\rangle$ and using the same
Cauchy argument would suffice if
$$
 \|S_{1/\sqrt z}Y^\alpha\|_2^2\le\|X\|_2^{2\alpha}.            \tag{4}
$$
This auxiliary inequality fails. At $q=5/2$ take $Z=Z_1 Z_2$ on four
letters, where $Z_j=i\gamma_{2j-1}\gamma_{2j}$, and $X=I+(9/10)Z$. Then $Y=I+(3/5)Z$ and $z=1/2$.
The constant and degree-four pieces of $\sqrt{Y}$ have squared masses
$9/10$ and $1/10$. The left side of (4) is $9/10+16/10=5/2$ and
the right side is $\sqrt{181}/10$. The input is occupation diagonal
and satisfies the proposed $2\to5/2$ inequality.

More generally for a single even word of length $k$ use $Y=I+tZ$
and let $t$ tend to zero. The quadratic coefficient on the left
is $\alpha(\alpha-1)+\alpha^2(2/\alpha)^{k/2}$. On the right it is
$\alpha(1+\alpha)^{k/2}$. Since $2/\alpha>1+\alpha$, this rules
out (4) for **every** $2<q<3$ in sufficiently large even degree.
It does not rule out a joint bound retaining the Cauchy remainder.
