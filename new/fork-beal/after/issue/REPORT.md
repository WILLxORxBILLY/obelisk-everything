# Report 13 · Can the issuer find a witness?

[Proof and replay index](README.md) · [Report 12](../repair/REPORT.md) · [Exact base](https://github.com/WILLxORxBILLY/obelisk-everything/commit/3ddbc56f34b8b733a2fbc5a3dec3df5ff9c18d78)

**The universal implication from $D_m$ remains open.** We have a constructive comparison method, an exact characterization of its uniform cost in complexity assumptions, and a way to detect when an issuer has silently supplied outside information.

## 1. What is actually issued?

[Policy theorem](POLICY.md) · [Lean](Issue.lean)

A public deterministic issuer can choose the next command from the original disclosure and all earlier receipts. Its literal instructions can disclose information missing from a projection of those receipts. They cannot add independent information to the complete ordered stream given the charged initial state. In the finite model every minimal set of worlds with no common witness must admit a question that removes at least one member under **every** reply. That condition is also sufficient with unbounded precomputation. A colouring gives the exact number of distinct informed initializations needed if it fails. Producing the policy within the clock is a separate requirement.

## 2. Can a solver discard a prefix safely?

[Full proof and clock](WINDOWS.md) · [Native witness](native/Select.obl)

Under $D_m$, deterministic polynomial witness extraction for arbitrary half-dense circuits is equivalent to uniformly generating the following comparisons. List polynomially many ways to pair samples from two prefix restrictions with exactly uniform marginal distributions. When one prefix has a significant density lead, each losing prefix must have at least one test that can never register a win against the leader. It does not matter which. Every test favours the leader often enough in the opposite direction by averaging. Require success under all tests, using fresh attempts. One exclusion call then deletes a prefix safely. When no significant leader exists any answer is safe. The algorithm never measures a density or accepts an answer on an invalid question as a witness.

With the explicit small flag allowance of W1, universal generation **by itself** is equivalent to $\mathrm{prBPP}=\mathrm{prZPP}$. This direction uses no exclusion program. Conversely under deterministic dense search we can even generate a single invertible pairing per comparison. Together with [C2–C3](../repair/CAPACITY.md) this yields an exact characterization of conservative capacity production. A generator informed of a good pairing is a strictly different specification. Existence of pairings for individual inputs is trivial by sorting the entire cube.

The companion [native check](native/verify.log) implements an actual two-bit witness in the original language. It computes the chosen row, column and the value of that selected entry. It certifies success on every nonempty predicate and failure on the empty one. This finite calculation makes no general derandomization claim.

## 3. The 424-law experiment

[Proof, policy and cross-source audit](OBSERVER.md) · [Exact cases](observer.json)

Observer's five disclosed positives admit 424 alternating laws as equations. Their issuing guarantee supplies orthogonality computed from earlier paid measurements and determines one law. The independent replay covers 499,968 starting pairs and 50,592 messages. With that guarantee withheld, seven more signed polar reads suffice and are necessary to test the predicted law. Learning an arbitrary consistent law takes exactly nine adaptive or ten fixed reads. At nine, at least three distinct whole instruction lists are necessary. Seven fixed reads determine which two of three remaining coordinates to request, achieving the bound. This identifies a law, leaving the history issue separate.

The [dictionary and enactment check](OBSERVER.md#o5-the-32-words-force-and-actual-service) covers all 32 names and prices, actual Force alternatives, and the distinction between admissible histories and the history that occurred. These are rank-six results with explicit measurements. They give no general algorithm for Boolean disclosure.

## 4. A circuit class with computable capacities

[Disclosed port theorem](PORTS.md) · [Lean](Ports.lean) · [Executable inspection](ports.py)

Consider fixed schedules on affine inputs, using binary sums, actual F18 turns and affine requirements on the recorded profiles and hits. Measure the number of values of one slot at a fixed time over a subset of accepted seeds. Suppose polynomially many unknown subsets cover the successes and each slot at each cut takes at most two values per subset. An affine splitting algorithm estimates the acceptance fraction to inverse polynomial accuracy on **any** prefix with polynomial total work. Hence C3 yields actual conservative capacities for sufficiently rare marked predicates in this representation. One subset of inverse-polynomial mass already suffices for witness search. No such subset is handed to the algorithm.

For three possible values, even one required hit and fixed instructions with cleanup can express general dense search. Furthermore, preserving all accepted tapes of the binary inner-product graph under any such recompilation demands exponentially many two-value subsets. This is an obstruction to a particular universal compiler. The same graph has an easy single witness.
