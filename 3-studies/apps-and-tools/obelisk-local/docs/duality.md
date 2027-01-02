# Orthogonality and the two-sided self-study

## Start with the original derivation

Ask Claude to use `research_search` with `{"collection":"extensions","name":"minimum-recovery/asymptotic"}` and then `research_read` with the returned id. The mathematical argument is in README.md. Run `lean_supplement` on id 54 for the original Asymptotic.lean, 55 for Other.lean, 56 for Calculus.lean and 57 for Limit.lean. The existing Perp and Cohen dependencies are in the base archive.

The pairing asks whether a fixed question q eventually gives equal answers on a sequence of pairs. Each q may have its own threshold. Lean proves that for an exhausted family S the sequence double complement consists precisely of questions derivable by finite signed formulas. With S contained in T and closed under finite formulas, equality of the two families is equivalent to equality of their sequence complements.

Taking S = P and T = NP uses the written countability and closure arguments. Equality would follow from one uniform deterministic polynomial-time SAT decision algorithm, including a proof of correctness and a polynomial bound. Separation would follow from one infinite sequence of opposite 3-CNF pairs on which each such test eventually agrees. The general Lean statement proves neither outcome. An ordinary pair of distinct strings can always be distinguished by equality to one of them.

## Run the tools

Each name below has a complete JSON request in examples. Use `./obelisk run < examples/orthogonality_stage.json` or pass its input object over MCP. These are data operations in problem_flow as well.

| Tool | Inputs and interpretation |
|---|---|
| orthogonal_panel | Up to 12 binary test columns over 1–512 cases and a target column. Original recovery finds minimum support. For each prefix inspect opposite_pairs and escape_pair. The decoder is an explicit signed branching circuit. Repeated identical probes and constant targets are allowed. |
| asymptotic_orthogonality | A supplied unary finite automaton describes disagreement D(q,n) for all test indices q and stages n. Give three total transition maps on up to 256 states, the different bit for each state, and an ultimately periodic target disagreement. This is an exact infinite calculation for that representation. |
| orthogonality_stage | Enumerate valid ordered 3-CNFs, including repetitions, over 1–8 variables. Use offset and limit (≤512) for formula pages. Use stage (0–12) and test_offset for consecutive test indices. Start both offsets at 0 for a prefix. Merge test columns for the same cases or concatenate cases for identical tests before comparing across pages. |
| probe_sat | Arbitrary CNF on 1–48 variables, signed one-based literals, at most 128 clauses. The empty formula is true. An empty clause is false. Supply an optional zero-based variable order. At most 32,768 simultaneous residual states. At n ≤ 6 the original selector checks the exact threshold and count. |
| duality_study | Compare up to 256 CNFs over a common 1–16 variables. Tests include four assignments and resolution refutation through width four. Set parity and affine to true to include three additional contradiction tests. Target labels are computed independently of the candidate tests. |
| affine_cnf | Exact GF(2) reduction for clauses with common variable supports forbidding affine hyperplanes. Reports an equation witness, solution count or unknown. A contradiction from a covered subset is sufficient even if other blocks remain. |
| joint_repair | Up to 32 three-literal clauses. The default runs the original record compiler and simultaneous repair search, then independently the graph coloring and exact phase comparison. With witness=true the output lists every triple and point. The optional decompose=true uses a new conditioned search on ≤10 distinct variables. |
| binary_fold | Original binary fold on 3–16 labels and arbitrary triples. Supply a binary tree of label indices to choose the cut order. Inspect a pair for forced equality. |
| endpoint_records | Original overlapping-record solver. Depths are rational strings with 0 < a < b ≤ 1, followed by three integer label IDs from 0 through 11. |
| packet_histories | Choose arbitrary packet incidences and baseline or a triple family on 3q elements. Mode early, signed or neutral. Input n calibrates the measurement. Returns extrema, histories and minimum fixed inspections. More than 512 histories stops the calculation. |
| witness_observation | Supply a binary question table, two total turn maps and a starting pair. Tests reversal, sign, and mixed rectangles. |
| witness_scalar | Use integer bit masks for the alternating form, direction, translations and controls. Find a common turn or a linear obstruction. |
| witness_compiler | Supply transitive local gates, required transfers if any, two words and an optional update. Inspect tied optima, code capacity, composition and conflicts. |

A budget error means no certified decision. A fixed-width resolution test drops larger input clauses and never derives resolvents above that width. Its failure to refute a formula leaves satisfiability unknown.

## Why the infinite check works

Represent (q,n) as two aligned unary words padded on the shorter side. Starting at state 0 apply both for min(q,n) steps. Apply test_only if q is larger, or stage_only if n is larger, for the difference. For fixed q the infinite tail is the orbit of stage_only from the qth diagonal state. A disagreeing recurrent state supplies an infinite arithmetic progression of failures. Otherwise the last transient disagreement gives a safe offset. Only a finite prefix and one cycle of diagonal states need inspection. A single uniform bound also requires that neither kind of excess can reach any disagreement from a recurrent diagonal state. In the example D(q,n) = [q=n], every q works after q+1 and no common threshold exists.

The stage search implements a bounded portion of the written enumeration, separate from that automaton model. Index 0 denotes the empty formula. Subsequent indices list clauses in radix (2n)^3, shortest formulas first, least significant literal first, alternating positive and negative. Each literal encodes a sign bit (negative is 1), |x| ones and a zero. Even tests query one encoding bit, default zero past the end. Odd tests enumerate deterministic polynomially clocked single-tape tables using inverse Cantor pairing for table size, transition digits, coefficient and degree. States begin at zero. Two additional states reject and accept. Symbols are 0, 1 and blank. The transition radix is 6 times the total states. At the specified clock a nonhalting test rejects. The independent safety limits stop the request without a verdict at more than 65,536 transitions per simulation or two million per page. This is integer arithmetic over a private tape with no system capabilities. Only the unbounded mathematical enumeration covers all polynomial tests. Early ranks repeat many trivial tests. The tool accepts no code.

## Exact search and provenance

One probe for each signed literal, a requirement to hit each variable pair, and a requirement for every clause turn SAT into a minimum repair question. At the n-probe threshold exactly one member per pair must be chosen. Two prefixes with the same unsatisfied clauses have precisely the same successful continuations. The new solver merges their counts and retains the least witness. A residual clause with no remaining literal kills the prefix. This proves exactness by induction and leaves exponentially many possible states.

In the optional decomposed joint search the palette triangle fixes color names. The last triple forces the switch away from the first color, and its edge to the spare forces the second color. Enumerate the remaining variable choices. Partition the unpinned names by co-occurrence. For each part insert the fixed palette as the first triple and invoke the original simultaneous solver with repeated colors rejected. Parts share only fixed values, so their solutions combine exactly. Check all original records again. The phase calculation here uses a compatible assignment from repair.

[Original function extraction](../scripts/vendor_duality.py) and [tests](../tests/test_duality.py) document retained bodies. Version 1.4 kept the 1.3 recovery and charge engines byte-identical. Version 1.5 adds internal signed checks on successful recovery and charge coordinates. The self-study results are unchanged. The 1.4 stage enumeration, automaton check, signed decoder construction, residual solver, parity extraction, affine test and experimental protocol are new implementations. See the [two-sided results](self-study.md).
