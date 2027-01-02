# Core C — Sharp leading width for deterministic verification of a proposed native frame member

This is a new subproblem separation within the actual grouped comparison grammar. It closes the leading coefficient for **verification under a fixed candidate-induced dual filter**, while the full unknown-frame discovery problem still has the coefficient gap from Core XCIX. No claim of a generic procedure for inventing candidates, physical source authentication, or derivation of arbitrary finite fields from the primitives.

## Source concordance

- [Correspondences31 Width](https://github.com/WILLxORxBILLY/obelisk-everything/blob/131f4186a78cb1680b3bcd800b8857c1bbe174e6/new/correspondences/31/Width.md): binary dual frames, exact F18 turn on a probe, positive-hit grouped F8 reads and recurrent visitor contract. Its full acquisition has distinct lower/upper coefficients; that holds unchanged.
- [Core XCIX](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3fcd4afffc39a9cd834fc28e1d56a6e9d93f466b/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIX-GROUPED-WIDTH-COMPILER.md): polynomial inner-hash acquisition improvement to width 2log₂ n + O(1), optimal only for fixed agreement certificates.
- [Claude F10 Blueprint12 ACCESS](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c614edacdb/new/blueprint-contact/ACCESS.md), §§1–3: installed Port and computed Profile are distinct types, static named lines cannot bind a computed address, full scan and restoration are paid. A logical candidate that matches a value is not an automatically addressable installed identity.
- [Claude F09 Hidden Return20 ACTUAL](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e2c9311eec/new/hidden-return/20/ACTUAL.md), E3–E6: complete grade-valued traces, even future recomputation, do not determine source or bypass sign/occurrence. The new verifier tests a relational value, not a material identity.
- Prior mathematics: [Carter–Wegman, Universal classes of hash functions (1979)](https://doi.org/10.1016/0022-0000(79)90044-8); [Naor–Schulman–Srinivasan, Splitters and near-optimal derandomization (1995)](https://authors.library.caltech.edu/records/wq91j-3w168). Polynomial hash collision counting and finite-field projections are established ideas; the claim here is their native dual-filter composition and matching acceptance-path resource bound, not worldwide priority for hashing.

## 1. Contract and result

Let the unknown recurrent visitors be the n paired columns p_i=(v_i,f_i) of a binary dual frame: f_i(v_j)=δ_ij. Fix a proposed nonzero primal profile x. The goal is to decide whether x is one of the v_i. Allowed settings use the **same** dual hit filter f_i(x)=1, then at most w jointly acquired linear bits of that visitor's primal profile. The controller holds each setting until one hit. Misses are discarded and do not count as observations in this accepted-hit contract. The hit indication itself is one additional bit. No output addresses, known arrival deadline or identities are supplied; every visitor recurs. The bits in one response must be obtained from the same returned profile. Field arithmetic may be classical after the read.

For this contract, deterministic exact verification is possible with width log₂ n+O(1) (including hit indication) and polynomial work/settings. Conversely a polynomial worst-case number of accepted settings requires at least log₂ n−log₂ log n−O(1) data bits. This lower bound permits adaptive linear questions within a hit and adaptive settings across hits, but **not** a different filter, use of miss history, nonlinear sensors, or arbitrary retained profiles. It therefore matches the leading coefficient of this verification architecture only.

## 2. Candidate-induced hit is singleton exactly for a genuine candidate

Write x=Σ_{i∈S}v_i in the unknown basis. Its hit set is exactly S because f_i(x)=1 iff i∈S. Nonzero x guarantees a hit eventually. If x is a member, S is a singleton, and all accepted responses are literally that member. If it is not, |S|≥2 and none of the accepted primal profiles equals x.

This is a direct use of the original comparison and turn: take the probe a=(x,0), and z=T_{p_i}a=a+B(p_i,a)p_i. The comparison B(a,z) equals the hit bit f_i(x); on a hit the grade sum z+a equals p_i. F8 reads arbitrary linear bits of its primal half using the specified split chart. The dual filter is derived from the proposed profile, not an oracle identifying one source. All reads must be bound to this one z+a value.

## 3. Explicit low-width, deterministic separating family

Set Q=2^m the least power of two exceeding 4n²; put w=ceil(log₂(4n+1))≤m. Pack any n-bit vector v as coefficients of a polynomial P_v over GF(Q), with degree bound d≤n−1 (zero padding and an injective coefficient representation). Fix a rank-w projection π onto F₂^w. For every a,b∈GF(Q) issue the linear setting
\[
A_{a,b}v=\pi(bP_v(a)).
\]
For any nonzero v, a proportion at most d/Q of evaluation points annihilates P_v. At any other point multiplication by P_v(a) is a bijection, so exactly 2^{-w} of the multipliers b are annihilated by π. The fraction of all settings with A_{a,b}v=0 is therefore at most d/Q+2^{-w}. All arithmetic is exact; the counting uniformity has no role in the actual visitor order.

If x is false, take the at most n distinct nonzero differences v_i+x for i∈S. The union of their collision sets has fraction at most n(d/Q+2^{-w})<1/2. Some setting therefore separates x from **every** possible hit in that frame; indeed more than half the family separates. Hold each setting until a hit, compare its returned value to A_{a,b}x, reject on any mismatch, otherwise accept after all Q² settings. A genuine candidate never mismatches; a false candidate must mismatch at every separating setting regardless of adversarial visit order. The proof needs no ability to recognize the identity of the actor.

Q=O(n²), hence O(n⁴) accepted visits/settings and polynomial finite-field work (each mask can be generated by evaluating unit vectors). If every actor recurs within W visits then O(n⁴W) raw visits suffice. With recurrence alone finite termination is guaranteed but not an elapsed deadline. For a proposed full basis, check every nonzero candidate independently; if all pass and they are n distinct, the entire unordered primal basis is correct and its paired dual follows by matrix inverse. This is deterministic verification in polynomial cost. It is not a polynomial discovery procedure at the smaller width.

## 4. Lower bound for the same candidate-filter contract

Fix nonzero x and consider a genuinely containing basis. Along an all-correct accepted transcript, every returned linear bit is its value on x. Thus the deterministic controller's accepting sequence contains K settings of depth at most w, where each setting reduces on that transcript to a linear map A of rank ≤w. For intra-visitor adaptive questions, the questions on the matching path are fixed; a visitor in the corresponding affine cell follows that path. Misses are discarded as required above.

Now choose a uniformly random ordered basis (v_1,...,v_n) constrained by Σ_i v_i=x. It is a nonempty family; x is not a member for n>1. All its visitors hit the same candidate-induced filter, since every expansion coefficient of x is one. For k<n, x is independent of any k of these columns (when k≤n−1). Given the first k columns for k≤n−2, the next is uniform outside the span of those columns together with x: the subgroup fixing X and the exposed columns acts transitively on that complement, and every such choice can extend to a basis summing to x as long as the prefix plus x stays independent. Translation by x preserves this complement. Thus v_{k+1}+x is uniform there too.

For a map A of rank ≤w its kernel contains at least 2^{n−w} elements. When k≤n−w−2 at most 2^{k+1} of them are excluded by the prefix span. So, conditional on every such prefix, the probability of A(v_{k+1}+x)=0 is at least
\[
(2^{n-w}-2^{k+1})/2^n\ge 2^{-w-1}.
\]
The chance that a given setting has **no** matching visitor is bounded by
\[
(1-2^{-w-1})^{n-w-1}\le \exp(-(n-w-1)/2^{w+1}).
\]
Union bound over the actual accepting-path settings. If K exp(−(n−w−1)/2^{w+1})<1, some false frame admits a matching hit at all K settings. Its visitor can follow this whole finite transcript and then continue recurrently. That would cause acceptance of a false candidate, contradiction.

Hence
\[
K\ge \exp((n-w-1)/2^{w+1}).
\]
If K≤n^c, either w≥n/2 already, or 2^w≥(n/2−1)/(2c log n), i.e. w≥log₂ n−log₂ log n−O_c(1). This is a worst-case accepted-setting lower bound, not a probabilistic physical model. The all-correct accepted sequence is realizable by an actual recurrent genuine stream via arbitrary discarded misses between successful settings. The lower bound does not apply when misses are observed as evidence or the filter changes. It also does not preclude a better general discovery algorithm.

## 5. Independent replay and next opportunity

The replay enumerates 303,594 basis/support cases in binary dimensions 2–4; verifies 450 adversarial false candidate cases on finite fields in dimensions 8,12,16 (all masks in the family, not merely lucky hashes); and checks the conditional kernel bound exactly for n=4..80. Construction uses the F18/F8 identities through explicit written proof, not a fresh native interpreter or Lean execution. No experimental enactment is claimed.

The candidate verifier now separates three distinct discovery tasks:
1. Unrestricted full-frame discovery with grouped width between leading coefficients 1 and 2 (previous XCIX).
2. Verification of a proposed member at optimal leading coefficient 1 in the stated contract (this work). Thus a candidate-generating algorithm may use a list containing false positives: authentic value verification can be done in polynomial time at the narrower width, if the list is polynomial.
3. Material occurrence and typed site binding remain independent. The dual hit identifies one graded frame member if genuine, not an installed Port or the same physical specimen through time. The older F09/F10 countermodels remain valid.

**Next exact target:** a polynomial-size candidate generator at width log₂ n+O(log log n) with at least one genuine new column. Combined with this verifier it would resolve the original leading-constant gap. Do not claim this target solved by the verifier itself.
