# Four charged turns for complementary fusion and the obstruction to a central nappe

[Exact replay](check.py) · [Integer results](check.log) · [Lean components](Fusion.lean) · [Axioms](lean.log)

## 1. The experiment and its reduction

Which additional distinction permits a return test when four quaternion fusion channels must interfere? Require two adjacent pairings with the same four character names, the quaternion action on total spin, a reversible change of pairing, and the possibility of comparing a central spin sign with a second involution called the nappe. We distinguish a nappe acting on the fusion readings from one required to commute with both pairings.

Use [the original eight comparison table and charged actors](../../recorder/data/machine.json), the [recovered ordered real signed lift](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8617441ddff49afae8bb94cacc7b855b59668194/new/joint-acquisition-frontier/QUATERNIONIC-FOUNDATIONS-20270102.md) and JₓJᵧ=(−1)^η(x,y)J_{x+y}. Grade addition is XOR. Positive pairs generate a third charged grade. Enumerate them, retaining one representative per plane. Select the first plane in each actual quaternionic factor, then the first two successive perpendicular planes. The [search](check.py) gives the ordered bases

    L₁ = (1,2)      L₂ = (27,97)      L₃ = (39,73)      L₄ = (104,168).

Every nonzero point of each plane is odd. They are mutually perpendicular and span the original eight by direct comparison. The first two lie in the given cells A,C. The last two use their combined residual space. This is a chosen decomposition. No locality of a receiver follows.

For i=1,2 write dᵢ for the product of the ith units in L₁,L₂, and eᵢ for the same product in L₂,L₃. In the ordered lift these are

    (d₁,d₂) = (−J₂₆,−J₉₉)        (e₁,e₂) = (J₆₀,J₄₀).

D and E are their resolutions into joint ± eigenvalues. The signs on the third quaternion unit are the products of the first two, by multiplying both copies in the same order and using commutation between planes. Each adjacent pair represents the four characters of [v6 NonInvertibleCharge](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/ObeliskV6/Analysis/Memory/NonInvertibleCharge.lean) and [CliffordQ8FusionJoin](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/ObeliskV6/Analysis/Substrate/CliffordQ8FusionJoin.lean). We use their character labelling. The carrier is the real simple module of the eight-grade algebra.

**Lemma.** Both d's commute, both e's commute, and dᵢ anticommutes with eⱼ exactly for i≠j. Their grade span W has rank four. The generated algebra is M₄(ℝ). On the real 16-dimensional module the four channels of each pairing have rank four and are complementary. For any channel projectors P of D and Q of E,

    P Q P = P/4,       Q P Q = Q/4.

The signs follow from the shared middle plane. Two independent anticommuting pairs of symmetric involutions give two commuting copies of M₂(ℝ). Each nonidentity E monomial reverses some D sign. Expanding Q as the average of its four signed monomials proves the compression identity. The same argument exchanges D and E. All signs occur with equal multiplicities. A D reading alone forces no specified E answer.

## 2. Optimal harmonic change of pairing in the actual actors

The **named** change sends dᵢ to eᵢ and eᵢ to dᵢ and fixes the commuting algebra pointwise. Permuting marks changes the target. Write A=d₁e₁=J₃₈ and C=d₂e₂=J₇₅, so AC=J₁₀₉. These are commuting involutions. Set

    F = (I + A + C − AC)/2.

This real symmetric involution swaps each pair. For example d₁ commutes with A and reverses C, so F d₁ F = A d₁ = e₁. The other formulas follow by the same expansion. F exchanges the resolutions on every input including spectators. Its entries in a D basis on the irreducible four-dimensional channel space have magnitude 1/2 by the lemma. This proves complementary harmonic change for the finite service. A choice of pivotal signs or all associators of a defect theory is a further problem.

**Four pulses are necessary and sufficient** in the alphabet Rₓ=(I+Jₓ)/√2 for the 120 odd x. Solve for the displaced grade span, which is exactly U=span{38,75}, a totally singular plane. In any two-turn word the displacement lies in the span of the actors. Rank two would force both actors into U, impossible by charge. Odd length fails the even Dickson parity test [proved in Master III](../../recorder/SWITCH.md). For a matching construction choose charged u perpendicular to U and offer all four elements of u+U. They are mutually silent. The combined grade action adds B(38,x)75+B(75,x)38 to x by cancellation. Among these choices test the signed action and require commutation with diagonal spin L₁₂₃ throughout. With u=168 the chronological word is

    142, 168, 197, 227.

The product of the four numerators has coefficients (2,2,2,−2) on (0,38,75,109) and zero elsewhere. Dividing by four gives F exactly, including sign. Repeating returns the entire carrier. This cancellation uses an additional charged direction of L₄ during the sequence. If every pulse has to lie in W, the six available actors generate 36 grade actions on W and 576 signed conjugations. None gives the named exchange. Breadth-first closure of the four generator images proves the finite exclusion, since equal images have equal futures. Exchanging with the two E names interchanged occurs at signed conjugation depth six.

## 3. The moving reference can return while the data remain wrong

The four masks sum to zero and span rank three. The [Master III dual criterion](../../recorder/PROTECTED.md#5-exact-repair-by-a-moving-reference) requires one moving bit for simultaneous projectively commuting involutions on Z-tagged grades. The canonical rotations in §2 have non-scalar squares. In the involutive service tag only 168. Write τ=(0,1,0,0), let xᵢ be the four masks in order and put

    v = (31,75,185,133)
    Vᵢ = J_{vᵢ} ⊗ X Z^{q(vᵢ)}
    Uᵢ = Vᵢ (I + J_{xᵢ} ⊗ Z^{τᵢ})/√2.

X interchanges the reference values and Z negates the second. Use chronological order U₁ through U₄. Solve B(vᵢ,xⱼ)=δᵢⱼ+τⱼ requiring commutation with spin, then filter pair signs. Each row has eight candidates. The displayed list is the first with sum 104 and only the first two anticommuting. Each Vᵢ squares to +I and reverses its own generator, so Uᵢ²=I. For i≠j the only order sign is B(vᵢ,vⱼ)+q(vᵢ)+q(vⱼ).

There is a forced order sign. The spin grades are 61 and 42, sums of corresponding axes of the first three planes. Their orthogonal complement is W ⊥ L₄. Let h be the sum of data corrections for *any* one-bit real Pauli dual with each corrected involution preserving these spin operators. All four corrections flip the bit by the dependence. Summing the dual equations gives B(h,xⱼ)=1 for each j. Thus h is orthogonal to U and pairs to one with 168. Its W component lies in U, since U is maximal totally isotropic in W. Its L₄ component is nonzero. Consequently q(h)=1. The total correction has no X component on the reference. By polarization and zero individual augmented charges, q(h) is the parity of the minus signs among the six pairs. At least one pair must anticommute. This argument concerns real Pauli corrections without extra imaginary scalar phases.

For the displayed solution the reference returns after four pulses. On frame t=0,1 the data then equal

    −J_{104 + 168 t} F.

This follows by multiplying the four signed numerators with the current frame toggled after each. The final gate J_{104 + 168 t}, controlled coherently by t, restores F on both branches with the same positive sign. It costs two controlled canonical rotations when each slot may choose 104 or 192 coherently. The actuator remains a supplied resource. On the initial zero frame the general product has grade byproduct h before F, because distinct corrections commute with the other rotations. It cannot already equal F. No single canonical rotation corrects a nonidentity monomial, so two slots are sharp for the displayed fixed prefix in this cleanup grammar. These identities hold on coherent superpositions of frames.

## 4. Nappe and spin

The diagonal spin units on L₁₂₃ square to −I and anticommute. Their algebra is ℍ, commuting with the fusion matrix algebra by cancellation of two signs. Together these generate M₄(ℍ), acting irreducibly on ℝ¹⁶. Its commutant is the remaining quaternion algebra L₄. No quaternion other than ±1 squares to 1, since (x−1)(x+1)=0 in a division algebra. Hence **there is no independent involution commuting with the whole spin and fusion service at real size 16**, even allowing arbitrary endomorphisms. A second copy suffices, with opposite nappe signs on the two copies. Both eigenspaces of any such independent central involution must be nonzero M₄(ℍ)-modules. Thus 32 real dimensions are necessary and sufficient. This minimum works for the full original grade algebra with a static external commuting nappe. If the full M₁₆(ℝ) must act right-ℍ-linearly, its 16 equivalent diagonal idempotents show that the minimum is 16 quaternionic dimensions, or 32 with both independent central sectors.

A static independent nappe differs from a moving reference. If a static involution must commute with the entire data algebra, the frame Z test and all the flip updates, on the two-frame interface its commutant is scalar. Indeed it acts only on the frame, is diagonal there and must take equal values across the flip. Two complete copies, giving 64 real dimensions, are then minimal and sufficient for both services. The frame test supplies both spectral idempotents, while any flip and the full data algebra supply both off-diagonal matrix blocks. This price assumes the whole frame algebra, with a tag accessible on either input. It is separate from a transient pointer.

One can instead require just the local spin commutation of [NappeSpinLift](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/core/ObeliskV6/Bridges/NappeSpinLift.lean). Among the 27 nonzero singular r perpendicular to L₁₂₃ write the two channel shifts as the pairs of B comparisons with d and e, first bit low. Their multiplicities are

| D shift ∖ E shift | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 0 | 0 | 1 | 1 | 1 |
| 1 | 1 | 1 | 3 | 3 |
| 2 | 1 | 3 | 1 | 3 |
| 3 | 1 | 3 | 3 | 1 |

Each shift pair specifies one W component. Its charge is the alternating pairing of the shifts. Equal or zero shifts require the unique zero L₄ component, excluding the origin. Distinct nonzero shifts allow the three nonzero L₄ components. Each independent local nappe moves at least one fusion resolution. A return to that channel detects its action given an authenticated initial channel. A central sign −I changes no conjugation, even with adaptive probes. The [v6 seam no-embedding theorem](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/ObeliskV6/Analysis/Junction/QuaternionMarks.lean) is a separate finite-group obstruction. No geometric parity or physical time reversal is inferred.

## 5. Exact phase-sensitive diagnosis and record return

With a known internal nappe Q=Jᵣ, let the black box apply the same U=(−1)^s Q^t on each use. Assume a phase-calibrated bypass supplying controlled U. Exact simultaneous recovery of both bits, preserving arbitrary data, costs **two queries and four real pointer dimensions**. One-query output amplitudes depend linearly on the controlled matrix, which has only characters 1, (−1)^s, (−1)^{s+t}. Indeed the weighted sum of the four controlled matrices with weights (−1)^t vanishes. With one query even purified outputs satisfy that dependence and cannot be pairwise orthogonal. Four distinguishable answers with arbitrary intact data require four orthogonal copies of its whole state space.

To attain the bound, use two independent binary pointers. Conjugate the data path of the second query by a charged unit anticommuting with Q, found by B(a,r)=1. This can be done before and after the controlled query on both paths, with the inverse on return. Use standard real Hadamards before and after the respective controls. In a Q eigenspace of sign (−1)^k the two answers are

    x = s + kt,      y = s + (1+k)t.

Form t=x+y, then correct x by kt using the negative spectral projector of Q *coherently*. Both branches now agree with positive sign, so every superposition is returned intact. Inverting the read uses another two queries and clears both pointers after reversible use. The count excludes known conjugations, reversible decoders, phase calibration and physical issuance. An uncalibrated bypass can trade s for a path phase. Unknown central choices changing between calls also invalidate this program. No joint spin and nappe diagnosis from a single conjugation has been assumed.

For complementary fusion use a clean pointer that marks D channel i by a unit vector mᵢ while leaving that channel fixed. Prepare any one E channel and retest it after the mark, ignoring the pointer. Its exact return probability in the supplied projective measurement model is

    ‖m₀ + m₁ + m₂ + m₃‖² / 16.

This follows from Q Pᵢ Q=Q/4. It is one exactly for four identical vectors, including relative phases. Distinct orthogonal records on cells of a partition of sizes nᵢ give Σ nᵢ² /16. In particular a perfect permanent label forces 1/4. No subsequent data-only channel restores the test universally after sharp D dephasing. Choose a common unit spectator and two different E character states in the four-dimensional factor. Both dephase to the same uniform D mixture. A reversible four-valued tag can instead be uncomputed before complementary return. The same four-dimensional pointer can be time-shared between these services if cleared before reuse. Independent simultaneous orthogonal tags require the product of their label counts when every pair must be retained. No joint nondisturbing read of conflicting resolutions follows.

## 6. How many characters cover all nappes?

Extend [the one-character obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/21ee3c6e0a714a80fa5302db97829841baf775c5/new/joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md) to a common fixed list of binary grade characters. The commutator sign is killed by every character. Their joint kernel K is a grade subspace. Arbitrary postprocessing is permitted, with the sector known.

* **Mark every nappe against zero.** Exactly six characters. K contains no nonzero singular grade. An all-odd subspace has dimension at most two, since three independent vectors and all their pair sums odd force the triple sum even. Equality is realized by K=L₁ and the six charged readers 27,29,39,46,64,128 spanning its annihilator.
* **Recover the nappe bit modulo each marked plane L on L+⟨r⟩.** Exactly eight. K must avoid every r+L, since a collision with a plane member changes the bit. Their union is all nonzero grades. The [enumeration](check.py) checks all 30,240 sections in 7,560 sectors. Intrinsically each singular r has a perpendicular anisotropic plane. Every odd x admits a perpendicular nonzero singular r, and x+r lies in an anisotropic plane in r-perp by choosing an odd neighbour there. The stated exhaustive count verifies these existences on this bank. Thus K=0 is necessary. The eight original axes attain it.

These costs concern simultaneous character panels. With a separately supplied sector one may choose a single sector-specific linear functional. Neither panel observes the central spin sign. Higher relative spin and antiunitary coherence, the abelian-blind higher classes and the noninvertible junction's full recoupling and closure still require their own constructions. The elementary harmonic involution here places no order constraint on the historical graded transfer.

## Replay

Run from this directory with Python 3.12 and Lean 4.36 on PATH.

```bash
set -eo pipefail
python3 -B check.py | diff check.log -
lean -DwarningAsError=true Fusion.lean | diff lean.log -
```

The script consumes the Master III native bank and recomputes the pairing, ordered signs, planes and exact words. Arithmetic is integral before the displayed normalizations. Closure visits 576 signed states with six outgoing choices, and the dual search tests at most 8⁴ assignments. These are fixed-bank finite synthesis costs. In general direct simultaneous search may grow exponentially with the number of retained bits. The three Lean lemmas concern singular obstruction in coordinates, the correction parity step and the sign decoder. The algebra and query lower bounds are written proofs. No v6 rebuild or laboratory trial is claimed.
