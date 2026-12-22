# Four residue classes and a derivative bound

**Written theorem.** For every positive round count $n$, a fixed decoder of the form in [Uniform.md](Uniform.md) with at most ten ternary exchanges succeeds on at most **2,040** distinct rational starts in the restricted family. For any set of $2^{64}$ such starts, the decoder therefore needs **at least 54 fixed backup bits**. The constants, wiring, and choice of output wire may depend on the backup label. Each program may use all four live inputs and may reuse earlier wires.

This strengthens the independent count in [AllRounds.md](AllRounds.md). The main additional step is to bound how many solutions the four residue classes can carry **in total**. The same derivative polynomial controls all four. The proof below uses finite polynomial arithmetic. The two input bounds from [Uniform.md](Uniform.md) are degree at most $D=416$ for the ordinary rational projective output as a function of the final port, and at most 728 final ports where the actual program can depart from that formula.

## 1. A polynomial and four places to count its roots

In the restricted family a starting port $x$ gives final ports $(u,Ju,u^{-1},J(u^{-1}))$ with $u=x^{(-3)^n}$. Multiplication here is complex multiplication modulo rational scaling. The injective coordinate

$$
z=\phi([a:b])=\frac{a+ib}{a-ib}
$$

is finite and nonzero on the whole rational projective line and carries products to products. Put $d=3^n$. The ordinary decoder in this coordinate is a ratio of polynomials of degree at most $D$ evaluated at $z^d$ or $z^{-d}$. In the second case replace each polynomial $A(v)$ in the ratio by $v^D A(1/v)$, so that the argument is $z^d$ in either case. Write the resulting ratio as $P(z^d)/Q(z^d)$. Both polynomials are nonzero since the ordinary answer is a rational projective port.

An ordinary success requires a root of

$$
H(z)=P(z^d)-zQ(z^d).
$$

This polynomial has at most $K=2D+2=834$ nonzero terms. It is not identically zero since $d\ge3$ and the two groups of exponents lie in different classes modulo $d$.

On $\mathbb Q(i)$ write $v(a+ib)=\min(v_3(a),v_3(b))$, with $v_3$ the exponent of 3 in a rational number and $v_3(0)=+\infty$. Put $|c|=3^{-v(c)}$, $|0|=0$, and $\mathcal O=\{c:|c|\le1\}$. The reduction of $\mathcal O$ modulo 3 is a field because $t^2+1$ has no root modulo 3. After extracting powers of 3, products of two elements with nonzero reductions have nonzero reduction. This proves multiplicativity of the absolute value. The definition gives $|a+b|\le\max(|a|,|b|)$.

Every starting port has a representative with integral coordinates, at least one prime to 3. Therefore $|z|=1$. Since $z\overline z=1$, its reduction is one of $1,-1,i,-i$, by the four solutions of $a^2+b^2=1$ modulo 3. The desired roots occur in the four disjoint classes

$$
z=z_0+w,\qquad |w|\le r=1/3,\qquad z_0\in\{1,-1,i,-i\}.
$$

## 2. Two radii

In each class expand polynomials in $w$ about $z_0$. For a nonzero polynomial or finite Laurent polynomial $A=\sum a_s w^s$ define

$$
\|A\|_\rho=\max_s |a_s|\rho^s,\qquad
N_\rho(A)=\max\{s: |a_s|\rho^s=\|A\|_\rho\}.
$$

The norm of zero is zero. Coefficient multiplication gives $\|AB\|_\rho\le\|A\|_\rho\|B\|_\rho$, and $\|wA'\|_\rho\le\|A\|_\rho$ since every integer has absolute value at most one.

The number of distinct roots of $H$ in this class is at most $k=N_r(H)$. To see this, substitute $w=3s$ and divide all coefficients by a coefficient of greatest absolute value. The result belongs to $\mathcal O[s]$ and reduces to a nonzero polynomial of degree $k$. Factor out all distinct roots in $\mathcal O$ by monic division. The product of the resulting linear factors keeps its full degree under reduction, even when roots coincide there. This gives the bound.

Choose an irrational real $\beta$ with $0.59<\beta<0.60$ and put $R=3^{-\beta}>r$. Every nonzero Laurent polynomial over $\mathbb Q(i)$ has a unique term attaining the norm at $R$ because the valuations of nonzero coefficients are integers. For two such polynomials the product of their unique dominant terms dominates all other products. Thus the dominant indices add in a product at $R$.

We use the following comparison, obtained by tracking the term attaining each endpoint norm:

$$
(R/r)^{N_r(A)}
\le \|A\|_R/\|A\|_r
\le (R/r)^{N_R(A)}.
$$

In particular $N_R(H)\ge k$.

## 3. The sparse equation bounds the index at the larger radius

Let $j=N_R(H)$. We show that $j\le911$, independently of $n$. Write $H=\sum_{a\in E} c_a z^a$ with $s_0=|E|\le834$ distinct nonnegative integer exponents. For each $s\ge0$, let

$$
m_s=\sum_{a\in E} c_a z_0^a a^s,\qquad
b_s=\sum_{a\in E} c_a z_0^a a(a-1)\cdots(a-s+1),
$$

with both factors of order zero equal to one. The first $s_0$ ordinary moments $m_s$ are not all zero by the Vandermonde determinant on $E$. Set $h=\min_{0\le s<s_0}v(m_s)$. The polynomial $\prod_{a\in E}(X-a)$ gives a monic recurrence with integer coefficients for $m_s$, so all later moments have valuation at least $h$. The falling products are monic integer polynomials in $a$ of degree $s$. Their triangular change of basis and its inverse have integer coefficients, so the minimum among the first $s_0$ values $v(b_s)$ equals $h$, and all later values are at least $h$.

The coefficient of $w^s$ is $z_0^{-s}b_s/s!$. The dominant index minimizes

$$
v(b_s)+\beta s-v_3(s!)=v(b_s)+(\beta-1/2)s+\tfrac12\sigma_3(s),
$$

where $\sigma_3$ is the sum of the base-three digits. The equality follows by summing $\lfloor s/3^j\rfloor$ over $j\ge1$ and expanding $s$ in base three. Some index $s\le833$ attains $v(b_s)=h$, and at most seven base-three digits are needed there. Hence

$$
h+(\beta-1/2)j\le h+(\beta-1/2)833+7.
$$

This gives $j\le911$ since $\beta-1/2>0.09$. The only later use of this estimate is that every positive integer at most $911$ has 3-valuation at most six.

## 4. Two polynomials shared among the four classes

Define

$$
V(z)=zQ(z^d),\qquad W(z)=H'(z)V(z)-H(z)V'(z).
$$

Direct expansion gives $W(z)=B(z^d)$, where

$$
B(v)=dv\big(P'(v)Q(v)-P(v)Q'(v)\big)-P(v)Q(v).
$$

The degree of $B$ is at most $2D$. It is nonzero. If $P,Q$ start at powers $a,b$ of $v$ respectively, the coefficient at $v^{a+b}$ in $B$ is the product of the first two nonzero coefficients times $d(a-b)-1\ne0$.

In each class put $\ell=N_R(V)$ and $m=N_R(W)$. Then

$$
\sum_{z_0}\ell\le D,\qquad \sum_{z_0}m\le2D.
$$

Here is the reason. The expansion of $(z_0+w)^d-z_0^d$ has unique dominant term the linear term at $R$, of norm $3^{-n}R$. For one cubing step, if $|a|=1$ and $\|t\|_R\le R$, the term $3a^2t$ in $(a+t)^3-a^3$ dominates $3at^2$ and $t^3$ because $R<1$ and $R^2<1/3$. Starting with $t=w$ and iterating proves the claim.

For a polynomial $A$ in $v$, the dominant index at $R$ of $A((z_0+w)^d)$ is therefore the dominant index at radius $3^{-n}R$ of the expansion of $A$ about $z_0^d$. Indeed, the different powers of $(z_0+w)^d-z_0^d$ have distinct dominant degrees and the largest norm in that sum is unique by irrationality of $\beta$. Normalize $A$ by a coefficient of greatest absolute value before expansion. All resulting coefficients are integral at 3, and the reduction of the base polynomial is nonzero. If the residue of $z_0^d$ has multiplicity $q$ in that reduction, the coefficient of order $q$ in the expansion is a unit. At a radius below one no higher order can dominate that term. Thus the dominant index is at most $q$. The four residues $z_0^d$ are distinct, since $d$ is odd. Their multiplicities add to at most $\deg A$. Apply this to $Q$ and $B$ separately. The extra factor $z=z_0+w$ in $V$ has dominant index zero.

## 5. The derivative comparison

We need a lower bound at $R$ when $j\ne\ell$:

$$
R\|W\|_R\ \ge\ |j-\ell|\,\|H\|_R\|V\|_R.
$$

The absolute value on the right is the one at 3. The argument uses only finite Laurent polynomials. Write $H=a w^j(1+g)$ and $V=b w^\ell(1+h)$ with $\|g\|_R,\|h\|_R\le\delta<1$. Choose a positive integer $M$ with $\delta^M<|j-\ell|$ and put

$$
G=\sum_{s=0}^{M-1}(-g)^s,\qquad C=\sum_{s=0}^{M-1}(-h)^s.
$$

Both norms are at most one. Using $(1+g)G=1-(-g)^M$ and the corresponding equality for $h$, the expression

$$
\frac{wWGC}{ab w^{j+\ell}}
$$

differs from $(j-\ell)+wg'G-wh'C$ by an expression of norm at most $\delta^M$. This follows by differentiating the two factorizations and using $\|wg'\|_R,\|wh'\|_R\le\delta$. The constant term of $wg'G$ is zero, because $wg'g^s=w(g^{s+1})'/(s+1)$ has zero constant term in characteristic zero. The same holds for $wh'C$. Hence the displayed expression has constant coefficient of absolute value $|j-\ell|$. Its norm is at least that value. Bounding its norm from above by submultiplicativity proves the comparison.

At the smaller radius the derivative rule immediately gives

$$
r\|W\|_r\le\|H\|_r\|V\|_r .
$$

## 6. Combining the bounds

In a class with $k\le\ell$, count at most $\ell$ successes. Otherwise $j\ge k>\ell\ge0$ and $j\le911$, so $|j-\ell|\ge3^{-6}$. By the two derivative bounds,

$$
(R/r)^{m+1}
\ \ge\ \frac{R\|W\|_R}{r\|W\|_r}
\ \ge\ 3^{-6}\,\frac{\|H\|_R\|V\|_R}{\|H\|_r\|V\|_r}
\ \ge\ 3^{-6}(R/r)^k.
$$

The last inequality uses that $V$ is a polynomial, so its norm is nondecreasing. As $R/r=3^{1-\beta}$, we get $k\le m+1+6/(1-\beta)\le m+16$. Summing the two cases over all four classes bounds ordinary successes by

$$
D+2D+4\cdot16=1{,}312.
$$

Each exceptional final port fixes the entire input to the decoder and therefore permits at most one further success per label. With the $728$ exceptional ports from [Uniform.md](Uniform.md), the total is at most $1{,}312+728=2{,}040$. Since $2^{53}\cdot2{,}040<2^{64}$, at least 54 bits are necessary.

The constants in this bound are intentionally conservative. It is a uniform lower bound on the memory required under the stated program rules. It neither classifies all optimal programs nor covers arbitrary real starts.

## 7. A sharper count by changing the second polynomial

The same calculation gives **1,612** as a smaller upper bound per program. Sections 1–6 stand independently.

Choose instead an irrational $\beta$ strictly between $0.510$ and $0.515$. The dominant-linear-term comparison in section 4 still holds because $\beta>1/2$. The index estimate in section 3 becomes $j\le833+7/(\beta-1/2)<1533$. It applies to any nonzero polynomial on the same sparse support, including $V$ and every nonzero $V-cH$.

In each residue class, if $N_R(V)=j$, subtract from $V$ the multiple $cH$ cancelling the coefficient at $w^j$. Otherwise keep $V$ unchanged. The resulting polynomial $\widetilde V$ is nonzero because $W\ne0$, and the derivative combination $H'\widetilde V-H\widetilde V'$ is still $W$. Its dominant index $\tilde\ell=N_R(\widetilde V)$ differs from $j$. The nonzero integer $j-\tilde\ell$ has ordinary absolute value below $1533<3^7$, so its 3-adic absolute value is at least $3^{-6}$.

Now the derivative comparison applies in **every** class, regardless of the sign of $j-\tilde\ell$. The norm of $\widetilde V$ is nondecreasing in the radius, as needed in section 6. Thus $k\le m+1+6/(1-\beta)<m+14$, giving $k\le m+13$ by integrality. Only the index sum for $W$ is needed, and $W$ did not change. The total is bounded by $2D+4\cdot13+728=1612$. This improves the success count and leaves the lower bound of 54 whole bits unchanged.

