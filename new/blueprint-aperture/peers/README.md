# 07 · Reading the PairFold walk

[Illustrated report · 13 pages](Notes.pdf) · [Print source](print.py) · [Research index](../README.md) · [Offline lab](lab.html) · [Interchange and peers](PEERS.md) · [Initial heads](heads.txt) · [Refresh](peers.txt)

**Decision.** If four ticks are mandatory on six bins and locations are negotiable, use 023 / 02 / 023 / 23 for the best minimum singular value with three fixed cuts. Where 012 is installed, changing only the final group from 01 to 12 already improves conditioning. For two atoms with a flexible deadline, read the left center at the peak of the last corner and one tick earlier. At 15 bins this moves the critical measurement from tick 13 to tick 37. These changes require an acquisition contract that permits the new times and addresses.

## Proof and claim ledger

| Note | Scope | Evidence |
|---|---|---|
| [A · Stationary theorem](Acquisition.md) | User's path-polynomial argument verified. Independent shortest-path proof. Exactly $r=m(m-1)/2$ readings, $\lceil m/2\rceil$ installed and deadline $m-1$ for $m=n-1\ge2$. | [Lean](Acquisition.lean) · [moments](moments.py) · [cut solver](pairfold.py) |
| [B · Early price](Lattice.md) | Fixed integer $Q\ge2$, early schedule A. Sharp exponential rates for precision and fresh Bernoulli starts. | Written proof · [discrete witnesses](bench.json) |
| [C · Optimal two-atom timing](Delay.md) | All-time sharp gap, $4\log_2 n+O(1)$ fractional bits and $\Theta(n^8)$ independent binary starts. | Written proof · [14 exact maxima](late.json) · [timing plate](timePlot.svg) |
| [D · Larger fixed lattices](Sparse.md) | Polynomial separation after delay with the same number of readings, same left installation and full continuous rank. | Written proof · [basis selection](late.py) |
| [E · Conditioning](Inverse.md) | Exact Gram prescription, sharp linear prediction, finite optima and exponential continuous obstruction. | [Design](designPlot.svg) · [prices](pricePlot.svg) · [integer certificates](bench.py) |

[06/X9](../06/Walk.md) supplies the physical step, lifted prefix dynamics and substitution controls. A gives a basis for E and the exchange in D. B defines the noise and lattice models used by C and D. C supplies their lower bounds with no deadline. E uses $X=2H$ and physical probability units. Initial margins are exact inputs. These derivations concern the specified dynamics and read access. There is no inference of physical implementation from logical uniqueness and no claim of literature priority.

## Verification

From this folder in the full repository, with the peer commits fetched, run **bash verify.sh**. Set LEAN36 to the absolute Lean 4.36.0 executable. Use a temporary directory outside the checkout for TMPDIR. [Script](verify.sh) completed with exit status zero at the proof checkpoint. It uses Python 3.12.14, NumPy 2.3.5, SymPy 1.14.0, Playwright with system Chromium, Cargo 1.88.0 and the [parent pinned build](../replay.py).

* [Acquisition.lean](Acquisition.lean) proves uniqueness for all rational symmetric padded arrays with equal initial diagonal and matching sampled prefix histories. It checks the division-free node elimination, time mask, count and capacity implication. [Axiom log](lean.log) has only propext, Classical.choice and Quot.sound. The source-to-prefix calculation, general adaptive lower bound, analytic and statistical theorems are written proofs. The original [generator-level four-bin proof](../06/Walk.lean) is also replayed.
* [Checks](checks.py) and [results](checks.log) compare two decoders, determinants, sine matrices, full positive walks and worst-case witnesses. [Exact design search](bench.py) proves finite enclosures and optima. [Timing search](late.py) bounds every later time by the maximum principle and extends the probes by exact pivoting. [Lab tests](plates.py) cover 679 squares, 14 peaks, 72 error settings, ten price selections, mobile bounds and all three SVG downloads. Download the self-contained HTML and open locally.
* [Generated native trial](trial.py) feeds [Taps.obl](Taps.obl) the nonzero bits of ten responses on zero and ten single-square directions. The first three ticks and the final tick separately fail the corner predicate. The history identifies every tested direction. [Native result](native.json) and five inverted controls replay with the pinned comparison stand-in. The raw certificate encounters the unavailable StandardComplexity import. Removing only this unused import yields [six checked declarations](Taps.cert.lean) with [axioms](cert.log), 20 pinned imports and no sorryAx. The finite partition test has a smaller scope than the rational theorem.

## Remaining questions

1. Determine the optimal polynomial powers of separation and adaptive sample cost for fixed $Q\ge3$ and the shortest horizon that attains them. The constants in D grow with $Q$.
2. Find the asymptotic smallest singular value for the specific left installation and optimal installed placements. E gives exact finite answers and exponential bounds for the free-location optimum.
3. Price joint trajectory or multiple simultaneous binary readings and imperfect initial margins. They change the experiment. No additional Wilson or permanent sensor was used.

Regenerate the linked report with `python3 -I print.py Notes.pdf` using Inkscape, Pandoc, XeLaTeX and Liberation fonts. The PDF pins source links to 3e06954d.
