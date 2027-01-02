# When the evidence belongs to the event

## The exact physical condition

A source can be defined by its effect on later work. It can also refer to a particular object that caused that effect. The two questions come apart even if the *entire* effect is known.

Let x range over actual occurrences or histories. Let y range over the histories from which a reader can receive an answer. Let $E(x,y)$ state which bindings the apparatus admits. A history may include challenges, internal memory, future observations and a final test. Let f be the complete available reading, t the required fact about x. Assume for this test that an honest run $(x,x)$ is always among the possibilities.

**Binding theorem.** An exact answer exists on E precisely when

1. On honest runs t is determined by f.
2. Every admitted reassignment $E(x,y)$ preserves t.

For necessity evaluate the proposed decoder at $(x,y)$ and $(y,y)$. For sufficiency apply the honest decoder to y. Without diagonal legality use the general fibre condition comparing all admissible pairs with the same f. The [Lean proof](lean/Binding.lean) also gives the exact minimum supplement when the reassignment class itself is readable and a separate observation of x is available. It takes as many symbols as the largest number of different targets in one such class. One can enumerate the target values afresh inside each class. With a common shadow for all actual histories, no information about a varying target can be obtained from the shadow.

The second condition does not require identifying every particle or retaining a name. Rebinding among equally effective occurrences can be harmless for a balance. It cannot be harmless for a request to identify the actual donor. There is no deeper certificate in a reader that may itself be redirected. Take two indistinguishable preparations. Route every test, including the test of the previous receipt, through the same preparation in both worlds. Change the preparation used for the separate physical act. The entire interactive transcript is equal by induction, including adaptively selected challenges. This argument applies **if the split is possible**. It does not claim that a split must exist in every apparatus.

There is an exact finite witness without hypothesizing new physics. At [the stationary stock](../attach52/Twins.md), use the four genuine histories in [the replay](../attach52/twins.json). Behind the same ordered numerical calls, 15 versus 29 at cut 12 and 3 versus 17 at cut 15 change the required history. Even a perfect program computing the gate identity on an independently selected one of these four orders cannot prove that order was used by the other process. On the first renewal the [0 versus 13 exchange](../contact51/Contact.md) can instead leave the entire named gate order unchanged and change the physical donor. These address two different demands. One concerns the update sign and the other concerns ancestry.

## A way out of the regress

There is a sufficient condition **weaker than an exactly-once message**. Require that the event change what can be done with the same operative state. The state must thereafter be the one controlling actual use. Read the distinction there. Here is an exact operational test of how much evidence that state necessarily contains.

Take a closed continuation state s after a real prefix h. Include all degrees of freedom on which future possibilities depend. Let $R(s)$ be the attainable successfully completed continuations. Assign an additive cost $a(h)$ to actual past work, and $b(w)$ to suffix w, in a right-cancellative semigroup. No probabilities, clocks or geometry enter. Suppose

* some completion remains possible at every cut in scope,
* every completed run accounts for the same total $a(h)+b(w)=c$.

Then **the actual continuation state necessarily determines $a(h)$**. Indeed, any common successful suffix w gives
$$
                 a(h)+b(w)=c=a(h')+b(w).
$$
Cancel on the right. More sharply, if totals may vary, the two past costs agree exactly when the two totals on a common suffix agree. With no completion the test is vacuous. A dead sink can hide any number of costs. With two possible totals the same continuation can follow two different debts. If the supposed state omits a scheduler remembering the past, the available suffixes need not agree. See [Service.lean](lean/Service.lean).

This is a statement about **possible** completion and sound accounting. Eventual performance is unnecessary. One need not ask a receiver to announce its consumption. In a closed finite service with N named jobs, take a vector of their multiplicities. If a fulfilled order uses the actual jobs once each and every admitted prefix can still finish, the physical continuation state separates every different spent subset. No completed message is needed at intermediate cuts. Equivalently, when a spent job can never be used again in the epoch and each unused job remains possible on some continuation, the spent set is exactly the complement of that possibility set. It may be expensive or impossible for a particular exterior reader to interrogate all those possibilities. They need not be tried.

For the six-state question take the net number of x births minus u commits modulo six. Even allowing repetitions, if every accepted completion closes this account and at least one is possible from every attained state, that residue is determined. The stronger actual job requirement implies this since there are three x and three u. A numerical root equality does not impose the actual job requirement. The [stationary law](Stationary.md) shows why.

## The smallest native mechanism

Let a be an actor and x its present recipient. On a positive comparison the F18 turn is $x\mapsto x+a$. The actor's own reading satisfies $B(a,T_a x)=B(a,x)$. A second unguarded hit undoes the first. With a stable bank of probes, no Boolean combination of their readings and the actor's hit bit can let a prepared hit disable its own repetition unless some probe b has $B(b,a)=1$. Such a probe suffices. Admit a hit only on its prepared side of the b comparison. The very turn changes that comparison by one, so a second offer is refused. The condition is both necessary and sufficient under this present-recipient model, by [probeIff](lean/Binding.lean).

Take the original actor of grade 1 and the target of grade 2. Use a fixed comparison against grade 2. At recipient 2 the actor hits and the probe is zero. The result is grade 3, where the actor still hits but the probe is one. Only that one changed recipient is needed for the evidence. A separate unchanged reference for the comparison or access to its specified row is an explicit resource. Reading an unchanged copy of the **recipient** in place of its current state defeats the rule. The [native control](Latch.obl) checks the distinction.

For a settled forward interface, refusal by holding at the successor makes the total map noninjective. The actual hit is reversible. The union of success and silent refusal needs an exterior distinction to be reversible. At this two-point collision one bit is necessary and sufficient for one call. For repeated identically commanded closed reversible polling see [Report 52](../attach52/lean/Scope.md). A deliberate reverse and a fresh epoch change the contract.

Thus an effective F18 encounter can itself be a consumption, to the extent that consumption means removing an actual opportunity. There is no separate recording action to misdeliver in this implementation. If the target event is the use of a signed product by a different physical multiplier, this conclusion does not transfer until that use and the change of opportunity are inseparable under the allowed interventions.
