# 44 · Can every cycle cancel?

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Eleven plates](atlas/Plates.pdf) · [Replay](Replay.md)

## 1. What is forced

**No.** Start on the positive AC grade. Issue A twice. Both calls succeed. The signed state returns exactly. The two departure signs add to $+2$. Even allowing a different naming of the two signs at each grade, [at least two of twelve links](Gauge.md) admit such a return in absolute value. The only binary reading cancelling on all successful cycles is star membership up to global reversal. It discards the sign.

The [exact criterion](Potential.md) is local. Within each reachable strongly connected component every credited increment must equal a difference of state values. No scheduler is needed to test this. A finite controller preserving arbitrary repetitions and the same credits cannot repair a failing cycle.

## 2. What is supplied

A charge requires a reading and an event boundary. The [96 shortest sign reversals](native/Native.md) agree on every terminal action. Repeating any one twice cancels the departure signs. Switching between two can instead give $-18$ in 24 calls or $-10$ in 16 hits, even matching hit timing and actor counts. Crediting only word starts gives zero.

For the [whole-word bank](macros/Macros.md), unrestricted switching cancels separately on each grade precisely when all programs induce one common permutation reversing the sign on each grade circuit. A scalar total permits twelve distinct actions here. These are tests of allowed combinations. The archive and the native judgments prescribe no frequency of use.

## 3. The minimum repair

For a prescribed zero-sum lap, the least enforcing state is its cumulative charge before departure, provided the increment can label the update. Equal states must cut out a zero-sum interval. Retaining the height suffices by addition.

On the [original lap](Packet.md), signed balance in four cut-six cells needs 444 states. Four rim cells need 434. Require both sets of balances and all **512** phases separate. The [remaining frequency dimensions](Flow.md) fall from 68 and 78 respectively to zero. Equal phase frequencies then follow on these sites. Requiring balance in their intersections instead fails in all sixteen cells. The distinction is between separately keeping two accounts and charging their joint observation.

## 4. The next irreducible reduction

**What can remain unknown when the controller is visible?** For the signed cut and one count per phase, ambiguity falls from one bit to at most $1/32$ bit with controller state, then $1/256$ with the incoming sign as well. Full phase separation leaves zero. Hiding those records changes the answer.

On any cancelling closed walk with at most $K$ states, visible departure state and service label, conditional sign entropy is bounded by $\log_2(2\cos(\pi/(K+1)))$ bits. The [sharp variance bound](Ceilings.md) has a different optimizer from $K=4$ onward. Neither bound grants a physical label, a controller, or an occurrence law.
