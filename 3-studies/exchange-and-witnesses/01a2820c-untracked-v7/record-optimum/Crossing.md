# The last three-qubit crossing

With exact private readback and the stated publication, three coherent qubits beat unlimited stabilizer storage on the all-interval menu **if and only if**

    0 < t < t₃,     0.2448655773068 < t₃ < 0.2448655773069.

At the upper endpoint the optima coincide. The comparison is across operation classes. It does not count magic states or identify a unique implementation.

Use pair units. The [earlier eight-position result](../public-record-magic-limit/obelisk-ceiling-reduction/README.md) gives the stabilizer polynomial through 1/5. Here we extend its certified validity through 1/4, enough to settle the crossover. Let

    f = (0,1,4,11,24,45,60,55,112),   S(t)=Σ_j f_j T_j.

The [histogram inequality](../record-future/Public.md) is noise independent. For the reverse inequality use a random partition with one variable block of size m and parity b and the remaining errors fixed to zero. A block gives binom(m,2) surviving shifts before averaging positions, and its weight counts are binom(m,j) on the prescribed parity. Every column used below is tight against f.

[law.py](law.py) inverts the nine columns (1 even, 2 odd, 3 even, 4 odd, 4 even, 5 odd, 6 even, 8 odd, 8 even) against the vector binom(8,j) r^j where r=t/(1−t). It verifies the polynomial identities and nonnegative Bernstein coefficients of every per-assignment mass on [0,1/4] and [1/4,1/3] in r. Divide by (1+r)^8 and multiply each column coefficient by the number of assignments on that block to obtain its probability. Symmetric permutation then realizes the exact public law. Storing all free coordinates coherently gives exact private recovery. This also verifies every parity partition price inequality with the independent enumerator.

### Below 1/5

For 0<t≤1/5 even the simpler origin-plus-seven-pairs row, uniform weight-one clique and remaining singleton rows win. The first row has squared masses T₀ at the origin and T₂/7 on each incident pair sharing a common position. Symmetrize as in [the proof](Proof.md). The score is

    7T₁ + 6T₂ + 2√(7T₀T₂).

Subtract S(t) and multiply by (1+r)^8/r. The coefficients are 76,56 followed by −binom(8,j) f_j for j=3,…,8. All Bernstein coefficients on [0,1/4] are strictly positive. At t=0 both scores vanish.

### Between 1/5 and 1/4

The optimum Q(t) in pair units is the minimum of H_t(s)=Σ T_j(t)/z_j(s)−1 over 1/18≤s≤1/8 on the first segment. The minimizer lies above 0.11 throughout. Indeed D(0.11) is negative at both endpoints, and after dividing by (1−t)^8 r⁴ it is a convex quadratic in r²+r⁻². For 0.11≤s≤1/8 all z_j lie in [0.11,0.23]. Differentiating the binomial expectation at fixed s bounds its absolute derivative by 8(1/0.11−1/0.23)<38. Taking a minimum preserves this Lipschitz bound. Meanwhile S′>43 throughout by exact Bernstein coefficients of the degree-seven derivative on this interval. Hence the advantage strictly decreases. At t=1/4 the stabilizer score is 917/128>7, above the dimension ceiling. Unique crossing follows. The bisection uses exact rational brackets on the inner stationary root at every comparison.

### Above 1/4

Add independent classical noise after the stabilizer device to simulate any t up to 1/2 while preserving its private information. Thus its score stays above seven. No eight-entry row can exceed seven per unit mass by Cauchy–Schwarz. This rules out reentry and completes the comparison.
