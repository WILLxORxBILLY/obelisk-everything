# Does Γ have to remember which double contact came first?

[Interactive experiment](instrument.html) · [Lean](Probe.lean) · [Native calculations](derive.log) · [Word classification](collect.log) · [Evidence](Evidence.md) · [Previous study](../gamma-logic-01a2913b/Report.md)

**No. The original active crossing erases the order exactly, even on the complete triple.** An observation intrinsic to one of the contacts can tell which ran first. The original update discards it. There is also an exact criterion for a refinement to let a later observer tell the difference from the three participants alone. It leads to a conditional derivation of a binary central exchange without putting one into the record.

## 1 · Which operations are under test?

The [locked invariants](../../obelisk-v7/core/Obelisk/Primitives.lean) describe the two fields, Γ and two-setpoint admissibility. They do not prescribe a history register. The previous question used X,Y for potential lifts of two squared adjacent crossings. Here X and Y denote those **double contacts** on whatever carrier is being tested. A lift has to earn any extra information. A single left crossing and a single right crossing generally do not commute.

Write words in chronological order. L acts on positions 1 and 2, R on 2 and 3. Put X = LL, Y = RR. The [original operation](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean) is

    B(a,b) = (2a−b,a) modulo four.

This is the active response derived in the [preceding calculation](../gamma-logic-01a2913b/Report.md) under its pure comparison assumptions. B⁴ is identity, so the choice of forward versus inverse half crossing has no effect on X or Y here. The convention matters for larger carriers.

The seed is the earlier (r,r,r XOR r) in the chart with r = is, giving (0,0,1). It contains two occurrences of an available classical question, explicitly allowed here. No fourth participant, clock, common sign, independent standard, copy of the initial triple or two-component amplitude space is supplied.

### An exact negative result for the original language

For any triple, X adds 2(a−b) to its first two labels. Y adds 2(b−c) to the last two. Neither changes any label's parity. The changes therefore do not affect the other contact's increment. They commute on all 64 raw triples. The [kernel proof](Probe.lean) calls the official B12 and B23 directly. No quotient or restricted sensor was needed to lose the distinction.

There is a stronger reason. Let V be any Boolean vector space and s any linear substitution with s² = I. Put D = I+s. The prior pure operation is

    B(x,y) = (y + D(x+y), x).

Here D² = 0 because 2 = 0. Applying B twice adds the same D(x+y) to both participants. All Dx's remain unchanged under every such double contact. Thus **all these doubles commute on any network**, even if they share one participant. Increasing the width of the Boolean records, the number of positions or the number of repetitions cannot fix this. This conclusion concerns the double contacts alone. Inserting other operations between them changes the word.

By [recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean) any observer starting only from the identical output fails. Even a newly supplied measurement with complete access to all output labels would fail. Identical inputs to the same later updates stay identical. The argument includes arbitrary adaptive continuations whose choices are based on those replies.

### Where the order existed

| Chronological word | Start | After first double | After both | Inputs when X acts |
|---|---|---|---|---|
| XY | 001 | 001 | 023 | 00 |
| YX | 001 | 023 | 023 | 02 |

The left contact itself can ask whether its own two participants agree. It gets yes in XY and no in YX. This does not require knowing which step it is. In the Boolean chart their XOR is respectively neither or both. The answer exists locally without a shared reference. The rule has no obligation to retain this answer after it acts.

On this experiment a two-value supplement is necessary for any endpoint decoder by the collision, and keeping this actual local reply attains the lower bound. This is a capacity statement, not the assumption of an initially available bit or physical write. It is specific to this preparation, including its duality relabelings. When all three labels agree no comparison of identical participants can reveal order. A clock or an externally supplied history field would change the problem.

## 2 · Strip off even the numerical chart

To ask whether the participants can carry the difference **without** an event record, consider an explicit variation of the contact rules. The actor u passes through and applies Sᵤ to its partner v. Preserve three equations true of the original crossing,

    Sᵤ(u) = u,       Sᵤ² = identity,       S_{Sᵤ(v)} = Sᵤ Sᵥ Sᵤ.

These are idempotence, involutivity of each actor's response and self-distributivity. The last is the braid condition for this form of crossing. They do not assert involutivity of the crossing. We first allow an arbitrary set, including infinitely many possible responses. No common origin, addition law, scalar field, inverse-sign interpretation or metric is needed.

**What changes from the previous experiment.** Requiring the full B⁴ law still prevents order detection on the generated pair. The refinements below keep the original crossing as an exact projection, but B⁴ may act on the extra distinctions. They are counterfactual tests of which lost structure is needed. They are not new axioms for Γ.

Take any two participants a,b and the three occurrences (a,a,b). Composition of the two involutions defines the permutation τ = Sᵦ Sₐ (rightmost function first). Use integers to name expressions

    r₂ᵢ = τⁱ a,              r₂ᵢ₊₁ = τⁱ b.

These names need not be distinct. Since responses conjugate responses, Sₐ τ Sₐ = τ⁻¹ and S_{rᵢ} = τⁱ Sₐ. Also Sₐ(b) = τ⁻¹ b. It follows that

    S_{rᵢ}(rⱼ) = r_{2i−j}.

So these indices describe all responses generated by a,b, by closure and the definition of τ. The arithmetic is derived bookkeeping for the composition. It is not a chosen geometry or a record carried by the participants.

### The eighth-use theorem

Start with (a,a,b), and allow comparison of any two expressions formed from the three outputs by local responses, with no added constants. Repeated variables are allowed. The following are equivalent.

1. XY and YX have identical replies to **all** such comparisons.
2. The single test “does the first output equal the response of the third to the second?” agrees on the two orders.
3. Eight applications of R alone to the seed restore equality of the first two positions.

In fact the output indices are

    XY      (0,−2,−1)
    YX      (4, 2,−1).

The test on (u,v,w) asks u = S_w(v). It succeeds on XY. On YX it asks r₄ = r₋₄, equivalent by translation to r₈ = r₀. It can be implemented by undoing Y and testing the first pair. After k right crossings alone the indices are (0,−k,1−k). This gives the same condition at eight. Counts are lengths of local compositions. No agent reads a global time.

**Why every other comparison fails if this test fails to distinguish.** Equality rᵢ = rⱼ can be shifted by any even integer by applying two responses. Also it makes 2(i−j) a period everywhere because S_{rᵢ} S_{rⱼ} is then identity. If r₈ = r₀, every index has period 16 and the even ones already have period 8. On the occupied labels the map

    rᵢ ↦ r_{5i+4}

is well-defined. For i and j representing the same label, translate both indices by 4i+4 and then use the period 2(i−j) twice. This gives r_{5i+4}=r_{5j+4}. The same argument works for −3i−4, its inverse since the composite index is −15i−16. The map respects every response by the index formula. It takes the entire first output triple to the second since r₋₆ = r₂. Consequently it preserves the truth of every equality of response terms, including those formed adaptively. No choice of comparison can distinguish the two. This is the strong direction of the theorem.

[Lean](Probe.lean) proves the equivalence for every family with the derived index law, including arbitrary term trees, the two actual paths, the local detector, the repeated-contact formula and the fourth-return obstruction. The deduction of the index law from the three actor equations is the written argument above.

## 3 · How much more is needed?

Require now that the responses project to the actual four labels with a ↦ 0 and b ↦ 1 and that projection intertwines every crossing. Then rᵢ projects to i modulo four. The first return of the first-pair equality under R is the least positive even-index period m, or infinite if it never returns. Define the odd-index period n similarly. A collision on a parity class translates to all members of that class. Every such period induces twice that period on the other class. Thus either both are infinite, or

    4 divides m and n,        n divides 2m,        m divides 2n.

Conversely all such finite pairs work. Reduce even indices modulo m and odd indices modulo n. The response 2i−j is well-defined by the two divisibilities and satisfies the three actor equations. The generated carrier has (m+n)/2 labels. This proves exhaustiveness for the generated sector of the stated refinement problem, including unequal fibre sizes.

The order is recoverable exactly when m does not divide eight. Hence at least **12 labels** are needed. Equality is attained at (12,12) and (16,8). At m=12 the other period is at least 12. At m=16 it is at least 8. Larger possible m have (m+n)/2 ≥ 3m/4 > 12. This minimum concerns the generated local alphabet under the stated equations and projection. A separate event record in §1 is a different resource.

### Future states from equality alone

For the rest of the calculation the action menu is L,R and inverses and the sensor is first-pair equality. For any word compute its integer index triple (x,y,z) before reduction. Record the adjacent differences u=x−y and v=y−z. Then L sends (u,v) to (u,v+u) and R sends it to (u−v,v). These coordinates are derived from a three-record history. We are not using a two-component representation of the participants.

There are two even positions and one odd position in every triple, permuted by crossings. Equality of the first two is exactly u = 0 modulo m because an equal pair must be even. Every future equality query is therefore a primitive linear row tested for zero modulo m. The two elementary shears generate all such queries. Over the integers this follows by Euclid's algorithm. Modulo m every primitive pair lifts to a coprime integer pair. Keep a nonzero representative of one entry, and adjust the other by multiples of m to avoid the finitely many primes dividing the first but not m. Primes dividing both are already excluded by primitivity.

Thus the least reusable state is the primitive difference pair modulo multiplication by a unit. Every such direction is reached from the seed. A word sending one direction to the unique positive direction separates it from any other. This argument applies to histories even when the odd index has a shorter period. The equality replies are well-defined on the actual labels, so two histories giving the same triple must give the same direction.

Counting primitive pairs by excluding simultaneous divisibility by each prime of m, and dividing by the number of units, gives

    M(m) = m ∏_{p prime dividing m} (1 + 1/p).

For infinite period use primitive integer pairs modulo joint negation. There are infinitely many distinguishable directions.

| Periods (m,n) | Local labels | Reachable triples | Least reusable states | Order visible after both | Nontrivial central exchange |
|---|---:|---:|---:|---|---|
| (4,4) | 4 | 12 | 6 | No | No |
| (8,8) | 8 | 48 | 12 | No | No |
| (12,12) | 12 | 96 | 24 | Yes | No |
| (16,8) | 12 | 192 | 24 | Yes | Yes |
| (16,16) | 16 | 192 | 24 | Yes | Yes |

The minimum number of future states retaining the distinction is 24. Both 12 and 16 give 24 and every larger allowed period has at least 30. At period eight, XY and YX leave different literal triples but no allowed comparison can detect their difference. Thus simply keeping a larger state does not ensure a meaningful order distinction.

## 4 · Derive a central binary exchange, without a binary input

A stronger physical question is whether the difference **itself** can be moved past either subsequent crossing unchanged. This is a testable added requirement. We impose no cardinality, sign or square law on that difference. In the group of permutations of future states form Z = XYX⁻¹Y⁻¹, written chronologically. Z measures the discrepancy of the two orders. Test ZL = LZ and ZR = RZ.

In the derived difference coordinates, use ordinary column matrix notation with the rightmost matrix acting first. The chronological word Z becomes

    Z = [[13, 8], [8, 5]].

A matrix acts trivially on all primitive directions precisely when it is scalar modulo m. Check the two coordinate directions and their sum. For both generators G = L,R direct multiplication gives

    G Z G⁻¹ Z⁻¹ = [[−39, 64], [−64, 105]].

Consequently Z is central exactly when m divides both 64 and 144, equivalently m divides 16. The original Z is invisible exactly when m divides eight. The infinite case is neither scalar nor central. Combining the two tests gives

    Z nontrivial and central   ⇔   m = 16.

A square test alone is weaker. Z² has rows (233,144) and (144,89). Under the required multiples of four, having Z² scalar alone permits other periods dividing 144. Centrality is the stronger condition. At 16, Z² is scalar and Z is nontrivial. Since the full action is transitive, a central permutation fixing one point would fix them all. Thus **Z acts freely on the 24 states in twelve pairs**. Reduction modulo eight is constant on those pairs, and there are exactly twelve primitive directions there. The pairs are exactly its fibres. No orientation of a pair has been selected.

A direct reformulation using just one repeated crossing is now possible. Require the first two participants to agree again after sixteen right crossings but to disagree after eight. These two local return answers are equivalent to nontriviality and transport of the discrepancy through both contacts in this model. They provide an independent condition that can be tested before trying the two orders.

## 5 · A quaternion quotient without postulating a central sign

Distinguish a participant state from a transformation of states. At period 16 there are 24 observable states. The group H of transformations built from X,Y has **128** members. The [calculation](collect.py) constructs it from the actual native state IDs. The following reduction concerns records of whole words, with equality required to survive composition on either side, inversion and a specified cyclic change of positions.

The generators X,Y have order eight, and their commutator Z is central of order two. Every word collects into XᵃYᵇZᶜ, with a,b modulo eight and c modulo two. These are all distinct. In the difference action YᵇXᵃ in matrix order has rows (1−4ab,−2b),(2a,1). It is scalar only for a=b=0 modulo eight. To represent Z up to a scalar the off-diagonal entries would force a,b multiples of four, leaving equal diagonal entries. Z's diagonal entries differ by eight, which multiplication by an odd unit cannot erase. This proves the order and uniqueness of the normal forms. An element is central in H exactly when a,b are even.

The actual crossing word C = LR has order three on directions. Conjugation in chronological notation ρ(g)=C⁻¹gC sends X to (XY)⁻¹, Y to X, and fixes Z. These equations are verified on the recovered permutations. This is the change of positions already available by composition.

**Find the coarsest composable word record still separating XY and YX and supporting ρ.** A congruence is specified by a normal subgroup N. It must omit Z. Every noncentral element has commutator Z with X or Y, so N lies in the center. For a central element h=X²ᵃY²ᵇZᶜ take the product of its three cyclic copies,

    h ρ(h) ρ²(h) = Z^(a+b+c).

Indeed X² maps to X⁻²Y⁻²Z, Y² maps to X², and Z is fixed. If h were erased, all three copies would be erased. Their product must therefore be identity. The kernel of this product on the center has 16 elements, is invariant under ρ, is central and omits Z. It is the unique **largest** allowable kernel. Every adequate composable record must refine the resulting eight classes.

In the quotient the images of X, Y and XY all square to the same nonidentity central element. They generate the quaternion group Q₈. The sign notation can now be introduced for that element. It was never a coordinate of the input.

As a negative control, without the cyclic change of positions there are four kernels of the maximal size. Three give a dihedral group of order eight and one gives Q₈. The [exhaustion](collect.log) generated all 54 subgroups of the center. A separate native replay started from a Boolean question on transformations, asking whether a word is central in H and whether the product of its three cyclic copies closes. With X, Y and ρ as continuations the algorithm recovered precisely the same eight classes. This predicate is a mathematical test on transformations. It does not grant an observer a new one-shot sensor on a participant.

The 128 here must not be identified with the [directed seam study](../retain-01a2915b/Braid.md) by counting. Its generators have fourth power one and it can preserve a nested commutator. Here the generators have order eight and Z is already central. The earlier [signed handoff](../whole-map-1220/Bridge.md) granted a central sign in advance. Here the extra condition concerns transporting a discrepancy through actual subsequent operations. It yields its order and the smallest cyclically reusable word quotient. A quaternion quotient alone is not a physical identification with a fermionic sector or a quantum amplitude.

## 6 · Exactly what did not follow from Γ

The original active four-state model is a counterexample with both contacts available and no inactive partner required. Its strict Boolean comparison update erases the order. The original four-state action therefore cannot derive compulsory retention from functoriality or from the existence of an interaction.

There are two independent ways for the missing distinction to become operational. The first is to require that the current record recover the equality seen by the left participant at its own contact. The two histories prove that one additional Boolean answer is necessary and sufficient for the stated seed. The second is to let the participants themselves realize a finer response law. In the three-equation model exactly the failure of the eighth return forces them to retain enough information to distinguish order. If the difference must also pass unchanged through either crossing, the sixteenth return is necessary and sufficient alongside the failed eighth. Keeping the fourfold identity on the complete carriers rules out both refinements.

No premise of the locked model mandates that event record or this longer return. The distinction between a permission and a compulsory reusable consequence is the outstanding physical question.
