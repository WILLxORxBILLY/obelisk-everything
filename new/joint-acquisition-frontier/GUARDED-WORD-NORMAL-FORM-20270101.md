# Constructive polynomial normal form for guarded signed transformations

Companion to [all-size guarded subset kernel](GUARDED-SUBSET-KERNEL-20270101.md). Same total-call contract: complete cross-hit, independent actors, stationary misses, prescribed signed inversion cocycle and p-subset gauge. No fixed quotas, no E event, no actual-history or physical-origin demand. This is a compilation result, not just a rank calculation.

## 1. A compact compositional semantic record

For a finite sequence w of guarded calls, maintain the permutation σ of N tokens and the parity graph k of which pairs of original tokens have swapped directly. Every star transposition sends two known tokens to each other's slots, toggles their unordered edge in k and updates the permutation. From the signed-kernel proof, the signed action is the ordinary transported subset orientation, corrected by internal-edge parity Φ_p(k). Thus two words implement identical signed transformations iff their permutations agree and Φ_p(k⊕k')=0. The difference lies in K (even edge count and even incidence) if the permutations agree: each original token's incidence parity depends only on its initial and final membership in the star slot, and total parity on the permutation. This is the signed analogue of the actual algorithm's fibre collision test. It retains no history of when or which individual swaps occurred beyond these semantics.

The compositional law, when σ maps original labels to current positions and τ is the next block's permutation, is
    (σ,k) then (τ,l) = (τ∘σ, k XOR σ^{-1}(l)).
The inverse permutation relabels edges of the subsequent block by their original tokens. Thus the pair is sufficient for arbitrary two-sided semantic reuse. No explicit transition table over binom(N,p) subset states or the N!·2^r group elements is needed.

## 2. Canonical quotient and a generated representative

Choose a deterministic permutation sorting word U_σ by resolving positions one at a time; a transposition of two ordinary positions is three star transpositions, and a star transposition one. This uses at most 3(N−1) calls. Let k_σ be its parity graph.

For any input word w normalize residual r=k_w XOR k_σ∈K by eliminating its component in ker(Φ_p|K) using a row-echelon basis. That basis is given explicitly by the previous rank theorem:
- p=1 or N−1: the whole K vanishes, so use residual zero.
- N odd: use the all-ones graph if N=1 mod4 and p=0 or1 mod4; otherwise no null vectors.
- N even and p even: no null vectors.
- N even and p odd: graph edge u_i+u_j+c, where c=Σu; allow arbitrary u when N=2 mod4 and p=1 mod4, otherwise require even u and c=0. Generate by unit vectors in the first case, or pair each unit vector with a fixed last unit vector in the second. Common shifts of every u give the same graph.

Eliminating the highest pivot coordinates yields a unique representative r_0 of the coset. Then (σ,r_0) is an exact canonical key. It requires polynomial bits (permutation O(N log N) plus O(N²) edge bits), with equality decided from the key. The previous dimension formula identifies the minimum sign-register bits r; the chosen explicit N²-bit graph may not attain minimum encoding length. This procedure derives the record and the equivalence test, not a guessed optimization criterion.

To *emit a valid word* realizing that canonical key:
1. Regard r_0 as a subset of triangles through one fixed vertex: every edge away from it determines one triangle and the even-incidence condition determines the remaining edges. The number of these triangles is even since r_0 has even edge count.
2. Pair the triangles. A pair sharing an edge is a four-cycle. For two triangles sharing only the fixed vertex, insert the same bridging triangle twice; this decomposes the pair into two four-cycles. At most binom(N−1,2) four-cycles are needed.
3. Every requested four-cycle is made by a conjugate of ABACABAC: map the four template tokens to the required four tokens by at most four arbitrary transpositions (each at most three star calls), run the eight-call identity loop, reverse the mapping. At most 32 calls for each four-cycle. This is a deterministic construction from the desired binary support, not search.
4. Concatenate these identity loops and U_σ. Its swap parity graph is r_0 XOR k_σ, and its orientation transport has σ. The difference from w is a kernel vector, so the new word is semantically interchangeable with w on **every** admitted starting subset and relative sign.

**Theorem.** Every guarded signed word in the declared family has a canonical equivalent word of length at most
    32 binom(N−1,2) + 3(N−1).
For N=3 the signed kernel is trivial; the permutation representative suffices. The construction works for arbitrary input length. Retain the original if it is cheaper; equality does not preserve exact chronology, individual guards as observed during the word, fixed quotas, or occurrence. For a reversible-history requirement this replacement is generally forbidden. The theorem does not claim the shortest possible representative.

The read of an L-call word takes L token swaps and edge toggles. Canonical permutation sorting may use O(N²) straightforward position searches (or O(N) with inverse position map); nullspace basis generation and elimination on O(N) vectors of O(N²) bits costs at most O(N^4) elementary bit operations by simple elimination, and emitting the loops is polynomial. Count this preprocessing/discovery cost rather than attributing it to free execution. The exact semantic state is independent of L. This is an asymptotic length reduction for long words with small N and terminal observable contract; nontrivial compression at other cost models still needs a baseline and proof.

## 3. Exact replay

[Code](guarded-word-normal-form.cjs) regenerates the 3,840 signed transformations of actual N=5,p=2 only as an independent check. On all elements, the key is bijective with the full signed action, and the emitted representative reproduces the full action. Tested 15,361 generation words including repeats, plus 1,320 deterministic generated words of length 100–499 at all p for N=4..9; all canonical and full action checks passed, 1,242 strictly shortened. Maximum emitted length in the full N=5 group was 74, not claimed optimal. [Results](guarded-word-normal-form-replay.json). Executed in V8 with assertion equivalents; no fresh native interpreter or Lean run. Enumeration is only a finite correctness control, not needed by the compiler.

This is an explicit mathematical reduction of a potentially arbitrarily long program to a bounded-length equivalent program, with the cost of discovery included and a clear continuation contract. Connect it to the native `derive` and `reuse` test by generating both original and replacement words and comparing all required observations. Do not apply it to intermediate event observables or the fixed-quota 453-class fragment problem.
