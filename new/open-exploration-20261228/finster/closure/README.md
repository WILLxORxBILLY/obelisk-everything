# 10 · Forced contacts and the sharp price of changing radius

[Sharp theorem](sharp/README.md) · [Interactive atlas](atlas/Closure.html) · [Replay](Replay.md) · [Verification log](verification.log) · [Preceding bundle](../hinge/README.md) · [Starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/commit/933628c685fe81cf7813734098f75851715fa82b)

**The cost near the sixteen-point demicube is now sharp over arbitrary balanced laws.** Tilting the directions removes the linear price increase in the original failed cubic test. A quadratic cost remains even with freely chosen probabilities, orientations, radii and support size. Separately, every law supported on singular matrices loses at every radius. The unrestricted crossing is still open. No strict cheaper law is exhibited.

## 1. What the sharp constant measures

Use the [positive-trace normalization](../support/mixed/README.md) and two independent draws. The assigned price $L=64(S+\kappa T)/(1+4\kappa)$ at $\kappa=7/172$ is $47/50$ on both W and D. This is $S+\kappa T=47/2752$. The trace-four shape spectrum is $1+R\pm p,1-R\pm q$ in the allowed sign groups. Set $a=R^2$, $e=\max(p,q)$, $x=.8-2/a$, and let $V=E_\nu x^2$ under the shape probability reweighted by a. This is the second moment about the D mark zero.

[Report 60](sharp/README.md) proves
$$
 \lim_{\epsilon\downarrow0}\inf_{0<V,\ \|x\|_\infty\le\epsilon,\ E_\mu e^2\le\epsilon V}
 \frac{L-47/50}{V}=\frac{2027}{1920}.
$$
Even the balanced subclass attains that limit. The proof forces the support of a hypothetical lower minimum into sixteen classes and prices the best possible shift of their mean vector. A boost keeping all eighty contacts closed, with a specific change of probabilities, achieves the bound to leading order.

| Problem | Price increase above $47/50$ |
|---|---:|
| Original fixed directions and marks $\pm\rho$ with uniform ν | $45\rho/32$ exactly |
| Same marks, uniform ν, best possible directions | $(125/32)\rho^2+o(\rho^2)$ |
| Same marks, best possible directions and masses | $(2059/640)\rho^2+o(\rho^2)$ |
| Arbitrary laws in the shrinking regime above | Sharp lower coefficient $2027/1920$ on V |

The fixed-direction law has $B_3/V=16/875$ even as $\rho\to0$. Its exact linear charge follows from 48 ordered pairs [in 53](../hinge/wide/README.md). Free weights alone leave the linear coefficient unchanged [in 55](../hinge/capacity/README.md). [Independent enclosures](sharp/replay.log) check all 2,304 pairs in nine finite controls on the new attaining families. The lower limits are proved analytically.

![Exact leading costs and independently checked families](atlas/67-sharp-cost.png)

## 2. Why a graph emerges

[Report 56](contact/README.md) starts with sixteen labels and small errors on their eighty prescribed contacts. Approximate incidence puts every direction near a common star. Testing the projected centers of four pairs in each eight-point set bounds the exceptional opposites. The opposite errors then follow from a six-dimensional Gram calculation. A quadratic price estimate survives independent replacement of one draw by another in the same class. The current proof includes the [two-dimensional restriction](contact/README.md#three-good-pairs-in-every-octet) needed to control the third pair, with a checked spare eigenvalue of $12/25$. The earlier interlacing step alone controlled only two pairs.

[Report 58](rival/README.md) recovers the graph directly for at most sixteen balanced atoms when $|\sqrt{(a-1)/(3/2)}-1|\le1/2500$. There is also a version for radial clouds on sixteen directions with width $1/50000$. The last section supplies a cubic spectral inequality for actual supports even when some contacts open.

![Correlated angular and radial changes, illustrated with finite samples](atlas/66-moving-contacts.png)

[Report 59](force/README.md) dispenses with any supplied labels, angular localization or support count. The key step is the common-law first variation. It bounds every row of the comparison slack, including rows with arbitrarily little probability. Two independent conditional draws turn this into a bound on each pair. A shared hidden draw would invalidate the diagonal replacement.

![Recovering the complete sign graph](atlas/63-forced-graph.png)

For an explicit fixed interval, $|x|\le1/20000$ and $\sqrt V\le45/10^8$ imply
$$
 L\ge .94+.0004V-6500000000 E_\mu e^2 .
$$
This is strict for $V>0$. It proves the crossing in particular if $E_\mu e^2\le V/16250000000000$. The asymptotic constant of 60 improves the leading coefficient while leaving the width for that improvement unspecified.

![Fixed certified region and scaled contact bounds](atlas/64-two-sided.png)

## 3. A global exclusion and the surviving problem

[Report 57](support/README.md) uses symmetric powers and the pairing of product roots. With $G=E_\mu\sqrt{\det X}$ and $\chi=\Pr_\mu(\operatorname{tr}X^2<11.5)$ on trace-four shapes, every law satisfies
$$
 L\ge .9401+.0009\chi-.4234G^2 .
$$
There is a further nonnegative tensor defect. At $G=0$ this closes the whole singular sector. A strict violation must have $G^2>(1+9\chi)/4234$. Both readers cover every new low-low and mixed box, including their boundaries. The earlier high-high proof runs separately. The 4,165 boxes certify this inequality alone.

![Determinant threshold and rational ledger](atlas/65-determinant.png)

The exact remaining question is [55 §2](../hinge/capacity/README.md#2-necessary-and-sufficient-obstruction-for-every-spectrum). Can an actual list of shapes admit a strict diagonal majorant of the excess matrix with scalar capacity above $50/47$? It suffices to solve this on the remaining nonsingular or mixed lists. Larger two-sided excursions, including positive determinant and appreciable spectral splitting, escape the local argument. The [rational witness test](../hinge/capacity/README.md#3-a-strictly-rational-witness-test-with-no-product-root-approximation) remains available. No implication from the small-band calculation to those lists has been assumed.

The [unrestricted $1/8$ proof and budget theorem](../residual/README.md) stand unchanged. W gives $(S,T)=(1/80,9/80)$ and D gives $(5/512,23/128)$, outside that budget. The [native sign comparisons](../cross/wide/Modes.obl) supply the index geometry. The functional and iid sampling remain supplied choices. The [Beal selector and exterior record results](../hinge/record/README.md) distinguish reused records from independent histories. Those couplings need their own pair laws and do not supply an execution rule for this minimization.
