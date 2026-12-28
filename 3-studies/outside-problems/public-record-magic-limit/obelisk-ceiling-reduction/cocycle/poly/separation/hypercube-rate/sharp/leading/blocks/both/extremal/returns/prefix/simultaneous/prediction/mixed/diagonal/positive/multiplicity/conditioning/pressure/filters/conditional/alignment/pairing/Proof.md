# A relative product approximation for long, sparse Pauli words

All expectations over letters mean independent draws with replacement. All logarithms are natural. The state is common to all queries. Measurements in the proof give a mathematical decomposition of its correlations. They are not extra operations in the original game.

## 1. A dimension-free theorem

Let a finite probability menu consist of Hermitian Pauli involutions $O_i$ on the same finite register. Put
$$
 \delta=\max_{i}\Pr_j[O_iO_j=-O_jO_i],\qquad
 b=\max_s\mathbb E_i|\operatorname{Tr}sO_i|.
$$
The maximum is over density matrices. Equivalently $b$ is the largest operator norm of a signed menu mean, or the maximum, over states and signings together, of its signed expectation. This follows by sign alignment and the variational principle. Take $0<b\le1$. For a word $w$ let $O_w$ be its ordered product, with empty product $I$. Use
$$
 F_j(s)=\mathbb E_{|w|=j}|\operatorname{Tr}sO_w|,\qquad
 A_j=\max_s F_j(s).
$$
The absolute value is the complex modulus. Also $A_j$ is the maximum over unit vectors of this absolute mean by convexity, and the maximum norm of a signed average of Hermitian phase-corrected words, by the same sign alignment. For individual complex word expectations retain the original phase throughout.

Fix integer $q\ge1$, $t\ge1$, and $0<h\le0.12$. Define
$$
 L=1+\ln(1+b^{-q}),\quad
 g=2h+L(1/t+q\delta)/h,\quad
 u=g/b+3q\delta/b^2,\quad
 d=tq\delta+qu,\quad d_*=tq\delta+u .
$$

**Simultaneous approximation.** If $d<1$, for every state $s$ there is **one** ensemble of states $s_H$ such that for every $1\le j\le q$,
$$
 \boxed{\mathbb E_w\left|
 \operatorname{Tr}sO_w-\mathbb E_H\prod_{i\in w}m_i(s_H)\right|
 \le \frac{d}{1-d}\,b^j,\quad m_i(v)=\operatorname{Tr}vO_i.}
$$
Products count occurrences. Use a uniform random integer in $[0,t-1]$, then take that many independent random letter measurements, retaining the resulting normalized state with its Born probability. This gives the claimed ensemble, with no dependence on the tested word, its order or a choice of pairing.

**Growth of the absolute means.** For every $j$, $A_j\ge b^j$ by expanding the $j$th power of an aligned signed mean on its extremal eigenvector. If $d<1$, $A_j\le b^j/(1-d)$ for all $j\le q$. Even if $d\ge1$, when $d_*<1/2$,
$$
 \boxed{ b\le A_j^{1/j}\le b/(1-2d_*)\quad(1\le j\le q).}
$$
The latter allows exponentially larger degrees. If $\delta=0$ the menu is simultaneously diagonalizable, so the product mixture is exact for all lengths by using its common eigenstates.

## 2. Measuring an edge without paying unit absolute error

Take $b\le a\le1$ and $\Lambda=\max_{0\le j\le q} A_j/a^j\ge1$. At a tail length $l<q$ set $\eta=a^l$. Correct the phase of each tail to a Hermitian involution $R_w$, multiplying by 1 or $\mathrm i$. Let $x=\operatorname{Tr}v R_w$. Use the even potential
$$
 \phi(x)=(\eta+|x|)\ln(1+|x|/\eta),\qquad
 0\le\phi(x)\le L|x|\quad (|x|\le1).
$$
The second bound uses $\eta\ln(1+|x|/\eta)\le|x|$. The average potential at every state is at most $L\Lambda\eta$.

If the next letter commutes with $R_w$, measure it. Let $p,1-p$ be the two probabilities and $z_+,z_-$ the two posterior tail means. Then
$$
 x=pz_++(1-p)z_-,\quad C=\operatorname{Tr}vO_iR_w=pz_+-(1-p)z_-,\quad m_i=2p-1.
$$
Impossible branches can be assigned arbitrary means. The gain satisfies
$$
 \mathbb E\phi(z)-\phi(x)\ \ge\ h|C-m_i x|-h^2(\eta+|x|).
$$
Indeed for $|s|\le0.12$ the scalar supporting inequality is
$$
 \phi(y)\ge\phi(x)+(D(x)+s)(y-x)-s^2(\eta+|x|),
 \quad D(x)=\operatorname{sign}(x)(1+\ln(1+|x|/\eta)),
$$
using the positive sign at zero. Apply $\ln v\le v-1$ at $v=(\eta+|x|)e^s/(\eta+|y|)$ and $e^s\le1+s+s^2$ for the nonnegative branch. Reflect for the negative branch, using $|y|\ge\pm y$. Use opposite tilts on the two outcomes and choose their orientation to align the covariance. The [Lean proof](Probe.lean) derives this inequality including the gain, sign changes and the zero case.

For each fixed tail the probability of anticommutation is at most $l\delta$ by a union bound. The potential loss there is at most its old value. Averaging the gain over letters and tails gives
$$
 \Delta\Phi_l\ge hV_l-(2h^2+q\delta L)\Lambda\eta,
$$
where $V_l$ is the mean absolute covariance on commuting pairs only, with zero contribution for the rest. Sum over the first $t$ measurements in expectation. Nonnegative initial potential and the terminal cap give
$$
 \mathbb E_H V_l(s_H)\le g\Lambda a^l.
$$
All lengths use exactly the same history law. In particular this estimate has the scale of the tail, however small that scale is.

## 3. The noncommuting terms and removal of conditioning

For a fixed unitary $U$ and length $m$,
$$
 \mathbb E_w|\operatorname{Tr}v U O_w|\le 2 A_m.
$$
Split $vU$ into its Hermitian real and imaginary parts. Each has trace norm at most one. Its positive and negative parts give the asserted bound by normalization. This step permits an arbitrary fixed prefix, including a product of two letters.

For $j=l+1\ge2$, failure of the first letter to commute with the tail requires an anticommuting pair with one of the $l$ positions. Fix those two letters, move them to the front up to a phase, average over the other independent letters, and apply the previous inequality. Thus the contribution from the full word there is at most $2l\delta A_{j-2}$. For fixed tail, average $|m_i|$ over the bad first letters. This is at most $l\delta$. Hence the product contribution is at most $l\delta A_{j-1}\le l\delta\Lambda a^{j-2}$. Combining these estimates with §2 yields
$$
 \mathbb E_{H,i,w}|\operatorname{Tr}s_H O_i O_w-m_i(s_H)\operatorname{Tr}s_H O_w|
 \le \Lambda a^j u.
$$
For $j=1$ the difference vanishes.

Write $D_j$ for the average absolute discrepancy **inside** the history expectation between the conditional word and product of its conditional one-letter means. Independence of the first label and the tail and the uniform single-letter bound give
$$
 D_0=0,\quad D_j\le bD_{j-1}+\Lambda a^j u,\qquad D_j\le j\Lambda a^j u .
$$
In a nonselective random measurement the expected original ordered word is multiplied by $1-p_w$, where $p_w\le j\delta$ is its anticommutation probability. This follows by replacing the state by $(v+O_i v O_i)/2$ and averaging. Averaging over random history length changes each original expectation by at most $tq\delta$ times its modulus. The discrepancy after averaging over histories is therefore at most
$$
 (tq\delta+ju)\Lambda a^j.
$$
Set $a=b$. Since the product mixture has average absolute value at most $b^j$, we have $\Lambda\le 1+d\Lambda$. This proves the simultaneous estimate and the absolute upper bound.

For the rooted version only apply the first-letter estimate once. It gives
$$
 F_j(s)\le tq\delta\Lambda a^j+b A_{j-1}+u\Lambda a^j.
$$
If $a=b/(1-2d_*)\ge1$ the conclusion is immediate. Otherwise a positive index attaining $\Lambda$ would imply $1\le b/a+d_*=1-d_*$, impossible. Hence $\Lambda=1$. The proof does not require moment convexity of $A_j$.

## 4. The cube and the balanced state

Use the [parent normalization](../Proof.md). The odd incidence cube has $M=2^{r-1}$ vertices per side, $N=Mr$, $D=2^M$, $b=B/\sqrt r$ with $B$ the maximal scaled norm. For uniform incidence letters
$$
 \delta=2(r-1)(r-2)/(Mr)\le2r/M,\qquad
 e^{-1/2}/\sqrt r\le b\le 1.64847/\sqrt r .
$$
Only constant-order bounds on $B$ are needed. Let $L_0=1+\ln(1+(\sqrt{er})^q)$, $\delta_0=2r/M$, $b_0=1/\sqrt{er}$. Use
$$
 t=\lceil (L_0/(b_0^2\delta_0^2))^{1/3}\rceil,\quad
 h=\sqrt{L_0(1/t+q\delta_0)/2}
$$
for the simultaneous estimate. Then $d=o(1)$ whenever $q^4 r^2\ln r=o(M)$. For the rooted estimate replace $\delta_0^2$ inside $t$ by $(q\delta_0)^2$. Then $d_*=o(1)$ whenever $q^2 r^2\ln r=o(M)$. Both choices eventually satisfy the tilt bound in their stated regimes. For instance the leading simultaneous error is $O((q^4 r^2\ln r/M)^{1/3})$, with the square-root term $O((q^4 r^2\ln r/M)^{1/2})$ and smaller terms. Thus any fixed exponent below $1/4$ in $q=M^\alpha$ permits relative approximation, and any below $1/2$ permits the rooted conclusion. These are sufficient exponents.

Take the actual maximizing balanced state $s=T^{k+M}/\operatorname{Tr}T^{k+M}$, $k=Mr$, $T=\sqrt r\,\mathbb E O_i$ with the maximizing signs absorbed. For every even $j$,
$$
 \mathbb E_w\operatorname{Tr}sO_w/b^j\ge 2^{-j/(r+1)} .
$$
This follows by consecutive even-moment log-convexity and the dimension bound as in [the four-bit calculation](../Local.md). Consequently the absolute minus real signed mean, divided by $b^j$, is at most $1/(1-d)-2^{-j/(r+1)}$. For even $j=o(r)$ it vanishes. For four edges the three ordered pairings use the same latent product $m_i m_j m_k m_l$ inside the same history. Their mean pairwise absolute discrepancies are bounded by $2d b^4/(1-d)$ by exchangeability of the sampled labels. This statement concerns four-letter expectations, not products of two independently averaged two-letter expectations. In the latter case a shared latent history matters. There is no claim about adversarially selected tuples.

The condition can also be imposed on the normalized ratios in [the preceding study](../Local.md). For $j$ pairwise isolated edges the endpoint determines the matching uniquely. The coefficient of this endpoint in the balanced power divided by its identity coefficient, in modulus, equals the absolute correlator. The contribution of all nonisolated words is at most $2\binom{j}{2}(2r/M)A_{j-2}$ by the fixed-prefix bound. Thus for every even $2\le j=o(r)$ the average of these ratios over isolated ordered words, divided by $b^j$, tends to one. Either retaining the uniform denominator or conditioning on isolation gives the same limit. This extends the two-edge readout to many orders.

## 5. An actual obstruction to extending the theorem to every length

For a Haar random pure state in dimension $D$ and any traceless Hermitian Pauli, the squared and fourth moments of its expectation are $1/(D+1)$ and $3/((D+1)(D+3))$. To see this directly, normalize independent standard complex Gaussians. Each squared modulus is exponential. Summing the two groups of $D/2$ coordinates and taking their ratio to the total gives density proportional to $(1-x^2)^{D/2-1}$ for the difference $x$ of the two masses. Integration by parts gives the moments. Hölder then gives an absolute mean at least $1/\sqrt{3(D+1)}$. Scalar Paulis have modulus one. Averaging over words and states proves
$$
 A_q\ge 1/\sqrt{3(D+1)}.
$$
Hence if $q\sim c M/\ln r$, $c>\ln 2$, then
$$
 \ln(A_q/b^q)\ge (c-\ln 2+o(1))M/2,\qquad A_q^{1/q}/b\longrightarrow\infty .
$$
Every mixture of products of physical one-letter mean vectors has absolute mean at most $b^q$. This supplies a genuine failure of both approximations in the long-word regime. The obstruction is for unrestricted test states. It does not assert a violation by the particular balanced power, or an advantage in the single-edge game. The transition between the two proved regimes remains open.
