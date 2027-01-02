# Obelisk · Consolidated edition

Start with [the interactive report](index.html). The four experiments and the text run offline. The links to earlier studies, command sources and proof files use the local workspace. The records include private research provenance. This is a review copy.

- [Written report](Report.md) develops the mathematical argument and implementation.
- [Decisions](Decisions.md) covers six areas of authority and evidence, twenty design decisions, thirty-three question identifiers and the historical vocabulary.
- [Evidence](Evidence.md) gives the scope, limits and verification method.
- [Task 85](Task85.json) is a concrete, versioned formulation with mapped proof ordinals. Read [the acquisition circuit](Acquire85.obl) and [the successor](Resume85.obl) together.
- [Graph](ledger.sqlite) is a private projection, with [counts and propagation check](ledger.json). The database contains positions and dependencies. External source bodies retain their own custody.
- [Checksums](SHA256SUMS) cover the edition. [Validation](validation.log) and [browser tests](qa.log) report the last checks.

## Short proof path

1. [Which turn is forced](Rigidity.lean)
2. [When one public answer is possible](First.lean)
3. [What survives an inquiry](Conservation.lean)
4. [Exact finite continuation bounds](continuation.json) and [the depth-six construction](Postcondition.lean)
5. [Storage and disclosure frontiers](frontier.json) and [the independent comparison](frontier_check.log)
6. [Task 85 handoff declarations](Handoff.lean) and [their checked dependencies](Handoff.log)

## Reading the identifiers

`trial.85` is the task in the 96-menu experiment. `bank7` is the seventh of the 62 storage studies. `CasesCheck.85` is a separate historical illustration. Registry numbers in the [99 translation reviews](../obl-reconciliation-20261220/Residuals.tsv) inhabit a fourth numbering system. Use explicit links, never bare integers, to join studies.

All scripts should be read as local research code. The validators use snapshot paths. Regenerating live inventories later will produce different evidence when records change. Verify this edition before making a separate new one.

