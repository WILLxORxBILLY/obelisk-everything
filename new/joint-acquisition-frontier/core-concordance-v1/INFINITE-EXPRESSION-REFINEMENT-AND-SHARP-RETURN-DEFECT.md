# Core LVIII — Infinite expression refinement, pure characters, and the exact smallest coarse return defect

## Scope and why it matters

The latest endpoint session (82b8ce4756b6136e0fb9358eedc431564ec853ed) proves minimal expressions can supply their own argument roles without an independent endpoint primitive, but an infinite Boolean expression system can lack atoms. Core LVII reconstructs finite support as primitive idempotents of its response-derived quotient. These are not contradictory. The following gives a precise conditional infinite refinement model, its pure expression states, normalized count law, and the sharp minimum F09 return defect at finite depth. It says what is forced *if* the binary refinement law is admitted; bare otherness does not force an endless binary refinement, physical time, or a particular Euclidean geometry.

## 1. Expressions without finite atoms, but with pure evaluations

Start with one nonzero expression and a nested sequence of finite Boolean subalgebras. At each refinement step every elementary expression splits into exactly two disjoint nonzero children whose sum is the parent. The splitting rule and completeness of these finite partitions are explicit premises. After k steps there are 2^k atoms in the finite algebra. The injective embedding sends each parent to its two-child sum. The union A consists of finite-depth questions, and has no atoms: every nonzero expression contains a finite-depth atom which splits at a later level.

Nevertheless any nonzero multiplicative Boolean evaluation on A determines exactly one selected atom at each level, and these choices must be compatible with parent maps. Conversely any compatible chain of chosen atoms defines a unique evaluation of every finite-depth expression. Thus the set of pure evaluations is the inverse limit of the finite partitions, canonically defined before choosing a binary labeling. Choosing labels for the two children at each vertex identifies it with infinite binary sequences. Finite-depth questions are precisely its cylinder expressions. No finite question separates a chosen path from all other paths.

This is a concrete Stone representation in the regular binary case. A pure infinite evaluation is not an atom of the union expression algebra. Adjoining all singleton evaluations gives a larger powerset algebra; it is not the same as the original countable atomless algebra. That distinction is important for claiming that a finite endpoint expression itself persists to infinite depth. At depth k the exact record has k bits, but an arbitrary pure path need not have a finite complete record.

## 2. Symmetry fixes normalized counting, not a physical measure by fiat

Each finite level has exact uniform counting on its 2^k atoms. Parent projection sends equal counts from two children, so normalized counts agree across levels: an atom at depth k has weight 2^(-k). If a normalized additive nonnegative valuation is invariant under all local child swaps, it must equal these counts, since the tree automorphisms act transitively at each level. Conversely these counts satisfy that invariance and consistency. The resulting cylinder valuation has the unique usual product-measure extension if countable additivity on the generated measurable sets is imposed. This is not a proof that physical probabilities are supplied by bare otherness. Dropping swap invariance permits biased splits; dropping the binary refinement premise permits other sizes. No actual outcome is chosen by the measure.

At finite depth, uniform counting gives k bits of Shannon entropy if that information-theory reading is requested; a fixed compatible pure path still has deterministic answers. These are different preparations/records. The prefix-distance hierarchy is derived from first separating depth, with numerical distance 2^(-depth) an explicit convenient choice rather than a uniquely forced metric scale.

## 3. Sharp exact smallest coarse return defect

At fine depth k+r, let coarse expressions be the m=2^k disjoint blocks of M=2^r leaves each. Consider a permutation of the fine leaves, with the orthonormal leaf representation supplied using uniform counting. A full fine permutation is losslessly reversible, but coarse read/return need not be.

Let P be orthogonal projection onto the normalized coarse indicator vectors. Let T be the permutation operator, and T* its actual inverse. The compressed action A=PTP on the coarse space has exact entries n_ij/M (up to convention of transposed rows), where n_ij counts leaves transported from block j to block i. Both row and column sums of n are M. F09 gives

    D=P−PT*PTP=( (I−P)TP )* ( (I−P)TP ),
    tr(D)=m−Σ_(ij)(n_ij/M)².

The trace vanishes iff every row is concentrated in one column, i.e. the coarse blocks themselves are permuted. This is exactly deterministic reversible coarse expression on the stated read interface. If the permutation does not descend, at least two rows are split: a single split row would contradict column sums and the other concentrated rows. Every split row has integer positive parts summing to M; the largest possible squared sum below M² is (M−1)²+1. Thus for m,M≥2 the exact minimum nonzero trace defect is

    4(M−1)/M².

It is attained by transposing one leaf between two distinct blocks while fixing all other leaves. The compressed 2×2 touched block has diagonal 1−1/M, off-diagonal 1/M, eigenvalues 1 and 1−2/M. Therefore D has exactly one nonzero eigenvalue 4(M−1)/M². An arbitrarily fine hidden exchange can have an arbitrarily small coarse trace defect, but it is strictly positive at every finite depth. The fine permutation is its own inverse and has exact full-state return; resetting inaccessible distinctions yields the F09 loss.

Under the explicit uniform counting distribution, the same smallest split has exact conditional destination entropy (2/m)h₂(1/M). It is the smallest nonzero conditional entropy because at least two rows split, and the most concentrated integer nontrivial row is (M−1,1). This ties the count-derived geometric refinement, entropy and signed projection defect on the same concrete fixture. It does not identify this quantity with physical L3 motion or Hamiltonian energy without a derived measurement contract.

## 4. What the theorem does and does not force

- Binary recursive refinement supplies infinite pure expression evaluations without adding endpoint atoms at every stage. This resolves the precise conditional finite/infinite gap in the endpoint session.
- Current geometry can identify which distinctions are readable, and a fine permutation can reverse exactly while a coarse expression fails to return. Blueprint 38's activation issue is independent: another act need not occur merely because the algebra defines it.
- The critical binary exponential controls the fine block size M=2^r and the smallest nonzero projection defect; even an exact coarse mask does not guarantee exact fine state return. Upper physical storage and quantum source constraints of LII/LIII and quaternionic anchor remain separate.
- The supplied refinement hierarchy is stronger than bare otherness and charge. This is not a derivation of a unique infinite space or universal metric from the original dictionary.

Prior art: M. H. Stone, [The theory of representations for Boolean algebras (1936)](https://doi.org/10.1090/S0002-9947-1936-1501865-8). The inverse-limit argument is elementary in the specified regular hierarchy; the candidate contribution is the exact coupling to the native read/return support and integer-quantized F09 defect, not priority over Stone duality or classical partition algebra.

Exact finite replay enumerates all doubly stochastic integer overlap tables for (m,M)=(2,2),(2,3),(2,4),(3,2),(3,3),(3,4), verifying the integer-scaled minimum and transposition formula. All-size proof above. No new Lean/Rust/hardware execution.

Pinned: endpoint `82b8ce4756b6136e0fb9358eedc431564ec853ed`; LVII `799017a15f53058b8f2121bcc458d583efa07402`; original F09 and Core XV; XLI charged metric; Blueprint 38 `8e8a032859a8496d443a05da6fed3502b0cbddea`.
