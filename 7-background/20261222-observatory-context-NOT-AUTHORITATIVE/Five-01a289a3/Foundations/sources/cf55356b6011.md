# What survives arbitrary Pauli correction?

**No simultaneous projective lift exists for the prescribed twisted turns in base dimension at least six.** The contradiction uses four commuting binary generators. Its smallest local residual group has order two. Requiring closure under the full symplectic action raises that minimum to order 2^(2m+1).

[Single Lean file](PauliReduction.lean) · [Axioms](PxData/axioms.log) · [Replay](PxData/replay.log) · [Native receipts](PxCore/receipts.tsv) · [Census](PxCore/README.md) · [Small dimensions](PxData/low.log)

## Scope and verification

Work in the prior Twisted.Model. The base V has dimension 2m over F₂. The completed Pauli label space E has dimension 2m+2 with nondegenerate pairing Ω. Inside it U = r⊥ has radical ⟨r⟩. For x nonzero, write a = [x]. The specified binary operation on E is Lₓ = Tₐ Tᵣ. Choose Hermitian Pauli representatives and C(P) = ((1+i)I + (1−i)P)/2. We test Gₓ = P(dₓ) C(P(a)) C(P(r)). Each dₓ is completely free in E but fixed across occurrences of x. Changing the order of a Pauli correction just reindexes dₓ. Scalar phases are invisible throughout. The target is the whole signed algebra on E.

The Lean argument has three interfaces. PauliWord checks actual signed-word conjugation, including an arbitrary width rule and a concrete four-qubit obstruction. PxGroup.Laws explicitly takes projective Pauli multiplication, normalization, the uncorrected square and silent commutation as hypotheses for the abstract group reduction. Px.allRelations constructs the upper bound on signed Weyl words using an ordered bilinear multiplication law k with k+kᵀ = Ω. It checks the phase equation modulo four. This is algebraic verification, without a formal Hilbert-space representation theorem. Projective equality is tested by conjugation on all words since the Pauli basis spans the matrix algebra.

Run from this directory with the existing SpReduction.olean and read-only dependencies.

```sh
bash PxVerify.sh
source env.sh
python3 -B PxLow.py
python3 -B PxCore/run.py
python3 -B PxReceipts.py
shasum -a 256 -c PxManifest.sha256
```

Lean 4.36.0 ran single-threaded with warnings fatal. All 75 local theorems and the imported recovery bridge passed the axiom audit with only propext, Classical.choice and Quot.sound. Replay passed with the compiler-generated unsafe recursion helper for wordPhase excluded by the replay tool. The defining recursive function and theorems were checked. Protected source checksums and the earlier SpReduction receipts passed. Native requests include local charges, composition, finite_model and recovery, plus Core comparison, word, operator and finite. Each of the 15 Core requests carries its expected native digest. All 20 stored engine responses were independently replayed. The Python census and small-dimension group traversals are separate computational checks.

## 1. What the record forced

Moving corrections through the generators gives the following Pauli labels for a square and for exchanging silent distinct x,y with a = [x], b = [y], u = dₓ, v = dᵧ.

```
sₓ  = (1+Ω(u,a))a + (1+Ω(u,r))r
cₓᵧ = Ω(u,b)b + Ω(v,a)a + (Ω(u,r)+Ω(v,r))r
```

Take independent mutually orthogonal x,y,z and t = x+y+z. Then [x] = [y]+[z]+[t] because the two radical offsets cancel. Even granting errors in ⟨r⟩, the square at x requires Ω(dₓ,[x]) = 1. Commuting x with y,z,t requires the other three pairings to vanish individually by independence modulo r. Linearity gives 1 = 0. This is Px.star. The obstruction is already present on a totally isotropic three-space.

Four elementary constraints are minimal. The concrete deletion certificates below are Lean checked. More generally, any three square or silent commutation constraints admit corrections. With no square choose zero. Otherwise there are at most two edges. Prescribe Ω(dᵢ,r) = 1 everywhere, value one on the own axis for each required square and zero on each neighbour. At most three axes constrain one correction. The only possible dependence modulo r among three distinct nonzero axes is x = y+z. In this case the two incident silent edges imply y⊥z and [x] = [y]+[z]+r, precisely consistent with the prescription. Nondegeneracy extends each functional. This general minimality argument is in prose. The count refers to elementary constraints, since a different presentation can bundle equations.

The dimension threshold is also sharp for this twisted model. [PxLow.py](PxLow.py) uses n = 4 or 6 anticommuting Majorana generators, r their full support, and V the even supports modulo r. Choose pairs among the first three indices for n = 4 and all six for n = 6. They represent all nonzero classes. The pair transvection swaps those two Majorana labels. For i < j the correction with support r minus j implements the unsigned permutation of the Majorana generators after the r turn, using the script's Hermitian convention. An odd permutation reverses the sign of the r monomial, hence inverts its quarter turn projectively. Thus the r turns cancel in pairs. Exhaustive traversal records one signed action per base action for all 6 and 720 elements respectively. This is the twisted choice in both small ranks.

## 2. What it did NOT force (exact collision witnesses + supplied choices)

Use r = IIIX and A,B,C,D = XIIX, IXIX, IIXX, XXXX. The four tests compare AA with the empty word and AB, AC, AD with their reversals. PauliWord.noAssignment evaluates these on Z₁, Z₂, Z₃, Z₂ respectively. Removing any one test allows the others. In increasing qubit order the low bit of each mask is qubit one, and masks denote Z corrections.

| Omitted test | A | B | C | D |
|---|---:|---:|---:|---:|
| AA | 0 | 0 | 0 | 0 |
| AB | 12 | 0 | 9 | 9 |
| AC | 10 | 9 | 0 | 9 |
| AD | 14 | 9 | 9 | 0 |

All four axes are pure X, so the ignored X masks and scalar phases cannot change these defects. The exhaustive 16⁴ search finds four minimal inconsistent subsets among all 1,024 subsets of the ten elementary tests. They are the four choices of central vertex. Three effective assignments attain the optimum.

At masks (12,12,11,11), AB versus BA and CD versus DC both differ by XXII. Conjugation by this residual reverses ZIII. A scalar cannot do that. The identity and XXII give the same record on every probe commuting with XXII. That probe restriction is supplied explicitly. ZIII already belongs to U, so the collision would disappear with unrestricted internal probes.

## 3. Exact minimum repair

* **Deleting elementary relations.** One deletion repairs the four-test contradiction. Among all ten tests at least two must fail since a single failure can touch at most two of the four inconsistent subsets. PxCost.minimum proves the sharp value two for arbitrary signed corrections.
* **Closing the local group.** The optimum leaves only the subgroup {I, XXII}. Every local turn fixes XXII projectively. The four base transvections generate an elementary abelian group of order 16. Indeed their rank-one increments multiply pairwise to zero and are linearly independent, since the fourth outer product has off-diagonal entries in the independent triple's coordinates. Squares and exchanges therefore suffice for every local relation. One residual bit is necessary and sufficient. PxCost.collision, repair and sufficient apply Obelisk.recovery_iff_constant_on_fibres directly. An extra readout succeeds exactly when it separates the two labels, as ZIII does.
* **Closing the full group.** Any admissible Pauli kernel K must be stable under every Lₓ. Px.escapeLine forces a nonradical vector in K ∩ U. PxKernel.invariant forces U ≤ K. PxFinal.exactKernel proves that inclusion is equivalent to satisfying the square and silent commutation tests in the quotient under the stated group laws. PxFinal.noSection rules out a faithful projective Pauli subgroup. For sufficiency choose all corrections zero. Equal base words have equal binary action on E by the earlier section theorem. Their signed phase difference is additive and vanishes on r, hence equals 2Ω(z,−) for some z ∈ U. Px.allRelations proves this for every pair of words. Consequently **U is the least stable Pauli kernel attainable over all choices**. Equivalently, if retaining residuals, the image of relation words is normal under corrected generators and contains U, with equality for the uncorrected choice.
* **Decoding.** For a collapsed identity record, PxFinal.decoder and bits apply Obelisk.recovery_iff_constant_on_fibres to the identity target on U. A decoder exists exactly for injective auxiliary records. The minimum is 2m+1 binary outputs by cardinality and basis coordinates. For m = 3 the native calculation gives 128 labels and seven probes. If all internal comparisons on U are already supplied, their kernel is ⟨r⟩, so just one additional comparison pairing nontrivially with r suffices and is necessary. Decoding a defect does not remove it.

## 4. Next foundational reduction

Which corrections actually attain the global minimum? There is a further short deduction. Write εₓ = Ω(dₓ,r). Each corrected turn changes the sign on the r observable by εₓ. If every relation residual lies in U, this sign must descend to a character on the base group. All transvections are conjugate and the seven-turn identity forces their common bit to vanish. Conversely dₓ ∈ U for every x suffices by stability and the uncorrected upper bound. Thus a single correction outside U forces the full E as the residual subgroup, costing one further bit. This last characterization is a prose corollary, independent of the verified minimum. The next problem is to classify subgroups on which this character survives and the residual extension can split.
