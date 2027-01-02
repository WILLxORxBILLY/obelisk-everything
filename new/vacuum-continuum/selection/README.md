# Vacuum, Thermodynamics and Continuum · Selection by charged histories

[Animated atlas](atlas.html) · [Three-study ZIP](selection.zip) · [Verification](Replay.txt) · [Handoff](HANDOFF.md) · [Source boundaries](SOURCES.md)

**What is forced?** A reversible binary memory of insertion order, covariant under the available frame permutations, has only two possibilities up to relabeling. One observed disagreement forces the fermionic one. Counting ordinary accepted turns on a maximal graph compatible with that memory forces a path up to relabeling. The resulting all-sector census selects half filling and the clean sea needed for the previous interval theorem. A second characterization uses only signs of integer charge edits.

**What is still a choice?** Otherness alone cannot require that an insertion transport the signed return, that a turn inherit it by removal and reinsertion, that branches with frustrating returns be disallowed, or that a physical state obey either selection rule. The same endpoint data allow unsigned motion, different counting conventions and a dephased state. Physical units, execution and the thermodynamic interpretation remain distinct obligations.

![Finite sector weights and global distance](sea.svg)

## Proof map

| Result | Exact condition and scope |
|---|---|
| [Charge and representation](CHARGE.md) | One transported diamond fixes all others under binary reversibility and relabeling symmetry. Formal differences give the full integral CAR algebra. Positive hop transport excludes cycles and branches. |
| [Vacuum and window size](VACUUM.md) | All-root closed words with one empty letter, counting hits only. A length $2m$ word selects the finite sea on every contiguous block of width $\ell\ge2$ in maximum trace distance iff $m/(n\ell)\to\infty$. The full-state crossover at $m\sim\alpha n^2$ is an explicit infinite product. |
| [State readout](READOUT.md) | One aggregate exchange score calibrated by neighboring word counts suffices within the normalized positive-state class. Diagonal counts alone fail. The gap gives a sharp worst-case tolerance. |
| [Integer edit theorem](PASSIVITY.md) | No profitable integer insertion or removal iff the sea. At fixed even $n\ge4$ no finite sign-only family suffices exactly. Optimal maximum packet bit length for accuracy $\epsilon$ is $\Theta_n(\log(1/\epsilon))$. |
| [Connection to the interval](../modular/THEOREM.md) | The bulk sine projection follows with explicit boundary and depth errors. The previous modular $2\pi$ follows in its velocity convention. No absolute energy, null projection or vacuum dynamics is inferred. |

## Exact arena

The [native replay](native.py) uses the original J8 chart, restoring the production layers $8,20,68,120$. Inside the odd panel it finds the frame $1,2,5,34,63,69,185,209$. Their distinct subsets give 256 explicitly addressed cases. [Witness](data/Witness.obl) checks the historical four-wire signed words. [Diamond](data/Diamond.obl) implements the separate bit by F8 comparisons. [Turns](data/Turns.obl) supplies the 1,792 evaluated recipient changes. Only the 896 actual hits and one identity letter at each root seed the integer walk. The propagation and its spectral check run outside the interpreter.

At length 32 the [exact census](data/counts.json) contains **2,772,253,587,770,036,232,873,984** rooted closed words. Of these **2,176,568,247,254,954,249,575,934** start with four occupied addresses. A state supported on that sector still need not be the sea. With attempts counted even on misses, there are nine equally leading sector states. The marked reading, limiting sector and full-state accuracy are three different questions.

## Reproduce

From the extracted archive root, run

```sh
sha256sum --quiet -c MANIFEST.sha256
cd selection
bash check.sh ../inputs ../check-out
python3 test_atlas.py
python3 bundle.py ../inputs ../check-out/selection.zip
```

Compare the printed digest to [ZIP.sha256](ZIP.sha256) in the repository. The archive excludes itself and external ZIP checksums. The first study is at the archive root and the second in `modular/`. Each has its own instructions. For the Git checkout stage an empty directory with the parent's `stage.sh` in a clone containing the listed pins. Use its absolute path instead of `../inputs`.

Tested with Bash and GNU coreutils, Python 3.12.14, NumPy 2.3.5, SciPy 1.17.0, mpmath 1.3.0, SymPy 1.14.0, Matplotlib 3.10.8, Rust/Cargo 1.85.1 with locked crates, Lean 4.19.0 with Std, Playwright 1.62.0 and Chromium on PATH. The interpreter uses the archived Rust parser, checker and evaluator with the repository's documented replacement for the unavailable v8 receipt and otherness dependency. The ZIP includes pinned inputs. Cargo requires cached crates or registry access. The browser atlas is offline. [Browser tests](Atlas-check.txt) cover both animations and fault controls.

The two intentional bad programs return 2. Other native runs return 0 and repeat byte-identically. [Diamond.lean](Diamond.lean) checks nine local algebraic components including the six-face identity, propagation, cancellation and a strict square inequality. The analytical theorems are hand proofs. [Independent checks](audit.py) include all three-cube lifts, every simple labeled graph through size six, full finite matrices, raw-count spectral comparisons, signed packet controls and a stationary state that fools the finite sign tests. Numerical controls are not machine proofs of asymptotics.
