# Grand150 native .obl corpus recovery

All previously unmatched Grand150 .obl payloads in the pinned source map have now been recovered. 445 distinct files (2,081,874 bytes) directly fetched at `WILLxORxBILLY/obelisk-research-20261220@9eed5b7df6c1671d54a2aa519ee54ca25883cee5`, every SHA-256 and Git blob SHA-1 confirmed. 531 references matched across the cumulative map, of which 86 are content aliases. Combined with the previous Markdown note pass, **zero Grand150 path references in the examined source map remain unmatched**. That scope is not a guarantee that all original worktree files or native Codex turns are present.

The files include 162 trace programs, 99 cases, 62 return programs, 62 compiled continuations, 59 grouping programs and Encounter.obl. Raw source is preserved individually by SHA-256 under `exact/`. The full source map is up to date: remaining declared paths across the wider archive are 4,421, representing 3,594 distinct expected digests.

## Independent finite-check replay

A restricted, independently implemented evaluator, `replay_finite.py`, parses only the preserved array expressions: binary XOR `other`, Boolean AND `change`, fibre-constancy `covers`, and the nonempty attained-fibre assertion `force` (including the nonconstant/free case). It does not execute arbitrary source text or claim to be the Obelisk compiler. It checks the mathematical assertions on the finite recorded arrays.

- 6,158 prove/refute obligations in 445 exact payloads.
- **6,091 matched the declared outcome**, zero mismatches.
- 67 explicitly skipped: 28 and 37 in two models with port/turn/comparison semantics outside the evaluator, and two `build` assertions in a model with synthesis-budget semantics. Detailed line numbers and skip reasons are in FINITE-REPLAY.json.
- 442 files had every assertion checked within this fragment. Three are partial. No fresh Lean kernel replay or native runtime test claimed.

## Why this matters to the overnight argument

The native programs establish finite model checks at the boundary between record possession and execution, not just a collection of prose summaries.

- [Encounter.obl](exact/6cb46b07e288ae0cdbf3d9112f9a4732d31a4ddb7c46044b60d5e68bf8d968a2.obl) explicitly distinguishes previous/present comparison, authorization, and invocation; the current gap alone does not recover the rise. Adding prior comparison repairs it. A received result does not necessarily reveal either authorization or the original rise. This is precisely the distinction between representable answer and enacted contact.
- [Repeated observation return](exact/465934d5b7fce250e1383d706c923ab1fd8b4010f6788087e8dcafac1947f664.obl) preserves the same evidence value even when the occurrence count changes. Compatibility and repeated occurrence do not recover each other, but their pair recovers the joint contrast. This is the finite antecedent to the blueprint's occurrence/history requirement even when support is unchanged.
- [Compiled continuation specimen](exact/0bb657be58a3b7aded413633d4022f322bca408d3e2c69bd7dfbab282f7c75ea.obl) uses only finite read vectors, XOR, paid change, and mismatch checks to reconstruct state and multiple reader outputs. It proves the exact supplied fixture, not a universal cost bound.
- [Exact grouping](exact/d2c9ef36e95a0a03b8829848b9bf87850f752f98d6089bc645df843b4e695ec3.obl) distinguishes same response partitions from similar vector values (mutual coverage for duplicate q2/q3, others not mutually covering). The future-equivalence argument then asks which distinctions remain necessary under the allowed next operations.
- [Portfolio trace](exact/31fa501f8456feeee0069f3ab7bcc4fb4a7fdf07ae60569792958befc3c8559b.obl) indexes source addresses spanning the original and inherited prefix, including locators later resolved in the GrandRead history. The trace model is a finite encoding of source positions, not the original transcript bytes. Do not conflate a successful trace test with message completeness.

These checks connect the same load-bearing fibre criterion found in C76: exact recovery of a target requires the retained record to separate every target distinction. The separate native operation and occurrence constraints motivate the later Fork and Beal cost correction, but do not establish an autonomous architecture from the finite model alone.

## Scope, indices, next step

FETCH-RECEIPTS.json records pinned source provenance, ALIAS-RECEIPTS.csv maps each path to byte-identical source, CUMULATIVE-SOURCE-MAP-CROSSWALK.csv updates all 12,600 references, and COVERAGE.json quantifies remaining work. SHA256SUMS.json seals all included files. Remaining GrandRead .obl and later editions are separate targets. The 121 original overnight visual boundaries remain unchanged.
