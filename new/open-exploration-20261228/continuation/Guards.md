# What would actually suffice to compel continuation?

[Shared-word theorem](End.md) · [Lean](Now.lean) · [Finite checks](Guards.py)

## A next step, even once

Two questions can have different answers. In the [four-row example](End.md) the row c has a further change available, but can never keep changing forever.

Write A(x)=1 if at least one change is possible. In the shared-word model, **no nontrivial system has a word whose final display is A everywhere**. In fact, suppose only that a zero answer guarantees a terminal starting state. Ask the question at the reporter c itself. Self-silence gives zero. Thus c is terminal, so it absorbs every prefix and always displays zero by the [terminal lemma](End.md). The proposed guarantee now makes every state terminal, forcing a single row. This works even if a proposed extension may alter the original liveness answers. For a nonconstant A the terminal zero rules out reversing the output convention too.

The question can still be computed from a full table. With a terminal row present, A is the OR of the actual suffix readings since only the terminal row has all zeros. Without a terminal row A is constantly one. Any computation of A remains compatible with a last actual event at the point of evaluation unless one restricts complete histories. The [original prefix argument](../occurrence/README.md) needs no idle transition. One can declare just the common finite past actual, or extend it by a possible event. In both cases the same next event is possible at the cut.

## Arbitrary restrictions, including local availability

Now forget the monoid. Let R be **any** relation of possible genuine changes. Include any relevant history and memory in the state. Let K be its live states, those admitting an infinite path. Then K is the largest set where every member has some successor in the set. The tail of a path proves the successor property. Repeatedly choosing a successor proves the converse. [Now.lean](Now.lean) checks both arguments.

From a given live x, **every maximal path is infinite iff every allowed step from a reachable live state stays live**. For sufficiency, induction keeps all prefixes live, so they can always be extended. For necessity, if no finite maximal path exists, every reachable state has a successor. The reachable set therefore lies in K. This result holds on infinite graphs too, using choice. Under maximality alone an immediate next change at x is already mandatory, even if it will be the last one.

There is an exact answer if the question is which steps to prohibit. Keep *every original live state* as a required starting point and allow a subrelation of R. All maximal paths from all these starts are infinite exactly when

1. no retained step leaves K from inside K, and
2. each state in K retains at least one changing step.

If a retained step led outside K, it would admit a finite maximal completion, since restricting options cannot give a dead state an infinite path. If no step remained at a live start, the empty path there would be maximal. The converse follows by induction. Hence **deleting just the exits from K is the unique least restrictive solution**. This solution is calculable from the original distinction. It is an additional restriction on histories. Neither its enforcement nor the requirement of maximality follows from the calculation.

In particular, if the only moves already permitted are reversible changes with their inverses always available, every changing step has a changing step back. Maximal paths after a change must then continue indefinitely. This applies to a fixed menu of [F18 turns](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). It does not force the first move, require maximality, or prevent endless undoing. In the full shared-word model with a dead row, the [absorbing word](End.md) violates condition 1 from every live state.

## Can a fixed list of permitted words do the same work?

For the original live set K form

    H = { a in S | for every x in K, xa belongs to K }.

It is a submonoid. A fixed menu M of word steps works under maximality from every original live start **iff** M lies in H and for each live x some a in M has xa ≠ x. This follows from the two conditions above. In particular if H fails the second test, no fixed menu works. For finite S when the test passes, even cycling through all of H gives at least one change per pass, if unchanged outputs are skipped. If a whole pass left x alone, every member would fix x. Such a schedule would itself have to be supplied.

Take the signed matrix units in the [self-test example](Monitor.md) using just the two-by-two block, plus identity and zero. The ten rows are distinct by the same transposed-probe test. Every nonzero state admits endless change. But any signed unit is sent to zero by some nonzero left factor with mismatched index. Thus H consists solely of the identity. The state-dependent restriction succeeds and every fixed menu fails. [Guards.py](Guards.py) checks all 1,024 menus by computing reachable finite ends independently.

## What if only positive comparisons can occur?

As a separate test restrict changes x → xa to those with λ(xa)=1. This is a guard on word multiplication, distinct from applying the reversible turn by a. The shared absorbing word can no longer be used to prove termination.

Take the four-element group G of pairs of bits under XOR, with extra elements c and z. Set gc=cg=c, c²=z and make z absorbing. Display one on c and the three nonidentity group elements, zero otherwise. The product is commutative and all squares are silent. On group probes each group row has a unique zero, c has none, and z has all zeros. Thus all six rows are distinct.

After a positive move from the identity to a nonidentity group element, alternate two nonidentity elements forever, or append c. The latter is also positive and a genuine change. At c every permitted positive product fixes c. Thus **the very act that truthfully answers yes about the starting capacity can be the last permitted change**. Indeed λ(xc) gives exactly the live bit for this restricted relation. Only group states are live. Both outcomes are maximal even though no silent comparison is allowed. The reporter equation describes the table, including the comparisons excluded as actions.
