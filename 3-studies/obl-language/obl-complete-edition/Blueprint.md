# Obelisk · The .obl implementation blueprint

**20 December 2026 · Private design review · Implementation edition**

[Interactive reader](index.html) · [Decisions and acceptance tests](Decisions.md) · [Implementation audit](Implementation.md) · [Research graph](../obl-implementation-edition/evidence.sqlite) · [Coverage](Coverage.md)

**Start the bounded private implementation. Keep production activation, autonomous external effects and public release closed.** The first deliverable is a calculation whose source, question, answer, limits, proof, permitted disclosure and next use can all be checked by a different process. An answer alone is too small a unit of delivery.

The immediate design choice is to make a promised future part of the input to every optimization. The same promise decides which expressions may be merged, which interaction to perform, which information must survive and what a successor must be able to do. Record the permission to make that promise separately. This distinction resolves the apparent conflict between a sovereign expression and deterministic execution.

**One sentence for implementers.** Compute in `.obl` over what the participant can actually know, check the exact claim under explicit premises, admit only actions whose every possible reply leaves a way to finish, then commit the evidence and the rights-limited continuation together.

| If you own | Start here | First reason to block |
|---|---|---|
| Language and compiler | Sections 3–5, 11 | Unbound edition, implicit unit, reordered input or unpriced sharing |
| Interaction and inquiry | Sections 6–9 | An action selected with hidden information or no winning continuation |
| State and provenance | Sections 9–10, 12–13 | An erased distinction needed by a permitted future or a reader learning too much |
| Verification | Sections 11, 13 | A statement, assumption or polarity changed between source and proof |
| Product and release | Sections 1, 14–16 | Missing authority, unverified transfer or an open production gate |

The historical evidence remains versioned. Where the early specification, experiments and final argument differ, the decisions and limits in this edition govern the **proposal**. No recommendation is recorded as an owner’s signature.


## 01  What has to survive

**Let a formulation say which differences must survive, which differences may be revealed, and which future operations must remain possible. Compile the smallest adequate record, inquiry and release for that formulation whenever the finite problem is tractable. Return a witness or a precise obstruction.** A live expression carries the formulation and its unfinished work forward. Its history supplies evidence of what actually happened.

Here is the decisive example. An expression wants to learn one hidden comparison. Two sequences of two contacts both answer perfectly. Each reveals only the answer. Each costs two requests. One leaves the left contact available in every possible world. The other leaves the right contact available in every world. If the promised next use is the left contact, only the first sequence works. If the promise is the right contact, only the second works. A commitment about tomorrow determines an action today. Without it, inventing a priority would insert a preference into the mathematics. The worst-case price of the same bit is **two requests** to answer, **three** to keep both contacts ready, and **six** to restore the original frame.

This is [task 85](../obl-final-20261220/Futures.obl), calculated in the language and checked in [Lean](../obl-final-20261220/FuturesCheck.lean). In the same bank, 23 apparent ties come from commuting preparations. These cases show exactly why **value, disclosure, order and continuation need different equality tests**.

| Question | Disposition |
|---|---|
| What is primitive? | Use the authored query calculus on supplied, aligned observations. Keep the comparison model, action law, resource model and progress obligation explicit. |
| What is an expression? | In the live system, one private continuing AI session. Inside it, many typed terms and many occurrences of them. A fork is a new participant with declared ancestry. |
| What does A1 determine? | With full comparison preservation and no additional reference beyond the actor, exactly identity or the actor’s turn. Nontriviality selects the turn. Admission, order and occurrence require more. |
| What does A2 determine? | Derive the set of actions that can meet an accepted obligation. In the exact public binary setting, any successful inquiry has a common preparation and one decisive split. |
| What do we implement? | Executable semantics in `.obl`, a pinned Rust compiler and evaluator, an independent Lean checker, a narrow event interface and a private journal with rebuildable projections. |
| What does “forever” mean? | A chain of verified transfers preserving specified abilities, rights and unresolved obligations under an explicit failure model. No finite record guarantees every future use. |

In this same example a complete visible answer still leaves four possible continuing states per answer. Under reversible requests, the transcript together with the final state preserves exactly the initial behavioral distinctions. If the device disappears, resumption costs two private bits beyond the answer, provided they could be acquired. [The general proof](../obl-final-20261220/Conservation.lean) connects interaction to the storage guarantee.

This edition supersedes the earlier **recommendations** where they conflict. It preserves the evidence and its original scope. The principal revision is to decision 04. Splitting the largest uncertainty first can optimize the wrong question. A blanket tie veto can stop work even when all the tied preparations implement one partial order.

### The implementation consequence found in this review

Now give the custodian only seven additional private requests, with the device still available, and require exact software resumption at the public checkpoint. Of the two shortest orders only **21** fits. If the customer was promised the left checkpoint, **neither** fits. Under that deadline an implementation that always picks the published 12 example, or always picks the cheaper 21, is wrong for at least one contract. Section 10 gives both witnesses and the lower bound.

The whole design can be tested on this example. Two equal current answers can have different futures. Two equally private releases can impose different acquisition costs. A successful mathematical procedure may be forbidden to its operator. A transfer may preserve the ability to respond without conferring the right to reveal the response.

## 02  How the language got here

The first useful distinction is between the question that motivated the language and the axioms of a particular realization. The founding [recovery and coordination brief](https://chatgpt.com/space/page_2c66fdab97448191bba0506d6ed4689b) retains “it is just charge and otherness”, “or does positivity imply that?” and the correction “the dualities emerge.” The [earlier record](../blueprint-01a288cc/README.md#L46) also preserves “positivity exists” and “two alternatives.” The comparison model below starts with a witnessed positive pair, symmetry and self-silence. Deriving the latter two from bare existence would be an additional result.

| Development | What survives the corrections |
|---|---|
| Dec 8–10, stateful expressions and checked forgetting | An expression can accept another participant's input, return a reply and change privately. Permission belongs in the view. A compiler may erase only distinctions that every authorized use can afford to lose. Preserve the old tests, including Approval at 2, 5 and 6 states under different interfaces. The later Gemini correction retires v4 Lens as the starting ontology. [Early architecture](../rust-lean-review-01a288cc/initial-lean/README.md) · [Checked-forgetting export, part IV](</Users/will/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md#L95>) |
| Dec 11–17, comparison, impossibility and cost | Force asks about all completions compatible with the present reading. Orthogonality identifies hidden pairs. Signed words can retain effects that cancel at the comparison level. Cost of deriving an answer and cost of verifying a supplied one separate. [Chronology](../force-complexity-01a288cc/README.md) · [Cost amendments](../blueprint-01a288cc/cost.md) |
| Dec 18, [Rust and Lean](codex://threads/01a288cc-d32f-75f3-a792-fdf4486cb123) and [foundations](codex://threads/01a289f0-00d6-74c3-a43b-8905d026f5dc) | Feasibility continuation lines 930, 1273, 1798, 1914, 1934, 2061, 2108 and 2223 take a blueprint through a cost correction, a 209-definition reference, radical reduction, the memory objection and shared ports. Foundations lines 291, 411, 873, 1532 and 1786 restore missing mathematical conditions, build v8 and identify the Rust-to-Lean gap. [Reduced language](../stripped-01a288cc/README.md) · [v8 spec](../../obelisk-v8/SPEC.md) |
| Dec 18–19, ArkenOS and Antigravity | The author gives the query grammar and explicitly requires both execution and selection. The ArkenOS original at line 201 says “roll it back to f22”. The executable 32-word interface arrives in a parallel development. ArkenOS later removes imported DICT.1–6 from author status. [Order](../../../ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv) · [Rollback](../../../ArkenOS/qntm-oblsk/obelisk/spec/archive/F23-F24-rolled-back.md) · [Evidence history](../obl-blueprint-20261220/outside/FINDINGS.md) |
| Gemini, corrected live-agent account | One continuing private context per expression. Interacting participants remain distinct. Drop the proposed session-level `model(...)`. A pure branch on aligned inputs says nothing about which effect happens first. [Original correction, lines 144–251](</Users/will/.codex/attachments/0049127d-9128-4779-897d-d68dfc5b0ad0/Pasted text.txt#L144>) · [Persistence wording](</Users/will/Downloads/‎Google Gemini.md#L118>) |
| Dec 19–20, [RECOVERY](codex://threads/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6), [PLAN](codex://threads/01a29203-e7d8-72b0-a291-3d4eaa6bb09e), Hermes and sibling sessions | PLAN inherits RECOVERY before ordinal 6065. Lines 9851, 10820, 11955, 14250, 16627, 16935 and 17079 progressively demand connected proofs, executable inference, a sovereign runtime, no scheduler and no new native rules. The last correction changes the unit of persistence. [Grand Plan](../house-29203/Grand-Plan.md#L7) · [Runtime](../house-29203/network/sovereign/Runtime.md) · [Current recovery argument](../concordance-full-29078/Read.md) |

The decisive user statement at PLAN line 17079 is “Everything that occurs in an expression is .obl. The language is the logic is the math is the meaning is the memory”. Take it as a **closure requirement**. If a host operation changes which mathematical answers or future acts are possible, the operation and its dependencies need a corresponding formulation and check. Until then the host contribution is an explicit assumption or an open translation. Storage, access controls and display can implement the system without becoming extra mathematical axioms.

The instruction that “the dualities emerge” is a demand on an explanation. To start an actual calculation we must supply a domain, what can be probed and how outcomes are distinguished. Even the choice to represent outcomes by two values is a premise. Unknown, absent, refused and false must remain distinguishable whenever an interface can tell them apart.

The [ArkenOS register](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv) and [role-by-role comparison](../obl-settlement-20261220/authority/Authority.md) settle the relevant chronology. At [the author’s D7 turn](/Users/will/ArkenOS/qntm-oblsk/.arkenos/exports/elemental-foundations-transcript/transcript.txt#L239), execution and selection need justification beyond the query language. Optimus supplied the A1/A2 labels and a specific deterministic proposal in the next block. F18–F22 develop turn, crossing, trace and state. **F23 and F24 remain withdrawn.** The stronger self-enactment statement is explicitly open in [F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md).

The historical arc matters. The [October decisions](../obl-reconciliation-20261220/joined/rulings.tsv) distinguished content from expression relative to a reference, ordered moments from an independent time axis, and a theoretical agent from operating-system machinery. The earlier geometric and feedback programs proposed ways to prepare, compare and change a system. Claude records two expressions meeting, changing and remaining two. Cursor and Grok preserve overlapping copies of the commitment to programming a language. Gemini narrows the live expression to a continuing private session. RECOVERY rejects a global scheduler. [PLAN](/Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T23-54-19-01a29203-e7d8-72b0-a291-3d4eaa6bb09e.jsonl:17079) requires that what happens inside an expression be `.obl`. These are compatible once we separate the mathematical term, the persistent participant, the hardware or service that enables contact, and the occurrence that records it. [Timeline and primary links](../obl-reconciliation-20261220/Blueprint.md) · [Claude](../obl-reconciliation-20261220/claude/CLAUDE.md) · [Cursor](../obl-reconciliation-20261220/cursor/Cursor.md) · [Grok](../obl-reconciliation-20261220/grok/Grok.md)

The two v8 threads serve different functions. [Rust and Lean feasibility](codex://threads/01a288cc-d32f-75f3-a792-fdf4486cb123) takes the blueprint through cost corrections, a 209-definition reference, radical reduction, memory objections and shared ports. [Reduction to foundations](codex://threads/01a289f0-00d6-74c3-a43b-8905d026f5dc) restores mathematical conditions and exposes the implementation-to-proof boundary. Preserve the chronology of the [earlier reconstruction](../obl-blueprint-20261220/Blueprint.md). In particular, a causal dependency graph provides no scheduler, a noninvertible symmetry provides no general undo, and equal one-time statistics do not imply equal multistep responses. The reversible results below identify exactly where an inverse is used.

### What changed through the main conversation

| Main-thread message rows | What changed | Consequence for a build |
|---|---|---|
| 13 → 1356 | Initial architecture, 20 decisions, historical parser, proof audit, source graph | Preserve the full surface and the implementation discrepancies as migration evidence. |
| 1363 → 2860 | Resolve objections and test the proposals. The finite proof bridge, explicit growth simulation, contact law and finite inquiry supply new evidence. | Retire the claim that no exact bridge exists. Keep its scope bound to one registry. |
| 2867 → 2889 | Challenge to the assertion of complete provider coverage | Preserve inaccessible, metadata-only and mirrored histories. A repeated role label cannot confer authorship. |
| 2896 → 4442 | Reconcile sources, repair eight readings, distinguish a pair update from choosing among offers and test selective delivery. | Disclosure and restoration become separate checks. The larger menu experiment tests a conditional objective. |
| 4449 → 4512 | Derive A1 and A2 without extra premises. | Preserve the [first boundary proof](../obl-a1-a2-derivation/Findings.md). Identify admission, nontriviality, orientation, urgency and authority explicitly. |
| 4519 → 5828 | Generalize the symmetry proof, derive strict inquiry structure and connect information, custody and continuation. | Replace information gain as the general rule. Test the entire future at the point of choice. |
| 5835 → 6046 | The reader needs a usable phone edition. | Preserve the underlying ledger. Deliver readable pages and an offline interactive view as separate projections. |

Rows identify conversational messages, including the answer at 5828 absent from the earlier ledger. [Main-thread locators](../obl-implementation-edition/thread.tsv) contain digests and timestamps. [Authority reconstruction](../obl-settlement-20261220/authority/Authority.md) distinguishes direct author wording, amendments, proposals, copied text and withdrawal. D1–D7 and F1–F22 are the supplied register. Keep F23–F24 withdrawn. An available seed or deterministic tie convention in an earlier proposal supplies no universal rule.

## 03  The core and the boundary of a claim

### The calculus

For an ordered domain X and supplied Boolean probes, the semantic core of [D7](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) is

~~~text
q ::= input | other(q,q) | change(q,q)
other(p,q)(x)   = p(x) XOR q(x)
change(p,q)(x)  = p(x) AND q(x)
R → Q           iff every x,y in X with R(x)=R(y) have Q(x)=Q(y)
~~~

The last line defines the external judgment `recover(R,Q)`. It admits an exact constructive test on a finite attained table. Group rows by R. If any group has two answers, exhibit the least disagreeing pair in declared row order. Otherwise assign that group its unique answer. This proves equivalence with existence of a decoder on the attained records. An infinite or implicit domain needs a proof or a separate decision procedure. There is no observation in a vacuous case table.

In F1–F8, start with a symmetric, self-silent comparison M and allow recursive XOR of profiles. On a positive pair a,b the two rows restricted to a,b are 01 and 10. Together with their sum 11 and self-sum 00 they give all four readings. The names attached to each reading depend on the frame. The 11 here is local to those two tests. It gives no universal constant on an arbitrary domain. Fusion is pointwise XOR, so zero, cancellation, commutativity and associativity follow on profiles.

For m generators, the full comparison profile of coefficients x is Mx. Equality means that x and y differ by a member of ker M. Thus the generated comparison space is V = F₂ᵐ / ker M, with B([x],[y]) = xᵀMy. The form descends by symmetry, is alternating by cancellation, and separates vectors by construction. At rank r there are 2ʳ profiles. This construction requires no chosen metric, physical clock, orientation or energy. A label inhabiting a profile, an operation able to prepare it, and a recorded instance are further evidence. Extend three mutually unequal labels by a fourth. The sum of the first two initially agrees with the third and then differs on the new probe. An equivalence must name its observation domain.

### One test, two directions

F9–F17 supply the nonlinear extension, formulations, derivations and preservation. Keep [F12](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) intact. Use **X** for possible cases, **S** for available resources and probes, **T** for the target, **A** for allowed constructions, **C** for cost. Attach **E**, an explicit equality and observation contract, as an edition proposal. For a live task bind the owner, relevant future requests, grants, permitted failures, losses and public fields as well.

| Interface | Required preservation | A counterexample looks like |
|---|---|---|
| Representation | R → Q | Same record, different answer |
| Computation | Supplied inputs determine the result and an allowed term realizes it | A missing input, or an AND target outside an XOR span |
| Continuing state | Equal state implies equal replies and legality after every licensed future word | A common continuation separates two histories |
| Audience | (prior, message) → answer and (prior, answer) → message | A missing answer or an extra distinction |
| Action | One observation-based strategy works across every world still possible | Each world has a move but there is no shared viable move |
| Proof | The bound theorem entails the exact interpretation under the stated assumptions | A valid theorem about a different parameter, carrier or direction |

The first four rows use equality of observations directly. For the last two, preservation supplies necessary tests. A construction and a valid inference are still needed. This prevents the same word “recover” from silently assuming computability, physical access, permission, truth or progress.

**Execution ingredients.** Tₐ(x)=x+B(a,x)a is involutive because B(a,a)=0. Expanding B on transformed arguments cancels the two cross terms. Conjugation gives TₐTₓ=T_{Tₐ(x)}Tₐ, so moving (a,x) to (Tₐ(x),a) preserves the ordered composite. This proves an algebraic replacement. A rule that refuses silent pairs, a rule that swaps them and an agent that requests neither can all use that algebra. It does not choose among them. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) · [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md)

**The resource boundary.** If two input-controlled values pA and qZ can be made available and B(A,Z)=1, then B(pA,qZ)=pq. Forming those controlled operands is R1. Bilinearity alone does not supply that ability. Count each distinct paid node in the stated acyclic program once, across all outputs. Reusing a binding differs from merging two live calls. Keep both original and optimized costs. [F9](../../../ArkenOS/qntm-oblsk/obelisk/spec/F9/text.md) · [F11](../../../ArkenOS/qntm-oblsk/obelisk/spec/F11/text.md)

### The formulation is the boundary of every result

Freeze F12's tuple **(X, S, T, A, C)**. Use a separately versioned required-equality field E in its envelope. This resolves O14.1 as a proposal and preserves the original five fields.

| Field | Required content | What could go wrong without it |
|---|---|---|
| X | Typed cases, admissibility, ordering and inhabited examples | A vacuous success or a different domain under the same name |
| S | Available readings, alignment, access, preparation, allowed constants and joint availability | Combining incompatible measurements into an imaginary record |
| T | Required output, observable permission, refusal, trace projection, continuation tests and quantifiers | Optimizing away the question a receiver will ask |
| A | Legal constructions, contacts, effect rules, execution law, selection policy if any | Confusing a permitted rewrite with an event that happened |
| C | Resource vector and optimization objective with ties | Hiding an expensive table, decoder, preparation or search |
| E | Which of syntactic, extensional, mechanical, trace, resource and contextual equality must hold | Treating equal current values as interchangeable participants |

A derivation records each rule application, ordered operands, side conditions, conclusion and cost. A proof establishes a proposition under explicit assumptions. A derivation that builds a term is not automatically a proof of the motivating assertion. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) · [F13](../../../ArkenOS/qntm-oblsk/obelisk/spec/F13/text.md) · [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md)

### A discipline for new primitives

Require a candidate to name the cases it can distinguish or the capability it supplies. First try to express it using existing operations under exactly the same access and cost. If that succeeds, keep it as a definition with a derivation. If it fails, give a pair, a resource bound or two models agreeing on the old premises and disagreeing on the candidate. New access to an instrument, storage, an order, a live obligation or a grant belongs in the formulation. Adding syntax cannot provide it.

## 04  Logic, cost and computational completeness

### The one judgment reused throughout

Write R ⊢ q when equal retained values imply equal required answers on X. This is equivalent to a decoder on the attained image of R. Necessity follows by applying the decoder to both rows. For sufficiency choose the answer of any representative of each fibre. Constancy makes that choice immaterial. On failure return two cases with the same record and different answers. For multiple targets use their joint tuple. On an empty domain the global condition is vacuous. A claim of actual recovery requires an inhabited preparation.

For one value r compute the set of answers on R⁻¹(r). Preserve attainment and the least supporting witnesses.

| Support | Force result | What may follow |
|---|---|---|
| ∅ | Infeasible | Diagnose conflicting assumptions. Do not infer a bit. |
| {0} | Forced 0 | Return 0 and show an inhabitant and exclusion of 1. |
| {1} | Forced 1 | Return 1 and show an inhabitant and exclusion of 0. |
| {0,1} | Free | Give one case for each answer. |

A timeout, missing history or unsupported model returns no force verdict. These four statuses are independent of the four named charge profiles. The equally possible pairs {00,11} and {01,10} give the same free marginal answers and opposite forced parity. Retain joint support whenever a later operation can ask about correlations. Multiplicity, probability and relative phase demand richer data. [Association witness](../house-29203/network/meaning/words/Associations.obl) · [F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md)

**Finite completeness, with the construction.** S⊥ is the set of case pairs indistinguishable by all reads. S⊥⊥ contains queries constant on these pairs. Every term built pointwise from the reads preserves that agreement. Conversely, for every attained read pattern v whose forced answer is 1, form the product of sᵢ for each one and 1 XOR sᵢ for each zero. Exactly one such indicator can fire on any input. XOR them, using zero for an empty sum. The result agrees with q everywhere on X. This proves finite determination iff derivability given total aligned Boolean readings, a jointly accessible finite family, constants and unrestricted use of the paid product. A failure supplies a twin pair. The [Lean candidate](../fundamental-9d56c052/lean/ForceDictionary.lean#L663) constructs a formula or such a pair. Its displayed theorem guarantees soundness of the returned object. Leastness needs a separate ordering argument.

**Sharper boundary.** With no unit and at least one read, every term vanishes at the all-zero pattern. Conversely take a decoder on occupied patterns, extend missing patterns by zero and ensure g(0)=0. Expand it as a multilinear Boolean polynomial. Its constant coefficient is g(0), so it needs no unit. This gives the exact extra condition when 1 is absent. If the bank supplies 1 implicitly, annotate the import or verify the [zero-row translation](../arkenos-source-3e80/Read.md). With no leaves, define the availability of literal constants explicitly.

### The practical computation contract

| Claim | Status and reason |
|---|---|
| All comparison profiles | Exact within the linear span. XOR and constants give 8 affine functions of two independent bits. AND is outside it since its parity over the four corners is 1. |
| Arbitrary finite Boolean maps of accessible observations | Yes with the assumptions above. One shared ab term plus the affine bank gives all 16 two-bit functions. Indistinguishable inputs remain inseparable even with unlimited products. |
| Exact finite minimal state | Yes for a specified finite deterministic interface and all its completed continuations. This minimizes distinguishable states. Optimal probes, minimum gates and minimal reversible realization are separate problems. |
| Proof of arbitrary mathematics | A finite checker can validate a supplied proof in its declared system. It cannot be presumed to discover a proof or decide every unsupported statement. |
| General purpose computation | The finite term DAG has no unbounded loop or writable unbounded store. A finite-state closed instance eventually repeats. The candidate can describe bounded machine runs. These observations do not establish a universal interpreter in the authored language. |
| Autonomous novelty | Unbounded growth in distinguishable states needs unbounded representational capacity. The [rooted seed study](../house-29203/network/meaning/seed/Read.md#L43) spends a new cell on overflow and a moving head. After T returns it reports floor(log₂(T+1)) allocations. That is a conditional mechanism, with its own selection and growth law. |

### Completeness with exact quantifiers

With a nonempty bank, XOR gives zero and precisely its binary linear span. With AND and no unit, every expression vanishes at the all-zero reading if attained. Conversely any nonzero attained pattern has a positive coordinate to start a minterm. To require a further 1 multiply by its bit. To require a 0 replace the current partial indicator p by p XOR (p AND x). XOR the indicators for the desired patterns. Thus a target is expressible exactly when it factors through the bank and respects the attained zero constraint. A supplied unit removes that last restriction. This proves finite functional completeness on the declared inputs. Realizing multiplication through B(xa,yb)=xy additionally requires annihilating zeros, a positive pair and controlled placement. A positive comparison by itself is insufficient.

A fixed finite record under closed deterministic iteration eventually repeats if run indefinitely. A family of larger truth tables does not supply a reusable growing machine. The [uniform simulation](../obl-settlement-20261220/machine/Uniform.lean) compiles finite binary tape-control tables to terms and simulates each finite prefix with two growable lists, head, implicit blanks, controlled growth and authorized step. It preserves halting at the specified step. This is a conditional universal-machine construction once that store and iteration law are admitted. It gives no automatic discovery, unbounded resources at a fixed cost or guarantee that every computation halts.

**Cost.** Count distinct paid products in a named DAG, then separately report acquisition and preparation, joint access, comparisons, total gates, depth, peak live width, retained state, environment, messages, search, verification and proof bytes. For example the full adder has sum a⊕b⊕c and carry a⊕(a⊕b)(a⊕c). Expansion gives ab⊕ac⊕bc. Carry is nonlinear, so one product is optimal with free XOR. An optimized answer does not bound the time spent finding it.

`build` asks whether one bank fits a budget for all outputs. `encode` permits a panel of specified width and a decoder under its own charging rule. `switch` exposes whether a second branch is feasible. An explicit table scan can be cheap in its row count and exponential in a succinct input. Keep the machine before the universal input quantifier for P. NP requires a single polynomial-time verifier and polynomial witness bound. coNP concerns complements. Distinguish uniform construction from a small circuit at every size. A finite suffix cannot prove an eventual quantifier. The local `InFP` predicate needs a bridge to a single polynomial-time output algorithm before using it as standard FP. [Definitions and caveat](../substrate-29078/Read.md#L76) · [Budget judgments](../blueprint-01a288cc/cost.md#L7)

### What a growing implementation would have to expose

A finite program describes the controller. A configuration carries the two sides of the tape, the current symbol and the control state. The transition table is supplied, encoded consistently and implemented with unital Boolean control. The move exposes a stored symbol or a fresh blank. The simulation relates the two encodings before and after every authorized step, so induction covers every finite prefix. The [machine proof](../obl-settlement-20261220/machine/Uniform.lean) bounds growth by one cell per successful step and relates the halt tests. A computation requesting another cell on a capped host has exhausted its service. Treating this as the simulated machine halting would change the theorem. No finite evidence establishes unlimited physical storage.

## 05  Surface language, types and toolchain

**Use `.obl` as the semantic language, Rust as the implementation language and Lean 4 as the independent proof language.** Rust already has a working reader and evaluator for a bounded dialect. It gives explicit control of widths, representation, resource use and errors. Lean checks mathematical statements with a small trusted kernel. Keep the frozen Swift implementation for differential comparison on the intersection it implements. Use Python to construct experiments, derive witnesses and challenge the compiler. A host-computed result attached to a graph is insufficient evidence that an expression computed it. The new selector actually executes its decision circuit in `.obl`.

The [author register](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md) marks 29 items supplied. The [product layout](../../../ArkenOS/qntm-oblsk/obelisk/docs/design-v2.md) reserves separate implementation directories. The running work lives in several research trees. Their names overlap. Pin file bytes, compiler binary, dependent libraries and dialect in each run.

| Existing line | Use in the consolidated architecture |
|---|---|
| [Frozen Core](../../obelisk-core-frozen/README.md) | Swift 6.3 native reference package with JSON steps, selected results, ordered arrays and receipts. Preserve binary and supported limits. Use it as a differential reference only on overlapping semantics. |
| [v8](../../obelisk-v8/SPEC.md) | Five design layers cover comparison, reciprocal quotients, wiring and locality, realization obstructions and quantitative certificates. The Rust CLI dispatches `otherness`, `quotient`, `c76_wiring`, `shared_lift` and `trace_r`. Lean anchors selected claims. Specified syntax and numerical contracts exceed that CLI. |
| [Fundamental](../fundamental-9d56c052/rust/src/main.rs) | Rust 2021 `obelisk-lang` front end with `check`, `run`, `certify`, `emit`, dictionary and force paths. Imports v8's Rust library by path. Lean 4.36.0 sources and generated units. This is the compatibility target for real .obl files. |
| [Gamma fork](../gamma-compose-01a2913b/Report.md#L91) | Adds refusal-aware partial composition quotients. Preserve its stronger tests and independent digest. The same engine name can cover different semantics. |
| [ArkenOS product](../../../ArkenOS/qntm-oblsk/obelisk/lab/candidates/README.md) | Author-owned specification, separate lab candidates and provenance. The candidate 20-module closure and the full certificate imports are different dependency sets. Vendored snapshot reports seven passing and five failing tests. Do not infer this result for every copy. |
| [Observatory](../house-29203/network/sovereign/expression.py) | Python builds and extends executable source for each finite owner, invokes a pinned Rust evaluator and coordinates storage. SQLite and browser views serve evidence. A Swift model adapter supplies suggestions. This is a working finite integration. |

**Recommendation.** Write the production compiler and finite runtime in Rust. Existing parser, type checks, exact bit representations and native emitters lower migration cost. Rust also gives explicit control over ownership and allocation. It cannot by itself guarantee arithmetic bounds or determinism. Lean defines what a run means independently, proves selected general laws and checks exact witness objects. Keep a small dependency closure where possible, identifying all Mathlib imports where necessary. The [feasibility benchmarks](../rust-lean-review-01a288cc/languages/README.md) give no blanket speed argument against Swift. Python and browser code can propose work and present it. Any host algorithm that contributes a conclusion must be recorded and checked like any other dependency.

### All 32 words, in the order implemented

| Numbers | Vocabulary | Semantic role |
|---|---|---|
| 01–08 | `model port line case word bit read compare` | Finite scope, boundary, active line, ordered cases, signed word, constants, readings and comparison |
| 09–16 | `other change branch turn braid produce witness compose` | Disagreement, nonlinear product, pure multiplexer, transvection, factor passage, guarded production, incidence diagnostic and junction composition |
| 17–24 | `compile enact covers force switch perp cancel derive` | Future quotient, signed action, global recovery, local support, feasibility switch, hidden pairs, parity obstructions and synthesis |
| 25–32 | `reuse reversible build encode decide perp_inf prove refute` | Continuation congruence, two-sided test, cost search, width tradeoff, machine examples, asymptotic obligations and requested verdicts |

[All 32 definitions with source audit](../obl-blueprint-20261220/implementation/Source-Audit.md) · [Signatures, costs and example lines](../substrate-29078/Words.md) · [Current Rust table](../fundamental-9d56c052/rust/src/dictionary.rs)

Map `recover` to the global `covers` judgment, `force` to a specified fibre and `derive` to constructive realization where applicable. The candidate retires the token `recover`. Keep it in the mathematical account. `branch(r,y,n) = n XOR r·(y XOR n)` is valid on total aligned inputs. It cannot authorize effects in either arm. `compile` inside a program computes a quotient. Compiling a file also parses, checks and lowers it. `enact` in this implementation manipulates signed words and cannot stand in for an autonomous selector.

**Adopt two explicit compatibility boundaries.** Read existing `model Name { … }` as a file scope. In the live agent surface, an expression occurrence is the agent. There is no session-creating `model(...)` wrapper. Never rewrite the history to a fictitious deployed 31-token compiler. Retired state tables, `keep`, `wire`, `seq` and `par` remain historical syntax. If a translation cannot recover a lawful endogenous transform, keep the original dialect and mark the missing translation.

### Concrete syntax accepted by the candidate

This is a compact transcription of the [lexer and parser](../fundamental-9d56c052/rust/src/parser.rs#L43) with the [operator sets](../fundamental-9d56c052/rust/src/ast.rs#L172) factored out. Quoted symbols are literals. A question mark marks an optional group and a star permits repetition. `list(T)` means zero or more comma-separated T with a possible trailing comma after a nonempty sequence. `nonempty(T)` requires at least one. The subsequent type checker imposes further constraints.

```text
file      ::= sep model sep (statement sep)* EOF
sep       ::= ";"*
model     ::= "model" name "{" sep (member sep)* "}"
member    ::= "port" (portSpec | "[" list(portSpec) "]")
            | "case" "="? (positiveInt | "[" nonempty(name) "]")
            | "compare" ("=" term | "(" term ")")
portSpec  ::= name ("=" "[" int "," int "]")?
statement ::= tag? name "=" term | ("prove" | "refute") predicate args
tag       ::= "port" | "line" | "case" | "word" | "read"
term      ::= int | string | "[" list(term) "]" | name | "compare" | callable args
args      ::= "(" list(term) ")"
predicate ::= "covers" | "force" | "switch" | "perp" | "cancel" | "derive"
            | "reuse" | "reversible" | "witness" | "compose" | "compile"
            | "build" | "encode" | "decide" | "perp_inf"
```

The callable set contains the dictionary except `model`, `case`, `prove` and `refute`. User names match `[A-Za-z_][A-Za-z_0-9]*` and exclude dictionary and retired tokens. Integer literals are signed decimal i64 with an optional minus. The model admits at most one case specification and one comparison. The edge-list and matrix forms of comparison have different checks. Hash and double-slash line comments and non-nested slash-star blocks are skipped. Newlines are whitespace. Double-quoted strings are read byte by byte in the inspected implementation. Preserve those semantics for historical parsing and restrict portable source strings to ASCII until scalar decoding and escape behavior are specified. Keep multilingual human source beside its formalization without loss.

A subtle source-order risk follows from `parse_program`. It collects declarations and judgments in separate vectors even when their source lines alternate. Preserve an independent ordered statement stream and the original tokens for audit. Never treat the vector grouping as the chronology of an enacted interaction. Name occurrence numbers are local to a parse. Bind them to the source revision before creating permanent references.

**Package rule proposed for edition one.** One file, one model scope, one explicit dialect. No ambient search path. Resolve imports in the manifest by logical module name, exact source digest, exported type, required profile and permitted capability. Reject duplicate exports and cyclic static imports. Use explicit encounters for feedback. Link only checked projections between case spaces. A module cannot read a sibling’s owner state through a name resolution rule. Require the compiler to return the dependency closure as part of elaboration. These are new packaging proposals, with no claim that the current parser reads an import statement.


### A real source fragment

From [Derivation.obl](../house-29203/network/meaning/words/Derivation.obl). The ordered cases are ff, ft, tf, tt.

```text
model Derivation {
 case [ff,ft,tf,tt]
}
read a = [0,0,1,1]
read b = [0,1,0,1]
read both = change(a,b)
read eitherButNotBoth = other(a,b)
prove covers([a,b],both)
refute covers(eitherButNotBoth,both)
prove derive([a,b],both)
refute derive([eitherButNotBoth],both)
refute build([a,b],[both],0)
prove build([a,b],[both],1)
```

The XOR column collapses ff and tt, whose products differ. No decoder using only XOR can recover the product. Both original readings suffice. One paid node meets the budget. The source's `prove` and `refute` specify expected polarities. Record the actual verdict and whether the expectation was satisfied independently of any Lean check.

### What a type has to prevent

Keep the [v8 typing distinction](../../obelisk-v8/SPEC.md#L9) while lowering into the smaller vocabulary. In the proposed intermediate representation, write `F,E ; Γ ; H ⊢ e : τ ! ε`. F and E select the question and required equality. Γ resolves names to exact revisions. H is a set of authorized handles to occurrences. ε specifies what can be read, disclosed, consumed or changed and in which order. The notation belongs to the checker.

| Rule | Conditions and result |
|---|---|
| Supply | A declared, accessible reading over X gives `Query[X,Bit]`. Acquiring it can consume a preparation. Reading a previously supplied immutable column is pure. |
| Compare | Given p and q of that same type, a joint preparation witness and compatible effects, `other(p,q)` has that type and the combined dependencies. Matching row counts alone is insufficient. |
| Product | The same premises plus permission to use the stated nonlinear resource give `change(p,q)`. Cost is the union of paid node identities plus this node. Shared ancestors are counted once. |
| Panel | A jointly authorized tuple has type `Record[X,τ₁×…×τₙ]`. Retain its order and nesting. A heterogeneous tuple is never an untyped vector of bits. |
| Judge | For `R : Record[X,Y]` and `q : Query[X,Z]`, produce evidence of factorization or a counterexample, with an explicit scope. A verdict is evidence about an expression. Using it as an input reading requires a declared encoding and grant. |
| Encounter | A typed request to a port checks permission against the relevant heads, then produces an observable reply or refusal and a vector of successor heads. A contact proposal has no write effect until commit. |

**Two diagnostic examples.** Given a column from yesterday's case order and another from a reordered copy, reject pointwise comparison until a permutation identifies the rows and is applied to both the values and evidence. Given two authorized calls to the same destructive measurement, a common name cannot justify eliminating the second call. A stored result may be read twice only under its own reuse contract. These rules also explain why an archival source ID cannot become an extra model sensor.


### Compiler contract to freeze

1. **Capture.** Save exact bytes and source revision before parsing. Require the dialect and dependency manifest. Never infer semantics from the filename alone.
2. **Parse.** Preserve ordered occurrences and half-open source ranges. A parser-local integer is scoped to that source revision. Assign stable owner identity outside the syntax tree.
3. **Resolve and type.** Use qualified bindings and finite nonempty case lists for inhabited claims. Distinguish a bit, an ordered column indexed by X, a profile in D, a signed word with width and phase, a port, a line, a tuple, a partial transform and a judgment. Require explicit transport between domains. Reject unbound reads, duplicate declarations, misaligned columns and illicit use of a judgment as a bit.
4. **Elaborate.** Lower named definitions to a typed acyclic graph with ordered operand slots. Preserve each occurrence-to-node mapping. Validate effects and joint accessibility. Keep pure calculations distinct from consuming, revealing, measuring and issuing actions.
5. **Check and optimize.** Attach the required E, proof obligation, counterexample path and cost vector to every replacement. Share pure paid nodes only under declared sharing. Preserve duplicates when multiplicity, history, ownership or cost is observable.
6. **Evaluate.** Use exact finite operators. Return a decoder, collision, successor quotient, derivation, witness or explicit failure. Capture all assumptions supplied by the host, including generated input columns.
7. **Validate and lower.** Bind the actual source, elaborated term, operands, target, witness, statement, imports and generated instructions. Verify the declared projection after lowering. Unsupported targets must decline that operation.
8. **Continue.** Commit the resulting expression revision, evidence and permitted outward view together. A receiver brings its own input and additional questions. Its response becomes a new occurrence linked to the original exchange.

Preserve this vocabulary as a versioned historical surface. In particular `model` opens file scope in the existing reader. It does not create a session. For the first trusted edition accept a declared finite case order, aligned supplied reads, ordered tuples, named pure definitions, `other`, `change`, and checked positive or negative judgments for coverage and force. Require explicit feature tags for algebraic, execution, synthesis and quantum profiles. Reject a program requesting unsupported semantics before effects. This is a release proposal and leaves the historical dialect readable under its own edition.

### Freeze the first executable boundary

Use an outer manifest for the dialect, exact implementation and proof environment. The following profile names are proposed configuration values. They add no keywords. The parser can recognize a legacy term and still refuse to admit it to a narrower target.

| Profile | Allowed contract | Admission test |
|---|---|---|
| finite-1 | One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force. | Type, source and budget checks plus an attained witness or collision. Reject opaque generated reads as derived facts. |
| legacy-32 | Preserve the candidate grammar, implementation digest, feature set and historical result. | Isolated reader. Require per-command validation before importing any result into finite-1. |
| guard-1 | A declared guarded crossing on oriented sites, finite menu, tracked original question, grants and request budgets. Finite strategies lower to core circuits when justified. | Replay every legal branch against the contract. Absent a checked lowering, identify the strategy generator as external. |
| growth, signed or physical | Separate store and iteration, signed lift or device access. | Outside the first release. Each requires its own evidence and resource accounting. |

For finite-1 require an exact case key for every supplied value. Reject mismatched domains even when their lengths agree. Reject empty input domains, negative prices, unsupported mandatory extensions, unbound references and circular definitions before evaluation. Keep an empty *fibre* as an explicit result on an inhabited domain. Require a declared coercion and witness to turn a multibit record into a bit. Keep effects outside evaluation of the pure DAG. A caller cannot manufacture a right by writing a port name.

## 06  A1 and A2 · Interaction, cause and choice

**Separate applying a query, transforming a target, admitting an encounter and making it occur.** Once the query and input are given its value follows. A comparison answers a question about the pair. A positive value alone supplies neither a right to act nor a schedule.

### A stronger classification of interaction

The [previous argument](../obl-a1-a2-derivation/Findings.md) assumed in advance that a target could only stay put or add the actor. That restriction can be derived. The replacement hypothesis is an explicit symmetry requirement. It has independent content.

Take the separated alternating comparison space above, a visible actor a with B(a,z)=1 for some z, and a total transformation F of the targets. Require preservation of B between **every pair** of targets. Require F to commute with each comparison-preserving involution that fixes a. In words, if we change coordinates in a way that leaves the distinguished actor and all comparisons intact, the rule cannot secretly depend on a second distinguished object. Arbitrary permutations of the original labels may give a much smaller symmetry group. The hypothesis concerns the whole generated space.

**Theorem.** These two conditions hold exactly for identity and

~~~text
T_a(x) = x + B(a,x) a .
~~~

No linearity of F, local form, finite dimension or previously enacted turn is assumed. [Lean equivalence](../obl-final-20261220/Rigidity.lean) · [Axiom record](../obl-final-20261220/Rigidity.log)

1. Preservation and separation make F injective. For any c, the mathematical map T_c is an involution preserving B. Expanding gives two identical cross terms, which cancel, and B(c,c)=0. These are symmetry tests available in the proof. No agent has to execute them.
2. When B(a,c)=0, T_c fixes a and commutes with F. Injectivity implies that T_c fixes x exactly when it fixes F(x). Therefore B(x,c)=B(F(x),c) for every c silent to a.
3. Choose z with B(a,z)=1. Every other nonsilent c has c+z silent to a. Apply the equality there. The difference between the two profiles is a single bit f(x)=B(F(x),z) XOR B(x,z) times the profile of a. Separation gives F(x)=x+f(x)a.
4. Substitute this form in preservation. One obtains f(x)B(a,y)=f(y)B(a,x). Setting y=z gives f(x)=f(z)B(a,x). The bit f(z) chooses identity or turn. Both commute with the required symmetries. A preserving involution is onto and respects addition by separation, proving the converse.

If a is silent to everything in the separated space the same fixed-point argument with every c forces identity. Before quotienting, a hidden radical component can change undetected. If only B(a,x) must survive, x and x+a always give the same actor comparison. If a second reference c is available, T_c can supply a different preserving transformation. If preservation is dropped, the constant map to a respects the stated symmetries. These countermodels locate the real assumptions.

### Crossing, admission and occurrence

**Nonidentity for a visible actor** selects the turn under those hypotheses. It is effective exactly on positive comparisons. To move a past x while retaining the ordered product of turns, the new front turn must be T_a T_x T_a⁻¹ = T_{T_a(x)}. Choosing the label T_a(x) gives the F19 forward crossing (T_a(x),a). Identifying a specific representative needs faithfulness or a convention. A silent F19 crossing swaps the ordered slots. The guarded law used below refuses silently paired motion and returns zero with both slots unchanged. These are different operational choices. An admitted reading can also report success without changing the measured object.

For first-edition live encounters use an immutable causal cut. An offer declares actor, recipient, orientation, capability, law version, port type, multiplicity, cost, field access, visible refusals and validity at both heads. Check authority, assent, preparation and compatibility on that cut. A sender asserting a known value must have a nonempty support on which it is constant. A measurement instrument may instead lawfully acquire a fresh result. Reserve consumed resources, revalidate at commit and issue one atomic local revision per affected owner under the selected protocol. Record conflict, denial, silence and provider failure separately. A research method that needs simultaneous multi-owner commit owes a protocol for that stronger property.

Keep all comparisons, maps and grants fixed. A service receiving no invocation can remain idle. Invoke it once and it can make an admissible transition. The static premises have the same truth values in both histories. Even a rule saying a transition exists at every point does not assert its occurrence. **A1 gives a conditional transition. Progress needs a further commitment.**

Distinguish a stored question from an accepted live obligation. A stored question is a capacity. Create a standing obligation only through an authorized event. Under that obligation, an unresolved question with a certified finite continuation must be served while its assumptions hold. This is the smallest progress rule I recommend adding. It is a design decision. A rule requiring all questions everywhere to pursue their own answers would create obligations from quotation, speculation, mutually incompatible goals and unaffordable tasks.

### Derive a policy before optimizing it

Let C contain the worlds with the same present permitted view. Track the original world alongside its current state whenever the question concerns the past. Include the remaining budget, commitments, grants and required final capabilities. A prescribed single act must lie in the intersection of the successful menus across C. Knowing that each world has some successful act changes the quantifier order and is insufficient.

For finite inquiry, initialize W₀ with classes where a common decoder can return the required answer now and the final conditions hold. To form Wₖ₊₁ keep Wₖ and add classes admitting an action which

1. is legal across the class and within budget,
2. respects all present disclosure, execution and future-use constraints, and
3. takes **every attainable reply** to a class in Wₖ after updating both the physical state and the permitted knowledge.

Necessity follows by cutting off the first step of any valid bounded plan. For sufficiency attach the winning continuation for each observable reply. The least k is the worst-case reply depth under unit price. Inductively selecting a rank-decreasing act terminates within that many steps **if execution actually services each step** and the environment honors the contract. For weighted cost change the recurrence. For potentially unbounded recognition, failure of a truncated search means only that no plan was found within that bound. A finite closed search can certify impossibility.

An accepted obligation plus a unique viable first act forces that choice. Several viable acts leave a set. Merge orders only under a proved interchange law for the selected observations. A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation. On a finite orbit a fixed representative suffices by transport. If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict. If waiting is allowed, make it explicit. If progress is required and no plan exists, record an unmet obligation. Abstention does not discharge it.

A counterexample to the previous scoring default fits in four worlds. Given two independent bits, a request for their parity and a one-reply budget, each individual bit and a parity instrument split the worlds evenly. Only the parity instrument answers the question. It must actually be available. If two replies are permitted the two individual probes suffice in either order. [One-reply source](../obl-a1-a2-derivation/Decision.obl) · [Menu-dependence counterexample](../obl-reconciliation-20261220/live/Pair.obl)

### A public binary inquiry has a forced form

Fix one prior class and an unresolved binary answer q about the original world. Suppose the available instrument at each declared action deterministically returns a bit and updates state. A finite strategy sees only its previous replies. The reader sees the whole request/reply sequence and its end. Require recovery and no further distinctions within an answer class. Legality must hold throughout the reached branch.

**Theorem. A successful strategy exists exactly when there is a finite common sequence of legal requests with constant replies over the surviving worlds, followed by one legal request whose reply is q or its complement.** The preparatory requests may change every state. They must do so without separating any worlds in the class.

Before the first varying reply every request is common. If all replies were constant the two answers could never be distinguished. At the first varying reply, any separation of equal-answer worlds would already be a permanent difference in the transcript. Two answer classes and two possible replies force either the answer or its complement. Conversely stop at such a request and decode it. [General Lean equivalence](../obl-final-20261220/First.lean) · [Axiom record](../obl-final-20261220/First.log)

This is stronger than the one-reply result. It covers state changes and arbitrary finite adaptive strategies. Deterministic requests and stopping are reconstructed from the reply list in the proof. Time, variable prices, sender identity, explicit denials and external traces require additional observations if exposed. With a required postcondition you may have to continue after learning the answer. With more answers the first split can be any permitted partition of those answers. With private intermediate observations the restriction is much weaker.

**Practical effect.** A policy that refuses every request with zero immediate information gain can reject every valid first move. The complete strict strategy for task 30 obtains three predetermined replies before learning its one bit. Progress here is decreasing remaining work, even while the uncertainty about the answer stays exactly the same.

### Tie handling in the presence of an obligation

The set of winning actions is computed over the participant’s permitted view. It can be a singleton, several representatives of one proved interchange class, several genuinely different futures, or empty. Keep the set in the receipt. Permit a stable representative of an equivalence class only if the contract authorizes it and E hides the differences. If a promised deadline demands one of several distinct futures, specify arbitration *when the obligation is accepted*. If no lawful arbitration exists, report the missing right before accepting that service. Indefinite abstention after promising progress fails the service. A hidden ID ordering and an unrecorded host scheduler both change the specification.

Use an explicit rank for a bounded duty. If the participant follows a winning witness, each actual reply decreases its remaining rank and the base case discharges the obligation. A failure of delivery, missing reply or unavailable resource is covered only if it appeared in the branch model. The environment must actually grant the promised opportunities to step. Queue fairness and remote completion require a separate implementation argument.

## 07  Contact, autonomy and the evidence against split-first

### Contact, independence and feedback

Preserve four structures that are often all drawn as a graph.

| Structure | Vertex or carrier | Relation with actual meaning |
|---|---|---|
| Comparison | Items and induced profiles | D or lifted B records which pair compares positively. |
| Contact | Live occurrences and boundary ports | One port incident to several occurrences is a single joint attachment. Pairwise projections may lose a common witness and future reattachment behavior. |
| Causation | Attempts, authorized observations and committed events | A result was available to, consumed by or changed a later act. Causal influence needs a specified intervention and control. |
| Evidence | Versioned formulations, claims, derivations and checks | A named obligation was supported, limited, superseded or refuted under particular assumptions. |

An elementary exterior agent in the two-port realization has two distinct ends. Sharing a port permits a contact test. Generalize to incidence sets without replacing them by cliques. Three agents at one common port and three agents sharing three pair-specific ports can have the same pair graph. Only the first has a triple junction. In the specified matrix model the shared-one test needs a **nonzero** commutator N with N²=0. Then its kernel identifies the common direction under the model's premises. A vanishing scalar alone can be degenerate. Require incidence before using proximity or coupling strength to weight a witness. [Hypergraph](../../obelisk-v7/core/Obelisk/Readings/Games/Hypergraph.lean#L11) · [PortGraph](../../obelisk-v7/core/Obelisk/Readings/Games/PortGraph.lean#L9) · [SharedPort](../../obelisk-v7/core/ObeliskV6/Forms/SharedPort.lean#L248)

Distinguish composing query expressions by substitution, composing admitted transformations in order, and joining owners at a port. For substitution check carrier, orientation, effect, alignment and resource assumptions. For transformation require the intermediate state to be in the next domain. For owners check authority and mutual acceptance at the same parent cut. Read old heads together, produce both new heads together. A link never grants ambient access to a neighboring context. A proposed zero-delay cycle needs a unique certified solution or a defined refusal. Otherwise feed the reply into a later version. A cycle in the conceptual network can have an acyclic sequence of enacted versions.

### A concrete inhabited execution law to consider

**Recommendation for the first finite profile, not a new native instruction.** Generalize the existing [room](../house-29203/network/sovereign/Runtime.md) and [admission example](../house-29203/network/sovereign/Admission.obl). Each owner i has a nonempty set Hᵢ of candidate functions on a fixed finite ordered key domain, represented by an executable Boolean membership column mᵢ. Initially all functions are possible. Each key k has a supplied column pₖ of its answers. A receiver can have different prior observations. Any two domains require an explicit key and answer mapping.

1. A request identifies parent heads, participants, port, direction, key, scope, valid grant, budget and request identity. An offer may carry b only if `force(mᵢ,1,pₖ)` forces b. A guessed answer is a proposal and imposes no constraint.
2. For an allowed offer, a receiver computes its next expression as `change(mⱼ,pₖ)` for b=1 and `change(mⱼ,other(unit,pₖ))` for b=0. Test nonemptiness and receiver assent. For multiple offers compute all intersections from the pre-event snapshot. Never let a newly received answer retroactively qualify an offer in that same exchange.
3. If a guard fails, record the refusal and leave the mathematical heads unchanged. If all guards hold, commit the separate new expression heads and the event atomically. A genuine repeated reading changes history even when the support is unchanged. A duplicate delivery of the same request changes neither mathematical history nor effect count.
4. On a singleton table synthesize a term and verify its values on every key. A later participant can execute that term on its own key. Keep the full owner lineage even if several expressions induce the same table.

**Concrete instance.** On keys 00,01,10,11, AB holds 0,1,?,? and BC holds ?,?,1,0. Each has four candidates. Their shared port B admits reciprocal transfers of 00 against 10, then 01 against 11 under the room's other guards. Each owner's support goes 4 → 2 → 1. The resulting function is x XOR y. AB and CD lack a direct contact. A contradiction must refuse. Repeating the accepted 00 reading preserves the singleton while extending the source. [Existing implementation](../house-29203/network/sovereign/expression.py#L14) · [81 partial-table test cases and controls](../house-29203/network/sovereign/test_expression.py)

**Why this gives a function.** Once request, guards, parent states and exogenous replies are fixed, all supports, force answers and intersections are unique. A specified priority over simultaneous error reasons yields one refusal result. Atomic commitment leaves one successor tuple. Induction gives one mathematical trajectory for an ordered request sequence. This is an argument for the specified relation. The deployed transaction layer and a general law for all Obelisk phenomena require their own validation.

### Additional laws can force local decisions

An event log can preserve a timestamp without admitting a clock into the theory. A causal order can have several minimal differing events. A minimal event relative to two histories requires the histories, a difference and a suitable ancestry condition. The empty history is still compatible with the comparison equations. [First crossing argument](../01a2820c-untracked-v7/first-event/Causality.md#L36)

In the Palomar ten-port inverse-origin construction, constrain an unknown common law to R(k) AND F(j), with k the minimum neighbor degree at the receiver and j counting common neighbors passing an unknown comparison of degrees. Demand a singleton at the first three positions of that law's own trajectory on the specified preparation. The surviving 256 descriptions agree on the reachable continuation. The first sends are 7→0 and 5→7. The turn is algebraically reversible while its inverse can become inadmissible. A broader law or changed initial edge has rival behavior. [Hypotheses, witnesses and competing models](../obl-settlement-20261220/foundations/FOUNDATIONS.md)

- On the supplied eight-contact graph, 97 preparations can continue. A record that must direct one common viable action and determine its own successor has a unique minimum of 29 classes, with 24 forced classes and five binary choices. Every named request needs a different 33-class record. The reversible factor is yet another 32-value object. The underlying graph alone supplies no required action and retaining full named choices is stronger than sustaining one path. [Minimum operating record](/Users/will/Developer/obelisk-v6-wt/gamma-necessity-01a2913b/Report.md:5)
- Repeating the actual ordered F19 crossing on the same two factors allows zero second moves for the old receiver, even though allowing a different sender leaves all 32 policies. For the supplied guard on simple graphs, indefinite repetition at a fixed receiver selects at most one partner wherever one exists. Making repetition possible in both directions by the least virtual extension selects policy 31 in the original wiring. At preparation 150 it chooses G, while the demand to certify the original source chooses E. Requiring both as hard goals leaves no policy. [Guard and conditional selector](/Users/will/Developer/obelisk-v6-wt/gamma-joint-01a2913b/Report.md:5), [decisive conflicting decision](/Users/will/Developer/obelisk-v6-wt/gamma-joint-01a2913b/Report.md:112)

### A small counterexample that fixes the boundary

In [Pair.obl](../obl-reconciliation-20261220/live/Pair.obl), receiver R has worlds 0,1,2,3. Sender A can supply the low bit at price one and has value one. B could offer the high bit for free. Both split R two against two. Hold A, R and their rights fixed. Vary the status of B and its hidden value.

| B ready | B value | A chosen | Selected next support |
|---|---|---|---|
| No | 1 | Yes | 1, 3 |
| No | 0 | Yes | 1, 3 |
| Yes | 1 | No | 2, 3 |
| Yes | 0 | No | 0, 1 |

The first and third rows have the same A–R inputs with different selections. A decision function of that pair alone is impossible here. The visible menu determines selection without B’s private value. The last two rows show why it cannot also determine the purchased result. With a selection bit, A’s gated contribution is pair-local in this example. All seven native judgments check these distinctions. The two-person Markov encounter survives as a conditional update. A competition among three participants needs the missing information, even if the winning transfer is dyadic.

### The previous 108,000 rows missed a branch

The [earlier trial](../obl-settlement-20261220/runtime/README.md) had two independent binary keys over four worlds. On two surviving worlds every informative split is 1 against 1, on three it is 1 against 2, and on all four each key splits 2 against 2. Thus when two informative offers compete, the worst remaining size always ties. A price-first defect could pass the whole set.

The reconciliation study generated a [native Boolean circuit](../obl-reconciliation-20261220/live/decision.py) for each finite width using `other` and `change`. It forms readiness, unary cardinality thresholds, the ranking, abstention, debit and next support. A separate set implementation compares all outputs. The two-key regression gives 54,000 no offers, 20,880 no progress, 3,456 ties and 29,664 selections. A second family uses all 255 nonempty subsets of eight worlds, two offered coordinates, three specified sender preparations each and all binary costs and credit. Of 18,360 rows, **1,280 compare unequal worst sizes and 256 select the more expensive answer**. Another 1,024 vary the eight rights and readiness inputs over a fixed support and four source-value combinations.

For example, T = {0,1,3,4}. The low bit splits 2 against 2. The next bit splits 3 against 1. The declared objective buys the low bit even though the other is free. These trials exercise a decision that could previously be silently dropped. They measure neither general optimality nor honesty of the sensor. The circuit computes candidate updates. Reservation and external commitment are still host obligations.

The larger run covers 127,384 cases across these three families. It validates the declared split objective on those inputs. Keep it as a regression test for that objective. Its selection circuit cannot be used as the general A2 law. An uninformative positive move may prepare the only lawful next split. A cheap, informative move can disclose an unauthorized distinction. A pair-local update may be well defined even when a third participant changes which pair is approached.

The original [two-offer simulator](../obl-blueprint-20261220/index.html) is historical. The current decision tool in this edition prices acquisition and checks postconditions. The [larger reconciliation reader](../obl-reconciliation-20261220/index.html) preserves the evidence behind the change.

## 08  Inquiry under locality and disclosure constraints

Use the following specific A1 law. A site holds a formal binary vector. Request an oriented edge with source x and target y. Return B(x,y). On zero leave both unchanged. On one replace the ordered pair by (x+y,x). Three positive applications restore the pair. The guard is the observed bit even if the entire displayed comparison table happens to be unchanged. Distinguish the observation, its effect on formal vectors and its projection into a table.

### When the interior is private

For a chain of ordered slots, start with singleton intervals. Merge adjacent intervals when some original cross comparison is one. Repeat to stability. The finest stable partition and the full within-block forms are the **exact state for all finite words of these guarded requests**. Consecutive blocks are mutually silent. Remote entries can be discarded for this interface. Order independence follows because every proposed merge stays inside every stable partition. The nontrivial necessity direction uses the spanning property of attainable endpoints of solid frames to expose any retained difference. [All-length argument](../obl-settlement-20261220/contacts/Theorem.md) · [Endpoint proof](../obl-settlement-20261220/foundations/EndpointSpan.md) · [Second derivation](../obl-settlement-20261220/inquiry/tree.md)

If the adjacent comparisons alone are initially known, every other entry is free and one original chord is requested, an unrestricted private adaptive inquiry succeeds exactly when there is at most one silent adjacency between the endpoints. With two silent cuts, set all other unknowns to zero except the remote requested chord. Varying that chord cannot enable either cut. With at most one cut the two sides can be prepared internally and their endpoint bases tested. The inverse operations restore the frame as needed. The prior finite census checked every pairing through seven slots. The all-length claim rests on the argument.

### When the complete inquiry is visible

Generalize the chain to a finite tree. Fix one direction for each edge. Supply all initial tree-edge comparisons. Leave **every nonedge bit independent**. Ask for one original nonedge using the same guarded requests, with no permitted disclosure beyond its value. There are no final-state requirements in this theorem.

| Distance along the unique path | Necessary and sufficient | Shortest requests |
|---|---|---|
| 1 | Already known | 0 |
| 2 | At least one of the two edges is positive | 2 |
| 3 | Both outside edges are positive | 3 plus one for each outside edge directed from the inner vertex toward the far endpoint |
| 4 or more | Impossible | No finite strategy |

**Proof.** While every reply is still constant, the only changed components can be disjoint positive pairs, each in one of the two noninitial rotations. This follows by induction. In a rotated pair, either slot includes the original vector of its partner. A request crossing from such a slot to a different component necessarily contains a free nonedge term. Indeed two adjacent disjoint connected components of a tree have just one original edge between them. Every additional pair in the expansion is a nonedge. Supports lie in disjoint sets so these terms occur once each and cannot cancel. The reply varies. Within a pair, another rotation or a return to the original basis is possible. Between untouched singletons a positive edge creates a new pair. This proves the invariant.

The decisive reply must contain precisely the target as its only free coefficient. A request sees at most two paired components and hence at most four vertices on a path. At distance two a single rotation at either positive edge brings the required far endpoint into the comparison, possibly adding a known bit. At distance three both outside edges have to rotate. Each inner slot must contain only the corresponding far endpoint, since a sum would include an extra unknown at distance two. A far source moves inward after one rotation. A far target needs two. The middle test finishes. These constructions meet the lower bounds. The result uses a tree and the free completion domain. Cycles, side information, restricted worlds and new instruments require a fresh analysis.

For a left-to-right chain the distance-three price is four. For 0–3, request edges **0, 2, 2, 1** on an initially positive left and right pair. The two inner slots now contain exactly the original vectors 0 and 3. Their comparison is the answer. A fully positive path of length four is solvable privately, yet impossible under this exact public contract. [Chain check through ten sites](../obl-final-20261220/locality.json) · [Tree check](../obl-final-20261220/trees.json) · [Independent symbolic representation](../obl-final-20261220/trees.py)

Take four slots with only 1–2 positive. A hidden 1–3 can activate the neighboring boundary. If that bit is zero and both 1–3 and 2–3 vanish, no internal change at 1–2 can cross into 3. Provided 3–4 is also silent, 1–4 and 2–4 are forever invisible to this interface. The final sizes 2,1,1 admit four assignments of the two hidden bits with exactly one reply language. Receiving a new external port exposing 1–4 would invalidate that erasure.

The proof shows that every merged block can be brought to a configuration with all adjacent comparisons positive. Its two ends can expose bases of the entire block. Independent excursions in neighboring blocks then test their whole cross rectangle. A stable boundary can never be activated by internal moves. The resulting counts of distinct future states for lengths 1 through 8 are **1, 2, 7, 50, 788, 26,282, 1,771,437 and 237,243,586**. At seven, 21 fixed bits still suffice and are necessary globally even though many preparations have invisible entries. There is no promise of uniform savings in bit width.

[The theorem and counting formula](../obl-settlement-20261220/contacts/Theorem.md) · [Triangular-form proof](../obl-settlement-20261220/foundations/EndpointSpan.md) · [Second proof](../obl-settlement-20261220/inquiry/tree.md) · [Exact census](../obl-settlement-20261220/contacts/census.txt) · [Learn by contact only](../obl-settlement-20261220/contacts/decoder.py)

The decoder uses n and a reply callback. It plans a basis of endpoint exposures inside each known block, asks all crossing tests with restoration, then changes basis and merges. It returned the exact record and restored the initial basis in all 33,867 cases through six positions and 100 sampled cases each at seven and eight. Its search can be expensive. A state representation and an optimal plan to acquire it are different deliverables.

### The five-request benchmark and its scope

Under the [bounded protocol](../obl-settlement-20261220/inquiry/Protocol.md), an adaptive receiver can answer 57 of 96 tasks in at most five calls versus 54 for fixed words. The difference consists of 63, 65 and 66. An independent receiver answered 456 of 456 in-scope cases. The same policies achieved 2,424 of 3,192 on the additional worlds, with 20 of the 57 policies perfect on their entire wider test class. Keep this result separate from the unbounded request and public disclosure experiments below.

### Follow task 63 through the stack

The agent has possible worlds 632, 594, 882, 598, 852, 630, 818 and 638. They share adjacent mask 10. Ask positions 1,1,0. After a zero at the third request, ask 2 and complement that answer. After a one, ask 1 then 2 and return the last answer. This tree works in four or five requests, without consulting a world ID. It gets 40 of the other 56 right. Mask 10 has two silent links on the requested interval, so no amount of continued contact could make one policy correct on the entire 64-world class.

[Earlier finite source](../obl-settlement-20261220/inquiry/native/task63.obl) · [All 57 native results](../obl-settlement-20261220/inquiry/run.json) · [Lean declarations](../obl-settlement-20261220/inquiry/Policies.lean) · [Checked dependencies](../obl-settlement-20261220/inquiry/Policies.log)

The [translator](../obl-settlement-20261220/inquiry/compile.py) unrolls the guarded world update and the reply tree into finite Boolean columns. Each node emits an active bit, two action bits and a reply bit. Unused trailing slots are zero. The pinned Rust evaluator reproduced all 3,648 traces, including off-menu cases. On a further [same-host repeat](../obl-settlement-20261220/audit.json), all 57 complete native response byte strings matched their saved hashes. The policy's decision logic uses reply bits. The simulator has the full world table. The scoring column compares with the original target. The final `prove force(inside,1,errorBit,0)` constrains the eight declared worlds. Lean checks that finite equality for each new source. It does not prove a physical device made those contacts or that the other 56 outputs are correct. A receiver that can inspect the simulator's private columns would violate the experiment.

### Remove the depth cap, then constrain the audience

The prepared bank contains 96 tasks, each with eight candidate five-site forms sharing the adjacent comparisons. Bit positions enumerate the upper triangle in lexicographic order. The target is original bit 2, comparison 0–3. An action j means the current pair j,j+1, numbered from zero. Candidate restriction can make shorter solutions possible than the free-completion theorem. This is a retrospective exact calculation on the named bank.

| Minimum distinct complete transcripts for an exact answer | Tasks | Consequence |
|---:|---:|---|
| 2 | 26 | One observable transcript per answer |
| 3 | 15 | At least one answer splits into multiple transcripts |
| 4 | 23 | Includes task 63 |
| 5 | 5 | Includes alternative tradeoffs between answer classes |
| 6 | 2 | At least six leaves |
| Impossible | 25 | No exact policy even with private intermediate readings under this model |

**71** can be answered with private intermediates. **45** of those require a broader public distinction or a genuinely private interior. The minimum worst number of transcripts attached to a single answer is one for 26, two for 38 and three for seven. This is a combinatorial measure of distinctions. It is neither an expected information measure nor a fixed wire length.

### Why the minimum is exact

At any subset of original worlds with one answer, stop with one leaf of that polarity. Otherwise explore to closure all ordered tuples of current states attainable by requests returning a common bit on that subset. Keep the original hypothesis index even as the current table changes. Each varying reply defines a split of the subset. If there is no separating path, no successful policy can have its first split there.

For each split solve both smaller subsets and add their two-component leaf counts. Delete dominated pairs. It is sound here to start each child back at its original preparation. Every positive update has inverse equal to two more requests on that edge. Refusals are self-loops. The path and all its replies are already known on the branch. Restoring in reverse order adds no variation. Conversely replaying the path from the original worlds reaches the child states without adding distinctions. This proves optimality by induction, in both directions. It does not minimize requests. Reversibility, fixed access and no time limit matter. Do not import this reduction into a consumable or irreversible protocol.

Two implementations agreed on all 96 frontiers. One stores ordered world tuples. The other stores transposed bit columns. An additional replay uses explicit vectors, checks every actual inverse and compares each whole trace with its compact code. The 71 new `.obl` circuits compute their guards, branch decisions and answers on all 568 prepared rows. For each circuit the native evaluator and Lean check answer equality, recovery from the trace code, and the correct polarity of the converse. These are finite mathematical simulations on supplied world tables. A live receiver has no access to the realized world index. [Search](../obl-final-20261220/exposure.py) · [Independent solver](../obl-final-20261220/independent.py) · [Paths](../obl-final-20261220/paths.json) · [Compiled studies](../obl-final-20261220/Policies.lean)

### Three tasks expose the architecture

**30. Preparation without immediate gain.** Each of 0221, 2021 and 2201 is shortest. The 0 operation commutes with each 2 because the two pairs are disjoint. The final 1 requires both preparations. A dependency diagram captures one order constraint and one independent operation. Record the actual order when it is visible. If a shared grant or observable cost makes the two orders differ, prove interchange again.

**63. Computability can exceed the release right.** Worlds 632 and 594 both have answer zero. The minimum-leaf example starts by asking 1 then 0. It sees 10 in the first world and 11 in the second. This already discloses an extra distinction. The exhaustive search reaches nine common-prefix tuples and finds no target-only split. The minimum is two transcripts per answer. The previous depth-five policy answers this menu privately. Publishing its route changes the contract. [New policy](../obl-final-20261220/policies/Policy63.obl) · [Earlier depth policy](../obl-settlement-20261220/inquiry/native/task63.obl)

**85. The obligation chooses.** Write x,y,z for initial slots 1,2,3. Both local comparisons are one. Sequence 12 reads B(x,z) second. Sequence 21 reads B(x,y+z)=1 XOR B(x,z). On this menu the former is the complement of the answer and the latter the answer. Sequence 12 leaves comparison 1 positive on all eight rows and comparison 2 variable. Sequence 21 reverses that guarantee. In world 726 the successors are tables 885 and 404, immediately distinguishable by request 0. The two shortest orders implement different futures. Requiring the left or right edge to stay ready resolves the tie within the two-step service. Requiring both rules out both shortest choices.

**How much does it cost to keep both promises?** Exactly three requests in the worst case. Start with 12. If the second reply is one, both contacts are ready. If it is zero, the middle triple is (x+y,x,z). Request 1 again. This gives (y,x+y,z), with B(y,x+y)=1 and B(x+y,z)=0 XOR 1. The extra step depends only on the answer, so no new distinction leaks. The two shortest candidates above both fail the joint demand, proving the lower bound.

**How much to put the entire frame back?** Exactly six in the worst case here. After 12, undo request 2 with two more copies if it succeeded, then undo 1 with two copies. The full request and reply sequence remains determined by the answer. For the lower bound, any strict strategy has a common prefix through the decisive split. On each answer branch all further replies must be constant within that branch. Delete zero self-loops. Exhaust the remaining positive words on both branches up to the proposed total depth. No policy of depth five or less even restores the initial comparison table. One search used formal frames and another used ten-bit comparison tables. This is a finite optimality result. The native and Lean checks prove the two upper constructions on the eight rows including all nine coefficients of the affected triple. The external searches supply the lower bounds. [Depth witnesses](../obl-final-20261220/continuation.json) · [Frame search](../obl-final-20261220/continuation.py) · [Independent table search](../obl-final-20261220/post.py) · [Program](../obl-final-20261220/Return85.obl) · [Kernel checks](../obl-final-20261220/Postcondition.lean)

The [receiver-side selector](../obl-final-20261220/Choice.obl) itself uses only the eight hypothetical forms of each task, without a realized index. It considers every word of length one through four, verifies common positive preparations, checks the final split up to complement and emits the set of shortest first actions, a tie flag and a failure flag. Constant-zero preparations may be removed since they do nothing. The external full closure independently certifies that length four suffices for every success **in this bank**. Two tasks, 31 and 49, have one shortest first act. Twenty-three share the commuting orders, one is task 85 and 70 have no strict plan. [Six checked output columns](../obl-final-20261220/Selector.lean) · [All shortest words](../obl-final-20261220/selection.json)

## 09  Memory, release and recovery under loss

### Memory without an extra storage primitive

For a history h, leave the future open. Write Qₕ(t) = view(ht) for the specified observation at the end of a trace. A last-reply view includes an observable refusal. Evaluating the view on every prefix recovers the intervening replies. If a full transcript is itself observable, include it explicitly in the view. Use a common request alphabet with refusal results so differing permissions cannot disappear by comparing only the intersection of legal futures. Two histories share a mechanical state exactly when all these observations agree. The update is the shift Qₕₐ(t)=Qₕ(at). Equality on every t makes the update well-defined. Any sufficient implementation must separate two histories whenever one t tells them apart. Storing the equivalence class suffices. This proves minimality up to renaming of occupied classes for this interface. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) · [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md)

For a supplied finite deterministic machine, split initially by required present views. Refine by the tuple of old class and each action's permission, reply and successor class, ordered by the declared action list. Iterate until no class splits. A split yields a separating request followed by the prior separator. Breadth-first search on pairs gives a shortest such word, breaking ties by the declared order. Termination follows since each strict refinement increases the number of classes up to the number of states. This works even with unbounded continuation length. A fixed-depth sample without closure cannot establish it.

Three obligations must stay separate.

- **Sufficiency.** Equal R implies equal required futures. R may retain redundant distinctions.
- **Update closure.** Equal R and the same request imply equal permission, required reply and successor R. A one-state machine with an extra bit recording “length exactly three” is sufficient. Lengths one and two have identical records, then the same step separates them. No update on that record alone works.
- **Reversibility.** To recover a predecessor, require injectivity on the admitted quotient for the known action or declare the missing environment. Finite total injective maps are permutations. A partial injection alone gives an inverse on its image.

**Proposed VII.23 wording.** An expression remembers a distinction when what survives an encounter can still distinguish the relevant alternatives under an admitted future use. Its exact mechanical state is the class of all histories with those same observable futures. A representation offered as continuing memory must support that use and its lawful update. A record of earlier outputs is one possible representation. This wording leaves the [rollback](../../../ArkenOS/qntm-oblsk/obelisk/spec/archive/F23-F24-rolled-back.md) intact. It does not mandate that space itself keeps a wiring table.

If N>0 future classes are reachable, arbitrary injective binary coding with unrestricted decoding needs and suffices with ceil(log₂ N) fixed bits. For an existing record, the minimum extra alphabet to recover a target is the largest number of distinct target values in one occupied fibre, assuming labels can be reused across fibres. Necessity is pigeonhole. Sufficiency numbers the targets within each fibre. Sensor availability, update closure and reversible use can raise cost. A graph of legal actions with overlapping feasible outputs can require choosing compatible actions rather than recovering a unique class. Do not conflate those optimizations.

### An exact price for forgetting who holds the answer

The [concurrent Observatory study](../Observatory-01a289a3/Sharing.md) supplies a particularly strong test for the ontology. Two named owners each know an arbitrary subset of a four-entry truth table. At one entry the pair has nine possible states, from unknown/unknown through every pair of bits. Seven are compatible. Of 6,561 ordered preparations, 2,401 are compatible and 4,160 conflict. For compatible preparations a pooled answer with r known positions has **3ʳ** preimages. At a known position either owner alone or both may know it. At an unknown position neither knows it.

Consequently a complete public answer hides **81 possible ownership patterns**. If the pooled answer is already given, identifying the two private knowledge states takes exactly seven extra fixed bits in the worst compatible case. Necessity follows from 64 < 81. Sufficiency follows by numbering the patterns separately within each answer. I recomputed all 6,561 cases from the definition and checked the [81 stored masks](../Observatory-01a289a3/evidence.json) against the independent count. [Check](../obl-blueprint-20261220/followup.py) · [Counts](../obl-blueprint-20261220/followup.json)

That result has a direct design consequence. If the next request can ask a named owner to offer what it knows, pooling the answer destroys a future distinction even with zero answer uncertainty. Preserve the two private heads and their permissioned incidence. Seven bits is an information bound for an authorized observer in this example. It confers no right to disclose those bits. Collapsing every conflict into the same empty support is valid for a pooled feasibility question. A refused exchange that retains both owners needs their original heads.

### Why “forever” changes the memory obligation

A stored answer may cover the next H requests without supporting another H requests after a single update. Consider the [FUSION return calculation](../Observatory-01a289a3/Frontier.md). For nonnegative x,y the next pair is (x+1,y−1) when y is positive and (0,x+1) otherwise. Observe whether y is zero. Starting from the origin, each level x+y is traversed in full. Allow the receiver to start at any reachable point.

The first two positive offsets are y and x+2y+2. Clip both at H. These offsets determine the whole H-reading window, since two actual hits reveal x and y, while zero or one hit already describes the window. The converse follows by reading the offsets. There is one empty window and H single-hit windows. For gap g from 2 to H−1, the first hit r satisfies both r ≤ g−2 and r ≤ H−1−g, with each nonnegative solution realized by (g−2−r,r). Summing the counts min(g−1,H−g) gives floor((H−1)²/4). The exact initial count is therefore **1 + H + floor((H−1)²/4)**, assuming a supplied read position. It is 73 for 16 readings and 82 for 17. Both fit seven bits.

Now promise 16 fresh readings after every step. Iterating the update would answer arbitrarily long windows. The return gaps keep increasing, while a finite closed deterministic generator would eventually cycle. No fixed finite number of states works. Require every retention policy to specify a fixed endpoint, a renewable service, or continuation under all authorized futures. A renewable service can need expandable storage even when each individual answer is a bit. The [adjacent reader](../Observatory-01a289a3/index.html) preserves the wider research argument.

### A constructive answer to the weak part of F22

**Claim under an explicit finite execution law.** One fixed machine for a finite ordered case space X can realize every generated Boolean query on X as a residual observation on encoded continuations. It can do so while keeping any two different answer profiles mechanically distinct. This resolves the representation question under the law below. Its construction does not force any request to occur.

Let n be the positive size of X. Start empty. Admit n successive one-bit deliveries, filling positions 0 through n−1. Then admit `ask(i)` for each position, returning its bit and preserving the filled table. Define the view on a trace by its last reply, with a separate symbol for loading and for refusal. Reject invalid requests without changing the stored table. The external protocol, order and capacity are supplied in A1. The encoder takes a term q, evaluates q(xᵢ) at each allowed argument and delivers those n bits in order. Call that trace h(q).

For every i, **Qₕ₍q₎(ask(i)) = q(xᵢ)**. Proof by induction on the number of deliveries gives the exact prefix after each step. The read rule yields the identity. Repeated legal asks yield the corresponding sequence, so this is reusable. Two equal tables have equal responses to every suffix by induction on suffix length. Unequal tables are separated by one ask. Thus among the just-loaded histories h(q) the future classes are exactly the attainable profiles. If a bank realizes M profiles, any realization supporting these asks must have at least M distinguishable loaded states. The table uses n data bits, which is sharp on the full bank of 2ⁿ profiles. Control, input, last reply, provenance and assembly costs are additional.

This construction deliberately spends complete access to the table. A finite Boolean multiplexer for a valid one-hot request e is XORᵢ(eᵢ AND q(xᵢ)). Validation, recording the delivery and the trigger are separate obligations. This is a possible model of interaction. It does not add a primitive to D7 or establish that the positive-crossing law can implement this protocol. It fails as a general solution for a private black box, a restricted probe budget or a coherent state that cannot be read jointly. It preserves answers and repeated asks. It need not preserve derivation, trace, cost or the original agent's full future. Keep the construction and its authority with the owning expression.

**Strong reading.** Take the identical static bank and a law that declines every delivery, returning one fixed reply for every request. A nonconstant q cannot occur as a residual in that machine. Even requiring one useful action does not force universal realization. For a bank with two distinct nonconstant profiles, let a read-only law implement just one fixed profile on the stipulated ask encoding, with no operation that changes it. Algebra alone therefore cannot entail automatic enactment. A productive research question survives. Which restricted native interactions implement the encoding, with which overhead and selection rule, while preserving the required E?

For a history h and continuation t define Qₕ(t) to include the observations the contract promises, including legality or refusals when visible. The [F22 state](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) identifies precisely histories with equal Qₕ. If ha is allowed, Qₕₐ(t)=Qₕ(at). Equal profiles therefore update consistently on common admissible moves, provided admissibility itself is preserved. An exact deterministic implementation cannot merge two different profiles because some continuation separates them. Storing the profile class suffices. This proves minimality as a set of distinguishable states. It supplies neither a finite algorithm in general nor the action a.

For finite deterministic systems, partition by current observations, then split by permission, reply and current successor class for every action until stable. A failed merge yields a distinguishing word by following the split back. A successful merge licenses forgetting only for that interface. For one earlier bank of 97 preparations, preserving every named request costs 33 classes while one continuing controller uses 29. Restricting the duty changes the state requirement. Adding a future test can split an old class again. [State calculations](../obl-settlement-20261220/foundations/FOUNDATIONS.md)

Keep four records separate.

* The **working state** supports the promised future of a continuing participant.
* The **private archive** holds authorized evidence, uncompressed material when required, pending intentions and recovery information.
* The **history** records which events occurred, including re-observation, dissent and corrections.
* A **release** is the specific transcript an audience may learn. Its form depends on the recipient’s prior view and permitted future failures.

### A conservation law for inquiry and continuation

This joins A1, A2, F22 and custody. Fix the interface of all finite guarded request words. Let P be the pre-inquiry behavioral state, T the full request and reply transcript of a deterministic finite policy, and P′ the final behavioral state. The policy has a fixed prior and no secret side inputs. Assume each used request has a left inverse on behavioral states. In this system a request repeated twice is that inverse, because three applications of the same request are identity even in the silent case.

**The pair (T,P′) has exactly the distinctions of P.** The forward direction follows by running the policy from P. For the reverse, read the requested actions backward and apply their left inverses to P′. In particular, on one transcript two different starting states can never have become one continuing state. [General proof](../obl-final-20261220/Conservation.lean) · [No axioms reported](../obl-final-20261220/Conservation.log)

Suppose the physical object is lost and a custodian who keeps the transcript must resume the behavior in software. With a fixed public transcript policy, the smallest extra private alphabet equals the largest number of initial profile classes appearing under any one transcript. Fewer labels must merge two different residual behaviors. Conversely number those states independently inside each transcript and decode the final state from that label and T. This upper bound presumes access to the private distinction before loss. A custodian restricted to the public transcript cannot conjure the missing index. An answer-only recipient with unrestricted use of the continuable object could subsequently extract an unauthorized distinction, so a future interface is itself a release.

**Concrete separation.** In task 85, starting forms 726 and 924 both answer one. In the order 12 their visible replies are both 10. Their successor forms are 885 and 636. Request 0 immediately separates them. Across the whole task there are eight behavioral classes, four per answer. In addition to the public answer bit, two private bits are necessary and sufficient for exact resumption within this menu if the actual device will be lost. This counts state distinctions with a known menu and decoder. Preserving the full archive, identity or hardware would cost something else.

**How the custodian actually acquires the two bits.** Give the custodian private access to the device after the public order 12. In the eight-row menu the fixed word 0,1,1,3,3,2,1,0 separates every remaining class when paired with the public answer. Exhaustion finds no shorter fixed word for that purpose from this checkpoint. This price concerns a fixed diagnostic word. Section 10 solves the adaptive acquisition problem for the specified shortest public words. The private contacts occur before loss. If they are publicly visible, the answer-only ceiling fails.

[Acquire85.obl](../obl-final-20261220/Acquire85.obl) maps the permitted diagnostic readings and the answer to two private label bits. [Resume85.obl](../obl-final-20261220/Resume85.obl) uses the answer, those two bits, the fixed menu decoder and a fresh request. It rebuilds the ten comparisons at the public checkpoint and calculates the new reply and successor. The checkpoint precedes private diagnostics. One can undo those diagnostics in reverse order if the physical state must also be returned. Static decoder size and private acquisition work are charged separately from the three stored bits. The host prepared the candidate tables and compiled the fixed decoder. It supplies no realized world index to the resumed computation.

For answer 1, private label 00 restores table 885 from origin 726. Contact 0 replies one. Label 01 restores 636 from origin 924. The same contact replies zero. The [30 finite checks](../obl-final-20261220/Handoff.lean) cover encoding, insufficiency of each truncated label and the full transition on all 32 combinations of a record and an adjacent request. This is a constructive miniature of the entire proposed system. It establishes continuation of the five-site comparison behavior under declared access. It does not recreate a person, an AI provider or a lost quantum state.

**Tradeoff when the inquiry can change.** Allow up to k private state labels per transcript. Stop the decision-tree recurrence exactly when the answer is constant **and** no more than k profiles remain. Otherwise keep querying, even if the answer is known. A first split into two subsets costs the sum of their leaf minima. Restoration and replay justify solving each child from its original states. The result is the minimum number of distinct public transcripts subject to the private storage limit. This changes the disclosure contract whenever the minimum exceeds two.

| Task | One label, no private bit | Two labels | Three labels | Four labels |
|---|---:|---:|---:|---:|
| 30 | 8 | 4 | 4 | 2 |
| 49 | 4 | 3 | 2 | 2 |
| 63 | 8 | 5 | 4 | 4 |
| 85 | 8 | 4 | 4 | 2 |

Eight classes and two private labels suggest four public transcripts might suffice. **Task 63 needs five.** Even a numerically adequate encoding can be impossible with the available actions. This is the difference between a static partition and a partition that a lawful inquiry can actually produce.

Refinement of all 1,024 five-site comparison tables stabilizes at 788 behavioral classes. Every one of the 25 impossible tasks contains equal-profile worlds with opposite answers. In the 26 strict successes, 25 menus have four profiles per answer and task 49 has three versus one. Hence **all 26 require two fixed private bits beyond the answer for complete behavioral resumption** under the specified loss model. With only two private labels, none can retain that strict public contract. Both searches agreed across every solvable menu and all four capacities. [Class witnesses](../obl-final-20261220/custody.json) · [Optimal trees](../obl-final-20261220/frontier.json) · [Column check](../obl-final-20261220/frontier_check.py)

More generally, under this reversible law, a finite prior admits private adaptive recovery exactly when the answer is constant on the initial behavioral classes. Necessity is behavioral equality. For sufficiency pick a distinguishing word for each pair of classes with different answers, run it, undo it and continue. The combined replies determine the answer. That proof explains the private endpoint and why exposing every intermediate reply can change it.


### The same equation governs sharing, acquisition and privacy

Write S for the encoder’s actual observations, W for the retained state and L for the complete visible release to a reader with prior R and authorized answer Q. Under deterministic exact disclosure require

~~~text
S → W       W → L       (R,L) → Q       (R,Q) → L .
~~~

The first two arrows require supply. The third requires recovery. The fourth prevents the reader distinguishing any cases beyond its own view and answer. Include route, refusals, timing, evidence, metadata and other visible fields in L when present. A deterministic proof certificate can itself violate the ceiling. A coalition requires its own joint test. For a sequence, verify each visible prefix against what is authorized by that deadline. A later disclosure cannot repair an earlier violation.

For a fixed encoder and multiple readers sharing one output, glue rows equal at the encoder. Also glue each pair equal in both prior and answer for any reader. Take transitive closure. Each equal-prior different-answer pair is a conflict. A conflict inside one glued class rules out a common message of any size. Otherwise naming the class works. With finitely many labels, color the conflict graph of classes. Necessity follows along equality chains and sufficiency by assigning the color. [General theorem and verified proof](../obl-reconciliation-20261220/Release.md)

In [study 59](../obl-reconciliation-20261220/proof/stores/Store59.obl), the rows are A alone, B alone and both. Pooled availability is 111. The two rights are 101 and 011. The first forces the first and last rows together, the second forces the second and last together. Now no conflict can be separated. A trusted internal state with three labels and separate outputs solves it. Among the 62 banks, 24 lack even enough pooled input to supply the required tuple, 27 need separate audiences and 16 suffer both. Storage cannot create an unavailable measurement.

### A new exact tolerance curve

The [concurrent loss study](../Grand150/Return.md) computed the empty-prior endpoint. The preceding study rederived it, checked the programs, and solved the intermediate problem. A recipient can lose any k of its original columns and knows which remain. The same release must work without learning what was lost. This is erasure, with locations known. An incorrect value, a changed right or a lost credential is a different case.

**Erase k columns and two rows can become identical to that reader precisely when their prior vectors differ in at most k positions.** Erase those positions for sufficiency. At least one mismatch remains otherwise. On exactly those pairs require equality of release values if and only if the answers agree. Apply the same glue-and-conflict theorem to all such pairs simultaneously. For a proposed store W force equal-storage rows together in every output. A partial assignment causing a conflict can never be rescued by further merging.

| Receiver guarantee across 62 independent banks | Minimum jointly packed private bits | Minimum total reader groups | Old releases meeting both tests, out of 175 |
|---|---:|---:|---:|
| All original columns retained | 87 | 91 | 175 |
| Any one column lost | **100** | **108** | 124 |
| Any two columns lost | **102** | **108** | 121 |
| Entire original prior lost | **102** | **108** | 120 |

The two minima in each row are separate optimization questions. In the one-loss case a construction attaining both uses the answer partitions wherever the one-loss and full-loss store sizes agree, and the exceptional study has one reader. For fixed prior, see the [earlier joint calculation](../obl-reconciliation-20261220/Release.md). The 84-bit number from a different contract permits excess disclosure. The archive itself has no such size estimate.

**Why one to two losses is the entire remaining change.** Nineteen banks grow after a single loss. For every bank except [study 7](../obl-final-20261220/Erasure.obl) the resulting minimum already equals its empty-prior minimum. Study 7 has six prior columns with exactly one 1 per row. Losing one leaves a recoverable position, so two private states suffice. Losing two can make *any given pair* coincide, since their positions differ in at most two places. The same release has to serve every loss pattern. It must therefore distinguish all five attained answer classes and expose nothing extra. The alphabet ratio is 5/2. This proves saturation after two for the optimum. The [pairwise audit](../obl-final-20261220/radius.json) shows a different threshold for already issued labels. Study 62, demand 1 numbered from zero, still recovers with two erasures and first fails at three.

When all prior knowledge may disappear, L → Q and Q → L are necessary and sufficient. A common output is possible precisely for readers with the same answer partition. A complete private state numbers the distinct answer tuples. Equal-state rows with differing tuples would fail some future request. Across independent preparations all combinations of the local release tuples occur. Even if the central encoder sees every bank, each local output must be constant when its local prior and answer are fixed. Thus a central store must distinguish the product of the local tuple counts, and mixed-radix numbering attains it. The one-loss product is 1,205,996,615,352,181,102,113,246,412,800. Complete loss gives 3,014,991,538,380,452,755,283,116,032,000. Round upward once after multiplying.

Of the old outputs tested at complete loss, nine fail recovery only, two exceed the ceiling only and 44 fail both. In [study 40](../Grand150/return/40.obl) the old shared 0122 still lets each reader recover its answer. It reveals too much to each. Reader-specific 0011 and 0111 meet the strict contract. At one lost column the corresponding failure counts are 12, six and 33. [Solver and witnesses](../obl-final-20261220/loss.py) · [All banks](../obl-final-20261220/loss.json) · [Compiled replacements](../obl-final-20261220/CompiledCheck.lean) · [Detailed old-output checks](../obl-final-20261220/ReturnCheck.lean)

## 10  A new bound · Buying the right to resume

The prior handoff proved that two private bits plus the answer suffice for task 85 and supplied a fixed eight-request acquisition. A storage bound leaves a second question unanswered. **Can the custodian obtain the bits by the deadline, using only permitted requests?** This matters before the public order is chosen. The following calculation is new to this edition.

### Contract and result

Use the existing eight worlds, the original question B(0,3) and exactly two public requests. The complete public transcript may distinguish only the answer. The private operator may know the answer, may use all four guarded adjacent requests before loss, and must be able to continue the behavior at the **public checkpoint**, after loss, in software. The realized index is hidden. Count requests including silent ones. Charge no physical undo. Assume the private observations and any hidden route stay within the authorized boundary. The original packet explicitly fixes 12. A change of order requires a revised contract and decoder.

| Public order | Guaranteed ready | Public decoding | Minimum private depth if 0 | Minimum if 1 | Worst total |
|---|---|---|---:|---:|---:|
| 12 | left | complement final reply | 4 | 8 | 10 |
| 21 | right | final reply | 7 | 7 | 9 |

Both preserve four possible futures per answer. Both therefore require four extra labels in the worst case. With two public and seven private requests, 21 works for a right or unconstrained checkpoint. A left guarantee is impossible at that budget. With eight private requests both orders work if either checkpoint is acceptable. With six neither works. Asking for both contacts changes the minimum public length to three as shown in Section 8. A larger public budget, a demand for the physical device to be rewound, a schedule fixed before the answer, or lost access before diagnostics is a different problem.

### Checkable schedules

Each digit denotes the left site of an adjacent request, using sites 0 through 4. Read each word left to right. These schedules depend only on the public order and answer. Even if the schedule is visible, the word and its length disclose no extra distinction within an answer. The replies, private evidence and access to the continuing object must still be protected.

| Order | Answer | Private word | Decoder input |
|---|---:|---|---|
| 12 | 0 | `0123` | order, answer, four replies |
| 12 | 1 | `01133210` | order, answer, eight replies |
| 21 | 0 | `2210132` | order, answer, seven replies |
| 21 | 1 | `3210321` | order, answer, seven replies |

The answer and private replies select a row *within the fixed menu*. Number rows within each answer in menu order from zero, least significant bit first. Store the answer and that two-bit label with access to the immutable decoder and checkpoint contract. Never use the origin index at runtime. For 726 the answer is 1 and the label is 00 in both orders. The checkpoint is 885 after 12 and 404 after 21. Omit the order from the contract and even the correct three bits can resume the wrong machine. This is a direct reason to bind a record to its interpretation.

### Proof of the finite optimum

Write a table as ten bits indexed by lexicographically ordered pairs (0,1), (0,2), …, (3,4), with the first bit least significant. On a positive comparison replace the two frame entries (x,y) by (x+y,x). A silent request keeps them fixed. The ordered public sequence and reply determine a common frame for each branch.

For the set H of possible current behavioral classes on that branch, let Win(H,d) mean that the class can be identified with at most d further requests. Start true for at most one class and false for a larger set at zero depth. At positive depth try each allowed request j. For each attainable reply b form the successor set by retaining only states giving b and advancing those states. Require every such child to win at depth d−1. A constant-reply child can advance the frame, so keep it. Histories with the same replies have the same applied request word. Each step is invertible on profiles, which allows the identified state to be transported back to the checkpoint. Without this property the solver must carry original checkpoint labels along every branch.

Any lawful depth-d tree supplies the first request and its winning children. Conversely join those children under the chosen request. This proves the recurrence by induction. Failure at d−1 excludes even adaptive policies of that depth. Successful schedules in the table attain d using only the answer to choose the word. Thus the bounds are exact for this contract. The two-bit count alone gives a weak lower bound of two requests.

The [first search](../obl-implementation-edition/custody.py) refines all 1,024 comparison tables into 788 behavioral classes and searches reply trees. The [second](../obl-implementation-edition/frames.py) stores the original preparations and symbolic frames, checks equality by following pairs of tables under all four actions, and checks the obtained depth and the preceding depth independently. It uses the first solver’s proposed bounds as challenges. Both use the same public menus and action convention. The second checks the fixed schedules against the preparations and computes 64 next transitions. These are finite Python checks. The prior 30 Lean claims concern the earlier 12 packet only. This menu-label variant has no source-bound Lean proof. The raw-reply variant below receives separate checks.

Across the 26 strictly answerable menus the study checks all 73 previously enumerated shortest strict words and 146 answer branches. The distribution of worst additional private requests is 12 words at depth 3, 25 at 4, 22 at 5, six at 6, one at 7, one at 8 and six at 9. **Only task 85 changes the worst depth among alternative shortest words in this set.** Task 49 has four behavioral classes across eight preparations. Its answer-one branch needs zero private requests. Demanding the preparation index there would overstate the obligation.

[All strategies](../obl-implementation-edition/custody.json) · [Two orders and 64 successors](../obl-implementation-edition/successors.json) · [Independent checks](../obl-implementation-edition/frames.log)

### A smaller interface for 21, implemented and tested

There is a further simplification. Change the answer-one diagnostic from 3210321 to **3233210**. Leave the answer-zero word at **2210132**. Store the **fifth and seventh replies** in that order. The other five replies can be discarded when no audit or other future requires them. They need never enter the successor’s decoder. The seven requests still have to run. This is an alternate encoding with its own edition, called TwoTap in the example.

| Original table | Answer | Seven replies | Stored private bits | Checkpoint |
|---|---:|---|---|---:|
| 726 | 1 | `0111111` | `11` | 404 |
| 1018 | 0 | `1111010` | `00` | 750 |
| 760 | 0 | `1110111` | `11` | 488 |
| 924 | 1 | `1111010` | `00` | 665 |
| 946 | 0 | `1111011` | `01` | 678 |
| 1016 | 0 | `1110110` | `10` | 744 |
| 916 | 1 | `1111011` | `01` | 657 |
| 734 | 1 | `0111110` | `10` | 412 |

The three retained bits run through all eight codes exactly once. The two private bits are minimal because each answer still has four different futures. The two positions are also special. Searching every seven-request word over four edges, the viable pairs of **one-based** reply positions are (4,7), (5,7), (6,7) when the answer is zero, and (1,7), (5,7) when it is one. The intersection is exactly (5,7). This uniqueness concerns taking two unmodified replies at common positions in fixed schedules chosen by answer. It makes no assertion about arbitrary Boolean recoding. The [search log](../obl-implementation-edition/twotap.log) numbers positions from zero.

**Versioning trap.** Under the menu-order convention 726 stores answer 1 and label 00. In the new schedule it stores 1 and 11. Feeding the old bits to the new decoder silently returns 665, the checkpoint for 924. Every three-bit pattern is valid. There is no spare invalid code to catch that error. Pin the schedule, decoder, bit order and target checkpoint in the authenticated envelope, and reject a mismatched envelope before decoding.

**Worked implementation.** [TwoTap.obl](../obl-implementation-edition/TwoTap.obl) takes a supplied unit, answer, fifth and seventh bits, and two bits of a fresh request (low first). It uses equality indicators to decode all ten comparisons. For each possible request it computes the guard and the actual transformed comparisons by XOR and product, then selects the requested result. It checks ten pre-state bits, ten successor bits and one reply across 32 rows. The expected columns occur only in the assertion suffix. Coverage of the checkpoint by three bits succeeds. Each two-bit truncation fails. The [pinned Rust run](../obl-implementation-edition/TwoTap.receipt.json) satisfied all 25 commands. The program declares 88 products under the named-node convention. This count excludes compilation, measurement, storage and checking. No gate-minimality claim is made.

The [separate reader](../obl-implementation-edition/check_taps.py) recomputes 241 named values, tests dependency restrictions on all 21 outputs, checks all 672 output cells and regroups the four coverage questions. [Lean](../obl-implementation-edition/TwoTap.lean) checks 86 distinct concrete local transitions using an explicit guarded update and 193 closed bit-plane operations. The source reader connects these checks, the eight preparations and the Rust result. Its parsing, assembly of the traces and finite search are still trusted Python work. The Lean checks do not prove the compiler, the minimax lower bound, or a live capture of any device. This is executable finite evidence for a proposal. [Schedule rows](../obl-implementation-edition/taps.json) · [Proof log](../obl-implementation-edition/proofs.log)

### Transfer across a clean process

A [new profile](../obl-implementation-edition/Handoff.json) binds the order, schedule, bit positions, access assumptions, decoder image and input conventions. A fresh Python interpreter running only the [successor](../obl-implementation-edition/resume.py) received the fixed edition identifier and records, without the world list, private histories or source evaluator as inputs. It returned the right checkpoint, reply and successor in all 32 cases. The guarded update separately matched the transition table at all 1,024 possible states and four requests per state. The host test pre-provisions the expected identifier and simulates permission. It is a software handoff test, without a real trust service or isolated hardware boundary.

The [fault tests](../obl-implementation-edition/handoff.log) reject eight different contract mutations under the old pin, absent permission, four malformed requests and five malformed records. If a caller falsely labels the menu-order records as raw replies, **five of eight** rows silently restore the wrong checkpoint. All **24 of 24** single-bit flips of the unprotected three-bit data also select a valid but wrong checkpoint. Bind the actual data and the edition together. A profile check alone does not protect the stored bits. Exact storage minima measure semantic distinctions under reliable storage. Redundancy, integrity evidence, recovery copies and rights cost extra.

### One rule for a multistage service

Use the private winning set as the terminal test of the public search. A public leaf is acceptable only if it has a correct decoder, meets its public postcondition, satisfies the audience ceiling through that prefix and admits a private plan into the promised storage and restoration budget. Admit a public move only when every attainable reply can reach such a leaf. Necessity follows by restricting any joint policy to each public leaf. Sufficiency follows by attaching its private policy at each leaf where the custodian knows the authorized branch. If several leaves look identical to that custodian they must share a feasible policy using its view. Extra public metadata can couple the private subproblems too. Carry the joint constraints instead of solving them independently.

This reduction explains how to implement continuation without an invented utility score. Work backward from the next use. The private bit limit, the acquisition limit and the public disclosure ceiling enter the same acceptance test at different stages.

## 11  Deterministic execution and the interface to freeze

### What “100% deterministic” can mean

For a canonical byte result, bind the source closure, dialect, numeric semantics, normalization, ordered world rows, capabilities, private head, relevant pre-state, law, menu, choice and tie profile, resource bounds, external events and their causal order, output schema and checker versions. Use exact bits, sized integers with checked range, rational or specified exact algebraic values. Fix witness order, encoding, failure precedence and exhaustion behavior. Keep host timestamps, allocator order, local paths and thread completion out of semantic results. Record a model answer, hardware sample or new external observation as an input event. If external bytes can change, the complete input changed.

Determinism of each bound step yields replay by induction. For unordered concurrent steps either prove a diamond preserving results, resources and observations, supply an admitted causal order, or produce an explicit conflict. Sorting identifiers to serialize evidence cannot itself choose an encounter. Predicting a new physical sample, reproducing a lost provider mind and delivering a network effect exactly once are distinct claims.

**Release gates remain real.** Use a wider count or explicit refusal for 2⁶⁴ at rank 64. Separate the zero-commutator test from a common endpoint. Preserve actual width and budget in negative `encode` proofs. Audit partial-action refusal semantics across forks. Require executable lowering where a circuit is claimed, since a QASM annotation does not enact a transition. Compare canonical successes, counterexamples, refusals and resource failures across independent hosts. These gaps rule out certifying the whole historical implementation as universally deterministic today.

**Concurrency.** Preserve precedence by actual dependencies, ports and resource conflicts. Two writes can commute on values yet differ in disclosures, costs or future grants. Admit an unordered batch only with a diamond for the full required E, including permissions after either order, outputs and successor revisions modulo an explicitly allowed trace equivalence. Otherwise require an ordered input or report a conflict. Preserve the original linearization when order itself is required. A topological sort can render a partial order deterministically. It does not prove a physical order. See the [concurrent-contact study](../../../ArkenOS/obelisk-v7-ship/palomar/.work/concurrent-contact/README.md) and [first-occurrence controls](../whole-3e80-obl/Proof.md#L78).

### The exact promise to publish only after conformance

```text
Input  = (language edition, elaborated program, dependency closure,
          formulation + E, ordered preparation, owner state, admitted requests,
          access snapshot, law, selector, external outcomes, resource limits)
Output = (typed result or failure, decisions, required port trace,
          next expression commitments, witnesses, logical cost)
For every admitted input there is exactly one canonical Output.
Every conforming implementation emits those same semantic bytes.
```

Prove existence for bounded well-formed inputs, functionality of a relation that actually represents the choices, and correspondence from the executable. Determinism of a chosen evaluator by reflexivity alone does not settle the relation. For an unbounded run require uniqueness of each finite prefix and distinguish termination from uniqueness. If the machine dies before producing an answer, classify an infrastructure failure. A racing wall-clock timeout cannot become a mathematical counterexample.

**Canonicalization proposal.** UTF-8, LF for canonical source display, exact raw bytes retained separately. Use a versioned typed encoding with fixed tags, length-prefixed fields, ordered arrays, unique map keys sorted by encoded bytes, explicit signed integers of unbounded mathematical range and reduced rationals with positive denominator. Reject duplicate keys, malformed text, unknown mandatory fields, floating NaNs and implicit truncation. Use ASCII identifiers in the first portable dialect. Preserve original human symbols at source spans. Fix bit order, signed phase convention, input enumeration, empty-set behavior, truth-table completion and formula traversal. Raw provenance, run ID, local paths, timing, diagnostic stdout and hardware identifiers belong in the execution envelope. Include them in semantics only when explicitly observable. Hash versioned canonical payloads by object type. Retain bytes for independent comparison.

**Witness ordering matters.** For R=[0,1,1,0] and q=[0,0,1,1], both (0,3) and (1,2) are collisions. The Fundamental nested loop prefers (0,3). v8's first conflict as rows arrive is (1,2). Both refute recovery. Adopt lexicographic (i,j) with i<j for portable receipts. A streaming implementation must retain the best pair across all fibres. Order decoders and quotient names by first occupied case. For force return the first case of each attained bit. For derivation freeze the variable order, branch order, missing-pattern completion and constant-folding rules independently of minimum-cost search. [Source comparison and arithmetic failures](../obl-blueprint-20261220/implementation/Source-Audit.md)

**Inputs from the world.** A model completion, human decision, device result or external timing measurement is an input occurrence. Store exactly the authorized response, its interface and evidence of origin. Private state remains under its owner. Replaying the same admitted response can reproduce the semantics. Calling the model again is a fresh acquisition. A seed is sufficient only when the generator, arithmetic, stream partition and consumption order are specified. A changing private agent cannot promise independent regeneration from public evidence alone. Expose a public verification claim with its narrower scope.

**Proof of conformance still owed.** Compare an independent Lean reference and Rust on the same manifest, across at least two environments. Include parser round trips, byte fixtures, invalid inputs, ties and permutations, partial actions, shared-port races, repeated requests, 64-bit boundaries, very large coordinates, unsupported targets, resource exhaustion and changed theorem parameters. Record the first divergent trace position. The current Rust in-process comparison checks values and derived hyperedges. This is materially narrower than the [mission](../../../ArkenOS/qntm-oblsk/obelisk/project/MISSION.md).

### Proposed normative interface for the first build

Reserve a versioned boundary between evidence, pure evaluation and effects. The following is an interface specification. The field names describe records outside the parser. They are proposals for implementation review.

~~~text
Source   = rawBytesId, sourceRevision, spans, issuer, allowedUses
Compile  = source, dialectId, dependencyIds[], formulationId, features[]
Plan     = typedNodes[], orderedSlots[], questions[], sourceMap, costBasis
Admit    = planId, expectedHeads[], duty, ports[], grants[], approvedBudget
Observe  = requestId, predecessor, actor, audience, exactReplyOrFailure
Result   = questionId, polarity, classification, witness, cost, proofBindings[]
Commit   = intentId, parents[], observations[], results[], grantsAtUse[],
           headTransitions[], pendingEffects[], exposures[], obligations[]
Resume   = cut, policyId, principal, purpose, authorizedState, decoderIds[],
           pending[], knownGaps[], continuationTests[]
~~~

Every list is ordered or has a declared canonical sorting rule. The parser supplies occurrence IDs before optimization. The semantic identity binds the declared profile, typed input and required equality. The event identity binds a distinct occurrence and causal parents. A message ID identifies an attempt within an issuer namespace. A retry is a delivery of that intent. An independent repetition receives a new occurrence even if the source bytes match.

| State | Required operation | Halt or return |
|---|---|---|
| Received | Check bounded envelope, supported edition and authority to inspect. | Deny without exposing protected existence if the caller lacks access. |
| Parsed | Resolve names, roles, imports, row order and types. | First diagnostic by stage, source range, code and operand position. |
| Prepared | Validate assumptions, actual jointly available readings and resource ceilings. | Missing input, invalid preparation or exhausted budget. |
| Judged | Calculate exact quotient, fibre or policy and witness. | Semantic answer, negative witness, open search or closed obstruction. |
| Admitted | Validate policy for this audience and a grant for each effect. Recheck parents. | Stale head, denied, conflicting intent or unresolved alternative. |
| Pending | Persist intent before sending. Bind one authorized external reply or uncertainty. | Await, reconcile or fail according to the declared protocol. |
| Committed | Atomically install successor heads, receipts, obligations and authorized outbox. | Return previously committed semantic result on a valid retry, subject to fresh access checks. |

**Exact local convention to test.** Use an edition tag and explicit field count. Encode lengths and indices as unsigned 64-bit big-endian values with a preallocation bound. Integers use a sign byte followed by the length and big-endian minimal magnitude, zero has positive sign and length zero. Reject negative zero and leading zeros. Rationals have a positive denominator and are reduced. Bit planes put row zero in the low bit of byte zero and pad high unused bits with zeros. Distinguish an absent optional field from an empty vector. Store raw text bytes separately, with no implicit normalization of identifiers. Preserve list order including duplicates. Use sorted keys for genuine maps only. Freeze a tag registry, limits and golden bytes before calling two implementations interoperable. A hash is a locator under the chosen digest policy. Retain the bytes and version.

**Totality of a bounded evaluator.** On an admitted finite DAG, topological evaluation is defined by the supplied leaves. Each node's value is a function of its typed predecessors, so induction proves uniqueness. Exact finite loops have declared traversal order. Bounded search decreases a depth, work or state budget on each expansion and emits a canonical answer or exhaustion. A local commit on a specified snapshot has one outcome if the conflict rule and input event order are fixed. Induction over committed events yields unique prefixes. The premise does real work. An arrival race, external choice, undefined iteration order, arithmetic overflow or changing permissions can supply different inputs. Host starvation and process failure belong in the operational envelope unless the service models them as observable outcomes.

**Operational defects that must be impossible by construction.** A refutation with an empty fibre never supplies a live sender bit. Unknown is distinct from false. A choice computed from the actual hidden row is rejected even if it wins on each row separately. A canonical tie order never resolves an unapproved substantive conflict. A timeout yields unfinished search. A digest match cannot override expiry. A stale reply may be recorded as received without applying it to the new head.

## 12  The research graph from first occurrence to renewed custody

The unit of live identity is the private continuing expression. Its birth is an authorized occurrence with an owner and a lineage. A call may start it. A later call may service it. Neither provider ID nor identical source is sufficient evidence of continuity. A subexpression remains a term unless separately given a continuing head, capabilities and responsibility for future events. Make the session’s private logical context continuous through its revisions. A bounded provider window is one view into that context. Summarization can support a narrower future only after its sufficiency has been justified.

[Task85.json](../obl-final-20261220/Task85.json) is a machine-readable private example. It binds the actual question, ordered preparation menu, available inputs by role, public and private words, target, costs, continuation equality, artifacts, native receipts, proof ordinals, assumptions and ledger IDs. Its [binding test](../obl-final-20261220/package85.py) checks every mapped declaration and rejects a changed audience, reversed move order, reversed judgment order, missing source version and changed edition. This tests one pinned record. It grants no rights.

Start capture **before** formalization. A mistaken formulation can be the only surviving evidence of what the next proof repaired. Keep the original inquiry, actor commitment, expression, realization, attempt, encounter, claim, evidence and decision vocabulary of [What an inquiry must remember](https://chatgpt.com/space/page_0f14a19a233c81918e4518380d73eee2). The following schema turns those distinctions into a proposed local implementation. These are storage and reasoning roles, not new reserved words.

### Identity rules

| Identity | Bind it to | Never merge it merely because |
|---|---|---|
| Content | Exact immutable bytes, hash algorithm, digest and length | A normalized rendering agrees |
| Occurrence | Provider, native thread or object, segment, native revision or position, parent cut, actor and byte span | The body has already appeared in another branch |
| Owner | Durable opaque expression identity with its own authority and private lineage | Another owner has the same profile or state |
| Revision | Immutable body, schema, ordered parent revisions, dependency versions and scope | The display title or file path stayed constant |
| Denotation | Carrier, formulation, alignment and result under the required equality | Syntax, embeddings or outcome on one example agree |
| Enactment | Request identity, pre-state, contact, decision and post-state | A repeated reading produces no new information |
| Claim | Exact typed proposition, binders, domains, assumptions, equality and quantifier order | Theorem names, abstracts or generated labels match |
| Evidence | Attempt or check, exact subject revision, witness, environment and verdict | The same claim was checked on another edition |

A source occurrence may give rise to competing formulations. A single formulation may have many realizations, proofs or refutations. A proof may establish several explicitly identified consequences. A version can have multiple parents. Keep the recorded time, native order, causal predecessors and local journal position separately. A later discovery of an older manuscript changes what the Observatory knows today without rewriting what a researcher could have known yesterday.

### Relations are themselves accountable objects

Represent a relationship as a typed application with **ordered, named participant slots**. Give it an ID so that a later challenge can target the mapping itself. Preserve repeated operands and distinguish one n-way incidence from several binary links. Use ordinary edges as a projection for navigation. The relation record carries its issuer, source, formulation, scope of validity, evidence, positive or opposing polarity and review state.

| Relationship family | Direction and admissible inference |
|---|---|
| Origin | `occursIn`, `copiedFrom`, `forkedAt`, `revises`, `supersedes` connect editions and exact spans. A copy supplies another occurrence, never independent corroboration. |
| Meaning | `formalizes`, `defines`, `realizes`, `interprets`, `restricts` connect terms to typed domains. Require a mapping and loss statement. A reading can be contested. |
| Derivation | `assumes`, `usesDefinition`, `applies`, `discharges`, `concludes` point to exact premises and conclusions in a rule instance. Label dependencies extracted from checked proof terms separately from spelling matches. |
| Interaction | `attachedAt`, `offers`, `receives`, `refuses`, `consumes`, `produces` include all parties, pre/post heads and permitted disclosures. A possible contact is not an event. |
| Equivalence | `sameUnder(E)` requires a scoped witness. `simulates` is directional. `separates` names an input, differing observation and budget. `analogousTo` only proposes investigation. |
| Verification | `generatedFrom`, `ranOn`, `checks`, `supports`, `refutes`, `blocks`, `dependsOn` carry subject digests and scope. Refuting a universal claim needs a valid instance. Refuting one proof need not refute its conclusion. |
| Authority | `proposes`, `adopts`, `withdraws`, `authorizes`, `revokes`, `publishes` name an actor, object revision, use, audience and effective interval. Review never grants publication authority. |

**Ground the relationship without infinite regress.** Keep a finite, pinned basis of typed relation schemas and the programs checking them. Each ordinary object has a direct Record case. Each stored relation has an indexed Link case and evidence pointer. Those case assignments are fields of the versioned representation. They do not recursively create new evidence of their own validity. A challenge to an assignment is another ordinary event. State the trusted base for the terminal checks. The existing [Record](../house-29203/network/formal/contract/Record.obl) and [Link](../house-29203/network/formal/contract/Link.obl) definitions suffice for this layer.

### What makes two pieces of research semantically connected

A proposed bridge between formulations must state its case mapping, retained readings, target translation, admissible action mapping, equality and resource effect. Show each translated input is admissible. Check that observations commute with translation. For reusable bridges, check permissions, replies and related successors on every admitted request. Record any hidden preparation or extra state. A reverse direction or full abstraction needs another argument. A projection can preserve outputs while destroying the ability to continue.

For example let f send source states to target states, g translate requests and d decode replies. Require view₁(x)=d(view₂(f(x))). For every authorized source request a, check the corresponding permission and decoded response, then f(step₁(x,a))=step₂(f(x),g(a)) on success. Include refusal effects where applicable. If the target has additional actions, say whether they are hidden or supply a reverse correspondence. Compose validated maps only when the intermediate assumptions, domains and access policies match. Add costs using the declared model. A finite table check supports the finite restriction that it covers.

**Which arrows can carry proof?** A textual mention generates a candidate. An exact declaration reference establishes identity. A checked application discharges a typed obligation. A theorem transfers across a bridge only for the property the bridge preserves. For an existential witness, transport the witness. For a claim about every target case, supply preimages or a separate coverage proof. Numeric coincidences and graph proximity carry no theorem.

### How to update dependent claims without erasing good work

At a fixed edition, choose the exact statement revision, admissible axioms, evidence policy and visibility. Compute positive support by a least fixed point on the finite proof graph. Seed it with the permitted axioms as assumptions and the verified closed leaves. Add the conclusion of a checked rule only when **all** required premise slots have support and all side conditions hold. **Any** complete derivation can supply positive support. Keep a separate derivation set for the negated statement. The resulting pair of support bits distinguishes neither side, positive only, negative only and both. The last triggers review of conflicting assumptions or translations. It does not authorize arbitrary conclusions. These are evidence statuses, separate from the force statuses of a Boolean fibre.

A reference cycle alone earns no support under this rule. A genuine induction or coinduction needs its own checked principle and side conditions. On withdrawal, find affected conclusions through dependency slots, clear their derived support for the new cut, then recompute that region with the surviving boundary premises. Blindly decrementing a count can leave a circular pair supporting itself. A revoked grant can block a new act even if an older theorem still has a valid derivation. Maintain authority as an independent decision.

For a concrete revision, let P be the statement that the two input columns determine AND. Let Q say a program in the permitted bank realizes AND, and R that this can be done for at most one product. The occupied-fibre proof supports P independently of the nonlinear permission. Under the unital paid bank, the term `change(a,b)` supports Q and R. A new affine-only formulation keeps the same input-target table and the proof of P. It requires new Q and R statements. The four-corner parity obstruction refutes both. Store the original statement, restriction map and new obstruction together. This is why a single red or green indicator on “AND” would be wrong.

### Where an occurrence begins in each source

| Adapter | Durable locator and next event |
|---|---|
| Codex or another segmented transcript | Preserve native session ID, physical segment, raw revision, physical line and logical ordinal. Attach a fork to the exclusive parent cut. Distinguish an actual utterance from a copied quote, compaction or injected context. |
| Hermes, Antigravity or other database-backed threads | Bind the provider, profile, conversation, native message or step identity, position and content revision. Keep backup copies as distinct source occurrences with a possible shared origin. Preserve edited and retried replies. |
| ArkenOS specification and Git worktrees | Bind repository, path, commit and exact worktree bytes, including untracked files. Record author decisions separately from proposed text. Moving an item from spec to lab is an authority event. |
| Downloads, Pages, papers and manual work | Record container and member or document and block revision, page or text range, extraction method and original bytes when permitted. Preserve figure regions and uncertain transcription separately. A title match proposes a link. |
| Compiler and proof tools | Capture one occurrence for the request and one for the result, including failure. Record the elaborated command, term dependencies, emitted declaration and checker verdict as soon as each becomes available. |

Apply each adapter to both historical and newly committed data. A backfill produces the same type of occurrence with a later capture time and often weaker knowledge of execution. Recording an event now cannot restore evidence of an unlogged historical action.


### Local architecture and transaction boundary

Adopt an immutable byte store, a local SQLite journal and transactional heads, with rebuildable search, graphs and documents. Keep the original archive and the current Observatory authoritative for their covered editions until migration has passed restore tests. The independent checker must work with the native engine disconnected. The native implementation should be able to challenge the host's projections through the same permitted inputs. [Software boundaries](https://chatgpt.com/space/page_cd7cec2328288191b12bcf66ebef6177) · [Checker contract](https://chatgpt.com/space/page_49b4a246f10c81919cfcbc9a46afea32)

```text
source adapters → durable inbox → immutable blobs + occurrence journal
                                  ↓
                         formulation revision
                     ↙             ↓              ↘
           typed derivation   live expression    claim + rivals
                     ↘             ↓              ↙
                   run, proof, intervention, decision
                                  ↓
             accepted consequence + affected branches
                                  ↓
            permitted receiver → next expression revision
```

1. **Intake.** Register provider, allowed roots, consent, exclusions, cursor semantics, exporter and gaps. Read a stable revision or a complete append-only prefix. Stage and verify bytes first. Commit source position, digests, lineage and cursor in one transaction. Do not advance past an unread gap. Preserve malformed and interrupted material with status.
2. **Historical import.** Track compressed and raw segments, forks with exclusive parent ordinal, quoted prior conversations, compactions, attachments, uncommitted edits, notebook cells, pasted proofs and code-generated files. Preserve both container and member locators. Store byte offsets plus a declared text index for human spans. Backfill missing parents by exact reference. Do not invent a causal link from timestamps.
3. **Formulation.** Record the originator's words, proposed interpretation, assumptions, positive example, strongest rival and separating test. Mark an interpretation as proposed until adopted. Keep a loss register for opaque prose, untranslatable operations, missing providers and scope changes.
4. **Work.** At the moment of computation capture input revision, actual accessible data, commands or term graph, environment, budget, failed attempts, output and diagnostics. At proof elaboration capture statement identity, imports, exact declaration dependencies, axioms, generated source and check result. A later extraction has its own date and confidence.
5. **Commit.** Compare expected parent heads and grant at use. Stage outputs, then atomically append decisions, relation slots, successor heads and any proposed continuation. Same idempotency key with different payload is a conflict. Retain duplicate delivery history. Keep interrupted preparations unreachable until reconciled. A remote side effect needs its own acknowledged delivery record and idempotent recipient.
6. **Challenge.** Append a superseding definition or a refutation. Walk reverse hard dependencies to identify potentially affected descendants. A proof remains historical evidence under its original premises. Mark the new edition pending until rechecked. Preserve a claim's support if another complete independent proof remains. Informational references get a review flag, not automatic invalidation.
7. **Reconstruct.** Select inquiry, edition, journal position, actor and purpose. Rebuild the source timeline, dependency view, proof obligations, prior exposure, costs, dissent and authorized outgoing capabilities. Apply visibility before traversal, counts or search. Never expose a private context through downstream summaries or graph adjacency.
8. **Preserve.** Seal manifests with raw and normalized digests, schema and toolchain versions, source availability, licenses and restore instructions. Maintain independent copies under approved custody. Periodically test restoration by explicit operation, including a missing segment and altered dependency. Append migration mappings and compare both old and new decoded behavior before switching heads. Preserve tombstones and permitted lineage if private material must be removed. A digest alone cannot restore lost bytes.

For distributed histories, retain each source's order and explicit causal links. Use a local append position for consistent reads. Concurrent edits form divergent children until an authorized merge specifies an interpretation. Implementation order is not the physical time of the theory. Continuous capture should be triggered by source commits, explicit imports or handoffs. A dormant expression need not be polled.

### How the research system uses one record

The **Observatory** reconstructs a question and its alternatives at a chosen cut. The **treatise** projects accepted statements, dependencies, proofs and explicit limitations. The **laboratory** issues a scoped packet to an independent owner. The **workshop** lets a person revise, challenge and reuse a result. The **research population** preserves competing lineages, refusals, resource costs and post-contact autonomy. Review and publication apply to named editions. All views point back to the same occurrences.

The [original handoff example](../house-29203/Grand-Plan.md#L15) illustrates why the receiver matters. Two procedures agree on a blank preparation. On the receiver's A0100 input, a final A1100 test returns ∅ versus {6,14}. Any such nonempty bit separates the procedures. Compare three controls independently by exchanging only the cached result, removing the receiver's own input, and making the translation constant. Commit the precise point at which the difference vanishes. A closed replay, a new input, a new probe and a genuinely new consequence deserve different credit.

A small grounding result makes the limit precise. Suppose each node has two possible local histories represented by a hidden bit. Each link reveals only endpoint XOR. Consistent cycle parities let one recover every relative assignment by path XOR. Flipping an entire connected component leaves every link unchanged. A requested parity needs one absolute anchor in exactly the components where it includes an odd number of vertices. More relative links within a component cannot supply that anchor. In the actual research graph specify which observation or authoritative source supplies the missing reference. This proof applies to the [binary linkage model](../Pass62/Grand62.md). General semantic correspondence needs its own evidence.

### Durable continuation

Persist each accepted local intent with its expected head, grant, request identity and result. Revalidate active rights even when returning cached evidence. A remote side effect needs a durable pending record and a recipient able to recognize the request or reconcile uncertain completion. If completion is ambiguous, preserve uncertainty until resolved. Do not blindly repeat an irreversible effect. For disjoint updates prove independence over reads, writes, grants, costs and visible order. For a conflicting fork preserve both heads and an explicit reconciliation decision.

In the [four-owner trial](../obl-reconciliation-20261220/live/history.json), A learns X, B learns Y and receives X from A, C receives X from B and D acquires X independently. A, C and D can have identical executable contents with different histories. Repeated evidence can add an occurrence without shrinking uncertainty. A [fresh local process](../obl-reconciliation-20261220/live/restore.json) restored C, accepted Y and performed a new XOR inquiry. The earlier study tested four crash points and one committed receipt after retry. It exercised local recovery with one writer. Independent custodians, provider retirement and remote exactly-once effects remain open.

A migration package should bind the previous head, licensed evidence closure, private executable state, language and checker editions, rights, retention rules, pending intents, outstanding questions, prior replies, dependency status and future tests. Verify the package under new custody, reproduce an earlier result and carry out a genuinely new authorized operation. If the old rights or state cannot be attested, mark the gap or create a descendant. Preserve what is permitted, including a minimal tombstone for withdrawn material when allowed. An unlimited guarantee would require surviving every unforeseen observation, every authority loss and physical destruction. The meaningful guarantee is renewable conformance at each handoff.

### A test for carrying a result between two formulations

For source X and proposed target Y name the direction of transport. To reuse a universal statement on X for all y in Y, provide a map h from admissible Y cases into X. Check its premises at h(y), translate ordered inputs and outputs and prove agreement with the target observation at y. This pulls the theorem back along h. A single source counterexample transfers only with an inhabited preimage or another certified counterexample construction. To claim equivalence in both directions supply the return transport and the required round trips under E. A stage that forgets a bit may validate an output and still break a later experiment.

For a transition claim also require that every admitted target action is simulated by the mapped source action or a specified word. Compare permission, result, termination, exposed fields, transformed cost, and successor relation at every step. Induction gives preservation for finite traces. Reverse simulation or a separate reflection theorem is needed for a two-way claim about capability. Re-evaluate authority at the destination even for a mathematically lossless transport.

A contradiction needs the same typed assertion, compatible scope, polarity and inhabited premises. Two reported answers under different calibration, source versions or probe banks first create a comparison obligation. One successful refutation of a universal proposition does not refute every restricted case. A change of rights can block access while leaving truth untouched. The user interface should say precisely which event caused which kind of review.

## 13  Grounding actual work and inspecting the new graph

The [current private database](../obl-implementation-edition/evidence.sqlite) has **67,623 objects and 144,236 ordered operand slots**. It preserves the 66,650 objects and 133,890 slots from the previous ledger. It adds the complete conversational locator set through row 6,049, versioned decisions, release gates, explicit interpretation scopes, program bundles, acquisition bounds, the schedule variants for task 85 and the new circuit evidence. The snapshot is a research projection, without production access control. A row’s presence gives no permission to distribute the file.

Start from `current_decision`, `release_gate` or `claim_scope`. The historical `decision04` still describes worst remaining support followed by price. `current.04` binds the viability rule, its evidence and the conditions that can falsify an implementation. The old object is retained through a nonpropagating history link. `message.5828` now addresses the missing final research reply. It answers `message.4519`. The provider’s adjacent completion events use different row numbers. An occurrence, a completion and a claim derived from either have distinct IDs.

The original ordinary research graph, formal index, interpretation register, program bundle and historical decision ledger answer different questions. Never sum their row counts to estimate independent evidence.

### What the original audit found at its own cutoff

The table below describes the original archive. Its zero cross-index join is historically correct. The separate later check immediately below it supersedes that limitation for one frozen edition.

| Level | Recount | Exact interpretation |
|---|---:|---|
| Ordinary graph | 95,581 nodes, 271,405 relationships | Exactly one Record edge per node. All endpoints, Link indices and packed case bytes agree. Of the relationships, 95,581 are those Record edges. Only 26 have the ordinary graph's explicit dependency mode. |
| Ordinary proof alignment | 0 | The map computes Link with exact correspondence set false. This is deliberate. A graph edge never doubles as the compiler proof bridge. |
| Formal index | 12,011 judgment-to-generated-theorem links | 684 meet the saved alignment predicate. These cover 660 distinct source judgments, 679 distinct targets and 124 program units. Of the 684 links, 682 are from units marked kernel checked and 2 from binder-renamed checks. |
| Translation register | 407 entries on 394 distinct versioned spans | The first audit matched each text slice to its captured version, checked the source digests of 224 distinct programs, and counted 3,936 requested judgments. |
| Actual program availability | 308 checked or verified entries with a program, 39 partial with a program, 60 without one | The last group includes 13 marked checked, 28 partial and 19 unsupported. “Checked” by itself cannot answer whether a source is executable. |
| Cross-index join | **0 of 224** | No full SHA-256 of a registered source in this edition matches a `run.digest` in this formal database. This does not exclude analogous proofs, a differently generated file or a later run elsewhere. |
| Separate finite obligation audit | 11,026 stored comparisons | 3,213 use reconstructed source expressions, 7,813 rely on receipt values. All are recorded as matched. One match confirms an unsatisfied positive assertion. This is an audit of a different population. |

### The later proof bridge and what remains open

The [separate bridge](../obl-settlement-20261220/bridge/README.md) generated a new checkable bank for the exact sources. The 224 programs contain 3,936 checks. Of these, 2,380 are coverage, 1,542 force, eight build, three derive and three reuse. The bridge checks all 23 Lean modules, records the actual axiom reports and independently validates 7,670 translated planes. Its second reader detects mutations of polarity, operands, budget, identity and source. This edition rechecks the exact files, command order, text, mode, projection, goal, declaration, recorded dependencies, module location and witness links. The numerical tests may still be weaker than their motivating sentence. No global parser correctness theorem follows.

The later group of 5,211 recorded Lean judgments concerns 77 new programs with 289 claims and 290 projected programs with 4,922 claims. Some results are reused. Keep the 163 additional timeline calculations on a separate evidence axis. The 25 new TwoTap commands have their own native and finite-check status. The [coverage appendix](Coverage.md) separates current work from earlier runs.

**Keep successful negative evidence.** The archived [reject.obl](../c76-fusion-2cat/obelisk-gauging-reduction/obl-composition/reject.obl#L11) assertion expects the joint record to cover the target. Cases 0 and 3 share record 0 and have answers 0 and 1. The verifier can correctly reproduce this collision while the positive claim fails. Store the checker outcome, the claim's truth on that instance and the source expectation as three fields.

### Two exact chains, with their stopping points

**A. From a sentence to a finite test.** Rust and Lean continuation line 1934, Unicode positions [8360,8903), states the finite derivability equivalence. Registry entry `span.34` matches its exact assistant text and is marked partial. [Derivation.obl](../house-29203/network/meaning/words/Derivation.obl) has digest `10ad8358…`. Its saved [result](../house-29203/network/meaning/words/results.json) carries the same receipt ID as the registry, `7b5aee2b…`. It witnesses the four-row bank. The general constructive argument in section 04 and the Lean source at line 677 are separately scoped evidence. A statement of the general result is not the four-case program.

**B. From a concrete mathematical loss to a generated theorem.** [The written return argument](../active-01a2915b/Proof.md#L55) studies two starts h=0,1. In [Return.obl](../active-01a2915b/Return.obl#L15), both finish with retained pair (0,0) and different y. Thus the pair cannot determine h. Adding y separates the cases and 1 XOR y decodes h. The [native receipt](../active-01a2915b/Return.json) reports the collision and decoder. The [Lean unit](../active-01a2915b/Return.lean#L11) refutes Covers on the numeric rows, then checks the refined record. The [certificate](../active-01a2915b/Return.cert.json) records five declarations. The original audit recomputed the source, payload and certificate digests and checked the five indexed links. A general theorem about arbitrary shared bijections needs the additional argument in [Probe.lean](../active-01a2915b/Probe.lean). Transferring from the generated numeric lists to the source calculation still needs the translation check.

[Historical bridge](../obl-settlement-20261220/bridge/README.md) covers 394 captured spans, 407 interpretations, 224 programs and 3,936 ordered finite obligations. [All 99 incomplete translations](../obl-reconciliation-20261220/Residuals.tsv) retain their original claim, locator, limitation, proposed repair and unresolved correspondence. The subsequent [eight detailed studies](../obl-reconciliation-20261220/Repairs.md) advance 63, 69, 70, 72, 117 and 151–153. They cover indirect comparison, controlled product and join, NAND with a unit, finite relational composition, a trail-family construction and two counts of 56 with an obstruction to a natural identification. A single trail cannot have four odd endpoints. Equal cardinalities do not imply compatibility with reversal. These qualifications are part of the claims.

Accept those constructions at their demonstrated scope as technical evidence. Keep the other 91 on individual review and the eight broader historical interpretations conditional wherever the source warrants it. The later 99 illustrative programs from the 150-thread synthesis form a **different collection**. Their 228 finite judgments cannot clear the historical backlog by matching a count.

### Two traversals an implementer should be able to reproduce

* **Derivability.** From `scope.c34` follow `c34` to `s34` and its source, and follow `bundle.p222` to six ordered judgments. `p222#0` is the first coverage question. Its L suffix records the goal, K the kernel binding and V the separate witness. Read `work34` for the remaining interpretation obligation. On a changed K record, reverse reachability flags c9, c23, c26, c30, c31, c34 and c37 because they share a program. That is conservative review at program granularity. It does not logically refute seven statements.
* **Continuation.** From `current.20` follow `pass.tapvalidation` through the 25 `tap.command.*` objects to the source, Rust response and acquisition plan. Follow `pass.tapplan` to `diagnosis.85.21` and the menu in `trial.85`. The historical `Handoff.Resume85.review` is evidence for another encoding. It cannot supply the proof of the new one. A change of menu now reopens the choice, admission and continuation recommendations. The older projection had a narrower impact because it lacked the new transfer dependency.

The object that depends on something is `application`. Its prerequisite is `target`. The ordered position distinguishes repeated slots. Propagation means “review on change.” The database does not implement automatic truth maintenance or operate the actual journal. [Queries](../obl-implementation-edition/queries.sql) · [Builder](../obl-implementation-edition/register.py) · [Consistency and impact results](../obl-implementation-edition/register.log) · [Historical graph explorer](../obl-blueprint-20261220/index.html#proofs)

## 14  How the research programs connect

The same preservation test travels across domains only after the objects, available probes and permitted consequences have been identified. Keep each realization as a separately versioned collection of definitions, constructions, bridge statements, controls and receipts. The [session evidence appendix](../obl-blueprint-20261220/pinned/EVIDENCE.md) ties these examples to originals, continuations and forks. The quantitative results below are scoped research records, not fresh experimental reruns.

| Research | What the language has to represent | Decisive test or limit |
|---|---|---|
| Charge, distinctions, ports and boundaries | Preserve the frame, comparison, attachment and legal handoff separately. | I→O and O→I can share charge and induced action while only one permits XZ next. The [source argument](../house-29203/Grand-Plan.md#L66) reports 24 free aggregate/action pairs, 13 from composable paths and 18 arrows retaining permissions. |
| Recovery and long horizons | An admitted word of requests itself defines a query. A distinguishing continuation is evidence against erasure. | The [six-slot study](../concordance-full-29078/Read.md#L34) starts from 32,768 comparisons and reports 26,282 classes. Inputs 712 and 728 agree through depth 14, then differ on request 5 after a common prefix. The 15-bit code width and depth 15 answer different questions. |
| Reciprocal memory, phase and repair | Ask whether the receiver can reconstruct, continue or reverse the work. Specify what is available at the start. | [v8 mixed writes](../../obelisk-v8/SPEC.md#L63) gives 33 anonymous patterns and 99 values under a stronger reciprocal task on specified starts. A repair restoring the present answer must also survive retesting. |
| Causal nets, participation and backreaction | Attach the observer, record whether it can act, and intervene by removing a contact while retaining later requests. | At n=5 the [two-cycle example](../house-29203/network/Latest.md#L7) gives 15 mover classes, 30 with witness eligibility and 120 once consequences of its send are observed. A different initial cut requires 136 in the combined experiment. |
| Formation and selection | Keep generating a query, realizing its effect through old actors, admitting its own socket and enacting it separate. | [MODES](../fourth-moment-all-n/formation-of-enactment/README.md) uses a supplied unique-positive-contact condition. [Palomar](../../../ArkenOS/obelisk-v7-ship/palomar/.work/admission-path/README.md) separates admission from effect. The Γ study under the Birch title establishes a finite permission result. It supplies no number-theory conclusion by title. |
| RULIO and research evolution | Account for the growing carrier, partner support, writes, controls and retention after disconnection. | A growing chain can generate more indispensable distinctions. Its rule, seed and supply of cells are inputs. Compare retention cost, acquisition cost and discovery cost. [Seed mechanism](../house-29203/network/meaning/seed/Read.md) |
| Entropy, orthogonality, clock and stochastic indivisibility | Specify the prior, the object paired, the instrument and what survives. Existential union uses OR, which differs from XOR. | [ENT ORTH](../reground-29199/Read.md) separates support from weights. In the [two-cell study](../house-29203/network/meaning/stochastic/Read.md), equal midpoint probability columns later split. No one stochastic map on those columns can give both returns. Monitoring is a different operation. |
| Geometry, curvature, light and memory | Attach coordinates, metric, observer frame, launch conditions and calibration to the model. | [Five velocities](../house-29203/network/meaning/angles/Read.md) recover 19 components in the stated angle protocol. An extra volume reading fixes the scalar. The finite programs check modular products. A later higher-derivative reading changes the instrument. [Four pulse signs](../house-29203/network/meaning/light/Read.md) can share an exit and differ at interior samples. |
| Non-invertible symmetry, monoidal composition and signed coherence | Keep multiplicity, branch, phase, recoupling and admissible exchange data. Preserve the distinction between a fusion ring and a coherent implementation. | [N²=I+ψ](../house-29203/network/meaning/symmetry/Read.md) counts branches. Replacing formal sums by Boolean XOR can erase multiplicity. The [junction argument](../house-29203/network/formal/Argument.md) requires separate calibration and transport data. |
| Complexity, asymptote and pattern counts | Preserve the input family, bound, order of quantifiers and notion of separation. | [Two different 56s](../blueprint-01a288cc/README.md#L164) count length-three multiplicities and productive rules. Length four gives 126 multiplicities. Under the tested actions, fixed-point counts 2 and 56 preclude the proposed equivariant identification. No global 56-word ceiling follows. |
| Claims becoming publications | Separate an occurrence, paper edition, formal statement, proof status, review and released artifact. | The newer [paper reconciliation](../obelisk-paper-discovery-20261220/Reconciliation.md) distinguishes a six-mode global written argument from the earlier restricted family. A stronger manuscript may update scope without automatically upgrading formal verification. |

### Quantum and physical implementations

For a finite encoded bit query a reversible use acts on (x,y) by (x,y XOR q(x)). Applying it twice returns the original pair. Its phase version multiplies a basis component by (−1)^q(x). Disagreement composes these phases. Neither construction chooses a measurement outcome. A comparison profile can forget a sign or a phase that an interferometric continuation detects. Keep the recording of a sign reference, a basis, the allowed coherent operations, measurement instrument and scope of global-phase equivalence.

The candidate signed form uses two n-bit vectors and a phase modulo four. Multiplication of (x,z,p) by (u,v,q) gives (x⊕u,z⊕v,p+q+2⟨z,u⟩ mod 4) in its order convention. That gives 4·4ⁿ tuples before restrictions. A two-phase subset gives 2·4ⁿ. An unsigned pairing does not settle D8 versus Q8. Retain both named lifts until a stated square/sign experiment and its accessible reference select one. The phase cost of a particular gate family needs its own translation theorem.

**Recommendation.** Give the first quantum profile exact signed and stabilizer operations plus declared finite oracle constructions. For general amplitudes require an explicit exact number domain or certified bounds. Return the whole outcome law and conditional next states when available. A physical measurement is an input event. Reject approximations that straddle a decision boundary as unresolved. Reversibility requires retained inputs, garbage, environment or an actual inverse. Never equate a Boolean OR, classical support, multiset fusion and coherent amplitude addition.

**Backend proof obligations.** The candidate emits OpenQASM, Stim, Bristol and dual-rail production rules for supported subsets. Record gate spans and actual state transitions, plus ancillas, reset, uncomputation, reference frames, spacers, input/output mapping and discarded distinctions. A comment describing a quotient does not implement it. Partial composition is explicitly declined by the inspected fork's emitters. The MONOIDAL handoff includes a host stitching step. Check it as a dependency. A shared Boolean product count is not a proof of Clifford cost, latency or energy. [Backend audit](../obl-blueprint-20261220/implementation/Source-Audit.md) · [Authority ledger](../../../ArkenOS/qntm-oblsk/obelisk/docs/ledger-2026-12-18.md#L61)

The old geometric, algebraic and empirical programs earn a place by specifying extra operations or observables. They cannot be identified just because their diagrams look alike. A cone projection can preserve azimuth away from singularities and discard radial excess. A binary alternating form gives no intrinsic length scale. A metric, normalization, reference direction, allowed frame changes, observation map and treatment of the apex must be supplied before transferring a geometric claim. An inhabited instance matters as much as an implication. [Foundations](../Grand150/Foundations.md) · [Scientific comparisons](../Grand150/Science.md)

**Quantum example.** With W(x,z,p)=iᵖXˣZᶻ, composition contributes the extra phase 2zu in multiplying by W(u,v,q). Reversal sees the alternating comparison zu XOR xv. Square signs retain more. The lifts generated by X,Z and by iX,iZ have the same quotient comparison but six and two elements respectively squaring to identity. The ordinary channels of X and iX agree. Supply a calibrated coherent reference arm and two controlled copies of the chosen representative. Relative +I versus −I makes the final X read certain in opposite directions. Dephasing the reference or reading the arm before recombination gives identical balanced distributions. A commutator-only test also misses the square distinction. [Exact model, proof and controls](../obl-settlement-20261220/foundations/phase/README.md)

The historical Q₈ × C₂ model retains a distinct nappe operation with a separating action. Commutation and involution alone do not force that extension. Keep projective profile, signed representative, channel, coherent implementation, exact distribution and sampled occurrence as separate types. One cannot compile a coherent reference from bare channel access. The controlled-square comparison is the right first realization test because its positive result and negative controls depend on an identifiable additional capability.

**Discovery example.** Under the earlier five-request cap, 57 of 96 prepared tasks were solved adaptively versus 54 by fixed words. The issued receiver recovered 456 of 456 in-scope answers and 2,424 of 3,192 on additional worlds sharing the adjacent readings. Only 20 policies transferred perfectly. Those figures, the unrestricted private 71 and the strict 26 answer different questions. [Protocol](../obl-settlement-20261220/inquiry/Protocol.md) · [Receiver results](../obl-settlement-20261220/inquiry/receiver-notes.md)

The wider record gives a similarly useful distinction. In the Gaussian feedback example a zero first reading leaves the mean fixed while changing covariance. The next local reading produces (3/7,−1/7) instead of (1/2,0). Removing the return mechanism removes the remote effect. Wider comparisons include a geometry-free cache winning total cost in all 40 paired runs, a weather gain with an interval crossing zero and an apparent advantage disappearing after calibration costs. These are results from the earlier studies. This pass did not rerun the experiments. They argue for a prospective pairing-by-contact test against calibrated flat and connected alternatives with a return-cut control. [Scientific record and links to underlying studies](../Grand150/Science.md)

**First use.** Give a successor a formulation, capabilities and a genuinely unseen challenge. Require it to choose an authorized inquiry, return evidence or an explicit obstruction, continue after disconnection and handle a new test. Freeze prior exposure, action and storage budgets, sensing, calibration, delivery costs, allowable information, endpoints and negative controls before measuring. Evaluate both the scientific answer and the ability to continue. A system can pass one and fail the other.

### What to demand from a claimed discovery

Preserve the hypothesis before looking at holdout outcomes. Identify the earlier definitions, transport assumptions and actual resource parity. Keep the winning calculation, negative controls and exposure trace for every attempted case. A held-out challenge must survive changes of labels, plausible leakage channels and a competent cheap baseline. A new owner must be able to use the result for an unannounced next problem. Report a mathematical separation, simulation, measured advantage and physical realization on different axes. A private service can be useful on the first two while declining claims about the others.

## 15  Proof admission, release gates and implementation order

Assign independent dimensions to each result. Track **source fidelity**, **formalization fidelity**, **execution**, **proof**, **scope**, **review** and **authorization**. A theorem may be kernel-checked, aimed at the wrong claim, superseded and withheld simultaneously. A proof about one domain can remain valid after a broader conjecture fails. Store these facts as separate assertions at named revisions.

**Minimum proof packet.** Include source bytes, parser edition, typed expression graph, pinned imports, binder types and quantifiers, approved statement digest, exact assumptions and inhabited witness, input and result digests, command index, polarity, computed witness, generated Lean unit, checker version, dependency and axiom report, evidence of replay, intended negative control and result. Retain the compiler's own output even when rejected.

| Check | Reject or restrict when |
|---|---|
| Bytes → syntax → semantics | Different parsing, missing span, duplicate binding, changed ordering, orientation or implicit bank constant changes the question. |
| Semantics → numerical input | The host precomputes a column without a derivation or independent translation check. Label the proof as conditional on that column. |
| Judgment → emitted proposition | A width, budget, sign, model, argument or negation changed. Compare approved types and parameters before granting credit. |
| Emitted proposition → kernel proof | Check all declarations and permitted axioms, pinned imports, kernel replay, forbidden escapes, inhabited hypotheses and a well-formed false mutant. A compile error alone proves no mathematical negation. |
| Proof → downstream use | A required premise, grant, environment, witness availability or equality profile differs. Return the first missing condition or separating case. |
| Backend → physical claim | Metadata replaces instructions, a target is unsupported, or phase, discarded outputs and environmental assumptions are unaccounted for. |

**Immediate defects to gate.** In the inspected candidate negative `encode` export can substitute width 1 and budget 1 for a different request. A repeated line can make the commutator zero and mislabel a witness. A rank-64 count cannot fit in its `u64` report field. Squaring large accepted coordinates risks overflow. Enforce exact arithmetic or preflight a typed bound. Test a changed budget, repeated and disjoint ends, full-rank alternating blocks and large coordinates. Require an actual wrong-proposition rejection and correct source-bound replacement. The [source appendix](../obl-blueprint-20261220/implementation/Source-Audit.md) identifies the files and control cases.

**Trust policy.** Separate a constructive fragment from claims that rely on standard classical axioms. The Return certificate itself reports Classical.choice. “The kernel accepted a declaration” needs the toolchain and axiom policy. “The compiled program correctly implements the specification” additionally needs the correspondence chain above. Keep the [ArkenOS checker requirements](../../../ArkenOS/qntm-oblsk/obelisk/docs/design-v2.md#L35) and retain the status of the actual run. Do not retroactively confer those stronger guarantees on prior checks.

### Recommended build sequence

| Stage | Deliverable | Exit criterion |
|---|---|---|
| 0 · Contract | Edition registry, byte rules, grant model, resource units, source map and typed failures | An independent reviewer can reconstruct the exact question, including E, before seeing a result. |
| 1 · Pure core | Rust finite-1 parser, checker, evaluator and an independently specified reference | Match canonical success, refusal, exhaustion, force support and least collision on two environments. Exclude the broken legacy paths. |
| 2 · Evidence | Capture a fresh claim, formalization, rejected rival, exact source, generated goal, proof and scoped review in one journal | Rebuild both graphs. Mutating a premise reopens the right users. A new grant cannot silently change an earlier release. |
| 3 · Choice | Compile the 30, 63 and 85 obligations with the permitted observer and budgets | Preserve necessary preparation, expose the impossible strict menu and select or refuse by future and acquisition deadline. No hidden row in decision logic. |
| 4 · Transfer | Run 21 with the two raw replies in a clean recipient. Repeat 12 under its own version. | Match all transitions after deleting origin access. Reject swapped decoders and unauthorized routes. Test crashes, conflicts and ambiguous sends. |
| 5 · Pilot | An unseen private research task with a second custodian and an approved contract | Independently check the packet, recover and do new work. Report all failures. Keep physical, public and unbounded services separately gated. |

**Hard release blockers.** Freeze the wire tags and ceilings. Prove or bound arithmetic safety. Resolve or disable incorrect legacy proof paths. Validate the independent reference against every enabled lowering. Require evidence for authority, recovery, observation of side effects and conflict handling on the actual service. The finite demonstration supplies a target for these tests. No real owner has authorized the sample transfer.

**Implementation boundary.** Start with one local writer per authority domain and versioned outbox recipients. Keep content-addressed evidence separate from rebuildable indexes. A source body can be subject to retention constraints, including removal. A digest or locator can itself be sensitive. Preserve only permitted evidence of the loss. A sanitized public view must be freshly derived and tested against the audience rule. Never publish the private SQLite file, provider paths or internal proof packet by default.

## 16  Disposition and the decisions still requiring authority

There is enough to implement a bounded, exact core. Choose the smallest independently testable service with a genuine next use. Require every future extension to supply the access, operation, resource and correspondence evidence it needs.

| Decision still owed | Recommended disposition for the private pilot | What would change it |
|---|---|---|
| Who obligates whom to act? | Explicit accepted duties with budget, expiry and arbitration, including preauthorized standing duties. | A new adopted enactment law with a progress argument. |
| What may each observer learn? | Whole-transcript ceiling per audience and coalition, private diagnostics only under a grant. | An approved weaker ceiling or a more restrictive real channel. |
| Who can continue the same participant? | Lineage plus preserved capabilities and authority. Otherwise make a descendant or record a gap. | A tested succession and revocation protocol under the intended failure model. |
| What constitutes conformance? | finite-1 only, bytes and semantic witnesses compared independently. | Passing cross-host tests for an explicitly enlarged profile. |
| Who may promote historical claims? | Keep scoped evidence and original speakers. Route all 99 limited interpretations through review. | A source-specific interpretation witness and the relevant authority. |
| What discovery or physical claim will ship? | First prove reusable finite inquiry in a prospective trial. Keep controlled phase separate. | Preregistered, independently reproduced performance or physical evidence. |

The [decision register](Decisions.md) gives all twenty defaults, a test for each, the six authority and evidence boundaries and the 33 original questions. The [implementation audit](Implementation.md) preserves the 32-word compatibility reference. The [coverage appendix](Coverage.md) explains how each source and proof was treated.

**Final recommendation.** Make a successful first build answer one question, justify the legal path to that answer, deny an excessive release, survive the loss of the original process and answer a new question. At each point another person should be able to identify the assumptions, inspect the evidence and say exactly what would break the claim. That is the smallest end-to-end implementation that tests the architecture.
