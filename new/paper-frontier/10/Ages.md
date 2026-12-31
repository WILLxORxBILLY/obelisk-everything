# C · What an old comparison costs

Time here is age since the **only allowed preparation epoch**, not time since the receiver decided to look. After an interruption the earliest legal read is $A$. The design uses a window $[A,A+c n^2]$ with fixed $c>0$, $A\ge a n^2$ for any fixed $a>0$, and the left installation of B. Starts use independently evolved copies of the same law at the commanded age. This excludes reseeding the walk at relative age zero, looking into a hidden seed and inspecting a whole trajectory. Costs count addresses, ages, precision and starts separately.

## The two comparisons in A

Set $\lambda_{pq}=(\cos(\pi p/n)+\cos(\pi q/n))/2$. Write $\Delta$ for maximum probability gap and $H^2$ for maximum squared Hellinger distance of the binary reads, with $H^2=2-2\sum\sqrt{P_0P_1}$. Uniformly over the waiting time, with constants depending only on $a,c$, the optimal rates are

| Offered ages | Surviving bit | $\Delta$ | Fresh starts for error at most $1/3$ at $D=2d$ |
|---|---|---|---|
| Even | $a_{\rm bit}$ | $\asymp n^{-4}\lambda_{11}^A$ | $\asymp n^8\lambda_{11}^{-2A}$ |
| Odd | $b_{\rm bit}$ | $\asymp n^{-8}\lambda_{12}^A$ | $\asymp n^{16}\lambda_{12}^{-2A}$ |

The harder branch sets the common budget if the branch is announced only after encoding. One well-chosen setting per offered branch suffices, repeated independently. To include full continuous rank when both are allowed, extend the two nonzero rows by B. Calibration errors bounded by $\eta$ on each probability make the two-bit task at minimum memory feasible at risk below $1/2$ precisely for $2\eta<\min(\Delta_{\rm even},\Delta_{\rm odd})$ with sufficient starts. The smallest sufficient fractional precision for fixed proportional slack is $4\log_2 n+A\log_2(1/\lambda_{11})+O(1)$ or $8\log_2 n+A\log_2(1/\lambda_{12})+O(1)$ respectively. In the former branch the exponent per $n^2$ of natural decay tends to $\pi^2/2$, in the latter to $5\pi^2/4$. The exact eigenvalues in the table matter for very old records. Arbitrarily long **finite** delays preserve exact observability, while polynomial starts require and suffice for $A=O(n^2\log n)$.

For a finite menu the exact one-bit robust information score is the largest squared Hellinger distance between the nearest admissible parameters of a setting, zero for intersecting intervals. At nonzero score $J$ the start price is $\Theta(1/J)$ by the likelihood threshold and affinity argument of [09 C](../09/Experiment.md). The adversary can use the nearest two laws at each setting even on an adaptive path. Conversely robust testing by a fixed threshold works under conditional drift by uniform coupling. For a single fixed address with disjoint intervals, solve the two simple endpoint binomial tests for minimax risk, randomizing at the count threshold. A applies including at finite budgets. The rate table holds under a fixed fractional slack below half the maximal gap.

*Proof of the table.* Use the [sine formula](../07-walk/Inverse.md) in right cuts $i,j$ starting at one, with $k$ the number of bins below the physical cut. Up to signs from the change of wall, a mode of the diagonal read on signed prefix $X=2H$ contributes
$$
 \frac{2}{n^2}\sin(kp\pi/n)\sin(kq\pi/n)\lambda_{pq}^t
       \sum_{ij} X_{ij}\sin(ip\pi/n)\sin(jq\pi/n)
$$
per ordered pair. Normalize by six when using integer prefixes. The reflected partner $(n-p,n-q)$ doubles each contribution at the right time parity and cancels it otherwise. At positive eigenvalues the first transform is $\sin(3x)\sin y+\sin x\sin(3y)$, $x=\pi p/n,y=\pi q/n$. The second is
$$ 8\sin x\sin y(\cos x-\cos y)^2(\cos x+\cos y) $$
by [09 D](../09/Construction.md). Their first nonzero unordered modes are respectively $(1,1)$ and $(1,2)$, of the indicated orders after the $2/n^2$ factor. The full first transform is bounded by $6xy$, the second by a fixed multiple of $xy(x^2+y^2)^2$. At $A/n^2\to\infty$ all other terms are negligible relative to the first by the Gaussian estimate below. Cut $k/n\to1/4$ works. At bounded $A/n^2$ the normalized modal series converges to the corresponding analytic heat series. Its leading time exponential has a nonzero spatial coefficient, so it cannot vanish throughout any open time and cut rectangle. Compactness gives the uniform lower bound by taking a convergent subsequence of start ages. The upper bound gains a further $(k/n)^2$ at small cuts, by bounding each sine by its argument. The probability bounds below then give $H^2\asymp\Delta^2$ at the optimum. This proves the table without replacing either branch by an uncalibrated modal measurement.

## A finite frequency law for every fixed mass

The channel weights need not be known templates. Here is a uniform price using **boundedly many frequencies** at arbitrary age. It also controls partial cancellations, including cases where the smallest mode vanishes exactly. Let $W$ be the symmetric lift of the difference between any two equal-margin probability tables of mass quantum $1/Q$. Write $\theta_i=\pi(i+1/2)/n$ for bins $0\le i<n$ and
$$
 d_{pq}=\sum_{ij}W_{ij}\cos(p\theta_i)\cos(q\theta_j).
$$
Take $B=4Q$ and $n$ sufficiently large depending on $Q$. Define
$$
 Z_A(W)=\max_{1\le p\le q,\ p^2+q^2\le2B^2}
 \lambda_{pq}^{A}\max\{|d_{pq}|,n^{-2}|d_{n-p,n-q}|\}.
$$

**Theorem 4.** There is a single list of a bounded number of left addresses in the stated window, including both time parities, whose maximum absolute response is comparable to $Z_A(W)$ **simultaneously for every pair**. Even all left queries of every age at least $A$ give at most a constant times this value. The analogous optimal squared Hellinger price is comparable to $Z_A(W)^2$. The list extends within the window to exactly $\binom{n-1}{2}$ independent rows. Constants depend on $Q,a,c$ only. Thus minimizing this explicit finite maximum over legal pairs gives the common worst separation up to constants. For fixed $Q$ this is an effective search over $O_Q(n^{4Q})$ pairs and constant many algebraic frequencies. Bit lengths for direct powering grow with $A$. No assumption that Fourier modes themselves are delivered is used.

*Upper estimate.* Telescoping the ordered reflecting walk or applying the discrete cosine transform gives the gap as the sum over $1\le p,q<n$ of
$$
 d_{pq}\lambda_{pq}^t
 \frac{\sin(kp\pi/n)\sin(kq\pi/n)}
 {n^2\sin(p\pi/(2n))\sin(q\pi/(2n))}.
$$
The margins remove both zero indices. Take $p+q<n$ and pair with the reflected partner. Its denominators replace sines by cosines and its time sign is $(-1)^t$. Zero eigenvalues contribute nothing. On these indices $\lambda_{pq}\le e^{-\pi^2(p^2+q^2)/(4n^2)}$ by the cosine product formula. For large $n$, $\lambda_{BB}\ge e^{-\pi^2(2B^2+1/2)/(4n^2)}$ by Taylor's theorem.

All unweighted coefficients inside the paired sum (including the reflected $n^{-2}$ weight) are bounded by
$$ C_Q(1+p+q)^{C_Q} Z_A(W)/\lambda_{BB}^A .$$
Indeed there are at most $B$ distinct occupied bins. Interpolate $T_p(z)=\cos(p\arccos z)$ on their $z_i=\cos\theta_i$ by a polynomial of degree less than $B$. The divided differences are bounded by derivative suprema divided by factorials. By the polynomial Markov inequality applied repeatedly, these are polynomial in $p$ for fixed $B$. Newton expansion on $[-1,1]$ gives the same bound on coefficients in the fixed Chebyshev basis. Apply in both coordinates. For reflected indices use $\cos((n-p)\theta_i)=(-1)^i\sin\theta_i\,U_{p-1}(z_i)$ and interpolate $U_{p-1}$ whose supremum is at most $p$. This time the reference list has indices 1 through $B$. Both interpolation arguments work even with arbitrarily close nodes.

Outside the prescribed disk the Gaussian ratio consequently dominates all polynomial losses, even for $A/n^2$ unbounded. The low denominator factors divided into the numerator are bounded by $C(k/n)$ per axis. The reflected factors after removing $n^{-2}$ cost at most $C(k/n)(1+p)^2$ per axis since $1/\cos(p\pi/(2n))\lesssim1+p$. This proves the upper estimate $C(k/n)^2 Z_A$.

*Actual lower readings.* Normalize the coefficients at age $A$ by $Z_A$ and extract a subsequence for each fixed index pair. The maximum on the finite disk stays one somewhere. It cannot be zero for a nonzero difference by interpolation and invertibility. The tail estimate permits passage to limits at $k/n=x$ and $(t-A)/n^2=u$ on an interior rectangle. Separately for the two time parities the limits are sums of
$$
 \sin(p\pi x)\sin(q\pi x)e^{-\pi^2(p^2+q^2)u/4}
 \left(\frac{4\alpha_{pq}}{\pi^2pq}\ \pm\ \beta_{pq}\right)
$$
with the two normalized coefficient lists $\alpha,\beta$ and the ordinary multiplicity of an unordered pair. If both vanished identically, split the signs and use analyticity and successive slowest exponentials to isolate each shell $p^2+q^2$. Within a shell each pair has a unique sum frequency $p+q$ larger than the shell radius, whereas all difference frequencies are smaller. Product-to-sum proves independence on every open cut interval. This contradicts the retained maximum. If no fixed finite grid gave a constant lower bound, take failures on successively denser grids with $n$ tending to infinity. The same compactness argument gives the contradiction. Bounded cut shifts preserve the limits. Shift each selection in its neighborhood to maintain row independence using the [single-tick nullity bound](../08/Design.md) of at most one. Complete by Theorem 2. The extra readings need not be sampled repeatedly.

*Probability control.* For $t\ge a n^2$ either preparation has cumulative event probability between $c_a(k/n)^2$ and $C_a(k/n)^2$ and failure probability bounded below, uniformly at left cuts for large $n$. To see it for an individual starting cell, include zero frequencies in the same expansion. Along any sequence with starting fractions, $k/n$ and $t/n^2$ converging (allow infinity in time), divide by $(k/n)^2$. The reflected part tends uniformly to zero by its $n^{-2}$ factor and the polynomial bounds. The low series converges by Gaussian domination to the product of the two average Neumann heat densities over the target interval, with generator $\partial_{xx}/4$. At zero interval length take the boundary density. It is positive by the reflected Gaussian formula, tends to one at infinite time, and an interval of length at most half misses positive mass. Compactness and mixtures prove the claim. Therefore the square-root denominators cost at most $C_a n/k$, proving the squared information bound. Absolute separation supplies the reverse inequality.


## When the age is diffusive

Define $J_{\rm wall}(Q)$ on two ordered half-lines, left before right. Use arbitrary finite subsets of nonnegative integer distances. Within the left block the table order is increasing distance, within the right block decreasing distance. Keep global zero margins and positive integer mass at most $Q$ for a nonzero signed trade. Test each same-wall block separately by [08 A](../08/Orders.md), now **including** zero exponents even if that block alone has leaking margins. Test the left-right block by ordered products separately. Use the same even-even and signed odd-odd powers of $2i+1$ and the odd surcharge two. Take the maximum first nonzero cost. This is finite by interpolation of the at most $4Q$ occupied squared labels per wall, symmetrizing on the same wall. Sorting identifies the triangular atom.

**Corollary.** For $a n^2\le A\le b n^2$ at fixed $a,b,c>0$, the worst gap in Theorem 4 is
$$ \Theta_Q(n^{-J_{\rm wall}(Q)}),\qquad
 J_{\rm wall}(Q)\ge K(Q). $$
For $2\le Q\le20$ equality holds. In particular the trade in A at five with identical padding instead of the even carrier has the minimax order eight at any such interruption. The ordinary fresh-start identification price is proportional to the inverse squared gap at fixed risk with supplied margins. Each fibre has at most $Q!$ alternatives. Use the pairwise tests of [09 C](../09/Experiment.md) and the common schedule above. This statistical claim concerns a forgotten table with no informative internal supplement.

*Proof.* A fixed two-wall witness can be placed for all sufficiently large $n$. Taylor expand the finite low and reflected indices separately at their two walls. Reflection contributes fixed mode signs and common parity signs on each block. Low terms involve even powers. High terms involve signed odd powers and the read weight $n^{-2}$. Thus the finite maximum is $O(n^{-J_{\rm wall}})$. One-wall witnesses are included.

For the converse partition any occupied bins into two end sets at an empty interval of rescaled positions of width bounded below in terms of $Q$, chosen inside $[1/3,2/3]$ (at most $4Q$ sites). Regard the bins as a two-wall trade using their actual distances to their own ends. Some test of cost $d\le J_{\rm wall}$ is nonzero. In normalized coordinates its absolute value is at least a fixed multiple of $n^{-d}$ by integrality. This test is bounded by a constant times $Z_A$. Indeed choose a smooth cutoff for each side transitioning in the empty gap with bounded derivatives. Write rescaled distance as $\theta/\pi$ on the left and $1-\theta/\pi$ on the right. Its even powers times cutoff are smooth functions of $\cos\theta$ with uniformly bounded derivatives through order $B$ because the other endpoint is excluded. For odd powers divide by $\sin\theta$ first, obtaining the same smoothness. The alternating wall sign agrees with $(-1)^i$ up to a constant per side. Interpolate on the occupied nodes exactly as in Theorem 4. A symmetric same-wall test and a cross test on separate supports are then bounded by the indicated low and reflected coefficients, using the common margins for zero modes. On this bounded age interval the retained eigenvalue weights are bounded below. This proves the claim without assuming the atoms stay near their walls.

### A three-block bound and the price of restoring order

For every $Q\ge2$,
$$
 K(Q)\le J_{\rm wall}(Q)
 \le \min\{K(\lfloor4Q/3\rfloor),\ \max(K(Q),2\lfloor Q/3\rfloor)\}.
$$
In particular the two exponents agree whenever $K(Q)\ge2\lfloor Q/3\rfloor$. This covers $2\le Q\le20$ by the witnesses through mass ten in [09 D](../09/Construction.md) and monotonicity. Equality here transfers the invariant. It does not evaluate unknown one-wall values.

Write the blocks as $L,X,R$ in physical order. Columns of $L$ and rows of $R$ sum to zero. Let $u$ be the row sums of $L$ and $v$ the column sums of $R$. Then $X$ has margins $-u,-v$. Each block and each leakage vector has zero total. Use $q$ for its positive mass. If $u=0$ we can embed this trade on one wall. In that case a nonempty $L$ alone works by transposition. Otherwise place all left distances beyond all right distances by multiplying their signed odd coordinates by a sufficiently large integer congruent to one modulo four. There is no left-left order constraint and the ordered cross tests scale monomial by monomial. If $v=0$ use reflection and transposition first.

Suppose the order is $2s>K(Q)$. Both leakages must be nonzero. Testing each end with the symmetric even powers including exponent zero kills the moments of its leakage on squared odd labels through degree $s-1$. Thus both $q(u),q(v)\ge s$ by Newton identities and uniqueness of those labels. But
$$
 q(L)\ge q(u),\quad q(R)\ge q(v),\quad q(X)\ge\max(q(u),q(v)).
$$
This proves the second upper bound. In particular any exceptional order forces two equal-power collisions on odd squares and an ordered coupling with the required mixed moments.

There is an explicit repair for the first upper bound. Reflect the problem if necessary so $q(u)\le q(v)$. Replace $L$ by
$$
 L'=\operatorname{diag}(u)-L^\top .
$$
The row and column sums are unchanged, the triangle is now in the required right-wall orientation and the cost increases by at most $q(u)\le\lfloor Q/3\rfloor$. All symmetric tests below $2s$ still vanish. On the diagonal **even the odd-odd tests** are powers of squared labels of degree below $s$, so the repair is invisible to those tests. Scale the left labels as above. Every left-left term scales homogeneously and the cross block remains nonempty. This gives a legal one-wall witness, proving the bound. Thus even without a universal label cutoff, bounded rescaling of the mass transfers the growth law in both directions. [Replay](repair.py) exercises the reversal on integral examples with two leaking ends.


## The center can be exponentially expensive

**Theorem 5.** Restrict the two-bit experiment to one fixed detector $k$ (bins below it), $1\le k\le\lfloor n/2\rfloor$. Write $x=k/n$, $d_x=1/2-x$. With age choice within the same window, uniformly even as the location moves with $n$,
$$
 \Delta_e(k)\asymp n^{-4} x^2\lambda_{11}^A,\qquad
 \Delta_o(k)\asymp n^{-8} x^2\left(d_x\lambda_{12}^A+\lambda_{13}^A\right),
 \qquad H_*^2(k)\asymp \Delta(k)^2/x^2 .
$$
Thus a single detector around a quarter of the path is order optimal for both bits. At the exact center on even-sized paths, odd-branch sample cost relative to the optimal order grows like $(\lambda_{12}/\lambda_{13})^{2A}$. At the nearest left cut for odd $n$ this loss saturates at order $n^2$. Its crossover occurs at
$$
 A=\frac{\log(2n)}{\log(\lambda_{12}/\lambda_{13})}
 \sim\frac{4}{5\pi^2}n^2\log n .
$$
These are probability and sampling statements, independent of a continuous full-rank duty. Moving to a differently labeled path by transporting both the sensor and its whole environment gives no such improvement in relative location.

*Proof.* The first unordered modes for the odd channel are $12,13$ since the diagonal is identically absent. At the first, the sensor weight divided by $x^2$ is comparable to $d_x$ throughout the interval by the sine product formula. At the second the normalized weight is bounded and bounded away from zero near $1/2$. Both initial coefficients have nonzero scaled limits. All later terms are bounded by the same Gaussian tail argument with the next larger shell. For bounded rescaled age, divide by $x^2$ and pass to a limit of locations, extending $\sin(p\pi x)/x$ continuously to zero. Either the first or the second time exponential is present. Analyticity excludes vanishing on an interval of times. For unbounded rescaled age divide further by $d_x\lambda_{12}^A+\lambda_{13}^A$. All later terms disappear and the two nonnegative relative weights sum to one. When the second has nonzero limiting weight we must approach the center. Thus the limiting combination has a nonzero coefficient. Its two time exponentials are distinct, so even cancellation at one age cannot persist on the window. For the even channel use the same argument with just mode 11. The probability control in Theorem 4 proves the Hellinger comparison in both directions. The same proof lets a fixed number of sufficiently dense time samples, rounded to the required parity, witness these orders. It does not prescribe stopping at a possibly cancelling time.

For $A/n^2\to\infty$ the best odd **gap** location converges to $\arccos(1/\sqrt3)/\pi$ by maximizing $\sin(\pi x)\sin(2\pi x)$. For binary information the additional success and failure denominators matter. It would be incorrect to optimize all three resources by the unweighted spectral amplitude alone.
