# What does a distinction force?

**A changed reading can certify that a sequence of contacts had to occur. It can even certify their order. The same reading can leave the first contact open.** A bare distinction is weaker evidence than a change to a reading.

[Try the two tables](index.html) · [See the three native programs](#native-programs) · [Check the proofs](#verification)

Here is the most important correction to the earlier discussion. We repeatedly asked whether a positive comparison must lead to another one. That mixes three questions. What has already happened? What must have happened for a particular change to be visible? What will cause the next interaction? Obelisk gives strong answers to the first two. The third still needs an account of what can act and what is enacted.

## 1. Start before the five assumptions

[F1](../active-existence/sources/spec/F1.md) supplies available items. They can be specified entirely through relationships. [F2](../active-existence/sources/spec/F2.md) supplies reciprocal comparison, a silent diagonal, and a positive witness. The [adopted reading](../active-existence/sources/PREMISE-LEDGER.md) says a positive comparison **was performed**. We owe at least one occurrence. Turning that into a statement about every positive entry of every comparison table would add a universal quantifier.

A query can cause a computation relative to an argument under [D1](../active-existence/sources/spec/D1.md). The core grammar in [D7](../active-existence/sources/spec/D7.md) has input, other and paid change. Recovery is an external judgment. The existing comparison dictionary supplies compare, produce, turn, covers, force and compile in the programs here. No new language construct or scheduling rule is used.

Write B for comparison and + for XOR of profiles. [F4](../active-existence/sources/spec/F4.md) and [F8](../active-existence/sources/spec/F8.md) give

    B(x,x) = 0
    B(x,y) = B(y,x)
    B(x,y+z) = B(x,y) XOR B(x,z).

The native example starts by specifying a positive production as its first act. F2 alone does not require retaining a product. For B(a,b)=1 the expression p = produce(a,b) has profile a+b. Both B(a,p) and B(b,p) equal 1. Those are two exact answers to named questions. There is no count of invocations in those two equalities.

### Examine each assumption

| Earlier assumption | What survives first-principles scrutiny? | Consequence |
|---|---|---|
| Existence is independent of interaction | F1 makes no metaphysical claim about unobserved objects. Grant even the stronger reading in which our example begins with the performed relation itself. | One event is already given. Its existence proves nothing universal about another event. The participants in the examples can be described entirely by their relations. |
| Persistence is independent of distinction | A meaning is its comparison profile. An occurrence has a trace. An F22 state is distinguished by its answers to observable continuations. These three identity tests can disagree. | Even on a fully relational account, preservation of a meaning may coexist with different origins. The calculations below require no invisible object enduring between calls. Following a particular output as the next input is explicit in the supplied derivations. |
| An expression is separate from its evaluation | Grant that forming each positive production in the example enacts it immediately. A completed construction then includes all of those acts. | This fixes the acts in that construction, including the order given by its text. Evaluation of a supplied expression gives no instruction to form a particular successor. |
| Several possibilities exist before selection | We can audit two single, completed derivations separately. No bank of simultaneous futures is required. [F15](../active-existence/sources/spec/F15.md) asks whether equality of one record entails equality of the requested answer. | Even if exactly one history occurred, its endpoint can fail to tell us which one. A fixed deterministic present-only selector gives the same answer on the same present. The examples do not put conflicting decisions into one selector. |
| Structure and process are fundamentally separate | For an ordered development, its internal comparison geometry and the geometry of the changes determine one another exactly. Section 5 proves this in both directions. | We can describe the process relationally. An order already encoded by an indexed structure is evidence supplied to the calculation. Recovering that order cannot by itself explain why the development began. |

[F13](../active-existence/sources/spec/F13.md) distinguishes the profile of a query from its derivation, including textual order. Reading I gives a performed construction a new item even when the profile is old. [F20](../active-existence/sources/spec/F20.md) gives ordered finite traces. An endpoint of a finite record proves no permanent cessation. [F21](../active-existence/sources/spec/F21.md) and [F22](../active-existence/sources/spec/F22.md) give Q(ha)(t) = Q(h)(at). The update takes a as an argument. Future equality quantifies over probes and does not require actual performance of all probes.

## 2. The information carried by a change

For this section use the [F18](../active-existence/sources/spec/F18.md) turn on a currently followed target x, with a specified actor m. A positive contact is a hit. On a hit, turn(m,x) and produce(x,m) both give x+m. On a miss, the turn leaves its target alone. Silent produce has different semantics. The results permitting misses use turns.

For each supplied reading r,

    B(r,T_m(x)) XOR B(r,x) = B(m,x) AND B(r,m).

The right side is native change applied to the two comparison bits. Both comparisons have to hold for this particular reading to flip. On a witnessed flip by one turn, the actor's row must therefore reach both ends.

For any finite turn history from x to y, deleting the silent turns and XORing all positive actor occurrences gives

    sum of positive actors = x + y
    B(r,x) XOR B(r,y) = XOR of B(r,m) over positive occurrences m.

[Balance.lean](Balance.lean) proves both identities, allowing repetition, silence and cancellation. Every intermediate target occurs twice in the sum of successive differences and cancels. At fixed x, equal endpoint rows are equivalent to equal combined actor rows. This conclusion also works in a degenerate dictionary, where different vectors can have the same readings. A changed bit requires an **odd** number of positive occurrences that hit its probe. An unchanged bit is consistent with zero or an even number. The sum measures the net change on this target. It does not describe the composed operator on other targets.

## 3. Exact selection inside the history

Take a supplied collection M of actor profiles. There is no universal M declared here. Draw an edge between two profiles when they compare positively. By a route from x to r we mean

    x — m₁ — m₂ — ... — mₖ — r       k ≥ 1, each mᵢ in M.

The end probes serve as roles. A direct edge x—r alone would certify a reading already present. To explain a change we require at least one intervening actor. A route may repeat vertices.

**Theorem.** A change to the r reading can be made by a sequence of positive turns from M exactly when a route exists. Moreover, every turn history making that change contains a route in order among its actual positive occurrences. Conversely any route contains a subsequence which, executed from x, consists entirely of positive turns and changes r.

[ReadingPath.lean](ReadingPath.lean) proves the two extractions, including for a preassigned order of candidate positions. For the forward proof, follow an actual occurrence that changed r. If its actor originally hit x there is a direct route through it. Otherwise a previous positive occurrence had to turn its reading on. Repeat on the shorter prefix. For the converse, consider a route starting with a followed by b. If a already hits r, it suffices. If b already hits x, skip a. Otherwise a turns b on and preserves the r bit, so continue from x+a. This prunes shortcuts. Running every actor of an arbitrary route may fail.

**Therefore a particular actor is necessary somewhere exactly when every route passes through it.** The statement applies to an entire class of actors as well. More strongly, any prescribed ordered subsequence occurs among the hits of every successful history exactly when it occurs in every route. Both directions use the extractions and transitivity of subsequence. [Necessity.lean](Necessity.lean) proves this for every property preserved by inserting additional occurrences. Check existence first to avoid vacuous necessity.

### A concrete forced order

In [Chain.obl](Chain.obl) start with p = produce(a,b) and consider turns by c,d,g,t. The relevant edges are

    t — p — c — d — g — r

Only g can flip r. At the start g is silent. Only d can turn it on among these actors. The first positive d needs c, since g cannot have been activated before that first d. Thus every success contains positive c, then d, then g. The theorem covers repetitions, intervening actions and misses. No assumption about efficiency or fairness enters.

    p = produce(a,b)
    pc = produce(p,c)
    pcd = produce(pc,d)
    pcdg = produce(pcd,g)

The program also checks t,c,d,g. Both developments reach r=1. Their first positive actors differ. In c,d,g,g the second g undoes the flip. The required order is necessary and by itself insufficient. [LinksFive.lean](LinksFive.lean) binds the general result to the generated dictionary and proves the ordered requirement for arbitrary finite histories on these four actors.

### What about the very first act?

Suppose success is a predicate G on the endpoint, the menu M is reusable, positive turns can be repeated with no length bound, and some successful word exists.

* Every successful word is nonempty exactly when G is false at the start. Otherwise the empty word succeeds.
* A particular m can start a successful positive word exactly when it is in M and hits x. For sufficiency, prefix a successful word with m,m. Self-silence preserves the second hit and the second turn restores x.
* A specific first actor is forced over **all** successful words exactly when the goal initially fails and that actor is the sole positive option. To ask about a row instead, require all positive options to have that row.

These are theorems about words. A particular deterministic controller need not choose a detour. Reversing two turns restores the target profile. It need not restore a ledger, budget, permissions, or state in a history-sensitive formulation.

### When an entire order is unique

[SingleOrder.lean](SingleOrder.lean) separately audits a supplied list of distinct actor profiles, **if each must be used exactly once and positively**. A specified order is the unique successful permutation exactly when the starting profile hits just the head and the actors in sequence form a path with no extra edges. Equivalently the sole actor that hits at each stage is the next among those still unused.

Sufficiency follows by peeling off the forced head. For necessity, a unique order has a unique suffix after its first act a. By induction that suffix has a sole hitting head at each stage. Suppose some suffix actor already hits the old x. Take the prefix of the suffix through the first such actor. This prefix can be performed backwards from x. The proof in reverse_prefix establishes that both x and x+a have odd total comparison with this prefix. Thus a has even total comparison with it, so a remains positive afterwards. Moving a behind that reversed prefix preserves the profile needed by the remaining suffix and gives a different positive permutation. This contradiction proves uniqueness forces the path. The condition on using a supplied list is a question we can ask, never an execution rule.

## 4. Remove the restriction on who can act

[AccessTest.obl](AccessTest.obl) uses the **same** table, same p and same desired endpoint as Chain. Supply one more expression as an actor.

    z = other(c,other(d,g))
    direct = produce(p,z)

B(p,z)=1 and B(r,z)=1. The result is exactly p+c+d+g. No individual turn by c, d or g occurred in that one-step derivation. The expression for z still contains all three ingredients. [AccessLinks.lean](AccessLinks.lean) verifies equality of the two input tables and endpoints and distinguishes the new actor row from all four earlier ones.

There is a general reason. Suppose x and actor a hit and y=x+a. Then

    x  — actor a →  y
    x  — actor y →  a  — actor x →  y

Both replacement steps hit. The three profiles x,a,y are pairwise distinguishable because each pair compares positively. On the original two-port triangle this is p to a by b, or p to b by a and then to a by p.

**Removal theorem.** With all profiles available as actors, pick any one comparison row to avoid. Every finite turn word of length L has a positive replacement of length at most 2L with the very same endpoint and no actor of the chosen row. The result also holds for any supplied menu containing x and closed under sums of positive pairs. Drop silent turns. At each occurrence of the forbidden row substitute the two acts above. Induct on the remaining word. [RemoveActor.lean](RemoveActor.lean) proves this including the bound.

The quantifiers matter. One specified row can be removed at a time. This preserves the endpoint, allows the forbidden row as a target or intermediate result, and may change the derivation. Using y as an actor requires it to be available. F4 makes a query expressible. [F12](../active-existence/sources/spec/F12.md) places available interactions in the formulation. No unrestricted access, nor any specific restriction, has been inferred. This is the point at which that distinction changes the mathematics.

## 5. Can the structure itself be the process?

Take an already ordered sequence of target profiles X₀ through Xₖ. Define mᵢ = Xᵢ + Xᵢ₊₁. This is the change at position i. If the step is a positive turn then its actor must have this row. A silent step has zero change and the silent actor need not have zero row. There is no clock in the indexing.

Let Gᵢⱼ = B(Xᵢ,Xⱼ). Four corners of the recorded comparison table give

    B(mᵢ,mⱼ) = Gᵢⱼ XOR Gᵢ₊₁,ⱼ XOR Gᵢ,ⱼ₊₁ XOR Gᵢ₊₁,ⱼ₊₁
    B(X₀,mᵢ) = G₀,ᵢ XOR G₀,ᵢ₊₁.

A fixed probe's readings can likewise be differenced. Conversely Xⱼ = X₀ + m₀ + ... + mⱼ₋₁ reconstructs every comparison from those data, using B(X₀,X₀)=0. [PathRead.lean](PathRead.lean) proves an exact equivalence for *any* number of positions and any chosen family of fixed probes. Two records agree on the full ordered target comparison table and fixed readings exactly when they agree on the change comparison table, initial-to-change comparisons, and fixed readings of the initial profile and changes.

This resolves an ambiguity in the fifth assumption. A relational structure can encode exactly what the succession of changes encodes. Both descriptions include the positions. Neither operation invents a next position. For any positive alternatives a,b at x, a fixed r distinguishes the two next targets exactly when it distinguishes a from b.

### Test even the internal comparisons

[TwoDerivations.obl](TwoDerivations.obl) starts with the same positive production on both sides. All subsequent calls hit and use the preceding product.

    p = produce(a,b)
    pc = produce(p,c)
    u = produce(pc,d)

    pd = produce(p,d)
    v = produce(pd,c)

The last two lines begin the second development at p. The .obl file places both developments in one comparison test. These are two specified derivations with one starting record. There is no execution-order ambiguity within the source.

| Development | Start (e,f) | Middle (e,f) | End (e,f) |
|---|---|---|---|
| c then d | 10 | 00 | 01 |
| d then c | 10 | 11 | 01 |

The complete final profiles agree. Even the entire 7 by 7 table of comparisons among the roles a, b, p, first actor, middle, second actor, end agrees slot by slot. The identities of fixed named inputs are extra information relative to that table. A comparison of the middle against e or f recovers which actor went first. The e,f probes belong to the same dictionary.

The native compile checks on p, pc, pd, u give two future classes for f alone and four for the pair (e,f), using both turn labels. F22 is always relative to its observations and continuations. This experiment does not assert equality of the full ordered F20 traces.

Within each observed development the next actor label is recoverable from its own present readings. At the common p the answers in the two developments differ. The two observed records therefore cannot be combined into one deterministic choice on that same present. This respects the present-only condition and supplies no new selector.

## 6. Consequence for A1 and A2

* **Occurrence.** The adopted witness supplies one actual positive comparison. A changed reading after that witness, if accounted for by F18 turns, forces further positive execution. A demanded endpoint different from the start requires at least one step in any success. The demand itself and achievement are separate matters.
* **A1.** The algebra specifies the action of a given turn. Which expressions may act on which targets matters even when their meanings are already expressible. The register leaves that in the formulation.
* **A2.** Conditional on the set of usable actors and a change, geometry can select indispensable actors and precedence. With unrestricted profile access the exact net contribution survives, while any one named actor row can be avoided. In the reusable positive-turn model the first choice for an endpoint goal is fixed only when there is just one eligible choice and the initial state misses the goal.
* **Still open.** Does the original definition of a performed interaction itself restrict later usable arguments, or supply a change that must occur? [D6](../active-existence/sources/spec/D6.md) explicitly leaves autonomous execution dependent on a law and a selector. [F22](../active-existence/sources/spec/F22.md) labels self-enactment open. Nothing here adopts a clock, simultaneous possibilities, repetition requirement, cost minimizer, anonymity principle, fairness condition, or a mandate to preserve a particular bit.

## Native programs

| Program | Judgments | Native result | Generated proof after import removal |
|---|---:|---|---|
| [Chain](Chain.obl) | 19 | [JSON](evidence/Chain.json) | [Lean](evidence/Chain.lean) |
| [AccessTest](AccessTest.obl) | 19 | [JSON](evidence/AccessTest.json) | [Lean](evidence/AccessTest.lean) |
| [TwoDerivations](TwoDerivations.obl) | 25 | [JSON](evidence/TwoDerivations.json) | [Lean](evidence/TwoDerivations.lean) |

## Verification

[Commands and exits](evidence/commands.log) · [Full replay log](evidence/verification.log) · [Proof hashes](evidence/results.json) · [Exhaustive audit](evidence/audit.json) · [Page tests](evidence/page.log) · [Manifest](MANIFEST.sha256)

All 63 native judgments passed. Each single prove/refute inversion failed at precisely its own index. Lean 4.36.0 checked 88 certificate dependency reports and 52 supplemental theorems across eight modules, with no proof placeholders or additional axioms. The dependency lists contain only subsets of propext, Classical.choice and Quot.sound. The existing isolated evaluator uses the collection's obelisk-core stand-in. The three raw certify commands exited 2 on the absent StandardComplexity module. The verifier removed exactly its unused import and checked the resulting sources. Both versions and all three error logs are retained. This is a check against that dictionary and replay environment.

[Independent audit](audit.py) enumerates all symmetric silent-diagonal actor tables and opening bits through five actors, testing 3,957,138 permutations. It compares finite reachability with connectivity, including all subsets of the menu, in 266,376 instances through four actors. It checks the replacement identity on 483,054 positive ordered pairs through dimension five. The [page test](test_page.py) checks 343 words at each of two screen widths against the native table, including actor availability and observation changes.

### Replay

The archive includes the prior [participation package](../participation/README.md#replay) unchanged. This local supplement uses research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa on base 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The source ledger and specs linked above are copied in the earlier package. Its ZIP SHA-256 is a28c11a0c49b3063c09a7eab1ed3a3e6295d573ba80d8a3d314c0d7748286816. Follow the preceding replay through fixation. Use Python 3.12 and Lean 4.36.0 on PATH. The last command requires Playwright and Chromium. From five/ run the following, using a fresh destination for verify.py.

```sh
sha256sum -c MANIFEST.sha256
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/five/replay-fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified"
python -B audit.py | diff - evidence/audit.json
python -B test_page.py | diff - evidence/page.log
```
