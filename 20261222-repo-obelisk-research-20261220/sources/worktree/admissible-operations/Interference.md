# Interference and continuation

The native exchange x→y replaces y by x+y when B(x,y)=1. Two responses x→y and x→z keep each other enabled and commute on charges. In contrast x→z and y→z disable each other if B(x,y)=1. This inhibition is reciprocal. Either can win.

## Let openings wait

As an added rule, put every fresh directed handoff in a pending set. A fired contact is consumed. A pending contact disappears if its comparison closes. Any pending contact may act. This gives interference a chance to suppress rivals, and allows old openings to compete with new ones. There is no viability query in the transition. The pending set is extra state.

From the [eight-position seed](Continuation.lean), fire 0→1, 1→2, 2→3, 3→6. Now the whole set is 2→4, 3→4, 6→4. Firing 3→4 kills both others and opens nothing. Firing 6→4 kills 3→4 and opens 4→0 and 4→7. Both choices are legal. Terminal means no pending handoffs, even though ordinary positive contacts remain.

Follow the previously identified [24-action word](Branch.md). After one lap, the comparison graph returns and six contacts are pending. The next lap returns the entire graph and pending set. The 24 chosen handoffs are precisely the live fresh successors in the original forward model. All 16 other fresh successors go silent before firing, after 5, 2, 14 and 6 further exchanges repeated four times. Every pending instance fires or closes within 14 steps. This excludes starvation of continuously enabled instances. It does not impose strong fairness on recurring labels. The live classifications describe the original forward model, not all possible delayed executions. The periodic certificate is for comparisons and pending contacts, not equality of the charge vectors after one lap.

## Fire whole rounds

Take a snapshot, execute every pending action once and recognize openings by comparing the endpoints of the round. In this example all permutations within each round are legal and give the same graph. The rounds are

1. 0→1
2. 1→2
3. 2→3 and 2→4
4. 3→6, 4→6 and 4→7

There are then no fresh contacts. Recording transient openings changes the answer. In the last round, after 3→6, the order of the two actions by 4 determines whether 6→7 or 7→6 is pending alongside 6→2. The final charges are identical.

## Four positions suffice to expose the missing history

Start with the triangle 0,2,3 and the single extra edge 0–1. Fire 0→1. The result is complete and both 1→2 and 1→3 are fresh. Whichever goes first closes 2–3. The second reopens it. Both orders give the identical charge tuple (a,a+b,c+a+b,d+a+b) from initial (a,b,c,d). The sole pending direction runs from the last changed position to the other. The two required directions are disjoint, even for a set-valued rule required to make nonempty progress using only pending contacts.

Directly by Obelisk.recovery_iff_constant_on_fibres, recovery on these two histories with an added observation r is equivalent to r distinguishing the two orders. A constant fails and the last-target bit suffices. This is a minimum for this pair only. The same criterion is checked for the eight-position example. An undirected event rule would pose a different question.

[Lean certificate](Interference.lean) runs with bash verify-interference.sh. Finite checks use native_decide. [Exploration](interference.py) supplies the asynchronous search.
