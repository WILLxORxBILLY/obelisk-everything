# Can a distinction make the next step necessary?

**Preservation can uniquely constrain the next act. It can even exclude every zero-step solution to a specified transfer. It gives no general implication that another event occurs.** The difference can be tested on one positive pair. The same witnessed act gives opposite next actors for two different preservation questions.

All four programs use the existing .obl dictionary. No operator, priority, progress condition, clock, deadline, storage convention or extra action is proposed. The mathematical tests vary the record, allowed actor profiles and cases explicitly. A trace of length zero below is the empty *suffix* after the witnessed comparison, never an added idle operation. A selector in a test is an alternative in a proof, never installed in the language.

## 1 · Keep the original distinction

[Original.obl](Original.obl) uses B(a,b) = 1, p = turn(a,b) = a ⊕ b. Keep the earlier witnessed b → p. As in the prior WhichTurns.obl test, the target passed forward is the returned profile, the selector reads the present pair (u,v) = (B(a,x),B(b,x)), and the two named operations are total turns a and b. These are the inputs of this experiment. The algebra does not require a moving target to be the entire live state.

**What has to survive?** Start from a or from b. The original bit B(a,−) separates those two. Let the controller use the entire joint record. Even grant the observer the whole resulting profile and the common number of calls. Can the original bit still be recovered after every finite number of calls?

At a we can only remain at a or go to p. At b we already know the answer, p. At p we can go to b or a. Write 0 for actor a and 1 for b. The bits below are in a,b,p order. [Survival.obl](Survival.obl) constructs all four selectors from u,v.

| Bits | Selector expression | Images of a,b,p | Earliest loss of the original a vs b |
|---|---|---|---|
| 000 | other(u,u) | a,p,b | Never |
| 001 | change(u,v) | a,p,a | Both at a after two calls |
| 100 | other(v,change(u,v)) | p,p,b | Both at p after one call |
| 101 | v | p,p,a | Both at p after one call |

Only 000 survives. From a it stays at a. From b it alternates between b and p. Thus the single probe u separates the origins even if the observer does not know how many calls occurred. [Plane.original_pair](Plane.lean#L178) proves the equivalence for **every length and every present-only selector** on the emitted machine. The loss at one or two steps is a necessity proof. The invariant gives sufficiency for all lengths.

So at p, **if another turn is taken in this test, its actor must be a and its result b**. Both possible turns at p are positive. At a the unique surviving policy calls the silent turn by a. Insisting on positive moves everywhere eliminates all policies on this two-actor menu. That further insistence is not implied.

The witness b → p constrains the policy only if the same present record has the same choice. If the earlier occurrence was simply an external test of a transformation or left a newly visible trace, this inference about later visits to b need not hold.

## 2 · Ask whether *any* distinction survives, with no label for time

Use all a,b,p as possible origins. The original question q may now take values of any type. Retain the current full comparison record alone, hiding which suffix was taken, including whether a suffix occurred. Apply the ordinary F15 test once on the union of the cases.

[Plane.survival](Plane.lean#L47) gives exactly

    q(b) = q(p)  AND  (selector = 000  OR  q(a) = q(p)).

Thus on these three live profiles, any nonconstant surviving question forces 000, and the only nontrivial partition it can protect is {a} | {b,p}. The first witnessed edge already identifies b and p for a time-independent reading. Either extra edge a → p or p → a collapses the last distinction. This calculation derives the partition without putting a favored bit into the test. On a larger carrier other partitions can survive. For example, the zero profile is fixed by every turn.

### Why this is exactly recovery

Let E be any specified relation of possible continuations on a state space X. A case is (origin x, endpoint y) with a finite E-path from x to y. Every x is an admissible origin. The required answer is q(x) and the surviving record is R(y). One common decoder must work over these cases. [Principles.pool_iff](Principles.lean#L28) proves

    covers(R(endpoint), q(origin)) on all paths
      iff
    covers(R, q) now  AND  q(x) = q(y) on every edge x → y.

For necessity compare empty suffixes, then compare x → y to the empty suffix at y. For sufficiency propagate the equality along a path and use current recovery at the endpoint. The condition of an unchanged answer was **derived** from pooled recovery. It was not added to F15. It need not hold if the origin set is restricted, a time label is supplied, or the test is made separately at each length.

A direct control is the p-reading under policies 100 and 101. Each positive call flips it, so it separates exactly the same cases at any fixed common depth, even across those two policies. Pooling successive depths without a label loses it. [Link.equal_length](Checks.lean#L33) and [Survival.obl](Survival.obl) check this distinction.

### How far does this extend?

From F8 and F18,

    B(q, T_s x) = B(q,x) ⊕ (B(s,x) AND B(q,s)).

So on a positive move, a fixed probe survives unchanged exactly when it is silent to the actor. For a family of probes, all must be silent to that actor. [Principles.keep_family](Principles.lean#L81) proves the full pooled recovery statement for arbitrary finite comparison tables and families of probes. If the desired reading or actor is carried along in the state, the record changes. In particular co-turning both arguments always preserves their comparison.

On the finite nondegenerate profile space of dimension m, let W span the protected probes and k = dim W. If every profile is available as an actor, the positive choices at x are exactly the s in W⊥ with B(s,x) = 1. If x belongs to W there are none. Otherwise there are 2^(m−k−1). Indeed dim W⊥ = m−k and the nonzero functional B(−,x) halves this space. This count is a linear-algebra corollary on meanings, not a count of syntactic derivations or a declaration of permission. With a restricted menu take the intersection. With a coarser selector record the same choice must work throughout its fibre.

## 3 · Remove assumptions that made the selector unique

**Allow the constructed p to act.** On the same triangle, test only positive moves and preservation of a versus b at every common length. The complete list of surviving destination functions, in a,b,p order, is

| Images | From b | From a |
|---|---|---|
| b,p,b | b → p → b → p … | a → b → p → b … |
| b,p,a | b → p → a → b … | a → b → p → a … |

The next actors at p disagree. Both are internally expressible using the available readings. [ThirdActor.all](Checks.lean) verifies exhaustion and the all-length result. The first map merges a and p. The second is a three-cycle and preserves every initial profile distinction at each common length. Neither keeps the original a versus b when all lengths, including zero, must be decoded together. Both take a to b, which is also an unadvanced origin.

**Keep the time-independent test and enlarge only the comparison example.** [MoreRoom.obl](MoreRoom.obl) takes two independent positive pairs a,b and c,d. For the protected u = B(a,x), exactly four of the sixteen profiles are positive preserving actors at p. They are a, a+c, a+d and a+c+d. Two present-only selectors are the constant a and a choice between a and e = a+c using v ⊕ vw, with v = B(b,x) and w = B(c,x). Both preserve u on all sixteen cases. The two trajectories beginning at b are

    b → p → b → …
    b → p → b+c → p+c → b → …

Every displayed call is positive. Both updates are permutations. Even when their edges are mixed and the observer receives no label for branch or length, u alone preserves u across every finite path. [Four.native, reversible, overlap and pooled](Checks.lean#L49) check these claims against the emitted profile and selector expressions. The selector in this example can use the joint present readings. The surviving observation used in the recovery test is only u.

**Keep the original record too.** If R already recovers q, then (R,extra) recovers q for every extra observation. The append control in Survival.obl preserves the entire initial profile under both branches and the empty suffix. No one of them is necessary for that recovery. This prevents an in-place replacement convention from being silently promoted to a primitive.

## 4 · When preserving a distinction really does demand a move

[Transfer.obl](Transfer.obl) asks a different question. The original bit is d(x) = B(p,x) = u(x) ⊕ v(x). It is available now. What if only the final comparison with a will be retained? The selector still sees the current joint record before that projection. No original bit, depth or actor label is passed to the final decoder.

| Initial x | u now | d required | u after a | u after b |
|---|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| a | 0 | 1 | 0 | 1 |
| b | 1 | 1 | 1 | 1 |
| p | 1 | 0 | 1 | 0 |

The unadvanced projection fails on b,p, even without 0. Turning by b works because B(a,T_b x) = B(a,x) ⊕ B(b,x) = B(p,x). More generally, for two different visible probes r and q on the full generated space, a single uniform turn carries q into r exactly when B(r,q) = 1 and its actor has the profile r+q. [Principles.one_turn](Principles.lean#L171) proves this modulo equality of readings. For a fixed word, [transport_iff](Principles.lean#L146) gives the criterion that pulling r back through the word yields q. A zero profile fixes the origin of the decoder and excludes a complemented answer.

**Retain the earlier policy witness.** Uniform b on every input violates the observed choice at b. Now test the same four present-only selectors as in section 1. The zero comparison is a test case fixed by every turn, with no active line required there. The only successful selector on a,b,p is 101. This is v itself. One call suffices.

Even if the endpoint may be any finite length chosen separately for each input, this result holds. Since the zero row has required bit and final bit 0 and the target is nonconstant, any successful final decoder must be identity. Both 000 and 100 trap p among b,p where u stays 1. Selector 001 traps a at a where u stays 0. Selector 101 gives the required bit for all four cases. Both a and p must move at least once. In particular **at the witnessed p the first selected actor must be b and the returned profile a**. See [Plane.through_one and must_move](Plane.lean#L133) and [Link.at_witness](Checks.lean#L19). No uniform deadline, tie-break, shortest-path rule or restriction to positive choices was needed. The variable lengths grant more freedom to potential counterexamples. They are not an implemented stopping device.

There are two important controls.

- With both original probes available, simply returning other(u,v) works. Having space for one free output bit is weaker than being restricted to a particular final probe. Once only the inadequate u remains, no postprocessing of that bit can repair its collision.
- Without a fixed present-only policy, the word a then p also transfers the same question to the a-probe. On p both calls are positive. The intermediate b would have to choose p, contrary to the earlier choice a at that same record. Thus the word gives a valid algebraic transfer and fails the policy test. A visible trace could distinguish the visits.

A successful endpoint is different from survival through every intermediate prefix. The a-probe alone already fails at length zero. A second call of 101 flips its post-first reading. A source of extra information about completion cannot be silently supplied.

## 5 · Occurrence

An existing distinction can exclude some extensions, even all nonempty extensions. Pooled preservation remains true when possible suffixes are removed ([restrict_pool](Principles.lean#L45)). More directly, keep every available operation and its response fixed. An already witnessed prefix and a longer preserving trace can share exactly that prefix. Every prefix of a trace satisfying continuous preservation still satisfies it. The empty suffix adds no action and says nothing about an expression being an idle object.

For an endpoint test with at least one solution, all solutions require a nonempty suffix exactly when the unadvanced endpoint fails. See [need_nonempty](Principles.lean#L53). The one-probe example exhibits a genuine case where action and choice are both necessary **for success**. F15 alone does not decree that only one probe will survive, that the target will be overwritten, or that a successful endpoint is reached. Treating any such condition as universal would add the missing rule by hand.

[Reproduction, source lineage and proof audit](REPLAY.md)
