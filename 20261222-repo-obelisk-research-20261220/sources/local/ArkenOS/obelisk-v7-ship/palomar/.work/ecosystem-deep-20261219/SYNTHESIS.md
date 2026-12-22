# Obelisk across agents — recovery, observability and alpha

Snapshot around 18:15 CST, December 19. This is a continuation of the [earlier whiteboard](../whiteboard-20261219/WHITEBOARD.md). Work remained active during the pass.

## One exact question

Let X be admissible preparations, r a record, and q the outcome a later task requires. A decoder exists iff q is constant on every fibre of r. For finite nonempty X, the fewest unrestricted auxiliary labels needed alongside r is the maximum, over attained records z, of the number of distinct q-values among preparations with r(x)=z. Distinct target values in a fibre require distinct labels. Assign them labels within each fibre, reusing the same labels in other fibres. The minimum fixed-width bit count is the ceiling of its base-two logarithm.

The target is essential. If four states share one reading, identity requires four labels. Their parity requires two. A claim that the minimum repair equals the largest raw fibre assumes the target distinguishes all states in each fibre.

When q is the whole family of answers under permitted future action words, this becomes predictive memory. A finite reversible machine adds the cancellation condition proved in [UseSynthesis](../synthesis-of-uses/Synthesis.lean), with one encoder, one permutation per action and one readout.

For a linear observation L on an n-dimensional binary space, the number of possible records is 2^rank(L) and each attained fibre has 2^(n-rank(L)) states. For L(x)=B(x,-), its kernel is the radical. The quotient index measures rank. The blind-space dimension measures nullity. They are related by rank–nullity. On a two-dimensional nondegenerate alternating form, the index is four while the radical has only zero. Identifying the log-index with the blind-space dimension fails here.

For a linear dynamical system, the differences invisible to all future outputs are the intersection of ker(CA^j) over j ≥ 0, the largest A-invariant subspace inside ker C. This is the same recovery question with the target enlarged from Cx to the entire sequence of future observations. A binary radical and a continuous PBH obstruction become the same type of object only after the state spaces, transformations and observation maps are specified.

## Recent sessions and their contributions

**Gemini and Antigravity.** A parallel reader screened user- and assistant-like payloads in 93 recently modified Gemini conversation databases. Ninety-two contained “Obelisk” or “otherness”. These are keyword hits from immutable SQLite snapshots, which can omit uncheckpointed WAL. They are not 93 end-to-end readings. The reader traced recent assistant payloads in 12 conversations to artifacts.

The [Lane 2 theorem](/Users/will/Developer/obelisk-v6-wt/lane2-chromatic-cuts-and-universal-selfcal/lean/ChromaticCutBlindness.lean) says that a fixed t-cut menu recovers every subgraph supported in a known finite graph G exactly when the cut side words properly color G. The related adaptive result uses a single unseen edge on the empty-graph transcript. The earlier arbitrary-graph bound is the complete-graph case. I read the theorem signature and proof. The [saved Lean log](/Users/will/Developer/obelisk-v6-wt/lane2-chromatic-cuts-and-universal-selfcal/lean/verify_lean.log) includes the named declarations and their axiom reports. I did not repeat that replay.

I independently enumerated every graph on five vertices and every fixed menu of zero, one, or two binary cuts. That checked 1,024, 32,768, and 1,048,576 graph/menu combinations. In each, an edge was invisible exactly when its endpoints had the same side word, and toggling such an edge produced an explicit collision. The finite check also demonstrates the four-state parity and binary radical examples. [Code](verify.py) · [Output](verify.log)

[Lane 3](/Users/will/Developer/obelisk-v6-wt/lane3-dynamic-ports-noisy-synthesis-and-approval/README.md) reports a seven-read binary symmetric channel minimax task in which a coordinate-only policy attains its stated bound, so the tested XOR question gives no improvement. This is a model-specific negative control. Its Lean proof was not replayed in this pass.

**Letta.** A reader fully read [one 12-record child transcript](/Users/will/.letta/transcripts/agent-9a270238-d8aa-4514-93e1-ee47dec5815e/conv-252740af-4e7c-436a-9ee3-7b2c810728bb/transcript.jsonl) and screened all 756 record boundaries of the [756-record parent](/Users/will/.letta/transcripts/agent-9a270238-d8aa-4514-93e1-ee47dec5815e/conv-bcf6ac90-71aa-448c-9f77-495197cc4c5a/transcript.jsonl), reading selected recent user and assistant outcomes and tool results rather than every byte. Four recently modified transcript files mention Obelisk. The remaining histories have not been fully examined.

The child points to a [nonsplit three-mode consolidation](/Users/will/Developer/obelisk-v6-wt/lowrank-three-reduction/hidden-sixth-branch-consolidation/report.md). It excludes four reservoir-root sign cases under the specified rank, hidden-sixth, positive-coupling and two-dimensional cyclic-span hypotheses. Split fields, absence of the sixth direction, one-dimensional span and other ranks remain. The result does not settle C_Q(3)=C_occ.

A later [constant-one study](/Users/will/Developer/obelisk-v6-wt/fourth-moment-all-n/constant-one/README.md) states an all-dimensional even 2→3 inequality and derives C_Q ≤ 3/2 in its convention. Its [written cubic proof](/Users/will/Developer/obelisk-v6-wt/fourth-moment-all-n/constant-one/cubic.md) gives its hypotheses and separates numerical checks. Sharp constant one remains open in that source. This pass inspected the statement and proof outline without independently verifying the full argument.

The [11- and 12-sheet package](/Users/will/Downloads/Obelisk-Von-19Dec/S2-SheetsDisjoint-n11-n12/LANDING.md) reports standalone Lean checks of the two stated finite sizes with saved logs. It was not landed in the frozen v7 repository. The 13-sheet run was interrupted; the general-size claim remains open. The files and logs exist, and this pass did not rerun those large Lean certificates.

In the parent conversation Letta later withdrew earlier numerical completion percentages, a proposed “third asset” bridge, a 2n−1 pattern based on an identically zero polynomial, and a proposed prime pattern caused by leading coefficients. It narrowed its own six-mode position to the five-term slice, while a later [observatory audit](/Users/will/Developer/obelisk-v6-wt/observatory-20261219/reports/n12.md) separately discusses a proposed global orbit reduction. These are different stages and levels of checking. A transcript report of errors in a current resolvability file and a cold-ledger pass for a named file are also different snapshots until paths, hashes and environments are matched.

A separate [averaged-faces study](/Users/will/Downloads/Obelisk-Von-19Dec/S2-averaged-faces-n3-counterexample/README.md) reports high-precision blind-pair candidates at three and four rings. The report says an exact algebraic certificate remains to be produced and distinguishes those candidates from the particular grid previously checked.

**Hermes.** A reader examined seven sessions end to end. Five returned “Your request was not processed”. Two contain quantum-information arguments that have not been independently replayed. Their original messages are in /Users/will/.hermes/state.db, message IDs 8345 and 8261. The live store contains 135 sessions; the other sessions remain incompletely read. The [frontier ledger](/Users/will/Developer/obelisk-frontier/LEDGER.md) provides the artifact-level context.

**Claude.** The scanned store contains 1,641 JSONL transcripts, 150 modified since December 17. Three large root transcripts each contain tens of thousands of records and were screened rather than read end to end. The [December 17 referee audit](/Users/will/Developer/obelisk-week-rundown-2026-12-16/verification/dec17-full-check-of-targets.md) identifies earlier mathematical errors and qualifies conclusions at its snapshot. Later source versions must be inspected individually.

**Cursor.** A reader examined the user-facing exchange in the [Claude root session](/Users/will/.claude/projects/-Users-will-Developer/9d88c4d7-5354-4e59-967b-013dad6f15c0.jsonl), including the user’s correction that its December 16 verdict missed ongoing Codex work. It is historical context, not a current assessment. The reader examined all seven records of the [recent v8 transcript](/Users/will/.cursor/projects/Users-will-Developer-obelisk-v8/agent-transcripts/41be5f47-9dc7-4a9e-9c7b-d1f29804eb7e/41be5f47-9dc7-4a9e-9c7b-d1f29804eb7e.jsonl). It ends at a language design question, without evidencing a finished compiler or benchmark.

**Grok.** Local Grokbot metadata is present. No readable conversation store or access to cloud histories was established in this pass.

## Where the alpha survives comparison

**A research method worth testing.** Across the cut theorem, predictive memory, quaternion sign and calibration examples, the same operational move identifies what a later use distinguishes and constructs a collision when a proposed record loses it. The outputs can include a lower bound, a countermodel and an attaining decoder. Compare this workflow against established observability, automata minimization, experimental-design and proof-audit methods on matched tasks. The synthesis alone does not establish novelty or a discovery-rate advantage.

**A verification product opportunity.** The [compiler audit](/Users/will/Developer/obelisk-v6-wt/observatory-20261219/reports/compiler.md) found a mismatch between a checked nested-square equality and a headline geometric interpretation requiring further premises. It also found described transitions whose backend output consisted of annotations. Linking claim, assumptions, declaration type, implementation and independently exercised negative controls is a concrete product target. That is a proposed capability, not a completed guarantee.

**A runtime opportunity already measured.** The [matched language measurements](/Users/will/Developer/obelisk-v6-wt/rust-lean-review-01a288cc/languages/Methods.md) show roughly 27–28 ms for a signed-word kernel across three optimized implementations. For one 1,024-factor request, the saved [service log](/Users/will/Developer/obelisk-v6-wt/rust-lean-review-01a288cc/languages/service.log) reports 52.37 ms with fresh processes and 10.82 ms using the warm server. These are shared-machine measurements for the named workloads.

**A narrower geometry hypothesis.** The original [frequency-cache report](/Users/will/Developer/obelisk-v7/research/v7/earlier-files/will/Developer/obelisk-v2/lab/harness_shapes/frequency_cache/README.md) is now located. The same-capacity cache won defined full-run cost in all 40 paired runs. The cone satisfied 21.09% of first requests from non-writer places against 0% for that cache in the ordinary write-back scenario, and led immediately after a no-write swap. This points to cold transfer and adaptation as testable niches, with the report's higher aggregate cost and its exact workload included in the comparison. The archived copy contains the report and forecast, but its seal and raw runs were not found there.

The archived [IANA audit](/Users/will/Developer/obelisk-v7/research/v7/earlier-files/will/Developer/obelisk-v2/lab/alpha_research/EVIDENCE.md) found an ordinary interval reconciler given the same endpoints tied at 6,589 logical calls. The target-data index read 1,838,664 values. End-to-end time savings were not established.

## Coverage and reproducibility

The counts above distinguish a source screen from an end-to-end transcript reading. In particular, the user's request to read every remaining Gemini, Hermes, Letta, Claude, Grok and Cursor session is not complete. The active stores and new source files continue to change. Source reports cited here retain their stated proof status, and neither physical implementation nor external novelty was inferred from a matching formula or count.

Only the finite graph/menu enumeration and the two elementary information examples in this folder were newly run during this pass. [Output](verify.log) · [Checksums](SHA256SUMS)

