# Obelisk language blueprint

**Design revision 0.2 · December 18, 2026**  
[Interactive edition](Blueprint.html) · [Source semantics](semantics/README.md) · [Compiler and runtime](implementation.md) · [Executable contract](reference/README.md) · [Proof register](proofs/README.md) · [P versus NP and recursive cost](cost.md) · [Session crosswalk](coverage/README.md)

**Build Obelisk as a language for specifying interactions and proving what their implementations must preserve.** A program supplies a model, expressions that can act, the questions a user can ask, and the ways later interactions can depend on an answer. A compiler may then choose a representation. It must explain why the representation works or exhibit a use that breaks it.

The central engineering decision is to keep **meaning, occurrence, execution and evidence** independently representable. A result may have several derivations. A future user may be able to tell which happened. A system can also be obliged to produce the same result without having the authority to select any one of its possible causes.

This is a design specification with an executable finite example. “Must” states a design requirement. Source citations identify prior work. The proof register records assumptions and limits. Unimplemented interfaces and proposed notation carry no claim of compiler support. Nothing here assumes all research follows from one axiom.

## 1. Start with a program that breaks a tempting optimization

A device has four internal positions. Positions 0 and 1 report quiet. Positions 2 and 3 report alert. Suppose we want to throw away the positions and retain just the current report.

| Position | Report | After advance | Can inspect in the extended version? |
|---:|---|---:|---|
| 0 | quiet | 2 | yes |
| 1 | quiet | 0 | yes |
| 2 | alert | 2 | no |
| 3 | alert | 2 | yes |

With only the report, two records work. Permit advance and positions 0 and 1 have different futures. Three records now suffice. Expose the right to inspect and positions 2 and 3 must also remain separate. All four records are required. Inspection can be a no-op wherever permitted. The permission itself supplies the distinction.

**A proposed diagnostic** shows why the original two-record version fails after granting advance.

~~~text
Merge rejected    positions 0 and 1
Before            quiet / quiet
Request           advance
After             alert / quiet
Required change   split the quiet class
~~~

The [working certificate](reference/use.cert.json) gives the same evidence in machine form. The reporting interface, advance interface, permission extension and reversible control are separate contracts. Their names in the reference package are current, use, authority and cycle.

### The minimum promise of the language

1. Give each source expression a precise interpretation in a named model.
2. Distinguish a logical possibility, an enabled act, a selected act and an observed event.
3. Name the permitted future uses before declaring two values interchangeable.
4. Require independent checking of every claimed optimization. A failed search yields an unresolved result.
5. Preserve the original deterministic kernel and its receipts. Ship extensions under a different identity.
6. Preserve a path from each supported claim to its formulation, assumptions, evidence and operational scope.

## 2. Preserve the actual development order

The initiating statements “positivity exists”, “two alternatives” and “the dualities emerge” express the foundational question. The separate formulation “y = binary x sign” motivates the signed implementation. Neither licenses silently importing all the assumptions of every later construction. [Source chronology](../rust-lean-review-01a288cc/chronological/README.md) · [Kernel provenance](../../obelisk-core-frozen/PROVENANCE.md)

| Historical contribution | What the design carries forward |
|---|---|
| [Dec 8 stateful expressions](../rust-lean-review-01a288cc/initial-lean/README.md) | A component can send a value, take a reply and update private state. Expressions can be composed and compared on the same interface. Selection between competitors needs an explicit criterion. |
| [Dec 9–10 implementation and interfaces](../rust-lean-review-01a288cc/README.md) | A Lean kernel can answer an external host. A component view includes permissions. Feedback consumes a preceding view unless instantaneous consistency has separately been established. |
| [Dec 11 charge and force](../rust-lean-review-01a288cc/dec11-12/README.md) | Fusion is recoverable in the four-charge table. A mark selects a refinement. Two occurrences reading “neither” can separate. The Cohen construction, switch and packet models have separate semantics. |
| [Dec 12 programs](../rust-lean-review-01a288cc/chronological/README.md) | Distinct languages for exchange terms, recursive questions, Boolean constraints, signed derivations and ordered returns. Two files named Terms.lean implement different operations. |
| [Dec 13–18 histories](../rust-lean-review-01a288cc/dec13-18/README.md) | Test the identification of histories with generated questions. Keep separate derivation trees, shared programs, occurrences, measured paths, and equivalence under future use. |
| [Dec 18 signed prototype](../rust-lean-review-01a288cc/native/README.md) | Explicit action menus, exact memory calculation, counterexamples on extension, and a working language fragment. |
| [Linked participation fork](../arc-01a288cc/participation.md) | A participant can share a role. Selecting one participant, recording which was selected, and determining a collective result have separate proof obligations. |

The [screenshot chronology](../rust-lean-review-01a288cc/dec11-12/README.md) locates the named swaps in the December 11 thread at 21:17 Chicago time. That check used the repository’s identification of the four names. The 23 conversations in that review used several distinct constructions. The Cohen argument was one of them.

For the [combinatorial CoreInvariants branch](../rust-lean-review-01a288cc/initial-lean/README.md#L17), the first logged write was December 8 at 19:13:08 Chicago time. Two failed invocations preceded success at 19:15:13. The checked 19:17:00 checkpoint appears in v4 commit b121260. Earlier Lean material exists. The December 12 axiom was a later explicit proposal. Neither date is a universal start date for Obelisk.

### Which part is fundamental?

The original combinatorial question was how expressions can compose and change. The exchange axiom gives a mathematical way to generate operations. The signed compiler takes a narrower set of operations and solves a different problem exceptionally well. Given an observable and a menu of actions, it finds the exact amount of information that must survive. The [signed translation](semantics/README.md) gains compact execution and loses unrestricted live anchors and the infinite port orbit. A finite table can implement a particular reading of that orbit only after proving it suffices.

**The general rule I would put at the center of the language is substitution under declared use.** If a program may put two expressions into a larger expression, their replacements must preserve every promised observation in those contexts. If a program only supports commands, words of commands suffice for deterministic devices under the stated interface. If a program can coherently control an implementation, channels alone can be too coarse. The historical models determine the observations and operations. This rule tells the compiler what it may do with them.

## 3. Semantic architecture

Use **one typed language with explicitly imported models**. Keep each model's equalities, constructors and additional laws visible. A finite execution target may implement one interface of an infinite model. That does not make the models identical.

| Layer | First-class object | What the next layer may rely on |
|---|---|---|
| Realizations | Domain X, legal preparations, laws, hypotheses, symmetries | Which worlds are being quantified over and evidence of feasibility when needed |
| Ports and occurrences | Values, repeated references, participants, multiplicities, authorized handles | Which operands are equal, separately present or separately selectable |
| Questions | Readings on realizations, comparison profiles and permitted probes | What the declared observer can distinguish now |
| Expressions and definitions | Typed syntax and denotation | Which target a formula computes on the stated domain |
| Formulations and derivations | Problem statement, dependencies, proof or construction | Which operations and assumptions support the result |
| Components and controllers | Private state, input and output, reply handling, action permissions, scheduler | Which interactions can happen and how a successor is selected |
| Histories | Event sequence or partial order with explicit timing and visibility | What happened, conditioned on actual trace evidence |
| Operational state | Equivalence under the authorized future experiments | Which distinctions a particular implementation can forget |
| Costs and evidence | Resource units, bounds, decoder, separating experiment, theorem or receipt | The exact claim certified and the limits of substitution |

### Three kinds of composition

**Wiring.** A stateful expression sends forward and updates on a reply. For serial components L and R, feed L's forward output into R, then R's returned reply into L. Retain both private states until a checked quotient permits compression. Parallel composition supplies disjoint state by default. Alias, shared inputs and broadcast must be declared. Conflicting concurrent writes require a supplied resolution law or a rejection. A tensor product has its own mathematical meaning.

**Terms.** A variable, a prepared constant or a nested ternary application builds an exchange expression. Any of the three slots can be computed. A declared shared reference may denote the same input twice. Constructing a second independently usable participant requires a separate operation. The [historical substitution theorem](../forcing/execution/Terms.lean) concerns denotation. Duplicating an effectful computation can change its trace.

**Action words.** An action sequence runs in temporal order. Algebraic products use their model's explicit multiplication convention. Write the convention in the artifact. The signed noncommutative product, commutative Cell4 merge, common-probe XOR and a graph turn must have different operator identifiers.

### Keep the axioms small and the imports honest

The historical exchange proposal uses one ternary operation with a quantified compatibility law. Its nondegenerate results assume a distinct triple. It forces infinitely many ports in that case. The four charge names and their swaps are recovered under their stated identifications. Bare comparison alone does not force a particular orientation, refinement, exchange law, quantum probability, curvature, resource objective or scheduler.

In the recursive comparison model, evaluating two terms against the same probe and taking disagreement produces another question. At binary rank r this gives 2ʳ profiles. It does not create an independent input. In the finite signed calculus, a conditional sign operation supplies enough nonlinearity for AND. A Boolean constraint network with active charges, fixed reference roles, shared inputs and hidden assignments provides a separate finite universality construction. The translations must state which external behavior they preserve. See [the detailed model and judgment specification](semantics/README.md).

## 4. The equality rule that governs optimization

Whenever an implementation wants to erase something, ask which two admissible realizations it proposes to merge. Let R be the retained record and q the required answer.

> A decoder on attained records exists exactly when R(x) = R(y) implies q(x) = q(y) for all legal x and y.

If equality fails, return the pair, its common retained value and both answers. If the domain is empty, report it separately. If the domain is symbolic, require a proof or report the result as unresolved. [Recovery theorem](../../obelisk-v7/core/Obelisk/Recovery.lean)

| Proposed equality | What can invalidate it |
|---|---|
| Same current answer | One later operation exposes a difference |
| Same answer to every recursive comparison | Different multiplicity, signed return or independent occurrence |
| Same final value | Different intermediate contacts, irreversible erasure or observable cost |
| Same complete future behavior | Adding a command, permission, observer, control path or coherent reference |
| Same terminal graph | Different selected recipients or executions |
| Same channel | Coherent control of two differently phased implementations |
| Same theorem label | Different hypotheses, theorem type, imported model or interpretation |

For finite deterministic machines, the coarsest stable equivalence F preserves the whole view after all common request words, including the empty word. The finest equivalence E compatible with reversible action on the quotient closes equality under both forward mapping and reflection by every request. In the finite all-starts all-words model a reversible implementation exists exactly when **E is contained in F**. Counting classes on the two sides cannot replace the containment test. [Earlier proof and assumptions](../Grand-Synthesis-01a28995/Synthesis.md) · [640-case comparison](../arc-01a288cc/README.md#L264)

## 5. One running example from ontology to execution

The initial graph has AC and BC. A and B are nonadjacent and have identical rows. C may act on either leaf. The turn toggles links from the recipient to C's other neighbors.

| Requested result | Exact answer |
|---|---|
| How many occupants are present? | Three under the declared carrier. |
| How many different comparison roles? | Two before either turn and three afterward. |
| What graph follows if either listed act occurs? | The triangle, under both choices. |
| Which leaf received the act? | The final table alone loses that bit even with tracked positions. |
| Can a deterministic anonymous controller choose one leaf from this input? | No. The A/B swap fixes the input and exchanges the choices. |
| What changes if D is also a neighbor of C? | AD or BD identifies the recipient on tracked positions. The anonymous outputs are still isomorphic. |
| Must any turn happen? | Only if a rule or external event requires it. |

The output graph can be determined while its individual cause is undecidable from that output. Generating a unique successor graph therefore cannot be used as evidence that a particular participant was selected.

A graph-only deterministic selector respecting renaming preserves the A/B symmetry at every step when it chooses an individual directed send. Neither endpoint can be A or B. Their rows stay equal by the [unchanged-row lemma](../participation-trace/exhaustion/Roles.lean#L81). Induction rules out a first split under that policy. A relation of possible moves, a simultaneous update or a controller carrying an asymmetric witness changes the premises.

For one legal turn a → b, the role count changes by the indicator that row(a) XOR row(b) was absent minus the indicator that b was its role's last occupant. A role can be born or disappear without changing population. The [two-turn forecast study](../participation-trace/necessity/README.md) further shows why position-blind prediction on its connected graph model requires distinct contact lists. Its growth bound uses extra rules about which repairs are allowed. An obligation to have more storage or participants does not construct them.

## 6. Logic, history and computational cost

**Force** ranges over completions of a feasible partial record. **Determination** ranges over all pairs agreeing on a specified set of reads. **Derivation** supplies a finite expression. **Execution** supplies a trace. The signed calculus equates determination with finite derivability for a finite read family. An infinite stream can determine whether a one ever appears while every finite formula misses a possible later spike.

The switch experiment has a false fallback and permits true exactly for satisfiable inputs. Logical inevitability of its false value is equivalent to unsatisfiability. Search stopping at a budget never certifies that value. The Cohen-style independent-copy argument and modal compatibility worlds are separate models. [Force and complexity chronology](../force-complexity-01a288cc/README.md)

**Expressions can cancel while events survive.** Under recursive disagreement, s and bbs have the same profile. Under the selected signed comparison against a, their vectors are (0,1) and (2,1), with counts 1 and 9. Under the shift-zero return test their residues are 7 and 0 modulo nine. Appending bb moves by two around that cycle while fixing parity. All 16 × 9 combinations occur. Eight binary bits suffice and seven fail when both are required. The separate alternative joins giving 1, 9 or 33 on a / bbs show why composition itself is a premise. [Source reconstruction](../rust-lean-review-01a288cc/chronological/README.md)

**When can a generated question serve as history?** Let q map legal histories to question profiles. A requested historical fact H can be recovered exactly when q(u) = q(v) implies H(u) = H(v). For q itself to be a running record, the same implication must hold for all exposed permissions and the next q under each command. Recovering the entire ordered history requires q to be injective on the admitted histories. The s and bbs example rules this out for the parity profile. Conversely, if the desired facts and updates all factor through q, replacing history by q is justified for that interface. An autonomous controller can also write evidence of an earlier difference into its next encounter. That requires the difference to reach the selector before it is erased.

**Compilation can change derivation depth.** In the twelve-question study, a serial and a branching computation reach 120 profiles at depths four and three respectively. Serializing may discard the intermediate question 4. Another study that requires exactly one occurrence of each active contact and the same final population forces three sends to be grouped. The identity of a result and the legality of its scheduling require separate tests. [History comparison](../rust-lean-review-01a288cc/dec13-18/README.md)

**Measure costs separately.** Report the full vector of relevant units. Include reachable states and fixed-width bits, probes and their precision, operations, shared nonlinear gates, live scratch, depth, latency, required copies, contact count and total host time where applicable. Mark a component unknown when no evaluation exists. Never silently add costs expressed in different units.

**One budget means one shared computation.** Start with a bank of available Boolean readings. XOR and constants are free in this model. One paid crossing adds one product of two affine readings to the same bank. At budget zero every requested wire must already be affine in that bank. For a record with a free decoder, apply this test to the transmitted bits and then check that they determine the target. See [the recursive cost theorem, two corrections and the new checks](cost.md).

At width w ≥ 1, J_w minimizes paid change gates in an encoder whose output suffices for a free final decoder. Width one recovers multiplicative complexity under the stated conventions. Passing all n inputs allows zero paid gates at width n. An eight-state tour can take two physical contacts to expose a sign and zero nonlinear gates to decode it from the resulting three observed bits. Neither the controller nor sensing is free by that theorem.

P and NP use uniform algorithms and verifiers on finite encodings. The sequence characterization uses a separate eventual threshold for each fixed test. Exhausting unrestricted nonuniform families by countably many finite panels fails, even with constant outputs chosen per length. A bounded-width viability-preserving prefix rule for SAT needs a single polynomial-time construction and a polynomial bound throughout. No general algorithm or separation of P from NP follows. [Formal status and tests](proofs/README.md)

## 7. Retain the numerical results without turning them into language constants

| Result | Correct interpretation |
|---|---|
| 216 → 56 → 20 → 3 | Three supplied binary probes, three-letter expressions, fixed-setting independent answers. Ordered strings, distinct likelihoods, dimension and single-source parameters respectively. Four letters already give 126 types. |
| 128 → 56 → 1 | Full ambient comparison symmetry yields 128 candidate operations, 56 productive ones. The extra cyclic cancellation condition selects positive-only production. Three terminal tests isolate it by 56 → 16 → 4 → 1 under the stated panel. |
| 2 versus 56 fixed points | The probe cycle fixes two count vectors. Ambient relabeling fixes every equivariant rule. A bijection respecting that specified action is impossible. Different added structure remains undecided. |
| Five replies and four-cell tests | A particular common flat decoder and target silence tests determine the signed reply table up to renaming. Order-sensitive programs can still differ. |
| 2 → 3 → unbounded | Adding anchor choices to the historical port terms can make a single yes/no target demand infinitely many future classes. |
| 36 names, seven letters | A particular delayed-pair task needs 34 deterministic bits after mismatch. Seven old letters suffice. New distinctions need not require new primitive names. |
| 20 tours, 16 sensitive | In the specified eight-state policy experiment, four tours hide sign and sixteen disclose it after two contacts. A history can expose the earlier distinction that influenced its creation. |
| 42 of 48 sites | Under the strict two-field replacement model with the stated recurrence objective, every maximum uses the central sign. The objective and wiring remain assumptions. |

There is another 56 in the four-state damped-reflection test. Four preparations, two readouts and seven short words give 56 probabilities. That cutoff counts test entries. It is separate from the two counts of types above.

The [48-result catalogue](../word-spectrum-01a288cc/bounds/README.md), [history bounds](../word-spectrum-01a288cc/dynamics/README.md), [word explorer](../word-spectrum-01a288cc/explorer.html) and [source synthesis](../arc-01a288cc/README.md) form the extended examples. Each result belongs to its own experiment. The catalogue is an evidence index, not a set of universal opcodes.

## 8. What ships first

**Keep Lean for meaning and proof checking, retain Swift as the operational reference, and introduce Rust at the process boundary when deployment calls for it.** Use the signed language as a specialized backend and benchmark. Its fixed-width restrictions cannot express the entire exchange calculus. The first generally useful deliverable is a checked interface compiler capable of refusing invalid erasure.

Proceed from [compiler contracts and release gates](implementation.md) to the [machine-readable finite example](reference/README.md). The [formal appendix](semantics/README.md) specifies how larger models enter. The [proof register](proofs/README.md) distinguishes evidence that exists from obligations still to discharge. The [session crosswalk](coverage/README.md) explains which earlier decision each requirement preserves or corrects.

A release claiming that all of Obelisk follows from this language requires much more than enumeration. For every target it must exhibit the exact proposition, model, hypotheses, a semantics-preserving translation, the checked theorem and its dependency closure. No such blanket claim is made for this revision.
