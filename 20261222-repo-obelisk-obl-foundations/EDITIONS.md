# How the studies fit together

[Integrated reading guide](README.md) · [Conversation in chronological order](conversation/README.md) · [Verification](ARCHIVE.md)

The main session produced the first reports. The implementation fork expanded the foundation and supplied examples. The unified edition brought those lines together. The following map retains each earlier position so a reader can see what changed and why.

| Stage | What changed | Read and inspect |
|---|---|---|
| 1 · Blueprint | Connected the grammar, computation and source history to one design. | [Blueprint](obl-blueprint-20261220/Blueprint.md) · [Decisions](obl-blueprint-20261220/Decisions.md) · [Schema](obl-blueprint-20261220/schema.sql) |
| 2 · Reconciliation | Revisited provider coverage, translations and missing grounds. | [Revision](obl-reconciliation-20261220/Blueprint.md) · [Graph](obl-reconciliation-20261220/Graph.md) · [Repairs](obl-reconciliation-20261220/Repairs.md) |
| 3 · Settlement | Worked through contact, inquiry, verification and the six questions. | [Report](obl-settlement-20261220/Settlement.md) · [Decisions](obl-settlement-20261220/Decisions.md) · [Uniform construction](obl-settlement-20261220/machine/Uniform.lean) |
| 4 · A1 and A2 | Separated a permitted change, an occurrence and the selection of a next action. | [Derivation](obl-a1-a2-derivation/Findings.md) · [Boundary proof](obl-a1-a2-derivation/Boundary.lean) · [Answer](conversation/main.md#message-4512) |
| 5 · Consolidation | Joined the decisions with evidence, task selection, transfer and conservation. | [Written report](obl-final-20261220/Report.md) · [Conservation](obl-final-20261220/Conservation.md) · [Checks](obl-final-20261220/Evidence.md) |
| 6 · First phone edition | Made the report accessible on a phone. | [Phone PDF](obl-ios-reader/output/pdf/Obelisk-Phone.pdf) |
| 7 · Implementation fork | Added the implementation audit, acceptance tests and simulated handoff. | [Phone PDF](obl-implementation-edition/output/pdf/Obelisk.pdf) · [Audit](obl-implementation-edition/Implementation.md) · [Tests](obl-implementation-edition/tests.tsv) |
| 8 · Foundation restored | Put primitives, definitions and combinatorics before implementation. | [Foundation PDF](obl-foundations-phone/output/pdf/Obelisk-Foundations.pdf) · [Correction](conversation/main.md#turn-6055) |
| 9 · Complete fork edition | Brought the architecture and adder example into one report. | [Complete PDF](obl-complete-edition/output/pdf/Obelisk-Complete.pdf) · [Markdown](obl-complete-edition/Complete.md) · [Worked example](obl-complete-edition/Worked.md) |
| 10 · Four distinctions | Made the four probe profiles explicit. | [Four distinctions PDF](obl-four-distinctions/output/pdf/Obelisk-Four-Distinctions.pdf) · [Two turns](obl-four-distinctions/TwoTurns.lean) |
| 11 · Rejoined edition | Integrated the fork’s force correction, memory, adaptive cost, proof dependencies and continuation. | [Unified PDF](obl-unified/output/pdf/Obelisk-Unified.pdf) · [Text](obl-unified/Read.md) · [Composition](obl-unified/Composition.lean) |
| 12 · Participation | Applied the one-launch correction to the meeting of independently continuing expressions. | [Sovereignty exchange](conversation/main.md#turn-7158) · [Interaction PDF](port-contact-29580/output/pdf/Obelisk-Interaction.pdf) · [Calculation](port-contact-29580/check.py) |
| 13 · Force | Separated the determined result of a given operation from the choice of direction. | [Force PDF](obl-forced-29580/output/pdf/Obelisk-Force.pdf) · [Proof](obl-forced-29580/Probe.lean) · [Source pins](obl-forced-29580/sources.tsv) |
| 14 · Direction | Restored the private records and tested what is recoverable with a particular question or with the entire prior state. | [Direction PDF](obl-direction-29580/output/pdf/Obelisk-Direction.pdf) · [Question](conversation/main.md#turn-7783) · [Proof](obl-direction-29580/Probe.lean) · [Counts](obl-direction-29580/counts.json) |

## How to follow a claim

1. Check the [author register](sources/spec/ORDER.tsv) and the source item. [F23 and F24](sources/spec/archive/F23-F24-rolled-back.md) are withdrawn. Their presence documents the rollback.
2. Read the [decision and question register](obl-implementation-edition/Decisions.md) with the subsequent [corrections](conversation/main.md#turn-7158). A recommendation remains a recommendation until adopted. The unit of participation is settled for this design. That alone does not select the next operation.
3. Compare [program meaning](fundamental-9d56c052/DICTIONARY.md), [reference evaluator](fundamental-9d56c052/rust/src/engine.rs), [force definitions](fundamental-9d56c052/lean/ForceDictionary.lean) and [typed evidence](obl-implementation-edition/queries.sql). A checked Lean proposition and an accurate translation of the original question have different evidence.
4. Inspect the [ninety-nine cases](obl-settlement-20261220/authority/residuals.tsv) and [subsequent review](obl-unified/review.log). For example, a finite implementation can discharge a bounded goal while the original statement still requires a wider argument.

## Supporting investigations

The three supporting research threads contributed project files within the study folders. Follow their work by subject.

- **Source coverage and correspondence** · [Outside sources](obl-blueprint-20261220/outside/FINDINGS.md), [Claude](obl-reconciliation-20261220/claude/CLAUDE.md), [individual residuals](obl-settlement-20261220/authority/Residuals.md)
- **Foundations and reference evidence** · [Pinned sessions](obl-blueprint-20261220/pinned/EVIDENCE.md), [Grok](obl-reconciliation-20261220/grok/Grok.md), [foundations](obl-settlement-20261220/foundations/FOUNDATIONS.md), [phase witness](obl-settlement-20261220/foundations/phase/README.md)
- **Implementation and checks** · [Original audit](obl-blueprint-20261220/implementation/Source-Audit.md), [Cursor](obl-reconciliation-20261220/cursor/Cursor.md), [exchange runtime](obl-settlement-20261220/runtime/README.md), [independent receiver](obl-settlement-20261220/inquiry/receiver.py)

The [coverage report](obl-implementation-edition/Coverage.md) distinguishes screening, detailed reading, source checks and reruns. This archive preserves that distinction. The underlying personal account histories remain on their original host.
