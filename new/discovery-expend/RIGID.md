# The reading law is forced at minimum mean

[Proof computation](rigidity.py) · [Results](evidence/rigid.log) · [Neighbor equality](../discovery-feedback/MEAN.md)

**Every policy with expected reading count 11.5 has the same entire reading histogram**, even with unrestricted movement and sign-dependent choices. For a uniform bank member its probability generating function is

    z⁴ (1+z) (1+z+z²) (1+…+z⁴) (1+…+z⁸) / 270.

In particular exactly 16 signed states need 19 readings. The coefficients for 4 through 19 readings, in units of 16 states, are 1, 4, 9, 15, 21, 26, 29, 30, 30, 29, 26, 21, 15, 9, 4, 1. This applies even when the membership tests do not follow a supplied partition scan.

## Strip the order, addresses and prices of motion

Equality requires four independent hits per state and a still-live neighboring support for every possible miss. Movement alone cannot alter the information. Relax the frame completely by allowing every grade at every step. Count only misses for now. At a surviving support set S a nonconstant membership test splits it into presence P and absence M. Such a grade is automatically outside the hit span, since the span lies on every remaining support. The test is allowed exactly when every member of M has an adjacent member in P. The signed matching argument in the linked proof gives this criterion. A constant absence cannot be charged. A constant presence either supplies another independent sign without cost in misses or is redundant.

For a singleton support no misses are needed or allowed. For larger S, combine the miss polynomials of the two children as F(P) + z F(M), counting supports. Both signs of a hit have the same residual membership game. If every continuation has the same normalized law, choosing different continuations according to those signs leaves that law unchanged. The same observation covers forced signs and randomization. Once membership is known the remaining independent signs can always be taken. Thus counting only membership splits in this relaxation suffices.

Encode each game by a two-color graph. The first color is surviving supports with their neighbor edges. The second consists of the distinct nonconstant membership subsets connected to their members. Repeated columns are interchangeable. Restriction to either child induces its neighbor graph and restricts every membership column, dropping constants and merging duplicates. An isomorphism therefore preserves all possible tests, their legality and both successor games. The checker uses igraph 0.11.9 canonical permutations and stores the full permuted colored graph as key. Even a missed isomorphism only causes extra work. No digest is taken as proof of equality.

Exhaustion visits 25 nonsingleton canonical games. For **every** such game the set of possible polynomials has exactly one element. At the root that polynomial gives the stated coefficients. Four mandatory hits give the factor z⁴. The product display is a description of the resulting coefficients. No partition, factorization or order is input to the checker.

The [size-only relaxation](relax.py) fails to prove the law. It allows up to 77 supports at five misses, where the equality histogram allows 76. [Preliminary exploration](signs.py) also shows that requiring equal incidence size among the possible tests would be unjustified. The theorem here is conditional on minimum mean. It does not by itself compare reading tails against policies willing to spend a higher mean.
