# 35 · When one real encounter obliges another

[Prior results](PARTITION.md) · [Lean](enact/Incidence.lean) · [Native calls](enact/Complement.obl) · [Exact audit](enact/closure.py) · [Survey](heads-42.tsv)

**There is a local condition on actual receipts equivalent to complete participation from a single active pair after one firing.** For more starts, add exactly that actual connections span each active component. The local condition requires a response to a positive incidence at either maker. It never asks for a global round, a choice of next actor, a complete list of outstanding pairs or a count of calls. It is an additional liveness condition. The algebra determines *which* response is complementary, and does not execute it.

## 1 · What the current sources already prove

* The [Dec 29 module](silence/upstream/OnlyThoseTwo.lean) records the answer “Yes, only those two”. Its `OnlyTwo`, `ByMeaning`, `NoNames` and `Acts` on **permission** give `every_other`. `order_shuts_nothing` gives common extensions. `never_stops` gives another possible action. `can_be_put_off` admits arbitrarily long delays. The [current chain](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/CHAIN.md) treats those questions separately in steps 93, 97, 172 and 176. It explicitly records “all of it” as setting the firing bit. Here that is a conclusion to test.
* On **actual decisions now**, [Settled](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/checks/Settled.lean) excludes dependence on every situation variable. One actual positive answer then propagates to all. `RunBy` uses an iff to realize the rule at successive cuts. [Now176](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/checks/Now176.lean) distinguishes acting again at every beat from applying locality only to ready ones. [Audit27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/checks/Audit27.lean) isolates the least causal order. A common beat is extra. On **ever**, [Now.ever_all](silence/upstream/Now.lean) has an explicit `does` hypothesis linking the predicate to actual membership. Finite branching and a deadline for each particular pending question are already treated in [EveryRun](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/checks/EveryRun.lean). None of these is claimed here as a new result.
* [ELLIS-choice](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/related/ELLIS-choice.md), sections 1–5, and [its Lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ee18fbf/framework-20261223/checks/EllisChoice.lean) give the exchange symmetry, `all_alike`, the basis change and the charge on independent starts. `Made` is generated possibility. A count of choices of places, possible meanings, or derivations by depth does not count issued events. Placing lengths on a net supplies which net. Selecting a pulse source or a distinguished first port would similarly need justification.
* The [algorithm walkthrough](https://github.com/WILLxORxBILLY/obelisk-everything/blob/17a43218/algorithm-20261223/ALGORITHM.md), sections 1.15 and 1.20, lines 181–196, 423 and 1457, separates the algebra and available free steps from actual running. Its test asks whether all cases with the same evidence give the same answer. Apply it here to different continuations of the same cut. [Observer 31](https://github.com/WILLxORxBILLY/obelisk-everything/blob/98124c4b/new/observer-composition/REPORT-31.md) distinguishes a certificate, a law and an executable device. We assume no adaptive probe selection and give no selector. Our variable is the relation of calls actually realized in a run.

## 2 · The instance and the rule

Work with retained items, a fixed symmetric alternating binary comparison $B$, and sound positive ordered productions. For each actually fired $(x,y)$ the result $z=[x,y]$ is present thereafter and

$$B(w,z)=B(w,x)\oplus B(w,y).$$

This holds for the original terms with their additive meanings. Start with given items and add only actual results. Every production has finite ancestry. Fixed profile banks closed under positive sums also qualify. These are two different choices of identity.

Write $D(x,y)$ if the ordered encounter has fired at least once, and $C(x,y)$ for $D(x,y)$ or $D(y,x)$. These are mathematical predicates on a given run, with repeats collapsed **for this question only**. No physical record of $D$ is assumed. At any finite cut a consequent below can already have been supplied. Otherwise it is due at some finite later cut. This convention works with directed finite cuts, without putting disjoint events in chronological order.

**Local rule.** Take an actual $x\to y$ producing $z$. Choose either maker $a$, with $b$ the other. If $w$ has actually encountered $a$ in either order, require

$$\boxed{\quad w\to b\quad\text{if }B(w,b)=1,\qquad
          w\to z\quad\text{if }B(w,b)=0.\quad}$$

The premise includes $w=b$. It makes sense with just the one receipt. Because $B(w,a)=1$, exactly one proposed target is positive. The response is required once with $w$ as first maker. No priority is given to the first input of the triggering receipt. The two premises may arrive in either order. Implementing such a promise would require a way for their incidences to meet or remain accessible.

**Theorem.** Every enabled ordered pair eventually fires iff

1. the local rule holds, and
2. every positive pair lies in one connected component of the undirected actual graph $C$.

The second test just forbids a cut of an active component across which **no** actual encounter occurs. It asks for connectivity, allowing arbitrary missing edges within the component. Equivalently, in the retained term model it suffices to connect the starts of each active component by actual paths, since the rule attaches every child to its makers. Any two items in one actual component are at distance at most two. Every positive edge in it has fired in both directions. Thus the entire residual freedom under the rule is separation into components. This is a characterization of the weakest run property in this model, up to logical equivalence. There is no inference that a particular mechanism or syntax for enforcing it is uniquely weakest.

**Proof.** Necessity follows by soundness and the displayed XOR. For sufficiency, let $x\to y$ have child $z$.

1. Use the trigger itself as the incidence, first at $y$ and then at $x$. Both $x\to z$ and $y\to z$ are due. Apply the rule to $x\to z$ and the incidence of $y$ with $z$. Since $y$ hits $x$, it gives $y\to x$. We have derived reciprocity.
2. If $u,t,v$ are two actual links and $B(u,v)=1$, the receipt $t\to v$ and the incidence at $t$ give $u\to v$.
3. Shorten any path $u,t,a,b$. Apply the rule to $t\to a$ with child $s$. From $u$ at $t$, obtain $u\to a$ or $u\to s$. From $b$ at $a$, obtain $b\to t$ or $b\to s$. Either a shortcut skips one interior vertex, or $s$ is the new common neighbor. Induction shortens every finite path. Step 2 finishes.

[Lean](enact/Incidence.lean) proves the necessity, reciprocity, shortening and equivalence, with an instance on the upstream `Thing` and `Frame`. This proof uses no transitivity of a group and no sampling law. As a consequence, $D$ within its actual components obeys the same XOR as $B$, including in the output argument. A concurrent or serial realization can be much slower than the proof.

### Why the endpoints and the cut matter

* Remove the coincident case $w=b$. A single receipt from two starts, repeated indefinitely, satisfies the remaining rule vacuously and never fires the reverse. In the free term model its result is a third item. A productive step already needs two different operands.
* Allow responses only within each newly made triangle. In the fixed rank-four profile bank the four starting calls below close to 24 of 120 ordered calls. In the free term model from $x,y$ one may recursively serve both directions and every parent-child link, with every new term used in both roles. The siblings $[x,y]$ and $[y,x]$ have equal meaning. The pair $[x,y]$ and $[x,[y,x]]$ is positive, yet neither item is a maker of the other. It is omitted. This construction means close only the initial link and the two new incident links at every birth, never a link between two already present unrelated items. There is no deadlock.
* Remove connectivity. From a positive three-item triangle one can fully serve the descendants of just the first two and leave the third untouched. This is the smallest connected start permitting a firing and this obstruction. If every start must participate, four starts suffice and are necessary, with two internally saturated pairs and a positive bridge ignored. Use $1,2$ and $5,8$ with bridge $2,5$. Their two profile triangles are disjoint. All these prescriptions admit serial realizations by finite generation stages within the chosen components.
* With a single pair as start, one actual firing connects it. Without that firing the empty relation satisfies every response implication. Requiring activity alone leaves the repetition example.

## 3 · The radical measures how many initial calls suffice

Here a seed is one **actual ordered edge**, in either orientation. All other obligations are generated by the local rule, with no unrelated calls. We ask for a sufficient set, prior to any accounting for how it could be acquired. On a finite bank iterate the rule to its least fixed point. On a countable bank take the union of finite derivations. The implications have finite premises, so that union is closed. Every run honoring the obligations contains it. This gives a feasible realization by enumerating finite proofs, and supplies no guarantee that an arbitrary run honors the obligations.

**Free identities.** On $n$ starts in one connected positive graph the sharp number of seed calls between starts is $n-1$. A spanning tree suffices. Fewer leave a cut. All further terms keep their ancestry within their seed component, since a fresh construction cannot equal a construction from a disjoint set of starts. For several components sum the tree counts.

**All nonzero profiles in separated rank $r$.** On this different bank the minimum is **one at rank two and exactly $r$ at every even rank at least four**. Let $L$ be the [universal lift](REPORT-31.md) with the positive relations $[x]+[y]=[x+y]$. Above rank two it has dimension $r+1$. The last dimension is the intrinsic radical direction.

For the lower bound begin each seed as a separate connected block. Close its endpoints under positive sums. Whenever blocks overlap, join them and close again. A closed block can contain all its positive ordered edges by the theorem. Conversely these blocks satisfy every local implication, so the procedure gives exactly the least closure. Indeed each positive edge in a connected partial block must eventually fire by shortening, and each output then attaches. A block from one seed spans at most two dimensions upstairs. Merging two blocks with a shared profile subtracts at least one dimension since that profile has a nonzero lift. Positive closure never enlarges the linear span. A block arising from $j$ seeds has lifted dimension at most $j+1$. All nonzero profiles are connected, so at least $r$ seeds are needed. Ordinary vector rank alone would miss one.

For attainment use the four links of the path $1,2,5,8,4$ at rank four. For each extra adjacent coordinate pair $p,q$ attach $2$ to $q+1$ and $q+1$ to $p$, with binary addition. These are positive. They connect the $r+1$ generating points proved sufficient in [31](REPORT-31.md). At rank two one positive pair closes the plane.

| Rank-four seeds | Unordered sets tested | Largest connected block | Sets giving every call |
|---:|---:|---:|---:|
| 1 | 60 | 3 | 0 |
| 2 | 1,770 | 6 | 0 |
| 3 | 34,220 | 10 | 0 |
| 4 | 487,635 | 15 | 269,730 |

[Enumeration](evidence/enact-closure.txt) uses the block algorithm and independently checks direct implications on all two-seed sets and the chosen tree. [Complement.obl](enact/Complement.obl) issues the 120 actual positive calls in a fixed witness order, verifying each result against its first maker and six probe rows. The successive cumulative totals $4,18,58,96,120$ are proof stages. The [native tests](evidence/enact-native.txt) rely on an issued script. The interpreter does not enforce the eventual response rule.

## 4 · What could sustain it?

Given one actual event in the free term model, both makers hit the child. Honoring the coincident-instance obligations gives an endless chain $v_{i+1}=[x,v_i]$ with a fixed maker $x$. Its meanings alternate and its terms strictly grow. The whole local rule does much more, by section 2. Nothing about the equations alone requires taking even the first return. In the profile bank a saturated component may have no new profile or new directed pair left. An obligation for fresh instances and a request for repeated activity on already served edges are distinct.

The lifted charge and moving reference in 31 implement the comparison, including its complementary target. On a fresh pair, the lifted sum exchanges the two makers by a turn and fixes the reader. An invariant deterministic choice of just one of the two orders on that symmetric input is impossible. A relation can require both, without breaking the symmetry. The [native exchange and inverse](enact/Erasure.obl) make the distinction explicit. No hidden direction, deadline, persistence of an erased receipt, or instruction to issue a new turn follows from carrying the bit.
