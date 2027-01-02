# Four encoded preparations recover the return and certify the hidden resource

[Core XI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) · [Actual E/U controller](READER.md) · [Native matching search](quartet.py) · [Sharp visibility](distance/POOL.md)

## The distinction

Fix either original chart. The produced h=3 has J=J₃, J²=−I. The admissible input is a repeated **joint** preparation on n odd terminals, n≥3. At terminal i an unknown Rᵢ=exp(θᵢ J) may act on every repetition. Angles need not agree across terminals. Effects must commute with this action. Permitting a fresh unknown angle on each repetition would destroy the comparison used below. Copies are independent, including the independence of any discarded source registers. No hidden choice of a probability law over angles is needed.

For the positive reconstruction theorem use the Core XI input Ωₙ(P), with P any real pure ray. For the negative controls and separable bound allow a competing density τ on all terminals with no encoder promise, even a mixture of complex products. Let xₐ=tr(PJₐ) for symmetric grades. A cold grade lies in W=h⊥. The 72 hot symmetric grades fall in 36 pairs A=Jₐ and D=JA, with A²=D²=I and AD=−DA. For a pair write u=tr(PA), v=tr(PD). A convention sign on D is immaterial for the squared statistics.

**Theorem.** Two invariant measurement layouts, of widths two and four repetitions, determine the absolute cold coefficients and the unordered pair {|u|,|v|} for each hot pair. Thus they determine the complete multiset of 135 absolute signed means, every power sum, the multiset of single-grade parity prices from December, the three-copy return, the chart variance and the stabilizer Rényi-2 entropy. They also certify nonseparability against **every** fully separable alternative whenever the pure output is not a native stabilizer. Four is the smallest possible maximum number of jointly compared preparations for these universal return and separation tasks, even with adaptive classical choices between independent invariant blocks. A bare output admits no such finite bound.

The limitation matters. Applying a common quarter-turn about h in every share exchanges the two absolute entries of every hot pair and preserves the admitted record. This is a real loss of oriented information. The theorem needs neither an external phase direction nor a paid T gate. It does need the [neutral exchange interface](READER.md). There is no claim that Ωₙ can be prepared from a bare phase-blind output by allowed operations.

## Step 1 · Run the comparison algorithm

Admit the symmetric word powers of the actual E/U tables. For each hot pair compare two repetitions at the **same terminal** by the observable

    C = (A ⊗ A + D ⊗ D)/2 = (A ⊗ A)(I + J ⊗ J)/2.

It is an invariant symmetric contraction with outcomes −1,0,+1. A phase rotates the two axes together, so the dot product is fixed. The two terms commute. The projector selects opposite J eigenvalues in the complexified calculation. A cold grade uses Jₐ ⊗ Jₐ. All these two-repetition tests commute by cancellation of the two word signs. A single seven-bit paired comparison record with an exchange bit produces the entire list of outcomes in both charts.

On four independent preparations, there are three perfect matchings 12|34, 13|24, 14|23. A terminal applies C on both pairs of its matching and returns the product. In the expansion of the product across n terminals, each matched edge requires equal term choices at its endpoints. A term survives on Ωₙ only if every terminal in a given repetition uses the same grade, by signed orthogonality of the diagonal tensor expansion. Thus the original 16 cases are the binary words of length four. The question asks whether all four choices coincide. The record is the XOR across each offered edge. [Match1](data/Match1.obl) leaves a two-plus-two collision for every single matching. [Match2](data/Match2.obl) finds coverage for every pair of different matchings. More generally survival means the choice is constant on each component. No graph or gate is supplied to the native search beyond the offered comparison pairs.

Assign the first matching to any nonempty proper set of terminals and the second to its complement. The graph is connected. Let T and L denote the two- and four-repetition product expectations multiplied respectively by 2ⁿ and 4ⁿ. Then

    T = u² + v²,          L = u⁴ + v⁴.
    {u²,v²} = {(T ± √(2L−T²))/2}.

Repeating one matching everywhere gives T² instead of L. This is the least collision in the matching menu. A flat example gives a spurious return 2/9 in place of 1/6. For a cold grade the two-copy product directly gives xₐ². This proves the reconstruction. In particular

    f = (Σ_cold xₐ⁴ + Σ_pairs L)/16,   including identity,
    Var(t) = (8/27)(f−1/6),            M₂ = −log₂ f.

These normalizations follow from [Master V](../descent/ENTROPY.md) and Core X. The return is a three-input channel overlap. Measuring that overlap with a reference copy is a four-input statistic. It is not one perfectly known real number from a single trial.

## Step 2 · Defeat preparations outside the model

For arbitrary τ form the real n-index tensor of all correlations against A or D independently at each terminal. Flatten it into a matrix M across the cut separating the two matchings. The same contraction, without assuming any off-diagonal zero, gives

    T = ‖M‖²_F = Σ σᵢ²,         L = tr((MMᵀ)²) = Σ σᵢ⁴

for its singular values σᵢ. For instance the second sum expands as Σ Mᵢⱼ Mᵢₗ Mₖⱼ Mₖₗ, imposing precisely the two edge pairings. A fully separable mixture satisfies Σ σᵢ ≤ 1. Each product component is an outer product of local two-vectors of norm at most one by anticommutation. Convexity of the trace norm proves the bound. Consequently

    0 ≤ T ≤ 1,      L ≥ T³,      2(T²−L) ≤ (1−T)².

The middle inequality is Hölder. For the last one, 2Σᵢ<ⱼ σᵢσⱼ ≤ 1−T. Square this nonnegative quantity and drop the cross terms. This last lower envelope for L is sharp for every 1/2≤T≤1. Use a mixture with weights w,1−w of product eigenstates along the two axes. Its only singular values are w,1−w. It realizes all those T and equality.

Now suppose all cold tests obey the separable bound Σ_{cold,nonzero}|xₐ| ≤ 7. It applies also to an alternative fitting just their measured absolute values. The [single-copy proof](distance/DISTANCE.md) uses the purity at most 1/2 of the J-averaged real local state. For a pure output the sum of the corresponding **squares** already equals seven. Equality forces cold nonzero entries to be 0 or ±1. Their joint eigenspace is a real plane, the complex stabilizer line. The active pair in that proof has T=1, with |u|=|cos α|, |v|=|sin α|, α=2θ in that plane. Hence

    2(T²−L) − (1−T)² = 4u²v² = sin²(2α).

It is positive except at the stabilizer axes. At those axes the encoded state really is fully separable. This completes the iff for the promised source, using inequalities valid for all independent repetitions of separable competitors. Four-repetition correlations fabricated by a source with inter-repetition memory fall outside the test.

At the sharp fixture the excess is one. A conservative deterministic error rule follows directly by checking the inequalities over the measured intervals. For example at true T=1,L=3/4 the polynomial T²+2T−1−2L remains positive if both normalized errors are strictly below 1/12, with room for a second such deviation when comparing candidate and observed intervals. The raw outcomes have norm at most one, but multiplying the means by 2ⁿ and 4ⁿ is costly. The special witness permits a much better test below.

## Step 3 · Exact cost of seeing the sharp pair

For any m repetitions decompose a hot term at the n terminals into eigenoperators A±iD. Each terminal contributes a sign ±1 of phase weight two. On an input rotated by θ the coefficient of that hot term picks up exp(±2iθ), with the sign given up to a common convention by the product of its n signs. Cold choices carry zero weight. A surviving term must be balanced at each terminal, or at least in total in the weaker common-phase contract. With r hot copies this requires r even, and the product of the r row parities is (−1)^(nr/2). The sum of these r parity signs is therefore divisible by four. For m≤3 it must vanish. This proves the obstruction on all these phase orbits, including the actual stabilizer and π/8 witnesses with identical cold record and different f. On bare copies the phase merely acts by a permitted symmetry whatever the number of copies. A free equivariant preparation of the claimed encoded source from that record would contradict this obstruction and the four-copy test.

For the optimal independent-terminal comparison, record the three relative J signs among the four repetitions per terminal by measuring −J₁Jⱼ for j=2,3,4. These are commuting real observables, each implemented by the protected pair method. In the complexified calculation the four local signs are specified up to overall reversal. Retain only a pattern with two plus and two minus. Its type is the partner of the first sign, one of three nonzero two-bit names. Use the original [Join](data/Join.obl) XOR to fold the names. [Dispatch](data/Dispatch.obl) derives the terminal decision and excludes either single accumulator bit and the zero-product budget. The full stream has exactly four future classes because any two partial sums are distinguished by one common cancelling suffix, with padding to the same length if required.

Accept when the total is zero. Then all four row parities agree, independently of the undetermined column reversals. Each terminal chooses a matching pairing opposite signs and reads the product of the two corrected exchanges. No single-site J eigenvalue is measured. The test needs only local collective operations within four repetitions and classical communication between terminals. For the sharp real plane there are no other factors in this statistic. All diagonal sign arrays have equal weight. Each retained relative column type has weight 1/8. There are (3ⁿ−3)/4 successful type strings by the character sum on two bits. Thus the acceptance probability is

    gₙ = (3ⁿ−3)/(4·8ⁿ).

For an explicit index calculation the relative projector is Πⱼ₌₂⁴ (I−s₁sⱼ J₁Jⱼ)/2. On accepted sectors the corrected product flips all four signs via A on each repetition. Terms in the projector expansion flip an even subset of rows. A row using A everywhere contributes u and a row using JA everywhere contributes v. The sign for a two-row subset is minus the product of their parities, since n is odd. The four-row subset has positive sign. Thus the conditional mean is u⁴−6u²v²+v⁴ = cos(4α) on the sharp orbit. Opposite signed conventions give the same value. A nonzero fold under balanced columns gives u⁴+2u²v²+v⁴. The [integer controls](quartet.py) check every balanced type through n=7.

At θ=0 and θ=π/8 the accepted signs are deterministically opposite. The reject event has the same probability on both inputs. The resulting acceptance gap gₙ is **the unrestricted invariant optimum** by the [sector trace-distance bound](distance/POOL.md). At n=3 it is 3/256. Running b independent batches and guessing on all rejections achieves equal-prior success 1−(1−gₙ)ᵇ/2. This is optimal for adaptive classical processing of such blocks as well. Couple the next outcome distributions on each common history with equality probability at least 1−gₙ. The joint transcripts then coincide with probability at least (1−gₙ)ᵇ. The [pooled construction](POOLING.md) changes the resource and the asymptotic cost.

## From the crossed record to a December certificate

The corrected [Wyner prices](intake/COST.md) do not require individually oriented hot probes when the requested statistic is symmetric. Whenever the roots above are real, take their nonnegative square roots c≥s. They need not be the actual marginal parity means of an unpromised input. Nevertheless (c+s)²=T+√(2(T²−L)), so the separable bound forces c+s≤1. The convex corrected cost Dₙ from December therefore satisfies Dₙ(c)+Dₙ(s)≤ln 2. A negative discriminant is not itself a witness of nonseparability. It rules out this particular two-entry reconstruction. On the hidden pure phase circle the discriminant is nonnegative, the reconstructed entries are the actual sorted parity magnitudes and the excess is at least s/60. This transfers the certificate to invariant measurements and retains validity against arbitrary i.i.d. fully separable alternatives. No nonlinear price is asserted to be the outcome of one query.
