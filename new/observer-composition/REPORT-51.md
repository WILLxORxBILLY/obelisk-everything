# 51 · When a return changes the next encounter

[Experiment](encounter/index.html) · [Eight plates](encounter/evidence/plates.pdf) · [Finite proof](encounter/check.py) · [Evidence and replay](encounter/ATLAS.md) · [Report 50](REPORT-50.md) · [Release](releases/README.md)

**The original eight can make a return matter while it is being made.** After six isolated hits the answer is no, even for an arbitrarily powerful continuation on all eight. Let the other residents participate during those hits and the answer changes. An ordinary turn that used to miss can now write. There is a single rule using present comparisons which achieves this from **every** opening hit in E and U, tolerates arbitrary proposals and backtracking, and admits exact chronological undo. No sign, identity tag, selected itinerary, clock or extra resident occurs in its state. The price of this stronger result is a collective permission law. I prove why a purely bilateral opening cannot do the same job.

**Stronger result.** In the [first-activation theorem](encounter/First.md) the next comparison stays silent at every earlier cut of the reduced path. The sixth pair hit itself turns it on. In E the sharp cost under the stated causal and symmetry conditions is eleven hits through activation. Two fourth walk counts distinguish forward from backward contacts. Every noninitial state on the resulting tree has a unique undo, so the graph recovers the whole reduced history. The three continuous native programs check every proposal through use. The last panel of the experiment runs this second rule.

Here is a short example under a weaker promise. Two digits mean actual actor and recipient in a chart used to print the experiment. In either bank run

~~~text
01   13   10 01   13   10 01 10    |   03
~~~

The six hits on 0 and 1 return both their grades. Resident 3 receives twice. Initially 03 misses. After the eight hits it succeeds. In E, slot 3 goes from 8 to 11 to 10, then to 11 on the new use. Deleting just the six principal contacts leaves two identical turns which cancel. Here **the intervening values of the actors do causal work**. No operation ever asks about a sign. This word by itself assumes a route. Sections 3–6 replace that assumption with a test on whatever is actually offered and prove a cost of doing so.

## 1 · What is being detected?

Take the two original independent charged rosters in common E coordinates. The E grades are the eight unit vectors in low-bit order. U has grades $(14,13,11,7,16,32,64,128)$. The symmetric alternating form B has E rows $(22,41,73,134,97,146,148,104)$ as bit masks. A proposed directed contact uses $T_x(y)=y+B(x,y)x$ on the live recipient alone. Count only positive writes as hits. A miss is stationary. This is the supplied F18 experiment.

With $B(x,y)=1$ and $z=x+y$, the alternating pair passes through

$$(x,y),(x,z),(y,z),(y,x),(z,x),(z,y),(x,y).$$

Each recipient has traversed a dependent triangle. In [Report 50](REPORT-50.md) direct backtracking and independent triangles were contracted. Under that convention each traversal represents the nontrivial element of the two-element return group. Equivalently on these paths, delete immediate backtracks and count complete hexagons modulo two. This test is independent of a sign convention. The two-element quotient is a declared geometric question. F18 alone does not require any apparatus to answer it.

**Cut obstruction.** The isolated six act identically on every ordered roster, hit or miss. For any commonly initialized environment, even correlated with the roster, the full argument of every extensional continuation is unchanged if that environment is untouched. This includes an adaptive continuation represented by its entire tree of permitted outcomes. In particular the next comparison cannot change. An optional physical history variable is already a change to this premise. [Lean proof](encounter/formal/Cycle.lean).

There is also a sharp conditional result for the short example. During a first return, suppose the pair receives no external writes. Require some existing third resident to continue hitting the first recipient across every cut. The resident can receive from anywhere. With at most two writes to it, its final incidence with the first actor equals winding parity. On the odd exit the necessary projected colours are $x,y,x+y$ in that order, hence two changes are necessary. One more write on the last interval can erase the result. [Full proof and reversal](encounter/taps/README.md). The alternative of broadcasting on every step to the same third resident has identity net action. [Complete one-sided and two-sided table](encounter/formal/README.md).

## 2 · The exact role of restrictions on possible histories

Let M be the observed cut, a labelled comparison graph for calculation, with simultaneous permutations acting on all inputs and outputs. Write $a$ for an actual offer, $N_a(M)$ for the next graph and $f_{M,a}$ for the required update of supplementary audit data. The audit may include the grades relative to the opening, accumulated geometric transports, and the currently engaged pair, cleared at launch. With fixed initialization on the allowed launches the following are equivalent.

1. All reachable histories over a cut give the same audit value in the same chart.
2. A function D on reachable cuts takes the initial values and satisfies
   $$D(N_a(M))=f_{M,a}(D(M))$$
   on every admitted edge.

Necessity follows by taking any reaching history and extending it. Sufficiency follows by induction including arbitrarily many reversals. For anonymous decoding require compatibility under chart isomorphisms as well. Equivalently compare one representative per orbit, check its stabilizer and transport to the other representatives. For a partial output, demand only constancy of that output, or use the quotient by all demanded future observations if a closed transition system for the output is required. [Lean verifies the edge criterion](encounter/formal/Diamond.lean).

For a fixed assignment D and fixed support this gives a largest set of admissible edges preserving D. Keep precisely the edges with target inside and zero discrepancy in this equation, in both directions if needed. For a bijective transport this is the condition that each extra chord close consistently. Thus the practical issue is **which contacts can remain possible together**. Increasing terminal readout cannot repair an inconsistent chord.

## 3 · An anonymous reversible construction

Here is a reproducible definition of one permission predicate. The words below compile a finite set of constants. No word or position is looked up during a run. The vertical bar marks first use after return.

| Opening orbit | Ten hits | Use |
|---|---|---|
| E | 01 12 62 10 01 75 10 01 05 10 | 05 |
| U, two common neighbours | 01 12 10 01 15 10 01 02 13 10 | 03 |
| U, four common neighbours (V) | 07 02 70 43 07 70 62 07 72 70 | 21 |

Let $M_{ij}=B(g_i,g_j)$, $w_r=M^r\mathbf 1$ over the integers, and

$$c(M,i,j)=(w_4(i),w_4(j),(M^2)_{ij}\bmod 2).$$

Collect the triples c for the directed offer immediately before and immediately after each of the 33 printed hits. There are 65 distinct triples S. At any actual proposal $i\to j$, execute the ordinary turn precisely if $M_{ij}=1$ and $c(M,i,j)\in S$. Otherwise stay put. Compute from the current roster on the very operands of the update. No cached grant. [Definition](encounter/walk.py) · [All constants and representative cuts](encounter/evidence/atlas.json).

**Theorem.** From either opening in any order this one predicate has the following properties.

- All 24 E and 40 U directed opening hits are admitted. Every reachable positive transition admits its own inverse. All proposals, including reroutings before evaluation, are covered.
- A level $d\in[0,11]$ is determined by the anonymous cut. Positive hits change it by one in either direction. At every level below 11 some forward step exists. At every positive level some backward step exists. Level zero restores the opening and the audited transports.
- During any excursion away from zero, the unordered pair of the first hit is recoverable from the current graph. Only mutual hits write into that pair. At level ten the pair has returned with odd winding. Exactly two *other* grades differ from launch. Every forward step here uses an incidence originally silent. The pair remains returned at eleven. The shortest path to ten takes six alternating hits on the first pair and four hits elsewhere.
- At any reachable cut, which residents have returned to their own launch grade on the opposite sheet of Report 50 is decided separately at each resident by a **single unsigned integer**. Test whether $w_6(i)$ belongs to the following set.

~~~text
1304 2070 2269 3091 3323 3964 4809 6875 7047
8546 12415 13393 15727 16062 17463
~~~

Here “opposite” compares a returned grade with its own initial lift. It does not require an agreed orientation of distinct root lines. Two such residents are present exactly at levels ten and eleven. This statistic is for independent verification. The actuator never evaluates it.

For example at ten the E roster is $(1,2,71,8,16,163,64,128)$. Proposal 05 now takes 163 to 162. In U the 03 use takes 10 to 4. On V the 21 use takes 13 to 200. In V neither operand of this use is a member of the returned pair. The effect can travel to a different encounter. At ten a backward move also remains possible.

### Exhaustive proof

A positive update replaces row j by the sum of rows j and i off the diagonal and makes the matching column change. Thus graph transitions are exact. Generate the 35 unmarked prefix shapes of the printed words, counting the shared U launch once. Assign each its prefix length d and number h of principal hits. Generate *all* ordered reachable graphs independently by breadth first extension under the one rule. Whenever a graph reappears, compare the entire ordered grade tuple and all eight lift corrections. Compare the engaged pair away from zero. Extend every outgoing edge of every stored graph. This constructs the function of Section 2 and proves the result for unlimited histories by induction, without bounding the length of the input.

| Fixed launch | Graphs | Admitted directed hits | Cuts at ten | Cuts at eleven |
|---|---:|---:|---:|---:|
| E | 481 | 1,008 | 24 | 48 |
| U | 1,577 | 3,408 | 128 | 192 |

The [checker](encounter/check.py) checks every graph against a prefix orbit under opening symmetries, and every automorphism of each representative against the restored marks and pair. Walk counts accelerate graph matching. The final matches use exact adjacency. For the fixed charts the eight corrections use the sign of the old-to-new inner product in [the reconstructed root table](compulsion/evidence/roots.json), only on actual hits. Changing the gauge multiplies the path signs by endpoint factors, which cancel on returns and between paths with the same endpoints. The claim on unlabelled cuts concerns the pair, levels and returned marks. Absolute names and orientations have no such decoder.

Every admitted edge has $|\Delta d|=1$, and $|\Delta h|$ is one on the engaged pair and zero otherwise. The check tests the absence of external writes into the pair, the two opposite returns at $h=6$, and the opening silence of exactly the forward offers at ten. On a shortest ascent h increases six times. A backtrack in this six-letter projection would shorten it to fewer than six, impossible for odd winding. Thus its letters alternate. The [full counts](encounter/evidence/check.log) also give the numbers of ambiguous scalar values for $w_1$ through $w_6$, respectively 5, 11, 12, 6, 1, 0. In the nine features consisting of both endpoints' first four counts and common-neighbour parity, the displayed triple is the only sufficient subset of at most three for this rule.

## 4 · Why ten hits?

Consider **any** stationary permutation-equivariant permission relation on the current graph and any goal recognizable from its unmarked shape. Start at E. Require that every shortest success begin and end with the opening pair's six alternating contacts, with no outside writes into the pair and all auxiliary hits strictly between first and last. The goal is distinct from launch. No inverse assumption is needed for the lower bound.

A shortest success cannot repeat an unmarked prefix shape. Splice out the segment, transporting the suffix through an isomorphism. Moreover every interior graph automorphism must fix both ends of the opening hit individually. Otherwise transport the suffix through that automorphism. The final directed hit has moved while the first is unchanged, contradicting the required orientation on another shortest success.

By transitivity open with 01. Enumerate every placement and every positive choice of zero through three additional hits targeting any of the remaining six. Prune a prefix only on exact shape recurrence. Through eight hits no simple path survives. At nine there are 5,388 simple candidates and every one has an interior symmetry moving the final directed hit. [Independent finite search](encounter/lower.py) · [Log](encounter/evidence/lower.log). The level-ten construction attains the bound, hence ten is the sharp uniform worst case for this contract. It does not minimize physical time, the number of attempts, arbitrary interleavings with a supplied schedule, or the weaker continuous-link experiment.

## 5 · Every other resident must matter at launch

The following obstruction applies even if the grant policy can be redesigned completely. Assume anonymous grants on the current comparison graph and that any granted contact can actually be taken. Require recovery of the opening unordered pair after two effective hits on different pairs. This includes the stronger service above. Even if the decoder sees *ordered grades*, a sound positive opening grant cannot have a sufficient witness ignoring any other resident.

**Proof.** Write the grant as $i\to j$. Suppose its supporting observations ignore k outside this pair, so it remains granted if only k changes. In each opening there is a graph symmetry p interchanging j and k, taking i to some a and a back to i. Consequently $a\to k$ is also granted, and its corresponding witness ignores j. Either hit can follow the other. Neither target is the other's actor, so the two writes commute, even if the actors agree. Both orders give identical grades, with different opening pairs. They also give identical recipient transports. The current graph cannot tell which came first, nor can any later common continuation. This proof needs only persistence across the particular single write, so it covers adaptive read paths whose observed answers omit k.

For E the graph is a cube and translation exchanging the two vertices suffices. For U the checker exhibits the permutations by enumeration. Across the three representative directed openings the numbers of distinct commuting opponents obtained by this argument are 12, 17 and 6. All six possible omitted residents are covered in each case. [Symmetry proof by enumeration](encounter/aperture.py) · [Lean commutation and impossibility](encounter/formal/Diamond.lean). In E one particularly simple witness is 01 and 02, which share an actor. If a grant of 01 ignores 2, its image under exchange of 1 and 2 ignores 1. The first actor alone cannot break this ambiguity.

**Eight is sharp for the number of residents whose data can be required.** This concerns dependence on the whole cut. It does not require 28 separate observations, synchronous fan-in, or eight additional wires. A controller reading successive answers needs those answers to be valid for the committed cut. The [ledger](encounter/ATLAS.md) gives exact scalar certificate sizes for the constructed policy. If the target deliberately forgets the opening pair the commutation argument alone does not rule it out.

## 6 · How easily this breaks

Remove the permission test from some hits. The following shorter positive words end on **exactly the same ordered grades** as the respective ten-hit examples, with the opposite correction on the two primary residents.

| Case | Bypass |
|---|---|
| E | 01 12 62 01 75 10 05 10 |
| U | 10 01 15 01 13 10 |
| V | 02 43 62 72 |

Even a single new contact can destroy consistency. At U after 01 the raw proposal 20 hits. Admitting it gives the same grades as the legal path 02 26 20 02 21 20 02 06, with a different correction on slots 0 and 2. Test every positive edge with both ends in the computed support. Beyond the admitted edges E has 288 grade discrepancies. U has 2,120 grade discrepancies, 512 further pure lift discrepancies, and 64 extra directed edges consistent with the *grade and lift* assignment. The latter test alone makes no claim about retaining the engaged pair or levels. Edges leaving the support require a new extension problem.

Thus no unrestricted terminal receiver on these grades can witness the six. The new use is caused by a record made during service. It supplies no evidence of the spelling of a walk with erased backtracks, and a terminal observer lacking evidence about the service cannot certify which route was taken.

## 7 · Where the physical boundary now lies

The predicate and its update are one [compiled grade expression](encounter/emit.py) on the eight current operands. A positive test uses the proposed pair itself as a Boolean carrier. No sign appears anywhere in that computation. The explicit compiler uses 2,412 turn and 4,618 other expressions per proposal. Its one-output evaluation peaks at 162 live grade values under the stated accounting. These are significant processing resources. The ten writes are a different count. The compiler proves expressibility with shared operands and intermediate values. It does not provide an eight-cell in-place implementation of the controller.

A proposal can be rerouted arbitrarily before that expression is evaluated. The rule works on what arrives. Swapping the write after the test, evaluating on a shadow copy, or allowing arbitrary raw hits changes the model. A lawful dormant apparatus and one which reverses the last hit forever are immediate countermodels to compulsory forward progress. No arbitration, external identity binding, stable signed reference or progress theorem follows from F18. The decisive result is a **matching collective access bound** for the declared service. Ordinary grades can carry and apply the return distinction on the original eight. Making the distinction survive arbitrary physical interference would require more than those grades.
