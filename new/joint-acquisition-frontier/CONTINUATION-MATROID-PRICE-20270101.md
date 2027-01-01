# Exact continuation quotient for both standard-complexity prices — 2027-01-01

## Question and source
The [standard complexity restoration](STANDARD-COMPLEXITY-RESTORATION-20270101.md) classified uniform explicit-matrix N as #P-complete and worst-case historical supplement C as FP. This result asks how to derive a compact **continuation-closed** counting record for both prices, rather than supply a full answer table. The [matroid-price theorem](MATROID-HISTORY-PRICE-20270101.md) inherits full product incidence and nonzero active columns H from the original 44-word derived table. The algorithm uses exact binary linear operations on a declared ordered menu H. It is not a claim that H, its order, or physical actuation is forced by bare otherness.

Related prior mathematics: [Hliněný, Tutte polynomial for matroids of bounded branch-width](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/tutte-polynomial-for-matroids-of-bounded-branchwidth/83A3D1718230A29ACA62AF4275319CB6) uses boundary subspace marks for efficient Tutte computation. [Kashyap, Matroid Pathwidth and Code Trellis Complexity](https://arxiv.org/abs/0705.1384) relates pathwidth to linear-code trellis state complexity. The bounded-width approach is established prior art. The result here ties it to the exact two operational prices and gives their shared *minimal* relative-rank continuation record, with a sharp number of states in a declared query interface. It is not a priority claim on matroid algorithms.

## The theorem
At cut i let P_i and F_i be spans of all prefix and suffix columns, respectively. Write W=span of the chosen prefix subset. Put

    L = W ∩ F_i
    b_i = dim(P_i ∩ F_i),   b=max_i b_i.

For all suffix subsets T define the additional rank question

    R_W(T)=rank(W+span T) - rank(W).

**Two chosen prefixes have identical answers to every such future question iff their L are identical.** This is the original equal-record/different-answer test (force/covers), with the relative-rank continuation menu explicitly declared. Rank increments rather than absolute rank are essential; accumulated costs are retained as the weights below.

Sufficiency: for U=span T⊆F_i, dim(W+U)-dim W=dim U-dim(U∩L).

Necessity: let A map suffix coefficient vectors to their sum of columns. The rank function on all subset columns of the quotient F_i/L is exactly R_W. Over F2 this rank function determines the kernel of the quotient map: minimally dependent subsets are exactly the nonzero minimal supports of kernel vectors, and every kernel vector is a sum of those circuit indicators (take a minimal nonzero support contained in the current support, subtract, repeat). Hence equality of all future rank answers implies equal kernel subspaces A^{-1}(L). Since A maps onto F_i their images L agree. Conversely unequal L imply unequal kernel and hence at least one actual suffix subset with differing rank. A collision witness can be extracted from a circuit present on one side and absent on the other: if that set is nevertheless dependent on the opposite side, its strictly smaller circuit is independent on the first side. No invented comparison is needed. This exact necessity uses binary coefficients; over F3, with future coordinate basis e1,e2, distinct L=span(e1+e2) and span(e1-e2) produce the same relative ranks of all subsets. Binary incidence is load-bearing.

At next column h, absent/present choice ε∈{0,1}, define δ=0 for h∈L, else 1. Then

    L'=(L+ε span(h)) ∩ F_(i+1).

Indeed h∈F_i, so (W+ε span(h))∩F_i=L+ε span(h). This proves closure without needing W or the full prefix. Inclusion alone gains δ rank. Equality of L implies same next δ and new L under either choice.

## One state graph, two semiring computations
Initial L=0, weights n=c=1. For each actual reachable L compute both transitions. Merge at L' by

    N weight: add 2n for absent, 2^δ n for present.
    C weight: take max of 6c for absent, (8 / 2^δ)c for present.

End at F_m=0; final weights are exact N and C by the previously proved subset formulas. This count of the semantic optimum and maximum historical cell share the machine but not the algebra of aggregation. Rank increments are generated from the continuation state, not fetched from a table. This does not synthesize all encoders or count the actual order histories of Blueprint27's separate grammar.

## Standard complexity guarantee, and exact scope of lower bound
At cut i the set of reachable L is a subset of subspaces of a b_i-dimensional binary space. Therefore number of states at any cut ≤

    G(b)=Σ_(j=0)^b [b choose j]_2 = 2^(b²/4+O(log(b+1))).

The Gaussian binomial bound follows by extracting 2^{j(b-j)} from the product formula; the multiplicative ratio is bounded uniformly by the inverse convergent product ∏_{l≥1}(1−2^-l). Sum over j. Canonical RREF, intersection, membership and each transition take polynomial bit work in the explicit H dimensions; weights have O(m) bits. Total uniform time O(G(b) * poly(length(H))), given the column order. Since b≤min(rank H,m−rank H), this is also FPT in either rank or corank. Choosing best order is a separate pathwidth problem, not free.

The bound is attained in the continuation interface: take prefix and suffix each containing every nonzero vector of F2^b. Every subspace is attainable on the prefix and every pair is distinguished by some future rank query. Thus exactly G(b) classes are necessary at the center for records supporting all relative-rank questions. This is NOT a general computational lower bound for one scalar N, nor for all possible native implementations. It isolates what must be retained if the required menu is the full declared rank continuation menu.

Consequences:
- For disjoint repeated pairs in adjacent order, b=1 and only two states ever suffice, independent of total rank, corank, or total combinations. For 128 pairs (256 columns), exact N=14^128, C=36^128, both computed by this two-state recurrence. This replaces enumeration over 2^256 subsets. The exponent of memory depends on interface width, not global rank.
- For the same pair family ordering every first member before every second member raises b to 128. The full pair bit pattern at that cut is necessary for rank-continuation queries (2^128 distinct subspaces attainable), although the scalar prices are order independent. Scheduling, intrinsic optimum, and computation of the optimum are distinct.
- For complete two-bank b=1..5 experiments, G=2,5,16,67,374, all attained. The recurrence is exact over arbitrary sizes. If a native family has bounded interface dimension under a uniformly generated order, counting N is polynomial-time despite the unrestricted #P-hardness. If H is only implicitly given, account for producing the columns and order; no free advice. On restricted future query menus, the coarsest state can be smaller than L, so rerun collision/closure.

## What is still missing
Use the original .obl 32 words and the ordered admitted cases to generate **actual** H and legal future subsets; then measure/prove b and the quotient under fresh-actor composition. This is a candidate bridge between Blueprint27's ordered histograms, observable-act's early/future distinction, entropy's minimal repair and standard complexity's uniform machine. The new theorem cleanly separates the genuine mathematical obstacle from implementation. No probability, continuous geometry or physical source assumption. No new Lean/native run.

## Independent finite check
[Script](continuation-matroid-price.cjs) and [output](continuation-matroid-price-replay.json): 2,400 deterministic matrices, 816,206 subset comparisons, 1,052,852 relative-rank continuation comparisons, 6,261 attained per-cut classes, and the exact 256-column paired fixture. The code uses RREF with BigInt arithmetic and no full table except the independent small-instance comparison. The arithmetic tests do not establish the all-size theorem by themselves.
