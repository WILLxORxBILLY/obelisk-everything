# Spectral multiplicity and the positive Bell test

## 1. Domain and three formulas

Take a single component of the odd cube with $M=2^{r-1}$ sites and $M$ centers. Work in the [real gauge](../Proof.md). All edge signs are free. Write $A$ for binary incidence, $Q_j=Z_{B_j}$ and $R_j=Y_{B_j}$ for the star indexed by $j$. $AA^t=A^tA=I$ over the binary field. Put
$$
 T=(M\sqrt r)^{-1}\sum_{i\sim j}\sigma_{ij} X_i Z_{B_j\setminus i},
 \quad H=T/\|T\|,\qquad Z_k=\operatorname{Tr} H^{2k},
 \quad \rho_k=H^{2k}/Z_k.
$$
$H$ has both endpoints $\pm1$ in its spectrum by conjugation by the product of all site Z operators. In particular $Z_k=1/\|\rho_k\|$. This is an effective number of top levels, not the rank of the density matrix.

Let $F=(a,b)$ be the two negative endpoint masks, $d(F)=\sum_{i\sim j}a_i b_j$ the ordinary integer conflict count and $W_F=Y^a Q^b$ up to scalar phase. Use every incidence unless specified otherwise. For $0\le q\le 1$ define
$$
 U_k(q)=2^{-M}\sum_F q^{d(F)}W_F^*\rho_k W_F,\qquad
 \lambda_k(q)=\|U_k(q)\|.
$$
Take $0^0=1$. As proved by [Bell vectorization](../Proof.md#2-three-equal-descriptions), the following agree:
$$
 \lambda_k(q)=\max_\tau\mathbb E_{\rho_k\otimes\tau^t}q^{d(F)}
 =\frac1{2^M Z_k}\max_{\|v\|=1}\sum_F q^{d(F)}\|H^k W_F v\|^2.
$$
The reference is independent. At $q=e^{-1/r}$ abbreviate the answer by $\lambda_k$. The target is $\lambda_{Mr}\ge e^{-O(S)}$ for some maximizing signing in each sufficiently large odd dimension, where $S=M(\ln r)^\gamma/r$ and $0<\gamma<1/10$. The [preceding theorem](../Proof.md#4-propagation-through-the-actual-maximizing-power) makes this sufficient for the unrestricted $1/e$ limit. We have not proved it.

## 2. A sharp state-independent lower bound

For every input, the average eigenvalue gives
$$
 \lambda_k\ge L_r=4^{-M}\sum_F e^{-d(F)/r}.
$$
The maximally mixed input attains equality because every conjugate is identical. For the full graph the exact exponential rate is
$$
 \lim_{r\to\infty}M^{-1}\ln L_r=-\kappa,\qquad
 \kappa=2\ln 2-2h(u)+u^2,\quad u=(1+e^u)^{-1},
$$
where $h$ is binary entropy in nats. This bound is too small for the target.

Here is a proof that also supplies a small-conflict count. Define $D(t)=\sum_F e^{-t d(F)/r}$. Sum over $b$ first. Each remaining factor $1+e^{-t|a\cap B_j|/r}$ depends on $r$ independent uniform site bits. Each bit occurs in exactly $r$ factors. Integrating out one bit at a time and applying Hölder with exponent $r$ to its factors bounds the mean of the product by the product of individual $L^r$ norms. The successive $r$th powers cancel the previous roots. Thus
$$
 D(t)\le\left[\sum_{i,j=0}^r {r\choose i}{r\choose j} e^{-tij/r}\right]^{M/r}.
$$
For $t=1$ the binomial entropy bound gives $M^{-1}\log D(1)\le\max_{x,y}(h(x)+h(y)-xy)+2\log(r+1)/r$. Jensen with independent Bernoulli masks at respective densities $x,y$ gives the reverse bound without the final error by averaging log weight minus log sampling probability. The Hessian has diagonal entries at most $-4$ and off-diagonal entries $-1$. Strict concavity, symmetry and the infinite boundary slopes give the stated unique maximizer.

## 3. A necessary condition at the actual power

Take $t=20\ln r$. In the bracket above, if $i\ge r/10$, the sum over $j$ contributes a factor at most $(1+r^{-2})^r\le e^{1/r}$. The same bound holds with sides exchanged. When both counts are below $r/10$ their total contribution is at most $e^{2rh(1/10)}=o(2^r)$. Consequently for sufficiently large $r$, for **any** $u\ge0$,
$$
 |\{F:d(F)\le ru\}|\le 2^M\exp((\ln 4)M/r+20u\ln r).
$$
Each Bell atom has probability at most $2^{-M}/Z_k$ by positivity and the trace-one reference. Splitting at $ru$ now gives the uniform upper bound
$$
 \boxed{\lambda_k\le e^{-u}+\frac{\exp((\ln4)M/r+20u\ln r)}{Z_k}.}
$$
Lean checks the finite splitting and volume implications in `softSandwich` and `volume`. With $u=DS+\ln 2$, the desired lower bound $\lambda_k\ge e^{-DS}$ requires
$$
 \boxed{\ln Z_k\le (\ln4)M/r+20(DS+\ln 2)\ln r +DS+\ln2.}
$$
This is an obstruction for the full Bell test at $k=Mr$ itself. The count also works if $O(rS)$ edges are dropped by increasing $u$ by $O(S)$. It does not cover an arbitrary $o(Mr)$ deletion at this precision.

## 4. How many near-top levels are forced?

We prove a lower bound on $Z_k$ without a hypothesis on the signing. For $k>M/2$ put $c=1-M/(2k)$, $\beta=2k/(Mc)$ and $p=e^{-2\beta/v_*}$, where $v_*=4z(1-z)$ and $0<z<1/2$ solves $h(z)=(\ln2)/2$. Then
$$
 \boxed{Z_k\ \ge\ \exp(v_*Mp/2)-2^M\exp(-\beta M(1-c)).}
$$

**One high-entropy physical basis.** Let $\psi$ be a unit top eigenvector. The physical Z and R bases are mutually unbiased, since the powers of R are the full group of Y masks by invertibility of $A$. Write $\mathcal D_Z$ and $\mathcal D_R$ for the two complete dephasings. With $P=|\psi\rangle\langle\psi|$, monotonicity of relative entropy under the random unitary dephasing $\mathcal D_R$ gives
$$
 H_Z=D(P\Vert\mathcal D_ZP)\ge D(\mathcal D_RP\Vert I/2^M)=M\ln 2-H_R.
$$
Take the higher-entropy basis. In any fixed order of its physical generators let $u_i$ be the conditional probability of answer one given earlier answers. Define $g(v)=h((1-\sqrt{1-v})/2)$. It is increasing and concave on $[0,1]$. For $s=\sqrt{1-v}$ its derivative is $\operatorname{artanh}(s)/(2s)$, increasing in $s$ by the power series. Continuity handles endpoints. The chain rule and Jensen yield
$$
 g\left(M^{-1}\sum_i\mathbb E[4u_i(1-u_i)]\right)
 \ge M^{-1}\sum_i \mathbb E h(u_i)\ge (\ln 2)/2,
$$
so the mean conditional variance is at least $v_*$. This does not require compatible conditioning orders between the two bases.

**Low-cost noise.** Apply the selected basis generators independently with probability $p$, obtaining $\sigma$. Each incidence term anticommutes with exactly one generator on that side. Hence $\operatorname{Tr}H\sigma=1-2p$. A purification of this operation attaches to each basis string $x$ the independent environment letters
$$
 |a_{x_i}\rangle=\sqrt{1-p}|0\rangle+(-1)^{x_i}\sqrt p|1\rangle.
$$
The entropy of $\sigma$ equals that of the environment. Its $i$th conditional entropy given previous environment letters is at least the average entropy given the entire classical previous string. Indeed the environment on the first $i$ places is a mixture over prefixes of a fixed previous pure tensor and a last-letter mixture. Conditional entropy is concave. The latter mixture has determinant $4p(1-p)u_i(1-u_i)$ and entropy $g(4p(1-p)\cdot4u_i(1-u_i))$. By concavity and $g(0)=0$ this is at least $4u_i(1-u_i)h(p)$. Thus
$$
 S_{\rm vN}(\sigma)\ge v_*M h(p).
$$

For completeness the entropy inequalities used here follow from finite-dimensional joint convexity. For positive definite $X,Y$ use left and right multiplication $L_Y,R_X$ on matrices with Hilbert–Schmidt inner product. The integral for $-\log$ gives
$$
 D(X\Vert Y)=\int_0^\infty\left(
 \langle X,(L_Y+tR_X)^{-1}X\rangle-\frac{\operatorname{Tr} X}{1+t}
 \right)dt.
$$
This follows by diagonalizing the commuting left and right actions, or directly using overlaps between the two eigenbases. The inverse quadratic term is the supremum over $V$ of $2\Re\langle V,X\rangle-\langle V,(L_Y+tR_X)V\rangle$, hence jointly convex. The support-compatible singular cases follow by adding a positive scalar identity and taking a limit. Unitary invariance then gives monotonicity under mixtures of common unitaries. Conditional entropy concavity follows by negating $D(X_{AB}\Vert X_A\otimes I_B)$. For normalized states $D\ge0$ follows from scalar $x\ln(x/y)\ge x-y$ summed with squared overlaps of eigenvectors.

**Thermal comparison.** Let $G=\operatorname{Tr}\exp[-\beta M(I-H)]$. Positivity of the relative entropy of $\sigma$ against the normalized exponential gives
$$
 \ln G\ge v_*M h(p)-2\beta Mp\ge v_*Mp/2
$$
using $p\le 1/2$, $h(p)\ge p\ln(1/p)+p/2$ and the chosen $p$. For any eigenvalue $x\ge c$, $\ln x\ge -(1-x)/x\ge-(1-x)/c$. Therefore $e^{-\beta M(1-x)}\le x^{2k}$, and for $x<c$ bound the exponential by $e^{-\beta M(1-c)}$. Summing gives §4's bound. This comparison is needed because an expectation of $H$ alone need not bound the logarithm of a power. See `gibbsToPower`.

## 5. Failure of the test for shorter powers of the actual signing

For $k/M\to\infty$ and $k\le c_0 M\ln r$ with fixed
$$
 c_0<v_*/4=z(1-z)\simeq 0.0979,
$$
the spectral tail term in §4 is at most $e^{-(1-\ln 2)M}$, and $p\ge r^{-4c_0/v_*+o(1)}$. In particular $\ln Z_k/(S\ln r)\to\infty$. By §3,
$$
 \boxed{-\ln\lambda_k/S\to\infty.}
$$
This holds even with a norm-maximizing signing. Nevertheless $\operatorname{Tr}\rho_k H^2\to1$. Indeed for fixed $\eta>0$ the normalized weight on $H^2\le1-\eta$ is at most $2^M(1-\eta)^k$. Since $\|T\|=O(1)$, the scaled energy squared is within $o(1)$ of its optimum. Even the signed far-pair statistic is then within $o(1)$ by the [earlier excluded-pair count](../../../../../Prefix.md). The counterexample concerns inference from asymptotic energy saturation, not the requested power $Mr$.

The threshold is sufficient for failure. We do not prove sharpness. In particular, a proposed coefficient $1/8$ would follow from a different argument yielding a mean conditional variance of $1/2$. Triangular elimination of the cross commutators does not justify that argument. In a decomposition $A=LU$, the generator transformations giving identity cross matrix can both use earlier factors. Predicting one list in reverse order then changes its conditional variances. No such replacement is used here.

## 6. Exact boundary at the requested power

With $k=Mr$ the §4 estimate no longer forces large multiplicity. Here are two exact ways to isolate what is missing. Put $X=H^2$, $D=2^M$, $w_F=\exp(-d(F)/r)$ and $C_k=D^{-1}\sum_F w_F W_F^*X^kW_F$. Then $\lambda_k=\|C_k\|/Z_k$. For $m=\lceil M/S\rceil$ the positive scalar
$$
 J_k=\frac{\operatorname{Tr}(C_k^{2m})}{D Z_k^{2m}}
     =\frac{\|C_k^m\|_F^2}{D Z_k^{2m}}
$$
lies between $\lambda_k^{2m}/D$ and $\lambda_k^{2m}$. Hence the target is equivalent to $J_{Mr}\ge e^{-O(M)}$. This removes the optimizing reference, at the cost of taking an additional power of order $r/(\ln r)^\gamma$.

Alternatively for fixed $D_0>0$ take $P=1_{X^k\ge e^{-D_0 S}/(2D)}$. On its complement $X^k$ contributes trace at most $e^{-D_0 S}/2$. The reference map applied to a positive input has norm bounded by its trace, by the Bell formula. So if $\lambda_k\ge e^{-D_0S}$ then $\|D^{-1}\sum_F w_F W_F^*P X^k W_F\|\ge Z_k e^{-D_0 S}/2$. Only levels with $1-X=O(1/r)$ are needed here. Neither projection nor the scalar moment supplies the desired lower estimate. A proof must still control the disposition of the near-top eigenvectors, in addition to the spectral multiplicity.

## 7. A pure near-maximizer can fail the same test

The failure in §5 is not solely a mixed-state effect. For every fixed $0<c_0<v_*/4$, choose $k=\lfloor c_0 M\ln r\rfloor$ and an actual maximizing signing. There are **pure real unit vectors** $y$ with
$$
 \langle y,H y\rangle=1-o(1),\qquad
 -\ln\|U(|y\rangle\langle y|)\|/S\longrightarrow\infty ,
$$
where $U$ is the same soft Bell map at $q=e^{-1/r}$. These need not be individual eigenvectors. This is a counterexample to a proposed inference from near-optimality and purity, not to the test at $Mr$.

Let $s$ be the positive spectral sector of $\rho_k$ renormalized to trace one. Symmetry and $k>0$ give $s\preceq2\rho_k$, hence $\|U(s)\|\le2\lambda_k$, $\|s\|\le2/Z_k$ and $\operatorname{Tr}Hs\to1$. Diagonalize $s=\sum_i v_i v_i^t$ using unnormalized real eigenvectors. Drop scalar phases from the $W_F$ to use real orthogonal matrices. Let $D=2^M$, and form the $D$ by $D^2$ matrix $L(v)$ whose column at $F$ is $D^{-1/2}w_F^{1/2}W_F^t v$. Then $\|L(v)\|^2=\|U(vv^t)\|$.

For $L_i=L(v_i)$ the row variance $\|\sum_i L_i L_i^t\|$ is $\|U(s)\|$. The column variance $\|\sum_i L_i^t L_i\|$ is at most $\|s\|$. Indeed for a real unit coefficient vector $a$ put $C=D^{-1/2}\sum_F a_F w_F^{1/2} W_F$. Pauli orthogonality gives $\|C\|_F^2=\sum a_F^2w_F\le1$, and $\sum_i\|L_i a\|^2=\operatorname{Tr}(sCC^t)\le\|s\|$. Thus for the symmetric block dilations $B_i$ with off-diagonal blocks $L_i,L_i^t$, we have $\|\sum B_i^2\|\le V=2\max(\lambda_k,1/Z_k)$.

Here is the entire random matrix estimate. Let $g_i$ be independent real standard Gaussians and $X=\sum g_i B_i$. Integration by parts against the scalar Gaussian density gives, for $m\ge1$,
$$
 \mathbb E\operatorname{Tr} X^{2m}
 =\sum_i\sum_{j=0}^{2m-2}
   \mathbb E\operatorname{Tr}(B_i X^j B_i X^{2m-2-j}),
$$
where $i$ ranges over all matrices and only $j$ ranges from zero to $2m-2$. For $m>1$, diagonalize $X$ and bound each eigenvalue product with $n=2m-2$ by $|x|^j|y|^{n-j}\le(j|x|^n+(n-j)|y|^n)/n$. The symmetric squared matrix entries give at most $\operatorname{Tr}(B_i^2 X^n)$ per term. The same bound is equality at $m=1$. Summing gives $(2m-1)V\,\mathbb E\operatorname{Tr} X^{2m-2}$ as an upper bound. Induction and Jensen therefore give
$$
 \mathbb E\|L(\sum g_i v_i)\|^2=\mathbb E\|X\|^2
 \le (D+D^2)^{1/m}(2m)V.
$$
Take $m=2M$, so the right side is at most $12MV$.

For $v=\sum g_i v_i$, $\mathbb E\|v\|^2=1$ and $\mathbb E\langle v,(I-H)v\rangle=\eta=1-\operatorname{Tr}(sH)$. The expected sum
$$
 \frac{\|L(v)\|^2}{12MV}+\frac{\langle v,(I-H)v\rangle}{\eta+1/r}
$$
is at most two. Thus some nonzero realization has this sum at most $3\|v\|^2$. Normalizing supplies a vector with Bell norm at most $36MV$ and energy deficit at most $3(\eta+1/r)$. Both claims follow by §5 since $\log M=o(S)$. This uses the signing itself, with no extra register in the final witness.
