# The Middle Factor Theorem

**Change the eight-row proof strategy.** Keep the exchange equations, enforce each family's product constraints separately, and certify the Gram matrix of the actual words. A nonzero-trace test on individual words does not by itself justify the two-family orthogonality argument with three families.

[Interactive comparison](order.html) · [Exact checker](test.py) · [Lean](Probe.lean) · [Axioms](Probe.log)

## 1. What the record forced

The 24-hour window ran from 2026-12-17 07:12:38 UTC to 2026-12-18 07:12:38 UTC. I screened the timestamped user and assistant messages in 700 local rollout files, 370 plain and 330 compressed including 30 archived. The raw scan and thread history gave the same 62 active IDs, including 27 recorded child threads. The history view counted 4,516 messages with 704 final answers. The raw view includes additional context and uses different phase labels. Four continuation names and two settings-only updates explain the six visible app IDs absent from the active ID list. The two TSV files give ID, message count, final count and keyword-hit count. The review was a targeted screen with follow-up on relevant results. It did not independently verify every session's proofs or cover unavailable remote hosts.

The [Wave 8 review](codex://threads/01a2826c-253b-7142-96a3-e4da8ab185fe) corrected the old seven-row ceiling checker. My original code counted mandatory edges instead of retaining their full mask and could accept a missing flip on a mandatory edge with a disjoint mandatory partner. The [v7 correction](/Users/will/Developer/obelisk-v7/research/v7/wave8/PROVENANCE.md:23) checks this at generation and during alternative selection. In a local scratch copy the updated bound and completion logs and witness JSON matched v7 byte for byte. The new totals are 139,828 lists, 8,110 closed and 7,130 shared keys and 153,839 completion families. The 256 example survives. The universal ceiling still relies on written arguments. The historical seven-rows directory remains the pre-patch version.

The [small LCS study](codex://threads/01a26807-ce67-7143-9df8-4f5d800c5507) gives distinct finite and infinite restricted-minimum examples in [Free](../../free/README.md) and the [eleven-variable exclusion](../../incidence/README.md). No other screened thread provided an eight-equation resolution. The guarded polynomial family is a different size regime. The proposed eight-row study must still address shortest odd circuits of lengths 5, 6, 7 and 8.

## 2. What it did NOT force

Use the usual Pauli X,Z and normalized Hadamard H. Put

    A = Z ⊗ I       D = I ⊗ Z
    B = H ⊗ X       C = X ⊗ I.

Use three internally commuting families (A,A,D,D), (B,B), (C,C). Each has product I. AC and DB anticommute. AB and BC have no scalar exchange sign. AD and DC commute. Each free 2-by-2 block must be constant by its separate zero row and column margins, giving four signed completions. All other entries are fixed. Aggregate zero margins alone would allow more, but none of the three kernel exclusions below uses a free bit.

For a mask s let F(s) multiply its selected letters in the stated family order. Every mask with nonzero trace is in the radical of every admissible completion. Odd B parity gives zero trace by conjugating by D. With even B parity the surviving word is a sign times a product of A, D, C and has trace zero unless all three parities vanish. Even pairs cancel in the binary matrix as well.

Take the two-dimensional mask space with representatives I, AB, BC, AC, using the first copy of each letter. Neither AB nor BC is radical because of D. AC is excluded by A. Nevertheless

    AB = BC,      tr((AB)* BC) = 4,      tr(AC) = 0.

The Gram matrix divided by four has rank three. This disproves the inference from the single-word trace test and common kernel avoidance to orthogonality of these ordered words. It does not disprove the single-word implication itself, the dimension inequality, or eight-row equality. The example uses repeated factors with three scalar products and no odd pentagram constraint. In particular A, B, C are pairwise noncommuting, whereas three K5 edge classes cannot be pairwise disjoint. No embedding into the required eight-row case is claimed.

Even choosing one global family order can fail in the abstract setting. Tensor three independent copies of the example, cyclically relabel their families so that the special B family occupies each possible middle position once. Combine names of the same color and fix all cross-copy exchanges to zero. The direct sum of mask spaces avoids every completion kernel by the same fixed detectors. The trace test holds for any order by cyclicity and reversal of three Hermitian family products, and by tensor factorization. Whichever family is in the middle, the corresponding copy gives the collision or its adjoint. This is a written corollary.

## 3. Exact minimum repair

On the two labels AB and BC the record is the evaluated operator. Obelisk.recovery_iff_constant_on_fibres excludes a decoder of the label. One supplied bit distinguishing the first and second labels is necessary and sufficient, with the identity decoder on the bit. The native and Lean recovery control uses the common operator compressed to a constant reading. Changing the multiplication order changes this record. In order B,A,C the four images I, BA, BC, AC are orthogonal. The exact check compares both Gram matrices and the 256 single-mask tests. The Lean probe verifies the integer numerator of AB=BC, the square of that numerator operator N=√2 B, both fixed anticommutations, a recovery obstruction and the guarded compiled action. It does not formalize the whole example or the eight-row claim.

## 4. Next foundational reduction

**The Flank Exchange Theorem.** Suppose three families have internally signed exchanges. For two ordered masks s,t, form the outer symmetric differences U and V in families one and three. If every selected middle letter of at least one of the two masks has a known signed exchange with the whole product U or the whole product V, then the absolute Hilbert–Schmidt inner product of the words equals the absolute trace of the ordered word on the symmetric difference.

Indeed cyclicity and within-family cancellation give, up to sign, the trace of M_s* U M_t V, where M denotes the middle product. Move each letter from the mobile middle block through its chosen adjacent flank, around the cyclic boundary if necessary, to the other middle block. Internal exchanges are signed, so equal letters cancel. The three resulting blocks occur in cyclic or reverse order. Reversal preserves absolute trace by taking adjoints, since each within-family product equals its adjoint up to sign. This proves the criterion. It allows different flanks for different letters.

For an actual reduction retain the per-family margin equations whenever the corresponding whole products have known signs. For instance, changing the three edges of a triangle across three families preserves total degree parity but changes both individual opposite-family parities at each vertex. The earlier three-block calculation solved the aggregate system. It does not certify these stronger margins. The next test is to find a sufficiently large set of words with pairwise flank certificates and separate-margin kernel exclusions on the actual K5 geometry. If it fails, inspect the first immobile pairs using the original row products. This still requires a valid three-family reduction from an arbitrary eight-row representation and the corresponding trace implication. The six-, seven- and eight-circuit cases require their own reductions.
