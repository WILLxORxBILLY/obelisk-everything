# 28.5 · Premises, adversaries and reproduction

## Proof ledger

~~~text
D1–D7 · F1–F22 · algorithm §4.1
   legal cases / retained observations / demanded joint futures
            |  supply complex matrices, Born probabilities and CPTP maps
            v
   one kernel, all common-letter extensions             finite horizon
      |                        |
      |                        +--- pure support geometry ---> [7,8]
      |                                 exact rank, all horizons
      v
   fair increment and tracial rounding [1]    recycled writer [2]
            |                                      |
      two projections [3]       three reflections + prefix table [4]
            |                                      |
     real algebraic test               external MIP* theorem 12.6
            |
     equatorial qubit [5,6] ---> exact transition and pure rate
~~~

The numbers refer to theorems here. This map groups related steps. In particular the pure price proof uses a sharper two-space argument, independently of the real-algebraic test. The [individual report files](README.md) contain the proofs. All results on arbitrary dimension, entropy, polarization, channels, asymptotics and undecidability are **written** results.

**External inputs.** The sole nonlocal-game hardness input is [Ji et al., Theorem 12.6, v3](https://arxiv.org/html/2001.04383v3), with perfect finite PCC completeness and soundness against all finite tensor-product strategies. The later [Goldbring–Hart formulation](https://arxiv.org/pdf/2006.05629), Theorems 3.5 and 3.7, is relevant to the tracial interpretation. We do not substitute arbitrary commuting-operator strategies. No original claim about MIP* or the universal theory of a factor is being made. Quantum transmission capacity, as studied for instance in [The uncomputability of quantum capacity](https://arxiv.org/abs/2612.19998), asks how much information can be transmitted through a channel. The cost here is the persistent dimension needed to implement a whole command language. The proof does not use a transmission coding reduction. No priority claim follows from the literature check.

**Historical inputs.** The base is 060b168a081098b681175f6ce0ea4d5117ea956e. See [T01/T05 source ledger](../capacity/Ledger.md), [December receipt](../logs/capacity-sources.txt), [positive kernel](../capacity/Principle.md), [one-step hidden optimization](../capacity/HiddenQuantum.md), [faithful exact correction](../report-05/01-reset.md), [word obstruction](../capacity/Words.md), [parallel law](../capacity/Parallel.md), [pure overlap obstruction](../capacity/Order.md), [Report 27](../report-27/README.md). The heavy empty column in Words is crucial. The new step is to encode arbitrarily many tests using three reflections, bind their products with a single output and recover a game strategy with a dimension-independent error bound. The new rank growth law uses the same letter action at every depth as the original kernel.

## Which peer results transfer

Refreshed branch heads were read as separate proofs. The following distinctions affect this report.

* [Hidden Return 23](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b9c09793d8e50a688094025d01a75c0f11a68564/new/hidden-return/23/WAIT.md) has a move emitting the actual shift. The entropy increment here concerns the unreleased process. No answer to a shift is imported as a record.
* [Observer 46](https://github.com/WILLxORxBILLY/obelisk-everything/blob/64110823744484bab97f2c9d36e420c75341f290/new/observer-composition/REPORT-46.md) separates signed realization, positive response and joint composition. Here positivity and Hilbert structure enter explicitly as premises. [Entropy](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e50a437ce5071addc69a19283f6514234755a9a7/new/entropy-geometric-frontier-20261228/sync/Reference.md) keeps a specified correlated input. The recycled work marginal in Theorem 2 does not restore a purification. The purification remains charged throughout.
* [Origin 81](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d75148cad71fd3b81350219be61777fcceee3b54/new/relational-origin/REPORT-81.md) distinguishes an ordered product from permission to write it. The words in §28.2 are products in a proof representation, not externally callable operations. The [adaptive age graph](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f861e6be5cde55363aa06b93a3ee4416ef3a4384/new/joint-acquisition-frontier/delayed-production/ADAPTIVE.md) has a bounded classical grade window. Its finite algorithm is compatible with this negative result, which varies the output dimension and quantifies over all auxiliary spaces.

## Finite algorithm and native layer

The [32-word dictionary](inputs/Dictionary.md), [D and F register](inputs/spec) and [algorithm §4.1](inputs/Algorithm4.1.md) are carried from Report 27. D1–D7 and F1–F11 supply bit terms and operations. F12 fixes the case ordering, readings, target, construction class and price. F13–F17 distinguish equality, Force, coverage and derivation. F18–F22 concern turns, crossings, admitted traces and their future observations. They do not supply the order of execution, the channel or quantum evidence. All mathematical quantities outside the dictionary are adjacent language.

[Native source generator](native.py) regenerates every case and checks actual engine judgments, comparing source hashes and requiring each independently reversed assertion to fail for the changed index only. The historical Rust interpreter uses the documented core stand-in. These are Boolean controls. There are no added words or axioms.

* [Writer](Writer.obl) uses $2\cdot2\cdot2\cdot3$ cases in old bit, output row, work bit and selected matrix order. It verifies signed entries of the two-row isometry and recovers the old work bit on a specified row. The old-bit omission collides at 6 and 18 and the shift-bit omission at 0 and 1. The additional Boolean question is a one-bit repair, with no inference of accessibility.
* [Paths](Paths.obl) uses every nonempty prefix in the sample compiler, in length then lexical order. It verifies the low child bit from the 13 parent and two letter bits, a reverse parent bit, and two omissions with collisions. The whole integer graph is checked separately. The engine does not receive tracial matrices.
* [Orientation](Orientation.obl) tests forward sites 1 through 6, then their reflected counterparts. Copying the list instead makes 0 and 6 collide behind the same local index. The orientation bit repairs that broken reading. In the actual construction reflection removes that need. These controls price determination of the stated bit, not the physical unitary.

[Lean](Mirror.lean) uses Std. It checks the balance equations, integer anchor normalization and absorption, arbitrary ordered extension induction, cancellation and inversion on writer rows, finite-list OR logic, the all-size soundness margin and seven closed claims with [individual reversals](mutate.py). Its decidable tests do not prove the operator identities. The engine and Lean runs are logged in [replay.log](data/replay.log).

## Independent finite mathematical controls

1. [writer.py](writer.py) checks all six full scaled-unitary Grams, then propagates integer amplitudes through 9,330 nonempty legal words of length at most five on 256 dimensions. It keeps the reference bit and every archive bit. The reduced matrix is formed for testing only. Three balanced signs supported on the four even strings have no opposite pattern. The two-choice pairing proof cannot be repeated on that particular decomposition.
2. [compiler.py](compiler.py) generates the polynomial constraints and prefix list. It simplifies adjacent squares, retaining the written padding paths. [trace.py](trace.py) evaluates the 104-dimensional signed permutations using two independent methods, dense matrix multiplication and signed basis images propagated on all 5,415 edges. Six events represent $(Z,-Z),(-Z,Z),(X,-X)$, in the order of the two outcomes of each question. Exclude unequal answers on the same question and equal answers across the first and second questions. The reflected list gives marker mass $1/13$ and thirteen exact zeros. The copied list yields four losses of $1/104$. Removing the marker passes every loss test vacuously and fails its mass test. The rational mesh check covers all 418 possible signed-trace and off-diagonal amplitude classes. The large table is specified by factors. It is not stored as dense matrices. The general Turing-machine reduction is a proof, not a search over the grid or a simulation of a halting oracle.
3. [qubit.py](qubit.py) checks the damped channel, tags, overlaps, marginal equations, auxiliary angles and the aggregate characteristic polynomial. It encloses the entropy both from the spectrum and from the formula on a $10^{-17}$ grid with the [rational log routines](inputs/bloch.py). The [recorded grid](data/qubit.json) places the pure rate between 1.36096404744368117 and 1.36096404744368118 bits. The positive excess certificate at $t=7/10$ exceeds 0.00082274 bits.
4. [rank.py](rank.py) independently builds a nested orthogonal frame in exact Gaussian arithmetic. Each of the two required command restrictions has the correct Gram and nested support through horizon five. It verifies the level-one placement and the three chord configurations. The extension to unused columns is by finite isometry completion in the proof.

## Reproduce

In the extracted archive or the Git checkout run from this report directory

~~~sh
bash replay-engine.sh --render
~~~

The archive includes both pinned engine source trees. A checkout reads the same files by object ID at d92abba426b55635cc47e15e88d22c280556e9bf. Cargo needs its locked dependencies available. See the [engine manifest](inputs/engine.txt) and [input checksums](inputs/sha256). With a matching binary and its absolute path in OBELISK, run bash verify.sh --render. Omit --render for logic alone.

Tested with Lean 4.36, Rust 1.90, Python 3.12, SymPy 1.14, NumPy 2.3.5 and Node 24. The optional graphics tests use Playwright, Chromium and Pillow. They replay controls at 390, 900 and 1400 pixels without network access. Run python3 -B render.py --write --render to rebuild the HTML and plates. The optional typeset edition uses Pandoc and python3 -B paper.py figures/Report.pdf with an optional second argument pinning repository links to a Git revision. The figures are original mathematical projections. Plotted logarithms, angles and coordinates are for display. The algebraic checks and outward intervals are the certificates.
