# GrandRead native proof bank and receipt-return theorem

## Exact recovery status

652 distinct exact payloads, 6,753,145 bytes, retrieved from the owner's private archive pinned at `WILLxORxBILLY/obelisk-research-20261220@9eed5b7df6c1671d54a2aa519ee54ca25883cee5`: 649 .obl, two Lean proofs, one original 65-page PDF ("Obelisk · The cost of continuing"). Every SHA-256 and Git SHA-1 matched. The alias expansion accounts for 961 map references (958 .obl, two Lean, one PDF), 309 aliases. Together with the prior GrandRead reader-note recovery and Grand150 native pass, **zero GrandRead and Grand150 declared archive references in this examined map remain unmatched**. This is the map's file-coverage result, not a declaration that all original native transcripts have been recovered.

All 12,600 archive references are in CUMULATIVE-SOURCE-MAP-CROSSWALK.csv. Remaining 3,460 declared path references / 2,942 distinct expected hashes in the wider map are not matched in examined custody. The 121 overnight visual continuity bounds are a distinct queue.

## Independent finite arithmetic and fibre checks

The restricted independently implemented table evaluator `replay_finite.py` checks all **10,146** declared prove/refute assertions across all 649 .obl files. Zero mismatches, zero skipped. It checks finite explicit arrays using XOR, AND, fibre constancy and forced values; nested product reads are flattened as tuples of the same source rows. It is not a replay of the complete native language, the compiler or the Lean kernel.

Combined with the Grand150 pass, 16,237 finite assertions independently matched; 67 Grand150 assertions remain not evaluated because their language operations are outside this restricted checker. Each is flagged in that separate package. No unsupported result has been substituted.

## The specific receipt/return bridge

The exact [Receipt.lean](exact/146dd452830647f521916f251e52e15bf303944458ab4eed61edffd3a07d54e2.lean) describes recipient choice a, original row x, post-operation state post(a,x) and receipt log(a). If a common reversible undo chosen by that receipt returns every initial row to origin(x), operations sharing a receipt must have identical post maps. Necessity uses injectivity of undo; sufficiency assumes each operation has an admissible individual inverse and a chosen representative for each used receipt. The theorem does not infer that such a reversible operation is physically available just because a record identifies it.

The exact [CommonReturn.lean](exact/4534bae8d875efc62a79ab9220984c25bc267d9c86321fc2c7e889d7551b3bc1.lean) states the more general form with an arbitrary set of admissible return words. A public signal L supports a single policy precisely when the intersection of allowable words over each attained fibre of L is nonempty (unused labels need a default word). Under the additional preserve-and-reflect observation law, individual restorability and used alphabet, a common return is equivalent to equality of all observed post-effects within each receipt fibre. Pairwise common returns do not imply one common return for three possibilities: on {a,b,c}, each allowed word excludes the matching label. Any two sets intersect; the triple intersection is empty.

The historical source therefore addresses three separate user concerns raised in the overnight arc:

1. **Identity and retention:** Equal present observed outputs do not establish identical post-state maps. The intended undo contract determines which distinctions are required.
2. **Composition and permission:** Independently admissible return words can fail to share a legal joint choice. This is stronger than simple recoverability of a single answer.
3. **Acquisition and execution cost:** A receipt with enough information to select a return is distinct from the cost of acquiring it, carrying the state, and executing the actual return. This is the same impediment identified in C76 (exact-rate-controlled program versus common-support sample path), Blueprint (answer/readiness/restoration) and Beal (bits, rank and enacted access are separately priced).

The replay_return.py script independently exhausts 4,096 finite common-return truth-table/label assignments and 144 finite reversible-receipt cases, and tests the three-set pairwise/joint counterexample; all agree. No fresh Lean compilation is claimed. PDF metadata reports creation December 20 17:36:49 Central and 65 pages; the PDF bytes are the exact later-version archived artifact, not a regenerated page or original overnight source.

## Files

- exact/: raw .obl, Lean and original PDF payloads, named by SHA-256.
- FETCH-RECEIPTS.json / ALIAS-RECEIPTS.csv: pinned original paths and digest verification.
- FINITE-REPLAY.json: every native assertion's file-level status.
- RETURN-REPLAY.json: finite exact receipt/return comparisons.
- COVERAGE.json / CUMULATIVE-SOURCE-MAP-CROSSWALK.csv: final scope and outstanding paths.
- SHA256SUMS.json: verification of all package members.
