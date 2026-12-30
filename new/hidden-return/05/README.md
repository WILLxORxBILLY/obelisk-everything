# Hidden history 05 · How many seeds must survive?

[Report with proofs, 18 pages](Report-05.pdf) · [Article](REPORT-05.md) · [Reduction](BARRIER.md) · [Ledger](LEDGER.md) · [Earlier reports](../README.md)

**There is no computable general preparation cutoff.** Even reading the exact rational input cannot provide such a bound. The undecidability proof uses two silent advances and at most two three-valued releases separated by a declared probe inverse. A finite public graph with only silent steps and one final independent read name admits a decision test. In a different fixed family with just one wait, flag probability 1/n forces 6n seeds and 6n² physical states, both sharp for integer n ≥ 2.

## Interactive instrument

Save the [offline HTML](atlas/index.html) and open it locally. Everything needed for display is embedded. The [five plates](atlas/Atlas-05.pdf) form a printable guide. Use the play control, timeline and reverse switch. The purple smoothing curve uses the final diagnostic event, even when that event is private. Gold follows a path of maximal successive conditional predecessor probabilities under that evidence, breaking ties by index. The path is illustrative. It supplies no new controller input.

1. **Rare flags.** Select p = 1/4. Four rows and six relabellings give 24 starting points. Follow each row through four phases for 96 physical states. Every drop touches a flag. The last column repeats the first.
2. **Counter.** Compare halting with an infinite run. The step labels show the ordinary program. Switch the palette control to see the difference between an omitted comparison, a required unequal pair and a fixed event. The elapsed probability can change while all legal pairs retain the same laws on returns.
3. **Zero test.** At counter 4 follow the false split through depths 3 and 4. The fourth advance gives a negative score. Compare the honest proposal. These are linear checks on event probabilities. The overlay shows the encoded curve and last tangent.
4. **Joint law.** Five signs admit every four-sign subtable. At five the requested Gram remains positive semidefinite and the pair prescription fails. The lower graph follows the count of positives in the closest symmetric repair. Knowing the prefix length and this count gives its exact next-bit law. Exposing the whole assignment in this display is an analysis of that witness.
5. **Two targets.** Compare a common fair toggle with an independently sampled second toggle. Both marginals stay fair. Reverse conditioning on the second mark changes the first-mark estimate under reuse.
6. **Earlier controls.** The remaining seven tabs retain [Report 04](../04/README.md)'s inverse triangle, phase split, overlap, anchored delays, pulse, resonance and restored mark. Compare the six-state delayed read at dates three and four. Switch public phase to repeated refusal, or turn on full pulse refresh.

Time and bin together locate the illustrated point on a projected path. The table of initial-point responses is for the current diagnostic. Cost statements concern the named legal interface. Mean conditional variance and the one-test response Gram use the displayed preparation. Rotate the signed chart by dragging or with the angle sliders. The cone and fold plot only the proved coordinates of this binary diagnostic, including boundary points. They supply no transition law.

## Plates and source data

| Figure | Print files | Exact data and computation |
|---|---|---|
| 01 · Public guard and private elapsed mass | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Pair requirements](data/guard.json), [locations](data/device.json), [clock](data/counter.csv), [compiler](compiler.py) |
| 02 · First rejected depth | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Tangent tests](data/tangent.csv), [Lean](proof/Cutoff.lean) |
| 03 · Sharp rare-flag costs | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Prices](data/rare.csv), [witness schedules](data/schedules.json), [Drop](native/Drop.obl) |
| 04 · Proper subsets and whole support | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Sign laws](data/odd.csv), [Rust](checks/independent.rs) |
| 05 · Two targets after keeping | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Tables](data/actor.csv), [Actor](native/Actor.obl) |

[New trajectories](data/traces.json) · [Exact experiments](experiments.py) · [Plot source](plates.py) · [Atlas builder](build.py) · [New panels](panels.js) · [Style](skin.css) · [Shared rendering template](../04/atlas.template.html)

**Guard encoding.** The three keys in guard.json are root, time and aux. A row [u,a,v,d] prescribes a first probe u, its silent inverse, optional advance a (empty, W or Q), then probe v. Each diagonal entry is d/3 and each off-diagonal entry is (1−d)/6. All such tests can be offered together. Node IDs 0, 1 and 2 are palette probes. The two extended menus include the preceding menu without renumbering. The scripts do not authorize undo of W or Q. In device.json a location row gives the time index, auxiliary index, strongest public menu, number of probe names and number of comparisons. The reachable list records every public menu that can actually arrive there. A grid of 9,216 points times six relabellings is used for this witness, with unit probability 1/36. The full emitter table is regenerated on demand in the compiler by bitset operations.

**Trajectory encoding.** The row kernels M and rev run from source to destination in their respective directions. Fields f, b, s give the forecast, final-event likelihood and posterior. Y, response and classes give the bit per state, its probability from each start and its equivalence class by first equal index. The geo columns are signed mean, mean conditional variance, squared radius and centered response energy. Fractions are exact. The inherited phase example uses pairs of rational coefficients for 1 and √3. Decimal labels, geometric projection and binary logarithms are for display.

## Portable verification

From inside the extracted Obelisk-05 folder verify the archive before rebuilding.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 05
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-build-05"
~~~

In the checkout, start here and run the last two commands with a fresh absolute path outside the repository. [Replay](replay.sh) rebuilds the pinned native engine and modules, produces raw and adapted certificates, checks Lean and Rust, reconstructs data and graphics in place, exercises offline Chromium and renders every PDF page. Use [prepare.sh](../checks/prepare.sh) for the exact dependency paths. The portable bundle supplies the pinned source inputs. The checkout also requires the referenced historical Git objects. The native compiler is built with its lockfile. Set CARGO_NET_OFFLINE=true for an offline build with cached crates.

Tested with Python 3.12.14 and [plot/browser packages](../requirements.txt), Rust and Cargo 1.91.1, Lean 4.36.0, Chromium on PATH, Pandoc, XeLaTeX with Latin Modern and [these packages](checks/report.sh), Poppler and Linux command line tools. Browser, toolchains, fonts and Cargo cache are external. Changes to versions or system paths can change rendered and diagnostic bytes. For just the exact Python computations use the adjacent prior reports and run the following here.

~~~sh
python3 -B compiler.py
python3 -B experiments.py
~~~

[Run log](checks/run.log) · [Browser receipt](checks/browser.log) · [Lean dependencies](proof/Cutoff.log) · [Source objects](checks/sources.log)

**Scope.** Raw native certification still exits 2 at the missing StandardComplexity module. The raw outputs are preserved. [The separate check](checks/native.sh) deletes only that import and verifies all 19 adapted claims. The general undecidability and cost proofs are written arguments. The Lean lemmas and finite computational tests cover the components listed in the ledger.
