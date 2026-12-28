# Obelisk language reference

A case is one possible situation. A question reads it. A profile says how a question answers across probes. An action changes a state. A history records what happened. A record retains what an authorized reader will need. A derivation explains why a claim follows.

Companion to Obelisk v8 0.1 and the December blueprint. A signature shows meaning and inputs. Only the Rust entries describe current CLI commands. Design marks proposed conventions, including argument lists for keywords whose full typing rules v8 leaves open. This reference makes no claim that every entry is an independent primitive.

**Input** — Supplied by a model or formulation · **Spec** — Defined or named in v8 · **Source** — From a specific earlier model or supporting calculation · **Derived** — Follows under the given premises · **Design** — Explanatory convention or proposed contract · **Rust** — Existing bootstrap command

## From comparison to a running record

### 01  ·  Two items, four questions

Take U={a,b}, with D(a,b)=D(b,a)=1 and both diagonal entries zero. In probe order a,b, the open question D(a,–) answers 01 and D(b,–) answers 10. Their disagreement answers 11. Comparing a question with itself gives 00. The world still contains two original items. A four-charge interpretation can name all four profiles.

### 02  ·  Two legal orders

Start at profile a with B(a,b)=1. Turn by a, then b, and the state goes a → a → a⊕b. Reverse the schedule and it goes a → a⊕b → b. Each transition is deterministic. The comparison table alone leaves the order open.

### 03  ·  One question, two memory costs

Take complete cases xy = 00, 01, 10, 11. Ask q=x∧y with permitted commands flip x and flip y. Reading x=0 forces q=0. Reading x=1 leaves two answers. With both inputs present, change(read(x),read(y)) computes q. Storing q alone answers now. Cases 00 and 01 both answer 0, yet flipping x yields 10 and 11 with different answers.

### 04  ·  Why two bits are necessary

Every case can be moved to 11 by a subset of the two flips. The same flips send every different case elsewhere, so every pair has a separating continuation. Four future classes require two fixed-width bits. Storing x and y achieves that bound. This proof assumes both flips, all four starts and deterministic updating.

### 05  ·  Read a real request

The Rust request below runs two independent calculations. d supplies the two-item table. r is the first bit of the four cases and q is their AND. turns asks about one pair in basis coordinates. The result requires one supplemental bit for recovery and returns [1,3] for the pairing and successor. Rust receives q explicitly. It does not infer this target from d.

Run from the v8 repository root.

~~~sh
printf '%s\n' '{"d":[2,1],"r":[0,0,1,1],"q":[0,0,0,1],"turns":[[1,2]]}' | rust/target/debug/obelisk-cli otherness -
~~~

## Surface grammar

~~~ebnf
program    = model, { declaration }, { judgment } ;
model      = "model", name, "{", { assumption | carrier | access }, "}" ;
assumption = "assume", name, "=", proposition ;
carrier    = "type", name, "=", type ;
access     = "allow", name, "on", name, "using", contract ;
declaration= ("let" | "state" | "probe" | "action"), name, "=", term ;
term       = name | literal | op, "(", [term, {",",term}], ")"
           | "seq", "{", {term}, "}" | "par", "{", {term}, "}" ;
op         = "compare" | "other" | "turn" | "apply" | "keep" | "return"
           | "cup" | "cap" | "wire" | "sample" | "superpose" | "inverse"
           | "tensor" | "heat" | "measure" ;
judgment   = ("prove" | "refute" | "check"), goal, "by", certificate ;
goal       = "recover(R,q)" | "reuse(R,L)" | "least(R,L)" | "realize(tag,T)"
           | "separate(menu,worlds)" | "build(V,T,k)" | "encode(V,f,w,k)"
           | "decide(L,t)" | "bound(quantity,relation,endpoint)" ;
certificate= "cert", kind, "(", {name, "=", term}, ")" ;
~~~

## 01. The model and its objects

A model says what exists and which laws hold. A formulation chooses what an answer must accomplish. An interface says how the program can obtain it.

### Model

**Design**  ·  `M = (types, operations, X, laws, symmetries)`

A named interpretation of a vocabulary. Every value and operation has a home model. Transport across models requires a map and a statement of what it preserves.

### Carrier

**Design**  ·  `U, S, Y, …`

The set of admissible values of a type. U will denote original items, S states and Y answers. Distinct carriers can have the same binary encoding.

### Type

**Design**  ·  `T[M]`

A carrier together with formation rules, allowed operations and a criterion of equality. Indices such as the model or menu are part of the type. Equality can be mathematical even when a program cannot test it.

### Value

**Design**  ·  `v ∈ T[M]`

One member of a type. Repeated uses can denote the same value. Identity of a participant or occurrence requires separate data.

### Domain

**Design**  ·  `X = {x ∈ X₀ ∣ admissible(x)}`

All cases quantified over for this problem. The predicate enforces constraints, including correlations. A list of tested examples covers X only with a coverage argument.

### Case

**Spec**  ·  `Case[M] ∋ x`

One admissible alternative in X. It may be an assignment, an original item, a complete world or a legal history, according to the formulation. A case can include facts the program never sees.

### World

**Design**  ·  `w ∈ X`

A complete realization assigning values to all relevant unknowns and satisfying all constraints. A partial record can be compatible with many worlds.

### Assumption

**Design**  ·  `A ∈ laws(M)`

A proposition supplied with the model. Any proof using A remains conditional on it. Check A in a concrete realization or keep it explicit.

### Witness

**Design**  ·  `w with P(w)`

An object plus a check that it has the requested property. One witness establishes existence. Uniqueness requires ruling out every distinct rival.

### Symmetry

**Source**  ·  `g ∈ Aut(M)`

An invertible relabeling preserving specified operations, relations and distinguished data. A selector is equivariant when selecting after g gives g of the original selection. A private ID cannot break a symmetry of an anonymous interface.

### Formulation

**Design**  ·  `F = (problem, X, encoding, observables, target, fidelity, resources)`

A precise version of a problem. Asking for the resulting graph, the actor that made it or a minimum-cost implementation gives three formulations, even on identical inputs.

### Target

**Design**  ·  `q : X → Y or a relation Q ⊆ X × Y`

The requested consequence. For a function the correct value is unique. For a relation an implementation may choose any admitted result unless a selection criterion is imposed. Fibre tests below assume a function.

### Fidelity

**Design**  ·  `ok(x, output)`

The success condition. Examples include exact equality, a certified error bound or equality of probability laws. The allowed error and units belong to this contract.

### Interface

**Design**  ·  `I = (M, starts, S, menu, permissions, updates, views, controller, time, costs)`

The complete contract for a use. Include possible requests, refusals, event visibility, horizon, timing and external context. An optimization is valid only for the interfaces it covers.

### Boundary

**Source**  ·  `I as seen by a particular reader`

Specifies what can enter, which operations are exposed, what can be observed and what survives. Giving access to a combined operation need not give access to either factor separately.

### Menu

**Design**  ·  `Aᵢ = available requests or reads`

The choices available to one reader under one interface version. State-dependent enabledness is a separate test. A menu of alternative measurements does not grant a joint measurement.

### Context

**Design**  ·  `C[–]`

An allowed surrounding computation with a slot for a value or program. Contextual equality means every permitted context gives the same required observations. Changing the menu can split an equality.

Sources  ·  [v8 grammar and types](../../obelisk-v8/SPEC.md#L9)  ·  [Blueprint semantics](../blueprint-01a288cc/semantics/README.md#L7)

## 02. Recursive comparison

Begin with items that can be compared. Leave a probe position open to make a question. Compare answers at a common probe to form another question.

### Item

**Input**  ·  `u ∈ U`

An original argument of the comparison table. A generated profile need not have an original item representing it.

### Bit

**Input**  ·  `𝔽₂ = {0,1}`

Two possible replies. In D, 0 means silence and 1 means positive comparison. In formulas they encode false and true. Addition ⊕ is modulo two and multiplication is Boolean AND.

### Comparison table

**Input**  ·  `D : U × U → 𝔽₂`

The model supplies D(u,v)=D(v,u) and D(u,u)=0. Distinct items can compare silently. These assumptions alone admit an entirely silent table.

### Positive edge

**Input**  ·  `a,b ∈ U with D(a,b)=1`

A witnessed distinction. It implies a≠b. On this pair a reply selects stay or swap. Starting at the same endpoint, two resulting endpoints compare positively exactly when their replies differ.

### compare

**Spec**  ·  `compare(u,v) → Bit`

Evaluate D on original items. On generated profiles use the justified extension B in the same model. This returns a bit. The older signed boundary command named compare asks about entire futures.

### Silence

**Source**  ·  `D(u,v)=0 or B(p,q)=0`

The chosen comparison does not distinguish this pair positively. Silence does not certify equality, absence, a refused action or an unobserved measurement.

### Question

**Spec**  ·  `Question[M] ∋ q : X → Y`

A total reading on the declared cases. Boolean questions use Y=𝔽₂. The recursive fragment generates only a specified family of questions. A partial test needs a permission domain or an explicit failure result.

### Probe

**Design**  ·  `z ∈ U or an authorized test`

In D(u,z), z is the argument against which u is read. At an interface a named probe is an available reading procedure. A destructive probe must also specify its transition.

### Answer

**Source**  ·  `q(x) ∈ Y`

The result at one admissible argument. Closing the question at x produces this value. One answer rarely identifies the whole question.

### Opening

**Source**  ·  `r(u) = D(u,–)`

Leave the second argument free. Its later substitutions must use permitted probes of the same model. The dash marks a bound position in this explanation.

### atom

**Source**  ·  `atom(u) ∈ Term(U)`

A leaf referring to an original item. Its question at z is D(u,z). A fresh leaf position does not allocate another participant.

### diff

**Source**  ·  `diff(s,t) ∈ Term(U)`

A binary syntax node. At probe z evaluate both children on z and take disagreement. Terms are finite trees. Replacing leaves with terms and flattening permits another round of comparison.

### other

**Spec**  ·  `other(p,q)(z) = p(z) ⊕ q(z)`

Disagreement for two Boolean questions read at the same argument and snapshot. On two already aligned replies it is bit XOR. Without alignment, comparing endpoints can reverse this answer.

### Profile

**Spec**  ·  `Profile[M] ∋ [t] = (eval(t,z)) over z`

The equivalence class of a question under equality of every permitted answer. In the recursive model test against every original item. A restricted panel may collapse more classes and lose the ability to evaluate B.

### Parity vector

**Derived**  ·  `m(t) ∈ 𝔽₂ᵁ`

For finite U, coordinate u counts occurrences of leaf u modulo two. On infinite U use finite support. Different parity vectors may have identical profiles when D has a kernel.

### Row space

**Derived**  ·  `V = span₂{r(u) ∣ u∈U}`

All finite XOR sums of original rows. For nonempty U the term profiles exhaust V since diff(t,t) supplies zero. At finite rank r there are 2ʳ profiles. A witnessed pair spans a four-element subspace.

### Pairing

**Derived**  ·  `B([s],[t]) = m(s)ᵀ D m(t)`

Compare two generated questions by expanding both into original leaves and XORing every pair response. A change of representative with zero row has zero contribution in either slot by symmetry. B(p,p)=0 and B(p,–)=0 implies p=0 on V.

### Basis and rank

**Derived**  ·  `e₁,…,eᵣ spanning V independently`

Coordinates give the unique coefficients of a profile in a chosen basis. Rank is the number of independent directions. For this alternating nondegenerate pairing finite rank is even. Coordinate bits and probe replies depend on different conventions.

### Neutral profile

**Derived**  ·  `0 = p ⊕ p`

The question silent on every probe. The zero row always exists in V. Its existence as an original item is a separate issue.

### Fusion

**Derived**  ·  `fuse(p,q) = p ⊕ q`

The unique profile whose reply to every probe is the XOR of the two replies. In the four-charge model a representative charge exists. This notation names a derived operation.

### Representative

**Design**  ·  `u with r(u)=p`

An original item realizing a profile. Realizing it physically further requires permission to prepare or access it. Several different items can realize the same profile.

### Charge

**Source**  ·  `c = (x,z) ∈ 𝔽₂²`

In the chosen plane B(c,c′)=xz′ ⊕ zx′. Its three nonzero charges compare positively in distinct pairs. A name assignment identifies the four charges with the four marks below.

### Four names

**Source**  ·  `is=10 · isn’t=01 · both=11 · neither=00`

These are the historical charge coordinates. Against ordered probes is and isn’t the answer row is (z,x). Thus is answers 01 and isn’t answers 10. The names alone prescribe no general logic of truth.

### Exchange of names

**Source**  ·  `E(a,b,x)`

In the four-name model keep a and b fixed and otherwise return a⊕b⊕x. Anchoring both and neither swaps is with isn’t. Anchoring is and isn’t swaps both with neither. Swapping zero with a nonzero name cannot be a linear turn.

### Production

**Source**  ·  `F(p,q)=B(p,q)(p⊕q)`

Return the sum on positive comparison and zero on silence. A model can instead forbid silent encounters, which changes the visible permissions. Uniqueness requires the production study’s extra symmetry and cancellation laws.

### turn

**Spec**  ·  `Tₐ(x) = x ⊕ B(a,x)a`

A pure involution preserving B. Fix x when silent, otherwise add a. Enacting it needs an authorized action. Choosing it as a response law requires premises such as equivariance, positive change, no merger and some activity.

### Factor crossing

**Derived**  ·  `(a,x) ↦ (Tₐ(x),a)`

With a passing to the right, preservation of the composite gives TₐTₓ=T_{Tₐ(x)}Tₐ, using rightmost-first function application. This ordered rewrite differs from leaving a at its original slot. A schedule decides which rewrite runs.

### Quadratic refinement

**Source**  ·  `Q(p⊕q)=Q(p)⊕Q(q)⊕B(p,q)`

A square-sign bit consistent with the commutator pairing. In the fixed plane a mark t selects Qₜ(p)=[p≠0 and (t=0 or t=p)]. The zero mark gives three active ones. Other marks select one active one. B alone leaves this choice open.

### Orientation and reference

**Input**  ·  `ordered frame and retained anchor`

An orientation picks a direction among symmetric alternatives. A reference is an accessible comparison standard that persists across specified steps. An internal symmetry may hide a change visible to that reference.

Sources  ·  [v8 comparison](../../obelisk-v8/SPEC.md#L36)  ·  [Recursive terms](../minimum-recovery/recursive-otherness/Terms.lean#L12)  ·  [Foundational reduction](../derivation-audit-01a289f0/README.md#L5)  ·  [Charge table](../forcing/ChargeRefinements.lean#L14)  ·  [Four names](../forcing/universal/Native.lean#L8)

## 03. Programs and proof objects

A program states a model, makes declarations, then asks for evidence. The written term, its meaning, its derivation and its actual execution have different identities.

### Program

**Spec**  ·  `model · declaration* · judgment*`

One model followed by zero or more declarations and requests for judgments. The star means finite repetition. This is the specified v8 shape. The current Rust commands accept JSON.

### Module

**Design**  ·  `format, imports, symbols, source spans, models, hypotheses`

A unit of name resolution. Pin imported definitions by version and content. Disambiguate operations with the same spelling across models.

### Name and binder

**Design**  ·  `name ↦ declaration`

A name refers to one binding in scope. A binder introduces a variable and its scope. A display name or source location confers no permission to read a hidden state.

### Literal

**Design**  ·  `literal ∈ T[M]`

A concrete representation of a typed constant, such as 0 in Bit. A physically prepared constant can require resources even when its representation is short.

### Environment

**Design**  ·  `Γ, ρ, A`

Γ maps variables to types. A valuation ρ assigns their values. A lists available handles. Typing a variable, assigning it a value and permitting a device to access it are separate checks.

### Declaration

**Spec**  ·  `model / assume / type / allow / let / state / probe / action`

model opens the interpretation. assume adds a premise. type names a carrier. allow grants use on a named object under a contract. let binds a term, state declares state, probe binds a reading and action names an interaction.

### Expression

**Spec**  ·  `e = name ∣ literal ∣ op(args) ∣ seq{…} ∣ par{…}`

A finite syntax tree. Each occurrence has its own position, children, model, type and effects. Explicit sharing can preserve one computed result across multiple uses.

### Denotation

**Design**  ·  `⟦e⟧ᴹρ`

The mathematical meaning under a model and valuation. A pure term yields a value. A stateful term needs a transition and any promised observations. An unimplemented denotation can still serve as a specification.

### Typing judgment

**Spec**  ·  `M · Γ · A ⊢ e : T ! ε`

Under these assumptions and handles e has type T and effects ε. Check the model, operand types, accessibility, compatibility of snapshots and every operation’s side conditions.

### Effect

**Design**  ·  `ε ∈ {pure, read, write, allocate, input, choose, emit}*`

An ordered description of interactions a term can perform. A pure term depends only on its arguments. A read may disturb a device. Sharing, discarding or reordering effectful evaluations requires preservation of the promised trace.

### Substitution

**Source**  ·  `e[x ← t]`

Replace free uses of x by a compatible term t while avoiding variable capture. For pure terms evaluation agrees with assigning x the value of t. Repeated evaluation may still change cost or events.

### Definition

**Design**  ·  `symbol(parameters) ≔ expression`

A rule assigning a meaning to a name. Expanding an abbreviation should preserve that meaning. A recursive total evaluator needs a termination argument. Ongoing behavior needs a step rule.

### Derivation

**Design**  ·  `conclusion, rule, premises, substitutions, dependencies, evidence`

A finite tree or shared graph of justified steps within a formulation. Every leaf is an input, axiom, admitted fact or checked base case. A result can have many derivations with different work and depth.

### Inference rule

**Design**  ·  `premises ⇒ conclusion under side conditions`

A permitted proof step. Its checker validates the instantiation and side conditions. A lemma is a proved claim reused as a premise. A theorem is a claim with a derivation under its declared hypotheses.

### Translation

**Design**  ·  `source and target maps plus a preservation claim`

Map preparations, commands, results and contexts. For a one-step implementation h require h(δ(s,a))=δ′(h(s),a′) on admitted steps and matching views and permissions. Cost and reversibility need separate proofs.

### Compiled artifact

**Design**  ·  `layout, initialization, decoder, update, cost vector, certificate, digest`

A concrete implementation of an interface. Pin its source and model. Check its behavioral contract before substitution. An identifier or matching hash only identifies the artifact.

Sources  ·  [v8 grammar and types](../../obelisk-v8/SPEC.md#L9)  ·  [Blueprint semantics](../blueprint-01a288cc/semantics/README.md#L7)  ·  [Compiler records](../blueprint-01a288cc/implementation.md#L1)

## 04. Participation, execution and time

The actor, the value it holds, the command it can issue and the action that actually occurred answer four different questions.

### Occurrence

**Design**  ·  `source path or event position`

One appearance in syntax or a run. The two leaves of diff(atom(u),atom(u)) occupy two locations while designating the same u. Its zero result erases neither location from the syntax.

### Participant

**Spec**  ·  `Participant[M] ∋ p`

An individually existing occupant in a realization. Two participants can have equal profiles. They can have different rights, positions or futures. Multiplicity counts occupants, even if the reader sees one role.

### Comparison graph

**Derived**  ·  `G=(U,E), {u,v}∈E iff D(u,v)=1`

For a symmetric Boolean table with zero diagonal, make each original item a vertex and each positive pair an undirected edge. A vertex can have an empty neighborhood. Additional participants arise only by declaring them or giving a construction.

### Neighborhood

**Derived**  ·  `N(u)={v ∈ U ∣ D(u,v)=1}`

The set of vertices having positive comparison with u. Its indicator vector is the row r(u). The degree of u is the size of N(u). A connected component consists of all vertices reachable along edges, including u itself.

### Actor and recipient

**Input**  ·  `ordered selection (a,x)`

An actor supplies the controlling role. A recipient is the occupant to which the update is addressed. The unordered edge between them contains no preferred direction. An event needs an admitted choice of roles.

### Graph turn

**Source**  ·  `a → x on an active edge`

In the neighbor-toggle model, toggle the edge between x and each other neighbor of a. Leave all remaining edges fixed. With edges AC and BC, both C → A and C → B produce the same triangle. The triangle cannot identify which event occurred.

### Role

**Source**  ·  `role(p) = externally visible pattern`

A classification of participants, for example by equality of comparison rows. Merging storage for equal roles is safe only if subsequent uses preserve all demanded distinctions and multiplicities.

### Handle

**Design**  ·  `actor × reference × rights × lifetime`

An authorized way to refer to a participant, register or action. A handle can expire. An existing item may be inaccessible. Two handles may alias the same resource.

### Register

**Design**  ·  `location ↦ current value`

Named mutable storage. Aliasing gives another path to one location. Copying a value, preparing an independent participant and repeating a trial require their respective contracts.

### State

**Design**  ·  `s ∈ S`

The information used by the model to determine permitted next moves, replies and successors. Include hidden controller, buffers and clock when they affect behavior. The visible view can be smaller.

### Preparation

**Input**  ·  `s₀ ∈ Starts ⊆ S`

An allowed initial state with its means of preparation. Reachable states are obtained by closing these starts under legal actions. A state in S may be unreachable.

### Port

**Spec**  ·  `Port[M] ∋ a`

In an operational model a selectable point of interaction, such as a write instruction. In the historical ternary model P is the carrier of exchanged values. The two senses require an explicit translation.

### ReportedPort

**Spec**  ·  `L : A → ReportedPort[L]`

The label delivered to the updater for an actual action. If L(a)=L(b), an updater seeing only that label must work for both. A label is useful only if it is available at the required time.

### Permission

**Spec**  ·  `Permission[S,A] = enabled : S × A → Bool`

Whether a request is legal at a state. Static authorization controls whether the request can be made. Dynamic enabledness controls whether it can proceed.

### Transition

**Spec**  ·  `Transition[S,A] ∋ δ : enabled pairs → S`

The successor rule for a deterministic model. A relation gives possible successors. A probability kernel gives a law over successors. A selection rule is needed to obtain a unique run from alternatives.

### Action

**Spec**  ·  `Action[M] = parameters, permission, transition, response, effects`

A named way to interact. It specifies how the old state changes and what is returned. Defining the mathematical transformation alone does not grant a handle or schedule it.

### Request

**Design**  ·  `actor, handle, action, arguments`

An attempted interaction. An absent handle fails before issue. A disabled request follows the declared refusal policy. If refusals are observable include them in the view.

### apply

**Design**  ·  `apply(action, arguments…) in state s`

Suggested use of the specified keyword. Validate handles and permission, take the declared transition and emit exactly the promised reply and event. A refused step leaves state unchanged only under a contract saying so.

### Event

**Design**  ·  `run, occurrence, predecessors, request, disposition, views, evidence`

One actual step with allowed participant references and before and after observations. A refusal can be logged separately from successful actions. An anonymous record cannot invent an actor identity.

### Word

**Source**  ·  `w ∈ A*`

A finite ordered string of letters. In an action model each letter names a request. The empty word ε makes no move. In a signed algebra letters denote ordered factors instead. Word equality depends on the chosen interpretation.

### Schedule

**Input**  ·  `ordered or partially ordered firings`

Specifies which requests run and when, including tie handling. Composition of operators often acts right to left. A command list runs in its declared temporal order.

### Run

**Derived**  ·  `run(s,ε)=s and run(s,aw)=run(δ(s,a),w)`

The resulting state after executing a finite word in chronological order on a deterministic machine. The recursion applies to enabled steps or a declared totalization. The final state may forget the path.

### Counterfactual

**Design**  ·  `view(run(s,w)) for a permitted alternative w`

A statement about what would be observed if a particular experiment were carried out. Quantifying over these alternatives can prove a distinction matters before either experiment happens. Evidence that an event occurred is an additional claim.

### Policy

**Spec**  ·  `Policy[observation,action] ∋ π`

A rule selecting a request or stop from the available view and any explicitly retained controller memory. A randomized policy supplies a distribution. A deterministic anonymous policy must respect its declared symmetries.

### Controller

**Design**  ·  `memory C, initial c₀, selector π, update u`

Select using c and the available observation, then update c using only the allowed request and response. A closed autonomous run also needs an initial condition, external-input convention and firing or stopping law.

### History

**Spec**  ·  `History[M] ∋ h`

A legal sequence of actual events including decisions and relevant replies, or a declared causal order for concurrent execution. The empty history is ε. Concatenation ht requires compatible end and start conditions.

### Trace

**Design**  ·  `trᵢ(h)`

The projection of a history visible to a particular observer. A trace can omit internal events, preserve only causal order or include timestamps. A logged trace certifies only the fields actually captured.

### Continuation

**Source**  ·  `t admissible after h`

A permitted future experiment or command suffix. With adaptive interaction it may be a policy tree. Include the empty test and visible differences in legality.

### Horizon and stop

**Input**  ·  `n remaining steps or unbounded continuation`

The observation window and terminal behavior. Stop, refusal and timeout have separate meanings. A finite-horizon quotient must account for remaining time.

### Component

**Design**  ·  `private state, forward map, reply map`

A reciprocal unit emits an output on input, then takes a reply to update its state and send a response back. Keep any private data needed until the reply arrives.

### seq

**Spec**  ·  `seq{e₁ … eₙ}`

Evaluate in written order with state and effects passed forward. In serial reciprocal wiring send forward outputs from left to right and process replies from right to left. Specify which intermediate events are visible.

### par

**Spec**  ·  `par{e₁ … eₙ}`

Compose concurrent terms on disjoint state by default. Shared input, broadcast, conflicting writes, resolution and synchronization require contracts. A simultaneous snapshot update may differ from both sequential orders.

### keep

**Design**  ·  `keep(reply, destination)`

Suggested retention contract for the specified keyword. Store an accessible reply in authorized storage with an explicit lifetime and reader. Charge for the storage. A later need cannot recreate an erased reply.

### return

**Design**  ·  `return(reply, route)`

Suggested operational contract for the specified keyword. Deliver a reply along an authorized route, updating the appropriate component. The interface specifies whether the reply is a sampled label or a coherent system.

### Mixed write

**Source**  ·  `W(d,i,j) on a four-slot bank`

Read old source names. Form t as zero if either is vacant, the common name if equal, otherwise their XOR. XOR t into destination d. For old active destination z and active t also toggle hidden bits [z≠t] and [z≠rot(t)] with rot cycling 1,2,3. This is a specific bank instruction.

### Pattern and bank

**Source**  ·  `bank → visible names → pattern`

A bank stores the full slot values. Project each to its low two bits, then canonically rename active names by first occurrence while fixing vacancy. The eight-write task has 33 reachable patterns. The stronger specified reversible receiver task needs 99 record values. These are different obligations.

Sources  ·  [v8 operational semantics](../../obelisk-v8/SPEC.md#L51)  ·  [Blueprint semantics](../blueprint-01a288cc/semantics/README.md#L7)  ·  [Compiler records](../blueprint-01a288cc/implementation.md#L1)  ·  [Blueprint](../blueprint-01a288cc/README.md#L70)

## 05. Force, logic and memory

Ask four different questions. Is a value inevitable here? Is it determined everywhere? Can we express it? Can we maintain it as the world changes?

### Observation

**Design**  ·  `o : S → Y`

A reading exposed at a specified time. The view groups all simultaneously promised outputs, including observable permissions, stop or refusal and required event information.

### Record

**Spec**  ·  `Record[M,menu] ∋ R : X → Z`

The joint information available to an authorized reader. R(x) is a code. Mathematical joint availability needs an acquisition procedure before the record can be used at runtime.

### Fibre

**Spec**  ·  `Fibre[R](r) = {x ∈ X ∣ R(x)=r}`

All legal completions of an observed record value. Occupied means nonempty. The same code can denote many cases.

### Possible and feasible

**Derived**  ·  `∃x ∈ Fibre[R](r) with q(x)=y`

One admitted completion witnesses a possible answer. Feasibility asks only for a completion. Failure to find one within a budget proves neither impossibility nor inevitability.

### Force

**Source**  ·  `R=r ⊩ q=y`

The fibre is inhabited and every completion in it gives y. If it is empty report infeasible. Two different values in it witness variation. Force is a semantic request from the blueprint, absent as a standalone v8 goal keyword.

### Force switch

**Source**  ·  `Extend(F,s) ⇔ (s=false or SAT(F))`

A specific model that always admits a false switch. A true switch is possible exactly when F is satisfiable. The switch is forced false exactly when F is unsatisfiable.

### Other forcing models

**Source**  ·  `compatibility worlds and independent copies`

Modal necessity quantifies over maximal compatible families. The Cohen-style construction uses finite partial choices across independent copies of a disagreement. Neither supplies an autonomous scheduler or an extra truth value for ordinary recovery.

### Distinction set

**Derived**  ·  `Δq = {(x,y) ∈ X² ∣ q(x)≠q(y)}`

The pairs a reading separates. A family of joint reads separates the union of its members’ distinction sets.

### Hidden pairs

**Source**  ·  `S⊥ = {(x,y) ∣ ∀s∈S, s(x)=s(y)}`

The cases invisible to every permitted read in S. Here orthogonality is between readings and case pairs. B-orthogonality between profiles has a different type.

### Closure

**Source**  ·  `S⊥⊥ = {q ∣ ∀(x,y)∈S⊥, q(x)=q(y)}`

All questions fixed by joint agreement on S. It specifies information content. A derivation in a restricted language requires a separate expressibility argument.

### recover

**Spec**  ·  `recover(R,q) ⇔ Δq ⊆ ΔR`

For every pair of admissible cases, equal R implies equal q. Equivalently q=d∘R for a decoder on the occupied codes. This is global determination. An empty domain satisfies the implication vacuously and supplies no local forced value.

### Decoder

**Derived**  ·  `d : image(R) → Y`

Map each attained code r to the unique target value on its fibre. Mark unused codes invalid unless the interface specifies behavior. Existence alone gives no runtime bound.

### Collision

**Derived**  ·  `x,y with R(x)=R(y) and q(x)≠q(y)`

A refutation of this decoder requirement. Report both cases, the common code and the two outputs. A collision refutes one proposed encoder unless a theorem covers the rest.

### Supplement

**Derived**  ·  `e : X → E, recover((R,e),q)`

Extra information needed to repair an insufficient record. Minimum unrestricted alphabet size m=maxᵣ ∣q(Fibre[R](r))∣, zero on an empty domain. Number distinct answers separately inside each fibre and reuse numbers. Width is zero for m≤1 and ⌈log₂ m⌉ otherwise. Restricted sensors can cost more.

### Formula

**Source**  ·  `φ ::= bit(b) ∣ read(s) ∣ other(φ,φ) ∣ change(φ,φ)`

A finite signed Boolean expression over jointly accessible reads. bit is a constant, read evaluates an allowed question and other is XOR. Reads refer to the same case. An effectful branch needs separate execution semantics.

### change

**Source**  ·  `change(u,v) = u ∧ v`

The conditional signed change in the Boolean calculus. It contributes multiplication, which cannot be expressed by XOR and constants on independent inputs. A physical use of the corresponding control needs a realization.

### Derive

**Source**  ·  `S ⊢ q`

A finite formula using only S evaluates to q on every admitted case. For finite Boolean S in the signed calculus this is equivalent to q∈S⊥⊥. For infinite S require a finite supporting subset. A stream can determine whether any bit is one although every finite set of positions misses a possible later spike.

### reuse

**Spec**  ·  `reuse(R,L)`

Whenever R(s)=R(t) and L(a)=L(b), require equal enabledness and, when enabled, R(δ(s,a))=R(δ(t,b)). Include required edge outputs in the contract. This gives a well-defined updater on occupied record and label pairs.

### Live record

**Source**  ·  `∃s,t with R(s)≠R(t)`

A nonconstant record. The constant code can be reusable when permissions permit and no live distinction is required. Liveness here concerns retained information, separately from whether an action eventually fires.

### Congruence

**Derived**  ·  `s ~ t ⇔ R(s)=R(t), stable under actions`

An equivalence whose classes have consistent legal transitions under the specified label interface. The quotient uses classes as states. Coarser means more pairs merged. Proper excludes the all-merged relation.

### least

**Spec**  ·  `least(p,L)`

p is live and reusable, and every live reusable r under L satisfies recover(r,p). This greatest proper congruence may fail to exist. Fixing a demanded output gives a separate minimization problem.

### Future profile

**Derived**  ·  `F(h)(t) = view(ht)`

The function of every allowed continuation t, including the empty one. Include legality and terminal observations, or totalize refusals consistently. For deterministic interfaces F(ha)(t)=F(h)(at). This gives the coarsest sufficient predictive state for that view, possibly infinite.

### Separator

**Derived**  ·  `t with view(ht)≠view(h′t)`

One permitted suffix distinguishing two histories, including a visible difference in permission. In a finite deterministic machine group by current view, then repeatedly split classes by successor classes until stable.

### History replacement

**Derived**  ·  `Q : History → Profile`

Q can answer a past fact H exactly if recover(Q,H). Online replacement additionally needs reuse and all demanded outputs. Recovering the whole history requires injectivity. Substituting a block inside arbitrary programs also needs agreement under allowed prefixes and suffixes.

### Reversibility

**Design**  ·  `δₐ has an allowed inverse on the admitted state space`

For finite total actions on a common finite state set, injectivity makes each map a permutation. Include hidden work, accessible inverse control and the time horizon. Equal end states alone cannot certify a unique past.

Sources  ·  [v8 comparison](../../obelisk-v8/SPEC.md#L36)  ·  [v8 operational semantics](../../obelisk-v8/SPEC.md#L51)  ·  [Force and complexity](../force-complexity-01a288cc/README.md#L8)  ·  [Blueprint semantics](../blueprint-01a288cc/semantics/README.md#L7)  ·  [Blueprint](../blueprint-01a288cc/README.md#L70)

## 06. Historical calculi and translations

These are separate models with explicit bridges. The ternary port expression, charge constraint, signed Boolean formula and signed word have different formation rules.

### Ternary carrier

**Source**  ·  `P and H : P × P × P → P`

The December port model starts with one sort P and a raw ternary table H. A carrier and a table alone do not establish the historical axiom. Results requiring three distinct ports must supply them.

### Port exchange

**Source**  ·  `S(a,b,z) = z if a=b, otherwise H(a,b,z)`

The first two arguments are anchors and z is acted on. The raw diagonal is unused. Ordered anchors must both be tested in the law. This S has a different signature from Boolean D.

### Sample, pull and push

**Source**  ·  `f at (a,b), g at (a,c)`

Each of f,g selects either order of its anchors in S. A sample u is b or satisfies u≠a and u=S(t,f(t),g(b)) for some t≠a,b. For u=b both maps return z. Otherwise j=S(b,u,a), pull(u,z)=S(a,b,S(a,j,z)) and push(u,z)=S(a,j,S(a,b,z)).

### Port axiom

**Source**  ·  `f(S(x,y,g(pull(p,z)))) = S(f(x),f(y),push(q,z)) ⇔ (b=c or z=a)`

Require the biconditional for every a≠b, a≠c, both ordered choices for f and g, every admitted sample p and q and every x,y,z. The distinct triple yields an infinite carrier in this development. The four-name exchange alone is a weaker model.

### Port expression

**Source**  ·  `var(i) ∣ fixed(p) ∣ op(u,v,w)`

Read a variable, return a constant or apply S to three recursively evaluated children. A live machine instruction at licensed anchor a with distinct control and target updates v[t] to S(a,v[r],v[t]). Clean execution restores required scratch and untouched inputs.

### Frame

**Source**  ·  `f,t,s pairwise positively related`

Three active charges establish Boolean terminals f and t and a third reference s. A frame breaks some relabeling symmetries. The choice and access to it are inputs.

### Wire expression

**Source**  ·  `input(i) ∣ ref(bit) ∣ join(u,v)`

In the charge constraint calculus a node names a Boolean terminal, an encoded reference or a NAND construction. Inputs may be shared. Each join has fresh hidden assignments. This use of wire is distinct from routing a physical system.

### Constraint and join

**Source**  ·  `join(x,y) → z with private a,b,c,d`

A constraint uv requires positive charge comparison. Require sx sy fb xb tc xc bc sz sa za ab yd ad bd. For inputs x,y in {f,t}, the unique allowed z encodes NAND. The condition asserts existence of a satisfying assignment. A solver or machine must still find it.

### Signed word

**Source**  ·  `W=(x,z,p), x,z∈𝔽₂ⁿ, p∈ℤ/4`

In the signed boundary model x,z are masks, p is the phase exponent. Cell zero is on the left. I is identity, X and Z set their respective masks, J=XZ and Y=iXZ. sign(W)=⌊p/2⌋ for p in 0…3.

### Product and dual

**Source**  ·  `W·(u,v,q)=(x⊕u,z⊕v,p+q+2z·u mod 4)`

The dot is binary. dual(W)=(z,x,p+2x·z mod 4). The extra phase matters for J. A boundary action W↦LWR grants exactly that combined context. Reversing factors can change the sign.

### Signed history

**Source**  ·  `word → (α,β) → 2α²+β²`

A separate integer lookup model. Against a, s gives (0,1) and bbs gives (2,1), with counts 1 and 9. Their recursive profiles agree because b cancels twice. A parity-only implementation loses this target.

### Word type

**Derived**  ·  `equivalence class of words for a declared test`

For three probes with two outcomes, a length-three ordered string has six possible letters per position. In the blueprint’s independent fixed-setting likelihood model the six multiplicities give 56 types among 216 strings. Length four gives 126. The separate count of 56 productive operations has a different domain.

Sources  ·  [Blueprint semantics](../blueprint-01a288cc/semantics/README.md#L7)  ·  [Port axiom](../forcing/axiom/Axiom.lean#L14)  ·  [Port definitions](../forcing/axiom/One.lean#L9)  ·  [NAND constraint](../forcing/computation/ChargeGate.lean#L10)  ·  [Blueprint](../blueprint-01a288cc/README.md#L70)

## 07. Composition, signs and measurement

These objects require extra structure. A comparison table does not choose a phase convention, a device, a probability law or a measurement.

### Group

**Spec**  ·  `Group[G] = carrier, product, identity, inverse`

An associative product with identity and two-sided inverses. The group law determines the order of composition. For example Q₈ consists of ±1, ±i, ±j, ±k with i²=j²=k²=ijk=−1.

### Central extension

**Source**  ·  `lifted product (v,a)(w,b)=(v+w,a+b+φ(v,w))`

In the binary additive model the central coordinate records a correction φ. Associativity imposes the 2-cocycle equation. Two products can agree on commutator signs and differ on squares.

### Cochain

**Spec**  ·  `Cochain[G,n,coeff] ∋ c : Gⁿ → A`

A function on ordered n-tuples with values in the declared coefficient group. Fix its action and additive or multiplicative convention. Normalization gives the neutral value whenever an input is the identity.

### Coboundary

**Source**  ·  `δc`

In additive notation on g₁,…,gₙ₊₁ take g₁ acting on c of the tail, add the n terms merging gᵢgᵢ₊₁ with signs (−1)ⁱ, then (−1)ⁿ⁺¹ times c of the first n inputs. A cochain of this form is a coboundary.

### Cocycle

**Spec**  ·  `Cocycle[G,n,coeff] = normalized c with δc=0`

A closed cochain, using 1 for multiplicative coefficients. Closure alone leaves its class undecided. For C76 on Q₈×C₂ the sign is (−1) raised to sX(g)X(h)Y(k)E(l), with X,Y unsigned displacement bits and E the extra bit.

### Class

**Spec**  ·  `Class[G,n] ∋ [c]`

Cocycles modulo coboundaries with the coefficients fixed. Equality can be witnessed by a lower-degree b satisfying c−c′=δb. To prove inequivalence supply a separating invariant or complete reduction.

### Trivialization

**Spec**  ·  `Trivialization[restriction]`

An explicit lower-degree cochain whose coboundary is the restricted cocycle. Specify the restriction map. A local trivialization need not extend globally.

### Realization

**Spec**  ·  `Realization[tag,relations,dimension]`

An assignment of concrete objects to symbols satisfying every required relation, with field, dimension, frame and allowed phases fixed. A Pauli realization uses phase-consistent Pauli words. A central one requires the specified scalar commutators. A unitary one enforces the given operator equations.

### Lift of an operation

**Source**  ·  `representative above a quotient action`

An operation with enough information to recover the underlying phase or sign convention. Equal sampled channels can have different controlled lifts. State the relations a simultaneous lift must satisfy.

### Quantum state

**Design**  ·  `ψ with ‖ψ‖=1 or ρ≥0 with Tr ρ=1`

In a finite complex realization a pure preparation is a unit ray and a mixed preparation is a positive density operator. Relative phase matters when amplitudes meet. Preparation access must be granted.

### Amplitude and branch

**Design**  ·  `αⱼ ∈ ℂ and its labeled alternative j`

An amplitude contributes to a coherent sum. The squared norm gives branch probability in the specified measurement model. A branch carries its outcome label, surviving state and environment mark.

### Environment mark

**Source**  ·  `mⱼ attached to alternative j`

A retained record of which path occurred. Equal marks allow coherent contributions under the specified wiring. Orthogonal marks remove their cross term. Discarding the mark later does not restore it.

### Wiring

**Spec**  ·  `Wiring[cut,orientation]`

A typed connection of compatible endpoints, including forward and dual directions, a boundary cut and the order of contractions. A cut separates the retained ports from those closed or returned.

### cup

**Design**  ·  `cup(frame) → paired preparation`

Suggested convention for a forward space and its dual. Prepare Σᵢ eᵢ⊗eᵢ* in a specified orthonormal frame, divided by √d for a unit pair in dimension d. Record the normalization explicitly.

### cap

**Design**  ·  `cap(pair, frame) → contraction`

Use the corresponding dual evaluation or adjoint of the prepared cup with the agreed scale. For a physical projection keep its success probability and define the rejected branch.

### wire

**Design**  ·  `wire(output, input)`

Connect compatible endpoints in the selected orientation. Check types, duals, ownership and availability. Routing one system into two independent consumers needs a separate implementation.

### tensor

**Design**  ·  `tensor(A,B) = A ⊗ B`

Form the specified tensor product of systems, states or maps, preserving factor order and scalar field. This describes composition in the model. It does not schedule concurrent commands.

### superpose

**Design**  ·  `superpose((αⱼ,ψⱼ)ⱼ) ∝ Σⱼ αⱼψⱼ`

Combine alternatives in a common space and phase convention with coherent access. A normalized output requires a nonzero norm and a valid preparation. A zero sum can represent an impossible branch.

### sample

**Design**  ·  `sample({pⱼ}) → classical label j`

Draw according to nonnegative weights summing to one. Record any conditioning and retained branch state. A classical mixture averages probabilities. Coherent composition sums compatible amplitudes before squaring.

### Instrument

**Spec**  ·  `Instrument[ports,environment] = {𝓘ⱼ}ⱼ`

A family of completely positive outcome maps whose sum is trace preserving for a total experiment. An outcome gives probability Tr 𝓘ⱼ(ρ) and, for positive mass, conditional state 𝓘ⱼ(ρ)/Tr 𝓘ⱼ(ρ).

### measure

**Design**  ·  `measure(instrument, state) → outcome and surviving system`

Apply the designated instrument, expose only authorized outputs and account for the state change. An outcome distribution alone leaves the post-measurement state unspecified.

### Return

**Spec**  ·  `Return[access,marking]`

The data, systems and environmental records supplied back after an interaction, including which alternatives remain coherent and what can be retried. Sampled access, signed endpoint access and coherent wiring have different powers.

### inverse

**Design**  ·  `inverse(U) on the declared image`

Use an authorized inverse with its required auxiliary data. A unitary inverse is U*. A projection with a discarded branch generally has no such inverse. Verify the domain, retained environment and restoration law.

### Channel

**Spec**  ·  `ρ ↦ Σⱼ KⱼρKⱼ*`

A finite quantum channel uses Σⱼ Kⱼ*Kⱼ=I. A partial outcome uses ≤I and a verified complement. A finite classical channel has nonnegative rows summing to one. A stochastic quotient must preserve mass into every retained class.

### Cone and geometry

**Source**  ·  `ordered positive model with height h and radius r`

For the normalized two-direction matrix with eigenvalues (1−h±r)/2, positivity requires r≤1−h with r≥0. The CLOCK exterior convention uses 0<1−h≤r≤1. They meet at r=1−h where admissible. Metric, curvature and physical interpretation require additional assumptions.

Sources  ·  [v8 wiring](../../obelisk-v8/SPEC.md#L88)  ·  [v8 realization classes](../../obelisk-v8/SPEC.md#L153)  ·  [Blueprint semantics](../blueprint-01a288cc/semantics/README.md#L7)

## 08. Computation and resources

A cost has a unit, an allowed machine, free operations and a quantified task. The same function can have different acquisition, construction, storage and decision costs.

### Resource model

**Design**  ·  `free operations, paid operations, machine, budget, units`

Specify sharing, scratch restoration, available reads, precision and uniformity. Report bits, contacts, gates, depth, time, live scratch, copies and error separately where relevant.

### AffineBank

**Spec**  ·  `AffineBank[X] ∋ V = available Boolean wires`

Aff(V) consists of constants XORed with finite subsets of the available readings on one input. In this model constants, XOR and reuse are free. V here denotes a bank, distinct from the comparison row space.

### Paid crossing

**Derived**  ·  `B(xA,yZ)=xy when B(A,Z)=1`

With input-dependent operands on available transverse axes, a pairing computes one Boolean product. The cost model charges one change gate. Forming the operands and making them available must be justified.

### GateDAG

**Spec**  ·  `GateDAG[X] = ordered gates and output masks`

A directed acyclic graph. Each paid gate multiplies two affine combinations of earlier wires and appends the result to the shared bank. Count a reused gate once. Depth counts the longest dependency path under the chosen convention.

### build

**Spec**  ·  `build(V,T,k)`

One shared DAG with at most k paid gates produces every target in T. At zero require T⊆Aff(V). Otherwise choose a,b∈Aff(V), append ab and recurse with k−1. Refuting the existence claim requires covering every allowed choice.

### Encoder

**Design**  ·  `E : X → {0,1}ʷ`

A program forming transmitted bits, plus a decoder on its image when required. Having few answer classes bounds raw information. It does not guarantee a cheap implementation of the encoder.

### encode

**Spec**  ·  `encode(V,f,w,k)`

Build at most w output bits in a common DAG of cost at most k and show that they recover f. In this model the final decoder is free. A failed proposed encoder only refutes that one proposal.

### Formation cost

**Source**  ·  `J_w(f) = min{k ∣ encode(V,f,w,k)}`

For positive width and the stated Boolean resources, J₁ gives scalar multiplicative complexity. Forwarding all n input bits at width n gives zero paid gates with a free decoder. A tight minimum needs both an implementation and an exclusion below it.

### Opposite-pair uncertainty

**Source**  ·  `uniform draw from x,y with f(x)≠f(y)`

A colliding record leaves one bit of conditional uncertainty on that pair. A separating record leaves zero. Taking the worst over opposite pairs tests exact recovery of a nonconstant target.

### Decision language

**Source**  ·  `L ⊆ Σ*`

A set of finite strings under a fixed encoding. The target is membership. State how malformed inputs are treated. This use of language denotes a decision problem.

### decide

**Spec**  ·  `decide(L,t)`

One uniform algorithm halts with the correct membership bit on every required input within t(n) at length n. Charge encoding, sensing, choice, control and decoding that the machine must actually perform.

### P, NP and coNP

**Source**  ·  `classes of decision languages`

P has a deterministic polynomial-time decider. NP has one polynomial-time verifier and a polynomial witness-length bound, with acceptance for some witness exactly on yes instances. coNP consists of complements of NP languages. A finite gate count alone decides no class separation.

### Eventual blindness

**Source**  ·  `q ⟂∞ d ⇔ ∃N_q ∀n≥N_q, q(xₙ)=q(yₙ)`

For a sequence d of pairs and a family of tests, allow a separate threshold for every fixed test. The project’s separation criterion requires opposite SAT answers along the sequence. No such sequence is supplied here.

### Chart and moment

**Source**  ·  `coordinates, labeling, accepted set, weights`

A chart fixes how abstract data are represented. A moment sums or averages products of selected coordinates under a declared weight rule. State how repeated indices, normalization, signs and modulus are handled.

### Lift

**Spec**  ·  `Lift[chart,H] ∋ J+XKᵀ`

For a linear first equation supply a particular solution J and full kernel basis K in common coordinates. X is the unknown correction shared by all tests in a case. This is a linear solution family, separate from phase lifts.

### Shared obstruction

**Source**  ·  `M=[[D,B],[Bᵀ,N]]`

A necessary common-lift condition for each test and every binary sum of tests is rank(M)≤2 rank([Bᵀ,N]). Here D,B,N are moment blocks. Violation rules out the supplied shared lift. Passing leaves feasibility open.

### Walsh

**Spec**  ·  `Walsh[normalization,modulus]`

For a Boolean f one convention is W(u)=Σₓ(−1)^(f(x)⊕u·x). Record complement, scaling, finite differences, modulus and correction terms before inferring moment parity. A truncated spectrum can lose higher-order information.

### Tensor

**Spec**  ·  `Tensor[𝔽₂,n,3] ∋ G`

An order-three array defining a trilinear form on n binary coordinates. In the trace task it is symmetric and includes repeated indices. This names data, distinct from the tensor-product operation.

### Trace iteration

**Derived**  ·  `H(x∗y,z)=G(x,y,z), Lₓy=x∗y`

With fixed nonsingular symmetric H solve for the unique product. Replace G by (x,y,z)↦Tr(LₓLᵧL_z) over 𝔽₂. The radical consists of x with every G(x,y,z)=0. Its dimension is n minus the rank of flattened slices.

### Obstruction

**Spec**  ·  `Obstruction[goal,scope]`

A violated necessary condition, a witness ruling out a candidate or an exhaustive exclusion. State the covered class explicitly. A failed chart cannot rule out other charts without a coverage proof.

Sources  ·  [v8 cost](../../obelisk-v8/SPEC.md#L119)  ·  [Force and complexity](../force-complexity-01a288cc/README.md#L8)  ·  [Shared gate cost](../blueprint-01a288cc/cost.md#L1)  ·  [v8 realization classes](../../obelisk-v8/SPEC.md#L153)

## 09. Evidence and quantitative claims

A claim specifies its quantifiers. Evidence states which of them a checker has discharged. Unknown, infeasible and refuted describe different situations.

### Judgment

**Spec**  ·  `prove / refute / check goal by certificate`

A request to establish a proposition, establish its negation or validate supplied evidence. The nine v8 goal forms are recover, reuse, least, realize, separate, build, encode, decide and bound. Requests such as derive, need and minimize also occur in the blueprint.

### Evidence

**Spec**  ·  `Evidence[M,goal]`

Typed support for a particular claim in a particular model. It may be a derivation, executable witness with a correctness proof, counterexample or exhaustive computation with a coverage check.

### Certificate

**Spec**  ·  `cert kind(fields…)`

Bind model, input digest, hypotheses, menu, quantifiers, claim, checker and any uncovered frontier. The checker validates the claim against those inputs. A digest binds serialized bytes. A receipt records what was run.

### Verdict

**Spec**  ·  `proved / refuted / unknown`

Proved requires sufficient positive evidence. Refuted requires a counterexample to a universal claim or exclusion of all choices for an existence claim. Missing coverage, timeout and insufficient precision leave the result unknown. An empty observed fibre is infeasible.

### realize

**Spec**  ·  `realize(tag,T)`

Exhibit a realization of target relations T in the stated class, with a checked assignment and all side conditions. For an impossibility result quantify over the full permitted class, dimension and phase freedoms.

### separate

**Design**  ·  `separate(menu,worlds)`

Declare the success criterion for the specified goal. For deterministic identification require an allowed experiment whose observed transcript distinguishes every required pair. For distributional separation a difference in output laws can suffice. Distinct laws need not identify a world in one trial.

### bound

**Spec**  ·  `bound(quantity,relation,endpoint)`

Prove a named comparison in specified units, normalization, domain and quantifiers. A sharp maximum needs an upper proof and an attaining example. A supremum can instead require a converging family of lower witnesses.

### Exact scalar

**Spec**  ·  `rational, Gaussian rational or certified algebraic value`

Use a reduced numerator with positive denominator, an exact pair of rationals for a complex value or an isolating interval with its algebraic equation. Transcendental quantities require certified enclosures and remainder control. Overlap alone leaves strict inequalities unresolved.

### Positive operator

**Source**  ·  `A=A* and v*Av≥0 for every v`

A Gram factorization A=C*C certifies positivity. A* is the conjugate transpose. The ordinary trace sums diagonal entries. τ(A)=Tr(A)/d is the normalized trace in dimension d. Keep these normalizations distinct.

### Clifford word

**Source**  ·  `γᵢ₁…γᵢₖ in an ordered frame`

Generators in the declared Euclidean frame square to identity and anticommute at distinct indices. Reduced length k gives degree. Even words have even k. N multiplies the degree-k component by k.

### heat

**Design**  ·  `heat(ρ,X) = Σₖ ρᵏ Xₖ`

Suggested multiplier convention for the specified operation on a graded expansion X=ΣₖXₖ. A semigroup time t corresponds to ρ=exp(−t). A norm bound must identify the parameter convention, frame, input class and range.

### Schatten norm

**Source**  ·  `‖X‖ₚ = τ((X*X)^(p/2))^(1/p)`

The normalized finite-p convention for p≥1. The ordinary Hilbert–Schmidt norm uses the unnormalized trace at p=2. A bound from one norm to another is a statement over the entire admitted input class.

### Entropy deficit

**Source**  ·  `Entτ(A)=τ(A log A)−τ(A)log τ(A)`

For A positive use natural logarithms and 0 log 0=0. In the amplitude problem compare Entτ(X²) with τ(X N(X)) for even self-adjoint X. A definition of this goal does not prove its universal bound.

### Analytic instance

**Spec**  ·  `domain, quantity, normalizations, hypotheses and coverage`

Harper uses opposite-parity isometries and a sum of squared Hilbert–Schmidt norms. PHASE counts allowed odd completions under fixed mode and leakage constraints. ASYMPTOTE uses normalized even trace powers. Parity Wyner concerns common information under a parity bias. Each is an indexed problem, with its parameters and restrictions in layer 5.

Sources  ·  [v8 grammar and types](../../obelisk-v8/SPEC.md#L9)  ·  [v8 analytic contracts](../../obelisk-v8/SPEC.md#L160)  ·  [Lean kernel](../../obelisk-v8/lean/V8Core.lean#L11)  ·  [Compiler records](../blueprint-01a288cc/implementation.md#L1)

## 10. The executable subset

These are JSON requests to the Rust bootstrap. The mathematical signatures elsewhere describe meanings and obligations. They are not a general parser.

### otherness

**Rust**  ·  `d, r, q, turns`

d lists at most 64 packed rows of a symmetric zero-diagonal D with bit j for column j. r and q list record and target on a common case domain, supplied separately from d. turns contains independent [actor,target] queries in basis coordinates. Outputs include basis, probes, row coordinates, [pairing,successor], collision, minimum extra labels and bits, repair and decoder triples.

### quotient

**Rust**  ·  `table, labels`

Give a nonempty rectangular state-by-action successor table and a reported label per column. The result describes a canonical greatest proper congruence or null if none exists. This finite engine expects total deterministic transitions.

### c76_wiring

**Rust**  ·  `fixed experiment`

The WX then XY experiment enumerates 32 draws and four combinations of two wirings. It reports branch matrices and exact rational probabilities under specified phase and mixing settings. It is one prescribed experiment.

### shared_lift

**Rust**  ·  `raw, cases`

raw gives the top-block size. Each case holds 1–16 symmetric packed test matrices, up to 64 rows in common coordinates. Result masks select nonempty sums of tests. A failed rank bound rules out that common correction only.

### trace_r

**Rust**  ·  `h, g, depth`

h is an invertible packed symmetric matrix of dimension 1–64. g[i][j] packs the third index of a symmetric cubic. Depth 1–32 requests trace iterations. A matching invariant does not certify equivalence of the inputs.

Sources  ·  [Rust commands](../../obelisk-v8/README.md#L14)  ·  [Rust inputs](../../obelisk-v8/rust/crates/obelisk-cli/src/main.rs#L21)  ·  [Rust row space](../../obelisk-v8/rust/crates/obelisk-core/src/otherness.rs#L9)

## 11. Reading and using a program

The blueprint includes requests outside the nine v8 proof goals. Their meaning depends on which model is imported and what the reader can access.

### evaluate

**Design**  ·  `evaluate(expression, valuation)`

Compute a pure expression in its named model. Require a finite evaluation procedure or keep the result symbolic. Return its value together with the model and any promised evidence.

### determine

**Source**  ·  `determine(record, target)`

The blueprint’s global information question. It is recover(record,target) for a total functional target. For a particular observed code use the occupied-fibre force test.

### need

**Source**  ·  `need(interface, question)`

Ask whether an existing record already determines the new question throughout the reachable domain. A successful answer gives a decoder. The request grants no new action and cannot restore discarded information.

### Boundary comparison

**Source**  ·  `compare(interface, x, y)`

The signed prototype tests equality of current and future views under its permitted menu. It can return a separating continuation. This is a different signature from compare(u,v) in the recursive fragment.

### execute

**Design**  ·  `execute(interface, initial, commands)`

Start from an admitted preparation. Process requests in temporal order, recording legal updates, exposed observations and declared refusal behavior. In a nondeterministic model a single trace also requires outcomes or a selector.

### minimize

**Design**  ·  `minimize(interface, resource model)`

Select an admissible implementation optimizing a named quantity under a specified ordering and fidelity. State whether other resources are constrained, ignored or jointly optimized. Incomparable optima may form a set.

### Availability

**Design**  ·  `what a named reader can access at a stage`

A value may exist mathematically, be representable as a term, be physically present or be visible to an actor. To consume it at this stage require the specific availability promised by the operation. A vanished intermediate cannot be reused by naming it.

### Independent copy

**Design**  ·  `new occupant or independent experimental trial`

A second reference to one value remains an alias. A new occupant requires allocation or preparation, and a statistically independent trial also needs the specified joint law. Interference between alternatives requires a different contract.

### History as a question

**Derived**  ·  `h ↦ (t ↦ view(ht))`

Every admitted history in a deterministic interface defines a question of its continuations. Its answer profile is a predictive state. Realizing this question in the recursive D grammar requires a representation theorem for that family. Equality of predictive states can identify many histories.

### Recursive generation

**Design**  ·  `t₀ given, tₙ₊₁ = G(tₙ, available replies)`

A rule for generating new terms can be defined once G and its access are supplied. The grammar enumerates possibilities. Actually choosing G, scheduling evaluations, recording events and proving that profiles preserve the requested past are distinct obligations.

Sources  ·  [Blueprint semantics](../blueprint-01a288cc/semantics/README.md#L7)  ·  [Compiler records](../blueprint-01a288cc/implementation.md#L1)  ·  [Blueprint](../blueprint-01a288cc/README.md#L70)  ·  [Rust commands](../../obelisk-v8/README.md#L14)
