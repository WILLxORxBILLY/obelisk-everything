# Orthogonality to polynomial-time tests

[Lean proof](Asymptotic.lean) · [Replay log](check.log) · [Finite signed calculus](../calculus/README.md)

## The quantifier that matters

Use the same domain X of finite binary strings for each decision problem. A question is its yes/no characteristic function. In the [original pairing](../perp/Perp.lean), a question is orthogonal to a pair of inputs if it gives the same answer on them. The class P contains the equality test for each fixed string. Therefore P and NP have the same ordinary orthogonal complement, the diagonal. Their ordinary double complements both contain every binary question, even undecidable ones. This test cannot detect the cost of a decoder.

Instead pair a question q with an entire sequence d of input pairs (xₙ, yₙ). Define

    q ⟂∞ d    iff    ∃ N  ∀ n ≥ N,  q(xₙ) = q(yₙ).

For a set S, let S^⟂∞ be the sequences orthogonal to every member. The threshold may depend on q. Requiring a single threshold for all q would reintroduce the diagonal obstruction. Take the second complement on the question side.

## The finite formula theorem

For any countable S, the double complement under this pairing is exactly the collection of questions expressible by a finite signed formula on S.

**Proof.** Every formula consults a finite list of questions. Beyond the maximum of their thresholds, both evaluations agree. Conversely, cover S by increasing finite lists. If no formula computes b, the [finite completeness theorem](../calculus/Calculus.lean) gives a pair at stage n agreeing on that list but differing on b. These pairs form a sequence on which each fixed question eventually agrees while b disagrees at every stage. This proves both directions. The empty S uses a constant empty list.

Thus, for S contained in T, if S is countable and closed under finite signed formulas, S = T exactly when their sequence complements agree. No closure of T is needed. See `Asymptotic.closure`, `escape` and `classes`. These general statements and the ordinary diagonal lemma were checked in Lean.

## Application to P and NP

The application is a mathematical argument using the [standard complexity definitions and NP-completeness of 3-SAT](https://www.claymath.org/wp-content/uploads/2022/06/pvsnp.pdf). P is countable because programs have finite descriptions. It contains constants and is closed under any fixed finite Boolean formula of polynomial-time tests. Thus its sequence double complement is P. Since P is contained in NP,

    P = NP    iff    P^⟂∞ = NP^⟂∞.

Equivalently, P differs from NP exactly if there exists a sequence of pairs of 3-CNF formulas, one satisfiable and the other unsatisfiable at each stage, on which every fixed deterministic polynomial-time test eventually agrees. Use encodings with invalid strings rejected. Include a syntax test at every stage to guarantee valid formulas, and order each pair with the satisfiable formula first. Conversely, a polynomial-time 3-SAT algorithm would distinguish every pair.

The sequence can even be sought by exhaustive search. Enumerate polynomially clocked programs, allowing repetitions, and for stage n search all valid formula pairs for a collision on the first n tests with different satisfiability. Check satisfiability by exhaustive assignment. If P differs from NP the search terminates at every stage by the preceding argument. If P equals NP it fails to terminate once the list contains a correct decider. Proving termination at every stage is exactly the missing lower bound. No sampling efficiency, common input length or distributional hardness follows.

For the [Obelisk graph construction](../../inevitability/boundary.md), map each formula to its graph with the supplied baseline coloring and the designated extra edge. A polynomial-time test on the encoded graph instances pulls back to a polynomial-time test on formulas. Hence such a separating sequence would also give graph pairs with eventual agreement on every fixed efficient test but opposite answers to whether the edge can be added while retaining three-colorability.

The machine definitions, clock enumeration, graph reduction and complexity application are outside the Lean file. Run `bash check.sh /absolute/path/to/obelisk-v6` with the compiled v6 checkout identified in the log to rebuild the five local modules.
