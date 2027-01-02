# Biased-parity retrieval: a classical one-bit lower bound matching the quantum exponent

This sharpens the scope of [Qubit-Decision](Qubit-Decision.md) and [Parity-Budget](Parity-Budget.md). The prior-art setting is weighted XOR retrieval, a variant of [random access codes for Boolean functions](https://arxiv.org/abs/2011.06535), and matrix Fourier methods for [XOR-QRACs](https://arxiv.org/abs/0705.3806). No new generic Fourier-priority claim.

Let uniform p∈F2^a label an unknown member of the independent-four-block reusable family. Let query b be independent with weights w_b, including forced b=0. Denote by β the average signed prediction bias contributed by nonzero b, i.e. total answer success is (1+w0+β)/2. All encodings have one bit/one unassisted qubit of capacity and no further side information or post-cut source access.

## Exact reduction, general comparison, and sharp exponent

Any deterministic one-bit encoding can be denoted f(p)∈{−1,+1}. Its optimal nonzero-parity bias conditioned on b and averaged over its two labels is exactly |fhat(b)|, where fhat(b)=E_p f(p)(−1)^(b·p). Indeed the parity sums over the two cells are opposite because its total mean is zero. Multiply each cell's posterior absolute bias by its probability; their sum is |fhat(b)|. A randomized encoding cannot exceed the deterministic optimum: fix the random seed and allow that seed to be known to the decoder, then average and maximize. Thus

    β_C=max_f sum_{b≠0} w_b |fhat(b)|.

For a one-qubit encoding, the Bloch Fourier proof in Qubit-Decision or the general parity budget gives

    β_Q ≤ (sum_{b≠0} w_b²)^{1/2}=:L.

By Parseval the same upper bound holds classically. The classical optimum also has an immediate dimension-free lower bound. Introduce arbitrary independent signs ε_b∈{−1,+1}. Duality of absolute values and choosing f pointwise gives

    β_C=max_ε E_p |sum_{b≠0} ε_b w_b (-1)^(b·p)|.

Average ε uniformly. For each p the signed sum has the same Rademacher distribution, yielding

    β_C ≥ E_ε |sum_{b≠0} ε_b w_b| ≥ L/√2.

The last inequality is the classical sharp Khintchine inequality for first absolute moments ([Szarek, 1976](https://doi.org/10.4064/sm-58-2-197-208)). An elementary weaker constant suffices without that input: E Z²=L², E Z⁴≤3L⁴; interpolation between L1,L2,L4 gives E|Z|≥L/√3. Therefore a single qubit cannot improve the nonzero-query prediction bias by more than √2 over the best single classical bit even in arbitrary rank and arbitrary independent query distribution. This does not bound ratios of small error probabilities.

For the geometry-induced product weights w_b=ρ^{|b|}(1−ρ)^{a−|b|}, ρ=21/64, the Cauchy quantity is exactly

    L²=(ρ²+(1−ρ)²)^a−(1−ρ)^{2a}.

Each largest summand divided by L tends to zero exponentially with a. The normalized independent signed sum thus obeys the triangular-array central limit theorem (Lindeberg condition follows from the maximum ratio tending to zero, variance normalized to one). Unit second moment makes absolute values uniformly integrable, so E|Z|/L→sqrt(2/π). Consequently

    (sqrt(2/π)−o(1)) L ≤ β_C ≤ β_Q ≤ L.

Both classical and quantum optimum biases have the exact same exponential rate, sqrt(ρ²+(1−ρ)²), with a possible constant factor quantum gain. The zero-query contribution w0 decays faster. For conditioning on independent triples in the quotient, divide nonzero weights by P_{4a−1}; the result and exponent are unchanged up to this factor. This proves that the earlier exponential product-code advantage against linear records cannot be elevated to a one-qubit-versus-one-bit exponential advantage. For k>1 joint entangled encodings and arbitrary nonlinear k-bit partitions, the precise optimum remains open here.

The lower bound is constructive by sampling signs and setting f(p) to the sign of their weighted Walsh polynomial; choose a good seed by evaluating the finite score. It uses an exponentially sized truth table in a, so does not by itself prove an efficient uniform compiler.

## Exact finite game controls

The optimum for a≤4 is computed by evaluating all deterministic Boolean tables (fix f(0)=1 without loss, transform all tables by integer FWHT, use the integer weights 21^{|b|}43^{a−|b|}). In particular the rank-eight case reproduces the singleton-vs-rest optimum. The following scores are **nonzero-question bias**, not total success probabilities and not per-query worst-case guarantees.

|a|rank 4a|Optimal classical nonzero bias|Number of optima up to output complement|
|---:|---:|---:|---:|
|1|4|0.328125|1|
|2|8|0.2742919921875|4|
|3|12|0.248236656188965|24|
|4|16|0.223347745835781|48|

For a≥3, the optimal tables are not necessarily singleton tests, simple majority or bent tables. The [onebit-spectrum-check.mjs](onebit-spectrum-check.mjs) contains exact exhaustive computations; [onebit-spectrum-checks.json](onebit-spectrum-checks.json) records Walsh examples and integer objective numerators. The general bound above is mathematical, not a claim of physical correctness or novelty.

## Next high-leverage steps

A. Prove exact optimal finite carrier tradeoffs for the biased parity distribution, beyond the one-qubit case. Matrix hypercontractivity supplies known layer bounds, while the new dimension and independent-set budgets in Parity-Budget apply to all parity weights simultaneously. Establish lower and upper asymptotic exponents at a positive memory rate k/a under a common carrier, rather than claiming an advantage from product constructions.

B. Combine with the affine-composition theorem: when memories must retain *exact force* for all continuations, the admissible encodings need not coincide with average-prediction codes. Prove an exact joint region, not one optimum labelled as all the others.

C. Quantify actual operation and preservation costs on the same installation. Distinguish single-shot destructive questions from sequential reuse, protected payload and genuine physical source continuity.
