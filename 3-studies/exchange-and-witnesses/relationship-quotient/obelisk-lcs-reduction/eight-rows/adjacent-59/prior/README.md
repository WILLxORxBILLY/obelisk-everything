# The Tetrahedral Parity Theorem

**For holes 01,02,03,12,13 and all 30 relabelings, simultaneous Pauli replacement holds in the split exterior model.** The exact minimum of a solvable system is 8, 16 or 32. All three occur even when only the two isolates change. The proof derives the common action at 23 and the parity constraint across all four arms.

[Proof](Proof.md) · [Interactive atlas](index.html) · [8K vector poster](preview.svg) · [Mask solver](solve.py) · [Examples](witnesses.json) · [Lean](Probe.lean) · [Axiom ledger](Probe.log) · [Manifest](SHA256SUMS)

![The path, its complementary tetrahedron and the two auxiliary pairs](overview.png)

## Verification and replay

This is a research proof awaiting independent review. The written argument is independent of the finite enumeration. The general operator reduction, dimension lower bound and construction are not fully formalized. The programs are two local implementations, not external refereeing.

| Evidence | Scope |
|---|---|
| [Queries](queries), [prior replay](prior.log) | The registered recovery, binary sign and calibrated-powers results give no registered solution of this shared-center case. The earlier disconnected study and the replay copy each passed 574 manifest checks. Its two independent crossing choices need replacement when both pairs use 23. |
| [Construction](verify.py) and [ledger](verify.log) | 1,029 direct assignments and 43,200 abstract residual records. The residual domain is 9 ordered leaf type pairs × 25 isolate type pairs × 3 center classes × 32 hole lists × 2 heavy flags. Overlapping or redundant records are allowed. The 26,538 feasible records use 24,296 ordinary, 2,148 heavy and 94 split constructions. Each distinct cached construction has all eight signed rows checked. |
| [Independent program](independent.py) and [output](independent.log) | Different parity and color calculation, reconstructing the binary labels for every feasible record, checking exchanges and zero row sums. Classifies all 5,832 triples of reduced mask lists at the center and leaves. Tests phases, products, involutions and commutations on 512 row-and-ket inputs for the four examples. |
| [Lean 4.36.0](Probe.log) | 46 declarations. Includes common flips, the central odd factor, the rigid-center implication, isolating a ratio, the arm product identity, exact adjacency, the diagnostic minima, three recovery lemmas and 32 concrete signed rows. Only propext, Classical.choice and Quot.sound are allowed. Uses Obelisk.BinarySign.compiled_action and Obelisk.recovery_iff_constant_on_fibres. Finite evaluations use decide +kernel. |
| [Native core](native/retention.checked) and [suite](native.log) | Digest checked twice. The total, active and four completed diagnostic comparison forms have ranks 6,2,6,6,8,10. Local recovery and finite_model return a two-bit repair. Local charges gives dimension 10 on the last form. These checks concern the supplied finite model. |
| [Rational controls](stress.py), [solver controls](solve.log) | A noncentral input through three exact stages, a parity failure with all four possible heavy repairs, and a separate flexible-isolate repair. |
| [Atlas tests](atlas.log) | Offline scripted DOM checks of 120 placement and diagnostic combinations, three rotatable drawings and 512 ket paths. The tetrahedron displays combinatorial incidence. The cube dots index basis states. The printed Pauli words retain phase. |

On the original host, run from this directory with the read-only engines and Lean cache. The optional last command also replays the prior fixtures on the copy.

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh
bash replay.sh --prior
~~~

The solver accepts the reduced antichains in the representative labeling. Use lexicographic K₅ edge indices 0 to 9. A mask has weights a=1,b=2,c=4. D is a bit set of holes offering c. The optional heavy argument is its missing vertex, 0 to 3. The output uses canonical core signs ++++− and positive exterior signs. A tag stores [Pauli label, mask]. A row word [p,m] denotes i to power p times the X-before-Z word, with successive pairs of bits in m giving X and Z exponents. A result of None means infeasible under the proof. Example use for the largest diagnostic follows.

~~~python
from solve import solve
result = solve({3:[3], 6:[1], 7:[1,4], 8:[2], 9:[3]}, 21)
assert result["dim"] == 32
~~~

In [choices.json](choices.json) each row is [L,t,D,h,b,f,k,certificate]. L lists the arm types in proof order, encoded A=1, B=2, R=3, C=4, F=5. The value 99 denotes infinity. Feasible certificates contain the selected hole bits, requested signs, construction name, sign or edge word, W and the auxiliary labels. Abstract type codes are separate from the solver's actual masks.

## 1. What the record forced

The full record supplies incidences and signs. The admissible inputs are Hermitian involutions on one nonzero finite-dimensional complex space, satisfying all row products and commutations, with the five-row odd dependency and private/exterior hypotheses of [§1](Proof.md). Sector counting, reassignment and private sign reset are permitted. We seek the least dimension.

The common flip blocks any central tag that lacks a disjoint choice at either leaf. In the residual case the surviving central c factor is odd. Regard the four sites through vertex 4 as vertices of a tetrahedron. Each other site affects exactly two arms. An opposite pair of selected edges requires an independent auxiliary qubit. The minimum b counts these pairs subject to rigidity. The minimum f adds even parity on the odd arms assigned to b-only. In the residual case the exponent beyond the three core qubits is f, or min(f,b+1) in the presence of a heavy through 4 or an arm offering both private singletons with a neighboring c option. See the proof for the precise qualifications and constructions.

## 2. What it did NOT force

Fix the core signs ++++−. Outside the core take private a and b and both ac and bc, with positive extra signs and no heavies. At holes 01,03,12 take both empty and c tags. At 02,13 take only empty. At 04 put ab, at 14 put a, and at 23 put separate a and c tags. At 34 take a when x=0 and ab when x=1. At 24 take a when y=0 and b when y=1.

| xy | Minimum selected holes | Opposite pairs | Dimension |
|---|---|---|---:|
| 00 | 12 | none | 8 |
| 01 | 12 | none | 8 |
| 10 | 01,12 | 23–01 | 16 |
| 11 | 01,03,12 | 23–01 and 12–03 | 32 |

Write u,v,w for the negative choices at 01,03,12. The 04 requirement gives w=1. If x=1, rigidity at 34 gives u=w. If y=1, the b arm 24 requires u=v by row 4. These are sufficient by the construction. The extra cost is u+vw. The isolated sites therefore change the minimum even with every path incidence fixed.

The [rational control](stress.log) has a different set of masks on the same geometry. Take J=P₀₁X₄Z₄, R=(3I+4J)/5, G₀₁=RZ₄, W=I and V=G₀₁. Sites 23,24,34 carry a and 04,14 carry b. The three V ratios at a sites are all (−7I+24J)/25. Multiply G₀₁,V by the inverse rotation on the left, update complements and then restrict to Z₄ positive. This shows why the replacement theorem must allow changing the input representation.

## 3. Exact minimum repair

The supplied erasure [55,9,8] records the hole mask and the sites of the erased choices at 34 and 24. All other choices are fixed as above. There are no future operations in this diagnostic. The target is minimum dimension. States 10 and 11 collide at different dimensions, so Obelisk.recovery_iff_constant_on_fibres rules out recovery. The three target values force at least three symbols even for arbitrary auxiliary functions. Reading x(1+y) attains three. A single binary probe fails, and reading x,y suffices by the same fibre theorem with decoder

\[
d=8\cdot 2^{x(1+y)}.
\]

The exact repair is two binary probes. The physical qubit cost is a different claim proved by the operator argument.

## 4. Next foundational reduction

The 30 placements add to the [prior sufficient union](prior/README.md) of 642, yielding 672 of 1,024 under the split exterior hypotheses. This count inherits the earlier cases. It does not independently reprove them.

The next representative 59 has holes 01,02,04,12,13 and active path 23–14–03–24 plus isolate 34. The two internal sites are now adjacent. The four remaining active sites after deleting one internal site no longer form one commuting star. The next implication to establish is whether the two common-flip tests can always be realized on one background without exceeding the input dimension. The unrestricted eight-equation question remains open.
