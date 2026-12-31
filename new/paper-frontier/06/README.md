# 06 · Beyond the degree threshold

[Illustrated report · 13 pages](Notes.pdf) · [Print source](print.py) · [Parent map](../README.md) · [04](../04/README.md) · [05 at the branch base](../05/README.md) · [Interactive laboratory](lab.html) · [27 fetched heads](upstream.txt)

**Result.** A constant circuit has limiting cosine $0.704997\ldots$ at $c_*\sqrt N$. The high-degree part is a different question. For the joint zero-outside-minor transfer the worst-case RMS loss on centered tensors is $\exp((0.55225434\ldots+o(1))N)$ at the interior peak. An exact row-slot projector also has a sharp movement barrier. These results limit two proofs. Unrestricted Xu-circuit hardness for fixed $c>c_*$ remains open.

## Claim ledger

| Note | Status and scope | Plate |
|---|---|---|
| [X7](Transfer.md) | Gaussian factorial-weighted Xu transfer and matching operator norm rates. Conditional unrestricted sufficiency at $C_p N^{3/2-2\delta_0}/\log N$ using the manuscript proof budget. The constants are not effective numerical cutoffs here. | [Restriction](cost.svg) |
| [X8](Slots.md) | A fixed block meets 05/B2. Character test, sharp $2r$ movement and $(j)_r$ term lower bound. Larger class for the conditional 04 threshold, including arbitrary types above the active depth. | [Slot checks](Slots.lean) |
| [X9](Walk.md) | Exact first visible tick, reconstruction and a late pairing under the v6 sealed walk. Unchanged totals remain tied under port-respecting actions. | [Propagation](walk.svg) |
| [X10](Wilson.md) | Positive phase representation of **all** matching orders at one coupling with a complex observable. Exponential best second moment for this estimator on typical inputs. No sampler-independent lower bound. | [Wilson](wilson.svg) |
| [X11](Precision.md) | Directed finite enclosures. Exact optimum for Gaussian observation noise and asymptotic scale. | [Noise](noisePlot.svg) |

## Dependencies and distinctions

This is a follow-up on the [Xu version and model](../03/Xu.md), using [04 X4–6](../04/README.md) and [05 B2, B3 and U2](../05/README.md) at commit 92eb7d63008eb073e97ad4c44aa7562cf8cd1c3f. No source manuscript is republished. No priority claim. The literature check included [Shi, Li and Solé on permutation designs](https://arxiv.org/abs/2105.07979v3), a comparison for the distinction between set design conditions and ordered-tuple averaging. The filter here permits signed rational coefficients. The representation arguments use standard branching, Frobenius characteristic, Jacobi–Trudi and Pieri. The Wilson expansion uses ordinary Fourier projection. The 05 area-law theorem on boxes does not apply to this complex.

* A cell has radial and vertical endpoints. A slot labels a factor in a homogeneous polynomial. Row multiplicity counts occurrences of a variable label, whereas endpoint totals add cell weights. The exact distinction is essential to X7.
* $N$ is the side of the allowed rectangle on $2N$ bins. $j$ is the matching size, $\ell=N-j$ the deficit, $m$ an active order local to the transfer in use. The Xu gadget in X7 and the retained variables in X8 are different constructions.
* In X9 $n$ counts bins, $d$ is separation in the prefix array, and a tick uses the added generator at step $1/4$. For the critical Gaussian law the full exact walk history recovers the input, so an unrestricted decoder could compute the permanent after inversion. A linear preprocessing of those profiles is free at affine circuit leaves. It does not confer a permanent oracle on a small circuit. Physical access to the history and actual enactment remain extra assumptions.
* In X10 a positive density is on **bond phases**. A nonnegative cell difference with zero totals must vanish. Measurement accuracy on a fixed sample and drawing a sample from the correct law have different costs.

## Open questions

1. Bound the X7 second moment specifically for circuit outputs carrying a nonnegligible target pairing. Operator-norm extremizers need not be small circuits. Alternatively compress the class sums in X8 without termwise expansion.
2. Characterize the optimal noise amplification of history inversion across all ticks. First visibility has an explicit precision obstruction, even on probability tables.
3. Determine whether another positive sampling law with efficient normalization or a controlled observable improves on X10. The estimator variance is not an impossibility theorem for other access models.

## Reproduction and scope

Run from the parent with [the pinned toolchain instructions](../README.md#reproduction-and-proof-scope), Python 3.12, NumPy 2.3.5, SymPy 1.14.0, Playwright, system Chromium and Lean 4.36.0. Use Bash with LEAN36 set to the absolute executable path.

~~~sh
set -euo pipefail
python3 -I audit.py
python3 -I replay.py Delay
cd 06
sh formal.sh
python3 -I certify.py | diff -u window.json -
python3 -I checks.py | diff -u checks.log -
python3 -I plates.py
# Optional with Inkscape, Pandoc, XeLaTeX and Liberation fonts
python3 -I print.py /tmp/Endpoint06.pdf
git diff --exit-code -- cost.svg noisePlot.svg walk.svg wilson.svg
~~~

* [Formal script](formal.sh) · [Walk](Walk.lean) · [Slots](Slots.lean) · [axioms](lean.log). Nine named results, including the first two ticks at four bins, injectivity of repeated Pascal convolution on prefixes and two list-cardinality lemmas. Uses the pinned PairFold source unmodified. Only propext, Classical.choice and Quot.sound appear. The general analytic, complexity and representation arguments are written mathematics.
* [Native input](Delay.obl) · [receipt](native.json) · [restricted certificate](Delay.cert.lean) · [axioms](cert.log). Original Rust interpreter using the same comparison stand-in. Five judgments and five inverted controls. Raw certificate rejected for the unavailable StandardComplexity import. Removed only that unused import. All six declarations replayed with 20 pinned imports, no sorryAx. The native language receives finite readings, independently recalculated from the walk.
* [Certificate generator](certify.py) · [intervals](window.json) · [independent tests](checks.py) · [output](checks.log). Exact rational cross-checks at three sizes, movement thresholds through six, occupation minima through 16, first-arrival tests through 16 bins, matching counts through four and numerical phase integrals. No finite computation certifies an asymptotic circuit theorem.
* [Browser replay](plates.py) checks 127 initial squares, 20 restrictions, 15 noise cases, 12 Wilson settings and four SVG downloads including mobile page bounds. Download the HTML and open it locally. Controls update the exported view. All commands above passed on the isolated branch.
