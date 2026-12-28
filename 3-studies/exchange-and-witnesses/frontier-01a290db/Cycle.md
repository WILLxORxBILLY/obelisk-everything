# When does the interaction itself generate a cyclic order?

[Main derivation, especially §5](Report.md) · [Case enumeration](native/cycle.py) · [Native decoding](native/cycle.receipt.json) · [Lean](proof/Probe.lean)

![Transition diagram computed directly from the native outcomes](cycle.svg)

## A classification of all deterministic side choices on the four sectors

The input to an encounter is a Bell sector with commuting signs D′,T′ written as bits u,v. The challenge label is w=(a,b,a⊕b,1). A side choice g(u,v) is 0 for the Q₇ crossing and 1 for Q₁₁. The action is one crossing, the supplied challenge on the two slots, and the inverse crossing on the same side. The exterior letter on the left can change slot 2. The statements below concern the Bell sector.

The full operator calculation in [echo.py](native/echo.py) gives, with all additions here in the binary field,

    e = a + b
    u′ = u + e
    v′ = v + 1 + a + e g(u,v).

**Theorem.** There are sixteen deterministic rules. Exactly four make every challenge reversible on the four sectors. The two constant rules give the Klein four group. The two nonconstant reversible rules give the cyclic group of order four. The latter require just the current D′ sign to select a side. The observed change along this cycle identifies the fresh challenge exactly.

*Necessity.* For e=1, hold u fixed and compare v=0 with v=1. If the rule uses opposite sides on those inputs, the two differences cancel in v′. The next u′ agrees as well. This is an actual collision. Reversibility forces g(u,0)=g(u,1) for both values of u. Conversely if the rule only sees u, undo u′ first and then undo the known change in v. The four surviving rules are 0, 1, u and 1+u. This exhausts the search without assuming a cyclic order. [Enumeration](native/cycle.log)

*Fixed side.* Each action adds a constant two-bit vector. All four vectors occur, so the three nonidentity transformations square to the identity.

*Conditional side.* Take g=u. Assign a number m=u+2v using ordinary integer arithmetic. The product eu is precisely the carry from the lower bit. Therefore

    m′ = m + e + 2(1−a)   modulo 4.

| Challenge | Increment | Order |
|---|---:|---:|
| 0001 | 2 | 2 |
| 0111 | 3 | 4 |
| 1011 | 1 | 4 |
| 1101 | 0 | 1 |

A repeated unequal-bit challenge flips v on its second use and returns the sector on its fourth. Reversing which sign selects which side exchanges the two generators. Relabelling the states conjugates their permutations and preserves cycle lengths. Thus the four-cycle can be tested before assigning numbers or drawing a square. The native finite decoder recovers w from the observed increment and the increment from w. The final label in isolation still loses both prior bits. Lean checks the carry formula, the second iterate and injectivity in [Renew](proof/Probe.lean).

## The exact connection to the signed crossing

Choose the operation labelled 1011 for g=u. It acts on the four record states as one advance. Its square acts by the same sector permutation as the challenge labelled 0001, changing just the T′ sign. Since P′=−D′T′, this reverses the central parity and preserves the physical relative reading. The other generator 0111 is its inverse. The quotient by that two-step action remembers only the D′ change. Algebraically this is the nonsplit extension of the two-element group by the two-element group. A lift of the nonzero quotient element has order four. No element of order two maps to it.

That is a structural comparison with the [earlier signed lifts](../whole-board-01a290db/Derivation.md) and the [oriented real rotor](studies/a02/Report.md). The two-step sign is measurable. A global scalar −I would be invisible to density operators. There is no identification of this record permutation with a fermion, a physical angular rotation or a central complex scalar. Composition here is of the induced transitions. It does not assert that the four raw Pauli challenge words are closed under multiplication.

## What has to be available

An enabled contact must be able to use D′ to choose the side, and the chosen side must be available for the inverse letter. The two-letter minimum counts the crossings in that contact. A classical implementation can read D′ nondestructively on the four specified sectors and hold its value during the contact. On a coherent superposition of sectors a sharp measurement dephases it. No unrestricted coherent controlled-braid implementation is assumed. The full microstate during the contact includes the active role and selected side. The current Bell sector alone governs the next sector at completed contacts.

All claims of reversibility here concern the four labels. A left interaction may have acted on its neighbor. A repeated four-cycle of labels does not promise a recurrence of the entire exterior field. An incoming challenge, present wiring and a permitted conditional interaction remain necessary. No frequency, elapsed time or metric was supplied by this calculation. The condition of reversible label evolution still admits both constant rules. Requiring that the present relation actually affect the contact eliminates them and forces the four-cycle up to reversal **within this menu**.
