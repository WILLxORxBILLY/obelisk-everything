# Where the route goes

[Previous supplied bit](../substrate-29078/Read.md#L28) · [32 words](../substrate-29078/Words.md) · [session reader](../substrate-29078/Reader.html) · [first mark](../first-orbit-3e80/Orbit.lean) · [formal checks](Probe.lean)

The relevant session passages are 01a266e7.1.35189 and 01a29078.1.9584, 11697, 12259 in the [source ledger](../substrate-29078/ledger.tsv). The earlier calculation selected the expanded history with an input r. Here both the first actor and the argument come from one positive ordered pair. B remains available. No time index enters the expressions.

## Two readings of the same interaction

Write Tₚx for turn(p,x). On an alternating binary plane let compare(A,B)=1 and C=T_B A. At each step advance the ordinary endpoint with turn. On a second use of the starting profile fold

    other(turn(p,y),produce(p,y))

over exactly the same actors. On silence, turn returns y and produce returns zero. On positive comparison both return the same sum. Hence the fold returns the original profile until the first positive comparison, after which zero absorbs every remaining step. This is [allSilent](Probe.lean#L13). The fold uses a separate live value. Its starting value is the argument itself.

For any p use actors p, TₚC, p. The middle actor is exactly the result of the first interaction on C. Conjugation gives Tₚ T_(TₚC) Tₚ = T_C since Tₚ preserves comparison and squares to identity. Thus even the entire transformation on arbitrary arguments agrees. On C the first step is already decisive. Silence leaves C, making all subsequent comparisons silent. A positive comparison kills the fold immediately. The last two steps serve to return the ordinary profile to C.

![Two rounds of the same rule](Return.svg)

[Return.obl](Return.obl) feeds the returned endpoint E and the fold Y to w=T_Y B, n=T_w E, p′=T_B n. Each next round uses the preceding E as its argument. The two rows are successive executions. The code is unrolled four times. No branch, route field or test of round number chooses an actor.

## Elimination

On the reachable pair p in {B,C}, Y is C exactly when p=C. Thus w is A or B respectively for p=C or B, n is B or A, and p′ is B or C. Equivalently p′=T_A p. The physical distinction needed at the round boundary is one of two possible actors. The same bit is already present in compare(p,C) during the first interaction. It can be regenerated every round. There is no independent increase in information. If p is allowed to bypass the endpoint, a single turn suffices. If only E and fixed A,B survive, both rows are identical and determinism prevents alternation. Any deterministic two-output continuation needs at least two distinguishable boundary cases. One comparison suffices here.

[Cut.obl](Cut.obl) sends zero to the continuation and repeats C,C,C. [Core](EqualCore.out.json) finds a collision on rows 0 and 1 and minimum one extra probe among the supplied residual comparison and a constant. [Lean](Lean.log) checks the identities for every positive plane frame. Neither check makes the continuation unique. For instance, replacing the last turn by T_A n sends B to C and A to A, so starting on the silent row stays there. With C alone, T_C fixes C and exchanges A,B, ruling out an equivariant choice of either from C alone.

## Comparison with the original two words

[Histories.obl](Histories.obl) evaluates C versus B,A,B on every plane argument. [Core](Core.out.json) finds the ambiguity only at the common endpoint C, rows 3 and 7. Its extra probe resolves both the next actor and the tested output coordinate. It does not decode the word everywhere.

For x=uA+vB, the direct fold survives when u=v. The expanded fold survives only when u=v=0, where x itself is zero. Their difference is uv C. Over XOR and constants one product is sufficient and necessary since an affine bit has even parity on the four inputs. In a larger alternating space the difference is uv x with u=compare(B,x), v=compare(A,x). Indeed the two silence conditions still hold. Applying other(turn(A,g),turn(B,g)) to this difference g removes the component orthogonal to both and returns uv C.

[Full](Full.obl) compares both folds and uses their difference g to make w=T_g B, then braids w with C and advances x by T_w T_C. [Short](Short.obl) removes the expanded fold with identical results on the plane. [Erase](Erase.obl) and [Long](Long.obl) lose the frame swap. Across all 24 ordered frame and argument combinations the nonzero labelled period is six versus three, the phase up to renaming has period three in both, and zero stays fixed. Each traversal of the three phases swaps the two arms once in Full. Relabelling the arms separately at each phase cannot remove this swap because each phase label enters twice around the circuit. This experiment computes both candidates. Return instead executes one word per round.

Reproduce in this folder with `python3 -B equal.py` and, in the existing Lean environment, `source ../witness-29078/env.sh && lean -j1 -DwarningAsError=true Probe.lean`. [Output](run.log) · [generator](equal.py) · [plane controls](run.py).
