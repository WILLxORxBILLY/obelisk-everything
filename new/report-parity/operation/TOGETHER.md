# How much can two opposite answers actually do together?

Use two assignments of meanings to the same list of starting positions. Compare two histories by their **performed positive acts**, retaining the order of events, the positions of both operands, and the entire ordered derivation of every construction. The correspondence changes only the starting values at matched positions. It does not assert equality of initial meanings, unperformed comparison answers, available acts, or an external description of the table. These differences are essential.

**There are infinite histories of new acts with this correspondence exactly when there is a shared positive starting pair**, for initial records of start items. Necessity follows at the first act. Sufficiency is [Together.synchronize](Together.lean), with the [four original permission premises](../access/FIRING.md). In fact the same histories can contain *every tree* whose nodes are all positive on both assignments.

## Why no additional law is needed

Pair the two inputs by an involution at each starting position, exchanging its two values and fixing everything else. This induces a bijection `swap` on ordered constructions. For a proof of existence, list the finite histories that work in both experiments. This intersection can be enumerated using [Fair.schedule](Fair.lean). Its auxiliary predicate `otherSide` asks for the second comparison to be positive too. It is independent of the history, as needed for that lemma. **Neither experiment adopts this predicate as its law.** `left_run` and `right_run` separately prove that every single step is an allowed new act under the original law. There can be many more acts available on either side.

The intersection never runs out of new acts. In any finite record take a largest construction $a$ with a shared positive partner $b$. Its product $[a,b]$ still meets $b$ on both sides and is larger than $a$. It must be absent. Thus there is another shared act. The enumeration gives a single infinite run and its partner, beyond having arbitrarily long finite examples.

The union contains every common tree by induction. Its leaves are present and each common positive pair of present operands eventually acts. Every tree in either run works in both, since both runs have exactly the same syntax. Therefore no family of positive constructions soundly certifying one bit against the other has **any** successful member in these histories. This remains true if the test uses several events or depends on their order, as long as its evidence is entirely a function of the shared event data. No identification of a construction with its meaning has been made.

## Nobody needs to sit out

[Return.lean](Return.lean) proves a stronger recurrence result (`again`). Let $u$ be a particular construction that has appeared. Suppose some joint pair of meanings $x,y$ occurs and meets $u$ in its respective experiments. **After every finite prefix there will be a fresh partner with those very meanings, and it will act with $u$ in both orders.** To see this take any existing partner $v$ of the requested kind. The tree $[[v,u],u]$ is another with the same meanings. A largest such partner in a finite record can always be exceeded. The shared enumeration eventually uses each new one both ways. If a partner meaning has yet to appear by the end of the prefix, its first representative also works.

Every nonleaf has a shared positive partner in either of its parents. Hence if each initial position has at least one common neighbour, every individual acts infinitely often, both as first and second operand. In the [five-role example](native/SYNC.md) even equality of all encountered meanings is preserved by the correspondence, since both projections of the ten joint values are injective. The system continues growing while the two intrinsic bits differ.

## Limits of the conclusion

The sets of possible continuations differ already at the start. One additional positive act can rule out one of two specified experiments. A mechanism that inspects starting values, reads unperformed tests, or identifies an intended question has more information. The counterexample is to guaranteed revelation through **what actually fires**, including all its positive derivations. It does not dispute the [intrinsic answer on the full table](../access/RELATIONS.md), the [existence of positive tests](../access/POSITIVE.md), or their [eventual occurrence on exhaustive runs](FAIR.md).
