# Can the exchange compel preservation?

[Interactive five-state cycle](pentagon.html) · [Lean](Probe.lean) · [Kernel log](check.log) · [Exact search](certify.py) · [Results](certify.log) · [Native replay](verify.log)

**No in the supplied eight-participant system.** There is an actual counterexample using only positive exchanges. A conditional precedence law does follow from the comparison. Its targets at A are 3 and 5. The previous pair 2 and 7 solved a different problem.

## Assumptions and a correction

Use the [previous preparation](../origin/RESULT.md) with the binary alternating pairing B whose rows are 102,121,193,130,34,211,167,108. The eight positions start here at A = (1,2,4,10,16,32,68,128). A positive directed i→j adds the actor mask to the recipient by XOR. A failed attempt leaves everything unchanged. We grant the whole preparation, exchange rule and eligibility test. No initial priority, required list, conservation of a historical mark, order, global clock or fairness rule is built into the test of compulsion. A legal finite run can always be prolonged by reversing a positive move. The cycle below also avoids immediate reversals.

The previous study compared histories with different incoming moves. Calling 1→6 an eraser needs that qualification. A fixed attempted write is its own inverse because the contact of the two participants survives and the second XOR cancels the first. Thus each fixed word of attempted writes permutes frames. No two distinct inputs can merge under the very same word. The collision was between A followed by 1→6 and X followed by 2→6, or a fresh launch at E. E has position 6 equal to 70, and X has 66. The other positions agree with A. The same distinction matters when a decoder is allowed arbitrary future attempts. See attemptTwice, injectiveWord, noCommonWord.

## A counterexample with no terminal state

Write r for 1→6, u for 6→2, v for 6→7, c for 1→2. At A both r and u are positive. The contact 1–2 is silent, so they leave each other's permission intact. All six permutations of the three attempts r,u,v reduce to two actual exchanges. In all six, **v never fires**.

| Actual writes | Mask at 6 | Mask at 2 | 0–2 | 6–2 |
|---|---:|---:|---|---|
| u then r | 70 | 64 | positive | silent |
| r then u | 70 | 66 | silent | positive |

Taking u early actually causes r to close 6–2. Taking r immediately retains 6–2. Saving a past distinction and keeping all present contacts open can conflict.

The exchange c is initially silent. It is opened by u and is positive at both endpoints. It is the unique single write taking either endpoint to the other. In the first order it removes the old value's effect. In the second it restores it. With initial masks x,y,z at 1,6,2 the two answers at 2 are z XOR y and z XOR y XOR x. The available c adds x. Hence both of these are closed legal executions through five distinct binary frames.

    A → r → u → c → r → u → A
    A → u → r → c → u → r → A

They are opposite traversals of one cycle, with the same multiplicities. They can repeat indefinitely. The [previous newly opened contact loop](../origin/RESULT.md) also reaches A and immediately takes r without u or v. In that loop every successor contact has just opened, including at the seam. The five-step example itself only requires positive contacts.

**Signed control.** In the earlier left-multiplication lift, the first traversal adds phase 2 (a minus sign) at position 2. The reverse traversal adds 0. The single-loop binary collision therefore fails as a signed collision. Two repetitions of either direction restore all eight signed words exactly. The [single](phase-receipt.json) and [double](double-receipt.json) replays check all four two-loop combinations. No claim about all possible lifts is used.

**Recovery.** Apply Obelisk.recovery_iff_constant_on_fibres to the two orientations. Their initial record is identical even with the same menu of commands. The direction differs. The returned frame and every common prescribed future trace are also identical, using two circuits for the signed test. An extra observation m suffices exactly when m separates the two directions. One bit attains the lower bound. At the two-write cut the single current contact 0–2 already supplies this bit, with positive meaning u first. Keeping it until the return would require some displaced state. At the return no test on the unchanged common state can recover it. One bit of inference cost does not force any physical exchange. See orderCost, orderWitness, lostAtReturn, attainAtReturn and equalRecordCost.

## Why the previous optimum included 7

This is a different quantifier. Fix E, supply the source 6, and choose a fixed subset S of the seven other positions. Try 6→k for k in S before each of the 34 possible arrivals at E, or before the fresh baseline. With the source unchanged these attempts commute. Require each prescribed incoming move to remain legal after this preparation. The target in the earlier experiment was whether the pre-input was A.

For an E-edge i–j disjoint from 6, let l and t be E's two contacts 6–i and 6–j. Before i→j those contacts were l and t XOR l. Attempting the writes from 6 flips i–j exactly if both prior contacts were positive and exactly one of i,j belongs to S. Checking both possible incoming directions gives the exact requirement

    if l ≠ t, then i belongs to S iff j belongs to S.

Incident arrivals at 6 are preserved automatically. This is keepDirected and keepPair. Connect those pairs i,j satisfying the condition's antecedent and positive in E. The edges are 03,05,13,15,27,34,45. The two components are {2,7} and {0,1,3,4,5}. Thus exactly four masks work, the unions of these two components. The [128-subset enumeration](study_case.py) reproduces this. Replacing the common arrival frame E with A gives one connected component. Only taking none or all works there.

This derives 7 conditionally. Taking 2 alone blocks the prescribed 2→7 in a different preparation. Taking 7 alongside 2 cancels that obstruction. The pair is the smallest nonempty fixed subset for E. Against Obelisk.recovery_iff_constant_on_fibres the empty mask merges all 35 cases. The pair attains separation by mask 64 at position 2 exactly for A. The [previous exhaustive search](../origin/preservation.json) covers arbitrary fixed lists through length two. The full subset preserves all internal comparisons by the alternating-form identity. It retains distinctions in the absolute masks, while every future common exchange has identical comparison outcomes. See the separate charge and comparison counts in [the replay](certify.log).

Among all six interleavings of u, v and the designated arrival, both orders with the arrival first keep every arrival legal, and give identical output across the 35 cases. Both orders with it in the middle can block 2→7. Only putting it last meets both the all-arrivals legality test and the old discrimination target. Dropping the latter immediately restores the rival.

A simultaneous old-input XOR rule is an additional assumption. It produces the early answer on A. At X the active 2→6 and 6→2 both produce 70, duplicating charges and halving the span size. The original sequential operations preserve independence. Of all 128 outgoing subsets, eight avoid a rank drop on every case and only the empty subset also leaves every arrival pair positive at the simultaneous output. [Table](simultaneous.json) · [Code](snapshot.py).

## What actually forces precedence

For a positive a→b and third position k, set x = B(a,k), y = B(b,k). The new b–k bit is y XOR x. Thus exactly the common neighbors lose their old contact with b. If b→k and a→b must both fire once with no other relevant intervening actions and x = y = 1, b→k must go first. This is an implication from **joint occurrence**. Legality alone does not require either event to happen.

At A the common neighbors of 1 and 6 are **3 and 5**, the two participants in the original competition. Only two of the six orders of 6→3, 6→5, 1→6 are legal. They differ by swapping the first two, which commute. Both give (1,2,4,78,16,100,70,128).

There is an exact local result for arbitrary size. Allow one attempted b→k per third position, only before a→b. Let t indicate the attempt. The final b–k bit is

    y XOR x XOR (t AND y).

Keeping every initially positive b–k requires and suffices to take t = x whenever y is positive. Thus the effective outgoing moves are uniquely the common neighbors. This follows directly from retain. The resulting b-row is the union of the two old rows on third positions, and the a-row is x AND NOT y. See unionRow and residual. Silent attempts are unconstrained. The protected set excludes the reciprocal write to a. **Demanding retention is a supplied condition.** It lets contacts of a disappear.

[All 35 cases](triangles.json) with this rule yield 32 distinct labelled frames and 32 comparison graphs. The fresh case and three arrivals coincide. By Obelisk.recovery_iff_constant_on_fibres no single comparison identifies the A case. Every individual comparison has a rival with the same value. Two suffice by testing 0–2 positive and 1–3 silent. The finite enumeration checks all 28 singles and the native decoder verifies the pair. See noRaw and twoRaw for the kernel implications. With freely renamed positions, the 6→1 arrival is isomorphic to the 1→6 result, so that decoder depends on retained identities.

## Why universal priority cannot supply the missing instruction

Give each threatened outgoing contact priority over the incoming write that would silence it. In a positive triangle a,b,c the three demands require b→c before a→b, c→a before b→c, and a→b before c→a. No strict order satisfies all three. See cyclePriority.

If instead every write that closes any present contact is locally vetoed, only edges without a common neighbor can fire. Such a step cannot reduce the graph. It adds at least one positive edge if the actor has another neighbor and otherwise leaves the graph unchanged. The number of steps changing a finite comparison graph is bounded by its original number of missing edges. This bound alone would allow silent graph evolution of the charges. At A the stronger check stalls and noneNext proves that **each of the six possible first moves leaves zero permitted successors**. [All six paths](stall.json). This is a no-go for this universal veto, not for arbitrary dynamics.

The next question is whether the original marked competition at 3–5 can distinguish *whose* contacts get priority inside the overlapping triangles, and do so without supplying the incoming direction or a preservation objective. The [six directed candidates](marked.log) with precisely those common neighbors are the two directions on 1–0, 1–4 and 1–6. Swapping 0 and 6 preserves the comparison graph of A and fixes 3 and 5, so an anonymous deterministic choice of 1→6 already has a symmetry obstruction. A candidate collective rule must handle both equivalent targets.

## Checks

Read-only canon and closed searches are in [canon.log](canon.log). The simultaneous field-sign obstruction concerns a separate cocycle. No sign selection was imported. The [replayed controls](replay.log) include order, reentry, supply and origin checks via [baseline.sh](baseline.sh) and compare.py. An initial copied supply check lacked Interference.lean. Copying the frozen input fixed that run. One unordered Python set printed in the opposite order. All compared witness values agree.

Run python3 -B marked.py, python3 -B certify.py, bash check.sh, then python3 -B verify.py. The 27 kernel theorems and 12 checked native receipts cover different statements. The searches over masks, graph isomorphisms, 35-case tables and signed lifts are computational. The local Boolean laws, explicit cycle, six attempted orders, triangle triple, universal-priority obstruction, stall and recovery arguments have Lean proofs. The native gate replays use the checked binary and pin the returned digest for a second execution. Run python3 -B diagram.py and bash test-local.sh for the [interactive view](pentagon.html).
