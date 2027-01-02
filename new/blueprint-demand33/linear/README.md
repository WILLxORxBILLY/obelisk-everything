# Adaptive parity reaches the packing limit directly on the original pins

[Compiler](proof33.py) · [Exact checks](check.py) · [Results](replay.log) · [Native program](Adaptive.obl) · [Lean kernels](Robust.lean)

Let $K$ be the 231 actually admitted ten-bit keys. The full message consists of the key and $h\ge0$ additional independent bits. A scalar inquiry returns one parity of these **original** pins, optionally complemented. At most one answer can be changed adversarially. No raw pins are visible to the receiver. The source is stable and accessible for the duration of acquisition. A subsequent question may depend on the received bits only in the adaptive contract. The target is exact recovery of the whole input.

**Theorem.** For every $h$ the exact worst-case read counts are

$$
 m_{\rm adaptive}=\min\{m:2^m\ge231\cdot2^h(m+1)\},\qquad
 m_{\rm fixed}=\min\{m:2^m\ge512\cdot2^h(m+1)\}.
$$

| Payload | Original input pins | Adaptive affine | Fixed affine | Fixed unrestricted |
|---|---:|---:|---:|---:|
| Key alone |10|12|13|12|
| Key and request |13|15|17|15|
| Key and four free bits |14|16|18|16–17|
| Key and twenty-one free bits |31|34|36|34–35|

The unrestricted fixed intervals show the sphere lower bound and an upper bound from nonlinear indexing followed by shortened binary Hamming coding. Only the first two entries of that column claim exactness. **No nonlinear pre-encoding is required for the adaptive result.** The first two adaptive rows need masks supported on at most two and three pins respectively. One-pin queries cannot do this. For example, 11 has nine live unit neighbors. Along its truthful path, each differing pin must be asked at least twice, or one of those neighbors can follow that path with one lie. The request adds three further such neighbors. The first row thus has sharp arity two at the optimal adaptive length.

## Fixed lower bound and matching construction

Compute $G=\mathbb F_2^{10}\setminus(K+K)$ by pair collisions. The program independently finds 104 safe increments, none a sum of two safe increments. This property was observed by [reducibility](https://github.com/WILLxORxBILLY/obelisk-everything/blob/91ec46e864a437b9aa4f0e34488dee221bdc8b91/new/discovery-nonlinear/BOUNDARY.md) for the 230 residual classes. We also need and verify it for the 231 distinct keys. Appending $h$ bits replaces $G$ by $G\times\mathbb F_2^h$, still sum-free. The proof works for any finite binary set in $n$ pins with nonempty sum-free safe increments and $n\ge3$.

In a fixed affine map $L$ to $m$ bits, every nonzero increment with image of weight at most two must be safe. Otherwise the two radius-one balls meet. Offsets cancel. The kernel therefore has dimension at most one. If there is a kernel vector $v\ne0$, any nonzero image of weight one or two would give safe increments $v,x,x+v$, impossible. The entire image of dimension $n-1$ has minimum distance three, so packing requires $2^{n-1}(m+1)\le2^m$.

If $L$ is injective, take a full parity check of its image with $m-n$ rows. A syndrome column repeated three times gives three weight-two words on the three pairs. Their preimages form a forbidden triangle. Two zero columns also give one via the two unit vectors and their sum. Consequently $m\le 1+2(2^{m-n}-1)$, exactly the same packing inequality. This proves the converse without assuming protection of any inadmissible message. Quotient along the first safe increment (522), choose $n-1$ free coordinates, and use a systematic shortened binary Hamming code, whose parity check columns are all different and nonzero. This attains equality in the read threshold. The fixed compiler emits actual parity masks. The one-bad-read check tries every possible corruption and exhibits wrong answers for two lies.

## Adaptive lower bound

Pad any strategy to fixed depth $m$. Each input gives $m+1$ different transcripts because the first difference identifies the lie position, or there was no lie. Transcripts for distinct inputs must be disjoint. This is the classical one-lie search bound. Its attainability with the **restricted** question set requires a construction.

## Adaptive algorithm

Set $q=m-h$. First ask each of the $h$ independent payload bits once. Normalize by their reported values. There is either no prior lie or one erroneous location. For a fixed transcript, the discrepancy of any previous scalar reading from its correct value is an affine form in the original message. This remains true for adaptive readings since all earlier question choices are fixed on this path. Therefore any subset of prior lie positions can be addressed by **one** further affine inquiry, XORing the corresponding discrepancies into a key parity. This costs as many terms as the expanded mask needs. It never reads an error indicator.

### Small horizon

The smallest possible $q$ is 12, for $0\le h\le4$. The short compiler maintains sets of keys $A$ consistent with zero lies, $B_0$ with a lie in a later key inquiry, and $B_j$ with the lie at initial payload position $j$. The remaining one-lie weight at depth $d$ is $(d+1)|A|+\sum|B_j|$. For the next parity, partition each set by its predicted answer. Matching parts stay put. The disagreeing part of $A$ joins $B_0$. This is exact since normalized $B_j$ sectors receive the independent mask offsets for their respective payload positions. Child weights sum to the parent. Discard candidates exceeding child capacity, group repeated split sizes and recurse, backtracking on failed continuations. The search is pruned as a construction heuristic. No impossibility inference uses its failures.

The resulting trees are regenerated and independently challenged on all keys, payloads and lie positions for $h=0,3,4$. Use the three-bit protocol with extra known-zero positions for $h=1,2$, skipping their initial inquiries. The transcript search requires no supplied answer table. The scripts record tree sizes, backtracks, signatures, arities and tests. Naive balanced splitting alone failed, so the generator checks the completed continuation on both children.

### Unbounded horizon

Here $q\ge13$. Put $v=\lfloor2^q/231\rfloor-q-1\ge h$. Pad up to $v$ independent positions by known zeros and skip those dummy readings. The fictitious sectors enlarge the obligation. They cannot corrupt the answers to real tests.

Use nine successive key masks in little-endian order
$$17,34,576,193,322,264,68,128,2.$$
These are a nine-bit linear injection on $K$, **not** a table of output values. They were found by trying key parities, keeping a safe kernel direction, minimizing the largest child discrepancy and then its sum of squares, and changing the order of masks six and seven after the original order failed at $q=13$. The certificate checks only the needed properties. Write $S_z$ for the fibre at prefix $z$ of length $i$, and $d_z=|S_{z0}|-|S_{z1}|$. At every level $0\le i<9$ we have $|d_z|\le2$ for all $z$ and some $|d_z|=1$.

At a node with received prefix $y$, the clean candidates are $S_y$. Each potential spent-lie position carries one entire fibre $S_z$. Initially $v$ copies of the root fibre occur. Let $n_z$ count these copies. Choose the next query as the next key mask plus the prior discrepancies for a subset of positions, flipping the split for exactly those positions. Keeping $a_z$ copies unflipped and flipping the others yields child weight difference

$$ (q-i-1)d_y+\sum_z(2a_z-n_z)d_z. $$

Indeed each old copy contributes its signed discrepancy. A new lie contributes the opposite clean child as one extra copy to the other branch. The two child weights sum to the parent, by direct expansion. The program propagates exactly these multiplicities to both children. For $q=13,\ldots,23$ the checker verifies all 511 splits for each maximum $v$, including the terminal inequalities. Merely omitting some initial real positions preserves this policy by padding.

For $q\ge24$ keep all multiplicities near half. First split each count into floor and ceiling halves, orienting odd residues greedily to make the partial sum of copy discrepancies at most two in magnitude. At a fibre of discrepancy $\pm1$, move at most $q+1$ copies to reduce the total imbalance to at most one. This is legal. After $i$ splits every count is at least $v/2^i-2(q+2)$ by the geometric series, because each child gets at least $n_z/2-(q+2)$ copies. Before the last split $i\le8$ and $v\ge256(4q+12)$. The latter follows at 24 and by doubling, or use $2^{q-17}\ge4q+13$ from Lean and $2^q/231>2^{q-8}\ge512(4q+13)$. Thus the correcting fibre always has enough room. The parent weight fits, and parity forces the two balanced integer child weights to fit as well.

After nine mixed probes all fibres are empty or singleton. Let $r=q-9$. If a clean candidate survives, reserve its all-zero suffix and the $r$ possible single flips. Assign the remaining distinct $r$-bit words to the surviving spent positions. If no clean candidate survives, every word is available. The weight bound supplies enough labels. Each suffix bit is again one XOR of prior discrepancies. The clean candidate always answers zero unless a new lie occurs. Spent candidates answer their assigned words exactly. This recovers the key and corrects the initial payload. **Any additional coordinate that the decoder uses is computed from the received transcript.**

## Resources and limits

The new restriction is on scalar acquisition. Controller choice is still externally enacted. Affine queries assume the corresponding masks or complementary alarms can be installed on the same stable source. No use of a tape identity, free arbitrary RAM read, or physical error oracle is made. Each mask can be expanded to at most $h+10$ pins and one constant. The cost of synthesizing a scalar parity from externally observed pins differs from that of acquiring a direct physical parity. A one-bit fault at the parity output is the model. One persistent wrong source pin can corrupt many readings and lies outside it.

For growing $h$, $q=O(\log(h+2))$ and $v=O(h+1)$ by minimality. There are 511 prefix splits, independent of $h$. The compressed plan uses $O(q)$ bits with a fixed key set. Payload and lie-location labels use $O((h+1)q)$ bits, including terminal words. The initial systematic discrepancies need only their individual indices and measured values. Store the nine expanded mixed forms and stream the suffix. With direct arrays this gives $O((h+1)q)$ storage bits and a conservative $O((h+1)q^2)$ elementary bit operations for synthesis and issuing masks, in addition to actual acquisition. The literal Python demonstrator uses uncompressed integer bit masks even for systematic readings, allowing a looser $O((h+1)^2 q)$ bit-operation and $O((h+1)^2)$ storage bound. This result grows the payload on **one fixed bank**. It gives no universal threshold theorem for arbitrary case sets or their discovery. For exact undo retain the received transcript, or enough information to distinguish errors. On the padded adaptive sphere all $m+1$ transcripts per message differ, so retaining the message alone cannot restore the history.

## Execution and verification

Run `python3 -B linear/check.py` for the mathematical replay with Lean 4.36. Run `OBL=/path/to/obelisk-lang python3 -B linear/runnative.py` for the native replay. The runtime API is `compile_reader(keys,h)(ask)`. The callback returns the noisy parity of the input masked by its first argument XOR the second argument. `audit(keys)` verifies the safe-increment witness on a regenerated panel. The shipped standalone check reads the regenerated raw artifact for domain comparison.

The native program unrolls all branches of the optimal short key policy, computes the actual mask from the reached nodes at each step, XORs the lie flag and feeds the result into the next active indicator. It emits all ten corrected key pins using only ordinary formulas. There are 2,695 scalar products and 15,221 XORs including validation, on 474 literal native test lanes. All 3,003 key and error cases are checked by an independent packed Boolean evaluator on the emitted network. The force judgment and its inversion run in the original interpreter. This is a **wired test** of the adaptive policy. Actual access to the stable arithmetic source and physical scheduling remain separate obligations. Lean verifies the split identity, large-size growth estimate, Boolean control identity and numerical thresholds. The all-size argument is written, with exhaustive finite certificates as indicated.

Historical anchors are the one-lie sphere bound and shortened Hamming codes, the earlier [native arithmetic parity note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/24b23023f5055b763a38edb96ee47d721947e4c5/new/joint-acquisition-frontier/NATIVE-ARITHMETIC-PARITY-20270102.md), and [Blueprint 32](../../blueprint-reciprocal32/README.md). The new argument uses the actual collision geometry and the small discrepancy flag on the admitted key set. No general claim of priority is intended.
