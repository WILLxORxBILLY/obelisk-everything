# Can one detector sign per packet come back forever?

[Issued E](data/FastE.obl) · [Issued U](data/FastU.obl) · [Shared period](data/SharedE.obl) · [All witnesses](data/witness.json) · [Replay](replay.sh) · [Lean components](Lock.lean)

Yes, when the return is a selected position. Even **one parity** of four can prevent forgetting forever. An unmodified repetition of the [Master VIII word](../../reset/SENSOR.md) also fails with just one returned position per packet. Here is a replacement with matching lower bounds.

## 1. Run the question before installing the instrument

Follow [§4.1 and the December language](../../native/README.md). Use otherness to compare a moving grade q against a case x in the full 256-element E or U bank. The target distinguishes zero from every nonzero offset. Regenerate the original roots, positive productions and turn tables. Apply F18, q ↦ q + B(a,q)a, to continue the question from q₀ = 6. Split the resulting comparisons B(qⱼ,x) into packets of four. Return of one position can remove any one hit. The least sufficient local evidence against that erasure is **two hits in the same packet**. Thus issue the six paid `change` products on pairs of comparison columns per packet. Ask the native reader whether the resulting record `covers` the zero question, after every prefix of complete packets. This is a zero-versus-rival test. It need not resolve every pair of rivals.

[route.py](route.py) first runs the inherited Source and Compare specimens. It queries the unmodified period, obtains collisions, exhausts recurrence types using the resulting charge and polar data, then finds two repairs from the returned stocks. Native programs reissue actual productions, turns, comparisons, nonlinear records and covers. Probe verdicts determine the final assertions. Each is run twice in each polarity. [Log](route.log) and [receipts](data/receipts.json).

| Program | Actors in question order, **reverse for physical time** | Nonzero cases still able to hide after complete packets, either chart |
|---|---|---|
| Inherited | 1 4 8 32 16 128 64 | 79, 24, 9, 5, then 5 forever |
| Fast | 1 2 4 32 16 64 128 8 | 79, 24, 9, 4, 2, 1, 0 |
| Shared | 208 172 202 134 7 8 58 | 79, 24, 8, 6, 4, 3, 2, 1, 0 |

Each survivor can have its own hiding pattern. The last fast collision is x = 12 in E, 3 in U. Shared leaves 255 in both. The original period repeats its grade list after 30 questions, hence its packet stream repeats after 15 packets.

## 2. Exact return condition

**Supplied execution.** Take the calibrated [signed lift](../../reference/READER.md), with 256 orthogonal projective Pauli words J on a complex 16-level payload, conjugation sign (−1)^B and arbitrary external reference. A separate actual [Master VIII detector](../../reset/YIELD.md) delivers fresh independent classical signs uⱼ. The controller applies J₆ to the power uⱼ on the payload and issues a fixed period W of positive quarter turns between masks. Additional known Pauli translations selected by the already returned transcript are allowed. Positions queried may depend on previous visible values, with at most r positions per aligned four. Only these positions and values and their deterministic consequences may return. No unqueried sign, timing cue, payload interrogation, hidden dilation or other control copy returns. Controllers and continuation are fixed independently of payload data. Mixing means complete replacement of the payload against a reference, retaining the public record with its actual marginal. A hidden companion with its own interactions is outside this interface.

**Theorem.** Write G for the binary matrix with columns qⱼ in the input frame. For any fixed linear return C u, the half diamond error against replacement is exactly

    1 − 2^(rank(G restricted to ker C) − 8).

The same expression averaged over leaves holds for adaptive coordinate queries, using each leaf's own coordinate projection C. Universal exact mixing against the allowed positional returns occurs iff

    for each x ≠ 0, some packet contains more than r hits B(qⱼ,x).

For infinite deterministic question streams either a finite packet prefix suffices or one admissible return policy preserves an entire binary distinction indefinitely.

**Proof.** Pull W through the masks. Up to known frames and transcript-dependent translation, only G u acts on the payload since projective phases cancel on density operators. A linear transcript leaves a uniform affine fiber, also true at any adaptive leaf since its previous queried values determine its path. Thus the conditional channel uniformly averages over a coset of size 2^R, R the displayed rank. Uniform averaging over all 256 gives complete replacement by nondegeneracy of B. Total variation of the two word distributions bounds half diamond distance from above. One normalized maximally entangled input attains it simultaneously on every leaf by orthogonality of the word images. Classical transcript blocks add their weighted distances.

For coordinates, rank eight means the unreturned columns span. This fails precisely when a nonzero x is orthogonal to them all. The adversary can return exactly its hits iff every packet has at most r. The two inputs (I ± Hₓ)/16, with Hₓ the grade rephased to a Hermitian involution, remain orthogonal given the transcript since all sign changes of that grade are known. There are only 255 rivals, so if all are eventually excluded the maximum exclusion time is finite. This proves necessity, sufficiency and the infinite dichotomy. With arbitrary linear return, failure means the nonzero-mode hit row lies in the row span of C, including the possibility of a zero row. Returning its parity packet by packet always suffices. Thus a bit count alone gives no such guarantee. This is ordinary character orthogonality and linear coset privacy applied to a causal return restriction.

## 3. Sharp period lower bound

Among **all** repeated F18 periods with fixed singular starting probe 6, one positional return costs at least seven whole packets. At seven packets the shortest period has eight turns. If the same period must also give an independent commuting first four questions on the sign source, the least horizon is nine packets, attainable with seven produced turns. Two positional returns prevent mixing for *every* fixed period, regardless of length.

**Proof with finite certificate.** Write F for the inverse-frame action of W. Failure of the first eight iterates to span is permanent by linear dependence and forward closure. Otherwise q₀,…,q₇ form a basis and q₈ has coefficient mask m in this basis, low bit first. The matrix of F is companion. It preserves the nondegenerate alternating B, so is similar to its inverse transpose. Its characteristic polynomial is reciprocal, constant 1. Consequently m has bits (1,a,b,c,d,c,b,a). Every nonzero length-eight hit window occurs for some x by nondegeneracy. Its continuation is

    window ↦ floor(window/2) + 128 parity(window AND m).

Four updates shift one packet. This permutes the 255 nonzero windows. For each start iterate to first return, recording the first packet whose low nibble has at least two ones, or infinity. Take the maximum. Also exhibit a cycle entirely of weight at most two for every m. These are exact finite checks, no cutoff estimate.

There is another necessary test. In the cyclic basis the polar rows have entries c[|i−j|], c[0]=0. Encode c as an eight-bit integer. For i = 0,…,6 require the dot product of row i+1 with m to equal c[7−i]. Since F preserves charge and q₀ has square +I, the quadratic form in this basis has no linear terms. Its value on z is the sum modulo two of c[j−i] zᵢ zⱼ over i < j. Require zero at m and exactly 120 ones, as regenerated from the two native tables. Exhaust all 128 c. This is a necessary filter, with sufficiency for the optima supplied by the issued words.

| m surviving the one-return stream test | first robust packet count | c passing charge test |
|---|---:|---|
| 57 | 4 | none |
| 109 | 9 | 86, 100, 208, 226 |
| 125 | 7 | none |
| 147 | 5 | none |
| 187 | 7 | 18, 78, 92, 132, 150, 202, 216 |
| 215 | 4 | none |

The other ten masks have infinite cost. See [all cycle witnesses](route.log). At m = 187 the polynomial is nonzero at 1. Hence rank(F−I) = 8 and at least eight rank-one transvections are required by subadditivity of displacement rank under products. In the commuting case c[1..3] must vanish, leaving only 208 at m = 109. Then c[4] = 1. Every four-window is independent commuting and the next read anticommutes with its oldest member. It is fair on the projected ray, which proves the hypotheses of the [yield construction](../../reset/YIELD.md) by the same sliding-window argument. At least seven actors are needed since all iterates lie in the span of 6 and the period actors. This proves both minima. The obstruction at two returns is genuinely about repetition. With a programmable grade menu, take the eight independent original orbit grades in sequence, each repeated four times. Even three positional returns then leave a spanning family. Eight packets are necessary at three returns by rank. This alternative pays for changing the grade, beyond a single fixed period.

## 4. Matched accounting and limits

| Construction | Mask bits n | Detector contacts n+8 | Source turns 7(n+7) | Payload turns 4n + (n−1) length(W) |
|---|---:|---:|---:|---:|
| Fast, separate inherited sensor | 28 | 36 | 245 | 328 |
| Shared, same program on two carriers | 36 | 44 | 301 | 389 |

The source returns tracial independently. The initial and final four readings and all control scratch outside the public record must stay out of future contact. Buffering n bits suffices. For each padded mask square the positive quarter of grade 2 then square grade 2 or 4. This implements identity or grade 6 up to scalar. Grade-dependent routing must be isolated even though duration is matched. Counts assume installed charged actors, no optional feedback, no paid return to a specific final frame and serialized execution. Shared uses the actual production register in its issued program. The horizon and period minima are separate, with no assertion of minimum total hardware, gate count or elapsed physical time. For a supplied linear record, Gaussian elimination tests the rank in polynomial time. Positional coverage takes O(2^d n d) binary work by direct enumeration at dimension d with supplied polar rows, and the bounded classification here uses 16 masks, 128 polar candidates each and at most 255 × 255 packet steps per mask. Search samples the produced stock with a fixed seed only for finding a witness. Lower bounds never use sampling.

Run `./replay.sh /path/to/obelisk-lang /path/to/lean` with the historical reader, Python with NumPy and Lean 4.36. [Kernel checks](lean.log) cover every listed two-return cycle, an original one-return cycle, the shortfalls and the two successful window sweeps. They do not formalize charge filtering, physical execution or the diamond proof. All physical claims condition on actual completion and the instrument law. In particular one cannot infer absence of extra returning wires from finite output agreement. A retained inverse key would defeat forgetting.
