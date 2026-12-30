# Hidden return 09 · How few probes suffice?

[28-page report](Report-09.pdf) · [Article](REPORT-09.md) · [Offline atlas](atlas/index.html) · [Static plates](atlas/Atlas-09.pdf) · [Ledger](LEDGER.md) · [Series](../README.md)

**One exceptional directed pair is the exact threshold** for RE-completeness with the constant tail and enough binary probe names. The pair may be a sure copy. An exceptional self pair alone is decidable. Binary name count remains open. The two bounds on the minimum are **3 to 496** with unrestricted steps and **4 to 540** with one exceptional pair. A cap on the number of starting seeds suffices for a decision.

Read [A · Combining copies and deciding three names](SINGLE.md), [B · Counted compiler](COMPACT.md) and [C · Recording regular occurrence languages](EXTERIOR.md). A physical recorder has its own specification. It can fail even on two distinct spellings per length when the read device would be free to ignore both spellings.

## Explore the atlas

Download the [HTML](atlas/index.html) and open locally. All data are embedded. Choose a system, play or drag the date slider and select forward or conditional reverse. The trajectory, diagnostic, posterior, uncertainty and resource panel refer to that selection. The graph explicitly describes its projected variables. A diagnostic may inspect a hidden coordinate for analysis. The actual protocol releases only its declared answers.

1. **One comparison** starts at delay one. Remove the first transfer. The routed comparison still passes. Two orange cells reveal which seeds escaped. A slipped undo breaks the comparison even with both transfers.
2. **Small menus** alternates two columns from a rational mixture. Switch to the conflict to see why the forced BC law misses the request. In the quarter turn, two exceptional steps require four dates on only two starting points.
3. **Probe budget** lists the price of replacing six steps by one. The trace follows a selected machine row for an example input. Change menus to see the two counts and sample prefixes.
4. **Finite recorder** follows two sequences of whole words as their exponent changes. Five points last through exponent five. At six both routes land at point three. Try seven points and advance to twelve.
5. **Occurrences** shows the largest spelling count within each effect class. Tick seven means eight letters. The lower diagnostic uses a separate illustrative law uniform on successful ten-letter words at a fixed start. Its first tick sets the repeat indicator to zero.
6. All [26 previous experiments](../08/README.md) remain available. The rotatable 3D view uses the signed diagnostic identity with a supplied law. No geometric embedding of the machine or of the ordered trace has been assumed.

| Plate | Static files | Data and computation |
|---|---|---|
| 01 · Decision intervals | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Totals](data/counts.json) · [Compiler](menu.py) |
| 02 · Signed transfer | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Cells](data/demo.json) · [Lean](proof/Merge.lean) |
| 03 · Cut bound | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Witness](data/cut.json) · [Decisions](data/decisions.json) · [Exact solver](decide.py) |
| 04 · First collision | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Permutations](data/rays.json) · [Separators](records.py) |
| 05 · Complete effect | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Counts](data/histories.json) · [Rust control](checks/verify.rs) |

[Static builder](plates.py) · [Path generator](experiments.py) · [Atlas builder](build.py) · [Panels](panels.js) · [Paths](data/paths.json) · [Browser checks](checks/browser.py)

## Use the reduction

[encode.py](encode.py) accepts a JSON list of instructions. Registers start at zero. Addresses are zero-based instruction indices. Opcodes 1 and 2 increment A or B and take one destination. Opcodes 3 and 4 test A or B with a zero destination then a positive destination, decrementing on the positive branch. Opcode 5 halts. Run from this directory with a fresh scratch output name.

~~~sh
printf '[[5]]\n' > /tmp/obl09-halt.json
python3 encode.py /tmp/obl09-halt.json
python3 encode.py /tmp/obl09-halt.json --expand /tmp/obl09-halt-pairs.json
python3 encode.py --test
~~~

The default is the single-step menu. Add `--direct` for six steps. The hexadecimal program integer determines the sole parameter by B1. Exact expansion may be enormous even for a short program. The compiler is effective without an efficiency claim. [Tests](checks/encoding.log) include all address lists through three instructions. [Emitted direct](data/menu.json) and [combined](data/single.json) files use integer input 5, a short interpreter example. The canonical one-instruction halt including sentinel is 35. Each comparison row lists the zero-based first probe, gap code, second probe and exact sign product mean. Codes 0 and 1 denote exactly those gaps. A star covers every gap. Use the four-cell formula in §1.

[Program](data/program.json) gives edges, locations, signed rows, duplicates and copies. [Layout](data/layout.json) gives calendar triangles, reference sharing, slot routing and the merge tree. [Balances](data/balances.json) describes each compiled inequality. [Traces](data/traces.json) include bounded prefixes. [Histories](data/histories.json) indexes rank, length minus one and codimension, giving effect count, minimum, maximum and total spelling counts. All numerical proof checks use exact arithmetic. Display values in the HTML may be rounded.

For three names and one exception use `decide.one`. For a specified maximum seed count use `decide.cap`. Pass local, step and tail lists of triples (first index, second index, rational correlation). One returns a finite mixture or a separating dual. Cap returns a finite witness or None. A cap rejection concerns that cap only. [records.rays](records.py) takes two already disjoint rays as six tuples of signed generator numbers plus optional positive involution indices. It reports collisions or finite separating moduli for synchronized pairs. Appendix C gives the outer automaton algorithm in proof form.

## Portable replay

From the extracted Obelisk-09 directory, choose a fresh absolute scratch path outside the archive.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 09
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-build-09"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Packaging](../checks/package09.py) includes the previous series and pinned source dependencies. No Git checkout is needed to replay the archive. The tested stack is Python 3.12.14 with [requirements](../requirements.txt), Chromium 156 on PATH, Lean 4.36.0, Rust and Cargo 1.91.1 with the locked crates, Pandoc, XeLaTeX with Latin Modern and [listed packages](checks/report.sh), Poppler and standard Linux tools. With a cached registry use CARGO_NET_OFFLINE=true. Toolchain paths, versions and fonts can affect output bytes.

[Replay](replay.sh) builds dependencies outside the study, checks exact baselines 06–08 in scratch, regenerates data and proofs, builds both PDFs and HTML, tests the atlas offline and rasterizes the pages. The original certifier exits 2 at a missing StandardComplexity import. We retain that output and remove just that import for the generated Lean checks. See [ledger](LEDGER.md), [run](checks/run.log), [browser](checks/browser.log) and [pins](checks/sources.log).
