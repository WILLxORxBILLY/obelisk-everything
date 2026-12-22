# Minimum polynomial repairs after one final read

[Interactive 3D laboratory](Repairs.html) · [Collision](collision.png) · [After repair](counts.png) · [Transducers](networks.png) · [Reproduction](RUN.md)

**The native reader achieved the minimum repair cost on both datasets. The classical graph reader made the same choices faster. The adaptive reader trained on 208 prior tasks made the fewest prediction errors.** On tomography, read selection reduced the required additional moments from 3,435 to 57. On transducers the starting count was zero. These are public model dimensions, separate from the four private bits.

## The test

[Design before the draw](design.md) · [Event log](timeline.jsonl) · [Inputs](before.sha) · [Packets](packets.sha) · [Reveal](after.sha)

The inherited data comprise 772 contexts derived from 13 [NIST tomography tutorial files](https://github.com/usnistgov/state_meas_tomo/tree/master/analysis_scripts/load_tutorial) and five [NIST transducer tables](https://data.nist.gov/od/id/mds2-2844). The source law is synthetic. Nominal weights, supported candidates, legal count masks and the earlier target-free codebook are public. In dimension d the histories are no change or one directed unit transfer between distinct modes. All 37,236 tomography histories and 205 transducer histories were scored with equal prior mass within context. The original instrument was never queried.

1. The sender sees changed weights and emits a four-bit code. Only this nibble is private input to the policy within a public context. All policies and training data were frozen before the new targets.
2. One legal count is requested per history. Its change from nominal is −1, 0 or +1. For the 159 singletons the count is a charged total. The sealed symbol is 3 × code + 1 + change. This is a 48-symbol alphabet stored in one byte. Four bits constrain the state before the read. The reply adds a trit afterward. No read is an ablation erasing the trit.
3. Each policy and dataset had its own shuffled sender. All 22 exited before the packet commitment and the OS entropy request. The decoder receives no hidden identity or changed block. This is an audited local process sequence without external attestation.
4. Forty fresh tasks were generated after exit. The inherited law uses four mask or XOR bits with random polarity and four nonconstant random subset bits per context. Singletons receive a random byte. Rejection excludes entire previous target vectors, including A–D, 16 earlier calibration tasks, three 64-task panels and preceding new draws. The smallest alphabets could have only 44 words left. Individual predicates can recur. All comparisons use identical draws, with no feedback or new source reads.
5. Each target defines a vector of eight-bit labels. A common decoder chooses an optimal two-question deployment policy over possible candidates, using the same legal masks for every reader. These questions do not consult the disconnected source. Loss is changed-count-weighted bit mistakes above the oracle that knows the changed weights and has the same two-question budget.

## What is minimum

The public recovery objective is identification of any probability mixture on the admissible histories in a given context and code. That determines all subsequent expectations and conditional predictions for positive-probability replies. Start with normalization and signed first moments. A repair is a scalar expectation of a rational polynomial of the occupation change. The cost is the number of additional independent scalars. After a proposed read we sum the minimum counts in the three independently usable reply branches. This prices separate branch records, without charging existing linear coordinates. It is neither a bit bound nor a universal minimum over nonlinear encodings, alternative four-bit codes, or shared storage across contexts.

For any fixed deployment policy the loss is linear in the changed weights. Its optimal choice needs just the posterior mean. Thus the extra polynomial cost for this prediction task alone is **zero** once the reply has been fixed. The stronger mixture objective asks whether the record preserves the distinctions needed for arbitrary future uses. This distinction explains why reducing repair cost can hurt prediction.

Let G denote a code class, δ the signed change, and A the matrix with columns (1,δ) indexed by G. Three equivalent counts for the needed extra moments are

- the dimension of the space of signed mixtures invisible to A,
- the number of histories minus the rank of A,
- the number of independent additional polynomial rows selected until the map becomes injective.

**Necessity.** Any k additional expectations form k linear measurements of the mixture. Their restriction to the kernel of A must be injective. Otherwise a nonzero invisible vector has zero total mass. Its positive and negative parts have equal nonzero mass. Normalize them separately to obtain two probabilities with the same record and distinct future responses. Consequently k is at least the kernel dimension. This argument also applies to arbitrary real polynomial coefficients, since the matrix of the original record is integral.

**Discovery and attainment.** [Native.swift](Native.swift) starts with the unit directions on the support and intersects them with the normalization and first-moment constraints using integer elimination. An unresolved direction gives two actual distributions. For each pair the native Obelisk protection operation chooses a separating probe after collapsing the menu to one representative per equality pattern on that pair. The reduction is local to a single witness and is repeated after every cut. The dictionary is supplied in degree order. The algorithm discovers the coordinate indices, number of repairs and where to stop. It receives no class-specific solution.

The mixed quadratic −δᵢδⱼ is an indicator for the undirected transfer {i,j}. Squares are sums of the incident edge indicators. If necessary, the directed cubic (δᵢ²−δᵢ)δⱼ/2 is the indicator of i→j for i≠j on the single-transfer support. Each new independent row removes precisely one direction. All observed deficits closed at degree two. A positive deficit precludes any purely linear repair. The [exact decoder](leftinverse.py) supplies a rational left inverse of the resulting matrix for every distinct certificate. [Inverse check](inverse.log)

**Composition.** A reply cell B embeds into G by zero extension. Its invisible directions are exactly the parent kernel restricted to vectors zero off B. The controller imposes those zero constraints, then tests only previously selected parent polynomials. They still suffice because an injective map stays injective on restriction. Retaining only rows that cut surviving directions attains the child lower bound. In operator form the branch summary is the child feature matrix times the restriction to B times the parent left inverse, acting on the parent summary. A nonzero branch mass can then normalize the result. The [composition test](compose.py) also passed on nonuniform masses for all 55,178 legal mask choices and 122,352 nonempty replies. [Log](composition.log)

**A concrete witness.** In h3, total 65, code 1001, the first collision is equal mixtures of {0→9, 1→8} and {0→8, 1→9}. Their signed means agree. The automatically selected −δ₀δ₈ has expectations 0 and 1/2. Fourteen independent additional moments are necessary for all 38 histories. The selected A ≥ 27 read leaves groups of 13, 13 and 12. The first two need no extra rows. The last needs just −δ₀δ₈ and −δ₁δ₈. No allowed mask has a total below two. The class lost 17 more errors over 40 draws than the variance choice. [Controller trace](counts.recipes.json)

## Results after disconnection

[All draws](summary.json) · [Paired differences](summary.log) · [Class comparison](eval.log) · [First-draw collision witnesses](witness.json)

| Policy | Tomography extras | Draw 1 | All 40 | Transducer extras | Draw 1 | All 40 |
|---|---:|---:|---:|---:|---:|---:|
| Code alone | 3,435 | 13,179 | 497,272 | 0 | 181 | 7,733 |
| Pair count | 103 | 5,739 | 212,523 | 0 | 26 | 1,466 |
| **Minimum repair, native and both matched controls** | **57** | **5,547** | **202,643** | **0** | **22** | **1,011** |
| Variance, also variance then minimum | 316 | 5,565 | 202,585 | 0 | 22 | 1,011 |
| Variance then full quadratic score | 316 | 5,549 | 202,339 | 0 | 22 | 1,011 |
| Fixed mask trained on 64 | 780 | 6,714 | 247,433 | 0 | 38 | 2,326 |
| Adaptive training on 64 | 535 | 5,519 | 196,814 | 0 | 16 | 898 |
| **Adaptive training on 208** | **530** | **5,526** | **195,076** | **0** | **16** | **884** |

The primary rule minimizes the sum of branch defects, then variance, then mask index. Its alternative reverses the first two priorities. A total of 800 of 8,203 tomography classes initially required extra moments. The primary rule left 56 such classes and variance left 195. The primary rule changed 146 read choices affecting 3,799 histories compared with variance. It won 16 draws, tied one and lost 23, with mean difference +1.45 errors per draw and descriptive paired standard error 3.30. The alternative made the same reads as variance. On the 77 transducer classes first moments alone identify any mixture, so the primary rule also reduced to variance there. This says nothing about distinguishing individual events with four bits alone.

Training on all 208 earlier tasks minimized empirical policy risk over the legal adaptive read menu. It beat the primary rule on all 40 tomography draws and 27 transducer draws with 5 ties. The controls share the same history access, public prior data and private budgets. Some ignore earlier tasks by design. These are repeated draws on fixed supports, with no claim of population optimality.

### What remains possible at the minimum repair budget

[Exact hindsight calculation](frontier.py) · [Output](frontier.log)

On tomography the best fixed code-dependent read policy fit retrospectively to the panel scored 188,644. Requiring every read to attain its minimum repair count raised this to 190,589. The observed minimum-repair reader scored 202,643. Of the 13,999-error gap to the unrestricted hindsight policy, 1,945 came from the minimum constraint and **12,054 from choosing among equally cheap masks**. In 7,770 classes multiple masks were cost minima. In 1,197 classes a different minimum would have helped on this panel. On transducers both hindsight limits were 874. Early access to each actual target would lower these to 130,919 and 443, respectively. Hindsight and early access are diagnostic ceilings only. The next question is whether an earlier-task tie-break can recover that headroom on a new panel.

## CPU and memory

Apple M4. The CPU columns sum two medians for a complete dataset, from seven shuffled process-CPU measurements after warm-up. Acquisition covers encoder preparation, controller construction and the normalized live traversal. Decode covers reconstructing possible reply groups, solving for the first target and applying the policy. RSS is the larger median process peak across phases. [Acquisition](choose-cpu.csv) · [Decode](decode-cpu.csv) · [All methods](summary.log)

| Method | Tomography CPU ms | RSS MiB | Transducer CPU ms | RSS MiB |
|---|---:|---:|---:|---:|
| Native minimum | 94.76 | 10.06 | 2.223 | 8.75 |
| Classical graph minimum | 10.17 | 2.20 | 0.535 | 1.47 |
| Classical elimination with explicit repairs | 18.25 | 2.20 | 0.457 | 1.45 |
| Variance | 9.19 | 2.20 | 0.495 | 1.45 |
| Full quadratic tie rule | 13.83 | 2.13 | 0.858 | 1.45 |
| Pair count | 8.85 | 2.13 | 0.375 | 1.45 |
| Adaptive training on 64 | 3,880.03 | 5.00 | 91.91 | 1.55 |
| Adaptive training on 208 | 14,016.26 | 13.28 | 298.12 | 1.59 |

The [graph control](controls.hpp) counts cycles under weighted union-find and subtracts one if the all-ones mass row is independent of incidence. This follows because incidence has rank vertices minus connected components and a constant edge value of one belongs to its row span exactly when a potential rises by one along every edge. It computes cost and route without materializing polynomials. The elimination control explicitly finds a minimum basis, then selects independent parent rows in each child. Both produced identical routes, deployed plans, context losses and target losses to the native minimum reader. The native program also calls the finite protection solver on each collision. The runtime gap includes the Swift and C++ implementation choices.

Public routes are reused across identical codebooks and mask menus when independent of nominal weights. The [uncached acquisition check](cold/profile.log) disables this shortcut and verifies identical checksums. Training risk is recomputed at construction and can be cached for deployment. The largest native active encoder, routing and reference payload used 12,732 bytes on tomography and 1,808 on transducers, versus 609 and 301 for the classical implementations. The common decoder uses 48 seven-byte plan slots. Process RSS includes caches, runtime and scratch. The signed witnesses and inverse files are audit records outside the trial record.

Costs exclude learning the frozen codebook, public parsing, dynamic loading, transport, source process management, audit output, the supplementary inverse audit and pinned executable replays. The shared [Lean gate](gate-time.json) separately used 6.95 CPU seconds and 2,427 MiB peak RSS, including imports and elaboration across both policies and datasets. It is not a per-event cost.

## Verification boundaries

- [Probe.lean](Probe.lean) imports Obelisk, uses the guarded continuation and fibre criteria, and proves the dimension lower bound, conditional attainment, restriction, pruning and collision requirements. [Axiom output](lean.log) contains only propext, Classical.choice and Quot.sound where needed.
- Executed Lean checks performed integer row reduction for 8,833 unique support and repair combinations and approved all 16,560 proposed native choices against their exact rational scores. Removing a needed row or proposing a worse read was [rejected](negative.log). The independent [verifier](verify.py) connects every logged witness and branch to those certificates and checks exact priorities. This is computed evidence, separate from the general theorems.
- The original pinned engine's finite protection routine participates in discovery. The Swift extension supplies the polynomial menu and integer kernel operations. The unmodified engine replayed the 50 distinct witness probe patterns, the finite comparator and 93,796 native comparisons, then the 74,882 native routing decisions. [Receipts](receipt.log) · [Comparison checks](certify.log)
- [Input checks](verify.log), [post-reveal audit](audit.log), [direct scoring of every draw](full.log) and [final hashes and scores](final.log) passed. Lean does not prove the implementations, benchmark timings or physical interpretation. No quantum hardware or interference was assumed.
