# Report 08 · Lean verification of the compiled scan

[Proofs](Scan.lean) · [Axiom receipts](Scan.axioms.txt)

From this directory use Lean 4.36.0. The file imports only `Init`.

```sh
out=$(mktemp)
lean -DwarningAsError=true Scan.lean > "$out" && diff -u Scan.axioms.txt "$out"
```

The verified run returned exit code zero. The file reports 62 theorem dependencies. They are drawn from `propext` and `Quot.sound`. All numerical checks use kernel reduction. No theorem assumes an oracle for a predecessor, a supplied actuator identity or a previously saved word.

## 1. Finite-state weighted suffixes

A `Scan` has a transition for each bit at each remaining depth and an arbitrary nonnegative terminal weight. A legal input consists of exactly the required number of bits and a predecessor ordinal below the weight at the reached leaf. Weight zero disables every ordinal at that leaf.

* `Scan.build` tabulates one finite array per layer, from terminals backward. For width w and depth k its stored rows contain exactly w(k+1) integer cells. `Scan.tabulated` shows equality to the mathematical sum over suffixes. Two transitions to the same child contribute twice.
* `Scan.push_pop` and `Scan.pop_push` prove both directions on the entire valid domain. `padding` and `reject` handle unused ordinals and malformed bit words. `inverse` gives the precise graph equality. The recovered bits and predecessor ordinal are computed from the current state and ordinal alone.
* `Scan.merge_total`, `merge_legal`, `merge_push` and `merge_pop` permit a depth-dependent relation between two recognizers. They require related terminal weights and related successors on each ordered bit. They preserve all counts and both exact routing functions.
* `Scan.top_down` proves that a forward circuit can initialize the accumulator with the incoming ordinal and add skipped left weights as the bits arrive. The validity check uses the original ordinal and the reached leaf weight. `forward_safe` proves that every chosen intermediate sum fits whenever the total fits. An unselected speculative sum may wrap. `fit` gives the corresponding local inequalities for subtraction.

## 2. Symbolic compilation on shared geometry

A `Mixed` scan uses data bits at some layers and decision bits at others. The explicit binary specialization gives weight zero to branches incompatible with the supplied data. `symbolic_ok` proves that summing both successors pointwise on decisions and retaining a switch on data gives this specialization's total when a single geometry is bound. `data_push` and `data_pop` justify advancing along a data wire without consuming any ordinal capacity. `Program.incompatible` gives a two-value counterexample to evaluating the summands with independent geometry.

A `Msg` has an explicit zero, a vector of terminal values indexed by time or a data split. `Msg.add` recurses on paired children of the same data test and adds leaves pointwise. `add_ok`, `unordered_key`, `zero_node` and `doubled` justify evaluation, unordered caching keys, zero suppression and repeated decisions. `Program.compile_ok` proves equality between compiled message readout and the actual tabulated scan for every state, time and geometry. `rank_decision` and `select_decision` justify substituting the readout at the zero successor into both operations. Data probes are indexed by the number of data bits remaining after the probe. Index zero is the last data wire. The implementation numbers them from the other end.

These recursive expressions specify the meanings of the shared nodes. Node IDs and hash-consing in [the Rust emitter](../src/dag.rs) implement sharing. The cell bound applies to the finite-state array computation. It places no independent polynomial bound on the size of an arbitrary reduced decision diagram.

## 3. Arithmetic, routing and the ten-call control

`Arithmetic.full` checks the XOR and AND expression for carry. `ripple_exact`, `sum_ok`, `compare` and `sub_ok` apply at arbitrary bus width. Integer input pairs are little endian. Complementing the second input and setting initial carry to one yields a final carry exactly on greater-than-or-equal. The low bits then give the exact nonnegative subtraction. The switch, OR and complement identities are also checked.

`Wave.scatter` and `unique_path` verify how a selected bit advances a single active channel. `Wave.readout` proves the XOR of masked output columns gives the unique active row. `same_dest` justifies rerouting a shared child without splitting the signal. This is different from counting both decisions in a suffix sum.

`RankSix.collision` computes both extreme ten-call words at all 64 initial profiles, including absorbing failure at zero. Both words give the partial effect taking 1 to 4 and failing elsewhere. `RankSix.forty_four` checks the 44-bit width, the twelve left weights observed on the last native undo, the forward arithmetic, prior ordinal and rejection of two padding values. `RankSix.symbol` checks the paired decision order with actor 63, hyperplane functional 59 and predecessor displacement 58. The observed left weights are test data for the arithmetic check. The native circuit computes these outputs itself.

## Scope

The abstract hypotheses about the recognizer, its data positions and its terminal weights are explicit. The file proves the routing and symbolic sum theorems for any such supplied instance. It does not formalize the geometric orbit classification, prove that every Rust binding implements its mathematical specification, prove minimal gate count, or kernel-check the generated native source byte by byte. See the independent Rust and historical evaluator checks for that implementation evidence.
