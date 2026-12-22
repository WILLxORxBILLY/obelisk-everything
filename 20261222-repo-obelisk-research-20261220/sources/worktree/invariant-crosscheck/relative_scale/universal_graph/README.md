# The Third Symmetry Theorem

**Fix one arbitrary vertex of an anonymous Obelisk graph and every neighbor of that vertex, individually. Unique agreement is recoverable exactly when the only graph symmetries left are the identity and one other symmetry.** The theorem applies to every nondegenerate port model. The remaining universal question is whether any legal model admits a third symmetry. This study proves the equivalence and leaves that existence question open.

[Pointwise stabilizer](OneCell.lean#L60) · [Exact fixed set](Mirror.lean#L67) · [Decoder](Criterion.lean#L59) · [Counterexample equations](Equations.lean#L131) · [Kernel receipt](receipt.log)

## What is supplied

* The admissible hidden structure is an arbitrary type of ports P and ternary table H satisfying Obelisk.One.Axiom. Write S for its guarded operation, with S(a,a,z) = z. The main proofs use at least three distinct ports. The final classification also covers fewer ports.
* Vertices are the distinct functions S(a,b,–) for a ≠ b. A presentation may use any enumeration of those vertices. The graph G has an undirected edge exactly when the two different functions commute. The record is the **whole** simple graph. No coordinates, sampled neighborhood, order of the endpoints, port partitions or chosen vertex occur in the record.
* The target R(x,y) says the two functions have equal values on exactly one input. The earlier guarded-port result PortPairs.shared proves that this is equivalent to distinct exchanges with a shared fixed port. This fact enters the correctness proof. The decoder sees only G. Where the decoder succeeds, recovering the ports and S allows all future finite compositions of the exchanges by substitution. Neither unused raw diagonal entries nor external port names are targets.
* A closed neighborhood M(x) consists of x and its neighbors. A pointwise stabilizer is the set of automorphisms of the **entire graph** fixing each member of M(x). An involution is a permutation whose square is the identity. A mirror at x means an involutive automorphism with fixed set exactly M(x).

For any legal graph with at least three ports and **any** x, these statements are equivalent.

1. Every presentation with this graph gives the same R.
2. Every graph automorphism preserves the R of one presentation.
3. The pointwise stabilizer of M(x) has exactly two elements.
4. There is exactly one mirror at x.

For 1 ⇒ 2, reindex that one model. For 2 ⇒ 3, a preserving automorphism lifts to a permutation i of the ports by the prior comparison theorem. The argument below shows that a lift fixing M(x) pointwise must act as the identity or as x. Both occur. Conjugation by x is the permutation Tₓ(y) = xyx. Its fixed set is precisely M(x), and it moves any exchange sharing just one port with x. Thus 3 ⇒ 4. The reverse implication 4 ⇒ 1 is the star reconstruction below. [Stabilizer argument](Stabilizer.lean) · [Graph criterion](Criterion.lean) · [One vertex](OneCell.lean) · [One mirror](Mirror.lean)

If a third pointwise symmetry exists, it reindexes a single legal model to give a collision. Even if that third symmetry has more fixed vertices or higher order, a second **mirror** exists too. Every extra mirror changes the agreement relation somewhere. The changed question need not involve the pinned vertex. For a failed graph the same test fails at **every** vertex. Indeed, exchanges sharing a port are carried to each other by conjugation at their midpoint. Two arbitrary exchanges can be joined by an exchange taking one endpoint from each. This proves vertex transitivity. No distinguished x is required.

With zero or one port there are no vertices. With two ports there is at most one vertex because the two orders agree. Unique agreement is identically false in these cases. [All cases](Repair.lean#L12)

## The Star Recognition Theorem

Suppose first that the permutations Tₓ have been recovered. Test every subset S of vertices using only the graph and these permutations.

1. Each closed neighborhood contains exactly one member of S.
2. For t and y in S, Tₜ(y) also belongs to S.
3. For different y and z in S there is exactly one t in S with Tₜ(y) = z.

**The passing subsets are exactly the individual ports**, expressed as the sets of exchanges through them. Two different vertices agree once exactly when some passing subset contains both. No subset is designated in advance. The tests are derived from the operation. The proof of sufficiency works on arbitrary subsets. [Definitions](Star.lean) · [Classification](Detect.lean#L58)

To verify the first test for a real port p, take an exchange z. If z fixes p, the unique member is z. Otherwise it is the exchange on the pair p,z(p). This uses the guarded law that z commutes with the exchange on c,d for distinct c,d exactly when z(c) = d. Conjugation transports both endpoints and therefore preserves the star when the conjugator belongs to it. The unique member of the star commuting with the exchange on b,c carries ab to ac. This proves the third test.

For the converse draw each member of a passing S temporarily as an edge between its two actual ports. This is only a proof device.

* Every edge ab of S has an endpoint used only by that edge. Otherwise take a second edge bd and a second edge y through a. The unique t in S carrying y to bd cannot send a to b, since it would commute with ab and violate test 1. It must send a to d. Test 1 at ad fixes t independently of y. Hence there is at most one such y. Conjugating y by ab gives a different second edge through a, a contradiction.
* Let a be the endpoint used only by ab. If a disjoint edge cd also belonged to S, test 1 at ac and ad would give two members of S sending a to c and d respectively. Both carry cd to an edge containing a, hence to ab. They are different. This violates test 3.
* Consequently all other edges of S pass through b. A proper subset of the star through b cannot pass test 1, because that star already supplies exactly one member of each closed neighborhood.

If mirrors are unique at one vertex, transitivity makes them unique everywhere. At every vertex the true conjugation is a mirror, so the graph selects each Tₓ without naming ports. The above decoder then recovers the actual stars. Different recovered stars meet at exactly one vertex. For two distinct stars A,B let x be their intersection vertex. To evaluate S(A,B,C), find the member of C in M(x). If it is x, return C. Otherwise return the other star through that member. For A = B return C. This recovers the normalized table up to relabeling. [Table construction](Codes.lean) · [Reconstruction proof](Resolution.lean)

## The Lift Dichotomy Theorem

Write x = ab for this proof. A port permutation i lifting a graph automorphism fixing M(x) preserves each two-cycle pair p,x(p) setwise. Away from a,b, every p therefore satisfies i(p) = p or i(p) = x(p). It remains to rule out swapping a,b and independently changing the choices at other ports.

The guarded law supplies an injective sequence u of ports away from a,b with S(uⱼ,uⱼ₊₂ₖ,uⱼ₊ₖ) = a for k positive. It is constructed by counting repeated translations derived from exchanges. Color the indices according to the two options for i. A monochromatic three-term progression exists by the imported combinatorial theorem. Applying i to the displayed operation gives a in either color, since x also fixes a. Thus i fixes a. Reverse a and b to fix b.

If i moves q and fixes p off the axis, apply i to S(a,p,q). It cannot leave that result fixed, by injectivity of S(a,p,–). Sending it to its x-image would make the two different exchanges on a,p and a,x(p) agree at i(q) away from a. That contradicts the contact law. Hence either i is the identity or it agrees everywhere with x. This controls all pointwise symmetries that preserve the answer. **It does not assume an arbitrary graph symmetry lifts.** [Progression](Probe.lean) · [Dichotomy](Stabilizer.lean)

## The Infinite Disagreement Theorem

Each row of R has zero hits in M(z) when the row vertex belongs to M(z), and exactly two otherwise. This follows by applying the one-member property independently to its two endpoints. If an answer changes, every neighborhood containing that column must acquire an opposite change on the same row. For every vertex y and any finite set F missing y, a neighbor z of y exists with M(z) missing all of F. The progression argument proves this even when two vertices can have many common neighbors. Color each sequence index by an alleged blocker in F and whether it fixes the port or agrees with y there. Three equal colors would give three fixed ports, or agreement at a shared fixed port and another input. Both are impossible.

Hence every changed row gains infinitely many positives and loses infinitely many. Symmetry forces infinitely many changed rows. [Escape](Probe.lean#L119) · [Balance](Balance.lean) · [Propagation](Boundary.lean#L113)

## The Third Answer Theorem

A graph cannot have exactly two possible full answers. If just R,T were possible, every conjugation from the first model would preserve R and permute the two answers, hence preserve T too. In the second model it would then lift and be its own corresponding conjugation, by the lift dichotomy. The star decoder would force R = T. This is a conditional lower bound of three, with no assertion that three is attainable. [Proof](OneCell.lean#L74)

## The Minimum Conjugation Theorem

On a fixed legal graph with at least three ports, two presentations have identical agreement relations **if and only if** their conjugation permutations agree at every vertex. One direction is the star decoder. In the other direction each conjugation of the first presentation preserves the shared answer, so the lift dichotomy identifies it with the second presentation’s conjugation. Consequently every successful repair determines the entire table of conjugations on that graph. The conjugation table itself suffices. This is a minimum in information content, with no claim about the size of a particular serialization. [Exact repair via Obelisk recovery](Minimum.lean#L60) · [Attainment](Minimum.lean#L70)

For a fixed graph, the possible answers are the distinct realized relations, after identifying presentations giving identical answers. A side record on this quotient succeeds exactly when it separates those answers. The identity on that quotient attains the bound. Equivalently one can retain the distinct passing families of the full legal-family test below. The minimum number of record values is exactly the cardinality of the answer set. In a failure case one bit cannot repair the whole relation. For a **single disputed pair** one bit suffices and is necessary, by recording its Boolean value. For arbitrary presentations a tag suffices exactly when each remaining equal-record pair differs only finitely in one direction on every row, which forces equality. These statements use Obelisk.recovery_iff_constant_on_fibres. [Fixed-graph recovery and repairs](Repair.lean#L63) · [Row criterion](Boundary.lean#L145) · [Mirror criterion](Mirror.lean#L67)

There is an independent graph test for possible answers. Quantify over families of vertex subsets. Require one member of each subset in each closed neighborhood, two subsets per vertex, exactly one vertex per pair of distinct subsets, at least three subsets, and the port axiom on the table reconstructed at their intersections. This last law is checked explicitly. A family passes exactly when it realizes the indicated answer by some port model. Two different passing families have different answers. This is distinct from the three tests using recovered conjugations. [Legal families](Codes.lean) · [Soundness and completeness](Resolution.lean) · [Injectivity](Boundary.lean)

## The Countable Witness Theorem

Any failure on an arbitrary carrier occurs on a countably infinite induced graph. Start with the two vertices of a disputed pair. In both presentations add all pairs of endpoints already seen, and for each seen exchange z and seen port p add the pair p,z(p) when moved. Iterate and take the union. Each stage is finite. The resulting visible ports in each presentation are closed under all exchanges. The full guarded law restricts, since every sample in the restricted table remains a sample upstairs. Edges restrict by the swap criterion. Unique agreement restricts by the shared endpoint characterization. Thus the same pair still disagrees. The two presentations are used to prove existence of a small witness, never to furnish the decoder. [Submodel](Submodel.lean) · [Restriction](Restrict.lean) · [Least closure](Hull.lean) · [Universal equivalence](Repair.lean#L100)

## The Four Generator Theorem

The kernel reduction in [Equations.lean](Equations.lean#L131) gives one unknown normalized operation and two unknown binary functions l,r on a single carrier. They encode the outputs of a proposed extra mirror on unordered input pairs. Requiring l,r to give the same ordered output on reversed inputs is a choice of representation, obtained by choosing one ordered representative per image vertex. No ordering is provided to the graph decoder. The five checks are distinct outputs, invariance under input reversal, return after two applications up to output order, the exact fixed set, and preservation and reflection of edges. One witness cd must differ from ordinary conjugation by ab. Four constants a,b,c,d suffice. If cd were ab the fixed-set condition would contradict the discrepancy, so at least three ports occur.

The following finite obstruction argument is a written deduction from that reduction. Normalize the diagonal, and expand the two sample witnesses as universally quantified variables in the antecedent of the law. This is equivalent since each witness occurs only in that antecedent, and either sample can also equal the reference. The resulting sentence has only universal clauses and ground constraints with the four constants. Any model restricts to the substructure generated by those constants under S,l,r. Equality of terms is the sole information needed to describe such a model.

For depth n list all terms of depth at most n. Enumerate equivalence relations on this finite set. Keep only those respecting congruence whenever all the terms are present, and satisfying every ground instance of the constraints fully present at that depth. Include all substituted variables in this depth check. Restriction preserves these tests. If each depth has a survivor, one can choose a survivor with arbitrarily deep extensions, then a child with the same property, and repeat because each level is finite. The union along the branch is a congruence. The quotient of all terms by it satisfies every clause, since every finite instance appears at some depth. Conversely any genuine counterexample supplies such a branch.

Thus **universal recovery is equivalent to some finite depth having no surviving pattern**. This gives a complete search for positive proofs, with no known stopping depth in the negative case. An individual surviving finite pattern is insufficient. No empty depth or full infinite branch was established. [Solver encoding](obstruction.smt2) · [Independent probes](search.py) · [Results](search.log)

## Evidence and replay

The earlier rational theorem and its adversarial checks were replayed from the frozen study archive. A division-ring example breaks the earlier two-mark shortcut. Its algebraic explanation is a written witness. Neither that shortcut nor the rational trace descent is assumed in this proof. The argument uses the guarded port law, elementary combinatorics and a theorem on monochromatic progressions of natural-number indices. No commutative port arithmetic, common-neighbor uniqueness, P = NP hypothesis, physical interpretation, external observer or finite-observation bound is assumed.

The diagram shows an induced fragment of the earlier rational model. In the drawing X is the pair infinity and 0. A,B are the opposite pairs at 1,8. C and D are {3,1/3} and its negative. E and F are {12,16/3} and its negative. The two bridge vertices G,H are {2,7} and its negative. Every displayed edge was checked by the rational harmonic equation after clearing denominators. Coordinates only specify a layout. With bridges omitted the left-only swap fixes additional vertices, so it is a pointwise symmetry of the small sample and fails the exact fixed-set test. With bridges present it also breaks edges. Separate solver controls add two more **leaves** to the seven-vertex fragment, in place of the bridges, yielding a spurious second involution with exactly the required fixed set on that fragment.

Use `sh verify.sh receipts` to check the saved first-pass logs and replay the graph enumeration. Use `sh verify.sh` to check all 17 new modules with local compiled dependencies. After extracting the package, `sh verify.sh bootstrap` replays the bundled prerequisite archive first. The optional `full` mode also needs the original sibling study. Checks run one module at a time under Lean 4.36.0 with `lean -j1 -DwarningAsError=true`, using the read-only shared cache. No Lake builds. The 115 printed theorem dependencies were audited against propext, Classical.choice and Quot.sound. [Receipt](receipt.log) · [Axioms](verified.log) · [Prior replay](prev/graph-lean.log)

The bounded solver returned unknown for the unrestricted problem, the case where the disputed vertex shares a port with the center, and the disjoint case. It ruled out a discrepancy at a commuting vertex. The independent solver run uses `Z3=/path/to/z3 python3 -B search.py`. The SMT translation and finite-depth argument are separate from the checked Lean results. Solver outcomes do not certify the universal conjecture. All changes belong to this study.
