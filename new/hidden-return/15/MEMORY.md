# Appendix C · Which state must persist?

## C1 · Initial rank and autonomous dimension

Study the differences of B1. A signed autonomous linear realization is a fixed initialization B, fixed linear update J and fixed readout C with $C J^t B=M_t$ on all inputs. Reversible here means J invertible. We count real dimensions. There is no positivity requirement on these internal coordinates. The supplied reference trajectory is subtracted. Its storage is outside this difference service.

**Theorem 15.10.** Put
$$
 z=\lfloor(m-1)/2\rfloor,\qquad R=N+m-1.
$$
Every finite age $\tau$ retains all N unknowns in the full state $T^\tau E$ and in its future endpoint stream. The least autonomous dimension for infinite prediction from time zero is R. If output begins at time one, it is $R-z$ and admits an invertible update. With clock-dependent readout the minimum is N in either case.

**Proof.** In the symmetric space write F for the diagonal matrix with entries $(-1)^i$. Then $TF=0$. The span $\mathcal R=E+TE$ equals $F^\perp$. Indeed the diagonal contributions of adjacent squares are multiples of $e_i+e_{i+1}$, spanning the required hyperplane. Thus $\mathcal R$ has dimension R and is invariant.

The kernel of T on symmetric arrays has dimension $z+1$. In the sine basis in B4 its eigenvalues are $(\cos(p\pi/n)+\cos(q\pi/n))/2$ for $p\le q$. Zero requires $p+q=n$. A kernel basis is
$$
 F,\ FL^2,\ldots,FL^{2z}.
$$
These matrices are symmetric, anticommute with L and have distinct last nonzero bands. For $j\ge1$ subtract the projection onto F to get a basis $k_j$ of $K=\mathcal R\cap\ker T$. By self-adjointness $\mathcal W=T\mathcal R=\mathcal R\ominus K$ and T is invertible on $\mathcal W$.

<!-- page -->

## C2 · The missing impulse

No nonzero element of E lies in the kernel. Otherwise every diagonal output, including time zero, would vanish, contradicting B2. Since T is self-adjoint the same holds for every positive power. This proves injectivity on the original inputs, even after a long delay. Observing m consecutive profiles identifies any symmetric starting state by B2.

The shifted response streams from E and TE therefore span R dimensions. Every autonomous representation must span these streams with its states. T on $\mathcal R$ attains the bound. Starting at time one replaces those two spaces by TE and $T^2E$, spanning $\mathcal W$. Starting any positive number of dates later gives the same bound since T is invertible there. With a public clock keep X unchanged and apply $M_t$ as readout. The N-dimensional input rank forces this minimum for linear initialization even with a nonlinear decoder.

If $z>0$ there is **no finite invertible autonomous linear realization from time zero for all dates**. A nonzero element of K is of the form $Uu+TUv$. Its stream has a nonzero first value and every later value zero. Any proposed realization gives this stream from $Bu+JBv$. An invertible finite matrix obeys a characteristic equation with nonzero constant term. Such a stream violates that equation at the first date. If $z=0$ the ordinary realization itself is invertible.

The impulse argument concerns linear combinations of different ages in an autonomous representation. No pair of original inputs has merged in the physical table at a finite date. This distinction explains why a clock can reduce the dimension. Conversely a deterministic finite permutation with a time-independent readout has periodic responses, even after averaging over an initial law. Every nonzero input here has a nonzero response tending to zero since $\|T\|=\cos(\pi/n)<1$. Thus no such permutation fits the infinite stream from time zero. From time one the same reasoning applies.

<!-- page -->

## C3 · The exact reversible price through a finite horizon

**Theorem 15.11.** For all $H\ge m-1$ the minimum dimension of an invertible autonomous signed linear realization of $M_0,\ldots,M_H$ is
$$
 D_H=R+\sum_{j=1}^z \max(0,H-1-2j).
$$

**Lower bound.** For a candidate $(B,J,C)$ let $U_l$ be the span of the images of $B,JB,\ldots,J^lB$. By B2, B has rank N. Since $CB=0$ and $CJB$ has rank $m-1$, $\dim U_1\ge R$. For $2\le l\le H$ put $h=H-l$. Compare $U_l$ with its subspace $J U_{l-1}$. Read both through the next $h+1$ outputs including the present one. Every column tested is within the prescribed horizon. The images therefore agree exactly with the corresponding true truncated response spaces from $\mathcal R$ and $\mathcal W$ respectively. This uses $l\ge2$ for the second span.

Let $\mathcal B_h$ be the symmetric band space through width h. By B2 the truncated tests span $\mathcal B_h$. Their rank on a subspace is its dimension of projection onto those bands. The rank difference on $\mathcal R$ and $\mathcal W$ is
$$
 \dim(\mathcal B_h\cap\mathcal W^\perp)-
 \dim(\mathcal B_h\cap\mathcal R^\perp)
 =\dim(\mathcal B_h\cap K)=\min(z,\lfloor h/2\rfloor).
$$
Here F is diagonal and the $k_j$ have distinct leading bands $2j$. A linear map cannot enlarge the dimension difference of nested spaces. Invertibility gives $\dim J U_{l-1}=\dim U_{l-1}$. Sum over l. The term for j is counted for $2\le l\le H-2j$, giving the formula.

<!-- page -->

## C4 · An attaining update

Choose linear functionals $g_j$ on $\mathcal R$ vanishing on E with $g_j(k_i)=[i=j]$. They exist since $E\cap K=0$. Let $r_j$ be the symmetric unit pair supported at $(0,2j),(2j,0)$. Their projections onto K form a basis. Indeed the pairing with $k_i$ vanishes for $i<j$ and is nonzero when $i=j$ by the unique length-$2j$ path across that distance.

Start with U on $\mathcal R$ and empty scalar delay lines. Retain O on the main state. Each update sends the main state v to $Tv$ plus the following additions. For each j shift $g_j(v)$ into a line of length $\ell_j=\max(0,H-1-2j)$. Add its old final entry times $r_j$. For length zero add $g_j(v)r_j$ directly.

If the updated state is zero, projecting the main part onto K forces every added scalar to vanish. Therefore $Tv=0$. From the new lines and the direct additions every $g_j(v)=0$, so $v=0$. All old line entries also vanish. This proves invertibility on exactly $D_H$ dimensions.

Since $g_j$ vanishes at initialization, the first possible extra arrival on the main state is at $2+\ell_j$. A pure $r_j$ injection requires another $2j$ steps to reach the diagonal. More formally, expand the main recurrence by variation of constants. Every injection at any date has this delay under the unmodified T, even when its amplitude depends on earlier injections. Hence every output through H is correct. This proves attainment.

[Exact matrices](data/lifts.json) include a 15-dimensional realization at six bins and horizon four. [Construction](walk.py) checks invertibility, every input column at every promised date, rank differences at all cuts and the first additional date on 21 choices. Nothing in the construction installs reverse access on the physical walk.

<!-- page -->

## C5 · What a longer memory buys

For six bins $N=10,\ R=14,\ z=2$. Thus
$$
 D_H=14+(H-3)_+ +(H-5)_+\qquad (H\ge4).
$$
At horizon eight the two delay lines have lengths five and three. Both can first affect the answer at nine. The cost of another promised tick is two dimensions from horizon five onward. The last-tick ambiguity in B6 has a different cause. Even a fully invertible forecast is unhelpful if only three of the ten initial combinations reached the observer.

![The detector has already reached full rank while reversible realization continues to grow.](atlas/05.png)

**Public time and stored time.** In the clocked solution the time label is supplied to the readout. If it must be kept internally, specifying a horizon and a reset or stopping policy matters. For example one can hold X and a separate phase on a cycle of length $H+1$ with phase-specific output. On a fixed nonzero input whose first $H+1$ states require distinct residual responses this many phases would be necessary. In general states may be reused when constraints on the remaining outputs permit it. This mixed discrete and linear model is outside 15.11.

**Physical interpretation.** Inverting the update in C4 reverses an auxiliary register of signed differences. Inverting T on $\mathcal W$ recovers another signed table in that space. Neither procedure restores a sampled point. C7 gives a distinct restoration task with actual branch information.

<!-- page -->

## C6 · Forgetting with finite accuracy

**Theorem 15.12.** Give the observer X in a fixed Euclidean ball of positive radius inside a feasible fibre, and a public age $\tau$. It must encode X once and answer all endpoint questions at dates $\tau,\tau+1,\ldots$ to maximum error $\epsilon$. The minimum worst-case fixed-length bits are
$$
 \sum_{i=1}^N \big[\log_2(\lambda_i^\tau/\epsilon)\big]_+ +O_n(1).
$$
The additive constant also depends on the chosen radius. To compute the $\lambda_i$, list the rows of U in an orthonormal eigenbasis of T ordered by decreasing absolute eigenvalue. Keep each row independent of its predecessors and record its absolute eigenvalue. Stop at N. All retained values are positive by C1.

**Proof.** The supremum of future output norms on a difference v is comparable to $\|T^\tau Uv\|_F$. The upper bound follows from contraction. The first m outputs give the lower bound by injectivity in B2 and finite dimensionality. Each discarded row is a fixed combination of earlier selected rows. Its multiplier in absolute value is no larger than theirs at every age. Hence the latter norm is comparable uniformly in age to the norm of the N selected row coordinates scaled by $\lambda_i^\tau$. Before scaling this invertible coordinate change sandwiches the input ball between translated boxes with fixed positive side lengths.

Cover the scaled outer box by a grid of mesh proportional to $\epsilon$. For the lower bound pack the inner box with separations larger than twice the allowed output error after the norm comparison. The two counts differ from $\prod_i\max(1,\lambda_i^\tau/\epsilon)$ by fixed factors. Taking logarithms proves the claim, allowing arbitrary encoders.

At six bins the [ten absolute rates](data/details.json) in descending order are
$$
 (\sqrt3/2)^{[2]},\quad ((1+\sqrt3)/4)^{[2]},\quad (1/2)^{[2]},\quad
 (\sqrt3/4)^{[2]},\quad 1/4,\quad (\sqrt3-1)/4,
$$
where brackets give multiplicity. [Exact elimination](checks/details.py) uses the sine rows restricted to the ten squares.

The top rate is exactly $\cos(\pi/n)$ since the first sine mode squared sees off-diagonal inputs. Thus the worst output tail decays at this rate up to fixed factors. Exact finite-age rank never falls. At positive tolerance a single message eventually suffices. This is a coding bound for known input, without a claim about memory for computing that code online from noisy readings.

<!-- page -->

## C7 · Restoring the sampled pair

**Theorem 15.13.** Suppose the attempted direction includes the choice of lower or upper coordinate **before sorting**. With this public direction and the arrival cell, the worst one-step exact restoration tag is binary. With a whole direction log and just a final tag for the starting cell, the worst required alphabet at length $2(n-1)$ is $n(n+1)/2$.

For a known direction a successful move has at most two candidate sources by undoing on either ordering and checking that the source was sorted. Blocking supplies only the target itself. For example increasing the lower coordinate can be blocked only at the double maximum. There the two orderings coincide. Increasing the upper coordinate cannot cross the other and allows at most one successful predecessor. Reflection and exchanging coordinates handle the decreases. Arrival at the double maximum when increasing the upper coordinate has both the blocked source and the source one step below. Thus a bit is sharp. Order the predecessors and store the index. The local bijection between source and allowed (destination, index) pairs has an explicit inverse. A stack of these tags suffices to rewind all attempts.

Attempt increasing the upper coordinate $n-1$ times and then increasing the lower coordinate $n-1$ times. Every cell reaches the double maximum under that same feasible log. A final tag must distinguish all starting cells. Storing the start suffices, since the known attempts reconstruct the path. The worst-case alphabet counts tags, with bits rounded up. An independent full start register and a local tag stack are different implementations.

With unlogged directions the kernel has overlapping output supports for distinct sources. A stochastic left inverse would have to send any shared output surely to both. Bayesian reversal under a prior merely samples a compatible history. The atlas conditions on the displayed terminal diagnostic alone. [Arrival](native/Arrival.obl) checks six-bin preimage fibres. [Query](native/Query.obl) checks the separate predictive distinctions. These are finite tests of the claims, without adding an undo command to PairFold.
