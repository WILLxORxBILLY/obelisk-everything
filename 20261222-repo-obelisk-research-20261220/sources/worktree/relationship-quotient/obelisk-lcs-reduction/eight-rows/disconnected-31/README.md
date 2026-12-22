# The Shared Companion Theorem

For the split exterior eight-row problem with holes **01,02,03,04,12**, the two disconnected crossings and the isolated site admit simultaneous Pauli replacement in no greater dimension. The same proof works for **01,02,03,04,14,23**. These give 30 and 15 placements respectively. The exact finite minima lie in {8,16,32}. The three values occur already in the first geometry.

[Written proof](Proof.md) · [Rotatable atlas](index.html) · [8K vector poster](preview.svg) · [Four systems](data.json) · [Lean checks](Probe.lean) · [Axioms](Probe.log) · [Checksums](SHA256SUMS)

![Two identical exchange rows with different exterior signs](overview.png)

## Verification boundary

This is a research proof awaiting independent review. The two programs implement different calculations of the same finite lemma. They do not constitute external refereeing. The operator-to-record argument and the general dimension theorem are written mathematics. The following checks were run in the study directory.

| Evidence | Coverage |
|---|---|
| [Canon queries](queries), [prior replay](prior.log), [audit](audit.py) | No registered solution to this case was found by the topic queries. The prior branching study and its replay copy pass 526 manifest checks each. The earlier transport argument uses an internal vertex. Here the sign demand is computed jointly without an internal vertex. |
| [Construction](verify.py), [first ledger](verify.log) | 2,484 minimal records in 31 and 664 in 207. The high-mask variants give 6,956 constructions and 55,648 signed row checks. These count checks, not distinct systems. [Records](choices.json) contain L, U, s, r, ε, w, the ten auxiliary labels and W's label. |
| [Independent powersets](independent.py), [log](independent.log) | Rebuilds the domain using all hole subsets, checks ranks and sign feasibility by span, and tests the four examples on 512 row-and-ket inputs including all involutions and pairwise tests. |
| [Rational stress test](stress.py), [log](stress.log) | 24 exact row checks through three stages. An input need not already have signed exchanges. |
| [Lean 4.36.0](Probe.log) | 45 declarations including opposite ratios, the scalar-commutant contradiction conditional on saturation, omitted-hole cancellation, two obstruction spaces, the diagnostic rank jump, three recovery lemmas, compiled action and 32 concrete row checks. Only propext, Classical.choice and Quot.sound are permitted. The concrete encoding is checked by kernel reduction. Its general correspondence with the operator model and the full record enumeration are outside Lean. |
| [Native core](native/retention.checked) and [local suite](native.log) | Checked digest replay on six comparison forms and the finite diagnostic. Ranks 6,4,6,6,8,10 correspond to all totals, active totals, then four completed examples including W. Local recovery and finite_model agree on the repair. Charges gives dimension 10 for the last form. |
| [Atlas checks](atlas.log) | Offline scripted DOM tests of 45 placements, both rotations and 512 basis paths. The layout is a projection of the incidence graph and a binary indexing diagram. The matrices and basis paths use the examples. |

On the original host run the following within this folder. The final command is the optional deeper replay on the study copy. The shared Lean cache and engines stay read-only.

~~~sh
shasum -a 256 -c SHA256SUMS
bash replay.sh
bash replay.sh --prior
~~~

## 1. What the record forced

The full record gives the row incidences and signs. The admissible inputs are finite-dimensional Hermitian involutions realizing the commuting row products under the split exterior hypotheses of [§1](Proof.md). Allowed operations include sector counting, reassignment of variables, sign restoration and private product reset. The target is the minimum dimension, with infinity if infeasible. The proof does not require W or V to preserve the sectors used for counting.

For the diagnostic fix core signs ++++−, the other signs positive, exterior columns a,b,ac,bc and no weight-four columns. The site masks below list distinct variables, with ∅ denoting no extra rows.

| Sites | Extra masks |
|---|---|
| 01,02 | ∅ and c at each |
| 03,04,12 | ∅ at each |
| 13,14 | ab at each |
| 24 | c and a |
| 23 | c and a if y=0, c and b if y=1 |
| 34 | a if x=0, ab if x=1 |

The pure ab totals force both opposite c aggregates to flip negatively. Rigidity at 13 and 14 forces 02. For x=0 use just 02, with rank zero auxiliary form. For x=1 rigidity at 34 also forces 01. The two companion rows then coincide, both meeting only 01. The rank is two. At d=16 the product of companions is scalar. For y=1 their required exterior signs are opposite, ruling out 16. The sector bound excludes all dimensions strictly between 16 and 32 here. Adding one qubit separates the signs.

## 2. What it did NOT force

The hole placement alone cannot distinguish the following systems. In particular 10 and 11 agree on the full auxiliary matrix K. They differ in the exterior sign request. Changing only the private mask at 23 doubles the minimum.

| xy | Selected holes | rank K | Extra sign qubit | Exact dimension |
|---|---|---:|---:|---:|
| 00 | 02 | 0 | 0 | 8 |
| 01 | 02 | 0 | 0 | 8 |
| 10 | 01,02 | 2 | 0 | 16 |
| 11 | 01,02 | 2 | 1 | 32 |

In [data.json](data.json) a tag is [label,mask], low bit pairs encode X then Z on successive qubits, and a row entry [p,label] adds phase i to power p. For 11 the auxiliary words on qubits 4 and 5 are Y₀₁=X₄, Y₀₂=Z₅, Y₂₄=Z₄, Y₂₃=Z₄Z₅ and W has auxiliary part X₅. Identity tags still count as columns.

Even signed input exchanges are not forced. In a separate 16-dimensional example put J=P₀₁X₄Z₄, R=(3I+4J)/5, G₀₁=RZ₄ and W=I, V=G₀₁. The active sites 13,14 carry b and 23,24,34 carry a. All three ratios V P_i V P_i at the a sites equal (−7I+24J)/25. Jointly multiplying G₀₁ and V on the left by the inverse rotation and resetting complements gives Z₄, then one may restrict to Z₄ positive. No unitary change of basis alone can turn an originally nonscalar ratio into a scalar.

## 3. Exact minimum repair

The supplied erasure record [31,9,7] specifies the hole mask and the two varying site indices 34,23 in lexicographic order. The table and all other choices are fixed. The target is the exact minimum for this input with no future operations. By Obelisk.recovery_iff_constant_on_fibres the collision between 10 and 11 rules out recovery. The three distinct targets require at least three symbols even with arbitrary auxiliary functions. Reading x(1+y) achieves three symbols. A single binary probe cannot separate all three. Reading the two incidence choices x,y suffices by the same theorem, using the decoder

\[
 d=8\cdot 2^{x(1+y)}.
\]

Thus the exact repair is two bits. This diagnostic concerns information about the instance. The auxiliary qubit in the operator construction is a separate physical resource.

## 4. Next foundational reduction

The [placement count](verify.log) raises the earlier sufficient union from 597 to 642 of 1,024 under the split exterior assumptions. It includes every active graph of maximum degree at most one. This count uses the earlier results for at most four holes or at most one active crossing. It does not claim independent reproof of those results.

The next representative 55 has holes 01,02,03,12,13. Its path 14–23–04 has a shared central site, with 24 and 34 isolated. A single mask choice at the center must realize both crossing tests. The independent pair records used here no longer supply that implication. Unrestricted eight-equation equality remains open.
