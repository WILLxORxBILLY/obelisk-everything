# What a visible exchange leaves undetermined

**Chronology.** This supplement derives the earlier four-site test at C033. [The CLOCK chapter](../chapters/C.md) includes the subsequent construction of comparison maps for rank-one transport in C034.

C030–C032 closed the duplicate-carrier and controller-existence detours. C033's [closing answer](../../source/C-close.txt) supplies a more discriminating experiment. The four graph subgroups of Q₈ × C₂ are graphs of characters φ in {0,x,y,x+y}. Two distinct graphs intersect over the kernel of their difference, a cyclic order-four subgroup. Three intersect over the common kernel of two independent differences, the central pair. Thus the six one-direction cases can fail a proposed controller test and still supply precisely the junctions needed by the mixed-boundary model.

For the stated compatible path in that reply, the untwisted and C76 composites both have two sites and four simple endomorphism lines. Their exchange squares differ. In eighth-turn phase units C033 reports p₀(2)+p₁(2)=4w modulo 8, where w distinguishes the twists. The [prototype](../../../../obelisk-v7-wt/topological-twist/.lake/fusion-read/Mixed.lean) and [calculation](../../../../obelisk-v7-wt/topological-twist/.lake/fusion-read/pentagon.txt) are historical evidence. I did not build them.

## A test of what can be discarded

Write a line as (b,c) with exchange bit b and central sign bit c. The elementary extension

    (b,c)·(d,e) = (b XOR d, c XOR e XOR wbd)

realizes both multiplication tables. Associativity follows by expanding bd+(b+d)f = df+b(d+f) modulo two. At w=0 all squares are trivial. At w=1 either exchange squares to the central sign. Looking only at site permutations makes the two laws identical at every word length. Reading the sign of a square determines w. That reading still does not distinguish the two exchanging lines in a fixed twist. Recovering the individual lift needs a sign-sensitive question about the line itself. This is the difference between learning a law and learning a representative. The same issue appears in P033's radical mates and X017–X024's change from central to more general commutators.

In the next composition the two binary coordinates z=(u,v) carry left and right exchanges by adding e₁,e₂. The copy label is u XOR v. Either exchange flips it, both preserve it. Consequently **all words in just these exchanges and copy readout leave exactly two classes**. One further internal coordinate suffices for all four sites. The [native checks](../../receipts/exchange.json) verify both line quotients and this copy quotient. They are model calculations, separate from the prototype's derivation of the multiplication.

## A conditional test for the missing maps

Suppose two bracketings have one-dimensional spaces at the four sites and the two marked exchanges act by translations times unit phases. Consider equivalences carrying sites to sites, preserving the labels of both exchanges. Any underlying permutation F obeys F(z+eᵢ)=F(z)+eᵢ. It follows that F(z)=z+t for a fixed t. There are four candidates. Requiring the copy label to be unchanged leaves two. Fixing a base site leaves one.

For any candidate t, let aᵢ(z) and bᵢ(z+t) be the two given transport phases, and let rᵢ(z)=bᵢ(z+t)/aᵢ(z). A phase u(z) on the equivalence must satisfy u(z+eᵢ)=rᵢ(z)u(z). Such phases exist exactly when

    rᵢ(z)rᵢ(z+eᵢ) = 1
    r₁(z)r₂(z+e₁) = r₂(z)r₁(z+e₂)

at every site. Necessity follows by comparing the two routes. For sufficiency fix u at one site, multiply along a path and remove backtracks and interchange adjacent generators using these two equations. This reduces every word to its two parity bits, hence the result depends only on the endpoint. The solution is unique up to one global phase. [Exhaustion](../../exchange.py) checks all 24 permutations and 256 sign assignments. Exactly four permutations commute with both exchanges, and exactly eight sign assignments pass, each with two sign-valued solutions.

If two complete routes induce the same permutation and both intertwine the same marked exchanges, their ratio is therefore scalar on this connected four-site sector. A scalar can survive all permutation and dimension checks. If the sector is disconnected, each connected part can carry its own scalar. If morphisms mix copies or the multiplicity spaces are larger, the scalar conclusion requires a new argument.

This reduces a specific comparison problem once the actual transport phases are supplied. It does not construct the full categorical associator. The 15,360 reported object calculations compare multiplicities, and the square test concerns particular lines. Balanced products on morphisms, the actual natural equivalences and the cochain-dependent comparison around the pentagon remain separate obligations. Like the five-chart return in COPY, local solutions need a common choice on overlaps. Unlike a Boolean return test, here the closing discrepancy can live in a phase.
