# Compiler, runtime and release plan

**Proposed architecture.** The executables in this package implement the finite table boundary in §3 and the example state conversions. The remainder specifies what a full implementation must do. The [source chapter](semantics/README.md) gives the typed constructors. The [proof register](proofs/README.md) defines the evidence each claim needs.

## 1. What a programmer submits

Use a module to name a model and its laws, expressions, an interface, then requests about it. The following surface spelling is illustrative. The actual accepted input for this example is [use.json](reference/use.json).

~~~text
module Beacon
  model Local = finite [0, 1, 2, 3]
  interface Use over Local
    starts all
    observe label = [quiet, quiet, alert, alert]
    command advance = [2, 0, 2, 2]
    expose permissions
    schedule external sequential
    horizon all finite words
  end
  compare Use 0 1
  minimize Use by reachable_records
  execute Use from 1 with [advance, advance]
end
~~~

The comparison returns the one-command separator advance. The minimum is three records. The execution visits 1, 0, 2 and reports quiet, quiet, alert. The last two requests answer different questions. A particular run only visits some of the interactions quantified over by the minimum claim.

Use explicit imports for other calculi. A source declaration binds its operation by module, version and type. An arbitrary interpretation of a new operation enters as a new model with laws to check. Library elaboration cannot silently turn a rule from the charge model into a rule about an arbitrary ternary operation.

### Required internal records

| Record | Required fields | Invariant |
|---|---|---|
| Module | format, ordered imports with content hashes, symbols, spans, models, hypotheses | No unresolved or ambiguous name. Preserve original source alongside canonical data. |
| Formulation | problem ID, domain, admissibility, representation, observation, target, fidelity, resources | Comparing two formulations requires input and result maps and an explicit cost claim if one is intended. |
| Expression | constructor, typed children, binder identities, model, source occurrence, effects | Equality of denotation does not merge occurrences. Keep an explicit sharing node. |
| Derivation | conclusion, rule ID, ordered premises, substitutions, assumptions, evidence | A checker can reconstruct every rule application. Separate the original tree from any shared implementation. |
| Interface | starts, state, actions and handles, enabledness, successor, views, timing, horizon, controller, monitor | Include everything that can affect a declared future use. |
| Event | run, occurrence, predecessors, participant references as permitted, request, disposition, before and after views, evidence | A refusal has its own disposition. It need not be an action event. An anonymous event cannot invent a selected identity. |
| Compiled artifact | semantic digest, layout, initial map, decoder, update, cost vector, certificate | A consuming process checks both identity and correctness before accepting it. |

Effects are explicit. Pure evaluation, snapshot reading, authorized mutation, fresh allocation, external input, choice and event emission obey different rules. Share a pure subterm when the model, free variables and snapshot match. Duplicate or discard a read only with permission and an invariance argument. An effectful subterm requires a trace-preservation proof before reordering, sharing or removal. Recursive definitions need a decreasing measure for total evaluation or a declared step semantics for ongoing behavior. Budget exhaustion never completes a mathematical recursion by fiat.

## 2. The compilation passes

1. **Resolve.** Pin imports. Parse into a source tree. Assign stable occurrence paths before interning. Distinguish two references to a participant from two occupants sharing a role.
2. **Elaborate.** Check domain, binders, operations, effects, handles, timing, observations and resources. Require a proof or a checked instance of any law used by an optimization. Report the exact source span of an absent premise.
3. **Close the experiment.** Compose private states, scheduling state, reply buffers, any clock, history monitor and controller. Include private reads used to make decisions. Declare which requests an external caller may attempt. Compile an open relation as a relation until a justified policy resolves it.
4. **Choose the backend.** Use exact evaluation for pure expressions, a constraint or proof backend for quantified requests, and finite refinement only for a certified finite deterministic closure. A finite sample of an unbounded domain is a separate request.
5. **Generate evidence.** Retain maps in both directions where claimed, derivation steps for algebraic rewrites, and a certificate for each removal of information. Preserve source paths through all passes.
6. **Check and install.** Recompute the source identity. Validate certificates against the original contract using a checker that does not trust the optimizer. Install a new immutable version atomically only after validation. Pin the running version until migration succeeds.

### Force and derivation

For a target T and record R taking value r, first check feasibility of the set F of legal x with R(x) = r. An empty F gets an explicit infeasible result. With an inhabitant x, seek y in F with T(y) different from T(x). A pair witnesses variation. A checked exclusion proves the value is forced. For a Boolean target, checking each polarity separately also works. A witness for one polarity alone proves possibility.

For global determination, seek any x,y with equal records and different targets. A checked impossibility gives constancy on each fiber. In a finite enumerated domain, group by R and supply one value per occupied group as a decoder. Mark unused codes invalid. For derivation in the finite Boolean calculus, enumerate attainable read vectors, build conjunctions matching true vectors, then combine them by disjunction using the proved connective translations. A truth table can be exponential. Keep synthesis cost distinct from the cost of evaluating the result. A claimed minimum requires a lower bound for the chosen circuit model.

For [budgeted Boolean requests](cost.md), retain one reachable bank for the whole target list. An upper-bound certificate names both affine operand masks for each paid gate in dependency order and the final affine masks. Check the arity, references, gate budget and target evaluations. For an encoded panel, additionally check its width and decoder. A refutation must cover every affordable extension or supply a proof of a sound reduction. A missing branch yields UNKNOWN. Reusing one successful computation across outputs requires matching inputs, semantics and effects.

A solver result marked unsatisfiable needs a checked refutation or an exact finite exhaustion. Include the translation from source models to constraints, its soundness in the direction used, and reconstruction of witnesses for positive answers. A solver timeout, arithmetic overflow or missing translation leaves the question unresolved.

## 3. The finite compiler

For an allowed request with visible edge output, include that output in a view indexed by the request when the semantics permits such observation, or use an explicit monitor that emits it after the step. Do not publish inaccessible data. For a bounded horizon include remaining time and a terminal convention. For the unbounded deterministic case below, every attempted command belongs to the alphabet and refusal leaves state unchanged. The mask is visible.

~~~text
R  := close(starts, totalized step)
P  := group R by (output, permission mask)
repeat
    Q := group s by (P[s], [P[step(s,a)] for a in alphabet order])
    if Q = P then break
    P := Q
emit class IDs by first source occurrence
emit the view and successor classes of one representative per class
for each distinct pair of classes
    search their product by breadth first traversal
    return the first word that separates the views
~~~

Each strict round adds a class. Equal blocks after k rounds agree for every word of length at most k, by induction on the first command. Stability extends this to every finite word. Conversely, different reachable views after a word prevent any exact deterministic implementation from starting those futures in the same stored record. The [finite checker](reference/README.md) verifies preservation and separation directly.

For n reachable states, a actions and m classes, a straightforward implementation with hashed signatures takes expected O(n²(a+1)) work for refinement and O(n(a+1)) working space excluding certificates. One product traversal visits at most n² pairs. A production implementation can search backwards once from visibly distinct pairs, storing a next letter and a smaller distance for each marked pair. With precomputed reverse edges this costs O(n²(a+1)) time and space before expanding the words. The included small implementation repeats the search and copies paths for clarity. Outputting one word per pair can itself cost O(m³) symbols. A common minimal set of experiments is a different optimization.

### Extending a live system

Let h be the old encoding. A new view or target can be decoded immediately exactly when it is constant on h-fibers. Reusing h for future execution additionally requires every new successor class to be well defined and every visible permission to agree. If the new minimum is g, migration from the old value alone requires h(x)=h(y) to imply g(x)=g(y) on the common admissible domain. Under that condition define migrate(h(x))=g(x). Otherwise return a conflicting pair. Obtain a fresh measurement, a retained source checkpoint or an authorized replay if one exists. If none exists, the upgrade cannot reconstruct that state. Never pick the first representative.

For Beacon, the old quiet code cannot migrate to the advance interface. Quiet may mean 0 or 1. Even a previously successful upgrade to advance leaves the alert code ambiguous when inspection becomes visible. In the [interrupted signed experiment](../rust-lean-review-01a288cc/derivability/encoding.log), identity and Li followed by Li agree under the old silence code and send I to opposite signs. Recovering raw sign from that code must fail. The later separation of 448 pairs by extra observations only concerns that finite experiment.

## 4. Running a component

A sequential step validates the caller and handle, reads a consistent snapshot, evaluates permission, and either returns refusal or computes a successor. Commit the successor and the required event record together. Where refusal attempts themselves are logged, the attempt monitor may change even though the underlying device stays put. An unknown name or unauthorized handle fails at the boundary. The public result must not reveal a private permission mask.

For a delayed network, deliver previous views to all components, compute all proposed updates, validate conflicts and then commit together. A different interleaving is a different schedule unless equivalence has been proved. Instantaneous feedback requires a supplied existence and selection rule. If there are no solutions return inconsistent. If several are possible preserve the relation or require an explicit selector. Never use dictionary order as a physical law.

For the symmetric three-occupant example the runtime can expose the possible acts, accept an external recipient handle, or calculate the common successor graph when the contract requests only that graph. A claim that a particular send happened requires an event witness. A controller choosing by hidden address changes the model. If history determines a later choice, feed that history through the monitor before refinement. Keep random seeds or exogenous choices in replay records only where authorized. Matching one seeded trajectory cannot establish equality of distributions.

### Result envelopes

Every proposed full response includes request ID, semantic digest, model versions, result tag, scope and units, evidence references, limitations and resource consumption. The checker must derive the tag from the evidence. A result for a weaker interface cannot be reused by editing the label.

| Tag | Minimum evidence |
|---|---|
| VALUE or TRACE | Evaluated expression with model and inputs, or committed event chain with initial state and declared schedule |
| POSSIBLE or VARIES | One legal witness, or two legal witnesses agreeing on the retained data and disagreeing on the target |
| INFEASIBLE or FORCED | Checked exclusion of the whole fiber, or an inhabitant and exclusion of every different answer |
| DETERMINED or DERIVED | Checked constancy or decoder, or a checked syntax tree with its dependency context and denotation |
| EQUIVALENT or SEPARATED | A checked invariant under every admitted step, or a legal distinguishing context and its observations |
| UPPER_BOUND or MINIMUM | A feasible implementation with cost, or that implementation plus a matching lower bound under identical conventions |
| INVALID or UNSUPPORTED or UNKNOWN | A violated precondition, a missing backend or proof rule, or an unfinished search with its stopping reason |

The first release should report diagnostics with a source path, model and interface IDs, and a concrete remedy where one exists. Examples include MISSING_HANDLE, AMBIGUOUS_SELECTOR, EMPTY_DOMAIN, UNPROVED_REWRITE, NONCONSTANT_TARGET, UNSTABLE_UPDATE, NO_MIGRATION, NONPERMUTATION, STALE_EVIDENCE and BUDGET. Refusing a certificate is a checker decision. It need not refute the underlying theorem.

### Rules for library interfaces

| Library | Inputs and checks a compiler must retain |
|---|---|
| Signed operations and charge | Cell order, lifts, phase, order of composition, reference roles, anchors, private witnesses and allowed contexts. |
| Projective transport | Chart, determinant convention, exceptional points, anchor availability, order of transport and readout. |
| Exact operators and quantum experiments | Scalar domain, tensor order, state preparation, effects, instrument or channel, controlled implementation if supplied and access to any reference. |
| Constraints and search | Map satisfying witnesses back to source assignments. A feasibility proof cannot justify copying solution counts across a many-to-one map. |
| Dynamics and geometry | State, causal schedule, retained observables and resource model. An inference about a cone, metric or curvature must identify the extra hypotheses that produce it. |
| Shared records and noise | Jointly possible experiments, access to each register, precision, tolerated error and distribution or worst-case criterion. Test alternating uses before adding separate memory costs. |

**Controlled sign as a required negative test.** For J = XZ, the two implementations J and −J give identical channels because conjugation cancels the sign. Supply a coherent reference J and a controlled branch W on the state |+⟩|0⟩. Testing the control for |+⟩ returns probability one for W = J and zero for W = −J. The [original study](../rust-lean-review-01a288cc/native/README.md#L82) specifies the preparation and the ordinary control. The type conversion from implementation to channel can forget a phase. To reverse it for interference, require the additional coherent data. A sign in a software register alone supplies no such physical experiment.

**Calibration as a positive test.** Under the [ordered-edge token law](../Grand-Weave-01a28996/Proof.md), each edge reports a common bit XOR both endpoint marks. Around an odd cycle the repeated marks cancel, leaving the common bit. In a bipartite graph flipping the common bit and every mark on one side preserves the observations. A decoder relying on the reversal theorem must retain its shortest-trace promise and boundaries.

**Reversible update as a test of the observer.** Complementing all distinct pairs is invertible and commutes with renaming. In the [five-name example](../arc-01a288cc/README.md), two different rows become equal. A third participant who distinguishes the pair rules that collapse out for an injective equivariant update. If swapping the two became a symmetry afterward, equivariance and injectivity would make it a symmetry beforehand. Require the third-witness premise when claiming this protection.

## 5. Deployment boundaries

| Technology | Assignment | Tradeoff |
|---|---|---|
| Native Obelisk syntax | Express models, acts, questions, claims and evidence requests | Makes assumptions inspectable. Requires a versioned parser and semantics. |
| Lean | Specify denotation, prove translation laws and check high-value certificates | Strong proof interface. A theorem about a model still needs an implementation refinement. |
| Swift | Preserve the historical operational baseline and pinned binary | Existing arithmetic and receipts. Keep release identities and platform dependencies explicit. |
| Rust | Optional portable host, strict decoding, bounded workers and optimized tables | Useful process boundary. Adds a second implementation requiring differential tests. |
| Python | Small transparent models, exhaustive oracles and research experiments | Rapid inspection. No production trust or throughput guarantee. |

The [worktree dispatcher](../obelisk-core/Sources/Compiler.swift#L19) exposes frame, word, operator, comparison, boolean, finite, apply, quantum, dynamics, links, projective, interpolate, orthogonality, force_compile, force_graph, phase_fold, group_curvature and sat. Maintain a capability manifest per build. This list is specific to that source. The [frozen package](../../obelisk-core-frozen/PROVENANCE.md) has its own contract. The SHA-256 of its bin/obelisk-core matched `fbaa92b214b64287f363968dadb92041097522b5ee4179f8909808ba01279252` in this review.

The [historical measurements](../rust-lean-review-01a288cc/languages/README.md#L30) put the optimized signed workload around 27–28 ms across the three languages. Repeated table reads took 64, 22 and 21 ms in Lean, Swift and Rust respectively. The alternative Lean formulation took 515 ms on the signed workload. Treat these as workload evidence. Separate cold launch, warm server, decoding, solving, certificate emission and checking. Compare identical inputs and semantics before deciding whether to port. The [historical bridge](../rust-lean-review-01a288cc/bridge.log) checked 256 products and 4,096 groupings. Its nine-state fork compresses to four static replies and requires nine records with both writes.

Use a versioned length-delimited message between host and local worker. Reject duplicate fields, unrecognized semantic options, trailing messages and unbounded nesting. Validate lengths before allocation. Use exact integers and normalized rational or Gaussian-rational values for exact models. Reject a zero denominator and accidental binary floating-point coercion. Bound input bytes, bit length, state count, search, output, elapsed time and memory separately. Send structured data only. Resolve imports from an approved local content store. A digest identifies content. Authenticating an issuer requires a separate trust policy. An input, proof or log never grants execution authority.

## 6. Build sequence and definition of done

| Stage | Deliverable | Acceptance condition |
|---|---|---|
| 0 · This package | Finite reference compiler and checker | Four examples round-trip. Exhaustive small-machine oracle agrees. Corrupt evidence fails. |
| 1 · Front end | Parser, model registry, source maps, type and effect checks | Reproduce the source chapter's conformance cases, including rejection cases. Preserve all constructor orders and imports. |
| 2 · Execution | Stateful composition, monitor, handles, permission and event checks | Pass delayed-feedback, refusal, symmetry, aliasing, atomicity and migration tests. Check trace equivalence against an uncompressed interpreter. |
| 3 · Proof interface | Independently specified source semantics, finite checker soundness and translation proofs in Lean | Prove preservation, minimality within scope and correct rejection categories. Remove unchecked oracles from trusted paths. |
| 4 · Calculi | Separate port, comparison, constraint, signed and force backends | For each bridge provide a typed domain, evaluation agreement and a counterexample outside its scope. Accept quantifier claims only with checkable evidence. |
| 5 · Host | Separate release with a portable worker and pinned adapters | Differential tests cover arithmetic, malformed input, refusal, resource limits, deterministic replay and cold and warm performance. Preserve old receipts. |
| 6 · Corpus | Target registry independent of implementations | Every included statement has an owner, exact type, hypothesis list, translation, checked derivation and reproducible dependency report. Publish failures and exclusions by name. |

Follow the [historical L0–L8 audit](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/whole-dec10/layers.md). Pin kernel and build at L0, syntax at L1, foundations at L2 and structures at L3. Freeze independently authored targets at L4 before accepting candidate proofs at L5. Supply inhabited models or countermodels at L6, operational correspondence at L7 and reproducible checks and exposition at L8. Record the original axiom wording and the exact formal proposition separately. Where no translation exists, keep the target open. A theorem justified by an imported model remains conditional on that model.

The historical registry and graph answer different questions. The compiled audit connects 878 of 923 modules to Primitives by undirected declaration references. A target-by-target derivation needs directed dependencies and semantic translations. Neither a matching hash nor a connected graph discharges that obligation. Use the [evidence register](proofs/README.md) for release decisions.
