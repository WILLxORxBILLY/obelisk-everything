# Hidden return 10 · Three probes and one clock

[Report · 21 pages](Report-10.pdf) · [Article](REPORT-10.md) · [Interactive atlas](atlas/index.html) · [Six plates](atlas/Atlas-10.pdf) · [Ledger](LEDGER.md) · [Full series](../README.md)

**Four directed step positions admit a sharp common period of twelve. Five can force eighteen.** The smallest step count for failure of the twelve-date test is therefore five. This is a threshold for a particular cutoff. The decision question for unrestricted three-name inputs with one cross tail is still open.

Read [Appendix A](CUTOFF.md) for the decision theorem, [Appendix B](SHARP.md) for the exact lag and order examples, and [Appendix C](FULL.md) for the amplitude bounds and the robust order-eighteen obstruction. The endpoint comparison AC is the only tail. All tests use a common preparation and compulsory same-point restoration between the two releases.

## Try the atlas

Open the [single HTML file](atlas/index.html) locally. Choose a study and a variant. Play, reverse the display or drag the date. Gold follows one diagnostic history. The word strip uses a specified component and phase. The requested correlations refer to the entire law, including the undisplayed phases. The diagnostic and signed 3D projection below do not supply extra answers to the running device.

1. **Fifth step** starts at the order-eighteen experiment. Remove any step to see a shorter plan with every other requested entry fixed. The lower bound uses all five.
2. **Order 16** compares exact maxima for nine lengths on one equal-magnitude ray. Length ten beats every length from eleven through fifteen.
3. **Hidden lag** starts at the last passing lag for radius two. Advance one date, then try a longer radius. Each radius uses a different rational target.
4. **Order 12** tracks the three- and four-date components of a single permutation. Their phases first return together after twelve waits.
5. **Step menus** identifies positions by digit. Compare menus 3468 and 6789, then try 456789 with an arbitrary or zero tail. Gray or omitted hypotheses never count as impossibility.
6. **Sign rays** gives one representative of each result. The first has an unresolved interval. Display rounding never determines a verdict.

All [31 earlier studies](../09/README.md) remain available. [Browser tests](checks/browser.py) cover 184 paths and 1,210 ticks per width, including reverse conditioning, narrow display and the timer.

| Plate | Print and web | Underlying data |
|---|---|---|
| 01 · Equal magnitudes | [PNG](atlas/01.png) · [SVG](atlas/01.svg) | [Plans and forms](data/orders.json) |
| 02 · Menu coverage | [PNG](atlas/02.png) · [SVG](atlas/02.svg) | [Every step subset](data/summary.json) |
| 03 · Shared clock | [PNG](atlas/03.png) · [SVG](atlas/03.svg) | [Signed word mixture](data/order.json) |
| 04 · Lag failure | [PNG](atlas/04.png) · [SVG](atlas/04.svg) | [Words and lags](data/turn.json) |
| 05 · Sign rays | [PNG](atlas/05.png) · [SVG](atlas/05.svg) | [Bounds and counts](data/limits.json) |
| 06 · Fifth step | [PNG](atlas/06.png) · [SVG](atlas/06.svg) | [Lower forms](data/five.json) · [Deletion controls](data/deletions.json) |

[Plot source](plates.py) · [Phase projections](experiments.py) · [Diagnostic data](data/paths.json) · [Atlas builder](build.py) · [Display logic](panels.js)

## Exact decisions

Run from this directory. Supply a JSON list of ten rational sign product means in the order below. Use integers or quoted fractions. The tail entry is required. Use null for a missing request. Check the fair whole-pair interface, including any redundant rows, before calling the solver. The input is already saturated.

| 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|
| AC | AB | CB | BB′ | AA′ | CC′ | AB′ | CB′ | BA′ | BC′ |

~~~sh
python3 verify.py
python3 decide.py '["1/5",0,0,"3/5","-3/5",null,"2/5",null,"-2/5",null]'
python3 decide.py '["-110/993","5/331","128/993","290/993","-160/331",null,"-308/993",null,"425/993","-575/993"]'
python3 period.py '[0,null,null,null,null,null,0,null,null,null]' --promise 1
python3 period.py '[0,null,null,null,null,null,0,null,null,null]' --period 2
~~~

The first decision excludes every finite order. The second emits the exact order-eighteen plan. The last two demonstrate a supplied margin or a fixed period on one unrestricted cross step with zero endpoint tail.

[decide.py](decide.py) returns a plan, an exclusion or **outside templates**. An uncovered case is inconclusive. Each positive plan consists of a mixture weight and a list of rows of the form (conditional weight, A word, C word, B word). Draw a common uniform phase and sign for the selected triple. The point count charges disjoint copies, even when states could be shared. Unless a minimum is explicitly certified, a returned order is an upper bound. For a linear program dual, the first row is normalization and each subsequent row is one plus the chosen correlation. A cut uses its constant term followed by the ten coefficients.

[period.py](period.py) enumerates the full cyclic test. It is exponential even when the input describes a tiny experiment. Use small lengths for interactive work. A fixed-length rejection does not decide larger lengths. Only use the promise option when the joint margin in [§5](REPORT-10.md) is known for any feasible answer. This option does not infer a margin from positive cells.

## Portable replay

From the extracted Obelisk-10 folder, use a fresh absolute scratch directory outside the archive.

~~~sh
sha256sum --quiet -c BUNDLE.sha256
sha256sum --quiet -c SHA256SUMS
cd 10
sha256sum --quiet -c SHA256SUMS
sh replay.sh "$PWD/../../fresh-10"
sha256sum --quiet -c SHA256SUMS
cd ..
sha256sum --quiet -c BUNDLE.sha256
~~~

[Packaging](../checks/package10.py) includes the previous series and pinned source dependencies. No checkout is needed. Tested on Python 3.12.14 with [requirements](../requirements.txt), Chromium 156 on PATH, Lean 4.36.0, Rust and Cargo 1.91.1 with the locked crates, Pandoc, XeLaTeX with Latin Modern and [these packages](checks/report.sh), Poppler and standard Linux tools. Use CARGO_NET_OFFLINE=true with the cached registry. Paths, tool versions and fonts can affect generated bytes. Run Python with assertions enabled.

The [replay](replay.sh) rebuilds pinned dependencies, reruns baselines 06–09 separately, checks the supplied rational proof objects, regenerates the data and figures, tests the HTML offline and rasterizes both PDFs. Archived native certification encounters the missing StandardComplexity import. The raw rejection is retained alongside a rerun deleting just that import. See [scope and verification](LEDGER.md).
