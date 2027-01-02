# Obelisk · The language and the continuing expression

**Third pass · 20 December 2026 · Private design recommendation**

[Interactive edition](index.html) · [Decisions](Decisions.md) · [Release theorem](Release.md) · [Graph](Graph.md) · [Historical repairs](Repairs.md) · [Evidence boundaries](Coverage.md) · [Checks](Checks.md)

## 01  The decision

**Build a language in which a continuing expression computes what it can say, decides what to ask under a stated rule, and carries forward the state needed for its authorized future.** Preserve the history of how it got there separately. The same answer can be reached by two agents, on different evidence, with different rights to transmit it. A correct design can explain all three facts.

Take the smallest example that changed this edition. A question has an answer. A can supply it, B can supply it, or both can. A pooled index reports success in all three situations. Tomorrow the recipient must continue with A offline. The pooled index cannot answer whether B can help. A three-valued ownership record solves that problem for a trusted custodian. Hand that entire record to a reader authorized only to learn whether A can help and the reader also learns, in some cases, whether B can help.

There is no single public label of **any size** that both answers the two separate questions and limits each reader to its own answer in this example. The evidence for that statement fits in three rows. The implementation consequence runs through the entire design. Specify the internal state, what an observer can already see, what it must learn, what it may learn, and how the sender can acquire the distinctions in the first place. One field called “memory” cannot do all of those jobs.

| Question | Decision for the first edition | Evidence here |
|---|---|---|
| What runs? | The semantic computation in an expression is executable `.obl`. Use Rust to implement the reader and evaluator, Lean to check precisely bound propositions, and a narrow host to supply authorized events. | [Finite selector](live/Choice.obl), [continued source](live/Restored.obl), [formal projection](proof/Studies.lean) |
| What has identity? | One live expression is one continuing private AI session. Each occurrence, artifact version, equivalence class, proof, authority act and release has its own address. | [Four-owner trial](live/history.json) and [new graph](graph.json) |
| What moves? | An admitted external event can create an opportunity. Compare a permitted menu, resolve conflicts, then commit selected encounters from a common cut. | [Pair counterexample](live/Pair.obl) and [127,384 test rows](live/decision.json) |
| What may be shared? | For the strict profile, emit exactly the requested distinction within each prior view. Check every observable part of the interaction. | [Lean criterion](proof/Release.lean), [62 storage programs](proof/stores) |
| What is permanent? | Keep source, assumptions, state custody, authority, negative results and migration evidence under declared retention rights. Make interruption explicit. | [Recovery trial](live/restore.json) and [99 continuing obligations](Residuals.tsv) |

I would approve this as a **candidate implementation contract**. The historical record does not authorize adopting my objective, disclosure ceiling, persistence policy or all of the compatibility syntax as foundational laws. The numbering in the [decision sheet](Decisions.md) is stable across editions. Earlier reports remain evidence for their own dates. This edition governs my present recommendations wherever they differ.

## 02  How the meanings changed

The original demand that “the dualities emerge” matters because it places the burden on the construction. It gives no preferred coordinate system and no machine that runs itself. Even before a Boolean comparison, someone must identify the two distinguishable ends, what the probe is, what counts as the same reading, and what preparation makes the comparison available. An unknown background cannot silently become zero. The [earlier source reconstruction](../obl-blueprint-20261220/Blueprint.md) preserves the long arc. These are the changes that determine how to interpret it now.

**October.** The [rulings register](joined/rulings.tsv) and [October ontology](/Volumes/Canonicle-Eval-Backup/exports/obelisk-formalization-20261011/ONTOLOGY.md) describe content, how it is expressed relative to a reference, state at an ordered moment, return after disturbance and a particular cone representation. S36–37 make carriage and shared changes relevant to later work. S44–48 separate ordered moments from a time axis and distinguish a theoretical agent from an operating-system agent. S49–51 can fix a unit cone and describe rays inside that account. S52 preserves the difference between approving an encoding and ratifying the theory. Retain those equations under that preparation. A later requirement for a metricless foundation gives no license to derive their radius or angle from a bare distinction.

**November.** The [Claude originals](claude/CLAUDE.md), especially `032cd83c` at lines 4707–4731, assign a Markov step to two expressions meeting. Both can change and still be two. The received meaning can lose its source tag even though the occurrence has provenance. The executor remained open. Two implications survive the later change of architecture. A receiver can continue from a signal without traversing the sender’s history. The current pair can determine a local update only to the extent that all relevant context is present at contact.

**December.** The [authority comparison](../obl-settlement-20261220/authority/Authority.md) records a later Gemini rejection of starting from v4, an explicit identification of the live expression with the AI session, a singular private context, and objections to both a global clock and an assumed first action. An earlier December Claude branch withdraws a proposed wiring rule and the attached turn-as-probe story. The parent places the foundation and the build on different sides of a proof obligation. The receiving channel even labels agent transmissions as user messages. Accordingly the registry must preserve the original speaker, relay, quotation and withdrawal. A v4 confirmed local mechanism may inform a test in this edition. It cannot silently become its execution law.

**The language fork.** The [Grok record](grok/Grok.md) and [Cursor native record](cursor/Cursor.md) share the opening of `41be5f47`. The author commits to programming a language. The next speaker asks about the surface. Counting the two copies as votes for a particular parser would manufacture a decision. Cursor’s longer research trail also distinguishes a link to the work that produced an object, a link to work that used it and a suggestion of related work. Those edges have different consequences when a premise fails.

**The controlling correction.** In [PLAN](/Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T23-54-19-01a29203-e7d8-72b0-a291-3d4eaa6bb09e.jsonl:17079) the author says “Everything that occurs in an expression is .obl.” Read with lines 16627 and 16935, a semantic graph attached to a Python answer is inadequate, and inventing more primitives is unwarranted. A host can supply a witnessed observation, handle a resource or persist an authorized revision. If a selector claims to reason in the language, its selection must be derived there. If a handoff claims to construct a label, the label must be computed from declared inputs. The new programs draw that boundary visibly.

**Authority rule.** Preserve the original utterance and its exact scope, then the interpretation, then evidence for its implications, then the distinct adoption decision. This resolves the most consequential contradictions while preserving contrary hypotheses. When an older report cites this investigation back to it, the circle supplies a provenance link. It adds no independent evidence for a law.

## 03  Language, types and semantics

Use the exact [D7 core](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md). A supplied Boolean probe on a declared domain X has type X → Bit. Two probes combine only after alignment.

~~~text
q ::= input | other(q,q) | change(q,q)
other(p,q)(x)  = p(x) XOR q(x)
change(p,q)(x) = p(x) AND q(x)
recover(R,q)   iff for all x,y in X, R(x)=R(y) implies q(x)=q(y)
~~~

`change` is the paid extension. `recover` is an external judgment. A prover can construct an answer map on attained records or give a counterexample pair. Either is evidence about the relation. Executing the probe, granting its use and acquiring its inputs require their own events.

Keep the [author’s F12](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) tuple intact. I add E as a versioned comparison contract around it. Each implementation claim binds the following fields before comparison.

| Field | Required meaning | Typical silent error |
|---|---|---|
| X | Admissible worlds, order, quantifiers, alignment, encodings, exclusions | Calling success on eight prepared worlds a result on the whole space |
| S | Which probes and constants are actually available to which actor, under what preparation, authority and observation law | Supplying an answer as though it had been discovered |
| T | Desired output, tolerated error, refusal semantics and future observations | A current bit standing in for all futures |
| A | Allowed constructions, effectful actions, invocation and selection profile | Evaluating both arms of an effectful branch |
| C | Construction cost, storage, communication, acquisition, latency and tie policy | Charging a shared subterm twice or treating sensing as free |
| E | Required equality of values, profiles, traces, evidence, cost, continuation or controlled realization | Replacing a signed lift by an equal ordinary channel |

**Give types real force.** A case has an ordered position and an interpretation. A field has a domain, width, owner and preparation. A tuple preserves order and repetition. A finite reading maps cases to values. A query is a requested computation with a target. A reply records the performed observation. A profile is what a specified interface can distinguish. A port is a typed endpoint at which a stated event may participate. An incidence binds a role, direction, question, multiplicity, authority and replies, including refusals. A witness has a precise judgment and dependencies. None of these require a new Boolean primitive.

For `covers(R,T)` compare equal-record rows. Empty domains need an explicit policy, since vacuous coverage does not produce an observation. For `force(R,r,q)` report infeasible if no row matches r, forced if the image is a singleton and free if both bits occur. Retain least supporting rows in declared order. A failure to prove a claim because the backend lacks a feature is a separate result from a checked counterexample. For `derive`, `build` and `reuse`, specify the available construction basis, allowed number of paid nodes, which intermediates can be shared, and which continuations may follow. An exact decoder with unlimited operations can coexist with an impossible zero-product build.

**The finite completeness boundary.** With at least one supplied probe, XOR gives zero and exactly the binary linear span. With AND available and no constant one, every term vanishes at the all-zero input if attained. Conversely, to recognize any attained nonzero pattern, begin with a positive coordinate and intersect with the remaining positive literals. To exclude a coordinate b from a partial indicator t, use `other(t,change(t,b))`. XOR together the disjoint selected indicators. This realizes every fibre-constant target vanishing at zero. With a supplied unit one, even the zero pattern has an indicator. Thus every finite Boolean target recoverable from the bank is constructible, given enough products. If the bank is empty, declare how even a constant can be formed.

An algebraic comparison realizes the paid product when it supplies a zero-annihilating pairing B, a positive pair a,b and the controlled placements xa,yb. Four cases give B(xa,yb)=xy. The [new parametric proof](proof/Repairs.lean) makes these hypotheses explicit. Existence of a positive pair alone gives no apparatus for placing the selected vectors. For pure values, `branch(r,Y,N)` lowers to `N XOR (r AND (Y XOR N))`. If evaluating Y would read private state, consume a grant or mutate an owner, materializing both arms changes the experiment.

## 04  What is written in what

**Choose Rust for the production implementation and Lean 4 for independent semantics and proof checking.** The authored language remains `.obl`. Rust already hosts the [candidate reader and evaluator](../fundamental-9d56c052/rust/src/main.rs). It lets the service control exact integer widths, allocation, error variants, typed identifiers and the commit boundary. Lean can check the separate mathematical statement, expose its assumptions and certify a small checker. Formal alignment with the complete Rust parser and runtime remains work. Python in this study generates cases, constructs finite terms and evaluates independent oracles. It has no authority to silently decide a claimed native result.

| Existing object | Role I would ship or preserve |
|---|---|
| [Frozen Swift reference](/Users/will/Developer/obelisk-core-frozen/README.md) | Preserve its binary, steps and receipts. Differential reference on agreed inputs. |
| [v8 Rust and Lean](/Users/will/Developer/obelisk-v8/README.md) | Four finite engines and five commands for otherness, quotient, wiring and two shared-lift/trace tasks. The [larger specification](/Users/will/Developer/obelisk-v8/SPEC.md) exceeds those commands. |
| [32-word front end](../substrate-29078/Words.md) | Pin bytes, dictionary, syntax and edition. `model` opens historical file scope. A host birth is a separate authorized event. |
| [Owner prototype](../house-29203/network/sovereign/expression.py) | Keep continuable source with its owner. A journal supports recovery and evidence. A database query has no privilege to manufacture a language result. |
| [Proof bridge](../obl-settlement-20261220/bridge/README.md) | The older 224 programs have 3,936 ordered finite translations. The new 62 models have their own binding and proof records. Keep registries separate. |

The compatibility vocabulary is deliberately larger than D7.

~~~text
model port line case word bit read compare
other change branch turn braid produce witness compose
compile enact covers force switch perp cancel derive
reuse reversible build encode decide perp_inf prove refute
~~~

Maintain the [word-by-word dispositions](../obl-settlement-20261220/authority/Residuals.md). For the first release, load immutable UTF-8 source and a locked dependency manifest. Parse to a span-preserving occurrence tree. Resolve ordered cases, declaration scope, types, alignment, access and effect requirements. Lower pure terms to a shared DAG. Assign each judgment an ordinal before optimization. Check resource bounds. Evaluate and issue either a value with witnesses or a typed refusal. Emit the independent finite proposition against the same names and bit order. Check the proof and bind its environment. Only then may a separate review connect that proposition to a historical formulation.

**Example of what a compiler must preserve.** A repeated `other(x,x)` consumes two ordered references to x even though the resulting function is zero. A structural simplifier may share x once, or replace the pure result by a legal zero under a value-only contract. It must preserve provenance occurrences. It may suppress neither of two commissioned measurements on the grounds that their predicted values agree. A rewrite that drops a paid node must also declare whether the contract asks for minimum cost, an upper bound, or exact executed cost.

**Determinism.** The contract is byte equality for a fixed complete input. Bind language and checker versions, transitive source, ordered world bank, external facts and event IDs, pre-state, prior grants, visible menu, law, resource bounds, tie behavior, numeric interpretation, output schema and canonical ordering. Make refusal and counterexample selection deterministic as well. Use exact integers, bits, rational or explicitly specified algebraic data. Preserve raw bytes separately from the semantic result. Index maps by explicit order. Exclude timestamps, paths, hash-map iteration, allocator order and thread completion order from decision fields. Treat a provider response, hardware sample or new observation as external evidence at ingress. Replaying that evidence and predicting the next response are different claims.

A deterministic transition on those inputs stays deterministic by induction over a supplied event sequence. Disjoint commits may commute only after checking shared grants, resource accounting, read/write sets and observable output order. Concurrent noncommuting actions require an authenticated ordering, a recorded unresolved conflict or a proved merge law. A version that omits these inputs cannot honestly promise 100% deterministic replay. The [rank-64 issue and backend mismatches](../obl-blueprint-20261220/implementation/Source-Audit.md) remain release gates. Represent 2⁶⁴ in a wider type or issue a specified refusal before overflowing. Compare full results and failures on independent targets.

**Uniform computation.** The [growable machine proof](../obl-settlement-20261220/machine/Uniform.lean) compiles arbitrary finite binary tape-control tables into Boolean terms. A head, two finite lists with implicit blanks, growth by at most one cell per transition and an authorized step operation supply memory. One-step agreement lifts by induction to every finite prefix and preserves detection of halt at the tested bound. That supplies a uniform simulation under extendible-storage assumptions. A fixed finite evaluator has no such unbounded store. Neither construction entails termination, a physically unlimited device, a complete proof system for arbitrary propositions, or a mechanism that discovers the right question.

## 05  Contact, selection and what actually happens

There are three different functions to implement. The admission law determines what a given pair could do. The choice rule determines which opportunity a receiver will pursue from what it can currently see. The commit rule determines which selected actions occur together. An activated owner can run any of these only in the presence of the relevant inputs. I recommend the following finite law because it can be inspected, refused and replaced without changing D7.

**Ingress.** The first live event is an authorized birth or observed request, possibly a provider call. An accepted grant, assent, observation, revocation, activation or migration can create another cut. No periodic scheduler, idle tick or assumption of spontaneous self-activation is needed. If an agent continues on a standing authorization, record which prior event and still-valid authority permit its next request. With no enabled trigger it performs no new occurrence. A static term has no temporal first step.

**A1.** At one immutable cut the sender holds nonempty support over a declared key space. It may offer a key only if the answer is constant on its support. The grant, receiver assent, aligned port and activity conditions must hold, the price must be affordable, and availability itself must be authorized for disclosure. The public offer reveals the authorized key, readiness and price. Keep the value private until commitment. In a deployment the source computes readiness locally. A trusted test enumerator seeing all columns is an instrumentation choice.

**A2.** For an available key split the receiver’s support T into T₀ and T₁. Reject unproductive offers with an empty side. Rank the rest by the ordered pair (max(|T₀|, |T₁|), price), smaller first. Choose the unique minimum. Abstain and preserve the tied set otherwise. Distinguish no offer from no progress. A different loss function, an appetite for risk or a granted priority gives a different profile. Nothing in XOR determines which objective an agent ought to pursue.

**Commit.** Reserve both current heads and every consumed grant, account and port. Revalidate availability, price, alignment and authorization. Reject overlapping selections in this conservative profile. Apply each admissible disjoint update from the same cut. Restrict the receiver to its matching fibre, debit only committed transfers, record the issued value and produce an immutable successor. Re-evaluate after a commit. Exclude timeouts and side effects from value semantics unless they are explicit observations. With fixed supports except for these strict restrictions, every commit decreases Σ(|T|−1) by at least one. Cascades therefore terminate under that assumption. Unlimited external ingress or newly generated worlds invalidate the bound.

### A small counterexample that fixes the boundary

In [Pair.obl](live/Pair.obl), receiver R has worlds 0,1,2,3. Sender A can supply the low bit at price one and has value one. B could offer the high bit for free. Both split R two against two. Hold A, R and their rights fixed. Vary the status of B and its hidden value.

| B ready | B value | A chosen | Selected next support |
|---|---|---|---|
| No | 1 | Yes | 1, 3 |
| No | 0 | Yes | 1, 3 |
| Yes | 1 | No | 2, 3 |
| Yes | 0 | No | 0, 1 |

The first and third rows have the same A–R inputs with different selections. A decision function of that pair alone is impossible here. The visible menu determines selection without B’s private value. The last two rows show why it cannot also determine the purchased result. With a selection bit, A’s gated contribution is pair-local in this example. All seven native judgments check these distinctions. The two-person Markov encounter survives as a conditional update. A competition among three participants needs the missing information, even if the winning transfer is dyadic.

### The previous 108,000 rows missed a branch

The [earlier trial](../obl-settlement-20261220/runtime/README.md) had two independent binary keys over four worlds. On two surviving worlds every informative split is 1 against 1, on three it is 1 against 2, and on all four each key splits 2 against 2. Thus when two informative offers compete, the worst remaining size always ties. A price-first defect could pass the whole set.

I generated a [native Boolean circuit](live/decision.py) for each finite width using `other` and `change`. It forms readiness, unary cardinality thresholds, the ranking, abstention, debit and next support. A separate set implementation compares all outputs. The two-key regression gives 54,000 no offers, 20,880 no progress, 3,456 ties and 29,664 selections. A second family uses all 255 nonempty subsets of eight worlds, two offered coordinates, three specified sender preparations each and all binary costs and credit. Of 18,360 rows, **1,280 compare unequal worst sizes and 256 select the more expensive answer**. Another 1,024 vary the eight rights and readiness inputs over a fixed support and four source-value combinations.

For example, T = {0,1,3,4}. The low bit splits 2 against 2. The next bit splits 3 against 1. The declared objective buys the low bit even though the other is free. These trials exercise a decision that could previously be silently dropped. They measure neither general optimality nor honesty of the sensor. The circuit computes candidate updates. Reservation and external commitment are still host obligations.

### What could force an action?

An anonymous deterministic selection on a symmetry orbit exists exactly when the symmetries fixing a preparation also fix at least one allowed action. Necessity follows from commuting with those symmetries. For sufficiency choose that action and transport it to each equivalent preparation. The stabilizer condition removes dependence on the transport. A swap exchanging the only two actions defeats a deterministic anonymous singleton. Identifier order would add structure.

The [restricted Palomar construction](../obl-settlement-20261220/foundations/FOUNDATIONS.md) is stronger within its family. On a given ten-port preparation require a common conjunctive degree and neighbor-count law and singleton menus at the first three positions of its own trajectory. The surviving 256 descriptions agree on the reachable continuation. The opening sends are 7→0 and 5→7. Change the premises and rivals reappear. Even a unique allowed act can be left unperformed. A model allowing the same menu and no execution preserves the static facts. Thus the strong implication from static comparison to automatic enactment fails. Intrinsic progress under further motivated assumptions remains a research question.

## 06  What to remember, what to forget, what to release

Keep [F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) as the anchor. F23 and F24 remain withdrawn. For history h and admitted continuation t, define Qₕ(t) as the required future observation, including observable refusals. Histories are mechanically equivalent when their Q functions agree. Since Qₕₐ(t)=Qₕ(at), taking a step is well defined on that equivalence class. Conversely any deterministic sufficient state must separate histories for which some future gives different observations. This proves minimality for the declared interface. A stored realization may retain redundant information.

The [earlier checked-forgetting design](</Users/will/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md>) becomes a compiler check. To merge two states, prove that every admitted request has the same immediate result, the same observable refusal and equivalent successors. On a finite deterministic machine, refine partitions until stable. Store the distinguishing request sequence when the proposed merge fails. A finite deadline changes the refinement horizon. A nondeterministic or stochastic law must state its quantifiers and distributional criterion separately.

**Example with arbitrary length.** On ordered formal slots with alternating binary pairing B, an adjacent positive encounter emits one and replaces (x,y) with (x+y,x). A silent pair emits zero and stays put. Starting with singleton intervals, merge neighbors whenever any comparison across their blocks is positive. At stability retain internal comparison tables and the final cuts. The [guarded-crossing proof](../obl-settlement-20261220/contacts/Theorem.md) shows this is exact for every finite request word. Reachable endpoints expose bases within merged blocks. No internal move can activate a stable cut. This makes the remaining remote rectangles irrelevant together. At seven sites the earlier exhaustive census classified 2,097,152 inputs into 1,771,437 states. The general result is a written argument. A silent swap, another guard or an external query changes the problem.

**What a web of relationships can lose.** In the [62-study linkage construction](../Pass62/Grand62.md) each vertex has a hidden choice between two locally indistinguishable histories. An edge reports the XOR of its endpoints. Along paths these values recover relative choices. On each connected component flipping every choice preserves every edge. Conversely fixing one vertex makes every other choice in that component computable by path XOR, provided the cycle parities are consistent. A requested parity needs an absolute anchor exactly in components containing an odd number of its requested vertices. This is a literal condition for grounding that model. More relative edges inside one component can check consistency without revealing the missing reference. For a meaning graph, label which earlier source or observation actually supplies each anchor.

**Restoring after a question.** In the [RECOVERY investigation](../BlindSpots62/recovery.md) an authorized positive crossing can be undone by two further repetitions. If the observation model permits those replies, a probe can change a preparation, expose a hidden relation and restore the preparation without erasing the transcript. Count all three operations. A different guard can disable the inverse. Distinguish uniqueness of the visible continuation from uniqueness of the actor implementing it.

**Saving state by narrowing the obligation.** On the [97-preparation example](../obl-settlement-20261220/foundations/FOUNDATIONS.md), preserving all named requests needs 33 classes. A controller required only to select one continuing legal action and determine its successor can use 29. The two tasks differ even though both use the word “memory.” Likewise [Rulio’s carry construction](../house-29203/network/meaning/seed/Read.md) yields 2ⁿ observable futures for its specified width n+1 preparations. The last eight-cell pair separates only at reply 192. The controller, growing substrate, synchronization and return sensor are resources. A known starting seed can have zero initial uncertainty while reachable preparations still require predictive distinctions.

### The new handoff rule

Let S be what a potential encoder knows. Let R be a particular recipient’s prior view, Q its permitted answer and L what it actually receives. I recommend a strict profile for a private expression.

~~~text
covers(S,L)        the encoder can produce this release
covers([R,L],Q)    the reader can recover the answer
covers([R,Q],L)    the release reveals no further distinction within R
~~~

The third line is a proposed ceiling. A license to publish a full proof may explicitly authorize more than its final bit. Declare that proof and its exposed metadata in Q. Checking only a payload when the grant, refusal, timing or price exposes a further distinction leaves the end-to-end claim unproved.

[Release.md](Release.md) gives the theorem and construction. Glue cases which S cannot distinguish. Glue cases which any intended reader sees equally both before and after its authorized answer. Close transitively. A common release exists exactly when no same-view, different-answer pair has been glued. A large enough alphabet can name the classes. A smaller one requires a proper coloring of the remaining conflicts. Splitting audiences is useful precisely because it removes some forced equalities.

I applied this test to the 175 failed recovery demands in the original 62 finite models. Their earlier extensions contained 24 additional failed attempts to recover a supplemental label. Those are consequences of missing inputs, counted separately. The following table uses the original views pooled without authorization constraints as a test of information availability, and a fully informed encoder for the common-release test.

| Can pooled readings supply the target tuple? | One strict release works | One strict release impossible |
|---|---:|---:|
| Yes | 27 | 11 |
| No | 8 | 16 |

The two defects are independent. Sixteen models have both. Even a perfectly informed sender needs more than one audience in 27 models. Even an arbitrarily large output cannot supply the missing observation from pooled readings in 24. A solver cannot authorize pooling by proving that it helps.

**Result for this bank.** Thirty-five models need one group, 25 need two and studies 32 and 38 need three. The 91 groups are independently assigned within each study. The [concurrent storage analysis](../ActiveObservatory/Grand.md) improved one internal representation. I separately checked its lower bounds and the improved construction. With independent preparations, local views and releases decoded from trusted storage, packed state needs 87 bits. The earlier 84 permits unrestricted extra distinctions. Independently rounded release fields take 97. These numbers answer different questions. They are neither archive sizes nor foundation constants.

## 07  From an utterance to a continuing result

Consider the owner example again. In [study 59](../BlindSpots62/models/59.obl) the rows are A only, B only, both. The pooled view is constant. Answering “can A?” privately forces equal labels on the first and third rows. Answering “can B?” forces equality on the second and third. Transitivity makes all labels equal, destroying both answers. Instead the custodian stores one of three states and exposes separate answers. In [the new executable](proof/stores/Store59.obl) the input observations determine the stored bits and the stored bits determine each permitted output. Registering the program alone grants nobody access to those inputs.

A complete research record starts **at formulation**. Capture the speaker and authority chain, source bytes, locator, span, role, branch and causal parents. Preserve the interpreted assertion alongside its context and hypotheses. Record alternative readings and which term or question depends on each. Bind a finite model, explicitly marking supplied observations, bridge assumptions and lost distinctions. Bind the program, ordered declarations and questions, execution evidence, proof goal, checker environment, assumptions and review. Authorize an export separately. Preserve subsequent failures, corrections, retractions, supersession, reuse and independent reproduction as new occurrences.

In the [new graph](Graph.md), 54,310 objects participate in 105,574 ordered operand slots. A node can itself represent a relationship with ordered roles, so the same operand may occur twice. A view can display arrows, but an arrow labeled “related” is insufficient to recover the order of an argument, who produced a resource, who consumed it, or whether a changed premise should block a proof. Historical truth, confidence in an interpretation, present admissibility and public visibility are separate attributes.

**Example with actual history.** The author’s statement about the language, its physical occurrence in PLAN, a proposed account of what the statement entails and a finite executable counterexample each have their own address. Retracting the interpretation reopens a design conclusion. It cannot make the four rows of the circuit evaluate differently. Conversely, a changed circuit must trigger rechecking its execution and proof claims without editing the original author’s statement. The graph tests this distinction.

**Bridging the past.** Older source descriptions can lack an exact program, or attach one proving only part of the claim. All 407 catalog entries still match their captured source spans. The [99-row ledger](Residuals.tsv) retains the earlier scope and every original obligation. Eight priority rows now have additional evidence. For example the indirect comparison is constructed from unequal profiles and a negative direct bit. The join requires controlled placement. The existential composition requires a complete witness domain. The odd-complete-graph transfer needs an allowed family of trails if there are more than two endpoints. A claimed link between two counts of 56 fails a natural reversal test. [The repair note](Repairs.md) gives arguments, source paths and remaining limitations. The other 91 entries retain their previous individual dispositions. No registry admission was silently upgraded.

### What survived disconnection

The [four-owner trial](live/relay.py) starts A, B, C and D from identical source. A learns X=1. B learns Y=0. After an authorized transfer B learns X from A. C receives only X from B. D observes X independently. At this point A, C and D have identical executable bodies, with different histories. B has one possible world and C has two. Repeating X at C changes its source revision while preserving its support. An undetermined offer, a wrong grant, a stale head and a contradiction all fail their respective checks. Remove the sender handles. A fresh Y=1 leaves C in world 3 and permits a new conjunction check. All eleven accepted states are in [the event ledger](live/history.json).

I then exported C’s earlier source with its lineage commitment to a [fresh local process](live/restore.py). It accepted Y and checked a new XOR answer. I interrupted the worker after writing a candidate, after updating the head, after inserting its receipt and after committing before the reply. Each restart plus retry ended with one committed receipt and the same head, source and answer as the control. I checked a changed source, edition mismatch, denied access including after commitment, divergent reuse of the same request ID and stale retry under a fresh ID. This is a local SQLite process-failure experiment with a trusted request envelope. It does not attest a model’s private context, exercise a real cross-provider migration or guarantee a remote effect happened exactly once.

**Permanent continuation.** Keep the owner’s lineage, private continuable source or sufficient state, active rights, pending intents, external receipts, open questions, proof dependencies and a locally checkable recovery procedure. A migration must attest the prior head, grant authority and support the future capabilities promised by E. If only a summary survives, create a descendant with a stated gap. If a provider, secret, instrument or permission is gone, mark the affected operation unavailable. Preserve a licensed historical record where possible. An unanticipated future question can always require a distinction discarded under today’s contract. Promise named capabilities, restore evidence at authorized checkpoints, versioned migration and honest discontinuity. No finite storage design guarantees every possible future use indefinitely.


## 08  What carries across physics, geometry and research

The same preservation test distinguishes claims at very different scales. A proposed identification is useful when it preserves the declared observations under every allowed continuation. A new observation that separates a previously merged pair reopens the identification. This is a research procedure as well as a compiler discipline.

**Geometry.** In the [historical geometric account](grok/Grok.md), a radial projection onto a cone at the same height preserves azimuth away from the axis and apex and discards radial excess. It can be valid for angular queries while failing distance-dependent ones. Keep the reference, units, excluded singularities and recovery data. In the metricless account an alternating binary comparison can be reduced modulo its radical. That establishes a quotient of indistinguishable profiles for the comparison interface. It supplies no Euclidean length, preferred angle, consciousness model or empirically calibrated field. A relative cone, a Hilbert representation and a fusion boundary each require a map, operations and observable tests.

**Signs.** With W(x,z,p)=iᵖXˣZᶻ, product phases add the cross term 2zu for a second element with X exponent u. Commutators retain the alternating bit while squares can retain a sign. The [phase witness](../obl-settlement-20261220/foundations/phase/README.md) contrasts D₈ and Q₈. Six versus two elements square to the identity. X and iX have the same uncontrolled quantum channel. A coherent phase reference and two controlled copies distinguish them through X²=I and (iX)²=−I. Recombine the reference in its X basis and the ideal answers are 0 and 1 respectively. Dephase it or choose the wrong readout and the separation disappears. Deterministic evaluation returns a distribution. The physical sample is a new event.

The Grok history clarifies a second distinction. The v6 boundary construction chooses Q₈ × C₂. Its concrete nappe action changes a visible vector that the intrinsic spin sign leaves fixed. It is a distinct operation on that carrier. Commutation and order two alone do not force this full extension. Preserve the model’s choice and its separating test, and require additional evidence for uniqueness. Likewise, the historical rational CHSH condition S²=8 has no rational witness. Replacing it by S²=16 and changing the normalization produces a different inhabited problem. A proof under an empty premise earns no claim of realized behavior.

**Testing discovery.** The earlier [inquiry experiment](../obl-settlement-20261220/inquiry/receiver-notes.md) provides a small, concrete target for research agents. With five sites and an eight-world training menu, adaptive depth five solved 57 of 96 tasks. Fixed sequences solved 54. On issued trees an independent active receiver obtained 456 of 456 in scope, versus 228 without active updates. On other worlds in the same adjacent classes it achieved 2,424 of 3,192. Just 20 of 57 transferred perfectly. Some worlds had appeared in other training tasks. This supports the specified conditional advantage and exposes the limits of the learned strategy.

Take zero-based task 63. Ask adjacent positions 1,1,0. If the third reply is zero ask 2 and complement its reply. Otherwise ask 1 then 2 and take the last reply. The [compiled policy](../obl-settlement-20261220/inquiry/native/task63.obl) makes this a reusable object. A proof for the eight cases does not prove all-world transfer. In the deadline-limited experiment some failed tasks admitted a distinguishing word for each opposite pair while admitting no single adaptive policy for the entire menu. This is the same quantifier error as choosing a different handoff after learning who will ask.

**Controls change the claim.** The [Cursor record](cursor/Cursor.md) includes an adaptive improvement at a chosen horizon which did not resolve as an advantage after matching consumption. Other records changed what the readout could see or confused a sampled extrapolation with uniform coverage. The older [flat comparison](</Users/will/.codex/visualizations/2026/11/24/01a20bc4-e1a8-7852-9c29-92d555cedf49/shared-setpoint-overlap/FLAT-MATCH.md>) and [Observatory review](../ActiveObservatory/Grand.md) supply competing explanations to preserve. For a discovery claim, freeze exposure, legal inputs, calibration, sensing, construction and continuation budgets. Require a fresh challenge chosen independently, matched competitors, failures, a clean receiver and reuse after separation. Evidence supporting an interaction mechanism may leave the preferred geometry undecided.

**Proof repair is another application.** The [current research audit](../ActiveObservatory/research.md) describes transport of a cost result through equality of token lookups while the original proof history remains damaged. Under the same generator, validity and cost assumptions, an extensional result may transfer through a verified equality. Authorship, old build success and which derivation actually ran cannot transfer that way. Record the replacement proof, the correspondence and the unrepaired old assertion separately. Pin research status to each claim version, including the [newer frontier dispositions](../frontier-closure-20261220/Decisions.md). Neither a project-wide green flag nor a change of publication priority should change the proof of an unrelated language judgment.

## 09  The release I would authorize

Start with private research expressions checking and exchanging finite claims. Ship a pinned compatibility reader, declared Boolean basis and cost model, external event boundary, individually authorized observations, exact receipt format and independent proof checker for a published subset. Make a checked negative answer as useful as a positive one. Support the controlled-phase comparison as an exact research profile. Keep other backends behind their own explicit capability checks.

A release candidate must pass the following sequence on a fresh machine. Recover one old statement with its speaker and correction. Form a typed finite interpretation. Regenerate its source and proof with stable public bytes. Produce a refuting pair after weakening the inputs. Select an authorized offer without using the hidden answer. Transfer only the promised distinction. Continue after sender disconnection and a process interruption. Change a premise and show exactly which claims, grants and derived artifacts require review. Recover the original branch independently. The trials in this edition establish pieces of that sequence. A production integration across independent hosts remains outstanding.

The [decision sheet](Decisions.md) separates defaults from the choices still requiring authority or evidence. The most consequential choice is whether a reader may receive the full evidence or just the answer and a specified certificate. It determines the permissible record before the first exchange. An implementation that postpones that choice can retain too little to continue and simultaneously disclose too much.

**My disposition.** Freeze the small language, exact semantics, proof and identity boundaries for implementation. Make the laws of activation, admission, selection and disclosure named, testable profiles. Require an explicit counterexample or proof when changing an equivalence. A permanent research system should be able to say who proposed a statement, what it meant, what could actually be calculated, which evidence it used, what failed, who may rely on it, and which future operation still works. Those answers can change independently. The architecture must preserve that independence.

