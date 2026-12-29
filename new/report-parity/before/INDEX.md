# Before choosing a view

[Overview](README.md) · [Research index](../INDEX.md) · [First session and prior replays](../FIRST-SESSION.md)

This continues `codex/report-parity-20261228-24d3d68` from `8b7c4890c1de73a62151aab075171b43f7ec2f68`. All eight [Claude branches](BRANCHES.tsv) matched the [previous pins](../direct/BRANCHES.tsv). The archive is a collection of different research programs. This study uses the [original register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/), with the [premise ledger](../../../deep-pass-20261222/PREMISE-LEDGER.md) to separate the witnessed pair and retained derivation from assumptions on execution.

## Proofs

The [runner](verify.py) reads the pinned Git objects in fresh directories and checks the dependency reports byte for byte, with warnings as errors. Use `python3 -IB verify.py /path/to/lean-4.15.0/bin/lean /path/to/lean-4.36.0/bin/lean History Uniform` for [the first transcript](logs/first.txt), or omit names for all the top-level proofs. See the transcript for the exact sources and SHA-256 digests. The local modules have no placeholders or added axioms.

* [History](HISTORY.md) · [proof](History.lean) · [15 reports](logs/History.log). Imports [ByDepth](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/pending/ByDepth.lean) unchanged, Lean 4.15.0.
* [Uniformity](UNIFORM.md) · [proof](Uniform.lean) · [8 reports](logs/Uniform.log). Imports [the older comparison terms and Future](../../../3-studies/otherness/Otherness-Discoveries-2006/input/Future/) unchanged, Lean 4.36.0. Its requirement of compatible answers across tables is explicit.

## Native checks

[Paths](native/README.md) · [star](native/STAR.md) · [native log](native/before.log) · [star log](native/star.log) · [rebuild](native_replay.py) · [comparison](logs/native.txt).

Run `python3 -IB native_replay.py /path/to/obelisk-lang` with Lean 4.36.0 on PATH, the [pinned language build](../FIRST-SESSION.md) and the Git objects above. This rebuilds the dictionary and checks all three transcripts byte for byte. All 53 native judgments pass. All 53 single reversals fail at the changed judgment. The five certificates and three bridges yield 142 dependency reports. The raw exporter exits 2 on an unused `StandardComplexity` import. The runner checks the exact removal of that import before checking the exported proofs. The examples check finite instances only.

[Positive contexts and all implementations](DOMAIN.md) · [proof](Domain.lean) · [9 reports](logs/Domain.log) · [clean replay](logs/domain.txt). Use `Domain` in the runner above. Legality means a tree of positive pairs. This gives no priority to a pair in an actual execution.

[Probe threshold](THREE.md) · [Lean proof](Three.lean) · [4 reports](logs/Three.log) · [fresh replay](logs/three.txt). Use the runner above with `Three`. The universal triple upper bound is in Lean, the smaller thresholds by nullity are hand proofs, and the sharp star is checked in both languages.

[Positive geometry and classification](GEOMETRY.md) · [orbit guide](ORBIT.md) · [proof](Orbit.lean) · [31 reports](logs/Orbit.log) · [fresh replay](logs/orbit.txt) · [finite census](geometry.py) · [output](logs/geometry.txt). Use `Orbit` in the runner above and `python3 -IB geometry.py | diff -u logs/geometry.txt -`. The census covers all connected tables on two through eight positions up to relabelling. It checks the uniform count, the two local tests, the index bound and numerical consequences. The general classification, first-failure identifications and bound are by hand. See the cited historical work on transvection groups for antecedents.

[Triangle presentation and probe counts](ENVELOPE.md) · [proof](Envelope.lean) · [8 reports](logs/Envelope.log) · [fresh replay](logs/envelope.txt). Use `Envelope` in the runner. The paper index bound enters the final Lean implication as an explicit hypothesis.

[Testing positive representability](SEPARATE.md) · [extension search](separate.py) · [census](logs/separate.txt). The positive separation theorem uses the paper classification. The finite check independently computes all minimum separating sizes through seven names. Use `python3 -IB separate.py | diff -u logs/separate.txt -`.

[The eighth probe](native/SEVEN.md) · [nine native judgments](native/Seven.obl) · [replay](native/seven.log) · [cost proof](QUESTIONS.md) · [tree lemma](Budget.lean) · [instance](FourQuestions.lean) · [fresh replay](logs/budget.txt). Run the Lean verifier with `FourQuestions` and the native runner above. The Lean files add 12 dependency reports. The two forms of the path data are compared independently by the native runner.

[All extra markings, exact degree and access costs](QUESTIONS.md#all-connected-finite-starts) · [elimination and adaptive searches](cost.py) · [finite output](logs/cost.txt). The table concerns access by linear questions after specifying a target. The general proof is by hand.
