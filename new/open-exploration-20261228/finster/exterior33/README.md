# 33 · Testing whole minimizing supports at the Finster crossing

[Previous results](../packet32/README.md) · [Eight-plate atlas](atlas/Population.html) · [Twenty-row experiment](extend/Rows.html) · [Checks](Replay.md) · [Source pins](sources.tsv) · [Handoff](Handoff.md)

**The unrestricted inequality at $\kappa=7/172$ is still open.** No cheaper iid law was found. This increment removes the translated-W obstruction from a new finite criterion. It also gives a sharp example of why the next step must test many interactions against the same population.

On an actual positive definite carrier, **every nineteen stationarity equations admit one shared probability but the twenty together are impossible**. The obstruction survives arbitrary additional matrix probes. The independent price of the uniform carrier is $1.16$, well above the target. Its role is to distinguish valid support tests from false positives.

![Nineteen specified prices leave 239 units of 600 for the omitted site](extend/264.png)

## Model

Take a probability on Hermitian four-by-four matrices with at most two strictly positive and two strictly negative eigenvalues and mean trace one. For two independent samples, take the four eigenvalue moduli of their product with algebraic multiplicities. S averages the sum of squares minus a quarter of the squared sum. T averages the squared sum. Use the [positive-trace reduction](../support/mixed/README.md), tilting the positive-trace part by squared trace, normalizing the weights and rescaling shapes to trace four. Write M and Q for the mean and mean square modulus in these units. The supplied price and target are
$$
 C=.86Q-.72M^2,\qquad L(P)=\iint C\,dP\,dP,\qquad c=47/50.
$$
A positive lower bound here transfers to $S+(7/172)T$ with multiplier $(1+4\kappa)/64$ times the square of the original positive-trace-square mass, which is at least one. Equality at the target requires trace one almost surely. Strict failures have finite witnesses by [19](../support/rank/README.md).

In a common five-generator Clifford frame write $I+\Gamma(v)$ for the normalized shapes. W is uniform on ten signed axes of length $\sqrt2$, D on the sixteen even five-sign vectors divided by $\sqrt2$. They attain $.94$, or $47/2752$ in physical units. Their $(S,T)$ are $(1/80,9/80)$ and $(5/512,23/128)$ respectively. The [budget theorem](../residual/README.md) and [higher interval](../advance25/global/README.md) remain unchanged. The spectral representation, iid law, functional and multiplier are inputs.

## What changed

| Report | Result | Limit |
|---|---|---|
| [223](response/README.md) | Optimize the locations and all weights at each finite size on the support of a hypothetical offending law. A positive candidate has full rank, unique weights, an inverse trace bound and eventually a fixed response gap from both model families. | The equivalence with a finite exclusion is proved. A passing size is unknown. |
| [224](collision/README.md) | On a projector-generated phase orbit with accumulating PSD support the local kernel has at most nine real coordinates. A four-site collision fails despite three-site positivity. On the optimized exterior the approximation error is $o(N^{-5/4})$. | Conditional orbit restrictions do not count different orbits. There is no explicit onset for the little-o. |
| [225](active/README.md) | A conditional third angular moment pays for arbitrary split probes in two near-interleaving regimes. The 87,056-cell certificate gives a strict cross bound even with small moment errors. | The conditional moments are hypotheses. [227 §4](extend/README.md) allows both regimes in a single law. |
| [226](translate/README.md) | Against the whole free bank of [222](../packet32/response/README.md), derive the sharp leading price of marking up to k sites beyond either radial face. A common boost permits five W or eight D marks. | Small-displacement limits. The three principal trials also have explicit relative bounds up to $10^{-512}$. |
| [227](extend/README.md) | Two exact readers certify insertion above $.95$ against the twenty six-sign sites, including the continuous interval of common radius multipliers $[.999,1.001]$. Joint row incompatibility persists under small independent splits. | The twenty-row lower bound concerns stationarity certificates on this carrier. It gives no universal sufficiency theorem at order twenty. |

## Why the translated example no longer sets the required accuracy

[222](../packet32/response/README.md) normalized one unit of exterior mass. A single displaced site can then cost order $10^{-1024}$ even after optimizing the other sites. [226](translate/README.md) proves this behavior is real. For one marked W site at displacement h on the low radial face the optimal leading coefficient is $374/75$. With unrestricted marked support on that face it drops to $922/1125$. The high D face gives $32432/91875$. See the [complete table](translate/limits.csv).

[223](response/README.md) instead normalizes the compact excess kernel to unit diagonal. Any failure of the full conjecture gives either an actual nonpositive offending table up to N sites, or a strictly positive definite table of **exactly N sites** satisfying the optimized response tests. A patch of radius $.15$ about a model site can hold at most 100 of the latter sites. Thus for $N>1600$ some site escapes every such patch for each oriented model. At $N\ge208000$ its measured response differs by more than $1/208000$ from that model. This is a fixed separation in potentials. It is neither an absolute energy gap nor a guarantee that testing 208000 sites suffices.

![Local positive index and the demicube](atlas/257.png)

[227](extend/README.md) eliminates the complete twenty-site survivor of the elementary test by adding precisely the common-law information lost in smaller row projections. The outstanding step is to control *all* possible escaping supports, including those without a recognizable finite sign pattern. The reports keep actual independent pair sampling throughout. Optimizing a support or introducing a contact test supplies no physical occurrence, execution or acquisition mechanism.
