# December 21 continuation · auditing the ten words

[Bundle 21 · Cubic moments and the sixteen-site packing theorem](cubic21/README.md) · [Atlas](cubic21/atlas/Cubic.html) · [Replay](cubic21/Replay.md)

[Bundle 20 · Contact and price on the selected square](closure20/README.md) · [Atlas](closure20/atlas/Closure.html) · [Ledger](closure20/Ledger.md) · [Replay](closure20/Replay.md)

[Bundle 19 · The lower crossing and its inverse partners](partners/README.md) · [Atlas](partners/atlas/Partners.html) · [Replay](partners/Replay.md)

[Bundle 18 · One-sided price bounds and inverse matching](oneside/README.md) · [Atlas](oneside/atlas/OneSide.html) · [Replay](oneside/Replay.md)

[Bundle 17 · One population, joint constraints and exact price](matching/README.md) · [Atlas](matching/atlas/Matching.html) · [Replay](matching/Replay.md)

[Bundle 16 · Reuse and one common population](assembly/README.md) · [Atlas](assembly/atlas/Assembly.html) · [Replay](assembly/Replay.md)

[Bundle 15 · joint price, support and a one-probe criterion](population/README.md) · [Atlas](population/atlas/Population.html) · [Replay](population/Replay.md)

[Bundle 14 · joint gaps, conditional rows and split demicube modes](survivors/README.md) · [Atlas](survivors/atlas/Survivors.html) · [Replay](survivors/Replay.md)

[Bundle 13 · lower crossing, conditional orientation and finite tests](realization/README.md) · [Updated atlas](realization/atlas/Realization.html) · [Replay](realization/Replay.md)

[Bundle 12 · common populations and the completed upper proof](consistency/README.md) · [Updated atlas](consistency/atlas/Consistency.html) · [Replay](consistency/Replay.md)

[Bundle 11 · the third draw, unequal spectra and the independent endpoint audit](bridge/README.md) · [Updated atlas](bridge/atlas/Bridge.html) · [Replay](bridge/Replay.md)

[Bundle 10 · forced contacts, all singular spectra and the sharp local cost](closure/README.md) · [Updated atlas](closure/atlas/Closure.html) · [Replay](closure/Replay.md)

[Bundle 09 · charging the hinge, global contact completion and exact obstruction](hinge/README.md) · [Updated atlas](hinge/atlas/Hinge.html) · [Replay](hinge/Replay.md)

[Bundle 08 · mixed spectra, cap rigidity and selector reuse](cross/README.md) · [Updated atlas](cross/atlas/Across.html) · [Replay](cross/Replay.md)

[Bundle 07 · sharp caps, three radii and the entire high side](triple/README.md) · [Updated atlas](triple/atlas/Third-draw.html) · [Replay](triple/Replay.md)

[Bundle 06 · signed ports, the balanced band and mixed spectra](boundary/README.md) · [Updated atlas](boundary/atlas/Boundary.html) · [Replay](boundary/Replay.md)

[Bundle 05 · shared context and interleaved spectra](descent/README.md) · [Updated atlas](descent/atlas/Descent.html) · [Replay](descent/Replay.md)

[Bundle 04 · one common law](joint/README.md) · [Updated atlas](joint/atlas/Joint.html) · [Replay](joint/Replay.md)

[Bundle 03 · three planes and the support problem](support/README.md) · [Updated atlas](support/atlas/Support.html) · [Replay](support/Replay.md)

[Structural continuation and new exact competitor](structure/README.md) · [Interactive atlas](structure/atlas/Structure.html) · [Reproduction](structure/Replay.md)

[Source snapshot][pin] · [Supporting claim][11] · [Beal checkpoint][beal]

The target is $S+T/8\ge17/640$ on all spin-two admissible probability measures on $\mathbb C^4$ with mean trace one. [The unrestricted comparison is now certified](residual/README.md). The full verifier replay covers all 269,745 spectral box pairs. The unique minimizer at budget $9/80$ is the uniform ten-word law up to a common unitary. The proof is computer-assisted, with selected steps formalized in Lean.

* [Offline interactive atlas](residual/results/Finster.html) · [Coverage and minimum bounds](residual/results/coverage.png) · [Reproduction](residual/Replay.md)
* [The exact 52-atom competition](residual/results/Neighbors.md) · [Both radii on all six frames](residual/results/Six.md)

* [Near the contacts](cells/README.md) gives an independent replacement proof with a full tail estimate, directed rounding and a quantitative lower bound.
* [Native replay](frames/original.log) covers all eight original language files and every individual reversal. With B set per [REPLAY](../REPLAY.md), run `python3 -B frames/native.py /path/to/finster-20261230`. The evaluator uses the documented stand-in for the unavailable v8 dependency.

[pin]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230
[11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/af428fa80610b086ee44f6834c107fb2fcb6ddfc/finster-20261230/ELEVEN.md
[beal]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/001d6062b96e65a5a903e5438b6f6a3e9ea1a902/new/open-exploration-20261228/beal

## What the exact steps establish

[Geometry, measures and uniqueness](geometry/README.md) · [Kernel and alternate orbit proof](kernel/README.md) · [Budget and multiplier analysis](range/README.md) · [Lean reproduction](lean/README.md)

Two independent Pauli expansions and an exact reconstruction of all six radial blocks passed. A positive scalar remainder forces the spectrum in equality, even on noncompact probability spaces. Thus **a non-strict global pair comparison suffices**. With the spectrum fixed, the ten equally weighted words are the unique minimizer up to unitary equivalence, simultaneously for S and T. This last theorem has two proofs independent of the bulk tests.

Every budget above 9/80 admits a strictly better competitor for S, and below 9/80 the ten words are infeasible. The unrestricted comparison establishes this budget as the unique one selecting the words. The unrestricted multiplier set is contained in [1/36,1/6]. There is an unconditional sharp minimum on the entire lower budget interval [1/15,3/40]. See the range proof for the competitors and qualifications.

## What failed, and what can be proved without it

[Bulk audit](bulk/README.md) · [Real root proof](bulk/Root.lean) · [Original numerical diagnostics](bulk/numerical.log) · [Earlier through EIGHT](history/earlier.md) · [NINE and TEN](history/middle.md)

The initial grid covers the full domain. The archived upper root enclosure fails even one floating-point step below a multiple-root input. The negative quartic residual is exact. This defeats a numerical premise of the proof, without exhibiting a lower-action competitor. I independently replayed the quick pass, 3,204 sampled base pairs with retries and the direct ten-point and 200,000 random pair diagnostics. I did not rerun the full historical bulk traversal. Its aggregate log cannot certify the missing bounds.

[The corrected local proof](cells/README.md) now **closes all orientations** in the full neighborhood $|w-1/\sqrt2|,\xi\le .01$. For arbitrary probabilities with mean trace one whose positive-trace part is supported there, the supporting inequality, uniqueness and quantitative stability hold. No estimated error margin from the original C loop enters this result.

To obtain the audit inputs without checking out or modifying the source branch, run from the research checkout with the pin fetched.

```sh
pin=af428fa80610b086ee44f6834c107fb2fcb6ddfc
a=$(mktemp -d)
git archive "$pin:finster-20261230" | tar -x -C "$a"
(cd "$a" && sha256sum -c SHA256SUMS)
```

The tree is ebe5b9bf78bdc7cc93e3d3c4a57bc89f3f9db912. The manifest SHA-256 is fe6cb3cd791c622e69b3ec1c9055f85de9a38be2ce35de3597bd254c21875373. All 86 entries checked. The supplements describe earlier sources and their separate levels of verification. Exact checks for earlier/ run as documented there with [output](history/earlier.log) stripped of trailing spaces. For the two numerical diagnostics run `python3 allfloat.py kernel_all.json` and `python3 direct.py 1 0` inside eleven/. The zero skips downhill searches.

## The Beal connection

[Stars, selectors and predictive records](frames/README.md). The six maximal five-profile frames on two pairs are the stars of the complete graph on six vertices. Every F18 actor acts as an edge transposition or identity. The exact conditional Beal law fixes two nonconstant spectral moments. A third one controls the variational budget after randomization, and its **sharp range** under the original cap is $[50/203,4/13]$. The selector minimizing Shannon entropy, the one minimizing expected requests, and the one closest to a uniform frame are all different.

At squared radius one this family gives global minimizers at their own budgets. At squared radius two every positive chance of a request worsens both action and size if a new frame is sampled per point. A common transport of the entire configuration preserves both. The uniform actor law, the decision to randomize, the causal action and the size bound are all additional inputs. The [general selector support problem](../beal/Memory.md) remains open.

## The multiplier can move

[Two-sided perturbation](interval/README.md). Within the same .01 neighborhood, the unique minimizer survives throughout $[0.124999,0.125001]$. At the center the action gap controls $10^{-6}|T-9/80|$ in addition to the spectral penalty. The outer estimate now gives a [global interval](residual/README.md) of half-width $2^{-45}$.

## Arbitrary radii

[All radii with small pair splitting](band/README.md) extends the supporting theorem, uniqueness and two-sided stability to another class. Allow any $0<w\le1$ and require $\max(\xi,|d|)\le 2^{-18}(1-w^2)+2^{-56}$ on the positive-trace part. The proof retains the smaller paired product in the sign correction and bypasses the Newton enclosure altogether. This includes mixtures of arbitrarily different radii and spectra with four distinct eigenvalues.
