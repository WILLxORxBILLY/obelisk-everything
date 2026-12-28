# When can a generated query become a trace?

[Interactive audit](index.html) · [Executable path](Path.obl) · [Checks](audit.log) · [Lean](Local.lean)

The [author's F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) asks for a converse to trace → query. Volume VIII, p. 4, keeps probe closure, permissions, scheduling and targets supplied. Here we fix **one** finite law per comparison table and **one** encoding of probes independent of the target. We ask which actor permissions suffice. Then we remove the choice of word.

## What the record forced

Let D be any nonzero symmetric binary matrix with zero diagonal on a finite set of probes. Work on profiles V = F₂ⁿ / ker D, with B induced by D. This removes exactly the fibre of equal comparison rows by Obelisk.recovery_iff_constant_on_fibres. Write i for the image of a coordinate vector. A profile x reads B(x,i) on probe i. The anchors span V and the pairing on V is nondegenerate. A permitted actor a applies the [F18 turn](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) T_a x = x + B(a,x)a. A sum of anchors is formed by other. Permission to use that sum as an actor is an additional assumption.

### The Pair-Turn Classification Theorem

Permit every anchor and every sum of two anchors as actors. Delete isolated vertices in the positive comparison graph and merge equal rows. From any nonzero start, the orbit is all nonzero profiles **unless the reduced graph is a clique of size 4 or of size at least 6**. In every exception, one additional actor, the sum of any three distinct reduced vertices, suffices. No added actor is necessary otherwise. Thus the universal bound of three original inputs per permitted actor is sharp.

**Proof.** All nonzero anchors lie in one orbit O. Positively paired anchors i,j are exchanged by T_{i+j}. For distinct orthogonal profiles i,j there is a permitted a pairing with both. Indeed the restriction map to their two comparison bits has rank two. Two anchor columns suffice to span it. The actor a is itself an anchor or pair, and we can connect i to a and a to j by two turns apiece since a positive pair u,v has T_u T_v u = v. Every nonzero pair sum also belongs to O. For u=i+j choose an anchor h with B(h,u)=1, then use the same two-turn argument. For every v in O its turn can be implemented by conjugating an anchor turn with a word taking the anchor to v. Hence if u,v lie in O and B(u,v)=1, then u+v lies there too.

Suppose x is missing, represented by the fewest anchors among all missing profiles. Its support S has size m≥3. Each i in S satisfies B(x,i)=0 or a turn would shorten it. Choose a with B(a,x)=1 among the anchors, necessarily outside S. Replacing any i in S by a is exactly T_{a+i}x. No remaining j in S can then be active, or it could be deleted. Thus for distinct i,j in S,

    B(i,j) = B(a,j).

Symmetry forces B(a,j) constant on S and its parity sum is one. Therefore all entries are one, m is odd, and S together with a is a clique. If a+i+j belongs to O, apply its turn to x, then T_a. This deletes i and j, impossible by minimality. Thus a triple of this clique is missing.

On a clique the pair turns implement all permutations of its vertices, since T_{i+j} exchanges i,j and fixes the other clique vertices. So every triple there is missing. Enlarge to a maximal clique C containing it, of size r≥4. All triples in C are still missing.

* An outside vertex z cannot touch exactly one member i of a triple i,j,k in C. The two axes i+j and k+z pair positively, so their sum is in O. Adding z by a turn gives i+j+k. Thus z either misses C or touches all but one vertex, by maximality.
* Vertices missing the same i but touching C otherwise form an independent set together with i. An edge would give a larger clique. Two vertices of different such types must be adjacent. Replace the missing vertex i of C by its twin candidate z. The new clique still contains a missing triple from C because r≥4. Another vertex missing j≠i would miss two in this clique if nonadjacent to z, contradicting the preceding bullet. Likewise a vertex missing all of C cannot meet z.
* Two vertices e,f outside and disjoint from C cannot meet each other. Otherwise take a,b,c,d in C. Starting at a, the five turns with axes b+e, f, c+e, d, d+f give a+b+c. Each is active by the clique and disjoint-edge hypotheses. This contradicts the missing triple.

Hence after deletion and merging the graph is exactly K_r. This proof also shows that adding **one triple per four-clique** always suffices, since the minimal missing configuration would contain a four-clique with all triples missing. In the exceptional graph one triple suffices globally by permutation.

Conversely on K_r, supports of size one or two stay within those two sizes. For an axis of size n and support of size m with intersection j the activation bit is mn+j modulo two. A positive turn gives size m+n−2j, still one or two. For even r the form is nonsingular. For odd r its radical is exactly the all-ones vector. Thus for r=2,3,5 every nonzero profile has such a representative. For r=4 or r≥6 a triple has none. This proves the classification. ∎

### The Fixed-Continuation Theorem

Under the repaired permissions, start at one nonzero anchor s and use the single fixed view B(x,s). For every original probe i with nonzero profile choose once a word gᵢ carrying i to s. After a prefix h reaches x, its continuation reads

    Q_h(gᵢ) = B(gᵢ x,s) = B(x,i).

With an isolated probe or a requested zero profile, additionally authorize produce(s,·) = B(s,·)(s+·), as in the candidate compiler. To realize zero apply produce(s,s). To read an isolated probe, construct a fixed zeroing suffix. Starting with the entire finite image V, select any nonzero image point, transport it to s, then apply produce(s,·). Zero stays zero, and at least one additional point has now merged with it. Repeat on the known image set until only zero remains. This compiles a single word offline, without observing the actual input. One noninvertible operation type suffices. It is necessary for hitting the zero **state** from nonzero under the specified encoding since every turn is invertible and the probe responses separate profiles.

This gives simultaneous weak F22 realization for recursive otherness on original probes. The equality concerns these encoded continuations, not arbitrary traces or identical derivations. No schedule is forced.

### The Extension Rank Theorem

For paid change or any finite target bank T of truth rows on the original probes, the minimum number of extra comparison vertices required to represent them in the same pairing model, keeping the old table as a principal submatrix, is

    d = rank([D; T]) − rank(D)     over F₂.

Each new vertex supplies at most one independent restricted row. Conversely take d rows of T completing the old span to the combined span. Attach them as incidence rows, transpose across the diagonal and use zero among the added vertices. This is alternating. Apply the preceding theorem to the enlarged system and restrict to the old probes. The rank of the resulting alternating space is exactly rank D+2d. Indeed in a basis splitting off the old radical, the new incidence rows restrict to d independent functionals on that radical. Eliminate the nonsingular old part. The residual matrix has blocks [0 Cᵀ; C A] with C of row rank d and hence rank 2d. This extension supplies extra comparisons, not a derivation of their physical availability. It need not preserve a separately supplied rule selecting the next actor.

## What it did NOT force

### The Autonomous Symmetry Bound

Take K_r, r≥4, one distinguished starting vertex and no asymmetric auxiliary data. A deterministic autonomous update commuting with every relabelling, even on an enlarged memory, keeps the entire trajectory fixed by all permutations of the remaining r−1 vertices. This follows by induction and passes to any equivariant profile output. A fixed profile has a representative constant on the other vertices. For odd r a transposition can change a representative in at most two places, so cannot change it by the all-ones radical. Thus there are at most four possible profiles for even r and two for odd r, including zero. A turns-only trajectory visits at most three or one respectively. This survives unrestricted actor permissions. More strongly, a deterministic equivariant selector of a single next turn axis at the initial symmetric state can only select a fixed axis. For even r the all-ones axis can move the state, so the argument bounds exploration rather than prohibiting every move.

To visit every profile, any supplied initial marks must destroy the full residual permutation symmetry. With b ordered Boolean mark columns on the other vertices this requires 2^b ≥ r−1 by a repeated-color transposition. Distinct codes attain the symmetry bound. With a supplied deterministic scheduling algorithm and controller memory one can sort the codes and concatenate reaching words. This is an existence construction given those resources, not a derivation of execution itself.

## Exact minimum repair

### The Eight-Probe Permission Spectrum

For D the adjacency of an eight-vertex path, identify anchor i with the even subset {i,i+1} of nine coordinates. Dot product restricts to D and is nonsingular on even subsets. An anchor turn swaps adjacent coordinates. All nonzero answers are generated by otherness. Starting at the first anchor, only the 36 pairs are reachable. One extra actor of weight s permits every s-subset turn by conjugation. A turn on weight m with intersection j changes the weight to m+s−2j iff j is odd.

| Added weight | Number of choices | Reachable weights | Profiles |
|---|---:|---|---:|
| 2 | 36 | 2 | 36 |
| 4 | 126 | 2,4,6,8 | 255 |
| 6 | 84 | 2,6 | 120 |
| 8 | 9 | 2,8 | 45 |

For weight four, intersection one raises 2 to 4, 4 to 6 and 6 to 8. Six preserves weight modulo four and reaches six. Eight takes two to eight and distinct eights back to two. The two path ends A,H already define the reversal-invariant axis other(A,H) of weight four. It is the unique sum of both degree-one anchors. Granting that single permission attains the minimum. There is no choice of orientation in this axis. The experiment separately supplies starting end A.

The quadratic refinement Q(x)=weight(x)/2 mod 2 has polar form D. The 135 nonzero singular points split 126+9. **Exactly the 126 points of weight four individually complete reachability.** The nine exceptions are the complements of singletons. Removing those nine from the singular points is intrinsic relative to the original path action. They are not exceptional under arbitrary changes of quadratic frame. The audit constructs four hyperbolic pairs (integer masks in path basis) (5,9), (18,19), (33,52), (85,213) and checks Q on all 256 vectors. It enumerates the 1,575 totally singular lines. This identifies the actual form and incidence structure used in the [local four-qubit quadric study](../../../open-probs/conceptual-proof-dual-polar-space-structure/POST.md). No ruling selection or additional physical operator is inherited.

**Recovery collision.** With the static path table fixed and the additional actor withheld, the four experiments above have the same static record and different answers to universal nonzero reachability. Relative to the bank containing the test “added weight equals four”, one bit is necessary and sufficient by Obelisk.recovery_iff_constant_on_fibres. This bit reports capability. Granting permission changes capability. They are different costs.

## Next foundational reduction

The static comparison determines which axis would suffice on this path, but does not grant it standing to act. The complete graph gives a stronger counterexample to unavoidable universal exploration even after granting all permissions. The outstanding physical question is how initial asymmetry or a law of actual selection arises. F22's weak comparison-profile converse is settled in the stated finite model.

## Evidence boundary

[Audit](audit.py) enumerates all 33,861 nonempty labelled comparison graphs of orders two through six, one start per graph since all active anchors communicate. It checks the classification and one-triple repair. For the path the candidate .obl evaluator executes a breadth-first trace tree, checking each result against a separately constructed otherness expression. Python checks every emitted gap is exactly zero since covers by a constant alone would also permit constant one. Core and Local verify the binary collision and repair on the four computed permission classes. [Local.lean](Local.lean) checks local proof steps and the recovery lemma. The full graph classification, autonomous bound and extension theorem are written proofs. The PDF's machine census and the other open-problem packages were not independently recertified. No priority claim.

### The Nine-Point Test

Let pᵢ be the complement of singleton i in the nine-coordinate space. These nine exceptions compare positively in every distinct pair since their intersection has size seven. They are an ovoid in the sense of one point per maximal totally singular projective 3-space. Indeed the map x ↦ (B(x,pᵢ))ᵢ is exactly the even binary coordinate list of x. In any 4-dimensional totally singular subspace each nonzero coordinate functional takes value one eight times among the 16 vectors. If t exceptions belong to it, total weight is 4(15−t)+8t=60+4t, a multiple of eight. Thus t is odd and at most one by pairwise positivity. This proves the incidence claim without choosing any ruling.

In fact the nine-point comparison profile has weight four exactly for a successful additional actor. The exceptions themselves can be generated from the path by otherness. Their role as probes is sufficient for the mathematical test. Joint physical read access remains a separate requirement.

The replay independently checked all 2,048 state/probe suffix identities and enumerated all 270 maximal singular 4-spaces, each meeting the nine exceptions once. Run bash replay.sh in this directory with the sibling runtimes in place. The displayed census total is 1 + 7 + 63 + 1,023 + 32,767 = 33,861.
