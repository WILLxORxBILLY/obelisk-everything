# Which contact wrote this change?

[Exact checker](verify.py) · [Stored results](verify.log) · [Related Lean statements](../formal/README.md) · [Original eight and six calls](../../REPORT-47.md) · [The previous orientation test](../../relative/Continuity.md)

An effective contact changes the comparison table in a distinctive pattern. On the original six-letter service the pattern identifies **both** participants, even when the router could have chosen any of the 56 directed pairs. A silent request has no such signature. We can avoid all silent requests on a specified launch. The sharp worst-case expansion to preserve every requested whole action is 19. The shortest wholly effective implementation of the nonreal operation U at the opening takes 25 attempts.

Three observation contracts are considered separately. Each concerns a single actual F18 step, allowing an explicit idle competitor. A source that may fabricate arbitrary views can fabricate all three. The first contract uses two ordinary incidence tables on the same roster. The second uses comparisons across the transition. The third keeps only two unordered profile distributions with common probe coordinates.

## 1 · Inverting a change of incidences

Let $G$ be the symmetric, zero-diagonal binary comparison matrix of a finite live roster. The roster need not be independent. For an attempted hit $i\to j$, the scalar $G_{ij}$ must be one. The updated grade at j is the former grade at j plus the actor. All other grades persist. Bilinearity, symmetry and alternation give, for $u=Ge_i$,

$$
\Delta=G'+G=e_j u^{\mathsf T}+u e_j^{\mathsf T},\qquad u_j=1.
$$

Both matrices use the same indexing. Any **one simultaneous permutation** of that indexing is harmless. There are no actor, recipient, anchor or spectator annotations in these matrices. Index correspondence between the two observations is an explicit premise. The rule allows a different directed choice for each step.

**Exact inverse.** Regard the ones above the diagonal of $\Delta$ as changed edges.

1. If there is no changed edge, the possibilities are idle, any miss, and every hit whose actor has the singleton neighbourhood consisting of its recipient.
2. Otherwise let S be the set of all endpoints of changed edges. The possible recipients are exactly the vertices incident with *every* changed edge, provided S is a neighbourhood in G. The possible actors are exactly the vertices of G with that neighbourhood S. Every combination from these two lists is possible. Empty lists reject the one-step hypothesis.

Indeed the changed edges are exactly those joining j to $N(i)\setminus\{j\}$. If there is an edge then $S=N(i)$. Conversely every proposed recipient covering all the edges gives exactly this star, and the actor test provides its actual row. Alternation keeps the actor outside S. This also proves that the same two indices reverse the update. A trace aligned across all cuts applies this rule separately at every step. For a true trace, with all ordered contacts permitted and no additional constraints on future inputs, the compatible directed index sequences form the product of the individual possibilities. Each selected update yields exactly the required next table, so induction realizes all combinations.

For a nonzero change the actor is therefore identified up to identical rows. Two or more changed edges force the recipient. One changed edge leaves exactly its two endpoints possible, with the same actor class. Invertibility excludes identical rows but leaves the recipient tie intact.

**Small failures.** Two mutually hitting grades already admit an effective change with no change of comparison matrix. With fewer than two there is no directed hit. A three-vertex path allows the centre to hit either leaf, changing just the edge between the leaves. If invertibility is required, the path on four vertices produces the same phenomenon at an internal actor. Its binary adjacency matrix has determinant one. Alternating rank is even, so four is minimal for this nonempty tie in an invertible example. A four-cycle permits two distinct opposite actors with identical degree-two rows. Three vertices cannot have two identical rows of degree two because identical rows exclude an edge between their vertices.

These are examples of legal alternating tables. Their unit-coordinate generators and bilinear extension furnish explicit grade models.

### What suffices locally

The changed star can be recovered from the number of changed incident edges at each vertex, clipped at two. All zeros mean no changed edge, two ones alone mean a single edge, and a two identifies a centre joined to all ones. This calculation uses only same-index incident comparisons. It charges the acquisition of those comparisons separately.

Among fixed rules applying **the same function of that count to each vertex**, a binary output cannot always replace this ternary output in bank E. For example, the opening has degree three everywhere. If a binary map equates the centre count two with leaf count one, a fixed actor and two different recipients agree. If it equates zero and one, different actors hitting the same recipient agree. In the remaining case zero and two agree. The two hits $0\to2$ and $5\to7$ have the same two leaves, 1 and 4. Both survive the reading. The first is an intended letter.

In bank U the one-bit rule “exactly one changed edge here” suffices for **all menu hits against all pairs** on all 54 cuts. Exhaustive comparison against the other 55 pairs and silence verifies this. In E the best binary rule loses 64 of the 216 intended hit cases. This optimum concerns a uniform count function and no other features of the graph in the encoding. The decoder has the old graph. It is not a bound on general compressed representations.

### A stronger observation when available

Consider the mixed table $K_{ab}=B(v_a,v'_b)$, where a left operand is old, a right operand is new, and slot correspondence is known. On a hit,

$$ K=G+u e_j^{\mathsf T}. $$

The only diagonal one is j. The other columns are already old columns, so symmetry and the zero diagonal recover the old j column too. Its difference from the observed column yields u. Thus K **alone** identifies the recipient and the actor row, even on degree-one and degree-two cases. A zero diagonal vector gives silence, and does not separate idle from a miss. For arbitrary input validate the reconstructed G, the row witness and the displayed equality. If the two snapshot tables already give a single-edge tie, one binary diagonal query at one of the two candidate recipients is sufficient and necessary to resolve it.

Here the diagonal is the comparison of a recipient with its own result. Access to this pair is additional. F18 does not promise a retained old copy.

## 2 · Literal E and U results

We use Report 47's row masks $22,41,73,134,97,146,148,104$. The E start is $(1,2,4,8,16,32,64,128)$, and U replaces the first four by $(14,13,11,7)$. The six letters A, B, C, D, X, Y designate ordered pairs 02, 12, 03, 13, 32, 23 in the model. These designate the **requested action**. The inverse rule is tested against all directed contact choices among the eight, regardless of the requested menu. The 54 pre-cuts per bank are the closure under the six letters. Alternative outputs may leave this closure.

| Bank | Ordered attempts | Misses | Single-edge hits | Uniquely determined hits |
|---|---:|---:|---:|---:|
| E, all pairs | 3,024 | 1,428 | 40 | 1,556 |
| U, all pairs | 3,024 | 1,092 | 32 | 1,900 |
| E, requested menu | 324 | 108 | 0 | 216 |
| U, requested menu | 324 | 108 | 0 | 216 |

Every tested old table is invertible. No actor has degree one. Every menu hit has degree at least three. These facts follow by closure and literal evaluation in [verify.py](verify.py). Therefore an accepted aligned sequence of **effective** menu transitions forces their actual ordered pairs, up to the common opening chart. Each ordered attempt can be chosen adversarially, with no restriction on routing memory. A completely hidden extra pair of cancelling attempts cannot be excluded if the one-step boundary is dropped.

**Why two independently unlabelled snapshots can fail.** Consider the 19-letter route in Report 47. E reaches a miss at call 3, X after AB. Instead apply $6\to2$. The table changes but is carried to the alternative by swapping 0 with 3 and 4 with 7. In U consider the miss at call 9, D after ABXCXBYX. The hit $5\to3$ instead gives the table with 0 and 4, and 2 and 7 exchanged. In each case both choices are permitted in the full 56-pair model. Carry every subsequent request by the corresponding permutation. F18 covariance preserves the unlabelled trace for any continuation. Reversing each actual path restores the original stock. The full sequence of unlinked comparisons can therefore hide whether a real change took place at the indicated call. This is independent of how much terminal memory is available.

## 3 · Eliminate every miss on a chosen execution

A silent step on the launch can still be a nontrivial permutation on other inputs. Erasing that letter can destroy the program's other uses. The compiler below keeps the full transformation, including all six zero-colour states.

**Theorem.** For each specified starting cut in the 54-state action, any chronological word of length m can be expanded to length at most $19m$ so that every physical attempt hits on that launch. At every logical boundary the permutation on **all 54** inputs agrees with the original. The constant 19 is optimal among uniform multiplicative bounds on this problem.

Use the two colours x and y of the moving slots. With anchors 0 and 1 a moving grade has colour 0 if it misses anchor 0, colour 1 if it misses anchor 1, and colour 2 otherwise. These are the plane coordinates of Report 47. Under any letter the offered pair hits precisely on unequal colours. On a hit, the target colour becomes the remaining colour. Offset changes do not affect these tests.

Keep each hit. For each miss, replace it by a word that is a positive loop on that current input, with exactly the same permutation as the missed letter on the entire 54. The representative replacements and their shortest lengths are

| Miss | Initial colour pair | Chronological replacement | Calls |
|---|---|---|---:|
| A | 00 | `DCXACXD` | 7 |
| A | 01 | `CXACX` | 5 |
| A | 02 | `CXACX` | 5 |
| X | 00 | `DYCYBXBACYAYBXBYCYD` | 19 |
| X | 22 | `AYDYAXABDYBYAXAYDYA` | 19 |

Exchange anchors, flipping colours 0 and 1, or exchange the moving slots and their colours, carrying both endpoints of each letter. These variants cover all 18 missed letter/colour combinations. The checker tests each replacement on the complete permutation and each positive itinerary on all six offset choices of its launch colours. The 324 cases of a letter and specified starting cut have 216, 48, 24 and 36 replacements at costs 1, 5, 7 and 19. The same indexed permutations work on both banks. Concatenation proves the boundary claim by induction. At the empty word there is no cost. A length-one X on colour 00 already needs 19 calls, proving sharpness.

**Shortest paths on entire permutations.** The vertices are permutations P of the 54 rows reachable from the identity. For the chosen launch s, retain a generator a at P if $a(P(s))\ne P(s)$. Move to $aP$. Every such edge is undirected because the generator is involutive. For a proposed length l, compute the two balls from the identity and the target with radii summing to $l-1$. Any shorter or equal-to-$l-1$ route would meet both balls at some vertex. The code checks disjointness and then the exhibited positive itinerary. The radius-nine balls for X on 00 each have 8,253 entries, proving the required lower bound. No assignment of a free operator at a silent call is allowed.

This construction preserves logical boundary values. It changes the physical history, silent-attempt count and internal cuts. It requires a specified launch or sufficient evidence to choose its colour path. An all-input promise that every call hit on every launch would fail at the very first letter.

### The nonreal operation

The separate direct optimization of each whole operation at the opening gives the following chronologies.

| Action | All-hit minimum | Word |
|---|---:|---|
| H | 26 | `YADXYABXDYXCYXDYABXDAYCBXC` |
| Z | 25 | `XAXAYDXDCXYBAYDXYXBYBAYDY` |
| U | 25 | `DXBAYAXYXBCXYXDYABXDXAXAY` |

For U the disjoint radius-twelve balls have 173,594 and 170,286 entries. With a subsequent count-only diagnostic, append `XBDXAYB` to U, then undo all 32 calls in reverse order. Every one of these 64 attempts leaves its own identifying star. The seven calls are a minimum for a fixed all-hit-on-this-launch reading of the signed d on the full 54 cuts using only the total number of hits modulo four at entry and after each call. The decoder separates invalid cuts too. Among 8,641 launch-positive shorter prefixes per bank, none even works on the 48 occupied inputs alone. Exactly two length-seven words work in either bank. These are separate minima. The cost 64 applies to this composition. Further optimization over other contracts remains open.

A direct full incidence acquisition of each of 65 cuts costs $65\cdot28=1,820$ scalar comparisons before the cost of Boolean processing, retention, issuance, alignment and delivery. The count channel can reuse those tables. The stronger aligned chart also permits evaluating d directly at cut 25. The seven calls matter when specifically retaining the anonymous count diagnostic.

The equality of actions in this proof concerns the intended six-letter program and the verified actual launch. A successful single execution need not certify a hidden processor's responses on other inputs. Enforcing this test on every actual execution is different from inferring all future behaviour from one transcript.

## 4 · Eliminate the matching of individual slots with common probes

Suppose a family of old probes remains available, giving codes $c_i$ for the old roster via binary comparisons. Use the same probes to obtain the **unordered multiset** of output codes. No indexing of new slots by old slots is available. The old chart with its codes is known. All hitting edges in either direction are admissible, along with idle.

**Exact criterion.** Every directed hit is distinguished from every other hit and from silence if and only if the codes on nonisolated vertices satisfy all three tests.

1. No code is zero.
2. Adjacent vertices have different codes.
3. No two distinct unordered edges have the same unordered pair of codes.

The last two conditions define a harmonious colouring. Indeed, the change in the count vector is
$$
-[c_j]+[c_i+c_j]
$$
for a hit $i\to j$, with brackets denoting a single copy in the corresponding bin. The edit vanishes exactly for zero actor code. Otherwise its negative entry recovers $c_j$ and the binary difference of the two bins gives $c_i$. Distinct directions on an equal-code edge coincide. A duplicated unordered pair of distinct codes yields the same edit by orienting the two edges consistently. Conversely, conditions 2 and 3 ensure that the recovered ordered pair determines a unique directed hit. The [Lean account](../formal/README.md) proves the underlying profile identities and the ordered-pair criterion. The counts below test the actual palette.

Under an invertible old matrix, **if arbitrary binary linear combinations of old probes can be supplied**, each binary code column is attainable by solving a linear system. If h is the minimum number of colours in a harmonious colouring of the nonisolated subgraph, the exact number of common linear probes needed is $\lceil\log_2(h+1)\rceil$. This assumes those combinations may be mounted. It does not claim the native turn service can mount them, keep them during a hit, or pick a canonical colouring of an anonymous graph without any symmetry-breaking resources.

| Bank | Distribution of h over 54 cuts | Minimum literal probe subset |
|---|---|---|
| E | 30 at 7 and 24 at 8 | 52 at 4 and 2 at 6 |
| U | 54 at 8 | 44 at 4, 8 at 5 and 2 at 6 |

At both openings the minimum for literal old probes is six. Five size-six subsets of the old chart each work on every one of the 108 bank/cut choices, with no smaller uniform subset. They are 012345, 012346, 012357, 012367 and 014567. These digits specify examples in the chart, without granting physical access to them. Six retained probes would require 48 post comparisons per step if implemented by a full rectangular sweep. Colour minima are checked by canonical first-appearance enumeration with the edge-count lower bound. Literal subsets are checked by all 256 masks per table, comparing both the graph criterion and the explicit multiset edits.

**Remaining premise.** Common correspondence in §1 and common probes in §4 are alternative ways of relating two cuts. Neither is an observer, clock or routing theorem. The inversion uses the delivered incidences of an actual single step and makes direction a mathematical consequence of its change. A second process providing those same views while the intended stock idles is logically admissible whenever the observation boundary permits substitution. No analysis of the supplied bits could distinguish those two histories.

## Replay

Run `python3 -I -B verify.py` in this directory. The [transcript](verify.log) includes direct evaluation on 1,098 arbitrary alternating tables through size five, 21,300 ordered attempts there, all 6,048 bank transitions, the probe searches, two independent-label counterexamples, all shortest-path lower bounds and 162 compiled macro instances. This is an integer and permutation checker. Native execution, Lean and end-to-end delivery assumptions are separate evidentiary levels.
