# Before choosing a view

[Overview](README.md) · [Source comparison](SOURCES.md) · [Research index](../INDEX.md) · [First session and prior replays](../FIRST-SESSION.md)

This continues `codex/report-parity-20261228-24d3d68` from `8b7c4890c1de73a62151aab075171b43f7ec2f68`. All eight [Claude branches](BRANCHES.tsv) matched the [previous pins](../direct/BRANCHES.tsv). The archive is a collection of different research programs. This study uses the [original register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/), with the [premise ledger](../../../deep-pass-20261222/PREMISE-LEDGER.md) to separate the witnessed pair and retained derivation from assumptions on execution.

## Proofs and their limits

The [runner](verify.py) reads the pinned Git objects in fresh directories and checks the dependency reports byte for byte, with warnings as errors. Use `python3 -IB verify.py /path/to/lean-4.15.0/bin/lean /path/to/lean-4.36.0/bin/lean History Uniform` for [the first transcript](logs/first.txt), or omit names for all the top-level proofs. See the transcript for the exact sources and SHA-256 digests. The local modules have no placeholders or added axioms.

* [History](HISTORY.md) · [proof](History.lean) · [15 reports](logs/History.log). Imports [ByDepth](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/pending/ByDepth.lean) unchanged, Lean 4.15.0.
* [Uniformity](UNIFORM.md) · [proof](Uniform.lean) · [8 reports](logs/Uniform.log). Imports [the older comparison terms and Future](../../../3-studies/otherness/Otherness-Discoveries-2006/input/Future/) unchanged, Lean 4.36.0. Its requirement of compatible answers across tables is explicit.

[Positive contexts and all implementations](DOMAIN.md) · [proof](Domain.lean) · [9 reports](logs/Domain.log) · [clean replay](logs/domain.txt). Use `Domain` in the runner above. Legality means a tree of positive pairs. This gives no priority to a pair in an actual execution.

[Probe threshold](THREE.md) · [Lean proof](Three.lean) · [4 reports](logs/Three.log) · [fresh replay](logs/three.txt). Use the runner above with `Three`. The universal triple upper bound is in Lean, the smaller thresholds by nullity are hand proofs, and the sharp star is checked in both languages.

[Positive geometry and classification](GEOMETRY.md) · [orbit guide](ORBIT.md) · [proof](Orbit.lean) · [31 reports](logs/Orbit.log) · [fresh replay](logs/orbit.txt) · [finite census](geometry.py) · [output](logs/geometry.txt). Use `Orbit` in the runner above and `python3 -IB geometry.py | diff -u logs/geometry.txt -`. The census covers all connected tables on two through eight positions up to relabelling. It checks the uniform count, the two local tests, the index bound and numerical consequences. The general classification, first-failure identifications and bound are by hand. See the cited historical work on transvection groups for antecedents.

[Triangle presentation and probe counts](ENVELOPE.md) · [proof](Envelope.lean) · [8 reports](logs/Envelope.log) · [fresh replay](logs/envelope.txt). Use `Envelope` in the runner. The paper index bound enters the final Lean implication as an explicit hypothesis.

[Testing positive representability](SEPARATE.md) · [extension search](separate.py) · [census](logs/separate.txt). The positive separation theorem uses the paper classification. The finite check independently computes all minimum separating sizes through seven names. Use `python3 -IB separate.py | diff -u logs/separate.txt -`.

[The eighth probe](native/SEVEN.md) · [nine native judgments](native/Seven.obl) · [replay](native/seven.log) · [cost proof](QUESTIONS.md) · [tree lemma](Budget.lean) · [instance](FourQuestions.lean) · [fresh replay](logs/budget.txt). Run the Lean verifier with `FourQuestions` and the native runner above. The Lean files add 12 dependency reports. The two forms of the path data are compared independently by the native runner.

[All extra markings, exact degree and access costs](QUESTIONS.md#all-connected-finite-starts) · [elimination and adaptive searches](cost.py) · [finite output](logs/cost.txt). The table concerns access by linear questions after specifying a target. The general proof is by hand.

## Native checks

[Paths](native/README.md) · [seventh position](native/SEVEN.md) · [star](native/STAR.md) · [native log](native/before.log) · [star log](native/star.log) · [rebuild](native_replay.py) · [comparison](logs/native.txt).

Run `python3 -IB native_replay.py /path/to/obelisk-lang` with Lean 4.36.0 on PATH, the [pinned language build](../FIRST-SESSION.md) and the Git objects above. This rebuilds the dictionary and checks all three transcripts byte for byte. All 53 native judgments pass. All 53 single reversals fail at the changed judgment. The five certificates and three bridges yield 142 dependency reports. The raw exporter exits 2 on an unused `StandardComplexity` import. The runner checks the exact removal of that import before checking the exported proofs. The examples check finite instances only.

## Combined replay and receipts

[Complete isolated build](logs/all.txt) · [native rebuild](logs/native.txt). The top-level build rechecks 8 local modules and 6 original modules in two isolated Lean environments. Their 87 and 46 dependency reports respectively match the committed logs. The native proofs have their own 142 reports. Reports count declarations inspected, not independent discoveries. The native tool uses the [archived stand-in build](../FIRST-SESSION.md) and requires the unused-import repair described above. This is no claim of compiler correctness or a complete rebuild of the corpus.

The research increments below were pushed separately to <code>codex/report-parity-20261228-24d3d68</code>. The enclosing documentation commit also records this index and the complete build.

| Commit | Increment |
|---|---|
| [b182b17e1bd0ec0d55d5547e46d94fb27e73e62d](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b182b17e1bd0ec0d55d5547e46d94fb27e73e62d) | Separate construction histories and classify queries coherent across all larger tables |
| [ec3b742c03eb2df9ee34120927ad81274aa387e7](https://github.com/WILLxORxBILLY/obelisk-everything/commit/ec3b742c03eb2df9ee34120927ad81274aa387e7) | Separate asking from making on paths and a star in four native programs |
| [aed861d8014635a53b166fcd8476b5323b7bc36f](https://github.com/WILLxORxBILLY/obelisk-everything/commit/aed861d8014635a53b166fcd8476b5323b7bc36f) | Derive present rows and parity masks directly from construction permissions |
| [68b06b74d4b50f38485eda45c1f1c5e14ccf0c87](https://github.com/WILLxORxBILLY/obelisk-everything/commit/68b06b74d4b50f38485eda45c1f1c5e14ccf0c87) | Prove the universal triple test and sharp probe thresholds by nullity |
| [8e42cca50669428ec768abb82267bfdc0326278a](https://github.com/WILLxORxBILLY/obelisk-everything/commit/8e42cca50669428ec768abb82267bfdc0326278a) | Classify the positive profiles and prove the orbit and equal fibre theorem |
| [cc064745b9d108a76d1408b6830ba53852404685](https://github.com/WILLxORxBILLY/obelisk-everything/commit/cc064745b9d108a76d1408b6830ba53852404685) | Recover the binary space presented by positive triangles and its exact dual |
| [d4371d1aaba06866c2fc97c9ae6d120fe1812bd0](https://github.com/WILLxORxBILLY/obelisk-everything/commit/d4371d1aaba06866c2fc97c9ae6d120fe1812bd0) | Separate unattainable parities even against products using the new probes |
| [310175c01675d1975770f6005217153b1101390c](https://github.com/WILLxORxBILLY/obelisk-everything/commit/310175c01675d1975770f6005217153b1101390c) | Exhibit the extra bit in .obl and prove four questions necessary even with adaptive XOR |
| [eede018add58259ca99d2e1e9064586f23789999](https://github.com/WILLxORxBILLY/obelisk-everything/commit/eede018add58259ca99d2e1e9064586f23789999) | Classify degree and adaptive linear access for every extra triangle marking |
