# Obelisk unified edition

The phone reader is output/pdf/Obelisk-Unified.pdf. The cover and page 37 navigate the argument and interactive reference. Read.md holds the flowing portions only. Keep the whole study private. It contains source locations and simulated private records. No deployment or approval is implied.

## Verify without changing the evidence

Run from this folder with the original sibling studies available. Standard Python 3 is sufficient for these checks. Use normal assertions.

    shasum -a 256 -c SHA256SUMS
    python3 -B inspect_graph.py
    python3 -B pilot.py
    python3 -B verify_examples.py

The graph reader opens unified.sqlite and the pinned sibling obl-implementation-edition/evidence.sqlite in read-only mode. It verifies the bound local file, register and message versions. Supplying a node ID shows its ordered premises and review closure. Default input unified.read.flipmask exercises the migration example. Only propagating edges trigger review. A source package change separately requires rebinding.

The pilot is an offline adapter for one model, order 21 and at most one incorrect private report. The two arguments are the public answer and the entire received prefix without padding. It has no device access. For example

    python3 -B pilot.py 1 ''
    python3 -B pilot.py 1 100111110

The first returns a request. The second yields the verified code 111 and checkpoint 404. A request does not confer authorization. Impossible reports have no checkpoint. A reply after stopping is rejected. This example assumes a private route and a nine-call allowance. Do not use that policy if the route must be public under answer-only disclosure.

## Reproduce in a new, writable sibling folder

Keep the original inputs, local fonts, research directory structure and pinned executable available. Copy only the study scripts and Composition.lean into the fresh folder. Create output/pdf and tmp/pdfs there. The generation commands replace study outputs. The following order preserves the data flow.

    python3 -B study.py > search.log
    python3 -B extra.py
    python3 -B compile.py > compile.log
    python3 -B review.py > review.log
    python3 -B bind.py
    ~/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean -j1 -DwarningAsError=true Composition.lean > Composition.log
    ~/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean -j1 -DwarningAsError=true Planes.lean > Planes.log
    python3 -B weave.py > graph.log
    python3 -B inspect_graph.py
    python3 -B pilot.py
    python3 -B reader.py
    python3 -B check.py
    python3 -B verify_examples.py

Use the primary runtime Python with ReportLab, pypdf and Pillow for the reader and PDF checker. The checker calls pdftoppm. The generated PDF can carry different metadata across renders. A byte pin mismatch requires inspection before reusing a receipt. The 329 cached products in the generation log exclude the one explicit conversion product. The Lean proof checks the emitted mathematical statements. The parser, bindings, independent finite searches, device model and custody assumptions remain separate trust boundaries. The coverage notes on pages 112–114 distinguish inherited screening from fresh verification.
