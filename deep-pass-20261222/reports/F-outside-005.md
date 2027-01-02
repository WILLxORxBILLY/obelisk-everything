# F-outside-005: five outside papers

## What this pack is

It holds the extracted text of five arXiv preprints by outside authors. They were saved in `obelisk-alpha-trajectory-20261220/sources`. It is not project writing. It never mentions Obelisk. So it says nothing about what the algorithm is, and it adds, changes or corrects nothing about it. It also does not show the algorithm being used on any of these problems.

All claims are labelled `unclear`, because the labels have no category for outside human authors. A number like (009) means claim F-outside-005-009. I did not check any proof. Exponents are flattened in the text: "2k − 1" means 2^k − 1.

## The five items

**1. Hayashi, Cheng, Gao (arXiv 2410.16704, October 2024)**
- Problem: the lowest rate of randomness needed to imitate the output of a classical-quantum channel (001).
- Claimed result: for worst-case input the rate is the capacity (002). For a fixed input it is the smallest mutual information among inputs giving the same output (003). Both include strong converses.
- Status: stated as theorems in a preprint. Fully quantum channels are left open (007).
- Later correction: none in the pack. They note their method does not give second-order terms (005).

**2. Morris, Malz (2604.15111, April 2026)**
- Problem: how many logical qubits a "phantom" code can hold. In such a code every in-block CNOT circuit is just a relabelling of physical qubits (008).
- Claimed result: at most log2(n+1), except k=4 (009). An explicit k=4 code breaks the bound (010). Local gates or subsystem codes do not escape it (011). One family is unique among CSS codes of the extreme length (012).
- Status: proofs in a preprint. One group-order step is checked by computer algebra (014). Whether sparse (qLDPC) codes can be phantom is open (015).
- Later correction: none. Item 3 builds on it (031).

**3. He, Tang, Li, Bai, Wang (2607.12948, July 2026)**
- Problem: can phantom CNOTs live with low-weight checks (025)?
- Claimed result: among hypergraph product codes, only the simplex-repetition family is phantom (026). The family was already known (028). Simulations show it beating surface codes under one noise model (029).
- Status: proof plus Monte Carlo benchmarks, preprint. Other constructions are open (030).
- Later correction: none in the pack.

**4. Tarabunga (2606.05066v2, August 2026)**
- Problem: measure and test fermionic non-Gaussianity (016).
- Claimed result: a "bridge degree" that never increases under the free operations (017). Exact conversion is irreversible (018). State designs need about sqrt(n) non-Gaussian gates (019). A two-copy Gaussianity test (020).
- Status: preprint. A size-independent test is only a conjecture (021). The link to classical simulation is open (022).
- Corrections: an earlier version had an error in the proofs of Theorems 2 and 3 (023). Independent work later improved the test's copy bound from n^2 to n (024).

**5. Leone, Bittel (2607.29670, July 2026)**
- Problem: an easily measured non-Gaussianity measure, and the gate cost of designs.
- Claimed result: fermionic entropy is a strong monotone (032), measurable with size-independent copy cost (033). A linear number of doping gates is needed for designs (034, 036). A better tolerant test (037).
- Status: preprint. Another group independently proved the monotonicity theorem (038). Constant-copy testing (039) and the wider family of measures (040) are open.
- This is the latest correction in the pack: it replaces item 4's square-root design bound with a linear one (034, 035). It is a strengthening, not a refutation.

## Contradictions

I saw none between the papers. Their Gaussianity tests use different promises, so their sample bounds are not directly comparable.

## Where the project used these (outside my pack)

I searched the surrounding repo's `.md` files and read excerpts only. These notes are AI-written and I did not recheck them. None of the excerpts says how the algorithm was run.
- 2410.16704: cited as the closest comparison for the project's "S1" counterexample on resolvability (`obelisk-final-20261220/Report.md`, `frontier-audit-20261220/field/Side.md`).
- 2604.15111 and 2607.12948: prior work for the project's "B03a" claim on permutation CNOTs with near-linear distance (`obelisk-final-20261220/Report.md`). That report rates it "Ready", resting on two cited outside theorems. It says the work leaves "Obelisk selection and semantics private".
- 2606.05066: prior work for the project's six-mode purity bound (`frontier-audit-20261220/field/Spin.md`).
- 2607.29670: I found no `.md` citation.

## What I did not read or could not settle

I read every line of the pack. Equations and tables are badly garbled by text extraction, and figures are missing. The PDFs were not opened. I did not check whether newer versions of these papers exist.
