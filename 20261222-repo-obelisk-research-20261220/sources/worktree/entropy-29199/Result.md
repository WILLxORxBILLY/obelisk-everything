# What a pairing preserves

[Interactive figures](index.html) · [Exact checks](cert.log) · [Gate checks](native.log) · [Replay](replay.sh)

## Record and target

The matched cylinder has 16 ordered sites with positive stationary law π. Forget order by taking the unordered site U. The map R redistributes mass inside U according to π. Write K=I−R, H=diag(1/π). K is an H-orthogonal projection because its image sums to zero on every U and vectors in the image of R are proportional to π on each U. This is the geometry supplied by the reference distribution. It is also the curvature of relative entropy at π.

Use T for the 32 by 16 channel of one [original trial](../contact-29199/Result.md), including the mode and two readings. Let t be its compression to the old 18 types. Let G be the old gate table after converting switch probability g to B(2g−1), with B the original calibration. The old identity is tᵀGt=KᵀHK. For this table A₀=diag(π)tᵀG satisfies A₀t=K, KA₀=A₀ and A₀ᵀHA₀=G by exact calculation. Its columns aᵢ are signed estimators, not probability distributions.

## Why a preference can emerge

Choose a random occurrence uniformly in a fixed even batch. Observe only its assigned pair. The conditional mean of its column is the midpoint m=(aᵢ+aⱼ)/2. Forgetting the member loses mean squared norm ‖aᵢ−aⱼ‖²/4 per pair. Summing over pairs, all individual squared lengths are fixed. Thus minimizing that loss is exactly maximizing the old gate sum. This also minimizes the average squared error for predicting the column from the pair since the midpoint is the least-squares predictor. The [nine-pair result](../pairing-29199/Result.md) therefore applies unchanged. Pair membership is available, member identity is hidden. No storage claim about the cost of the assignment is implied.

For a genuine probability experiment built from these columns, put L=max |(HA₀)ₖᵢ|=2380800/1159. Define Pᵢ(s)=π+s aᵢ/L for |s|≤1. All pair totals are unchanged. This is a **constructed** probe. The mutual information lost when member identity is erased is the average Jensen–Shannon divergence within the pairs, by subtracting the two conditional entropies. Minimizing it maximizes the sum of D((Pᵢ+Pⱼ)/2 ‖ π), since the average cross-entropy is fixed. For the quadratic divergence the equivalence holds at all nonzero s. For the logarithmic divergence it holds locally.

## First exact change of preference

For an edge let z=H(aᵢ+aⱼ)/(2L). Its normalized log score is

    D(π(1+s z) || π) / s²
      = Σ_{j≥2} (−1)^j s^(j−2) Eπ[z^j] / (j(j−1)).

At zero use the limit. For each rule subtract the sum of its left edge scores from its right. The leading term is positive. [certify.py](certify.py) verifies that every right side is already terminal. Therefore all old optimizers survive uniquely for all finite batches iff all these differences are strictly positive, by the [existing reduction certificate](../pairing-29199/verify.log).

Through j=m, the absolute remainder on |s|≤b is at most 18 b^(m−1)/(m(m+1)(1−b)), since |z|≤1 and there are at most 18 signed terms. On each half interval the check takes the constant plus every adverse coefficient at the largest magnitude, subtracts the remainder for m=6, and isolates one possible change. For that rule the derivative tail after j=8 is bounded by 18 b^6/(1−b). The derivative in increasing magnitude is strictly negative. Rational bisection through j=8 bounds the two roots in [cert.log](cert.log). No floating logs decide these signs.

| Direction | First tie in magnitude | Rule line | Number of pairs |
|---|---:|---:|---:|
| Positive | 0.0000813025971693… | 14654 | 5 |
| Negative | 0.0000313603698903… | 10938 | 3 |

Between these roots the old conclusions including the minimum of nine apply for every nonzero s. At zero there is no preference. The asymmetry comes from odd moments that the original Gram matrix cannot determine by itself. Both signs have the same quadratic geometry. The roots depend on the choice of probe and its normalization.

## Actual conditional probabilities

At equilibrium the posterior given old type i is column i of diag(π)tᵀdiag(tπ)⁻¹. Use these columns in place of the constructed Pᵢ. For a pooled posterior y, D(y || Ry) measures conditional orientation divergence from equilibrium. Averaging this over pairs of a fixed batch differs from conditional mutual information between site and pair identity given U by a batch-dependent constant D(mean y || R mean y). Thus the preferred pairings agree for these two targets. The conditional law is for a uniformly chosen member of the supplied batch with the corresponding equilibrium posterior, without any extra side information from batch selection.

On the 19,306 original inequalities the posterior objective agrees strictly on 9,287, ties on 1,451 and reverses 8,568. Logarithms are bounded by reducing to [1,2] and using the series for 2 atanh((x−1)/(x+1)) through power 31 with a rational tail bound. Every unresolved tie is verified by cancellation of the rational coefficients of each log prime. These are rule counts, not frequencies of populations. The four-type example in the figure is line 183. The plotted coordinates use the exact affine span up to numerical SVD roundoff, then orthographic projection.

## Orthogonal repair

For full-column-rank channel T, q=Tπ and D=diag(q), set

    A = K (TᵀD⁻¹T)⁻¹ TᵀD⁻¹,     W = AᵀHA.

Then AT=K. Every other unbiased linear decoder A+E has ET=0, hence ADEᵀ=0. Its covariance at equilibrium increases by EDEᵀ. Further, among all two-trial scores W+Z with the same expectation for every latent pair, TᵀZT=0. Consequently the weighted cross term tr(D W D Zᵀ) vanishes by substitution. The equilibrium mean is zero. With independent trials the variance therefore increases by Σ qᵢqⱼ Zᵢⱼ², strictly unless Z=0. This establishes a unique estimator under the stated variance criterion, without assuming the competitor factors as a Gram matrix. It removes noise orthogonal to every latent pair likelihood. It does not select the physical objective.

The unrandomized variance ratio is 7.84333. For a binary gate take (1+W/max W)/2, valid by Gram Cauchy–Schwarz. Its excess over half is 5.16375 times the old one under independent trials. This normalization is not claimed minimax over all gates. At fixed old 18-symbol input the analogous variance-optimal lift gives only 0.96311 times the old excess. The gain requires access to the full trial. On the old alphabet even the new variance-optimal pairing score reverses 4,783 rules, so the old nine-pair certificate cannot be transferred to the revised estimator.

The posterior, the optimal decoder and its partner-response rows all induce the same 26 classes on these 32 symbols. Thus this record preserves every posterior here. A group of nine formerly collapsed symbols requires four appended binary distinctions if the existing code is frozen. Replacement uses five bits total. The old 18-code and new 26-code have the same fixed width, with different semantics. The 0.42451 bit gain is mutual information about the initial site at equilibrium, not a new bit count for the gate itself.

## Checks

The [Core](RawRepair.json) verifies the frozen-code repair using raw bit probes. [Renewed.obl](Renewed.obl) encodes 32 inputs and [Pair26.obl](Pair26.obl) maps 676 pairs to ranks. Admit programs compare all 351² rank and ticket-band combinations in batches. [native.py](native.py) verifies the resulting probabilities for 1,024 raw pairs exactly. The host still supplies a ticket uniform on a denominator of bit length 208 and maps it to a band. This requires an appropriate sampler, not simply 208 fair bits. No live ticket generator, physical measurement or loop rewiring is claimed. [Lean](Probe.lean) checks generic orthogonality, pooling algebra and recovery. The concrete computations and analytic arguments are separate. The [figure tests](visual.log) check finite display values with a mock DOM.
