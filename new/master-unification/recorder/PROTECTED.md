# When a protected Pauli action can carry the sign

[Native dual search](protected/Dual.obl) · [Reversed challenges](protected/Negative.obl) · [Integer verification](code.py) · [Output](logs/code.log)

## 1. What is forced

The [new protected-code result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/265ab5e5acea94884428d09db7ac79e385c059ee/new/joint-acquisition-frontier/PROTECTED-CHARGED-CODE-20270102.md) gives a logical action of the correct grades, and a failure of the canonical pair to have scalar commutator. Two corrections suffice to fix that pair **on the entire logical space**. Requiring projectively consistent order at every silent pair in the whole 120-actor menu is impossible, even with an auxiliary system that preserves the logical Pauli algebra factor.

**Silent family theorem.** Let a₁,…,aᵣ be distinct nonzero, pairwise perpendicular binary Pauli grades on k qubits. Require unitary lifts of the transvections by conjugation on Pauli grades, with each square scalar and every pair commuting up to a scalar. These lifts exist exactly when the grades are linearly independent. When independent, every prescribed symmetric binary array of pairwise minus signs with zero diagonal is attainable. One may make the lifts involutions by scalar phases. This theorem concerns complex unitaries. The specific pair constructed below uses only real matrices.

**Proof.** Write Pᵥ for a Pauli with grade v, with phases ignored in subscripts. For a Hermitian Pauli Q of grade a choose Lₐ=(I+iQ)/√2. Direct multiplication gives transvection Tₐ on grades and square of grade a. The L's for silent grades commute. Any other lift is Pᵥ Lₐ times a scalar. Indeed a unitary fixing every Pauli grade changes the Hermitian basis elements by signs, which form a character by multiplication. Nondegeneracy realizes that character by conjugating with a Pauli. The remaining unitary commutes with the full matrix algebra and so is scalar.

The square of a corrected lift has grade v+Tₐv+a=(1+B(a,v))a. The difference of the two product grades after canceling the common L factors for i≠j is

    B(aᵢ,vⱼ)aᵢ + B(aⱼ,vᵢ)aⱼ.

It must vanish. As distinct nonzero binary vectors are pairwise independent, the complete condition is **B(aᵢ,vⱼ)=δᵢⱼ**. A dual list exists exactly under the asserted independence. With this list the cross Paulis commute with the other L factors, hence the remaining sign is B(vᵢ,vⱼ). Adding aⱼ to vᵢ toggles that pair alone, without changing any dual condition. This proves both directions and arbitrary sign control. No other relation among these independent commuting transvections is missing. A nonempty subproduct moves the corresponding dual vector. ∎

The linear equations cost polynomial binary elimination time. At most k silent actors can be independent. In the odd-charge convention any dependence has even length. There are no dependent triples. Breadth over the produced rows and [actual dual tests](protected/Dual.obl) finds (1,7,8,14), with 14=1+7+8. Any three permit arbitrary signs. All four cannot even admit scalar commutators together with scalar squares. The native simultaneous four-column test finds a contrasting independent maximal roster (1,7,8,97). Testing the 120 rows suffices for independence when witnesses exist. The failure on the first quartet extends to every possible correction because of the explicit dependence.

### Exact repair for the incoming pair

Use the peer hyperbolic pairs (6,33),(9,18),(105,106),(151,255). The coordinates x,z are the respective comparisons with the second and first entries. In this chart 1 is (12,8) and 7 is (13,8). Superscripts are masks. Define

    A₀=(X¹²+Z⁸)/√2,    C₀=(X¹³+Z⁸)/√2.
    A₁=Z¹ A₀,           C₁=X⁵ Z⁵ C₀.

Both corrections commute with their own canonical gate and square to identity. In particular 5 has even weight. The uncorrected commutator has grade (1,0) in the chart, equivalently original mask 6=1+7. A correction on only one gate can change that grade by at most the *other* transvection direction. Thus two nonidentity Pauli corrections are necessary, counting one arbitrary logical Pauli after one canonical gate as one correction. First applying Z¹ and Z⁵ gives commuting involutions. X⁵ commutes with both canonical gates and with Z⁵ but anticommutes with Z¹. It reverses the order sign. Hence A₁C₁=−C₁A₁.

The replay multiplies integer numerators, checks every Pauli image for both corrected gates and enumerates all real Pauli corrections with square +I for each resulting gate. There are 384 ordered pairs attaining the minus sign. This costs zero additional logical qubits given the four logical qubits, encoded Hadamard, permutations and the stated logical Pauli controls. No nondestructive test of an isolated global sign follows. The pair preserves its grade law on all logical inputs. These 16 logical dimensions implement conjugation of observables. They do not contain 152 mutually orthogonal source vectors. Directly storing that many orthogonal states would require at least eight binary qubits.

## 2. What is supplied

The [historical B03a interface](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/b03a-frontier-20261220/Report.md) gives a conditional setting for the logical permutations. A logical Hadamard, the two Pauli operations, input sector and a phase-sensitive reference still require a physical implementation. The code distance d forces support at least d for a nontrivial code-preserving logical operation by the scalar error-detection condition below distance. The number of corrections does not count physical gates, syndrome acquisition or an enacted fault-tolerant route. Applying a controlled gate to stored quantum grades requires a separate interface.

## 3. Minimum repair and its limit

There is no cure for the four-actor obstruction by merely tensoring in a spare memory. If conjugation must take each data Pauli P⊗I to the prescribed data Pauli up to scalar, compose with the inverse of its corresponding data lift. The residual commutes with the data algebra and is I⊗V. A tensor product is scalar only if both unitary factors are scalar. Thus the square and commutator constraints still hold on the data factors. To evade the contradiction one must weaken that requirement, for instance by transporting a changing encoding or allowing nontrivial output on the reference factor. This is necessary, with sufficiency for a general physical device still open.

**Prior art.** The nonsplitting of full projective Clifford extensions in the relevant dimensions is classical, see [Bolt, Room and Wall, Theorem 7](https://doi.org/10.1017/S1446788700026380). [Decomposition of Clifford Gates](https://arxiv.org/abs/2102.11380) treat Clifford transvection decompositions. We do not claim global nonsplitting or transvection lifts as new. The argument here gives the explicit local dual criterion, free choice of signs on independent silent lists, a smallest obstruction on the actual roster and the exact correction against the specific canonical gates. No priority claim beyond this comparison.

## 4. Next irreducible reduction

The two-resident classical program controls the actual word, not just the terminal grade transformation. To realize the dependent quartet on protected data with order evidence, specify which Pauli reading may be transferred to a reference at a cut, what recovery must work on a superposition and what signs the physical apparatus can read after re-use.

## 5. Exact repair by a moving reference

Here is a matching construction when the reference may advance. It also links the obstruction to the public return detector by an exact equality of two tests on **every word**.

**Reference theorem.** Let A have the r mutually silent data grades as columns and let R be a matrix whose d columns form a basis of ker A. Supply m reference qubits, initialized in a known computational basis state. Allow each grade to acquire a Z tag, the corresponding column of an m by r matrix E. Demand global Clifford transvection lifts on these augmented grades, with scalar squares and prescribed pair signs. Read the original Pauli grades conditional on the reference frame. The least m is d. At the minimum, for a command word with parity vector w of letter counts, the reference displacement is forced to be

    (E R)^(−T) Rᵀ w.

Consequently all return languages in this minimum interface coincide. A blind deterministic observer of frame return needs exactly 2^d states, including its launch value.

**Proof.** Z tags pair to zero with one another. The augmented list is independent precisely when ER is injective. Apply the dual criterion above. At m=d any inverse on the relation space extends to a linear choice of E. The standard transvection rotations are diagonal in the reference basis. Only the Pauli corrections flip those bits. If their data parts are the columns of V and reference X parts the columns of F, their dual equations are

    Aᵀ B V + Eᵀ F = I.

Multiplication by Rᵀ gives (ER)ᵀ F=Rᵀ. These flips are independent of the initial data and frame, even after changing the pair signs. On a fixed reference value the rotation on data may change direction, leaving its binary transvection unchanged. The law composes by addition of counts. All syndromes are reachable since Rᵀ has rank d. The inverse prefix returns its own syndrome to zero and cannot return any different one. This proves necessity and sufficiency for the observer. Ordinary elimination computes E and the corrections in polynomial binary time. Tracking the frame costs d bit toggles at most per command after tabulation. Physical implementation of a tagged rotation is a separate assumption. ∎

**Actual quartet.** On (1,7,8,14) the sole relation is 1111. Thus exactly one tag bit is required, with an odd number of tagged actors, and **every** command flips the reference. One frame state cannot work even with arbitrary data unitaries by §1. Two do work. The flip formula concerns the augmented transvection contract. It need not constrain arbitrary state-dependent changes of encoding.

To replay without phase rounding use real Paulis P=X^x Z^z in the chart above. Write a triple (g,u,v) for the data grade and reference X,Z bits. Tag only 14. From the three independent-column collision differences returned by [Dual.obl](protected/Dual.obl), the data duals for 1,7,8 are 163,33,129. Put 0 for the fourth. Give every dual an X flip. Search the twelve possible directed off-diagonal additions of augmented actors to these duals for even correction charges and a minus sign only on 1,7. The resulting triples are

    (173,1,1), (33,1,0), (136,1,1), (9,1,0).

For augmented actor b and its corrected dual v use Pᵥ(I+P_b)/√2. Here P_b²=−I, Pᵥ²=I and they anticommute. These are real involutions. [Integer tests](logs/code.log) check the four squares, orthogonality, six order signs and all 2,048 data Pauli images over both frames. [Lean](Proof.lean) checks the dependent column contradiction and the forced flip equation. The matrices are mathematical lifts. The historical reader produced the comparisons and collisions used in their synthesis.

**Joint consequence.** Feed the same A,C letters to this reference, and on K feed either AC or the empty word according to the invariant joint bit. In both branches K has even length. The reference comes home exactly when the number of A,C letters outside K is even. By the [return theorem](return/RETURN.md) these are exactly the words on which whole-case equality can be exposed for the entire signed bank. Even the letter count need not be separately retained by the public monitor. Its refusal flag is the displacement. The [replay](code.py) closes the generated transformations and tests this by comparing actual equality on each generator edge of all 32 reachable transformations.

This common test concerns a synchronized issued word. The auxiliary five-qubit system acts on logical Pauli observables, while the two-grade machine acts on 304 cases. The common flag does not identify their states. To couple them coherently requires an actual controlled pair, isolation of the moving reference and a relative-phase read. Even a blank final reference would not erase an environmental copy of a noninvariant hit.
