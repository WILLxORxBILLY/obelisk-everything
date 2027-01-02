# Core LXVIII — unknown charge sector: sharp fixed/adaptive nonlinear acquisition

Core LXVI proved each actual charge sector separately saturates at question degree 6. This does not mean that an unidentified charge sector saturates at 6. We now solve an exact finite acquisition problem arising from that difference.

## Model
Use either original eight-bit E/U chart with split quadratic charge q and nonzero grade sectors S0 (135) and S1 (120). An unknown subset Y lies wholly in one sector, but the sector is not announced. Its size is at most M, with the empty set identified across both sectors. Readings are parity sums L_Y(f)=Σ_{x∈Y}f(x) over F₂. Initially all zero-preserving Boolean polynomials of degree≤6 are available. A supplemental reading may be any zero-preserving Boolean polynomial, and a fixed panel has to be chosen before seeing initial answers. Adaptive means one can choose the supplemental question from the initial record. This concerns exact information acquisition, not time or gate cost.

## Exact collision accounting
Within each sector there are no collisions (LXVI). Across sectors, any collision pair Y0,Y1 must have disjoint supports, and their union is precisely the nonzero support of an affine word w(x)=c+B(a,x), (a,c)∈V⊕F₂, not both zero. Indeed extend the annihilating vector to zero with the parity of its entries; degree≤6 paired with degree≤1 sums to ≤7, and dimensions give the exact punctured dual (LXVI). Conversely every such affine word yields this collision, since both sector intersections give the same moments. No nonzero affine word lies entirely in one sector, again LXVI. Different affine words correspond to different collision pairs; each fibre has at most two candidates.

For a≠0 the support on all grades has 128 points, minus c at the omitted zero. Split charge has Σ_x(-1)^q(x)=16. Completing the quadratic square gives Σ_x(-1)^{q(x)+B(a,x)}=(-1)^q(a)·16. On B(a,x)=1+c this gives a signed count 8(1−(-1)^{q(a)+c}). Hence
|Y1|=64−4(1−(-1)^{q(a)+c}),
|Y0|=128−c−|Y1|.
With a=0,c=1 it gives the full sectors, 135 and 120.

| Minimum cap M supporting this collision | Number of pairs entering |
|---:|---:|
|64|255|
|71|135|
|72|120|
|135|1|

The first class is c=q(a), a≠0. The second is c=1,q(a)=0,a≠0. The third is c=0,q(a)=1. The last is the constant affine word.

## Exact number of supplemental queries
| Cap M | Ambiguous fibres after degree 6 | Minimum fixed extra readings | Minimum adaptive extra readings |
|---:|---:|---:|---:|
|0–63|0|0|0|
|64–70|255|7|1|
|71|390|7|1|
|72–134|510|8|1|
|≥135|511|9|1|

Proof of fixed lower bounds and attainment: any fixed additional parity panel induces a linear map on the nine-dimensional affine ambiguity space. Its kernel K must avoid all admitted nonzero collision words. For cap 64–70, K must have q(a)+c=1 on every nonzero element, since q(a)+c=0 is exactly the first collision class. Such K has dimension at most two: if three independent vectors were present their pairwise polar values would all be one, which contradicts the value on the first vector paired with the sum of the other two. A two-dimensional K attaining this consists of the two original positive charged axes with c=0 and their sum (all three charged). This same kernel avoids the extra 135 words at cap 71. For cap 72–134 every nonconstant affine word is admitted; K can be exactly the constant line, so dim K≤1. For cap≥135 all nonzero words are admitted, forcing K=0. Every linear functional on the ambiguity space can be implemented by the XOR of the n+1 monomials of degree 7 (omit exactly one coordinate) and degree 8 (all coordinates), since those monomials read the eight coefficients of the linear part and its sum plus c. Thus the codimension bounds are attained.

Adaptive upper bound: decode at most one candidate from each charge sector using the initial readings, and check the size constraints. If two remain, their affine difference is known. Choose a degree-seven monomial omitting a coordinate with nonzero coefficient of the difference. If the difference is the constant 1, instead read the degree-eight full monomial. This distinguishes the two with one extra reading, which is necessary whenever a collision exists.

## Maximum degree tradeoff
If fixed extra queries must have degree≤7, their kernel contains the constant line. For caps 64–71, any other vector in that kernel would bring both (a,c) and (a,c+1), exactly one of which is in the first forbidden graph c=q(a). Hence eight, not seven, fixed degree-seven questions are necessary and sufficient. For caps 72–134 eight are likewise necessary and sufficient. At cap≥135 degree≤7 is impossible even with adaptivity, because the two full charge sectors have constant difference. Adaptive supplemental degree≤7 suffices for every M<135. Thus trading one extra polynomial degree for one fewer fixed reading is real, and the constant collision reaches the unrestricted binary exponential boundary.

Original grade labels and charge are still hypotheses; no probability, Hilbert space, real geometry or privileged physical clock is required. The actual .obl collision-and-repair method is the mathematical acquisition model here, but the attached JS replay is not the native runtime. A compiler to native paid changes must be costed separately. The proof uses standard binary Reed–Muller duality and quadratic Gauss counts; the exact cap table for the native sectors and the fixed/adaptive separation are candidate applications, not established priority claims. 

Replay core68-unknown-charge.js enumerates all 511 nonzero affine ambiguities in each chart, their cap distribution, and safe kernel witnesses with no admissible three-dimensional kernel at the relevant thresholds. It checks the degree-seven adaptive separators on every nonconstant ambiguity admitted at each tested cap. Dependency: Core LXVI 442f588e39bcf4bfef211abb0d035e0b93681996; Core LXVII 74a795ef5631948b7e77000faf22eba462e7ea7c.
