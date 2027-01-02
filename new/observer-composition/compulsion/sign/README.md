# Which receipts force a relay?

[Signed checker](verify.py) · [Relay checker](scan.py) · [Output](checks.log) · [Report 49](../../REPORT-49.md) · [Crossing assumptions](../../relative/audit/README.md) · [Origin 86](../../elementary/peer/Origin86.md)

A **relay** is an effective hit whose actor was the recipient of an earlier effective hit, even if later restored. We can decide whether the final roster forces at least one such event over histories of arbitrary length. The two-contact example in 49 admits a stronger defeat than an endpoint coincidence. Its **entire action on every input**, including signed inputs, can be implemented with no written slot ever acting. This extends to any acyclic contact word. Conversely a simple attainable exit on E requires a relay even though its coefficient matrix is triangular.

## 1 · What a signed lift contributes

Use a fixed roster and an alternating binary comparison. Write ij for actor i addressing j. Slots in these proofs are coordinates in an ordered service. Order is a premise for the positive recovery results. Equal ordered exits are also equal for anonymous observers.

The **extra** signed contract is an associative lift with a nontrivial central sign, two representatives per grade, $ab=(-1)^{B(a,b)}ba$, and all occupied actors skew, $a^2=-1$. On a hit write $ua$ on recipient u. A miss is the identity. Denote this transformation by $F_a$. Its graded projection is F18. We charge a forward attempt even on a miss. Where allowed, an inverse offer uses $a^{-1}$. Right multiplication, coherent sign transport and access to signed comparisons do not follow from the bare grade data. [Origin 86 §4](../../elementary/peer/Origin86.md) uses a related conjugation to simulate a retained child. The [earlier signed echo](../../relative/audit/README.md) isolates the additional crossing law.

**Crossing.** $F_a$ is a multiplicative automorphism. Indeed in $F_a(u)F_a(v)$ moving a possible copy of a past v contributes exactly the sign cancelled by $a^2$ in the double-hit case. The hit predicate is invariant under the action of a on the recipient, so $F_a^2(u)=(-1)^{B(a,u)}u$, $F_a^4=1$. Commutators are preserved. Thus
$$F_{A(a)}=A F_a A^{-1}$$
for A a composition of such automorphisms. The analogous formula on grades follows from invariance of B under transvections. Multiplication of maps in formulas acts rightmost first. Written contact sequences execute left to right.

**What signs record.** For a fixed grade trajectory, independently flipping opening signs by a binary vector b changes exit signs by $Mb$, where M is the product of the recipient row additions for hits. This follows by induction, since each hit adds the actor sign difference into the recipient. M is invertible. With an independent opening, each row is the unique coefficient vector for the corresponding final grade. Thus M depends only on the grade endpoint. The relative sign difference of two routes with identical grade endpoint is then independent of initial representatives. With unconstrained initial signs and only the signed exit, every sign vector is compatible with each route.

At a fixed roster let h nonisolated slots need sign flips. **Exactly $2h$ forward hits** suffice to effect those flips alone. Hit each designated recipient twice with any neighbour. This restores its grade, changes only its sign, and does not affect the other comparisons. Conversely a single hit cannot restore a recipient grade, so every designated slot must be written at least twice. Isolated slots never enter the active component by the allowed turns. The claim uses all ordered pairs and a history class admitting these insertions. It gives a way of repairing a terminal sign discrepancy. It does not promise to preserve arbitrary prohibitions on the history, a bound on its length or data read at internal cuts.

## 2 · Two kinds of equality, four sharp prices

Take any independent skew opening with $x,y,z$ in the first three positions and
$$B(x,y)=B(x,z)=1,\qquad B(y,z)=0.$$
The desired program D is 01 12. The event of interest is the use of the actual signed actor $yx$ on the original z. The following minima **omit this event at the opening**. Every attaining construction even avoids using the grade $x+y$ as actor there. For a whole action require the same fixed program to agree at every input, including counterfactual launches. Two particular input tests already force the displayed lower bounds.

| Signed command menu | Same signed opening exit, effective hits | Same full action, attempts |
|---|---:|---:|
| Forward | 5 | 6 |
| Forward and inverse | 3 | 4 |

*Pointwise construction.* D returns $(x,yx,zyx)$. The detour 02 12 01 of 49 returns $(x,yx,zxy)$, a central minus on the last grade. Invert the first 02 or use it three times. Both repairs give D's exact result. All the indicated commands hit on the specified input.

*Whole-action construction.* Use 02 inverse, 12, 02, 01. The map on z is $F_xF_yF_x^{-1}=F_{F_x(y)}$, exactly the second action of D. Only untouched actors are used. Replacing the inverse by three forward calls gives six commands. In either version the penultimate 02 is silent at the wedge. The proof applies on every input, even with correlated operands. On grades the inverse is the same as 02. The same four-attempt spelling works there.

*Why the signed lower bounds are independent of roster size.* Through five effective hits, only five slots need to be checked, however many spectators are available. Reaching the stated exit requires y and z to be written. It requires x and y each to act at least once because each contributes to another final grade, and that coefficient initially occurs only at its own slot. Any spectator ever written requires at least two writes to come back, allowing at most one written spectator. An unwritten spectator acting exactly once would leave its coefficient in another slot. Later shears on the complementary roster are invertible and cannot erase that nonzero column. Hence every unwritten participating spectator must act twice or more, allowing at most one such spectator. Relabel the two extra slots and pad unused ones. This proof uses independence of the opening.

The remaining seven pairings of the five roots give 128 alternating tables. Signs are encoded relative to the ordered products of the actual initial roots. The [exact finite proof](verify.py) tries all effective choices on each such table, pruning only when the number of mismatched signed entries exceeds the remaining hits. A single hit changes one entry. This suffices even for unknown initial signs by the sign transport formula. For forward commands D is the unique effective word with that exit through length four. At length five there are 1,920 words over the 128 tables, of which 1,152 omit the event. With inverses D is again the unique word through length two. There are 256 competitors at length three. For every omitting word at the respective thresholds, reinitialize on the same bank after prefix 01 and compare it with D from that altered launch. **All fail.** A shorter attempt budget cannot hide an extra miss because the first launch already requires five, or respectively three, effective hits to omit the event. This proves the whole-action minima.

*Equal work on the actual eight.* The direct signed exit has 32 five-hit forward words on E and 30 on U. Respectively 24 and 14 omit the event. The following two are all positive with no consecutive identical calls.

* 23 01 12 23 13 contains the actual two-step relay.
* 02 12 k2 01 k2 avoids all relays, with k equal to 4 in E and 7 in U.

For the first, set $a=yx$ and let w be the fourth resident. After the first three writes w holds $wz$ and z holds $za$. The remaining writes give $(wz)(za)=-wa$ and then $(-wa)a=w$. For the second, the first two writes give $zxy$ and the two k hits negate it. The bank-specific incidence requirements are checked in the replay. So even a perfect count of hits plus exact ordered signed occupants leaves the two histories compatible at five. Arbitrary subsequent observations of these same occupants preserve this collision.

## 3 · Eliminate every relay in an acyclic program

Suppose the directed graph of **offered** slot pairs of a fixed word is acyclic. Assume all needed ancestor-to-descendant shortcuts are permitted. This is an endpoint action claim across all inputs, including correlated operands, with no required observations at intermediate cuts.

**Theorem.** There is a uniform equivalent word in which no slot ever offered a write is subsequently offered as actor. It uses no new occupied operands.

*Proof.* Write the current occupant of j as $A_j(v_j)$, with $v_j$ its initial value and $A_j$ an automorphism expressed by a list of original actors and orientations. Begin with identity lists. Upon a command $i\to j$ of orientation $\epsilon$, replace
$$A_j\ \gets\ A_i F_{v_i}^{\epsilon} A_i^{-1} A_j.$$
The crossing identity proves the invariant even on silence. The list at j involves only strict ancestors of j. Compile from the final lists by visiting destinations in reverse topological order. At each destination apply its list using the still untouched original ancestors. Induction establishes all required occupants. Every inverse becomes one turn on grades, or three forward turns on skew signed actors if a literal inverse is unavailable. The lists and their execution order depend only on the supplied word. No runtime testing of the contact table occurs.

An explicit upper bound before lowering inverses is the sum of $2^{k-1}$ over nonempty chronological chains of k edges in the original word, counting distinct positions. Indeed the list length at each update increases by one plus twice the current actor-list length. The output can be exponentially long and requires all cited shortcuts. In the absence of those grants the proof does not apply. It also does not preserve the requested chain of intermediate tests. The [checker](scan.py) instantiates two four-slot DAGs on every comparison table and all 16 sign choices.

## 4 · Exactly when some relay is indispensable

Fix one actual initial ordered bank and a demanded ordered endpoint. Use all positive hits on a fixed graph of allowed directed pairs. Allow arbitrary lengths. This test concerns existence under that service. The receiver needs actual input/output attachment to infer anything about a physical history.

For a set S of slots define $R_j(S)$ as the orbit of the initial value of j under turns into j by **original** actors in S permitted into j. Include the empty word. On the signed service take the orbit of full signed values. Start with S empty and repeatedly adjoin any j whose demanded final value belongs to $R_j(S)$.

**Closure criterion.** The whole bank is admitted exactly when some valid history has zero relays. Thus for a reachable endpoint, any nonempty remainder forces a relay in every implementation, however long. At a fixed point every remaining slot would need an actor unavailable from the admitted originals alone.

*Proof.* Remove misses from a candidate single-input history. In the absence of relays every actor was still original. Put the slots never written first, then the written slots in reverse order of their first writes. Each command into j used an actor lying earlier in that order. The subsequence of writes to j therefore witnesses its orbit condition. Conversely choose witnessing words in the order of admission and execute them in reverse order by destination. Each cited actor is still original. Monotonicity in S proves that any maximal greedy closure suffices.

The orbit searches are finite and use one resident value at a time. A shortest zero-relay length follows by a subset recursion. From a prefix set S, try each admissible j at cost the shortest orbit word to its goal and recurse from $S\cup\{j\}$. Necessity follows by separating the commands of any candidate by destination. For a finite family of required launches and a common fixed program **with no syntactic relay**, replace each local orbit by the synchronized orbit of the tuple of demanded values under the same actor choices. A weaker contract allowing syntactic relays when they happen to be silent on different inputs is outside this extension.

### A genuine obstruction beyond linear dependence

For independent openings a necessary test is that every output grade has coefficient one at its own slot and the graph of off-diagonal coefficients is acyclic. This is what the closure test gives if every linear combination of earlier roots could be added freely. The actual guards make the test strictly weaker than the orbit condition.

The smallest grade failure has four independent slots and a comparison table of rank two. Take a positive star with centre x and mutually silent leaves $y,u,w$. The word 01 20 30 01 10 reaches
$$ (x+y,\ y+u+w,\ u,\ w). $$
The coefficient dependencies are triangular. But only u and w can be admitted initially. They are both silent to y, and cannot supply y to x. The closure stops. Exhausting all alternating tables through three slots and every labelled grade exit reachable there gives 411 cases and no earlier failure. The exhaustion uses ordinary independent generators, allowing degeneracy of the comparison restriction.

In E use slots 0,1,2,4 for the star. Prepend 13 15 so the additional neighbours of y are required to depend on y. Here are two programs for the **same signed endpoint**, using bank-local bit masks and the ascending ordered product as positive representative.

| Word on E | Forward hits | Relays |
|---|---:|---:|
| 13 15 01 20 40 01 10 | 7 | 2 |
| 13 15 01 21 41 01 10 20 40 | 9 | 1 |

The grade exit is $(3,22,4,10,16,34,64,128)$ with slots 0,1,3,5 negative. After admitting 2,4,6,7 the grade closure stops. Hence even the unsigned terminal grades force a relay. For the signed endpoint, exact enumeration gives four shortest words at length seven, each using two relays. There is no word of length eight or less using at most one relay. The nine-step example is optimal for that constraint. On the four-slot star alone the analogous tradeoff is five hits with two relays or seven hits with one. The [recursion](scan.py) tracks the complete current signed roster, the set of ever-written slots, remaining hits and relay allowance. It discards a node only on a violated allowance or insufficient remaining writes to reach the required slot values. If the number of differing slots equals the entire remaining length, every write must fix one of those slots. A relay is charged on prior writing even when the grade has been restored.

The star example forces the existence of a changed actor somewhere, without specifying its physical identity or the point in a history where it must act. A stopping world need never reach the demanded exit. The endpoint inference contains no progress rule.

## Replay

From this directory run `python3 -B verify.py` then `python3 -B scan.py`. Compare concatenated output with [checks.log](checks.log). The Python programs use only the standard library. They model the extra signed service mathematically. There is no claim that a bare unsigned interpreter produces a calibrated central sign. The finite proofs and the algebraic derivations have separate scopes.
