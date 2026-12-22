# Two incompatible optima for the same public record

The original question specified a menu of future questions. The latest experiment suggested a different demand. Can one undo a motion on a state whose preparation may be unknown? Applying the [return calculation](Return.md) to the original eight-charge publication exposes a conflict **even when the classical report, the private readback rule and the quantum memory are identical**.

## 1. The two experiments

Use the even strings x of length eight, N = 128. Release all eight bits through independent crossover probability 1/5 on each basis input. Allow arbitrary trace-preserving instruments with any finite classical flags, including the report, eight coherent levels per flag, exact private readability of x, no other side channel and no free shared seed. The question arrives after encoding. These are the [common-interval assumptions](/Users/will/Developer/obelisk-v6-wt/01a2820c-untracked-v7/record-optimum/README.md). Neither optimum below imposes a cap on private labels.

For the first task retain the largest common visibility V for all 28 two-position swaps. Each may have its own decoder. For the second optimize a **single restoration** for the worst pure input, including untouched references. Score the probability of projection back onto that joint input. Equivalently for the optimum below one can minimize half diamond error. The score is a squared overlap with a pure target. It is neither the probability of classical readback nor a capacity in qubits per use.

| Optimized demand | Best worst reference return for an instrument attaining it | Four-position interference |
|---|---|---|
| Every interval, V = 0.2387158626919… | (1+28V)/128 = 0.06003159496387… | Every pair erased |
| A single universal restoration | 0.06054634314859… | Every pair retains at least 0.00243377288329… |

The numerical gain in that return is about 0.0515 percentage points. The qualitative change is stronger. A four-position sign lies in the kernel of every optimal interval encoder. Every optimal universal restoration transmits a nonzero part of that same sign. We show the universal statement for the second task directly. The first uses the equality characterization in the [previous proof](/Users/will/Developer/obelisk-v6-wt/01a2820c-untracked-v7/record-optimum/Proof.md).

## 2. Compute the best universal return

Let W_j = 4^(8−j)/5⁸ be the probability of one specified error of weight j. Let A = (1 + (3/5)⁸)/2 = 0.50839808 be total even error mass and L = A−W₀. For a fixed released string g, errors y = x XOR g have the parity of g. Define

> a = √W₀, b = √(L/7), c = √((1−A)/8).

Feed half of the uniform maximally entangled state into storage. The calibrated bound with a prescribed public law uses weights √W_j / N for the conditional column problem at g. It applies to arbitrary recovery using the purification argument in [section 2](Return.md). Exact private readability of the original basis forces the eight-name limit on every visible branch even if the eventual restoration is different from the basis decoder.

For even g, inclusion probabilities solving the support problem are q₀ = 1 and q_y = 7 W_|y| / L for all nonzero even y. The sum is eight, all nonzero entries lie below one except q₀, and a > b. Certificate (2) reduces to a + 7b because the distinguished error has price a and every other error price b. For odd g the solution is q_y = 8 W_|y|/(1−A), all below one, with common price c. Each solution is unique in q by strict concavity of the weighted sum of square roots. The distribution of supports attaining q can vary.

There are 128 reports of each parity. Sum the squares of the optima divided by N².

> τ = ((a+7b)² + 8(1−A))/128 = 2533191/50000000 + 4√931399/390625.

This is an upper bound on worst reference return. For attainment use identical error supports for every report of a given parity, translated by g. For a support S with sampling mass r_S the diagonal branch amplitude on input x is zero unless y lies in S. Inside S it is √r_S times a at y = 0, b at a nonzero even error, and c at an odd error. This follows from the conditional rule √(r_S W_|y| / q_y). Pack S into eight levels and invert the packing on restoration. The squared column sums within each g give exactly W_|y|. Every private input is readable.

The restored channel multiplies matrix entries by the positive Gram matrix C. Translation of both x and x′ by any even string merely relabels g, leaving C unchanged. Thus the all-ones vector is an eigenvector of C, with eigenvalue Nτ from the uniform score. On its orthogonal complement C is positive. Hence C − τ 11ᵀ is positive and the restored channel dominates τ times identity completely. The proof in [section 5](Return.md) gives return at least τ for every input, half diamond error at most 1−τ and the matching converse for both. This concludes the optimum.

## 3. Why every optimal restoration transmits each relative sign

A maximizer of worst-case return must saturate the upper bound on the uniform purification. Each report's summand is individually bounded, so every report must attain its own bound. A minimizer of half diamond error also saturates it, by testing the purification. There are three equality implications.

1. The vectors of diagonal Kraus coefficients for each input have norms at most the square roots of the corresponding flag probabilities. Saturation on a full-support prior forces equality for every active input in every flag. Therefore the composite operation has zero leakage out of each input line.
2. Triangle equality in each flag makes these coefficient vectors parallel with aligned phases. After restoration every entry is multiplied by its nonnegative flag overlap. This excludes cancellations even if the original encoder used hidden Kraus branches.
3. Write y_f for the positive unit vector parallel to the vector of conditional flag scores at g. Equality of the column Cauchy bounds forces the conditional amplitudes to equal y_f / √q_x on their active supports. The unique inclusion vector q for even g has its zero-error coordinate one. Every nonzero branch for this g therefore contains x = g.

For any distinct x and x′ separated by j flips, use just the two public outcomes g = x and g = x′. Each contributes a b q_(x XOR x′) = a W_j / b to the overlap. All other contributions are nonnegative. Consequently

> Cₓₓ′ ≥ 2 a W_j / b = 2 √(7 W₀/L) W_j > 0.

| j | Lower bound for every pair at the restoration optimum | Mean in the supplied construction |
|---|---|---|
| 2 | 0.0389403661 | 0.1373998208 |
| 4 | 0.0024337728 | 0.0377849174 |
| 6 | 0.0001521108 | 0.0091625271 |
| 8 | 0.0000095069 | 0.0012419641 |

The exact formula governs rounding. The middle column is a guaranteed floor, with no assertion of sharpness. The last column is an attainable average over all shifts of that weight. To measure one entry, prepare the two signs of (|x⟩ ± |x′⟩)/√2 and measure the corresponding exchange observable after restoration. Half the difference of the two expectations is Cₓₓ′. In particular the two stored states could not have been identical.

## 4. The cost on the original question

At the common-interval optimum, [the earlier equality proof](/Users/will/Developer/obelisk-v6-wt/01a2820c-untracked-v7/record-optimum/Proof.md) forces each active flag to be a coherent filter on a clique of distance-two neighbors. Every requested entry saturates the average upper bound. The filters can be unpacked coherently, yielding C = I + V A₂ where A₂ is the distance-two adjacency on even strings. Each row sums to 1 + 28V. The uniform purification upper bound and the same Gram argument now give exactly (1+28V)/128 as the best reference guarantee for that encoder. For a superposition equally weighted on x, x⊕u, x⊕v, x⊕u⊕v with disjoint two-position masks u,v the best calibrated echo is 1/4 + V/2 = 0.36935793134599…. Only four of the six unordered pairs can contribute off the diagonal.

Conversely the [existing sharp reuse inequality](/Users/will/Developer/obelisk-v6-wt/01a2820c-untracked-v7/record-optimum/Reuse.md) bounds the mean pair contrast C₂ plus 1.3204873160 times the mean four-position contrast C₄ by 0.238715862692, rounded outwards. It permits different readers on the same encoding. Inserting our guaranteed floor proves

> Every universal restoration optimizer has common interval visibility below 0.235503, even with separately optimized interval decoders.

This last bound inherits the earlier inequality. Disjointness of the two optimal families already follows from section 3 and the old zero result without any decimal comparison. The high asymptotic channel capacity of the interval-optimal instrument concerns coding across many uses. There is no conflict with loss of a particular single-use superposition.

## 5. A reproducible instrument

[encoder.json](encoder.json) gives every support in error coordinates and an exact rational mass. Use its even list for even g and its odd list for odd g. Labels can be reused across reports. The construction uses 127 and 121 private rows respectively. No minimality is claimed for those counts. The earlier 87-label result belongs to the interval objective.

To generate the lists, line up intervals of lengths q_y in increasing numerical error order on [0,8). Draw t uniformly in [0,1) and select the intervals hit by t,t+1,…,t+7. Each length is at most one so eight distinct names are selected and every name is included with exactly its required probability. The fractional endpoints divide [0,1) into finitely many pieces. Their lengths give the rational masses. This constructs the support distribution. To implement the quantum instrument use the diagonal branches of section 2, with no access to the unknown error supplied by an outside party.

[charges.py](charges.py) rebuilds those lists, checks 32,768 public entries, computes the Gram coefficients by exact autocorrelation, checks positivity on all 128 characters and brackets the previous scalar critical point with rational bisection. It does not repeat the earlier exhaustive support proof. The new results are written mathematics and finite checks, outside the guarded registry.

[Main synthesis](Obelisk.md) · [General theorem](Return.md) · [Earlier equality cases](/Users/will/Developer/obelisk-v6-wt/01a2820c-untracked-v7/record-optimum/Proof.md)
