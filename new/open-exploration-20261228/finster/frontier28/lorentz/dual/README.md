# 188 · The exact fourth moment threshold for the scalar test

[Parent argument](../README.md) · [Polynomial proof](prove.py) · [Cover](cover.csv) · [Independent checker](replay.py) · [Run log](verification.log)

Let $(q,n)=(1,10)$ or $(3/2,16)$, $a=1+q$, $h=8a/n+.28q^2$, $c=64a/n^2$. For any real random variable Y supported in $[-\sqrt{a/q},\sqrt{a/q}]$ assume
$$
 EY=EY^3=0,\qquad EY^2=a/(5q).
$$
Only for $n=16$, assume also $EY^4\le m_*=4418/11637$. Equivalently $E(Y\sqrt{q/a})^4\le4418/32325$, which includes the supplied $.104$ bound.

**Theorem.** Throughout $0\le z<1$,
$$
 S=q(1+zY)^2/(1-z^2),\qquad F=\frac{[h-.28qS]_+^2}{16(1+S)},\qquad
 EF\le4a/n^2
$$
with equality exactly at zero. The fourth moment cutoff is the largest valid one for the sixteen-point parameters under just these scalar hypotheses. The law need not have n atoms. Sharpness concerns the scalar relaxation.

## Positive dual

Write $D=1-z^2,L=q(1+zy)^2,N=hD-.28qL$. We majorize $16F$ by a polynomial P. Require $P\ge0$ and, on each box, one of
$$
 -N\ge0,\qquad P(D+L)-hN\ge0,\qquad P D(D+L)-N^2\ge0 .
$$
Indeed when N is positive, $N^2\le hDN$. For $n=10$ throughout, and for $n=16$ through $.9$, put
$$
 P=c-\lambda zy+z^2 C_z(y),\qquad \lambda=2.176\ (n=10),\quad 2.01\ (n=16).
$$
Linearly interpolate the coefficients of $1000C_z$ in ascending powers of y between these rows.

|n|z|0|1|2|3|4|
|---:|---:|---:|---:|---:|---:|---:|
|10|0|−592|0|1245|0|0|
|10|1|−830|1643|1882|−1078|0|
|16|0|−733|0|2042|0|0|
|16|.5|−814|711|2304|−442|0|
|16|.75|−836|1725|2358|−1391|66|
|16|.9|−704|1985|1351|−1728|639|

Every row yields $EC_z<-.01$ by the assumed moments and nonnegative quartic coefficient. The third test divides exactly by $z^2$ by the choice of the linear term. At zero $16F=c$ identically.

For the last tenth with $n=16$ take
$$
 K=1-3y+\tfrac{2586}{3125}(3y^2-1),\quad Q=(cK/h)^2,\quad
 B=.38-2.30y+3.78y^2+4.05y^3-4.48y^4,\qquad P=Q+(1-z)B .
$$
The leading coefficient of P is $(c\cdot7758/(3125h))^2-4.48(1-z)>.23$, so its expectation is bounded by substituting $m_*$ for the fourth moment. Under that substitution $EQ=c$ and $EB<-.05$. In particular under the supplied normalized $.104$ cap we gain at least $.23(m_*-.104(5/3)^2)>.02$ on this segment. Thus **both original tests satisfy $16EF\le c-.01z^2$ throughout**. Nonnegativity of P follows by interpolation between Q and the certified $Q+B/10$. Use only the second test on this segment. In the corner $z\ge.999$, $-1\le y\le-.999$, first subtract $6(1+y-.6(1-z))^2$ from its left side to expose a nonnegative Bernstein expansion.

All box tests cover the larger symmetric intervals with endpoints $1.415,1.291$ respectively. [prove.py](prove.py) converts exact power coefficients to Bernstein coefficients by polarizing each monomial and bisects alternately in z and y starting with z. All controls of at least one allowed test must be nonnegative. [replay.py](replay.py) checks prefix disjointness and total area of the 199 binary leaves grouped by chart. For each leaf it samples the test polynomial after substituting $(a+bx)/(1+x)$ on each interval $[a,b]$ with its own variable. Clearing powers 7 and 6 respectively suffices by bidegree. Exact Lagrange interpolation on the positive integer grid of size $8\times7$ recovers all coefficients up to positive factors. Nonnegative coefficients give nonnegativity by continuity on the closed box. Both use exact rational arithmetic. Sampled linear programming suggested the coefficients and supplied no bounds. Run `sh verify.sh` with Python and SymPy. To regenerate use `python3 prove.py --write`.

## Sharp obstruction

For $n=16$ let M act on powers zero through four by $(1,0,1/3,0,m_*)$. Direct substitution gives $M(Kf)=f(-1)$ for every quadratic or lower f. K has two distinct roots in $(0,1/2)$ and $(1/2,6/5)$ by signs. Place mass $M(\ell_i)$ at each of these roots and at $-1$, using their three Lagrange basis polynomials. The quadrature is exact through degree four by dividing by $(y+1)K$, since M kills this divisor times any affine polynomial. Thus every weight is $M(\ell_i^2)>0$ by positive definiteness of the moment matrix ($m_*>1/9$). The mass at $-1$ is $1/K(-1)=c/h^2$.

A second law on $(-1,1/11,5/4)$ with probabilities $(59/324,1331/1836,128/1377)$ shares the moments through three, has fourth moment $9/22$ and strictly greater mass at $-1$. It already violates the bound at $z=.999$ by rational substitution. Mixing any sufficiently small positive fraction of this law into the quadrature respects any proposed larger cutoff. As z tends to one, $16F$ tends to $h^2$ at $-1$ and zero elsewhere, giving strict violation before the endpoint. This proves necessity without claiming the mixed scalar law is realizable by the underlying geometry.
