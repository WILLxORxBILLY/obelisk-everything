# Obelisk · From a distinction to a continuing computation

**Consolidated design and research report · 20 December 2026 · Private working edition**

[Interactive report and experiments](index.html) · [Decision register](Decisions.md) · [Proof and coverage record](Evidence.md) · [Dependency database](ledger.sqlite) · [Previous interactive studies](../obl-reconciliation-20261220/index.html)

## 01  The decision that unifies the system

**Let a formulation say which differences must survive, which differences may be revealed, and which future operations must remain possible. Compile the smallest adequate record, inquiry and release for that formulation whenever the finite problem is tractable. Return a witness or a precise obstruction.** A live expression carries the formulation and its unfinished work forward. Its history supplies evidence of what actually happened.

Here is the decisive example. An expression wants to learn one hidden comparison. Two sequences of two contacts both answer perfectly. Each reveals only the answer. Each costs two requests. One leaves the left contact available in every possible world. The other leaves the right contact available in every world. If the promised next use is the left contact, only the first sequence works. If the promise is the right contact, only the second works. A commitment about tomorrow determines an action today. Without it, inventing a priority would insert a preference into the mathematics. The worst-case price of the same bit is **two requests** to answer, **three** to keep both contacts ready, and **six** to restore the original frame.

This is [task 85](Futures.obl), calculated in the language and checked in [Lean](FuturesCheck.lean). In the same bank, 23 apparent ties come from commuting preparations. These cases show exactly why **value, disclosure, order and continuation need different equality tests**.

| Question | Disposition |
|---|---|
| What is primitive? | Use the authored query calculus on supplied, aligned observations. Keep the comparison model, action law, resource model and progress obligation explicit. |
| What is an expression? | In the live system, one private continuing AI session. Inside it, many typed terms and many occurrences of them. A fork is a new participant with declared ancestry. |
| What does A1 determine? | With full comparison preservation and no additional reference beyond the actor, exactly identity or the actor’s turn. Nontriviality selects the turn. Admission, order and occurrence require more. |
| What does A2 determine? | Derive the set of actions that can meet an accepted obligation. In the exact public binary setting, any successful inquiry has a common preparation and one decisive split. |
| What do we implement? | Executable semantics in `.obl`, a pinned Rust compiler and evaluator, an independent Lean checker, a narrow event interface and a private journal with rebuildable projections. |
| What does “forever” mean? | A chain of verified transfers preserving specified abilities, rights and unresolved obligations under an explicit failure model. No finite record guarantees every future use. |

In this same example a complete visible answer still leaves four possible continuing states per answer. Under reversible requests, the transcript together with the final state preserves exactly the initial behavioral distinctions. If the device disappears, resumption costs two private bits beyond the answer, provided they could be acquired. [The general proof](Conservation.lean) connects interaction to the storage guarantee.

This edition supersedes the earlier **recommendations** where they conflict. It preserves the evidence and its original scope. The principal revision is to decision 04. Splitting the largest uncertainty first can optimize the wrong question. A blanket tie veto can stop work even when all the tied preparations implement one partial order.

## 02  The irreducible starting point

The instruction that “the dualities emerge” is a demand on an explanation. To start an actual calculation we must supply a domain, what can be probed and how outcomes are distinguished. Even the choice to represent outcomes by two values is a premise. Unknown, absent, refused and false must remain distinguishable whenever an interface can tell them apart.

The [ArkenOS register](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv) and [role-by-role comparison](../obl-settlement-20261220/authority/Authority.md) settle the relevant chronology. At [the author’s D7 turn](/Users/will/ArkenOS/qntm-oblsk/.arkenos/exports/elemental-foundations-transcript/transcript.txt:239), execution and selection need justification beyond the query language. Optimus supplied the A1/A2 labels and a specific deterministic proposal in the next block. F18–F22 develop turn, crossing, trace and state. **F23 and F24 remain withdrawn.** The stronger self-enactment statement is explicitly open in [F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md).

The historical arc matters. The [October decisions](../obl-reconciliation-20261220/joined/rulings.tsv) distinguished content from expression relative to a reference, ordered moments from an independent time axis, and a theoretical agent from operating-system machinery. The earlier geometric and feedback programs proposed ways to prepare, compare and change a system. Claude records two expressions meeting, changing and remaining two. Cursor and Grok preserve overlapping copies of the commitment to programming a language. Gemini narrows the live expression to a continuing private session. RECOVERY rejects a global scheduler. [PLAN](/Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T23-54-19-01a29203-e7d8-72b0-a291-3d4eaa6bb09e.jsonl:17079) requires that what happens inside an expression be `.obl`. These are compatible once we separate the mathematical term, the persistent participant, the hardware or service that enables contact, and the occurrence that records it. [Timeline and primary links](../obl-reconciliation-20261220/Blueprint.md) · [Claude](../obl-reconciliation-20261220/claude/CLAUDE.md) · [Cursor](../obl-reconciliation-20261220/cursor/Cursor.md) · [Grok](../obl-reconciliation-20261220/grok/Grok.md)

The two v8 threads serve different functions. [Rust and Lean feasibility](codex://threads/01a288cc-d32f-75f3-a792-fdf4486cb123) takes the blueprint through cost corrections, a 209-definition reference, radical reduction, memory objections and shared ports. [Reduction to foundations](codex://threads/01a289f0-00d6-74c3-a43b-8905d026f5dc) restores mathematical conditions and exposes the implementation-to-proof boundary. Preserve the chronology of the [earlier reconstruction](../obl-blueprint-20261220/Blueprint.md). In particular, a causal dependency graph provides no scheduler, a noninvertible symmetry provides no general undo, and equal one-time statistics do not imply equal multistep responses. The reversible results below identify exactly where an inverse is used.

### The calculus

For an ordered domain X and supplied Boolean probes, the semantic core of [D7](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) is

~~~text
q ::= input | other(q,q) | change(q,q)
other(p,q)(x)   = p(x) XOR q(x)
change(p,q)(x)  = p(x) AND q(x)
R → Q           iff every x,y in X with R(x)=R(y) have Q(x)=Q(y)
~~~

The last line defines the external judgment `recover(R,Q)`. It admits an exact constructive test on a finite attained table. Group rows by R. If any group has two answers, exhibit the least disagreeing pair in declared row order. Otherwise assign that group its unique answer. This proves equivalence with existence of a decoder on the attained records. An infinite or implicit domain needs a proof or a separate decision procedure. There is no observation in a vacuous case table.

In F1–F8, start with a symmetric, self-silent comparison M and allow recursive XOR of profiles. On a positive pair a,b the two rows restricted to a,b are 01 and 10. Together with their sum 11 and self-sum 00 they give all four readings. The names attached to each reading depend on the frame. The 11 here is local to those two tests. It gives no universal constant on an arbitrary domain. Fusion is pointwise XOR, so zero, cancellation, commutativity and associativity follow on profiles.

For m generators, the full comparison profile of coefficients x is Mx. Equality means that x and y differ by a member of ker M. Thus the generated comparison space is V = F₂ᵐ / ker M, with B([x],[y]) = xᵀMy. The form descends by symmetry, is alternating by cancellation, and separates vectors by construction. At rank r there are 2ʳ profiles. This construction requires no chosen metric, physical clock, orientation or energy. A label inhabiting a profile, an operation able to prepare it, and a recorded instance are further evidence. Extend three mutually unequal labels by a fourth. The sum of the first two initially agrees with the third and then differs on the new probe. An equivalence must name its observation domain.

### One test, two directions

F9–F17 supply the nonlinear extension, formulations, derivations and preservation. Keep [F12](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) intact. Use **X** for possible cases, **S** for available resources and probes, **T** for the target, **A** for allowed constructions, **C** for cost. Attach **E**, an explicit equality and observation contract, as an edition proposal. For a live task bind the owner, relevant future requests, grants, permitted failures, losses and public fields as well.

| Interface | Required preservation | A counterexample looks like |
|---|---|---|
| Representation | R → Q | Same record, different answer |
| Computation | Supplied inputs determine the result and an allowed term realizes it | A missing input, or an AND target outside an XOR span |
| Continuing state | Equal state implies equal replies and legality after every licensed future word | A common continuation separates two histories |
| Audience | (prior, message) → answer and (prior, answer) → message | A missing answer or an extra distinction |
| Action | One observation-based strategy works across every world still possible | Each world has a move but there is no shared viable move |
| Proof | The bound theorem entails the exact interpretation under the stated assumptions | A valid theorem about a different parameter, carrier or direction |

The first four rows use equality of observations directly. For the last two, preservation supplies necessary tests. A construction and a valid inference are still needed. This prevents the same word “recover” from silently assuming computability, physical access, permission, truth or progress.

## 03  A1 · What can happen

**Separate applying a query, transforming a target, admitting an encounter and making it occur.** Once the query and input are given its value follows. A comparison answers a question about the pair. A positive value alone supplies neither a right to act nor a schedule.

### A stronger classification of interaction

The [previous argument](../obl-a1-a2-derivation/Findings.md) assumed in advance that a target could only stay put or add the actor. That restriction can be derived. The replacement hypothesis is an explicit symmetry requirement. It has independent content.

Take the separated alternating comparison space above, a visible actor a with B(a,z)=1 for some z, and a total transformation F of the targets. Require preservation of B between **every pair** of targets. Require F to commute with each comparison-preserving involution that fixes a. In words, if we change coordinates in a way that leaves the distinguished actor and all comparisons intact, the rule cannot secretly depend on a second distinguished object. Arbitrary permutations of the original labels may give a much smaller symmetry group. The hypothesis concerns the whole generated space.

**Theorem.** These two conditions hold exactly for identity and

~~~text
T_a(x) = x + B(a,x) a .
~~~

No linearity of F, local form, finite dimension or previously enacted turn is assumed. [Lean equivalence](Rigidity.lean) · [Axiom record](Rigidity.log)

1. Preservation and separation make F injective. For any c, the mathematical map T_c is an involution preserving B. Expanding gives two identical cross terms, which cancel, and B(c,c)=0. These are symmetry tests available in the proof. No agent has to execute them.
2. When B(a,c)=0, T_c fixes a and commutes with F. Injectivity implies that T_c fixes x exactly when it fixes F(x). Therefore B(x,c)=B(F(x),c) for every c silent to a.
3. Choose z with B(a,z)=1. Every other nonsilent c has c+z silent to a. Apply the equality there. The difference between the two profiles is a single bit f(x)=B(F(x),z) XOR B(x,z) times the profile of a. Separation gives F(x)=x+f(x)a.
4. Substitute this form in preservation. One obtains f(x)B(a,y)=f(y)B(a,x). Setting y=z gives f(x)=f(z)B(a,x). The bit f(z) chooses identity or turn. Both commute with the required symmetries. A preserving involution is onto and respects addition by separation, proving the converse.

If a is silent to everything in the separated space the same fixed-point argument with every c forces identity. Before quotienting, a hidden radical component can change undetected. If only B(a,x) must survive, x and x+a always give the same actor comparison. If a second reference c is available, T_c can supply a different preserving transformation. If preservation is dropped, the constant map to a respects the stated symmetries. These countermodels locate the real assumptions.

### Crossing, admission and occurrence

**Nonidentity for a visible actor** selects the turn under those hypotheses. It is effective exactly on positive comparisons. To move a past x while retaining the ordered product of turns, the new front turn must be T_a T_x T_a⁻¹ = T_{T_a(x)}. Choosing the label T_a(x) gives the F19 forward crossing (T_a(x),a). Identifying a specific representative needs faithfulness or a convention. A silent F19 crossing swaps the ordered slots. The guarded law used below refuses silently paired motion and returns zero with both slots unchanged. These are different operational choices. An admitted reading can also report success without changing the measured object.

For first-edition live encounters use an immutable causal cut. An offer declares actor, recipient, orientation, capability, law version, port type, multiplicity, cost, field access, visible refusals and validity at both heads. Check authority, assent, preparation and compatibility on that cut. A sender asserting a known value must have a nonempty support on which it is constant. A measurement instrument may instead lawfully acquire a fresh result. Reserve consumed resources, revalidate at commit and issue one atomic local revision per affected owner under the selected protocol. Record conflict, denial, silence and provider failure separately. A research method that needs simultaneous multi-owner commit owes a protocol for that stronger property.

Keep all comparisons, maps and grants fixed. A service receiving no invocation can remain idle. Invoke it once and it can make an admissible transition. The static premises have the same truth values in both histories. Even a rule saying a transition exists at every point does not assert its occurrence. **A1 gives a conditional transition. Progress needs a further commitment.**

## 04  A2 · When a choice follows

My answer to the previous turn’s question about **cause** is to distinguish a stored question from an accepted live obligation. A stored question is a capacity. Create a standing obligation only through an authorized event. Under that obligation, an unresolved question with a certified finite continuation must be served while its assumptions hold. This is the smallest progress rule I recommend adding. It is a design decision. A rule requiring all questions everywhere to pursue their own answers would create obligations from quotation, speculation, mutually incompatible goals and unaffordable tasks.

### Derive a policy before optimizing it

Let C contain the worlds with the same present permitted view. Track the original world alongside its current state whenever the question concerns the past. Include the remaining budget, commitments, grants and required final capabilities. A prescribed single act must lie in the intersection of the successful menus across C. Knowing that each world has some successful act changes the quantifier order and is insufficient.

For finite inquiry, initialize W₀ with classes where a common decoder can return the required answer now and the final conditions hold. To form Wₖ₊₁ keep Wₖ and add classes admitting an action which

1. is legal across the class and within budget,
2. respects all present disclosure, execution and future-use constraints, and
3. takes **every attainable reply** to a class in Wₖ after updating both the physical state and the permitted knowledge.

Necessity follows by cutting off the first step of any valid bounded plan. For sufficiency attach the winning continuation for each observable reply. The least k is the worst-case reply depth under unit price. Inductively selecting a rank-decreasing act terminates within that many steps **if execution actually services each step** and the environment honors the contract. For weighted cost change the recurrence. For potentially unbounded recognition, failure of a truncated search means only that no plan was found within that bound. A finite closed search can certify impossibility.

An accepted obligation plus a unique viable first act forces that choice. Several viable acts leave a set. Merge orders only under a proved interchange law for the selected observations. A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation. On a finite orbit a fixed representative suffices by transport. If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict. If waiting is allowed, make it explicit. If progress is required and no plan exists, record an unmet obligation. Abstention does not discharge it.

A counterexample to the previous scoring default fits in four worlds. Given two independent bits, a request for their parity and a one-reply budget, each individual bit and a parity instrument split the worlds evenly. Only the parity instrument answers the question. It must actually be available. If two replies are permitted the two individual probes suffice in either order. [One-reply source](../obl-a1-a2-derivation/Decision.obl) · [Menu-dependence counterexample](../obl-reconciliation-20261220/live/Pair.obl)

### A public binary inquiry has a forced form

Fix one prior class and an unresolved binary answer q about the original world. Suppose the available instrument at each declared action deterministically returns a bit and updates state. A finite strategy sees only its previous replies. The reader sees the whole request/reply sequence and its end. Require recovery and no further distinctions within an answer class. Legality must hold throughout the reached branch.

**Theorem. A successful strategy exists exactly when there is a finite common sequence of legal requests with constant replies over the surviving worlds, followed by one legal request whose reply is q or its complement.** The preparatory requests may change every state. They must do so without separating any worlds in the class.

Before the first varying reply every request is common. If all replies were constant the two answers could never be distinguished. At the first varying reply, any separation of equal-answer worlds would already be a permanent difference in the transcript. Two answer classes and two possible replies force either the answer or its complement. Conversely stop at such a request and decode it. [General Lean equivalence](First.lean) · [Axiom record](First.log)

This is stronger than the one-reply result. It covers state changes and arbitrary finite adaptive strategies. Deterministic requests and stopping are reconstructed from the reply list in the proof. Time, variable prices, sender identity, explicit denials and external traces require additional observations if exposed. With a required postcondition you may have to continue after learning the answer. With more answers the first split can be any permitted partition of those answers. With private intermediate observations the restriction is much weaker.

**Practical effect.** A policy that refuses every request with zero immediate information gain can reject every valid first move. The complete strict strategy for task 30 obtains three predetermined replies before learning its one bit. Progress here is decreasing remaining work, even while the uncertainty about the answer stays exactly the same.

## 05  A locality law for visible inquiry

Use the following specific A1 law. A site holds a formal binary vector. Request an oriented edge with source x and target y. Return B(x,y). On zero leave both unchanged. On one replace the ordered pair by (x+y,x). Three positive applications restore the pair. The guard is the observed bit even if the entire displayed comparison table happens to be unchanged. Distinguish the observation, its effect on formal vectors and its projection into a table.

### When the interior is private

For a chain of ordered slots, start with singleton intervals. Merge adjacent intervals when some original cross comparison is one. Repeat to stability. The finest stable partition and the full within-block forms are the **exact state for all finite words of these guarded requests**. Consecutive blocks are mutually silent. Remote entries can be discarded for this interface. Order independence follows because every proposed merge stays inside every stable partition. The nontrivial necessity direction uses the spanning property of attainable endpoints of solid frames to expose any retained difference. [All-length argument](../obl-settlement-20261220/contacts/Theorem.md) · [Endpoint proof](../obl-settlement-20261220/foundations/EndpointSpan.md) · [Second derivation](../obl-settlement-20261220/inquiry/tree.md)

If the adjacent comparisons alone are initially known, every other entry is free and one original chord is requested, an unrestricted private adaptive inquiry succeeds exactly when there is at most one silent adjacency between the endpoints. With two silent cuts, set all other unknowns to zero except the remote requested chord. Varying that chord cannot enable either cut. With at most one cut the two sides can be prepared internally and their endpoint bases tested. The inverse operations restore the frame as needed. The prior finite census checked every pairing through seven slots. The all-length claim rests on the argument.

### When the complete inquiry is visible

Generalize the chain to a finite tree. Fix one direction for each edge. Supply all initial tree-edge comparisons. Leave **every nonedge bit independent**. Ask for one original nonedge using the same guarded requests, with no permitted disclosure beyond its value. There are no final-state requirements in this theorem.

| Distance along the unique path | Necessary and sufficient | Shortest requests |
|---|---|---|
| 1 | Already known | 0 |
| 2 | At least one of the two edges is positive | 2 |
| 3 | Both outside edges are positive | 3 plus one for each outside edge directed from the inner vertex toward the far endpoint |
| 4 or more | Impossible | No finite strategy |

**Proof.** While every reply is still constant, the only changed components can be disjoint positive pairs, each in one of the two noninitial rotations. This follows by induction. In a rotated pair, either slot includes the original vector of its partner. A request crossing from such a slot to a different component necessarily contains a free nonedge term. Indeed two adjacent disjoint connected components of a tree have just one original edge between them. Every additional pair in the expansion is a nonedge. Supports lie in disjoint sets so these terms occur once each and cannot cancel. The reply varies. Within a pair, another rotation or a return to the original basis is possible. Between untouched singletons a positive edge creates a new pair. This proves the invariant.

The decisive reply must contain precisely the target as its only free coefficient. A request sees at most two paired components and hence at most four vertices on a path. At distance two a single rotation at either positive edge brings the required far endpoint into the comparison, possibly adding a known bit. At distance three both outside edges have to rotate. Each inner slot must contain only the corresponding far endpoint, since a sum would include an extra unknown at distance two. A far source moves inward after one rotation. A far target needs two. The middle test finishes. These constructions meet the lower bounds. The result uses a tree and the free completion domain. Cycles, side information, restricted worlds and new instruments require a fresh analysis.

For a left-to-right chain the distance-three price is four. For 0–3, request edges **0, 2, 2, 1** on an initially positive left and right pair. The two inner slots now contain exactly the original vectors 0 and 3. Their comparison is the answer. A fully positive path of length four is solvable privately, yet impossible under this exact public contract. [Chain check through ten sites](locality.json) · [Tree check](trees.json) · [Independent symbolic representation](trees.py)

## 06  The experiment and the price of disclosure

The prepared bank contains 96 tasks, each with eight candidate five-site forms sharing the adjacent comparisons. Bit positions enumerate the upper triangle in lexicographic order. The target is original bit 2, comparison 0–3. An action j means the current pair j,j+1, numbered from zero. Candidate restriction can make shorter solutions possible than the free-completion theorem. This is a retrospective exact calculation on the named bank.

| Minimum distinct complete transcripts for an exact answer | Tasks | Consequence |
|---:|---:|---|
| 2 | 26 | One observable transcript per answer |
| 3 | 15 | At least one answer splits into multiple transcripts |
| 4 | 23 | Includes task 63 |
| 5 | 5 | Includes alternative tradeoffs between answer classes |
| 6 | 2 | At least six leaves |
| Impossible | 25 | No exact policy even with private intermediate readings under this model |

**71** can be answered with private intermediates. **45** of those require a broader public distinction or a genuinely private interior. The minimum worst number of transcripts attached to a single answer is one for 26, two for 38 and three for seven. This is a combinatorial measure of distinctions. It is neither an expected information measure nor a fixed wire length.

### Why the minimum is exact

At any subset of original worlds with one answer, stop with one leaf of that polarity. Otherwise explore to closure all ordered tuples of current states attainable by requests returning a common bit on that subset. Keep the original hypothesis index even as the current table changes. Each varying reply defines a split of the subset. If there is no separating path, no successful policy can have its first split there.

For each split solve both smaller subsets and add their two-component leaf counts. Delete dominated pairs. It is sound here to start each child back at its original preparation. Every positive update has inverse equal to two more requests on that edge. Refusals are self-loops. The path and all its replies are already known on the branch. Restoring in reverse order adds no variation. Conversely replaying the path from the original worlds reaches the child states without adding distinctions. This proves optimality by induction, in both directions. It does not minimize requests. Reversibility, fixed access and no time limit matter. Do not import this reduction into a consumable or irreversible protocol.

Two implementations agreed on all 96 frontiers. One stores ordered world tuples. The other stores transposed bit columns. An additional replay uses explicit vectors, checks every actual inverse and compares each whole trace with its compact code. The 71 new `.obl` circuits compute their guards, branch decisions and answers on all 568 prepared rows. For each circuit the native evaluator and Lean check answer equality, recovery from the trace code, and the correct polarity of the converse. These are finite mathematical simulations on supplied world tables. A live receiver has no access to the realized world index. [Search](exposure.py) · [Independent solver](independent.py) · [Paths](paths.json) · [Compiled studies](Policies.lean)

### Three tasks expose the architecture

**30. Preparation without immediate gain.** Each of 0221, 2021 and 2201 is shortest. The 0 operation commutes with each 2 because the two pairs are disjoint. The final 1 requires both preparations. A dependency diagram captures one order constraint and one independent operation. Record the actual order when it is visible. If a shared grant or observable cost makes the two orders differ, prove interchange again.

**63. Computability can exceed the release right.** Worlds 632 and 594 both have answer zero. The minimum-leaf example starts by asking 1 then 0. It sees 10 in the first world and 11 in the second. This already discloses an extra distinction. The exhaustive search reaches nine common-prefix tuples and finds no target-only split. The minimum is two transcripts per answer. The previous depth-five policy answers this menu privately. Publishing its route changes the contract. [New policy](policies/Policy63.obl) · [Earlier depth policy](../obl-settlement-20261220/inquiry/native/task63.obl)

**85. The obligation chooses.** Write x,y,z for initial slots 1,2,3. Both local comparisons are one. Sequence 12 reads B(x,z) second. Sequence 21 reads B(x,y+z)=1 XOR B(x,z). On this menu the former is the complement of the answer and the latter the answer. Sequence 12 leaves comparison 1 positive on all eight rows and comparison 2 variable. Sequence 21 reverses that guarantee. In world 726 the successors are tables 885 and 404, immediately distinguishable by request 0. The two shortest orders implement different futures. Requiring the left or right edge to stay ready resolves the tie within the two-step service. Requiring both rules out both shortest choices.

**How much does it cost to keep both promises?** Exactly three requests in the worst case. Start with 12. If the second reply is one, both contacts are ready. If it is zero, the middle triple is (x+y,x,z). Request 1 again. This gives (y,x+y,z), with B(y,x+y)=1 and B(x+y,z)=0 XOR 1. The extra step depends only on the answer, so no new distinction leaks. The two shortest candidates above both fail the joint demand, proving the lower bound.

**How much to put the entire frame back?** Exactly six in the worst case here. After 12, undo request 2 with two more copies if it succeeded, then undo 1 with two copies. The full request and reply sequence remains determined by the answer. For the lower bound, any strict strategy has a common prefix through the decisive split. On each answer branch all further replies must be constant within that branch. Delete zero self-loops. Exhaust the remaining positive words on both branches up to the proposed total depth. No policy of depth five or less even restores the initial comparison table. One search used formal frames and another used ten-bit comparison tables. This is a finite optimality result. The native and Lean checks prove the two upper constructions on the eight rows including all nine coefficients of the affected triple. The external searches supply the lower bounds. [Depth witnesses](continuation.json) · [Frame search](continuation.py) · [Independent table search](post.py) · [Program](Return85.obl) · [Kernel checks](Postcondition.lean)

The [receiver-side selector](Choice.obl) itself uses only the eight hypothetical forms of each task, without a realized index. It considers every word of length one through four, verifies common positive preparations, checks the final split up to complement and emits the set of shortest first actions, a tie flag and a failure flag. Constant-zero preparations may be removed since they do nothing. The external full closure independently certifies that length four suffices for every success **in this bank**. Two tasks, 31 and 49, have one shortest first act. Twenty-three share the commuting orders, one is task 85 and 70 have no strict plan. [Six checked output columns](Selector.lean) · [All shortest words](selection.json)


## 07  Memory, release and life after loss

For a history h and continuation t define Qₕ(t) to include the observations the contract promises, including legality or refusals when visible. The [F22 state](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) identifies precisely histories with equal Qₕ. If ha is allowed, Qₕₐ(t)=Qₕ(at). Equal profiles therefore update consistently on common admissible moves, provided admissibility itself is preserved. An exact deterministic implementation cannot merge two different profiles because some continuation separates them. Storing the profile class suffices. This proves minimality as a set of distinguishable states. It supplies neither a finite algorithm in general nor the action a.

For finite deterministic systems, partition by current observations, then split by permission, reply and current successor class for every action until stable. A failed merge yields a distinguishing word by following the split back. A successful merge licenses forgetting only for that interface. For one earlier bank of 97 preparations, preserving every named request costs 33 classes while one continuing controller uses 29. Restricting the duty changes the state requirement. Adding a future test can split an old class again. [State calculations](../obl-settlement-20261220/foundations/FOUNDATIONS.md)

Keep four records separate.

* The **working state** supports the promised future of a continuing participant.
* The **private archive** holds authorized evidence, uncompressed material when required, pending intentions and recovery information.
* The **history** records which events occurred, including re-observation, dissent and corrections.
* A **release** is the specific transcript an audience may learn. Its form depends on the recipient’s prior view and permitted future failures.

### A conservation law for inquiry and continuation

This joins A1, A2, F22 and custody. Fix the interface of all finite guarded request words. Let P be the pre-inquiry behavioral state, T the full request and reply transcript of a deterministic finite policy, and P′ the final behavioral state. The policy has a fixed prior and no secret side inputs. Assume each used request has a left inverse on behavioral states. In this system a request repeated twice is that inverse, because three applications of the same request are identity even in the silent case.

**The pair (T,P′) has exactly the distinctions of P.** The forward direction follows by running the policy from P. For the reverse, read the requested actions backward and apply their left inverses to P′. In particular, on one transcript two different starting states can never have become one continuing state. [General proof](Conservation.lean) · [No axioms reported](Conservation.log)

Suppose the physical object is lost and a custodian who keeps the transcript must resume the behavior in software. With a fixed public transcript policy, the smallest extra private alphabet equals the largest number of initial profile classes appearing under any one transcript. Fewer labels must merge two different residual behaviors. Conversely number those states independently inside each transcript and decode the final state from that label and T. This upper bound presumes access to the private distinction before loss. A custodian restricted to the public transcript cannot conjure the missing index. An answer-only recipient with unrestricted use of the continuable object could subsequently extract an unauthorized distinction, so a future interface is itself a release.

**Concrete separation.** In task 85, starting forms 726 and 924 both answer one. In the order 12 their visible replies are both 10. Their successor forms are 885 and 636. Request 0 immediately separates them. Across the whole task there are eight behavioral classes, four per answer. In addition to the public answer bit, two private bits are necessary and sufficient for exact resumption within this menu if the actual device will be lost. This counts state distinctions with a known menu and decoder. Preserving the full archive, identity or hardware would cost something else.

**How the custodian actually acquires the two bits.** Give the custodian private access to the device after the public order 12. In the eight-row menu the fixed word 0,1,1,3,3,2,1,0 separates every remaining class when paired with the public answer. Exhaustion finds no shorter fixed word for that purpose from this checkpoint. This price concerns a fixed diagnostic word. Adaptive acquisition is a different optimization. The private contacts occur before loss. If they are publicly visible, the answer-only ceiling fails.

[Acquire85.obl](Acquire85.obl) maps the permitted diagnostic readings and the answer to two private label bits. [Resume85.obl](Resume85.obl) uses the answer, those two bits, the fixed menu decoder and a fresh request. It rebuilds the ten comparisons at the public checkpoint and calculates the new reply and successor. The checkpoint precedes private diagnostics. One can undo those diagnostics in reverse order if the physical state must also be returned. Static decoder size and private acquisition work are charged separately from the three stored bits. The host prepared the candidate tables and compiled the fixed decoder. It supplies no realized world index to the resumed computation.

For answer 1, private label 00 restores table 885 from origin 726. Contact 0 replies one. Label 01 restores 636 from origin 924. The same contact replies zero. The [30 finite checks](Handoff.lean) cover encoding, insufficiency of each truncated label and the full transition on all 32 combinations of a record and an adjacent request. This is a constructive miniature of the entire proposed system. It establishes continuation of the five-site comparison behavior under declared access. It does not recreate a person, an AI provider or a lost quantum state.

**Tradeoff when the inquiry can change.** Allow up to k private state labels per transcript. Stop the decision-tree recurrence exactly when the answer is constant **and** no more than k profiles remain. Otherwise keep querying, even if the answer is known. A first split into two subsets costs the sum of their leaf minima. Restoration and replay justify solving each child from its original states. The result is the minimum number of distinct public transcripts subject to the private storage limit. This changes the disclosure contract whenever the minimum exceeds two.

| Task | One label, no private bit | Two labels | Three labels | Four labels |
|---|---:|---:|---:|---:|
| 30 | 8 | 4 | 4 | 2 |
| 49 | 4 | 3 | 2 | 2 |
| 63 | 8 | 5 | 4 | 4 |
| 85 | 8 | 4 | 4 | 2 |

Eight classes and two private labels suggest four public transcripts might suffice. **Task 63 needs five.** Even a numerically adequate encoding can be impossible with the available actions. This is the difference between a static partition and a partition that a lawful inquiry can actually produce.

Refinement of all 1,024 five-site comparison tables stabilizes at 788 behavioral classes. Every one of the 25 impossible tasks contains equal-profile worlds with opposite answers. In the 26 strict successes, 25 menus have four profiles per answer and task 49 has three versus one. Hence **all 26 require two fixed private bits beyond the answer for complete behavioral resumption** under the specified loss model. With only two private labels, none can retain that strict public contract. Both searches agreed across every solvable menu and all four capacities. [Class witnesses](custody.json) · [Optimal trees](frontier.json) · [Column check](frontier_check.py)

More generally, under this reversible law, a finite prior admits private adaptive recovery exactly when the answer is constant on the initial behavioral classes. Necessity is behavioral equality. For sufficiency pick a distinguishing word for each pair of classes with different answers, run it, undo it and continue. The combined replies determine the answer. That proof explains the private endpoint and why exposing every intermediate reply can change it.


### The same equation governs sharing, acquisition and privacy

Write S for the encoder’s actual observations, W for the retained state and L for the complete visible release to a reader with prior R and authorized answer Q. Under deterministic exact disclosure require

~~~text
S → W       W → L       (R,L) → Q       (R,Q) → L .
~~~

The first two arrows require supply. The third requires recovery. The fourth prevents the reader distinguishing any cases beyond its own view and answer. Include route, refusals, timing, evidence, metadata and other visible fields in L when present. A deterministic proof certificate can itself violate the ceiling. A coalition requires its own joint test. For a sequence, verify each visible prefix against what is authorized by that deadline. A later disclosure cannot repair an earlier violation.

For a fixed encoder and multiple readers sharing one output, glue rows equal at the encoder. Also glue each pair equal in both prior and answer for any reader. Take transitive closure. Each equal-prior different-answer pair is a conflict. A conflict inside one glued class rules out a common message of any size. Otherwise naming the class works. With finitely many labels, color the conflict graph of classes. Necessity follows along equality chains and sufficiency by assigning the color. [General theorem and verified proof](../obl-reconciliation-20261220/Release.md)

In [study 59](../obl-reconciliation-20261220/proof/stores/Store59.obl), the rows are A alone, B alone and both. Pooled availability is 111. The two rights are 101 and 011. The first forces the first and last rows together, the second forces the second and last together. Now no conflict can be separated. A trusted internal state with three labels and separate outputs solves it. Among the 62 banks, 24 lack even enough pooled input to supply the required tuple, 27 need separate audiences and 16 suffer both. Storage cannot create an unavailable measurement.

### A new exact tolerance curve

The [concurrent loss study](../Grand150/Return.md) computed the empty-prior endpoint. I rederived it, checked the programs, and solved the intermediate problem. A recipient can lose any k of its original columns and knows which remain. The same release must work without learning what was lost. This is erasure, with locations known. An incorrect value, a changed right or a lost credential is a different case.

**Erase k columns and two rows can become identical to that reader precisely when their prior vectors differ in at most k positions.** Erase those positions for sufficiency. At least one mismatch remains otherwise. On exactly those pairs require equality of release values if and only if the answers agree. Apply the same glue-and-conflict theorem to all such pairs simultaneously. For a proposed store W force equal-storage rows together in every output. A partial assignment causing a conflict can never be rescued by further merging.

| Receiver guarantee across 62 independent banks | Minimum jointly packed private bits | Minimum total reader groups | Old releases meeting both tests, out of 175 |
|---|---:|---:|---:|
| All original columns retained | 87 | 91 | 175 |
| Any one column lost | **100** | **108** | 124 |
| Any two columns lost | **102** | **108** | 121 |
| Entire original prior lost | **102** | **108** | 120 |

The two minima in each row are separate optimization questions. In the one-loss case a construction attaining both uses the answer partitions wherever the one-loss and full-loss store sizes agree, and the exceptional study has one reader. For fixed prior, see the [earlier joint calculation](../obl-reconciliation-20261220/Release.md). The 84-bit number from a different contract permits excess disclosure. The archive itself has no such size estimate.

**Why one to two losses is the entire remaining change.** Nineteen banks grow after a single loss. For every bank except [study 7](Erasure.obl) the resulting minimum already equals its empty-prior minimum. Study 7 has six prior columns with exactly one 1 per row. Losing one leaves a recoverable position, so two private states suffice. Losing two can make *any given pair* coincide, since their positions differ in at most two places. The same release has to serve every loss pattern. It must therefore distinguish all five attained answer classes and expose nothing extra. The alphabet ratio is 5/2. This proves saturation after two for the optimum. The [pairwise audit](radius.json) shows a different threshold for already issued labels. Study 62, demand 1 numbered from zero, still recovers with two erasures and first fails at three.

When all prior knowledge may disappear, L → Q and Q → L are necessary and sufficient. A common output is possible precisely for readers with the same answer partition. A complete private state numbers the distinct answer tuples. Equal-state rows with differing tuples would fail some future request. Across independent preparations all combinations of the local release tuples occur. Even if the central encoder sees every bank, each local output must be constant when its local prior and answer are fixed. Thus a central store must distinguish the product of the local tuple counts, and mixed-radix numbering attains it. The one-loss product is 1,205,996,615,352,181,102,113,246,412,800. Complete loss gives 3,014,991,538,380,452,755,283,116,032,000. Round upward once after multiplying.

Of the old outputs tested at complete loss, nine fail recovery only, two exceed the ceiling only and 44 fail both. In [study 40](../Grand150/return/40.obl) the old shared 0122 still lets each reader recover its answer. It reveals too much to each. Reader-specific 0011 and 0111 meet the strict contract. At one lost column the corresponding failure counts are 12, six and 33. [Solver and witnesses](loss.py) · [All banks](loss.json) · [Compiled replacements](CompiledCheck.lean) · [Detailed old-output checks](ReturnCheck.lean)

## 08  The language and computational substrate

**Use `.obl` as the semantic language, Rust as the implementation language and Lean 4 as the independent proof language.** Rust already has a working reader and evaluator for a bounded dialect. It gives explicit control of widths, representation, resource use and errors. Lean checks mathematical statements with a small trusted kernel. Keep the frozen Swift implementation for differential comparison on the intersection it implements. Use Python to construct experiments, derive witnesses and challenge the compiler. A host-computed result attached to a graph is insufficient evidence that an expression computed it. The new selector actually executes its decision circuit in `.obl`.

There are several existing artifacts. The [Fundamental Rust source](../fundamental-9d56c052/rust/src/main.rs) implements the 32-word reader. ArkenOS and later forks differ in certificate or operational behavior. [v8](/Users/will/Developer/obelisk-v8/README.md) has five specialized commands, and its [larger proposed language](/Users/will/Developer/obelisk-v8/SPEC.md) exceeds those commands. Historical Lean repositories, frozen Swift and Local play distinct roles. Do not treat a shared extension as a parser or behavior guarantee. [Implementation audit](../obl-blueprint-20261220/implementation/Source-Audit.md) · [Word-by-word record](../substrate-29078/Words.md)

~~~text
model port line case word bit read compare
other change branch turn braid produce witness compose
compile enact covers force switch perp cancel derive
reuse reversible build encode decide perp_inf prove refute
~~~

Preserve this vocabulary as a versioned historical surface. In particular `model` opens file scope in the existing reader. It does not create a session. For the first trusted edition accept a declared finite case order, aligned supplied reads, ordered tuples, named pure definitions, `other`, `change`, and checked positive or negative judgments for coverage and force. Require explicit feature tags for algebraic, execution, synthesis and quantum profiles. Reject a program requesting unsupported semantics before effects. This is a release proposal and leaves the historical dialect readable under its own edition.

### What the compiler must preserve

1. Store exact source bytes, origin and dependency lock. Parse an occurrence tree retaining source spans even for duplicates. Resolve lexical names, versions and declaration order. Type each reading by domain, encoding, owner, preparation, width and effects.
2. Elaborate a formulation and a typed expression graph. Map every output to its ordered input slots. Distinguish a finite table supplied by observation, a computed term, a proposed operation, a proof request and an effect. A supplied interpretation can be wrong even when every table operation is correct.
3. Give judgments stable ordinals before rewriting. Share named pure definitions where permitted by the cost model. Charge each named paid operation once per defined sharing scope, track source occurrences separately and quote physical costs separately. Replacing `other(x,x)` by zero may preserve value and destroy the record of two commissioned observations.
4. Evaluate exact values. For `covers` supply a canonical attained decoder or least conflicting pair. For `force` classify a fibre as infeasible, forced zero, forced one or free. Preserve positive versus negative requests. For action profiles return the enabled set, policy or impossibility witness, then commit only the chosen effects. A pure multiplexer may evaluate both expressions. An effectful branch must execute only its selected arm.
5. Emit a separate proposition bound to the same input digest, edition, domain, widths, assumptions, polarity, ordered question, cost and environment. Check it, audit its axioms and preserve a distinct correspondence review. Keep proof admission, empirical validation and permission to release independently revocable.

### Completeness with exact quantifiers

With a nonempty bank, XOR gives zero and precisely its binary linear span. With AND and no unit, every expression vanishes at the all-zero reading if attained. Conversely any nonzero attained pattern has a positive coordinate to start a minterm. To require a further 1 multiply by its bit. To require a 0 replace the current partial indicator p by p XOR (p AND x). XOR the indicators for the desired patterns. Thus a target is expressible exactly when it factors through the bank and respects the attained zero constraint. A supplied unit removes that last restriction. This proves finite functional completeness on the declared inputs. Realizing multiplication through B(xa,yb)=xy additionally requires annihilating zeros, a positive pair and controlled placement. A positive comparison by itself is insufficient.

A fixed finite record under closed deterministic iteration eventually repeats if run indefinitely. A family of larger truth tables does not supply a reusable growing machine. The [uniform simulation](../obl-settlement-20261220/machine/Uniform.lean) compiles finite binary tape-control tables to terms and simulates each finite prefix with two growable lists, head, implicit blanks, controlled growth and authorized step. It preserves halting at the specified step. This is a conditional universal-machine construction once that store and iteration law are admitted. It gives no automatic discovery, unbounded resources at a fixed cost or guarantee that every computation halts.

### What “100% deterministic” can mean

For a canonical byte result, bind the source closure, dialect, numeric semantics, normalization, ordered world rows, capabilities, private head, relevant pre-state, law, menu, choice and tie profile, resource bounds, external events and their causal order, output schema and checker versions. Use exact bits, sized integers with checked range, rational or specified exact algebraic values. Fix witness order, encoding, failure precedence and exhaustion behavior. Keep host timestamps, allocator order, local paths and thread completion out of semantic results. Record a model answer, hardware sample or new external observation as an input event. If external bytes can change, the complete input changed.

Determinism of each bound step yields replay by induction. For unordered concurrent steps either prove a diamond preserving results, resources and observations, supply an admitted causal order, or produce an explicit conflict. Sorting identifiers to serialize evidence cannot itself choose an encounter. Predicting a new physical sample, reproducing a lost provider mind and delivering a network effect exactly once are distinct claims.

**Release gates remain real.** Use a wider count or explicit refusal for 2⁶⁴ at rank 64. Separate the zero-commutator test from a common endpoint. Preserve actual width and budget in negative `encode` proofs. Audit partial-action refusal semantics across forks. Require executable lowering where a circuit is claimed, since a QASM annotation does not enact a transition. Compare canonical successes, counterexamples, refusals and resource failures across independent hosts. These gaps rule out certifying the whole historical implementation as universally deterministic today.


## 09  From the first formulation to a successor who can work

The unit of live identity is the private continuing expression. Its birth is an authorized occurrence with an owner and a lineage. A call may start it. A later call may service it. Neither provider ID nor identical source is sufficient evidence of continuity. A subexpression remains a term unless separately given a continuing head, capabilities and responsibility for future events. Make the session’s private logical context continuous through its revisions. A bounded provider window is one view into that context. Summarization can support a narrower future only after its sufficiency has been justified.

[Task85.json](Task85.json) is a machine-readable private example. It binds the actual question, ordered preparation menu, available inputs by role, public and private words, target, costs, continuation equality, artifacts, native receipts, proof ordinals, assumptions and ledger IDs. Its [binding test](package85.py) checks every mapped declaration and rejects a changed audience, reversed move order, reversed judgment order, missing source version and changed edition. This tests one pinned record. It grants no rights.

**One data model.** Represent a versioned object by an address, kind and immutable facts. Represent an application, relation or event as an addressable object with ordered role slots pointing to its operands. A binary graph edge is the small case. A proof can have many premises, one premise can fill two slots and a permission can govern one slot only. The semantic graph may contain cycles describing recurring interactions. Historical parentage remains acyclic by version. Recursive definitions need an explicit semantics for recursion. No historical publication can depend causally on its own future.

| At the instant of work | Preserve | What can be rebuilt |
|---|---|---|
| Someone writes, speaks or imports a claim | Exact bytes where permitted, provider/version, branch, speaker and quoted speakers, source span, rights and occurrence | Search index, excerpts, chronology |
| A reader interprets it | A separate interpretation with quantifiers, terms, domain, units, polarity, assumptions and provenance | Topic links, alternative definitions and candidate alignments |
| Someone formalizes it | Formulation, equality contract, input origin, source occurrence tree, ordered slots, language edition | Pure shared graph, code, diagnostic and source map |
| A checker or instrument runs | Event, pre-state, inputs, witness or separating pair, proof goal, toolchain, result and post-state | Derived views and reproducible receipts within that environment |
| Someone accepts or retracts it | Actor, jurisdiction, exact claim version, scope, evidence, dissent, replacement and effective causal parents | Current status under a stated authority |
| Someone learns or continues it | Grant, recipient, allowed transcript, delivery evidence, separately attested next head and surviving capabilities | Audience projection and recovery tests |

The same evidence can be quoted in many places. Preserve each occurrence but count a mirrored proposition once when assessing corroboration. Separate `quotes`, `interprets`, `uses-as-premise`, `causes`, `tests`, `refutes`, `transports-by`, `licensed-by` and `supersedes`. A similarity search may propose a link. Adoption requires the appropriate witness and authority. If the meaning an agent receives is anonymous, provenance may remain in protected custody without exposing it to the agent.

A small grounding result makes the limit precise. Suppose each node has two possible local histories represented by a hidden bit. Each link reveals only endpoint XOR. Consistent cycle parities let one recover every relative assignment by path XOR. Flipping an entire connected component leaves every link unchanged. A requested parity needs one absolute anchor in exactly the components where it includes an odd number of vertices. More relative links within a component cannot supply that anchor. In the actual research graph specify which observation or authoritative source supplies the missing reference. This proof applies to the [binary linkage model](../Pass62/Grand62.md). General semantic correspondence needs its own evidence.

### The actual graph and historical obligations

The [new SQLite projection](ledger.sqlite) has **66,650 objects and 133,890 ordered slots**. It carries the earlier 54,310 objects and 105,574 slots forward, then joins the later history ranges by thread identity, present-turn locators, review notes, tasks, release profiles, finite translations, Lean declarations and six decision groups. The same thread is numbered 59 and 3 by two different surveys. The same integer 85 labels an inquiry and an unrelated reading. Only an explicit relation joins namespaces. Each projection records a source line, original polarity and a digest of the projected argument. Its bound declaration points to a proof context with the exact source and axiom record. A context dependency conservatively reopens the whole checked batch when the context changes.

Follow `trial.85` into `orders.85`, `FuturesCheck.Futures`, its judgments and `gate.1`. Follow `bank7.contract` through `erasure.7` and `continuity.7` to `gate.2`. The [tested impact closure](ledger.json) for task 85 includes action and release and excludes owner custody. A review dependency raises a question. It does not logically negate the dependent result. A citation supplying motivation can change without changing the truth of a finite calculation.

[Historical bridge](../obl-settlement-20261220/bridge/README.md) covers 394 captured spans, 407 interpretations, 224 programs and 3,936 ordered finite obligations. [All 99 incomplete translations](../obl-reconciliation-20261220/Residuals.tsv) retain their original claim, locator, limitation, proposed repair and unresolved correspondence. The subsequent [eight detailed studies](../obl-reconciliation-20261220/Repairs.md) advance 63, 69, 70, 72, 117 and 151–153. They cover indirect comparison, controlled product and join, NAND with a unit, finite relational composition, a trail-family construction and two counts of 56 with an obstruction to a natural identification. A single trail cannot have four odd endpoints. Equal cardinalities do not imply compatibility with reversal. These qualifications are part of the claims.

Accept those constructions at their demonstrated scope as technical evidence. Keep the other 91 on individual review and the eight broader historical interpretations conditional wherever the source warrants it. The later 99 illustrative programs from the 150-thread synthesis form a **different collection**. Their 228 finite judgments cannot clear the historical backlog by matching a count.

### Durable continuation

Persist each accepted local intent with its expected head, grant, request identity and result. Revalidate active rights even when returning cached evidence. A remote side effect needs a durable pending record and a recipient able to recognize the request or reconcile uncertain completion. If completion is ambiguous, preserve uncertainty until resolved. Do not blindly repeat an irreversible effect. For disjoint updates prove independence over reads, writes, grants, costs and visible order. For a conflicting fork preserve both heads and an explicit reconciliation decision.

In the [four-owner trial](../obl-reconciliation-20261220/live/history.json), A learns X, B learns Y and receives X from A, C receives X from B and D acquires X independently. A, C and D can have identical executable contents with different histories. Repeated evidence can add an occurrence without shrinking uncertainty. A [fresh local process](../obl-reconciliation-20261220/live/restore.json) restored C, accepted Y and performed a new XOR inquiry. The earlier study tested four crash points and one committed receipt after retry. It exercised local recovery with one writer. Independent custodians, provider retirement and remote exactly-once effects remain open.

A migration package should bind the previous head, licensed evidence closure, private executable state, language and checker editions, rights, retention rules, pending intents, outstanding questions, prior replies, dependency status and future tests. Verify the package under new custody, reproduce an earlier result and carry out a genuinely new authorized operation. If the old rights or state cannot be attested, mark the gap or create a descendant. Preserve what is permitted, including a minimal tombstone for withdrawn material when allowed. An unlimited guarantee would require surviving every unforeseen observation, every authority loss and physical destruction. The meaningful guarantee is renewable conformance at each handoff.

## 10  Geometry, quantum realization and discovery

The old geometric, algebraic and empirical programs earn a place by specifying extra operations or observables. They cannot be identified just because their diagrams look alike. A cone projection can preserve azimuth away from singularities and discard radial excess. A binary alternating form gives no intrinsic length scale. A metric, normalization, reference direction, allowed frame changes, observation map and treatment of the apex must be supplied before transferring a geometric claim. An inhabited instance matters as much as an implication. [Foundations](../Grand150/Foundations.md) · [Scientific comparisons](../Grand150/Science.md)

**Quantum example.** With W(x,z,p)=iᵖXˣZᶻ, composition contributes the extra phase 2zu in multiplying by W(u,v,q). Reversal sees the alternating comparison zu XOR xv. Square signs retain more. The lifts generated by X,Z and by iX,iZ have the same quotient comparison but six and two elements respectively squaring to identity. The ordinary channels of X and iX agree. Supply a calibrated coherent reference arm and two controlled copies of the chosen representative. Relative +I versus −I makes the final X read certain in opposite directions. Dephasing the reference or reading the arm before recombination gives identical balanced distributions. A commutator-only test also misses the square distinction. [Exact model, proof and controls](../obl-settlement-20261220/foundations/phase/README.md)

The historical Q₈ × C₂ model retains a distinct nappe operation with a separating action. Commutation and involution alone do not force that extension. Keep projective profile, signed representative, channel, coherent implementation, exact distribution and sampled occurrence as separate types. One cannot compile a coherent reference from bare channel access. The controlled-square comparison is the right first realization test because its positive result and negative controls depend on an identifiable additional capability.

**Discovery example.** Under the earlier five-request cap, 57 of 96 prepared tasks were solved adaptively versus 54 by fixed words. The issued receiver recovered 456 of 456 in-scope answers and 2,424 of 3,192 on additional worlds sharing the adjacent readings. Only 20 policies transferred perfectly. Those figures, the unrestricted private 71 and the strict 26 answer different questions. [Protocol](../obl-settlement-20261220/inquiry/Protocol.md) · [Receiver results](../obl-settlement-20261220/inquiry/receiver-notes.md)

The wider record gives a similarly useful distinction. In the Gaussian feedback example a zero first reading leaves the mean fixed while changing covariance. The next local reading produces (3/7,−1/7) instead of (1/2,0). Removing the return mechanism removes the remote effect. Wider comparisons include a geometry-free cache winning total cost in all 40 paired runs, a weather gain with an interval crossing zero and an apparent advantage disappearing after calibration costs. These are results from the earlier studies. This pass did not rerun the experiments. They argue for a prospective pairing-by-contact test against calibrated flat and connected alternatives with a return-cut control. [Scientific record and links to underlying studies](../Grand150/Science.md)

**First use.** Give a successor a formulation, capabilities and a genuinely unseen challenge. Require it to choose an authorized inquiry, return evidence or an explicit obstruction, continue after disconnection and handle a new test. Freeze prior exposure, action and storage budgets, sensing, calibration, delivery costs, allowable information, endpoints and negative controls before measuring. Evaluate both the scientific answer and the ability to continue. A system can pass one and fail the other.

## 11  What I would adopt

Freeze the finite computational core, explicit assumption boundaries, ordered provenance and two-way release check for a private research pilot. Accept the action and change laws as named profiles. Make an accepted live mandate the source of progress and derive the set of successful moves from it. Treat the next required use as a first-class part of the problem. If the contract cannot be met, preserve the separating pair, closed search, conflict chain or missing capability as a reusable finding.

The [decision sheet](Decisions.md) gives a recommendation for all six remaining areas, accounts for the original twenty decisions and preserves the thirty-three question crosswalk. The [evidence record](Evidence.md) separates current checks from earlier results, scoped reads and inaccessible history. This report makes design recommendations. No author endorsement, provider migration, public release or production deployment occurred.

The unification is operational. **A record is sufficient when no required future can distinguish the cases it merges. A release is permitted when it cannot distinguish cases the audience must still regard as equal. A choice is justified when one available course of action can satisfy both conditions and leave the promised future possible.** For a continuing participant, the remaining ingredient is the accepted obligation to act.

