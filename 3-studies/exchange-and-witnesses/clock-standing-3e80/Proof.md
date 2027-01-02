# The price of one tick

[Experiment](index.html) · [Lean crossing](Standing.lean) · [Lean uniqueness](Grade.lean) · [Native checks](Standing.obl) · [Exact replay](native.log)

## What the record forced

The question concerns the [clock lift](../clock-lift-3e80/Proof.md). I rechecked [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md), [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md). F19 supplies conjugation and conditions execution on admission. F20 leaves the execution and selection rules open. F22 explicitly leaves self-enactment open. F14 distinguishes equality of outcomes from equality of trace and resource use.

Use ten-bit masks x+256t+512z, eight low bits for the path, e=256, f=512. B is path adjacency plus B(e,f)=B(f,e)=1 and no other new pairings. The old menu M consists of 256+a for a in {1,2,4,8,16,32,64,128,129,11} and f. Every actor has C(a)=1 for C=t+z=B(r,·), r=e+f=768. Use T_a(x)=x+B(a,x)a. A scheduled turn may be idle and costs a tick only when active. A word describes an input-independent list of such total tests. If only active turns may be scheduled, skip the idle tests conditionally. No autonomous scheduler is inferred.

### The Seven-Turn Theorem

Take the leaves l₁=257, l₂=384, l₃=385. They are pairwise orthogonal and sum to e. Each pairs to one with f. The word in chronological order

    257   384   385   512   385   384   257

equals T_r on every input. In fact the three leaf transvections commute, their product P is an involution, and Pf=f+l₁+l₂+l₃=r. F19 gives P T_f P=T_r. More generally k commuting leaves each pairing to one with a center realize the summed direction in 2k+1 scheduled tests. The central firing bit m is the pairing with that sum. Each leaf's second firing bit is its first bit plus m. When m=1 exactly k+1 turns fire. With three leaves all inputs give even active parity, including idle targets.

**Sharpness.** The minimum size of a subset of M summing to r is four. The high f bit requires f. The e bit then requires an odd number of lifted old actors, and a single one has nonzero base. Three suffice. On an active input the sum of firing actors is r, so four active turns are necessary even with adaptive choices.

For a fixed word of length m let A have the actor columns and let d be its rank. The vector u of firing bits satisfies uᵢ=B(aᵢ,x)+Σ_(j<i)B(aᵢ,aⱼ)uⱼ. Thus u=L Aᵀ D x with L invertible triangular and D the nonsingular comparison matrix. The displacement map A L Aᵀ D has rank at least 2d−m by restricting A to the d-dimensional image of L Aᵀ D. To equal T_r−I its rank must be one and r must be in the column span, so d≥4 and m≥7. This proves both minima. The replay independently splits words into halves of length at most three, including the empty word. The 566 distinct half maps have empty intersection with their left translates by T_r. Each half has its inverse in that set.

### The Crossing Closure Theorem

For a nondegenerate alternating space whose nonzero profiles form a connected graph under M, every nonzero actor b has T_b=g T_a g⁻¹ for a word g taking any fixed a in M to b. Connectivity here follows from the previous Lift.full and is independently traversed. Closing the actor list under crossing outputs gives, cumulatively, 11, 34, 130, 770 and 1023. The direction r appears in round three. The native checks verify 1012 additions and 1023 complete seven-turn outputs. They certify the algebra, without conferring single-step permission.

## What the record did not force

### The Crossing Obstruction Theorem

A countermodel to automatic primitive standing is the fixed menu M with all its words and no other primitive steps. It computes every turn by conjugation and keeps C alternating on each active primitive. This answers the question about the current permission specification.

For the stronger request, suppose all nonorthogonal pairs a,b admit F19 as an equality on the extended state. Write u=B(a,x), v=B(b,x). Chronological [b,a] has firing bits (v,u+v), and [a,a+b] has (u,v). The endpoint agrees. The parities differ by v. In particular x=a gives two firings against one. An extended clock which flips on every active turn and stays fixed on inactive turns contradicts equality of the two lifted results, regardless of memory size or quantum representation. This applies to a deterministic readable tick. A register which distinguishes these two paths abandons that strengthened equality.

Even before the full clock query is available, introducing just a+b with B(a,b)=1 for old a,b gives a triangle on a,b,a+b. The active edges joining these three profiles are labelled by their third vertex. Thus the first closure round already breaks unit alternation. For crossing as a whole pair rewrite, no singleton admission follows unless subwords are also granted standing.

## Exact minimum repair

### The Universal Crossing Record Theorem

Give each fired actor a fixed element d(a) of any group, idle factors the identity, and multiply in chronological order. Require identical records for every F19 crossing on every input. This is an additional record contract. For nonorthogonal a,b the inputs (u,v)=(0,1),(1,1) give

    d(b)d(a)=d(a+b),     d(b)=d(a)d(a+b).

Reversing the actor roles gives d(a)d(b)=d(a+b). Consequently d(a)²=1. Distinct orthogonal a,b commute as records by using the input (1,1) in the commuting crossing. All required input patterns exist because independent vectors have independent pairing rows. Every actor has a partner. Hence even a group-valued record has elementary abelian image. Conversely binary charges with d(a+b)=d(a)+d(b) for positively comparing actors satisfy every crossing by the firing equations. Positive integer elapsed time cannot be such a conserved record.

For any nondegenerate alternating space V of dimension n≥4 over F₂ and any quadratic refinement Q of B, the universal group is exactly V ⊕ F₂ with generator

    D(a)=(a, 1+Q(a))   for a≠0.

**Proof.** For distinct orthogonal a,b put Δ(a,b)=d(a)+d(b)+d(a+b). Fix a. If b,c are orthogonal to a and B(b,c)=1, then d(a+b)+d(c)=d(a+b+c)=d(a+c)+d(b), so Δ(a,b)=Δ(a,c). On a-perp minus {0,a}, the graph of positive comparisons is connected. In the nondegenerate quotient by ⟨a⟩, two nonzero classes admit a common vector pairing to one with both, whether equal or independent. Lift it. Thus the defect depends only on a. It is symmetric in a,b, and the graph of distinct orthogonal nonzero pairs is connected since nonorthogonal vectors have a nonzero common orthogonal vector. The defect is one constant k.

Extend d by zero at zero. On nonzero inputs subtract k(1+Q(a)), setting the correction at zero to zero. Its orthogonal defect is k, its positive-comparison defect is zero, and equal inputs add to zero. The difference is linear. Thus every record factors through D. The image of D spans the entire space, since an orthogonal triple a,b,a+b sums to (0,1) and projection supplies all of V. This proves uniqueness. ∎

Even more restrictively, Q(x+a)+Q(x)=Q(a)+1 on an active step. The total universal charge of a history from x to y is exactly

    (x+y, Q(x)+Q(y)).

Thus this entire class of conserved group records has no information about a closed history. Sequence-valued traces or records depending on context lie outside the hypotheses.

In the native example Q(x,t,z)=Σ xᵢxᵢ₊₁+tz. The eleven original D(a) are independent by binary elimination in the replay. They generate the universal space. Assigning one tick modulo two to every old actor has a unique crossing-compatible extension to all nonzero actors, namely d(a)=B(r,a). Lean proves existence and uniqueness by 1012 checked propagations. There are 512 odd and 511 even actors. In particular d(r)=0. This charge agrees with every composite realization since its accumulated value is C(final)+C(initial). The clock query has standing as an effective operation but contributes zero net parity. No enlargement is needed for this convention.

### The Clock Correction Theorem

Alternatively insist on one tick per active turn, allow the direct r in addition to the old word, and keep histories distinct. Store a separate parity bit t₀. All transformations have the form

    (x,t₀) ↦ (g x, t₀ + ℓ(x))

with g a product of transvections and ℓ linear. This follows by composition. Old words have ℓ=C+C∘g. The direct r followed by the seven turns returns every profile and adds C(x) to the bit. Conjugating this loop by an old word g gives C(gx)=B(g⁻¹r,x), because forward and reverse tick contributions cancel. The nonzero orbit supplies every linear form, and the empty word gives zero. Thus over every reachable endpoint transformation there are exactly 2^n different clock actions. The group of transformations is the full semidirect product of the dual space by the original transformation group, acting by pullback. In this example one mismatched primitive opens all 1024 corrections. More generally any new primitive with a nonzero linear discrepancy has the same effect under transitivity.

**Recovery.** Apply Obelisk.recovery_iff_constant_on_fibres to histories on a fixed active input with endpoint as record and tick as target. The two implementations collide and two symbols suffice. For a reusable black box with the input chosen later, the target is the entire function ℓ. The same recovery theorem forces an injective code on the 1024 loops because B is nonsingular. Ten bits are necessary and sufficient given the endpoint map. A quantum program with exact classical outputs also needs dimension at least 1024, since any two different programs are perfectly distinguished at a separating input and so have orthogonal supports. These are program costs, separate from the one-bit execution register.

## Next foundational reduction

### The Coherent Correction Readout Theorem

Classical black-box evaluation of the hidden correction bit needs ten binary answers in the worst case by decision-tree counting, attained by the ten basis masks. With coherent access to the bit-flip oracle the same correction can be read in one query. This is the Bernstein–Vazirani linear-query mechanism applied to the correction family, not a new quantum algorithm. On the full space use uniform input and a minus target. The signs (−1)^B(b,x) transform under the normalized Walsh transform to the single label Db. Invert D. The integer replay checks every output, and Core separately checks the two rational one-factor sign effects.

Even when mask zero is unavailable, with the coherent **bit** oracle choose a fixed nonzero x₀ and the normalized input

    ( |x₀⟩|+⟩ + Σ_(x≠0) |x⟩|−⟩ ) / √1024.

The extra orthogonal plus component supplies the missing constant character. Distinct outputs have inner product (1+Σ_(x≠0)(−1)^B(b+c,x))/1024=0. A fixed joint measurement suffices. A phase-only oracle on the 1023 nonzero labels cannot do this in one query, even with a spectator. The output span for a fixed purified input is contained in the span of at most 1023 label components. The permission to prepare and recombine these branches is additional to native turn calculation.

The obstruction can now be tested by specifying what F19 preserves. Requiring arbitrary faithful elapsed ticks and exact equality under all crossings is inconsistent. Requiring a conserved group record forces endpoint dependence. Admitting unequal histories retains the whole dual space of corrections. None of these conclusions requires an external schedule to be inevitable.

## Verification boundaries

[Standing.lean](Standing.lean) checks the star firing table, local crossing and incompatibility, group cancellation, action composition, correction transport under the stated orbit hypotheses and functional recovery. [Grade.lean](Grade.lean) checks the actual ten-bit menu, all charge propagation and the clock value. The rank proof, general quadratic classification, quantum query and capacity arguments are written proofs. [audit.py](audit.py) checks binary ranks, all profiles, closure, and all 1024 functional witnesses on a basis. Core's finite bank runs in two 512-case blocks after the full Local bank exceeded its record limit. The global distinction is independently checked by the 1024-row replay. The [visualization](index.html) is a discrete mask grid with no physical distance interpretation. The tests use a simulated DOM. Replay with bash replay.sh from this directory using the sibling environments.
