# What can a restored reading tell us?

A word can change a state without changing its displayed bit. Conversely two states moved by exactly the same words can give different answers during a reversible experiment. This section studies what can be **read and undone**. It requires no executable sums.

Let S be a finite monoid of distinct future rows with binary view v. Fix a known source y. A target x is supplied in an unknown state, and the question is membership in I = yS. Allow reading the current view, running a word, and repeating as needed. Require the final state to be exactly x in the sense of all future answers. No other observation is allowed. A test may be designed using the action table. Its execution only uses actual words and observed bits.

## Globally reversible words

Let U be the units of S. Record the answers

    ρ(x) = (v(xu) for u in U).

**Exact criterion.** With globally reversible words, reachability from y is decidable if and only if no two rows on opposite sides of I have the same ρ. Even arbitrary adaptive protocols cannot improve this. Every cumulative word is a unit, so identical records keep the entire transcript identical. Conversely one can read every coordinate, appending the inverse after each. The record obtained is sufficient for an arbitrary decoder, even a nonlinear one.

For all sources together the criterion is that ρ(x)=ρ(z) implies xS=zS. Indeed apply the criterion with sources x and z to get mutual reachability. Conversely every right ideal contains whole mutual-reachability classes. The same condition suffices if both source and target must be identified just far enough to answer reachability.

For reciprocal histories use the binary span of the rows with pairing B(a,b)=v(ab) extended bilinearly. In these coordinates the obstruction is exactly

    {x+z : x in I, z outside I} ∩ span(U)^⊥ ≠ ∅.

The sum in this formula compares possible cases on paper. No command for it is required. A particular set of unit readings suffices precisely when each such difference pairs positively with at least one selected unit. Thus the minimum fixed number of readings is the minimum size of a cover of the cross-boundary differences by actual units.

### Nine rows where the display settles more than the movement pattern

Take the four-element group G of two-bit strings under XOR. Use two copies G and eG, with e²=e and e commuting with G, and adjoin an absorbing zero. Choose a nonidentity a in G. Put

    v(g) = [g=a],       v(eg) = [g≠1],       v(0) = 0.

Every square is 1, e or 0, so self-comparisons are silent. Commutativity gives reciprocity. The unit records have weights 1, 3 and 0 respectively. Within the first two orbits the exceptional position determines g, so all nine records are distinct. All nonzero states can keep changing under units. The source e stays distinct from zero at every such prefix, and eS is the lower copy together with zero.

Yet 1 and e both display zero, and exactly the same units move them. No test based on their current bit and **all** unit movement bits can decide membership in eS. One can decide it by reading the display under units and undoing each experiment.

Nine is minimal for this separation among finite commutative, self-silent row monoids with observed absorbing zero. Here and below observed zero means its entire future row is zero. Suppose unit readings decide a proper principal ideal I, yet two cases across its boundary have identical current bits and identical unit movement patterns. The unit group has even order, since otherwise every unit would be a square, making 1 and 0 indistinguishable by unit readings, impossible since I contains 0 and excludes 1. The two cases have equal stabilizers, hence equal orbit sizes, and their orbits are disjoint by membership. Both sizes are at least two, or the unit readings would be constant and equal.

If there were just two units, the two different nonconstant binary records would occur already on the units, outside I. Every state of I would have a constant unit record. For any z in I, any unit u and any t, one then has v(zut)=v(ztu)=v(zt) since zt belongs to I. Thus zu=z by equality of rows, a contradiction. So there are at least four units. If one case is a unit, the two orbits have at least four elements each. Otherwise the units are additional to both orbits. Including zero gives at least nine either way.

## Undo conditional on what is known

A stronger permission allows a word whenever the protocol eventually restores every state **still possible on that branch**. A word may act irreversibly elsewhere.

For commutative S the following finite refinement is exact. Start with one block S. Inside each current block C define

    W(C) = {w in S : xwS = xS for every x in C}.

Split C by all answers v(xw) for w in W(C). Iterate to stability. Then I is decidable with exact restoration **if and only if it is a union of final blocks**.

For sufficiency, multiplication by w maps each xS onto itself by commutativity. On a finite set this is a permutation. One common positive power returns every candidate, so the words in W(C) can all be queried and undone in turn. This implements the refinement. For necessity, start any successful protocol on a final block. Until the first differing answer all candidates receive the same cumulative word w. For each x, eventual restoration forces xwS=xS. Thus w belongs to W(C), and on the final block its answer is constant, precluding that first difference.

### Seven rows where conditional undo is stronger

Stack three two-element groups in order 0, 1, 2 and adjoin an absorbing zero. Within a group multiply normally. Between different groups retain the deeper factor. Display one exactly on each group's nonidentity. The product is associative since it takes the product of the factors at the deepest level present. It is commutative and every square has view zero.

All nonzero rows admit indefinite motion. The identity y of the deepest group is protected, and yS consists of that group and zero. Only the top group gives global units. The middle and deepest identities have identical unit records. Nevertheless apply the top nonidentity twice, looking for a flip halfway. This restores all states and detects the top group. If no flip occurred, apply the middle nonidentity twice. This restores all remaining possibilities and detects the middle group. The cases showing neither flip are exactly yS. The analogous test at the deepest level also distinguishes that group from zero, confirming that the seven future rows are distinct.

Seven is minimal for this advantage with a live source in the same commutative setting. If 1 and 0 had the same unit record, every successful restoring protocol would keep them together. While 1 is possible every cumulative word must be a unit to permit restoration to 1. Thus at least two units are needed for a proper I. Likewise, any collision in unit readings across the boundary cannot involve a unit. Take such a collision x outside I and z inside. Liveness gives at least two live states inside I in addition to zero. At size at most six, x is therefore the only nonunit outside I. A cumulative word w first separating x from z must be a nonunit. Since xw must still reach x, it lies outside I. Commutativity also forces w outside I. Hence w=x and x²=x. But z must be restorable from zx, say z=zxq. Then zx=zx²q=z. Neither state changed, contradicting separation.

## General finite monoids

For noncommuting words a finite exact decision is still possible. Use nodes (C,f) recording original candidates C and their current states f(x), starting with the identity map on S. Discard noninjective maps and those with f(x)S≠xS, since restoration is then impossible. A node succeeds in either of two ways.

* Membership is constant on C and a single word restores all candidates simultaneously.
* Some word w splits C into two nonempty sets by v(f(x)w), and both child nodes with current states f(x)w succeed.

The recursion strictly decreases the number of candidates. The proof takes the first differing answer of a successful protocol, or its common terminal word if none differs. Conversely each successful choice gives a protocol. Even a block of constant membership may need a split to finish restoration. This version permits every word and uses the actual multiplication table.

[Independent checks](Observations.py) construct both examples, verify the row and activity assumptions, and compare refinement with the general restoring protocol criterion on every source.
