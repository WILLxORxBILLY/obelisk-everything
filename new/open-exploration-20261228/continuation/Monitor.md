# Can the expression contain its own exact test?

[Stopping theorem](End.md) · [Lean](Monitor.lean) · [Checks](Check.py)

For a finite system it is easy to compute a table of which states admit an infinite sequence of changes. That calculation is external to the state being tested. Here we ask for a single actual word c whose final answer is exactly that bit, **including its own effect in the system whose activity it reports**. The [previous proof](End.md) says every such c must itself be dead. There is a further obstruction. What the test must remember can make it live.

## The test's own future is forced

Write Pₓ(t)=L(xt), the table of which continuations leave the capacity for indefinite change. In any system containing an exact direct reporter,

    Q_{cx}(t) = λ(cxt) = L(xt) = Pₓ(t).

Consequently **cx=cy exactly when Pₓ=Pᵧ**. The states after the test are a complete copy of the different tables Pₓ, with their actual right shifts. If those tables can keep changing forever, so can c. Yet λ(cc)=0 requires c to be dead.

This gives an exact criterion, including the case of an infinite monoid. We ask whether there is an extension preserving the old monoid, old display and old live/dead answers, with one direct reporter correct at **every** state of the extension. Preserve an old silent zero when present.

**Theorem.** Such an extension exists iff no path through old words makes infinitely many genuine changes of P. For finite S this is equivalent to

    whenever x and y can reach each other, Pₓ=Pᵧ.

Indeed an infinite stream of changes would contradict the forced future of c, including when the new states have additional probes. Restricting the probes to old words already distinguishes each change. Any mutually reachable pair with different P gives a repeatable stream. Conversely in a finite system an infinite path eventually stays in one class of mutually reachable states. [Monitor.lean](Monitor.lean) verifies the row identity, the stream obstruction and the two-state obstruction in a system with an actual reporter. The extension argument uses the same witnesses on old words.

For example, commutativity suffices in the finite case. If x and y reach each other, then so do xt and yt for any t. This need not hold when order matters.

## Sufficiency and the smallest extension

For a constructive comparison of models, take all distinct functions on the old words of the following form, and add the constant zero function.

    f_{a,b}(t) = L(bta)         for a,b in S.

They stand for the words acb. First keep them as a disjoint second set of states. Keep old products, and define for old s and new functions f,g

    (sf)(t)=f(ts),      (fs)(t)=f(st),      fg=0,
    λ′(f)=f(1).

These products are closed since they put s on the appropriate side of a or b. The two translations commute and compose by associativity. Both ways of multiplying any triple with at least two new factors give zero. The view on mixed products in either order is f(s), and squares of new elements are silent. Thus the comparison laws hold.

A path starting at f_{a,b} and using old suffixes w sees the functions t ↦ P_{bw}(ta). Infinitely many changes would give infinitely many changes of P along the old path starting at b. A new suffix instead sends the function to zero. So the entire new ideal is dead. Old live paths persist and no old dead state becomes live. The function c=f_{1,1} therefore gives the desired answer even on the new states.

Identify equal full future rows. Distinct old rows stay distinct, as do distinct functions. If Qₓ=f on old arguments then x has to be dead, since an infinite changing path from x would distinguish the same successive translates of f on the old arguments. Every function g above vanishes on dead x because the dead states form a two-sided ideal. Thus x and f agree on all new suffixes too. These identifications preserve liveness, since the original live paths retain their distinctions and a quotient cannot create changes along an old path. Any supplied zero is identified with the new zero.

**The minimum state count is exactly the size of the union of the old rows, the f tables and the zero table.** This construction attains it. Every such table is forced in any successful extension by the old-suffix answers of acb and c². This is a mathematical existence and size theorem. It does not turn a proposed additional test into an action of the original system.

## A bit that can be computed by XOR but cannot have a direct reporter

Use the five binary matrix units E₁₁,E₁₂,E₂₁,E₂₂,E₃₃. Give each both signs 0,1, and include a single identity and absorbing zero. Multiply matrix units as usual, adding signs modulo two and identifying all zero products. Display sign times trace, with identity and zero silent. These twelve states form a monoid. Trace cyclicity gives reciprocity and squares are silent.

A signed matrix unit pairs positively with just the opposite sign of its transposed unit among the ten signed probes. This distinguishes all ten, and the identity pairs with the three sign-one diagonal probes. Every nonzero row is live. At a matrix unit one can repeatedly reverse its sign by appending the sign-one diagonal at its ending coordinate. The identity can enter such a cycle. Thus **L is the XOR of all ten signed probe readings**, including at the identity, where it gets three ones.

Nevertheless E₁₁ and E₁₂ with sign zero reach each other using the matching off-diagonal units. Appending E₁₁ keeps the former live and sends the latter to zero. Their P tables differ. An honest reporter would itself alternate indefinitely on this pair, contradicting the verdict it must give about itself. Even an enlarged execution vocabulary cannot implement that direct reporter while retaining the old products and liveness answers.

## Capacity, actual fate and truth

In a system with a dead row, suppose a finite internal experiment is required to predict **whether the subsequent actual history will keep changing forever**, correctly for every maximal continuation. At a live endpoint there are both outcomes by [the main theorem](End.md). The experiment's answer has already been fixed, so it cannot be correct on both. At a dead endpoint the only correct answer is no. Thus an always-correct prediction procedure can finish only at dead states and can never honestly answer yes. This remains true with arbitrary memory and branching on earlier displays. It assumes subsequent choices are still free among the original continuations.

In particular a single word p making this kind of prediction uniformly has λ(xp)=0 for every x. By reciprocity and row equality it is exactly zero. A truthful prediction of actual fate and a truthful diagnosis of starting capacity have quite different specifications. An axiom that a positive prediction must be fulfilled restricts future histories and supplies the obligation in the premise.
