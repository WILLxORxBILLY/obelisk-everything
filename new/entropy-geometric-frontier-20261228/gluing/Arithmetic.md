# When can a common alphabet beat quadratic precision?

[Main report](README.md) · [Prior two-budget result](../descent/Precision.md) · [Phase theorem](../carrier/Waiting.md) · [Arithmetic checks](arithmetic.py) · [Data](arithmetic.json) · [Log](arithmetic.log)

## The unrestricted-prime obstruction

Use the same **synchronized** rational waiting experiment as in Report 21. Charge $h$ homogeneous hidden phases and a common denominator at most $2^B$ clearing all labelled transition probabilities and all post-start sign and phase laws. Fixed rational factors cost $O(1)$. There is **no bound on the number of primes**. Assume fixed positive rational name probabilities, the independent unmarked source at each fresh start, a fair starting sign for each active name, the disjoint parser and prescribed rational interior held means $m_i$ with at least one nonzero. The eight original active probabilities are $3/620$. Keep the same positive weighted average excess information $\Delta$ over the logistic optimum. The phase theorem gives the constant $\Gamma$ and an upper bound $\Gamma h^2+O(h)$ on $-\ln\Delta$ even with real coefficients.

Orient each nonzero mean positively. With $p=p_i$, $u=1-p$ and $w_t=pu^{t-1}$, the minimizing positive chance at wait $t\ge1$ is
$$
 q^*_{i,t}=(1+v_i r_i^{t-1})^{-1},\qquad
 v_i>0,\qquad 0<r_i=\exp(-2p_i|b_i|)<1.
$$
Use the **whole tuple** $\theta=((v_i,r_i))_{m_i\ne0}$. Define the height of a rational tuple as the maximum of 2 and the absolute numerators and positive denominators in lowest terms. Say it has an approximation of order $s$ to $\theta$ when its maximum coordinate error is at most its height to the power $-s$. Exact equality counts.

**Theorem.** The following conditions are equivalent.

1. Along some unbounded sequence of phase budgets there are sources with $B=o(h^2)$ and $-\ln\Delta\ge c h^2$ for a fixed $c>0$.
2. The tuple $\theta$ admits simultaneous rational approximations of every order.
3. Along some unbounded sequence of phase budgets there are sources with $B=o(h^2)$ and $-\ln\Delta=\Gamma h^2+o(h^2)$.

For **every** sufficiently large integer $h$ in both operational statements, the corresponding condition is instead $\theta\in\mathbb Q^{2|J|}$, where $J$ indexes nonzero tilts. For an irrational tuple of finite simultaneous approximation exponent, the unrestricted two-budget answer is
$$
 -\ln\inf \Delta_{h,B}=\Theta(\min\{B,h^2\})
$$
as both budgets grow. Here the infimum is over all allowed machines within the budgets. A single irrational algebraic coordinate suffices for this case, by clearing its integer polynomial at a nearby unequal rational and applying the mean value theorem. More generally a coordinate with any finite irrationality exponent suffices.

These are exact number-theoretic alternatives. No algebraicity or irrationality classification of the actual calibrated tuple is assumed or established. They distinguish attaining the leading coefficient from achieving an additive $O(h)$ remainder at subquadratic precision. Report 21 still gives the latter with quadratic precision. This comparison gives no distribution or reset permission to the incidence register.

## Necessity, including sparse good budgets

By the affine divergence identity and binary Pinsker bound in [Report 19](../signed/WaitInformation.md), the actual $q_{i,t}$ at each fixed time differs from $q^*_{i,t}$ by at most $C_t\sqrt\Delta$. For $t=1,2$ its denominator divides the common denominator to power $t+1$ times fixed input denominators. This follows by expanding the probability of the signed first-hit event and dividing by the specified $w_t$. Thus
$$
 v_i'=(1-q_{i,1})/q_{i,1},\qquad
 r_i'=(1-q_{i,2})/(q_{i,2}v_i')
$$
give a rational tuple with height at most $\exp(O(B+1))$ and error $O(\sqrt\Delta)$ for all sufficiently accurate machines. This proves $1\Rightarrow2$. Finite approximation exponent bounds $-\ln\Delta$ by $O(B+1)$. Combine the real-phase lower bound and the old rational upper construction for the asserted two-budget order.

If good machines exist at every large $h$, the rational tuples at $h$ and $h+1$ must agree. A difference in any coordinate would be at least $\exp(-o(h^2))$, whereas both errors are $\exp(-\Omega(h^2))$. They stabilize at the target itself. The same proof applies along any sequence with bounded successive ratios. More quantitatively, two good budgets $h<k$ with distinct inferred tuples require $B_h+B_k=\Omega(h^2)$. With an unpriced stationary start this argument would need its separate precision. It cannot use the transition denominator alone.

The surprising direction is sufficiency. Hiding high precision in an initial coin would invalidate it. Instead a small number of actual miss steps can generate precision for a later decision, and a common chain of states can correct many exponential rates at once.

## A finite lottery paid for in time

Suppose $m$ outcomes have probabilities on a denominator $D^J$, $D>m$. There is an exact lottery finishing at step $J$ with $O(J^2)$ intermediate states, whose transition denominators all divide
$$
 \operatorname{lcm}(D,D-m,m(D-1),mD).
$$
Here $J\ge2$. Decompose the probabilities as $\sum_{k=1}^J a_{ki} D^{-k}$ with nonnegative integer entries, prescribing row sums $D-m,m(D-1),\ldots,m(D-1),mD$. To do this start with the probability vector. Multiply the current residual by $D$, subtract integers totaling the prescribed sum without exceeding the coordinate floors, and keep the new residual. There is always enough floor mass since less than $m$ units are lost. Residual mass after each nonfinal step is $m$. At the last step all entries are integral.

Select row one with probability $(D-m)/D$, continuing otherwise. At subsequent nonfinal steps continue with probability $1/D$ and take the last row if still undecided. A row chosen early is held by a deterministic countdown until the final step when the outcome is selected according to its normalized entries. At step $J$ the last surviving branch directly selects its outcome. This stores only the row and time. In particular the number of intermediate states does not grow with the number of outcomes. The lottery costs real elapsed steps on the supplied attempt clock.


## Set the scales

Suppose the tuple has arbitrarily good approximations as above. Use base-two logarithms for bit budgets. Choose a fixed constant $C$ with $C\ln 2>10(1+\Gamma)$ and an unbounded sequence of integers $h$ with rational tuples of bit height $E=\lceil\log_2 \mathrm{height}\rceil$ satisfying
$$
 \|\theta'-\theta\|_\infty \le 2^{-C h^2},\qquad E=o(h^2).
$$
Indeed round down the square root of the negative binary log error divided by $C$. Exact tuples work for all $h$. Choose integers $N\to\infty$ sufficiently slowly that $N^2=o(h)$ and $N^3 E=o(h^2)$. Put
$$
 b=\lceil C h^2/N\rceil,\quad Q=2^b,\quad L=4N+12.
$$
In particular $hN=o(b)$, $N^2 E=o(b)$ and $b=o(h^2)$. We will use transition and initial precision $O(b)$ even though $Q^{-N}\le2^{-C h^2}$.

For a single tilted name suppress its index. Take even $K=\Theta(h)$ to be allocated below. From wait $T=L+n$ onward put $d=v r^{L-1}$. Report 20's [exponential approximation](../carrier/Waiting.md#an-approximation-with-twice-as-many-exact-moments-as-modes) gives
$$
 y_n=\frac{dr^n}{1+dr^n},\qquad
 \widehat y_n=\sum_{j=1}^K W_j\xi_j^n,\qquad
 W_j=(-1)^{j-1}d^j(1+O_r(d)).
$$
These are negative sign chances. The rates $\lambda_j=u\xi_j$ are decreasing, comparable to $u r^j$, with adjacent ratios bounded below one uniformly and $\lambda_1\le u s_0$ for a fixed $s_0<\sqrt r$. In particular minimum gaps and minimum rates are at least $\exp(-O(h))$. These estimates hold uniformly for sufficiently small $d$ by the root brackets and weight estimates there. The first $2K$ terms are exact. Thereafter the error at $2K+l$ is at most $C_r d^{K+1}r^{K(K+1)}s^l$ for some $s<\sqrt r$. Thus
$$
 \sum_{n\ge0} p u^n\frac{(\widehat y_n-y_n)^2}{y_n(1-y_n)}
 \le \exp(-\gamma_i K^2+O(h)),\qquad \gamma_i=-2\ln r_i.
$$
Here $y_n(1-y_n)\ge dr^n/4$ for small $d$, and the extra powers of $d$ improve this upper bound. Simply rounding the rates and weights individually would lose the desired order. We next realize these signed sums by positive rational transitions.

## Correcting many rates with one short chain

Write $\Lambda=\operatorname{diag}(\lambda_j)$ and choose constants $s_0<s_1<\sqrt r$ and $0<\eta<1/8$ sufficiently small that $(1+\eta)s_0<s_1$. Use a $K\times K$ nonnegative matrix $A$ with diagonal entries $a_j$ obtained by rounding $\lambda_j-Q^{-2}$ down to the $Q^{-4}$ grid. For odd $j$ take $A_{j,j+1}$ equal to $\eta(\lambda_j-\lambda_{j+1})$ rounded down on that grid. Other entries are zero. Put $\delta_j=\lambda_j-a_j$. Let $\beta=u s_1/(4K)$ rounded down to the $Q^{-4}$ grid. All diagonal entries and $\beta$ are positive for large $h$.

Attach states $1,\ldots,N$ separate from the ordinary $K$ states. From auxiliary 1 return to every ordinary state with probability $\beta$ each. From auxiliary $l>1$ go to auxiliary $l-1$ with probability $\rho=1/Q$. From ordinary states go to auxiliary $l$ with column of probabilities $C_l$ to be specified. Call the whole transient matrix $S$. All unused row masses are exits. We will have $\|S\|_\infty\le u s_1$ in maximum absolute row sum.

Use rows
$$
 Y_j=\delta_j {\bf1}^{\mathsf T}(\lambda_j I-A)^{-1}
$$
to form a square matrix $Y$. The inverse exists since the gaps dominate all the shifts. In maximum absolute row sum $Y$ differs by at most $Q^{-2}\exp(O(h))$ from the block diagonal matrix with repeated block
$$
 \begin{pmatrix}1&\eta\\0&1-\eta\end{pmatrix}.
$$
Indeed on the matching pair the odd row has entries $1,A_{j,j+1}/(\lambda_j-a_{j+1})$. The even row $j+1$ has entries
$$
 \frac{\delta_{j+1}}{\lambda_{j+1}-a_j},\qquad
 1+\frac{A_{j,j+1}}{\lambda_{j+1}-a_j}.
$$
All other pair contributions have the leading factor $\delta_j$ and at most two inverse gaps. Hence both $Y$ and $Y^{-1}$ have bounded norms.

Define the column $D_j=\lambda_j\delta_j/\beta$ (here $D$ is a vector). The following recursive rounding uses the same $N$ auxiliary states for all $K$ rates.
$$
 \begin{aligned}
 D_1'&=D,\\
 C_l&=\left\lfloor Y^{-1}(D_l'-\rho\Lambda^{-1}D)\right\rfloor_{Q^{-5}},\\
 D_{l+1}'&=\rho^{-1}\Lambda(D_l'-YC_l),\qquad 1\le l\le N .
 \end{aligned}
$$
Here the floor is coordinatewise on the indicated grid. For every $l$, $\|D_l'-D\|_\infty=O(Q^{-4})$ by the rounding error. Every entry of every $C_l$ is positive. In fact $Y^{-1}D$ is comparable entry by entry to $D$. In the limiting block inverse the odd component subtracts $\eta D_{j+1}/(1-\eta)$ from $D_j$, and $D_{j+1}/D_j\le 1+O(Q^{-2})$ for odd $j$. The total perturbation in maximum norm, including $\rho\Lambda^{-1}D$, inversion and rounding, is $O(KQ^{-3})+Q^{-4}\exp(O(h))=o(\min D_j)$. Thus $C_l=O(KQ^{-2})$ entrywise. This proves the row-sum bound and rational denominator $Q^5$ for $S$.

For each $j$ extend $Y_j$ to the row $Z_j$ with auxiliary entries
$$
 (Z_j)_{K+l}=\sum_{k=l}^N \frac{\rho^{k-l}}{\lambda_j^{k-l+1}}Y_j C_k .
$$
Since $(YC_l)_j=D_j(1+o(1))$ and $\rho/\lambda_j=o(1)$ uniformly, these entries are $(1+o(1))\delta_j/\beta$. Auxiliary coordinates satisfy the left eigenvector equation exactly. On ordinary coordinates its error is the constant row with scalar
$$
 \beta (Z_j)_{K+1}-\delta_j
 =-\frac{\beta}{\lambda_j}
       \left(\frac{\rho}{\lambda_j}\right)^N (D_{N+1}')_j .
$$
This follows by telescoping the last recursion. Consequently
$$
 \|Z_jS-\lambda_j Z_j\|_1\le Q^{-N}\exp(O(hN)).
$$
No closeness claim about the other eigenvalues is needed.


## Positive probabilities, exact restoration

Let $f=(I-S){\bf1}$ be the exit column. Each $Z_j f$ is bounded above and below by positive constants, since it equals $(1-\lambda_j)Z_j{\bf1}$ up to the displayed residual. Consider the real row
$$
 x_*=\sum_j \frac{pW_j}{Z_j f} Z_j .
$$
This **negative-mark mass** is positive in every coordinate. On each pair the odd coefficient is positive and its magnitude is comparable to $d^j$, the even coefficient has magnitude $O(d^{j+1})$, and the odd row contributes both 1 and $\eta$ in the limiting block. Errors from other coordinates are $Q^{-2}\exp(O(h))=o(d^K)$. On auxiliary states the first coefficient dominates since the auxiliary entries are comparable to $KQ^{-2}$ uniformly. In particular all entries exceed $Q^{-3}$ for large $h$ and their sum is $O(d)$.

Round **visits** $\alpha_*=x_*(I-S)^{-1}$ to the $Q^{-N}$ grid to get $\alpha$. Set $x=\alpha(I-S)$. The inverse is bounded in maximum row sum by geometric summation. Then $\|x-x_*\|_1=O(hQ^{-N})$, $x\ge0$, and its mass and first miss moment have denominators dividing $Q^{N+5}$, since
$$
 \sum_n xS^n f=x{\bf1},\qquad
 \sum_n n xS^n f=\alpha S{\bf1}.
$$
This avoids introducing any determinant denominator. Using each approximate eigenvector and telescoping its $n$-step error, for all $n\ge0$ we get
$$
 |x S^n f-pu^n\widehat y_n|
 \le Q^{-N}\exp(O(hN))(n+1)(us_1)^n .
$$
The bound follows by the row norm bound on $S$, with a fixed factor $1/(us_1)$ absorbed. Dividing by $pu^n$ gives a weighted squared error against $y_n$'s variance of at most $Q^{-2N}\exp(O(hN))$ from this step, since $s_1^2<r$.

Restore the total geometric law with one hub. Take a rational row $Y_0\ge x$ approximating
$$
 (x+h^{-2}{\bf1}^{\mathsf T})(I-S/u)^{-1}
$$
by rounding upwards to mesh $h^{-4}$. Its mass is $O(d+1/h)$ and $Y_0(uI-S)\ge0$ because the per-entry slack $u h^{-2}$ dominates rounding error $O(h^{-3})$. Set $z=1-Y_0{\bf1}$. Start with total row $(Y_0,z)$ and negative part $(x,0)$. From the hub stay with probability $u$ and send $Y_0(uI-S)/z$ to the other states. This costs less than the available $p$ for all large $h$. The augmented matrix has $(Y_0,z)$ as left eigenvector with eigenvalue $u$. Thus exits now have total mass exactly $pu^n$ at delay $n$ and negative mass $x S^n f$. The new edge denominators divide $Q^5$ times a fixed integer times a polynomial-size integer. This step uses the very high precision of $x$ only in choosing $Y_0$, which itself uses mesh $h^{-4}$.

## Paying for the preparation without borrowing digits

At dates $1\le t\le L-3$ use the rational proposal $q_{i,t}'=1/(1+v_i'(r_i')^{t-1})$. Its error is $O(2^{-C h^2})$ uniformly, by bounded derivatives near the fixed interior parameters. Its common denominator over these dates costs $O(N^2 E)$ bits by multiplying the individual denominators. This is the only place the simultaneous approximation assumption enters the construction.

Give the tail total mass $u^{L-1}$, scaling the augmented law just constructed. Fit the negative-mark masses at the two remaining dates $L-2,L-1$ to make the overall negative mass and its first waiting moment exactly $1/2,(1-|m_i|)/(2p_i)$. The two coefficients of the waiting times differ by one. The system has determinant one. The tail contribution to these two totals is
$$
 u^{L-1} x{\bf1},\qquad
 u^{L-1}(Lx{\bf1}+\alpha S{\bf1}).
$$
To check feasibility, outside the two correction dates the variance-weighted squared error against the true minimizing kernel is at most $\exp(-\gamma_i K^2+O(h))$ provided $K\le h\sqrt{\Gamma/\gamma_i}$. This follows from the last two approximation bounds, the choice of $C$, and the early variance lower bound $\exp(-O(N))$. By Cauchy–Schwarz the moment errors are bounded by a constant times the square root of this bound since $E T^2$ is fixed. Solving the two equations costs $O(L)$ times that error in masses. Dividing by the two $w_t$ and checking both signs costs only $\exp(O(N))$. Thus the correction dates remain strictly interior, and the full weighted squared error remains at most $\exp(-\gamma_i K^2+O(h))$. Binary divergence is bounded by the same variance-weighted squared error divided by $\ln2$.

At the **synchronized start** issue the sign and choose either a short date $t\le L-3$ or the late branch of that sign. The latter masses equal $1/2$ minus their respective short masses. These decisions have common precision $O(N^2 E+N)=o(b)$ bits. The short branch counts down to its hit. On a late branch all outcomes wait beyond $J'=N+5$ attempts. The required conditional probabilities of the two correction dates and all tail entry states have common denominator dividing $Q^{N+5}F$ where $\log_2 F=O(N^2 E+N+\log h)=o(b)$. Indeed the short sums, fixed rational moments, masses $w_t$, factor $u^{L-1}$, rounded hub and normalization by the late masses require only the additional integer $F$. There is no division by an unknown small probability of high arithmetic precision.

Run the lottery above with $J'$ steps and base $QF$ **during those first misses**, separately for each starting sign. Its own common denominator still has $O(b)$ bits. At a correction date count down the remaining attempts. For any tail mode, begin that chain immediately after the lottery. Every transfer emits a miss. On exit emit a miss and count down $L-J'-1$ further attempts through the hit. Thus $n$ transfers give exactly $T=L+n$. This places the final common countdown **after** the modal calculation, avoiding a separate delay line for each mode. All misses draw independent names conditional on missing this name. The hit returns to fresh.

The high precision of $x$ has now been paid for entirely by labelled transitions and elapsed misses. The unmarked blocks have precisely the prescribed law, and given the wait the sign reveals no further future-name information. Reverse the orientation for negative biases. Use fair active signs on nonstarts and uniform conditional ranks, preserving the original one-letter law on all 4,382 words as in Report 21. The supplied parser regenerates at fresh with finite mean and the usual almost sure block averages. No path law was inferred from the signed operator.


## Phase count and consequences

The additional phases are $O(N^2)$ for the two lotteries and all countdowns, $N$ auxiliary states and one hub per tilted name, with fixed overhead for the other names and fresh. Choose $K_i$ by rounding $(h-C_0 N^2)\sqrt{\Gamma/\gamma_i}$ down to even integers for a sufficiently large fixed $C_0$. The phase budget holds since $\Gamma=(\sum_i\gamma_i^{-1/2})^{-2}$. The finite number of names keeps the combined denominator cost $O(b)$. Summing the weighted divergences proves
$$
 B=O(h^2/N),\qquad
 \ln\Delta\le -\Gamma h^2+O(hN^2).
$$
This proves $2\Rightarrow3$. The reverse implication from 3 to 1 is immediate. The [open reversible injection](../descent/Precision.md#reversible-realizations-and-what-they-cost) works unchanged with a refreshed uniform slot clearing all denominators and at most $h$ times its size in output receipts. Equal-size ports with stationary copies could have a different cost, since some lottery states are extremely rare. A finite closed deterministic device still fails the unmarked path requirement.

In the rational-tuple alternative $N=\lfloor\sqrt h/\log h\rfloor$ already gives $O(h^{3/2}\log h)$ common bits, retaining the leading coefficient. For a prescribed smaller positive exponent $c<\Gamma$, $O(h^{3/2})$ bits suffice in that alternative. To see this take $N=\lfloor\epsilon\sqrt h\rfloor$ for a sufficiently small fixed $\epsilon>0$. The phase loss is at most $C_0\epsilon^2h$ plus fixed rounding. In the proof the only estimate requiring $hN=o(b)$ beyond $h=o(b)$ and $hN=o(h^2)$ was dominance of $Q^{-1}$-scale errors by the smallest amplitude $d^K\ge\exp(-C_1 hN)$. This dominance holds whenever $C_1\epsilon^2<C\ln2$, by the same choice of $b$. Choose $\epsilon$ also so small that $(1-C_0\epsilon^2)^2\Gamma>c$. These upper budgets make no claim of optimality within this alternative.

The case left for number theory is explicit. For the actual $p_i$ and **specified** nonzero rational $m_i$, the parameters in question are the unique solutions $v_i>0,0<r_i<1$ of
$$
 \sum_{t\ge1}\frac{w_t}{1+v_i r_i^{t-1}}=\frac12,\qquad
 \sum_{t\ge1}\frac{t w_t}{1+v_i r_i^{t-1}}
 =\frac{1+|m_i|}{2p_i}.
$$
Uniqueness follows from strict convexity of the log partition function in the two affine log-odds parameters, since the geometric support contains two distinct dates. Infinite simultaneous approximation exponent and exact rationality are two different questions about these solutions. The equivalences show precisely why evidence about individual finite approximants or the primes of a chosen implementation cannot decide the unrestricted case.


## Finite tests and limits of verification

The standard-library [driver](arithmetic.py) uses exact fractions. Run `python3 -I arithmetic.py` and compare with [the log](arithmetic.log). To reconstruct [the data](arithmetic.json), use `python3 -I arithmetic.py --build`. The driver checks the following points.

* Ten rational test matrices use $K=2,4$, $N=3,4,5,6,8$, $b=32$, rates $u(2/3)^j$ and weights $(-1)^{j-1}256^{-j}$. These are test modes. The asymptotic theorem uses Report 20's approximants. Every auxiliary residual, positive injection, visit identity and geometric exit is checked. Perturbing one feedback entry by $Q^{-3}$ breaks the small residual test. Perturbing the hub breaks geometric restoration. The exact norm estimates bound all of the first 16 negative exits separately.
* With $K=4,N=8$ use the [original rational crossing](../signed/atlas/source.json). Two finite early plateaux at 48 binary places before the correction dates test exact fairness and moment correction for all eight tilted active addresses. The 16 conditional lotteries for the two signs replay exactly over their allotted 13 miss steps. These controls test materialization of a high-precision distribution using shared states. They make no assumption about the irrationality type of the actual slopes.
* An independent four-outcome family has base 257 and up to 65 steps. Its largest direct denominator costs 521 bits, while the common denominator for the delayed lottery uses only 26 bits. This saving charges time and temporary states. It cannot be used on a date requiring an immediate output.

The finite controls supplement the written asymptotic proof. They give no computational efficiency guarantee for finding rational approximants or compiling the stochastic rows to local turns.
