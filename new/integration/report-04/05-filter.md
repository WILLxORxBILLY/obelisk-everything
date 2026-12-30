# 05 · An infinite conditioned experiment

The finite presentation hypothesis of 01 matters. Here is a matching result **outside** it, continuing the [positive-evidence control](../report-03/02-conditioned.md). Prepare $K=0,1$ with weights $2/3,1/3$. A repeated specified keep has likelihoods $1,1/2$. Exposure is always positive. Ask only at stopping for the binary posterior, or in a second experiment for a noisy version. Write the two probabilities of a yes as
$$
 p_n=(2^{n+1}+1)^{-1},\qquad w_n=1/2+p_n/8.
$$
The second is a fixed stochastic postprocessing. These are **separate** contracts. There is no output of the likelihoods, keep outcomes or an independent draw along the way. This is the added filter control and not a change to the original December return.

## Theorem 7 · A positive tail can still cost linear dimension

| Terminal yes probability | Exact classical | Exact quantum | Critical error |
|---|---|---|---|
| $p_n$ | $\Theta(T)$ | $\Theta(T)$ | $1/6$ |
| $w_n$ | $\Theta(T)$ | $\Theta(\sqrt T)$ | $1/48$ |

At or above the critical error one state suffices. At each smaller fixed positive error both rows have the orders of Theorem 3. Thus adding fixed terminal noise can change the **exact growth exponent** even when every finite target already has full support.

### Proof

Classically a clock of length $T+1$ works. With $s$ distinct frequencies a linear response to an orbit is an exponential sum. Subtract and divide out the affine offset and scale if needed, including eigenvalue 1 in the list. Multiplying by $2^{n+1}+1$ and subtracting one gives at most $2s+1$ distinct frequencies including the doubled radii. The first $2s+1$ samples cannot all vanish by Vandermonde independence, since every doubled-radius coefficient would vanish. Thus $T<2s$, with $s\le D_C$ or $s\le D_Q(D_Q-1)+1$.

**Amplitude obstruction for the unmodified posterior.** Pull the yes test back to an effect $E$. With initial state $\rho$, consider Hilbert–Schmidt vectors
$$
 v_j=E^{1/2} U^{T-j}\sqrt\rho,\qquad \|v_j\|_2=\sqrt{p_{T-j}}\quad(0\le j\le T).
$$
If $d\le T/32$, the first $d$ norms are at most $2^{-(T-d+2)/2}$. Yet the last norm is $1/\sqrt3$. Extend the vector sequence by the same unitary formula. Its generating series multiplied by $P(z)=\prod_{l=1}^d(1-\lambda_l z)$ for the eigenvalues of $U^{-1}$ is a polynomial of degree below $d$. Each numerator coefficient has norm at most $2^d$ times the initial bound by the elementary symmetric coefficient estimates. Coefficient $j$ of $1/P$ has magnitude at most $\binom{j+d-1}{d-1}$ by geometric expansion. Consequently
$$
 \|v_T\|_2\le d\,2^d \binom{T+d}{d}2^{-(T-d+2)/2}<1/\sqrt3 .
$$
Indeed the binomial is bounded by $(\mathrm e(T+d)/d)^d$, increasing as a real function of $d$, at most $(33\mathrm e)^{T/32}<2^{7T/32}$, and $d\le2^d$. This contradiction gives the linear bound. The same method applies to any nonzero initial event with exponentially decaying probabilities, regardless of the conditioned model generating them.

**Exact positive interpolation for the noisy posterior.** Take the clock of 02 with $m=d(d-1)+1>T$. On the cyclic group set $f(n)=p_n/8$ for $0\le n\le T$, zero elsewhere, and
$\widehat f(k)=m^{-1}\sum_n f(n)\exp(-2\pi i kn/m)$.
Index the effect by the difference set. Put $1/2+\widehat f(0)$ on the diagonal and $d\,\widehat f(j-i)$ at $i\ne j$. This Hermitian matrix has expectation $1/2+f(n)$ in the clock state by uniqueness of ordered differences and Fourier inversion. Its distance from $I/2$ in operator norm is at most the maximum absolute row sum of the perturbation, bounded by
$$
 \frac{1+d(d-1)}m\sum_n |f(n)|<1/8 .
$$
Thus this is a genuine binary effect. More generally the same construction around a constant $b\in(0,1)$ works for any real perturbation with total absolute mass at most $\min(b,1-b)$. No history-controlled terminal map is needed.

**Positive error.** For either decreasing sequence the midpoint of initial and limiting probabilities achieves the tabled threshold. Below threshold choose a fixed stride $k$ with the first value differing from every time $\ge k$ by more than twice the tolerance plus fixed positive slack. Apply the permutation or eigenangle recurrence of 01 to $U^k$. For the upper bound truncate the sequence to its limit with uniform error less than half the budget, then use the unary transient construction of 02 with the remaining budget. This argument applies to any convergent terminal state sequence for which the initial-to-limit distance witnesses the enclosing radius as half that distance.
