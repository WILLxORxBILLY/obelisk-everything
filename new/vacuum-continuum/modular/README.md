# Vacuum, Thermodynamics and Continuum · The interval test

[Animated atlas](atlas.html) · [Proof map](THEOREM.md) · [Energy-flow test](CURRENT.md) · [Reproducible archive](interval.zip) · [Handoff](HANDOFF.md)

The native comparison bank counts $m(n-m)$ separated pairs after any $m$ arrivals. Under a specified fermion-chain implementation, those same counts are the unique compatible nearest-neighbor weights up to scale. The converse needs a common state, a vanishing intensive projection defect and a sign. At one site the selected sea is flat. On growing intervals its modular coefficient tends to $2\pi$ in the velocity convention.

![Measured central log errors and energy response](interval.svg)

## Proof sequence

1. [Theorem](THEOREM.md) derives the two directions of compatibility and gives the exact flag-free passage protocol. The one-dimensional rank address, CAR representation, normalization and state test enter explicitly.
2. [Connection](CONNECTION.md) proves an all-orders expansion **at the actual eigenvalues** in every fixed logarithmically growing central window. A finite endpoint-canceling test makes the imaginary spectral shifts legal. The first correction to $J_n$ is $(J_n^3-J_n)/(4n^2)$.
3. [Thermodynamics](THERMODYNAMICS.md) passes to the full interval density matrix. In half-trace-norm distance the count approximation costs asymptotically $\sqrt{23/(840\pi)}\sqrt{\log n}/n^2$. Range three improves the power to four. A scalar temperature change leaves a positive leading constant. The support-limited entropy response has its own norm bound.
4. [Current](CURRENT.md) gives the overlap current identity, a five-site inversion of a flux-weighted energy moment and its converse. The true logarithms move with the state. In blocks of eight the two terms normalized by the v6 prediction are approximately $1.660196$ and $-0.659430$. The sum is close to one. The corresponding 113 sum tends to $0.95994046$ in the low-temperature seam example.
5. [Budget](BUDGET.md) calculates the full crossover with independent preparation errors, the optimal refinement and the conditional null residual. Applying this to hardware requires independent state, energy, time and phase calibration. [Sources](SOURCES.md) distinguishes classical results, previous numerical work, hand proofs and checked components.

## How to read the data

* [nodes.csv](nodes.csv) uses 65 decimal digits internally. Errors are maxima of absolute log odds divided by π minus the indicated polynomial on the **positive** nodes at most two. Staggering gives identical absolute errors at the negative partners. The four errors at 2048 sites are about $2.67\,10^{-7},1.51\,10^{-13},6.23\,10^{-20},3.62\,10^{-26}$. These are numerical evaluations.
* D28 and entropy28 are restricted to the first 28 positive modes and their partners, or all if fewer. They are multiplied by $n^4/\log n$ and $n^2/\log n$ respectively. TV10 uses at most ten positive modes and their partners multiplied by $n^2/\sqrt{\log n}$. It is a scaled lower bound for the full distance. A fixed mode count cannot test the full asymptotic constant as $n\to\infty$. The last column is the largest positive parameter sampled.
* [seam.csv](seam.csv) uses spectral divided differences at 85 and 60 digits, checked against one another to $10^{-28}$ absolute tolerance. The last four columns are divided by the predicted small-interval coefficient. [quadrature.py](quadrature.py) independently integrates the actual transmitted occupation for three seam hoppings at four finite temperatures and checks both the moment inversion and the trend toward the 113 limit.
* [Replay](Replay.txt) includes native judgments, Lean dependencies, independent finite checks, refinement roots, quadrature and measured errors. [Browser tests](Atlas-check.txt) run both animations and controls at 375 and 1280 pixels. This is a mathematical and software verification exercise. No external review or performance advantage is asserted.

## Reproduce

From the extracted archive root, with Bash, GNU coreutils, Rust/Cargo 1.85.1 with access to locked crates, Lean 4.19.0 with Std, Python 3.12.14, NumPy 2.3.5, SciPy 1.17.0, mpmath 1.3.0, SymPy 1.14.0, Matplotlib 3.10.8, Playwright 1.62.0 and Chromium on PATH, run

```sh
sha256sum --quiet -c MANIFEST.sha256
bash check.sh inputs check-out
cd modular
bash check.sh ../inputs ../check-out
python3 plates.py ../check-out
cmp interval.svg ../check-out/interval.svg
cmp atlas.html ../check-out/atlas.html
python3 test_atlas.py
python3 bundle.py ../inputs ../check-out/rebuilt.zip
```

Compare the printed archive digest to the distributed [checksum](ZIP.sha256). The ZIP excludes itself and that checksum. The extracted parent directory includes the first N3 source, atlas and replay. In a Git checkout use the parent's `stage.sh` with an empty destination to obtain the inputs, as described [there](../README.md). Use an absolute path for externally staged inputs. The original Rust parser, checker and evaluator are pinned with the archive's documented stand-in for the missing v8 receipt and otherness crate. The receipt bytes include hashes of the generated sources. Decimal and SVG byte reproducibility depends on the stated environment.
