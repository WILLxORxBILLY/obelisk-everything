# How many phases buy one more bit of accuracy?

[Report](README.md) · [Exact checks](waiting.py) · [Replay result](waiting.log) · [Data](waiting.json)

## Sharp asymptotic answer

Use the [sign experiment of report 19](../signed/WaitInformation.md). Keep the unmarked names independent, the disjoint parser synchronized, and the attempt clock at one. Assume the future unmarked draws have their independent law at each selected start. Condition on a selected start of one active name of probability $p$ ($3/620$ for all-ready). Then $T\ge1$ is the next wait, $w_t=p u^{t-1}$ with $u=1-p$, $Z=pT-1$, $X$ is a fair starting sign and $E[XZ]=m$ its required held mean. $F$ is the whole future **name** path. Grant real edge probabilities. Count all hidden source phases governing the future after the start, including any retained information that changes that law. Postprocessing the output by an external parser costs no source phases. A private slot that governs generation counts.

For fixed $0<|m|<\min_c E|Z-c|$, let $\Delta_h$ be the infimum of $I(X;F)-\mathcal I_p(m)$ in bits over homogeneous hidden Markov edge sources with at most $h$ phases. Require the exact two moments. Use the logistic slope $b$ in report 19. Then
$$
\boxed{\ \ln\Delta_h=-4p|b|h^2+O_{p,m}(h),\qquad
h_{\min}(\epsilon)=\sqrt{\frac{\ln(1/\epsilon)}{4p|b|}}+O_{p,m}(1).\ }
$$
Here the resource is phase cardinality. With $B$ bits, set $h=2^B$. Transition precision, coin generation and reversible receipts have separate costs. The constants can be very large. At zero, one independent phase attains the minimum. At a feasibility endpoint the median threshold with tie splitting only needs a finite counter. The asymptotic is for fixed interior nonzero bias.

Exchange signs if necessary so $m>0$. Put $r=e^{-2bp}\in(0,1)$ and $v=e^{-2a+2b}r$. The minimizing chance of $+$ at $t$ is $q_t=1/(1+v r^{t-1})$. For any feasible conditional chance $q(F)$ the excess is exactly $E\,\mathrm{KL}_2(q(F)\Vert q_T)$ by cancellation of the two affine terms.

## A bound on every source

Write $A_h=\prod_{k=0}^h(1+v r^k)$ and $R_h=\prod_{k=1}^h(1-r^k)$. Then
$$
\Delta_h\ \ge
\frac{2p u^{4h}v^{2h}r^{2h(h-1)}R_h^8}{(h+1)^3 A_h^4\ln2}.
$$
Indeed the joint positive-start and first-hit probabilities are $\alpha Q^{t-1}f$ with $Q$ the miss matrix. This holds even in the presence of other marked names after marginalizing their marks. Their Hankel matrix on $t=1+i+j$, $0\le i,j\le h$, has rank at most $h$. The target is $B_{ij}=p u^{i+j}/(1+v r^{i+j})$. Report 19's rank estimate gives $2/((h+1)p\ln2\,\|B^{-1}\|_2^2)$ by conditional Jensen, the binary divergence bound and Frobenius distance.

Set $D_i=\prod_{k\ne i}(r^i-r^k)$ and $G_i=\prod_{k=0}^h(1+v r^{i+k})$. Directly
$$
(B^{-1})_{ij}=\frac{(-1)^h G_iG_j}{p u^{i+j}(1+v r^{i+j}) v^h D_iD_j}.
$$
Remove row and column scales. Interpolate the $j$th unit vector at $x=r^i$ by $G_j\prod_{k\ne j}(x-r^k)/(D_j\prod_k(1+v r^k x))$. Its partial fractions give the formula. Now
$$
|D_i|=r^{hi-i(i+1)/2}R_iR_{h-i}\ge r^{h(h-1)/2}R_h^2.
$$
Bound the norm by $h+1$ times the largest entry. Both products in the bound have finite positive limits.

## An approximation with twice as many exact moments as modes

Fix $L\ge3$ once so $d=v r^{L-1}$ is sufficiently small in terms of $r$. For $T=L+n$ the target negative chance is
$$
y_n=\frac{d r^n}{1+d r^n}=\Lambda(x^n),\qquad
\Lambda(f)=\sum_{j\ge1}(-1)^{j-1}d^j f(r^j).
$$
For even $K$ we construct $\widehat y_n=\sum_{j=1}^K W_j\xi_j^n$, exact through $n=2K-1$. The signs alternate but the machine will be positive.

Write $P_{\rm base}(x)=\prod_{j=1}^K(x-r^j)$, $Sf(x)=f(rx)$, $H_j=\prod_{i=0}^{K-1}(1+d r^{i+j})$. Take the monic polynomial
$$
P(x)=H_K^{-1}\prod_{i=0}^{K-1}(I+d r^i S)P_{\rm base}(x)=\sum_{j=0}^K P_j x^j.
$$
The key rational identity is
$$
\sum_{j=0}^K\frac{P_j r^j}{1+d r^j z}
=\frac{d^K r^{K(K+1)/2}R_K}{H_K}
 \frac{\prod_{i=0}^{K-1}(z-r^i)}{\prod_{j=0}^K(1+d r^j z)}.
$$
Multiply through and evaluate at the $K+1$ poles. This gives
$$
P_j=(-1)^{K-j}r^{(K-j)(K-j+1)/2}R_K H_j/(R_j R_{K-j}H_K).
$$
This is precisely the coefficient above by expanding $P_{\rm base}$ (or induction in $K$). At $z=r^i$, multiply by $d r^i$ to get $\Lambda(x^iP)=0$ for $0\le i<K$.

**Real roots uniformly in order.** Choose $\delta>0$ so $(1+\delta)r<\min(1-\delta,\sqrt r)$ and put $\tau=r/(1-\delta)<1$. At $x=r^j(1\pm\delta\tau^{K-j})$ the ratio $|P_{\rm base}(r^a x)/P_{\rm base}(x)|$ is uniformly bounded for every integer $a\ge1$. Indeed for factors $\ell<j$ bound each numerator by $r^\ell$, for $\ell>j$ by $\tau x$, and at $j$ by $(1+\delta)r^j$. The $K-j$ factors $\tau$ cancel the same power at $j$ in the denominator. The remaining denominator ratios cost at most the reciprocal of
$\prod_{k\ge1}(1-(1+\delta)r^k)(1-r^k/(1-\delta))>0$.
All nonidentity shifts have total coefficient $H_0-1=O_r(d)$ before normalization. Thus $P$ has the signs of $P_{\rm base}$ at all endpoints. Exactly one root $\xi_j$ lies in each disjoint bracket.

**Weights.** Let $\ell_j(x)=P(x)/((x-\xi_j)P'(\xi_j))$ and $W_j=\Lambda(\ell_j)$. Polynomial division by $P$ and interpolation of the remainder prove exactness through degree $2K-1$. In particular $W_j=\Lambda(\ell_j^2)$. We claim
$$
 W_j=(-1)^{j-1}d^j(1+O_r(d))
$$
uniformly. Root separation gives $|P'(\xi_j)|\ge c_r r^{Kj-j(j+1)/2}$ for some $c_r>0$. Factor out the larger root from each difference. The ratios of smaller to larger are at most $r^{|i-j|}(1+\delta)/(1-\delta)$, and $\prod_{i<j}(\xi_i/r^i)\ge\prod_{k\ge0}(1-\delta\tau^k)>0$. For the remaining factors $(\xi_j/r^j)^{K-j}$ is bounded away from zero since $(1-\delta\tau^n)^n\to1$. For $l\ne j$, $|r^l-\xi_j|\ge c'_r r^j$. In $P(r^l)$ all shifts $a\le K-l$ vanish and later ones satisfy $|P_{\rm base}(r^{l+a})|\le r^{K(K+1)/2}$. The coefficient of shift $a$ before normalization is at most $d^a/(a!(1-r)^a)$. Hence
$$
|\ell_j(r^l)|\le C_r r^{(K-j)(K-j+1)/2}d^{\max(K-l+1,0)}\qquad(l\ne j).
$$
Summing over $j\ne l$ and using $\sum_j\ell_j=1$ gives $\ell_l(r^l)=1+O_r(d)$ for $l\le K$. In the square formula the other terms total $O_r(d^{K+1})$ by geometric summation. This proves the claim.

**Error.** Set $D=d^{K+1}r^{K(K+1)}$. Multiply $\sum_{n\ge0}(y_n-\widehat y_n)z^n$ by $\prod_j(1-\xi_j z)=z^K P(1/z)$. Starting at degree $K+i$ for $i\ge0$ the coefficient is $\Lambda(x^i P)$. By the rational identity it vanishes through degree $2K-1$, has value $(-1)^K D R_K^2/(H_K^2(1+d r^{2K}))$ at $2K$, and is bounded in modulus by $D r^{i-K}$ for $i\ge K$. Choose $(1+\delta)r<s<\sqrt r$. The inverse product has nonnegative coefficients summable at $1/s$ uniformly in $K$ because $\xi_j\le(1+\delta)r^j$. Thus
$$
|y_{2K+l}-\widehat y_{2K+l}|\le C_r D s^l\quad(l\ge0).
$$

## Positive machine, exact constraints and a single trajectory

Count backwards from the next occurrence. At $T=1,\ldots,L-1$ use one phase each. Each intervening miss increments the counter until $L$. On entry to $L$, select pair $j,j+1$ for odd $j$ with probability $W_j$. Send unused probability to a common dead state. The weight bounds give $\sum_{j\ {\rm odd}} W_j<1$ and $0<-W_{j+1}/W_j<1$ for small enough $d$. In a pair start alive, also flagged with probability $-W_{j+1}/W_j$. On each further miss survive with probability $\xi_j$, and conditional on survival keep an existing flag with probability $\xi_{j+1}/\xi_j$. A lost flag never returns. Emit negative iff alive and unflagged. This contributes $W_j\xi_j^n+W_{j+1}\xi_{j+1}^n$ using **two** phases per pair. In total $h=L+K$.

Before $L$ use target negative chances, adjusting only the first two. Write $e_t$ for the tail error (approximate minus true) and $E_j=\sum_{t\ge L}w_t t^j e_t$. Add $(E_1-2E_0)/w_1$ and $(E_0-E_1)/w_2$ respectively. Both moments are then exact. The corrections are $O_{p,m}(K D)$ and the original probabilities strictly interior. For all sufficiently large $K$ these are valid. Bound binary divergence by squared error divided by target variance times $1/\ln2$. The early contribution is $O_{p,m}(K^2D^2)$ and the tail at most
$$
C_{p,m}D^2 r^{-2K}\sum_{l\ge0}(s^2/r)^l.
$$
Hence the log upper bound is $2 K^2\ln r+O_{p,m}(K)$. Round $h-L$ down to even. Together with the inverse bound this proves both asymptotics.

Generate independent names in reverse, resetting after each occurrence of this name. Its sign is emitted from the current phase before reset. Complete ranks uniformly within each sign, and draw unrelated marks independently. In stationarity reverse each labelled edge of probability $M_{ab}(x)$ to $\pi_a M_{ab}(x)/\pi_b$ from $b$ to $a$ on positive-mass states. Stationarity gives stochastic rows and telescoping gives every desired forward cylinder probability. Equivalently, conditional on names each successive interarrival interval uses independent coins. Thus the starting sign conditional on the **whole** future has exactly this wait kernel. Selection uses the slot and earlier names only. Start the external parser fresh. The independent name and slot chain is ergodic in stationarity, and adjoining independent coins and taking this shift factor preserves ergodicity. Conditioning its initial slot to be fresh has positive probability, so almost sure occupation conclusions survive. No extra information term enters the upper bound.

**Several active names.** For the original parser one can avoid multiplying phase counts. Generate a fresh name, its mark, intervening misses and the closing hit as a block. For selected name $i$ write $\beta$ for its reverse reset row, $U$ for the stochastic miss transition and $g_x$ for the emission column of starting sign $x$. Its reverse stationary row satisfies $\pi=p\beta+u\pi U$. Start the forward block in phase $a$ with sign $x$ with joint probability $\pi_a g_x(a)$. From $a$ close with probability $p\beta_a/\pi_a$, else follow miss edges of probabilities $u\pi_b U_{ba}/\pi_a$ to $b$. Miss names are drawn independently conditional on missing $i$. Telescoping gives exactly $p u^{t-1}\beta U^{t-1}g_x$ for a sign and wait. Use independent fair active signs on all nonstarts. Forgetting marks concatenates precisely the successive independent-name stopping blocks. Uniform completions within signs preserve the original one-letter raw law on all 4,382 words.

This uses one fresh phase, one per name requiring no tilt, and $h_i$ addressed phases per tilted name. Regeneration at fresh with finite mean gives a stationary ergodic path and the same limits from synchronized fresh. These sources use supplied transition laws. Reversing stationary probabilities provides a forward stochastic generator and leaves the physical cost of recording discarded branches separate.

## Sharp joint cost even with shared hidden phases

Let $J$ consist of the $a\ge1$ active names with nonzero interior tilts, orienting each sign independently. Assume the remaining active names have target zero. Use any fixed positive averaging weights for the per-start excesses, including the original $1/8$. Let $\Delta_H^{\rm joint}$ be the infimum for a **single** $H$-phase source, counting every private parser state governing the law. Put
$$
\gamma_i=4p_i|b_i|,\qquad \Gamma=\Big(\sum_{i\in J}\gamma_i^{-1/2}\Big)^{-2}.
$$
Then
$$
\boxed{\ \ln\Delta_H^{\rm joint}=-\Gamma H^2+O(H).\ }
$$
The block construction with $h_i=H\sqrt{\Gamma/\gamma_i}+O(1)$ gives the upper bound after reserving the fixed overhead. In particular eight equal-magnitude tilts with the same $p$ divide the single-name coefficient by 64.

**Lower bound.** Write $0$ for the event that a name misses every member of $J$, of probability $\lambda>0$ thanks to the flat names. Use $Q$ for the sum of all such edge matrices divided by $\lambda$. Put $f_j$ equal to the outgoing probability column of name $j$ divided by $p_j$, minus that of event $0$ divided by $\lambda$. Let $\alpha_i$ be the subprobability phase row on a positive sign conditional on a selected start of $i$.

For $t=1+k+l$, the factorization
$$
G_{ik,jl}=\alpha_i Q^k Q^l f_j
$$
reads the difference of positive sign probabilities on two future cylinders. Both have $t-1$ initial neutral letters. The terminal event is $j$ versus $0$. Write $q_i(t)$ for the oriented logistic target of name $i$. The target contrast is zero if $i\ne j$, since neither event hits $i$. For $i=j$ it is
$$
g_i(t)=q_i(t)-E\,q_i(t+T_i)
$$
with an independent geometric $T_i$. If the actual average excess is $\Delta$, the divergence inequality and conditional Jensen bound every entry error by $C\lambda^{-(t-1)/2}\sqrt\Delta$. This uses the whole future information objective. A wait-only divergence would miss the conditioning cost.

Choose positive integers $n_i=H\sqrt{\Gamma/\gamma_i}+O(1)$ summing to $H+a+1$. Take rows $0\le k<n_i$ and columns $0\le l<n_j$. Form the matrix
$$
B_{ik,jl}=\sum_{b=l}^{n_j-1}\alpha_i Q^{k+b}(I-u_j Q)f_j
 + \mathbf1_{i=j} q_i(1+k+n_j),\qquad u_j=1-p_j.
$$
The first term still factors through $H$ phases. The last adds rank at most $a$, hence $B$ is singular. By memorylessness $g_i(t)-u_i g_i(t+1)=q_i(t)-q_i(t+1)$. Thus the target telescopes to a block diagonal matrix with entries $\mathbf1_{i=j}q_i(1+k+l)$. Its distance to $B$ in operator norm is at most $\exp(O(H))\sqrt\Delta$ by the entry bound, summation and dimension. Each unweighted Cauchy block has least singular value at least $\exp(-\gamma_i n_i^2/2-O(H))$ by the inverse formula with row and column scales removed. Taking a unit kernel vector of $B$ gives the claimed lower bound. Even arbitrarily shared phases cannot improve the leading coefficient.

[Checks](waiting.log) include rational root brackets, weights and first errors at $r=1/2,d=1/64$ independent of the all-ready illustration. A rational three-name check recovers exact rank 12 even with arbitrary continuation beyond the required logistic samples. Removing the neutral subtraction leaves cross terms. At $K=2,d=1$ the roots there become nonreal, so discarding the small-tail condition fails. A separate rational two-mode example at $p=1/2$ verifies the forward block law and fairness. The data reuse rounded report 19 slopes for $p=3/620$. The illustrated limiting $\log_2$ coefficients are approximately $-0.00626916$ for $m=1/5$ and $-0.0000347545$ jointly for the [report 18 witness](../signed/atlas/information.json). These are large-memory limits. The latter uses the original eight active names, with their individual means. It does not reassign the repaired outputs.
