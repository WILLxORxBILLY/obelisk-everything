# 35.7 · Verification, dependencies and handoff

## What is forced

~~~text
Original signed source → full turn closure (34) → real product equations
                                                 |                  |
        exterior powers → only rank 14 at Q=19   |            input volume
                           |                     |
        coefficient register ← 112 contractions ← three-copy equations
               |                                 |
          one loop repair               21 squared norms at 19 × 14
                                                 |
                         unrestricted Q ≥ 20 and spectral tail at 19

100 exact positive tables → degree-six limit → fourth-copy stress tests
                                                    |
                             doubly flat alternatives still survive
~~~

Base [4f8f4ffb5f](https://github.com/WILLxORxBILLY/obelisk-everything/tree/4f8f4ffb5fa5bacd963b6026e313eb6ec48e1205/new/integration/report-34). All conclusions retain the assumptions of that checkpoint. In particular the turn theorem depends on its explicitly cited finite group data and common invariant line. No history-dependent gates are substituted without the turn reduction.

## What is supplied

The proof uses standard Choi factorization, symmetric tensor powers, Gram matrices, classical invariant theory and complex K-theory. See [Choi on complete positivity](https://doi.org/10.1016/0024-3795%2875%2990075-0), [Gatermann and Parrilo on symmetry in sums of squares](https://doi.org/10.1016/j.jpaa.2003.12.011), Weyl, *The Classical Groups*, for contractions, and the [parent exterior argument](../report-32/02-lower.md). Positivity under partial transpose here is required of moments of a vector and its conjugate, with a **complete** copy transposed. It is not an extra partial-transpose assumption on the retained channel. The standard machinery alone gives no 19 by 14 certificate. No priority claim is made for that machinery. The new calculations concern this legal product test, the spectra it implies and its precise proof limitations.

The isolated bundle includes the local register and dictionary, Lean dependencies, Rust sources for the pinned engine with the documented core stand-in, all coefficients and scripts. External theorem dependencies are named in the text. The preceding historical reports are linked in the repository. No physical authentication or simulation of the source is inferred.

## Minimum repair and replay

From the extracted root run

~~~sh
sha256sum --check --quiet SHA256SUMS
bash new/integration/report-35/replay-engine.sh --render
~~~

The checked run returned zero. Omit the render option for logic alone. The script builds the historical engine with locked dependencies in a temporary directory, or recovers the engine from the pinned Git paths inside the original repository. Toolchains used include Rust 1.90, Python 3.12 with NumPy 2.3 and SymPy 1.14, Lean 4.36 and Node 24. Images additionally use Chromium, Playwright and Pillow. Optional typesetting uses Pandoc and [paper.py](paper.py). Verify file hashes before regenerating figures since fonts can change output bytes. Toolchains and ordinary package caches are external.

* [Index and diagram engine](diagrams.py) constructs the 8,100-to-112 quotient and 136 equations from scratch. [Local audit](audit.py) checks all 60 local multiplication tables, adjoints and full spans used by the search, with two additional dimensions in the physical control. All global certificate computations use Python integers or rational numbers.
* [Rational reconstruction](derive.py) recovers the two systems of positive weights. [Replay](verify.py) verifies every signed identity, independently checks two exterior recurrences and tests all 288 blocks for each of the 46 first tables, with 92 deliberate corruptions. [Beyond degree six](beyond.py) checks 46 further doubly flat and eight targeted tables and the exact new inequality. In total 28,800 formal blocks are checked across 100 tables. [Spectral transfer](spectrum.py) calculates the exact fraction in (5).
* [Physical control](physical.py) builds the two actual quaternionic encoders for $Q=64$, forms their moments independently using fourth roots of unity and checks all 288 blocks and the equations. Small Gaussian integers are exactly representable here. The coordinate counterexample uses modular exponents and a written geometric-series identity.
* [Native](force.py) checks 42 judgments for the coefficient register and four for the dimension-19 corner. Each reverses separately as well as in bulk, requiring status 2 and exactly the intended failure positions. [Core Lean](Core.lean) imports the unchanged dictionary with the minimal Covers dependency and checks the finite implications. [Balance Lean](Balance.lean) checks 224 column identities and positivity of all 42 integer weights and both denominators by kernel reduction. [Generation](lean_rows.py) recomputes those source lines. [Ten isolated reversals and two full-certificate sign reversals](mutate.py) must fail. The balance normalization theorems use no axioms. Standard dependencies of the other lemmas are in the [log](data/replay.log). The passage from isometry to the rows, the topology, positivity argument and global proof barrier are written mathematics. No full formalization of those arguments is claimed.
* [Atlas](index.html) is local and embeds the data. [Browser tests](render.py) exercise controls offline at 390, 900 and 1400 pixels. The [plates](figures/Plates.pdf) preserve particular settings.

### Optional rediscovery

Run **bash new/integration/report-35/rediscover.sh** with SciPy 1.17, CVXPY 1.10 and Clarabel 0.11 in addition to the replay toolchain. [Search source](discovery.py) first quotients by exact linear equations. For the negative certificates it separates trial moment tables with rounded directions from negative eigenspaces and solves a small linear program. Active comparisons are accepted only by rational solution of the resulting identity. For positive tables it removes common numerical kernels for search only, optimizes for interior slack and rounds the free coordinates. All identities and all uncompressed blocks must then pass exact replay. [Search log](data/discovery.log) records 102 of 102 identical regenerated lists in the tested environment. Different optimizers can choose different exact proofs. Neither a solver status nor a small floating residual is accepted as a proof.

For three copies the symmetry calculation replaces storage of a matrix on the entire cube by 112 real entries and 288 blocks of order at most 36 each per dimension pair. The simplification does not imply polynomial cost at variable copy count. Before symmetry, $h$ copies already have $((2h-1)!!)^2(h!)^2$ matching tuples. At four this is 6,350,400. No physical protocol is charged these arithmetic resources.

## Next irreducible reduction

**Integration and algebra.** The open range at five qubits is $8\le r\le28$. At rank eight include the onto equations. On all ranks test joint fourth moments in three orientations, with zero, one and two conjugated copies. A candidate must preserve every legal real product, including normalized pair sums, and fit a single Choi factor. A positivity list alone is insufficient.

**Geometry and entropy.** Use the tail inequality (4) on actual support projections. An argument based on the two individual output spectra alone must confront the explicit doubly flat coordinate encoder. Its old pair answer is wrong by $1/r$ at the first retained coordinate. The construction supplies no upper bound of five qubits.

**Blueprint and observer.** Recheck joint address coverage after composing comparison registers. The bit for three colors is minimal only in the stated certificate problem. It is not a charged service bit, guidance to the terminal decoder or permission to access an old label.
