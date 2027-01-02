# What survives an entire block of signed extensions

The unrestricted constant is open. The main reduction below applies to the actual matched prefix. All logarithms are natural. The sign recovery result concerns a larger experiment where an incoming prefix can be continued with a different signing.

## 1. Two experiments on the same coefficient space

Let $r$ be odd, $M=2^{r-1}, N=Mr, D=2^M$, and $A$ the site by center incidence of the binary cube. Its row and column weights are $r$. Distinct rows, or distinct columns, have zero or two common neighbors, so $A^tA=AA^t=I$ over the binary field. Set
$$
 K=\sum_{i\sim j}\sigma_{ij}X_iZ^{A_j+e_i},\quad
 \lambda=\|K\|,\quad B=\lambda/(M\sqrt r),\quad H=K/\lambda,\quad k=Mr .
$$
Global $Z$ pairs the eigenvalues. Use real Pauli coordinates $R_{ab}=X^aZ^{a+Ab}$, orthonormal for normalized trace. A word toggles one site bit and one center bit per letter. In the Jordan operator $J(X)=(HX+XH)/2$ anticommuting extensions vanish, and commuting ones keep their multiplication signs. See [the transfer convention](../Barrier.md). This is a calculation on the summed incoming amplitude.

Put $U_g=Z^uY^{Av}$ for $g=(u,v)$, with phases irrelevant. Conjugation multiplies $R_{ab}$ by $(-1)^{u\cdot a+v\cdot b}$, hence changes incident signs by row and column flips. Write $H_g=U_gHU_g^*$ and $C_g=H_g^k$. These genuine prefixes have identical spectra and identical absolute Pauli coefficients. Define
$$
 F(g)=\frac{\|J^M(C_g)\|_F^2}{m_k},\qquad
 L(g)=\frac{\operatorname{Tr}(H_g^{2k}H^{2M})}{m_k},\qquad
 m_t=\operatorname{Tr} H^{2t}.
$$
In this proof the scale is $H$. The scaled energy convention used in the figures takes $B^{2M} F$ and $B^{2M} L$. The response to continuation $h$ is $F(g+h)$ by conjugation. Flipping all rows or all columns negates the Hamiltonian and has no effect on this profile. Thus the effective group is the quotient $G$ by these two complements. We can average over all masks instead.

For matching signs,
$$
 F(0)=L(0)=m_{k+M}/m_k,\qquad
 2^{-1/r} B^2\le B^2 F(0)^{1/M}\le B^2.
$$
Indeed $m_j$ is log-convex by Cauchy–Schwarz, $m_0=D$ and $m_k\ge1$. This is the [actual-prefix estimate](../block_transfer/actual_prefix/README.md) with scaling changed. Thus constant-factor relative precision on the block suffices for the asymptotic question.

## 2. A sharp recovery theorem

In an eigenbasis of $H$ with eigenvalues $h_i$, each matrix unit is a Jordan eigenvector of eigenvalue $(h_i+h_j)/2$. The weights $|(C_g)_{ij}|^2$ are symmetric. Convexity of the even power $2M$ gives $0\le F(g)\le L(g)$. Equivalently $L$ measures the squared gain of left multiplication by $H^M$. Put $x_i=h_i^2$ and $q_{ij}=|(U_g)_{ij}|^2$. Each $U_g$ is Hermitian up to a phase, hence $q$ is symmetric and doubly stochastic. Expansion gives
$$
 2m_k[L(0)-L(g)] =
 \sum_{ij}q_{ij}(x_i^k-x_j^k)(x_i^M-x_j^M).
$$
Every summand is nonnegative. Equality holds exactly when $U_g$ commutes with $H^2$. Then $C_g=C_0$ since $k$ is even, and $F(g)=F(0)$. Conversely a peak of $F$ forces equality for $L$.

**For every signing and odd $r\ge5$ the peak is unique in $G$.** Call edges $(i,j),(s,t)$ far if neither cross incidence exists. These edges commute and their product has the unique unordered decomposition with parities $e_i+e_s,e_j+e_t$, since the two swapped edges are absent. Its coefficient in $K^2$ has absolute value two. Any conjugation preserving $K^2$ therefore gives equal sign changes on far edges. An edge excludes $2r^2-3r+2$ potential far partners. Each cross test excludes $r^2$, and their intersection comprises $2r-1$ incident edges including the original plus the $r-1$ opposite edges in squares. Twice this exclusion count is less than $Mr$ for $r\ge5$. Every two edges have a common far partner. All changes agree, so cube connectivity makes both masks constant separately.

It follows that knowing the full response function on $G$ determines the incoming gauge, even if all absolute endpoint amplitudes and all spectral data are already supplied. Exactly $2M-2$ additional binary answers are necessary and sufficient for the worst-case exact profile. Indeed its unique maximum identifies $g$. For sufficiency using actual endpoint signs, the characters of the nonzero coefficients of $C_0$ separate gauges by the preceding argument. They span the dual binary space, since otherwise they have a nontrivial common kernel. Choose a basis. Each sign on this basis reads one independent bit relative to $C_0$. These are exact expectation signs, with no claim about shot cost. For $r=3$ one instead quotients by the stabilizer of $C_0$. This argument gives its exact index in the same way.

## 3. Removing small differences from the actual matched gain

Let $P$ denote either $F$ or $L$. For $F$, expand the numerator as a squared norm after transfer. If $C_0=\sum_s c_s R_s$ and $V_s=c_s J^M(R_s)$, then
$$
 \widehat F(d)=m_k^{-1}\sum_{s+t=d}\langle V_s,V_t\rangle_F.
$$
The transform is normalized by the group size on input. Here $d=(a,b)$ has both weights even. Thus each frequency groups pairs of incoming endpoints by their binary difference. For $L$ replace $J^M(R_s)$ with $H^M R_s$. Equivalently, expanding $H^{2k}$ and $H^{2M}$ in the orthonormal Pauli basis with coefficients $p_d,q_d$ gives $\widehat L(d)=D p_d q_d/m_k$. Both sums over all frequencies give exactly $F(0)$, but individual terms may differ and can have either sign.

**Claim.** For maximizing signings, or any sequence with $B\ge e^{-1/2}$, retain just
$$
 |a|+|b|>0.0038M,\qquad
 \min(|a|,|b|)>0.18 M/(r\ln r).
$$
Then for either expansion,
$$
 \sum_{d\ \mathrm{retained}}\widehat P(d)
   = F(0)\left(1+O(e^{-0.003 M/r})\right).
$$
For the single-mask exclusions the estimate is on the signed sum after grouping by that mask, not the sum of absolute values of the individual two-mask coefficients.

**Full average.** Averaging conjugations kills every nonidentity Pauli, so
$$
 |\widehat P(d)|\le\mathbb E P\le\mathbb E L=m_M/D .
$$
Use the [entropy inequality, §§4–5](../../Proof.md) with $u^2=(3/4)(1-3/(4r))^{r-1}$ and $v=1-(1-3/(2r))^r$. Put $\alpha_r=u^2B^2/(2+10v/3)$. The entropy deficit per site of the Gibbs state of $2MH$ is at least $\alpha_r x^2$ for mean $x$ of $H$. The same contraction completion there gives $uB\le1$. Thus $\alpha_r x^2+2(1-x)\ge\alpha_r$ for $x\le1$. The Gibbs identity gives $\operatorname{Tr} e^{2M(H-I)}\le D e^{-\alpha_r M}$. Using spectral pairing and $x^{2M}\le e^{2M(x-1)}$ for $x\ge0$,
$$
 \frac{\mathbb E P}{F(0)}\le 2e^{-(\alpha_r-\ln(2)/r)M},
 \qquad\liminf \alpha_r\ge
 \frac{(3/4)e^{-7/4}}{2+(10/3)(1-e^{-3/2})}>0.02839 .
$$
The number of discarded small-total differences is at most $\exp(2Mh(0.0019))$, where $h$ is binary entropy in nats, and $2h(0.0019)<0.0277$. This proves an exponentially small absolute sum there.

**One side at a time.** Average only row masks, or only column masks. Let $q_{ij}$ be the corresponding average of the squared conjugator entries in the eigenbasis. These conjugations dephase in the computational basis or the joint $Y$ basis respectively, since $A$ is invertible. For positive integer $s\le M$,
$$
 \sum_j q_{ij} x_j^s \le C_s=(2s-1)!!\left(\frac{r}{MB^2}\right)^s .
$$
Indeed the left side is at most the largest diagonal of $H^{2s}$ in the dephasing basis. In the first basis the site list of a diagonal word must have even counts, in the second the center list must have even counts by invertibility. Pair the $2s$ slots accordingly, choose the repeated endpoint in $M$ ways per pair, then any of $r$ edges per slot. This may overcount. Each raw summand has modulus at most one.

The direct division by $F(0)$ would lose too much. Instead **reserve $s$ powers on both sides**. For $a'=k-s,b'=M-s$, the inequality
$$
 x^{a'}y^{b'}+y^{a'}x^{b'}\le x^{a'+b'}+y^{a'+b'}
$$
follows by multiplying two differences of like sign. Multiply by $q_{ij}(x_ix_j)^s$, sum and use symmetry. This gives
$$
 \frac{\mathbb E_{\rm side} P}{F(0)}
 \le C_s \frac{m_{k+M-s}}{m_{k+M}}
 \le C_s D^{s/(k+M)}.
$$
The last inequality is log-convexity with $m_{k+M}\ge1$. Take $s=\lfloor M/(2er)\rfloor$. By Stirling, $\ln C_s\le-(1/(2e)+o(1))M/r$ while the dimension loss is only $O(M/r^2)$. The transform on just one side sums all joint coefficients with the prescribed mask on that side. Positivity bounds each such grouped sum in absolute value by its one-side mean. There are at most $\exp((0.18+o(1))M/r)$ masks up to the indicated cutoff. Hence their total is $O(e^{-0.003M/r})$ relative to the peak. The intersection of the two single-side exclusions lies inside the small-total set eventually. All other overlaps with that set have already been bounded absolutely. Inclusion-exclusion proves the claim.

Consequently the unrestricted upper bound is equivalent to bounding the **retained** sum multiplied by $B^{2M}$ by $(1/e+o(1))^M$, uniformly for maximizing signs. This does not require knowing $B$ to compute the sum, since the product uses transfer scaled by $K/(M\sqrt r)$. No corresponding upper bound for the retained terms has been established.

## 4. Approximate recovery

For $\delta>0$ the fraction of shifts with $(F(g)/F(0))^{1/M}\ge e^{-\delta}$ is at most $2\exp[-(\alpha_r-\ln(2)/r-\delta)M]$ by the full average. Greedily select points, deleting each translate of this high set after selection. This gives at least the reciprocal fraction of points. Profiles normalized by the peak and rooted differ by at least $1-e^{-\delta}$ in sup norm on these points, by evaluating at one point's peak. Hence error strictly less than half this separation requires at least $(\alpha_r-\ln(2)/r-\delta)M/\ln 2-1$ bits. Vanishing uniform error requires at least $(0.02839/\ln2-o(1))M$ bits for the specified sign sequences. The suppressed responses are switched experiments. None gives an advantage over the matched energy.

## 5. How many sign switches can actually cost a constant?

There is also a deterministic lower bound for **each** incoming gauge. Let $a,b$ now be the smaller Hamming weights of the row and column switches after allowing complements. Write $p_r=(1-1/r)^{(r-1)/2}$. Then
$$
 \boxed{
 \left[B\, 2^{-1/(2r)}-\frac{2}{p_r}
   \left(\sqrt{a/M}+\sqrt{b/M}\right)\right]_+^2
 \ \le\ B^2 F(g)^{1/M}\ \le\ B^2 F(0)^{1/M}.}
$$
Here $[x]_+=\max(0,x)$. In particular the smallest adversarial switch count capable of a fixed sufficiently small positive loss in the scaled squared energy is of order $M$ for maximizing signs. This is a threshold in order, with no assertion of an optimal fraction.

To prove this, [complete the signed incidence matrix](../../Proof.md) to a real contraction $O$ whose incident entries equal $p_r \sigma_{ij}/\sqrt r$. In brief, sweep each cube direction once by simultaneous two-dimensional rotations on matching edges with signed sine $\pm 1/\sqrt r$ and cosine $\sqrt{1-1/r}$. The block from centers to sites has norm at most one. Paths going from a center to an incident site must switch exactly once in the specified direction, giving the required entry. One can restrict to any set of rows or columns by projecting the completed matrix. In the Hamiltonian, the symmetrization of $X_i Z_i Q_j$ with respect to taking adjoints, $Q_j=Z^{A_j}$, vanishes on nonedges and equals $P_{ij}$ on edges. For a unit vector $\psi$ take the real part of the contraction pairing of vectors $(Z_iX_i\psi)_i$ and $(Q_j\psi)_j$. With a restriction to $a$ rows their norms are $\sqrt a,\sqrt M$ and with $b$ columns they are $\sqrt M,\sqrt b$. This proves the scaled row and column subset bounds $\sqrt{a/M}/p_r,\sqrt{b/M}/p_r$, also $B\le1/p_r$. Flip rows first and use the completion for the resulting signs to flip columns. By the triangle inequality
$$
 B\|H-H_g\|\le 2(\sqrt{a/M}+\sqrt{b/M})/p_r
$$
for the minimal representatives. Complementing has no effect on $C_g$.

Set $w_j=\|J^j C_g\|_F^2/m_k$. This sequence starts at one and is log-convex by the spectral theorem or Cauchy–Schwarz. If $w_1=0$ all later entries vanish and the claimed lower bound is zero. Otherwise all are positive. Replace $H$ by $H_g$ in the first step and use the reverse triangle inequality to get
$$
 \sqrt{w_1}\ge\sqrt{m_{k+1}/m_k}-\|H-H_g\|\ge 2^{-1/(2r)}-\|H-H_g\|.
$$
Thus $F(g)=w_M\ge w_1^M$ gives the displayed result. The same proof works for $L$ with left multiplication. Every $o(M)$ switch set costs $o(1)$, uniformly. In the other direction §4 with e.g. $\delta=0.014$ supplies losses of at least $(1-e^{-0.014})2^{-1/r}/e$ on a fraction tending to one, for $B\ge e^{-1/2}$. Every gauge takes at most $M$ switches, proving the order assertion. For example a loss of 0.004 in the scaled root is attainable and requires linearly many switches for all sufficiently large odd $r$ in this regime.
