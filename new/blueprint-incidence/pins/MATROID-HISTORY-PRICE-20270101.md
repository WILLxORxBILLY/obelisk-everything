# One combinatorial invariant, two exact operational prices — 2027-01-01

## Scope and provenance
This is a mathematical synthesis of [Observable Act §1B,E](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a2786361ede8f5090f4a302c68c2d897a3adba3/new/observable-act/joint/THEOREM.md), the original 44-word multiplicity record cited there, and the [first-principles audit](FIRST-PRINCIPLES-AUDIT-20270101.md). It uses the inherited full Cartesian admitted early/late shape table, nonzero active columns of binary comparison matrix H, exact same-case XOR replies, and a later history encoder that knows the actual spelling. It does not stipulate a physical probability, Hilbert space, or causal source oracle. The equal-answer/continuation collision is the operative force test; the supplied H and product incidence are not claimed to be derived from bare otherness. History is not an early readable quantity. This is a closed-form mathematical bridge, not a new native or Lean replay.

## The joint invariant
Let m be the number of active columns, r their collective rank, and r(S) the rank of a selected subset S. Let N count minimal early symbols sufficient for every permitted future joint parity, and C count the smallest worst-case supplementary alphabet for exact history after the joint row and actual late vector are given. By the cited operational quotient and history multiplicity theorem,

    N = sum_S 2^(m-|S|+r(S))
    C = max_S 6^(m-|S|) 8^|S| / 2^r(S).

The same column matroid therefore determines both costs. For N, the ordinary Tutte subset expansion gives N=2^m T_M(2,3/2), equivalently the multivariate partition function 2^m Z_M(1/2,{1/2}). For C it gives a maximum over the same rank-size pairs, rather than a sum. The classical mathematical reference is [Sokal (2005), multivariate Tutte polynomial](https://arxiv.org/abs/math/0503607). The polynomial itself and deletion-contraction are standard; the new claim here is the exact operational identification with these two different Obelisk prices and their joint extremizer.

Treat intermediate loops as retained formal shape positions, NOT inactive physical columns omitted for free. For a nonloop e, deletion D and contraction K obey the single recursion

    N(M)=2 N(D)+2 N(K)
    C(M)=max(6 C(D),4 C(K)).

For a loop the multipliers are 3 and 8; for a coloop they are 4 and 6. Empty values are (1,1). Proof: split subsets by whether e is included. For a nonloop r(S+e)=1+r_K(S); for a loop rank is unchanged. For a coloop K,D agree on remaining rank. For direct sums N and C both multiply. Thus disjoint compositional reduction is exact; a shared query may require contraction and cannot be treated as a disjoint tensor product.

## Sharp joint extremizer at fixed rank
For m>=r>=1 and d=m-r, put k=d+1. Among all loopless binary rank-r matrices with m columns,

    N >= 4^(r-1) (2*3^k - 2^k)
    C <= max(6^m, 6^(m-k)*8^k/2).

Both bounds are attained by k copies of one nonzero basis vector and r-1 independent singletons. The N extremizer is unique up to changes of row basis, unused ambient dimensions and permutations of columns. When d>=2 the C extremizer is also unique in this sense. For d<=1 the C upper bound is just 6^m for every H.

Proof of N: fix r basis columns B and let T be an arbitrary subset of d other columns. In N/2^m sum over R⊆B then T, the contribution for fixed T is

    2^(-|T|) sum_R 2^[r(R∪T)-|R|].

For T empty the sum is 2^r. For T nonempty choose v∈T. Write its nonzero coordinates in the basis B, with weight w>=1. Exactly 2^(r-w) choices of R span v. For the others r(R∪T)-|R|>=1, so the sum is at least 2^(r+1)-2^(r-w)>=3*2^(r-1). Equality simultaneously for all nonempty T requires every singleton extra to be a basis vector (w=1). If two extras are different basis vectors, their pair yields strict inequality when R omits both. Thus all extras are copies of one basis vector. Summing the bound over T gives

    N >= 2^m 2^r [1+(3/2)((3/2)^d-1)]
       = 4^(r-1)(2*3^(d+1)-2^(d+1)).

For d=0 all columns are a basis and uniqueness is automatic.

Proof of C: any nonempty S of size s has r(S)>=max(1,s-d), since adding m-s columns can add at most m-s rank. Divide its term by 6^m, obtaining (4/3)^s 2^-r(S). For 1<=s<=d+1 its upper bound (4/3)^s/2 increases strictly with s. For s>=d+1 the upper bound 2^d(2/3)^s decreases strictly. Hence the maximum over nonempty S occurs at k=d+1; the empty subset gives 1. For d>=2 the nonempty maximum exceeds 1, and equality forces a rank-one k-column set, requiring the remaining r-1 columns to be independent modulo its span. This is exactly the stated extremizer. For d<=1 the nonempty bound is <1. QED.

## Consequences for a joint resource theory
1. The design that minimizes semantic communication at given collective rank simultaneously maximizes the worst supplementary history cost whenever d>=2. Optimizing one alone is not an adequate joint design.
2. Exact absence of any extra history cost over the baseline 6^m is equivalent to

       for every S:  4^|S| <= 3^|S| 2^r(S).

   It suffices to check flats (adding an element already in the span increases the left-to-right ratio). This is a rank-density obstruction, not a probability or metric assumption. Exact integer inequalities avoid log rounding.
3. Exponential semantic savings do NOT imply extra worst-case history cost. For disjoint repeated pairs, m even, N=14^(m/2) versus 4^m and C=6^m. Concentrating redundancy into a parallel class rather than distributing it across independent pair blocks is what raises this history price. For m=6,r=3, three repeated pairs yield N=2744 and C=46656; one repeated block of four plus two independent singletons yields N=2336 and C=73728. Both have the same rank.
4. The new Blueprint 27 [exact signed-count and partition recurrence](https://github.com/WILLxORxBILLY/obelisk-everything/tree/801b8b026f12425ab6e34c477e7a943adece3ee0/new/blueprint-count) gives a different native derived coarsest record; its histograms must not be silently replaced by this matroid. The next exact composition test is to generate the joint H from the admitted grammar and determine where this quotient survives under dynamic continuation, rather than supplying it. The two operational costs are for different time interfaces and are not additive unless a composition contract proves so.

## Reproduction
Run node matroid-history-price.cjs. Finite controls enumerate nonzero column multisets in ambient dimensions 1–4 and sizes up to eight (up to six for dimension four), calculate ranks directly, independently check the recursion on every 29th case, and verify both extrema and equality conditions. [Exact output](matroid-history-price-replay.json). No fresh native interpreter or Lean run; no claim of priority for the standard matroid machinery. This is a stronger operational theorem than a rank-only count, and distinguishes proof from physical realization.
