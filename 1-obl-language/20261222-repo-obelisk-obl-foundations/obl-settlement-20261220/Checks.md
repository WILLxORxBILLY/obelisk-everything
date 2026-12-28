# How to inspect and reproduce the second pass

This report and its linked sources are private working materials. [Open the offline reader](index.html) for the report, live five-site inquiry and registry browser. [Settlement](Settlement.md) is the plain Markdown edition. [File seals](SHA256SUMS) identify the delivered bytes. Check the seals before regenerating any files. The isolated study is the only write target. The probes use only new sources generated in this study. No project build or old Obelisk fixture is needed.

## Evidence levels

* **Written result.** [Minimal state, counting, decoder and sharp chord criterion](contacts/Theorem.md). [First audited derivation](foundations/EndpointSpan.md), [quotient reduction](foundations/AdjacentQuotient.md) and [second derivation](inquiry/tree.md). The endpoint induction is a written proof, without a Lean formalization. [Selection and limits](foundations/FOUNDATIONS.md) identifies which older proof statements were read.
* **Finite arithmetic and mechanics.** [Uniform compiler](machine/Uniform.lean) and its [log](machine/Uniform.log) are independent of the archived code. The [phase witness](foundations/phase/README.md) has a standalone module and a separate exact simulator. [Finite runtime](runtime/README.md) documents the authentication and single-lane assumptions.
* **Exact translation.** [Bridge](bridge/README.md) names the host obligations and trusted base. [Links](bridge/links.json) contain the witnesses. The .olean here is the locally produced shared checker module. Recompile it from Kernel.lean when changing environments.
* **Inquiry.** [Freeze](inquiry/freeze.json), [seed](inquiry/seed.json), [tasks](inquiry/tasks.json), [policies](inquiry/policies.json), [receiver](inquiry/receiver.json), [longer searches](inquiry/depth.json), [out-of-menu checks](inquiry/receiver-notes.md). The originally forecast survivor-pair condition failed. The corrected joint test remains visible. Fresh random draws are unnecessary for verification.
* **Search.** [Wider scan](widen.py), [hit locations and fingerprints](expanded.tsv), [authority pass](authority/Coverage.md) and [inherited coverage](../obl-blueprint-20261220/Coverage.md). These describe moving local and connected snapshots. A later rescan can return different counts. No historical text has execution authority.

## Reproduce on this machine

Run from the study root, using ordinary Python with assertions enabled. Some commands rewrite the study's own derived files. The full bridge reads the adjacent immutable registry. The new policy compilation requires exactly the Rust executable digest recorded in [run.json](inquiry/run.json). No operation authorizes an external message, publication or live account change.

```sh
shasum -a 256 -c SHA256SUMS
python3 -B contacts/count.py
python3 -B contacts/pooled.py
python3 -B contacts/decoder.py
(cd contacts && clang++ -O3 -std=c++17 census.cpp -o census && ./census)
(cd runtime && python3 -B verify.py)
(cd foundations/phase && python3 -B check.py)
(cd bridge && source environment.sh && "$LEAN" -j1 ../machine/Uniform.lean && "$LEAN" -j1 ../foundations/phase/Reference.lean)
(cd bridge && python3 -B bind.py && python3 -B check.py && node verify.mjs && python3 -B negative.py)
(cd inquiry && python3 -B receiver.py && python3 -B full.py && python3 -B compile.py)
(cd bridge && source environment.sh && "$LEAN" -j1 -DwarningAsError=true ../inquiry/Policies.lean)
python3 -B graph.py
python3 -B audit.py
node render.mjs
```

[Audit receipt](audit.json) verifies study inputs and all 57 fresh same-host Rust response digests. [Reader checks](qa.log) cover the interactive task scores and layouts. The independent receiver re-evaluates the issued trees. The extension checks regeneration of the seed tasks and solves for minimum depths. The unroller emits fresh .obl source and checks every action, reply, active flag, terminal bit and the native scoped verdict. The Lean policy log additionally prints axiom dependencies for all 57 declarations. The [graph tests](graph.json) record example impact queries. The reader loads data inline and needs no network to operate. External links and local primary sources remain separate. Internal file links identify local source versions using their paths and line anchors. Some desktop viewers open only the file at a line link. Use the linked anchor as a locator.

The first investigation and this new pass were separately time-bounded. The work inherited the earlier search evidence and widened its queries. Nothing here asserts that every cloud record, deleted event, proof dependency or future machine has been examined.

