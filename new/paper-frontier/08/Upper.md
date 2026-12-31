# B · A hard pair against every query

Use a fixed right-wall template of order $K$ from [A](Orders.md). Constants may depend on it. Let $p,q$ be the probabilities of the cumulative event below $k$, $1\le k\le\lfloor n/2\rfloor$, and let $h^2$ be squared Hellinger distance, without the factor $1/2$. Uniformly over time $t$,
$$ |p-q|\le C n^{-K} e^{-c n^2/t},\qquad h^2\le C n^{-2K} e^{-c n^2/t}.$$
The expressions are zero at time zero. Identical padding can only decrease the gap and squared distance by convexity. We prove the bounds directly for the two lists. The argument also applies to the opposite-wall three-cycle with the ordered tests of A.

## The two Fourier contributions

Fold the unrestricted square walk at half-integer walls. Its characteristic function for one tick is $\lambda(\theta,\phi)=(\cos\theta+\cos\phi)/2$. The displacements $(U,V)$ have independent Rademacher sums $U+V,U-V$ of length $t$. This gives the exact parity restriction. A bin with coordinate $j+1/2$ below the cut lies in a folded interval of $2k$ consecutive half-integers centered at a multiple of $2n$. Their Fourier sum about that center is
$$ L_k(\theta)=\sin(k\theta)/\sin(\theta/2).$$
For a right source use position $n-(a+1/2)$. Reflected images can be paired about $n$ since the target set is invariant under that reflection. Thus replace the source offset by $\cos((a+1/2)\theta)$, leaving image phases at odd multiples of $n$. For a left source the phases use even multiples. In each pair of image integrals the common factor is
$$ \lambda^t L_k(\theta)L_k(\phi)\sum D_{ab}
  \cos((a+1/2)\theta)\cos((b+1/2)\phi). $$
Use the symmetric part of $D$ on one wall since both walkers have the same target. Use the ordered table across walls. Overall normalization is by $Q$ and the usual Fourier measure. Integrate each variable over one period. The half-integer factors together are periodic.

Near zero the cosine sum vanishes to total order at least $K$. Near $(\pi,\pi)$ the two cosines become signed sines, so the sum vanishes to order at least $K-2$. But $L_k(\pi+u)=(-1)^k\sin(ku)/\cos(u/2)$. This restores one order per axis. Near either saddle the absolute value of the full factor apart from $\lambda^t$ is therefore at most
$$ C k^2 (|u|+|v|)^K e^{k(|\Im u|+|\Im v|)} $$
in a fixed small complex neighborhood, using local coordinates $u,v$. This bound retains both powers of the cut length even at the outermost sensor. Away from the saddles use the crude bound without the order factor. The negative saddle cannot be discarded in discrete time.

## Off-diagonal estimates

Let $d_1,d_2$ be distances from the wall centers of the two sources to the nearest target interval. These are $n-k$ on the right and zero on the left. Put $D_0^2=d_1^2+d_2^2\ge n^2/4$. First suppose $C_0 n\le t\le n^2$ for a sufficiently large constant $C_0$. For each image center difference $b_j$ shift the corresponding contour by imaginary magnitude $\eta_j=2d_j/t$ toward decay, using the sign of $b_j$. For the left axis with $b_j\ne0$ use $2(n-k)/t$ instead to sum the remote images. There are no poles. By Taylor expansion around either saddle, for any small fixed $\epsilon>0$ and sufficiently small shifts,
$$ |\lambda|^t\le \exp((1+\epsilon)t|\eta|^2/4-c t|\Re(u,v)|^2).$$
Indeed the real quadratic term of the analytic logarithm is $(|\eta|^2-|\Re(u,v)|^2)/4$, with quartic remainder. The compact complement has exponential decay in $t$. Image phases contribute $\exp(-\sum_j |b_j|\eta_j)$. Combining with the cut factor leaves decay from $|b_j|-k$. The nearest right images have $|b_j|=n$. Additional images are summed by geometric series with ratio at most $\exp(-2n^2/t)$. The remote left images have still larger distances. Gaussian integration and absorption of polynomial factors in $n/\sqrt t$ give, with arbitrarily small fixed loss $\delta>0$,
$$ |p-q|\le C_\delta (k/n)^2 n^{-K}
           \exp(-(1-\delta)D_0^2/t). $$
Before absorption the prefactor is bounded by $C k^2 t^{-1-K/2}(1+n/\sqrt t)^K$. The complex shift with the exact quadratic coefficient is useful because sampling needs a relative estimate.

The success probability of each table is at least
$$ c_\delta (k/n)^2\exp(-(1+\delta)D_0^2/t). $$
Here are details for the lattice and the tails. In each nearest unfolded interval take a window of length comparable to $\min(k,1+t/n)$ near a closest point, allowing bounded adjustment for the fixed starting offsets. Use at least two consecutive sites, available even at $k=1$. On a left axis use a window around the starting wall. At least a constant fraction of pairs have the required parity. The two Rademacher sums give point mass at least
$$ c t^{-1}\exp(-(1+\epsilon)(U^2+V^2)/t) $$
by Stirling, since $|U\pm V|/t$ is uniformly small for large $C_0$. The adjustments add at most a constant to the exponent for these windows. Their product divided by $t$ costs at most a polynomial loss in $n/\sqrt t$ relative to $(k/n)^2$, absorbed by the remaining $\delta$. For failure it suffices that the right walker stays in the right half, with probability uniformly bounded below by summing central displacements within $n/4$ of its starting wall. Apply
$$ h^2\le (p-q)^2\left(1/\max(p,q)+1/\max(1-p,1-q)\right) $$
with the continuous zero conventions. Taking $\delta<1/3$ leaves positive exponential decay. If $t<C_0 n$, a right walker must travel at least $n/2-O(1)$ for success. Hoeffding gives the required estimates directly, since $h^2\le2|p-q|$ and the exponential absorbs every fixed power of $n$.

## Long times

For $t\ge n^2$ use the Fourier sum on the torus of side $2n$ in place of images. The same two order estimates, with frequencies spaced by $\pi/n$, yield $C(k/n)^2 n^{-K}$ by summing a polynomial times a Gaussian in the frequency indices. The two probabilities are at least $c(k/n)^2$ and failures at least $c$. Indeed in either event use central intervals of length $2k$ or $2(n-k)$ in each unfolded coordinate, translated to within $O(n)$ of the start. Include translates through distance $O(\sqrt t)$, at least a constant times $\sqrt t/n$ copies per axis. A constant fraction of pairs have the correct parity. Stirling gives point mass at least $c/t$. This proves the all-time bounds.

For the opposite-wall witness, cuts beyond the middle are handled by reflection and complementation. The difference in probabilities for both below equals that for both above because the individual walker margins agree. For the reflected small interval the same lower bound holds for both inside. For the original large interval one can require both walkers inside the large interval, one crossing distance $n-k$ for the original cut $k>n/2$. The preceding window argument gives at least $c_\delta\exp(-(1+\delta)k^2/t)$ for $C_0 n\le t\le n^2$ since the available length is at least $n/2$. For the other outcome the reflected small-interval lower bound suffices. The short and long cases follow as before. Finally any scalar lazification in [07 E](../07-walk/Inverse.md) is a common mixture of standard times no later than the query, so convexity preserves the obstruction.
