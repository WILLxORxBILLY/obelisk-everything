# One return, four crossings

[Interactive experiment](Study.html) · [Exact data](native/exact.json) · [Proof file](proof/Probe.lean) · [Audit](Verify.md)

**The answer depends on where the comparison lives.** Two positive ends can each retain their internal comparison forever without communicating. If even one positive comparison is supported by the *outputs of a common crossing*, the return through its comparison adjoint cannot be the identity under the fusion equation below. The converse holds too. A symmetric realization then needs three two-bit records. At that minimum the return can be the central full twist of the existing three-record wiring. We can determine exactly when the records generate the one-way map.

The statements below are side-study results. They distinguish a record on Γ, an available operation, and an event. The diagram uses composition order only. No metric, distance, energy, schedule or global clock is an input.

## 1. The distinction that matters

Use [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) for fusion by disagreement and [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) for comparison on generated profiles. Write + for XOR. The pairing B is alternating and nondegenerate after quotienting by equality of profiles. On an incoming space U and receiving space W write B and D for their respective pairings.

The [boundary multiplicity theorem](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/BoundaryMultiplicity.lean) concerns nonnegative integer incidence. The [previous classification](../otherness-01a290db/Boundary.md) gives a center C and two leaves L,R in each component. On the symmetric component the adjacency sends L and R to C, and C to the sum of L and R. Its square is I + P, where P exchanges the leaves. The off-diagonal entry between the two leaves counts exactly one common center. The identity contributes zero there. Hence P must exchange those labels if both actually survive as distinct labels. This is already a constraint on the composition table.

**The extra step being tested** is representing this composition on binary comparison profiles. Reduce multiplicity addition to parity, use a forward map X and a backward map Y, and ask for

    D(Xa,w) = B(a,Yw),             YX = I + P.

The first equation says the same question can be evaluated on either side of Γ. This is an added compatibility condition on the interior field and its two boundary readings. It is stronger than each side separately preserving its own internal comparisons. With nondegenerate pairings it forces additivity by testing each sum against every question. The second equation is the return rule. Here P is the invertible summand and YX is the whole return sum. Whenever this study speaks of the reversible return, it means P.

**Criterion.** The discrepancy of the incoming comparison under P is exactly the outgoing comparison.

    D(Xa,Xb) = B(a,b) + B(a,Pb)
    P ≠ I   ⇔   some D(Xa,Xb) = 1.

The identity follows by substitution. If Pb differs from b, a question a separates them. The reverse implication is immediate. [Lean proof for two different sides](proof/Probe.lean#L209)

Thus one retained positive comparison suffices. In the symmetric case below even the positivity of the original pair can be arranged. If the output pairing is positive and B(a,b) is zero, replace b by b + X²b. Its output is unchanged and its comparison with a toggles. Preserving *every* comparison through X would be inconsistent on a nonzero profile space. It would force YX = I and P = 0, contradicting invertibility.

Three controls isolate the hypotheses.

* Static comparisons and incidence with no admitted composition allow the empty execution. F19 and F22 distinguish this issue from the algebra.
* Use a symplectic plane with L = R, B(L,C) = 1, XL = C, XC = 0. Then X is self-adjoint, X² = 0, P = I. The two leaves of the raw path have identical comparison rows. The path does have a positive edge, yet all output pairs are silent. Adding a direct positive comparison between L and R fails too. B(L,R) = B(L,L + X²L) = B(XL,XL) = 0 is compulsory here.
* On two orthogonal symplectic planes send one isometrically onto the other and the other to zero. Taking Y = X gives X² = 0 with a surviving positive comparison. This violates adjointness. It locates the indispensable connection between the two readings.

## 2. Why six independent bits appear

Now identify the orientations, with X self-adjoint, X² = N = I + P, XP = X. Thus X³ = 0. Conversely X³ = 0 gives absorption and an involutive P = I + X². This P preserves B because N is self-adjoint and N² = 0.

Choose a,b with B(Xb,Xa) = 1. The vectors Na,Nb are independent. Pairing with b,a respectively reads the two coefficients because B(t,Nt) = 0 for every t. In any putative dependence on

    a, b      Xa, Xb      Na, Nb

apply N to remove all but the first two coefficients. Apply X to what remains and repeat. The final two coefficients vanish by the same independence. [Lean injection of three Boolean pairs](proof/Probe.lean#L112)

More generally if the rank of N is finite, it equals the rank of the alternating form B(X·,X·), hence is even, say 2r. Lift a basis of its image and apply the same chain argument. Dimension is at least 6r. Orthogonal sums of the example below attain equality. For distinct orientations the criterion in §1 survives. The bound uses the common self-adjoint realization.

**The old square reappears without assuming a square operation.** Choose b so B(b,Na) = 1 and B(b,a) = 0, replacing b by b + Nb if necessary. Read the current v by

    p = B(b,Nv),     s = B(b,v).

P acts by (p,s) ↦ (p,s+p). Fusion by a toggles the mark. Fusion by Na toggles the sign. These two translations make all four readings attainable. The commutator of P with fusion by a is fusion by Na. [Guarded square proof](proof/Probe.lean#L93) · [Official existential wiring](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean#L46)

This readout is a quotient. It has four values on a minimum of 64 profiles. It does not identify the anonymous directed flags with the comparison profiles. If a is exchanged with Pa, the two possible mark operations differ by the sign toggle. [The native collision](native/unmarked.receipt.json) costs one bit. The [relative reference construction](../otherness-01a290db/Boundary.md) still applies when two incidences share a relabeling. It compares their leaves without fixing an absolute one.

## 3. A realization in the existing three records

Choose ordered basis L,C,R,D,E,F, with D,E,F dual to the three label coordinates. Let A be the three-vertex path adjacency in order L,C,R. This explicit extension keeps every old comparison.

    B = [ A  I ]       X₀ = [ A  0 ]
        [ I  0 ]            [ 0  A ]

The block product B X₀ is symmetric. B is alternating and nonsingular. X₀³ = 0. The reversible P exchanges L with R and D with F. It fixes C,E. Use d = L+R, e = D+F. Then Nv = B(e,v)d + B(d,v)e. With the [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) T, direct expansion gives

    P = T_d T_e T_(d+e).

These three axes are mutually silent. The [Obelisk language certificate](proof/Bridge.obl) checks their action on the basis. The independent calculation finds exactly their six orderings among length-three turn words and no shorter word. Two turns would need independent axes spanning im N. Those commute and give a nonzero diagonal B(v,Nv) for a question seeing just one of the axes, impossible.

Here is the chart used to compare the two bodies of work. Its three sign basis vectors and dual mark basis vectors are

    z = (d+E, E, e+E)        t = (F, C+e+L+F, L).
    pᵢ = B(v,zᵢ)            sᵢ = B(v,tᵢ)
    labelᵢ = 1 XOR pᵢ XOR (2sᵢ).

Direct pairing gives B(zᵢ,tⱼ) = δᵢⱼ and zero within either triple. Label 1 is the [FourStates](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123) fusion unit. This **chosen identification** preserves fusion and the direct sum of three binary comparison planes. We do not assume each single braid preserves that pairing.

Write 1 and 2 for the adjacent Bq crossings acting on positions 12 and 23, respectively. Each sends (x,y) to (2x−y,x) modulo four. Words below are chronological. In bits the transported second sign changes by the sum of the two incoming marks. Therefore

    (1 2)³ fixes all marks and adds pⱼ + pₖ to sign i, {i,j,k} = {1,2,3}.

That is exactly P above in these coordinates. On the square with a=L and b=F the readout is (p₂+p₃,s₁). [Lean verifies both identities on all 64 inputs](proof/Probe.lean#L184). The full twist moves 48 profiles. The generated permutation group has 48 elements. Its center has only the identity and this twist. Six adjacent crossings are necessary even allowing inverse crossings. These counts are exhaustive breadth-first calculations. The equal numbers 48 in this study count different objects.

**Why a square root of the twist fails.** There are twelve braid actions Q squaring to P. The tempting X = I + Q then squares to I + P, but every one violates XP = X. Even all 512 binary linear combinations of braid actions fail the joint conditions. The next section proves the obstruction with no word-length bound.

## 4. Exactly when the records generate the operation

**Allowed terms.** Use current triples, the adjacent braid and inverse, componentwise fusion, and F18 turns on the whole six-bit profile by profiles formed in the same language. The same current input can occur more than once in an expression. A term has to compute Xv for every v, from v and the same available constants. Projecting slots, branching on externally read bits, supplying extra axes, and destructive single-use restrictions would change this problem. This is a question of expressibility with present records.

Associate two bits to a triple,

    χ(v) = (p₁+p₂+p₃, s₁+s₂+s₃+p₂).

Both are linear under fusion and unchanged by each adjacent crossing. These two answers exhaust all additive invariants of the braid action. Indeed the span of all differences v + Bᵢv is exactly ker χ. Adjacent exchanges of unlike marks give the two independent even mark differences modulo pure signs. Equal marks with unlike signs yield both adjacent sign differences. Those four directions saturate the kernel. The second bit works because the change in the sum of signs equals the change in the middle mark. [Lean](proof/Probe.lean#L201)

**Exact criterion.** For the full twist P above, all self-adjoint maps X with X² = I + P and XP = X can be generated if and only if

1. the available constants have χ values spanning both bits, and
2. at least one constant has three labels that are not all equal.

If either fails, no such X can be generated. This includes terms using the target v as a turn axis.

**Proof of necessity.** Write W = im N, the even-parity sign changes with all marks zero. K = ker N consists of equal marks and arbitrary signs. It has dimension four. Every candidate has image K and kernel W. Indeed X³ = 0 implies im X ⊆ K. The two chains of §2 supply four independent images. Also W ⊆ ker X and dimensions agree.

If the signatures fail to span, there is a hyperplane H defined by a nonzero linear combination of the two bits vanishing on all constants. For inputs in H every term stays in H. A turn by a current actor either keeps its target or adds the actor, so the induction includes data-dependent axes. But a nilpotent preserving a hyperplane induces zero on its one-dimensional quotient. This would put im X inside H. Impossible, since χ(K) has dimension two. If all constants are uniform triples, that diagonal subspace is closed under the same operations. Its nonzero elements lie in K outside W. Their images are nonzero elements of W, none uniform.

**Proof of sufficiency.** Any nonuniform triple supplies all of W. If marks differ, bring unlike marks together. The difference from applying the adjacent crossing twice gives the two-sign flip on that edge. If marks agree but signs differ, a single crossing exchanges the two unequal signs and yields that same difference. On pure signs the braids act as permutations, yielding all three edge flips. If some available marks are mixed, the differences from adjacent exchanges also give both independent even mark changes modulo W. These differences have χ zero. Together with W they span the four-dimensional kernel of χ. With independent signatures we then have the whole space. If all marks are uniform, the constants lie in K and χ on K has kernel W. Together they generate K.

Finally K alone suffices for every X. In a basis kᵢ of K, self-adjointness and image in K express X by a symmetric coefficient matrix in the maps v ↦ B(kⱼ,v)kᵢ. Indeed the kernel contains K⊥ and the four evaluations give coordinates on the quotient. Each diagonal term is the disagreement of T_k with identity. An off-diagonal symmetric pair is the sum of those disagreements for kᵢ, kⱼ and kᵢ+kⱼ. This constructs the entire family.

**What that resolves for the active ends.** In the displayed chart L = 110, C = 022, R = 330 in numeric labels. Their signatures are 10, 11, 10. The two distinct leaves together fail. Either leaf and the center succeed. In fact any positively comparing pair in the span of these labels succeeds. On this span B is the determinant of the signatures, as checking the three basis pairs shows. No nonzero vector there is a uniform triple. Thus two current positively comparing labels in this placement already suffice, with no external profile.

Here is a matched counterexample to making that conclusion universal. Take L′ = L+D, C′ = C+E, R′ = R+F. The path comparisons, the incidence map X₀ from §3 and the return all agree with the original path under those substitutions. Yet χ(L′) = χ(R′) = 00 and χ(C′) = 10. Even the full path fails. Among all 48 compatible maps and all choices of a with Na nonzero, exactly 1,152 choices have B(a,Xa) positive. Exactly 576 of these pass the generation test. These are counts in the specified finite family, with no probability law.

**An explicit compilation.** Write [w]v for chronological word w on v. The minus sign means inverse. From just L,C form

    E = L + [−2]L + [2 1]L + C
    D+E = L + [2]L + C.

Call turns by those two profiles A and H. Sum the outputs of the eight words

    empty     1 A     2 2     2 H     A     A 1     A 2     H 2

on the same input. The output equals X₀ on all 64 inputs. [Native receipt](native/constructed.receipt.json) · [Compiler](native/menu.py)

The number of distinct fixed turn axes here is minimal, even with unrestricted fusion of word outputs. The calculations close the binary matrix algebra on both adjacent crossings and each of the 63 possible single axes. None contains any of the 48 maps. Of the 1,953 unordered pairs of different nonzero axes, 378 suffice for X₀. This count is different from the 765 of 2,080 unordered pairs of **starting records**, allowing repetition, that suffice with formation of further actors. No claim about shortest total program or an autonomous scheduler is needed.

## 5. What is identified across Γ

**Count the admissible maps.** Set U = span(L,F), H = span(C+e,E), W = span(e,d), in these orders. U and W pair by the identity. H is orthogonal to them with comparison J the two-dimensional exchange matrix. N maps U to W by J. Since X kills W, takes K to W, and has image in K, the only possible blocks from U,H,W are

    X = [ 0   0    0 ]
        [ A   0    0 ]
        [ S  AᵀJ   0 ].

Self-adjointness is exactly the shown lower middle block and symmetric S. The square equation gives AᵀJA = J. Thus there are 6 choices for A and 8 for S. Equivalently the independent enumeration tested all 1,024 symmetric maps supported on K.

Fixing XL = C sets the first column of A to (1,0) and the first column of S to (1,0). This also gives XC = d and XR = C. Exactly two bits u,v remain. Directly in label coordinates the four maps have

    XD = XF = E + u(C+e) + v d,       XE = e + u d.

They have the same square and agree on the entire three-label subspace. No amount of repeating X and P inside that subspace can tell them apart. The input F itself is [2 1]L. Two comparison answers on its output recover everything,

    u = B(E,XF),       v = B(F,XF).

Four possible outputs require at least two binary answers, even adaptively. [Exact repair](native/orientation.receipt.json) · [One answer fails](native/orientation_short.receipt.json) · [All three raw label questions fail](native/orientation_raw.receipt.json). The extra criterion that the span of D,E,F be preserved selects 00 uniquely. This is a possible additional requirement. None of the previous equations implies it.

**Which distinctions are intrinsic?** The stabilizer of B, P and the individually named L,C,R consists of 16 linear maps. It acts transitively on those four possibilities. The enumeration chooses all images of D,E,F with the required pairings, then imposes P. If the two named adjacent crossings are retained, only the identity remains. Indeed L and C generate the whole space under those crossings and fusion. Hence two answers are needed for a device with that wiring fixed. Without the wiring the four are equivalent by change of coordinates. This is why interpreting the two bits as two new physical degrees of freedom would overstate the result.

## 6. A separate test on actual projective ports

The [shared-port criterion](../../obelisk-v7/core/ObeliskV6/Forms/SharedPort.lean#L248) and [harmonic response](../../obelisk-v7/core/ObeliskV6/Forms/HarmonicResponse.lean) give an independent order test. This uses rational projective directions. There is no identification of a rational point with a binary profile.

Put the shared port q at infinity. Normalize the exterior element with private port i to the matrix with rows (1,−2i),(0,−1). Its projective response is rᵢ(x) = 2i−x. For distinct i,j the two matrices share exactly one port. The element joining i and j responds to q with m = (i+j)/2 by the official portElt formula. It is an incidence construction. Affine changes of chart preserving infinity carry m to the correspondingly transformed answer.

If the wire joining q to m is admitted, its response exchanges i and j. Under conventional function composition,

    (rᵢ ∘ rₘ) ∘ rₘ = rᵢ,     (rₘ ∘ rᵢ) ∘ rₘ = rⱼ.

Consequently any reusable record distinguishing rᵢ from rⱼ and respecting this one common continuation must distinguish the two orders. [Lean proof](proof/Probe.lean#L34) · [Forty exact cases](native/triad.receipt.json). The joining and reattachment permissions are explicit. The symmetric m exchanges two leaves without naming either one as preferred. This is compatible with the earlier relative-reference obstruction.

## 7. The remaining logical boundary

The inactive **return** fails under the criterion in §1. The inactive **history** still exists if all compositions are merely permitted. Take the same comparison spaces and operation tables with no enabled event. All identities above persist. This distinction follows the live [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md).

The next structural test has a concrete pair of witnesses. Determine whether the actual typing of the interior field at Γ rules out the primed incidence in §4 while admitting the original one. The two placements agree on the path and its return. Any condition formulated only in those observations treats them alike. A condition involving how the two adjacent wirings act on the present records can distinguish them. That is the precise place to test whether the interface supplies its own operations.
