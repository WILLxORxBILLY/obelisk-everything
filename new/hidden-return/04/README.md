# Hidden history 04 · When can a controller undo?

[Illustrated report, 18 pages](Report-04.pdf) · [Main argument](REPORT-04.md) · [Proof appendix](COMPLETION.md) · [Evidence ledger](LEDGER.md) · [Earlier reports](../README.md)

**Two fair reads are enough to test the difference between a genuine inverse and a separately named return command.** On a clock with a fixed initial read, asking for independence at delays 1 through H forces at least H + 2 physical states. At equality even a device allowed a biased start must use uniform weights. Six states suffice at H = 3. For arbitrary released menus see Theorems 04.2–04.5, including the exact minimum over completions and the finite decision test with bounded preparation support.

## Use the instrument

Save the [self-contained atlas](atlas/index.html) and open it locally. It needs no network or server. Play, step, reverse the conditional view, scrub the timeline or rotate the signed chart by dragging. The [five printable plates](atlas/Atlas-04.pdf) have SVG and PNG exports below.

1. **Three probes.** Ask for perfect opposition after undo, then change to the separate return. At equality probability 1/4 the Gram passes but the joint law fails. At 1/3 inspect the six triples. Change the pair and keep the same preparation. In the impossible cases the trajectory illustrates the closest fair symmetric repair.
2. **Four states.** Compare both public marks and phase, the mark alone, blank sinks and repeated public refusals. The graph shows the supplied four-point fixture or its irreversible refusal target. The cost is for the selected legal tests. An unused completion edge confers no right to make a call.
3. **Overlap.** Compare the open middle entry with a visible unavailable flag. The right-hand indicator in the graph is a diagnostic overlay.
4. **Two reads.** A tick combines the initial read and return. Wait dates start after it. With the six-state construction, delay three is the last demand and delay four already has error 1/4. Compare the seven-date register at its echo and the four-state separate exchange. The second read is evaluated at the selected delay, once per experiment.
5. **Pulse.** Use the record-dependent command or a fixed policy. Vary the error law. At tick six with interior noise the full switch menu gives 300 observer records. The graph follows just one policy.
6. **Resonance.** Toggle U and V and change the initial perturbation. The strips compare the two laws on the full four-past experiment. The phase path is conditional on initial past 00. The question of realizing just the required stop laws has a different price from the stochastic source.
7. **Reuse.** Compare repeated turns on the original actor with independent redraws. The sharp TV statements use the supremum over all finite transcript lengths.

Gold follows one possible path, taking the first maximum at the final posterior and successive conditional predecessors. Teal gives the forecast and violet uses just the final diagnostic event. A labelled bit can be private. Neither the evidence nor the illustrated path is fed back to the device. In the pulse policy the actual current sign is supplied before dispatch. The one-test partition and Gram depend on the displayed question. The resource comparison uses the whole contract indicated in that tab. The geometric chart uses the current rotor record for pulse and the constant record elsewhere. It does not identify a physical trajectory from a group of predictive classes.

## Figure and data index

| Plate | Exports | Exact inputs |
|---|---|---|
| 01 · Two live points and a missing inverse | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Menus and colors](data/menus.json), [census](data/census.csv), [Doors](native/Doors.obl) |
| 02 · Pairwise agreement and odd rings | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Rings](data/rings.csv), [assignments](data/seeds.json), [optimal plans](data/plans.json), [Triangle](native/Triangle.obl) |
| 03 · Seven dates and an echo | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Registers](data/clocks.json), [pair counts](data/clocks.csv), [endpoint census](data/endpoint.csv), [Delay](native/Delay.obl) |
| 04 · Forward policy and reverse conditioning | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Paths](data/paths.json), [pulse laws](data/pulse.csv), [observer](../02/data/memory.csv) |
| 05 · Resonance and actual reuse | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Phase](../03/data/phase.csv), [sampled contrasts](data/alias.csv), [stream errors](data/streams.csv), [survivor sets](data/ledgers.json) |

[Plot generator](plates.py) · [Path generator](paths.py) · [HTML source](atlas.template.html) · [Builder](build.py) · [Browser test](checks/browser.py)

In paths.json, M and rev are arrays of row kernels, indexed by source then destination in their own direction. The paper acts on column populations. The f, b and s fields store forecast, final-event likelihood and smoothed law. Y, response and classes give the diagnostic bit, one-probability by initial point and first equal row. The geo columns are signed mean, mean conditional sign variance, squared radius and centered response energy. Rational strings are exact. A vertical bar separates rational coefficients of 1 and √3. In alias.csv the two space-separated integers give those coefficients for **three times** the indicated factor. Display geometry and logarithms are floating point. The exact checks use no sampling.

## Replay

Verify a fresh extraction from inside Obelisk-04 before rebuilding. No Git repository is needed there.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 04
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-build-04"
~~~

In the checkout start in this 04 directory and use the last two commands, with a fresh absolute scratch path outside the repository. Rebuilding updates the local generated files in place. The [pinned compiler sources](../checks/engine.sha256) and [module inputs](../checks/modules.txt) are included in the archive. A checkout also needs the historical Git objects used by [prepare.sh](../checks/prepare.sh).

The replay used Python 3.12.14 with [plot and browser requirements](../requirements.txt), Chromium on PATH, Rust and Cargo 1.91.1, Lean 4.36.0, Pandoc, XeLaTeX with Latin Modern and the packages in [report.sh](checks/report.sh), Poppler and Linux command line tools. It works with CARGO_NET_OFFLINE=true if the locked crates are cached. System SDKs, fonts, toolchains, browser and registry cache are external. Different versions can affect rendering or diagnostics.

For the exact Python controls alone, run in this directory with the adjacent 02 and 03 folders present.

~~~sh
for file in plans controls ledgers streams endpoint paths
do
  python3 -B "$file.py"
done
~~~

[Replay script](replay.sh) · [Run log](checks/run.log) · [Browser receipt](checks/browser.log) · [Lean output](proof/Partial.log) · [Source objects](checks/sources.log)

**Certificate boundary.** Raw certification exits 2 at the unavailable StandardComplexity module. The [check](checks/native.sh) requires this failure, archives the raw source and log and removes only that import in a separate checked copy. The three copies verify 23 claims. Nine independent Lean lemmas check without placeholders. General completion, transport, compactness and the uniform-weight endpoint have written proofs.
