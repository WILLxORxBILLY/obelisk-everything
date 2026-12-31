# Evidence ledger · Report 12

[Report](REPORT-12.md) · [Replay and visual index](README.md) · [Source identities](checks/sources.log) · [First verified increment](https://github.com/WILLxORxBILLY/obelisk-everything/commit/1d2a8e8681c2a9c7494127987127640cc9681a39)

## Claims and their scope

| Claim | Proof and exact control | Limit |
|---|---|---|
| 12.1 · Sharp common period 24 | [Appendix A](SECTOR.md), [polyhedral proof](data/poly.json), [checker](sector.py), [period rejection](checks/exclude.py) | Requires the stated sector for sufficiency. One common length works for different laws with their own preparations. |
| 12.2 · Observable slack and equality | [B1–2](RECIPROCAL.md), [five-value inequalities](proof/Windows.lean) | The equality conclusion uses the all-date AC identity. The orientation is a mathematical convention. |
| 12.3 · Integer and parity constraints | [B3–4](RECIPROCAL.md), [cyclic telescope](proof/Windows.lean), [even-window inequality](proof/Skew.lean) | The skew test uses the AB row. The two windows can wrap repeatedly. |
| 12.4 · Complete parabolic boundary | [B4–6, B9–11](RECIPROCAL.md), [minimum](drift.py), [whole interval](boundary.py), [overlap lemmas](proof/Overlap.lean) | All eight entries on 34678, with $0<z<1/4$ and $\delta=2z^2$. Extension to the two extra values as in §4. |
| 12.5 · Preparation and dilution | [B7](RECIPROCAL.md), [centered construction](density.py), [filler](data/filler.json) | The seed lower bound uses $v=0$. A diluted law has a growing lower bound on order. |
| 12.6 · Open exclusion cubes | [B8](RECIPROCAL.md), [coefficients](data/gaps.json), [checks](checks/gaps.py) | Sufficient separation. The large block lengths are derived bounds, not enumerations. |
| 12.7 · Fifteen unbounded masks | [§6](REPORT-12.md), [earlier odd family](../11/COUNTING.md), [index](atlas/06.svg) | Excludes fixed order and finite real algebraic tests. No undecidability claim. |

## Audit

* The [Lean proofs](proof/) have 17 declarations with printed axiom dependencies using only subsets of propext, Classical.choice and Quot.sound. The core [ten](proof/Windows.log) cover the parity split, telescoping argument on supplied adjacent windows, local costs, square, strict gap and arithmetic. [Three](proof/Skew.log) check the second window inequality. [Four](proof/Overlap.log) check the duplicate charges at marked and ordinary sites and the opposed-rank comparison. The end-to-end expectation identities, constructions, double-description proof and generalizations are written proofs with executable controls. The Lean declarations do not formalize those complete theorems.
* [Rust](checks/recheck.rs) independently checks the two window computations on cyclic inputs, reconstructs centered laws through denominator 60, and recomputes the twelve-date minimum by enumerating C words instead of A. [Overlap Rust](checks/overlap.rs) tests the local decomposition and repeated-slot counts, plus threshold coupling. See [core results](checks/exact.log) and [overlap results](checks/overlap.log). Python uses fractions and integer certificates. The numerical searches for candidate polyhedra and plans play no role in acceptance.
* [Odd](native/Odd.obl) and [Even](native/Even.obl) are native tables from selected rows of the two parity constructions. [The adversarial run](checks/reverse.py) matches columns to the constructor, checks forward and inverse permutations in both orders, verifies the edge sum and reverses every one of the 24 judgments independently. Each run [fails only at the requested change](native/reversed.json). Inverse columns are table data, not a new legal backward command.
* The archived certifier exits 2 due to the missing StandardComplexity import. Both [Odd](native/Odd.raw.log) and [Even](native/Even.raw.log) retain the raw diagnostics and unmodified [OddRaw](native/OddRaw.lean) and [EvenRaw](native/EvenRaw.lean) source. [The adapter](checks/native.sh) deletes only that one unused import. Lean rechecks the 24 generated theorems in [OddChecked](native/OddChecked.lean) and [EvenChecked](native/EvenChecked.lean) with warnings as errors. This checks the judgments, with no claim about the original external core.
* [Offline Chromium](checks/browser.log) covers 316 paths and 2,788 time positions at each width, including reverse transport to absolute error below 1e-10 and selector changes. The diagnostic diagrams condition on one row and phase. The phase strips, both viewport sizes and rendered PDFs were inspected. [Print source](checks/print.py) · [Exact data](data/) · [Replay log](checks/run.log).

## Provenance

Start from [Report 11 at 65cd110e](https://github.com/WILLxORxBILLY/obelisk-everything/commit/65cd110e87402ffc3f4441c9274d3d22093a18eb). The [one-tail language](../09/SINGLE.md) and the larger [fixed-family reduction](../08/REDUCTION.md) are unchanged. [Report 10](../10/REPORT-10.md) supplies the two-projection search, the [integer verifier](../10/verify.py) and existing coverage. Report 11 supplies the interval bound and the list of nineteen masks. Only written proofs and checked finite controls are claimed for this extension. No new source, motion law, hidden controller or inverse permission was added.
