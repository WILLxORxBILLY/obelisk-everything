# A direct all-size bound at order n+1

**Computer-assisted theorem.** For the actual passive generator at every odd size n≥3 let D be the binary fast nullity from [STAIRS §3](STAIRS.md) and set

    e(n) = floor((n+1)/8),     except e(7)=0.

Then the rational order-(n+1) kernel has dimension between 1 and **1+D+e(n)**. In particular for every odd prime it has dimension at most 1+e(n) and the staircase saturates by order n+2+e(n). The finite part of this proof checks a repeating state, including both boundary conditions. It does not extrapolate a rank sequence.

## Why this bounds the terminal kernel

The retained n+1 stack has N−1 rows and N columns. Its left kernel dimension plus one is the dimension asked for. Reduce its integral 2-adic relations modulo two. This preserves their dimension if one takes the image of the entire kernel lattice, since that lattice is saturated (or choose a Smith basis). Every such relation has p₀=0 in residue. Among reductions with p₁=0 as well, the remaining rows are fast orders 2,…,n+1. Their residue nullity is D by fast invertibility. Thus it remains to bound the dimension of possible first-derivative coefficients p₁ modulo constants.

Use the graph S,G of [RECOVERY](RECOVERY.md). The leading formulas proved there imply SG divisible by 8 and SG² divisible by **64**, since G/4 maps into paired E values and zero I values, killed by SG/8 in residue. Also p₀ is divisible by 8. Thus any primitive relation satisfies

    (p₀/8)ᵀ S + p₁ᵀ T = 0 mod 8,      T = SG/8.

Take all n rows of T for convenience. For A=[S above T] write c_m for log₂ of the cardinality of its column image modulo m. By Smith reduction c₈−c₄ counts precisely the elementary divisors with valuation below 3. Its complement in 2n counts the dimension of the reductions modulo two of all solutions of the displayed congruence. Projecting to p₁ loses no dimension since S has full row rank in residue. Removing constants loses one. The certificate below proves

    c₈−c₄ = 2n−1−e(n).

This is an exact obstruction at that precision. Further congruences or the fast equations can exclude more relations.

## From a triangle to a short window

Parametrize the slow graph by its free depth endpoints. This is another integral basis since rows are constant in residue. Describe E with indices increasing from the free end. For I reverse both indices and reverse back on input and output. Use r_i and face labels k in this order (reverse the two lists separately on I). Let Δ be forward difference across edges and H=−diag(1/r) Δᵀ diag(2k) Δ the free radial density generator. With G=4P on this sheet, put

    A₀=I,       A_{l+1}=4 A_l P−H A_l,
    a_l(j)=binom(j+l,2l),     b_l(i)=Σ_{j≤i} a_l(j)=binom(i+l+1,2l+1).

Depth column j on the triangle equals the corresponding rows of Σ a_l(j) A_l applied to the endpoint data. This follows from the reflecting recurrence at j=0 and the centered second difference of a_l giving a_{l−1}. Each step to j+1 uses only valid sites i≥j+1. As A_l is divisible by 2^l, keep l=0,…,3 modulo 16. Write M for doubled row mass, F for its current divergence divided by four. Then

    M = Σ diag(r(2b_l−a_l)) A_l,
    F = −Σ Δᵀ diag(k b_l(left edge index)) Δ A_l,
    M P = F.

Indeed at edge index j between j and j+1 one sums over depths 0,…,j. For S take Σ diag(r b_l) A_l and add the depth contributions Σ_{i>j} r_i a_l(j) (A_l)_{i,*} at output j. These are exactly the original doubled readings. The iteration P ← P + F−MP gains at least one bit from any integral start. M≡I, and the dependence of M,F on P includes a factor four. The verifier uses five steps and checks the equation. T is obtained from SP modulo 16 by halving. All arrays for the finite proof have n≤111. Even the dense integer products before reduction fit signed 64-bit arithmetic (the binomials are reduced before summation).

The following locality details are essential for the induction.

* Expand the finite substitution for P as sums of walks on radial indices. A term divisible by 2^a has a budget of a steps for A_l and a+1 for P, counting a difference across one edge and its transpose together as one step. More precisely assign one power to each H and two to each explicit 4. The bound follows by substitution since 4P costs two, F adds one edge, and M adds none beyond its A_l terms. Diagonal edge contributions can inspect the adjacent site at the same cost. Discard terms of cost ≥4. Thus before the long depth sums, S and SP use at most four steps from an input column, including all coefficient lookups.
* Shifting the indices by 32 or changing n by 32 preserves all interior coefficients modulo 16 at their required precision. Indeed in a_l,b_l, degrees are at most 2l+1 and there is already a factor 2^l. In Vandermonde's shift expansion each nonconstant term from the shift contains binom(32,j) of valuation 5−v₂(j) for 1≤j≤7. This suffices even at l=0. Odd reciprocals, face labels and reversed indices obey the same period. At an endpoint preserve the distance to that endpoint, so that missing edges stay missing.
* For a fixed radial input i, outside [i−4,i+4] the output on either side is a polynomial of degree at most six in the output index j, from the depth sum with a fixed set of contributing sites. Preserve outputs 0,…,6 and take backward seventh differences at j≥7, an invertible integral operation on each reading. For T first difference SP, then divide by two, equivalently difference T. Away from the preserved outputs a column can now be nonzero only at j in [i−4,i+11]. Pad absent slots by zero. Store the preserved outputs separately. Their dependence on the right end for I also has period 32 by the binomial argument.
* It follows that inserting 32 rings after the first 25 in any odd size ≥81 leaves the first 25 column pairs unchanged. The next 32 pairs are the old next 32. All remaining pairs are the old suffix starting at index 25, in shifted coordinates. Indeed the middle range 25,…,56 stays away from both ends even with the difference stencil and four-step lookups. In the suffix the right boundary is preserved. The first seven outputs are handled separately throughout.

## Exact induction certificate

[period.py](period.py) streams the two sheet columns at index i into a subgroup modulo 8 or 4. Its coordinates are the 16 moving output pairs just described and the seven preserved pairs. Project the enlarged subgroup onto its first moving pair, add log₂ of the projection size to a counter, and carry forward the kernel with those two slots deleted and two fresh zeros inserted. No future column can affect the deleted pair. The first isomorphism theorem gives the image size at the end by adding log₂ of the remaining subgroup size.

The routine uses row generators with pivots powers of two. It normalizes by units, reduces later rows, and always reinserts the multiple killing a nonunit pivot. Thus the rows after that pivot generate its projection kernel, even over a ring with zero divisors. Back reduction preserves the submodule. Equality of the actual carried tuples suffices, without a uniqueness theorem for normal forms.

For each odd starting size 81,…,111, the tuples after 25 and 57 column pairs are identical at both moduli. The counter gains are respectively 152 and 92. Consequently inserting 32 rings increases c₈−c₄ by **60**, exactly the increment of 2n−1−e(n). The verifier checks the formula directly for all odd starting sizes through 111 including the smaller boundary cases. These base cases and the repeated state prove the claim for every odd size. A separate pinned-host graph and dense Smith comparison through 23 checks the implementation. Run with

    python3 passive/period.py

The period pertains to the fixed-precision obstruction. It gives no period for the rational kernel dimension.

## A stronger test at any precision

One can keep the higher orders and still avoid computing their actual fast-block coefficients. Set T=SG/8 and work modulo 2^r. Generate two row modules

    U = span(S,T,TG,…,TG^n),     W = span(S,2T,TG,…,TG^n).

Then U/W is binary, and ρ=log₂|U|−log₂|W| counts independent first-derivative tests after allowing *every* integral higher coefficient. Indeed the map from binary p₁ modulo constants onto U/W is exactly p₁↦p₁ᵀT. Every reduction of a true relation projects into its kernel by division by eight on the graph. Conversely a vector mapping to zero admits some graph relation at that precision, by absorbing 2T terms in the lift of p₁. This is sharp for the graph-only congruence. Thus

    dim ker(order n+1) ≤ 1+D+(n−1−ρ).

In particular ρ=n−1 suffices for the full staircase at primes. Inclusion of higher rows in **both** modules allows them to change the valuation of a leading minor in the earlier [wedge test](LIFT.md). In contrast with that particular sufficient condition, this test passes at 41 and 43, without using the fast inverse corrections. It also passes at 97 and 257. The n=9 control has ρ=8 but D=2, illustrating why this alone cannot settle odd composites.

[quotient.py](quotient.py) uses the same panel recurrence, retaining terms l≤r modulo 2^(r+1). It uses r+2 iterations, sufficing by the bit gain. Products are reduced between steps. In the checked examples n≤257, r≤10, all array operations fit signed 64-bit arithmetic (even the unreduced depth contributions sum at most 11·257·513·(257·2048)·2048, and the Smith elimination reduces the scaled column before taking the outer product). The binomials use arbitrary precision before reduction. The two module sizes follow by summing r minus each retained Smith valuation. The code also checks the quotient with a separate host-based graph at n=9,41,43. [Receipts](quotient.json). At fixed r, dense formation of the two panels takes O(n³) ring operations with r-dependent constants. Since G is divisible by four, only O(r) additional blocks can survive, so dense Smith reduction also takes O(n³) at fixed r with O(n²) storage. This is a sufficient certificate, not an asserted uniform precision or runtime for deciding the full question.

[Loop.lean](Loop.lean) checks the counter splice, arithmetic induction and conversion of nullities. The finite subgroup recurrence and the model reduction are external to Lean.
