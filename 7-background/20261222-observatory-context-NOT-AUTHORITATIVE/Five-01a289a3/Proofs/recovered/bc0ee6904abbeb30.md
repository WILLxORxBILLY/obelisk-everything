# Why the 120 partitions meet in one or five classes

A **point** here is one of the 85 inactive triples. A **line** is one maximal commuting class consisting of five whole triples. A **partition** consists of seventeen disjoint lines. Any two disjoint lines occur together in exactly **six** partitions. Of the other 119 partitions, **51** share one line with a given partition and **68** share five. No two partitions have zero common lines.

## From binary commutation to four-element geometry

Let F be the four-element subfield of K, the field of order sixteen. On K² take the F-valued alternating form

    Ω((a,b),(c,d)) = Tr(K/F)(ad+bc).

The trace to the binary field gives B by trace transitivity. If Ω(x,y) is nonzero, some F-multiple of y has binary pairing one with x, since the trace on F is nonzero. Thus on F-subspaces, vanishing of B and vanishing of Ω are equivalent. Nondegeneracy of B implies nondegeneracy of Ω. Multiplication by ω is J₀, so binary subspaces closed under J₀ are exactly F-subspaces. The points are one-dimensional F-subspaces and the lines are two-dimensional totally isotropic F-subspaces.

There are 255/3=85 points. Through each point p there are five lines, the five directions of the two-dimensional quotient p⊥/p. Each line has five points, giving 85 lines. A line meets twenty others and is disjoint from 64.

## Six completions of an opposite pair

Choose disjoint lines as horizontal and vertical. The pairing between them is perfect, so dual bases put Ω in the usual alternating dot-product form. Every line avoiding the vertical is a graph of a symmetric matrix. Two graphs are disjoint exactly when the difference of their matrices is invertible. In a completion we need sixteen graphs, including the zero matrix. Their first columns must differ, so they have the form

    [ a        b ]       for all a,b in F, with f(0,0)=0.
    [ b   f(a,b) ]

For any t,d the four graphs with b=ta+d imply that a ↦ f(a,ta+d)+t²a is a permutation, by taking the determinant of each difference. Its sum is zero.

Write f as the unique polynomial of degree at most three in each variable, with coefficients cᵢⱼ of aⁱbʲ. Summation over a kills all powers 0,1,2 and keeps power 3. Setting t=0 first gives c₃ⱼ=0. For general t the degree in a is now at most five. Powers four and five sum to zero as well, since a⁴=a. The remaining sum is

    c₀₃ t³ + (c₁₂+c₁₃d)t² + (c₂₁+c₂₃d²)t = 0.

Hence these five coefficients vanish. We are left with f(a,b)=U(a)+V(b)+W(ab), where U,V,W are additive combinations of z and z². U is a permutation by b=0. If W takes a nonzero value U(a), choose b with W(ab)=U(a). Then f(a,b)=f(0,b), impossible. Thus W=0.

Write f=Aa+Ha²+Cb+Db². Comparing a nonzero first column (u,tu) to zero and dividing the determinant by u² gives

    t²+Ct+A + (H+Dt²)u ≠ 0    for all t and all nonzero u.

For each t exactly one of the two coefficients in this affine function of u must vanish. If H+Dt² is not identically zero it has at most one root, while the first polynomial has at most two. They cannot cover all four t. Therefore H=D=0 and t²+Ct+A has no root. Conversely every such quadratic gives a completion by the same determinant test, including differences with u=0 where the determinant is the nonzero square of the off-diagonal entry.

There are sixteen monic quadratics over F. Ten split, one for each unordered pair of roots with repetition. The remaining six give precisely the six completions.

## Counting intersections

Each line appears in 64·6/16=24 partitions by pairing it with each disjoint line. There are 85·24/17=120 partitions. Two different partitions sharing at least two lines can be expressed using those lines as horizontal and vertical. Their distinct linear formulas Aa+Cb agree at exactly four columns. The vertical adds one further line, giving intersection five.

Fix one partition. Each of its 136 pairs of lines is in five other partitions. Every intersection of size five contributes ten such pairs. Thus 136·5/10=68 other partitions have intersection five. The count with intersection one is 17·23−5·68=51. This accounts for all 119 others. Among the 7,140 unordered pairs, 3,060 share one line and 4,080 share five.

Run **python3 -B count_tower.py** to rebuild the geometry directly over F using the constant coefficient of the alternating dot product in paired field coordinates. It checks 65,536 binary pairings, enumerates every partition, verifies every intersection and tests the six quadratic constructions. Supply **packings.json** as the optional argument to compare with the independent binary enumeration.
