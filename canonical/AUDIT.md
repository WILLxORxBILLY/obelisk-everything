# Evidence across the research corpus

[Reviewed claims](registry/THEOREMS.md) · [Evidence summary](registry/audit.json) · [Change history](registry/lineage.json) · [Replay](REPLAY.md) · [Intake](INTAKE.md)

The bulk census cutoff is **2027-01-02 15:17:58 UTC**. The [manifest](registry/manifest.json) fixes the exact instant and all 64 refs. Against the preceding published cut there were 27 advances and three new refs. The previous integration and the archive alias point at the same incoming main commit. The original archive still points at 243185ca. None of the research trees were merged over one another.

## What the evidence covers

Population | At a pinned tip | Only in older trees
---|---:|---:
Distinct Git blobs | 84,651 | 12,804
Regular source blobs in the five formats | 40,585 | 7,784
Lean sources | 8,935 | 375
Lean declaration markers | 157,637 | 56,427
Native sources | 8,152 | 247
Native prove or refute markers | 191,817 | 14,370
Markdown sources | 12,934 | 6,012
Python sources | 10,351 | 1,107
Rust sources | 214 | 43

Each Git blob is counted once per relevant format. The [lineage](registry/lineage.tsv.gz) follows **4,840 commits**, including every parent branch of merges. The 282,795 distinct transitions compare a commit with its first parent or the empty tree at a root. Repeated placements of identical changes collapse. The rows are commit, old mode, new mode, old object, new object, status and format. Use the commit tree to recover contextual names locally. This finds deleted or replaced material even when no tip contains it. The [earlier scan](registry/earlier/census.json) deliberately leaves historical import contexts unresolved instead of resolving them against modern trees.

The last refresh processed 36 new commits on 18 advancing branches. [Core XXXVI–LII](registry/THEOREMS.md#c36) contributes 17 reports and 23 companions after ea546078 through 8b062e51. All 40 Git blobs match the private handoff contents. The two LIII files also match the subsequent handoff. Both ZIPs passed member CRC checks. The [source check](tools/check.py) requires all 40 files plus the next five through [LIV](registry/THEOREMS.md#c54), including the intervening sprint note. Reports retain their pinned upstream context. Executable companions are byte-identical imports.

The [custody supplement](registry/supplement.json) verifies six deposited checksums and 456 members in three ZIPs. [Compact mirror](registry/compact.json) now covers all twelve volumes, 3,054,426,300 bytes and 7,838 ZIP members. All twelve SHA-256 digests match Drive metadata. The two additional large downloads failed through the Drive connector. Byte checks used the matching authorized mirror. The verifier checks CRC, Git headers, payload lengths, both SHA-256 values and Git IDs. All 390 commits, 1,814 trees and 5,580 blobs in the compact object manifests are distinct and reachable from the recorded Git histories. This result concerns those manifests only. Separate multi-part storage was checked by metadata, without reconstructing the complete archive. [Four further packages](registry/further.json) passed checksum and CRC verification on 62 members. Counts can overlap the direct handoffs. The authorized Drive listing returned 6,647 entries including 478 folders. It does not establish complete contents or access to unrecorded sessions. Private listings and archive contents stay outside the public registry.

The [source windows](registry/variants.json) give 705,866 locations across the current source set and [242,855 more in older files](registry/earlier/variants.json). Exact duplicate windows share an identifier. The 11,277 spellings with multiple putative Lean headers warn against merging by name. A section can contain several claims, an example can be commented out and a local variable or namespace can change a seemingly identical theorem. Counts of files, headings, declarations, compiled constants, proofs and mathematical propositions answer different questions. **Individual semantic review is incomplete.** The human-readable register contains 322 reviewed claims and source reports. The compressed tables locate the remaining review work by source, version and line. Other locations have the indicated evidence only. No score or keyword match promotes them to theorems.

## Subsequent changes

The [subsequent readbacks](registry/LANES.md#subsequent-changes) through **2027-01-02 16:10:36 UTC** record advances on 28 of 64 branches with zero tags. The [supplement](registry/advances.json) gives the seven readback times, original bases, intermediate tips, final trees, per-ref commit and path counts, and review scope. Counts overlap across branches. A preservation alias for incoming main brings this observation to 65 heads. The publication follows the source cut. Use the manifest tip for any unchanged ref. [Core LXXII](registry/THEOREMS.md#c72) brings the checked concordance range to 83 added files after ea546078, including all 40 through 8b062e51.

All 244 distinct changed native blobs across the recorded intervals returned judgments. Of 45,574 requests, 24,893 agreed and 20,681 disagreed. All 45,574 reversed satisfaction on joint inversion. One large Transport program exceeded the initial run limit. Its five requests and their opposites passed the verdict comparison under the 90 CPU second budget. That retry compares head, mode, verdict and satisfaction. It does not retain the full internal proof objects.

Of 100 disagreeing banks, 82 have a corresponding agreeing bank with the same normalized source, ordered heads and computed verdicts. For the remaining 18 the [receipts](registry/advance-native.json) give numerical witnesses for 3,076 collisions and 1,740 free fibres. A negative request can be intentional. Keep the requested and computed values separate. The 144 agreeing banks include both positive and negative requests. [U09](registry/THEOREMS.md#u09) and [U10](registry/THEOREMS.md#u10) are separate integration tests.

The supplement adds independent checks on hidden-return rank, graph ports, detector feedback and the price of correcting a signed marker. The [formal replay](REPLAY.md) distinguishes submitted files from corrected imports and ports. The remaining material at each tree stays available by reference. A successful native test of an input supplied by another program does not certify the program that supplied it.

### Results with different assumptions

* [E21](registry/THEOREMS.md#e21) through [E29](registry/THEOREMS.md#e29) preserve the corrections to simultaneous production, the clock interpretation and the return obstruction. An equal-norm skew matrix can maximize the count while trapping every power of the update in the span of identity and one step. The [moment proof](proofs/framework/Weave.lean) supplies the schedule.
* [M22](registry/THEOREMS.md#m22) keeps the revised normalization of I15. Both update the older lower bound of 19 in I09 to a reported 20. The 32-dimensional case is still open. [M25](registry/THEOREMS.md#m25) repairs the coefficient table, without supplying a communication bit. [M21](registry/THEOREMS.md#m21) gives two score-identical allocations with opposite decisions. [M26](registry/THEOREMS.md#m26) is unbuilt.
* [A41](registry/THEOREMS.md#a41) checks the Gram bound. [A42](registry/THEOREMS.md#a42) keeps the Hodge and orbifold assumptions external. [H38](registry/THEOREMS.md#h38) concerns simultaneous link equations. [K15](registry/THEOREMS.md#k15) tests a different common-form condition. Their use of five returns does not identify their models.
* [G11](registry/THEOREMS.md#g11) remains a source report. The GaussianTwist build was blocked by the Gaussian import chain in Mathlib 4.36, including the changed spectral theorem in Gaussian.lean at line 249. The original 4.15 Mathlib environment was unavailable here. The Fold source with native evaluation remains outside the restricted kernel probe. Relay.cert.lean compiled against the pinned dictionary.

## Native outcomes

All **8,399** distinct native sources across the two populations have a recorded outcome under the [pinned interpreter contract](REPLAY.md). The accompanying tools use its data evaluator. None executes embedded source code as a shell command. A failed requested polarity is different from rejection of the model itself.

* Of 8,152 current blobs, 7,774 matched every requested verdict, including 464 with no judgments. Another 301 returned at least one disagreement and 77 gave no complete first-pass receipt. The [whole-file run](registry/banks.json) records 163,398 matching and 22,833 mismatching judgments. Reversing all requests together preserved verdict and evidence and reversed satisfaction on all 186,231.
* For 266 disagreeing files another bank has matching evaluation order, heads and verdicts after normalizing the initial model identifier and clause polarities. These explain 19,410 mismatches as paired comparisons. This does not establish the intention of the author. Fourteen more banks contain only positive force queries. Twenty-one others have no matched bank. Across these last 35 files the [numerical witnesses](registry/witnesses.json) record 3,369 free fibres, 19 forced values in conflict with a request, 33 coverage collisions and two successful decoders where failure was requested. The two decoder rows report the number of attained classes. Re-run the bank to inspect its actual decoder.
* [Earlier native results](registry/earlier/banks.json) add 243 agreeing banks, one disagreeing and three rejections. Both mismatches have opposite witnesses at rows 0 and 2. Twelve more requests run after alpha-renaming the reserved binding model in two sources. One profile-to-port coercion remains invalid. See [the earlier control ledger](registry/earlier/exceptions.json). The first-pass label multiple-models here arose from the token in the diagnostic. These two files actually shadow a keyword.

The new [outer sign experiment](registry/THEOREMS.md#m12) makes three of these collisions concrete. In Probe.obl, rows 43 and 262 have the same adjacent reading but disagree on fairness. Rows 0 and 1 agree on the adjacent and skipped readings but differ on bias. Rows 0 and 2 agree on both readings but differ on constancy. The skipped reading does determine risk and fairness in this restricted bank. Changing the process assumptions can change the answer.

### Accounting for every first-pass exception at the tips

The table assigns one primary route to each of the [77 exceptions](registry/boundaries.json). Counts refer to original requests. Where an adaptation is needed, the test applies to the stated translation.

Route | Files | Requests | Evidence
---|---:|---:|---
Larger resource limit | 15 | 1,264 | Whole programs accepted unchanged on retry
Separate models only | 3 | 65 | Every independent block accepted
Concordance adapters | 9 | 1,537 | [Isolated models and translations](tools/compat.py)
Other archived dialects | 12 | 2,681 | [Typed adapters](tools/dialects.py)
Center basis | 2 | 12 | [Sparse synthesis](tools/sparse.py) and native verification
Controller | 1 | 1 | [Batched native reads](tools/controller.py) and global query
Invalid operations | 34 | 21 | [Exact refusal checks](tools/boundaries.py), no verdict inferred
Unfilled model template | 1 | 5 | Placeholder syntax, no admitted cases

This accounts for all 191,817 markers including 26 without an executable judgment. The retry file also shows 22 accepted isolated blocks with 406 requests. This overlaps the rows above. The original outcome for every source remains available in the primary ledger.

**Why the translations work.** Independent model blocks start with fresh environments. Ordered products use nested binary enact in the written order. A singleton read can be packed as a one-element list. Cancellation on an even partition is the XOR of block parities column by column. Non-parity questions retain the whole domain. The controller uses only pointwise XOR and AND on 8,192 cases. Batch recombination therefore preserves each column by induction. Its final coverage question is global and exhibits the pair (0,28).

The other dialects use explicit case banks for repeated profiles, distinct identifiers for grades and probe readings, alpha-renaming of reserved identifiers and the standard basis for explicit unit ports. Injective binary encoding preserves equality of every categorical observation. When a target equality is tested, use its indicator. A free indicator implies a free original target. A forced positive indicator singles out exactly that target class. On the fixed free examples the indicator actually varies. These checks leave supplied classification and decoding tables supplied. A 2-valued representation of an arbitrary class would require its own proof.

**Why the two center files require a different compiler.** The [archived recursion](../20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs) descends through both branches of all k reads before normalizing the formula. It has 2^k leaves even if there are only 120 rows. [SparseDecoder.lean](proofs/SparseDecoder.lean) proves for arbitrary row lists that an empty subtree computes false, pruning preserves the full Boolean function, and a consistent present row returns its stipulated answer. The proof uses the same XOR and AND multiplexer. It does not assert source-to-binary correctness.

At each depth at most n prefixes contain rows. For each output there are at most nk nonempty internal visits for n rows and k reads. Hash-cons equal subexpressions as named native gates. In the two 224-read banks the four target compilations visited 81,948 and 81,916 nonempty internal prefixes respectively, sharing 867 gates in each bank. We add the missing model header, retain covers and perp, and replace each of the four impractical derive invocations with a native comparison against the externally synthesized formula. A conflicting duplicate input is rejected. This is a bound on the finite admitted table and its shared representation. It says nothing about the size of the table for a succinctly specified input family.

## Formal evidence and historical conflicts

The [Lean probe](registry/kernel.json) gives a disposition to every tip Lean file. Of 8,935 sources, 7,450 need other imports, 324 were set aside by the source and size filter, 16 lack a supported declaration marker and three returned an empty report. In a restricted environment 662 files compiled with 13,823 theorem constants including generated ones. Of these constants 35 have dependencies beyond the three standard axioms. The other 479 failures and one explicit limit include resource exhaustion, incomplete fragments and version issues. For example an unimported namespace or older tactic can fail before a theorem is reached. A process killed inside the sandbox can appear as an ordinary nonzero exit. These failures are not counterexamples. The [separate historical probe](registry/earlier/kernel.json) compiled 59 files with 2,396 theorem constants. Its remaining 316 comprise 135 needing imports, 110 filtered and 71 failed.

The instrumented run prepends import Lean and appends an environment walk in Lean 4.15.0. It collects axiom masks and references to constants in the same file. Version-specific project builds are stronger evidence for those particular sources. A successful compiler invocation does not imply a theorem is independent of all axioms or that its interpretation is justified.

Among 12,808 distinct candidate report files, the [archive scan](registry/evidence.json) recognized 159,366 single-line axiom reports in 3,378 files. There were 41 occurrences of sorryAx across 32 printed names. The [name ledger](registry/prooflogs.json) retains the original report blob and line and lists fresh checks separately. A repaired version cannot retroactively certify an earlier declaration. Equality of names does not imply equality of propositions or proofs.

* The old Deletion blob 694bd93e323557108d8b98c9e05326e68e5f4b59 failed on the push Not tactic in the chosen 4.36 import environment. The [selected version](proofs/recheck.json) locates a failing step on the actual path. Its witness has a stronger conclusion than existence of some two-point conflict.
* Names in the duplication study and Names in the reduction study denote different representations. Only the latter provides an integer-valued four-component Bag for the integral repetition proof. [The corners build](proofs/corners.json) keeps this namespace separate. A file under Guardrails that imports QuantumMemoryCutCoherence cannot supply that module itself. The [extended build](proofs/extended.json) uses the actual implementation and leaves the guard file untouched. The original Sixteen blob 747752d0fe3ac897a9d99edbda5e85105e7f3692 fails to rewrite under an unapplied function in the binary case. [The port](proofs/Sixteen.lean) applies congrArg explicitly at line 22. The statement and recurrence are unchanged.
* The [cyclic enumeration](tools/cyclic.py) checks an individual lift for each projected two-site action. The simultaneous obstruction in Core XXVII involves several actions under common constraints. Existence for each element separately never supplies a common section.

All 32 names with incomplete axiom reports now have a separately checked namesake or port. [I16](registry/THEOREMS.md#i16) verifies the previously missing cyclic splitting statement in Lean 4.36. The original whole Helix tail still fails on blob 938e5e2c72c5bff648f23d4ee17b5c46efa63bd8 at lines 3104, 4387, 4396 and 4737. The selected proof repairs the first three compatibility errors and ends before the fourth. A clean build through the selected theorem printed only propext, Classical.choice and Quot.sound. The [720-element enumeration](tools/cyclic.py) independently checks the finite cases. A namesake cannot certify an arbitrary historical version.

## Reading one entry across versions

Run `python3 -B canonical/tools/variants.py --find 64e9d804:124`. This finds the declaration behind I01, its tip, the selected Kernel build, and the other two spellings of kernel_iff in different files. Compare the headers and surrounding definitions before transferring a claim. Optional `--show` reads the original lines locally and can reveal unreviewed text. For a historical-only source the command lists commits placing that blob. Use the full blob and starting line as a stable locator when a prefix is ambiguous.

## Evidence formats

All compressed tables use UTF-8 tab-separated fields. A name key is the first 32 hexadecimal characters of SHA-256 on the indicated bytes. Object IDs are Git blob IDs. Lookup keys are routing aids. Compare original bytes and dependencies before merging claims.

* [Windows](registry/variants.tsv.gz) store blob, format, first and last line inclusive, marker kind, local spelling key, proposed header key and full window key. The header stops at the first assignment separator. Missing keys are dashes. The next recognized marker ends a window. A proof or section marker takes precedence at the same line. The file itself supplies the surrounding hypotheses.
* [Relative references](registry/links.tsv.gz) store source blob, line, zero-based link position, target blob and shared ref mask. The parser recognizes simple unspaced inline file destinations and strips query and fragment. The 83,470 resolved edges join 6,258 source blobs to 33,133 targets. The 39,243 locations with at least one unresolved context include directories, aliases and syntax outside that parser. No external resource was fetched and no link is proof of implication.
* [Native rows](registry/bank-results.tsv.gz) store blob, outcome, count of aligned reversal controls and JSON tuples of head, requested mode, computed verdict and satisfaction in evaluator order. [Retries](registry/retry.tsv.gz) use zero for a whole program or a one-based model number, then outcome and tuples. [Contrasts](registry/contrasts.tsv.gz) give blob, class, normalized key, agreeing blobs, matches and mismatches. [Witnesses](registry/witnesses.tsv.gz) give blob, zero-based judgment, reason and numerical evidence.
* [Kernel rows](registry/kernel.tsv.gz) give blob, disposition and JSON triples of declaration key, axiom mask and local references. [Archive rows](registry/reports.tsv.gz) give blob, line, name key, axiom mask and axiom-list key. Bits 1,2,4 denote propext, Classical.choice and Quot.sound. Bit 8 in the kernel table means additional dependencies. In the archive table 8 marks sorryAx and 16 marks other dependencies. The report parser excludes multiline and nonmatching formats.

The corpus includes model descriptions, proposals, historical interpretations, missing records and unresolved conjectures. Consult [origins](ORIGINS.md) for custody limits. No tool here verifies every scientific interpretation, grants unavailable imports, authenticates a bearer or establishes a physical implementation.
