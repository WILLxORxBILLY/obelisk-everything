# Is even one more change possible? The harder question to measure

[Universal stop](End.md) · [One-step obstruction](Guards.md) · [Finite checks](Cost.py) · [Earlier ideal theorem](../invariant/Motion.md)

Here we strengthen the premises deliberately. Assume finite, nontrivial, reciprocal, self-silent word rows **closed under XOR**, each represented by a word. A is their binary algebra with identity 1 and perfect pairing B(x,p)=λ(xp). Put N=dim A, D the set of dead states, and d=dim D. Zero is the only terminal row. The two questions are

* **Now** — is x nonzero?
* **Forever** — is x outside D?

The table gives exact worst-case costs for certain answers, allowing adaptive decisions and arbitrary decoding. Each reading of the display counts one bit, including any reading at the start. Applying words and undoing them are uncharged. Only displayed bits can inform the decision.

| Question | Independent suffix readings of the same starting row | One unknown state, exact restoration |
|---|---:|---:|
| Forever | N−d | N−d if d=0, otherwise N−d+1 |
| Now | N | N if d≤1, impossible if d≥2 |

Independent readings mean access to chosen coordinates of the starting row Qₓ, with no obligation to perform them sequentially on a single copy. For restoration use the [single trajectory model](../sparse/Observations.md). Every unknown input x must end in exactly x. An experiment may apply irreversible words as long as this requirement holds. Neither cost counts access to a full transition table indexed by the current unknown state.

## Proof of the costs

Use the [motion theorem and its unit-span proof](../invariant/Motion.md). For U the units of A,

    T = span { 1+u | u in U } is a two-sided ideal,
    D = T^⊥,    DT=0,    A/T is Boolean.

In particular k=dim T=N−d. Every observation along a fixed branch is linear in the starting x. Its probe p is the cumulative product so far. Follow the all-zero answers given by the zero state. Every x orthogonal to the span of probes on that branch has the same transcript. To answer Forever this common kernel must lie in D. Equivalently the probes must span at least T. To answer Now they must span all A. These are the lower bounds k and N. Independent readings of bases of T and A attain the bounds by taking the OR of their answers.

For restoration, unit probes are always available. Apply the unit, read, undo. They span T + span{1}. If d=0 this is A=T, so N unit readings solve either problem. Otherwise 1 lies outside the proper ideal T and the unit span has dimension k+1. A basis of units therefore suffices for Forever and, if d=1, also for Now.

Why must Forever cost the additional bit when d>0? With only k readings the probes on the zero branch would have to span T exactly. The first cumulative probe is chosen before any observation. It has to be a unit, since even starting at 1 the experiment must be able to return to 1. A right inverse in a finite monoid is an inverse. No proper ideal contains a unit. This excludes even an adaptive strategy using later irreversible probes.

Finally if d≥2, take a nonzero z in D with λ(z)=0. Any successful restoration protocol on z has to **stay at z throughout**. Leaving and returning would give an endlessly repeatable change. Consequently all answers on z are zero, indistinguishable from the zero state. Now has opposite answers on these two inputs. Forever answers no on both. This last obstruction works in any word model with a silent nonzero dead state and an absorbing zero.

## The sharp lower bound and every equality case

**At least half the binary dimension is needed for Forever, even with independent access. Equality holds exactly for a product of copies of the four-state example.**

Every dead element has an idempotent positive power by finiteness. It is still dead. The [motion theorem](../invariant/Motion.md) shows that every nonzero idempotent is live. Thus every dead element is nilpotent and belongs to T since 1 plus a nilpotent is a unit. We have D ⊆ T and hence d≤N−d.

At equality D=T, so T²=0. The quotient A/T is a product of k copies of the binary field by the earlier Boolean quotient result. Here are the details showing that no nontrivial coupling of the coordinates is possible.

1. T is central. For t in T and a,b in A, cyclicity gives λ((ta+at)b)=λ(t(ab+ba))=0 since ab+ba lies in T. Use nondegeneracy.
2. For any lifts a,b of quotient elements, ab+ba lies in T and is central. Hence a²b+ba²=a(ab+ba)+(ab+ba)a=0. Also (a²+a)²=0 since a²+a belongs to T. Thus a² is a central idempotent lifting the same element as a.
3. Lift the k coordinate idempotents this way. Distinct lifts multiply to an idempotent in T and hence to zero. Their sum is 1 because its complement is an idempotent in T. They split A as a direct product of corners.
4. The pairing is perfect on each corner by orthogonality. Each corner has a one-dimensional quotient by its part of T. That part pairs to zero with itself, so pairs injectively into the dual of the quotient. It has dimension at most one. It cannot vanish, since the identity of the corner is self-silent and the pairing is perfect. Each corner is therefore the two-dimensional algebra with basis e,c, identity e, c²=0, λ(e)=0, λ(c)=1.

Conversely, in a product of k such examples the view adds their bits, and a state is live precisely when some component is live. There are k dead dimensions in 2k dimensions. This attains the bound.

**Single-reading classification.** A direct reporter, any XOR of fixed suffix readings, and a flip λ(xu)+λ(x) by a fixed reversible word are all linear. With XOR closure any linear bit is a single suffix reading by the perfect pairing. If any of these equals Forever then 1≥k≥N/2. The nontrivial pairing requires N≥2. Thus N=2 and the [four-state example](End.md) is the unique possibility up to isomorphism preserving the display. It has both methods. Without XOR closure even the six-state example in [Guards](Guards.md) admits a direct reporter.

## Two copies already separate the questions

Take two four-state examples and use the XOR display. Flipping the first component and flipping the second, each compared against the starting display, determine Forever using three readings and restoring both components. The state (c,c) is dead, nonzero and silent. No adaptive experiment can answer Now everywhere and restore its input. Indeed any change at (c,c) loses at least one component forever.

[Two.obl](Two.obl) supplies the two activity labels from the product calculation, checks the two independent probes and the triple of unit readings, rejects all six pairs of units, and finds the collision on Now even with all four units.

[Cost.py](Cost.py) checks the formulas on the normalized cyclic multiplication tables in dimensions two and four, with additional examples in dimension six. It computes liveness by deleting vertices without changing successors, and in dimensions two and four independently minimizes probe counts by a search through zero-answer kernels. The lower bounds against adaptive restoration and the equality classification are written proofs. No measurement takes place merely because the optimum exists.
