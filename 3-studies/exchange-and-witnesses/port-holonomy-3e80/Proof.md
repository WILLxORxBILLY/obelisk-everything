# The first mark

[Interactive study](index.html) · [Generic Lean proof](Port.lean) · [Native model](Ports.obl) · [Core and combinatorial replay](native.log)

## What the record forced

### First Mark Theorem

The [previous endpoint theorem](../clock-standing-3e80/Proof.md) used a fixed group element per fired actor. Here an edge may act by an arbitrary transformation on the entire port memory. Memory may be infinite and noncommutative. It can encode all earlier context. The result also applies to quantum channels under composition. It does not assume invertibility.

Let V be a finite binary alternating space, B its comparison, and T_a x = x+B(x,a)a. At each profile x let a scheduled a update the memory by a map U_a(x). Use chronological multiplication of maps. Retain two requirements.

1. A silent comparison (B(x,a)=0) acts by the identity on all future-relevant memory.
2. Every F19 crossing is equality of the port update, in every starting state. Explicitly,

       U_a(x) U_b(T_a x) = U_b(x) U_(T_b a)(T_b x).

For the classification we allow every nonzero actor and every such crossing. These are explicit operational assumptions. [F13](../../../ArkenOS/qntm-oblsk/obelisk/spec/F13/text.md) preserves derivations, [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md) distinguishes the contracts, [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) supplies the profile turn and [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) conditions executable rewrites on admission. The [earlier closure](../clock-standing-3e80/grade.log) treats all 1,023 nonzero directions algebraically. It does not mandate primitive permissions.

**Claim.** For fixed starting profile x, the final profile y and the single Boolean m indicating whether any turn fired determine the complete memory transformation. Conversely this Boolean is itself an admissible port. Hence (y,m) is the exact quotient for these observations. If y differs from x then m is already one. At a nonisolated starting point a return has precisely two possible universal classes, empty of activity and positive. This is a maximal distinguishability result. A particular port may discard the bit.

**Proof.** An active step from x to y has unique actor x+y and B(x,y)=1. Call the corresponding update P(x,y). On a triangle of mutually adjacent x,y,z choose a=x+y and b=y+z. On the left of F19 both fire. On the right b is silent at x and T_b a=x+z. Therefore

    P(x,y) P(y,z) = P(x,z).

For any two length-two paths x,y,z and x,w,z their products agree. When x and z are adjacent this is the triangle rule. If the intermediates are adjacent, insert w in y→z and collapse x→y→w. Otherwise x,z and y,w are respectively orthogonal and v=x+y compares positively to x,y,z,w. Using v as the intermediate connects both products. This includes x=z.

Every active path of length three x,y,z,w reduces to one or two active steps. If x,z or y,w are adjacent, use a triangle. Otherwise v=y+z compares positively to x,z,w. Replace x,y,z by x,v,z and collapse v,z,w. Induction gives one step between adjacent endpoints, and two between nonadjacent endpoints including a return. The two-step result proves uniqueness. Silent steps can be deleted. This argument uses only associativity, valid also in a fixed input context with arbitrary hidden memory. See Native.triangle, Port.two, Port.shorten, Port.collapse and Native.complete.

For attainment use a bit initially zero and set it to one on any firing. For a word w=(a₁,…,aₖ),

    m_x(w) = OR_i B(x,aᵢ).

Until the first positive comparison the profile is still x. Once it occurs the result is already fixed. A crossing replaces (a,b) by (b,a+B(a,b)b), preserving the span, and hence preserves this OR. This is Native.first and Native.crosses. Because endpoints and port updates agree, every common subsequent continuation agrees as well.

### Irreversible Return Theorem

Let E_x be any positive return update at x. Concatenating two positive returns proves E_x²=E_x. If E_x is injective then E_x=I. If it changes even one state s then s and E_x(s) collide after the return. Thus observable history beyond endpoint collapse requires an irreversible port under these assumptions. The bit write is a minimal example. No subsequent positive return at that profile can restore a changed blank. This concerns the modeled port. A larger physical environment can retain information if it lies outside the equality contract.

There is a useful stronger structure. Let A_xy be the unique positive transport between connected nonisolated points. Then A_xy A_yz=A_xz, A_xy A_yx=E_x and E_x A_xy=A_xy=A_xy E_y. The images of E_x are carried bijectively to one another by A_xy. All possible loss of distinguishability along a positive history is already accounted for by the initial projection E_x. Indeed A_xy(s)=A_xy(t) iff E_x(s)=E_x(t), by composing with A_yx in one direction and A_xy in the other. After that projection, transport between these images is reversible and depends only on endpoints.

## What it did not force

### Permission Boundary Theorem

The minimal witnesses use start 258. The words [258,258] and [257,257] have equal scheduled lengths, are both the identity transformation on all profiles, and leave opposite first marks at that start. The native triangle [257,258,3] has three firings and also returns to 258. The positive two-step and three-step histories induce identical port effects. The crossing [257,258] versus [258,3] ends at 257 with two and one active steps respectively. This last witness rules out elapsed active parity even for a fixed scheduled length.

If only the eleven old actors are admitted and crossings are required only when both words remain in that menu, all available nontrivial crossings are orthogonal swaps. Each old actor has grade one while any sum of two has grade zero. An integer active counter therefore survives every such restricted crossing. No finite number of states stores exact unbounded counts. The answer depends on the actual permissions.

If silent comparisons can write, a crossing-invariant counter of scheduled length is immediate. More substantively, retain the span of all scheduled actors by adjoining each direction to a subspace. Crossings preserve this update from any previous subspace. Even at start 258 the words [257,257,257,257] and [257,257,258,258] both induce the global identity, both leave a positive mark and both have four scheduled instructions, yet their spans have ranks one and two. This port records information in an idle encounter. If even silent updates are required to be reversible, an additional spectator profile transformed by every actor also satisfies F19. At start 258 the words [257,257] and [257,258,3] both return after activity, but a spectator starting at 257 goes to 257 and 3 respectively. The main theorem excludes these cases precisely through silence on all relevant memory.

## Exact minimum repair

### First Return Cost Theorem

Apply Obelisk.recovery_iff_constant_on_fibres to the two return classes at 258. The endpoint record is constant. A supplement recovers the mark exactly iff it separates the classes. Two symbols are necessary and sufficient. Native.repair is the Lean equivalence. Core and Local check three representative rows with two positive histories. Core's quantum replay implements the channel with Kraus operators |1⟩⟨0| and |1⟩⟨1| on each firing. This is a classical write in a quantum representation. A qubit of coherence is not required.

For a distinct contract, ask a closed reversible device to mimic the visible mark on the first H repetitions of the same return without reading during evolution. With initial vector ψ and fixed unitary U, deterministic blank and marked outcomes give ⟨ψ,U^jψ⟩=0 for j=1,…,H. Invariance of inner products makes ψ,Uψ,…,U^Hψ mutually orthogonal. For mixed initial states apply the same argument to a vector in the initial support. Dimension at least H+1 is required and a cyclic shift on H+1 states with only state zero blank attains it. An infinite horizon is impossible in finite closed dimension. This simulation matches the reading schedule only. It does not meet exact F19 equality on the entire hidden device. Memory.orbit checks the invariant-relation induction.

### Deferred Input Theorem

Suppose a boundary must record an actor word before the starting profile is specified. Write S for its span. The zero set of the first-mark function is exactly S-perp. When B is nondegenerate, the function recovers S by double orthogonal complement. Excluding zero from queries loses nothing, since it always gives zero. Concatenation composes by subspace sum. Every S occurs even among words whose global transformation is identity. Perform a basis and then its reverse. Hence the coarsest exact reusable record of first activity is the subspace S itself, including when restricting attention to identity words. This is a query family across counterfactual inputs, distinct from a single silent running port.

The size of rank-k stratum is the number of ordered independent k-tuples divided by the number of bases of one such space,

    N(n,k) = product over 0≤i<k of (2^n−2^i)/(2^k−2^i).

For n=10, summing gives 229,755,605 distinct records and 28 fixed-width bits. The finite recovery criterion applies to representatives S with injective target S ↦ m_S. Queries.readOff proves this reduction. An exact quantum program answering a later classical input also requires that many orthogonal supports, since every pair of functions is perfectly distinguishable at some input. This assumes no additional information about the word at the decoder.

For any nonzero profile x, the rank-nine hyperplane x-perp has the same first-mark function as the full space except at x. Thus along the all-positive transcript even an adaptive exact point-query algorithm must ask every one of the 1,023 questions. All questions suffice. Queries.necessary checks the single-exception argument. [Hyperplane bases](receipts/hyperplanes.json) give all 1,023 witnesses.

The minimum scheduled length of an identity word spanning rank k is exactly 2k. For m scheduled actors let A contain their columns. Sequential firing bits are L Aᵀ D x for invertible triangular L by forward substitution. The displacement A L Aᵀ D has rank at least 2k−m by restricting A to the k-dimensional image of L Aᵀ D. Identity implies m≥2k. The reverse-basis construction attains equality.

## Next foundational reduction

A single system with silent crossings has only the first mark beyond endpoints. The full family of possible initial comparisons gives a graded record of which new questions a history has reached. On appending actor a the span grows strictly iff a lies outside S, equivalently iff some previously silent input now fires. At rank k precisely 2^(n−k−1) formerly silent inputs acquire their first mark on an independent addition. Thus there can be at most n strict changes across the complete query family. Taking independent actors attains n. Repetition or backtracking within S creates no further change. This is a bounded partial order on query records, with no obligation to execute a next turn.

## Verification

[Port.lean](Port.lean) proves the general crossing-to-endpoint reduction for binary alternating frames, first-mark formulas, idempotence, recovery lemmas and the orbit step. [Ports.obl](Ports.obl) checks one concrete crossing on all 1,023 nonzero profiles, three returns and the two-input nonlinear OR calculation. The general crossing proof is in Lean. [audit.py](audit.py) constructs the exact small subspace control, tests the 10-bit hyperplane witnesses, computes the counts and obtains Core receipts. The large count is derived algebraically, not enumerated. The counting argument, reversible simulation bound beyond the orbit lemma, rank cost and image-isomorphism argument are written proofs. The visual controls use a simulated DOM test. Run bash replay.sh with the sibling environments.
