# The Two Unmarked Sites Theorem

For the split exterior problem, if at most two edge classes contain an unmarked variable, every finite-dimensional solution has a Pauli replacement in no greater dimension. This is a written proof using earlier results, pending independent review. The unrestricted case remains open. No eight-equation dimension gap was found.

[Interactive atlas](index.html) · [Vector poster](preview.svg) · [Lean source](Probe.lean) · [Axioms](Probe.log) · [Receipts](SHA256SUMS)

![The four dense cases](overview.png)

The input is an eight-row binary linear constraint system. Five rows have even column counts and negative total sign. Rows a and b have private variables and c has no private variable. Both exterior products W on ac and V on bc occur. Solutions use Hermitian involutions on a common nonzero finite-dimensional complex space, commuting in each row and multiplying there to the prescribed sign. Identity and repeated values are legal. The target is the minimum dimension, allowing changes of assignment. A signed exchange means XY=±YX with a scalar sign. The result makes **both** exterior factors signed through Pauli replacement. It makes no assertion about preserving their original spectra or the statistics of individual tags.

Each edge of K₅ denotes a class of variables meeting exactly those two core rows. A site is unmarked if some such variable meets none of a,b,c. Every other site is active. A crossing is a pair of disjoint edges of K₅. The ten sites and fifteen crossings form the Petersen graph. Weight-four variables are allowed throughout. The assumptions do not include scalar heavy sectors invariant under the original exterior factors.

| Scope | Labeled patterns | Argument |
|---|---:|---|
| No unmarked sites | 1 | [Covered Edge Theorem](Propagation.md) |
| One unmarked site | 10 | [One Unmarked Edge Theorem](OneHole.md) |
| Disjoint unmarked pair | 15 | [Disjoint Pair Theorem](Matching.md) |
| Incident unmarked pair | 30 | [Shared Vertex Theorem](Fork.md) |
| Zero crossings among active sites | 76 | [Direct assignment](Sparse.md) |
| One crossing among active sites | 135 | [One Crossing Theorem](Sparse.md) |
| Other patterns | 757 | Additional hypotheses needed by these arguments |

The first six rows give 267 of 1,024 empty-mask patterns. This is a sufficient classification. The last row includes many systems already settled by [earlier tests](prior/Split.md) or the [Exterior Fourier Theorem](Fourier.md). Neither counts of systems nor probabilities are implied.

The dense proofs use the [pentagram reduction](prior/prior/README.md), the [single-product arguments](prior/Single.md) and the [signed-factor extension with heavies](prior/Split.md). In applying the latter, the empty tag can remain at a hole. It equals the site total times its c aggregate. There is no non-c a-bearing tag at a reduced hole. The spectral functions in the proofs are chosen on finite spectra. Sector restrictions are made after checking invariance, except where explicitly used only for a lower bound.

## Verification

* [Probe.lean](Probe.lean) checks 53 declarations under Lean 4.36.0 using the shared cache. These include group calculations, finite parity, the two-input recovery argument, compiled action and 40 concrete row tests. Only the standard three axioms occur in the ledger. The Hilbert space arguments, case reductions, incidence enumeration and universal quantifiers of the written results have not been formalized end to end.
* [onepair.py](onepair.py) imports [matching.py](matching.py), [graph.py](graph.py) and [base.py](base.py). It replays the 34 orbits, the dense escape assignments, the 311 minimal choices and 2,488 row tests for the latter. See [results](audit.log), [lifts](lifts.json) and [five systems](data.json). Each lift record is ordered i, j, isolated sites, isolated masks, selected holes, companion, binary rank, W label, site-mask-label triples. The word pair [p,m] denotes i raised to p times the X-before-Z product with alternating X,Z bits starting at the least significant bit of m.
* [stress.py](stress.py) uses rational arithmetic on 160 assignments and 480 ratios. [Atlas tests](atlas.log) use a simulated DOM and the static overview was inspected. The atlas uses a rotatable graph layout. Euclidean distances in the layout carry no mathematical meaning.
* [Native replay](native.log) verifies the full Petersen and six-cycle ranks 6 and 4 and the recovery diagnostic. The core digest was returned identically on checked replay. See [requests and responses](native/), [queries](queries) and [prior replay](prior.log). All 267 original manifest entries passed in both the frozen study and the local copy. A timed-out native replay deep in the copy was resumed with [resume.sh](resume.sh). The earlier inputs and negative results are retained.
* Run **bash replay.sh** here with the read-only shared cache and suites. Add **--prior** to replay the nested historical controls. [integrity.py](integrity.py) also checks the original prior study in its workspace location. All new work is confined to this folder. No Lake build was run.

## 1. What the record forced

The full signed supports determine the optimization problem. The dense mechanism is local. Interior wedges equate squared exchange defects. A nonidentity common square forces enough singleton masks for an explicit three-qubit solution. In the other branch a paired spectral correction removes rotations. When two unmarked sites share a vertex, the reverse projection controls the aggregate at their shared leaf while leaving the individual flip signs free.

At the sparse end, the [Single Crossing Five Qubit Theorem](Sparse.md) gives an exact example of minimum 32 in both models. Four selected c labels have two independent crossings. Their multiplicity algebra must supply two compensating qubits in addition to the three core qubits.

## 2. What it did NOT force

For a diagnostic with exactly two input assignments, retain the ten core totals in the same order and dimension. Fix the signed system in [stress.py](stress.py) with u=0, v=1 and hole=false. At 01 the a and c tags are X and P₀₁ X. Put c on 02,03,04, a on 12,13,14 and b on 23,24,34. Put W=X, V=I and reset private signs. Here X is a variable name. In the two assignments use X=Z₄ or X=R Z₄, where J=P₀₁ X₄ Z₄ and R=(3I+4J)/5. All core totals, supports and row signs agree. Both spaces have dimension 16. The exchange W P₂₃ W P₂₃ is I in the first and (−7I+24J)/25 in the second. Thus the target bit “does W exchange by a sign with P₂₃” differs on one fibre. The earlier [double-unsigned example](prior/stress.py) also survives replay, with a Pauli replacement. Neither diagnostic gives a dimension gap.

## 3. Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres, no decoder of the erased diagnostic can give the signed-exchange bit on both inputs. One supplied binary probe records whether the coefficient of J in that exchange is nonzero. Return 1 when the probe is zero and 0 otherwise. The repaired fibres are constant by the same theorem. This proves an exact minimum of one bit for these two assignments with this allowed probe and no future operations. The observation is an exact algebraic readout, with no claim of a single-shot physical measurement. It is distinct from the qubit lower bound. Lean checks the two-entry table, and exact arithmetic connects the table to the operators.

## 4. Next foundational reduction

Any strict gap here needs at least three unmarked sites, at least two active crossings and unitary minimum at least sixteen by the [Eight Dimensional Theorem](Fourier.md). The first uncovered three-site example by bit mask is 01,02,03. Its only interior site is 04, with no interior edge on which to start square transport. This identifies a failure of the argument, without implying a counterexample. The [Character Block Theorem](Fourier.md) gives a sufficient next target for arbitrary hole cycles. It suffices to realize the same V exchange signs on each tested generator and its flip. The projection then supplies signs on all ten totals. Establishing this compatibility without additional assumptions remains open.
