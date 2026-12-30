# 36b · Crossing both edges with this rooted comparison requires degree seven

[Positive result and notation](README.md) · [Exact calculation](barrier.py) · [Independent rational replay](barrier_replay.py)

The closed interval in Report 36 has a structural obstruction to extending it directly. Even on **one** Clifford star, the same rooted affine estimate with arbitrary continuous mark weights and any positive harmonic corrections through degree six cannot certify a band containing both contacts in its interior. Even allowing infinitely many degrees, a degree-seven term must be active at D. This is a necessary condition for one proof strategy. It gives neither a cheaper law nor sufficiency of degree seven.

## 1. Precise class

Keep the definitions $l,b,G,p,n,g,P_i,A_i,H_i,K_i,D_i$ from Report 36 for marks i in a neighborhood of $0$ and $1/5$. Here $g(m)=(m+b)(m-l)_+$ equals the actual angular part at every cosine tested below. Allow continuous $U_i>0$, $\alpha_{ij}=(U_j/U_i)^{1/3}$ as required by the rerooting identity, and continuous $k_i$. Divide the certificate by $U_0$ so that $U_0=1$. Suppose for all marks and cosines in a star the following relaxed comparison holds.
$$
 \operatorname{sym}\{ U_i[-D_i-2\alpha_{ij}(A_i m+H_i l)n(m)-K_i p(m)]
              + k_i(g(m)-G)\}
 \ \ge\ C_{ij}m+H_{ij}(m^2-1/5)+Z_{ij}(m^3-3m/7)
 +\sum_{d\notin\{1,2,3\}} B^{(d)}_{ij} p_d(m). \tag{1}
$$
All the coefficient kernels on marks on the right are continuous positive semidefinite. Here $p_d$ denotes the normalized spherical harmonic polynomial on $S^4$, $p_d(1)=1$. We allow any convergent sum of this form including degree zero. The linear kernel includes any nonnegative constant charge for the mean. One can substitute the actual clipped angular cost for g. Dropping the nonnegative costs of the row errors and of w in Report 36 only relaxes the requirement at these tests.

**Claim.** Equation (1) forces $B^{(7)}_{1/5,1/5}>0$.

## 2. Contact rows and all higher degrees

At W the unnormalized contact row has cosines $1,-1,8\times0$. At D it has $1,5\times(-3/5),10\times(1/5)$. The sums at both contacts of each of the first three harmonics are zero. The sum of the left side of (1) is also zero at either contact by substitution, for all $k_i,U_i$. Hence any degree with strictly positive row sum must have zero diagonal coefficient there.

To see the signs in every degree, take z the first coordinate of a uniform unit vector in four real dimensions. Then
$$
 p_d(x)=\mathbb E (x+\mathrm i\sqrt{1-x^2}\,z)^d,\qquad
 \mathbb E z^{2j}=\binom{2j}{j}/[4^j(j+1)].
$$
The first formula follows by averaging a null linear form to the dth power over the stabilizer of the pole, making a zonal harmonic equal to one at the pole. The second follows by integrating the density $2\sqrt{1-z^2}/\pi$. Thus W kills all odd degrees, and has strictly positive row sums at even degrees other than two, using $\mathbb E z^4=1/8$. D has strictly positive sums except at $1,2,3,7$. Indeed the recurrence
$$
 (d+3)p_{d+1}=(2d+3)x p_d-d p_{d-1}
$$
or the moment expansion gives the [exact sums through degree nine](barrier.log). For $d\ge10$, bound $|p_d(x)|$ by $\mathbb E(x^2+(1-x^2)z^2)^5$. The weighted sum of these bounds with weights ten at $1/5$ and five at $-3/5$ is $1744763/1953125<1$.

Suppose the degree-seven term vanishes at D. Then D has **no** diagonal terms above degree three. W may have odd terms of degree at least five. Write $r=\sum B^{(d)}_{00}$ over those degrees and $p=\sum B^{(d)}_{00}p'_d(0)$. We have $p\le r$, since $|p'_d(0)|=d\mathbb E z^{d-1}\le1$ for odd d, by the moment formula.

## 3. Two-sided radial tests without differentiable coefficients

In (1) take equal marks i, and test the same three entries as each contact row, replacing the moving contact cosine 0 or $1/5$ by i. In this test $l=i,b=1$. Sum with the original multiplicities. The resulting slack is nonnegative on **both sides** of each contact. For the affine left side the summed coefficients of U and k vanish at the contact. Each harmonic with zero row sum has the same property for its own coefficient. Thus the derivative of those terms requires only continuity of the coefficients, and equals the derivative with coefficients frozen at contact.

More explicitly, degrees with strictly positive contact row sums can be discarded in the summed inequality in a common neighborhood. Their sums are uniformly bounded below there. At the contacts use the tail estimates in §2. Nearby use the uniform bound on $p'_d(x)$ for $|x|\le1/3$ obtained by differentiating the integral, with $d a^{d-1}\le 1/(1-a)$ at $a=|x+\mathrm i\sqrt{1-x^2}z|$ and $1-a\ge(1-x^2)(1-z^2)/2$. The reciprocal of $1-z^2$ is integrable. For an infinite sum the nonnegative diagonal coefficients have locally uniformly small tails by continuity of the sum if assumed. Even without that assumption, (1) at $m=1$ bounds their sum above by a continuous function equal to it at the contact. This last equality follows since every summand of the weighted contact slack is nonnegative and the sum vanishes. Subtract finitely many continuous terms to bound the remaining tail arbitrarily tightly near the contact. The derivative calculation for the zero-row degrees is therefore valid also in this case.

Use $C,H,Z,U,k$ for the contact diagonal coefficients. Each individual contact inequality is equality. At D the angular derivative of the slack at $m=-3/5$ vanishes as well, since it is a smooth interior minimum. Solving these linear equations gives

| Contact | C | H | Z | Derivative of summed slack after discarding positive rows |
|---|---|---|---|---|
| W | $k-4Z/7-r-U/10$ | $k$ | free | $(40Z-23k+4U)/5+8(r-p)$ |
| D | $3k/7-3U/50$ | $(25k+U)/32$ | $(25k-7U)/32$ | $(9k-25U)/25$ |

The table can be checked directly by inserting $G=2P_i$ and $m=i,1,-1$ or $i,1,-3/5$. [Symbolic elimination](barrier.py) and [rational interpolation](barrier_replay.py) compute it separately. Both derivatives must vanish. Put $w=k_0$ and $s=U_{1/5}^{1/3}>0$. Consequently
$$
 H_W=w,\quad 0\le Z_W\le(23w-4)/40,\quad
 k_D=25s^3/9,\quad H_D=317s^3/144,\quad Z_D=281s^3/144.
$$

## 4. An incompatible mixed row

Take marks $0,1/5$ and put $l=\sqrt{3/10}-\sqrt{1/5}$, $v=19/25$. Average just two pointwise tests of (1), using $m=l,-v$ with weights $v/(v+l),l/(v+l)$. No claim that these weights are a realizable pair law is needed. Both prices g are zero since $v<b$. The linear harmonic averages to zero, the quadratic to $lv-1/5$, and the cubic to $-lv(v-l)$. Every remaining harmonic vanishes on this mixed pair by positivity and its zero diagonal at D. Here $D_0=D_{1/5}=0$ and $G=73/500$.

By the mark Gram bounds, the averaged slack is at most
$$
 l[(v/20-3l/20)s+(v/8-11l/40)s^2]
 -\frac{73}{1000}(w+25s^3/9)
 +(1/5-lv)\sqrt{317ws^3/144}
 +lv(v-l)\sqrt{281Z_W s^3/144}.
$$
Use $a=27/500$, $b_*=19/575$ in Young's inequality on the square roots of w and $Z_W$ respectively. The charges $aw+b_*Z_W$ are at most $73w/1000-b_*/10$. With $.10050<l<.10051$, the resulting upper bound is strictly less than
$$
 (231s+678s^2-950s^3-330)/100000<0,
$$
since $950s^3-678s^2-231s+330=950s(s-3/5)^2+462s^2-573s+330$. The final quadratic has negative discriminant and positive leading coefficient. This contradicts (1).

Run **python3 -B barrier.py** with SymPy and **python3 -B barrier_replay.py** with the standard library. The replay independently uses harmonic moment expansion, exact six-point derivatives and a Bernstein check on the concluding cubic. [Primary log](barrier.log) · [Replay log](barrier_replay.log).
