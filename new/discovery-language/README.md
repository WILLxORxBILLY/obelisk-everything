# Can Obelisk derive the discovery language itself?

[Exact probe charge](PROBES.md) · [Remote verification](REMOTE.md)

[Source boundary](BOUNDARY.md) · [Three future equivalences](FUTURES.md) · [Residual theorem](INVERSE.md) · [Controller audit](CONTROLLER.md) · [Original orbit experiment](../discovery-orbits/README.md) · [Vector figure](language.svg) · [Measured costs](bill.json)

**It can determine which distinctions in a search history must survive, once the questions about its future have been specified.** Removing all resource questions makes every legal deterministic extension indistinguishable by recoverability. Even two incomparable resource choices already occur in the register's own carry example. This is an obstruction to inferring a unique search policy or objective from the answers.

![Three different future records, controller paths and deployment costs](language.png)

## What remains after stripping

| Removed premise | Result |
|---|---|
| Feature library | The least D7 closure with a unit consists of exactly the supplied record's fibre-constant columns. Neither a new domain of actions nor a global coverage bit can arise by pointwise syntax alone. [Proof and counterexample](BOUNDARY.md) |
| Presentation order | Keeping all successful proper support sequences gives an equivariant answer on 128 presentations. There is no chosen representative in that answer. [Evidence](controller/transport.json) |
| Previous synthesis kernel | D4 on all continuation demands forces a coarsest sufficient history record. D7 supplies every allowed single extension of that record. The complete counted relation permits arbitrary shared programs. [Lean](Futures.lean) |
| Scalar price | Keeping both primitive counts gives a Pareto set. Free other gives a different equivalence. Forgetting resource observations leaves a partition on rows. [Exact comparison](FUTURES.md) |

The three models give **100, 45, 1** distinguishable successor states on the same initial controller actions. Allowing all affine factor choices in the middle model gives 172,322 states. No choice of enumeration or optimized implementation follows from that classification. The full shared-DAG relation was exercised on carry and the first controller step. The controller's four-change construction uses a derived one-branch fragment, not an exhaustive run of the full relation.

The [native preimage table](response/law.json) and [Lean inverse theorem](Residual.lean) permit a wider set of continuations than the earlier pivot solver. The resulting 18 and 4,318 support sequences give 77,724 compatible pairs. Every component was reconstructed and validated. These sequences are not counts of distinct optimal circuits. The original two-return question, the supplied unit and bank, availability of free affine combinations, the decision to evaluate the path fragment, and external linear algebra remain explicit. Removing those costs altogether would also remove the four-change objective.

## A priced deployment

[Chosen native program](program/Recovered.obl) · [Selection and setup](enact.py) · [Independent check](check.py) · [C](program/pair.c) · [All addresses](program/truth.json)

To measure one deployment, choose the lexicographically first support sequence on numerically sorted keys and use one elimination lift. This external convention acts **after** all sequences have been returned. It is not asserted to commute with presentation changes. Only the earlier verifier and certificate routine are imported at this stage. The independent checker drops two old assumptions about intermediate circuit shapes and compares the two actual outputs. All 231 live keys agree. The circuit disagrees with the zero extension at 404 of 793 other keys.

For this run, process medians were 174.901 ms for acquisition, native table, discovery, readout and certification together, 40.337 ms for independent checking and 50.597 ms compiler time. The compiler charge includes building the paired benchmark. The ready original 16-product pair took 2.85407 ns/key and the chosen four-product pair took 2.38740 ns/key, **16.35%** less. Median of five build medians, each over 31 alternating batches of 65,536 warmed pseudorandom live keys repeated 64 times. These timings compare this representative with a ready baseline. The previous canonical representative measured 2.08547 ns on a different run. There is no demonstrated speed advantage over that solver.

| Expense charged to the new method | Seconds | Calls until recovery |
|---|---:|---:|
| Single deployment with tools ready | 0.265834 | 569,637,211 |
| Deployment plus pinned build | 250.775 | 537,367,572,286 |
| Core replication and repeated timings | 54.679 | 117,167,431,927 |
| Replication plus pinned build | 305.188 | 653,965,367,002 |

For each row divide charged seconds by seconds saved per evaluation and round up. If the saving is nonpositive the script returns no threshold. The measured core replication, before the supplementary probe experiment, spent 54.72 CPU seconds with peak child RSS 288,444 KiB. It includes the Lean modules, native calls, small-state enumeration, first-action quotient, all 128 transports, audit, seven deployments and checks and five benchmark builds. The build rows add the [earlier measured 250.509 s dependency build](../discovery-cost/cold.json) to the recorded wall times. They are estimates. They do not double count setup inside replication. The workload, processor and reuse horizon are external quantities.

This ledger covers reproducible computation. It does not measure the work of formulating the rules, discarded exploratory runs, model inference, initial toolchain installation, network, rendering, or publication. No claim about a fully self-priced research process follows. Without a unit of value and deployment demand the resource vector has no unique scalar total.

## Replay and evidence

Use Linux, CPython 3.12.14, Lean 4.15.0, Rust 1.91.1, Swift 6.0.3 and GCC 14.2.0. Use the [historical objects and build](../force-discovery/build.sh) from the same Git repository. The Rust runtime includes the repository stand-in for v8 Space and receipts. The run does not require the laboratory assets.

```bash
cd new/discovery-language
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
python3 -B replay.py "$build"
lean Probes.lean | diff -u Probes.log -
out=$(mktemp -d)
OUT="$out" python3 -B probes.py
diff -r probes "$out"
MPLBACKEND=Agg python3 -B figure.py
```

[Replay](replay.py) uses a fresh temporary directory. Recorded timing files are retained, and new samples appear in scratch. The figure uses Matplotlib 3.10.8 and recorded data. All checks exited 0. Locality, Residual and Futures are the core proof modules, with printed axioms in adjacent logs and no sorry. Exchange is rebuilt against the pinned Chain dependency. The path counts, controller calculations and benchmark are executable observations.
