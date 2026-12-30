# Exact prefix continuations at unrestricted observation width

Current follow-up · The [fixed two-site stress test](../blueprint-probes/README.md) now checks four parity cells. The 4,096-state sweep below remains available as a historical control with `--include-ignored`.

This extension of the [December 21 receiver](../blueprint-dec21/GAPS.md) drops the cap on observed sites. It keeps the existing meanings of a fresh draw, a shared length, XOR, a persistent reading, and Force. No selector, weighting law or ordering of operations is added. The caller supplies the same operations and natural weights. The order below is an evaluation order for an already supplied question. The implementation is isolated in this crate.

**Polynomial case.** Draw m independent labelled stops from the same supplied weight table on 0 through L. Each flips a prefix in one sector or the same prefix in several aligned sectors. At any subset of positions, up to and including the entire word, ask for a specified joint reading. One counter with m+1 possible values suffices. The update cost is O(k m²) exact arithmetic operations after gap construction and summing the weights, where k counts distinct queried thresholds. It never indexes the 2^k possible readings. More populations, conditioning and rewiring are covered under the bound below. The unrestricted dependency case remains open here.

[Record and API](src/lib.rs) · [sum over surviving stops](src/sweep.rs) · [large test](tests/full.rs) · [results](evidence/full.txt)

**After a complete reading**, the fixed word and one pair of integers per last stop suffice for every supported continuation. Reusing at a single origin and reading disagreements one site at a time recovers those same pairs. [Derivation and assumptions](CHECKPOINT.md) · [native implementation](native/Recovery.obl) · [Lean proof](lean/Checkpoint.lean).

[Reproduce the checks](REPLAY.md) · [full test log](evidence/verification.log) · [runnable weighted circuit](native/Population.obl)

| Tested query | Peak states in a layer |
|---|---:|
| 12,288 sites across three sectors, 32 draws | 33 |
| Same word after a retained observation and selective reuse | 64 |
| 1,283 sites with 257 overlapping origins | 19 |
| 2,048 sites with 512 paired independent choices | 2 |
| Two sites with 12 distinct weight profiles | 4,096 |

These are state counts for the Rust evaluation of the positive event. They exclude input storage, the saved record and temporary integers. The width alone does not predict the work.

## Derivation

At site x a prefix at origin l contributes exactly when x≥l and j≥x−l+1. XOR identical contributions away. Keep a separate equation for each retained observation, with its then-current translation removed. New draws never enter old equations. A reuse emits the same j through the supplied origins, without drawing or charging a new weight. Group independent draws only if their supplied weight profiles and entire incidence lists across the question and retained conditions agree. Keep the last draw separately in the saved record even when the current query can combine it with others.

Within a population, scan the distinct thresholds in increasing order. Suppose r labels survived the preceding threshold a (initially a=0). At the next threshold t choose s of those r labels to continue. Each other label stops in [a,t). The two transition coefficients are

    count = choose(r,s) × (t−a)^(r−s)
    mass  = choose(r,s) × (sum of w[j] over a ≤ j < t)^(r−s).

The stopped labels vary independently. Their ordered choices give exactly the power above. The s remaining labels have yet to be charged, and all later tests see only their stops. The site's contribution is s mod 2. At the last threshold close the survivors using [t,L+1), with no further choice of survivors. Empty products equal one even for weight zero. No stop in a future gap has been counted twice.

An equality involving multiple thresholds accumulates their parities by XOR. Discard a state only at a completed mismatch. Sum the pair of coefficients when states merge. The positive side is the retained condition together with the entire reading. The negative side is the conditioned total minus that positive pair. Support and Force use the two **counts**, parity uses the count modulo two, and a weighted ratio needs positive total mass. No actual path is enacted.

## Cost and limits

Build the incidence graph using the retained and requested tests. Connect populations contributing to a common row. Evaluate each connected component before the next. No row crosses components, the fresh labels are independent, and a shared stop stays inside one component. Each component ends with a scalar pair that multiplies the next component’s result. The ordering remains nondecreasing within each population. The paired test has 512 separate components and 3^512 possible words, yet each component peaks at two live states.

At a cut, each live population g of size n_g needs one value in 0..n_g. Each partially evaluated equality needs one parity bit. A conservative bound for the layer is

    2^p × product over live g of (n_g+1),

where p is the number of unfinished equalities. Count both sides of a cut and include entering and leaving populations. [Stats](src/sweep.rs) records this envelope and the actual peak. The implementation visits polynomially many rows and cuts in the explicit input, with at most n_g+1 outgoing transitions per row of the layer for a population. Keys, exact arithmetic, sorted maps, grouping, and saved incidence lists have polynomial costs in input size and coefficient bit lengths. For m explicit draws, bit lengths grow at most linearly in the sum of log menu sizes and log maximum weights (replace a zero maximum by one). A compact saved multiplicity is charged as that many draws.

The algorithm is polynomial whenever the envelope is polynomial. In particular a constant number of live populations and logarithmically many unfinished equalities suffice regardless of observation width. Many overlapping inequivalent profiles or staggered tests may still produce an exponential layer. The [connected stress control](tests/two_site/mod.rs) uses two sites, one common origin and weight profiles (1,i,1) for i from 1 to m. The current implementation distinguishes every profile and advances all of them before testing the first row. All 2^m survival vectors occur at this point. This is a demonstrated limitation of the implementation. It establishes no lower bound for other algorithms.

## Reproduce

Run `cargo test --locked --release --test full -- --nocapture --test-threads=1` here with Rust 1.90 and the sibling study available. Index arguments are zero-based and checked. Use a scratch CARGO_TARGET_DIR. The 12,288-site test fixes 32 distinct nonzero stops by their full joint reading. All 32 labels must land one at each prescribed stop. Before reuse the count must be 32 factorial. After requiring a particular last stop by undoing its effect in the middle sector the count must be 31 factorial. Both masses include the same product of supplied weights. The test saves, reloads, filters, resumes and checks both exact formulas.

The [native circuits](native/README.md) and their [36 concrete judgment receipts](evidence/cert/) cover population counting and recovery from Rust single-site readings. In the isolated replay, raw certification exits 2 on the unavailable StandardComplexity module. Following the earlier native replay, only that unused import is removed from the emitted certificate. Lean checks the adjusted certificate. The evaluator and original compiler remain unchanged.

### Proof and independent oracle

[Population.lean](lean/Population.lean) proves `first_gap` for ordered labelled samples and the Pascal coefficient. `joint_advance` and `sweep_exact` handle interleaved populations when thresholds within each population are nondecreasing. `answer_exact` proves equality of both count and mass with explicit labelled histories for a supplied test on those events. This theorem concerns mathematical equality. Rust storage and arithmetic optimizations are tested separately. [Axiom log](evidence/population-lean.txt). Run `lean -DwarningAsError=true lean/Population.lean` with Lean 4.36.0.

The [independent oracle](tests/oracle.rs) retains each labelled history and tests both sides of a query. It compares the new receiver to direct words and the earlier Plan, including all 448 ordered wiring pairs at widths one through four. Run `cargo test --locked --release --test oracle -- --nocapture --test-threads=1`. [Output](evidence/oracle.txt).

### Complete observations and reuse

[Two stronger results](CHECKPOINT.md) cover arbitrary common overlapping origins, and replacing a fully observed record by the known word and the exact last-stop bins. Reuse followed by single-site disagreements recovers all the bins. The full reading need not select a unique stop.
