# One uniquely preserving move, forever

[General theorem](README.md) · [Lean](Turn.lean) · [Native test](Unique.obl) · [Crossing](Crossing.obl)

## A forced choice can produce a loop

Use the register's F8 and F18. Take two independent binary comparison planes with basis pairs (a,d) and (b,c). Within each pair the comparison is positive. Cross-plane comparisons and self-comparisons are silent. The expression starts at

    z = d + b + c.

Use a fixed menu a,b,c of total F18 turns. The view consists of the four original basis comparisons, which separate all meanings. A continuation applies its turns in order. Each turn replaces the current target. This is a specified test of the implication in the question, with no retained-product population or added waiting move.

All three actors compare positively to z, so every choice makes a real change. Exactly one preserves every distinction between future tests.

| First actor | Consequence |
|---|---|
| b | The new state d+c is silent to c. Stopping the test now and applying c once give the same outcome. Before b those tests were distinct. |
| c | The new state d+b is silent to b. The empty test and b have lost their distinction. |
| a | The new state is z+a. Every future outcome is the previous one plus a. This translation is a bijection. |

Exactly the same argument holds from z+a because a is silent to all three actors. If a further act is required at every stage, preservation therefore forces **a, a, a, …**. Every permitted choice at either visited state is active, alternatives are genuinely excluded by preservation, and the only preserving choice restores the exact starting meaning every two steps. At both phases the full menu contains distinguishing experiments. The equality of response partitions also holds separately at every finite horizon. Even the individual basis comparisons preserve their own distinctions, since translation either flips or fixes each bit.

This statement concerns the condition on a chosen act. Nothing here derives an obligation to execute the turn. The future tests used to evaluate capacity range over the specified total menu, even when a policy would decline some of them. If tests are restricted to the repeated safe letter itself, even and odd suffixes still give two distinct outcomes forever.

## Full classification for turns

Let M be any fixed menu of actors, Q the resulting final meaning as a function of the future word. It suffices that the view separate meanings reached and that Q have finite range. For any word carrying x to y:

    It preserves Q's distinctions  iff  B(b,x+y)=0 for every b in M.

**Proof.** Necessity follows by [equality of the partitions](Return.lean) on the empty test and each single letter b. Those outcomes agree precisely when b is silent to the starting meaning. Thus its comparison with x and y must be the same. Conversely, if every actor is silent to the difference, every turn commutes with translation by that difference. All suffix outcomes are translated by x+y. ∎

The difference is in the span of the menu. Hence a preserving word displaces the initial meaning only in the radical of the pairing on that span. In particular an **active individual actor** is safe exactly when silent to every actor in the menu. At each safe step the same actors are active and safe. The possible stepwise safe displacements are precisely the span of the initially active actors silent to the whole menu, since each can be used once or omitted. A menu spanning a nondegenerate space permits no genuine preserving step at all. That too supplies no compulsion to progress.

The distinction between a block and each intermediate act is real. Take the same planes, menu {a,d,a+b} and start a+d. Every listed actor is active and each compares positively with some other actor in the menu. No safe first act exists. Yet applying a and then a+b gives net displacement b, silent to the entire menu. The block preserves all distinctions at its end. It fails to preserve them throughout.

## A counterexample using only the expression's own factors

For a positive pair (a,x), put y=a+x. Admit the F19 positive crossing of adjacent factors, with no additional actor. Its full orbit is

    (a,x) → (y,a) → (x,y) → (a,x).

Both positions change on every step. The pair remains positive since the comparison is alternating and bilinear. Two more copies always undo the step. The composite transformation on any target stays exactly the same by the F19 identity. If the view sees the individual factors through both basis comparisons on the plane, the three phases are distinguishable and the suffix partition by length modulo three is identical at every phase. These two views give different F22 states and both refute the proposed necessity.

Take m independent orthogonal copies in one ordered word, admitting **every** positive adjacent crossing. The only positive adjacencies are the internal pairs. A move increments exactly one phase modulo three. Every state has m enabled, genuine changes. Two words give equal full displays iff their counts at each position agree modulo three, independent of the starting phases. All 3^m states remain reachable, each move has an available deterministic undo, and even a walk traversing every directed edge repeatedly cannot escape. Such a walk exists by concatenating paths to each edge and back. This covers branching and choice at each particular state. F19 still requires an admitted rewrite. The example supplies the menu explicitly as F12 requires.

## Replay and limitations

Run `sh check.sh` here with B from [REPLAY](../REPLAY.md) and the pinned language Git object available. Local exit 0. Lean 4.36.0 imports the archived Futures.Bil from b8e969c9557e1bc8e88e1162436ba6d407d86ddd. Turn.criterion and Turn.active use propext, Classical.choice and Quot.sound, with no proof holes or added axioms. The F19 argument is a written proof.

Python 3.12.14 [enumeration](enumeration.py) computed synchronized pair orbits of two total letters on three states with all three-valued views and start 0. It checked 48,843 reachable comparisons (26,343 preserving), including the safe menu and returns. For all 32,767 nonempty turn menus on two planes it compared the criterion against the equality of suffix partitions for all 8,388,352 ordered pairs, including unreachable ones. Equality held for 554,752 pairs, of which 30,480 were distinct. For unrelated starting states the implication in just one direction can hold without equality. The cyclic theorem requires a shift of the same response.

The native evaluator, built with the consolidated stand-in as in the earlier replay, checks actual turns. [Unique](Unique.obl) uses three suffixes and also computes the menu comparisons. The b and c losses have row witnesses (0,2) and (0,1). [Crossing](Crossing.obl) checks the three phases on the first factor, which identifies the ordered pair on this orbit. Each single anchor alone can lose a distinction, witnessed by rows (0,1) and (1,2). Both anchors together preserve the partition. All 19 judgments passed, and each failed when individually reversed. The native finite tests alone do not quantify over all continuations.
