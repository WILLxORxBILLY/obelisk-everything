# What survives an encounter?

[Open the offline atlas](Atlas.html) for the complete study, interactive cut model and searchable dialogue. [Synthesis.md](Synthesis.md) is the continuous text. [Concordance.md](Concordance.md) links each original exchange to its study. [interface.json](interface.json) records the mathematical interface and nine applications.

The atlas embeds the private original dialogue including quotations, historical links and updates. Treat it as local session material. The [coverage file](coverage.json) records the inclusive cutoff and digest of the source prefix. [ledger.json](ledger.json) contains the hashes of the linked studies as read for this synthesis. A title in [headings.json](headings.json) identifies an earlier answer heading and carries no independent certification.

## Reproduction

All commands run in this folder. The Python scripts use the standard library. The archive extractor needs the original local transcript. The first two lines are optional when using the supplied snapshot. The two Lean checks use the frozen shared cache read-only.

    python3.12 -B extract.py > index.log
    python3.12 -B ledger.py
    python3.12 -B compute.py > compute.log
    python3.12 -B depth.py
    python3.12 -B anonymous.py
    sh check.sh > lean.log 2>&1
    python3.12 -B build.py
    python3.12 -B validate.py
    node test.cjs

The transcript check compares the exact original messages, then separately reconciles the final answer bodies with task-completion events. The finite checks use independent constructions. The Node test runs the embedded script with simulated document elements. It checks navigation, state counts and complete readings across every starting mask. It does not perform browser screenshot comparisons. [Validation log](verification.log)
