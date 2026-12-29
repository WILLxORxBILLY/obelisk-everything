# What can an action remember about its derivation?

[Summary](README.md) · [Algorithm record](Run.md)

## 1. Preserve the object that was constructed

Use the binary query calculus of [F4](../witness/sources/F4.md), [F7](../witness/sources/F7.md) and [F8](../witness/sources/F8.md). Work modulo equal comparison rows. The resulting finite binary vector space V has a nondegenerate alternating bilinear form B. The Lean statements use row equality, allowing redundant original masks.

[F13](../witness/sources/F13.md) keeps the actual rule, premises and textual order of each derivation. Under [F14](../enactment/sources/F14.md) replacing an existing operation must respect the required equality. The last formation instruction is `z = other(x,q)`. Its two premises are the constructed x and q. Its operation is XOR. If a trace already contains `turn(x,w)` followed by `turn(q,halfway)`, its ordered decomposition is part of that trace. Adding these instructions to a derivation ending at z is an extension. They were never substeps in the recorded XOR dispatch. See the [source](../enactment/sources/engine.rs#L1263) and [exact dispatch comparison](evidence/dispatch.json).

For any retained prefix H, the records (H,w), (H,A(w)) and (H,C(w)) all recover H by projection. This is a counterexample to the implication from retaining H to choosing an action. It does not assert that every actor can read the trace. The stronger premise of retaining a complete trace was granted to test that implication. The experiments preserve the entire original prefix in program order. One of the C controls even computes q again as `other(z,x)` before its final turn. This has q's profile and a new recorded derivation.

[F20](../witness/sources/F20.md) permits an empty suffix once the positive prefix exists. [F22](../witness/sources/F22.md) requires equal observable futures to remain equal under the same admitted extension. In a single interface admitting both continuations the update for each given word is deterministic. The input word is still a parameter. If an interface has already assigned C to a particular label, replacing it by A can fail F22 wherever the specified observations distinguish them. That case takes a labelled operation as given.

## 2. Exhaust the possible representations

Let x,q be nonzero and distinct in V and write z=x+q. For every target w write

    l = B(x,w)      h = B(q,w)      e = B(x,q)
    T_x(w) = w + l x
    A(w) = T_z(w) = w + (l+h)(x+q)
    C(w) = T_q(T_x(w)) = w + l x + (h+e l)q.

These equations are in the binary field. We study candidate actions U with output in span{x,q,w}, preserving every comparison and satisfying B(w,U(w))=B(z,w) on every w. The support bound follows by induction on the three-input profile operations, including any choice between such outputs. These are explicit representation tests, not an activation premise. Direct calculation gives

    B(w,A(w)) = l+h
    B(w,C(w)) = l+h+e l h.

If e=1 the input w=z refutes the two-turn representation. The [previous calculation](../enactment/SumAction.lean) also covers e=0.

Every comparison-preserving U on V is injective by nondegeneracy, surjective by finiteness, and additive by testing against all U(v). Let N=I+U. Polarizing the linear self-read gives B(v,U(w))=B(U(v),w). Hence U²=I, B(v,N(w))=B(N(v),w), and B(z,U(w))=B(z,w).

**Positive pair.** The plane L spanned by x,q is nondegenerate. Support and injectivity give U(L)=L. The only nonzero vector of L silent to z is z, so U fixes it. Both x and q have self-read one, hence U exchanges them. For w in the orthogonal complement of L, U(w) lies both there and in span{w,L}. This forces U(w)=w. Therefore U=A. [PositivePlane.lean](PositivePlane.lean#L23) gives a direct row proof.

**Silent pair.** Take a hitting both parents and w hitting z. Such profiles exist in the full space by independence. They need not be accessible in a restricted interface. Since U preserves the plane and B, and neither a nor w is orthogonal to the plane, both N(a) and N(w) lie in L by support. The self-read forces N(a) to be zero or z. It forces N(w) to be z or the unique parent hitting w. In

    B(a,N(w)) = B(N(a),w)

the left side is zero for displacement z and one for the hitting parent. The right side is the same choice for every w hitting z. Those w span V, since a vector silent to z is a sum of two witnesses. Additivity gives exactly A and C. This is [Enact.dichotomy](../enactment/TwoChoices.lean). The classification is of full maps, not the sequence of instructions used to compute one.

## 3. One required bit uniquely selects the most informative unordered record

Apply [F15](../witness/sources/F15.md) with the **entire net map modulo output rows** as record and e as target, over all distinct nonzero pairs. No access to the original arguments is included in this record. Any admissible map already reveals z because the self-read table is its comparison row. The following proves [Deriv.unique](OneBit.lean#L86).

* Fix any silent pair summing to z. Choose t with B(z,t)=1. The pair t,t+z is nonzero, distinct and positive with the same sum. Its only possible action is A. If the silent pair also uses A, their complete maps agree and their required bits disagree. Thus every silent pair must use C.
* Conversely, at a fixed sum, C for a silent independent pair differs from A. On any witness w of z, C moves by one parent while A moves by their sum. Different sums have different self-read tables. Therefore this assignment recovers e.

The conclusion applies even to assignments chosen separately for each ordered pair. The construction `turn(produce(q,produce(x,q)),turn(q,turn(x,w)))` uses existing operations only. The outer actor is zero for e=0 and x for e=1. The [crossing identity](../witness/sources/F19.md) and involution give A in the second case. [Deriv.form and Deriv.realized](OneBit.lean#L26) check both the formula and its representation conditions.

For a given z and any w with B(z,w)=1 let d=w+U(w). On the forced assignment,

* d=z identifies a positive pair.
* Otherwise d is the hitting parent and d+z is the missing parent of a silent pair. [Deriv.decode](Observation.lean#L17) proves both identities, up to rows.

Thus the assignment distinguishes every silent unordered pair and collapses all positive decompositions of a given z. Every admissible action record on unordered pairs must collapse that positive class. The assignment realizes the finest possible partition for this domain. Requiring the one bit already attains it. This is a preservation statement. No maximization principle was added to Obelisk.

The excluded cases matter. With a zero parent the silent pair {0,z} gives A already, so a positive decomposition of z would collide with it. Equal parents give z=0. If the domain omits positive decompositions, e is constant and its recovery cannot decide between A and C.

## 4. The stronger result inside the silent domain

Suppose the same expression on x,q,w is used throughout. It may reuse earlier results and even branch on internal comparison bits. There are no extra profile names, inspections of syntax, or tests of raw coordinates. [UniformRecipe.lean](UniformRecipe.lean) encodes this upper bound on profile computations. Its conditional constructor enlarges the class for the impossibility proof and adds nothing to the runner.

For each independent silent ordered pair choose w hitting x alone. Choose a hitting both parents. Replacing a by a+x if needed makes B(a,w)=0 and leaves its parent readings intact. The four labelled profiles x,q,w,a now have the same comparison table in every instance. The fourth profile is an observer for the proof, unavailable as an argument to the expression.

Induction on that expression preserves the comparison table, including the observer's output bit. For `other` this is bilinearity. For `produce`, `turn` and internal tests, the comparison deciding each branch agrees on both inputs. See [LocalTable](../witness/SameTable.lean). Yet B(a,A(w))=0 and B(a,C(w))=1. Therefore one fixed recipe always realizes the same side of the dichotomy on its applicable silent pairs. If two maps with equal sums are ever distinct, the all-A possibility is excluded. This proves [Deriv.contrast](UniformRecipe.lean#L120). The decoder then recovers the whole unordered pair on every witness.

**Why uniformity matters.** In dimension n and at a fixed nonzero z, silent unordered decompositions correspond to nonzero elements of z⊥/⟨z⟩. Each choice x gives the same pair as x+z. Excluding {0,z} leaves m=2^(n−2)−1 pairs. The C maps are distinct by decoding. If independent choices are allowed, preserving only the unordered pair permits one exceptional pair to use A. Two exceptions would collide. There are m+1 injective assignments among 2^m for the silent-only domain. [Decode.obl](Decode.obl) shows the exception in dimension four. The uniform theorem excludes any such isolated exception when there is actual contrast.

**Order and ancestry.** For n≥4 there are 2m ordered silent pairs at a fixed z and only m+1 possible maps. No global assignment can recover their order on the full domain. For any one fixed silent pair, swapping the two calls in C preserves its map by F19. A also forgets order. Even fixing both parent roles cannot rescue arbitrary ancestry. Given b hitting x, `produce(b,produce(b,x))` has profile x after two positive productions. Iterating produces arbitrarily many distinct recorded derivations of the same x. With just x,q,w as profile inputs only two maps remain. Full F13 identity solely in this map is impossible.

## 5. Precisely when a difference is observable

For silent parents A(w)+C(w) = B(q,w)x + B(x,w)q. Comparing with any v gives

    B(v,A(w)) + B(v,C(w))
        = B(x,v) B(q,w) + B(q,v) B(x,w).

The right side is the binary determinant of the two parent-reading rows for v and w. Include both parents, every retained input w and its corresponding output in a joint table. All input–input comparisons agree. All output–output comparisons agree by isometry. Both maps fix the parents. Exactly the mixed input–output entries remain. The complete tables therefore agree **if and only if** all these determinants vanish, equivalently the rows have rank at most one. [Deriv.panel_iff](Observation.lean#L59) proves the table criterion with an arbitrary index set.

For one target the determinant vanishes identically. Even an adaptive continuation built solely from those recorded profiles, with comparison-based choices, cannot expose the difference by comparison. This follows by the [same-table closure](../witness/SameTable.lean#L39) and [Deriv.local_invisible](Observation.lean#L86). This statement excludes direct trace, port identity, raw representation and cost observations. A new independent row reveals a distinction by one mixed comparison.

In particular, when z is hidden on a retained space S, all its rows have the form (t,t). If S contains a common positive probe, the rank is one. It rises to two exactly when a target hitting z becomes available. The determinant with that common probe is just B(z,w). This connects the observation obstruction to the [previous witness problem](../witness/README.md). The criterion detects an encounter if supplied. It never causes the encounter.

Finally a forced output map would still leave different programs. A single T_x(w) can be written `other(w,produce(w,produce(w,x)))`, as [Grammar.synthesized](../turn/Grammar.lean) verifies. Composing this formula twice realizes C with no `turn` instruction. Selection of the matching product on witnesses, performance of a particular word, and autonomous execution have different logical content.
