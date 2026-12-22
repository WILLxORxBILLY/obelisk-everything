# Obelisk • Unified edition

For the interactive examples use the phone PDF.

## 2  One bit of evidence

Someone tells you that two hidden bits disagree. Can both be one? You can answer **no** without knowing either bit. Now suppose you hear that they agree. The same question has no unique answer.

Hidden bits|Disagree?|Both one?
---|---|---
00|0|0
01|1|0
10|1|0
11|0|1

> A question says what to ask. A record says what is known. **Force logic** tells you what every compatible case must answer.

This is the thread through the system. A proof must cover the right cases. A program must compute the promised result. A memory must keep enough evidence to repeat that judgment after the next permitted action.

*Linked session 01a29580  /  lines 1288 and 1331  /  F16*

## 3  What has to be supplied

“1. positivity exists” and “two alternatives” are the early statements. “The dualities emerge” is the test of the construction. Here is the precise model used below.

> **Items** belong to U. **Otherness** D takes two items and returns a bit.
> D(a,a) = 0   ·   D(a,b) = D(b,a)
> At least one pair has D(a,b) = 1.

Existence alone permits a single silent item. A positive comparison still permits many items. Having two possible replies places no such limit on the number of things being compared.

**Query.** Fix a and vary the probe x. The function qₐ(x) = D(a,x) is a question. Its ordered replies form its profile. Compare two replies under the same silent, symmetric, positive binary rule. The only table on two bits is XOR.

Applying this rule pointwise to questions on a common probe is the recursive construction. Independent starting frames need alignment first.

*01a267c5 lines 428, 440  /  01a267dc line 260  /  F1-F4*

## 4  The four distinctions

> **IS  ↔  ISN’T**
> **IS BOTH  ↔  IS NEITHER**

Take D(a,b) = 1 and rows A and B anchored at a and b. Add replies by XOR. See how each question responds on those two probes.

Name|Question|At a|At b
---|---|---|---
is|A|0|1
isn’t|B|1|0
is both|A + B|1|1
is neither|A + A|0|0

“Is both” answers yes on each of these two probes. At a third probe where A and B agree, their sum answers no. “Is neither” is the zero question here.

Coefficients (u,v) specify uA + vB. Evaluating it on (a,b) gives (v,u). This explains why “is” has charge coordinates 10 and ordered replies 01.

*F5-F8  /  Distinctions.lean  /  DistinctionGroup.lean*

## 5  How the dualities act

Fix the frame and read down each column. Swapping the two replies exchanges the first pair. Swapping and complementing exchanges the second.

Start|Swap|Swap, then flip
---|---|---
is|isn’t|is
isn’t|is|isn’t
is both|is both|is neither
is neither|is neither|is both

The two permutations commute. Only the first fixes 00. The second therefore needs more than linear turns, all of which fix zero.

> In the real port model the four directions are (0,1), (1,0), (1,1) and (1,−1). The last is a genuine direction. Its charge label 00 is a separate convention.

On real vectors let X interchange the components and Z negate the second. XZ = −ZX. Their product squares to −I. Passing to directions hides the sign. The signed representation supplies extra structure.

*F5 and F8  /  Distinctions.lean, exchIs and exchBoth*

## 6  Four possible verdicts

Let X contain the cases the formulation allows. For a record R and observation r, the fibre F is the set of x with R(x) = r. Collect q(x) over F.

Support|Verdict|What to show
---|---|---
empty|infeasible|no match
0 only|forced 0|exists, all 0
1 only|forced 1|exists, all 1
0 and 1|free|one of each

> R = r forces q = y exactly when F is occupied and every member gives y.

A reply is possible if some compatible case gives it. It is necessary if it is the sole possibility. A search that runs out of budget returns unknown. If the observation has no compatible case, neither bit is licensed.

“Free” is a definite result. The evidence permits both answers. A deterministic evaluator can certify that fact.

*D4  /  F15-F16  /  Four.obl, judgments 0-7*

## 7  The same bits, two algebras

Encode a support set by two bits saying whether 0 occurs and whether 1 occurs. In this convention 11 means one question has two possible replies. The F5 profile 11 means yes on both probes.

> **Combine alternative cases** by union.
> 11 OR 11 = 11.
> **Fuse question profiles** by disagreement.
> 11 XOR 11 = 00.

There is no relabeling that preserves both operations. Every set united with itself stays itself. Every profile fused with itself becomes zero. A bijection cannot turn four distinct fixed values into one.

Compatible pairs|Each bit alone|XOR
---|---|---
00, 11|free|forced 0
01, 10|free|forced 1
all four|free|free

Keep the joint possibilities when a later query can test correlations. Individual force verdicts cannot reconstruct them.

*Composition.lean  /  distinct  /  correlation counterexample*

## 8  From one observation to all

Write R ⊢ q when every attained record value forces one answer to q. The following tests coincide.

> R(x) = R(y)  ⇒  q(x) = q(y)
> Δq ⊆ ΔR
> q(x) = decoder(R(x)) on the admitted cases.

Δq is the set of pairs q tells apart. If each occupied fibre has one answer, store that answer against the fibre. This gives the decoder. If two cases share a record but need opposite answers, no decoder can work.

**Compose.** If R determines M and M determines q, then R determines q. For several questions, R suffices exactly when it determines every component. The joint answer is the coarsest sufficient record if arbitrary labels are permitted.

> In the opening example, disagreement 1 forces product 0. Disagreement 0 groups 00 with 11. They refute recovery from disagreement alone.

*F15-F17  /  Composition.lean, local_global, compose, joint*

## 9  What a program can say

A formulation fixes X, the admissible cases, S, the jointly available readings, T, the required answers, A, the permitted constructions and actions, and C, the cost. Attach E to specify what a replacement must preserve.

> **One kind of expression**   a query
> **input**   a supplied reading
> **other(p,q)**   p ⊕ q, disagreement
> **change(p,q)**   pq, joint positivity
> **recover(R,q)**   the external judgment R ⊢ q

Recursive comparison needs only input and other. Repeated leaves cancel in pairs. The paid product extends the functions expressible. With a unit, NOT x = 1 ⊕ x and OR = x ⊕ y ⊕ xy.

The executable reader uses read for supplied columns and covers for finite recovery. Its 32 words also declare worlds, transform states, search and check claims.

*D1-D7  /  F9-F14  /  finite-1 is a proposed profile*

## 10  A complete inference

Give the four cases the same order as on page 2. These are complete statements from the new test.

> model Four { case [ff, ft, tf, tt] }
> read a = [0,0,1,1]
> read b = [0,1,0,1]
> read difference = other(a,b)
> read joint = change(a,b)
> prove force(difference,1,joint,0)
> prove force(difference,0,joint,"free")
> refute covers(difference,joint)

The evaluator found 01 as the first witness to forced zero. For equal bits it returned 00 and 11 as opposing witnesses. In the extended test, reading 9 yields “infeasible”.

**Syntax matters.** Three arguments to force ask whether a bit is fixed. Four request a specific bit or status. A forced zero proves the three-argument claim and refutes the expectation 1.

*Four.obl  /  Four.json  /  pinned Rust evaluator*

## 11  A proof or a pair

Retain a as well as the disagreement d. Since b = d ⊕ a, the product is a when d = 0 and zero otherwise. One repair is a · (1 ⊕ d). The evaluator also synthesized the equivalent a ⊕ da.

> For finite, jointly available Boolean reads S, S⊥ consists of pairs hidden by every read. S⊥⊥ consists of questions constant on those pairs. With constants, XOR and product, that is exactly the set of derivable questions.

Proof by construction. Split on each read. At a leaf, emit its common target bit. An empty leaf can use 0. A mixed leaf gives a collision. Join subterms with
no ⊕ p · (yes ⊕ no).

The reverse follows by induction. Each gate preserves agreement on its inputs. The proof grants no cheap search or independent access to the target values.

*F17  /  Calculus.lean  /  Four.obl, judgments 8-12*

## 12  The price of a distinction

The sign construction tests whether x differs from x(−1)^y. Only a positive mark can change, and only when y is one. The difference bit is xy. The pairing construction β(pA,qB) = pq needs controllable placement on both axes.

> **Three-input adder**
> sum = a ⊕ b ⊕ c
> carry = a ⊕ (a ⊕ b)(a ⊕ c)

Guess the majority equals a. Flip only when b and c both disagree with it. One product suffices. At c = 0 the carry is ab. XOR expressions with constants have even parity on this four-row square. The product has one positive row. One product is necessary.

Future question|Classes|Fixed bits
---|---|---
parity|2|1
total count|4|2
count and a|6|3
restore a,b,c|8|3

Count shared products once only where reuse is permitted. Request count, energy and proof effort are separate costs.

*F9-F11  /  Adder.lean  /  Composition.lean, one_required*

## 13  Exactly how complete?

Two independent input bits support four linear functions. Adding a unit gives eight affine functions. Products and a unit give all sixteen Boolean functions. Generalize by forming an indicator for each occupied pattern that should return one and XORing the indicators.

**Without a unit**, any term vanishes at the all-zero input. For a nonempty bank this is the only extra obstruction after recovery. Extend the decoder by zero off the occupied patterns. Its Boolean polynomial then has zero constant coefficient whenever zero maps to zero.

> With m occupied patterns and constants there are 2^m recoverable Boolean targets. A nonempty bank without a unit gives half that many if zero occurs.

Finite terms terminate. Uniform unbounded computation also needs an effective step law, iteration and growing storage. A bounded test, a cheap circuit and a procedure for discovering its own next goal make three different claims.

*D5  /  F9-F11 and F17  /  Blueprint, chapter 4*

## 14  How three reports force four

Take all unordered pairs of distinct ports with a disjoint pair available. Against one fixed reference, a pair is identical (I), overlapping (O) or disjoint (D). Keep the singleton tests that change between observations.

The possible undirected changes are empty, IO, OD and DI. In that order they correspond to is neither, isn’t, is and is both in the chosen charge frame.

+|0|IO|OD|DI
---|---|---|---|---
0|0|IO|OD|DI
IO|IO|0|DI|OD
OD|OD|DI|0|IO
DI|DI|OD|IO|0

Require the composition of successive changes to equal the endpoint change. The middle test cancels. Any two nonempty changes share a middle label. Repeats handle zero. The 27 triples therefore determine all 16 entries.

> The fixed reference and endpoint rule matter. With four report labels two changes can be disjoint. No common middle then fills that entry.

*Exchange Dynamics, Changes.lean and ChargeBridge.lean*

## 15  What the comparison sees

Fuse rows by XOR and identify sums agreeing on every probe. Compare sums by adding every cross-comparison once. A zero row pairs silently with each generator, so changing representatives has no effect.

> In two coordinates β((a,b),(c,d)) = ad ⊕ bc. The pairing is alternating. Removing invisible differences makes it nondegenerate. A positive pair splits off a plane. Repeat to see why finite rank r is even and gives 2^r profiles.

A different count concerns detection. If d XOR-closed binary tests are necessary to detect every required difference, all 2^d − 1 nonzero reports must occur in a shortest cover. A missing nonzero vector could be made a coordinate axis and dropped without losing detection.

Eight ports give 63 nonzero even subsets modulo complement. Detecting all 28 pairs takes three bits, all 35 balanced splits four, and every nonzero class six. Detecting a difference can cost less than naming it.

*F4-F8  /  Critical cover  /  eight-port census*

## 16  A1  ·  What can happen?

A generated query can be evaluated. Execution also needs an actor, boundary, legal input, orientation and effect. The alternating form supplies an available transformation.

> T_a(x) = x + β(a,x)a
> A silent comparison preserves x. A positive comparison adds a. Since a is silent to itself, repeating the turn cancels the change.

Expanding β after a common turn cancels the cross terms. This gives T_a T_x = T_y T_a for y = T_a(x). Passing (a,x) to (y,a) preserves the composite transformation.

On the separated space, preserving every comparison and respecting the symmetries that fix the only marked actor leaves identity or its turn. Requiring activity rules out identity for a visible actor.

> The algebra does not choose to move the actor, swap on silence, admit an encounter or create a participant. Those belong to the execution law.

*F18-F19  /  Rigidity.lean  /  ArkenOS lines 239 and 1014*

## 17  A2  ·  What must be done?

A live participant accepts a question under a grant, or an authorized standing rule does so. The event names the audience, budget, deadline, stopping rule and required successor abilities. This is the proposed activation boundary.

> Start with situations in which the obligation is satisfied. Add a situation if a legal affordable action takes **every attainable reply** to an already winning situation. Repeat by remaining budget.

Cut a successful plan after its first step and each branch must still succeed. Conversely join successful subplans under the same first action. This proves the recursion for a finite budget, with the acting party limited to what it can observe.

Zero viable actions gives an obstruction. One forces the next move if progress is obligatory. Several leave a choice. Rank by declared cost only after this filter. An uninformative first reply can be essential preparation.

*D7 and F22  /  current decision 04  /  First.lean*

## 18  Why a past is a query

An enacted interaction has an occurrence. Ordered occurrences form a history h. Leave a future sequence t open and read what happens.

> Q_h(t) = view(ht)
> Q_ha(t) = Q_h(at)

Concatenation proves the second line. Histories that agree on all permitted future observations still agree after a common action. Include visible refusals, not just successful calls. This makes the update well defined.

State is the class of such histories. Memory retains the distinctions the next legal use needs. A reusable record preserves enabledness and the successor record. Reversibility requires enough information in the backward direction too.

**F22 boundary.** A loader can store a finite truth table and let future requests read any row. This realizes a query as a state under a supplied protocol. The table supplies no reason for the first call. F23 and F24 remain withdrawn.

*F20-F22  /  historical state and continuation quotient*

## 19  When one bit costs a whole state

Store a profile before learning which zero, one or two turns will precede one fixed Boolean question. In a full finite separated alternating space V, allow every axis.

Question|Required records
---|---
constant|1
zero vs active|2
differs on two active points|size of V

A hidden pair through two turns forces constancy on every nonzero point. The class hidden at depth one can then reach every active target with one more turn.

The earlier Lean theorem proves the full-record implication. Of 65,536 questions on 16 points, 55,522 already separate all points with one turn. Another 10,010 need two. Four are exceptional.

> For restricted axes, smaller records can work. On the four-profile plane the question “is the input A+B?” needs 2 classes now, 3 with turn A, and 4 with both A and B available.

*TwoTurns.lean, full_record  /  F8 + F15 + F18 + F21*

## 20  One rule, two directions

Let q be what the recipient needs, P the distinctions the recipient may learn, V the complete visible transcript and H the future behavior a custodian must restore.

> **Public correctness and privacy**
> Δq ⊆ ΔV ⊆ ΔP
> **Private continuation**
> ΔH ⊆ Δ(V,S)

A public view exists exactly if P preserves q. Necessity follows by inclusion. For sufficiency choose V = q, assuming direct release is possible. Private information S must separate every unresolved pair that H can distinguish. If V is fixed, the least unrestricted private alphabet has size

> max over attained v of the number of different H values among cases with V = v.

Any smaller alphabet merges a required pair. Conversely number the different futures within each public class, reusing codes across classes. This assumes the successor still has V and the correct decoding convention. It does not price the work to acquire S.

*Composition.lean  /  audience, joint and separation*

## 21  What changes the price?

If each requested transition is injective on the promised behavioral states, the transcript and final state together recover the initial state. Reverse the recorded steps. Losing the device removes one side of that equality.

An observer who may issue more requests learns their possible replies. Permission must cover those observations, including the route, timing, price, errors and stopping point wherever they are visible.

**A fixed window differs from a renewable one.** For nonnegative (x,y), advance to (x+1,y−1) for y positive and to (0,x+1) otherwise. Ask whether y is zero. The first two hit positions are y and x+2y+2. Clipping them at 16 gives 73 distinct 16-reading windows.

Restoring 16 fresh readings after every step would answer indefinitely. Hit gaps grow without bound. A deterministic finite closed machine eventually cycles, so no fixed finite store keeps that larger promise.

*Blueprint chapters 8-10  /  GrandRead, Duties  /  finite contracts*

## 22  The same answer, different futures

A world contains ten yes/no comparisons among five positions. Eight starting worlds are admitted. Ask for the original comparison between positions 0 and 3. Public requests can only compare neighbors.

> Request j reads positions j and j+1.
> On zero the pair stays put.
> On one it changes from (x,y) to (x+y,x).
> The target remains the original comparison.

Read 21 as contact 2 followed by contact 1. The first reply is always 1. This prepares the second, which gives the answer. Both 726 and 924 return 11.

World|Checkpoint|Next ask 0|New state
---|---|---|---
726|404|0|404
924|665|1|715

One public answer cannot select the right future. Each answer leaves four possible checkpoints. An authorized successor needs two extra bits plus that answer.

*Task 85  /  original menu  /  new loss experiment*

## 23  Which promise is being made?

**Keep the device.** With strict public disclosure, task 85 can answer by request two, make contacts 1 and 2 ready by three, and restore the original table by six. Letting the recipient use a contact changes the last deadline to seven investigator requests.

**Change the contact.** If contact 3 must be ready instead, two best deadline triples are (2,4,6) and (3,3,6). The best individual deadlines cannot all occur in the same plan.

> **Lose the device.** Fix two public calls. Before loss, buy private readings to resume the earlier public checkpoint in software. The realized row is hidden. No physical undo is required.

In that last contract, order 12 guarantees the left contact and costs up to eight clean private calls. Order 21 guarantees the right and costs seven. These prices answer a different question from physical restoration.

*GrandRead, Duties  /  TwoTap  /  order 12 means 1 then 2*

## 24  What if one reply is wrong?

Only a private report can fail. The device follows the true comparison. A lost bit is marked. A wrong bit is unmarked.

Order|Fault|Fixed|Adaptive
---|---|---|---
12|none|8|8
21|none|7|7
12|erasure|9|9
21|erasure|8|8
12|wrong bit|10|10
21|wrong bit|10|9

A fixed route may depend on the public answer. An adaptive route may also use earlier private reports. At a cap of nine, with one possible substitution, only order 21 with private adaptation works.

> If bystanders may see the requests and must learn only the public answer, that nine-call strategy is unavailable. Hiding only the replies is insufficient.

*New computation  /  bounds.json  /  worst private requests*

## 25  How nine and ten were proved

**Fixed word.** Four possible checkpoints give four reply strings. Correcting a single unmarked flip requires every pair to differ in at least three positions. At distance two a common one-flip report exists. At distance three the possible received strings are disjoint.

Search by current ordered tables and the six remaining pairwise separation counts. Each step can reduce a count by at most one. For order 21 both answer branches have zero viable length-nine words. At length ten the counts are 80 and 185.

**Adaptive word.** Track each possible checkpoint, its present table and remaining error allowance. For each request propagate the true update. Admit either the true report or a wrong one if allowance remains.

Stop when one checkpoint remains. A request wins if every inhabited report branch wins. Both answer branches fail at depth eight and pass at nine. A second implementation checked all twelve order, answer and fault combinations. These are finite searches.

*study.py + extra.py  /  independent implementation review.py*

## 26  Follow a wrong first reply

Start in world 726. Order 21 yields public replies 11 and checkpoint 404. The private controller sees the answer 1 and its own incoming replies. The world number is hidden.

Step|1|2|3|4|5|6|7|8|9
---|---|---|---|---|---|---|---|---|---
Ask|0|0|0|2|1|0|3|2|1
True|0|0|0|1|1|1|1|1|0
Heard|1|0|0|1|1|1|1|1|0

> The first report is wrong. The final received history still forces **checkpoint 404**. The private record translated into the existing decoder is 111.

A fresh recipient asks contact 1. The result is 1 and state 116. This resumes the checkpoint just after the public calls. It does not substitute the later state reached during diagnosis.

Even with no faults, 726 and 924 take private routes 02103210 and 00003211. Making those routes visible splits an answer class.

*New controller  /  traces.json  /  first private reply flipped*

## 27  A one-product migration

The new controller labels a checkpoint within its answer class by the low and high bits l,h of its menu index. The earlier TwoTap software expects the bits u,v from two selected replies. Both formats occupy exactly three bits including q.

> u = l ⊕ q · (1 ⊕ h)
> v = u ⊕ h
> 
> Recover h = u ⊕ v, then l = u ⊕ q · (1 ⊕ h).

One shared product suffices. Set l to zero. On the four q,h inputs, u is positive only at 10. XOR and constants always have even parity on this square. Zero products are impossible on these inputs.

For 726 the menu code 100 becomes 111. Decoding 100 directly under the other convention would restore 665. All eight codes are valid. The record has no spare error flag.

> This converts checkpoint representations. It does not recreate the old measurement history. Preserve the actual route and its proof separately.

*Composition.lean, roundtrip and one_required  /  Resume.obl*

## 28  What actually ran

A generated Boolean circuit receives the public answer and nine possible private report positions. Each next request depends only on the earlier prefix. After stopping, unused positions are ignored. A host must still perform the authorized requests.

Check|Result
---|---
Four-case judgments|13 accepted
Policy judgments|32 accepted
Inputs × output bits|1,024 × 32
Valid padded inputs|84
Impossible padded inputs|940
Distinct successor tests|32

A second reader checked all 911 columns, prefix dependence and compatible cases. Lean verified 32 bit-vector equalities. The translation code remains trusted.

A new process reproduced all 320 results across 80 local trials. Early stops leave 72 distinct runs.

*Four.obl  /  Resume.obl  /  Planes.lean  /  review.log*

## 29  What exists in the system?

**Content** is what manifests. In the early ontology an **expression** is how content manifests relative to a reference A at a moment. A **state** is the collection of expressions then present. A record observes a state. An agent is a pattern that tends to return to a reference state after disturbance.

**In the language**, a pure expression is a query. In the live design, an expression is also the name for a continuing participant with a private history. Keep those uses typed. A participant can enact the same term twice. Two participants can agree on every tested query and retain different rights.

> Identity needs separate answers for the source occurrence, meaning under a formulation, enactment, participant and authorized successor.

Each owner controls a private revision history. Equal meanings allow reuse of pure work when the declared costs and observations permit it. They never grant authority to merge owners.

*October S39-S53  /  D1, F13-F14  /  live identity proposal*

## 30  Capture the claim as it happens

Begin at the actual occurrence. Preserve speaker, source version, position, clock if available, and permitted audience. Keep the interpretation as its own revisable claim.

From|Relation|To
---|---|---
Occurrence|expresses|Claim version
Claim|scoped by|Formulation
Inference|uses slot i|Prerequisite
Program|implements|Construction
Check|tests|Bound goal
Event|emits|Receipt
Release|requires|Active grant
Successor|continues|Prior revision

A node names one version. An inference carries ordered operand slots, so two uses of the same input survive simplification. A support edge needs a rule. A quotation only establishes what was said.

Attach corrections by new edges. Record dissent, withdrawal, approval and proof separately. Rebuild the current view without destroying what a prior reader saw.

*unified.sqlite  /  ordered roles  /  source-to-goal binding*

## 31  What a revision invalidates

Suppose a developer changes the mask q · (1 ⊕ h) that converts the checkpoint code. Start at its definition. Follow consumers through every ordered dependency marked for review.

> **Observed traversal**
> flipmask → left and right → goals 30 and 31 → checked outputs → migration → restart → pilot recommendation.

The other 30 output checks have no data dependence on the mask. The four-case inference is independent. A changed source digest still requires a fresh package binding before reusing any proof.

At this cut the combined view contains **68,658 objects and 147,244 ordered slots**. It joins a read-only baseline to 1,035 new objects. These counts include records and checks, not just mathematical claims.

For older work, interpretation c34 points to a finite example. The example alone cannot prove the general finite-derivability theorem. Link the quantified argument separately.

*weave.py  /  review propagation exercised on actual new slots*

## 32  The compiler and its boundary

**Write the task in .obl.** Bind the dialect, ordered cases, permitted inputs and outputs, cost and equality. Reject a missing capability, mixed case keys or a dependency cycle before evaluation.

**Use Rust for the host.** Parse into a typed syntax tree, preserve source spans and operand order, then lower pure expressions to a shared acyclic graph. Account for each paid product and each actual external call separately.

**Use Lean for checking.** Bind the exact target, hypotheses, row order, version, polarity and proof environment. A translator must show that the formal claim says what the source asked. Python independently tests finite cases and searches. These roles do not make a translator automatically trusted.

> The 32-word historical reader remains versioned. The first proposed profile supports explicit case banks, aligned bit reads, XOR, product, tuples, covers and force. A separate guarded profile admits interactions.

*Implementation audit  /  proposed finite-1 release*

## 33  What deterministic means

Fix the semantics, typed inputs, model version, observation record, order of events, policy and tie rule, logical budget and numerical representation. An accepted execution must yield one canonical semantic trace or typed failure.

A deterministic answer can be “free”, “refused” or “unknown”. A fresh model call, a physical sample or an arriving external reply is a new observation. Replay uses the recorded input. An unobserved choice cannot be recovered from a seed it never used.

> R = [0,1,1,0] and q = [0,0,1,1].
> The first conflict seen during arrival is (1,2). The lexicographically least pair is (0,3). Both refute recovery. Only one matches the proposed witness convention.

Use exact counts, reject overflow, pin case order and serialize observations canonically. Keep wall time and local paths outside semantic bytes. Cross-engine agreement on every supported case remains a release test.

*Implementation audit part 3  /  first-edition recommendation*

## 34  What can continue indefinitely?

Commit the event, result or refusal, evidence references, parent revision and rights together. Validate the parent before accepting a write. Preserve branches under new descendant identities. A local retry must not silently repeat an uncertain remote effect.

**At every transfer**, state what may be lost. Provision a separately identified decoder, legal rights, schema, proof and rollback evidence. Have the receiver answer an unannounced request after the old process is gone. Compare the next authorized state as well as the visible answer.

> If each transfer preserves every promised observation and maps each allowed successor to another related state, induction preserves the promise through any finite chain.

This is the precise sense of continuity. A new question can split an old class. Restore from licensed evidence, recollect the distinction or report the gap. No finite summary guarantees every unanticipated use.

*F22  /  continuation contract  /  proposed transaction design*

## 35  Where authority still enters

**1   Activation.** Require explicit acceptance or a scoped standing grant. Specify who can bind the owner, settle ties and stop work.

**2   Audience.** Default to answer-only public disclosure. Decide who may see route, timing, costs, combined transcripts and future calls.

**3   Succession.** Designate a custodian and decide which losses, retention rules and changes of provider preserve identity.

**4   Release.** Approve the language fragment, numerical limits, checker assumptions and error rules after independent conformance.

**5   History.** Assign authority for ratification and publication. Preserve qualified findings and withdrawn claims in their original scopes.

**6   Discovery.** Choose an unseen challenge, matched rivals and an outcome before testing. Physical claims need calibrated controls.

*Release gates 1-6  /  recommendations, no owner signature*

## 36  What I would implement first

Start with a private research transaction. A researcher supplies a question and evidence. The system produces a scoped answer or a precise obstruction. A different authorized process must reuse it for a new request after the original process is removed.

> **Admission test**
> Identify the cases. Compute what is forced. Exhibit the proof or collision. Price every viable action. Preserve the authorized future. Give the recipient exactly the permitted view.

The new controller is a concrete instance. Under a nine-request private cap and one possible wrong report, it can choose order 21 only if the route remains private. When the route is exposed, it must ask for a changed contract or stop.

Preserve this distinction in the product. A proof answers what follows. An obligation says what must be achieved. A grant says who may act. The record connects them to the next use.

*Conclusion  /  private finite pilot  /  no live effects enabled*

## 50  How to read a world

Number sites 0 through 4. Read the ten bits of a world from least to most significant in this edge order.

> 01   02   03   04   12   13   14   23   24   34

For world 726 the bits are 0,1,1,0,1,0,1,1,0,1. The third bit answers the original question. Contact 2 reads edge 23. Contact 1 next reads the updated edge 12. Each positive reply changes the ordered pair by the stated rule.

The continuation restores the table after those public calls. It can receive any of the four next requests. Repeating contact 2 tests a different successor promise from restoring the starting device.

All following tables use the one-error controller with public order 21. These are simulated inputs. No grant to use a live system is implied.

*task 85  /  five slots  /  low bit first*

## 59  Why a hidden pair matters

Let x and y be distinct points still indistinguishable after every common sequence of at most two turns. Let H be their class under tests of depth at most one. Whenever the same turn is applied to both and fixes one, the other image belongs to H.

If x = 0, all vectors v with β(y,v) = 1 belong to H. Turning by y+v takes y to v and fixes zero. This affine half spans the space. Zero is already a fixed member for every turn.

Otherwise x,y are independent. Write k = β(x,y) and L(v) = (β(x,v),β(y,v)). The two linear forms are independent, so L hits all four values.

> The whole fibre (1,k) lies in H. T_(x+v) takes x to v and fixes y. Reversing their roles puts the fibre (k,1) in H as well.

*TwoTurns.lean  /  equivalent class argument, part 1*

## 60  Why two turns suffice

Differences within a fibre span the kernel of L. For k = 0 the two fibres already hit 10 and 01. For k = 1, x and y hit them. Thus H spans the space.

If k = 1, then x,y,x+y belong to H. If k = 0, choose v in fibre 10. Then x,v,x+v belong to H. In such a triple every actor is silent to at least one member by linearity. Every turn fixes some member of H.

> All of H agrees after each turn, and that turn fixes a member. Hence the common answer cannot change. For any nonzero w, some v in H sees w by nondegeneracy and span. Turning by v+w carries v to w.

Thus the question is constant on nonzero points. Contraposition proves the claim. One turn can fail. Choose distinct, mutually silent nonzero x,w in dimension four. “Equals w?” cannot separate x from zero in one turn.

*TwoTurns.lean  /  full_record, part 2*

## 61  A measurement has a reference

One invocation uses one reference A or none. Material to constitutive runs from base to apex. Local/global and input/output supply the other poles. Input does not determine height. Content fixes a ray. Departure changes compatibility. Compatibility does not prove entailment.

Moments require order. Within an invocation cut windows at changes of operation L1. L2 is supplied. Known positive L2 requires operation. Known zero requires inactivity. Flag an incompatible pair before any verdict.

With readable endpoints, L3 normalizes starting residual volume minus ending residual volume. A shrinking gap is positive. The drawing and normalization rules require choices. On a valid reading, V = L2 · L3.

No reference gives Absent. An inactive reference gives Inoperative. Missing evidence while operative gives Unsigned. Each belongs to this measurement model, distinct from the support of a logical question.

*October S39-S53  /  State Law and measurement scope*

## 62  How to ground a field claim

In one meridian, below the apex (0,1), put u = 1−h and v = r with 0 ≤ h < 1 and r ≥ 0. Interior has v < u. The boundary has equality. Exterior sites have v ≥ u. Cells require both setpoints (u,h) and (v,1−v) in the closed cone.

At h = 0.4 the sites r = 0.8 and 1.2 both pass the exterior test. Only the former has a nonnegative vertical setpoint height. The exterior bit loses cell membership. Adding the bound r ≤ 1 repairs the record on this domain.

> Supply a map from cases to inputs, a decoding of outputs and the claim that the decoded result agrees with the intended target on every allowed case. A collision refutes a proposed correspondence.

A setpoint can locate an emitter. Granting a reading there is a new observation capability. The geometric definition by itself does not install a sensor.

*Primitives.lean, radial and vertical setpoints  /  v7*

## 63  Where a sign becomes observable

For a finite bit query q, a reversible interface sends (x,y) to (x,y ⊕ q(x)). Two calls restore the input. In a phase realization, multiplying by (−1)^q(x) composes by XOR.

For a single binary slot write W(x,z,p) as i to power p times X to power x times Z to power z. Multiplying by W(u,v,r) adds 2zu to the phase modulo four, in addition to p+r. Reversal detects zu ⊕ xv.

> Choose X,Z or iX,iZ. The comparison bit agrees. The generator squares differ. A channel that erases overall sign cannot reveal that difference from an uncontrolled call.

A physical claim needs preparation, a calibrated common reference, coherent control when required, readout and loss controls. Separate exact distribution from sampled event. A generated instruction file alone cannot certify the apparatus.

*Blueprint `14  /  real and signed representations*

## 64  Which connections are legitimate?

Comparison relates items. Contact joins participants through typed ports. Causation records what one event consumed from another. Evidence records what supports a claim. A three-way shared port can be lost by keeping only its pairwise edges.

**Memory versus entropy.** A rare permitted continuation can require an extra class even if its average contribution is tiny. A fixed-width guarantee counts distinctions. Entropy requires a distribution. Neither alone proves a uniform computational lower bound.

**Discovery versus reconstruction.** Register unknown targets and rival procedures before revealing outcomes. Charge the same probes, prior information and stopping budget. A rival found afterward belongs in the next trial.

A concept from an earlier study belongs in the language when it has a construction, a needed operational role or an explicit model assumption. Similar labels alone provide no transport of proof.

*GrandRead, Integration  /  revised portfolio  /  Blueprint ``7,14*

## 66  What a file declares

Begin with a model and its declarations. A case list fixes row order. A read binds an input column or names a computed expression. Bind an expression before using it. A declaration does not allocate a live participant.

> An expression can name a value, supply a literal or ordered list, or call an available operation with arguments. A judgment uses prove or refute with a supported predicate and arguments.

The legacy parser recognizes more than the finite pilot. It separates declarations and judgments internally. Retain the original statement order, spans and operand occurrences for audit. Reject mixed domains even if they have the same length.

Type a bit, a profile, a record, a transition and a force verdict separately. Resolve one spelling under one dialect. Unsupported calls require an explicit failure before execution.

*Legacy reader  /  parse_program  /  proposed finite-1 limits*

## 67  model  ·  port

**1   model**
Opens the scope where names, cases and comparisons have meaning. A model about eight preparations makes claims about those preparations. Opening the file grants no permission to act.

> model TwoItems {

**2   port**
Names a boundary endpoint. Two owners may refer to the same junction without becoming one owner. A coordinate port also needs a valid nonzero direction.

> port [a, b]

*Legacy snippets  /  implementations may have narrower scope*

## 68  line  ·  case

**3   line**
Connects distinct endpoints. Two differently written coordinates that specify the same direction may collapse the proposed line. It can be rejected.

> line span_ab = line(a, b)

**4   case**
Labels and orders the alternatives against which every column is evaluated. Reordering a single column independently can turn a true claim into a false one.

> case [id_run, p2_run]

*Legacy snippets  /  implementations may have narrower scope*

## 69  word  ·  bit

**5   word**
Stores a signed algebraic word using binary X and Z coordinates and a phase modulo four. Reversing the multiplication order can change the phase while leaving the unsigned coordinates unchanged.

> word w_j = word("X", "Z")

**6   bit**
Supplies a literal Boolean formula. If the service forbids a constant one, using the token cannot make that resource available.

> read which_item = [bit(0), bit(1)]

*Legacy snippets  /  implementations may have narrower scope*

## 70  read  ·  compare

**7   read**
Names a column or reads a formula input by position. In a real measurement, the receipt also needs to say who observed it and on what preparation.

> read read_a = a

**8   compare**
Declares the original comparison or evaluates the appropriate pairing. A zero can mean two distinct items are silent to each other. It never identifies their source histories.

> compare = [[0, 1], [1, 0]]

*Legacy snippets  /  implementations may have narrower scope*

## 71  other  ·  change

**9   other**
XOR gives one precisely when the two bits differ. Repeating an input cancels its value. Both source occurrences still belong in the record.

> q_neutral = other(a, a)

**10   change**
Multiplies the bits and charges one product. This is the first operation needed to express the carry in the adder below.

> read v_both = change(r_a, r_b)

*Legacy snippets  /  implementations may have narrower scope*

## 72  branch  ·  turn

**11   branch**
Uses a selector bit to choose a yes or no formula. Equal branches can fold away. In a live program the unselected arm cannot secretly spend a grant or perform a measurement.

> f_folded = branch(0, read(1), bit(0))

**12   turn**
If their comparison is one, add the actor to the target. Otherwise keep the target. Repeating a turn with the same actor restores the target.

> order_ab = turn(b, turn(a, a))

*Legacy snippets  /  implementations may have narrower scope*

## 73  braid  ·  produce

**13   braid**
The mathematical crossing moves the actor behind the transformed target. Some calls transform an entire register. In the pilot, a silent guarded request leaves both original positions untouched.

> reg_p2 = braid(reg_id, [0, 1, 1, 0, 1, 1])

**14   produce**
Return their sum on a positive pairing and the zero profile otherwise. Several inputs may produce that same zero, so undoing this result generally needs more evidence.

> q_prod = produce(a, b)

*Legacy snippets  /  implementations may have narrower scope*

## 74  witness  ·  compose

**15   witness**
Computes a specific algebraic test involving three lines. A zero commutator alone cannot establish the claimed junction. Check endpoint incidence independently. A generic proof witness is a broader idea.

> w_star = witness(e_cs, e_ac, e_cb)

**16   compose**
Try to connect the external ends through a shared junction. Record refusal if the junction or resulting line is invalid. This operator has its own historical cost annotation.

> line e_ab = compose(e_ac, e_cb)

*Legacy snippets  /  implementations may have narrower scope*

## 75  compile  ·  enact

**17   compile**
Start by grouping equal observations. Separate groups whenever allowed future actions can tell their members apart. This particular operation computes a state quotient. The Rust compiler also performs many other tasks.

> q_turn_a = compile(profiles, v_both, [turn(A)])

**18   enact**
Evaluates a signed word operation, including supported inverse or sign behavior. That calculation supplies no authority to contact another owner or operate a device.

> word w_j2 = enact(w_j, w_j)

*Legacy snippets  /  implementations may have narrower scope*

## 76  covers  ·  force

**19   covers**
Group equal records and look for disagreeing answers. A successful check gives a decoder. A failure gives two cases that would need different answers from the same record.

> prove covers(read_a, which_item)

**20   force**
Group cases by the observed value. Three arguments ask whether a bit is fixed. A fourth requests 0, 1, “free” or “infeasible”.

> prove force(read_a, 1, which_item, 1)

*Legacy snippets  /  implementations may have narrower scope*

## 77  switch  ·  perp

**21   switch**
The specialized test admits off unconditionally. On requires a satisfying assignment for the supplied three-literal clauses. Enumeration distinguishes forced off from free.

> prove switch(1, [[1, 1, 1], [-1, -1, -1]])

**22   perp**
Find pairs of different rows that agree on all supplied readings. Each pair gives a test that any proposed recoverable answer has to pass.

> prove perp([r_a, r_b])

*Legacy snippets  /  implementations may have narrower scope*

## 78  cancel  ·  derive

**23   cancel**
Find an even set of rows on which every supplied reading has even parity. A target with odd parity on those rows cannot come from XOR and constants alone. A nonlinear construction may still work.

> prove cancel([x2, y2], [0, 1, 2, 3])

**24   derive**
Construct a decoder for the target from the supplied readings or show a separating collision. This finite construction can use the candidate’s declared constants. The cheapest circuit is a separate question.

> prove derive([r_a, r_b], v_both)

*Legacy snippets  /  implementations may have narrower scope*

## 79  reuse  ·  reversible

**25   reuse**
Equal current records must agree about permission and lead to equal next records on an admitted action. Otherwise today’s compression destroys tomorrow’s update.

> refute reuse(profiles, v_both, [turn(A)])

**26   reversible**
Check the required view and test that agreement before each named transition is equivalent to agreement afterward. A count of states alone cannot establish this.

> refute reversible(profiles, q_prod_a, r_b, [produce(A)])

*Legacy snippets  /  implementations may have narrower scope*

## 80  build  ·  encode

**27   build**
Search for a shared circuit. One paid intermediate can feed several outputs. An exact failed search at a fixed budget rules out that budget in the declared model.

> refute build([x2, y2], [xy2], 0)

**28   encode**
Constrain the number of retained columns as well as the allowed products. A known historical exporter problem can change those parameters. Bind the actual width and budget before accepting a certificate.

> prove encode([bx, by_w, bz], xyz, 3, 0)

*Legacy snippets  /  implementations may have narrower scope*

## 81  decide  ·  perp_inf

**29   decide**
Run the supplied machine under its clock on the test words. A dedicated recognized parity path has its own scope. A passing sample gives no universal decision theorem.

> prove decide(3, [0, 1, 0], parity_rules, [2, 1], [["", 1], ["1", 0], ["11", 1], ["101", 1], ["111", 0]])

**30   perp_inf**
The candidate can inspect a finite tail of supplied pairs or construct a designated prefix. An infinite claim still requires a proof covering every remaining index.

> prove perp_inf(3, [0, 1, 0], parity_rules, [2, 1], [["1", "0"], ["00", "11"], ["101", "011"]], 1)

*Legacy snippets  /  implementations may have narrower scope*

## 82  prove  ·  refute

**31   prove**
Assert the positive polarity of a stated judgment. A native pass and an independently checked theorem are separate evidence.

> prove covers(read_a, which_item)

**32   refute**
Request the negative judgment. A successful refutation is a positive research result. Preserve the exact counterexample or obstruction. Running out of time proves neither side.

> refute covers(silent_read, which_item)

*Legacy snippets  /  implementations may have narrower scope*

## 84  What is allowed to change?

A derivation gives a construction and justification in a formulation. Other(other(a,b),b) returns a. It may still consume two observable uses of b.

Equality|Agreement required
---|---
Syntactic|Same construction
Extensional|Same case outputs
Mechanical|Same legal futures
Trace|Same observed history
Resource|Same relevant costs
Contextual|All allowed contexts

An optimizer may replace the full adder if the contract asks only for sum and carry and the new cost is allowed. It cannot claim the product trace is identical.

A source occurrence, a reusable node and a paid execution have separate identities. Record two incoming slots even when they point to the same node. Only share pure values when the selected equality permits it.

*F13-F14  /  equality chosen for the use at hand*

## 85  Invariants   /   1-3

> **01 · Domain**
> Change one admissible case. Reusing the previous result without rechecking its scope must fail.

> **02 · Grounding**
> Supply a computed column as if it were measured. Demand its derivation or mark it as an external input.

> **03 · Availability**
> Ask for two readings available only on incompatible preparations. Require a lawful joint acquisition or reject the calculation.

*Private reference  /  proposals retain their original scope*

## 86  Invariants   /   4-6

> **04 · Closure**
> Feed a constructed pure query into another query. Reject a proof verdict masquerading as a bit.

> **05 · Preservation**
> Retain only the sum bit in the adder. Return the separating inputs 000 and 011 for carry.

> **06 · Equality**
> Accept the cheaper adder for output equality. Refuse to certify the original operation trace as unchanged.

*Private reference  /  proposals retain their original scope*

## 87  Invariants   /   7-9

> **07 · Cost**
> Share one product across two outputs, then commission it twice. Apply the declared sharing rule and keep both source occurrences.

> **08 · Determinacy**
> Construct two distinct collisions. Require every conforming evaluator to report the same canonical pair.

> **09 · Witness**
> Remove the decoder or collision. Mark the receipt incomplete even if the displayed answer is unchanged.

*Private reference  /  proposals retain their original scope*

## 88  Invariants   /   10-12

> **10 · Admission**
> Revoke the right to observe a bit. The stored mathematical possibility cannot renew that right.

> **11 · Viability**
> In task 85 cap private requests at seven and require the left checkpoint. A two-request public service must decline.

> **12 · Causality**
> Exchange the order of two events that spend the same grant. Do not approve a commutation proof using results alone.

*Private reference  /  proposals retain their original scope*

## 89  Invariants   /   13-15

> **13 · Identity**
> Give two owners the same source and outputs. Revoke one grant and keep the other owner separate.

> **14 · History**
> Withdraw an interpretation after a proof. Preserve the earlier event and review affected uses.

> **15 · Disclosure**
> Give a parity-only reader the carry as well. The pair 000 and 011 exposes the extra distinction.

*Private reference  /  proposals retain their original scope*

## 90  Invariants   /   16-18

> **16 · Continuation**
> Resume the three-bit code under the wrong decoder. Require an edition mismatch before any use.

> **17 · Proof fidelity**
> Change a negative claim into a positive claim, or alter one parameter. The earlier theorem cannot clear the new request.

> **18 · Uncertainty**
> Separate impossible input, undetermined answer, missing permission, budget exhaustion and actual refutation.

*Private reference  /  proposals retain their original scope*

## 91  Decisions   /   1-2

> **01  Identity**
> One continuing private participant per live expression. Keep term and occurrence identity separate.
> **Test**  Open two owners with the same term. Reject a write against a stale parent. A fork keeps both origins and gains a new owner.

> **02  Memory**
> Use fixed-future profile equality for state. Keep separate working state, private evidence, history and release.
> **Test**  Coalesce histories with identical allowed futures. Add a new query that separates them. Restore from licensed evidence or report missing state.

*Private reference  /  proposals retain their original scope*

## 92  Decisions   /   3-4

> **03  A1**
> Classify actor-only transformations by preservation and symmetry. Require explicit admission and orientation.
> **Test**  Check the positive and silent branches, an invisible actor and a reversed orientation. A silent branch must preserve the ordered frame in the guarded profile.

> **04  A2**
> Determine viable plans for the actual obligation before ranking by cost. Permit constant-reply preparation.
> **Test**  Keep all three preparations for 30. Refuse strict 63 with a closed obstruction. For 85 with two public calls and private cap seven admit only 21 if either checkpoint is allowed. Refuse a left guarantee.

*Private reference  /  proposals retain their original scope*

## 93  Decisions   /   5-6

> **05  Trace**
> Keep causal ancestry, actual order, inherited prefixes and observed traces distinct.
> **Test**  Swap independent contacts and then give them one consumable shared grant. Only the first swap may pass if order is hidden. Preserve both actual histories.

> **06  Ports**
> A port declares role, polarity, multiplicity, authority, fields, reply and conflicts.
> **Test**  Reject wrong polarity, multiplicity, expired grant and same-round circular justification. Prove no message escaped on rejection beyond the permitted refusal.

*Private reference  /  proposals retain their original scope*

## 94  Decisions   /   7-8

> **07  Surface**
> D7 core with a locked dialect and explicit effects. A file declaration has no power to create an agent.
> **Test**  Parse the pinned positive fragment. Reject a call from another dialect, mismatched row keys and a missing unit. Reading model never creates an owner.

> **08  First use**
> Pilot transferable exact research claims with a fresh successor.
> **Test**  Hide the realized row. A clean recipient must use the licensed package to answer an unannounced next request. A transcript-only control must fail on 726 versus 924.

*Private reference  /  proposals retain their original scope*

## 95  Decisions   /   9-10

> **09  Bank**
> Supply ordered aligned probes, unit where needed and controlled placements when physically claimed.
> **Test**  Enumerate occupied patterns including all zero. Test one target true at zero with no unit. Repeat with a unit and with zero absent.

> **10  Equality and cost**
> Retain X,S,T,A,C and attach E. Charge named shared paid nodes and actual measurements under separate units.
> **Test**  Compare two uses of one named product, two separate commissioned products and two visible readings. Preserve operand multiplicity and distinguish all three cost accounts.

*Private reference  /  proposals retain their original scope*

## 96  Decisions   /   11-12

> **11  Determinism**
> Bind exact inputs, versions, orders, costs, failures and witnesses.
> **Test**  Match independent semantic bytes on success, refusal, empty fibre, resource exhaustion, permutation and a collision with competing witness pairs. Require (0,3) in the published example.

> **12  Admission**
> Bind proof by edition, source, ordinal, polarity, assumptions and environment.
> **Test**  Mutate polarity, width, budget, declaration index, import, goal and one source byte independently. No prior proof may clear the changed binding.

*Private reference  /  proposals retain their original scope*

## 97  Decisions   /   13-14

> **13  Implementation**
> Rust implements, Lean checks, Swift remains a frozen comparator and Python supports experiments.
> **Test**  Feed Rust and an independent reference the same locked input. Compare ordered output and first divergence. Fail closed for unimplemented lowering.

> **14  Evidence**
> Use versioned objects and ordered role slots over immutable events.
> **Test**  Rebuild from the event cut. Traverse c34 through the exact six commands and back. A changed command flags the dependent interpretation without revoking unrelated proofs.

*Private reference  /  proposals retain their original scope*

## 98  Decisions   /   15-16

> **15  Adoption**
> Keep separate statuses for proposal, adoption, proof, execution, replication, withdrawal and supersession.
> **Test**  Enter a withdrawal and a dissent after proof. Historical reads still show the proof. The current policy denies a fresh release. Copied agent text has no author vote.

> **16  Enactment**
> Require progress on accepted obligations with available plans.
> **Test**  Compare an unaccepted proposal, an accepted bounded duty with a legal strategy and one with no safe plan. Record inactivity, decreasing rank and a justified block respectively.

*Private reference  /  proposals retain their original scope*

## 99  Decisions   /   17-18

> **17  Geometry and quantum**
> Type geometry, pairing, signed lift, channel, controlled use, distribution and sample separately.
> **Test**  Check equal unsigned actions with different controlled signs and repeat after dephasing. Refuse physical conclusions if controlled access or calibration is absent.

> **18  Completeness**
> Claim finite functional completeness on supplied banks. Admit growing store and iteration separately.
> **Test**  Reproduce the two-input truth bank with and without a unit. Separate bounded exhaustion from halt and test head movement past both ends in the growing profile.

*Private reference  /  proposals retain their original scope*

## 100  Decisions   /   19-20

> **19  Discovery**
> Require sealed prospective trials and a successor that performs new work.
> **Test**  Seal an unseen target, scoring rule and matched budgets before discovery. Require independent reuse and record all failures including no improvement.

> **20  Continuation**
> Preserve declared abilities and rights at every transfer. Support full prior loss for durable exact handoffs.
> **Test**  Strip one required bit, revoke a right, retire the old process and interrupt a remote effect independently. Demand a new permitted successor action or a typed gap on each run.

*Private reference  /  proposals retain their original scope*

## 101  Questions   /   1-3

> **O1.1   What counts as meaning?**
> Use the profile for extensional meaning. Preserve construction, occurrence and execution separately.

> **O1.2   Which arguments are admitted?**
> Start with a finite nonempty ordered domain and explicit encodings. A wider carrier requires a new decision procedure or proof.

> **O1.3   Are arguments queries?**
> Treat a case as supplied data. Reifying a query as an argument requires a specified code, type and evaluation relation.

*Private reference  /  proposals retain their original scope*

## 102  Questions   /   4-6

> **O1.4   Why does evaluation finish?**
> Structural evaluation on a finite acyclic term terminates. Bound search separately and distinguish exhaustion from falsity.

> **O1.5   How are wider results expressed?**
> Use ordered tuples of aligned bit queries with declared encoding, width and order.

> **O1.6   Can evaluation act?**
> Queries are pure in the first profile. A named, admitted crossing or measurement is a separate transition.

*Private reference  /  proposals retain their original scope*

## 103  Questions   /   7-9

> **O2.1   What supplies the leaves?**
> Declare a probe bank, source, role, preparation and common case keys. No implicit universal observation.

> **O2.2   What can recursive disagreement express?**
> Exactly the binary linear span of a nonempty bank. Supply products and a unit where needed for broader targets.

> **O2.3   Does commutativity identify source terms?**
> It identifies their pure values. Preserve the order of slots, expense and observation events where visible.

*Private reference  /  proposals retain their original scope*

## 104  Questions   /   10-12

> **O3.1   What does input denote?**
> Resolve it to a typed leaf identifier in a specified bank. An argument coordinate and an anchored comparison are different bindings.

> **O3.2   How can a bit carry a construction?**
> The bit is the answer at one argument. The typed DAG and source tree carry the program.

> **O3.3   Where do constants and products originate?**
> Supply a unit explicitly or prove it available on the attained patterns. Record paid change nodes and controlled access.

*Private reference  /  proposals retain their original scope*

## 105  Questions   /   13-15

> **O3.4   How is comparison named?**
> Bind ordered item IDs, the relation and anchor ID. Expand edges to one canonical matrix after validating symmetry, diagonal and the positive witness when required.

> **O4.1   What is a record?**
> A deterministic function on cases. A tuple is a common realization. Its fibres induce the equality used by recovery.

> **O4.2   How is preservation checked?**
> Group attained finite rows. Require a supplied proof or a separately admitted decision procedure on unbounded carriers.

*Private reference  /  proposals retain their original scope*

## 106  Questions   /   16-18

> **O4.3   Where does time enter?**
> Use causal precedence, the actual admitted event sequence and observable trace. Static evaluation supplies no clock.

> **O4.4   What does a quantum record justify?**
> Condition recovery on the declared measurement outcomes. State preparation, compatible access and disturbance each require evidence.

> **O4.5   Which collision is canonical?**
> Choose the least ordered pair of original indices i less than j in lexicographic order across all fibres.

*Private reference  /  proposals retain their original scope*

## 107  Questions   /   19-21

> **O5.1   Is one available?**
> Never implicitly. Without a unit check factorization and the attained all-zero constraint. On a nonempty bank missing zero, one is constructible.

> **O5.2   Which products cost?**
> Count distinct named paid definitions in the agreed sharing scope. Charge observations, retained bits and physical operations separately.

> **O5.3   Which normal form controls cost?**
> A semantic normal form fixes value under declared completion. Charge the submitted implementation or a separately verified rewrite.

*Private reference  /  proposals retain their original scope*

## 108  Questions   /   22-24

> **O6.1   What makes an interaction happen?**
> An authorized event under a named law at a specific causal cut. A static crossing equation does not initiate it.

> **O6.2   How do quantum operations enter?**
> Version each realization with its preparation, controlled use, output interpretation and resource witnesses.

> **O6.3   Which former primitives are accounted for?**
> Derive pair-relative profiles, zero, fusion and pairing in the comparison model. Turn and crossing need the stated symmetry or factor premises. Require separate matches to every older use of charge.

*Private reference  /  proposals retain their original scope*

## 109  Questions   /   25-27

> **O7.1   What does recovery return?**
> Return the attained decoder or separating pair with polarity, status and proof binding. Unsupported or exhausted is a separate outcome.

> **O7.2   How is a record supplied?**
> Allow ordered computed queries and typed observed columns. An external record remains a premise until its origin is established.

> **O7.3   Where is recovery decidable?**
> The pilot decides explicit finite instances. Do not promote a finite prefix check into a universal result.

*Private reference  /  proposals retain their original scope*

## 110  Questions   /   28-30

> **OF.1   Does a positive pair give a global constant?**
> It supplies 11 on the selected two tests only. Establish the whole-domain unit independently.

> **OF.2   Must the item collection be finite?**
> No such general conclusion. The table checker needs a finite enumeration or a checked finite sufficient quotient.

> **OF.3   What is the status of the Pauli model?**
> A realization of the pairing. Signed lifts, phase controls and the physical channel require additional choices.

*Private reference  /  proposals retain their original scope*

## 111  Questions   /   31-33

> **O13.1   May equivalent pure terms be merged?**
> Share under a specific equality and cost contract. Keep occurrence-to-definition mappings even where cancellation erases a term.

> **O14.1   Where does required equality live?**
> Attach E in the versioned envelope of the five-field formulation. Missing E blocks any claim relying on an unspecified substitution.

> **O22.1   Does comparison enforce its own execution?**
> The finite realization is constructive under an admitted law. Idle and invoked histories agree on the static premises, so a duty to act needs an additional rule.

*Private reference  /  proposals retain their original scope*

## 112  What was checked here

**Fresh native evidence.** The pinned Rust evaluator accepted 13 Four judgments and 32 Resume judgments. The separate checker evaluated 932,864 named bit cells and tested causality on all 1,024 padded inputs. It also searched the fixed and adaptive budgets independently.

**Lean 4.36.** Composition proves the local/global equivalence, composition, audience, joint records, supplement criterion, distinction of the two algebras, opening example and reversible one-product migration. Planes checks 32 equalities on 1,024-bit vectors using ordinary kernel reduction.

The general two-turn proof came from the earlier edition. The search optima are computational results. Neither proof of the full parser nor verification of a production host follows.

The historical reader needs independent checks of witness ordering, integer boundaries, partial actions, polarity and width. Comments in an exported target do not implement the promised transition.

*Two sessions  /  source and method notes follow*

## 113  Where the evidence stops

The linked session 01a29580 was reviewed through its fourth answer at line 1331. The main thread contributes the corrections through the repeated session identifier. The settlement uses the 29 retained D and F items, the four-name correction and the later handoff results.

The earlier bridge linked 394 spans, 407 interpretations, 224 programs and 3,936 finite obligations. Of 99 flagged translations, 91 still need review and 8 advanced within scope. The other 308 lie outside that backlog. A finite check does not prove its surrounding prose.

Earlier screens covered 1,824 Codex files, 3,855 distinct Claude Code versions, 463 Cursor composer IDs and 448 Grok databases. Counts overlap. Hermes, Letta, ArkenOS, Antigravity, Gemini and local exports also informed earlier work. I did not reread every session or attachment.

Earlier experimental and physical interpretations remain conditional. The graph retains both versions when a ruling changes.

*Implementation edition, Coverage  /  graph snapshot*

## 114  How to trace this edition

**Authored sources**   October RULINGS, especially S42 and S44-S53. December 11 original 01a267c5 and continuation 01a267dc. ArkenOS elemental transcript lines 239, 249, 1014, 1167 and 1455, with spec ORDER and D1-F22.

**Linked session**   01a29580-eb43-7032-baef-a5c4079e66b5. Answers at lines 935, 963, 1280 and 1331. The last answer places force before the dictionary. The main thread supplies the full distinction names.

**Research**   Four distinctions and TwoTurns, Complete edition and Adder, Implementation edition and TwoTap, GrandRead Duties, Critical cover, Distinctions and the October ontology. The implementation graph remains read-only.

**New study**   Four and Resume sources, Composition and Planes proofs, independent checks, graph overlay, interactive tables and this synthesis are in obl-unified.

*Obelisk  /  private unified edition  /  20 December 2026*

