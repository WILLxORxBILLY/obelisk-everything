# Where does the seventh link come from?

[8K diagram](six-8k.png) · [Census](census.py) · [Replay](verify.txt) · [Earlier phase calculation](previous.md)

The [foundational account](../otherness/OTHERNESS.md#L13) distinguishes a symmetric, irreflexive difference with some positive pair from stronger claims. The [historical wording](../unify-land/research/codex-studies/axiom-backend/EVIDENCE.md) and the [witness assumptions](../witness-independence/REPORT.md#source-and-scope) are separate sources. Here I test the relation reading of otherness. Four names per side, binary disagreement and an operational interface are additional structure.

## The Unmarked Encounter Theorem

Even granting two four-name inequality tables, a uniquely definable cross relation is empty or full. Any possible cross pair can be renamed to any other by independent permutations of the two sides. Truth of a formula using only the two tables survives these renamings by induction on the formula. Hence all sixteen cross pairs receive the same answer. See the [formal language](../witness-independence/Language.lean).

Alternatively, if cross differences may be additional facts, every binary table extends the same two local inequalities to a symmetric irreflexive relation by using its transpose in reverse. If difference must be literal inequality of values, cross equalities form a partial matching since names within each side are distinct. Then at least twelve cross differences occur. Neither reading forces seven. A set of possible shapes may still be invariant without choosing one labeled realization.

## The Six-to-Seven Theorem

Take uncolored bipartite tables with four names per side, covering every name. Require each name to have a distinct structural role within its side, meaning no nonidentity pair of side-preserving permutations fixes the table. Minimize the number of links. These are experimental requirements. **The unique minimum up to renaming is a six-vertex path and a separate edge. The inverse of its binary disagreement map has exactly the earlier seven-link shape.**

Proof. With at most six edges the eight vertices have at least two components. Two isolated edge components could be exchanged. A three-vertex component has interchangeable leaves. Therefore at most two components are possible, with sizes 2 and 6 or 4 and 4. Six edges are necessary, and at equality each component is a tree. A rigid four-vertex tree must be a path, so two such components could be exchanged. The six-vertex tree has three names on each side. A degree-three vertex would touch the entire opposite side. The other two on its own side must then be leaves. If they share a neighbor they can be exchanged, and otherwise their two branches can be exchanged. This leaves the path, whose reversal interchanges sides and is excluded. Both components have unique perfect matchings forced from the leaves.

Identify matched names. Index along the path so the two remaining entries are (1,2) and (2,3). Write A = I + N over the binary field. Now N² has just (1,3) and N³ = 0. Consequently

    A⁻¹ = I + N + N²
    (I + N)(I + N + N²) = I.

![Six comparisons and their exact inverse](six.png)

The first two answers disagree precisely when x₁ differs from x₃. To recover x₁ the decoder must include y₃. This is a dependency of the answer, independent of how a circuit implements it. The seventh entry closes the only two-step chain after matching. The inverse is the matching plus the square on rows 1,2 and columns 2,3. They share (2,2). This is the [previous shape](previous.md#the-matching-and-square-theorem) after renaming. Taking ordinary transitive closure of the matched arrows also gives this shape in this example. Reachability and binary inversion need not agree in general.

No requirement of invertibility entered the minimum proof. Conversely asking for recovery of every four-bit input already forces coverage, since a missing column loses a bit and a missing row leaves at most eight outputs. This is a calculation on four-bit signals. A does not preserve the odd witness domain, as a singleton in column two goes to two bits. No witness evolution has been inferred.

## The First Loop Theorem

If a cycle is required alongside coverage and distinct roles, the unique minimum is that same seven-link shape. A cycle is relevant because [free equality comparisons](../otherness/Forest.lean) lose independence precisely at a cycle under the conditions there. This motivates the test without requiring the encounter to contain a cycle.

Six links gave a forest. At seven with a cycle there must still be at least two components. The size argument above still applies. A cyclic four-vertex component is a square with interchangeable vertices. Thus there is a separate edge and a six-vertex component with six edges. A six-cycle has rotations. A four-cycle leaves one extra vertex of each side. Attaching them as one tail leaves two square vertices interchangeable. Attaching them separately marks one square vertex on each side. The resulting two leaves force their neighbors, then the remaining vertices, and this is precisely the claimed shape. In particular the encounter is disconnected. Requiring connectivity would exclude it.

## The Phase Symmetry Theorem

Full structural distinction is stronger than existence of an invariant alignment. Take two identical two-by-two blocks with rows 11 and 01, all other entries zero. This six-link invertible table permits exchange of the blocks. Exactly 40 of the 72 shared alignments survive that exchange. To check, the exchange acts as a double transposition on the four names. For each side enumerate all 12 roots of complement on odd subsets. Conjugation by the exchange fixes four roots and reverses eight. Hence (4² + 8²)/2 = 40 pairs up to simultaneous inversion. The [enumeration](axes.py) tests the full stabilizer of every invertible shape through seven edges. Invariance permits candidates but supplies no selection rule. Even rigidity alone leaves all 72 invariant. Selecting the matching and square as separate questions supplies the earlier uniqueness result.

## The Operational Independence Theorem

Hold the seven-link table fixed. The following extensions agree on every static comparison. They separate what can be computed mathematically from what the participants can do.

| Target | Counterexample or conditional result |
|---|---|
| Encounter | Two separate inequalities allow no distinguished cross edge. A rigid minimum yields six. Exact binary recovery then yields seven. |
| Recurrence | A one-shot device can return the table answers and halt. A second device can feed them back. Even allowing repeated steps, copying a bit and negating it give distinct uniform local updates. |
| Retention | In the earlier parity protocol, overwrite each vertex's previous answer after transmission. The third bit still identifies the swap pairs. Keeping all three instead identifies four roles. A final local record distinguishing four roles needs at least two bits, achieved by the two membership bits in the [three-round proof](previous.md#the-three-round-theorem). This bound concerns local records with no further query. |
| Independent action | With identical records allow just the identity and simultaneous W, or allow W on each side independently. Both menus are closed under composition and reversal. The first gives six profiles and the second sixteen for the same two questions. |

A reversible alternative to repeated operation is the [archive counterexample](../Otherness-Reuse/README.md). Forcing the inverse as a function does not force anyone to run it. The next missing implication is whether a participant must be recoverable from the other's answers alone and whether that recovery can actually be used. Test that before adopting minimality or full role distinction as a law.

## Replay

Run python3 -B census.py, python3 -B axes.py and python3 -B phase.py with assertions enabled. The census partitions all 65,536 tables into 317 shapes by independent permutations. Orbit size 576 is equivalent to trivial stabilizer. The depth column in census.py is a bounded parity experiment. The counts for the two distinguished shapes use only rounds one through three. In axes.txt the columns are row masks, link count, stabilizer size and invariant alignments. The earlier checker is preserved as phase.py. Run python3 -B figure.py to regenerate the vector diagram. The arguments are written proofs and finite Python checks, without new Lean certificates.
