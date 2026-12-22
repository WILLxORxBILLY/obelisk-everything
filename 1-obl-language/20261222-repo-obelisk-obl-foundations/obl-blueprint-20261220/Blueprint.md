# Obelisk · The .obl language and its permanent research record

**Architecture decision report · 20 December 2026 · proposed baseline for ratification**

## 01  The decision

**Make the unit of work a versioned expression that another participant can continue.** The language says what can be computed from its available distinctions. A formulation says which differences matter, which interactions are legal and what they cost. A derivation shows how the expression came to answer a question. After a lawful interaction the surviving expression is itself an input to further work. That is the sense in which language, logic, mathematics, meaning and memory can be one thing.

The test is practical. Pick a theorem in a paper, walk back to the exact question and the discarded rival, change one premise, see which proof steps lose support, then give an independent participant the surviving construction on a preparation the author never tried. The participant must be able to refuse, use, challenge or extend it without inheriting the author's private session. An answer that cannot be continued has lost part of the work.

| What to settle now | Disposition |
|---|---|
| Language | Keep the authored D1–D7 and F1–F22 spine. Supply indexed inputs, recursively compare by XOR, admit a paid Boolean product when needed, judge recovery externally. Keep a versioned 32-word compatibility interface. Add no native rules in this disposition. |
| Implementation | Rust for the production front end, exact evaluator, proof emitter, state transitions and local service. Lean 4 for a small independently specified reference semantics, certificate checker and theorem library. Preserve the frozen Swift Core as a pinned comparison path. Use Python for ingestion and analysis, JavaScript for local views. |
| Memory | What survives is executable and can participate again. A minimal state describes the distinctions required by a declared future. A persistent owner, a particular occurrence, an audit history and that minimal state have different identity conditions. Keep each. |
| Graph | Treat the original event, formulation, typed term, application of a rule, claim, evidence and decision as independently addressable. Record ordered and joint dependencies at creation. Derive views from one revision history. A shared label never establishes a mathematical identification. |
| Determinism | Specify exactly one canonical result, trace, decision and failure for each complete admitted input. Supply the law for interacting and the rule for choosing separately. In an unresolved anonymous tie, return the symmetry class or decline to select. No hidden scheduler. |
| What is complete | Finite Boolean determination has a constructive completeness argument. Finite future equivalence has an exact algorithm with stated hypotheses. Universal execution, unrestricted discovery, corpus-wide proof translation and machine-independent conformance remain unestablished. |

**What I tested here.** For a proposed two-sender interaction, Rust and Lean agree byte for byte on 6,075 cases, including 416 unresolved anonymous ties and 976 accepted actions that leave the mathematical support unchanged. Those actions still matter to history. Section 07 gives the entire protocol and its limits. [Run receipt](conformance.json) · [Try the decisions](index.html#encounter)

**Evidence key.** “Author” refers to direct user wording or the designated author register. “Observed” is source or archived output I inspected. “Follows” is an argument under stated assumptions. “Adopt” and “recommend” are decisions proposed here. This document changes no upstream specification or executable. Instructions preserved in old conversations are historical evidence.

**Most consequential finding.** The Observatory has a working addressing mechanism for every node in its saved ordinary graph. Its translation bank and formal run index do not meet on a single exact program source digest in the inspected snapshot. They answer different questions. The first production milestone should be one automatic, independently checkable path from formulation to subsequent use, with every loss exposed. [Count audit](audit.json) · [Two actual evidence chains](lineage.json) · [Implementation audit](implementation/Source-Audit.md)

## 02  How the language got here

The first useful distinction is between the question that motivated the language and the axioms of a particular realization. The founding [recovery and coordination brief](https://chatgpt.com/space/page_2c66fdab97448191bba0506d6ed4689b) retains “it is just charge and otherness”, “or does positivity imply that?” and the correction “the dualities emerge.” The [earlier record](../blueprint-01a288cc/README.md#L46) also preserves “positivity exists” and “two alternatives.” The comparison model below starts with a witnessed positive pair, symmetry and self-silence. Deriving the latter two from bare existence would be an additional result.

| Development | What survives the corrections |
|---|---|
| Dec 8–10, stateful expressions and checked forgetting | An expression can accept another participant's input, return a reply and change privately. Permission belongs in the view. A compiler may erase only distinctions that every authorized use can afford to lose. Preserve the old tests, including Approval at 2, 5 and 6 states under different interfaces. The later Gemini correction retires v4 Lens as the starting ontology. [Early architecture](../rust-lean-review-01a288cc/initial-lean/README.md) · [Checked-forgetting export, part IV](</Users/will/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md#L95>) |
| Dec 11–17, comparison, impossibility and cost | Force asks about all completions compatible with the present reading. Orthogonality identifies hidden pairs. Signed words can retain effects that cancel at the comparison level. Cost of deriving an answer and cost of verifying a supplied one separate. [Chronology](../force-complexity-01a288cc/README.md) · [Cost amendments](../blueprint-01a288cc/cost.md) |
| Dec 18, [Rust and Lean](codex://threads/01a288cc-d32f-75f3-a792-fdf4486cb123) and [foundations](codex://threads/01a289f0-00d6-74c3-a43b-8905d026f5dc) | Feasibility continuation lines 930, 1273, 1798, 1914, 1934, 2061, 2108 and 2223 take a blueprint through a cost correction, a 209-definition reference, radical reduction, the memory objection and shared ports. Foundations lines 291, 411, 873, 1532 and 1786 restore missing mathematical conditions, build v8 and identify the Rust-to-Lean gap. [Reduced language](../stripped-01a288cc/README.md) · [v8 spec](../../obelisk-v8/SPEC.md) |
| Dec 18–19, ArkenOS and Antigravity | The author gives the query grammar and explicitly requires both execution and selection. The ArkenOS original at line 201 says “roll it back to f22”. The executable 32-word interface arrives in a parallel development. ArkenOS later removes imported DICT.1–6 from author status. [Order](../../../ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv) · [Rollback](../../../ArkenOS/qntm-oblsk/obelisk/spec/archive/F23-F24-rolled-back.md) · [Evidence history](outside/FINDINGS.md) |
| Gemini, corrected live-agent account | One continuing private context per expression. Interacting participants remain distinct. Drop the proposed session-level `model(...)`. A pure branch on aligned inputs says nothing about which effect happens first. [Original correction, lines 144–251](</Users/will/.codex/attachments/0049127d-9128-4779-897d-d68dfc5b0ad0/Pasted text.txt#L144>) · [Persistence wording](</Users/will/Downloads/‎Google Gemini.md#L118>) |
| Dec 19–20, [RECOVERY](codex://threads/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6), [PLAN](codex://threads/01a29203-e7d8-72b0-a291-3d4eaa6bb09e), Hermes and sibling sessions | PLAN inherits RECOVERY before ordinal 6065. Lines 9851, 10820, 11955, 14250, 16627, 16935 and 17079 progressively demand connected proofs, executable inference, a sovereign runtime, no scheduler and no new native rules. The last correction changes the unit of persistence. [Grand Plan](../house-29203/Grand-Plan.md#L7) · [Runtime](../house-29203/network/sovereign/Runtime.md) · [Current recovery argument](../concordance-full-29078/Read.md) |

The decisive user statement at PLAN line 17079 is “Everything that occurs in an expression is .obl. The language is the logic is the math is the meaning is the memory”. Take it as a **closure requirement**. If a host operation changes which mathematical answers or future acts are possible, the operation and its dependencies need a corresponding formulation and check. Until then the host contribution is an explicit assumption or an open translation. Storage, access controls and display can implement the system without becoming extra mathematical axioms.

## 03  The smallest defensible semantics

### Comparison and its extensions

**Author register.** A query returns one bit relative to an argument. In the comparison realization choose items U and a symmetric Boolean relation D, with D(a,a)=0 and some D(a,b)=1. A named anchor a supplies the row qₐ(x)=D(a,x). The anchor selects a query, x is the argument. The same row may be used repeatedly. In the more general finite calculus, declare a case space X and a joint family S of available readings. Explicitly supply the map from these readings to the comparison model if that identification is claimed. [F1–F3](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md) · [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md)

```text
q       ::= input[a] | other(q,q) | change(q,q)
other(p,q)(x)  = p(x) XOR q(x)
change(p,q)(x) = p(x) AND q(x)        paid extension
recover(R,q)                            external judgment
```

`input[a]` makes the anchor explicit in this mathematical notation. The register spells it `input`. These four lines do not describe a parser for the current executable. Retain the distinctions between a source expression, its meaning on a domain, and an enacted occurrence of that expression.

**Follows.** With `other` alone a finite tree evaluates to the XOR of leaves with odd multiplicity. Conversely a tree can realize each nonempty finite sum and a repeated leaf supplies zero. On finite U the meanings form the row space of D, with 2ʳ profiles at rank r. For a positive pair the rows restricted to the ordered pair are 01 and 10. Their sum gives 11 and self-comparison gives 00. The labels is, isn't, both, neither depend on the chosen frame. The orientation is data. A local 11 does not supply a global unit. A third isolated item makes every generated linear row vanish there.

For coefficient vectors s,t the lifted comparison is B(s,t)=sᵀDt over the two-element field. This descends to profiles because adding any vector with zero row leaves the pairing unchanged. Alternation gives B(x,x)=0. A positive pair spans a nonsingular plane, splitting off two dimensions at a time by taking its orthogonal complement. Thus finite rank is even. Neutrality, binary fusion, the charge plane and pairing need no extra instructions. Arbitrary nonlinear columns need a justified embedding before applying that same B. [F4](../../../ArkenOS/qntm-oblsk/obelisk/spec/F4/text.md) · [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md)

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

## 04  Logic, computation and completeness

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

If universal computation is a product requirement, **test a separate realization**. Encode a finite control and a movable head on a growable two-symbol tape. Each local transition is a finite Boolean map. Supply a law for unique enabled position, fresh blank allocation, read/write, movement, halt and explicit resource exhaustion. Require a simulation invariant relating each source configuration and one completed macro-step to its counterpart in a specified machine. Require the reverse direction for spurious traces. Until such a compiler and proof exist, report a proposed sufficient extension. Keep the finite checker total even if an unbounded run can diverge.

**Cost.** Count distinct paid products in a named DAG, then separately report acquisition and preparation, joint access, comparisons, total gates, depth, peak live width, retained state, environment, messages, search, verification and proof bytes. For example the full adder has sum a⊕b⊕c and carry a⊕(a⊕b)(a⊕c). Expansion gives ab⊕ac⊕bc. Carry is nonlinear, so one product is optimal with free XOR. An optimized answer does not bound the time spent finding it.

`build` asks whether one bank fits a budget for all outputs. `encode` permits a panel of specified width and a decoder under its own charging rule. `switch` exposes whether a second branch is feasible. An explicit table scan can be cheap in its row count and exponential in a succinct input. Keep the machine before the universal input quantifier for P. NP requires a single polynomial-time verifier and polynomial witness bound. coNP concerns complements. Distinguish uniform construction from a small circuit at every size. A finite suffix cannot prove an eventual quantifier. The local `InFP` predicate needs a bridge to a single polynomial-time output algorithm before using it as standard FP. [Definitions and caveat](../substrate-29078/Read.md#L76) · [Budget judgments](../blueprint-01a288cc/cost.md#L7)

## 05  The actual language surface and toolchain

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

[All 32 definitions with source audit](implementation/Source-Audit.md) · [Signatures, costs and example lines](../substrate-29078/Words.md) · [Current Rust table](../fundamental-9d56c052/rust/src/dictionary.rs)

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

## 06  How an expression lives, meets another and continues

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

Consequently a complete public answer hides **81 possible ownership patterns**. If the pooled answer is already given, identifying the two private knowledge states takes exactly seven extra fixed bits in the worst compatible case. Necessity follows from 64 < 81. Sufficiency follows by numbering the patterns separately within each answer. I recomputed all 6,561 cases from the definition and checked the [81 stored masks](../Observatory-01a289a3/evidence.json) against the independent count. [Check](followup.py) · [Counts](followup.json)

That result has a direct design consequence. If the next request can ask a named owner to offer what it knows, pooling the answer destroys a future distinction even with zero answer uncertainty. Preserve the two private heads and their permissioned incidence. Seven bits is an information bound for an authorized observer in this example. It confers no right to disclose those bits. Collapsing every conflict into the same empty support is valid for a pooled feasibility question. A refused exchange that retains both owners needs their original heads.

### Why “forever” changes the memory obligation

A stored answer may cover the next H requests without supporting another H requests after a single update. Consider the [FUSION return calculation](../Observatory-01a289a3/Frontier.md). For nonnegative x,y the next pair is (x+1,y−1) when y is positive and (0,x+1) otherwise. Observe whether y is zero. Starting from the origin, each level x+y is traversed in full. Allow the receiver to start at any reachable point.

The first two positive offsets are y and x+2y+2. Clip both at H. These offsets determine the whole H-reading window, since two actual hits reveal x and y, while zero or one hit already describes the window. The converse follows by reading the offsets. There is one empty window and H single-hit windows. For gap g from 2 to H−1, the first hit r satisfies both r ≤ g−2 and r ≤ H−1−g, with each nonnegative solution realized by (g−2−r,r). Summing the counts min(g−1,H−g) gives floor((H−1)²/4). The exact initial count is therefore **1 + H + floor((H−1)²/4)**, assuming a supplied read position. It is 73 for 16 readings and 82 for 17. Both fit seven bits.

Now promise 16 fresh readings after every step. Iterating the update would answer arbitrarily long windows. The return gaps keep increasing, while a finite closed deterministic generator would eventually cycle. No fixed finite number of states works. Require every retention policy to specify a fixed endpoint, a renewable service, or continuation under all authorized futures. A renewable service can need expandable storage even when each individual answer is a bit. The [adjacent reader](../Observatory-01a289a3/index.html) preserves the wider research argument.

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

## 07  Determinism, autonomy and time

### A constructive answer to the weak part of F22

**Claim under an explicit finite execution law.** One fixed machine for a finite ordered case space X can realize every generated Boolean query on X as a residual observation on encoded continuations. It can do so while keeping any two different answer profiles mechanically distinct. This resolves the representation question under the law below. Its construction does not force any request to occur.

Let n be the positive size of X. Start empty. Admit n successive one-bit deliveries, filling positions 0 through n−1. Then admit `ask(i)` for each position, returning its bit and preserving the filled table. Define the view on a trace by its last reply, with a separate symbol for loading and for refusal. Reject invalid requests without changing the stored table. The external protocol, order and capacity are supplied in A1. The encoder takes a term q, evaluates q(xᵢ) at each allowed argument and delivers those n bits in order. Call that trace h(q).

For every i, **Qₕ₍q₎(ask(i)) = q(xᵢ)**. Proof by induction on the number of deliveries gives the exact prefix after each step. The read rule yields the identity. Repeated legal asks yield the corresponding sequence, so this is reusable. Two equal tables have equal responses to every suffix by induction on suffix length. Unequal tables are separated by one ask. Thus among the just-loaded histories h(q) the future classes are exactly the attainable profiles. If a bank realizes M profiles, any realization supporting these asks must have at least M distinguishable loaded states. The table uses n data bits, which is sharp on the full bank of 2ⁿ profiles. Control, input, last reply, provenance and assembly costs are additional.

This construction deliberately spends complete access to the table. A finite Boolean multiplexer for a valid one-hot request e is XORᵢ(eᵢ AND q(xᵢ)). Validation, recording the delivery and the trigger are separate obligations. This is a possible model of interaction. It does not add a primitive to D7 or establish that the positive-crossing law can implement this protocol. It fails as a general solution for a private black box, a restricted probe budget or a coherent state that cannot be read jointly. It preserves answers and repeated asks. It need not preserve derivation, trace, cost or the original agent's full future. Keep the construction and its authority with the owning expression.

**Strong reading.** Take the identical static bank and a law that declines every delivery, returning one fixed reply for every request. A nonconstant q cannot occur as a residual in that machine. Even requiring one useful action does not force universal realization. For a bank with two distinct nonconstant profiles, let a read-only law implement just one fixed profile on the stipulated ask encoding, with no operation that changes it. Algebra alone therefore cannot entail automatic enactment. A productive research question survives. Which restricted native interactions implement the encoding, with which overhead and selection rule, while preserving the required E?


### What a total selector can and cannot do

A1 specifies what can happen and the result of a named admissible request. A2 decides which action to take when an autonomous participant is invoked. A third question remains even after defining both functions. **What causes an invocation?** The same static comparison and transition relation admit a history that stops and a history that continues unless a progress condition, incoming request or physical law excludes stopping. No scheduler is implied by the existence of an allowed action. [D6 amendment](../../../ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md) · [Admission path](../../../ArkenOS/obelisk-v7-ship/palomar/.work/admission-path/README.md)

**A precise obstruction.** Let σ swap two admissible senders while fixing their entire permitted view v. An anonymous deterministic selector f must respect relabeling. Then f(v)=f(σv)=σf(v). Neither individual sender is fixed. There is no such selector obliged to return exactly one of them. Sorting a private UUID reproduces a choice by adding an observable the problem forbids. This is a structural limit on the conjunction of anonymity, determinism and compulsory individual choice.

**Adopt this A2 profile for testing.** On an explicit invocation, use only the owner's permitted snapshot. Enumerate legal offers under a finite budget. For information acquisition rank them by smallest worst-case surviving target ambiguity, then lowest declared cost. For the room this means partition the current candidates by each admissible possible reply and minimize the largest nonempty part. If a public order is part of the formulation, use it on remaining ties. Otherwise return the unique fixed choice if there is only one minimizer, a jointly admitted invariant batch if proved independent, or a canonical unresolved set with no committed choice. Return exhausted or no-offer explicitly. This is a total deterministic decision including abstention. A mission requiring guaranteed individual progress needs additional public symmetry-breaking data. Turn off this policy for explicitly directed requests. Never label the ranking criterion as derived from XOR.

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

**Witness ordering matters.** For R=[0,1,1,0] and q=[0,0,1,1], both (0,3) and (1,2) are collisions. The Fundamental nested loop prefers (0,3). v8's first conflict as rows arrive is (1,2). Both refute recovery. Adopt lexicographic (i,j) with i<j for portable receipts. A streaming implementation must retain the best pair across all fibres. Order decoders and quotient names by first occupied case. For force return the first case of each attained bit. For derivation freeze the variable order, branch order, missing-pattern completion and constant-folding rules independently of minimum-cost search. [Source comparison and arithmetic failures](implementation/Source-Audit.md)

**Inputs from the world.** A model completion, human decision, device result or external timing measurement is an input occurrence. Store exactly the authorized response, its interface and evidence of origin. Private state remains under its owner. Replaying the same admitted response can reproduce the semantics. Calling the model again is a fresh acquisition. A seed is sufficient only when the generator, arithmetic, stream partition and consumption order are specified. A changing private agent cannot promise independent regeneration from public evidence alone. Expose a public verification claim with its narrower scope.

**Proof of conformance still owed.** Compare an independent Lean reference and Rust on the same manifest, across at least two environments. Include parser round trips, byte fixtures, invalid inputs, ties and permutations, partial actions, shared-port races, repeated requests, 64-bit boundaries, very large coordinates, unsupported targets, resource exhaustion and changed theorem parameters. Record the first divergent trace position. The current Rust in-process comparison checks values and derived hyperedges. This is materially narrower than the [mission](../../../ArkenOS/qntm-oblsk/obelisk/project/MISSION.md).

### A tested decision rule for two offers

I wrote two self-contained implementations of this proposed policy for a small profile, one using bit masks in [Rust](Encounter.rs) and one filtering lists in [Lean](Encounter.lean). Both compute a decision and its full single-step trace. No new .obl instruction or installed runtime change is involved. The inputs start **after** capability checks, with availability already established. This example tests a deterministic selection and response contract. It takes the two offers as delivered inputs. It cannot demonstrate how offers arise, whether a remote owner was honest, or how authority is enforced.

**Interface.** One receiver has a nonempty subset of four possible tables. Table numbers 0,1,2,3 denote answers (0,0), (1,0), (0,1), (1,1) on keys 0 and 1. Bit w of the integer s records the presence of table w. For each of two sender positions, code 0 means unavailable. Otherwise encode `1 + key + 2·price + 4·reply` with three bits each taking a value in {0,1}. The ranker can use the key and price. It must ignore the reply until after selection. The conformance harness has both values. These test packets are synthetic and private to the checker. This separation is logical and does not implement a security boundary.

**Rule.** An unavailable offer has rank 0 and is excluded. Among available offers minimize twice the larger of the two remaining candidate counts plus the price. The factor two implements lexicographic order because price is a bit. Mode 0 abstains on equal best scores. Modes 1 and 2 supply the named position as public tie priority. Modes 3 and 4 direct a request to position 1 or 2 even if unavailable. The direct path skips ranking for selection. Scores are still recorded for comparison. If a chosen answer contradicts all possibilities, refuse with unchanged support. Charge the stated price once an answer was inspected, including contradiction. Otherwise intersect the support with that answer, committing even if it was already known. There is one invocation and no retry.

**Wire example.** Use ASCII, one space between fields, no leading zeroes and one LF per row. Enumerate inputs lexicographically by s, first offer, second offer and mode, last index varying fastest. The entire admitted input domain is 15 × 9 × 9 × 5. Output columns after those inputs are two ranks, choice (0 means none), status, successor mask and price charged. The protocol defines only this finite domain.

```text
Meet1 15 5 2 0 4 4 0 1 15 0
Meet1 15 5 2 1 4 4 1 4 10 0
Meet1 15 5 2 2 4 4 2 4 3 0
```

All three records start with all four tables. One offer reports 1 at key 0, the other reports 0 at key 1. The first invocation leaves the tie unresolved. Giving the first position priority retains tables {1,3}. Giving the second priority retains {0,1}. The same mathematical question and offered replies therefore admit three different future supports when the selection policy changes.

| Code | Outcome | Count |
|---|---|---:|
| 0 | No available offer | 45 |
| 1 | Unresolved tie | 416 |
| 2 | Directed request unavailable | 270 |
| 3 | Contradiction, original support retained | 976 |
| 4 | Committed | 4,368 |

**Observed.** All 6,075 rows matched byte for byte in two Lean runs and two runs each with Rust optimization levels 0 and 3. All six streams were 161,466 bytes with digest `15cf3602ce6b077e7b65ba450b0c5f5a56f3e240064b066ae96717f630b51cd6`. Among commits, 976 left support unchanged. A refusal, an abstention and an accepted repetition can therefore have identical next supports. A state digest by itself is an insufficient trace.

Lean checked two general lemmas. Equal scores select neither position in anonymous mode. Flipping an available offer's reply leaves the rank invariant. The recorded axiom dependencies are `propext` for the first and `propext` with `Quot.sound` for the second. The [harness](conformance.py) also checks sender exchange with its policy relabeled, invariance of selection to a reply flip, the actual retained tables and refusal behavior. [Run receipt](conformance.json) · [All rows](encounters.txt) · [Try the inputs](index.html#encounter)

**What the refusal tells us.** The score favors information and treats consistency as a subsequent check. It can therefore select a contradiction. A recipient who wants to minimize disagreement would need another goal. One who wants only new knowledge should also require a strict reduction in worst-case ambiguity before accepting an autonomous request. Without that condition, a sole already-known reply can be committed forever while the support stays fixed. Deterministic selection alone supplies no progress guarantee.

**Scope.** This checks a complete small input domain on one Apple Silicon machine. Both implementations are new models of the proposal. Neither parses arbitrary .obl or proves refinement of the historical compiler. The trace contains hidden test inputs for audit and must never be substituted for an agent's public observation. The next conformance test must bind the source expression and capability checks to the same decisions on a second architecture.


## 08  The ontology from first thought to permanent record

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

## 09  What is grounded today

The following is a fresh static examination of the saved [network](../house-29203/network/) and its separate formal and translation records. The graph's PLAN capture ends at **13:40:50 UTC on Dec 20**, before the final PLAN response at 13:42:10. Several underlying collections have earlier cutoffs. The current disk survey also covered later activity. These are snapshot counts. [Audit script](audit.py) · [Results with input hashes](audit.json)

| Level | Recount | Exact interpretation |
|---|---:|---|
| Ordinary graph | 95,581 nodes, 271,405 relationships | Exactly one Record edge per node. All endpoints, Link indices and packed case bytes agree. Of the relationships, 95,581 are those Record edges. Only 26 have the ordinary graph's explicit dependency mode. |
| Ordinary proof alignment | 0 | The map computes Link with exact correspondence set false. This is deliberate. A graph edge never doubles as the compiler proof bridge. |
| Formal index | 12,011 judgment-to-generated-theorem links | 684 meet the saved alignment predicate. These cover 660 distinct source judgments, 679 distinct targets and 124 program units. Of the 684 links, 682 are from units marked kernel checked and 2 from binder-renamed checks. |
| Translation register | 407 entries on 394 distinct versioned spans | I matched each text slice to its captured version, checked the source digests of 224 distinct programs, and counted 3,936 requested judgments. |
| Actual program availability | 308 checked or verified entries with a program, 39 partial with a program, 60 without one | The last group includes 13 marked checked, 28 partial and 19 unsupported. “Checked” by itself cannot answer whether a source is executable. |
| Cross-index join | **0 of 224** | No full SHA-256 of a registered source in this edition matches a `run.digest` in this formal database. This does not exclude analogous proofs, a differently generated file or a later run elsewhere. |
| Separate finite obligation audit | 11,026 stored comparisons | 3,213 use reconstructed source expressions, 7,813 rely on receipt values. All are recorded as matched. One match confirms an unsatisfied positive assertion. This is an audit of a different population. |

The ordinary rule has flags for located, executed, checked, blocked and addressed. A clear located record can earn execution or kernel credit on the corresponding evidence. Link requires an accepted native source, an accepted checked destination, exact correspondence and no block. I separately checked the aligned generated-file digests, declaration index prefixes and metadata flags. The host supplies the flags. Loading a row proves neither its classification's truth nor the mathematical correspondence of the source expression and the generated columns. [Original grounding contract](../house-29203/network/formal/README.md) · [Incidence code](../house-29203/network/mandate/incidence.py#L66)

**Subsequent replay evidence.** During this review a [parallel session](codex://threads/01a289a3-e270-7983-a305-30f99b414afe) produced a [fresh native replay ledger](../Observatory-01a289a3/replay.json). I matched all **224 of 224** paths, program digests, judgment counts and returned receipt IDs to the register, checked the executable bytes against its pin and read the [runner](../Observatory-01a289a3/replay.py). Its 3,936 requested judgments are counted from the registry. This strengthens the evidence for reproducibility on that build. It leaves the **0 of 224** exact source matches in the formal run table unchanged. [Independent comparison](followup.json)

**Independent archive cross-check.** The [Hermes index](</Users/will/open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/obl-concordance/Typed25577/Concordance.md#L52>) contains all 571 formal-run source digests. Its 569 passing overlaps have identical receipt IDs. The other two were recorded as errors. Only six of the 224 translation programs occur in that earlier Hermes snapshot, all with matching receipts. Those six programs serve nine registry entries. At 18:41 UTC the [refreshed scan](latest-crosscut.json) across eight local research roots found 3,670 .obl file paths and 2,989 distinct byte strings, up from 3,650 and 2,972 during the earlier scan. None of the 110 different source digests extracted from recognized standalone Lean certificate receipts matched the 224 programs. This additional screen excludes differently packaged proofs and other schemas. [Cross-check](crosscut.json)

**Could this just be formatting?** I also compared all 224 sources with the 571 indexed sources after removing comments and whitespace outside strings, then ignoring the model name, then applying a broader first-appearance identifier renaming heuristic. All three whole-program screens found zero matches. This still leaves room for individual judgments, subterms and translated statements to coincide. [Method](proofview.py) · [Results](proof-checks.json)

**Why the connection must be many-to-many.** In the aligned set, 646 commands have one target each. Another 14 have two to five. Conversely, [Derive0.obl](../witness-29078/Derive0.obl#L6) and [Learn.obl](../witness-29078/Learn.obl#L6) differ only in comma spacing. Their source digests differ and they yield the same emitted bytes and five declarations. There are also 62 displayed declaration names with more than one distinct location across this set. Store both origins, one shared emission where justified and every typed link. Another route to a declaration cannot establish a changed source's correspondence.

For all 124 aligned program units I checked the saved source bytes against both the archive and the original path, recomputed the receipt payload digests and verified each indexed judgment against the receipt. I located all 684 declaration links in the emitted units and their saved axiom lists. The [interactive proof view](index.html#proofs) exposes the actual source lines and declaration identities. [Underlying rows](proof-links.json)

**The discrepancy to repair first.** A source address can succeed while the meaning bridge remains missing. Join each registry entry by immutable source bytes, dialect, compiler digest, ordered command index, argument digest, expected polarity and statement digest. For an imported program missing that key, create a pending proof obligation. If a theorem was proved for another source encoding, require a checked translation witness. Never join by basename, number of cases or theorem name. Do not relabel all 224 as formally checked after adding mere links.

**Keep successful negative evidence.** The archived [reject.obl](../c76-fusion-2cat/obelisk-gauging-reduction/obl-composition/reject.obl#L11) assertion expects the joint record to cover the target. Cases 0 and 3 share record 0 and have answers 0 and 1. The verifier can correctly reproduce this collision while the positive claim fails. Store the checker outcome, the claim's truth on that instance and the source expectation as three fields.

### Two exact chains, with their stopping points

**A. From a sentence to a finite test.** Rust and Lean continuation line 1934, Unicode positions [8360,8903), states the finite derivability equivalence. Registry entry `span.34` matches its exact assistant text and is marked partial. [Derivation.obl](../house-29203/network/meaning/words/Derivation.obl) has digest `10ad8358…`. Its saved [result](../house-29203/network/meaning/words/results.json) carries the same receipt ID as the registry, `7b5aee2b…`. It witnesses the four-row bank. The general constructive argument in section 04 and the Lean source at line 677 are separately scoped evidence. A statement of the general result is not the four-case program.

**B. From a concrete mathematical loss to a generated theorem.** [The written return argument](../active-01a2915b/Proof.md#L55) studies two starts h=0,1. In [Return.obl](../active-01a2915b/Return.obl#L15), both finish with retained pair (0,0) and different y. Thus the pair cannot determine h. Adding y separates the cases and 1 XOR y decodes h. The [native receipt](../active-01a2915b/Return.json) reports the collision and decoder. The [Lean unit](../active-01a2915b/Return.lean#L11) refutes Covers on the numeric rows, then checks the refined record. The [certificate](../active-01a2915b/Return.cert.json) records five declarations. I recomputed the source, payload and certificate digests and checked the five indexed links. A general theorem about arbitrary shared bijections needs the additional argument in [Probe.lean](../active-01a2915b/Probe.lean). Transferring from the generated numeric lists to the source calculation still needs the translation check.

The [two-chain file](lineage.json) records these links and scopes with content digests. [Its builder](lineage.py) operates only on preserved records. The two chains are deliberately separate. Together they expose the missing join without filling it by assertion.

### Inspect the proposed graph on actual data

The [SQLite projection](evidence.sqlite) instantiates a small part of the design. [Schema](schema.sql) · [Builder and controls](projection.py) · [Queries](queries.sql). It contains 394 source spans, 407 translation entries, 224 reported receipts, 348 distinct program objects across the two banks, 660 judgments, 679 generated declarations and 1,975 relation objects. It includes only the selected aligned portion of the formal graph. It is a private, local reading aid. Its `span.N` labels refer to this pinned edition.

Every relation has role-labeled input slots, a conclusion and a warrant. The proof projection intentionally uses **hard** edges for exact artifact dependencies. An interpretation is a **review** relationship. Starting with the Return source, reverse impact reaches the five judgments and five generated declarations. A simulated challenge and later restriction produced different answers at different cuts and were rolled back. No historical result changed. The schema demonstrates these mechanics. Cross-owner permissions, distributed commits, production key allocation and storage replication still need implementation.

## 10  How the rest of Obelisk fits

The same preservation test travels across domains only after the objects, available probes and permitted consequences have been identified. Keep each realization as a separately versioned collection of definitions, constructions, bridge statements, controls and receipts. The [session evidence appendix](pinned/EVIDENCE.md) ties these examples to originals, continuations and forks. The quantitative results below are scoped research records, not fresh experimental reruns.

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

**Backend proof obligations.** The candidate emits OpenQASM, Stim, Bristol and dual-rail production rules for supported subsets. Record gate spans and actual state transitions, plus ancillas, reset, uncomputation, reference frames, spacers, input/output mapping and discarded distinctions. A comment describing a quotient does not implement it. Partial composition is explicitly declined by the inspected fork's emitters. The MONOIDAL handoff includes a host stitching step. Check it as a dependency. A shared Boolean product count is not a proof of Clifford cost, latency or energy. [Backend audit](implementation/Source-Audit.md) · [Authority ledger](../../../ArkenOS/qntm-oblsk/obelisk/docs/ledger-2026-12-18.md#L61)

## 11  Proof, trust and acceptance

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

**Immediate defects to gate.** In the inspected candidate negative `encode` export can substitute width 1 and budget 1 for a different request. A repeated line can make the commutator zero and mislabel a witness. A rank-64 count cannot fit in its `u64` report field. Squaring large accepted coordinates risks overflow. Enforce exact arithmetic or preflight a typed bound. Test a changed budget, repeated and disjoint ends, full-rank alternating blocks and large coordinates. Require an actual wrong-proposition rejection and correct source-bound replacement. The [source appendix](implementation/Source-Audit.md) identifies the files and control cases.

**Trust policy.** Separate a constructive fragment from claims that rely on standard classical axioms. The Return certificate itself reports Classical.choice. “The kernel accepted a declaration” needs the toolchain and axiom policy. “The compiled program correctly implements the specification” additionally needs the correspondence chain above. Keep the [ArkenOS checker requirements](../../../ArkenOS/qntm-oblsk/obelisk/docs/design-v2.md#L35) and retain the status of the actual run. Do not retroactively confer those stronger guarantees on prior checks.

## 12  Decisions still required

These are the points where a different answer changes what can be executed, asserted or preserved. The default column is my recommendation. The last column names an observation or commitment that would settle or change it. ArkenOS explicitly lists [open author questions](../../../ArkenOS/qntm-oblsk/obelisk/docs/ledger-2026-12-18.md#L79). Later working answers are included where they resolve earlier ambiguity.

### Author choices that determine the first language edition

| ID | Decision | Recommended default | Closure test |
|---|---|---|---|
| 01 | Who or what is an expression? | In the live profile every instantiated owner is one continuing expression and session. Pure subterms are local computations unless explicitly instantiated as owners. Preserve each occurrence. | Ratify the unit of instantiation. Two identical source occurrences must be capable of independent futures. |
| 02 | VII.23, state and memory | Adopt section 06's wording. Treat a retained tuple as a realization. Keep F23–F24 archived. | Require a future separator, the redundant length-bit counterexample and the repeated-reading control to behave differently. |
| 03 | A1, the law of encounter | Admit the finite room as one named law, plus a separate positive-crossing profile for the algebra. Do not choose one universal physical law from the dictionary. | Supply an inhabited transition relation, all guard results, a nontrivial allowed contact and a refusal. Prove unique successor under the stated inputs. |
| 04 | A2, autonomy and progress | Explicit requests first. Autonomous ranking only on a declared invocation. Return unresolved symmetric alternatives where required. | Specify whether abstention is lawful and who supplies the first trigger, public priorities, budget and future invocations. |
| 05 | What counts as the same trace? | Preserve ordered execution, the causal partial order and the required port projection separately. Add E to the formulation envelope. | Compare swapped independent events, a repeated dependency and a noncommuting shared-port pair. Specify which traces must agree byte for byte. |
| 06 | Port and witness ontology | Use typed boundary incidence with polarity, role, multiplicity and access. A trace occurrence has an ID. It gains a port when that occurrence can participate through a stated interface. | Distinguish triple attachment, repeated lines, an unobservable shared sign and a witnessed port. Keep metric proximity conditional. |
| 07 | Surface and versioning | Preserve all 32 candidate meanings in compatibility mode. Keep file scope distinct from the live expression. Require explicit declarations for unsupported extensions. | Ratify grammar, import rules, deterministic diagnostics and which derived commands enter the standard library. Preserve the historical token set by version. |
| 08 | First users and quantum purpose | Start with researchers and their sealed agents checking finite claims, exchanging constructions and reasoning over exact quantum models. | Accept three end-to-end tasks, namely the derivability example, two-owner exchange and a signed witness requiring a reference. Physical device control needs its own grant and profile. |

### Engineering choices with strong defaults

| ID | Decision | Recommended default | Closure test |
|---|---|---|---|
| 09 | Domains, constants and nonlinearity | Finite ordered X first. Separate comparison-only, paid zero-preserving and paid unital banks. Declare R1. | A third isolated item, a jointly zero row and a domain with no zero pattern must exhibit the expected differences. |
| 10 | Equality, canonical proof object and cost | Explicit E. Least ordered collision, first-appearance names, joint decoder, fixed variable order and recorded rewrite map. Cost named DAGs plus a separate full resource account. | Make both collision implementations return the same object. Preserve the original charge when a rewrite is cheaper. |
| 11 | Arithmetic, failure and traces | Exact unbounded values or declared checked bounds. Canonical semantic bytes and separate custody envelopes. | Compare two architectures and build profiles. Exercise rank 64, overflow, unknown, unsupported, empty and adversarial input order. |
| 12 | Proof admission and trusted base | Keep descriptive source untouched. Link provenance beside it. Require approved statement identity, declared axiom sets and independent kernel checking. | Reject a valid proof of the wrong budget, an inhabitedness failure and a valid decoder for the wrong input. Separate constructive from classical results. |
| 13 | Backends and ownership of the runtime | Rust reference-compatible production path, Lean independent checker, preserved Swift comparison. Stabilizer and Boolean products first. | Demonstrate actual target instructions including reset, discarded data and continuation. Decline every unsupported partial quotient. |
| 14 | Evidence store and private retention | Local journal and immutable blobs. Keep graph views disposable. Durable owner identity with scoped opaque state. Make loss or transfer of an owner explicit. | Restore in a clean destination, test changed or missing bytes, revoke access, refuse stale actions and show a replay that reveals no other transcript. |
| 15 | Historical adoption and public releases | Keep every occurrence and review separate. Admit only individually checked transports. Attach reproducibility and visibility manifests per edition. | No overwritten dissent, silent migration, private path or unapproved disclosure. A failed promotion leaves the prior edition usable. |

### Questions that require further evidence

| ID | Open question | Leaning and decisive evidence |
|---|---|---|
| 16 | Does every generated query necessarily enact itself? | Necessity fails from static comparison alone. Section 07 gives a finite realization with complete table access. Determine whether the chosen restricted contact law implements it within the actual access and cost limits. |
| 17 | Is a particular phase lift or geometry forced? | Keep D8/Q8, signed and projective profiles distinct. Require a separating continuation, observable phase reference and proof that alternatives violate stated assumptions. |
| 18 | Does the surface support uniform universal computation? | Require the growable-machine simulation in section 04, including resource accounting. Bounded examples and large search spaces do not settle it. |
| 19 | Can an owner discover and transfer a new test? | Require a sealed unexposed target, equal budgets, rival baseline, leak controls, independent receiver and a post-disconnection task. Distinguish discovery from selecting a supplied query. |
| 20 | Can a permanent expression survive a provider change? | Preserve identity and exact permitted continuation only with owner-controlled state transfer and a tested equivalence contract. Otherwise record interruption or a successor lineage. Never silently replace an unreadable context by a summary. |

**Crosswalk to the register.** All 33 distinct numbered O/OF labels encountered in D1–D7 and F1–F22 are accounted for below. An answer in the working text can settle the mathematical interpretation before a concrete interchange format exists.

| Earlier questions | Disposition in this report |
|---|---|
| O1.1, O2.3, O3.2, O13.1, O14.1 | Profile and construction are separate. Preserve effectful occurrences. Require E for substitutions. Decisions 01, 05, 10. |
| O1.2, O1.3, O1.4, O1.5, O1.6 | Typed arguments, finite first profile, structural termination for terms, tuples for multi-bit output, effects in admitted interactions. Decisions 01, 03, 09, 11. |
| O2.1, O3.1, O3.4 | F3 identifies anchors. Wire encoding, scope and order remain to standardize. Decisions 06, 07, 09. |
| O2.2, O3.3, O5.1, OF.1 | XOR span, controlled paid extension, explicit global unit or zero-row criterion. Decision 09. |
| O4.1, O4.2, O4.5, O7.1, O7.2, O7.3, OF.2 | Accept a tuple or an externally justified record map. Decide finite recovery by fibres with canonical evidence. Unbounded claims need a separate proof. Decisions 02, 09–12. |
| O4.3, O6.1, O22.1 | Ordered trace and update do not generate an event. Decisions 03–06, 16. |
| O4.4, O6.2, OF.3 | Classical measurement records, quantum oracles and coherent recoverability have different obligations. Decisions 08, 13, 17. |
| O5.2, O5.3 | F11 settles named DAG sharing. A truth-function normal form does not fix optimal cost or enacted trace. Decision 10. |
| O6.3 | F5–F8 and F18–F19 supply the comparison constructions. Geometry, quantum realization and automatic occurrence need their hypotheses. Decisions 06, 16, 17. |

## 13  What would count as finished

Start with **one source-to-receiver chain**. The irreducible test is whether a correction made at the beginning changes exactly the claims, capabilities and future choices that relied on it. Use the [original build gates](https://chatgpt.com/space/page_d239392d46c881919143f256ca204a1d) with the following concrete ordering.

1. **Freeze the cut and recover it.** Restore an interrupted turn, compressed continuation, manual note, uncommitted program and certificate. A missing item must remain a visible gap. Verify all references after relocation.
2. **Join the two evidence systems.** Take the exact `span.34` program and emit or find its own checked unit with the same source, arguments and requested judgments. The independently formulated general proof remains a separate node. Retain Return as a positive correspondence control and reject.obl as an expected counterexample.
3. **Close the semantics.** Supply A1, A2 and E for the finite exchange. Independently calculate the contacts, permissions, witness order and successors. Require exact conformance across two environments and deterministic failure under the specified limits.
4. **Prove a change takes effect.** Remove the product permission in the derivability formulation. The AND derivation now fails in the affine fragment. The pair of input readings still determines AND semantically. The original proof remains valid in its original formulation. This single edit separates recovery, expressibility, cost and provenance.
5. **Continue through a different owner.** Give the receiver the construction, restrict access, alter its preparation and test what it retains after withdrawal. Repeat with a cached answer and a constant bridge. A request for further disclosure must fail after revocation.
6. **Scale by obligation.** Apply the same join to all 224 programs, then address the 39 partial and 60 programless entries individually. Classify every remaining source as exact, scoped, opaque, contested or missing. Do not divide the register by the unrelated total of graph nodes to estimate semantic completion.
7. **Earn discovery and publication separately.** A blind trial requires its own exposure audit. An authorized release requires an edition, audience, redaction test and recovery path. Neither follows from a successful proof run.

**Bottom line.** The mathematical criterion that already ties these efforts together is preservation under declared future use. The condition for a permanent research home is stronger. Each use must leave enough of its construction, authority and evidence for another participant to challenge it and continue. Freeze that contract now. Keep the first release finite and exact. Reserve universal and autonomous claims for the particular laws, translations and experiments that establish them.

## 14  Evidence and limits

[Survey and coverage](Coverage.md) · [Pinned, sealed and MEASURE sessions](pinned/EVIDENCE.md) · [Hermes, ArkenOS and Antigravity](outside/FINDINGS.md) · [Implementation and all 32 words](implementation/Source-Audit.md) · [Projection queries](queries.sql)

This is a targeted synthesis based on primary records, source inspection, independent static checks and a new finite conformance example. The search screened large collections and read selected material in depth. The fresh Rust and Lean checks apply only to the new two-sender model. Existing proofs and compiler runs were examined through source and stored evidence. The latest indexed source varies by provider. No frozen tree, upstream specification, live agent or existing Observatory was altered.
