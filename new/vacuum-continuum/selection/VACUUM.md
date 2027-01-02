# Closed turns select a sea at a sharp observation scale

Take an even bank of size $n$ with the [transport rule](CHARGE.md) on a maximal path. We now remove the earlier hypotheses of a supplied filled band, translation invariance, vanishing projection defect and commutation with every interval generator. We replace them by a finite word census and specify exactly what the census does and does not force.

## 1. The extra rule at a cut

Take one letter per path edge, enabled precisely when its F18 turn changes the subset. Include one distinguished empty step everywhere. Do **not** count a separate idle step for every missed edge. Count all rooted words of length $2m$ returning to their initial subset, across **all** subsets. Store no probabilities. Let $B_{ST}$ count one-step transitions, $R=B^m$ and $Z_r=\operatorname{tr} B^r$. Reversal makes $R$ symmetric. Cutting a closed word in half gives
$$
Z_{2m}=\sum_{S,T}R_{ST}^2.
$$
To read a marked transition $S\to U$, join two half words from $S,U$ to the **same** endpoint, one reversed. Their multiplicity is $\sum_T R_{ST}R_{UT}$. This is an explicit rule for reading open endpoints, not determined by the histogram of individual roots. Integer differences handle signs. The normalized response to any integer matrix $O$ is therefore
$$
\omega_{n,m}(O)=\frac{\operatorname{tr}(O B^{2m})}{Z_{2m}}.
$$
Linearity arises from marked counts. Positivity is the identity $\operatorname{tr}(O^{\mathsf T}O R^2)=\sum_{S,T}(OR)_{ST}^2$. Thus, after passing to ordinary scalars, the reading gives a positive state $\rho_{n,m}=B^{2m}/Z_{2m}$ with no input ensemble or metric on the sites. The counting basis and this positive functional permit the usual complex matrix implementation. The algebraic extension to complex entries uses conjugate transpose. This does not establish complex laboratory interference.

## 2. Selection and exact finite formula

On subsets the one-step count is
$$
B=I+A,\qquad A=\sum_{j=1}^{n-1}(D_{j+1}C_j+D_j C_{j+1})=d\Gamma(H)
$$
where $H$ has ones on the two adjacent diagonals. Each nonzero off-diagonal word is an actual hit of the appropriate pair actor. The free quadratic expression follows from deletion followed by insertion on adjacent sites. It was not the definition of the census.

Write $N=n+1$. Direct substitution using zero boundary values gives simple eigenpairs
$$
v_k(a)=\sqrt{2/N}\sin(\pi ka/N),\qquad E_k=2\cos(\pi k/N),\quad 1\le k,a\le n .
$$
The norms follow by summing a geometric series. Expand creators in this orthonormal basis. The CAR are unchanged, and $A$ is a sum of commuting occupation projections with coefficients $E_k$. Applying ordered mode creators to the empty subset gives the $2^n$ orthonormal occupation vectors by the relations. Thus the unique largest eigenvalue of $A$ is $L=\sum_{E_k>0} E_k=\csc(\pi/(2N))-1$, by the finite cosine sum. Every positive mode is occupied there and every negative one empty. This forces **half filling**. Write $\Omega_n$ for this pure state, $\Lambda=1+L$, and index the other vectors by the set $F$ of occupancy mistakes relative to this sea. Their costs are $d_F=\sum_{k\in F}|E_k|$. The exact relative weights are
$$
w_F=(1-d_F/\Lambda)^{2m},\qquad
D_{\rm tr}(\rho_{n,m},\Omega_n)
=1-\left(\sum_F w_F\right)^{-1}. \tag{1}
$$
Here $D_{\rm tr}=\|\cdot\|_1/2$. Since $d_F\le2L<2\Lambda$, only $F=\varnothing$ has unit weight for $m>0$. This proves finite-bank vacuum selection as $m\to\infty$. The term “vacuum” means the maximizing continuation vector, also the ground state if the physical Hamiltonian is $-E_0 A$, $E_0>0$. The sign and energy price in joules remain physical inputs.

The empty step can be weakened. For nonnegative linear blends $B=aI+bA$, $b>0$, positive $a$ breaks the tie of the extremal signs, independently of its size at fixed $n$. With no empty step, even words give the two opposite seas equally in the limit, and odd closed counts vanish. More generally a finite real symmetric word transfer selects this pure ray by even powers iff this ray is an eigenline of strictly largest absolute eigenvalue, by the spectral decomposition. This is the exact criterion in that class. Adding the same idle multiplicity everywhere is one economical implementation. The scale bounds below refer to $a=b=1$.

## 3. A moving observation window

For $2\le\ell\le n$ let $D_{n,m}(\ell)$ be the maximum trace distance between the restrictions of $\rho_{n,m}$ and $\Omega_n$ to a consecutive $\ell$-site block. Take the local CAR algebra. For these number-conserving states it gives the same reduced expectations as the contiguous occupation tensor block since exterior prefix signs cancel in even words and odd expectations vanish. For $m>0$,
$$
D_{n,m}(\ell)
\le e^{-4m/\Lambda}+
 \frac{2\ell}{N\sinh(4m/(\Lambda N))}
\le e^{-4m/\Lambda}+\frac{\ell\Lambda}{2m}. \tag{2}
$$
As even $n$ tends to infinity, including arbitrary integer sequences of widths and depths,
$$
\boxed{\quad D_{n,m}(\ell)\longrightarrow0
\quad\Longleftrightarrow\quad
\frac{m}{n\ell}\longrightarrow\infty .\quad} \tag{3}
$$
For $\ell=1$ the distance is identically zero by paired mode symmetry. Thus a flat single site cannot certify the vacuum.

**Proof of the upper bound.** Split off $d_F>\Lambda$. Complementation pairs each such term to $2L-d_F$ in the positive branch, with ratio at most $(1-2/\Lambda)^{2m}\le e^{-4m/\Lambda}$ (empty negative branch at $n=2$). For positive-branch mistakes at mode $k$, deleting the mistake increases the weight, with old/new ratio at most $\exp(-2m|E_k|/\Lambda)$. This is injective for fixed $k$. The magnitudes are $2\sin((2r+1)\pi/(2N))$ twice each for $0\le r<n/2$, at least $2(2r+1)/N$. The sum of the exponential bounds is at most $1/\sinh(4m/(\Lambda N))$.

A mode occupation vector restricts to a gauge-invariant quasifree state with covariance the restriction of its occupied projection. To see this, expand a normally ordered correlation in the occupied basis and use anticommutation. Only permutations of the same occupied labels survive, giving the determinant of pair contractions by multilinearity. On a block, changing one occupation changes the covariance by $\pm uu^*$ where $u$ is the part of that mode inside the block. The trace distance is **exactly** $\|u\|^2$. Indeed choose the first block direction along $u$. In the difference of the two determinant functionals only minors containing the first row and column survive, and they are $\pm\|u\|^2$ times minors of the common complementary compression. These are precisely the moments of $\pm\|u\|^2 (|1\rangle\langle1|-|0\rangle\langle0|)\otimes\rho_{\rm rest}$ in that ordering. Normally ordered words span all matrices. The zero-vector case is immediate. Here $\|u\|^2\le 2\ell/N$. Telescope each positive-branch configuration and average. The negative branch costs at most its mass. This gives (2). The same minor argument by differentiation along a segment and spectral decomposition of its tangent proves $D_{\rm tr}(\rho(C),\rho(D))\le\|C-D\|_1$ for any two gauge-invariant quasifree covariances. No assertion that the finite word mixture itself is quasifree is needed.

**Proof of necessity.** Denote the normalized mass of a mistake at mode $k$ by $p_k$. If the maximum tends to zero, each two-site bond expectation differs from its sea value by at most $2D_{n,m}(\ell)$. Hence
$$
\mathbb E d_F=L-\omega_{n,m}(A)=o(n).
$$
Here expectation denotes only a ratio of the derived spectral weights. Thus $G=\{F:d_F\le\Lambda/2\}$ has mass tending to one. For $F\in G$ missing a given mistake $k$, inserting it has weight ratio at least $\exp(-8m |E_k|/\Lambda)$ for large $n$, using $\log(1-y)\ge-2y$ at $0\le y\le1/2$. Consequently
$$
p_k\ge\frac{\Pr(G)}{1+\exp(8m|E_k|/\Lambda)} . \tag{4}
$$
If $m/(n\ell)$ stays bounded along a subsequence with bounded $\ell$, this bounds every $p_k$ away from zero, contradicting $\mathbb E d_F=o(n)$ since $\sum |E_k|=2L$.

For $\ell\to\infty$ the same argument forces a fixed positive lower bound on all $p_k$ with $|E_k|\le 3K/\ell$, for any fixed $K$. A localized test is essential because this band shrinks. In a block put a unit vector $u$ on the interior $\ell-2$ sites with Dirichlet sine envelope $\sqrt{2/(\ell-1)}\sin(\pi j/(\ell-1))$, $1\le j\le\ell-2$, times $e^{i\theta j}$, $2\cos\theta=2K/\ell$. Then
$$
\|(H-2K/\ell)u\|\le 2\pi/(\ell-1)
$$
by bounding the two shifted differences of the zero-extended envelope, each of norm $2\sin(\pi/(2(\ell-1)))$. Take $K=32$. At least half the spectral mass lies in $[K/\ell,3K/\ell]$ for large $\ell$, by the squared residual. Test the supported matrix $Q=(Huu^*+uu^*H)/2$. Its second quantization has norm at most $\|Q\|_1\le\|Hu\|\le(2K+8)/\ell$. The covariance of the word state is diagonal in the sine basis, with signed difference from the sea given by $-\operatorname{sign}(E_k)p_k$. Thus the absolute expectation difference of $d\Gamma(Q)$ is
$$
\sum_k |E_k|p_k|\langle v_k,u\rangle|^2
\ge \frac{K}{2\ell}\min_{|E_k|\le 3K/\ell} p_k.
$$
There is no cancellation from modes outside the band. Trace duality now contradicts vanishing distance on this block. This proves (3). For a singleton, exchanging positive and negative equal-magnitude mistake labels leaves every weight unchanged and their site intensities are identical. Their summed occupation is one on average.

## 4. Nontrivial global crossover

When $m/n^2\to\alpha\in(0,\infty)$, (1) has the limit
$$
\boxed{\quad 1-\prod_{r=0}^{\infty}
(1+e^{-\pi^2\alpha(2r+1)})^{-2}.\quad} \tag{5}
$$
Indeed $\Lambda/n\to2/\pi$. For fixed finitely many labels counted outward from the Fermi pair, expand the logarithm of $w_F$ to first order. Each label of index $r$ contributes $-\pi^2\alpha(2r+1)$ in the limit. Positive-branch terms are dominated by the summable product expansion with factors $e^{-c_\alpha(2r+1)}$ by the bound in Section 3. Negative-branch mass vanishes. At $\alpha=0$ the distance tends to one, since any fixed number of distinct one-mistake terms tend to one. At $\alpha=\infty$ it tends to zero by (2). These are limits of integer word ratios. They do not describe time evolution of an isolated quantum system.

## 5. Pass to the earlier modular interval without a supplied sea

The open-chain sea on sites $a,b$ has covariance
$$
P^{(n)}_{ab}=F_N(a-b)-F_N(a+b),\quad
F_N(t)=\frac{\sin(\pi t/2)}{2N\sin(\pi t/(2N))},\qquad F_N(0)=1/2.
$$
This follows by summing the positive sine modes. Let $P_\infty(t)=\sin(\pi t/2)/(\pi t)$ with the same value at zero. On a block of $\ell$ sites centered at $s$ let $d=\min(2s,2N-2s)$, and suppose $2(\ell-1)<d$. Then the reduced trace distance to the infinite sea is at most the right side of (2) **plus**
$$
\frac{\ell/N}{1-(\ell-1)/N}
+\frac{\ell/d}{1-2(\ell-1)/d}. \tag{6}
$$
To check this bound, factor out the sine numerators. Multiplication entrywise by $\sin(\pi(a\pm b)/2)$ contracts trace norm by writing it as a difference of two left and right unitary diagonal multiplications divided by $2i$. The analytic function $1/(2N\sin(\pi z/(2N)))-1/(\pi z)$ has removable origin and modulus at most $1/N$ on $|z|=N$. Indeed $|\sin(x+iy)|^2=\sin^2x+\sinh^2y$ and distance to the closest zero gives $|\sin(\pi z/(2N))|\ge\operatorname{dist}(z,2N\mathbb Z)/N$. For the reflected term expand the first reciprocal about $2s$ on the circle of radius $d/2$, where its modulus is at most $1/d$. The matrix with entries $((a-s)\pm(b-s))^j$ has trace norm at most $\ell(\ell-1)^j$ by binomial expansion into rank-one matrices. Apply Cauchy's coefficient bound, sum the two geometric series and use the covariance inequality in Section 3.

Consequently bulk blocks with $\ell=o(d)$ and $m\gg n\ell$ select the earlier [interval sea](../modular/THEOREM.md) in full reduced trace distance. The earlier modular theorem now applies by the triangle inequality. To preserve its **leading constant** at power $p=2$ or cubic-corrected $p=4$, it suffices that (2) and (6) be $o(\sqrt{\log\ell}/\ell^p)$ with $\ell\to\infty$. For example take central blocks, $n\gg\ell^{p+1}/\sqrt{\log\ell}$ and $m\gg n\ell^{p+1}/\sqrt{\log\ell}$. Those are sufficient, not asserted optimal. Trace distance alone gives no uniform bound on the logarithm near a kernel. The physical first law retains its support and calibration tests.
