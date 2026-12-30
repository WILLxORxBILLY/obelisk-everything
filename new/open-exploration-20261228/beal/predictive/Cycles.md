# From small excess storage to a finite moment test

[Stationary proof and notation](README.md) · [Exact competing cycles](checks.py)

T03-B0039 through B0029 shows the exception problem, choice of cycles, surprise, occupancy divergence and a sequence of moment comparisons. Several equations are cut off. Here is a derivation for the following explicit setting. We use the same minimum runs, stationary frequencies and exact predictive record as in [the stability proof](README.md). Allow nonergodic competitors. Restrict the benchmark graph of capped ages to its positive states, assume it is strongly connected and has positive entropy rate. Use nats throughout. Write F for its stationary **edge masses**, π for its vertex masses (here a vertex includes capped age). We optimize entropy-rate shortfall at a storage **upper bound** δ, for all sufficiently small δ>0.

## Why single periodic exceptions suffice

1. **Separate the main component.** Apply the closure proof from the isolation result with δ<γ²/2. There can be permanent components, but no permanent pivot. Such a pivot would cost at least λₐ≥γ in u, because the mₐ finite levels have mass at least mₐλₐ in total. Thus the chosen states form a closed set of mass 1−ε≥1−u−b. By stationarity there is no flow into it either. The transitions there follow the capped ages with probabilities possibly changed. Indeed every positive benchmark edge occurs there and every prescribed zero edge stays zero. Age labels are synchronized after a change and the finite representative chain is irreducible with changes. Off this set the normalized exceptional process induces a stationary unit circulation C on the benchmark graph with vertex masses ν. The overall exceptional flow is f=εC with row sums z=εν. The main flow is F−f.

2. **Give bounds depending only on f.** For a nonnegative flow G put

       A(G) = −Σᵢⱼ Gᵢⱼ log(Gᵢⱼ / Σₖ Gᵢₖ).

   This homogeneous conditional entropy is concave. The main component's rate contribution is A(F−f). The other contribution is nonnegative. The two components have disjoint predictive states, and the exceptional process needs at least its capped-age entropy by the storage bound applied within it. Conditioning on component membership does not change any predictive law there, since membership is known from the past and invariant. Hence

       L ≤ B(f) = A(F)−A(F−f),       Δ ≥ D(f) = Σᵢ πᵢ h(zᵢ/πᵢ).

   Here B is convex and D concave. The second expression is just the entropy added by splitting each baseline vertex in two.

3. **Attain both for each simple cycle.** For a cycle of length n take C uniform on its edges. Remove εC from F, run the normalized residual chain with probability 1−ε and the deterministic cyclic sequence at uniform phase with probability ε. For ε small the residual retains all positive edges and has positive entropy rate. Its nondegenerate futures cannot coincide with the periodic futures. Both components are distinguished by the infinite past almost surely. On the cycle the n phases are distinguished by future readings, since a smaller observable period would also repeat the capped ages. A constant cycle is a single ready vertex. Thus the entropy bounds are equalities. This construction chooses a stationary mixture. Its weight is not a count of enacted operations.

4. **Optimize.** Decompose any exceptional unit circulation as Σᵢ wᵢ Cᵢ over simple cycles by successively subtracting flow around a cycle. On each ray choose εᵢ with D(εᵢ Cᵢ)=δ. For small budgets all these solutions exist and D increases strictly throughout the relevant interval since each zᵢ/πᵢ<1/2. Indeed ε≤u+b≤√(δ/2) in the closure argument. Let t=Σεwᵢ/εᵢ. If t>1 then f/t is a convex combination of the cycle boundary points and has D≥δ by concavity, contradicting strict increase up to f. Thus t≤1. Include the origin with weight 1−t. By convexity B(f) cannot exceed the best cycle value. This proves the reduction, also covering f=0 separately.

## Resolving arbitrarily deep ties

On a uniform simple cycle let

    X = 1/(n Fᵢⱼ),     Y = 1/(n πᵢ),     S = E log(X/Y),     I = E log Y.

S is mean transition surprise, I the divergence between cycle occupancy and π. The cycle visits each vertex at most once. Expanding log(1−z) on the common small branch (or differentiating the previous formulas and integrating) gives convergent series

    B(εC) = ε S + Σⱼ≥₁ ε^(j+1) E(Xʲ−Yʲ)/(j(j+1)),
    D(εC) = ε [log(1/ε)+1−I] − Σⱼ≥₁ ε^(j+1) E(Yʲ)/(j(j+1)).

At fixed δ the leading value is Sδ/[t+log t+1−I+o(1)], t=log(1/δ). Larger S wins, then larger I. Thereafter compare, at each j, first E(Xʲ−Yʲ), then E(Yʲ), larger first. Indeed D'(ε)∼t so a difference in D at order j+1 shifts the common-budget weight by that order **divided by t**. This affects B with derivative tending to S>0. Thus a difference in B at the same order takes precedence, and the shift still dominates the next power. In particular a first difference a in the B moment at order j gives a loss difference asymptotic to a(δ/t)^(j+1)/(j(j+1)).

For lengths n and m it suffices to compare through n+m−1. Matching paired moments gives matching individual X and Y moments. Each difference of two probability laws has at most n+m support points and vanishing zeroth moment. Lagrange interpolation recovers all its masses. More sharply, the two separate support-union sizes minus one suffice. Equality then holds as functions locally, not just asymptotically. This is an attained-fibre test for a **curve**, allowing different underlying cycles.

## The binary crossover

With equal minimum run m and symmetric change probability p at readiness, put c=1+(m−1)p. Each ready vertex has mass 1/(2c), each earlier one p/(2c). The only simple cycles are two permanent loops and the alternating minimum-run cycle. Their surprises are −log(1−p) and −log p/m respectively. They tie at p=(1−p)^m. Below this p the alternating cycle wins and above it a permanent loop wins. At the tie the permanent I exceeds the periodic I by log(2m)+(m−1)log(p)/m. This is positive since p^(1/m)=1−p and 2mp/(1−p)>1. For example, 1=(1−p)ᵐ/p and Bernoulli's inequality yield p≥1/(m+1). Thus the permanent loop wins the tie at sufficiently small positive budget.

The same transition maximizes entropy rate h(p)/c, by differentiation. The growth factor ρ=1/(1−p) solves ρᵐ=ρᵐ⁻¹+1 from the choice at readiness between staying (one step) and changing then completing a compulsory run (m steps). For m=2 the crossover is (3−√5)/2, and the periodic competitor is precisely the quarter turn. A maximum rate for a selected stochastic class is distinct from the zero rate of this deterministic competitor.

## An exact embedding of the recovered arithmetic example

The T03-B0031 lists U=(1,4,4,6), W=(2,3,2,8) have product 96, sum 15 and square sums 69 and 81. [checks.py](checks.py) embeds them anew as the designated two four-cycles on eight observable symbols with minimum one, uniform stationary vertices and positive doubly stochastic transition matrix. The designated probabilities are 2⁻²⁸ divided by the respective entries. All 16,072 simple directed cycles, including loops, are tested by **rational** cross powers of probability products. Exactly the two designated cycles maximize average surprise. The Y laws coincide, X is the corresponding entry times 2²⁹, and W wins at order (δ/log(1/δ))³.

**Extension to unequal lengths.** Consider positive rational lists U,W of lengths n,m≥2 with N=n+m. To obtain a pure X-moment comparison when n≠m one must control the Y laws. In fact uniform masses give Y=N/n versus N/m, resolving the tie by occupancy alone. Use a common total vertex mass of 1/2 on each cycle and uniform masses *within* each. This yields Y=2 on both. For lengths n,m≥2 start by putting small probability κ divided by the entry on each designated edge. The remaining edge masses require prescribed residual row and column sums. At κ=0 a strictly positive solution off the designated permutation exists provided 2 max πᵢ < 1. The only nontrivial transport cuts are a row against all columns except its designated target. Any two rows already reach all columns. All single-row cuts are strict because target masses equal source masses. The cuts remain strict for small κ, even after reserving a fixed small positive amount on every other edge, so a rational completion exists by finite max-flow. Every other simple cycle then uses at most N−1 designated edges and loses strictly in average surprise as κ→0. Thus equal geometric means give a genuine surprise tie, and the first different power mean decides it at the indicated order. In particular any rational obstruction for these lists applies to this embedded comparison, subject to **its original arithmetic hypotheses**. This does not make an arbitrary prime obstruction a condition on arbitrary observation processes.

[The unequal-length check](checks.py) realizes (45,28) and (49,36,36,25) from [the ledger §58](../../../../beal-pickup-20261223/LEDGER.md) in a six-symbol system. It verifies all row and column flows, exhausts simple cycles with exact cross powers, and checks the first power-mean difference at degree three. This gives a quartic entropy-loss split after the logarithmic budget correction.
