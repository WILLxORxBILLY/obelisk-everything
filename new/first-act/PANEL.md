# A candidate direction survives unknown counts

The [order calculation](ORDER.md) produces three degree-four covariants. Restrict X to the five-axis slice W=Σ xᵢGᵢ, Gᵢ the first five local words, pairwise anticommuting symmetric involutions. Only A survives, since distinct leaves in the other patterns must be silent to each other. Its scale below is a convention. No applied coupling matrix appears.

    K = A(W) = Σ_{i<j} xᵢ xⱼ (xᵢ²−xⱼ²) GᵢGⱼ
              = [Σ xᵢ³Gᵢ, W]/2.

Each product on the right is the signed lift of the hot native produce. Put pᵢ=xᵢ² with Σpᵢ=1. W²=I. With the normalized trace norm squared tr(KᵀK)/16, the exact result is

    D = Σ_{i<j} pᵢ pⱼ (pᵢ−pⱼ)² = Σ pᵢ³ − (Σ pᵢ²)².

Thus a skew direction exists exactly when the nonzero squared coordinates are not all equal. The converse for **all equivariant skew functions**, even outside polynomials, follows next.

## Why a flat support kills every intrinsic skew direction

Every word from the other five-axis block commutes with W. Its sign conjugations fix W, hence a covariant skew output must lie in the perpendicular grade subspace to that block. The two four-dimensional grade spans are mutually perpendicular, nondegenerate and complementary, as seen by their five-by-five comparison matrices. The remaining skew space is exactly the ten first-block bivectors GᵢGⱼ. The charged turns by their grades implement signed quarter turns of the axes. Both senses are available as group elements. They generate the 1,920 determinant-positive signed permutations.

A flat support of size k can be moved to the first k equal positive coordinates by this group (if full support use permutation parity to balance the signs). For k=1,…,5 the stabilizer sizes are 192,48,24,24,60. [battery.py](battery.py) exhausts these transformations. For each bivector basis element some stabilizer element takes it to its negative. Hence each coefficient vanishes. Conversely D>0 gives a particular nonzero covariant and [K,W] has squared normalized norm 4D. This is a necessary and sufficient **possibility of a direction**, not an assertion that a nonzero law is in effect.

## From a question to the five coordinates

Use [Core concordance V §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5f3b8696566f9a8240c18cd0c9140dfd8620d2bd/new/joint-acquisition-frontier/core-concordance-v1/CONE-QUATERNION-CORRESPONDENCE.md). Let Y be a yes/no comparison, F=(−1)^Y, m=E(F|R) given an arbitrary record, μ=EF. The squared components of the case function are

    d²=μ²,     U=1−E m²,     V=E m²−μ².

The F09 lift permits p=(d², U cos² α, U sin² α, V cos² β, V sin² β). Both angles are free. It is a normalized representation of a table, not a claim of physical preparation. In the real 16-dimensional representation (I+W)/16 has trace one and rank eight. Its quaternionic purity within the local factor differs from the global rank-one preparations of the previous circuit.

For d≠0 flatness demands d²=1/k for k=1,…,5. For rational occurrence weights d is rational. Therefore only d=1 or 1/2 works. At d=1/2 the other two squared lengths must be 1/4 and 1/2 in either order. At d=0 the possible U are 0, 1/3, 1/2, 2/3, 1. These conditions are sufficient for *some* orientation by equally splitting each occupied plane into one or two nonzero components. This describes exactly when zero is possible. Reweighting can change the answer.

## Sharp uniform ten-case bound

The [native outputs](data/counts.json) give 20,110,100,25 nonzero grades of evaluation weights 2,4,6,8. With equal case multiplicity d² is always 9/25 or 1/25. Regardless of record or either angle,

**D ≥ 144/390625.**

For fixed d²=p the minimum over the remaining four coordinates occurs where all their positive entries are equal. Indeed, on varying two positive unequal entries u,v with fixed sum, D is a strictly concave quadratic in their product with leading coefficient −4. An interior product cannot minimize. If j positive entries remain, evaluate p(1−p)(p−(1−p)/j)² at j=1,…,4. The minima are 144/390625 at p=9/25,j=2 and 24/15625 at p=1/25,j=4. The first is attained with erased R and a 50–50 squared split of U for any weight-two question. The second is attained for a weight-four question by merging two positive and three negative cases into one record fibre, distinguishing the other five, and equally splitting both planes. This gives U=V=12/25. No assertion of an orientation-independent *matrix* follows from a bound on its norm.

## Strip even the equal-count convention

Fix the ten witness positions with **arbitrary strictly positive weights** summing to one. A panel succeeds when at least one of its questions has D>0 for every permitted assignment of records and angles, which may vary per question. The common weighting is unknown. This is a worst-case fixed panel result. It does not price physically acquiring the answers or finding the successful index.

**Four questions are necessary and sufficient for rational weights. Five are necessary and sufficient for unrestricted real weights.** The lower bounds even allow arbitrary binary questions. The upper bounds use original native grades.

### Upper bounds

The original comparison table gives 225 ways to choose four disjoint weight-two supports. The [compiled panel](data/Battery.obl) uses grades 1,27,32,104. Two are original actors and the others are nested native produce expressions of depths three and four. The four supports occupy eight positions, leaving two. Swift Core checks that the four are necessary within that panel to isolate the remainder. This Core result alone would not establish the general lower bound.

For rational weights, at least one of the four positive masses is strictly below 1/4. Its bias lies strictly between 1/2 and 1. Flat support is impossible. For real weights the same four can all fail. Give each pair mass (1−1/√3)/2, splitting the positive remainder over the two vacant positions. Erase the record and split U equally. All four supports become flat triples.

Add the XOR of the four answers, equivalent up to complement to testing the remaining pair. Now there are five positive group masses summing to one. If all five could be flat, each mass would be 1/2 or (1±1/√k)/2 for k=2,…,5. Independence of 1,√2,√3,√5 over the rationals forces every irrational term to be paired with an opposite term of its kind. Such a pair consumes the entire mass. The remaining rational options cost at least 1/4 each, also impossible. Independence follows, for example, by independent sign changes in the multiquadratic field. No strictly positive uniform lower margin exists over unrestricted positive weights as a distribution may approach a point mass.

### Lower bounds with checkable finite certificates

For any three binary questions the set of joint answer patterns is one of 255 nonempty subsets of the binary cube. Duplicate rows can split their pattern weight positively without changing answers. Complementing questions and permuting them does not affect feasibility. [battery.py](battery.py) reduces to 21 cases. The [certificate](data/cube.json) gives positive integer multiplicities, a common binary record and flat squared coordinates for every question in each case, with U split equally and V entirely on one axis. This defeats every three-question panel.

For four questions complement columns so one pattern is 0000. Enumerate all 32,768 subsets containing it. [real.py](real.py) checks a partition of this entire set, with [exact certificates](data/real.json).

* For 31,462 supports containing a full-dimensional simplex, there are 17 simplex types up to complementing and permuting columns. In each, a target marginal vector with entries 1/2 or (1±1/√k)/2 for k=2,3 lies strictly inside. The script inverts the integer vertex matrix over the rationals and bounds every barycentric coordinate strictly above zero by exact integer square-root intervals, including the origin weight by subtraction. Give any extra patterns sufficiently small positive weights and adjust the simplex weights by the affine inverse to preserve the target. With the record erased, orient U on one axis when k=2 and equally on two when k=3. At zero bias use one axis. These orientations can depend on the question.
* The 1,306 remaining supports have 54 types. A direct integer search gives a common binary record and rational weights just as for three questions. All powers are checked with exact fractions.

This is a fixed low-dimensional enumeration, exponential in the number of possible answer patterns in general. No efficient large-panel search claim follows. The real lower bound uses the independent angle freedom stated above. Tying all angle conventions together changes the optimization problem.

## What survives a weight floor?

If each of the five group masses is at least m>0, at least one question obeys D ≥ (3m/5)(2/1250)⁴. This bound is deliberately conservative. [margin.py](margin.py) encloses the nine interior possible flat masses by integer square-root bounds. Every one of the 1,287 unordered sums of five of these values differs from 1 by more than 1/250. Therefore some actual group mass w is at distance greater than δ=1/1250 from **every** interior root. For this group p=(1−2w)²≥(2δ)² and 1−p=4w(1−w)≥3m since m≤1/5 and both w and 1−w are at least m. For k=2,…,5, |p−1/k|≥2δ/√5 by factoring the difference of squares. Apply the fixed-p minimum above. The result concerns algebraic signal size, not hardware calibration or statistical confidence.
