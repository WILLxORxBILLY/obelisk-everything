# Exact prefix continuations at unrestricted observation width

This extension of the [December 21 receiver](../blueprint-dec21/GAPS.md) drops the cap on observed sites. It keeps the existing meanings of a fresh draw, a shared length, XOR, a persistent reading, and Force. No selector, weighting law or ordering of operations is added. The caller supplies the same operations and natural weights. The order below is an evaluation order for an already supplied question.

**Polynomial case.** Draw m independent labelled stops from the same supplied weight table on 0 through L. Each flips a prefix in one sector or the same prefix in several aligned sectors. At any subset of positions, up to and including the entire word, ask for a specified joint reading. One counter with m+1 possible values suffices. The update cost is O(k m²) exact arithmetic operations after gap construction and summing the weights, where k counts distinct queried thresholds. It never indexes the 2^k possible readings. More populations, conditioning and rewiring are covered under the bound below. This is not a polynomial-time claim for all possible dependency patterns.

[Record and API](src/lib.rs) · [sum over surviving stops](src/sweep.rs) · [large test](tests/full.rs) · [results](evidence/full.txt)

## Derivation

At site x a prefix at origin l contributes exactly when x≥l and j≥x−l+1. XOR identical contributions away. Keep a separate equation for each retained observation, with its then-current translation removed. New draws never enter old equations. A reuse emits the same j through the supplied origins, without drawing or charging a new weight. Group independent draws only if their supplied weight profiles and entire incidence lists across the question and retained conditions agree. Keep the last draw separately in the saved record even when the current query can combine it with others.

Within a population, scan the distinct thresholds in increasing order. Suppose r labels survived the preceding threshold a (initially a=0). At the next threshold t choose s of those r labels to continue. Each other label stops in [a,t). The two transition coefficients are

    count = choose(r,s) × (t−a)^(r−s)
    mass  = choose(r,s) × (sum of w[j] over a ≤ j < t)^(r−s).

The stopped labels vary independently. Their ordered choices give exactly the power above. The s remaining labels have yet to be charged, and all later tests see only their stops. The site's contribution is s mod 2. At the last threshold close the survivors using [t,L+1), with no further choice of survivors. Empty products equal one even for weight zero. No stop in a future gap has been counted twice.

An equality involving multiple thresholds accumulates their parities by XOR. Discard a state only at a completed mismatch. Sum the pair of coefficients when states merge. The positive side is the retained condition together with the entire reading. The negative side is the conditioned total minus that positive pair. Support and Force use the two **counts**, parity uses the count modulo two, and a weighted ratio needs positive total mass. No actual path is enacted.

## Cost and limits

At a cut, each live population g of size n_g needs one value in 0..n_g. Each partially evaluated equality needs one parity bit. A conservative bound for the layer is

    2^p × product over live g of (n_g+1),

where p is the number of unfinished equalities. Count both sides of a cut and include entering and leaving populations. [Stats](src/sweep.rs) records this envelope and the actual peak. The implementation visits polynomially many rows and cuts in the explicit input, with at most n_g+1 outgoing transitions per row of the layer for a population. Keys, exact arithmetic, sorted maps, grouping, and saved incidence lists have polynomial costs in input size and coefficient bit lengths. For m explicit draws, bit lengths grow at most linearly in the sum of log menu sizes and log maximum weights (replace a zero maximum by one). A compact saved multiplicity is charged as that many draws.

The algorithm is polynomial whenever the envelope is polynomial. In particular a constant number of live populations and logarithmically many unfinished equalities suffice regardless of observation width. Many overlapping inequivalent profiles or staggered tests may still produce an exponential layer. The interface counts all compatible histories in the supported stop model, without promising that every instance is cheap.

## Reproduce

Run `cargo test --locked --release --test full -- --nocapture --test-threads=1` here with Rust 1.90 and the sibling study available. Index arguments are zero-based and checked. Use a scratch CARGO_TARGET_DIR. The 12,288-site test fixes 32 distinct nonzero stops by their full joint reading. All 32 labels must land one at each prescribed stop. Before reuse the count must be 32 factorial. After requiring a particular last stop by undoing its effect in the middle sector the count must be 31 factorial. Both masses include the same product of supplied weights. The test saves, reloads, filters, resumes and checks both exact formulas.

The [native circuit](native/README.md) and its [24 concrete judgment receipts](evidence/cert/) cover the four-site fixture. In the isolated replay, raw certification exits 2 on the unavailable StandardComplexity module. Following the earlier native replay, only that unused import is removed from the emitted certificate. Lean checks the adjusted certificate. The evaluator and original compiler remain unchanged.

### Proof and independent oracle

[Population.lean](lean/Population.lean) proves `first_gap` for ordered labelled samples and the Pascal coefficient. `joint_advance` and `sweep_exact` handle interleaved populations when thresholds within each population are nondecreasing. `answer_exact` proves equality of both count and mass with explicit labelled histories for a supplied test on those events. It proves the mathematical recurrence, not the complexity of Lean reduction or correctness of Rust's maps and parsing. [Axiom log](evidence/population-lean.txt). Run `lean -DwarningAsError=true lean/Population.lean` with Lean 4.36.0.

The [independent oracle](tests/oracle.rs) retains each labelled history and tests both sides of a query. It compares the new receiver to direct words and the earlier Plan, including all 448 ordered wiring pairs at widths one through four. Run `cargo test --locked --release --test oracle -- --nocapture --test-threads=1`. [Output](evidence/oracle.txt).

### Complete observations and reuse

[Two stronger results](CHECKPOINT.md) cover arbitrary common overlapping origins, and replacing a fully observed record by the known word and the exact last-stop bins. Reuse followed by single-site disagreements recovers all the bins. The full reading need not select a unique stop.
