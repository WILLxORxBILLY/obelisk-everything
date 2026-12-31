# Integration 13 · The first forced branch

[Interactive atlas](index.html) · [Calculator](stairs.py) · [Shape generator](shapes.py) · [Replay receipt](certificates/replay.log) · [Report 12](../report-12/README.md)

**A path is impossible at the best six-saving and seven-saving contacts of the second residue.** The winner has three arms at every degree. In the smallest degree the new thresholds are as follows. Squared bias is $p=(1-2e)^2$ for maximum error $e$.

| Cases | Saving | Arm lengths | Threshold for $p$, rounded | Dimension at equality | Immediately above |
|---:|---:|---|---:|---:|---:|
| 12 | 5 | 2, 2 | .655846637046 | 19 | 20 |
| 14 | 6 | 2, 2, 1 | .654440988841 | 22 | 23 |
| 16 | 7 | 2, 2, 2 | .648801509472 | 25 | 26 |

The twelve-case value was known. [Chapter 01](01-two.md) proves all three reduced geometries for $n=(r-1)k+2$, $r\ge3$. [Chapter 02](02-contacts.md) gives exact algebraic definitions and strict enclosures of width $10^{-32}$ for the two new entries. Eight or more savings at this residue force offset $v\le4/5$. The upper bound need not be sharp there.

## Two results for all residues

At the step that saves $k$ dimensions write $n=(r-1)k+j$, $1\le j\le k$, $r\ge3$. Put $v=1/(1-p)-(r-1)$. The greatest attainable $v$ is $V_{k,j}(r)$.

* **Uniform asymptotic law.** [Chapter 03](03-limit.md) proves
$$
 V_{k,j}(r)-2/\pi=\Theta\big(1/r+(j/k)^2\big)
$$
with absolute constants. The weighted path bound and the finite cycle construction give the same powers. The crossover occurs at $k/j$ of order $\sqrt r$. This is an offset inside a step. Convert to squared bias by $p=1-1/(r-1+v)$.
* **Finite selection of all winning shapes.** [Chapter 04](04-geometry.md) reduces prescribed offset precision $\epsilon$ to $k^{O(j)}(Cj/\epsilon)^{O(j^2)}$ convex Gram tests, each of complex order at most $3k-2$. The second residue needs only $O(k^{11})$ discrete shapes before precision refinement. The direction meshes are uniform in the degree, with an explicit strict feasibility margin in the presence of singular original encodings. Algebraic isolation then selects all exact ties by finite convex tests.

The exact selection rule can require extremely fine separation. A direct formula specifying the center savings, arm lengths and attachment sites without a comparison for every remaining input is open. In particular the proof does not assert a fixed three-arm winner for $j=2,k\ge8$. Uniqueness statements concern reduced trees, allowing relabeling and color exchange.

## Experiment and dependency diagram

The [experiment](../report-10/01-normal.md) loads a hidden case and one bit once. All finite command words are legal. The command table has independent rows over the binary field. Use one fixed unitary per command and one common final binary measurement. The converse allows mixed states and noncommuting unitaries. There are no intermediate releases, decoder history, reset or free flags. All dimensions of all summands count. The diagram describes coherences of the readout. It does not restrict the commands to walks along its edges.

Following the [Obelisk algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/algorithm-20261223/ALGORITHM.md), keep the answer forced by every continuation. Cut each branch at its actual witness. Compare what two successive demands force onto the same central space. Test the surviving diagrams against one simultaneous read. Undo all compressions before counting the resource.

~~~text
09 all words → 10 forest and private banks → 11 degree bands and singular pairs
                            ↓                                  ↓
               12 common Gram test                 12 path extremality and cuts
                            ↓                                  ↓
            13.01 second-arm projection ────────────→ ordinary path restriction
                            ↓                                  ↓
            13.02 forced shapes and contacts          13.03 weighted path bound
                            ↓                                  ↑
            13.04 uniform meshes and selection     finite cycle + Fourier construction
~~~

## Computation and formal scope

From this directory use Python 3 and the dependencies specified in the archive. With B set to the pinned engine, run

~~~sh
python3 -B stairs.py 14 65/100
python3 -B stairs.py 16 649/1000
python3 -B stairs.py 16 647/1000 --candidates 7
python3 -B stairs.py 14 65/100 --fan 6
bash local.sh --render
bash verify.sh
~~~

The first two answers are 22 and 26. The third returns the sole surviving reduced topology at the indicated test, specified by its parent array with roots marked $-1$, savings and degree excesses. The fourth emits the vectors defining the single real Gram test. The --save option asks about an individual saving. The --quick option may request a further feasibility test. General exact decisions use the compressed complex equations from Report 11 after pruning. The precision meshes and full algebraic tie selection of Chapter 04 are written algorithms. The software implements the structural enumeration and exact feasibility fallback. A surviving candidate alone is not an attainability certificate.

The generator adds one hub at a time in parent-before-child order, including new roots. It discards terms exceeding the component and excess budget or violating the hereditary necessary cuts. The ordinary shapes allowed by Chapter 01 and Report 12 are closed under deleting a terminal vertex or cutting a link. The neighbor and continuation bounds at each retained hub only weaken on deletion. Canonical keys recursively sort the children after trying each component root and sort the component keys. Extending a representative at every site therefore reaches every isomorphism type by induction. [The independent enumeration](enumerate13.py) checks the keys against the older ordered list on 28 inputs. [Counts](certificates/counts.json) record sixteen baseline lists, including competitors that may still fail the joint test.

* [Directed and rational checks](certificates/cuts.log) cover both contacts and 952 strict Bernstein matrix certificates. [Integral bounds](limit.py) check 64,000 rectangles in the derivative argument. [Cycles](cycle.py) independently reconstruct 126 finite examples numerically.
* [Lean](Residue.lean) checks 14 supporting facts including all-word parity and the conditional counts. [Native controls](native13.py) check [14](Fan14.obl) and [16](Fan16.obl), 128 judgments with individual reversal. The [receipt](certificates/finite.log) records standard axioms, hashes and outcomes. The analytic proofs are written and computer-assisted.
* [Readout reconstruction](device.py) checks 2,555,904 signed expectations numerically at tolerance $10^{-12}$. [Arithmetic audit](audit.py) covers 3,836 rational price or saving tests and 372 diagrams. Floating checks decide no endpoint.
* [Atlas source](atlas.js) · [build](build.py) · [render replay](render.py) · [14 contact](figures/01-price.png) · [14 readout](figures/02-device.png) · [16 contact](figures/03-price.png) · [16 readout](figures/04-device.png) · [seven savings](figures/05-shape.png) · [six savings](figures/06-shape.png) · [two scales](figures/07-limits.png) · [mobile](figures/08-price.png). Contact buttons select equality symbolically. The plotted entries and scale diagnostics are rounded.
* The full replay chains Reports 01–12 and the new local checks. The [log](certificates/replay.log) joins those runs from one clean staging tree. Add --render to the final command to regenerate the plates and check offline interaction. The finite comparison excludes the build-path-dependent executable hash.
