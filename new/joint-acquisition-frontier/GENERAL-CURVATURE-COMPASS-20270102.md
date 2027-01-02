# General curvature compass: reciprocity dictates the minimum observer count

Restores and extends the actual [December five-velocity compass](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/gamma-growth-01a2913b/physics/Report.md). This is a geometric inverse theorem in arbitrary spacetime dimension under the original calibrated Jacobi/angular measurement contract. It connects the five-velocity result to source-bound observer reciprocity, combinatorial coverings, force via nullspaces and exact acquisition complexity. Lorentzian geometry and calibrated curvature observations remain supplied hypotheses here; this is not a derivation of spacetime from the original comparison alone.

## 1. Kernel after the first n independent timelike velocities

Let R be an algebraic curvature tensor of a real n-dimensional Lorentzian tangent space, n≥4, with the usual pair symmetries and first Bianchi identity. Choose n linearly independent future timelike vectors u_i, not necessarily normalized. At one event measure each Jacobi bilinear form J_u(x,y)=R(u,x,u,y) up to its angular (scalar isotropic) part on u^perp, as in the historical compass. Equivalently assume the corresponding tracefree part is known after calibration.

**Theorem.** The kernel after these n angular observations has dimension exactly 1+2 binom(n,4). One additional volume/scalar-curvature measurement fixes the first dimension; the other modes are precisely the all-distinct-index curvature entries in the chosen velocity basis.

Proof: If all angular reads vanish, J_{u_i} equals a scalar κ_i times the Jacobi form of the unit constant-curvature tensor, on the whole tangent space (both forms kill u_i). Pair reciprocity R(u_i,u_j,u_i,u_j)=R(u_j,u_i,u_j,u_i) forces κ_i=κ_j, since independent timelike vectors have nonzero metric Gram determinant. Subtract their common constant-curvature tensor. Now every J_{u_i}=0, killing every component with a repeated index by curvature symmetries. On four distinct indices i<j<k<l, put A=R_{ij,kl}, C=R_{il,jk}, and R_{ik,jl}=A+C by Bianchi. These two free entries are independent for every four-set; no curvature identity couples different sets. Conversely all such entries give tensors in the angular kernel. Scalar curvature or the volume measurement is nonzero on the constant-curvature direction; if it also sees the residual, solve for that direction after recovering the residual. QED.

For n=4 this is dimension3, exactly the original rank≤17 after four velocities. One additional generic velocity recovers the two distinct-index modes, and one volume read recovers the scalar, exactly the original 19+1 law.

## 2. The often-missed reciprocity bound for additional velocities

For a residual tensor containing only all-distinct-index entries, write an extra velocity v=Σ_i v_i u_i. Its Jacobi matrix J_v in this basis has zero diagonal and J_v v=0. If its angular part vanishes it is fully zero: otherwise a nonzero constant-curvature Jacobi form has a nonzero diagonal evaluation on some independent timelike u_i. Thus additional angular observations are equivalent, as kernel tests on this residual, to the full such Jacobi matrix.

With all coefficients v_i nonzero, the possible zero-diagonal symmetric matrices killing v have dimension c=n(n−3)/2. The n linear row constraints are independent: a dependence α satisfies α_i v_j+α_j v_i=0 for each distinct pair, and division by v_i v_j forces every α_i/v_i=0 for n≥3 over the reals.

But the extra velocity matrices are not independent measurements. Each two satisfy R(v_i,v_j,v_i,v_j)=R(v_j,v_i,v_j,v_i), i.e. J_{v_i}(v_j,v_j)=J_{v_j}(v_i,v_i). Hence for m additional velocities (m≤c+1), the rank on the residual is at most

m c − binom(m,2).

Proof of the generic independence needed for this upper bound: in the c-dimensional space of symmetric matrices killing a fixed generic v with zero diagonal, evaluations at arbitrary w of the quadratic form J(w,w) span its entire dual. Otherwise some nonzero matrix would have zero quadratic form at every w. The same spanning holds over any nonempty open set of positive coefficient vectors, by polynomial identity. Therefore for a generic sequence, the evaluations at the previous i−1 velocities are independent when i−1≤c, imposing i−1 independent requirements on the new matrix after the previous outputs have been specified. The space of joint output tuples then has dimension at most Σ_i(c−i+1). The generic rank of the underlying polynomial measurement matrix is its maximum rank over all velocity choices: a nonzero minor at any exceptional configuration is also nonzero generically. Thus the same upper bound applies universally, even for special coefficients or dependent extra velocity vectors. QED.

This is a strictly stronger count than dividing the number of remaining curvature coefficients by the individual reading rank. Treating observers as independently priced measurements would miss their mutual source/event reciprocity.

For complete angular recovery up to the global scalar it follows necessarily that

m·n(n−3)/2 − m(m−1)/2 ≥ 2 binom(n,4).

At large n the smaller root yields m≥[(1−1/√3)/2] n²+O(n) on top of the n initial directions, in this particular calibration protocol. This coefficient is an inverse-acquisition count, not Ellis's numerical grid speed.

## 3. Sharp finite results in dimensions 4 through 9

Use strictly positive integer coefficients for extra velocities, so the linear combinations of future timelike vectors are future timelike. Construct exact residual linear matrices, one column per A,C on each four-set, and modular Gaussian elimination over prime 1,000,003. Full modular rank certifies full rational and real column rank. The lower bound above and explicit witnesses give exact optimum counts:

| dimension n | residual 2 binom(n,4) | c | minimal additional velocities m | total including initial n | exact witness rank by successive extras |
|---:|---:|---:|---:|---:|---|
|4|2|2|1|5|2|
|5|10|5|3|8|5, 9, 10|
|6|30|9|4|10|9, 17, 24, 30|
|7|70|14|7|14|14, 27, 39, 50, 60, 68, 70|
|8|140|20|9|17|20, 39, 57, 74, 90, 105, 119, 132, 140|
|9|252|27|12|21|27, 53, 78, 102, 125, 147, 168, 188, 207, 225, 242, 252|

All optima concern n independent initial timelike directions followed by the extras, with one scalar trace or volume read to fix constant curvature. They do not claim optimality for arbitrary protocols lacking this initial independent basis requirement. Explicit coefficient vectors:
- n=4: [[7,48,64,59]]
- n=5: [[12,2,32,38,26],[26,3,26,55,14],[46,45,78,71,29]]
- n=6: [[17,53,97,52,75,65],[14,96,66,30,42,49],[37,76,6,63,19,34],[21,21,61,10,37,84]]
- n=7: [[22,7,3,66,27,7,60],[69,15,46,73,53,93,81],[45,21,44,92,95,75,97],[50,11,38,77,42,12,10],[34,28,56,79,28,9,77],[24,89,20,14,24,9,36],[31,80,32,36,67,20,90]]
- n=8: [[27,58,68,80,14,81,9,42],[26,27,69,92,52,86,22,41],[34,53,72,67,36,28,20,89],[64,27,46,68,33,69,51,17],[14,83,15,48,16,29,20,82],[41,47,70,50,43,6,24,16],[91,3,39,19,45,73,46,58],[54,79,96,40,39,52,95,30],[15,38,96,21,47,1,23,30]]
- n=9: [[32,12,36,94,63,23,20,15,37],[43,3,96,11,91,96,96,59,14],[14,24,10,68,91,43,51,47,18],[29,32,48,81,87,97,95,15,72],[40,38,88,43,11,23,74,82,54],[73,16,12,57,63,51,66,58,29],[17,57,74,91,52,10,77,44,96],[39,51,73,92,58,52,31,30,68],[66,20,33,86,79,71,35,82,96],[34,3,66,85,3,79,6,40,79],[30,78,70,75,24,63,17,96,33],[13,15,53,36,40,4,80,92,77]]

The rank increments in the witnesses attain the reciprocity bound until saturation. In n=5, for example, naïve counting predicts two additional velocities; the shared comparison forces a missing tenth direction, and three are both necessary and sufficient. In n=8 it is nine additional, rather than the naïve seven. This gives exact laws beyond the single four-dimensional recovered fixture.

## 4. Pure combinatorial pair-sum compass

Restrict additional velocities to u_i+u_j for edges ij of a graph E on the original n directions. Every four-set {i,j,k,l} has its two unknown residual coordinates A,C. The three complementary matchings on that four-set yield evaluations proportional (up to signs) to A+2C, A−C, −2A−C. Either edge in a matching produces its corresponding equation. Any two distinct matching equations are independent over the reals.

Therefore all residual curvature entries are identified iff every four-set contains selected edges in at least two different matchings. Equivalently, the unselected-edge graph must be C4-free: a four-cycle consists exactly of the four edges outside one matching on the four vertices. If a four-set has chosen edges only within one matching, the other four edges are an unselected cycle; conversely any unselected cycle leaves at most the two complementary matching edges selected. This proves that, in the pair-sum protocol, the exact optimum additional observer count is

binom(n,2) − ex(n,C4),

where ex(n,C4) is the maximum size of a simple n-vertex graph with no four-cycle. One trace still recovers the common scalar. This furnishes constructive graph-based observer selection and exact deficiency witnesses. It also proves that independent coordinate pairs cannot be selected merely by scalar reading rank; their joint omissions have a combinatorial obstruction. The formula is a reduction to a classical extremal graph problem, not a claim that its optimum is efficiently known for every n.

## 5. Actual Obelisk composition and open physics

- December 21 five-velocities is the n=4 instance of the repeated-index kernel law; the extra observer acquisition is constrained by actual reciprocity at each event. It is not replaced by a recent signed-memory theorem.
- Force/minimum repair has an exact continuous linear analogue here: the angular kernel specifies a pair of curvatures indistinguishable on actual observations; each successful new velocity removes an independent null direction, subject to mandatory cross-read identities. The pair-sum graph directly specifies which added reads are sufficient.
- This meshes with the [counted comparison inverse law](COUNTED-GEOMETRY-SATURATION-20270102.md) only on a matched finite/calibrated observation bank. Neither its Hamming geometry nor the signed tight frame implies a Lorentzian spacetime metric. The calibrated Jacobi map, source frames, genuine event identity and absolute scale must still follow from physical primitives or be declared.
- Ellis's recent signature, finite-reach and reader-saturation work must be tested against this actual generalized compass. It is an inverse characterization; it does not force n=4. The special n=4 feature is exact recognition of the last two angular modes by one extra general observer. The pair-reciprocity bound constrains every proposed emergent curvature reading in higher dimensions.
- The geometric measurement count and computation time, memory needed to preserve the readings and cost of actual preparations are separate, as in the native compiler and sharp quantum memory results. A graph optimum is not a P/NP resolution.

All statements here are proved in the specified real algebraic curvature protocol, with exact finite rank certificates through n=9. General sharpness of the reciprocity bound beyond the verified dimensions remains open. No physics experiment, new Lean proof, native enactment or global priority is claimed. Replay: [general-curvature-verify.js](general-curvature-verify.js).
