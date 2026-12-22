# Signed power alignment on one odd cube

All logarithms are natural. The full asymptotic $1/e$ question is open. Sections 1–3 give a new uniform estimate by combining an adaptive rotation with a bounded spectral test. Sections 4–5 address the actual retained alignment. The latter reductions use the [preceding power calculation](../Proof.md) and the earlier [localization theorem](../../../../../../../../Proof.md). The precise proof boundaries are in §7.

## 1. The common object and the new bound

For odd $r\ge3$ write $M=2^{r-1}$, $k=Mr$, $D=2^M$. Index the two halves of the binary cube by sites and centers. Its incidence $A$ satisfies $AA^t=A^tA=I$ over the binary field. Use
$$
 Q_j=Z^{A_j},\qquad P_{ij}=-\mathrm iY_iQ_j=X_iZ^{A_j+e_i}\quad(i\sim j),
 \qquad T=\frac{1}{M\sqrt r}\sum_{i\sim j}\sigma_{ij}P_{ij}.
$$
Here $\sigma$ is any signing, $B=\|T\|$, $\tau=\operatorname{Tr}/D$. The $D^2$ real Paulis $R_{ab}=X^a Z^{a+Ab}$ form an orthonormal basis under $\tau(U^*V)$. Use $p,q,c$ for the coefficients of $T^{2k},T^{2M},T^{k+M}$, respectively, and $p_0=\tau T^{2k}>0$. The three equal values are
$$
 G=\frac{\sum_d p_d q_d}{p_0}
  =\frac{\sum_d c_d^2}{p_0}
  =\frac{\operatorname{Tr}T^{2(k+M)}}{\operatorname{Tr}T^{2k}} .
$$
They follow by Parseval and associativity. They also give the squared Hilbert–Schmidt gain across $M$ Jordan extensions from $T^k$. Log-convexity of the even moments gives $2^{-1/r}B^2\le G^{1/M}\le B^2$. Indeed consecutive moment ratios increase and $\tau T^{2k}\ge B^{2k}/D$.

**Uniform bound.** For every signing and dimension in this domain,
$$
 B < 1.64847,\qquad G^{1/M}<2.7174533409 .
$$
The bound on the amplitude improves the previous asymptotic $(1-10^{-10})\sqrt e$ in [the square-return study](../../../../../../../../../../../../Bound.md). The improvement is small. The entropy estimate below, valid also for nonuniform responses, is the more useful conclusion. The independent product construction gives $p_r=(1-1/r)^{(r-1)/2}\to e^{-1/2}$. This leaves a large gap. Via the earlier even-to-odd and edge-law reductions, the limsup for the optimized scaled amplitude is at most $1.64847$.

## 2. A bound on the entire edge response distribution

Take a unit state $\psi$ and the real Hilbert space underlying its complex space. The two unit-vector lists $Y_i\psi$ and $-\mathrm iQ_j\psi$ have cross inner products $C_{ij}$. These are zero off the incidence graph by commutation and are $\langle P_{ij}\rangle$ on it. This holds also for a purification. Set $\epsilon_{ij}=\operatorname{sgn} C_{ij}$ with either choice on zeros. This test signing may differ from $\sigma$. On uniform edges let
$$
 u_{ij}=\sqrt r\,|C_{ij}|,\quad \mu=\mathbb E u,\quad w=u/\mu,\quad
 D_w=\mathbb E(w\ln w).
$$
Skip $\mu=0$, which already satisfies the bound. Let $g_i,h_j$ be the incident means of $u$ at the sites and centers. Write $V=(\mathbb E_i g_i^2+\mathbb E_j h_j^2)/2$.

**Rotation identity.** Initialize the center slots with the second list and site slots with zero. Sweep each of the $r$ direction matchings exactly once, rotating every matched pair with positive cosine and signed sine of sign $\epsilon_{ij}$, positive toward the site for a positive sign. Set the magnitude of its tangent to $t_{ij}$. Project each final site vector onto its corresponding first-list vector. Only incident sources contribute. Since each direction occurs once, a path from an incident source to a site must switch exactly once. Thus its coefficient in the projection, multiplying $|C_{ij}|$, is
$$
 \frac{t_{ij}}{\sqrt{1+t_{ij}^2}}
 \prod_{e'\text{ earlier at }j}(1+t_{e'}^2)^{-1/2}
 \prod_{e'\text{ later at }i}(1+t_{e'}^2)^{-1/2}.
$$
Sum of squares of these site projections is at most $M$ by orthogonality. Their mean is at most one. At constant sine $1/\sqrt r$ the projections are $p_r g_i$. Transpose the construction to get $p_r h_j$ as well. Therefore $V\le p_r^{-2}\le e$.

**Adaptive tangents.** Take $t_e^2=w_e/r$ and average over all matching orders. For each edge $e=(i,j)$ define
$$
 c_e=\frac{1}{2r}\left(\sum_{f\ni i} w_f+\sum_{f\ni j}w_f\right).
$$
The central cosine always appears once and every other incident cosine appears with probability one half. Jensen on the log of the cosine product and $\ln(1+x)\le x$ bound its average below by $e^{-c_e/2}$. Recalling the factor $r$ between edge and site averages gives
$$
 1\ge\mathbb E_e w_e\,[\mu\sqrt{w_e}\, e^{-c_e/2}].
$$
Jensen for log under the probability with density $w$ now gives the **response entropy inequality**
$$
 \boxed{2\ln\mu+D_w\le\mathbb E w_e c_e=V/\mu^2\le e/\mu^2.}
$$
Zero-weight edges can be omitted or assigned bracket $\mu e^{-c_e/2}$ there. The identity in the middle follows by summing first over each vertex. The estimate quantifies a restriction on the entire distribution. It uses actual signed responses in one state before taking absolute values.

There is a further refinement. With $a_e=(g_i+h_j)/(2\mu)$ choose $t_e^2=w_e/(ra_e)$ when $w_e>0$ and zero otherwise. The weighted mean cost is then exactly one by interchanging the edge sums. Consequently
$$
 \boxed{\mathbb E w\ln(w/a)\le 1-2\ln\mu.}
$$
Here $a$ is a probability density as well. Both estimates are finite. The second is useful where the endpoint means vary substantially. Only the first is needed below.

## 3. A witness for the opposing entropy cost

Let $S$ be the symmetric signed adjacency of the cube on $2M$ vertices with edge entries $\epsilon_{ij}/\sqrt r$. Write $m_j=(2M)^{-1}\operatorname{Tr} S^j$. Let $f$ be the fraction of negative squares from a uniform base point and two independent directions, with equal directions positive. For $d=1/r$,
$$
 m_2=1,\quad m_4=3-2d-2f,\quad
 m_6\ge15-30d+16d^2-30f,\quad m_{12}\le10395 .
$$
For four steps count the $3r^2-2r$ even returns and the alternating square loss. The unsigned six-step count is $15r^3-30r^2+16r$. Pair equal directions. Slide the first closing pair together, charge each crossing by twice the indicator of a negative square, and repeat. A starting point translated by any fixed partial word is still uniform conditional on the direction assignment. Summing the charge over all paired assignments overcounts losses and counts 15 crossings across the 15 pairings. This gives $30f$. At length 12, pairing gives the upper count $11!!\,r^6$ even with repeated directions.

Use the odd contraction $F(x)=\operatorname{erf}(3x/2)$ and let
$$
 y_{ij}=\sqrt r\,\epsilon_{ij} F(S)_{ij},\qquad m=\mathbb E y.
$$
We need four estimates.
1. $\mathbb E y^2\le1$ by the Frobenius budget of the contraction, and hence $m\le1$.
2. $|y_e|\le1.7$. Indeed
$$
 F(x)=\frac{2}{\pi}\int_0^\infty e^{-t^2/9}\frac{\sin(tx)}t\,dt.
$$
Differentiate and integrate the Gaussian cosine transform, or derive that transform by integration by parts and its value at zero. The integral gives an operator Lipschitz bound $3/\sqrt\pi$ by integrating the derivative of $e^{it(1-s)U}e^{itsV}$ over $0\le s\le1$. Removing the matching in the edge direction changes operator norm by $1/\sqrt r$ and makes this entry vanish by disconnection.
3. $\mathbb E w y\le1/\mu$. The site-center block of $F(S)$ is a contraction, so its pairing with the cross Gram $C$ is at most $M$ by Cauchy–Schwarz on the two lists of vectors. Off the edges $C$ is zero.
4. $m=(2M)^{-1}\operatorname{Tr} SF(S)\ge0.6349$. For every real $x$,
$$
 xF(x)\ge 1.043x^2-0.198x^4+0.0132x^6-0.00000116x^{12}.
$$
The [rational verifier](scalar.py) proves the scalar comparison. For $0<x\le2$ divide by $x^2$ and lower bound $F(x)/x$ by the integrated degree-39 Taylor polynomial of $e^{-u}$ in $u$, multiplied by $1.692<3/\sqrt\pi$. Taylor's remainder is positive. If that lower polynomial is negative, positivity of $F(x)$ still gives this bound. For $x\ge2$, $F(x)\ge F(2)>0.999$ by the Gaussian tail bound $e^{-9}/(3\sqrt\pi)$. Compare polynomials through 6, then the negative leading monomial dominates even the two positive ones. Each bounded interval is checked by substituting $x=(a+bt)/(1+t)$ and clearing denominators, with nonnegative integer or rational coefficients. Applying the four moment estimates cancels both the linear $d$ and $f$ terms and gives $m\ge0.6349418$.

Put $z=0.044(m-y)$. Then $|z|<0.12$ and $e^z\le1+z+0.53 z^2$ by the exponential series. Young's inequality $wz-(e^z-1)+(w-1)\le w\ln w$ gives
$$
 D_w\ge 0.044(m-1/\mu)-0.53(0.044)^2(1-m^2).
$$
For $\mu\ge1.64847$ this exceeds $0.000628$. Yet §2 and $\ln x\le x-1$ imply
$$
 D_w\le 2(e/\mu^2-1)\le0.000610.
$$
Contradiction. This applies to every common state and in particular to an extremal eigenvector, proving §1. The [scalar receipt](scalar.txt) and Lean finite implication use only outward numerical bounds.

**Direct link to the requested power.** There is no need to change the signing of $T$ or optimize over a new spectral state. For the trace-one density proportional to $|T|^{2(k+M)-1}$, purify and insert $\operatorname{sgn}T$ on the bra. To implement this with a single positive density, use the normalized positive-sector power instead. Global Z negates $T$ and every $P_e$, so the two prescriptions agree on every edge. Its signed energy is
$$
 \frac{\operatorname{Tr}|T|^{2(k+M)}}{\operatorname{Tr}|T|^{2(k+M)-1}}
 \ge G^{1/(2M)}
$$
by monotonicity of consecutive absolute-moment ratios. Its absolute mean $\mu$ therefore bounds the root of the matched alignment. This controls the energy scale without estimating a cancellation fraction separately.

## 4. Re-pairing removes the last signed sum at leading order

Let $\mathcal R$ be the retained differences
$$
 |a|+|b|>0.0038M,\qquad
 \min(|a|,|b|)>0.18 M/(r\ln r).
$$
Assume $B\ge e^{-1/2}$, which holds for maximizing signings. Write $P=\sum p_d q_d=\sum c_d^2$. Then the following estimates hold **simultaneously**:
$$
 \boxed{
 \frac{\sum_{\mathcal R} p_d q_d}{P}
 =\frac{\sum_{\mathcal R} c_d^2}{P}+O(e^{-0.003M/r})
 =1+O(e^{-0.003M/r}).}
$$
There is no claim of agreement term by term. The total difference of the two retained sums is exactly the opposite of their difference on the excluded set. The first sum can have negative entries, whereas the replacement is positive. This is a change of the cut in one return of length $2(k+M)$.

Here are details verifying uniformity in the choice of cut. Put $H=T/B$, $m_s'=\operatorname{Tr} H^{2s}$ and $l+n=k+M$, $l,n\ge M$. The normalized Fourier coefficients of
$$
 f_{l,n}(g)=\frac{\operatorname{Tr}(U_g H^{2l}U_g^* H^{2n})}{m_{k+M}'},
 \qquad U_g=Z^uY^{Av},\quad g=(u,v)
$$
are the products of coefficients at that cut divided by $P$ since the conjugation character is $(-1)^{u\cdot a+v\cdot b}$. The function is nonnegative. The two cases needed are $(k,M)$ and $l=n=(k+M)/2$. The average is $m_l'm_n'/(D m_{k+M}')$, at most $m_k'm_M'/(D m_{k+M}')$ by log-convexity. [The inherited pressure bound](../../../Proof.md) and [its application to the full average](../Proof.md) make this at most $2\exp[-(0.02839-o(1))M]$. This bounds every individual coefficient in modulus. The count for small total masks is at most $\exp(2Mh(0.0019))$ with $2h(0.0019)<0.0277$ in nats.

For a one-side average write $x_i$ for the squared eigenvalues of $H$ and $q_{ij}$ for the average of $|(U_g)_{ij}|^2$ in that basis. This matrix is symmetric. For $s=\lfloor M/(2er)\rfloor$ the previous diagonal word count bounds $\sum_j q_{ij}x_j^s\le(2s-1)!!(r/(MB^2))^s$. Reserving $s$ powers on **both** sides gives
$$
 \frac{\sum_{ij}q_{ij}x_i^l x_j^n}{m_{k+M}'}
 \le (2s-1)!!(r/(MB^2))^s D^{s/(k+M)}.
$$
Indeed symmetrize the exponents $l-s,n-s$, then apply the row bound and moment log-convexity as in [the previous proof](../Proof.md). This estimate is independent of the cut. Counting the small masks on just that side costs $\exp((0.18+o(1))M/r)$ against a saving of $(1/(2e)+o(1))M/r$ in the exponent. It controls the signed sum grouped by that side. All double exclusions lie in the absolutely bounded small-total set for large $r$. Inclusion-exclusion proves the displayed estimate.

In particular, uniformly over cuts, the retained sum divided by $p_0$ has $M$-th root at most $2.7174533409+o(1)$. No estimate here forces $1/e$. The new opportunity is that any necessary obstruction can now be imposed on a probability distribution, without assuming positivity for the original signed products.

## 5. A necessary spread condition on the retained sum of squares

Set $S_0=M(\ln r)^\gamma/r$, $0<\gamma<1/10$. Suppose on a subsequence $B\ge e^{-1/2}+\delta$ for fixed $\delta>0$. Define $\pi(d)=c_d^2/P$. For any compatible list of $M-o(M)$ site Z and center $Y^{A_j}$ signs, write $d|_L$ for the corresponding restriction of the endpoint mask. Let $\mathcal A$ be **any** family of at most $\exp(C S_0\ln r)$ such restricted masks. Then, for every fixed $C,D_0>0$, eventually
$$
 \boxed{\Pr_{\pi}\{d|_L\in\mathcal A\}\le e^{-D_0 S_0}.}
$$
This permits the most probable differences, with no prior knowledge of them. It also holds after conditioning on $\mathcal R$, by §4 with a little exponent slack.

To prove it, diagonalize the list in an orthonormal basis $v_j$ with outcome strings $z_j$. A Pauli $R_d$ maps each string to its translate by $d|_L$. Distinct translations occupy disjoint matrix entries. Parseval therefore gives the probability as
$$
 \frac{\sum_j\|Q_{z_j+\mathcal A} T^{k+M} v_j\|^2}
 {\sum_j\|T^{k+M}v_j\|^2}.
$$
This is a column-dependent observation. It does not require replacing the two halves of a purified power by independent copies.

Let $P_*$ project onto $|T|\ge b=e^{-1/2}+\delta/2$. By the [scattered-set compression argument](../../../../../../../../Proof.md), $\|Q_F P_*\|\le e^{-A_0 S_0}$ for **every** fixed $A_0$ and every allowed outcome set $F$. Explicitly, enlarge $F$ by a Hamming radius $h=\lceil K S_0\rceil$. Its log size is still $O_K(S_0\ln r)$. Each term flips at most one list bit, hence $\|T^hQ_F\|\le(e^{-1/2}+o(1))^h$ by compression on the enlarged set. Divide by $b^h$ and choose $K$ large. This works simultaneously for all column-dependent translates. Split each column at $P_*$ and use the triangle inequality on the Hilbert–Schmidt direct sum. The low part has relative norm at most $\sqrt D (b/B)^{k+M}$, which is exponentially small in $Mr$. This proves the claim.

Thus a persistent advantage requires both single-side differences to exceed $C S_0$ with overwhelming probability for every fixed $C$. This is stronger than the previous unconditional single-side cutoff by a factor of order $(\ln r)^{1+\gamma}$, at the cost of the excess hypothesis. The spread statement holds for the balanced sum. Transferring signed individual bins to that measure would require a new argument.

## 6. What the Gram method cannot do

The entropy bound still uses a relaxation. Give the two lists orthonormal vectors in the first list and let the second list consist of the signed averages of the incident first vectors with denominator $\sqrt r$. The cross inner products are exactly $\epsilon_{ij}/\sqrt r$ on edges and zero elsewhere. Thus $\mu=1$ and $D_w=0$ at every dimension in the relaxed problem. This exceeds the target $e^{-1/2}$. Any upper bound going below one must use more than cross-Gram support and unit lengths. No physical realization of this control is claimed.

## 7. Proof boundary

[Probe.lean](Probe.lean) verifies the finite entropy comparison, weighted log sweep, variance, moment-to-witness arithmetic, ceiling contradiction, full conditional finite implication, sum re-pairing arithmetic, nonnegative-column aggregation, moment comparison, cancellation and recovery. It assumes the finite budgets where indicated. The matrix, Pauli, combinatorial, integration, entropy-localization and asymptotic arguments above are written proofs. [scalar.py](scalar.py) verifies the analytic minorant after the elementary Taylor and tail reductions. The proof uses no numerical diagonalization to decide the new ceiling.
