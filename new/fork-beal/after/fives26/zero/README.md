# How much can a system of free zero tests save?

[One free test](../../price25/SLICE.md) · [The six cells](../../price25/derivative/PROBES.md) · [Integer product tariff](../../bank24/FOUR.md)

## The sharp slice bound

Take h independent sites of one class. Give away unit, XOR and all the local contrasts V. Require the XOR Q of the h initial signs, with arbitrary free correction allowed. On the common zero set of d supplied homogeneous free readings, every straight-line program still costs at least
$$\max(0,h-d)$$
products. Earlier products may enter any later operands. The bound applies already on the six actual cells per site. We can replace d by the rank of the constraints restricted to those cells. It is sharp, since setting one factor of $q_i=a_i d_i+\text{free}$ to zero separately on d distinct sites achieves it for $d\le h$.

In particular **an affine answer on such a slice requires at least h independent equations**. The zero right side matters. This is a restriction argument at the common origin and makes no demand that a new physical comparison be issued.

## 1. Local integer calculus

Use the multiset $U=(0,0,0,5,13,12,14,10)$ from Report 24. Its repetitions are integer coefficients. The restricted local V equals the space E of binary even masks on the last five cells with value zero at zero. It has dimension four. The sign q has odd weight and vanishes at zero. For a bit f write $T(f)$ for the sum of $(-1)^f$ over the relevant product multiset. Then $T$ on free affine signs is divisible by $4^h$, while
$$u(z)=2^{-h}T(Q+z)=\prod_i u_i(z_i),
\qquad u_i(w)=4-\mathrm{wt}(q+w),\quad z\in E^h,$$
has odd local factors. We identify a tuple of masks with its XOR reading.

Write $D_v$ for integer translation by v minus identity. Every s-fold local difference of $u_i$ for $s\ge1$ is divisible by $2^{s-1}$, since each difference on a local sign character multiplies it by zero or $-2$, and the normalization divides by two. The first difference is even as well. For $s=2$,
$$
\tfrac12 D_vD_w u_i(z_i)\equiv\omega(v,w)=\sum_{j=1}^5 v_j w_j\pmod 2 .
$$
Indeed only common support positions contribute, with signs lost modulo two. This alternating form on E is nonsingular since the orthogonal complement of the even masks in five coordinates is the all-ones line, which meets E trivially.

For mixed directions in $E^h$, a translation is a product of site translations. Thus each difference expands into the sum of products of local differences on **nonempty** subsets of sites. An s-fold global difference is divisible by $2^{\lceil s/2\rceil}$, by adding the local bounds. For $s=2d$ the only terms possibly surviving after division by $2^d$ and reduction modulo two assign each of the $2d$ directions to one site, with exactly d different sites hit twice each. Any extra hit, a singleton, or a group of three or more raises the exponent.

## 2. Removing concentrated constraints

Let $R\le E^h$ be the constraint space of dimension $d<h$. Write $R_J$ for those combinations supported entirely on J. If $\dim R_J>|J|$, fix all sites in J to the origin. This leaves $h-|J|$ sites and rank $d-\dim R_J$. The restricted circuit cannot cost more, so the desired lower follows by induction on h. We may assume $\dim R_J\le |J|$ for every J.

Now one can choose d distinct sites $i_j$ and a local functional at each whose restrictions to R are independent. Here is a proof of the needed linear transversal fact. In $R^*$ take the block of four coordinate evaluations for each site. Adjoin an independent dummy space of dimension $h-d$ and include its same basis as additional choices in every block. Any nonempty set I of blocks spans dimension
$$ d-\dim R_{I^c}+h-d\ge |I|.$$
Consequently the h blocks have independent representatives. To see this directly, induct on the block count. One block is immediate. If some nonempty proper subset has equality, choose representatives for it by induction, then apply induction to the remaining blocks modulo its span using the union inequalities. If no such subset exists, choose any nonzero representative of one block and quotient by it. The other subsets had at least one spare dimension. This proves existence. Exactly d representatives are real because the two summands have dimensions d and $h-d$. Nonsingularity of $\omega$ realizes each real functional by a direction $t_j$ supported at $i_j$.

## 3. A nonzero residue on the zero slice

Choose a basis $r_1,\ldots,r_d$ of R. Consider
$$ S(z)=\sum_{r\in R}u(z+r)=\prod_{a=1}^d(2+D_{r_a})u(z). $$
Apply $D_{t_1}\cdots D_{t_d}$. A term using only p of the d basis differences has divisibility exponent at least $d-p+\lceil(d+p)/2\rceil$, strictly above d for $p<d$. For $p=d$ the leading terms from §1 pair the d separate marked sites with a permutation of the d basis directions. The resulting residue is
$$
2^{-d}D_{t_1}\cdots D_{t_d} S(z)
\equiv\det\left[\omega((t_j)_{i_j},(r_a)_{i_j})\right]_{j,a=1}^d
=1\pmod2.
$$
Unused local factors are odd, and permutation signs disappear. Hence some $S(z)$ fails divisibility by $2^{d+1}$. This includes $d=0$ with empty determinant one.

For the sum $T_0$ over the simultaneous zero slice, character orthogonality gives $T_0(Q+z)=2^{h-d}S(z)$. Thus some free shift has score not divisible by $2^{h+1}$. Every free affine score on this slice is divisible by $2^{2h-d}$ by averaging its $2^d$ translated scores. Expanding a final sign backwards through a product g of bits a and b uses
$$ 2(-1)^g=1+(-1)^a+(-1)^b-(-1)^{a+b} . $$
A product loses at most one power, even with arbitrary earlier dependencies. Therefore at least $h-d$ products are necessary. This proves the theorem.

The nonzero residue calculation is asserted after the concentrated constraints have been removed. The induction obtains the lower bound even when the original unreduced score has extra factors of two.
