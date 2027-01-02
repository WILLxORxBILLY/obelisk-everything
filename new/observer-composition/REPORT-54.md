# 54 · What must survive?

[Interactive experiment 9](endure/index.html) · [Nine plates](endure/evidence/plates.pdf) · [Cycle proof in Lean](endure/formal/Relay.lean) · [Native loop](endure/controls/ELoop.obl) · [Dependencies](endure/ATLAS.md) · [Releases](releases/README.md)

**The encounter itself forces a form of preservation.** If a resident ceases to distinguish two grades in a live turn, the resident that changed it necessarily distinguishes those same grades, both immediately before and immediately after. This holds for **every pair at once**. Nobody has to choose a question, reserve a reader or arrange a rescue.

The converse intuition fails. The original eight can return exactly to their opening grades after **24 effective encounters** in which, for every possible grade difference, every resident has at some time failed to distinguish it. Twenty-four is minimal. At each crossing the ability survives. Across the whole history no one resident need carry it. Even perfect restoration can hide this failure.

## 1 · The weakest starting point

[D4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) tests an implication once a record and question are specified. F2 asserts a positive comparison somewhere. Neither supplies a successor. The same positive pair is compatible with no occurrence, a history ending after one hit, and a longer history. If a record can be external to the compared universe, an exterior with just one value satisfies no nonconstant demand. Nothing up to this point obliges the world to write a record.

Use the actual installations of [Report 53](REPORT-53.md). E is the unit basis, U is $(14,13,11,7,16,32,64,128)$. The nonsingular alternating binary pairing B has row masks $(22,41,73,134,97,146,148,104)$. These are supplied. A live ij uses the present grade a at i to replace b at j by $T_a b=b+B(a,b)a$. The actor and the remaining residents continue unchanged. This is the specific in-place use of F18. Any interleaving of hits is covered. Even the empty history is allowed. No list of offers is given.

A resident means a trajectory through **actual updates**. No controller is granted access to its name. A global renaming changes nothing. If hardware admits replacements between updates, the trajectory claim is conditional on those updates accounting for all the changes. The equation for an invoked turn alone cannot identify an external wire.

## 2 · The separation law

Compare any two grades u and v as potential arguments. Their difference is $d=u+v$. Write $r_i=B(d,g_i)$ for the disagreement of their comparisons at resident i. At a positive ij,

$$r'_j=r_j+r_i,\qquad r'_k=r_k\quad(k\ne j).$$

Thus, if the recipient loses a positive answer, the actor has answer one at both cuts. If nothing is lost any old responder works. Consequently **every nonempty set of responders overlaps its successor**. The statement even holds in a degenerate space for differences initially separated. In the eight the update is elementary and invertible. Every roster remains a basis. All 255 nonzero differences are represented, and each occurs between two of the 120 generated charged grades. The [pair calculation](endure/Quotients.md) gives 56 choices of first grade per difference.

For the actual colliding pair, $B(a,b)=B(a,a+b)=1$. They must still be other to one another immediately through their own encounter. The actor still separates a from b and a from $a+b$. It is silent to the difference between b and $a+b$, which is a itself. This last distinction is carried by the recipient on both sides. These are statements about current comparison capacity. They require no measurement to have fired.

## 3 · Exactly when the same resident can persist

Draw an arrow $i\to j$ for each effective hit, discarding duplicates and the temporal order. Call this directed graph D. A difference has a continuous responder if some one resident answers one at **every** cut including launch. The resident can differ from one difference to another.

**Cycle theorem.** Every nonzero difference has a continuous responder if and only if D is acyclic. This applies in any finite rank with independent initial grades and all binary response patterns realized. It remains valid on an unbounded history of finitely many residents.

For sufficiency order the residents topologically. For any given difference choose the earliest initial responder. All earlier residents remain silent to that difference by induction. Only they could change this resident's answer. Acyclicity is a property tested on what happened. There is no assumption of a gate enforcing it.

For necessity, form a second graph H. At each hit into j expand its current actor in the **initial** basis. Draw $k\to j$ in H for each coefficient k present. Self-loops count. The shortest directed cycle length in H is precisely the smallest initial number of responders to a difference that loses them all as continuous responders. Interpret an empty minimum as infinity.

* Let S be the initial responding set of such a difference. Each j in S has toggled at least once. At one such hit the actor had odd overlap with S. Hence every j in S has an incoming H edge from S. Following predecessors gives a cycle of length at most $|S|$.
* Take S to be the vertices of a shortest cycle in H. Each vertex has just one incoming neighbour inside S. Another would shorten the cycle. Select the difference with initial responding set S, possible by nonsingularity. For each vertex some incoming actor contains its predecessor, and contains no other member of S. Its answer toggles. Every member therefore fails somewhere. Residents outside S already failed at launch.

If H has no cycle then no resident ever receives an actor containing its own initial coordinate. Hence each retains its own coefficient one forever, and D is a subgraph of H. A cycle in D therefore forces failure. Conversely a topological order for D also orders H by expanding the updates. This proves both statements. For infinite histories a cycle already appears in a finite prefix. The [Lean argument](endure/formal/Relay.lean) proves the minimum-size equivalence using the two elementary parity implications. [Exact traces](endure/evidence/relay.log) independently test both graphs.

There is an equivalent test that mentions no difference at all. Choose independently for each resident **any** grade it held at any cut. Every such mixed roster is a basis exactly in the acyclic case. Indeed a singular selection has a nonzero common perpendicular d. Conversely failure for d permits one silent selection per resident. This is a test of possible substitution in the mathematics. It supplies no historical copies to a machine.

## 4 · The sharp loss and return experiment

At E the grades 1 and 23 differ by 22. Only resident 0 separates them. The first two hits below are the smallest possible failure. The next two undo them exactly.

~~~text
cut                  launch     01      10      10      01
responding residents   {0}     {0,1}    {1}    {0,1}    {0}
~~~

[Two hits](endure/controls/Exchange.obl) and [four hits](endure/controls/Hidden.obl) execute these cases. Every individual hit has common responders. A single hit cannot give this failure.

To erase continuous response for **every** nonzero difference use the same matching at E and U. Each pair compares positively. Write $(ij,ji)^k$ for k repetitions. Do this independently on 01, 23, 45 and 67.

| Required history | Exact hits | Construction |
|---|---:|---|
| Every difference loses continuity | 16 | Four alternating hits per pair |
| Also restore the ordered roster | 24 | Six alternating hits per pair |
| Require the literal reverse of the forward path | 32 | Sixteen forward and sixteen back |

On a pair with starting grades a,b the successive rosters under alternating hits are

$$(a,b),\ (a,a+b),\ (b,a+b),\ (b,a),\ (a+b,a),\ (a+b,b),\ (a,b).$$

By the fourth hit each resident has held all three grades. No binary linear response is one on all three. At six hits both grades return. This proves the upper bounds.

For the lower bounds, if a resident changes at most once there is a linear response one on all its versions. Two distinct nonzero binary vectors are independent. For a closed roster the same argument works with at most two changes because the last version is the first. Each turn writes only one resident. Thus every resident must receive at least two changes, or three for a return. A literal reverse visits exactly the forward cuts again, so the forward leg alone must already succeed. This proves all three minima, including the general bounds $2n,3n,4n$ attained whenever even n independent residents in the stated setting have a positive perfect matching.

Compare the [24-hit loop](endure/controls/ELoop.obl) to [no hit](endure/controls/NoPrefix.obl). Both have the identical ordered terminal grades. One has zero differences with continuous response and the other has all 255. Thus **the maximal possible discrepancy in continuous response survives no test on the terminal roster**. No number of further common grade-only experiments distinguishes the histories. A future permission depending on history could do so, but would itself be extra evidence.

## 5 · The invariant that completely controls possible endpoints

Let $C(g)$ be the least set containing the roster and closed under positive sums. Every actual turn preserves it. After a hit the new pair is a and $a+b$. It is positive and generates b again. Both containments follow without any actual undo. Equivalently membership of the entire roster in **every** closed set is preserved.

For E and U this set is R, the 120 grades of charge one for the unique quadratic refinement Q with polar B and unit grades charged. **An ordered eight-grade roster g in this ambient space is reachable from E by some formal positive word exactly when $C(g)=R$.** Thus the equality is a complete test of possibility across refinements. A particular installation can withhold any word.

Here is the finite converse proof. A roster generating R spans, so it is a charged basis. Its alternating table determines charge in its coordinates by the parity of subset size plus internal edge count. The [census](endure/all.cpp) enumerates all $2^{28}$ tables, partitioning by the seven adjacent index transpositions. It obtains 12,346 shapes with multiplicities agreeing with [the independent enumeration](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de013c721a13aadb2e912dbed34fb41c8d3ff1e/new/no-origin/README.md). On nonsingular tables with 120 charged masks the [generation calculation](endure/complete.py) finds just 1,242 shapes generating all 120. The [positive search](reach/shapes.py) reaches exactly 1,242 such shapes from E. These exhaust the candidates. Three alternating hits on an edge swap its two grades. The connected graph permits all permutations by such swaps, so every ordering is covered.

Two charged bases with the same ordered table differ by a Q-isometry. To realize these, sweep one current actor through all others, skipping stationary calls. This applies its transvection to the whole basis and leaves the table unchanged. In coordinates transported with the basis each sweep multiplies the current isometry on the right by an initial generator. The orbit of the first unit under these generators contains every charged grade, so conjugation gives every charged transvection. Fix the unit masks successively in order $2,1,4,8,64,16,128,32$. At each stage the transvections perpendicular to the fixed units reach every charged candidate outside their span with the required pairings. [Checked orbit sizes](endure/evidence/all.log) are $120,56,27,10,8,4,3,2$. This exhausts the isometries by induction. The same subsequent word transports each launch choice. The total is 31,671,671 ordered tables times 348,364,800 frames, or **11,033,295,333,580,800 ordered rosters**.

This has a concrete effect. On Report 53's tree, replacing one grade by 104 while restoring the other seven is impossible. The only three independent replacements generate 39, 20 and 36 grades. [All single replacements and costs](endure/local/README.md) show that two writable residents suffice for any target anywhere, and three suffice to attain the unrestricted minimum. Both bounds are sharp.

## 6 · Forcing fidelity without specifying an answer

Can the actual equations make a receiver preserve a distinction it never asked for? Require one interpretation of recurring grades satisfying only the encountered F18 equations in any alternating binary target. Permit different dimension, degeneracy, collapsed hits and unknown comparisons. The [rigidity theorem](endure/Rigidity.md) gives an exact optimum of **35 calls** at E or U. Fourteen hits and 21 stationary calls force any interpretation to be constant or the restriction of a linear isometric embedding. In the positive-only experiment exactly 35 distinct unordered triples are necessary and sufficient. The two supplied words realize those triples in 70 hits. Minimum raw positive length remains open.

This forces a trade. **Every rigid history must break continuous response for at least one difference.** In a topological order, every grade at resident j has last nonzero coordinate j. Thus different residents never share a grade. Give the residents two different mutually silent target values, both used, and leave their target values fixed. This is a consistent nonconstant interpretation of every equation and fails fidelity. Hence rigidity requires a cycle. The 70-hit constructions actually lose continuity for 253 differences at E and 251 at U.

An image that itself meets F2 excludes constant collapse. F2 elsewhere does not. Split even one shared grade into two independent copies in the minimal positive presentation and a three-value model passes every local test. This model has positive comparison internally. Shared use of a value is doing real work.

The [arbitrary deterministic receiver](endure/Quotients.md) has a different threshold. Every merger on the full positive operation is precisely a subspace identification. All 6,720 ordered hits admit a two-symbol model. Exactly eight selected stationary equations in addition force constancy or injectivity. With visible change required on every hit, six suffice and are necessary. None of these arguments turns a stationary output into proof of an invocation.

Finally [the prior-state theorem](endure/orbit/README.md) asks D4 for all past functions together. Across this full orbit, even the post-hit ordered roster and the unordered participating pair determine no nonconstant function of the prior roster. Supplying direction permits algebraic reversal. The forced overlap, the generated set, and fidelity of one interpretation concern different objects from a recoverable past.

**The boundary is exact.** The eight cannot erase their collective ability to make distinctions by these encounters. They can exhaust every individual continuity guarantee and conceal the entire loss in a return. The law of the turn explains why capacity survives. To assert that anyone received the distinction, or that the same external source was encountered again, needs a further fact about actual access.
