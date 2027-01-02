# Verification and cost ledger

[Exact output](evidence/replay.txt) · [Source objects](evidence/sources.tsv) · [Native evidence](evidence/native.json) · [Movement counts](evidence/memory.json)

Use a case-sensitive filesystem. The replay uses Python 3.12, Lean 4.36 with Std, CadQuery, Chromium, Python Playwright, PyMuPDF, Pandoc, XeLaTeX, fancyhdr and titlesec. The pinned compiler uses Rust and Cargo 1.90 and its repository core stand-in. External dependencies and compatible fonts are necessary. The full archive contains the pinned source trees and previous mathematical fixtures. In the archive run

~~~bash
cd Obelisk-elementary-occurrence
sha256sum --quiet -c BUNDLE.sha256
(cd compiler/w/fundamental/rust && cargo build --release --locked)
export B="$PWD/compiler/w/fundamental/rust/target/release/obelisk-lang"
cd new/elementary-occurrence
sha256sum --quiet -c SHA256SUMS
bash replay.sh
~~~

Within the original checkout use native-build.sh with an absolute new directory for a fresh build and export its printed B. To make an archive from the committed tree use python3 bundle.py with an unused archive path. It needs the pinned git objects. The sibling encounter-boundary tables in evidence/sources.tsv are the only parent inputs for the new mathematical replay.

## Checks and limitations

* **Lean** checks 13 results. They cover the two-port axioms, symmetry, occurrence independence, the ternary identities, the single signed numerator control, the abstract packing extraction theorem and its converse, the common-fixed-space composition rule, and the group detector obstruction. The log lists used axioms. No sorry, native_decide, custom postulate or warning. The infinite cylinder model, representation, adaptive bounds and general group census use written arguments and supplemental checks outside Lean.
* **native.py** passes each of six models to the actual Rust interpreter. It checks the input hash, 41 judgments at exit zero, then 41 single reversed judgments with exactly the intended failure and exit two. The two-source model rows are explicit extensions, never discovered flags. Chart.obl produces 3,840 comparisons. Host code checks all 7,680 edges against those readings. Returns.obl derives full motion bits from successive coordinate differences and uses covers. The four constructed .obl files are regenerated alongside the two minimal handwritten controls.
* **study.py** tests all weights on the finite region algebras of 6 binary cells and 4 order-eight cells against every set partition, 74,432 tests. Independent membership and signed multiplication checks operate on every parent choice. Both ordered tables use 1,680 words. Branch closure is checked for every actor and input. Prefixes up through depth 5 and their next refinements are evaluated. The infinite result follows by induction. A depth d uniform expansion takes exactly 7^d leaf actions, with (7^d minus 1)/6 internal replacements. A streamed traversal takes a stack linear in d and a fixed table, with the parent's four additional adaptive comparisons per internal selection if addressing an unknown stable input that way. This is a conditional cost, with no gratis access to a physical recipient.
* **memory.py** independently generates the complete reachable monoid for ranks two and four and calculates the general formula with exact integers. Each binary subspace occurs once by its unique reduced row echelon basis, allowing free entries only to the right of each pivot outside pivot columns. The charged test spans the charged members by incremental XOR. The loop sees 417,199 spaces and scans at most 256 grades each. This is one finite preprocessing bill. A dictionary of the resulting 340,699 allowed spans can be stored or regenerated for coding. Storing their 8 by 8 padded binary bases naively costs 21,804,736 bits plus indexing. The optimal 19-bit payload excludes that expense. Keeping a basis and matrix online and updating by elimination uses quadratic working bits and at most cubic binary operations per supplied map in general rank. This does not recover missing maps or bound how many are supplied.
* **render.py** exercises every probe prefix, sign order, movement column and input. It verifies SVG XML, diagram text bounds, failed substitutions and narrow layout. Printed text and every rendered pixel of both PDFs are compared in replay. The STEP assembly is reimported and checked for volume, solid validity and all encoded counts. Regenerating with python3 cad.py can change the export timestamp. The dimensions are illustrative.
* The local and published tests require exit zero for the full script. Receipt hashes cover the artifacts. Browser automation validates a self-contained mathematical artifact. No site publication, real measurement, hardware execution, occurrence log or independent source binding is part of the evidence.

Finite partitions, ultrafilters, symplectic basis extension, Gaussian counts, graph colouring and orbit-stabilizer are established methods. No external priority claim is made. See HANDOFF.md for related Obelisk work.
