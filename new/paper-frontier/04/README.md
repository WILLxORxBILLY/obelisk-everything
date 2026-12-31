# 04 · Amplitude in the endpoint kernel

[Nine-page PDF](Notes.pdf) · [Print source](print.py) · [Living index](../README.md) · [Spectrum](Spectrum.md) · [Circuit transfer](Transfer.md) · [Geometry](Geometry.md) · [Interactive lab](lab.html) · [Spectrum plate](mass.svg) · [Fibre plate](fibre.svg) · [25 branch heads](upstream.txt)

31 December 2026. Follow-up to [X3](../03/Cells.md). The sharp amplitude is $1.604301090316496\sqrt N$ for the loss of endpoint-only correlation and the change of the optimal low-degree approximation. It also controls a class of circuit sums conditional on Xu. **Sharp hardness for unrestricted circuits is unresolved.**

| Entry | Dependency and conclusion | Status |
|---|---|---|
| X4 | X3 rectangle, complex Wick contraction and two saddles. Exact recurrence, limiting masses, optimal cosine and necessary amplitude for unrestricted hardness. | Written proof. Finite checks and numerical limits below. |
| X5 | X4, a displaced product, a one-mode contraction and a spectral projection, then [Xu Thm 1.1](../03/Xu.md). Sharp transition under a bound on the number of eigenvalues in the output. Improved unrestricted sufficient range. | Conditional written argument. No independent certification of the external circuit theorem. |
| X6 | Endpoint kernel and the second-order reading. Positive table envelope, orientation loss, failure under mixing. | Written proof, finite Lean and native checks. Independent of Xu. |

## Dictionary and provenance

* $N$ is the rectangle side, $2N$ the number of bins, $j$ the matching size. $PXP$ is orthogonal centering on the rectangle. $A_j$ is a sum of minors of $P$, $b_j$ the retained norm fraction, $w_j^2$ the energy of the corresponding term after dividing the whole permanent by $(2N)!$.
* A slot is a tensor position in a homogeneous polynomial. Its row and column labels are indices of a variable. A transposition of two row slots changes a pairing. It does not physically swap two cell weights. Separate symmetry is stronger than simultaneous slot symmetry. Neither is the geometric endpoint map.
* [Paper and version record](../03/Xu.md) · [hashes](../03/sha256.txt). The calculations here are follow-up derivations, with no priority claim. A targeted literature search found earlier use of the centered elementary symmetric functions in [Smith and Wilkin, Exact Eigenstates for Repulsive Bosons in Two Dimensions](https://arxiv.org/abs/cond-mat/0005230). That object is prior art. A claim about the circuit transition does not follow from its eigenstate role. The circuit dependency is the original Xu theorem, independent of the X2 refinement. No other paper in the [earlier map](../03/README.md#correspondences-and-dependencies) supplies the missing projection bound.

## Ranked open questions

1. Remove the spectral-support hypothesis, or construct an unrestricted circuit witness above the X4 transition. A sufficient lemma would give a cheap approximation to separate symmetrization that controls both the success numerator and the output energy. The two failure mechanisms are explicit at the end of X5.
2. Find a law on realizable tables at specified growing mass or detector gain whose normalized reading has nontrivial limiting correlation. X6 rules out the fixed-mass, unit-gain version.
3. Determine how the exact spectrum changes for the full triangular kernel with its own orthogonal covariance. The rectangle proof uses covariance factorization twice.

## Replay

Use the [pinned toolchains](../README.md#reproduction-and-proof-scope) from the parent directory. Also Python 3.12, NumPy, mpmath, Playwright and Chromium. Open the HTML locally for interactive use.

~~~sh
set -eu
python3 -I audit.py
python3 -I replay.py Fibre
cd 04
python3 -I check.py | diff -u checks.log -
lean -DwarningAsError=true Fibre.lean | diff -u lean.log -
python3 -I plates.py
# Optional with Inkscape, XeLaTeX, Pandoc and Liberation fonts
python3 -I print.py /tmp/Frontier04.pdf
git diff --exit-code -- mass.svg fibre.svg
~~~

* [Checks](check.py) · [log](checks.log). Integer recurrence through 60, independent coefficient enumeration through four, exact transposition filter at four, three permanent values, numerical one-variable compressions and finite-size asymptotics through 16,384. Finite experiments cannot prove the operator or asymptotic estimates.
* [Core Lean 4.15](Fibre.lean) · [axioms](lean.log). The three permanent values and recurrence examples are axiom-free. Positivity of the natural recursion uses propext and Quot.sound. No formal proof of the Gaussian formula or asymptotics.
* [Fibre.obl](Fibre.obl) · [native receipt](native.json) · [restricted certificate](Fibre.cert.lean) · [axioms](cert.log). All five judgments and their one-at-a-time negative controls replayed. Original interpreter with the documented comparison stand-in. Raw certificate import StandardComplexity unavailable. Removed that single unused import. Lean 4.36 checked six statements with the same 20 pinned imports as before. No sorryAx.
* [Browser test](plates.py) checked 25 window settings, all 101 mixture settings, narrow layout and both SVG downloads. Commands above passed in the research workspace.
