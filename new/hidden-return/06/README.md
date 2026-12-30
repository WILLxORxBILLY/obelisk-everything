# Hidden return 06 · What can one wait remember?

[22-page report](Report-06.pdf) · [Article](REPORT-06.md) · [Proof appendix](ONE-WAIT.md) · [Evidence ledger](LEDGER.md) · [Series](../README.md)

A single repeatable silent permutation and two reads separated by an actual undo suffice for undecidability. Even the two answers can each be a fair bit on every fixed script. The sharp control is the delay menu. With arbitrary finite transients before the first read, periodic availability from positive delay one admits a finite test. Allowing a separate menu at delay one already permits a counter program.

## Try the experiment

Save the [self-contained atlas](atlas/index.html) and open it locally. The [five plates](atlas/Atlas-06.pdf) print separately. The experiment and legal interface menus choose a law. Play, step or scrub. Reverse shows conditioning on the endpoint law. It grants no inverse command. The graphics share a tick and one possible history under the final diagnostic, with ties broken by the first bin. The selector above the plots changes the future-test weight only in the Gram display.

1. In **One wait**, select date three and scrub to delay two. The elapsed cell is 1/2 within a unit of total mass 1/144. Delay four restores the original 1/8. The upper map uses the full phase. The lower display conditions inside one private unit and groups the fixed grid by threshold.
2. In **Two masks**, drop the second comparison. Its mean product moves to one. The remaining test still passes when the selected event is certain inside the row. The three ticks align potential tests on one support. No three-answer script is introduced.
3. In **Delay rule**, compare a four-cycle, a two-cycle with one exceptional request and a contradictory tail. Delay three exposes the failure of the displayed two-cycle. Delay 1 + P exposes any proposed period P.
4. In **Shared design**, check the two families at calls eight and nine, then give each table a fresh turn. The displayed lower bit records the all-positive prefix of the illustrated schedule. The rank chart uses all products in the indicated degree.
5. In **Batch parity**, compare opposite parities just before and at the last table. The displayed running product is a projection of an initially sampled batch. A command reads address zero in one more table.
6. The [twelve earlier controls](../05/README.md) include the original program and false split, signed odd ring, observer overlap, refusal, bounded and unbounded delayed reads, pulse, resonance and retained stop.

The lower graphs show the particular projections stated in each caption. They can contain private data. The projected Markov kernels and the pictured time index need not form an executable closed device. The supplied law alone determines forward and reverse probabilities. The signed chart has a draggable meridian and an optional folded view. It uses the signed compression identity in §14.

## Plates and exact sources

| Plate | Files | Calculations |
|---|---|---|
| 01 · Clock | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Elapsed grid](data/elapsed.json) · [Compiler](clock.py) · [Device](data/clock.json) · [Guard](data/guard.json) |
| 02 · Conditional test | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Atoms](data/masks.json) · [Lean](proof/OneWait.lean) · [Binary version](binary.py) · [Encoding](data/binary.json) |
| 03 · Delay | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Targets](data/lags.json) · [Solver](decide.py) · [Primal and dual results](data/decisions.json) |
| 04 · Shared designs | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [All 512 probabilities per law](data/designs.json) · [Exact controls](experiments.py) |
| 05 · Finite parity | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Means](data/parity.json) · [Native control](native/Parity.obl) |

[Exact new paths](data/paths.json) · [Plot source](plates.py) · [HTML builder](build.py) · [New panels](panels.js) · [Earlier rendering base](../05/atlas/index.html)

## Decode the certificates

**Guard.** In guard.json all applies at every first date. Initial adds requests at zero only. A row [a,k,b,d] gives a first probe a, silent compulsory inverse, k waits and probe b. Empty k means zero, 1 is exactly one and * is every nonnegative delay. The three diagonal cells each have probability d/3 and the six off-diagonal cells each have probability (1−d)/6. For the fair variant, binary.expand emits the menu, first name, same delay code, second name and six times binary agreement. Probe zero is G. The 718,741 records include the local encoding constraints. No probe name grants an inverse wait.

**Device.** Each bit position in a triple in clock.py encodes an atom's palette label. Six common relabellings complete the color table. At a date with fewer probe names, unused names can be assigned an arbitrary color. There are 4 phases, 4 rows, 2,304 grid sites per row and a spare binary sign. The four digests use the ordered triples of little-endian bitsets at each phase before interning. [Audit](audit.py) emits both devices as compact scratch binaries. [Independent Rust](checks/independent.rs) checks the partitions and all reachable comparisons using those bytes.

**Solver.** Use solve(B,A,D,names,colors,requests) in decide.py with nonnegative transient B and positive periods A,D. Requests use rational probabilities and a list of cylinder indicators. The docstring defines the slots. Supply the whole finite menu including zero cells. A witness lists flattened phase-major tables and weights. A separator lists original row indices including normalization at zero, first and lag residues or representatives, and signed coefficients. The finite solver starts after period detection. The rational matrix extension is proved in §3.

**Observer controls.** Table transcripts are in lexicographic order with minus first. The design row signs give membership. In paths.json the row kernels M and rev are directed forward and backward respectively. The fields f, b, s give the forecast, likelihood of terminal evidence and posterior. Y, response and classes give the diagnostic, its probability from each starting point and the corresponding one-test partition. The four geo values are signed mean, conditional variance averaged over the record, squared radius and centered response energy. Stored rational values are exact. Plotting, logs, entropy labels and browser diagnostics use floating point.

## Portable verification

From the extracted Obelisk-06 folder, with a fresh scratch destination, run

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 06
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-build-06"
sha256sum --quiet -c SHA256SUMS
~~~

In a checkout begin inside 06 with the last three commands and a fresh absolute scratch path outside the repository. [Replay](replay.sh) builds the pinned native engine, checks the original and new Lean files, reconstructs the test data, compiles the independent Rust program, regenerates both PDFs and the standalone atlas, runs offline browser tests and renders every page. The ZIP contains the pinned source inputs used by [prepare.sh](../checks/prepare.sh). It requires no repository access. Toolchains, fonts, browser and Cargo cache remain external. Use CARGO_NET_OFFLINE=true when locked crates are cached.

Tested with Python 3.12.14, the [plotting and browser packages](../requirements.txt), Rust and Cargo 1.91.1, Lean 4.36.0, Chromium on PATH, Pandoc, XeLaTeX with Latin Modern and [these packages](checks/report.sh), Poppler and Linux command line tools. Other versions may change generated bytes. To rerun just the exact Python work in this directory use

~~~sh
mkdir -p /tmp/one-wait-check
python3 -B audit.py /tmp/one-wait-check
python3 -B binary.py
python3 -B decide.py
python3 -B experiments.py
~~~

[Run receipt](checks/run.log) · [Browser tests](checks/browser.log) · [Original Lean](proof/Original.log) · [One wait](proof/OneWait.log) · [Flow equations](proof/Flow.log) · [Source pins](checks/sources.log)

**Verification limit.** The historical native certifier exits 2 because it imports missing StandardComplexity. Raw outputs are preserved. The independent Lean step deletes just the unused import and checks all 21 generated claims. The general proofs are written with formal and exact finite controls described in the ledger.
