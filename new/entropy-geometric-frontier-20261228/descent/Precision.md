# Can the waiting optimum survive a precision budget?

[Report](README.md) · [Rational controls](precision.py) · [Output](precision.log) · [Data](precision.json) · [Real-phase theorem](../carrier/Waiting.md)

## Two resources and a sharp order law

Keep report 20's disjoint parser. At a selected start of name $i$ the unmarked future names have their independent law, the starting sign $X$ is fair, and $E[X(p_i T-1)]=m_i$, where $T$ counts through the first return. Charge the excess in $I(X;\text{future names})$ over the logistic minimum, averaged with fixed positive weights. Use a homogeneous hidden Markov source with at most $h$ phases, including any slot affecting generation. Assume **rational** name probabilities and rational held biases. The active biases are zero or strictly interior, with at least one nonzero. For the eight original addresses $p_i=3/620$. No distribution is inferred from the available turns.

Let $J$ index the nonzero biases, $b_i$ be the logistic slopes and
$$
\gamma_i=4p_i|b_i|,\qquad \Gamma=\Big(\sum_{i\in J}\gamma_i^{-1/2}\Big)^{-2}.
$$
An edge includes its output symbol. Count the bits $B$ of a **common denominator** $D\le2^B$ for all edge probabilities. For the following two-budget theorem, include in that denominator the post-start phase and sign distribution conditional on the selected name. This condition holds up to fixed factors with a synchronized fresh phase. The law at a selected start cannot silently supply unlimited precision. Bound the number of distinct prime factors of $D$ by any fixed sufficiently large constant. In particular one can take denominators dividing a fixed integer times a power of two.

For the infimum excess $\Delta_{h,B}$ as both budgets grow,
$$
 \boxed{-\ln\Delta_{h,B}=\Theta(\min\{h^2,B\}).}
$$
If $B\ge\Gamma h^2/\ln2-O(h)$, the sharper $\ln\Delta_{h,B}=-\Gamma h^2+O(h)$ survives. Thus order $h^2$ bits of transition precision suffice and are necessary for the quadratic exponent in this contract. We give a sufficient leading bit coefficient, without claiming its optimality. For probabilities with a fixed set of $s$ allowed primes, bounding each denominator separately by $2^b$ gives a common denominator at most $2^{sb}$ by taking the largest prime powers. The same order then holds for the maximum individual precision when the fixed set includes the construction’s constant factors.

There are two qualifications.

* Rational finite transitions on one recurrent class give rational long-run start and occupation frequencies. Adjoin the finite parser and solve the stationary equations on that class. The ergodic theorem gives rational conditional means on a single typical path even with an arbitrary initial mixture. Thus an irrational target cannot be hit exactly on such a path. A real mixture of different classes can give an irrational ensemble mean. At the balanced pole independent fair marks already attain the information minimum.
* The all-ready probabilities themselves exclude exact sampling with a fixed number of fair bits at each synchronized fresh start, since $3/620$ is not dyadic. A fixed rational alphabet supplemented by bits is a different access assumption. $B$ prices probability precision per edge, not a total program length, entropy rate or elapsed number of Boolean operations.

## Why a fixed prime budget forces quadratic precision

Orient one nonzero bias positively. Write $p=p_i$, $u=1-p$, $w_t=pu^{t-1}$, $q_t=\Pr(X=+\mid T=t,\text{start of }i)$ and
$$
 q_t^*=(1+v r^{t-1})^{-1},\qquad 0<r=e^{-2p|b_i|}<1,\quad v>0 .
$$
The [information identity](../signed/WaitInformation.md) gives $|q_t-q_t^*|\le C\sqrt{\Delta/w_t}$ by conditional Jensen and binary divergence. Each $q_t$ is a sum of joint edge products divided by $w_t$. Its denominator divides $D^{t+1}$ times fixed factors raised to at most $t$ from $p,u$. Add those fixed primes to the support budget $s$.

**Arithmetic lemma.** No nonconstant geometric odds string $q_j=1/(1+v r^j)$ of rational probabilities in $(0,1)$ can have denominators supported on $s$ primes for $0\le j<N$ if
$$
 N>2(3+\lfloor\log_2 N\rfloor)^s .
$$
Here $v,r$ are rational by the first two values. Let $H_j$ be the reduced denominator of $q_j$ and $\nu_\ell$ the valuation at prime $\ell$. Then
$$
 \ln H_j=\ln(1+v r^j)+
 \sum_{\ell}\max(0,-\nu_\ell(v)-j\nu_\ell(r))\ln\ell .
$$
Indeed the denominator is the sum of numerator and denominator of the reduced odds. The first term is strictly convex as a function of real $j$ and each remaining term is convex. Each denominator value occurs at most twice.

For a fixed prime $\ell$, $\nu_\ell(H_j)>0$ requires $v r^j$ a unit at $\ell$. If $r$ is not a unit, this happens at most once. Otherwise, for any two distinct positive valuation levels, their smaller level equals $\nu_\ell(r^a-1)$ for some index difference $1\le a<N$ by subtracting $1+v r^j$ at those indices. For odd $\ell$, positive levels of this latter form require a multiple of the order $g$ of $r$ modulo $\ell$. They equal $\nu_\ell(r^g-1)+\nu_\ell(a/g)$. For $\ell=2$, odd $a$ give $\nu_2(r-1)$ and even $a$ give $\nu_2(r^2-1)+\nu_2(a)-1$. These formulas follow by taking powers coprime to $\ell$ in the geometric sum and expanding each subsequent $\ell$th power by the binomial theorem, starting with a square for the even case. Including zero and a possible exceptional maximum gives at most $3+\lfloor\log_2 N\rfloor$ levels per prime. Counting possible $H_j$ proves the lemma.

Choose one such fixed $N$. For the first $N$ actual probabilities the following polynomial
$$
 q_{t+1}^2(1-q_t)(1-q_{t+2})-q_t q_{t+2}(1-q_{t+1})^2
$$
vanishes at the logistic target. Its actual magnitude is $O_N(\sqrt\Delta)$ and any nonzero value is at least $\exp(-C_N(B+1))$ by denominator clearing. If $\Delta$ were below $\exp(-C'_N(B+1))$ for a sufficiently large constant, all these expressions would vanish. The probabilities would be interior and the first two distinct. This forces the forbidden string by successive division. The proof does not require any irrationality conjecture about a logistic slope. Constants obtained this way can be very large.

## What survives arbitrary denominators?

Allow arbitrarily many different primes. Count $B$ for a common denominator of edges and let $A$ be the log base two of a common denominator for the conditional post-start phase and sign law. For $h$ phases, achieving $\Delta\le e^{-c h^2}$ for fixed $c>0$ requires
$$
 \boxed{ A+hB=\Omega(h^2). }
$$
Use the $n\times n$ Hankel matrix of joint positive-sign and hit probabilities $w_{1+j+k}q_{1+j+k}$ for $0\le j,k<n$. For common denominators $D_0,D$ of the initial row and edges, respectively, every determinant term has denominator dividing $D_0^n D^{n^2}$. Indeed the sum of the waiting indices $1+j+\sigma(j)$ over a permutation is $n^2$. The target matrix has inverse norm at most $\exp((\gamma_i/2)n^2+O(n))$ by report 20's Cauchy inverse. Its determinant in absolute value is
$$
 \frac{p^n u^{n(n-1)} v^{n(n-1)/2} r^{n(n-1)(n-2)/3}
 \prod_{j=1}^{n-1}(1-r^j)^{2(n-j)}}{\prod_{j,k=0}^{n-1}(1+v r^{j+k})}
$$
by the Cauchy determinant, or by factoring the two Vandermonde products after clearing denominators. Its logarithm is $(\ln r)n^3/3+O(n^2)$. Take $n=\lfloor\eta h\rfloor$ with $\eta>0$ small enough that $\gamma_i\eta^2<c$. The matrix perturbation has norm $O(n\sqrt\Delta)$. Multiplying by the target inverse gives norm below $1/2$ for large $h$, so the actual determinant is nonzero and at most $(3/2)^n$ times the target magnitude. Comparison proves the bound.

For a rational recurrent class even with the external parser adjoined, $A=O(h(B+1))$ by the stationary equations. For example the directed tree formula has a common denominator clearing every product of at most $295h-1$ entries and each root's tree sum is at most one by independence of sampled outgoing edges. Conditioning on a start adds one edge and division by a fixed positive probability, or normalization by the sum of the corresponding joint numerators. Hence $B=\Omega(h)$ even without pricing the conditional law separately.

With synchronized starts there is a further dichotomy. If $B=o(h^2)$ achieves this exponent for **every** sufficiently large integer $h$, then every fixed $q_t^*$ is rational. Indeed two consecutive approximations to it differ by at most $\exp(-c h^2/2+O_t(1))$, whereas unequal fractions of these heights differ by at least $\exp(-o(h^2))$. They must stabilize. For unbounded prime support the unconditional gap between linear necessity and quadratic sufficiency in common bits remains open here. One cannot substitute the fixed-prime lemma for that case.

## A forward generator with one common alphabet

The difficulty is maintaining **exact** fairness, bias and independent unmarked names while rounding. Reversing a generic rounded matrix can introduce new denominators through stationary weights. We instead design the forward transitions and the weights together.

Use [report 20's positive approximation](../carrier/Waiting.md) for a single tilt. After fixed $L\ge3$, the target negative chance at $T=L+n$ is $y_n=d r^n/(1+d r^n)$ with local $d=v r^{L-1}$. Choose $L$ as large as needed, independently of $h$. For even $K$, that approximation is $\sum_{j=1}^K W_j\xi_j^n$. The weights are $(-1)^{j-1}d^j(1+O_r(d))$, the nodes are ordered positive, uniformly separated in ratio and bounded by $s_0<\sqrt r$. Its weighted squared error divided by target variance, including the two early corrections, is at most $\exp(-\gamma_i K^2+O(K))$.

On the event $T\ge L$, the desired remaining miss count $n=T-L$ has probabilities $p u^n$. For each odd $j$, let
$$
 \lambda=u\xi_j,\qquad \mu=u\xi_{j+1},\qquad
 \eta=-W_{j+1}/W_j,\qquad
 \tau=\frac{\eta(1-\lambda)(\lambda-\mu)}{1-\mu-\eta(1-\lambda)} .
$$
Use two transient states. The first has self-loop $\lambda$ and transfer $\tau$ to the second. The second has self-loop $\mu$. Each remaining probability exits. On entering the tail with negative sign put mass
$$
 x=pW_j\left(\frac1{1-\lambda}-\frac{\eta}{1-\mu}\right)
$$
in the first state only. The negative mass exiting after $n$ loops or transfers is
$$
 x\left[(1-\lambda-\tau)\lambda^n+
 \tau(1-\mu)\frac{\lambda^n-\mu^n}{\lambda-\mu}\right]
 =p u^n(W_j\xi_j^n+W_{j+1}\xi_{j+1}^n).
$$
All pair parameters are positive, $\tau<1-\lambda$, and the quantities $x,\tau$ are $O_p(d^j),O_p(d)$ respectively.

**Round products with cancellation.** Round $\lambda,\mu$ and $c=x/(1-\lambda)$ to $b$ binary places. Round $t=\tau/(1-\mu)$ similarly. Reconstruct $x=(1-\lambda)c$ and $\tau=(1-\mu)t$. Below these letters denote rounded values. The contribution of a pair to the negative first moment in $n$ is exactly
$$
 x\left(\frac{\lambda}{1-\lambda}+
 \frac{\tau}{(1-\lambda)(1-\mu)}\right)=c(\lambda+t).
$$
Thus both negative mass and its moment have denominator dividing $2^{2b}$. Take $b$ growing quadratically in $K$. The smallest original $\lambda,\mu,c,t$ are bounded below by $\exp(-O(K))$ from the node and weight bounds. The ordering and positivity therefore persist. All decay rates divided by $u$ remain below some $s_1<\sqrt r$.

**Make the total tail exactly geometric.** Add one more state with self-loop $u$ and initial mass $z=1-\kappa$, choosing a fixed positive dyadic $\kappa$ so $u\kappa<pz$. Choose total initial masses $X_j,Y_j$ in each pair summing across all pairs to $\kappa$. Require $X_j\ge x_j$ and $(u-\mu_j)Y_j\ge X_j\tau_j$. These can be multiples of $1/M$ with $M$ a power of two of order $K$ for this name. Indeed $u-\mu_j$ is bounded below. Round up each $x_j$ for $X_j$ then round up $X_j\tau_j/(u-\mu_j)$ for $Y_j$. The total is $O_p(d)+O(K/M)$, below $\kappa$ for a sufficiently small fixed $d$ and large fixed multiplier in $M$. Put any remainder in a second state. Keep the stipulated negative masses and assign all other mass to the positive sign.

From the added state send probabilities
$$
 (u-\lambda_j)X_j/z,\qquad ((u-\mu_j)Y_j-X_j\tau_j)/z
$$
to the two states of each pair. Their sum over all pairs is at most $u\kappa/z<p$. Use the rest after the self-loop for exit. If $\alpha$ is the total initial row and $R$ this transient matrix, then $\alpha R=u\alpha$ exactly, giving the required geometric wait independently of the rounding. Its stationary occupation weights conditional on this tail are also $\alpha$. These are powers-of-two fractions with only $O(\log K)$ bits.

**Enter and leave the tail.** At the fresh draw of this name, first allocate cases $T<L$ with original mass $w_T$ and choose their starting signs separately. With residual mass $u^{L-1}$ allocate the tail phase and sign jointly according to the preceding probabilities. For a short wait go to the countdown for $T$ remaining attempts. In the tail each loop or transfer emits a miss. Exit emits one more miss and enters the countdown for $L-1$ remaining attempts. The countdown emits misses through its final hit, which brings the machine to fresh. Draw every miss name independently conditional on missing the selected name. The total tail weight at length $L+n$ is exactly $u^{L-1}pu^n$. Hence forgetting all marks gives precisely the independent-name stopping blocks. No other future-name information enters the starting sign. Mark nonstarts fairly on active addresses and complete ranks uniformly within each sign. This preserves all 4,382 raw words and their original one-letter arrival law.

## Exact corrections and accuracy

For $3\le T<L$ round the individual target negative probabilities to $b$ places. The tail contributes
$$
 u^{L-1}\sum_j x_j,\qquad
 u^{L-1}\sum_j (Lx_j+c_j(\lambda_j+t_j))
$$
to negative mass and its first waiting moment. Subtract these and the rounded early contributions from the required pair $1/2,(1-|m_i|)/(2p)$. Write the remainder as $(a,z_1)$. Use $(2a-z_1)/p,(z_1-a)/(pu)$ as the first two negative probabilities. This is exact for rational targets. It differs from the real approximation's repaired prefix by $O(K2^{-b})$ and remains strictly interior for large $K$.

Here is an error bound uniform in tail time. Divide the two-state expression for exit probabilities by $pu^n$ and use the finite geometric sum for $(\lambda^n-\mu^n)/(\lambda-\mu)$. Each monomial has degree at most $n+2$, at most two factors outside the powers, and all normalized decay factors are at most $s_1$. By telescoping products, rounding changes the resulting negative chance by at most $C K(n+1)^2 s_1^n 2^{-b}$, increasing $C$ for the first two indices. Since $y_n(1-y_n)\ge c' r^n$ and $s_1^2<r$, the added variance-weighted squared error including early repairs is $O(K^2 2^{-2b})$. Squaring the sum of the two errors costs at most a factor two. Binary divergence is bounded above by this variance-weighted squared error divided by $\ln 2$.

The total phase count for this name is $K+L$, sharing the countdown across signs. Untilted names require just one phase each and there is one fresh phase. Use $K_i=h\sqrt{\Gamma/\gamma_i}+O(1)$ even per tilted name after reserving fixed overhead. The construction is regenerative and ergodic with finite mean cycle length. It realizes the same occupation limits from a synchronized fresh start. It has excess at most
$$
 \exp(-\Gamma h^2+O(h))+O(h^2 2^{-2b}).
$$
The common denominator divides a fixed integer times $2^{2b}M_{\max}$ since all $M_i$ are powers of two. Here $M_{\max}$ is the largest grid size over the tilted names. The fixed integer includes the rational probabilities, finite prefix lengths, target means, conditional miss laws and label draws. One may drop $M_{\max}$ here by rounding each $t_j$ to $b-\log_2 M$ places within its name, increasing the polynomial error factor only. Thus $B\le 2b+O(1)$ suffices. Taking $b=\Gamma h^2/(2\ln2)+O(h)$ proves the sharp exponent. For a smaller bit budget use the construction at a reduced phase count of order $\min(h,\sqrt B)$. Together with the phase lower bound and arithmetic lemma this proves the two-budget theorem.

## Reversible realizations and what they cost

Let $P$ be the phase transition matrix after summing emitted symbols. Supply a fresh uniform slot of size $D$ clearing all labelled-edge denominators. With **one private state per phase**, keeping an output receipt of $R$ possible values, the sharp one-step condition for an injective transition when the decoder uses just next phase and receipt is
$$
 R\ \ge\ D \max_j \sum_i P_{ij}.
$$
Indeed $D\sum_iP_{ij}$ distinct inputs arrive at $j$. Index them and decode the emitted symbol from that index as well. This assumes unrestricted finite reversible tables and blank output capacity. An injection extends to a permutation on a sufficiently large finite register by completing unused entries. If the inverse gets additional side information the counting cells change. Thus the same $h$ phases and sharp leading exponent are possible with an open supply of at most $hD$ receipt values per step. This prices worst-case per-step output capacity, not jointly compressed histories.

If input and output ports must instead be **equally large** with uniform private copies stationary, apply the [integer flow criterion](../clocks/README.md#34-a-general-finite-open-realization-test). Demand each copy produce its own specified row including symbol. The minimum total copies are the common denominator of the stationary phase probabilities on an irreducible class. Indeed incoming and outgoing counts at every phase force the copy counts to be proportional to stationary mass. The same counting matches all inputs to copies and ports bijectively, carrying the emitted label as a read of the output. It requires independent port refresh. This does not require detailed balance.

Here this number is $O(h)$, despite the high edge precision. Each regenerated block uses one fresh step followed by mean $1/p_i$ attempts for selected name $i$, chosen with probability $p_i$. Its mean length is $295$. The expected number of visits to countdown $j=1,\ldots,L_i-1$ per block is $p_i u_i^{j-1}$. For a tail phase of conditional mass $\alpha_a$, the expected count is $u_i^{L_i-1}\alpha_a$ by $\alpha R=u_i\alpha$. A one-phase untilted name contributes one visit in expectation. Divide by $295$. All denominators divide a fixed integer times $M_{\max}$. Every counted state is reachable and exits, so these frequencies also prove the common denominator must be at least the number of phases. The hidden bit count is $\log_2 h+O(1)$. Charging the actual copy count $C$ instead of predictive phases preserves $-\ln\Delta=\Theta(C^2)$ for sufficiently large port precision. This argument does not identify the optimal leading coefficient in $C^2$.

Finally a **closed finite deterministic device** cannot realize the independent unmarked name law at all horizons. With $C$ possible initial states it supports at most $C$ length-$n$ traces, while the unmarked source alone requires $294^n$. This also rules out a finite autonomous reversible generator. The supplied clock, response access, slot law and rule for retaining the inverse data are distinct contractual inputs.

## Falsifiable controls

[The exact script](precision.py) checks the original rational crossing at $d=62894/73633$ and $U=145408332/5421818689$ from [report 19](../signed/atlas/source.json). For 12 finite choices of $K,b$ it realizes all eight exact moments with rational forward machines. The finite fixtures use prescribed rational node pairs and two fitted early plateaux to test invariance, rounding and the two corrections. They do not claim to achieve the asymptotic optimum at these sizes. The large fixed denominator for the illustrative $L=900$ is included in the data. The script checks geometric exits and signed transfers through 18 times, perturbs the added row and checks the failure without the first two corrections. Separate controls verify the determinant formula through order nine, valuation counts on 16 length-100 strings and a four-to-five-step denominator obstruction. The asymptotics and general reversibility claims above are written proofs.

## A finite gap certificate on all eight original names

The last test in [precision.py](precision.py) uses the same two-state positive pair plus its extra state ($K=2$). Fill the prefix up to $L-1$ at 48 binary places around logistic proposals, correcting the first two chances exactly as above. Restore each original sign orientation. The resulting full packet has exactly the specified eight means and the scalar crossing. Here are certified upper bounds in **bits of excess per selected start of each active name**.

* $L=4096$, 33,071 phases, excess at most $2^{-16}$.
* $L=6144$, 49,455 phases, excess at most $2^{-30}$.
* $L=8192$, 65,839 phases, excess at most $2^{-44}$.

These are constructive finite controls. They use a deliberately long prefix, so do not measure the asymptotic coefficient. For the last example a common slot denominator of at most 76,244 bits and at most 76,001 bits to index equal stationary copies suffice. The [data](precision.json) record all three budgets. Large powers of $620$ arise from this implementation's explicit early scheduling. These are upper bounds.

For certification use *any* proposed negative chances $z_t$ with affine log odds. The exact optimal excess is at most $E\,\mathrm{KL}_2(y\Vert z_T)$ for the constructed negative chance $y$. Indeed the expected cross entropy against $z_T$ is the same for the optimum and the constructed kernel by the two moments. Subtracting the two divergences gives the excess. Thus the rounded [report 19 parameters](../signed/atlas/information.json) merely suggest dyadic odds $z_t/(1-z_t)=v r^{t-1}$. No accuracy of that older solver is assumed.

The check brackets the odds recursively at 120 binary places with outward integer rounding. Before $L$, use squared error divided by $z_t(1-z_t)$ times $2>1/\ln2$. Both early corrections are enclosed separately. At $t\ge L$ the verified $1/2\le v\le2$, $1/2\le r<1$ bound the binary divergence by $t+2$ even for a deterministic output. Hence the remaining contribution is at most $u^{L-1}(L+2+u/p)$. All final inequalities use rationals. The slot bound clears the name, conditional miss, rank, pair and scheduled prefix denominators including both repaired masses. The private count uses $295\cdot620^{L-1}$ times the common denominator of the initial tail row.
