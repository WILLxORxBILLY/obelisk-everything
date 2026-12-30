# 07 · The third draw

[Interactive atlas](atlas/Third-draw.html) · [Reproduction](Replay.md) · [Verification log](verification.log) · [Previous results](../boundary/README.md) · [Starting snapshot](https://github.com/WILLxORxBILLY/obelisk-everything/commit/8026bd8547b9e9e0ed00eb21dc0de702854146a1)

**The entire high-radius side is solved.** For balanced spectra with squared radii $a\ge5/2$, even with arbitrary dependence between radius and direction, only the uniform sixteen-point demicube D reaches the crossing price. A second theorem covers **all** balanced radii under four conditional angular moment identities, even if a different Clifford star is used at each radius. The unrestricted problem at $\kappa=7/172$ remains open. I found no strictly cheaper admissible law.

Use the supplied action and penalty with $L=64(S+\kappa T)/(1+4\kappa)$. Both the ten words W and D have $L=47/50$, or $S+\kappa T=47/2752$. Balanced trace-one shapes are $(I+\sqrt a H(X))/4$, where X is a unit simple bivector in six real dimensions. In split estimates write the spectrum in trace-four units as $1+R\pm p,1-R\pm q$. The proofs state explicitly which radius is used. Normalize the positive-trace part by weighting by trace squared as in [Report 15](../support/mixed/README.md). The draws are independent from the same law. No selection or execution rule is added.

## 1. The frontier of the proof

| Scope | Conclusion at the crossing | Source |
|---|---|---|
| Balanced, $A=\mathbb E a<2$ | Strictly above target | [19](../support/rank/README.md) |
| Balanced, $2\le a\le5/2$ throughout | W or D only | [36](../boundary/lift/README.md) |
| Balanced, $5/2\le a$ throughout | D only, with a quantitative margin | [43](upper/README.md) |
| Balanced, arbitrary a and the conditional moments below | W or D only | [41](rooted/README.md) |
| Balanced, simultaneously real projected involutions | Strictly above target at every radius distribution | [40](hunt/README.md) |
| Arbitrary spectra | Necessary support, moment and concentration restrictions, sufficient stability bounds | [38](radial/README.md) · [39](split/README.md) · [40](hunt/README.md) · [41](rooted/README.md) · [42](caps/README.md) · [43](upper/README.md) |

[Report 43](upper/README.md) proves
$$
 L\ \ge\ 47/50 + 2A(A-5/2)/3125
 \quad (a\ge5/2).
$$
It uses a cubic in the pair angle with three radial Gram factors. An exact discriminant handles the negative half, including the double root. Above $a=206045/37538$ the factors vanish and the determinant alone suffices. The compact part uses [144 polynomials](upper/upper.csv) with 10,980 coefficient signs independently reconstructed by rational interpolation.

![High side](atlas/46-high-side.png)

A cheaper balanced law would need $A>2$, mass below $5/2$ and mass outside $[2,5/2]$. In particular a witness supported in $[2,\infty)$ would have to **straddle** $5/2$. The two separate proofs do not bound every interaction across that cut. [Report 43 §4](upper/README.md#4-a-necessary-crossing-condition-on-every-balanced-law) gives the minimum lower tail needed to offset the high-radius premium. The same issue applies to a law visiting $a<2$ while maintaining mean above two.

## 2. What three draws add

A two-point relaxation can put mass on the far side of a selected plane without paying for what those neighbors do to one another. For a root and two leaves drawn independently, the nonnegative edge cost between the leaves bounds a squared conditional average at the root. Keeping that square through the changes of radius is essential.

[Report 41](rooted/README.md) uses the unsimplified triple constraint, with a different weight at each root. In terms of the plane cosine m and squared wedge z, assume at almost every root and leaf radius that the means of $m,m^2+z/3,m^3,mz$ are $0,1/5,0,0$. This includes arbitrary radius-dependent mixtures of spherical 3-designs on stars. After removing strictly positive exterior pairs, the remaining three marks $i=1-2/a$ lie in $[-.08,.25]$. Summing all six orders of the triple gives a lower bound including $(i-j)^2/200+i^2(i-.2)^2/2$ in radius-weighted units. That penalty forces a constant mark at equality. A quantified moment error applies without the assumption. The [exact ledger](rooted/radius.csv) covers all 84 blocks including the two-sided contacts.

[Report 42](caps/README.md) uses the **actual cost** of the two leaves. The resulting family of nonnegative-weight tests on arbitrary spectra reduces, for each positive-feature probe, to a convex minimization over three real numbers. Its cap bound is attained at every anchor of W and D. At D the extremal cap must consist of five equal masses forming a regular simplex in a common star. On the fictitious contact rows between W and D the test gives a strictly positive contradiction across the whole open interval. At mark $1/10$ those rows require cap mass $27/130$, beyond the maximum $38475/191282$.

![Sharp caps](atlas/39-simplex.png)

## 3. A failed inference with an exact witness

[Report 38](radial/README.md) changes the leaf weight itself. This avoids the [previous affine obstruction](../boundary/lift/Seventh.md). A degree-three angular comparison passes on the larger interval $25/13\le a\le100/39$, with 15,832 primary cells and 28,330 independent replay cells. A signed product of row deviations remains.

There is a precise reason the proof cannot stop there. At the ten equal word **directions** with the wrong radii, every constant mark from $.2$ through $.22$ makes the retained lower bound strictly negative. Both the harmonic and triple reserves vanish. The actual normalized angular excess is **at least $3/50$**. This [counterexample](radial/sign.py) defeats a proposed inference. It is an expensive admissible family. Any attempt to finish this approach must use omitted angular slack or restrictions on stationary supports.

## 4. Splits and the remaining search

[Report 39](split/README.md) proves a bound quadratic in small within-group splits on the old band and a stronger one for nearly incident projected planes. For example at mean squared radius $9/4$ the sufficient RMS split bound for incident projections is $1/\sqrt{620000}$ using the mean of $(p^2+q^2)/2$. A separate wedge premium can pay for splitting even at endpoints. [Report 43 §5](upper/README.md#5-split-spectra-throughout-the-unbounded-upper-interval) proves, throughout $a=R^2\ge5/2$,
$$
 L\ge47/50+2A(A-5/2)/3125
 -[13064+1.4(A-1)]\,\mathbb E\max(p,q)^2 .
$$
This uses two spectral invariants to control the separation of paired half sums, without differentiating product roots. [Report 41 §§6–7](rooted/README.md#6-split-spectra-at-arbitrary-radii) supplies a separate transfer at arbitrary radii using the actual full traceless norm.

[Report 40](hunt/README.md) excludes centered isotropic laws even for arbitrarily split populations and gives a participation ratio below 13.782 for any law at or below target, below 12.746 for centered laws. A five-basis control with different spectra, including singular matrices, has $L\ge166/125$. These bounds concern the second moment. Full linear span is still possible.

The remaining target is a **stationary positive definite support** passing all the new tests as well as the [finite alternative](../support/rank/README.md), the [split insertion inequalities](../boundary/probe/README.md), and the [joint moment bound](../boundary/coupling/README.md). A useful next test is to control the signed row products in Report 38 with the actual leaf-cost constraints of Report 42, retaining the scalar angular slack. No compatibility theorem between these conditions is assumed.

## 5. Preserved scope

The [repaired unrestricted proof](../residual/README.md) at $1/8$ and the [lower-budget frontier](../range/README.md) are unchanged. Only W attains $S=1/80$ under $T\le9/80$. D has $(S,T)=(5/512,23/128)$, outside that budget. The unrestricted W multiplier interval still contains $[1/8-2^{-39},1/8+2^{-39}]$ and is contained in $[7/172,1/6]$.

The [native comparison](caps/Caps.obl) produces the five binary masks that index D's cap once the sign encoding is supplied. Continuous cosines and product spectra use the separate matrix realization. The [Beal exact selector](../../beal/Proof.md), [joint-count test](../boundary/ports/README.md) and the distinction between a sampled count and enacted changes are preserved. The cap theorem requires independent samples of one measure. Reusing an actor history or retaining one frame is a different joint experiment. No optimality of the supplied Finster objective is inferred from F18.
