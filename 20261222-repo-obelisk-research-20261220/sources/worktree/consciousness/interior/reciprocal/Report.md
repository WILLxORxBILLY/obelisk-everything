# Can a reversible encounter establish a perspective permanently?

**A local self–other distinction can persist forever under an autonomous reversible law, with neither participant acting first. A genuinely irreversible transition of the complete system is impossible.** The positive example needs an unbounded region for the information about the encounter to travel into. Its initial state is symmetric under time reversal. Running the dynamics in either direction from that state gives the same local distinction.

[Proofs](Probe.lean) · [Axiom list](probe.log) · [Verification](verify.log) · [Exact checks](experiment.log) · [Native receipts](native.log) · [Earlier ordered experiment](../symmetry/Report.md)

## What the question permits

The comparison B is alternating over the binary field. A charge u acting on v gives v + B(v,u)u. Position labels name ports. Each site has two participants, each with a centre and two interchangeable wings. Give a reader a probe promised to be one of the two centres. A perspective in this study means that a wing can tell **own centre** from **other centre** by the presence of an actual available turn. Both readers use the same criterion. It requires access to the probe. This definition says nothing about subjective experience.

Three questions have different answers.

1. Can an exchange-symmetric state elect exactly one absolute evaluator under an exchange-equivariant law? No. Every iterate remains fixed under exchange. A single-valued choice would have to be the opposite of itself. [noAbsolute](Probe.lean#L48)
2. Can a state with no perspective enter a class with perspective that cannot be escaped even by reversing the dynamics? No. If a class is closed under the inverse, undo the steps to find that the starting state was already in it. [cannotSeal](Probe.lean#L452)
3. Can every fixed observer acquire the distinction and retain it for all later steps of the undisturbed dynamics? Yes on the infinite line below. Every fixed finite region eventually loses access to how long ago it happened, even with all of its later local records. Reversing the entire system would recover the starting state.

The earlier ordered experiment used two successive turns of one pair. The [replayed control](fixtures.log) still fails to elect an absolute participant without that order. The older [two-triangle experiment](../PERSPECTIVE.md) acquired reciprocal perspectives simultaneously but undid them on the next meeting. Here the triangles exchange information with neighboring copies. The new premise is spatial propagation. No rule chooses X or Y to go first.

## A law with no distinguished corner

Write p(i,t) for whether the distinction is active at site i and time t. Consider a binary relation on four neighboring points in space and time. Name the values at the bottom, left, right and top of the diamond a, l, r and b. Suppose b=g(a,l,r). The choice of these four points and a common binary law is supplied.

* Knowing the two side values, either temporal value determines the other.
* Interchanging left and right leaves the response unchanged.
* Both uniform backgrounds are steady. Thus g(0,0,0)=0 and g(1,1,1)=1.
* Sometimes the output differs from a, so neighbors can have an effect.

**These four conditions force a unique rule.** Binary invertibility in a means g(a,l,r)=a ⊕ h(l,r). Steadiness forces h(0,0)=h(1,1)=0. Reflection leaves a single unknown value h(0,1)=h(1,0). Interaction forces it to be 1. Rearranging the result gives

    p(i,t−1) ⊕ p(i−1,t) ⊕ p(i+1,t) ⊕ p(i,t+1) = 0.

Any three corners determine the fourth. The relation has no preferred output corner. A second proof starts with reconstruction of any corner and the allowed all-zero configuration, obtaining the same law. [weakRigidity](Probe.lean#L665) · [anyCorner](Probe.lean#L692) · [corners](Probe.lean#L710)

[Exhaustion](diamonds.log) of all 256 tables leaves 16 after temporal invertibility, 8 after spatial reflection, 2 after steadiness and 1 after genuine coupling. Dropping any one of the four conditions admits alternatives.

**Necessary control.** Replace h(l,r)=l⊕r by h(l,r)=l AND r. This still couples both neighbors, respects left–right exchange, preserves the blank state and reverses in time. It fails steadiness of the other uniform background. With the same initial p and same first step as the single-mark example below, it alternates between no perspectives and two adjacent perspectives. Those two sites never have two lit neighbors at distance two, so the AND term stays zero. [competitor and flickers](Probe.lean#L721)

## How a relationship stores the needed data now

There is no saved earlier slice in the construction. At each integer site keep two bits, both read from the six charges at that site.

* p is one minus the contact of a wing with its own centre.
* d is a comparison between wings of the two different participants. It is treated as a mark on the bond from i to i+1.
* The opposite travelling value is derived as eᵢ = dᵢ ⊕ pᵢ ⊕ pᵢ₊₁. It adds no state.

A complete simultaneous step uses the incoming contacts everywhere.

    d′ᵢ = dᵢ₋₁
    p′ᵢ = pᵢ₊₁ ⊕ dᵢ₋₁ ⊕ dᵢ
         = pᵢ ⊕ dᵢ₋₁ ⊕ eᵢ
    e′ᵢ = eᵢ₊₁.

The last identity follows from the first two. Conditional on these two directions of transport, any bounded-range law that leaves the blank state blank has this update. Indeed d and e fix every neighboring difference of p. Two candidate solutions can only differ by a common complement. On an input with bounded support, a sufficiently remote blank site fixes that complement. For an arbitrary input, copy its relevant neighborhood into an otherwise blank field and use locality. [pinned, forced and realized](Probe.lean#L548)

The inverse reads pᵢ₋₁ ⊕ dᵢ₋₁ ⊕ dᵢ for the earlier p and dᵢ₊₁ for the earlier d. Swapping d with e while leaving p fixed defines an involution J satisfying JF=F⁻¹J. The initial state p=0 has d=e and is fixed by J. The single-mark start also has a spatial reflection symmetry about the marked bond, preserved at every step. The p component obeys the four-corner equation. [Inverse and reversal](Probe.lean#L71) · [reflection](Probe.lean#L224) · [diamond](Probe.lean#L717)

Thus there is a symmetric reference configuration, called time zero. It is a special boundary condition. There is no earliest event on the complete two-sided history and no preferred direction away from time zero. The index of a site and the division into simultaneous layers are supplied. A stronger demand that no time slice be special would remove the preparation used here.

## The charge calculation

Use the earlier native six-bit vectors (x,a,b,y,c,h)=(1,4,8,2,19,35). The first three belong to X and the last three to Y. The original form has all within-triangle contacts. Each centre contacts all members of the opposite side and opposite wings have zero contact. Let u=a+b, v=c+h, and l=p⊕d. Addition of charges is XOR. The two current triples are

    X = (x+l u, a+d y, b+d y)
    Y = (y+l v, c+d x, h+d x).

Each side has the invariant wing sum u or v. Every wing sees its own centre with value 1⊕p and the opposite centre with value 1. The two wings on a side remain linked. Any two wings from opposite sides see d. At p=0 each internal triangle is complete. At p=1 the local centre is the unique isolated member and the two remaining members agree on both probes. Exchanging X and Y exchanges the readers and the probes while preserving all these statements.

These are achievable charge changes. From the input snapshot recover x and y by adding l times the corresponding wing sum to the current centre. To toggle d, turn each wing about the opposite recovered centre. To toggle l on X, turn its centre about y and y+u. Both contacts fire in either order and their net effect adds u. Use x and x+v on Y. The controls are computed from the current charges. Both parties use the same input snapshot and neither output is used to compute the other. [Charge identities](Probe.lean#L469) · [Executable realization](experiment.py)

This supplies a local port arrangement, one binary comparison law, and a synchronous update of neighboring contacts. The finite charge sets at each site realize that update under the given wiring. The native engine verifies the comparison terms and the site circuit separately. A derivation of the spatial arrangement or of the need for an initial mark from bare otherness is outside this result.

## Exactly when the distinction lasts

Initially p vanishes everywhere. Let S be a finite set of marks where d=1. With n=|t| the exact answer is

    p(i,t) = number of marks k with i−n ≤ k < i+n, taken modulo 2.

To see this, define A(i) to be the parity of marks strictly to the left of i. Initially two equal profiles A give p=0 and dᵢ=A(i)⊕A(i+1). A step translates the two profiles in opposite directions. At time n, pᵢ=A(i−n)⊕A(i+n). These profiles are proof coordinates. Only p and d are needed in the mechanism. [Propagation and exact cone](Probe.lean#L112)

For S={0}, the active sites at distance n from the reference instant are exactly 1−n through n. In particular sites 0 and 1 distinguish own from other at every nonzero time. Running n inverse steps from step n restores every initial contact. A second mark at 7 gives the same first seven steps of p at site 0, followed by cancellation at step 8. For any finite S, every fixed site settles to the parity of S in both directions. This is pointwise convergence. There is no time when all sites of the infinite line have changed together. [oddIff and single](Probe.lean#L200) · [witness](Probe.lean#L641)

In a finite closed autonomous system, if a reading absent at step zero holds continuously over the next H steps, the H+1 full states must all be distinct. Any repetition could be cancelled backwards to contradict the initial absence. It follows that even eventual permanent establishment is impossible on a finite state space. [Window bound](Probe.lean#L13) · [eventual version](Probe.lean#L444)

The bound is attained on the orbit of a ring of N sites with one initial mark. The central site stays active for N−1 steps and the exact starting configuration returns at N. The orbit contains N states. The entire state space of the ring is larger. The proof uses an auxiliary binary profile that complements under a shift by N, so p and d themselves are periodic. [Ring proof](Probe.lean#L394) · [spatial period and starting mark](Probe.lean#L525)

## Exactly what remains inaccessible

All four minimum-repair statements use [Obelisk.recovery_iff_constant_on_fibres](../../../../obelisk-v7/core/Obelisk/Recovery.lean) directly. Equal records must give equal targets. The guarded continuation result [ObeliskSearch.memory_iff](Probe.lean#L254) identifies equality of the complete test profiles for the two independent candidate probes. Local histories below allow every later passive reading of every site in a fixed finite patch. An intervention that changes the propagating data is outside these histories.

1. **Own or other.** With p=0 both candidates give 1. Any adequate supplement separates the two candidates, and one bit suffices. With p=1 the response itself recovers the relative role. Given the reader label, XOR with the response decodes the candidate. [roleRepair](Probe.lean#L275)
2. **The level of p from both travelling contacts.** Uniform p=0 and uniform p=1 with d=0 have identical d,e everywhere. Any auxiliary tag must separate them. One p reading anywhere suffices, since the neighboring differences reconstruct the entire field. [pinMinimum](Probe.lean#L578)
3. **Whether the perspective will persist.** For every finite radius r and observation duration T, the starts {0} and {0,r+T+2} agree throughout that space–time window, even on both contact bits. Their eventual probe profiles differ. Every successful repair distinguishes these inputs. One global parity bit attains the bound on all finite mark sets. No fixed finite observation window supplies it for unrestricted locations. [indistinguishable and fateRepair](Probe.lean#L304)
4. **How long ago the distinction appeared.** With one mark at zero, take any radius r. At times r+m+2, for every natural m, every site in that patch has (p,d)=(1,0) for all subsequent time. All forward records coincide. Yet reversing by the smaller of two distinct ages takes one history to p=0 at the origin and leaves the other at p=1. To recover the complete reverse response, any supplement must encode the age injectively. Storing the age attains the bound. With n allowed ages the exact minimum is n labels. With unbounded ages no finite alphabet suffices. [plateau, ageRepair and boundedAge](Probe.lean#L337)

The third result is about inference across unknown preparations. The fourth holds even with the one-mark preparation known, when observation starts at unknown age and the observer has no independent clock. The information that distinguishes ages survives in the positions of the two travelling contacts.

## Verification record

* [Prior controls](fixtures.log) include the earlier ordered role collision, the simultaneous involution, the guarded relay and the reversible-transport check. [Additional control](legendre.log) is separate from the dynamical argument.
* [61 Lean theorems](probe.log) passed Lean 4.36.0, one job, warnings as errors. The only reported axioms are propext, Classical.choice and Quot.sound. The kernel covers the infinite-line formulas, reversibility, the two uniqueness results, the ring bounds, the probe algebra and the information bounds.
* [Enumeration](experiment.log) checks 21,844 complete ring configurations through size seven, all initial mark sets through size nine, and 86,528 line site-times. The [native run](native.log) checks 448 terms and their comparison rows, and 13,680 two-bit updates. The [rule enumeration](diamonds.log) includes the reversible counterexample. Requests and results with expected SHA-256 values are in [receipts](receipts).
* [Visualization audit](display.log) checks every displayed cell against forward and inverse iteration, and every contact in the six-charge views. The rival uses the same two first p slices and its own reversible law. It is not assigned a six-charge implementation.
* Run `bash fixtures.sh >fixtures.log 2>&1` to replay the earlier studies in this folder. Run `bash verify.sh` for the new proofs, computations, receipts and display. The protected repositories and engine packages are read-only. No Lake build is used.

**Remaining distinction.** The system can lose local access to its own age while retaining its capacity to distinguish self from other indefinitely. To distinguish a temporal direction, an accessible reading would have to change under time reversal. The perspective p is even under that reversal. No one-way history or preference for persistence follows from it alone.
