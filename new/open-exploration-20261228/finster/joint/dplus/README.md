# 22B · A joint fourth-moment and determinant test for the sixteen probes

[Report 22](../split/README.md) · [Sixteen-point reference](../../support/split/README.md) · [Symbolic check and exact controls](check.py) · [Log](check.log)

This addendum gives necessary joint constraints and two strict false positives of weaker scalar relaxations. The arbitrary split insertion problem at D remains open. The controls are distributions of scalar data. Neither is an admissible cheaper law.

Use the same Y, A, s, g and vector u as in Report 22. Here let $a=|u|^2=A+1-s$, let Z denote the real skew matrix of the bivector coefficients $z_{ij}$, $M=Z^\top Z$, and write d for the vector part of the squared Hermitian bivector. Up to a common sign $d_i$ is twice the alternating signed Pfaffian after deleting row and column i of Z. Thus $Zd=0$, $\operatorname{tr} M=2s$, $\operatorname{tr}(M^2)=2s^2-|d|^2$ and $M\le sI$. These follow in skew normal form with two singular values each repeated twice, and a null direction. In particular $|d|\le s$.

Draw v uniformly from the sixteen even sign patterns divided by $\sqrt2$, and put
$$
 x=v\cdot u,\qquad B=\tfrac52s-v^\top Mv+v\cdot d,\qquad y=u\cdot d .
$$
For $X=I+\Gamma(v)$ the two trace polynomials are $H=1+x$, $L=2H^2-3A/2+2B$, by rotating one Clifford axis to the direction of v in Report 22 and expanding at radius $\sqrt{5/2}$. Here $|x|^2\le 5a/2$ and $0\le B\le(5/2+\sqrt{5/2})s$ since $5s/2-v^\top Mv$ is $5/2$ times the squared commuting coefficient norm in this direction. The lower bound follows as in Report 22 from the component estimate on d. Scale the product bounds in that report by the reference magnitude product $3/2$ to obtain
$$
 C(X,Y)\ge\max\{.21g,\ .14 H^2,\ H^2-1.29A+B,\ .64H^2-.48A+.64B-.27g,\ 32H^2/75-.43g\}. \tag{1}
$$

## Constraints on the same sixteen products

Parity leaves all moments of degree at most four identical to those for independent signs. Direct expansion gives
$$
 E x=E x^3=0,\quad E x^2=a/2,\quad E B=3s/2,\quad E x B=y/2,
$$
and
$$
 E x^4=\tfrac34a^2-\tfrac12\sum_i u_i^4,\quad
 E B^2=\tfrac{13}4s^2-\tfrac12\sum_i M_{ii}^2,\quad
 2E[x^2(B-3s/2)]=\sum_i u_i^2 M_{ii}-|Zu|^2.
$$
For example the centered quadratic term in B has variance $\sum_{i<j}M_{ij}^2$. Its covariance with the linear part vanishes. Adding $|d|^2/2$ from that linear part cancels the Pfaffian correction in $\operatorname{tr}(M^2)/2$. The two deficits
$$
 U=.65a^2-E x^4,\qquad V=2.85s^2-E B^2
$$
are half the squared norms of the centered lists $(u_i^2)$ and $(M_{ii})$, respectively. In particular both are nonnegative and
$$
 \left(2E[x^2(B-3s/2)]+|Zu|^2-2as/5\right)^2\le4UV. \tag{2}
$$
This couples the two gaps even when their separate upper bounds are loose.

A second restriction ties the common determinant to the odd mixed moment. For $T=Y-I$, Clifford expansion gives $\tau T^3=3y$ and $\tau T^4=(a+s)^2+|d|^2+4(as-|Zu|^2)$. Newton's identity gives
$$
 g^2=\det Y=A^2+4y-|d|^2-4(as-|Zu|^2).
$$
In particular if $d\ne0$, $Zd=0$ and $M\le sI$ imply $as-|Zu|^2\ge s y^2/|d|^2$. Apply AM–GM to the two subtractions, including $d=0$ separately. Since $g\le A$ by the sorted product bound of Report 22, this yields
$$
 g^2\le A^2+4y-4\sqrt{s}|y|,\qquad
 E x B\ \ge\ \frac{g^2-A^2}{8(1+\sqrt{s})}. \tag{3}
$$
For the second bound use $y<0$ in the first, or observe that the right side is nonpositive for $y\ge0$. A fixed determinant thus limits how much split contribution can be assigned to negative traces. This is additional to the matrix inequality (2).

## Exact adversarial controls

For each row take the unique four weights on the given x values solving the moments of degrees 0 through 3 above. The first three B values are given. Fix the last by $E B=3s/2$. All terminating decimals are exact.

| $A,s,g$ | x values | first three B | mean of (1)'s right side |
|---|---|---|---|
| $5/4,0,5/4$ | $-1.6,-1.5,.369,2.37$ | $0,0,0$ | $2560432213/2732725680$ |
| $9/2,7/4,9/4$ | $-2.39,-.96,.83,1.9$ | $0,5.06,1.7$ | $23683531669099/25222884486800$ |

Both means are strictly below $47/50$. All weights are positive, the individual ranges hold, and both pass $y^2\le as^2$ for $y=2E xB$, $0\le g\le A$, and $A^2+4y-4as-s^2\le g^2\le A^2+4y$. In the first row U is negative. The second row passes the fourth moment of x but V is negative and (3) also fails strictly. Thus the degree-three moments and elementary product bounds permit fake improvements, and merely adding the fourth moment of x still permits one with split data. This does not establish a minimum degree for stronger relaxations that impose cardinality or other geometric conditions. Run `python check.py` with SymPy to replay the coefficients, weights and strict comparisons.
