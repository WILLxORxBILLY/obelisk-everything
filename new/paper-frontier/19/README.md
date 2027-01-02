# 19 · Exterior rigidity and the exact cost of signed returns

**Ground in Obelisk research** · [Assignment and source audit](Sources.md) · [Handoffs](Handoff.md) · [Offline lab](Lab.html) · [Previous checkpoint](../18/README.md)

**The geometric reduction.** On every active charge-zero transition, any four-dimensional controller has to transport a complex structure up to sign. This extends [18's product result](../18/Product.md) through 900 mixed bridges and the other 35 grades. Some loop must reverse the orientation. A single additional bit records it. In 5,888 of the 6,142 ordered product signatures one quaternion projection can be made discrete throughout, preserving every square sign.

**The real minimum remains four or eight.** One unrestricted quaternion factor survives on charge zero. There is an independent feasibility problem on charge one. The reduction gives neither a four-dimensional example nor a contradiction. The [signed-permutation answer](../17/README.md) remains eight.

**The experimental result is sharp.** For a valid unknown controller admitting all its sign variants, reconstruct all active maps in the specified tree frames. Exact signed whole returns at grades 52 and 2 attain the joint minimum of 127 reads and 384 transitions. Independently calibrated access to grade 3 lowers travel to 383. Sign-blind returns cannot solve this task.

## Results and evidence

| Claim | Written proof and exact checks |
|---|---|
| 19.1 · transported axis | [Proof](Axis.md), [9,000 slides and 16 closure tests](axis.py), [results](axis.log) |
| 19.2 · simultaneous rounding | [Selector](ties.json), [derivation](ties.py), [rank and control](ties.log), [plate](Ties.svg) |
| 19.3 · edge queries and remaining decision problem | [Proof](Price.md), [seeds](seeds.json), [decoder](schedule.py), [masks](schedule.json), [log](schedule.log) |
| 19.4 · acquisition | [Proof and costs](Loops.md), [input](roots.json), [verifier](roots.py), [all walks and error bounds](loops.json), [log](roots.log), [station](Returns.svg), [reconstruction](Recovery.svg) |
| Lean | [604 statements](Exterior.lean), [generator](formal.py), [axioms](formal.log). Four elementary lemmas and 600 concrete XOR certificates, some using propext. Python connects them to the geometry. The geometric arguments and optimality proofs are written, with exact computer assistance. |
| Native | [Program](Axis.obl), [generator](native.py), [receipt](native.json), [independent evaluator](independent.log), [certificate](Axis.cert.lean), [171 statements](cert.log) |

**Controls.** The [native replay](run_native.py) retains the 18 preparation and closure tests. It supplies one local input for each of 600 square implications, with 18 nonempty actor selectors using 57 affine terms. The joint rule passes all. Upward rounding fails 400. Keeping only a constant loses the distinction on rows 0 and 80. Two eight-row parity tables each lose twins 0 and 1 when the first sign disappears. On the final four-row fibre the grade-2 triangle and first quadrilateral lose twins 0 and 2. The grade-3 reading permits the zero-product formula `read(1)`. These are supplied binary tests. The interpreter does not acquire a physical return or execute a real quaternion. The full source contains 152 `turn`, 710 `other` and 32 `change` occurrences, including preparation. These syntactic counts do not price issuance, gate sharing or wall time.

## Reproduction

Run **bash verify.sh** here in a clone containing the [pinned history](../README.md). Use Python 3.12, system Chromium with Playwright, Rust and Cargo, Lean 4.15 on PATH and the environment variable LEAN36 set to the absolute path of Lean 4.36.0. [The runner](verify.sh) rehashes the [source ledger](sources.txt), replays 18's product and cube checks, compares generated files and logs, tests negative controls, rechecks the browser exports and audits links. Run [18](../18/verify.sh) for the earlier independent proofs.

[The shared native runner](../replay.py) builds the pinned Rust interpreter with the published core stand-in, inverts each judgment individually and rebuilds 20 Lean imports. It removes the single unused unresolved StandardComplexity import in raw generated Lean before checking and comparing the certificate. No historical file is changed.

Open Lab.html locally. Select a charge and walk, move the additional station cost through one, then change a seed in the reconstruction view. Inspect the successive waves and switch to the error coefficients. The tie view compares an independent rounding choice to the coordinated rule. [Browser replay](viewer.py) regenerates the lab from [the template](studio.html), checks parity, mobile width, exports and the measured chords.

[Reading edition](Notes.pdf) · [PDF source](print.py). Rebuild with **python3 -I print.py Notes.pdf** using Pandoc, Inkscape, XeLaTeX, Liberation and DejaVu fonts. Links point to 080f03890. Metadata can vary.
