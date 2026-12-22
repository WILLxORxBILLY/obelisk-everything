# When does one edge generate a third active distinction?

[Interactive cube](atlas.html) · [Lean proof](Balance.lean) · [Finite checks](check.py) · [Results](check.log)

**Bare otherness cannot force it.** On two marks take ordinary inequality. Even giving ourselves every operation compatible with the shared-probe rule on this two-element universe never produces a third profile. The rule for each operation must commute with reversing every bit, since changing probes complements the entire input column and the output. Conversely every such rule works on those two marks. This is a closed counterexample with reversible interactions of arbitrary finite arity.

Here is an exact alternative in terms of which changes of responses the system can carry out. It requires no preselected third mark, no XOR operation and no cancellation rule.

## The Odd Motion Theorem

Keep the [previous comparison setting](../xor-from-otherness/README.md). B is a symmetric yes/no comparison with silent diagonal and B(a,b)=1. Each allowed operation has one uniform response rule on every common probe. Expressions allow substitution and repeated inputs. A bank of n expressions in n variables gives a map F on n-bit response strings, one output per expression. This is a mathematical tuple of tests. Lossless means F permutes the strings. No physical copying mechanism follows from this definition.

These conditions are equivalent for the entire collection of expressions.

1. Starting at a,b one can generate a third active profile, distinct by answers to probes in that same collection.
2. Some lossless bank changes an odd number of response strings.
3. Some lossless bank sends a pair of opposite strings to two strings that are not opposite.
4. Some lossless **two-output** bank genuinely combines the inputs, meaning an output depends on both input bits.

When these conditions hold, two outputs already suffice. The smallest possible odd number moved is three. An odd count for an individual bank is sufficient, not necessary.

**Proof from movement to growth.** If F commutes with bitwise complement, every moved string has its complement moved as well. Hence odd motion implies a broken opposite pair. In a broken pair some output bit agrees, either 00 or 11. Each output bit of a permutation is balanced on the whole cube. Among the complementary input pairs the number of 00 outputs in that position therefore equals the number of 11 outputs. Thus 11 occurs.

Realize a string x by putting b at its ones and a elsewhere. Probing this tuple with a gives x, and probing it with b gives its complement. The output at the 11 position is a mark comparing positively to both a and b. It differs from both because self-comparisons are negative. No comparison outside that edge was required. The counting argument itself uses no comparison algebra.

**Converse.** The previous Third Profile Theorem derives a term t with XOR response from the third active profile. Briefly, its two responses can be made 11. If a new active 00 occurs, substituting it in every variable of its witnessing probe makes 11. A term giving 11 accepts 01 and 10. It rejects 11 by self-comparison. Accepting 00 would make its diagonal a complement, contradicting the ability of the term to answer yes against both a mark and its complement. So t computes XOR. Now take the two outputs y and t(x,y). The resulting permutation fixes 00 and cycles 01 → 11 → 10 → 01. This proves both the odd and the mixing witnesses. Conversely a lossless two-output bank preserving opposites cannot mix. Each balanced output selects one element of each opposite pair as positive, leaving only the two projections and their complements. This last direction needs no prior classification.

**What the test measures.** For arbitrary n a non-opposition-preserving permutation in this model is linear by the previous Universal Parity Theorem. Its fixed points form a binary subspace. If its moved count is odd it has exactly one fixed string, zero. For n=3 a linear shear can move four strings and still force growth. The equivalence is about existence among all buildable banks.

## The Exchange Theorem

Suppose a lossless bank has even one output invariant under a permutation of input positions whose cycles all have even length. Then a third active profile is forced. Alternate zeros and ones around each cycle. The permutation carries this string to its complement. The selected output has equal answers on them and balance supplies 11. This includes an output insensitive to the exchange of two equal-sized groups of inputs.

For two inputs there is no need to assume exchange symmetry. Any genuine mixing in a lossless bank forces it for the mixing output. The only balanced two-input rules depending on both positions are XOR and its complement. The latter contradicts diagonal silence and uniform substitution, as in the converse proof. This is a way to force the result from an observable interaction instead of postulating an output value.

For larger banks even nonlinear reversible mixing can stay within the original two marks. For example, interchange 000 with 001 and 111 with 110 and fix all other strings. This permutation commutes with complement and its third output depends on all three bits.

## The Loss Threshold Theorem

A single output can be studied even in a lossy bank. Group the 2^n inputs into pairs x and complement x. In a fixed coordinate count A pairs answering 00 and C pairs answering 11. Let L be the number of distinct output strings missing from the image. Then

    |A − C| ≤ L.

Indeed the total number of ones in that coordinate is 2^(n−1)+C−A. Relative to a permutation the actual output multiset has lost L distinct strings and gained L repeated copies. Each replacement changes the count by at most one. Thus A>L already forces a third active profile. Full reversibility is stronger than necessary. For a single coordinate with at least half positive responses, a single 00 pair suffices.

The bound is sharp. For any 0 ≤ L ≤ 2^(n−1), choose L strings with a one in the last bit and clear just that bit on those strings. Exactly L strings disappear, A=L and C=0 in that position. Every output one requires a one at the same input position, so every coordinate rule has intersecting winning sets. The three-mark model with one edge and an isolated mark realizes the bank without a third **active** profile. In particular 00,01,10,11 mapping to 00,01,10,10 moves just one input. Dropping losslessness invalidates the odd-motion implication.

## The Reversible Classification Theorem

Across all models with one positive pair, the possible lossless banks on n response bits are exactly the union of two groups.

* All permutations preserving opposite pairs. The two-mark inequality model realizes them.
* All invertible binary linear maps. The four-profile comparison plane realizes them by taking the indicated sums.

The proof above forces linearity on the complement-breaking branch. On the first branch there are m! permutations of m=2^(n−1) opposite pairs and 2^m independent exchanges within them. Invertible binary maps number G=∏_{j=0}^{n−1}(2^n−2^j) by choosing independent columns. Their intersection fixes the all-ones vector, hence has size G/(2^n−1) by transitivity on nonzero vectors. These counts concern possible maps across models, not a claim that any one model has all of them.

| Ports | Permutations tested | Admitted | Directly break opposition | Odd motion |
|---|---:|---:|---:|---:|
| 1 | 2 | 2 | 0 | 0 |
| 2 | 24 | 12 | 4 | 2 |
| 3 | 40,320 | 528 | 144 | 48 |

## Verification and assumptions

Run `lean Balance.lean` and `python3 check.py` here. Lean verifies the count identity, the consequence of one gap with enough positive answers, preservation of the total under a response permutation, and the odd-motion implication to a pair with two positive answers. The list in the latter theorem consists of one representative per opposite pair followed by all their complements. The previous [Lean proof](../xor-from-otherness/Edge.lean) covers the passage from 11 to XOR and additivity. Other arguments here are handwritten. The checker applies the preceding three-family classification independently of the new counts and tests every permutation through three bits and the loss bound for every two-bit map.

A reversible map on marks with uniform response rules induces a lossless response map. Fix the probe a. Every output string can be prepared from a,b and hence has a preimage by surjectivity on mark tuples. Surjectivity on the finite cube implies bijectivity. Conversely losslessness here only asserts preservation of the tested responses. The comparison axioms alone do not assert that any particular bank exists. No claim of publication priority is made.
