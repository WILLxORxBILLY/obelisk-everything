# Reading the exact quantum memory cost from classical changes

**A path experiment.** Read all comparisons. Measure each available gap once, discarding its answer. Read all comparisons again. Convert each comparison string to sides by cumulative products from the left end. The largest number of side changes having positive probability is **exactly the minimum number of qubits** for keeping every individual sharp test available until later, with unlimited classical storage. Use a full rank input and the projective updates below. Each additional observed change certifies another required qubit. There is no lower bound assumed on the strength of a noncommuting pair.

For instance, a change in just the first and last comparisons and no others certifies all n−1 qubits. Every prefix sign has changed. This does not require the more restrictive [loss of local information](Records.md), pure word spaces, a chosen fusion rule, a single hidden sector or the ability to perform coherent reflections. It does require the sharp quantum model and compatibility specified here. An arbitrary reset after a measurement could produce the same changes for unrelated reasons.

[Explore the experiment and its cycle exception](memory.html)

## A general graph theorem

Use n ordered depths and sharp commuting comparison signs D₁,…,D_n with product I on a nonzero finite complex Hilbert space. Install a simple graph of intervals e={i,j} with at most one sharp binary question S_e per pair. The S_e commute with each other. Each commutes with every D outside its two endpoints. This amounts to pairwise joint measurability in the indicated pairs. Nothing is required of its relation to its endpoints. Perfectly predictable inputs spanning the space suffice for sharpness, as in [Records](Records.md).

A test here means the two projections (I±S)/2. The storage task encodes an arbitrary unknown input once by a channel, before one of the D or S questions is selected. An arbitrary decoder per question must return the exact binary distribution. The classical label is free, the quantum register has a common maximum size, and no other correlated system is retained. Only the **diagnostic experiment** uses a prescribed update. The storage task does not require saving the postmeasurement state.

Split each sign into the part that keeps the comparison list and the part that changes it. Use either endpoint i of e.

    A_e = (S_e + D_i S_e D_i)/2
    B_e = (S_e − D_i S_e D_i)/2
    T_e = B_e².

The T_e are central positive contractions. On a joint eigenspace with eigenvalues t_e, call t_e=0 silent, 0<t_e<1 tilted and t_e=1 a full exchange. Let H be the set of tilted edges and F the full exchanges in that space. Count isolated depths in c(F), the number of components of F. Then

    q(t) = |H| + n − c(F)
    minimum quantum dimension = 2 ^ max_t q(t).

Only eigenvalue lists that actually occur participate. The maximum is taken after forming the sum. A collection of hidden sectors, each enabling only one of many distinct edges, can cost just one qubit even when every edge separately gives evidence of a change.

### The algebra

Since the product of endpoint signs equals the product of the others, either endpoint gives the same conjugation. A commutes with all D. B anticommutes with each of the two endpoint signs and commutes with all the rest. Squaring S and its conjugate gives A²+B²=I and AB+BA=0. For e≠f choose an endpoint of e that is outside f. Thus conjugation defining A_e and B_e commutes with S_f, in the sense that both parts commute with S_f. Use an endpoint of f outside e to obtain all four cross commutations. This proves centrality of B_e². Distinct endpoint pairs are important here.

In a fixed t space put X_e=B_e/√t_e on nonsilent edges and W_e=A_e/√(1−t_e) on tilted edges. Silent questions are central there. The X are commuting involutions. The D and W form a second commuting family. The anticommutation matrix across the families is the incidence matrix of nonsilent edges over the binary field with a unit row added for every tilted edge. No Pauli operators were supplied. Eliminating those unit rows and their pivot columns leaves the incidence matrix of F. Its rank is n−c(F) by choosing a spanning forest. This proves the formula for the rank.

For clarity, row and column operations on this matrix mean taking products within the respective commuting families. They are reversible changes of generators. Reduce to an identity block of rank q and zeros elsewhere. The unused signs are central. In any of their nonzero joint spaces the q remaining X signs transport any one joint eigenspace of the q remaining diagonal signs to every other one in a path-independent way. This gives a full matrix block of size 2^q with an identity on the multiplicity. There are no other generators. This proves the asserted algebra without any faithfulness condition on central labels.

**Memory lower and upper bounds.** A channel with classical branches and d quantum levels has a unital completely positive adjoint Φ from a sum of d by d blocks. If an output decoding effect E gives a requested input projection P, then P² ≤ Φ(E²) ≤ Φ(E)=P. Equality makes E multiplicative for Φ on both sides. Indeed in a dilation Φ(Y)=V†π(Y)V the difference is the square of the norm operator (I−VV†)π(E)V, hence that operator vanishes. Thus the algebra generated by all decoding effects maps by a surjective *-homomorphism onto the requested algebra. No subalgebra of the output can have a simple block larger than d since some coordinate representation must see each block. A quotient can only discard blocks. Conversely read the central labels, discard multiplicities and store the relevant matrix block. This attains the bound. The argument is for exact sharp questions. Arbitrarily small nonzero t can have a full exact cost even if it is readily approximated by zero.

This also gives the minimum number of classical labels at that d. Sum the sizes of all **distinct simple summands**, counting no multiplicity, to obtain L. At least ceil(L/d) labels are needed by the same representation argument. They suffice because the block sizes are powers of two dividing d. Pack them in decreasing order into label spaces of dimension d and use orthogonal subspaces to distinguish blocks within each label. Each partially filled space has room a multiple of the current size.

## Measuring the rank without recovering the operators

Start with a full rank state. Measure the joint D list projectively. A trial of edge e measures S_e by the projective update and forgets the answer, then rereads the D list. Write C_e=1 for a changed list. The update maps ρ to (ρ+S_eρS_e)/2. From any joint word in sector t, A_e stays in the word and B_e goes to the unique word with the two endpoints changed. Thus

    Pr(C_e=1 | t, past) = t_e/2.

This holds after conditioning on every past trial and comparison result of nonzero probability. Central sectors are preserved. Off-diagonal coherences between sectors make no contribution to outcome probabilities. Even consecutive trials of the same edge are therefore independent conditional on t if the comparison list is reread each time.

On a path, the active edges in a sector all count once, since every free subset of path edges is a forest. The maximum number of changed trials in one sweep equals max q(t). Even the intermediate comparison readouts can be omitted on a path. In the expansion into products of S or identity, the set of individual B changes is uniquely determined by the final difference, since there is no cycle. In each product, the corresponding sequence of A and B factors has squared norm the product of the corresponding squared lengths on that sector. Summing over the discarded choices gives independent Bernoulli probabilities t_e/2. The difference of the two prefix lists tells exactly which gaps changed. Full rank is sufficient for attaining the maximum in the support. Any input gives a valid lower bound.

**General interval experiment.** For every installed edge run two trials with comparison readouts, denoting their change flags by C_e,C′_e. For disjoint sets U,V with V a forest use the signed statistic

    score(U,V) = ∏_{e∈U} C_e(1−2C′_e) · ∏_{e∈V} C_e.

Its conditional expectation is

    ∏_{e∈U} [t_e(1−t_e)/2] · ∏_{e∈V} [t_e/2].

Hence the maximum |U|+|V| with **positive mean score** is exactly max q(t). In a contributing sector U can use only tilted edges and V only nonsilent edges. The full edges in V contribute at most n−c(F) and all tilted edges together at most |H|. Conversely take U=H and a spanning forest of F in a maximizing sector. Other sectors cannot cancel the mean. The same raw data suffice for every candidate set. One cannot replace the maximum over sectors by separate marginal tests.

A single nonzero signed score does not establish positive mean. For N independent repetitions and a fixed statistic in [−1,1], a sample mean above √(2 log(K/δ)/N) certifies a positive mean at simultaneous error at most δ when searching K prespecified statistics. This follows from the one-sided bounded-variable exponential bound and a union bound. Equivalently use E exp(s(Y−EY)) ≤ exp(s²/2), obtained by integrating the variance of a variable in [−1,1] twice under exponential tilting. A null observed count alone cannot certify an exact zero. Systematic update errors need independent calibration.

## A triangle where the third interval changes the answer

Take one qubit per edge 12,23,13. Each D is the product of the Z signs of edges at its vertex. The three D have product I. Use X on 12 and 23 and aX+bZ on 13 with a²+b²=1 and a,b≥0. The observable comparison lists are always the same four. The active transitions are the same whenever a>0.

* For a=1 all three are full. The minimum is two qubits. The cycle X₁₂X₂₃X₁₃ supplies a central sign, so one classical bit also remains at that minimum.
* For a=4/5 the third edge is tilted. The minimum is three qubits. Its diagonal part exposes Z₁₃, which together with the D yields all three edge Z signs. The signed statistic with U={13}, V={12,23} has mean **18/625**. At a=1 its mean is zero. The silent case a=0 has two qubits and one central Z₁₃ bit.

The general rule permits independent interval detectors on hidden degrees of freedom. The triangle with a tilted third edge violates the hypothesis that an interval operation must be a composition of ordinary gap exchanges. It explains exactly why redundant edges cost no new qubits in the [composed model](Proof.md) and how that conclusion can fail when the detector is supplied separately. On an irreducible block with one line per comparison list no tilted edge can lie on an active cycle. Such a cycle would force more quantum levels than there are lists in its orbit.

## Recovering fusion inside the algebra

On any sector with all path edges nonsilent, normalization of B gives canonical commuting exchanges. They reverse precisely the two neighboring signs. All words occur with equal multiplicity. With equal caps the D and these normalized exchanges give the [Ising path representation](Proof.md) even when the actual S questions are tilted. Thus a single endpoint-only transition across the entire path certifies the presence of such a sector under the stated model. The [local information argument](Records.md) goes further by identifying the original detector signs with those exchanges in every sector.

This conclusion separates three ideas. An available sharp record specifies its spectral projections. The algebra they generate can contain other sharp tests. Physically performing all those tests or coherent products of their signs is additional control. The exact storage result concerns only the original sharp questions.

## Every order of acquisition from the same data

For any menu M of currently installed questions from a fixed compatible family, retain all D. Then

    q(M) = max_t ( |M ∩ H_t| + n − c(M ∩ F_t) ).

Indeed adding central operators from the enlarged family may refine sectors without changing any old t coordinate. Restriction to M takes exactly the projection of the old joint spectrum onto its M coordinates. Trials on the other questions can be ignored in the signed statistic as their conditional change probabilities depend only on t. Thus one distribution of trial records determines the optimal coherent cost of **every** menu.

A newly installed question raises the cost by at most one qubit. It raises it precisely when in some currently maximizing sector it is tilted or it is a full exchange joining distinct components of the current full edges. Only those sectors can raise the maximum since all costs are integers. With just full exchanges in a single sector this is the component rule. The marginal value of an acquisition can increase with previous acquisitions in a mixture of sectors.

For instance, take three gaps a,b,c. In one sector enable only a and in a second enable only b,c. Use the ordinary X on enabled gaps, identity elsewhere, with the ordinary four comparisons on a three-bit space in each sector. The cost is one for {a}, {a,b} and {a,c} but two for {a,b,c}. Acquiring c after a costs zero additional qubits. Acquiring it after a and b costs one. This explicitly violates submodularity despite the forest formula in each sector. It also demonstrates why a time order cannot be inferred from the single-sector rule.

## Finite tolerance on the path

Under the hypotheses of the [tolerance theorem](Records.md), with d<1, every t_e in every sector is at least 1−d². Indeed on a joint word the probability that applying S_e reverses the incident signs is the expectation of T_e. One may choose a joint word vector within each central sector. The bound applies to all of them. Thus the exact memory still needs n−1 qubits, with the following quantitative experimental consequence.

    Pr(only the first and last comparisons reverse)
        ≥ ((1−d²)/2)^(n−1).

This is for one sweep of forgotten projective gap tests, starting with the joint comparison read. At d=0 equality holds. With four depths the probability is 1/8. With eight depths it is 1/128. These are probabilities for the diagnostic experiment. They do not put a lower bound on the resources of an encoder allowed errors in the recovered answers.
