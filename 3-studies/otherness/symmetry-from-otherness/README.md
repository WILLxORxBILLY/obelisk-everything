# Does otherness require a choice?

[Lean proofs](Symmetry.lean) · [Graph](index.html) · [Vector](ring.svg) · [8100 px](ring.png) · [Checks](check.log)

## The Neither-or-Both Theorem

Take just two unlike objects. Interchanging them preserves the entire inequality table. An invariant yes/no predicate on the two directed possibilities must have the same value on each (Fork.two_ends). The empty set and the full set both work. The unordered edge itself is unique, but its existence says nothing about how many times anything happens. Even a single occurrence involving both symmetrically need not break symmetry.

A unique *directed* occurrence would break the exchange symmetry. That is a conditional necessity. A set of possibilities gives no occurrence count, no probabilities and no simultaneous update law. In particular one cannot infer a simultaneous action by composing the two in arbitrary order.

## The Comparison Theorem

Use the existing [comparison algebra](Boundary.lean) and [encounter rule](Limits.lean). The comparison B is symmetric with zero diagonal. Rows separate points and add by XOR. The update has two different register roles.

    Tq(P,H) = (P+q, H+B(P,q)q)
    C = P+H
    B(P′,H′) = B(P,H) XOR B(q,C)

Expand the two arguments. The cross term B(q,q) vanishes and the coefficient B(P,q) squares to itself. This proves the last identity (Fork.comparison). Since B(q,C) uses only the unordered pair, the next comparison is independent of which register holds which value, even though the update itself distinguishes their roles.

## The Current Pair Theorem

Allow only q=P or q=H at the moment of interaction. Both give B(q,C)=B(P,H). Consequently every nonempty path ends with comparison zero (apply Fork.current to its last edge). No first choice is necessary to deduce that common consequence. Neither the occurrence nor this restriction follows from bare inequality.

For B(P,H)=1, writing 0 for the zero row, the two successors are (0,H) and (C,0). They are distinct (Fork.endpoints_differ). Zero comparison need not mean equal participants. Keeping both role assignments gives the set {(0,H),(0,P),(C,0)}. This set respects exchanging the two initial names.

There is another intrinsic option in the algebra. Allow the derived charge C from [the previous result](../next-from-otherness/README.md), and the participants exchange places, preserving their comparison. Thus merely excluding a third participant does not force the current-value restriction. C is a derived value.

## The Antipode Theorem

Now fix the two initial interaction names a,b with B(a,b)=1. This is a graph of mathematical alternatives. Physical traversal would require continued access to the original names after the current values change. The graph has no selected route. For every starting state (x,y) and every finite word w, exchanging the two generators throughout w while holding the state fixed gives the same destination exactly when both counts are even.

The only such destinations are

    (x,y)                  unchanged
    (x,y+a+b)              the antipode

The two shortest routes to the changed destination are abab and baba. Already ab and ba disagree for every state. Keeping *all* length-four paths gives four endpoints including the start. The antipode is uniquely characterized by symmetry and change, not forced to occur.

**Proof.** Let i,j be the parities of a,b. Let k count modulo two the pairs of positions in which b precedes a. The remaining cross pairs have parity ij XOR k. Appending a toggles i and adds j to k. Appending b toggles j. Induction gives

    x′ = x + i a + j b
    y′ = y + (i B(x,a) XOR k)a + (j B(x,b) XOR k XOR ij)b.

This is Fork.rows tested against every row, with separation giving equality. Comparing x′ after exchanging generators forces i=j. If both are one, the y′ values differ by a+b. If both vanish, k alone distinguishes the two endpoints. Fork.direction_free, opposite, realization and shortest formalize the argument. Lean stores the last operation at the head of the list.

The three bits give at most eight states. The pair a,b is independent by testing against a and b, so the first register distinguishes i,j and the second distinguishes k. The words empty, a, b, ab, ba, aba, bab, abab realize all eight. Each generator undoes itself and the two neighbors differ. This gives an eight-cycle. The viewer places shortest distance vertically and uses the number of changed second-register coefficients for depth. These are graph coordinates.

## The Diagonal Theorem

Specialize to the participants themselves. For starting registers (a,b) both shortest routes yield (a,a). For (b,a) both yield (b,b) (Fork.diagonal). Removing the preferred role leaves both diagonal outcomes. Agreement survives while the identity of the repeated value remains undetermined. Exchanging the operation names at fixed registers and exchanging the entire input are different tests.

## Replay

Run ./check.sh with Lean 4.36.0 and Python 3. Boundary, Next and Limits are unchanged copies from ../next-from-otherness. No new axioms or proof holes. The finite Python check covers all 96 initial configurations and 49,056 words with starts counted, through length eight. The general word result in Lean has no length cutoff. The optional viewer check uses Node and Playwright with PW_PATH and CHROMIUM if needed. Run ART=1 node viewer.cjs to regenerate the figures.
