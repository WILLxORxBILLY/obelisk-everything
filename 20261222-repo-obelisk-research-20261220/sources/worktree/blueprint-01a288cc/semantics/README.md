# Source language and semantics

**Design decision.** A program says which objects exist in its model, which uses are available, and what must remain answerable. A compiler may choose a smaller representation only after checking those uses. Two occurrences may carry the same value. Replacing both occurrences by one requires a separate argument about participation.

This appendix uses three labels. **Source** identifies existing declarations, contemporary arguments or executable behavior. **Consequence** is a deduction under the stated premises. **Proposal** specifies the language to build. The proposed notation is a specification for implementers. Section 3 describes the existing parser. Section 4 proposes new syntax. Links refer to the supplied workspace. This review inspected the files without rebuilding or replaying them.

## 1. The semantic objects

**Proposal.** Use a typed core with model parameters. Quantities indexed by different models cannot be mixed without an explicit translation. Each declaration has a stable identifier separate from its display name. Identifiers in compiler metadata give no observing power to a program.

| Kind | Meaning | Required separation |
|---|---|---|
| Model M | Carriers, operations, admissible realizations X, hypotheses, declared symmetries | A hypothesis imported by one model never silently becomes a global axiom. |
| Value T[M] | A member of a specified carrier | Equality depends on the carrier. An abstract port may have no decidable equality available to the runner. |
| Occurrence | A position in the source tree or a declared participant in a realization | A repeated reference has a fresh source location but can denote the same participant. Fresh participants require explicit introduction. |
| Handle | An authorized way to designate an occurrence, register or action | A position may exist without a handle available to this actor. |
| Question q | A total reading X → Y on the indicated domain | A formula is syntax, while q is its denotation. A reading which may fail needs a result type carrying the failure or a permission predicate. |
| Record R | A joint reading X → Z available to a named reader | Joint access, independent trials and alternative observations are different resources. |
| Action a | An allowed predicate and transition on a state | A state update differs from a mathematical function used only to describe a value. |
| History | Actual occurrences and decisions in execution order | An expression tree alone does not certify which actions ran. |
| Interface I | Domain, initial states, permitted commands, observable output, refusals, timing, contexts, provenance requirements and costs | An unrestricted term equality and agreement under I are separate judgments. |
| Policy | A rule selecting a command from the information available at that step | A set of possible actions, the selection rule and an obligation to fire are separate inputs. |

A **formulation** fixes these choices for a target. A **derivation** is one justified construction within that formulation. Translating two answers does not by itself translate their costs, internal witnesses, or histories.

## 2. Four source calculi and their bridges

### 2.1 Port expressions

**Source.** [One.lean](../../forcing/axiom/One.lean#L9) takes one type P and a table H on three ports. The visible operation is S(a,b,z) = z when a = b and H(a,b,z) otherwise. The raw diagonal is unused. [Axiom.lean](../../forcing/axiom/Axiom.lean#L14) is the historical candidate sentence. Import that declaration as a whole, including both orders of the anchors, the sampled ports and the pull and push terms.

The following is its equivalent compact form, with f and g abbreviating the two ordered choices at each anchor pair. For a ≠ b and a ≠ c, for every f at (a,b), g at (a,c), admitted samples p,q and all x,y,z,

~~~text
f(S(x,y,g(pull(a,b,p,z)))) = S(f(x), f(y), push(a,b,q,z))
    iff  b = c or z = a
~~~

Here a sample u is b, or u ≠ a and u = S(t,f(t),g(b)) for some t different from a,b. For u = b both pull and push return z. Otherwise put j = S(b,u,a). Pull is S(a,b,S(a,j,z)) and push is S(a,j,S(a,b,z)). The source equivalence is [axiom_iff](../../forcing/axiom/Axiom.lean#L25). Checking only p = q = b omits the other samples. A port table declaration by itself supplies no law witness.

[Terms.lean](../../forcing/execution/Terms.lean#L8) gives the following pure fragment. All three operands can be computed terms.

~~~text
t ::= var(x) | fixed(p) | op(t,t,t)
eval(var(x),ρ)       = ρ(x)
eval(fixed(p),ρ)     = p
eval(op(u,v,w),ρ)    = S(eval(u,ρ), eval(v,ρ), eval(w,ρ))
~~~

Syntactic substitution commutes with evaluation. That statement concerns values. The resulting execution can duplicate an occurrence or alter the work. In the law-bearing model, anchor symmetry and repeated identical exchanges follow from [Law.twice and Law.sym](../../forcing/axiom/One.lean#L59). A distinct frame i,o,e is additional. With it the historical argument [forces an infinite carrier](../../forcing/axiom/README.md#L59). Treat a finite display of four names as an observation or a proved abstraction for a specified domain.

**Source.** The historical [register machine](../../forcing/duplication/Threshold.lean#L16) permits wire permutations, fixed-anchor exchanges, live updates and sequencing. A live instruction at reference a, control r and target t requires a in the licensed set A and r ≠ t. Only wire t changes, to S(a,v[r],v[t]). An implementation must account for preparation of all constants.

For a finite set of inputs, the [clean realization](../../forcing/execution/Capacity.lean#L45) uses distinct i,o,e, a law witness, at least one allowed live reference, the inputs, three reusable wires initially i,o,e, a target initially o and a scratch pool initially o. A sufficient scratch count is zero on a leaf and 2 + max of the child counts at an operation. The postcondition keeps every wire except the destination unchanged. This construction provides an upper bound. The minimum may be smaller. Without live control even one preserved input admits only constant clean output under the stated model. The [diagonal argument](../../forcing/execution/Evaluator.lean#L13) separates compiling each term from implementing a single total internal evaluator with one program port and one data port.

**Proposal.** Typecheck terms with an abstract model for proof. Require a concrete evaluation algorithm, a valid treatment of coincident anchors, supported precision and a model translation before issuing executable code. A noncomputable Lean definition can specify the target. An unsupported realization must remain symbolic.

### 2.2 Comparison terms and production

**Source.** [Recursive.Term](../../minimum-recovery/recursive-otherness/Terms.lean#L12) takes atoms in a set U and a binary table D. It builds atom(u) and diff(t,v). At a fixed probe the answer to diff is the XOR of the two answers. For composite probes the original pair function applies the same recursion to both slots. A symmetric table with a silent diagonal extends to a symmetric alternating comparison. On a finite alphabet, if m(t) is the parity vector of leaves, then

~~~text
pair(t,v) = m(t)ᵀ D m(v)       over F₂.
~~~

**Consequence.** Equality of answers at all old atom probes implies equality at all probes formed this way. For a nonempty finite alphabet, the attainable rows form a space of size 2^rank(D). Agreement may be lost if new primitive probes are introduced. A row sum can exist in the completion while no original atom realizes it. The checker must reject an implicit cast from generated question to input occurrence. Require a representative and a proof of the specified agreement if an interface permits such replacement.

**Source.** A different operation in the [production study](../../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/README.md#L21) produces x XOR y on positive comparison and zero otherwise. Its uniqueness uses the specified 256-profile space, symmetry under all ambient comparison automorphisms, productivity, and cyclic cancellation. The study counts 128 equivariant binary operations in that setting. Of those, 56 are productive somewhere. One survives the additional cyclic cancellation equation F(x,F(y,z)) XOR F(y,F(z,x)) XOR F(z,F(x,y)) = 0. This 56 counts binary operations. It supplies no bound on the number of program words. The total operation returns zero in the silent case. A permission rule that disallows the encounter in that case changes the view. Neither rule automatically enacts a production or allocates a new occupant.

### 2.3 Four charges and constraint programs

**Source.** In the fixed v6 four-charge table, chiB(a,b) is true exactly for distinct nonzero charges. The unique silent charge is neutral. Fusion is characterized by XOR of the two response rows. Selecting a quadratic refinement uses a mark t, with outcome true on nonzero a when t is zero or t = a. These are facts about [this table](../../forcing/ChargeRefinements.lean#L14), with [unique marking](../../forcing/ChargeRefinements.lean#L70). They do not follow for every irreflexive graph.

For a pairwise live frame f,t,s and Boolean terminals f,t, [ChargeGate.lean](../../forcing/computation/ChargeGate.lean#L17) uses a wiring relation with four private charges. [Wire](../../forcing/computation/ChargeCircuit.lean#L10) has input, reference and join nodes. For each join, use fresh hidden ports for its own existential constraints. Inputs may be shared when the wiring declares that sharing. On encoded inputs, an output is admitted exactly when it encodes the Boolean NAND of the two child answers. The displayed gate has unique hidden values. Arbitrary constraints need not have that property. The four-hidden-port lower bound is a [separate finite search](../../forcing/computation/README.md#L38) for this network class.

To implement join(x,y) → z, let xy in the next block stand for the requirement chiB(x,y) = true. After verifying the frame, impose exactly these fourteen constraints.

~~~text
sx sy
fb xb tc xc bc
sz sa za ab yd ad bd
~~~

For inputs x = bit(i), y = bit(j), bit(false) = f and bit(true) = t, the unique witness is

~~~text
a = bit(i AND j)      b = if i then s else t
c = if i then f else s
d = if i then bit(NOT j) else s
z = bit(NOT(i AND j))
~~~

**Consequence.** The truth-table construction supplies finite Boolean universality with possible exponential growth. Existential feasibility leaves open how a witness is found, what chooses one if several exist, and whether a machine can keep its inputs intact.

**Source.** A later [translation](../../rust-lean-review-01a288cc/compare-dec12/Comparison.lean#L12) maps a Boolean reference b to i if true and o if false. It maps a join to a port switch over computed terms. In the following equation u and v are already lowered, i,o,e are fixed ports and S is the pure op constructor.

~~~text
flip(w) = S(e,S(w,S(i,S(o,w,i),o),e),i)
join(u,v) ↦ flip(S(u,e,v))
~~~

The two occurrences of w illustrate why naive tree expansion and sharing require separate cost accounting. [clean_bit](../../rust-lean-review-01a288cc/compare-dec12/Comparison.lean#L78) obtains one output under the port machine assumptions. This preserves the encoded Boolean function. It does not identify internal charge assignments with the exchange circuit or bound the cost of arbitrary truth-table compilation.

### 2.4 Signed logical formulas

**Source.** In the [finite signed calculus](../../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L12), a family S of Boolean questions over X supplies the allowed reads.

~~~text
φ ::= bit(b) | read(q ∈ S) | other(φ,φ) | change(φ,φ)
other(a,b)  = XOR(a,b)
change(a,b) = a AND b
~~~

The second equality is the theorem signed_and about conditional signed change. For example, other(no,change(read(q),other(yes,no))) evaluates to the selected branch. It is an equation of pure formulas with total reads. It gives no right to run the unused branch if doing so writes state or uses a destructive test.

**Proposal.** Keep these three requests distinct in the checker.

| Judgment | Exact condition | Success evidence |
|---|---|---|
| Force q = y given R = r | The fibre is inhabited and every x in that fibre has q(x) = y | Feasibility witness plus exclusion of contrary completions |
| Determine q from R | For every admissible x,x′, equal R gives equal q | Decoder on the attained image or a checked functional-dependence proof |
| Derive q from S | Some formula using only S evaluates to q on every admissible x | Explicit formula and evaluation proof, or an existence proof marked as such |

For finite S, [completeness and proof_or_collision](../../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L103) equate derivability with joint determination. Finite support is essential for infinite S. No finite formula reads a spike arbitrarily far out in a stream. [Limit](../../minimum-recovery/calculus/Limit.lean) also separates the expressive power of XOR alone. A budget exhaustion gives an unresolved result. An empty local fibre is infeasible. A proof of existence need not contain executable code for the witness.

The word *signed* also occurs in the integer history and phase calculi. Their signs and this Boolean gate are separate types. The [signed history lookup](../../forcing/frontier/index_check.py#L11) accumulates integer pairs from a five-symbol alphabet. Under the [return interpretation](../../forcing/frontier/README.md) the zero test and count have distinct semantics. Against a, s and bbs give (0,1) and (2,1) and hence counts 1 and 9 under 2α²+β². Recursive disagreement identifies them. The same surface letters cannot decide which program is intended.

## 3. Compatibility with the executable signed fragment

**Source.** The [prototype grammar](../../rust-lean-review-01a288cc/native/ob#L265) already accepts this example.

~~~text
boundary coupled : signed 1
  read sign
  allow together = Z | _ | X
  compare X ~ Z
  need Z | _ | I

boundary split extends coupled
  allow left = Z | _ | I
  compare X ~ Z
  run X -> together left
~~~

Each boundary is compiled with its whole declared menu. An extension inherits the width, reading and previous actions. It does not rerun the parent's queries. The hole is one live value. A context L | _ | R means the combined operation W ↦ LWR. Granting that operation does not independently grant L | _ | I or I | _ | R. A run lists action names in time order. Compare asks about all futures under this boundary. Need asks if a requested reading is determined by the current compact record. It does not grant a new action. An extension that needs extra information cannot reconstruct an erased input by assigning a default bit.

The [word codec](../../rust-lean-review-01a288cc/native/ob#L19) puts cell zero on the left. A source factor is i or an n-cell string in I,X,Z,J,Y. J denotes XZ and Y denotes iXZ. Multiply factors in their written order. The phase exponent p lies in the integers modulo four. For bit masks x,z,u,v,

~~~text
(x,z,p) · (u,v,q) = (x XOR u, z XOR v, p+q+2(z·u) mod 4)
sign(x,z,p) = floor(p/2)
dual(x,z,p) = (z,x,p+2(x·z) mod 4)
~~~

Dot products in these equations are over the binary field. Dropping the additional dual sign changes the result on J. Width in the prototype is 1 through 4096. The [ordinary Swift enumeration](../../rust-lean-review-01a288cc/native/ob#L165) further limits checking to width at most two and at most twelve contexts. The [dual backend](../../rust-lean-review-01a288cc/native/mirror.py#L6) generates finite tables through width three with compare and run commands. Larger dual examples have symbolic pricing only. Site, frame and interfere are separate demonstrations placed before the first boundary.

### Ordinary compact code

**Source.** Write p = 2h + ℓ and b = (x,z,ℓ). Let t be a declared pair L,R and ℓL,ℓR the low phase bits. Define

~~~text
a_t = (zL,xR,ℓL XOR ℓR)
d_t = (xL XOR xR,zL XOR zR,ℓL XOR ℓR)
k_t = sign(LR)
h'  = h XOR k_t XOR (a_t · b)
b'  = b XOR d_t
~~~

Under fixed products, sign readout and total actions, [full_future](../../rust-lean-review-01a288cc/native/Probe.lean#L50) proves exact future equivalence by equality of h and all a_t · b. Store h and evaluations of independent rows. Each evaluation changes by a known constant under each action. The full input space attains 2^(1 + rank) classes. Restricting inputs can lower that cost. A resettable experiment and a stream of destructive reads present different acquisition problems.

**Source with written proof.** With dual, the invariant additionally contains x·z and the linear tests in the span generated by a_t, swap(a_t), P d_t and swap(P d_t), where swap exchanges the two masks and P(x,z,ℓ) = (z,x,0). Counting the possible tuples must account for dependence of the quadratic bit. The [derivation](../../rust-lean-review-01a288cc/native/Results.md#L48) needs up to three actions to separate two inputs. The ordinary one-step proof cannot be reused. Code generation, elimination, parsing and serialization each still need their own correspondence check.

For the full input domain with dual, write R for this enlarged row space, r = dim R, K = R⊥, m = dim K and e = dim(K ∩ ker P). With Q(b) = x·z and B(u,v) = u·Pv, the count is

~~~text
c = 0                 if B is nonzero on K × K
c = 2^(r−m+e)         otherwise
N = 2 (2^(r+1) − c)
~~~

Indeed Q is constant on b+K exactly if Q(u) = B(b,u) for every u in K. Nonzero polarization there rules this out. Otherwise Q is linear on K and vanishes on K ∩ ker P. Symmetry of P makes the range of b ↦ B(b,−) on K the annihilator of that intersection, of dimension m−e. A fraction 2^(−m+e) of all b then solve the equation. The c constant fibres supply only one quadratic answer each. All other fibres supply both. The leading factor two counts h. In the one-cell coupled example, adding dual gives six classes. With x XOR z equal to one, Q must vanish. With x XOR z zero, both Q values occur. Each of those three cases allows either h.

**Consequence.** The signed fragment specializes interfaces with fixed actions. It cannot represent every exchange program. [Orbit](../../rust-lean-review-01a288cc/compare-dec12/Orbit.lean) gives an unbounded progression distinguishable by future returns to one port. Conversely, its finite machine specialization gives precise memory results unavailable from merely counting source terms.

## 4. Proposed typed core

The notation here defines abstract syntax after name resolution. A surface editor may spell the same constructors differently. Accepting the old signed syntax requires elaborating it to these meanings or diagnosing a precise unsupported feature.

~~~text
Model      = (types, operations, domain, hypotheses, symmetries)
Interface  = (model, starts, state, actions, permitted, update, output,
              policy, event_readout, horizon, timing, resource_model)
PortExpr   = var(index) | fixed(port) | op(PortExpr,PortExpr,PortExpr)
Question   = atom(occurrence) | diff(Question,Question)
Formula    = bit(Bool) | read(question_id) | other(Formula,Formula)
           | change(Formula,Formula)
Wire       = input(index) | ref(Bool) | join(Wire,Wire)
SignedTerm = literal(word) | product(SignedTerm,SignedTerm) | dual(SignedTerm)
Action     = named(action_id,arguments)
Request    = evaluate(expression) | force(record,value,target)
           | determine(record,target) | derive(read_family,target)
           | compare(interface,x,y) | need(interface,question)
           | execute(interface,initial,commands) | minimize(interface,resource_model)
           | build(read_bank,target_bank,budget)
           | encode(read_bank,target,width,budget) | decide(language,time_bound)
~~~

### Static checks

**Proposal.** Let M denote the model, Γ its typed environment, H the available handles, and I the interface. A judgment M,Γ ⊢ t : T concerns a pure term. An action request additionally requires I,H ⊢ a selectable. Only a successful execution step appends an event. Apply the following rules recursively.

| Constructor or request | Conditions and meaning |
|---|---|
| var, fixed, op | Variables have their declared P type. Constants belong to that same model. Three arguments of P yield P. No automatic coercion from charge, question profile or signed word. |
| atom, diff | The atom occurrence belongs to U. Both children share D and probe semantics. They return a profile. Recursive evaluation is permitted when the declared test extends to such probes. |
| read, other, change | A read belongs to S, returns Bool and is jointly available on the stated X. A profile needs a designated probe to yield a bit. Both binary children return Bool on that X. In a changing world each read must refer to the same snapshot, or carry an explicit transition and order. |
| input, ref, join | Index belongs to the declared Boolean terminals. Require a live frame of charges. Instantiate each private binding freshly. Sharing a terminal across joins is distinct from sharing the private witnesses. |
| product, dual | Operands use a common width, phase lift and cell convention. Dual as an available action needs a menu declaration. |
| force, determine, derive | Target and reads agree on the domain. Supply the quantifier class of legal completions. Restrict the desired output to a bit for the signed Boolean calculus. |
| compare, need | Use a specific interface version. A separating word may use only its available actions. For need, the new target must have a specified meaning on every reachable source state even if the old record cannot compute it. |
| execute | Initial state belongs to starts. A syntactically authorized command may still be refused by the current state. An unavailable handle fails before the request is issued. |
| build, encode, decide | Use [the shared circuit rules](../cost.md). Build requires all outputs from one bank, encode allows a free final decoder at a declared positive width, and decide requires a uniform algorithm. |
| minimize | Name the quantity to optimize, admissible implementation class, included costs, free resources and required fidelity. An attainable implementation proves only an upper bound until matched by a lower bound. |

A source path identifies a syntax occurrence. Participant identity is a separate model parameter. For example diff(atom(u),atom(u)) uses two leaf occurrences and one referenced participant. Declaring u,v as distinct participants with identical rows uses two participants. An implementation that interns rows can still keep two occurrence handles. A count alone cannot select a member. A term with a missing representative, an unauthorized handle or an invalid model cast fails elaboration.

### A finite deterministic step

**Source.** The [component interface](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L49) exposes outputs and permissions with a refused action leaving the state unchanged. Networks exchange previous-step views. Its [instantaneous feedback counterexample](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L281) prevents a silent switch to simultaneous fixed-point semantics.

**Proposal.** Normalize a finite deterministic program to an explicit nonempty domain, initial subset, action alphabet, output function o, enable predicate L and totalized transition δ. Compute the reachable subset, including the initial states. Commands may be issued from the interface alphabet. Distinguish an unrecognized command, a request outside the caller's authority and a recognized refused request.

~~~text
view(s)   = (o(s), a ↦ L(s,a))
δ(s,a)    = update(s,a) if L(s,a), otherwise s
run(s,[]) = s
run(s,a :: w) = run(δ(s,a),w)
~~~

An autonomous policy can use only its declared view, local memory and admitted external inputs. Include policy memory, retained randomness and clock state in the model when they influence behavior. A hidden register used to decide the next act belongs to the closed machine even if unavailable to the observer. If a policy can see additional information, either preserve its private interface or include it in the machine before minimizing. Unspecified choice yields a relation of possibilities. Selecting the first serialized branch adds a policy. The deterministic quotient proof does not cover stochastic or nondeterministic steps without a separate argument.

A request for a history predicate requires an initial monitor state and update or a proof that the existing record determines the predicate. An observable event label, refusal, duration or contribution to cost must be included whenever the caller can inspect it. A stored event trace is additional memory. A final-state equality cannot justify an event claim. A bounded horizon requires a remaining-depth convention, and a free clock must be declared. Prefixes outside the horizon cannot serve as counterexamples to a bounded claim.

### Anonymous participation

**Source.** In [Reconstruction.turn](../../participation-trace/reconstruction/Reconstruction.lean#L24), actor a acts on recipient b only if D(a,b) is true. Toggle each edge b–j, j different from b, by D(a,j) and keep symmetry and the silent diagonal. For an actor connected to two equal-profile leaves A,B, initially with no other contacts, either choice creates the same triangle.

| Required output | Result |
|---|---|
| Present row for A and B before the move | One shared value suffices. |
| Participant count | Two occupants remain even while their roles agree. |
| Graph after the promised move from C to either leaf | One resulting graph, independent of the choice. |
| Identity of the tracked recipient from that graph | Impossible. One extra bit distinguishes the two alternatives. |
| Identity with a third neighbor D of C | The resulting tracked edge sets differ. Without correspondence of the labels the two anonymous outcomes are still isomorphic for the symmetric leaves. |
| Unique choice before execution | A selector using only the anonymous graph cannot select either endpoint of this symmetric pair. |

[Earlier split and preservation tests](../../participation-trace/exhaustion/Roles.lean#L55), [third-neighbor criterion](../../participation-trace/implicit/Trace.lean#L99), [anonymous selector](../../participation-trace/selector/README.md#L17) and [later decoder statements](../../encounter-bridge/Silence.lean#L75) address these separate targets.

**Consequence.** For a deterministic equivariant individual-move selector using just the graph, a transposition of equal-row participants fixes the input. The selected directed move must be fixed by that transposition. Neither participant can be one of its endpoints. Their rows therefore remain equal, so the argument repeats by induction. An externally supplied selection, a simultaneous update and a unique outcome given a promised action are distinct contracts. The system cannot obtain a unique actor by sorting private IDs.

## 5. Translation and acceptance rules

**Proposal.** Every optimization records the old and new interface identifiers, state map, translated commands and observations, initialization relation, excluded contexts, and cost conventions. Require the following checks on every covered state. Use a proof for an unbounded domain, or a complete finite enumeration with validated domain closure.

1. **Initialization.** Map every admitted source preparation to its intended target preparation. If claiming equivalence of available behaviors in both directions, cover target preparations as well.
2. **View.** Equal encoded states give equal required outputs and permissions. A claimed history or decision is a required output. Include data needed by any remaining controller.
3. **Transition.** For a one-step implementation h, check h(δ(s,a)) = δ′(h(s),a′). For multi-step lowering define the command expansion and its completion, intermediate visibility, failure behavior and scratch restoration. Check commutation at each visible boundary.
4. **Context.** Restrict environments to the declared reads, commands, timing and composition. Exposing the original operand or adding a new action invalidates the proof unless the extension passes the same test.
5. **Optimality.** For ordinary finite deterministic future equality, refine the partition by view and successor classes until stable. A view mismatch distinguishes immediately. Otherwise propagate a separating suffix through a predecessor command. For minimality, show each emitted state is attained and every distinct pair has a separator. A candidate with more states can be correct yet nonminimal.
6. **Reversibility.** For an all-words deterministic finite action model with permutation implementation, each action on future classes must be injective. Sufficiency uses the quotient itself. For necessity, repeated uses of a permutation eventually return every hidden state. If two classes merged after one action, applying the same action through that return followed by a separating suffix would contradict the assumed merger. Finite horizons, supplied garbage space per step, resets and open environments change the claim.
7. **Price.** State the units. [PanelCost](../../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L72) prices paid change gates in a shared encoder with a free final decoder. Its minimum theorem uses width at least one. A gate count cannot stand in for physical contacts, retained bits, number of ports or the cost of a uniform search algorithm.

### Conformance cases for the implementation

These are specification tests with expected results. Execution remains to be checked.

| Input or attempted rewrite | Expected behavior |
|---|---|
| Apply S(a,a,x) | Return x regardless of the raw diagonal of H. |
| Claim a finite table with three distinct ports satisfies the full historical axiom | Reject the inconsistent assumptions or require a corrected weaker model. |
| Evaluate two identical diff leaves | Return zero profile. Preserve the two syntax occurrences for a provenance-sensitive target. |
| Replace a role with two occupants by one occupied position | Reject if the legal moves or promised resulting graph change. |
| Compile an XOR-only signed formula for independent Boolean AND | Reject. Every XOR-only result is affine and AND has odd parity over the four inputs. |
| Assert a forced bit on an impossible partial assignment | Report infeasible. A solver timeout instead leaves feasibility unresolved. |
| Query X and Z in the coupled menu above | Equal under that menu. The split extension separates them via left. |
| Substitute J for −J in an ordinary channel, then request coherent control | The ordinary channel may agree. Require a supplied lift before admitting the controlled comparison. [Exact distinction](../../rust-lean-review-01a288cc/native/README.md#L82) |
| Replace bbs by s under signed returns | Reject. Counts differ even though the recursive profiles agree. |
| Serialize a successful positive-production tree | Accept the cited result-and-leaf equivalence only under its [production assumptions](../../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/balance/compass/correspondence/availability/README.md). Recheck depth, intermediate availability and events. |
| Replace two program blocks with equal current commutator replies inside arbitrary surrounding blocks | Require contextual agreement. [The orientation witness](../../rust-lean-review-01a288cc/silence/README.md) refutes the shortcut. |
| Preserve just the final graph and claim a unique anonymous cause | Reject when either recipient produces the same triangle. |

The central invariant is that every retained record must answer the questions its authorized users can actually pose, including any newly enabled by future execution. A substitution is valid only in the contexts covered by its proof.
