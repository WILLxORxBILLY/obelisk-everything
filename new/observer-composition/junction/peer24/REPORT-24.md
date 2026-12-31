# 24 · Shared-junction preservation

[Lean](junction/Shared.lean) · [Native contact](junction/Contact.obl) · [Native bypass](junction/Bypass.obl) · [Exact graph audit](junction/graph.py) · [Previous collision](REPORT-23.md)

**A junction can still be present at a boundary, distinguishable by its possible uses, and nevertheless lost by a perfectly legal use of that boundary.** The decisive test for continued recovery in the line interface below is at the terminal components of the available continuations. Closing the menu under composition can raise its cost from linear to quadratic in the number of possible junctions, counting distinct right actions.

## 1 · What is actually incident?

Fix an enacted binary join with known distinct outer ports $p,r$. Its possible interior ports form a nonempty set $J$ disjoint from those ends. In the label model $E_{pj}E_{jr}=E_{pr}$. Knowing $j$ determines both line values. It need not determine their instances, earlier construction or even that a join took place. The latter was stipulated.

[23](REPORT-23.md) already gave the smallest collision. With four different names $p,q,r,s$, both $q$ and $s$ work. Keep only $E_{pr}$ and the same other accessible data. Induct on any fixed continuation program. Equal current inputs give equal permissions and equal next inputs on success. Thus every subsequent permitted observation agrees. Even a complete library of fixed tests cannot recover the missing contact. Three ports admit at most one intermediate name. This is minimal for the stated binary join. The interpreter's complete proof evidence would be a different exterior.

This countermodel tolerates the whole comparison algebra. Keep the very same space, turns, crossings and case predicates in both worlds. Enact either join and expose the same result. No law on those operations requires the old operands to be available as subjects of new actions. In particular an available *constant* line at $q$ has the same value in both worlds. The property required of an additional incident object is correlation with the actual join on the admitted population.

Claude's [Dec 31 K4 note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6cc3c83/deep-pass-20261222/open-questions/CONTRACTS.md) is essential. A generated profile cannot be silently used as a port. [The rejected program](junction/GeneratedPort.obl.reject) checks the type error. In [Contact](junction/Contact.obl) the actual ports $q,s$ have identical comparison rows. The two outer values coincide. A *third* line, already incident at the same physical node as the two operands, extends from $j$ to another port $t$. One bit `compare(q,exterior)` recovers the constituent question on the two cases. This is the interpreter's endpoint membership operation on a line domain. Comparing the two profile meanings supplies no such bit. There is no instruction to copy the junction at the join. Keeping the third line accessible, or even having one, is a physical premise.

## 2 · The continuation interface

Use a finite directed graph $G$ of actually issuable, reusable **right** lines. A vertex name in a mathematical description grants no action. A slot currently holds $E_{jv}$, initially $v=t$ outside $J$. The current head $v$ is public, for instance by the location of the socket. Its other end is opaque except for a specified set $P$ of permanent candidate endpoint tests. With $v$ public, testing $i$ reads whether $j=i$ when $v\ne i$. When $v=i$, $j=i$ is already impossible. Write $U=J\setminus P$.

A command $E_{ab}$ succeeds exactly if $v=a$ and $j\ne b$, and replaces the line with $E_{jb}$. Refusal is observable. No path, elapsed count, prior answer or hidden name is supplied at a later cut. Only enabled updates move the head. A live interrogation may stop at a refusal. We compare available tests first, then ask about running them on one specimen. Prefixes, arbitrary reversal, composite macros, directly reading the host's line tuple and reading proof certificates would change the interface. Include macros in $G$ if they really are issuable. In the full source language every available named port with endpoint read access belongs in the probe budget.

### Local theorem

At a fixed head $v$, among the feasible untested tails, **each reachable candidate is a singleton and all unreachable ones form one class**. Consequently all constituents are forced iff at most one untested candidate is unreachable from $v$.

Indeed a legal proposed walk succeeds throughout iff it avoids the true tail. Given distinct $j,k$, take a shortest path to either one. Its first encounter with the pair refuses on exactly that member. If neither is reachable, every walk has the same result on both, including the first refusal. Mismatched commands add no information. Thus the shortest separating depth is exactly the smaller of the two directed distances. This also proves minimality of the reachable-singleton partition under F21–F22. [Lean `atCut`](junction/Shared.lean) proves the two implications for arbitrary graphs.

This computation gives a **weakest incidence test** for a wider class of exteriors. Allow a population of simultaneous configurations with many separately addressable slots, public heads, possibly different menus, unknown nuisance choices, and no operation between slots. For each slot replace its actual tail by its name if directly testable or reachable, and a single blank otherwise. Keep the public data. A vanished junction is forced exactly when no two configurations with different junctions have equal resulting tuples. A different coordinate supplies a separating experiment. Equal tuples simulate every adaptive interleaving by the local theorem. This allows distributed constraints, including cases where no slot literally holds $j$. With correlated actions or hidden heads the quotient must be recomputed. For instance two different heads with no enabled command and no reads need not be distinguishable. There is no unconditional least physical attachment in F14–F22.

## 3 · One specimen and every later cut

Let $m=|U|$. The following exact conditions apply to the single incident slot above.

| Task | Necessary and sufficient | Minimum extra permanent single-port probes |
|---|---|---|
| Separate by possible continuations | $a\ge m-1$, where $a$ counts reachable members of $U$ from $t$ | $\max(0,m-1-a)$ |
| Identify in one run without resetting | $w\ge m-1$, where $w$ is the largest number of different members of $U$ visited by one walk from $t$ | $\max(0,m-1-w)$ |
| Identify by available continuations at every reachable cut | At most one unprotected member at each reachable sink component, defined below | Formula below |

For one run, take the branch on which every attempted new candidate permits passage. Mismatches refuse for everyone and may be removed. Each step excludes at most its destination. Before the final possibility is determined the surviving possibilities share the same route. Conversely follow a walk meeting all but one, stop at the first refusal, or infer the remaining name. In a finite graph $w$ is the maximum path weight in the acyclic graph of strongly connected components from the starting component, weighted by number of candidates. Inside each component one can tour its candidates and still reach the chosen exit. The two cost formulas follow by placing probes on all but one missed name. A star with spokes to two of three candidates and no way out separates all three counterfactually. After either live success two are stranded. This requires at least three candidates since a single separating test solves a binary choice.

For persistence let $\mathcal S$ be the reachable terminal strongly connected components of $G$. Put

$$
D_j=\{C\in\mathcal S : j\in C\ \text{or every path from }t\text{ into }C\text{ passes through }j\}.
$$

**Shared-Junction Preservation Theorem.** The actual junction is forced at every reachable cut, without retaining the route, iff

$$
\forall C\in\mathcal S,\qquad |\{j\in U:C\notin D_j\}|\le 1.
$$

*Proof.* A collision at $v$ requires distinct untested $j,k$, a path from $t$ to $v$ avoiding $j$, another avoiding $k$, and no path from $v$ to either. Extend both to any terminal component below $v$. Neither candidate is there and both routes still work. Conversely if a terminal component fails the test, both alternatives can enter it, possibly by different paths, and can then reach the **same** vertex inside it. Neither can reach the two exterior candidates from there. Apply the local theorem. This proves both directions. [Lean `allCuts`](junction/Shared.lean) uses the equivalent vertex formulation and proves existence of a terminal component from finite enumeration. A path common to both alternatives is unnecessary. Keeping the earlier commands would weaken the requirement.

Persistence implies a successful live strategy. While two candidates remain, walk toward a nearest one. Either a refusal identifies it or arrival excludes it. Repeat. The converse fails even with two candidates. Take $J=\{q,s\}$, head $p$, actions $p\to q$ and $p\to r$ only. The first tests $q$, the second strands both at $r$. This four-port example is minimal with the original join. With only $p\to r$ even the initial live incidence fails to separate, although one action succeeds in both worlds. The two cases differ in a physical tail that no available continuation can touch.

### Exact price of permanence

Count $h$ candidates in $U$ with $D_j\ne\mathcal S$. Let $b=1$ if two of these proper sets are complements in $\mathcal S$, otherwise zero. The minimum extra permanent single-port probes is

$$\boxed{\max(0,h-1-b)}.$$

Indeed $D_j$ form a laminar family. A candidate in a terminal component protects only that component. If two outside candidates protect a common component, both occur on every simple path to it. Suppose $j$ comes before $k$ on one such path. A path to $k$ avoiding $j$ could use the remaining suffix to avoid $j$ entirely. Thus $j$ dominates $k$ and protects every component protected by $k$. Now any two retained untested candidates must jointly protect all components. Two proper sets can do so only as disjoint complements, and no third proper set can cover with both. Leave all universal protectors, plus a complementary pair if one exists, otherwise one proper protector when available. Probe the rest. This attains the bound. This is a cost in selectable **port tests**. An arbitrary jointly readable code on $m$ possibilities would require $\lceil\log_2 m\rceil$ bits when $m>0$, a different resource.

## 4 · Closing the menu can destroy persistence

In [Bypass](junction/Bypass.obl) take three candidates $a,b,c$ and the path $t\to a\to b$. All later cuts are safe. Failure at the first step singles out $a$, failure at the second singles out $b$, and only $c$ reaches $b$. Now supply the lawful composite $E_{tb}=E_{ta}E_{ab}$ as a command. Both $a,c$ can reach $b$ in **one identical successful command**. All three subsequent actions refuse on both. The head is reusable at this cut and fails to cover the junction. The native `reuse` and `covers` verdicts check these separate facts. Local reachability has stayed constant. The change is the loss of a mandatory intermediate contact.

This yields a sharp design bound with **no permanent probes**. A freely routed path with $m-1$ unit edges suffices if only its individual steps are issued. Fewer cannot even reach $m-1$ candidate destinations. If all legal right-line composites are issuable, each distinct reachable pair gives a direct edge by composing along a simple path. No candidate outside a reachable sink can dominate entry to it. For $m\ge3$ every reachable sink must therefore contain at least $m-1$ candidates, so there is just one. The minimum number of distinct available actions is now

$$ (m-1)(m-2)+(m-1)=(m-1)^2.$$

The sink needs every directed pair among $m-1$ candidates and the start needs direct edges to them. This counts distinct edges even if the start is itself in that component. Take a complete sink on $m-1$ candidates and exactly those entries, omitting the last candidate. This is closed under every noncollapsing composition and attains the bound. It takes only $m$ **generators** for $m\ge3$, a directed cycle and one entry. A strongly connected set of at least two vertices needs at least one internal departure from each, plus entry if the start is outside. For $m=2$ one edge suffices, for $m=1$ none. Precomposing costs and command scheduling are separate. The quadratic count is a menu size, never a memory lower bound.

## 5 · Checks and scope

[Exact audit](evidence/shared-graph.txt) enumerates every loopless directed graph on 2–4 labelled vertices, every subset of noninitial untested names, all permanent repairs, independent continuation refinement and one-specimen search. The four-vertex graphs give 25 cases separating local from live and 1,176 separating live from persistent. Graph vertices here are the continuation network, with extra outer labels available if needed. [Native checks](evidence/shared-native.txt) also verify every one of the 400 ordered pairs of actual five-port lines, 60 enabled, and [Lean output](evidence/shared-lean.txt) lists dependencies. The finite tests are controls for the proofs. Neither a scheduled action nor a physical supply of incident lines is derived. A quiescent system obeys every stated conditional rule.
