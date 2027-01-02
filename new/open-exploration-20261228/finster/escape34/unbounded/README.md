# 233 · A sharp obstruction to merging the two angular criteria

[Correlated radii 229](../hinge/README.md) · [Fixed-radius designs 231](../insert/README.md) · [Actual balanced pair 16](../../support/codes/README.md) · [Exact replay](check.py)

One cannot combine the unrestricted upper radius of 231 with the marginal angular hypothesis of 229. Even the **exact** angular law D can fail cross insertion. On the following family the critical ratio of largest to smallest radius lies strictly between **1.021000084231 and 1.021000084232**. This is a threshold for the indicated cross test only.

Take the sixteen even five-sign directions divided by $\sqrt5$ in one Clifford star, with equal masses and arbitrary radii at least $\sqrt3$. Their first three moments are spherical because every choice of four signs is uniform. Use a single balanced probe of radius $y\ge1$ aligned with one label. The pair price at radius x and cosine m is
$$
 .14(x^2-1)(y^2-1)+[(1+xy m)^2-(x^2-1)(y^2-1)]_+ .
$$
Set the aligned and five $m=-.6$ radii to $\sqrt3$, and the ten $m=.2$ radii to $r\sqrt3$. Here are exact independently drawn costs calculated over all 16 probe and 256 self pairs.

| r | $y\sqrt3$ | Probe average | Actual iid self |
|---|---|---|---|
| $511/500$ | $2491/1000$ | $56385822671821/60000000000000$ | $11028272228383/8000000000000$ |
| 2 | 2 | $263/300$ | $32947/3200$ |

Both probe averages fall below $.94$. Both self costs exceed it. These examples do not exclude other weights separating the same supports, or give cheaper populations.

## Optimization over all sixteen radii and the probe

Fix a ratio cap $1\le R\le1.03$. Put t equal to the least occupied radius. Relax the aligned cost down to its value at t by monotonicity. Bound the five negative-cosine costs just by the determinant floor at t. The remaining ten identical minimizations may all choose the same $v\in[t,Rt]$. A lower bound on sixteen times the minimum probe price is therefore the minimum of
$$
 (t+y)^2+.14(y^2-1)(6t^2+10v^2-16)
 +10[v^2+y^2+.4vy-.96v^2y^2]_+.
$$
At $y=1$ the hinge is open and its polynomial has one positive root. Before that root the derivative of the whole expression is at most $6v+y(17.52-14.72v^2)<0$ using $v\ge\sqrt3$. Afterward it is strictly positive. Thus at the minimum, putting $z=v/y$ and $r=v/t$, one has
$$
 v^2=V(z)=(25z^2+10z+25)/24,\qquad
 F(z,r)=V(z)(1/r+1/z)^2+.14(V(z)/z^2-1)((6/r^2+10)V(z)-16).
$$
Since $V(1.18)<3$, we have $z>1.18$. At fixed r the function F increases in z. Indeed $(1+u)^2 z^3r^2 F_z$ after $z=1.18+h, r=(1+1.03u)/(1+u)$ is a polynomial with fifteen positive coefficients, checked exactly, including the constant and the pure $u^2$ term. This covers $h,u\ge0$ and the limit $r=1.03$. So take $t=\sqrt3$.

It remains to minimize
$$
 3+V/z^2+2\sqrt{3V}/z+.14(V/z^2-1)(2+10V).
$$
As r increases to R, z increases while staying below 1.3 since $V(1.3)>3(1.03)^2$. Here $V/z^2$ strictly decreases. The derivative of $V(V/z^2-1)$ multiplied by $288z^3$ is $25z^4+130z^3-250z-625<0$. Therefore $r=R$ minimizes. This bound is attained with the two radius choices used in the table and y at the positive hinge root. Indeed $1.3<y<1.6$ by $y=v/z$ and the bounds above, so the five negative-cosine hinges vanish at $t=\sqrt3$.

The resulting price falls strictly with R. Its unique crossing is obtained by equating the last display to $16(.94)$ and setting $R=\sqrt{V/3}$. [The verifier](verification.log) isolates it by rational bisection with a sign check before squaring. Run bash verify.sh with Python and SymPy. The first example uses a rationally specified nearby probe instead of requiring the exact stationary value of y.
