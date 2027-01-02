# How far to refine a noisy interval

The spectral correction changes the refinement policy. This is a consequence of a competition between **two distinguishable errors**. Their trace distances do not simply add.

## 1. An asymptotic experiment at the cost boundary

Use the independent-mode attenuation in [Thermodynamics](THERMODYNAMICS.md), whose state is denoted by $\rho_n^\epsilon$. Choose approximation $j=0,1$ and take $p=2j+2$, $K=K_{Y_p}$. Set
$$
s_n=\frac{\sqrt{K\log n}}{n^p},\qquad
\lambda_n=n\epsilon/2,\qquad x_n=\lambda_n/s_n .
$$
Let $\phi,\Phi$ be the standard normal density and distribution function. Along **every** sequence $n\to\infty,\ \lambda_n\to0$,
$$
D_{\rm tr}(\rho_n^\epsilon,\sigma_n^{(j)})
\sim s_n\,G(x_n),\qquad G(x)=\phi(x)+x\Phi(x). \tag{10}
$$
For example, the error has its clean equivalent iff $\epsilon=o(\sqrt{\log n}/n^{p+1})$. This preparation requirement strengthens from a power three to a power five when the cubic correction is used.

**Proof.** Take a large fixed logarithmic window as in (2). Under either clean state the probability of any nondominant occupation outside is $o(s_n)$ by choosing the window large enough. Replace those tails by the same deterministic string at this cost. Applying attenuation to the exact product is equivalent to flipping each bit independently with probability $\epsilon/2$. This channel contracts trace distance on these commuting laws. Suppress flips inside the window at cost $O(\epsilon\log^2 n)=o(\lambda_n)$ when positive, zero otherwise. With $m=O(\log^2 n)$ retained modes, the mass escaping the dominant exterior string is
$u_n=1-(1-\epsilon/2)^{n-m}=\lambda_n+o(\lambda_n)$.
On that string the likelihood ratio relative to the approximation is $(1-u_n)L_n$, where $L_n$ is the clean window likelihood ratio. The escaping mass has disjoint support. Total variation equals the **deficit** under the approximation, hence up to $o(s_n+\lambda_n)$ it is
$$
\mathbb E_\sigma [1-(1-u_n)L_n]_+ .
$$
The proof of (2) gives $(L_n-1)/s_n\Rightarrow N(0,1)$ with uniformly integrable absolute values, by its $L^1$ linearization and the bounded second moments of the linear part. If $x_n\to x$ finite, the normalized deficit tends to $\mathbb E[x-Z]_+=G(x)$. If $x_n\to\infty$ the deficit differs from $u_n$ by at most $\mathbb E|L_n-1|=O(s_n)$. This proves (10) by subsequences since $G(x)$ is comparable to $1+x$ on the nonnegative axis. For the iff claim, failure of $\lambda_n\to0$ already rules out the clean equivalent by the earlier threshold theorem. At identical covariance, the whole-preparation mixture costs only $O(\epsilon)$ extra, hence retains the clean equivalent throughout the bounded-$x_n$ regime.

## 2. The optimal size

Let $\epsilon\downarrow0$ be a fixed device imperfection across candidate sizes. Write $x_*$ for the unique positive root of
$$
x_*\Phi(x_*)=p\phi(x_*).
$$
Define $N_\epsilon$ by the large solution of $\epsilon N_\epsilon^{p+1}=2 x_*\sqrt{K\log N_\epsilon}$. Then an asymptotically optimal growing size satisfies $n/N_\epsilon\to1$, where
$$
N_\epsilon\sim
\left(\frac{2x_*\sqrt{K}}{\epsilon}
\sqrt{\frac{\log(1/\epsilon)}{p+1}}\right)^{1/(p+1)} .
$$
The optimization is among refining sequences, excluding trivial fixed one-site blocks. For $n/N_\epsilon\to r\in(0,\infty)$ the scaled loss divided by $s_{N_\epsilon}$ tends to $r^{-p}G(x_*r^{p+1})$. Differentiating gives the sign of $x\Phi(x)-p\phi(x)$, strictly increasing from negative to positive. For $r\to0$, $s_n/s_{N_\epsilon}\to\infty$ (bound the ratio first at any fixed small fraction by eventual monotonicity). For $r\to\infty$ use either $\lambda_n/s_{N_\epsilon}\to\infty$ in (10) or the positive threshold distance along a subsequence. This also proves optimality against arbitrary oscillating schedules. For a hard accessible cap $n\le n_{\max}$ with all smaller sizes feasible and $n_{\max}\to\infty$, use $\min(n_{\max},N_\epsilon)$ up to rounding. If the cap is asymptotically much smaller, the whole accessible growing range has $x_n\to0$ and the clean asymptotic is decreasing.

## 3. From rail service to a physical test

**Measure ledger.** $K_m$ counts separated registers. The signed change per settled step is $n-1-2m$. Each orbit costs two notifications and one final reset, yielding $M=3n(n-1)/2$ positive F19 passages. The observation bank needs two comparisons and one Boolean product per orbit per full read. The four-bin native source uses six such products and a three-bit fold with 18 XORs and 12 more products per row. Its separate ideal tests, supplied addresses, incidence checks, code generation, duplicated runs and proof search are verification costs. A row is a modeled cut. The evaluator shares expressions and does not clock physical passages. Reading the polynomial alone incurs none of those physical controls and does not implement the protocol.

**Dimensional ledger.** Import the [two-reference service assumptions](../PHYSICS.md) only if a passage really is an accepted request, with both references installed, all prefix losses between successes bounded by $-447\log(.9999)$, and the same gain, cap, startup and equipment promises. Then radius exceeds $0.119$ between contacts. The guaranteed service provision is at most $59+447M$ attempts including startup. For metered per-attempt bounds $0<w_-\le w_i\le w_+$ in joules, and a separate itemized budget $W_{\rm extra}(n)$, the necessary inequality is
$$
M w_- + W_{\rm extra}(n)\le W .
$$
Reserving $(59+447M)w_++W_{\rm extra}(n)$ suffices for the work ledger with valid upper bounds and service promises. For constant extras the necessary cap is
$\lfloor(1+\sqrt{1+8(W-W_{\rm extra})/(3w_-)})/2\rfloor$
when $W\ge W_{\rm extra}$. Price time separately in seconds, including idle losses, with the same accounting for serialized acts. Extras include provisioning, preparation of the many-body state, routing and acknowledgments, keeping coherence, additional reads, phase probes, resets external to the counted bank, analysis, rejected trials outside the service and every repeated specimen. Unknown extras prevent a numerical device benchmark. The rail radius is **not** a covariance contrast. Equating them would invalidate the policy.

**Additional physical hypothesis.** For one homogeneous channel suppose an independently calibrated null frame and transverse area give $A T_{kk}=\mathcal P/c$ with signed power $\mathcal P=(E_0^2/\hbar)J$ directed into the specified slab. Here $c$ is the physical signal speed in that identification. This is extra, since a two-direction energy current measures a difference of flows while a null projection may select one. Equal counterpropagating beams can have zero current with nonzero projected stress. Under that identification, the support, stationarity and conformal assumptions of [the original null test](../PHYSICS.md), and the externally normalized length $L$, the center condition becomes
$$
2\eta_A A_*/L^2=2\pi E_0^2 J/(\hbar^2 c^2).
$$
The normalization here uses nats, lengths in meters, $\eta_A$ in inverse square meters, $\hbar$ in joule seconds. With $r$-bin boxes and pointwise count error $e$, allow $4\eta_A A_* e/(r^2L^2)$ on the left and $2\pi E_0^2|\Delta J|/(\hbar^2 c^2)$ for current error on the right, plus calibration and model errors. The exact frozen 111 probe gives $J=4i\langle[K_X^0,K_Y^0]\rangle/\pi^2$. A state-dependent probe needs the additional tests in [Current](CURRENT.md). Equating a geometric modular coefficient from one experiment with that of another is itself a hypothesis. A residual outside the allowances rejects the conjunction. The count record and its optimal size supply neither a gravitational constant nor a vacuum selection principle.
