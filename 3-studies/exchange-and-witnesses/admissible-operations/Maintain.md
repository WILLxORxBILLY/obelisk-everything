# A boundary that survives changing its surroundings

Charge and otherness alone do not compel a first contact, a schedule or continued activity. Even granting directed exchange, an actor can undo its first contact. The following **constructed rule** needs no degree reports, arithmetic aggregation or new message alphabet. It uses reversible trials, distinguishable local ports, comparisons across trials and a coordinated start. Those are real access and control assumptions.

## Local rule

Use the [one-encounter population](Boundary.md) in a nondegenerate binary alternating space of even dimension at least four. Start with one participant per nonzero charge. Condition on a acting on b with B(a,b)=1. Now c=a+b occurs twice and b is absent. Put P=span(a,b), Q=P perpendicular and m=|Q|. Letters in this proof are hidden from the participants.

For a centre x, retain the ports initially positive to x. Let each such neighbor y act on x in an isolated trial. Record how x now compares with all those original ports z. Let y act again to restore x before the next trial. The response is

    B(x+y,z) = 1 XOR B(y,z).

Thus equal response patterns mean equal neighbor profiles. Complementary patterns mean complementary profiles. A positive trial reading at port z means y was silent to z. The controller needs no private report from y. It must recognize the same port again and detect when comparisons are complete. The proof treats the trials as isolated and reversible. Actual trials can temporarily erase the boundary.

At every completed snapshot apply the following same rule at every centre.

1. Call a pattern repeated if two distinct ports give it. If a repeated pattern has a repeated complement, act on every port whose pattern is unrepeated. Stop for this centre.
2. Otherwise look for a port whose pattern has no complement. Act on it only if every port lacking a complement is that same port and some repeated pattern reads positive there.

Commit all selected contacts together. The tests are equality, negation, existence and absence. They distinguish one from several and require access to the whole local star. If even distinguishing two ports or testing absence counts as counting, this construction does not eliminate that resource.

## Why it works

In every snapshot used here at most m−1 labels are absent. The original positive half of a centre has size 2m. Any nonzero linear form is positive on m or 2m of those labels. Hence the surviving positive ports separate charges. Two patterns agree exactly for identical charges, and are complementary exactly when the two charges sum to x. A gap at y means x+y is missing.

At the seed only c repeats. A gap requires y=x+b and B(x,b)=1. Seeing c requires B(x,c)=1. Together these give x=a+q with q in Q. At q=0 both copies of c are gaps so neither fires. Otherwise the unique gap is c+q, silent to c. The first commit is therefore

    (a+q) acts on (c+q), producing b, for every nonzero q in Q.

Now b has m−1 carriers and c has two. The remaining charges are a and, for each nonzero q, the three singles q, a+q, b+q. Call this state S. In state T the last singles are c+q instead. In both states the two repeated profiles alone span P. Their common silent sector is Q. The profiles still separate all charges by the same half-space argument.

Write h+q for the absent family and k+q for the present family, where {h,k}={b,c}. Only x=a sees complementary repeated patterns. It acts on all k+q, moving them to h+q. No other centre fires.

* A pure Q centre sees neither repeat.
* At x=a+q for nonzero q, both or more carriers of k are gaps since x+k=h+q.
* At x=k+q including q=0, the only visible repeat is h. Every gap is of the form a+q+r for some nonzero r in Q and compares positively to h. It fails the silence test.
* At x=h+q, gaps correspond to r in Q with B(q,r)=1. There are none for q=0 and m/2 or more ports otherwise.

Thus S and T alternate. The heavier repeated charge b has degree m+2 in S and 2m+1 in T. These graphs are distinguishable without names. Degrees certify the change and are unused by the controller.

**Once established, the boundary tolerates arbitrary individual updates on these same contacts.** Each q independently has exactly one of b+q and c+q. Acting by a toggles that choice. No such step changes either repeated class or creates another. Even interrupted, reordered or repeated contacts preserve P at every prefix, giving 2^(m−1) labeled configurations. This statement assumes the established contacts are retained or supplied. It makes no claim about running the trial rule on intermediate states.

## Recovery and limits

For each claim here use [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) directly. A decoder on attained observations exists exactly when equal observations give equal targets.

* **Static port decision and minimum repair.** On directed seed opportunities read the centre's complete vector of comparison bits and the candidate port. Target whether this rule selects the port. Take a=1, b=2, c=3 in adjacent paired coordinates. At centre 5 swap charges 7 and 3 at two positive ports. The same marked port now carries 3 instead of 7. The vector is unchanged and selection changes from yes to no. By Obelisk.recovery_iff_constant_on_fibres every successful appended symbol must separate the two. Conversely append the Boolean conjunction of absent complement, no other carrier of the candidate pattern, and a repeated pattern silent to the candidate. At the seed there is only one missing charge, so this is precisely the rule. By Obelisk.recovery_iff_constant_on_fibres two symbols suffice and are minimal for the stored decision per opportunity. This is an output size bound only. It gives no bound on probes, working memory or messages.
* **Serial startup failure.** After just the first growth contact the only missing charge is d=c+q and only c repeats. The transvection about d fixes c and d and permutes this population, yet moves b to a+q. Relabel the entire history by this symmetry, matching the final carriers by a permutation. The same final comparison matrix now has a different historical plane represented by rows. By Obelisk.recovery_iff_constant_on_fibres the old plane cannot be decoded from that snapshot. This rules out serializing this particular startup with continuous graph recovery. Likewise a trial with a acting on one c can restore the uniform graph, whose symmetries move P.
* **Mature recovery.** Read the comparison graph on participant positions and target the historical plane expressed in row coordinates. Equal graphs have the same two repeated rows, hence the same span. Obelisk.recovery_iff_constant_on_fibres gives recovery throughout the mature family. For anonymous graphs the span transforms with the relabeling. No absolute coordinates are recovered.

The smallest case exposed a flaw in an earlier guard. Uniqueness of a gap and visibility of a repeat alone let k+q compete for a target when m=4. Silence prevents that conflict.

## Verification scope

[Lean](Maintain.lean) checks the conditional fibre arguments, the echo identity given the exchange laws and the iteration of a two-option toggle. The geometry, guard classification and symmetry witnesses above are written proofs. [Python](maintain.py) exhausts all directed seeds at both sizes through three commits, checking trial reversal, target conflicts, exact contact sets, repeated charges, degree change and return. [Output](maintain.log) · [Lean version](maintain-lean.log).

The unresolved control problem is whether an unmarked asynchronous process can establish a continuously readable plane from the seed without retaining a contact set, a trial controller or an atomic batch. A deterministic symmetry-respecting choice of a single first positive edge is already impossible in the seed graph by the [orbit argument](SessionDirection.md). Random activation or external ordering changes that question.
