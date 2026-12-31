# 08 · When pairings cancel

[Illustrated report · 13 pages](Notes.pdf) · [Print source](print.py) · [Parent index](../README.md) · [07 stationary acquisition](../07-walk/README.md) · [Offline laboratory](lab.html) · [Fetched heads](heads.txt)

**Three atoms cost twelve powers of the bin count in independent binary trials. Four cost sixteen.** With the original installed left cuts and the exact continuous read count, waiting to order $n^2$ changes the early exponential price to a polynomial. For a common design at fixed $Q$, the sharp gap and start exponents are $K(Q)$ and $2K(Q)$. The exponent is exactly the maximum order of simultaneous smooth and alternating cancellation on one integer wall. Its explicit evaluation here stops at four. No claim of literature priority or physical enactment.

## Claim ledger and dependencies

| Note | Claim and proof status | Evidence |
|---|---|---|
| [A](Orders.md) | Integer invariant, three-atom rigidity, four-atom obstruction and growth bounds. Written proofs, with the core three-cycle algebra checked in Lean. | [Signed moments](moment.svg) · [Lean](Six.lean) |
| [B](Upper.md) | A fixed wall witness bounds every permitted time and cut, including rare-event likelihood. Written Fourier and counting proof. | [Paired signal](signal.svg) · [positive transport](signals.py) |
| [C](Lower.md) | Converse for moving supports by scale separation, compactness and heat uniqueness. One-scale shortcut through $Q=9$. Written proof. | [Predecessor result](../07-walk/Sparse.md) |
| [D](Design.md) | Independent acquisition, sharp deadline regimes and adaptive start and tick costs. Written proof with executable rank selection. | [Grid construction](design.py) · [example](example.json) |
| [E](Finite.md) | Exact all-time gaps and earliest full-basis deadlines at 13 sizes, direct positive controls and a finite native test. | [Design plate](basis.svg) · [bases](finite.json) · [search](finite.py) |

The source is [PairFold and fold_intertwines](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/PairFold.lean#L14-L44) with the explicit one-quarter tick. [06/X9](../06/Walk.md) establishes the prefix evolution and the original I/II control. [07/A](../07-walk/Acquisition.md) supplies the rank completion and original user schedule. [07/B](../07-walk/Lattice.md) defines the fresh-start model. A and B supply the obstruction for D. C shows that every other difference must pay at most this exponent. E verifies finite cases independently of the asymptotic constants.

A cut numbered $i$ sums through bin $i$. The Fourier interval length parameter is $k=i+1$. Right-wall offsets count inward from bin $n-1$. Every design uses exactly $(n-1)(n-2)/2$ expectation rows, with $\lceil(n-1)/2\rceil$ left sensors available. The number of starts counts repetitions for inference with known margins. No reconstruction claim uses a joint trajectory, Wilson phases or a permanent instrument.

## Reproduction

Run **bash verify.sh** here in the full checkout with LEAN36 pointing to the Lean 4.36.0 executable and TMPDIR outside the checkout. [Replay](verify.sh) passed with code zero using Python 3.12.14, SymPy 1.14, system Chromium with Playwright, Cargo 1.88 and the [pinned interpreter build](../replay.py). To try a different grid run **python3 -I design.py 8 3 10** with bins, mass denominator and deadline in that order. Enumeration grows quickly. This general construction can miss the finite optimum. The [separate exact search](finite.py) verifies rank, covering and tail bounds before recording any optimum.

* [Lean statement](Six.lean) proves the nonvanishing of the sixth symmetric moment for arbitrary integer labels given the two lower cancellations, distinctness and a mismatched opposite pair. The cycle decomposition and reduction to those hypotheses are written. [Axiom log](lean.log) uses only propext, Classical.choice and Quot.sound. The [07 uniqueness proof](../07-walk/Acquisition.lean) is replayed unchanged.
* [Native trial](Cycles.obl) · [input generator](native.py) · [result](native.json) · [restricted certificate](Cycles.cert.lean) · [log](cert.log). Five judgments and their five inverted controls pass. The pinned comparison stand-in is used. The raw certificate encounters the missing StandardComplexity module. Removing just this unused import gives six checked declarations with 20 pinned imports and no sorryAx.
* [Orders](orders.json) · [time series](signals.json) · [independent checks](checks.py) · [log](checks.log). Positive integer histories are differenced before conversion to floats. The displayed Hellinger values are numerical. [Browser replay](plates.py) checks eight moment views, 54 time windows, 13 basis views, mobile bounds and each SVG download. Open the HTML locally.

## Remaining questions

1. Evaluate $K(5)$ and obtain a general arithmetic formula or a proved bound on the offsets needed in A. The present exact variational characterization uses unbounded integer labels.
2. Determine leading constants and exact optimal schedules beyond E. Neither a single extremal finite pair for all sizes nor a smallest number of separating probes is asserted.
3. Determine which exponents survive simultaneous trajectory measurements, unknown initial margins or relocation of the installed sensors. The right-wall obstruction depends on the prescribed installation.

To regenerate the PDF run `python3 -I print.py Notes.pdf` with Pandoc, Inkscape, XeLaTeX and Liberation fonts. It links to proof commit 0718de0b.
