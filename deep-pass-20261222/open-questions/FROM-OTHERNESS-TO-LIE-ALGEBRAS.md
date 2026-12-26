# From otherness to Lie algebras: the chain reduced to its foundation (Dec 26)

Agent-written, 2026-12-26 (UTC). Billy: "Keep going go even way more deeper and reduce to the most foundational".

The whole bare frame is traced back here to the one primitive the register starts from, otherness: a yes/no table of which items differ. Each link is marked by status:
- **register**: stated in the register (D1 to D7, F1 to F22);
- **decision**: one of Billy's four decisions;
- **checked**: derived and checked here, with the script named;
- **standard**: standard mathematics, not re-proved;
- **outside**: a published result;
- **reading**: my reading.

## The chain

1. **Otherness.** A symmetric yes/no table with no self-otherness (F2: an item is silent to itself), on the starting items. *register*
2. **Meanings form a binary space with an alternating comparison.** The meanings are the items' rows, `other` is XOR, and comparison extends bilinearly. It is alternating and nondegenerate, of even rank (F7, F8). *register*
3. **That space has one operator form, once two conditions are asked for.** Ask for invertible operators where `other` is the product (up to a scalar), "other" is "anticommute", and the realization is irreducible. Up to equivalence the answer is the Pauli operators on half the rank in qubits: the finite Stone–von Neumann theorem. *standard* Both conditions are needed. Without "other = anticommute" there are realizations where everything commutes, such as diagonal sign matrices; and the size 2^n needs irreducibility (a trace argument shows only that each plane doubles the dimension). The register itself only proposes this reading: F8 calls the Pauli table "background knowledge, not yet source-checked", F4 lists it as the proposal OF.3, and the phrase "the Pauli reading" is F18's. *register proposal* Step 3a gives the collection-side reason for asking for exactly these conditions. (Corrected after audit J: this step was tagged *register*, and the conditions were left implicit.)
3a. **The operator form is the collection's own, not an outside reading.** The Dec 13 Core multiplies signed words, with phase rule "phase: (phase + right.phase + (z.dot(right.x) ? 2 : 0)) % 4" (Q156), where the sign comes from an AND crossing (Q45). Implemented exactly as written (`tools/signed_words_check.py`, 1 to 3 places), it is a group, and it is the Pauli group: the map to i^phase XˣZᶻ is faithful onto it. *checked*
   - Swapping two words flips the sign exactly when their profiles are other: w_u w_v = (−1)^B w_v w_u. So "other" is "anticommute" by the Core's own rule. This settles the register's Q158 ("exactly the commutation table of single-qubit Paulis"), which Q159 marked "not yet source-checked". *checked*
   - The comparison is the parity of crossings counted both ways round, and a word's square sign is the parity of its crossings with itself. The words that square to −1 are exactly the hyperbolic quadratic set, the so(2^n) family. *checked*
3b. **"Both" is a quarter turn.** For any two words that each square to +1, (ab)² = abab = (−1)^B·aabb = (−1)^B. So the F5 "both" of a positively related pair, realised as the product, squares to −1: it is a quarter turn. *checked, and one line of algebra*
   - The four distinctions are then 1, e₁, e₂ and e₁e₂ (neither, is, isn't, both). Two anticommuting involutions behave like perpendicular unit vectors, and their product is the plane's unit bivector, the imaginary unit of geometric (Clifford) algebra. *standard*
   - F5 notes that "both" and "neither" do not depend on the frame: "Swapping a and b swaps _is_ and _isn't_; _both_ and _neither_ are invariant." (Q369). In these terms, the frame-free pair is the plane's scalar and its rotation. *reading*
3c. **What the sign is: the comparison's own record, kept beside the meanings.** (`tools/sign_record_check.py`, 1 to 3 places) *checked*
   - Moving one word past another flips its sign exactly when the two are other: a·x·a⁻¹ = (−1)^B(a,x)·x. So "conjugate and read the sign" is "compare", and the commutator of two words is the central sign (−1)^B.
   - The signs form the group's centre, and dividing them out leaves exactly the meaning space. So the sign does not live among the meanings; it lives beside them.
   - My reading: this is the pass's earlier finding that a kept record (a witness, a trace) sits beside the comparison space, not inside it (memory note "record is beside comparison"; NEW-RESULTS 15c on the other branch). In the signed words, "beside" is the centre. *reading*
3d. **What is forced and what is chosen.** *checked + standard*
   - **Forced:** once a sign is kept compatibly with `other` (a group whose quotient by the signs is the meaning space) and it records comparison at all, the swap sign must be (−1)^B. Keeping nothing (a commutative group) is the other option. It records no comparison, so it cannot hold a witness.
   - **Chosen:** the square sign. It is a quadratic form Q with Q(u + v) = Q(u) + Q(v) + B(u, v). There are 4^n such forms, in exactly two classes by their number of zeros (the Arf invariant), checked for n = 1 to 3. The Core's AND crossing picks Q = z·x, of Arf 0, whose ones (the words squaring to −1) are the hyperbolic set, the so(2^n) family. A form of Arf 1 gives the elliptic set, the sp(2^n) family.
   - So the two quadratic families are the two possible choices of square sign. The full family, and the comparison itself, do not depend on the choice. *checked*
3e. **Why a record is kept: decision 1 needs one, and keeping it fixes the group up to one bit.** *decision + reading + checked*
   - Decision 1 reads F2's positivity as witnessed: a comparison with outcome 1 was performed. A witnessed outcome is one that exists somewhere, so the frame already keeps a record. *decision*
   - Reading I says a performed trace is a derivation with an old meaning, so the record is not a meaning: it sits beside the meanings. *decision* (my reading that this places the record beside)
   - Suppose the record composes along with `other`: one bit per comparison, in a group whose quotient by the record is the meaning space and whose commutator is the comparison. *reading* Then every possible one-bit rule (8 at one place, 1,024 at two, `tools/record_group_check.py`) gives a group of this kind, and they fall into exactly two types, the two extraspecial types. *checked* At one place these are the dihedral group of the square (real X and Z) and the quaternion group (i, j, k all square to −1, with i·j = k as "both"). *checked*
   - The two types are the two square-sign choices of step 3d. The Core counts its phase in quarter turns (mod 4), and its one-place group holds both types, so with quarter turns the choice is absorbed into one group, the Pauli group. *checked*
   - So, given decisions 1 and 2 and that records compose with `other`, the operator form is not chosen. It is the least group that keeps a witnessed comparison beside the meanings. *reading*
3f. **The premise "records compose with `other`", reduced.** (`tools/record_premise_check.py`) *decision + reading + checked*
   - Attach a record bit to each item, with the record of a combination = record of the first + record of the second + a correction. By decision 4 (the law reads present meanings only), the correction reads only the two meanings. At one place there are 512 such corrections.
   - **Bracketing.** The records of ((xy)z) and (x(yz)) agree exactly when the correction is a cocycle, which is exactly when combining is associative, a group (checked in every case). 16 corrections pass. That the record should not depend on how an expression is grouped is my reading. Its ground is that the groupings denote the same query (F4, F6), and each comparison inside them is the same comparison. *reading*
   - **Registering the comparison.** Of those 16, the 8 whose swap correction is the comparison (decision 1: the outcome is witnessed) all give the dihedral or the quaternion group. The other 8 give only commutative groups, records that never register a comparison. Bilinearity was not assumed. For more places, every cocycle is cohomologous to a bilinear one (standard), so step 3e's enumeration covers them. *checked + standard*
   - So the premise left by step 3e reduces to decisions 1 and 4 plus one reading: a record does not depend on how its expression is grouped.
4. **Every .obl word of the bare frame is an operator fact.** (`tools/foundations_operator_check.py`, 1 to 3 qubits, explicit matrices) *checked*

| .obl | Operator |
|---|---|
| nothing is other than itself; `other(p,p)` = 0 | W² = I |
| `other` = XOR | W_u W_v = phase × W_(u+v) |
| `compare` B(u, v) = 1 | W_u and W_v anticommute |
| turn T_a(x) = x + B(a,x)a (F18) | conjugation by the quarter rotation exp(iπ/4·W_a) |
| `produce`(x, y) = B(x,y)(x + y) | the commutator [W_x, W_y]: the zero operator if they commute, 2·W_xW_y if not (here produce's 0 means "no product", the zero operator, not the zero meaning, whose operator is I) |
| witness identity B(T_a x, x) = B(a, x) | holds |

5. **The process is commutation.** With decisions 1 to 4 and reading I, every positive comparison that is performed leaves its sum, and with a witnessed one there is no last step (`WHY-A-STEP.md`, `HOW-A-WITNESS-HAPPENS.md`). In operators: every anticommuting pair that is commuted leaves the commutator. A step happens because a positive comparison is performed (decision 1, witnessed positivity), not because the start merely holds an anticommuting pair, which a frozen world also does. *decision + checked* (Corrected after audit J.)
6. **Reach is the Lie algebra the start generates.** The meanings ever reached, the positive closure of the start, are exactly the Pauli basis of the Lie algebra generated by the start's operators. It has the same size as that algebra's dimension in all 40 random starts tested. *checked* This is the dynamical Lie algebra of the start, in the physics term.
7. **The connected types agree with the Pauli Lie algebras.** For a minimal (Lie-algebraically independent) set of Paulis with connected anticommutation graph, the generated Lie algebra is free-fermion so(n+1), sp(2^n), so(2^n) or su(2^n), up to controlled direct sums (Aguilar, Cichy, Eisert and Bittel, arXiv 2408.00081, Theorem 2). *outside* The collection classifies something narrower: sets closed under positive sums, spanning a nondegenerate space (`Zoom/Classification.md`, via Seven's theorem), with five families. Its families are of the same four types. The full family and the two quadratic sets were matched set for set with matrices (`operator_reading_check.py`). The edges families were matched only in combinatorics: Jordan–Wigner pairs on 4 and 6 modes behave like edges, but as sets they span a space with a radical, so they are not themselves reaches. *checked, partly* So the two classifications agree on the types; they are not the same classification. (Corrected after audit J.)
8. **Weights: equal weight, the one symmetric weighting.** The symmetries of each family (the symplectic group on the full space, the orthogonal group of the quadratic form, permutations of the marks for edges) move any basis element to any other, so equal weight is the only weighting they all preserve. *standard* From every start checked whose reach hangs together and has more than 3 meanings, the process ends there (in split reaches the leading piece takes all the weight) (`whole_fibre_check.py`, `larger_tables_check.py`). *checked* This happens above one qubit; at one qubit it swings for ever around exactly 1/3 each (`one_qubit_check.py`). *checked* Convergence is not proved in general (`MEASURE-FROM-THE-PROCESS.md`, last sections).

## In one sentence (my reading)

From one primitive, otherness (with the Core's sign kept as an AND crossing), the register gives a binary symplectic space. Asked to be irreducible with "other" as "anticommute", that space has one operator form, the Paulis, and the Core's own signed words are that form. Each .obl word of the bare frame in the table above is an operator fact. The bare process is then repeated commutation of performed anticommuting pairs. It reaches the Lie algebra the start generates, which is of one of the classified Pauli Lie algebra types. When that reach hangs together and is larger than one qubit, it ends at the algebra's one symmetric weighting (checked, not proved). *reading*

## What is not settled

- Convergence to equal weight from every start: checked, not proved.
- Why otherness should be read as operators: step 3a answers it from the collection itself. The Core's signed words, built on Dec 13 from XOR and an AND crossing, are the Pauli group. Why keep a sign at all: steps 3c and 3d say what it is (the comparison's record, kept in the centre, beside the meanings) and what keeping it forces. That a record must be kept follows from decision 1 (witnessed positivity), and step 3e shows what keeping it fixes. Step 3f reduces composing with `other` to decisions 1 and 4 plus one reading: a record does not depend on how its expression is grouped.
- The Born rule: the tie requirement remains its premise (`MEASURE-FROM-THE-PROCESS.md`).
