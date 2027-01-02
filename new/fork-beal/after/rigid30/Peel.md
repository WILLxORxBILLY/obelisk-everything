# A terminal pair test on the attained support

[Five-block theorem](Forms.md) · [Exact sieve](peel.cpp) · [Raw survivors by first plane](peel.csv)

**Theorem.** Neither Four nor Link4 with an appended optimal singleton admits the six-product prefix required for the bank. This excludes two of the eight irreducible rank-twelve layouts, even allowing arbitrary affine operands and earlier masks. The tests below are necessary on a partial truth table. Their failure certifies impossibility. They do not fit unknown values by filling holes with zeroes.

## 1. Read backwards

Consider m products with all 2m free operand parts independent. Use the free parts themselves as coordinates. When the last product occurs in a scalar answer plus an affine correction, write the earlier raw coordinates r, the last two s. After absorbing affine terms the answer has the form

    (s₁+U(r))(s₂+V(r)) + P(r).

Here U,V,P are affine combinations of r and the first m−1 products. Indeed a linear term in s can be absorbed by toggling the opposite factor and adding the corresponding terms to P. A different choice of complement to the final plane just adds linear terms of r to the factors. An invertible basis change on the final plane transforms the pair of factors, preserving their product up to a linear combination of them by Boolean idempotence. Thus we can use **any** representative basis and complement. These adjustments act invertibly on the three coefficients of the preceding product wherever it is used. Gate m−1 must occur in this triple for a live prefix. For two fives, no dead gate is possible by [`1](Eleven.md).

Every complete coset of the last direction plane has odd answer parity. In each of the two layouts write the actual input as (e,s) with e in the computed ten-bit support E, s arbitrary in two bits. The corrected target is f(e)+s₁s₂. The [generator](actual.py) builds f using the six-cell restriction and one affine correction. A new correction on original inputs constant on fibres factors through these twelve bits since all raw differences are attained.

Enumerate the 174,251 planes in ten bits, using a<b<a XOR b for their three nonzero elements. Every plane has some complete coset of even f parity. Thus the projection of the last plane to the singleton must be invertible. For a projection to e of rank one the same conclusion holds since every nonzero shift in e occurs and its two points repeat. Rank zero is immediate. So take the last plane to be the graph of L from s to e and choose r=e+Ls. A rank-two L must have only even complete cosets. Each image plane needs only one basis since changing the singleton by any invertible map preserves its quadratic up to affine. The rank-one and rank-zero cases are L=(a,0) for all a.

## 2. Force simultaneous earlier answers

For each r keep the set T(r) of all triples j=(U,V,P) satisfying

    f(r+Ls) = P + UV + s₁V + s₂U

on the actually occupied slots. Encode j by U+2V+4P as an integer. All three fields must be produced by the same earlier gates. Let c be the nonzero three-bit column of the penultimate product. Along its two-dimensional direction plane in r, **all** differences of triples for each given displacement must agree modulo the line spanned by c. Indeed before that product only affine terms can change. Moreover four triples on each coset must sum to c by the same product argument. Both conditions are independent of the chosen plane basis.

For each c and nonzero displacement v intersect all sets T(r)+T(r+v) modulo c over r. If fewer than two displacements remain possible there is no plane. Only c=4 survives this preliminary test on the two layouts, checked at runtime. For each plane of possible directions u,v,u+v, try every pair of slopes a,b modulo c, requiring a+b possible at u+v. On each coset try each j in T(r). Intersect the other three sets with j+a, j+b and j+a+b modulo c respectively. Their XOR sumset must contain j+c. This is necessary even for a choice of triples with no restrictions at all on the first m−2 gates. Every candidate fails on at least one coset.

| Block | Mixed parities | Even only | L representatives | Through displacement test | Plane and slope tests | Survive |
|---|---:|---:|---:|---:|---:|---:|
| Four | 174104 | 147 | 1171 | 275 | 178093 | 0 |
| Link4 | 173468 | 783 | 1807 | 1183 | 186249 | 0 |

No gate constants or elementary product columns were assumed. The [control](peel.cpp) accepts the sum of two independent pair products on sixteen words, then rejects removal of one corner of the earlier product. It also checks the four-position inverse on all sixteen tables. The [Lean identity](Sections.lean) proves the parity invariant with affine corrections. Exhaustion is external.

For N possible e words and a two-bit singleton, at most O(N²) choices of L, O(N²) second planes with constant many slopes, O(N) coset work each and O(N) temporary words (plus streamed results) suffice in the worst case. Bit costs add logarithmic indexing factors. This filters an explicitly computed support and does not provide a polynomial algorithm in the number of sites.
