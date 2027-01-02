# What changed since the first collection?

**Obelisk v6 · Chicago · 12 December 2026**

[Open the interactive supplement](Read.html) · [The earlier volume](../Obeliskal-Theory/Read.html) · [All session lines](sessions/synopsis.md) · [Later answers](sessions/late.md) · [What a difference remembers](Endpoints.md)

## A new consequence of the founding comparison

Under the inequality interpretation, two different charges disagree exactly at the two endpoint probes. [The latest session](input/Endpoints/ThirdLate.lean) shows why representing one such pair by a single original reading forces exactly three charges. [The new recovery proof](Endpoints.md) determines what it takes to recover their order. A single bit suffices for distinct pairs given a reference ordering. Without a reference, a backup invariant under every relabeling cannot identify the order. Including unchanged inputs makes the minimum backup alphabet as large as the original charge set, because all unchanged inputs produce identical silence.

## The cost of receiving observations

The same observation can answer three quite different questions. Can I reconstruct a state from everything I will eventually see? Can I decide today what I must store so that any single future observation will suffice? Can I repeat the experiment and recover the ability to ask all the same questions?

The difference is already measurable in a deterministic example. Eight starting states are observed at seven times. A single time confuses four disjoint pairs. As the time varies, every pair occurs once.

* For a specified time, one backup bit is enough.
* Store a label once, then receive any single time. Every two different states need different labels, so this costs three bits.
* Receive any **two distinct** times together. A collision would have to occur twice for the same pair, which is impossible. This costs zero bits of backup.
* Receive all seven named readings. Different histories have Hamming distance six. Two whole readings may be corrupted arbitrarily. Three errors permit the hybrid history of starts 0 and 7 in [the proof](input/Persistent/Afterward.lean).

The [eight-start construction](input/Persistent/Precision.lean) and its single-time and common-label costs came from the surrounding project. I added the two-time decoding result, the equivalence with an injective shared label and the sharp corruption threshold in the follow-up. Every assertion concerns the specified quantizer and the permitted observations. The arithmetic is exact. There is no claim about the noise of a physical sensor.

In general, connect two starts if they ever share a record while requiring different answers. A common backup must give those starts different labels. Conversely a proper coloring separates all such pairs, so each realized record plus color admits a decoder, separately for each time. This uses arbitrary decoders and no bound on computation. Keeping all times simultaneously instead takes the intersection of the equal-record relations. The visual experiment checks every nonempty selection of the seven times.

## The other formal advances

| Question | Answer | Evidence and assumptions |
|---|---|---|
| Which comparison tables can compose on their original objects? | Edge parity against every third row is equivalent to XOR closure within the half-distance class. | [Criterion](input/Witness/Criterion.lean) · [Proof and counterexamples](logic.md). Symmetric, zero-diagonal bit table. |
| How many questions identify the four-state instrument? | The fixed word XZYZYXYXZ is shortest when only adjacent changes are retained. | [Optimality](input/Change/Optimal.lean). Four specific records and a time-independent deterministic model with at most four internal states. |
| When does replay restore observations? | Given that each finite experiment fits some native reference start, the second changes around every ordered triangle must add modulo two after every history. This is also sufficient. | [Exact criterion](input/Return/Fit.lean) · [Replay](input/Return/Triangle.lean). Observable equivalence permits a drifting hidden counter. |
| What survives line tests? | Sixteen normalized tables survive. Any three signed squares leave a rival. Four suffice. | [Follow-up formalization](input/Sharp/README.md) · [Sharp bound](input/Sharp/Threshold.lean). This strengthens the [earlier four-cell statement](input/Transfer/Rigidity.lean) within the stated normalization. |
| When can one operation act like a shared imaginary unit? | A square root of the partner swap that respects the given gates exists exactly when a vector annihilating the specified Z probes and distinguished direction lies outside the span of the X probes and that direction. | [Exact test](input/Scalar/Common.lean) · [Consequences and qualifications](domains.md). The linear interpretation and probability rules require separate justification. |
| Which demands force larger local quantum memory? | The six Petersen configurations sit between budgets of two and four qubits per station. | [Model and written proof](../pair-memory/Menus.md) · [Algebra](input/Pair/Menus.lean). All 16 offsets, full calibration, exact selective reuse, no communication. Only part of the dimension proof is formalized. |
| Is gravity forced by charge and conservation? | The conserved dust example has equal nonzero energy gaps and unequal geometric gaps. Packet contacts and sufficiently connected fusion impose one common gain in a more restricted model. | [Obstruction](input/Fusion/Countermodel.lean) · [Later packet model](input/FusionLater/Sparse.lean) · [Calibration](input/FusionLater/Neutral.lean) · [Physics review](domains.md). The geometry is a written and symbolic argument. The physical assumptions and absolute gain are open. |

The [logic review](logic.md) and [cross-domain review](domains.md) give further results on composition, signal collection, sign obstructions, recovery costs, tidal readings and scale. No new empirical biology experiment was established in the checked interval.

## The last invisible direction

For the sealed two-sheet model with no partner exchange, read the fine pooled sensor after powers 0 through k of the generator. With n bins there are N = n(n+1) unknown signed amounts. The observed rank is exactly

    min(N, n + k(n−1))          for 2 ≤ n ≤ 25, all k ≥ 0.

The derivation splits into three distinct results.

1. **General lower bound, formalized in this follow-up.** Each positive-order block sums to zero under conservation. Its first coordinate can be deleted and reconstructed. The [Lean proof](input/OrderBound/OrderBound.lean) uses v6 recovery on a linear record with this property. If recovery is possible, N ≤ n + k(n−1). For this N the last order must reach at least n+2. The zero-sum premise is explicit. The proof applies to arbitrary decoders and does not prove attainment.
2. **Attainment at checked sizes.** [Exact modular certificates](krylov/README.md) reach this bound order by order for all 24 sizes, independently at two primes. The [first](krylov/minors-1000003.tsv) and [second](krylov/minors-1000033.tsv) determinant records include the selected rows. Conservation bounds the rank above. A nonzero minor modulo either prime bounds it below over the rationals. The step from the project definitions to the C++ matrix is an independently inspected transcription. The project's [open problem](../../obelisk-v6/OPEN.md#L2127) asks for a proof for arbitrary size. Earlier finite results existed. These tests are a verification and extension of the evidence in this edition, with no claim of historical priority.
3. **Explicit indistinguishable pair.** For sizes 2 through 10, [separate integer elimination](cone/last.py) constructs a nonzero vector annihilated through order n+1. The first nonzero response occurs at n+2. The positive and negative parts have equal total mass by the zeroth reading. Divide each by that mass to obtain actual distributions. [Exact frames](cone/exact.json) store integer vectors and twice-pooled responses after removing common scale factors at each step. At n = 10 the largest order-12 sensor value is about 1.81 × 10⁻⁹ of the largest absolute site amount in that frame. This ratio depends on the chosen normalization. It is not a condition number. Derivatives are distinct from equally spaced time samples, and stability under measurement error remains open.

[Hidden at order 11](plates/field-11.png) · [Exposed at order 12](plates/field-12.png) · [One observation](plates/pairs-1.png) · [All seven choices](plates/pairs-127.png). Each 8K image has a corresponding vector file. The [reader](Read.html) computes arbitrary views offline.

## Scope and provenance

The baseline is the first edition’s session boundary at 19:04:17.319 Chicago. The full recount ends at 20:06:38.000, about five seconds after the question arrived. The [session index](sessions/synopsis.md) discloses the single intervening progress message. It accounts for 69 active threads, 41 of them new, 309 starts, 38 main finals and 268 delegated finals. A separate [late review](sessions/late.md) covers five further main finals by 20:18 and another at 20:19:58. The last check of those 15 interactive roots ends at 20:20. Inherited history and answers repeated on branches remain visible as locations. Message contents and raw tool returns are omitted from the new index.

The [path scan](paths.tsv) covers v6, seven [worktrees](worktrees.txt), project-titled developer directories, recent visualization folders and selected Obelisk attachments. It separates files dated through the recount from subsequent material through 20:14. The [archive audit](archives.log) includes the later return and stress packages as well. It streamed 1,211 direct entries from 33 different ZIP files at 36 paths. Every one of the [465 Lean entries](archive-lean.tsv) matches the current replay, an earlier source or a v6 dependency. This is a hash reconciliation, not 465 distinct proof verdicts. Of 342 distinct source texts, 189 match this study, 144 the prior edition, and nine the reference checkout. File dates alone do not establish authorship or discovery time. A live folder can change after capture. The audit cannot recover unavailable remote conversations, deleted files or the earlier contents of overwritten files.

### Study replay

The [frozen selection](plan.json) covers 30 study groups with 276 module occurrences and 201 unique source texts. Nine of the texts extend the work in this follow-up, including six files on square tests. The [ledger](checks.tsv) separates supporting imports and duplicate hashes. [The audit](reconcile.log) counts 3,591 theorem entries by unique file hash. It includes generated and private helpers. This count does not measure independent discoveries or newly registered theorems.

The compiler ran with warnings treated as errors. Lean's default kernel replayed the safe declarations above the external imports. The module logs list 139 occurrences of generated implementation definitions with unsafe or partial status, excluded from the kernel pass. Only definitions ending in ctorIdx._impl or ._unsafe_rec qualify. No theorem was excluded. Twenty-nine helper occurrences already present had matching type, universe parameters, group and proof body. The [first diagnostic attempt](first/compiler.log) rejected these cases. A query-only scratch file asked for an unavailable API and was left out of the final proof plan. One changing draft failed and was replaced with its author's completed text. The archived attempts are in [first](first/). Four stored axiom sets differed from the fresh traversal. Independent graph closure agreed with the fresh traversal for every entry. The only axiom dependencies found were propositional extensionality, classical choice and quotient soundness. The [declaration ledger](declarations.tsv) contains each dependency set. Imports outside these studies remain trusted at the pinned build.

### Branch replay

The [GitHub snapshot](github.json) contains all eight branch heads. A separate bare Git copy confirmed three branch differences from the local remote-tracking refs. [Twenty-four commits](branch-history.txt) predate this request. The smaller polygon change is already present in the 11,004-statement register apart from a [heading](branches/edge.diff). The main branch stayed at bccd86d3. The two research branches are outside that register. The [source list](branches/files.tsv) preserves exact blob identities and two additional older dependencies.

I checked the [17 changed files](branches/files.tsv) on [the substrate branch](https://github.com/WILLxORxBILLY/obelisk-v6/commit/b2124188918fe303aae9e2bd6d2c6c686465c24f) and two earlier dependencies, plus the general certificate argument and sizes five through eight on [the observability branch](https://github.com/WILLxORxBILLY/obelisk-v6/commit/996aee5510195f25c271736a74e0aa4a9e0d9e0d). All 24 modules built and passed separate Lean kernel replays over the pinned imports. See the [branch audit](branches/report.log) and [axiom ledger](branches/declarations.tsv). GraphGauge uses a deprecated Lean name. Its [original text](branches/graph-original.log) passed with one warning. A temporary copy using Lean’s suggested spelling also passed the strict build. I checked all 400 polynomial rows and all six Bézout identities through size ten independently with integer arithmetic. Sizes nine and ten have no fresh local Lean replay here. The finite rank tests through 25 have separate computational status.

## Reproduction

Use a copy of this folder. The installation used Lean 4.36.0, the built dependencies at b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 and the earlier edition beside it. Set V6 to that checkout if it is outside the usual Developer directory. The first four commands check the study proofs, integer example, and arithmetic certificates.

    python3 check.py
    python3 reconcile.py
    python3 cone/last.py
    (cd krylov && sh replay.sh && python3 packed.py | diff - certificates.tsv)
    python3 cone/reader.py
    node test.cjs

The browser test needs Playwright and installed Chrome. The branch checker takes a temporary build directory. Use a fresh location and keep it until the audit is done.

    export BRANCH_CACHE="$(mktemp -d)"
    python3 branches/replay.py
    python3 branches/replay.py KrylovPBHCertSeven KrylovPBHCertEight
    python3 branches/report.py
    bash branches/check-original.sh

The remaining larger certificates can be selected by their full module basenames. All six sizes are included in the independent integer verification. The branch check uses this edition's pinned imports. The original user checkouts were left untouched.
