# Core LIX — Sharp separation of relational connectivity, coarse mixing and full-state reversibility

## The joined question
Blueprint 38 shows unique effective next address can follow from geometry, yet indefinite positive changes need not expose hidden distinctions. Master Unification derives a hidden mixing rate under a calibrated visible reset and fixed unitary; Track T obtains passive-grid recovery under its own prescribed operator. Core LVIII gives the exact F09 return defect under a finite binary refinement. Here is a sharp general coarse mixing law for the **same LVIII counting/refinement interface**, with an explicit demonstration that connectivity, irreversible-looking mixing, and true fine-state reversal are different claims.

## 1. Exact attainable geometry of a coarse involution
Partition mM finite fine expressions into m equal coarse blocks, M fine expressions each. The fine act is a permutation involution T. In the stipulated normalized coarse indicator representation, A=PTP has entries n_ij/M with symmetric nonnegative integer n and row sums M. Conversely every such symmetric contingency matrix is attained: in each block allocate n_ij distinct leaves to destination j; for i≠j pair the designated leaves across the two blocks and exchange them, while all diagonal leaves stay fixed. Thus the compressed action class is exactly this integer symmetric stochastic family. There is no hidden choice of a real-valued transition matrix.

The coarse comparison graph has an edge i—j iff n_ij>0 and i≠j. If it is connected, the common invariant real coarse vectors under A are precisely the constants (energy argument below). A full fine act nevertheless satisfies T²=I exactly. Any coarse relaxation comes from applying the projection/read between acts, not from an intrinsic dissipative fine dynamics.

## 2. Exact minimum nonzero connected gap
For every connected such overlap graph with m≥2, M≥2, the gap from the top stochastic eigenvalue to the next largest eigenvalue is

    γ(A)=min_(x⊥1,||x||=1) Σ_(i<j) n_ij(x_i−x_j)²/M
         ≥ 2[1−cos(π/m)]/M.

This bound is sharp. To prove the comparison, sort the coordinates x₁≤…≤x_m. The connected graph crosses each successive cut between the lowest i values and the rest. Each edge spanning a consecutive sequence of gaps contributes at least the sum of the squares of those gaps, since its difference is their sum and all are nonnegative. Integer edge weights are at least one. Summing over edges gives ≥Σ_(i=1)^(m−1)(x_(i+1)−x_i)². The sorted vector retains zero mean and unit norm. The latter expression has minimum 2[1−cos(π/m)] by the path Laplacian spectrum, verified directly from discrete cosine eigenvectors. This is the classical extremal algebraic connectivity of the path, applied with the exact integer overlap and refinement scaling.

Attainment: set n_(i,i+1)=n_(i+1,i)=1 and n_ii=M−deg_path(i), other entries zero. These are admissible integers for M≥2 and the fine involution construction above realizes them. Hence exactly one fine exchange across each neighbouring block realizes the slowest possible connected one-sided relaxation in this declared class.

For m=2^k, M=2^r,

    γ_min = 2[1−cos(π/2^k)]/2^r ~ π² 2^(−2k−r).

The two independent refinement depths therefore enter the exact spectral gap with different exponents. This is an actual count-induced relation between coarse geometry and hidden refinement, not a postulated diffusion coefficient.

## 3. Aperiodicity must be stated, not smuggled in
A symmetric stochastic matrix can have negative eigenvalues, including −1. Connectivity gives the one-sided gap but is not enough to conclude contraction of all deviations under iteration. If an explicitly supplied lazy update B=(I+A)/2 is used, all eigenvalues lie in [0,1] and the exact smallest connected gap becomes [1−cos(π/m)]/M. The same path attains it, and a deviation in its slow eigenmode requires Θ(Mm² log(1/ε)) lazy iterations for fixed relative error ε in the large-m regime. A fixed forward-only projection between fine acts is a different contract; no lazy service is granted by bare charge.

## 4. Trace defect and slowest relaxation are not the same criterion
In a connected overlap graph on m≥3 blocks, **every row is split**. A completely concentrated diagonal row would isolate that vertex; a completely concentrated off-diagonal row forces its counterpart, by symmetry, into an isolated two-block swap. Thus tr(F09 defect) is at least m·2(M−1)/M² by LVIII's sharp row inequality.

For even m≥4 this trace minimum is attained by the path with successive off-diagonal weights alternating M−1 and 1, and endpoint diagonal entries equal to the unused weight. Every row then has exactly the two nonzero integer parts (M−1,1); the fine involution exists by §1. Its gap generally differs from the unit-edge gap minimizer (e.g. M>2, m≥4 when heavy edges strictly improve the path energy of a nonconstant slow mode). Thus smallest total compressed return loss is not synonymous with slowest coarse mixing. Both aggregate defect and connectivity spectrum remain independent quantities even on exactly the same number of fine leaves.

## 5. What this says about the full research program

- Under binary refinement the count geometry itself supplies an exact family of possible dynamical scales before any time units are chosen.
- A reversible fine act, an observed recurrent transition, a connected coarse comparison graph, a projected F09 information loss and convergence to an averaged record are distinct. This makes Blueprint's activation/selection distinction and Master's mixing theorem composable only after matching the actual read/reset contract.
- The result provides a sharp response-scale model for L2/L3 and the passive Track T agenda, but does not establish that their actual Hamiltonian, grid operator or constitutive law equals this overlap family. L3 cannot be identified with one spectral number without supplying its motion/purity/connectivity map.
- No physical activation, random clock, diffusion in Euclidean spacetime, Hilbert space as a primitive, free coherent oracle, or authentic bearer is inferred. The usual normalized indicator representation and, when invoked, lazy averaging are declared.

Prior art: Fiedler, [Algebraic connectivity of graphs (1973)](https://doi.org/10.21136/CMJ.1973.101168). The extremal path gap is standard graph spectral theory. Here it is tied to the exact integer-refined overlap class, its converse realization by fine involutions, and the separate F09 trace/dynamic scales. No global novelty claim is made for the graph result.

Replay: small symmetric integer overlap tables checked for connectivity and trace minima; direct cosine eigenmode residual verifies the path formula across m=2…32. Numerical cosine checks are supplemental to the exact written proof. No new Lean/Rust/device run.

Pinned LVIII `06d6c3e33b621a45798587bf7d6af28387cf79db`; Blueprint issuer 38 `8e8a032859a8496d443a05da6fed3502b0cbddea`; Master hidden mixing `7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6`; passive Track T `fa7e167e82741936ddcc104039fadd455715a080`.
