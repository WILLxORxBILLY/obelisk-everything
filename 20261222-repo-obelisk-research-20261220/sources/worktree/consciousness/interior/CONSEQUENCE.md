# When perspective changes the next encounter

[Prior construction](PERSPECTIVE.md) · [Proofs](Consequence.lean) · [Finite checks](consequence.py) · [Replay](consequence.log)

Use the same two triples. At contact let x be this side's centre and y the opposite centre, with B(x,y)=1. For each remaining member w write i=B(w,x), j=B(w,y). Both sides apply the same procedure in their own order. The perspective tested here is the ability to separate the presented centres, i ≠ j. Finding one's own centre in isolation is a stronger requirement in this example.

## Holding the incoming interaction fixed

The two configurations immediately before and after acquisition have identical centres, identical aggregate on each side (two equal increments cancel), and identical j=1. The internal comparison i changes from 1 to 0. Testing either configuration with the same joint charge x+y gives

    T_{x+y}(w) = w + (i+j)(x+y).

Since B(x,x+y)=1, the charge is nonzero. The turn changes w exactly when the answers differ. It exchanges the answers, so each further repetition retains the capacity to distinguish and reverses the answer order (joint_iff, reflected). Erasing the distinction turns off that response. This comparison controls the joint input and aggregates. The microstates differ, and the formula shows exactly how their difference enters. The joint turn alone cannot initiate separation.

## Acquisition and use under a single fixed law

Apply T_y then T_x every time. The coefficient of the second turn is B(T_y(w),x)=i+j. Thus a distinction present on entry is necessary and sufficient for that additional action (triggering, second_acts). The law itself never tests a predicate called perspective.

| Rule on a wing | Input | First | Second | Third |
| --- | --- | --- | --- | --- |
| T_y | 11 | 01 | 11 | 01 |
| T_y then T_x | 11 | 01 | 10 | 11 |
| Joint turn only | 11 | 11 | 11 | 11 |

The second row follows w, w+y, w+x, w (trajectory). The first two rows agree on the full first output. In the first row the coefficient j stays 1 even when separation is removed. In the second row separation enables the extra turn even on the step that destroys separation. Consequence alone therefore does not imply self-preservation.

The check recomputes centres from unordered tables on the example. At 11 the cross degrees are 3,1,1. At 01 the centre is locally isolated. At 10 each local triangle has returned, but the cross degrees are 1,2,2. The unique degree identifies the centre during contact. A reader restricted to its internal table loses that ability at 10. No permanent names or distinguished side are used. Reversibility here holds on the displayed cycles and for turns with fixed centres. No extension to arbitrary unordered triples is assumed.

## Sharp limits

For reversible maps of the four answers fixing 00 and taking 11 to 01, rows one and two exhaust the options (classify). Directly by Obelisk.recovery_iff_constant_on_fibres the shared first answer 01 merges the two laws despite their different next answers. Recovering the next answer from that observation plus an auxiliary label is possible exactly when at least two labels are available (laws). This measures uncertainty about the rule. A system executing a known rule needs no such label.

Even dropping the fixed zero assumption, three successive separated views after acquisition would repeat a separated view. Injectivity would then force an earlier repetition reaching back to the unseparated start (at_most_two). The second row attains the bound.

More generally, in a finite closed system with one injective update, the states where a property holds forever map into themselves, hence onto themselves by finiteness. No outside state can enter that set (cannot_enter, must_exit). Additional finite memory can delay loss. Permanent acquisition requires relaxing a premise. A switch to the joint rule after acquisition illustrates an externally changed schedule. An internal finite reversible controller remains subject to the same theorem when included in the state.
