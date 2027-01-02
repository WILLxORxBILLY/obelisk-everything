# The 64-Variable Dimension Gap Theorem

The smallest system certified in this study has **64 variables and 50 binary triples**, with exact dimensions

$$d_{\rm unitary}=4,\qquad d_{\rm Pauli}=d_{\rm central}=8.$$

**Every proper row subset loses the gap.** This pair is also optimal for the shared-pair construction below over all subgraphs of the original 25-direction frame graph. The absolute minimum over arbitrary binary LCSs remains open. The independent necessary bounds proved here are $V\ge 10$ and $E\ge 7$. There is no claim that both lower endpoints occur together, or that minimizing the two coordinates has the same optimizer. See [the exclusion proof](BOUNDS.md) and [case checks](bounds.txt).

| System | Variables | Rows | Unrestricted | Pauli and central |
|---|---:|---:|---:|---:|
| Original signed seed | 1,201 | 1,290 | 64 | 128 |
| Original minus any one of its 16 frame triples | 1,201 declared | 1,289 | 64 | 64 |
| [Literal subset](literal.txt) | 586 used | 567 | at most 64 | 128 |
| [Shared-pair construction](small.lcs) | 64 | 50 | 4 | 8 |
| Delete one of its 44 rows outside the square | 64 declared | 49 | 4 | 4 |
| Delete one of its six square rows | 64 declared | 49 | 1 | 1 |

The literal subset preserves original variable numbers and leaves gaps. The 64-variable system uses new wiring. Row numbers in this report start at zero. The four integers on each data line are three positive variable IDs followed by a parity bit. A binary solution assigns reflections. Co-row operators commute and their product is the prescribed scalar sign. No state or Gram condition occurs in the dimension problem. Central means each multiplicative commutator commutes with the whole family, permitting different signs on different summands.

[Rotate the 13 spin directions and try each edge deletion](rays.html) · [exact witness data](small.json) · [game analysis](GAME.md) · [audit](audit.txt).

## The Sixteen Frame Collisions Theorem

The old seed has 698 nonzero scalar labels and 325 spin-bearing ones, then 178 fresh cells. Its 16 terminal frame rows use 25 directions. The 13 directions with coordinates of absolute value at most one carry the three-color obstruction. Twelve further directions complete orthogonal pairs to triples. The original construction also has 687 scalar and 381 mixed rows. Counting just the 13 rays and squares would miss that encoding cost.

On deleting any one of the frame rows 1068 through 1083, [drop.py](drop.py) colors the remaining frames by three single-qubit Pauli axes. The coloring keeps the first two spine directions different. It solves for the signs of the 25 axes over the binary field, forms the tensor with the original transformed five-qubit labels, and computes every auxiliary product. The check covers all 1,201 involutions and tests every pair and sign in each of the 1,290 rows. Each assignment fails precisely the specified row with a single anticommuting pair. Results are in [drop.txt](drop.txt) and [drops](drops/). Each JSON entry at offset $x-1$ is a phase exponent modulo four and a six-pair mask in the Hermitian convention $i^{p+\#Y}X^aZ^b$, low bit of each pair first for $X$. For example deleting [row 1071](drops/1071.json) leaves 687 and 717 anticommuting in the omitted triple $(687,717,98)$.

All 66 spine gadgets remain. Even after removing frame 1068 the positive auxiliary triple on 362 and 134 remains. Thus the six independent flips in [the existing proof](../poly-lcs/Exact.lean) still force dimension at least 64. The original central bound is [the existing combined theorem](../poly-lcs/Probe.lean). Each of the 16 repairs is exact.

## The Literal Subset Theorem

[literal.py](literal.py) keeps only the first square of the 66 gadgets. It drops the mixed components of the 12 degree-two directions, retains connected mixed graphs for the 13 core directions with full lifted difference span, then removes scalar pivots with private labels. [Retained indices](literal.ids) and [rank checks](literal.log) specify the resulting subset. The six square rows are 1084 through 1089. Removing its sole negative row 1089 admits the identity assignment. The other frame deletion witnesses also restrict to this subset.

Here is the central lower bound for the strip. Pass to an irreducible block. Involutive generators with central commutators have scalar exchange signs there. Modulo scalar phases, products of generators form a binary vector space with its alternating exchange form. Use the original 12-bit lift from [the replay](replay/poly/replay/verify.py), consisting of the ten address bits and the two parity flags. The 400 retained scalar labels span those 12 coordinates. Their incidence rank is 388. Thus all projective assignments on them factor linearly through the lift. Pull back the exchange form. Every commuting row kills its exterior product. For each dependency multiply its rows in order and move equal symbols next to one another. Each reversal contributes the corresponding exchange bit and all letters cancel. The parity of these sorting contributions vanishes here, giving the additional linear constraint. The replay computes rank 65 on the 66 alternating coordinates including this dependency. The original nonzero rank-ten form $K$ survives by restriction of the known assignment. The first square forces 4 and 16 to anticommute, excluding zero. Hence $K$ is forced.

Subtract the scalar lift of a spin-bearing digit from its projective value. Along each retained mixed component the residual is constant by the lifted sum identity. The retained edge differences span all 12 coordinates. Their commutations force that residual perpendicular to the scalar space, since $K$ vanishes on the corresponding scalar-lift pair. In each retained frame, the two core endpoints of any graph edge commute as observables while their scalar parts pair to one. Their residuals therefore pair to one. No information about the third residual on a discarded degree-two direction is needed. The 13-direction graph is not three-colorable. An alternating form of rank at most two on these residuals would color every non-isolated vertex by a nonzero vector of a binary symplectic plane. Thus the residual rank is at least four, and the orthogonal scalar part contributes ten more. Seven independent flips follow. The original Pauli assignment restricts to give equality. The spin upper bound also restricts, but the entire unrestricted spine lower bound was removed here.

## The Shared-Pair Construction

Use labels $A,B$ and $S_i,U_i,V_i$ for each of 13 vertices. Give every one of the 23 oriented edges its own $W_{ij}$. [small.py](small.py) fixes the precise layout and orientation. The equations are the positive triples

$$A S_i U_i=I,\qquad B S_i V_i=I,\qquad U_i V_j W_{ij}=I$$

and the single negative triple $U_2 V_0 W_{02}=-I$. The first edge is $(0,2)$. The four vertex equations at 0 and 2 and the two equations involving $W_{02}$ form one Mermin–Peres square.

The definitions imply that all $S_i$ commute with both anchors. Comparing the two signed products for $W_{02}$ and cancelling the common spin word forces $AB=-BA$. Commutation of $U_i$ with $V_j$ then forces $S_i S_j=-S_j S_i$ for each edge. Conversely these relations give every triple by taking the indicated products. In particular the two anticommuting pairs $A,B$ and $S_0,S_2$ commute across pairs. The joint spectrum of $A,S_0$ is flipped independently by $B,S_2$, giving at least four dimensions.

For attainment, take $A=X\otimes I$, $B=Z\otimes I$ and $S_i=I\otimes(n_i\cdot\sigma)/\|n_i\|$ with normals from [small.json](small.json). Adjacent normals have dot product zero. The Pauli dot-product identity gives all required anticommutations. For the eight-dimensional assignment keep the anchor qubit and use the original two-qubit replacement labels for the remaining factor. The exact Pauli table uses phase $i^pX^aZ^b$ with the Y contributions already in $p$. [small.txt](small.txt) records the checks. The matrix replay uses bounded Gaussian-integer numerators and positive squared radical denominators. The complex machine numbers used for those numerators represent every intermediate integer exactly, with the largest possible triple-product entry bounded by $16\cdot 8^3$ per complex norm. No tolerance or floating square root enters the decision.

The central obstruction has a direct kernel proof. Compress to an irreducible block, form words with scalar exchange signs, and let $p=S_0,q=S_2$. Assign each vertex its two exchange bits against $p,q$. If every edge pairs to one under the binary plane determinant, the bits give a three-coloring. [Graph.lean](Graph.lean) rules this out. On a bad edge subtract each endpoint's components along $p,q$ using the alternating form. The two residuals still pair to one, and are orthogonal to both earlier pairs. Thus three independent flips force dimension eight. [Probe.lean](Probe.lean) derives the relations from the rows, constructs the word calculus and proves the result for arbitrary central blocks. The argument applies to every Pauli assignment.

**Deletion test.** Removing any of the six square rows permits a scalar solution. For a row outside the square defining an edge product, three-color the graph minus that edge and use the three Pauli matrices on the second qubit. For a row defining $U_i$ or $V_i$ outside the square, choose an edge using that variable, three-color after deleting that edge, and set the now undefined variable to identity. This removes every problematic test at that port. Both orientations occur at every vertex. The intact square forces dimension four in all 44 such cases. [Witness.lean](Witness.lean) verifies the table of all 50 assignments, including failure of the deleted row. The same witnesses prove that every proper subset loses the gap, by distinguishing whether the square is intact.

## The Frame Graph Minimum Theorem

For an arbitrary subgraph of the 25-direction frame graph, keep exactly the above rules, one anchor pair, three labels per retained vertex, one fresh output per edge, and a reverse test on one edge. A three-coloring gives a dimension-four Pauli solution. A non-three-colorable graph must contain all 13 core vertices and at least 23 core edges. The twelve other vertices have degree two and can always be colored last. [family.py](family.py) checks all 13 core vertex deletions and all 276 two-edge deletions from the 24-edge core. Each admits a three-coloring. Three of the 24 single deletions retain noncolorability. [family.json](family.json) and [family.txt](family.txt) save this exhaustion. The two counts $2+3V+E$ and $2V+E+1$ are thus minimized simultaneously at 64 and 50 within this rule. Different encodings are outside this minimum.

## The One-Row Spectral Loss Theorem

The row-versus-member game uses arbitrary Alice measurements and a Bob observable per variable with exact central commutators, or Pauli Bob, in local dimension at most $64^k$. The unrestricted spin strategy wins perfectly. Under uniform rows followed by uniform members the restricted optimum at one copy is

$$1-\frac{1-1/\sqrt2}{3870}.$$

At every fixed power the uniform loss is positive and has order $1/k$, so there is no uniform constant or exponential amplification. A specified full-support weighting gives an exact loss at every power. See [GAME.md](GAME.md) for the distribution, matching upper strategy, spectral inequalities and quantifiers. [game.py](game.py), [game.txt](game.txt) and [spine-recovery.json](spine-recovery.json) contain the exact finite checks. The game deductions are written proofs. Alice's sharp-response measurement need not be a Pauli operator.

## Reproduction and evidence

Run from this folder. The scripts assume the two read-only Obelisk installations and the v7 cache in their original locations. The local compiler wrapper accepts one named file, uses Lean 4.36.0 with warnings as errors and writes the output only here.

```sh
python3 -B replay_controls.py
python3 -B drop.py
python3 -B literal.py
python3 -B small.py
python3 -B family.py
python3 -B bounds.py
python3 -B game.py
python3 -B engines.py
python3 -B original.py
python3 -B view.py
node view-test.js
bash runlean.sh Graph
bash runlean.sh Probe
bash runlean.sh Witness
python3 -B audit.py
shasum -a 256 -c SHA256SUMS
```

* [Graph.log](Graph.log), [Probe.log](Probe.log), [Witness.log](Witness.log) print all 14 local theorem axiom sets. The kernel checks the obstruction, compression, price collision, layout, normal dot products and signed-word tables. The link from the finite tables to the displayed spin matrices and the exact unrestricted four-dimensional lower bound uses the written derivations. [witnesses.py](witnesses.py) serializes the checked tables into the Lean source.
* [engines.py](engines.py) and [engines.txt](engines.txt) use the native comparison, operator and finite tools. For the full small witness and each deletion the 50 signed products and comparison rank are evaluated by the frozen engine. [original.py](original.py) and [original.txt](original.txt) check ranks on the original and reversed order products on all 16 missing pairs. [native](native/) and [original](original/) hold requests, requests carrying expected SHA-256 values and outputs. All 54 checked responses matched their first runs.
* The local recovery, finite_model and analyze runs test the two declared price tables. Charges checks ranks on the supplied Pauli words, not a universal matrix lower bound. The local [quantum control](native/quantum.out) shows two basis states with identical X-probe probabilities and a distinguishing Z probe. This control demonstrates the record collision mechanism only. The spectral game bound is separate.
* The two native menus and schemas are saved here. [canon](canon/) contains the queries. The unsigned and geometric closed routes do not assert results for signed parity equations. The original polynomial, calibration and device fixtures were replayed in [replay/poly](replay/poly/), including the former large double. [replay/controls.txt](replay/controls.txt) records 26 frozen controls. [audit.py](audit.py) checks receipts and reports, and checks the sibling polynomial manifest. No sibling source or build output was written.

## 1. What the record forced

The inputs are signed binary supports, including which variables share a context. The allowed operations are literal deletion and, separately, re-encoding the frame graph by the stated square and product rows. The targets are minimum positive operator dimensions and game loss under a declared question law. All copies of the original polynomial system retain the old exact dimension theorem. The 64-variable system forces one additional qubit for central commutators. A full-support test has a positive gap at each fixed power under the stated exact-centrality assumption.

## 2. What it did NOT force

Dimension 64 alone does not reveal whether the original central price is 64 or 128. In [the 17-case control](original/recovery.out), a full seed and every single frame deletion have the same unrestricted price. [Row 1071's six-qubit assignment](drops/1071.json) is an explicit collision. In the new system, deleting zero-based row 34, the triple $(17,33,50)$, gives a two-qubit Pauli solution recorded in [small.json](small.json) at drops[34]. Restoring it forces three qubits for central solutions. The square orientation, tensor conventions, incident-pair sampling and admissible repair menu are supplied choices. The global minimum, the exact multi-copy uniform optimum, and a perturbative bound under approximate centrality are unresolved.

## 3. Exact minimum repair

Under restoration of deleted rows, each one-row counterexample requires at least one restoration and the missing row suffices. In the 64-variable system every missing row must be restored to recover a strict gap, since **no** proper subset retains one. For the 17 original inputs, take as record the unrestricted dimension and as target the central dimension. A decoder receives that record and may request the bit “all 16 frames present.” With no bit it fails on the exhibited collision. With one bit it returns 128 for true and 64 for false. The analogous small two-case decoder returns 8 for full and 4 for row 34 missing. [Original receipt](original/price.out) and [small receipt](native/repair.out) both give minimum one. Only repetition of the same target query is allowed in these record tests. Identifying the deleted index or supporting future edits would be a different target.

## 4. Next foundational reduction

Remove the shared-pair wiring assumption. A candidate below 64 variables can mix contexts across several edges, identify product outputs, or avoid a three-color obstruction altogether. The small-circuit exclusions in [BOUNDS.md](BOUNDS.md) reduce the next search to at least ten variables and seven rows. A global minimum requires a complete treatment of those other presentations, with certificates that exclude lower-dimensional unrestricted solutions or produce matching Pauli solutions. The edge-deletion enumeration does not perform that search.
