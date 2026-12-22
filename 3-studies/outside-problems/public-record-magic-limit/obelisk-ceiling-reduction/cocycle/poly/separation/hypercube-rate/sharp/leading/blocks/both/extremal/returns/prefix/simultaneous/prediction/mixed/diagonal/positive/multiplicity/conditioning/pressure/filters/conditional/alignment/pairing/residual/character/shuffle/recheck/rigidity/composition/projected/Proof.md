# Physical star constraints for the full middle-layer trace

All logs are natural. Take odd $r\ge5$ unless stated otherwise, $M=2^{r-1}$, $N=Mr$, $k=N/2$, $a=\sqrt r/N$, $d=2^M$, $C=\binom Nk$. On one parity component of the cube use all $N$ incidences. At $e=(i,j)$ take $P_e=-\mathrm iY_i Q_j$, where $Q_j$ is the product of the $Z$ on the neighbors of center $j$. The $P_e$ are Hermitian involutions. Define
$$
 T_\sigma=a\sum_e\sigma_eP_e,\quad b_\sigma=\|T_\sigma\|,\quad B=\max_\sigma b_\sigma,
 \quad \tau=d^{-1}\operatorname{Tr}.
$$
Use the [signed inclusion matrix](../../../../Proof.md) $D_k$ with a minus for each higher occupied conflicting letter. Write
$$
 Z_h=\operatorname{Tr}(D_k^*D_k)^h,\quad
 \mathcal Z_h=(4a^2)^h Z_h,\qquad Y_h=\sum_\sigma\tau(T_\sigma^{2h}).
$$
Both sums are **unnormalized** over the combinatorial objects. Only physical traces use $\tau$. A word counted by $Z_h$ has length $2h$. Put $p=h/N$. The desired ceiling at $p=\lceil\log r\rceil$ is $\log \mathcal Z_h\le-h+o(h)$.

## 1. Transfer of all high singular values, including multiplicities

On all subsets let $R$ be the weighted raising operator with blocks $aD_j$ and $H=R+R^*$. The [previous argument](../../../../Proof.md) gives
$$
 \|H\|=B,\qquad \|R^*R-RR^*\|\le\epsilon=(1+2(r-1)(r-2))/M .
$$
Indeed the diagonal commutator is bounded by $a^2 N$. Each row sees at most $N\Delta/2$ conflicting exchanges of size $2a^2$, with conflict degree $\Delta=2(r-1)(r-2)$. For the spectral identification take $U_S$ to be the physical product over $S$ in decreasing order. For the inclusion sign $d_e(S)$ we have $P_e U_S=d_e(S)U_{S\triangle e}$. Block conjugation by $U_S$ therefore identifies $I_d\otimes H$ with $a\sum_e P_e\otimes X_e$. Fourier transformation on the auxiliary bits splits this as $\bigoplus_\sigma T_\sigma$. In particular every full trace multiplicity is exact.

**Upper comparison.** Let $L\ge2$ be an integer and $\eta=4/L+2L\sqrt\epsilon$. Pad the list $x$ of singular values of $2aD_k$ with zeros to length $2^N$, sorted decreasingly. Let $y$ be the sorted list of absolute eigenvalues of $H$. Then
$$
 \boxed{x_j\le y_j+\eta\quad\text{for every }j.} \tag{1}
$$
The point is to transport an entire subspace with one linear map. A ladder normalized separately for each vector would not justify this statement.

Write $A=|R|$, $R=VA$ with the polar partial isometry zero on the kernel. The operator $V$ raises degree by one. We have $|R^*|=VAV^*$, $V^*|R^*|V=A$. From $RR^*\le R^*R+\epsilon I$ it follows that $|R^*|\le A+\sqrt\epsilon I$. For example, square-root monotonicity follows by integrating $X(X+tI)^{-1}=I-t(X+tI)^{-1}$ with weight $1/(\pi\sqrt t)$ using order reversal under inversion. The last scalar shift bound uses spectral calculus. Hence
$$
 V^*AV\ge A-\sqrt\epsilon I.
$$
On any unit $v$ from the spectral subspace of $A$ in layer $k$ for values at least $s$, we get $x_i'=\langle V^iv,AV^iv\rangle\ge s-i\sqrt\epsilon$. Here $s\le B<2$ by [the four-face theorem](../../../Proof.md). Set $Wv=\sum_{i=0}^{L-1}V^iv$. Orthogonality of degrees makes this linear map injective since the first component is $v$, and $\|Wv\|^2\le L$. Also
$$
 \langle Wv,HWv\rangle=2\sum_{i=0}^{L-2}x_i'\ge L(2s-\eta).
$$
This remains true when some powers vanish. For $2s>\eta$ the min–max principle now gives at least the original subspace dimension of positive eigenvalues above or at $2s-\eta$. Otherwise (1) is automatic. One may take $L=\max(2,\lceil\epsilon^{-1/4}\rceil)$, giving $\eta=O(\epsilon^{1/4})$. The older single-vector estimate has a better error exponent for the largest value. Here we need the rank statement.

**Lower comparison.** For each signing take the normalized character on $k$-sets, $u_\sigma(S)=C^{-1/2}\prod_{e\in S}\sigma_e$. These vectors form a tight frame with $\sum_\sigma u_\sigma u_\sigma^*=(2^N/C)I$. Conjugate the raising block as above and pair its square with $v\otimes u_\sigma$ for every unit eigenvector $v$ of $T_\sigma$ with eigenvalue $\lambda$. Each diagonal letter contributes with frequency $(N-k)/N$. Each ordered unequal pair contributes with frequency $k(N-k)/(N(N-1))$. The expectation of four times the squared block is exactly
$$
 4\left[(N-k)a^2+\frac{k(N-k)}{N(N-1)}(\lambda^2-Na^2)\right]
 = \frac{N\lambda^2+N(N-2)a^2}{N-1}\ge\lambda^2.
$$
Apply scalar Jensen to the spectral probabilities of this positive matrix **before** summing over the frame. Although the eigenbasis depends on $\sigma$, the sum over it is the identity. Together with (1) this proves, for every integer $h\ge1$,
$$
 \boxed{\frac C{2^N}\sum_\sigma\tau\left(\frac{NT_\sigma^2+N(N-2)a^2 I}{N-1}\right)^h
 \le\mathcal Z_h\le\sum_\sigma\tau(|T_\sigma|+\eta I)^{2h}.} \tag{2}
$$

For $1\le p\le O(\log r)$ this implies $\log\mathcal Z_h=\log Y_h+o(M)$. In detail $C/2^N\ge1/(N+1)$, and Minkowski bounds the upper root by $Y_h^{1/(2h)}+\eta 2^{N/(2h)}$. Keeping one optimizing eigenvalue gives $Y_h^{1/(2h)}\ge B2^{-M/(2h)}$, while $B\ge e^{-1/2}$ by the product witness. Thus the upper logarithmic error is $O(h\eta)=o(M)$. A top norm comparison alone would leave a possible error of order $N$.

## 2. Anticommuting arms give a uniform-sign bound

Choose one direction 0. Its edges form a perfect matching. Split the other $r-1$ directions into disjoint equal sets $I,J$. At each matched edge $(i,j)$ take the $I$ arms incident at $i$ and the $J$ arms incident at $j$, together with the matched edge itself. These $M$ blocks partition the letters. Each family commutes internally, the matched edge commutes with both, and every arm of one family anticommutes with every arm of the other. Indeed one crossed pair is the matched edge and the other is at distance three. Using the same direction twice gives distance one instead and destroys this last conclusion.

Let $A,B'$ be the signed sums of the two families within a block and $P$ the central involution. Then $(A+B')^2=A^2+B'^2$. Average over independent fair signs. The odd powers of $A+B'$ vanish. In the even powers only words with even counts of each letter survive. Since each family is internally commuting, expanding $(A^2+B'^2)^j$ gives exactly $\mathbb E(X^2+Y^2)^j I$, where $X,Y$ are independent sums of $(r-1)/2$ fair signs. Thus the expected block exponential at scale $t/\sqrt r$ is a scalar identity with coefficient
$$
 F_r(t)=\cosh(t/\sqrt r)\,\mathbb E\cosh\big(t\sqrt{(X^2+Y^2)/r}\big).
$$
The blocks themselves need not commute. Condition on all but the last block, apply $\operatorname{Tr}e^{U+V}\le\operatorname{Tr}(e^Ue^V)$ for Hermitian matrices, then integrate the last block and iterate. For completeness the trace inequality follows by applying $\operatorname{Tr}(CD)^{2j}\le\operatorname{Tr}(C^2D^2)^j$ to positive definite $C,D$. Indeed in a Schur basis of $CD$, each absolute eigenvalue to power $2j$ is at most the corresponding diagonal entry of $((CD)^*CD)^j$ by Cauchy–Schwarz and Jensen. Sum and cycle the trace. Take $C=e^{U/2^m},D=e^{V/2^m}$ and iterate the dyadic comparison, using $(I+(U+V)/2^m+O(4^{-m}))^{2^m}\to e^{U+V}$.

It follows that $\mathbb E_\sigma\tau e^{tMT_\sigma}\le F_r(t)^M$. Conjugation by the product of site $Z$ operators reverses the sign of $T_\sigma$, so $b_\sigma$ is its top eigenvalue. With $\mu=\mathbb E_\sigma b_\sigma$ we obtain
$$
 \mu\le\frac{\log 2+\log F_r(t)}{t}.
$$
Each even Rademacher moment is bounded by its equal-variance Gaussian counterpart by expansion with nonnegative even terms. A two-dimensional Gaussian of coordinate variance $1/2$ has squared radius of mean one and moments $j!$ by polar integration. Hence for $t>0$
$$
 F_r(t)\le e^{t^2/(2r)}\Phi(t),\quad
 \Phi(t)=\sum_{j\ge0}\frac{j!t^{2j}}{(2j)!},\qquad
 \boxed{\mu\le c_r=1.11228+0.7/r.} \tag{3}
$$
For the last inequality put $t=7/5$. At $j\ge10$ successive terms have ratio $t^2/[2(2j+1)]\le1/20$. [Lean](Probe.lean) checks twice the sum through $j=9$ plus twice the geometric tail bound against the degree-13 lower Taylor sum for $\exp(1.11228t)$. Treating every letter separately gives only $\sqrt{2\log2}$ by the same argument.

## 3. A physical constraint on the sign distribution

Uniform signs are independent. Under any other law $\nu$ on signings put $D_\nu=N\log 2-H(\nu)$. For each signing choose one top unit vector $v_\sigma$ and define $g_e=a\langle v_\sigma,P_e v_\sigma\rangle$. The [weighted rotation argument](../../../Proof.md) gives
$$
 \sum_e g_e^2\le a^2 eM=e/N.
$$
This is the common-state step. The real cross Gram of $Y_i v_\sigma,-iQ_jv_\sigma$ vanishes off incidences. For clarity, let $C_{ij}$ be its entries and $L_0=\sum C_{ij}^2>0$. Set $w=C^2/L_0$ entrywise with row and column masses $p_i,s_j$. Rotate along the matchings in a random order with tangent $t_{ij}=\sqrt{2w_{ij}/(p_i+s_j)}$ on the support and zero elsewhere, choosing the sign to align the edge. Test the center list weighted by $\sqrt{s_j}$ against the site list weighted by $\sqrt{p_i}$. Only one-switch paths contribute since each direction occurs once. Each endpoint cosine other than the switch cosine occurs with probability one half. Jensen and $\log(1+x)\le x$ give
$$
 1\ge\sum w_{ij}\sqrt{L_0 h_{ij}}\exp(-c_{ij}/2),\quad
 h_{ij}=2p_i s_j/(p_i+s_j),\quad
 c_{ij}=\tfrac12(\sum_l t_{il}^2+\sum_u t_{uj}^2).
$$
Sum over the support. Direct summation gives $\sum wc=1$ and $\sum w/h\le M$. Taking the weighted logarithm yields $L_0\le eM$. The zero case is immediate.

Couple $\sigma\sim\nu$ to a uniform signing $\xi$ in a fixed coordinate order. If the current conditional bias of $\sigma_e$ is $u$, flip its majority value with probability $|u|/(1+|u|)$ using fresh randomness, leaving the minority value unchanged. The output is conditionally fair given the joint past. Given all of $\sigma$, denote the mismatch probability by $q_e$. Then $\mathbb E\sum q_e^2\le D_\nu$ by the chain rule, since $u^2/(2(1+|u|))\le\log 2-H_2((1+u)/2)$ using binary entropy in nats. Testing $T_\xi$ on the same $v_\sigma$ gives
$$
 \mathbb E_\nu b_\sigma-\mu\le2\sqrt{eD_\nu/N}.
$$
Conditioning uniform signs on a superlevel event proves
$$
 \Pr(b_\sigma\ge x)\le\exp[-N I_r(x)],\qquad
 I_r(x)=\frac{(x-c_r)_+^2}{4e}.\tag{4}
$$
One may replace $c_r$ by the actual mean $\mu$ in (4). The argument supplies no lower bound on the size of a high-norm set.

## 4. Consequences at and below the requested length

Let $K=1.60576$ from the [four-face bound](../../../Proof.md). For $1\le p=h/N\le O(\log r)$, (2)–(4) yield
$$
 \boxed{\log\mathcal Z_h\le 2h\log B+N[\log2-I_r(B)]+o(M).} \tag{5}
$$
Indeed $2p\log x-I_r(x)$ is increasing on $0<x\le K$, since $x(x-c_r)_+\le K^2<4ep$. Split $[0,B]$ into $h$ equal intervals, apply the tail bound at the left endpoint and take the power at the right. The rate changes by at most $O(1/h)$ from moving the tail cost to the right endpoint. Thus $\log Y_h\le 2h\log B+N[\log2-I_r(B)]+O(\log h)$. Apply the transfer. By the same monotonicity $B$ can be replaced by $K$. As $(K-1.11228)^2/(4e)>0.02239$, for $h=N\lceil\log r\rceil$ and all sufficiently large odd $r$,
$$
 \boxed{Z_h\le\left(\frac{K^2N^2}{4r}\right)^h 2^N\exp(-0.02239N).}
$$
The strict surplus in the numerical coefficient absorbs both the $O(1/r)$ shift of $c_r$ and the $o(M)$ error. This is a saving over the earlier dimension-times-ceiling estimate. Dividing its logarithm by $h$ shows exactly why it leaves the leading constant unchanged.

**Typical versus extremal.** When $M\ll h\ll N$, $(\mathcal Z_h/C)^{1/(2h)}=\mu+o(1)\le1.11228+o(1)$. For the lower bound in (2) keep one eigenvalue per signing, paying $2^{-M/(2h)}$, and apply Jensen. For the upper bound, (4) with $\mu$ gives $\|(b_\sigma-\mu)_+\|_{2h}\le(4e/N)^{1/2}(h!)^{1/(2h)}$ by integrating the tail. The prefactor $(2^N/C)^{1/(2h)}$ tends to one. For $h/N\to\infty$ both the normalized and raw roots instead equal $B+o(1)$ by (2), retaining a single maximizing eigenvalue for the lower bound. These are additive estimates, with no assumption that $\mu$ has a limit.

## 5. A fixed multiplier gives a false positive on the raw trace

For any fixed $0<x<1/2$, take all signings at distance $j=\lfloor xN\rfloor$ from an optimizer. Test each on the same optimizing state. Its mean signed energy under this law is exactly $(1-2j/N)B$ by coordinate symmetry. Even-power convexity gives
$$
 \mathcal Z_h\ge \frac{C}{2^N d}\binom Nj(1-2j/N)^{2h} B^{2h}.
$$
For bounded $p=h/N\le P$, $P\ge1$, this yields
$$
 \liminf\frac1N\log\frac{\mathcal Z_h}{B^{2h}}\ge
 H(x)+2P\log(1-2x)>0
$$
when $x=e^{-10P}$. Here $H(x)=-x\log x-(1-x)\log(1-x)$, $H(x)\ge10Px$, and $\log(1-2x)\ge-4x$. The binomial exponent follows by taking the mode of a binomial law with parameter $j/N$, of mass at least $1/(N+1)$. Therefore the raw root $(4a^2) Z_h^{1/h}$ divided by $B^2$ tends to one **if and only if $h/N\to\infty$**, including oscillating sequences by subsequences. At fixed $p>0$ this root exceeds $B^2$ by a nonvanishing factor, even if $B^2\to1/e$. The extra growth is multiplicity, with no implication of a physical state beating the product value. This differs from the earlier [fixed-histogram loss](../../../../../Proof.md) which goes in the opposite direction.

At $h=N$, choose $x=1/64$ instead. Exponentiating the per-letter lower bound gives
$$
 \liminf \frac{4a^2 Z_N^{1/N}}{B^2}\ge
 64^{1/64}(64/63)^{63/64}(31/32)^2 > 1.017 .
$$
The last strict comparison after raising to power 64 is the integer theorem `unitMultiplier`. Thus a false positive of at least 1.7% relative to the physical squared norm is inevitable at this fixed length.

## 6. The remaining quantitative test

For $h=N\lceil\log r\rceil$ define the positive law on signings $\nu_h(\sigma)=\tau T_\sigma^{2h}/Y_h$. Conditional on $\sigma$ the physical state is $T_\sigma^{2h}/\operatorname{Tr}T_\sigma^{2h}$. For each fixed $0<b<1$, the contribution from $b_\sigma\le bB$ is at most $2^{N+M} b^{2h}$ as a fraction of the total. Hence the law concentrates at the physical optimum in relative energy. In fact, conditioning further on the absolute eigenvalue gives the same bound for eigenvalues below $bB$. Proving $\limsup\mathbb E_{\nu_h}\operatorname{Tr}(T_\sigma^{2h+2})/\operatorname{Tr}(T_\sigma^{2h})\le1/e$ (expectation of the ratio) is equivalent to the conjecture. Formula (4) bounds the initial sign mass, but leaves this tilted ensemble uncontrolled. An $O(N)$ signing penalty is insufficient by itself to pay for a fixed excess in a power of order $N\log r$.
