# Sources and checks

[Six-state theorem and interpretation](README.md) · [Parent study](../INDEX.md)

| Claim | Source | Check |
|---|---|---|
| Seven-site common preparation, collision, exact uniformity, squared-bias criterion | [SixLaw.lean](SixLaw.lean) | [9 reports](logs/SixLaw.log) |
| Multiplicity, support, edge uniqueness, polarization, shared endpoint and turns | [Incidence.lean](Incidence.lean) | [11 reports](logs/Incidence.log) |
| Coordinates and 15 gap rows, native comparisons, polar identity | [SixGaps.obl](native/SixGaps.obl) · [GapRows.lean](native/GapRows.lean) | [16 judgments, 16 controls, 23 generated and 5 companion reports](native/replay.log) |

## Dependencies and reproduction

The prior [study at c7be127](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c7be1276defdb83744ab370e699346eb21ec9e56/new/report-parity) supplies ReportParity, Sharp, Attainment and TwoDraws. The consolidated repository at `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d` supplies [Saturation](../../../3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/Saturation.lean), the [D/F register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) including F18, and the [dictionary](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md). No source changes. The branch extends the two-level ideal example, with no claim of literature priority.

From this folder use Lean 4.36.0 with Mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Lake and Python 3.12. Paths below are those used in this workspace. For the native run, supply the same compiled dictionary kernel and locked Rust build with the archived stand-in as for the [five-study audit](../FIRST-SESSION.md).

```sh
python3 -I -u verify.py /workspace/scratch/leancheck/mathlib4
python3 -IB native/replay.py /workspace/scratch/leancheck/objs \
  /workspace/scratch/obltest/w/fundamental/rust/target/debug/obelisk-lang ../SevenIdeal.obl
```

[verify.py](verify.py) builds the local top-level Lean files and their pinned dependencies in a temporary directory with `-j2 -DwarningAsError=true` and compares printed dependency logs. Optional module arguments limit a run. [native/replay.py](native/replay.py) compares the actual [source columns](../SevenIdeal.obl), emitted rows and [receipt](native/SixGaps.json), reverses each verdict separately, and checks the [generated certificate](native/SixGaps.cert.lean) and companion proof. Use `--record` only to regenerate receipts. Raw certify returns 2 because this stand-in lacks StandardComplexity. The checked copy removes the single unused import as in the historical walkthrough.

The successes concern the indicated propositions. Native programs receive a concrete comparison table and profile data. They do not quantify over real probability vectors or prove general soundness of the compiler. Lean reports here are axiom-free or use subsets of `propext`, `Classical.choice` and `Quot.sound`.

[Initial clean replay](logs/first.txt) ran `verify.py` with module arguments `Incidence SixLaw`. Native Rust used Cargo and rustc 1.101.0.

## Selection of the signed lift

[Derivation and countermodels](SIGNS.md) · [Native sign conventions](native/WORDS.md)

| Result | Lean | Reports |
|---|---|---:|
| The two sign extensions, named factors, symmetries and global isometry | [SixLift](SixLift.lean) | [66](logs/SixLift.log) |
| Selecting the refinement by the seven-case turns and changing the origin | [Centres](Centres.lean) | [11](logs/Centres.log) |
| Equivalence of extensions over fixed labels, classified by squares | [Gauge](Gauge.lean) | [15](logs/Gauge.log) |

[Clean Lean replay](logs/lift.txt) used `verify.py` with module arguments `Centres Gauge`. [TwoLifts](native/TwoLifts.obl) gives 15 additional judgments and 15 single reversals, 123 generated and 4 companion reports. [Signed replay log](native/replay_signed.log) · [certificate](native/TwoLifts.cert.lean) · [row bridge](native/WordRows.lean). Run `python3 -IB native/replay_signed.py "$KERNEL" "$BINARY"` with the same kernel and binary as above. The two concrete bases are supplied realizations. They check how much of their multiplication table the unsigned comparison sees.

## Dimensions and the role of preparation

[Derivations](DIMENSION.md) · [Unequal real laws, hand classification](Different.md) · [Clean replay](logs/general.txt) with arguments `MixedFamily AxesXor PerfectCube`

| Scope | Sources and dependency reports |
|---|---|
| Scalar equations, ordered sums, binary specialization | [Axes](Axes.lean) [5](logs/Axes.log) · [AxesCounts](AxesCounts.lean) [8](logs/AxesCounts.log) · [AxesXor](AxesXor.lean) [8](logs/AxesXor.log) |
| Full support controls and a family with the two triples exchanged | [Mixed](Mixed.lean) [7](logs/Mixed.log) · [MixedFamily](MixedFamily.lean) [4](logs/MixedFamily.log) |
| One unordered pair per gap in arbitrary positive dimension, necessary sizes | [Perfect](Perfect.lean) [7](logs/Perfect.log) · [PerfectCube](PerfectCube.lean) [4](logs/PerfectCube.log) |

The dimension and real-law arguments extend the original native table by mathematics. They add no new language operation. The unequal-law example and family use exact integer weights before normalization.

## Affine classification and entropy

[Geometry and all four-bit preparation sizes](RIGIDITY.md) · [Normal and different-law replay](logs/normal.txt) · [Entropy replay](logs/entropy.txt)

| Scope | Lean and reports |
|---|---|
| Conditioned pairs, threshold iff, strict failure | [EntropyLink](EntropyLink.lean) [8](logs/EntropyLink.log) |
| Affine basis form of a saturated six or seven | [Normal](Normal.lean) [11](logs/Normal.log) |
| Unequal laws from the fifteen equations, scalar reduction and strict bounds | [Different](Different.lean) [4](logs/Different.log) · [DifferentScalar](DifferentScalar.lean) [5](logs/DifferentScalar.log) |

Run `python3 -IB classify.py` to reproduce [the raw census](logs/classify.txt) including the affine classes of Walsh endpoints. This is a separate finite check. The hand proofs spell out the reductions and the partial coverage of the Lean modules.

## Signs of counts and symmetries

[Hypotheses, proof and limits](SYMMETRY.md) · [Phase and existence replay](logs/phase.txt) · [Symmetry replay](logs/natural.txt)

| Scope | Lean and reports |
|---|---|
| Single-state character sums, all origins and shared-source triple bias | [Phase](Phase.lean) [12](logs/Phase.log) |
| Invariant diagonal without a supplied commutator and obstruction to a fixed table | [Natural](Natural.lean) [9](logs/Natural.log) |
| Two automorphisms and normalization of one pair for any central kernel | [Arbitrary](Arbitrary.lean) [5](logs/Arbitrary.log) |
| Positive independent preparations for arbitrary interior centre parameters | [DifferentAttain](DifferentAttain.lean) [1](logs/DifferentAttain.log) |

The general three-draw uniqueness argument and the passage from a pair to the arbitrary-kernel extension are hand proofs. The existing [native examples](native/WORDS.md) concern the named signed models.

## Transport and general groups

[Derivation, hypotheses and counterexamples](TRANSPORT.md)

| Result | Lean and reports |
|---|---|
| Two return equations, common square, commuting collapse | [CarryPair](CarryPair.lean) [2](logs/CarryPair.log) |
| Transport iff, kernel centrality and exponent, all-direction collapse | [Carry](Carry.lean) [11](logs/Carry.log) |
| Actual injective homomorphisms from Mathlib's quaternion group of order eight | [Q8Embedding](Q8Embedding.lean) [4](logs/Q8Embedding.log) |
| Six directions and noncommutation force an embedding. One extra lift forces collapse | [Maximal](Maximal.lean) [6](logs/Maximal.log) |

[Clean replay through Q8Embedding](logs/final.txt) and [clean Maximal replay with dependencies](logs/maximal.txt) cover all 24 local top-level Lean modules and 233 printed reports once each after deduplication. The latter was added after the first replay began. For a single fresh run use `verify.py` with no module filters. No local theorem uses a new axiom or placeholder.

The classification up to central factors and the upper bound of ten for a differently chosen direction set are hand proofs. Run `python3 -IB turn_sets.py` to reproduce the [elementary central enumeration](logs/turn_sets.txt).

[Returns.obl](native/Returns.obl) · [Receipt](native/Returns.json) · [Certificate](native/Returns.cert.lean) · [Replay](native/replay_returns.py) · [Log](native/replay_returns.log). Run `python3 -IB native/replay_returns.py "$KERNEL" "$BINARY"` with the same paths. This adds 16 native judgments, 16 single reversals and 57 printed Lean reports. Across the three native programs the totals are 47 accepted judgments, 47 rejected single reversals and 212 printed certificate and companion reports. All three scripts were replayed with byte-matched logs. The same unused-import caveat applies to each.

## Live branch comparison

[Eight tips as of 2026-12-28 21:35:58 UTC](BRANCHES.tsv) compares the original consolidation pins and the [prior recorded tips](../BRANCHES.tsv) with the fetched commits. Both comparisons use `git rev-list --left-right --count`. All histories are forward from both sets of pins. Six tips advanced since the prior table. Great Clarke and Vibrant held. Results relevant to overlap follow.

* [Framework step 112](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b4aba8890f2762518b810c91ecf3b8d42d36e08d/framework-20261223/checks/TwoIsForced.lean) includes step 110's one-pair reading and adds a two-sided result distinguishing whether a thing was made. Its unmodified Lean source passed `lean -j2 -DwarningAsError=true TwoIsForced.lean` on Lean 4.15.0. The eleven printed reports were byte-identical to the branch log. [Local replay](logs/two.txt). The [separate linked-start census](https://github.com/WILLxORxBILLY/obelisk-everything/blob/10c78c241d39f2bcc3cf60bfa97c4fc8fc77c55d/framework-20261223/checks/EveryStart.py) concerns initial items. Here the quantified objects are lifts over a full four-bit label space.
* [Algorithm row 63](https://github.com/WILLxORxBILLY/obelisk-everything/blob/24d6f49614ac4990bb3ae941ec1dde97a990b722/algorithm-20261223/checks/lean/Chain.lean) proves `fusion_forced` for two essential readings with a shared hidden variable and a nonconstant hidden-variable-independent decoder. Our XOR is already specified by the ideal difference. The language branch's [record calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0fc0de1eb0cd8893b416c7f8dd03ff60895d322d/obl-20261223/checks/RecordTurn.lean) concerns repeated compressed signed answers, including square minus one under balance. Our right turn acts on group representatives. Both a sign and a repeated operation need an identified domain.
* The [deep pass](https://github.com/WILLxORxBILLY/obelisk-everything/blob/743eb30ee5097dffd4af73ed488fda88b6d6eb24/deep-pass-20261222/open-questions/NOTHING-SUPPLIED.md) explicitly names its reading N as an interpretation. No scheduling conclusion or adoption of that reading enters here. Charming and Turok advanced their searches. The parallel [entropy atlas](https://github.com/WILLxORxBILLY/obelisk-everything/tree/81737d2d6cc64e7740ef708d11686f6f768f0ff5/new/entropy-geometric-frontier-20261228) studies crossing and refinement with records. The six-state test is about the conditional differences of independent preparations.

The overlap review was targeted. Only the named historical replay is included in this section's verification. The [prior first-session audit](../FIRST-SESSION.md) remains separate. The task base stayed at `5d1b7f0`. The remote consolidation received a later Git identity preflight at `d92abba426b55635cc47e15e88d22c280556e9bf`, which was checked independently of the mathematical sources.
