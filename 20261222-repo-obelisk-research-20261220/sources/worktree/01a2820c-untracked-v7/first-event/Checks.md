# Evidence and replay

This study is local to `research/v7/first-event`, prepared against v7 checkout `a8768943`. It is separate from the live Lean registry. No predecessor checkout, archived session, primitive, guard or registry file was changed.

## Run it

Open [index.html](index.html) directly. The diagrams, controls and seven-chapter film run without a server or network. The elapsed seconds are the presentation timeline. The only metric geometry displayed in three dimensions is the real trace inner product of Hermitian operators in the four-mark case. Four points with even sign parity and coordinates $\pm1/\sqrt8$ in the Pauli basis have the six required unit differences.

From this study directory in the original checkout, with the v7 Lean dependencies already built, run

```sh
python3 -B check.py
python3 -B independent.py
bash replay.sh
shasum -a 256 -c SHA256SUMS
```

The first two commands use only Python 3.9+ and the supplied receipts. The full replay also expects Node, Lean 4.36.0 and the local Obelisk installations at the sibling paths in [native.py](native.py) and [historical.py](historical.py). It compares fresh results with the stored files. Run the v7 research check separately from the standalone Lean check, from the repository root.

```sh
python3 -B -u scripts/check_v7.py
```

[Full research check](gate.txt) · [Study replay](replay.txt) · [26 Lean reports](lean.txt) · [Kernel suite](kernel.txt) · [Archived replay](historical.txt)

For visual checks, make Playwright and a local Chrome installation available to Node, and set `FFMPEG` to the path of FFmpeg if it is outside PATH. The following commands use a fresh output directory.

```sh
out="$(mktemp -d)"
node preview.cjs "$out" --movie
ffmpeg -v error -i "$out/First-event.mp4" -f null -
```

[Browser tests](visual.txt) compare nine model scores, 64 choices, three channels, 500 post-record cells and 22 block ranks against their specified controls. The tests exercise drag, playback and three viewport sizes. [Film export](movie.txt) produced 1,512 frames at 1920 by 1080, 24 fps. A separate decoding pass reached 63 seconds.

## Which statements did Lean check?

[Occurrence.lean](Occurrence.lean) imports the existing pair and recovery modules. It adds standalone results in `FirstEvent`. Each statement has an explicit axiom report. The reports use at most `propext`, `Classical.choice` and `Quot.sound`.

| Statements | Scope |
| --- | --- |
| `native`, `contact`, `rectangle`, `endpoints` | Native lifts, contact, support and restriction to offered marks |
| `frozen`, `noDecoder` | Two expansions of the same base and the collision blocking a decoder |
| `local_iff`, `triangle`, `triangle_residual` | Deterministic local separation, the triangle and binary parity |
| `anchor`, `signal_injective`, `one_way`, `no_nonsignal` | Forced alternatives, equality of messages and the two-anchor probability inequality |
| `fork`, `only_silence`, `certificate`, `common_part`, `sharp_cost` | One observed answer, positive premises, silent common mass and the uniform diagonal row bound |
| `first_difference`, `first_crossing` | Minimal difference with a well-founded dependency relation and the stated propagation law |
| `original_flips`, `replacement_product`, `replacement_preserves`, `replacement_involution`, `odd_product`, `triangle_cross` | Abstract signed composition, replacement identities and the additive triangle calculation |

The general extremum, representation, channel decomposition, dimension and access theorems are written deductions in [Causality](Causality.md), [Quantum](Quantum.md) and [Record](Record.md). The Lean statements do not assert those complete theorems or a physical event.

## Full native use

The installed binary is pinned to SHA-256 `257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e`. Each core request is executed, supplied with its expected result digest, executed again, and compared byte for byte. All 18 operation names are checked against the local schema. [Requests and outputs](receipts/) contain 50 core requests with their results and four local tool responses. No service submission is needed.

| Native operation | Use |
| --- | --- |
| `frame`, `comparison`, `word` | Signed comparisons, six independent directions, central minus sign and ranks of the accessible algebras |
| `boolean`, `sat` | Binary triangle constraint and the raw path and triangle selectors |
| `force_compile`, `force_graph`, `phase_fold` | The anchored two-choice contradiction and independent three-color path check |
| `finite`, `apply` | A constant versus a separating three-mark readout, probe repair and compiled relabeling |
| `dynamics` | The idle and swap alternatives under full and compressed readings, and two channels with the same visibility |
| `operator`, `quantum` | Signed involutions, adjacent and remote products, the optimal laws, both conditioned sectors and the restricted block strategy |
| `links`, `projective`, `interpolate` | Controls for a signed action versus its projective record |
| `group_curvature`, `orthogonality` | Separate cyclic-group and parity regression controls inherited from the previous signed study |

The last two rows are controls on the engine. They do not establish occurrence. The auxiliary tools `geometry`, `charges`, `core_compile` and `analyze` supply the actual nine sites and cross-check the charge and record inputs. [Main receipts](native.txt) · [Record receipts](record.txt) · [Restricted access](locked.txt).

The frozen archive is a separate binary, fingerprinted in [historical.txt](historical.txt). Its own manifests were verified. All 23 self requests and 133 original complexity requests gave their original bytes. Neither archive was rewritten. The [current package tests](kernel.txt) are also separate from evidence on the new questions.

## Exact operator conventions

For three and four labels use four pairwise anticommuting two-qubit words. For seven use the seven anticommuting three-qubit words. The rational coefficients come from writing the point with index $i$ as $(e_{2k}+(-1)^i e_{2k+1})/2$ for $k=\lfloor i/2\rfloor$. Pair differences have unit length. For seven marks work first in eight dimensions. Every difference is perpendicular to $h=(1,0,1,0,1,0,1,0)/2$. Reflect by $I-(h-e_7)(h-e_7)^\top$, which takes $h$ to $e_7$, then drop that last coordinate. This is exact over the rationals. The three- and four-mark native witnesses use more dimensions than the theoretical minimum to stay rational. The seven-mark witness uses the minimum.

The three- and four-mark laws use explicit bipartite effects on a maximally entangled pair for every input. The seven-mark joint state exceeds the native single-array bound. For that case apply the exact trace identity $\operatorname{tr}(P Q^\top P)/8$ on a single local system for the three incidence classes, and check all 441 anticommutators by a separate implementation. No replacement of an entangled input by an independent product assumption is involved.

For [record.py](record.py), the raw recoded word is $i W A_e$ before division by $\sqrt{35}$. A raw product $X=P M P N P$ has norm at most 35. Use the positive effect $I/2+(X+X^\dagger)/140$ on the maximally mixed local state. Subtract $1/2$ and multiply by 140 to get the real trace per branch dimension. Divide by 35 for two recoded factors. Single-factor means vanish before normalization. This construction lets the kernel enforce the effect inequalities while retaining exact rational arithmetic.

[check.py](check.py) verifies the selector counts, all 1,098 graphs on two through five labels, anchor channels on a quarter grid, Gram identities and the signed operator terms. [independent.py](independent.py) builds dense matrices using only the first 21 input expansions, with integer scale factors and exact Gaussian-integer operations in bounded binary64 components. It evaluates all 21 first edges, both signs, both question families and all 100 remaining input pairs, for [8,400 checks](independent.txt). [locked.py](locked.py) separately computes the center of the even word algebra and the native rank for starting counts 5 through 15, then realizes all 100 five-mark probabilities in a two-dimensional block.

The standalone files use the exact finite experiments as controls for the written arguments. No assertion here concerns grid transport, Wilson loops, scattering, physical onset times or an experimental observation.
