# Three continuous equal-shape comparisons

[Offline explorer](index.html) · [Figure](slack.png) · [Sample enclosures](paths.json) · [Exact coefficients](bernstein.csv) · [Verifier](build.py) · [Build log](build.log) · [Browser test](render.py) · [Render log](render.log)

This is a separate check of the **true normalized pair cost** at multiplier $1/8$, with no relaxation of the product spectrum. The plotted points and the continuous certificate serve different purposes. Neither measures the slack remaining in a bounding algorithm for a whole box.

## Result

In the [normalized spectral domain](../../domain/README.md), take **both** points with the same $(w,d,m)$, set $d=0$ and use the local variable $z=2\xi=1-w^2-4m$. This z differs from the auxiliary sum of splitting amplitudes in the [spectral inverse](../../../geometry/README.md). Write $\omega=1/\sqrt2$, $\Delta=w-\omega$. The following comparisons hold on the entire closed region $0\le w\le1$, $0\le z\le1-w^2$. Put $x_\pm=1\pm z$. For each $x=x_\pm$ use the two-dimensional block
$$
 A_x=(wI+\sqrt{x}\,Z)/2,\qquad B_x=(wI+\sqrt{x}\,U)/2 ,
$$
where $Z=\operatorname{diag}(1,-1)$ and $U$ is one of the three choices below, the same choice in both blocks. Take direct sums to obtain the normalized $A,B$. The eigenvalues $(w\pm\sqrt{x})/2$ have the required signs since $x\ge w^2$. The traceless parts have Hilbert–Schmidt norm one. The two small-slot product is $m=(1-z-w^2)/4$, and the positive and negative splittings match.

Let $L=\sum_i|\lambda_i|^2-(\sum_i|\lambda_i|)^2/8$ with $\lambda_i$ the eigenvalues of $AB$ counted with multiplicity. Let $K$ be the [pinned kernel](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/eleven/kernel_all.json).

| Orientation | $U$ | Certified lower bound on $L-K$ |
|---|---|---|
| Aligned | $Z$ | $2^{-16}(\Delta^2+z^2)$ |
| Opposed | $-Z$ | $2^{-16}(\Delta^2+z^2)$ |
| Transverse | Pauli $X$ | $2^{-16}(\lvert\Delta\rvert+z)$ |

In each case the gap vanishes exactly at $\Delta=z=0$. Near that point the orders are sharp. For the two commuting orientations the gap is a polynomial whose first-order terms vanish, as the adjacent zero coefficients verify below. For transverse pairs the finitely many polynomial branches are locally Lipschitz and agree at the contact. These upper estimates match the respective quadratic and linear lower estimates up to constants. The constants are sufficient, with no optimization attempted. This result covers arbitrary splitting **within these slices**. It leaves unequal shapes, other orientations and nonzero $d$ to the separate global analysis.

## Computing the exact gap

Each product block has determinant $p=(x-w^2)^2/16$. Its trace is $r=(w^2+x)/2,(w^2-x)/2,w^2/2$ respectively. The sum of the two root moduli is $t=\max(|r|,2\sqrt p)$, valid also at a double root or zero determinant. The first two orientations give $t=r,-r$ respectively. Transverse blocks use $t=\max(w^2,x-w^2)/2$. Using $(r,p,t)$ and $(u,q,v)$ for the two blocks,
$$
 L=t^2+v^2-2(p+q)-(t+v)^2/8.
$$
The three signed elementary symmetric functions are $e=r+u$, $f=p+q+ru$, $g=rq+up$. In the coefficient order ABCDEFGR of the [kernel audit](../../../kernel/check.py), use
$$
 (e^3-2ef+g,\ ef-g,\ g,\ e^2-f,\ f,\ e-w^2,\ 1,\ z^2/4).
$$
The last entry is exact because the two squared traceless parts coincide blockwise with $xI/4$. Their centered Gram pairing is $z^2/4$. The scalar multipliers come from the digest-checked JSON, expanding the symmetric coefficient tables on monomials $(2\xi)^a d^b w^j$. Thus each branch is a polynomial over $\mathbb Q(\sqrt2)$.

## The continuous certificate

Subtract the stated lower bound first. Each patch is mapped from a unit square by affine interpolation in $w$ and then interpolation between two polynomial endpoints in $z$. For aligned pairs use breakpoints $0,1/3,\omega,7/8,1$, halving the $z$ range on the first interval. For opposed pairs use $0,\omega,1$. For transverse pairs use the following five patches with $C=1-w^2$.

| $w$ | $z$ | Transverse modulus sums for $x_+,x_-$ |
|---|---|---|
| $[0,\omega]$ | $[0,1-2w^2]$ | cc |
| $[0,\omega]$ | $[1-2w^2,C]$ | cr |
| $[\omega,41/50]$ | $[0,2w^2-1]$ | rr |
| $[\omega,41/50]$ | $[2w^2-1,C]$ | cr |
| $[41/50,1]$ | $[0,C]$ | rr |

Here c means $(x-w^2)/2$ and r means $w^2/2$. In the last two rows involving the switch $2w^2-1=C$, the polynomial extensions are harmless. More precisely, for $w^2>2/3$ all physical points use rr. On $[\sqrt{2/3},41/50]$ the rr patch extends beyond the physical cap and the cr patch has reversed endpoints. Its physical cr piece is empty there. The final rr strip suffices above $41/50$ since $3(41/50)^2>2$.

The [verifier](build.py) converts each remainder to the tensor Bernstein basis of degree $(18,6)$ using the power-to-Bernstein identity
$$
 x^k=\sum_{i=k}^n\frac{\binom ik}{\binom nk}B_i^n(x).
$$
If $\omega$ is the right endpoint, reverse the first index. The 1,596 entries in [the ledger](bernstein.csv) give $a+b\sqrt2$ individually. Signs follow by exact rational squaring. Zeros are explicitly checked in each patch. In the commuting cases, on patches touching the contact, precisely $(0,0),(1,0),(0,1)$ vanish. On the transverse inner patches the whole edge $i=0$ maps to contact. The outer patches have a single zero.

Exactly twice the coefficient $b_{11}$ is negative. In each affected patch group the $(2,0),(1,1),(0,2)$ terms. For unit-square coordinates $s,t$ remove the common nonnegative factor $(1-s)^{n-2}(1-t)^{m-2}$ with $(n,m)=(18,6)$. The remaining form in $P=s(1-t), Q=(1-s)t$ is
$$
 \binom n2 b_{20} P^2+nm b_{11} PQ+\binom m2 b_{02}Q^2.
$$
The two diagonal coefficients are positive and the exact discriminant is negative, checked in both patches. All other terms are nonnegative. This proves the displayed continuous lower bounds, including every edge. Direct substitution gives $K=L=50/64,2/64,2/64$ respectively at contact.

## Replay and sample data

Run **python3 build.py** with the pinned commit available, or supply its kernel JSON as the first argument. The standard library suffices. It emits the coefficient ledger, the 576 sample comparisons and the self-contained HTML. Each decimal enclosure uses adjacent dyadics bracketing $\sqrt2$ at 220 bits, followed by rational floor and ceiling on the $10^{-32}$ grid. The gap is evaluated before enclosure, avoiding loss from subtracting two rounded displays. Only the plotted coordinates and summary labels are approximate.

Run **python3 render.py** with Python Playwright and Chromium on PATH to test the offline interactions and save the PNG.
