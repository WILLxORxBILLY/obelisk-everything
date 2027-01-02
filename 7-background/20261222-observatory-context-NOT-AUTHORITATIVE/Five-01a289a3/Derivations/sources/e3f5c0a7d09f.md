# Finite participation, infinite histories and reversibility

[Interactive witness](witness.html) · [Lean proof](Temporal.lean) · [Axiom report](temporal.log) · [Fixed-carrier graph](graph.md)

**Even if every actual configuration is finite, connected, bounded in degree and entirely accessible by finite chains, two beginningless histories can merge.** Finiteness at each instant supplies no common bound across the past. There is an alternative sufficient condition for reversibility. Each pair of distinct complete states must admit some distinguishing readout with finite-dimensional dependence on delay. The bound may depend on the pair.

## 1 · What otherness generates

Take the weakest premise to be a positive comparison between distinct participants with silent self-comparisons. The two endpoints can already be distinguished by comparison with one of them if the comparison is available. The same two participants and link can persist unchanged, or the two roles can interchange forever. Neither example supplies unrestricted new capacities. Thus a bare relation entails no unbounded production. If the specified lawful operations are only binary sums and transvections using already generated directions, d independent seeds never leave their binary span of size 2^d. This is a restriction on those operations.

**One countably infinite set of finite preparations.** The [earlier recursive comparator](../addresses/README.md) supplies more structure. On disjoint pairs AA, BB emit nothing, AB emits A and BA emits B. The completion test accepts the empty word, rejects an unmatched letter at any pass and otherwise recurses on the emitted word. The empty preparation and two letters suffice. A toggles the outer pending bit. The substitution L sends A to BBABBA and B to BABBABBABA. Each substituted word leaves that bit unchanged while sending the chosen letter down two comparison passes, independently of the bit. Thus L iterated i times on A toggles bit i and preserves the others. Finite compositions produce every finite-support assignment. Two different assignments can be separated by appending the toggles that clear one of them. The other has a pending bit somewhere. The [original proof](../addresses/Probe.lean) handles equality under all suffixes.

There are countably many finite words, hence exactly countably many reachable response classes in this example. Every finite block is independently writable. The commands require an executable input history and retention of the relevant replies. Their existence forces unbounded capacity in an exact realization. It does not build a physical realization or select a command. A finite alphabet of commands from one seed cannot specify every infinite binary sequence by finite words.

**All infinite assignments simultaneously admitted.** The [fixed-carrier construction](graph.md) goes farther on state space. A connected countably infinite relation of maximum degree ten admits all infinite binary sequences as distinct predecessor graphs under the same self-squaring rule as [the preceding study](../self-trigger/README.md). Each bit has a finite anonymous read and changing one preserves every vertex degree. All graphs have beginningless histories with a common complete future. The countable carrier is supplied and the rule updates the relation globally. This is a compatibility proof. The next example removes the need for an infinite carrier at any instant.

## 2 · A finite connected world at every instant

Build a complete graph on four vertices. Attach a chain of n cells to one vertex. Each cell contains a center linked to the preceding center (or the anchor), and two smaller neighbors linked to that center. The two smaller neighbors are linked to each other precisely for bit one. The anchor is the only four-clique. The word runs from anchor to tip in the picture. Lean lists it tip first.

**One autonomous rule.** Delete every degree-three vertex having exactly two neighbors of degree at most two, together with those two neighbors. Count degrees in the input. Keep the induced graph on all remaining vertices.

Only the tip qualifies. Interior centers have degree four, satellites have degree at most two, and anchor vertices have no small neighbors. The empty anchor is fixed. The rule is invariant under every relabeling and uses only a radius-two neighborhood. Maximum degree is four. A nonempty step changes the carrier by exactly three vertices. The rule permits deletion and assumes no record of deleted vertices. The anchor supplies a relational asymmetry. Neither that geometry nor execution of deletion follows from otherness.

Take any infinite bit assignment b. At stage −n use the finite graph for b₀,…,bₙ₋₁. Use the empty anchor from zero onward. Each stage has a predecessor on the same history. Each has just 4+3n vertices for n ≥ 0 steps before merger. Every bit individually reaches the tip and can affect its local comparison after finitely many steps. No observer or readout is needed to execute the rule. For any width n all 2^n assignments are possible. Reading the successive tips returns those bits in reverse order. Thus all words are distinguishable before their information is lost. The realized graph at each stage is finite, and the set of all such finite graphs is countably infinite. The family of complete histories has continuum cardinality.

Even an unbounded supply of independently specifiable bits is unnecessary for merger. Restrict these histories to all-zero words of all finite lengths and their transitions. Length one and length zero merge. The sole variable is a countdown. Equivalently take a path of 2n+2 vertices and simultaneously remove every leaf whose neighbor has degree two. Both ends are treated identically. No chosen end, bit labels or permanent four-clique are required. This example still presupposes an unbounded past. It gives no forward production of infinite matter.

Directly by **Obelisk.recovery_iff_constant_on_fibres**, on all n-cell inputs, the record after k steps for 0 ≤ k ≤ n is the remaining n−k bits. Each fibre contains exactly 2^k old words. A supplement recovers the former word iff it is injective on each fibre. The erased k-bit suffix is sufficient and no smaller alphabet works. The same reasoning applies up to relabeling because the anchor and successive cells are intrinsically determined. The supplement is hypothetical.

## 3 · What a finite chain means

If each actual event acts only on its local inputs, a change that affects a later result after finitely many events has a finite chain of actual dependencies. Work backward from a changed output. With a fixed deterministic rule at least one input must differ. Follow such an input at each preceding step until reaching the source. Schedules and choices affecting the outcome must be counted among the inputs. If event arities and the derivation are finite, the entire dependency tree is finite. More generally, a finitely branching ancestry tree with no infinite backward branch is finite. Otherwise some child has an infinite subtree, and choosing such children repeatedly constructs an infinite branch.

A bare link says nothing about allowed causal laws. A global rule could report one precisely when every member of an infinite collection is one. At all ones, each single coordinate matters but no finite inspection certifies the answer. The rule can connect components disconnected in the original graph. Counting the new dependency itself as an actual relationship gives a direct link by definition. This example distinguishes the lack of a finite joint certificate from the lack of an individual dependency. Neither a global test nor a finite propagation law follows from bare otherness.

A strictly collective example is the distinction between finitely and infinitely many occupied places on a binary ray. Every finite inspected pattern has extensions of both kinds. Changing any finite set of places preserves the answer. The whole relation determines this distinction, yet no finite inspection of its links witnesses either value. Giving that property an actual effect at the root requires an additional law. If the root can simply read the answer, that read is itself a new dependency.

Even granting all the local assumptions, “each participant has some finite route” leaves route lengths unbounded. The finite graph family above also grants a finite maximum distance at each instant. These maxima grow into the past. For reversibility a common finite complete state set across the histories would suffice. With that bound one repeats a state on any sufficiently long predecessor chain, so determinism puts the endpoint on a cycle. The cycles are permuted. Finiteness of every separate snapshot does not entail this bound.

## 4 · A criterion that survives infinite worlds

Let B be the states lying on full backward histories of a deterministic autonomous map T. Then T maps B onto B. Fix two histories uᵢ, vᵢ indexed backward from distinct states u₀,v₀ with Tu₀ = Tv₀. Take any numerical test q distinguishing u₀,v₀. For i,j ≥ 0 form

    Mᵢⱼ = q(Tʲuᵢ) − q(Tʲvᵢ).

For j = i we have the same nonzero difference q(u₀) − q(v₀). For j > i both states coincide. Every leading n by n matrix is triangular with nonzero diagonal, hence has rank n. Any linear relation among finitely many delayed functions q, q∘T, q∘T², … would give a relation among columns of a sufficiently large such matrix. **Every test seeing a merger has infinitely many linearly independent delays.** The result needs no independent preparations, probability law, finite carrier or geometry. The two histories themselves witness every lower bound.

The Lean statement allows a test with any output type. At each delay i, the two example states agree on *every* strictly later value but disagree on the i-th. Even an arbitrary function of the entire later sequence cannot reconstruct it. This is the direct [Lean theorem](Temporal.lean). Linear independence of functions does not imply free specification of every output pattern. The countdown's test “length is one” gives an identity matrix even though on a single trajectory it can fire at most once.

**Corollary.** Suppose every distinct pair in B has some separating numerical test whose delays span a finite-dimensional space on B. Then T is injective there and hence bijective. This allows infinitely many tests, unbounded individual rank bounds and an infinite world. In physical terms the premise asks that, for a suitable distinction, the same test at every delay can be expressed using finitely many fixed functions of the present. It is stronger than finite spatial access. Logical inversion on B supplies no mechanism for running the inverse.

With arbitrary mathematical tests allowed, the criterion is also necessary. If T is bijective on B, separate different orbits by an invariant orbit indicator. On a finite orbit a singleton indicator is periodic. On one infinite orbit write y = T^k x, k nonzero, and mark the positions congruent to zero modulo |k|+1 from x. Extend that test by zero off the orbit. Its delays are periodic and it distinguishes x from y. These predicates can require complete orbit knowledge. The converse need not hold for the physically admitted tests. For instance on the invertible two-sided binary shift, the successive delays of a nonconstant finite-coordinate read have disjoint supports along a suitable subsequence and are linearly independent by varying each block separately.

## 5 · Cross-session synthesis and verification

The five source readouts reconcile their earlier turn indexes and latest continuations. The snapshots total 210 turn starts including interruptions and this live turn.

| Session | Starts | Contribution here |
|---|---:|---|
| [JOINT RECORD](F.md) | 65 | A finite causal route to each distinction can have unbounded length. |
| [CLOCK](C.md) | 35 | Exact communication over independent blocks counts the choices that must survive. |
| [OTHERNESS](O.md) | 54 | Closure of a finite binary span limits generation. Infinite rank needs additional directions or different rules. |
| [ONE BIT](B.md) | 18 | Infinite profiles and independent response rank differ. The delayed triangular witness connects rank to erasure. |
| [HERE](H.md) | 38 | Recursive words give finite addresses. Beginningless merger tests the assumption of finite total state space. |

The three subsequent reviews covered the connected construction, temporal separation, and physical production versus abstract state availability. The finite cell construction and Lean formalization are part of the final synthesis.

- [Temporal.lean](Temporal.lean) and [axioms](temporal.log) cover the triangular equalities, impossibility of later prediction, the later-formula and repeated-delay sufficient conditions, and finite words realizing arbitrary blocks with a common future. Lean 4.36.0, lean -j1 -DwarningAsError=true Temporal.lean. No Lake builds.
- [Finite graph checker](finite.py) and [results](finite.log) compare the graph rule with every deletion on all words through length ten after shuffling names. The [infinite graph proof](graph.md) has its own finite controls.
- The graph realizations, field-valued rank argument, converse and applications of the fibre criterion are written deductions. No new frozen-engine run or certification of those deductions in Lean is claimed.
- [Interactive diagram](witness.html) and [control tests](check-ui.js) run locally. The tests use a DOM stub and count the graph marks and nonzero diagonal entries.
