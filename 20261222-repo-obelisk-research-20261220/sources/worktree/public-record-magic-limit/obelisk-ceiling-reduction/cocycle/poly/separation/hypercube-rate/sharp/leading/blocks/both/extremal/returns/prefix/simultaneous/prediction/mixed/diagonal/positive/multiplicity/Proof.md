# From signed quantum pressure to a classical partition function

All logarithms are natural. Put $M=2^{r-1}$, $D=2^M$ and take odd $r\ge3$. On one component of the cube let $C_{ij}=\sigma_{ij}/\sqrt r$ on site-center edges and zero elsewhere. Use the [prior real gauge](../Proof.md), with $Q_j=\prod_{i\sim j} Z_i$, so that
$$
 K=M\sqrt r\,T,\quad MT=\sum_i X_i W_i,\quad
 W_i=Z_i\sum_j C_{ij}Q_j.
$$
The field $W_i$ is diagonal and independent of bit $i$. Sign choice is arbitrary. Write $B=\|T\|$, $L=\|C\|_{2\to2}$, $Z_k=\operatorname{Tr}(T/B)^{2k}$ and $\rho_k=(T/B)^{2k}/Z_k$.

## 1. Keeping the signs in the pressure bound

For every real $\beta$ and independent uniform sign vectors $x,y$ of length $M$,
$$
 \boxed{D^{-1}\operatorname{Tr}e^{\beta MT}\le
 \mathbb E_{x,y} e^{\beta x^t C y}.}
$$
Replacing every matrix element by its absolute value in a path sum would lose the dependence on the signing. Here the right side keeps it.

Take any full-rank density $\rho$, write $p$ for its computational distribution and $H(p)$ for its Shannon entropy. For site $i$ dephase all other sites. The resulting state is a direct sum of conditional qubits $\tau_{i,z}$ of weights $p_{-i}(z)$, with $z$ the other bits. Let $u_{i,z}=\operatorname{Tr} X_i\tau_{i,z}$ and
$$
 c_i=\sum_z p_{-i}(z)[S(\Delta_i\tau_{i,z})-S(\tau_{i,z})]
$$
where $\Delta_i$ dephases site $i$ in Z and $S$ is von Neumann entropy. Then
$$
 \sum_i c_i\le H(p)-S(\rho).
$$
Indeed the entropy increment upon dephasing $i$ on any intermediate state $\omega$ equals $D_{\rm rel}(\omega\Vert\Delta_i\omega)$ by the block trace identity. Further dephasing on other bits decreases this divergence by joint convexity, since it averages simultaneous unitary conjugations commuting with $\Delta_i$. Compare each increment along one sequential dephasing with its fully conditioned version and telescope. The [preceding proof, §4](../Proof.md#4-how-many-near-top-levels-are-forced) includes the convexity argument.

For a conditional qubit, measuring X also contracts this divergence by the same averaging argument, and sends its Z diagonal to the uniform X distribution. Thus the conditional cost dominates the binary relative entropy $I(u)$ of bias $u$ relative to fair signs. For any real $w$,
$$
 wu\le I(u)+\ln\cosh w.
$$
This follows by comparing that binary law with probabilities $e^{\pm w}/(2\cosh w)$. Use $w=\beta W_i(z)$ and sum. Since the Hamiltonian only flips bit $i$ in row $i$, all those conditional expectations are exact. With $f(z)=\sum_i\ln\cosh(\beta W_i(z))$ for full strings,
$$
 \beta M\operatorname{Tr}(T\rho)+S(\rho)
 \le H(p)+\mathbb E_p f\le\ln\sum_z e^{f(z)} .
$$
The last step compares $p$ with the exponential tilt. Lean checks this scalar passage in `logSum`, `tilted` and `pressure`. Choose $\rho=e^{\beta MT}/\operatorname{Tr}e^{\beta MT}$ to attain log quantum partition function on the left. Under the uniform law the signs $Q_j$ are independent, since binary incidence has Gram matrix identity mod two. The site sign disappears by evenness of cosh. Expanding the product of coshes as an independent average over $x$ proves the claim.

## 2. All signings at the long power

For $0\le \beta MB\le 2k$ and $k\ge1$,
$$
 Z_k\le 2e^{-\beta MB}\operatorname{Tr} e^{\beta MT}.
$$
Conjugation by global Z pairs the spectrum. For a positive normalized eigenvalue $u\le1$, $2k\ln u\le\beta MB(u-1)$. Apply this to the positive half of the spectrum (`oneLevel`, `tracePower`).

For $\beta L<1$ and $\beta\ge0$, write $s_j$ for singular values of $C$. Then
$$
 \ln Z_k\le (M+1)\ln2-\beta MB-\tfrac12\sum_j\ln(1-\beta^2s_j^2).
$$
Indeed $\cosh w\le e^{w^2/2}$ by the series. Average $x$ first to bound the classical expectation by $\mathbb E_y\exp(\beta^2\|Cy\|^2/2)$. This is $\mathbb E_{g,y}\exp(\beta g^tCy)$ for standard real Gaussian $g$ by completing squares. Average $y$ and apply the same cosh bound. Rotating $g$ and integrating the Gaussian factors gives the determinant.

Now $L\le\sqrt r$ by the row and column sums, $\sum s_j^2=M$ and $\sum s_j^4\le3M$. For the last assertion expand $\|CC^t\|_F^2$. Each row has diagonal one and $\binom r2$ possible off-diagonal overlaps of magnitude at most $2/r$. Take $\beta=\sqrt{(1-1/r)/r}$. For $0\le x\le1-1/r$ the series gives $-\ln(1-x)\le x+(x/(1-1/r))^2\ln r$. Since $B\le\sqrt r$ by triangle inequality, the power condition holds at $k=Mr$. This proves
$$
 \boxed{\frac{\ln Z_{Mr}}M\le \ln2+\frac{\ln2}M
 -B\sqrt{(1-1/r)/r}+\frac1{2r}+\frac{3\ln r}{2r^2}.}
$$
In particular maximizing signs save at least $(e^{-1/2}-o(1))M/\sqrt r$ nats against the dimension bound using the inherited product witness $B\ge(1-1/r)^{(r-1)/2}$. This also bounds the number of levels of relative magnitude at least $1-\epsilon$ by $Z_{Mr}(1-\epsilon)^{-2Mr}$ for $0\le\epsilon<1$.

For bounded $L$ a simpler estimate $\|Cy\|^2\le ML^2$ and $\beta=B/L^2$ save $MB^2/(2L^2)$ nats up to $\ln 2$. Indeed $L\ge1$ and $B^2\le r$. This estimate applies for instance to orthogonal signed incidence. Neither estimate reaches the [necessary Bell scale](../Proof.md#3-a-necessary-condition-at-the-actual-power).

## 3. Why this particular comparison cannot close the problem

For flat signs $x=y=\mathbf 1$ alone contributes $2^{-2M}e^{\beta M\sqrt r}$ to the classical expectation, which is also at least one by Jensen. The best possible saving per site in the direct Chernoff bound of §2 using the **exact** classical function is at most
$$
 \sup_{\beta\ge0}\left[\beta B-\max(0,\beta\sqrt r-2\ln2)\right]
 = 2(\ln2) B/\sqrt r .
$$
Here $B\le\sqrt r$ and the inherited sweep gives $B=O(1)$. The loss in rate already occurs at the quantum-to-classical step. Optimizing the determinant cannot fix it. Flat optimality in growing dimension is unknown.

There is also an exact place to recover the discarded information. For the Gibbs state used in §1 let $q=e^f/\sum e^f$. Then the log classical partition function (including $D$) minus the quantum one is exactly
$$
 D_{\rm rel}(p\Vert q)+H(p)-S(\rho)-\sum_i c_i+
 \sum_{i,z}p_{-i}(z)
 \left[S(\Delta_i\tau_{i,z})-S(\tau_{i,z})+\ln\cosh w-wu_{i,z}\right].
$$
Each of the three groups is nonnegative. The displayed identity follows by subtracting the equalities preceding each inequality. A useful target is the entropy lost by replacing one sequential dephasing with all fully conditioned qubits. This is a concrete quantity for the **signed Gibbs state**, not assumed small or large here.

**Sharp leading obstruction.** One can remove the factor $2\ln2$. Take independent signs with common bias $a=\sqrt{B/\sqrt r}$ in both arrays. Their mean bilinear form on flat incidence is exactly $MB$, and their entropy cost against the fair product distribution is $2M I(a)$. The exponential variational inequality gives
$$
 \beta B-M^{-1}\ln \mathbb E_{x,y}e^{\beta x^t C y}
 \le 2I(a)= B/\sqrt r+O(1/r)
$$
uniformly in the tilt. The expansion follows from $I(a)=((1+a)\ln(1+a)+(1-a)\ln(1-a))/2=a^2/2+O(a^4)$. Together with §2 this pins the optimized saving **of this comparison** to $B/\sqrt r+O(1/r)$ per site. It gives no matching lower bound on quantum multiplicity.

## 4. The classical optimizer cannot be lifted at comparable entropy

The obstruction in §3 uses independent center signs. Here is a separate quantum estimate that rules out that diagonal mechanism. It uses all the local probability ratios, including those for rare strings.

Let $p$ be the Z diagonal of any state. For each site $i$, write $z^i$ for flipping it and define
$$
 A_i(p)=\sum_z W_i(z)^2\,\mathcal L(p_z,p_{z^i}),\qquad
 \mathcal L(a,b)=\int_0^1 a^t b^{1-t}dt.
$$
At a zero endpoint take the continuous value zero. For $e=\operatorname{Tr}T\rho$ one has
$$
 e^2\le \frac{2[H(p)-S(\rho)]}{M}\cdot\frac1M\sum_i A_i(p).
$$
Indeed for each unordered flip pair with diagonal entries $a,b$ and off-diagonal entry $v$, the contribution to $c_i$ is at least $|v|^2/\mathcal L(a,b)$. To see this, the eigenvalues of the subnormalized block are $(a+b\pm\sqrt{(a-b)^2+4|v|^2})/2$. As a function of $|v|^2$ the derivative of the entropy loss is the log ratio of these eigenvalues divided by their difference. It is increasing, since $\operatorname{artanh}(x)/x$ is increasing on $[0,1)$ by its series. Its initial value is $1/\mathcal L(a,b)$. Zero-mass pairs contribute zero by positivity. Cauchy–Schwarz on $2\sum W_i\Re v$ over all unordered pairs proves the claim using §1.

**Sharp unit bound for product center signs.** Suppose that, conditional on the $Q$ signs outside row $i$, the $r$ signs in that row are independent. This may be imposed separately for each row. Then $A_i(p)\le1$. A uniform law has equality. In particular, when this holds for all rows,
$$
 \boxed{\ln D-S(\rho)\ge M e^2/2.}
$$
Thus the independent signs paying $O(M/\sqrt r)$ in §3 cannot be the diagonal of a state achieving that energy at such a small entropy deficit.

To prove the unit bound, condition on the outside signs and write the inside probabilities as $\prod_j e^{h_j q_j}/(2\cosh h_j)$. The flip negates the entire row. Homogeneity of the logarithmic mean permits averaging over the conditioning. By symmetry in $u=2t-1$ the conditional contribution is
$$
 \int_0^1 F(u)\,\mathbb E_u\left[\left(\sum_j C_{ij}q_j\right)^2\right]du,
 \quad F(u)=\prod_j\cosh(uh_j)/\cosh h_j ,
$$
where the independent tilted means are $m_j=\tanh(uh_j)$. The variance inside is at most one by row normalization. The squared mean is at most $\sum m_j^2\le u\sum h_jm_j$ by Cauchy–Schwarz and $|\tanh t|\le|t|$. Thus the integrand is at most $(u F(u))'$. Its integral is one. Deterministic bits follow by continuity. The same proof works for any diagonal pointwise bounded by $K$ times a product center law, giving $A_i\le K$ by monotonicity. No such domination is assumed for the actual prefix.

**Why arbitrary diagonals require another argument.** On center labels, start at all plus and flip every row independently with probability $p=1/r$. This is an invertible binary change of variables from independent site bits. In site variables the law is simply product Bernoulli $p$. For flat signs, $W_i$ is independent of the site bit and $\mathbb E W_i=\sqrt r(1-2p)^{r-1}$. Consequently
$$
 A_i=2\mathcal L(p,1-p)\mathbb E W_i^2
 \ge 2\mathcal L(p,1-p)r(1-2p)^{2r-2}
 \sim \frac{2r}{e^4\ln r}
$$
where the asymptotic refers to the displayed lower bound. This rules out a uniform constant for the logarithmic-mean factor alone. The example already has extensive entropy deficit. It supplies no excess over the conjectured energy.

## 5. Applying the diagonal test directly to the maximizing prefix

Write $\bar A=M^{-1}\sum_i A_i(p)$ for the actual diagonal $p=\operatorname{diag}\rho_k$, $k\ge1$. Although the even power has zero signed mean, its positive spectral part, renormalized to a density $\rho^+$, has **the same diagonal**. Global Z conjugates the positive part to the negative part and is diagonal. The largest eigenvalue of $\rho^+$ equals $2/Z_k$, so $S(\rho^+)\ge\ln(Z_k/2)$. For the normalized positive eigenvalues $u$ weighted proportionally to $u^{2k}$,
$$
 2k\,\mathbb E\ln u=\ln(Z_k/2)-S(\rho^+)\ge-\ln D .
$$
Here $Z_k\ge2$. Jensen gives $\operatorname{Tr}T\rho^+\ge B D^{-1/(2k)}$. Therefore the actual signed power obeys
$$
 \boxed{\ln Z_{Mr}\le \ln2 + H(p)
 -\frac{M B^2\,2^{-1/r}}{2\bar A}.}
$$
The denominator is positive by the same energy estimate. The right side is computable from the diagonal and a norm lower bound. The entropy term and the coherence term add. In particular product center signs force an extensive saving for maximizing energy. This controls a different regime from §2. It does not establish subextensive log multiplicity.

## 6. Mixtures, including the two opposite classical biases

The independent-center obstruction survives a hidden classical label. Let $p$ have the following exact generative representation in center coordinates. Draw a discrete label $U$, then draw the $M$ center signs conditionally independently with arbitrary biases depending on $U$. Write $c=[H(p)-S(\rho)]/M$. For every $t>1$,
$$
 \boxed{|e|\le \sqrt{2tc}+\frac{2r}{1-t^{-1/2}}\sqrt{H(U)/M}.}
$$
In particular $H(U)=o(M/r^2)$ implies $e^2\le 2c+o(1)$. This includes any polynomial number of components in $M$ and the equal mixture of two opposite bias vectors, which restores global sign symmetry. The estimate concerns the energy directly. We do not assert the logarithmic-mean factor is bounded for every such mixture.

**Accounting for information.** Let $B_i$ be the center neighbors of site $i$, let $O_i$ be the signs outside $B_i$, and put $I_i=I(U;Q_{B_i}\mid O_i)$. In a fixed order expose all signs. The increments $d_j=H(Q_j\mid Q_{<j})-H(Q_j\mid U)$ are nonnegative by conditional independence. They sum to $I(U;Q)\le H(U)$. In the chain for $I_i$ the first entropy has extra conditioning on the outside signs and the second is unchanged. Thus $I_i\le\sum_{j\in B_i}d_j$ and $\sum_i I_i\le r H(U)$.

**Comparing two lifts of a flip pair.** For row $i$ write
$$
 a(u,z)=\Pr(U=u,Q=Q(z)),\qquad
 b(u,z)=p_z\Pr(U=u\mid O_i(z)).
$$
Both have the same marginal $p$, and $D_{\rm rel}(a\Vert b)=I_i$. The conditional label weights in $b$ are equal on both ends of every flip. Split the original two-by-two blocks according to these weights. In particular the off-diagonal entry of the lifted block is $v_{u,z}=\Pr(U=u\mid O_i(z))\rho_{z,z^i}$. Its magnitude is at most $\sqrt{b(u,z)b(u,z^i)}$. The sum of the lift's quadratic costs $|v_{u,z}|^2/\mathcal L(b(u,z),b(u,z^i))$ over labels and unordered pairs stays at most $c_i$ by homogeneity.

Call an endpoint bad when $b>ta$. Its $b$-mass is at most $I_i/(1-t^{-1/2})^2$, since $\sum(\sqrt a-\sqrt b)^2\le D_{\rm rel}(a\Vert b)$ by $-\ln x\ge 1-x$ applied to $\sqrt{b/a}$. In the directed sum for energy, either endpoint may be bad. Cauchy–Schwarz, $|W_i|\le\sqrt r$ and flip bijectivity bound their combined absolute contribution by $2\sqrt{r I_i}/(1-t^{-1/2})$.

On all remaining pairs the logarithmic mean of the two $b$ weights is at most $t$ times that of the two $a$ weights. For each fixed label the latter uses a product law scaled by its prior, so §4 gives a summed weighted factor at most $t$ over all labels. The good contribution is therefore at most $\sqrt{2t c_i}$. Average the two estimates, apply Cauchy–Schwarz and the information bound. This proves the box. Taking the limit first at fixed $t$ and then $t\downarrow1$ proves the asymptotic assertion.

**Actual prefix consequence.** Applying §5, a maximizing sequence with such a representation of the diagonal at $k=Mr$ would obey
$$
 M^{-1}\ln Z_{Mr}\le M^{-1}H(p)-B^2/2+o(1)\le \ln2-1/(2e_{\rm Euler})+o(1).
$$
Here $e_{\rm Euler}=\exp(1)$. Conversely if $M^{-1}\ln Z_{Mr}$ tends to $\ln2$ along maximizing signs then $c=o(1)$ for the positive half. Taking fixed $t$ large in the boxed bound forces $H(U)\ge(1/(4e_{\rm Euler})-o(1))M/r^2$ for **every** independent-center mixture representation. No representation of small entropy has been assumed for arbitrary maximizing powers.
