# The seam bit and the operator it forces

[Run the experiment](explorer.html) · [Visible braid theorem](Strict.md) · [Frame lemma](Braid.md) · [General wiring graphs](Graphs.md) · [Proof checks and receipts](Evidence.md)

**Result.** On three named records, the official double crossing, rail fusion and a single square with a carried bit generate exactly the previous 64-element extension. The nested commutator returns every label and adds precisely the product of the two adjacent electric–magnetic linking bits. The earlier four-dimensional matrices follow by taking the odd part of the resulting permutation action. No matrix or Wilson cochain was used to generate the operations.

**Falsification.** The locked primitives alone leave the incidence and readout unspecified. Even requiring the same double crossing, conserved fusion, a shared middle record, the official square and a bit passed between successive contacts leaves a counterexample. Supply the whole fused label to the square. It yields 32 transformations and loses the nested sign. This distinguishes the existence of a circuit from its unique selection by the foundations.

## 1 · From actual ports to the two links

[Primitives](/Users/will/Developer/obelisk-v7/core/Obelisk/Primitives.lean#L28) specifies the field inequalities and the two setpoints. [Distinctions](/Users/will/Developer/obelisk-v7/core/Obelisk/Distinctions.lean#L5) adds the four named directions. [SharedPorts](/Users/will/Developer/obelisk-v7/core/Obelisk/SharedPorts.lean#L8) distinguishes three cases by the resultant. A shared direction gives zero. A linked pair gives a negative resultant, so its cross is in the interior. The cross of the two distinguished excitations is −2 times the interior unit.

Use the [FourStates](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L26) chart. The order of the digits in a rail pair below is the actual order of the Boolean pair. Use [ToricDatum.over](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/ToricDatum.lean#L57) to read a surface. Associate its even and odd families to the two excitations.

| Label | Distinction | Rails | Surface | Excitation |
|---|---|---|---|---|
| 0 | is | 10 | X | isPair |
| 1 | neither | 00 | Z | bothPair |
| 2 | is not | 01 | X | isPair |
| 3 | both | 11 | Z | bothPair |

This explicit identification gives, for every pair i,j, three equal binary readings

    λ(i,j) = 1 when the cross of the two assigned excitations is interior
           = χ(over i, over j)
           = 1 when Bq²(i,j) differs from (i,j).

The first equivalence is checked over the actual rational ports in Socket.interior using cross_interior_iff. The second is the frozen monodromy theorem. If two excitations literally share a projective direction, their cross is on the boundary and the first test fails (Socket.noCommon). The overlap in the experiment is reuse of record 2 in contacts 12 and 23. A common record and a common direction of two excitations are distinct conditions. In particular this construction cannot be justified by silently imposing both sharing and linking on the same pair.

## 2 · The connection that works

Let h be the second rail. Its four values are 0,0,1,1. Let ⊕ on records denote [FourStates.fuse](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L172), the XOR of both rails. The two active contacts are F on 12 and C on 23. Their names mark positions. All multiplication is chronological, and [p,q] means p q p⁻¹ q⁻¹.

For an incoming pair (i,j) and seam bit s do the following.

1. Evaluate the existing relation [PortRecovery.square](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/PortRecovery.lean#L46) with charge wireOf(h(i⊕j)) and incoming exterior pair (h(j),s). Keep the second output bit. The first output is h(j) and is available locally.
2. Return the visible labels Bq²(i,j). Pass the resulting seam bit into the next contact. That contact supplies its own first input from its own pair.

The square solves its two internal wire values existentially. By the official square_law the unique returned bit is

    s' = s + h(j) h(i⊕j) = s + h(j)(h(i)+h(j))      in F₂.

This is also the Boolean relation that marks exactly h(i)=0 and h(j)=1. It is derived from the choice of two leads. No sign table is installed. The fused charge is conserved because Bq² adds λ to each endpoint's h, toggling both rails at each endpoint precisely when λ=1. The added label then is 11, the composite f in the rail chart. Its two copies fuse to zero. This uses the toric block of the fusion rules, not the idempotent meet/join or a merger of the two twist species.

An equivalent construction of the bit uses the X or Z mutual test with the fused charge, with the electric/magnetic names exchanged if the rail order is exchanged. Both choices work. In the closed projective-direction model neither the square terminals nor the connection between uses is imposed. This choice is the change from the [fresh-resource counterexample](/Users/will/Developer/obelisk-v7/OPEN.md#L3939).

## 3 · Derive the operator by discarding every avoidable distinction

Restrict initially to surface parities 010 and even sum of the three h values. All such triples are (2x,1+2(x+y mod 2),2y). Both contacts preserve this set. Substitution in the square relation gives

    F (x,y,s) = (x+1,y,   s+y(1+x))
    C (x,y,s) = (x,y+1,   s+xy).

These are permutations. Squaring F reads y into the seam and squaring C reads x. Hence the three terminal readings on independent copies, with suffixes empty, FF, CC, are (s,s+y,s+x). They determine the current state. All eight states occur from 000 in these coordinates, since F and C can set the outer bits and the nested loop below toggles s alone. A deterministic implementation needs eight distinguishable live states for this contract. Even a classical randomized simulator that must answer exactly needs disjoint supports on these eight states, because a distinguishing suffix demands opposite certainties. Keeping the current triple and one seam bit suffices. No full operator register is necessary for just this live run.

A state of the form (x,y,s) has the exact involution s ↦ s+1. Both updates commute with it. Linearize the permutations on the eight basis states and decompose under that involution. On the even subspace one just permutes x,y. On the odd basis

    |x,y;−⟩ = (|x,y,0⟩ − |x,y,1⟩)/√2

the above two permutations give the previous signed matrices term for term. The signs are (−1)^[y(1+x)] and (−1)^[xy]. The odd subspace is the entire four-dimensional sign-sensitive part of this action. F²,C² have four distinct joint eigenvalue pairs there. Their projectors isolate the four coordinates and F,C move transitively among them. Thus every nonzero invariant subspace is the whole space. This derives irreducibility directly. The permutation action and the odd representation do not assert that a physical system supplies coherent superpositions. If the seam is observable as a bit, a classical read suffices.

## 4 · The nested phase is the product of the two links

On an unrestricted input let a = λ₁₂, b = λ₂₃ and let x,m,y be the three h bits. Under F the first two bits toggle by a, under C the last two toggle by b. The surface bits are conserved. The seam increments are m(1+x) and y(1+m). Compute L=[C,F] by comparing CF with FC. The label translations commute. The difference is the sum of the two changes caused by the other operation,

    L adds b(1+x) + a y.
    [F,L] adds a b.
    [C,L] adds a b.
    [FC,L] adds 0.

The commutator sign itself changes under a later contact. The nested sign is constant along each orbit and central. This gives the same binary bit in three ways. Evaluate the two resultant signs and multiply. Evaluate the two χ values and multiply. Or return the records around the nested word and read the change in the seam. The displayed equality is exact for all inputs. Sixteen of the 64 triples have a=b=1. In all 64 cases all three visible labels return.

By itself the static product is easy to compute from the initial surface types. That isolated question does not force memory. The separation arises when the same unknown operation must work inside every allowed continuation. The input triple alone cannot distinguish the empty and nested histories even at the seam terminal. Replacing s by a fresh bit at each update destroys this composition law.

## 5 · Exactly 64 reusable transformations

The second recovery problem asks for a description of an unknown word that can be used on any input. The allowed tests can initialize a triple and read just the final seam, even with zero initial seam and no suffix.

F⁴=C⁴=L²=1. With V=[F,L]=[C,L] we have central V²=1. The subgroup generated by L,V is normal and the quotient commutes. Thus the words have at most 4·4·2·2=64 images, in the order F^i C^j L^k V^l. For a direct lower bound F,C have independent label translations. In the kernel the four binary functions attached to F², C², L, V are

    a(x+m),    b(m+y),    b(1+x)+ay,    ab.

Take a=1,b=0. Varying x then y isolates the first and third coefficients. Take a=0,b=1 to isolate the second and a=b=1 for the last. They are independent. This gives exactly 64.

The stronger terminal-only lower bound is constructive. [Six starting triples](native/terminal.receipt.json) in order 110, 313, 112, 101, 133, 121 give all 64 different six-bit strings across the 64 operations. Six is the information lower bound even for adaptive binary tests. Within sector 010 of even h parity the image instead has order 32. There F²,C²,L,V have one dependence, since L adds 1+x+y. One additional binary trial outside resolves the full group. See [the checked repair](native/oneSector.receipt.json).

To compare with the [previous extension](../loops-01a2915b/Report.md), set T=LV. In the normal form F^i C^j T^t V^l take v=l+(j mod 2)t. Then the product has t carry b₁a₂ and v carry

    b₁(s₂+t₂) + (t₁+u₁)a₂,

where a,b now denote exponent parities, s,u their high bits. They are separate from input surface links. One verification is to append generators. Appending C adds nothing to t or v. Appending F changes t by b and v by t+u. Moving F through C^j crosses j copies of L and creates binom(j,2) copies of V, and moving it through T^t contributes t copies of V. These are exactly the generator rules of the previous extension. The [independent comparison](native/derive.py) first generates the complete closure from the square, then compares every one of the 4,096 products. The projection to the earlier E remains a chosen interpretation of F,C as exchange and conjugation.

## 6 · The precise missing premise

Allow any binary functions A on the right label and D on the fused label at the two square leads. The local response is A(j)D(i⊕j). For opposite surfaces the fusion is either 10 or 01. Flipping either endpoint by the composite f exchanges those two outcomes. The mixed Boolean difference in a mixed block equals

    (A(j)+A(j⊕f)) · (D(10)+D(01)).

Thus both nested signs survive identically on both mixed orientations exactly when the endpoint read detects f on both pairs and the fused read separates the two electric/magnetic outcomes. For fusion characters this is precisely that both characters detect f. The two projections onto the individual rails pass. The XOR of the rails fails. The whole-charge nonzero test fails on the fused side even though it retains the same square and wire.

| Character used on fusion ↓ and endpoint → | second rail | first rail | XOR |
|---|---:|---:|---:|
| second rail | 64 | 64 | 8 |
| first rail | 64 | 64 | 8 |
| XOR | 32 | 32 | 4 |

The table counts reusable transformations, with a single pair of characters installed throughout each run. Even taking the joint readout across all nine experiments produces just 64 different operations. The four full-size versions differ by record conventions but all identify the same words. The generator comparisons in derive.py check this simultaneous assertion.

The premise can be tested with four local presentations per mixed orientation, with no braid or sign convention supplied. XOR their returned changes. The [next derivation](Braid.md) proves what these two tests decide for all 65,536 local binary update tables and why the result changes under unrestricted exchanges.
