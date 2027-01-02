# A deterministic comparator needs at least eight contacts

## 1. What is forced

Keep the exact [Papers 25 interface](../25/Six.md). The same hidden qubit uses arbitrary unknown matrices $M_{r,h}=U_{h,h\oplus r}$ on each retained comparison. The reported bit is r, the unreported first occupation is h. The two report sectors may have unrelated unitaries. The free tools are signed exchanges, pair products, paired preparations, sharp pair measurements, discards, classical coins and full classical feedback. Start without a charged resource. An exact deadline must deliver on **every** nonzero record by the cap. Randomly scheduling a retry within the cap is included in the lower bound.

**Theorem.** No uniform protocol can deterministically produce even one four-mode cat in at most seven raw contacts. Consequently it cannot implement the exact coherent comparison by that deadline. A comparison on halves of two paired Bell blocks followed by the known sign and bit corrections would give the cat. This lower bound is stronger than the earlier six-contact heralded minimum. It does not settle the unrestricted qubit problem at eight and above.

### Keep the public report as part of the word

Use the transcript refinement and forbidden stabilizer projection of [Five](../25/Five.md). On each complete branch record free outcomes, raw reports and a pair refinement of discards. Universal exactness means every pure output component lies on the target ray whenever nonzero. Classical randomization cannot remove the obstruction. Fix coins good simultaneously on a countable dense set and extend by continuity of individual finite unnormalized branches.

For a branch possible somewhere in this family, there is a nonzero forbidden scalar history coefficient vector $b_h$ with affine support and common magnitude up to fourth roots. Indeed replacing every query by the two individual signs leaves only paired outputs, so some fine term overlaps a stabilizer bra orthogonal to the cat. Coherently recording the fine history as an auxiliary proof device leaves an ordinary stabilizer circuit and hence affine support. The necessary identity is

$$\sum_h b_h M_{r_n,h_n}\cdots M_{r_1,h_1}=0.$$

Analytic continuation from independent unitaries gives the identity on arbitrary complex matrices, including singular ones. This is a holomorphic branch identity, with no conjugate amplitudes. Divide out one nonzero coefficient and reduce modulo $1+i$ as in Five. Every nonzero coefficient becomes one. First tie the two sectors to find candidates. Then untie them and check each candidate on **four** generic matrices, retaining each commutative coefficient separately.

[deadline.py](deadline.py) gives a finite proof. In a length-n word a binary path of internal matrix indices contributes one product of n entries, indexed by the report, fine bit, row and column at each slot. Toggle the monomial's membership in a set. Nonempty final sets are explicit parity obstructions. Four bits per exponent suffice. At six only 3 affine supports survive the tied test, at seven only 30. With the first report normalized to zero by swapping the two sector names the surviving report strings are

| Length | Necessary public reports | Surviving support counts |
|---|---|---|
| ≤5 | none | 0 |
| 6 | 000000 | 3 |
| 7 | 0000000, 0000001, 0001000, 0111111 | 30, 9, 3, 3 |

The path convention in the program reads the high digit first in this table, or one may transpose all four generic matrices and reverse order. The list is closed under reversal and sector exchange. Passing the parity check is only necessary. These rows alone do not prove the theorem. An implementation might force the allowed reports. We next exclude that possibility.

### Extract one unreported sign for a proof

Suppose at some slots the two fine alternatives in a sector are replaced by the triangular indeterminates

$$ M_h=\begin{pmatrix}1&0\\u_h&z\end{pmatrix}.$$

The lower left entry of a product on l such slots in time order is $\sum_{j=1}^l z^{l-j}u_{h_j}$. Thus one coefficient fixes the first fine bit to a chosen value and sums over every other fine bit. An isolated slot of a different sector can also be fixed to either value, by putting I on that value and zero on its partner. These substitutions do **not** change the physical protocol. They extract linear combinations of vector amplitudes known to lie in the target subspace, or known to vanish. They work on prefixes as well as leaves. In particular, a nonzero extracted prefix witnesses a prefix physically possible for some unitaries and some input memory.

### A mismatch spends the whole remaining freedom

Suppose a first differing report occurs on a possible prefix. For each possible first mismatch position the table allows exactly one completed sequence, including its length. Hence all further report values on continuations of this prefix are forced. Replace each of those **future** raw operations by the following formal linear map, feeding its forced report to the controller. Read only the first occupation coherently as a control for its chosen hidden matrix, with no projection on the XOR. This agrees with the physical process on every reachable prefix for actual unitaries. Otherwise the opposite parity had positive probability, and trace preservation and termination would extend it to a forbidden leaf. Induct over the remaining operations. Zero-probability past branches stay zero. Free-outcome paths trying to halt early or exceed the allowed length have zero amplitude identically. One may cap the simulation there. All resulting branch identities therefore extend to arbitrary matrices too.

Now fix the first fine bit and the first mismatch's fine bit. If the first mismatch is at slot 2, the first sector is a singleton, so use it as the isolated marker and the triangular matrices in the other sector. If the first mismatch is at slot 4 or 7, its sector is the singleton, so put the marker there and use the triangular matrices in the initial sector. In all cases the extracted continuation after the mismatch consists entirely of free operations, since summing the two first-occupation projectors of each unprojected forced operation gives identity. The prior raw calls, other than the two fixed slots, have become simple XOR projectors.

To use this observation, consider a **simulation** which replaces the first contact by both separate sharp reads, keeps the first fine outcome privately, and otherwise runs the circuit with ideal XOR projectors up to the first mismatch. Any nonzero simulated prefix before that mismatch is possible somewhere physically by the triangular extraction. A mismatch, if encountered, can be refined there to the two sharp outcomes as well.

Take the earliest mismatch position possible in this simulation, over all free outcomes and both initial refinements. All intervening XOR projectors were certain given the history. They have not changed the state. The refined mismatch is therefore reached on a paired state and leaves a paired state. Its continuation in the extraction above is a trace-preserving free protocol including all free outcomes. At least one nonzero paired output must result. Yet every such extracted output must lie in the cat ray, a contradiction. A mismatch outside the table was already excluded by prefix extraction. For a mismatch at 2 the triangular sector starts at the mismatch itself, so the same argument applies without intervening queries.

Finally if there is no simulated mismatch, all XOR projections after the first are certain. Use the triangular extraction for the first fine sign on each whole leaf. It gives exactly this free simulation and hence the same contradiction. A pure paired state has a sharp pair sign whereas the four-mode cat has zero expectation on every pair. This completes the proof.

## 2. Supplied hypotheses

The support restriction uses the discrete pairing gates, no uncharged catalyst and correctly specified reports. The polynomial substitution uses a compiler independent of four arbitrary matrices. Supplying a common conditional update across both sectors changes the admissible family. Arbitrary continuous Gaussian rotations can spoil flat stabilizer support. The theorem concerns finite physical decision trees after fixing the controller coins. No claim is made about an infinite feedback computation squeezed into a bounded physical interval.

## 3. Minimum repair to this argument

The proof extends to a report language in which the first deviation forces a unique suffix and one of the two sectors is a singleton. At eight contacts different viable continuations can share the same first deviation. For example padding an admissible six-slot word with two arbitrary initial letters preserves a polynomial identity. The first branch restriction therefore needs a stronger invariant. This is a limitation of the proof, not evidence of an eight-call circuit.

## 4. Next obligation

[Construction](Construction.md) gives a finite solution for a checkable large subfamily, including the original counterexample. [Boundary](Boundary.md) distinguishes tests for that subfamily from establishing the physical cap.
