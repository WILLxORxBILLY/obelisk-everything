# 197 · A sharp unbounded two-block cone

[196 and notation](README.md) · [Exact reader](cone.py) · [Scalar certificate](Scalar.lean)

At $\kappa=7/172$ put $B=104/35$,
$$
 R_c=\sqrt{1+6/(B-1)}=\sqrt{93/23},\qquad
 T_*=\frac{R_c+1}{B(R_c-1)}=1.002397349\ldots .
$$
Write $x=R^2-1$, $P^2=p^2+n^2$. On the same normalized iid law assume $E R^2\le2$ and
$$
 \boxed{\quad N^2\le x^2+T_*(R-1)^2P^2\quad\text{almost surely}.\quad} \tag{1}
$$
Here $N^2=(R^2-1+pn)^2+((R-1)p+(R+1)n)^2$ as in 196. Then W uniquely minimizes the price up to unitary, and
$$
 L_{7/50}\ge .94+\frac{17}{75}(2-E R^2).
$$
There is no upper radial or absolute split cutoff. A simple sufficient cone is
$$
 n\le\frac{R-1}{1700(R+1)}p.
$$
Indeed put $n=\alpha (R-1)p/(R+1)$, $0\le\alpha\le1/1700$ (zero cases immediate). Then
$$
 N^2-x^2=(R-1)^2p^2[1+4\alpha+(1+p^2/(R+1)^2)\alpha^2].
$$
The bracket is at most $1+4/1700+2/1700^2<T_*$. This subcone is sufficient. The sharp constant below is for (1).

## Proof

For any dual vector in 196 (4), bound its inner product with $(U,H)$ by its length times N. By (1) the latter is at most its length times the norm of $(x,\sqrt{T_*}(R-1)P)$. Choose **auxiliary** coordinates $b,h\ge0$ of that same length parallel to this last pair, with any choice at zero. This is a pointwise majorization. Only their length enters m, which remains common. Since $A=x+P^2/2$, the square completion now costs $h^2 T_*(R-1)^2/2$. The proof of 196 (6) applies with
$$
 k=\frac{R+1}{T_*(R-1)} .
$$
When $k<B$, $R>R_c$. The function
$$
 (B+k-2)x=(B-2)(R^2-1)+(R+1)^2/T_*
$$
increases and equals 12 at $R_c$. Hence $2m\le B+k$ whenever $(m-1)x<6$ on this branch. This proves the charge (5) of 196 with $v=x$. Its averaging and equality proof are unchanged.

## Why this precise threshold

For **every** $T>T_*$, the full scalar bound (3) of 196 fails on some actual law obeying (1) with T in place of $T_*$. Take $R<R_c$ sufficiently close to $R_c$. Put $d=(R-1)/(R+1)$ and select a small $\alpha>0$ with
$$
 \frac1{Bd}< \rho_0=\frac{1+4\alpha+\alpha^2}{1+\alpha^2d^2}<T .
$$
Existence follows by continuity at $R_c$, since $\rho_0$ at $\alpha=0$ equals one and at $\alpha=.01$ exceeds $1.03$. Take $\alpha<.01$ and $R>2$. Put $n=\alpha d p$. For sufficiently small $p>0$ the ratio $\rho=(N^2-x^2)/((R-1)^2P^2)$ remains strictly in that interval and both sign constraints hold.

As in 196 §6 take mass $1/x$ here and the remainder at $(R,p,n)=(1,0,0)$. Put both matrices diagonal in the same ordering. For the low weight one and high weight y the scalar expression is
$$
 [6(1-1/x)+y(1+(6+P^2/2)/x)]^2/30-7By^2 N^2/(30x^2).
$$
The optimum uses low weight one since it has no negative coordinates. At zero splitting the two endpoint derivatives in y are positive since $R<R_c$. They stay positive for sufficiently small p, so the maximizing y is one. The difference from the W target is then
$$
 \frac{7P^2}{30x}(1-Bd\rho)+\frac{P^4}{120x^2}<0 .
$$
But $x>3$ and the low site has self price four, so its diagonal contribution alone exceeds $16/9$. This proves sharpness for the whole box of scalar symmetric-square weight tests and explicitly separates it from any cheaper-law claim. The matrix-valued and row versions of [42](../../triple/caps/README.md) were not maximized in this obstruction.
