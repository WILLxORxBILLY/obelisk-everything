# Which comparisons reach Γ?

[Explore all 288 placements](Study.html) · [Lean](proof/Probe.lean) · [Verification](Verify.md) · [Previous reduction](../incidence-01a290db/Report.md)

**Two facts have to be separated.** The two invariant bits of any one triple can be fused into a single repeated direction using just the retained braid and fusion operations. Distinct active ends need not supply two independent such directions. In the symmetric model the latter question reduces to one port coincidence, and equivalently to whether the one-way operation is well-defined on the compressed boundary record of the path.

With a fixed one-way map, the full reusable answer has an especially simple form. It is the repeated direction together with the two adjacent electric–magnetic linking readings. Every one of the 48 admissible maps induces the same partition into 16 classes. This statement concerns the specified future operations.

## 1. The original types and the additional reading

The [locked primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) give the two fields, Γ₀ below A and two-setpoint admissibility. A [port](../../obelisk-v7/core/Obelisk/ExteriorField.lean) is a direction in the reading by forms. Wiring is vanishing of the form. For a pair of ports u,v its norm is −[u,v]². The [chart conditions](../../obelisk-v7/core/Obelisk/Distinctions.lean) must hold to identify a nonzero boundary form with a particular site. The interior field itself has no port in this reading.

The [cross of two excitations](../../obelisk-v7/core/Obelisk/SharedPorts.lean) is interior exactly at negative resultant. For a common port q it has the form 2[a,c][q,w]². The cross of the two distinguished pairs is −2 times the interior unit. These are different incidences. They supply no rule declaring where a third profile must attach.

We test the stronger [previous three-record realization](../incidence-01a290db/Report.md), on the named four directions in one frame. The digits 0,1,2,3 denote is, neither, is not, both. Each has two bits p = 1 XOR (digit mod 2) and s = floor(digit/2). The rails of [FourStates](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean) are (p+s,s). Addition is XOR of rails, with digit 1 the neutral element. B is the sum of the three alternating pairings on the corresponding planes. An adjacent braid sends (x,y) to (2x−y,x) modulo four. Its bit action on y adds p(x)+p(y) to its sign. No background metric, global clock or sequential observer is required. Alternative terms can reuse the same current input. Physical execution and copying permissions are separate issues under [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md).

We write X for a binary one-way map and P for the reversible summand in X² = I + P. The P used here is the full twist. Set N = I + P. X is self-adjoint for B and XP = X. The letter X in the toric surface notation is distinct from this map. The port model and the binary map are connected by the stated chart, not by identifying a real vector with a binary one.

## 2. A projector made out of the existing operations

Apply the adjacent crossings 12 then 23 to obtain g. Define

    Π(v) = v + g²(v) + g⁴(v).

The three terms differ only by allowed rewiring. Their fusion always gives (Q,Q,Q) for a single direction Q. This can be performed without reading any slot separately.

**Proof.** g³ is the involution P, hence h = g² has cube identity. The sum is fixed by h. Its marks are constant since h cycles the three marks. On equal marks the crossings are just permutations, so the signs are constant too. Each uniform triple is fixed by Π. Each adjacent braid preserves

    χ(v) = (p₁+p₂+p₃, s₁+s₂+s₃+p₂).

Hence χ(Πv) = χ(v). On a uniform triple χ = (p,s+p), the exchange d₁. Therefore Q = d₁χ in (p,s) coordinates. This is the unique braid-invariant additive retraction onto uniform triples. Any such retraction takes the same value on all three terms and must fix their sum. [Lean identities](proof/Probe.lean#L144) · [Native recovery](native/project.receipt.json)

Two consequences matter. The interior unit is not being used as an extra register. The invariant pair of an individual triple is already present as a formable record. Also, if Q(L) and Q(C) compare positively, fusing the two projected triples and their self-fusions produces the other two uniform labels. All four distinguished directions are then present as generated profiles. The original linked pairs recover the interior unit by the guarded cross formula. In the reverse direction a unit available somewhere need not give two independent projected records here.

### Odd and even chain lengths

For n positions, let g apply the adjacent crossings in order from left to right. One pass moves the first mark to the end, adding its difference in mark to the sign of each position it passes. Over n passes each record receives one such increment from every other record, so g²ⁿ = I. If n is odd, g² cycles all positions. The sum of g²ʲ over j = 0 through n−1 is fixed by g² and has uniform marks and signs. It fixes every uniform triple or longer uniform input and retains the invariants

    (sum of marks, sum of signs + sum of marks in the even positions).

They distinguish all uniform values for odd n. This proves invariance under every adjacent braid and uniqueness as above. They exhaust the additive invariants because the differences from adjacent exchanges generate all even sign changes and, modulo those, all even mark changes.

For positive even n a uniform pure sign is a sum of disjoint adjacent two-sign differences. Each difference is a vector plus its braid image on equal marks. Every braid-invariant additive map therefore kills that nonzero uniform input. No such retraction exists. Three is the first length with both genuine adjacent mixing and this retraction. [Independent basis checks through length 31](projection.py)

## 3. A counterexample with the same leaves and return

A positive path consists of L, C = XL, R = PL, with L ≠ R and B(L,C) = 1. Then XR = C and XC = L+R. Both placements below preserve these comparisons and equations.

| Placement | L | C | R | ΠL | ΠC | ΠR | B(ΠL,ΠC) |
|---|---|---|---|---|---|---|---|
| A | 110 | 022 | 330 | 222 | 000 | 222 | 1 |
| B | 110 | 002 | 330 | 222 | 222 | 222 | 0 |

Use the previous X₀ for A. For B exchange is and is not in the **middle** slot by J, and take X₁ = J X₀ J. This J is a symplectic involution, the turn by the middle pure sign. It fixes L,R, commutes with P and sends 022 to 002. All equations follow by conjugation. The two named adjacent crossings used to compute Π stay fixed. This is a change of placement relative to the wiring. Conjugating the entire experiment including its wiring would just rename it.

All surface types at all nine positions coincide between A and B. The leaves, their repeated directions, the center's two outside directions and the unordered set of center directions are identical. Each center still has one repeated adjacent direction and one pair of distinct adjacent directions. Both placements contain both distinguished pairs, and their cross gives the very same interior unit. The repeated center direction changes and the position of the boundary pair changes. The exact port test sees this. The example refutes *necessity from the coarse conditions*. It does not say the complete named port assignment lacks the answer. [One-bit repair](native/same_ends.receipt.json) · [Control](native/no_alignment.receipt.json)

A second control keeps X₀ itself fixed and varies the input. The path 112 / 000 / 332 is blocked, whereas 110 / 022 / 330 passes. Both have the same surface types. The first pair of examples isolates the middle attachment more tightly.

## 4. The exact port test

L has mixed marks because PL differs from L. Choose i,j to be the unique two positions with equal leaf mark. C has equal marks because PC = C. Retain C's first and last directions and apply the actual exchIs to its middle one. Denote these corrected directions by c′. No new movement is required for the test.

**The two projected answers span the comparison plane if and only if**

    [c′ᵢ,c′ⱼ] = 0.

Equivalently the excitation of these corrected ports has norm zero. This uses the official port predicate. It makes no additional claim that a specific physical cell has already been selected.

For the proof let the common center mark be t and the center signs be u₁,u₂,u₃. Expanding the comparison gives

    B(L,C) + B(ΠL,ΠC) = uᵢ + uⱼ + t · [2 belongs to {i,j}].

The right side is the difference of the corrected signs. The first term on the left is 1. Equal corrected directions are therefore necessary and sufficient. The bracket condition is invariant under a consistent change of projective frame. The middle correction is derived from the second invariant and does not denote a preferred orientation. [Three positional identities](proof/Probe.lean#L46) · [Norm equivalence](proof/Probe.lean#L120)

**The earlier stable copy has a stronger geometric interpretation.** Take two adjacent equal magnetic labels and a single electric label in L, as in the [copy study](../wiring-01a290db/Report.md). P exchanges the two magnetic labels with their opposite. Suppose the center lies over the electric surface. At the two copy positions the correction exchanges exactly one center port. The test therefore succeeds precisely when the two uncorrected center ports differ. The pair across the two leaves supplies both magnetic directions. The center pair must supply both electric directions. This is exactly negative resultant, hence an interior cross, **at those positions**. All 32 placements in this sector pass the equivalence, with 16 positive and 16 negative answers. [Native result](native/aligned.receipt.json)

For A the raw resultant there is −1. For B it is zero. Moving to another pair of positions to find the interior unit loses the alignment required by the theorem. Outside this sector the general corrected bracket, rather than raw linking, is the test.

## 5. The operation on the repeated direction is forced

On the span of the path, ask whether equal projected inputs always have equal projected outputs under X. This is the library recovery question applied to a continuation. Put l = ΠL and c = ΠC. The center projection cannot be zero. In the minimum realization K = ker N = im X and W = im N = ker X, with N = I + P. On K the kernel of Π is precisely W, the even sign changes with marks zero. XC = NL ≠ 0.

The required action sends l to c, c to zero and zero to zero. If the two projected answers are dependent, l is zero or c, and these requirements contradict each other. Otherwise l and c are a basis, and the unique output is

    Π(Xv) = B(c,Πv)c = Πv + T_c(Πv).

Here T is the [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md). The formula follows by writing v as a fusion of L,C,R. Thus the corrected port coincidence is precisely when the crossing on the path can be computed as disagreement between the current projected profile and its turn by the projected center. No arbitrary decoder is left. [Lean proof](proof/Probe.lean#L152)

For B, L and C have identical projected input 222 and require 222 versus 111 at the output. One additional binary answer is necessary and sufficient on that path. [A needs none](native/descend2.receipt.json) · [B needs one](native/descend18.receipt.json)

## 6. The exact answer for the whole three-record system

Let λ(v) = (p₁+p₂, p₂+p₃). These are precisely the two adjacent [ToricDatum](../../obelisk-v7/core/ObeliskV6/Bridges/ToricDatum.lean#L57) linking readings, equivalently the two double-braid change tests. The comparison denoted χ in that source is distinguished here from the invariant pair of §2. The labels lie over two bosonic surfaces. This result concerns their mutual linking. It makes no assumption of an additional fermionic probe.

**For each of the 48 maps X there is an invertible binary change of coordinates Φ such that**

    Q(Xv) = Φ λ(v).

Indeed Xv is in K, so ΠXv vanishes exactly when Xv belongs to W, equivalently X²v = 0. This is precisely λ(v) = 0. Both linear maps have the same kernel and rank two. This proves the claim without choosing a particular calibration. In X₀ the two coordinates (p,s) of Q(Xv) are (λ₂,λ₁). [Lean for the link predicates](proof/Probe.lean#L184) · [Both decoder directions](native/link.receipt.json) and [reverse](native/link_reverse.receipt.json)

**The complete reusable state for observing Q under all words of braids and the fixed X is exactly**

    (Q(v), λ(v))   ≅   Xv.

The common kernel is W. This space is preserved by every braid and killed by X. Equal records therefore stay equal under every continuation. Different records differ already in Q or after one X. There are exactly 16 classes. Two extra bits over Q are sharp, and the adjacent links attain the minimum. No history register is needed. [Exact minimum](native/future_links.receipt.json) · [One link fails](native/one_link.receipt.json) · [State to X](native/exact_X.receipt.json) · [X to state](native/reverse_X.receipt.json)

Allowing arbitrary additional turn axes changes this result. In the reference chart the turns by 110 and 033 supply two independent extra answers by testing whether Q changes. All 64 states are then distinguishable, at the minimum two extra binary answers over the 16 classes. [Control](native/future_turns.receipt.json)

### Regenerating the missing independent direction from a second incidence

B(v,Xv) is linear in v in characteristic two by self-adjointness. It vanishes on K since XK ⊆ W = K⊥. Thus positivity is a linear functional of λ. As soon as one positive incidence exists it selects exactly two distinct nonzero link patterns. Adjacent braids permute the marks. The single exceptional mark can reach either other position in at most two adjacent interchanges. The two corresponding projected centers are independent because Φ is invertible.

This removes the need to select a new arbitrary direction **if the same interface admits a positive incidence at another placement of the exceptional mark and makes the two center responses available together**. Of the 48 maps, 36 admit positive incidences and 12 admit none. All 576 initially blocked positive cases have a second positive center, 384 after one interchange and 192 after two. This proof uses access to the second response. A strictly weaker, independent construction follows.

## 7. Can a mixed leaf supply everything without calling X?

Yes if even one specified slot admits separate fusion. There is an exact separation between whole-profile closure and closure on a factor.

With whole profiles only, the linear span of χ values cannot increase. Braids preserve χ, fusion adds answers, and a whole-profile turn keeps the target or adds the actor. The blocked example survives all such expressions, without any word-length limit. Conversely mixed marks plus two independent answers suffice, by the [generation theorem](../incidence-01a290db/Report.md). The axis permissions in that theorem are retained here.

Now allow a single slot to be replaced by its own fusion with itself, keeping the other two positions fixed. By [F6](../../../ArkenOS/qntm-oblsk/obelisk/spec/F6/text.md) this gives the neutral label at that slot. Fusing the resulting triple with the original isolates the slot. No nonzero constant is supplied. The independent positioning of this operation is the added permission. Any one of the three slots works. The mixed marks can be brought individually to it and a double crossing with an unlike neighbor toggles just the required local sign there. Thus all four labels occur, and the isolated position carries a full comparison plane. [First](native/single_slot0.receipt.json) · [Middle](native/single_slot1.receipt.json) · [Last](native/single_slot2.receipt.json)

### A fixed expression with no selector

Use the middle position. Isolate its value on the five terms v, B₁₂v, B₂₃v, B₁₂²v, B₂₃²v and call the results h,a,b,c,e. Define D(x,y) = y + T_x(y). Compute

    u = h+a                  w = h+b
    d = h+c                  f = h+e
    z = D(w,f)
    first  = D(u,d) + z + D(z,d)
    second = d + f + D(d,w).

Write α = p₁+p₂ and β = p₂+p₃. The marks of u,w are α,β and d,f are pure signs α,β. The first output has mark α+β+αβ and the second is a pure sign with that same bit. This is Boolean OR, so the projected comparison is 1 on every mixed triple. Both outputs are neutral when all marks agree. [Lean proof on all inputs](proof/Probe.lean#L111)

The five contexts are minimal among fixed collections of braid words observed at one slot whose readings must span a plane on every mixed input. There are twelve distinct slot functions on the mixed domain for each position. Every family of four or fewer fails. Exactly 480 five-element families succeed at each slot. This counts distinct observations and does not optimize arbitrary programs. [Search](paths.py) · [Results](audit/paths.log)

### A separate route using the original F19 action at two positive contacts

On the two-rail plane, at (is,both) and (is not,both), Bq leaves the first output neutral and keeps the actor in the second position. F19 instead gives the opposite electric label in the first position and keeps the actor in the second. Their pointwise disagreement from [D2](../../../ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md) is therefore 211 or 011 at the left crossing, independent of the spectator. These two triples have independent invariant answers. The two actions have different types of preservation and cannot be silently substituted for each other.

Every mixed input can reach both contacts. Arrange an electric label followed by a magnetic one. The double braid flips both signs, and a double braid on another unlike pair, brought together if necessary and conjugated back, gives a second independent even sign change. Thus the first two signs can be set as required, with the third absorbing the remaining parity. The [enumerated routes](data.json) give explicit words. [Native language certificate](proof/Bridge.obl) · [Two-answer minimum](native/two_branches.receipt.json)

Among the six ordered positive contacts for F19 on this plane, this is the unique pair of permissions covering all 288 placements when one local substitution may be made on a braid continuation of an original leaf or center, with its result available alongside the existing records. It is unnecessary to assume universal F19 execution. Admitting only whole-profile F18 or F19 has no such consequence.

| Permission added separately | Successful ordered paths |
|---|---:|
| None beyond the previous whole-profile language | 144 / 288 |
| Both global distinction exchanges | 240 / 288 |
| Meet and join at positions 1,2 | 240 / 288 |
| Local self-fusion at one fixed slot | 288 / 288 |
| The two positive slot-level F19 contacts | 288 / 288 |

For the middle two rows the remaining 48 have even total mark on every supplied record. Global exchanges and meet/join preserve that parity, so failure persists at arbitrary depth. The meet/join lattice is an added reading in FourStates. It is not needed for the positive result.

## 8. What follows from the original typing

The static port predicates certify incidence, coincidence and linking. They do not by themselves endow the profile language with local substitution or guarantee that a particular interior cross occurs at the two copy positions. A four-state label in the chart is not automatically an independently writable field. The counterexample respects the stronger composition laws as well.

There are now three distinct sufficient conditions with different input requirements.

* In the stable copy sector of §4, require the actual negative resultant at the two copy positions.
* On an interface already admitting X, allow another positive placement of the exceptional mark and reuse its receiving center.
* Before any X has been provided, allow the fusion of a single current factor with itself in its surrounding context. The five-term construction then generates both directions from one mixed input.

The first gives a precise port condition. The second gives an operational closure test. The third needs no crossing oracle. None is a claim of compulsory physical occurrence. The residual question about primitives is whether a particular realization of the field admits the substitution of a factor while preserving the other two. That is testable with the blocked placement, without changing the comparison algebra or postulating a special readout.
