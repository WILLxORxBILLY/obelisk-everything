# What the eight-day graph actually connects

This is a read-only analysis of the [attached summary](/Users/will/Downloads/codex_8d_er_audit.md) and the [December 18 export](/Users/will/Developer/obelisk-v6/audit-8d-2026-12-18/data/er_graph.json) generated at 13:25:59 UTC. The original graph and sources were left unchanged.

## The graph loses the session-to-proof connection

I identified the 276 session formulations by the outgoing PRODUCED_IN edge. They have 491 concept links, 276 session links, and 488 UNFORMALIZED_GAP edges. Eight gap edges actually point at declaration nodes. **Zero** outgoing edges from these 276 records have a FORMALIZES type. All 4,490 FORMALIZES_EXACT and nine FORMALIZES_WITH_SORRY edges come from automatically generated background entries.

The [builder](/Users/will/Developer/obelisk-v6/audit-8d-2026-12-18/scripts/04_build_er_graph_and_reports.py#L163) reads path and module when finding already matched files. Of 436 raw match records, 421 use file instead. The [edge writer](/Users/will/Developer/obelisk-v6/audit-8d-2026-12-18/scripts/04_build_er_graph_and_reports.py#L396) expects declaration_name. Those 421 use declarations or declaration. The other fifteen use quality values exact, partial_abstraction or finite_probe. The [quality function](/Users/will/Developer/obelisk-v6/audit-8d-2026-12-18/scripts/04_build_er_graph_and_reports.py#L73) does not recognize those spellings. The [background generator](/Users/will/Developer/obelisk-v6/audit-8d-2026-12-18/scripts/04_build_er_graph_and_reports.py#L192) joins up to ten names in a single label and assigns exact status from the absence of two placeholder flags. This cannot establish semantic correspondence.

## Evidence recovered from the underlying ledger

[All 276 rows](formulations.tsv) · [Individual references and locations](references.tsv) · [Counts](counts.txt) · [Read-only analysis script](inspect_links.py)

Of 276 rows, 215 supplied at least one match. The 436 references include 379 exact path and content matches and 47 additional hash matches to the inventory. Seven more paths exist with no corresponding inventory hash and three were unavailable. In the TSV absent means absent from the inventory by the tested keys. A path can exist today and still lack snapshot support.

The 426 matched references cover 211 formulations and 407 distinct hashes. Of those hashes 392 also have background entries, including 352 matched by original path and unchanged content. These overlaps invalidate the interpretation that the background category contains only work unmentioned by session formulations. They do not give a corrected total for the entire corpus.

Splitting named references gives 921 unique-in-file resolutions across 149 formulations, or 904 distinct file, line and name combinations. These include definitions and structures. There were 109 unresolved names, three ambiguous names, and 88 references with no name supplied. A unique name match is to the file inventory by full name or suffix. It establishes no theorem equivalence or verification status. The reported status column preserves the original audit labels.

## Three checks against the history studies

| Session formulation | Source check | What the distinction changes |
|---|---|---|
| [batch_04_011](formulations.tsv#L89) | Its five listed files omit [Collapse.lean](../../forcing/question-histories/Collapse.lean#L73), which the ledger places [in background](/Users/will/Developer/obelisk-v6/audit-8d-2026-12-18/THEOREMS_LEDGER.md#L3000). | The [singleton](../../forcing/question-histories/Collapse.lean#L73) and [nine-step construction](../../forcing/question-histories/Collapse.lean#L95) concern different operations. A cluster label obscures the extra register update. |
| [batch_06_010](formulations.tsv#L134) | The named list stops before [noOccurrence](../../minimum-recovery/occurrence/Occurrence.lean#L113) and [noOrder](../../minimum-recovery/occurrence/Occurrence.lean#L134). The [common answer witness](../../minimum-recovery/occurrence/Witness.lean#L16) is in a separate file. | A question's answer can agree across executions whose occurrence, order or source differ. |
| [batch_12_011](formulations.tsv#L277) | All ten names resolve. [canonical](../../forcing/four-cell-transfer/Canonical.lean#L49) assumes Correct and constructs a decoder. [transfer](../../forcing/four-cell-transfer/FlatTransfer.lean#L93) takes reference and stability hypotheses. | A decoder exists under the specified tests. These declarations do not force a complete execution history from comparison alone. |

The separate v7 graph contains 66,686 statement and 57,513 proof dependencies. The ER export retains 25 and nine respectively. The [exporter](/Users/will/Developer/obelisk-v6/audit-8d-2026-12-18/scripts/04_build_er_graph_and_reports.py#L421) restricts these to declaration labels already present. For derivability, follow one precise claim to one or more theorem statements, check their hypotheses, then trace their proof dependencies. A Lean proof concerns a proposition. The execution that proposition describes is a separate object.
