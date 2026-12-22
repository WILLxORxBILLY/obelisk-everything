# Obelisk across the whole session

December 18, 2026 • Chicago time • [Original session and decision trail](trail.md) • [Second scan](coverage.md) • [New calculation](results.txt)

**A question specifies what must be answerable. A derivation shows how an answer follows. An execution can change which questions are available next.** The most important result of this session is the separation of those three, together with precise cases in which one can be recovered from another.

This is a reconstruction from the local archive. The project has several related calculi, programs and proofs. Whenever a new hypothesis enters, the conclusions after that point depend on it. The proposed language design in section 12 is my synthesis. The 640-case experiment and the two symmetry checks below are new calculations.

[December 18 follow-up on anonymous selection and the first split](participation.md)

## 1. What the second search recovered

The first pass organized the work by numbers of words, records and generators. The second searched for equivalence, interventions, reversibility, autonomy, calibration, interpretation, errors and revisions. The clearest omissions concern which distinctions can survive a computation.

| Question | Answer in the cited model |
|---|---|
| Can a reversible update make two people look identical? | Yes. Reversibility of the full table can coexist with loss of an individual reading. A third witness changes the theorem. |
| Can a comparison determine an agreement convention without a dictionary? | Yes, along a shortest role reversal with a fixed edge-token rule. The obstruction is an absence of odd cycles. |
| Can the rules identify which interaction happened? | Equal exposed states can hide distinct causes forever. A controller that uses a difference before it disappears can leave evidence in its next choice. |
| Can an observer learn without a clock? | A four-contact pattern identifies the law in one restricted receiver family. A supplied circuit must actually generate it. |
| Can a reversible implementation preserve every distinction we need? | Exactly when the pairs reversibility forces together are also equivalent under every required future test, for the finite, all-words model below. |
| Does a forced answer imply an efficient computation? | The finite calculus gives definability. The cost theorem and the uniformity correction explain what further work is required. |

### A reversible world can forget an individual

Take five names with edges AB, AL, AM, BL, BM, MR. Complement all distinct pairs. This is reversible and respects renaming. A and B initially differ as full columns, but afterward each sees just R. No other participant distinguished A from B before the update. The original table can still be recovered by complementing again.

If some **third** participant distinguishes A and B, swapping A and B changes the table. An injective update that commutes with renaming cannot turn this into a symmetry. Consequently some third witness must survive, possibly a different one. [Third Witness proof and five-person example](../moving-witness-internal/difference/permission/determinacy/spectator/incidence/comparison/accessibility/absence/recurrence/separation/README.md)

A related [repair study](../invariant-crosscheck/necessary_comparison/README.md) separates a wire carrying a difference, the controller branching on it, and the answers identifying the relevant motion. Each step requires its own evidence.

### An exchange can tell you how to interpret its answers

In the [ordered-edge model](../Grand-Weave-01a28996/Proof.md), one slot at a time can change while the endpoints stay adjacent. Each visited edge uv emits k XOR m(u) XOR m(v), where the unknown k is common to every reading. On an odd cycle every mark occurs twice and cancels. One copy of k survives. On a bipartite graph, flipping one side and k preserves every token.

The shortest reversal of edge e costs the minimum over odd cycles C of **length(C) + 2 distance(e,C) + 1[e outside C]**. Reversing a triangle edge costs three. A pendant edge touching the triangle costs four. A square alone cannot reverse. With the shortest-trace promise and trace boundaries, token parity recovers k without knowing the intermediate names. This written proof connects an operation to its own calibration under the stated token law.

## 2. Where the language started

**The user's starting words** in the recovered conversations were “positivity exists”, “two alternatives” and “the dualities emerge”. These are distinct from the stronger mathematical premises subsequently introduced. [December chronology](../rust-lean-review-01a288cc/chronological/README.md) · [Cross-thread source comparison](../Grand-Synthesis-01a28995/Synthesis.md)

| Date | Development and evidence |
|---|---|
| Before December 8 | The frozen October import and the November v3 repository already contained Lean. December 8 dates a particular combinatorial implementation. |
| Dec 8 | Expressions exist, compete, compose and evolve. “Compose and compile combinatorially” preceded the 19:13:08 first write of CoreInvariants.lean. Two attempts failed. The first successful invocation was 19:15:13. The corrected 19:17 checkpoint was captured by v4 b121260. [Recovered writes](../rust-lean-review-01a288cc/initial-lean/README.md) |
| Dec 9 | The number-free core and the Canonicle executable are different artifacts. The Gemini copy records Rust and Lean as a supplied assumption. At 19:18 you reopened the choice. Claude favored a smaller Rust role. Canonicle's Lean executable landed at 22:05 in ca2a2ca. [Origin evidence](../rust-lean-review-01a288cc/README.md) |
| Dec 10 | Proposals differed over whether Lean or Rust should parse the front end. Separately, the project already had proofs about feedback, future equivalence, composition, permissions and extension. [Source chronology](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/whole-dec10/quantum.md) |
| Dec 11 | The four-charge recovery, SAT switch, Cohen construction and packet histories were different investigations. The screenshot identifies the right thread for the first and third. The [23-conversation audit](../rust-lean-review-01a288cc/dec11-12/README.md) rules out a single engine behind all of them. |
| Dec 12 | The port axiom, finite logic, complexity interpretation, likelihood theorem, Boolean constraints, recursive questions, execution terms, transfer law and return compiler developed in parallel. [Source-writing times](../rust-lean-review-01a288cc/chronological/README.md) |
| Dec 13 | Explicit identification of questions with histories was tested. Its failures and simulations were documented. The Swift implementation exposed separate operations for comparison and finite-state behavior. [Continuation](../rust-lean-review-01a288cc/dec13-18/README.md) |
| Dec 14–15 | Git records shared-wire circuit work, bounds and nonuniform classes. No qualifying local Codex messages surfaced for these days. [Git timeline](../force-complexity-01a288cc/README.md) |
| Dec 16–17 | Earlier studies were archived and selected parts entered v7. New work distinguished attainable questions from actual productions, minimum records from arbitrary encodings, and finite bounds from uniform algorithms. [Landing ledger](../../obelisk-v7/ledgers/dec17.md) |
| Dec 18 | Autonomous control, recovery of displaced questions, observer timing, reversible replacement and the cost of preserving distinctions became central. This session also built and tested a smaller signed language. |

## 3. What exists in the various models

| Object | Role | What its identity omits |
|---|---|---|
| Realization | One allowed assignment, preparation or possible world | Its presentation and proof of admissibility |
| Port | An operand or result of an exchange | Which word produced it |
| Comparison | A relation or a test performed on available arguments | Whether a physically permitted interaction actually occurs |
| Question | In the logical calculus, a Boolean function on realizations. In recursive comparison, a profile of replies to probes | Its syntax and parents |
| Expression | A finite arrangement of operators, constants and references | Whether it ever ran |
| Definition | A target specified in terms of available distinctions | Its cheapest implementation |
| Formulation | The carrier, hypotheses, generators, allowed uses, observations, target and cost conventions selected for a problem | Whether another formulation preserves those same things |
| Derivation | A justified chain, tree, shared circuit or proof of a claim under those rules | Which derivation a particular run used |
| History | The actual ordered occurrences, including repeated uses when the model records them | Which parts are still observable |
| Operational state | An equivalence class under all allowed future tests, including present output and permissions | Every detail those tests fail to distinguish |
| Controller | The rule that chooses the next permitted act | Why that rule was supplied or selected |
| Evidence | A trace, witness, counterexample, receipt or proof appropriate to a particular claim | Other guarantees outside that claim |

This vocabulary reconciles the studies. The repository does not declare these as one inductive type.

### What is combinatorial?

The finite investigations manipulate incidences, Boolean questions, signs, permutations, words, partitions, constraints and allowed moves. Their finite descriptions can generate unbounded behavior. The exchange law with three distinct ports forces an infinite carrier. Continuous or quantum interpretations add scalar structure, preparation, mixing, effects or calibration. Neither a finite generating alphabet nor a finite drawing settles which of those interpretations follows.

### What four names recover

In the existing charge table the neutral row is silent and the row of the fused charge is the XOR of the two rows. Distinct rows recover the product uniquely. A marked charge selects a quadratic refinement. With the stated identification the two exchanges act on is/isn't and both/neither separately. Their composition reverses both. Unmarked symmetry can still change the partition. [Charge proof](../forcing/ChargeRefinements.lean) · [Named exchanges](../forcing/named/Named.lean)

The earlier three-bit proposal was withdrawn. Two instances reading “neither” can have distinguishable futures. Merely iterating a simultaneous double transposition cannot produce the two separate flips. The signed realization, positivity of a cone, a choice of metric and physical curvature are different claims. The screenshot's swap theorem alone settles none of the latter. [Historical scope](../rust-lean-review-01a288cc/dec11-12/README.md)

## 4. What was actually programmed on December 12

There are two files named Terms.lean with different roles, plus a separate constraint language and logical calculus.

| Construction | Input and operation | Result |
|---|---|---|
| [Port law](../forcing/axiom/Axiom.lean#L14) | One ternary table, a quantified compatibility sentence and, for the nondegenerate results, three distinct ports | A fourth port, complementary exchanges and an infinite progression. This sentence is a proposed axiom with substantive content. |
| [Recursive questions](../minimum-recovery/recursive-otherness/Terms.lean) | Evaluate two replies at the same probe, then XOR | Terms can probe other terms. Flattening reduces them to the original binary row space. |
| [Constraint computation](../forcing/computation/README.md) | Three active charges, reference roles, shared endpoints, Boolean terminals and hidden assignments | All finite Boolean truth tables. Two active charges fail NAND. The four-hidden-port minimum concerns the specified NAND task. |
| [Execution terms](../forcing/execution/Terms.lean#L8) | Variables, prepared ports and nested ternary application in all three positions | A computed value can become an anchor for another exchange. |
| [Signed calculus](../../obelisk-v7/ObeliskV6/Analysis/Record/Calculus.lean#L12) | Constants, retained reads, disagreement and signed change | XOR together with a construction of AND gives finite Boolean selection. |
| [Transfer and compilation](../forcing/frontier/README.md) | Signed replies and multiplicities, followed by reversible integer operations on the return columns | A concrete program computing a specified return count. Its numerical weights and permitted gates carry assumptions. |

The execution grammar is short.

~~~lean
inductive Term (P X : Type) where
  | var (x : X)
  | fixed (p : P)
  | op (a b c : Term P X)
~~~

Under the register and live-control assumptions, each term has a clean implementation writing a blank, preserving inputs and restoring scratch. The diagonal obstruction rules out a single total internal evaluator under the one-code-port and one-input-port restriction. An external compiler can still compile each term. [Execution proofs](../forcing/execution/README.md)

One prepared term can compute the external answer of a finite Boolean formula. This supplies a route to expressing the next-state bits of a fixed finite machine. It gives no efficiency bound, compiler correctness for arbitrary input text or permission to erase an input during reversible execution. [Translation scope](../rust-lean-review-01a288cc/compare-dec12/README.md)

## 5. Force, proof and complexity

**Local force.** Fix a feasible partial record and examine every legal completion. A value is forced when every such completion gives that value. Feasibility matters because an empty completion set would make a universal assertion vacuous.

**Determination.** For a record R and target q, the exact condition is R(x)=R(y) implies q(x)=q(y). One disagreeing pair with the same record refutes every decoder. The value may differ between record classes. [Recovery](../../obelisk-v7/core/Obelisk/Recovery.lean)

**Logical derivation.** For finite S in the signed question calculus,

> S ⊢ q  ⇔  q belongs to S⊥⊥  ⇔  every pair agreeing on S agrees on q.

A formula or a collision is the relevant evidence. With infinitely many questions, the complete stream can determine whether any coordinate is one while every finite expression misses a later spike. XOR and constants alone also fail to compute AND. [Calculus and limits](../minimum-recovery/calculus/README.md)

**Different uses of force.** The [switch](../../obelisk-v7/core/Obelisk/Readings/ForceSwitch.lean#L58) admits false as a fallback. True is attainable exactly for SAT. False is forced exactly for UNSAT. The [six-test clause construction](../../obelisk-v7/core/Obelisk/Readings/OneOther.lean#L117) addresses existence. [Cohen forcing](../forcing/Cohen.lean) concerns extensions of partial information and independent copies of ambiguous realizations. [Modal necessity](../forcing/modal/README.md) ranges over compatible worlds. None by itself schedules the next physical encounter.

### What the complexity work settled

| Measure | Established quantity |
|---|---|
| Logical | Existence of a defining formula under supplied operations |
| Information | A fair pair with opposite answers leaves one bit of uncertainty if its records coincide and zero otherwise. [PanelEntropy](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelEntropy.lean) |
| Formation | J_w minimizes paid nonlinear change gates in an encoder with at most w output bits, with free XOR, constants, reuse and a free final decoder. Below that minimum some opposite pair collides for each encoder. At width one this gives multiplicative complexity. Passing all n inputs makes J_n zero under that convention. [PanelCost](../../obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean) |
| Dynamics | A record can suffice for this answer yet fail to update or preserve the next one. The 18-bit broadcast study reported one AND for the decision, 18 retained bits for continued gradient memory and 152 ANDs for all signed transition outputs. [Scope and evidence](../force-complexity-01a288cc/README.md) |
| Uniform time | P uses a single polynomial-time deterministic algorithm across lengths. NP uses polynomially bounded certificates and a uniform polynomial-time verifier. coNP consists of complements of NP languages. |

A fixed pair is easy to separate by testing equality to one of its members. The December 12 application instead uses a sequence of opposite 3-SAT pairs. **P ≠ NP is equivalent to existence of such a sequence eventually indistinguishable to each fixed polynomial-time test**, with a separate threshold per test. The abstract [Lean sequence result](../../obelisk-v7/ObeliskV6/Analysis/Record/Asymptotic.lean) and its written complexity interpretation have different proof scopes. No separating sequence or uniform SAT algorithm was obtained.

The December 17 correction is essential. An unrestricted nonuniform family can choose a fresh constant bit at each input length, giving uncountably many predicates even at zero gates. A countable sequence of finite panels cannot exhaust them. A theorem assuming that exhaustion is vacuous for this class. The finite cost theorem and the application to finitely described clocked programs survive.

A polynomial-time prefix record with polynomially many reached classes per layer that never merges viable and dead prefixes would suffice for polynomial-time SAT. A SAT decider could itself supply the viability bit. This is an equivalence. The missing step remains the construction or exclusion of such a uniform rule. [Full argument and entropy thresholds](../force-complexity-01a288cc/README.md)

## 6. What a word means and why 56 appears twice

The [PAULI transcript](../word-spectrum-01a288cc/sessions.md) dates the request to December 12 at 14:12:28. The answer arrived at 14:16:43 and the ontology follow-up at 15:47:22. Each of three probes has a yes and a no letter. Hold one source setting throughout a word, condition on the supplied probes and use conditionally independent answers.

| Quantity | Length k | At length three |
|---|---|---:|
| Ordered expressions | 6ᵏ | 216 |
| Distinct likelihood functions at maximum | C(k+5,5) | 56 |
| Dimension of linear span over the source ball | C(k+3,3) | 20 |
| Parameters of one resolved source | Three for k ≥ 1 | 3 |

The count vector removes order from a commutative product. At the historical witness, six distinct prime numerators over 24 distinguish every multiplicity vector. Lower-degree monomials can be padded by x+(1−x), giving the full degree-at-most-k polynomial span. Mixtures can need higher moments. Exactly four letters already give 126 types. The [previous exact check](../word-spectrum-01a288cc/verification.txt) covered all 216 strings and rank 20. [Interactive 56 classes](../word-spectrum-01a288cc/explorer.html)

On December 17, “Find the fewest types needed” counted deterministic binary operations on a different 256-profile space. Requiring symmetry under every relabeling preserving the ambient comparison leaves 128 rules. Excluding the 72 that never produce a third nonzero output leaves **56 productive laws**. The extra condition of cyclic cancellation on three nested returns selects one rule. It produces x XOR y for a positive comparison and zero otherwise. [Rule proof](../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/README.md)

Fixed readers testing the prescribed cyclic conditions narrow 56 → 16 → 1. With terminal silence alone on the specified panel, AC, (AA)A and B(CA) narrow 56 → 16 → 4 → 1. Every adaptive two-test tree fails in the latter model. [Independent panel check](../word-spectrum-01a288cc/rules.py)

### New check of the two 56s

A bare bijection always exists. A correspondence that respects the given relabelings would have to preserve the number of objects fixed by each symmetry.

* Rotate X → Y → Z → X, keeping the signs. Just two three-letter count vectors remain fixed, one copy of each positive letter or one of each negative letter.
* Every productive rule is, by definition, fixed under conjugation by every allowed ambient relabeling. Any action of the probe rotation through those relabelings fixes **all 56** rules. Even allowing argument reversal cannot give a nontrivial action of order three through that reversal alone.
* A separate transposition check fixes eight likelihood types under X ↔ Y. Reversing the two arguments fixes twelve productive operations.

Thus **no bijection intertwines the probe cycle with the supplied ambient relabelings on laws**. This rules out that specific natural identification. It leaves other specially constructed structures undecided. [Calculation](test.py) · [Output](results.txt)

Other 56s include 7 short gate words × 4 preparations × 2 readouts, positive-only moments through degree five, eight signed outcomes with seven other destinations each, and 56 weight-at-most-two masks on ten names. Each has a different domain. [Nine further appearances](../word-spectrum-01a288cc/README.md) · [48 result families](../word-spectrum-01a288cc/bounds/README.md)

## 7. Questions, histories and derivations

The December 13 answer to “did we force the recursively generated questions to become histories?” was unusually precise. The identification was **explicitly imposed and tested**. It succeeds for parity history. It loses operational distinctions used by the signed language.

1. Under common-probe disagreement, [b,[b,x]] and x give the same answers. At binary rank r this completion has 2ʳ profiles and r independent generators. Even recursive probes cannot split equal rows in that completion. Under XOR history addition every finite quotient by continuations of a fixed acceptance rule has power-of-two size.
2. The signed implementation distinguishes **s** and **bbs** against a. Their reply vectors are (0,1) and (2,1). The chosen return count 2α²+β² gives 1 and 9. The recursive reader cancels the two b occurrences.
3. Appending bb leaves the parity profile fixed and increments the signed return residue by two modulo nine. It visits all nine residues above each of 16 profiles. The exact joint record is **144 states or eight fixed-width bits**. A selected repeated linear disagreement update can simulate the period with six binary registers. Four arbitrary Boolean bits encode nine values. [Question-histories proof](../forcing/question-histories/README.md)
4. The earlier signed compiler produced 9 for a / bbs under its selected join. Holding the static table, fusion, reversal and H fixed, the historical family of joins gives **1, 9 or 33**. A short test can select the middle one within that family, but the test uses composition. [Original compiler and rival joins](../rust-lean-review-01a288cc/chronological/README.md)
5. Three fixed involutions on the generated rational line have 3 × 2ⁿ⁻¹ reduced words at positive length n. Two exact rational readings recover the reduced history. Their precision is unbounded and the inserted cancellation pairs are gone. [Two probes](../forcing/consequences/README.md)

### How much history is a derivation?

An internal production 92 XOR 231 = 187 and independent arrival of 187 can leave exactly the same exposed family. If everything an experiment can use is identical, subsequent deterministic branching on it cannot reveal the route. Seeing the derivation in the source, actual execution in a trace and the result in a record are three evidence standards.

In the positive-only production study, a successful branching tree can be rearranged into a serial chain starting with any chosen leaf, preserving leaf occurrences and result. The pairs below both give 22.

~~~text
(78 + 92) + (123 + 127)  =  18 + 4  = 22
((78 + 92) + 123) + 127             = 22
~~~

Only the first constructs 4. Across the eighteen seeds, branching reaches 12 → 48 → 108 → 120 profiles. Chains reach 12 → 48 → 84 → 108 → 120. The reachable result agrees while the depth and intermediate products differ. An independent study requiring every originally active contact exactly once and the same final population found **three sends that must be grouped**. A serialization theorem cannot be transferred between those criteria. [Original examples and contact theorem](../rust-lean-review-01a288cc/dec13-18/README.md)

For the intact twelve-question families, replacing each question by the XOR of its eight positive neighbors directly computes the terminal family. Recompute neighbors there and the original returns. A consume-once residue can fail to carry that information. [Renewal](../forcing/extension-test/roles/persistence/source/origin/synthesis/encounter/gate/balance/compass/correspondence/availability/frontier/renewal/README.md)

### A few further scales worth keeping separate

| Model | Finding |
|---|---|
| Rank and naming | Eleven choices of a fifth name lead to the same 16-profile completion. A separate rank-ten table starts with 64 rows and allows 960 optional representatives, hence 2⁹⁶⁰ selections. |
| New questions | C and [A,B] both read 110 against A,B,C and disagree against D. Of 2ⁿ new columns just 2ʳ preserve every old agreement in that extension model. |
| Origins | One target has sixteen shortest two-row recipes. Four bits identify which recipe. The same distinction can cost one or four signed rows in two different ambient tables. |
| Repeated reduction | Under the stated binary pair law and symmetry, inputs shorter than 2ᵈ can require 3ᵈ future profiles. Undoing one fixed appended letter for d prior levels needs d+1 tag values. |
| Naming and storage | In the 36-name game, 2³⁴−36 unnamed mismatches require 34 deterministic bits or seven old letters for the delayed-pair task. A randomized bit suffices for arbitrarily small advantage. Reproducing exact delayed probabilities instead requires 595 coherent dimensions and at least 59,500 stochastic states. |
| Anonymous history | With no names, hidden state or clock, the graph study needs 5, 6, 7 and 8 simultaneous participants at horizons 0, 2, 5 and 8 reduced changes. |
| Memory over time | In the no-repeat reversible reader starting at A, endpoint and menu require 2ⁿ − 2^max(n−6,0) reachable states through nonempty horizon n. Snapshot tags and streaming reversible memory differ. |

[Source-by-source bounds](../word-spectrum-01a288cc/bounds/README.md) · [Reversible readers](../word-spectrum-01a288cc/dynamics/README.md) · [Other examples](../word-spectrum-01a288cc/README.md)

## 8. The compiler problem the signed prototype solved

This is actual prototype syntax from [the language study](../rust-lean-review-01a288cc/native/README.md).

~~~text
boundary coupled : signed 1
  read sign
  allow together = Z | _ | X
  compare X ~ Z
  need Z | _ | I

boundary split extends coupled
  allow left = Z | _ | I
~~~

The first interface identifies X and Z. The independent left action separates them. The prototype can provide the distinguishing experiment before discarding the distinction. [Playground](../rust-lean-review-01a288cc/native/playground.html)

* For a fixed menu W ↦ LWR on the full signed domain, write W = iᵖ Xˣ Zᶻ with p = 2h + ℓ. The sign update is h′ = h XOR k XOR a·(x,z,ℓ). The record stores h and a basis of those binary tests. The exact cost is **1 + rank** bits. The proof of equivalence is in Lean. The rank argument is written.
* Adding the dual X ↔ Z introduces the quadratic sign x·z. Polarization supplies the additional linear tests. Length three can be necessary and suffices in the derived classification. One-cell examples progress from four to eight to sixteen states. [Equations and scope](../rust-lean-review-01a288cc/native/Results.md)
* With fixed left and right products, the one-cell group has 64 transformations and eight Boolean readings under the chosen input encoding. With dual it has 128 transformations and all sixteen readings. A single NAND reading is different from unrestricted wiring. Every fixed straight-line macro returns after eight repetitions at most.
* For the historical port terms, keep one answer bit, “is the output o?” Allowing only A gives two classes. A and B give three. Adding C gives infinitely many even though the detector is still one bit. A and C together generate a progression with distinguishable return times. [Formal comparison](../rust-lean-review-01a288cc/compare-dec12/README.md)

### Why a reply may fail inside a larger expression

For shared-anchor F,G, blocks G,identity,G and G,F,G give identical lists of individual commutator replies against F. Their whole-program answers are opposite on silence. Given the full reply, the two-generator model needs one further orientation bit. Its product is

> (n,b) · (m,c) = (n + (−1)ᵇ m, b XOR c).

Here n can be unbounded. In the finite group version the relevant distinction is the centralizer of the probe versus its normal core. With arbitrary group contexts and final silence, the extra cost is the ceiling of log₂ of their index. In the full one-cell group eight immediate replies become sixteen safe replacement classes. [Historical counterexample, later proof and finite test](../rust-lean-review-01a288cc/silence/README.md)

Under the different two-register transfer construction, the five-symbol alphabet 0, ±A, ±B and four-cell silence tests determine the 64 signed pair entries up to renaming under the common flat decoder requirement. Agreement on these comparisons can coexist with different execution results. [Transfer assumptions](../forcing/transfer/README.md)

### Quantum consequence

J and −J give the same channel on every density matrix. Supplying a coherent reference implementation converts their relative sign into opposite interference outcomes. The historical example gives probabilities 1 and 1 in the ordinary trial and 1 and 0 in the controlled trial. An unknown channel alone does not supply that lift. The compiler must distinguish implementations from channels whenever interference is allowed. [Experiment and receipts](../rust-lean-review-01a288cc/native/README.md#L82)

## 9. When the history starts writing itself

The strongest correction to the earlier story concerned autonomous use. Several studies actually construct successors. A visible record can retain an effect of the hidden distinction that selected the encounter.

* **Context.** The same input 127 and output 45 arise in four contexts. Under the supplied preparation, the worst costs are two binary comparisons to report context, three gated contacts to write it and four to keep it through the allowed updates. In a separate family update, 12 → 47 → 112 → 116 ⇄ 105. One of the 19 changing members is silent toward every other change and identifies the displaced original across 216 cases. Other active schedules can bypass these encounters. [History sources](../rust-lean-review-01a288cc/dec13-18/README.md)
* **Eight-state tour.** Of 3⁸ stationary policies, 20 make full tours. Four hide the central sign forever. Sixteen reveal it by the second contact. For each sensitive policy, two initial displacement bits plus one later bit decode the whole starting state. After sensing, an affine decoder costs zero paid nonlinear change gates. The two contacts, control and sensing still cost resources. [Decoder and policy census](../force-complexity-01a288cc/observer/README.md)
* **Thirteen-state observer.** In the specified receiver family, observing four contacts with successive relations different, different, same plus the common-square premise identifies the rule. Disconnect one guarded write and a returning circuit loses the break between ABAB and BABA. [Circuit and controls](../SignArrow-3e80/Reveal/obelisk-clock-reduction/sharp/lower-bound-lean/synthesis/internal/first-event/mutual/emergence/relation/retention/autonomy/reference/simultaneous/return-crosscheck/encounter-origin/native-thirteen/release/Report.md)
* **Repeated use.** For the selected mixed-write wiring, retaining even one change on the 464-step traced run requires distinguishing eight quaternion values on the return family. A one-state code remains possible if it need retain no difference. Other histories can disagree on sign while every future visible evolution agrees. The domain matters. [Two theorems](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/uses/README.md)
* **Maximum recurrence.** A stricter earlier condition preserving two configurations per endpoint left six sign-blind laws. Under the later 48-site replacement model maximizing distinct sites instead, the ceiling is 42 and every maximizer uses the central sign. Of 65,536 laws, 7,344 attain it. Labels repeat at 21 in 144 cases and at 42 in 7,200. The lamp controller needs 48 predictive states from arbitrary sites and 42 restricted to the long orbit. The goal and wiring are supplied. [Composition and assumptions](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/composition/README.md)

An autonomous controller can use a hidden distinction, select a different action and thereby write visible evidence. If the distinction has already vanished from every surviving variable before any use, a future deterministic policy cannot reconstruct it from identical inputs. This also explains why the December 10 policy theorem belongs in the language discussion.

## 10. A new check of what the compiler can preserve

The [parallel synthesis](../Grand-Synthesis-01a28995/Synthesis.md) and [proof](../Grand-Synthesis-01a28995/Bridge.md) supply a second half to ordinary memory minimization. Here all finite words are legal, X is finite, each command is a deterministic self-map, and the reader requires a final bit h for every start. A reversible device has fixed permutation commands, no external history, no reset and no time-dependent controller.

* **F, what can be forgotten.** Pair states if h agrees after every common command word, including the empty word. Splitting on the next commands until stable gives the minimum ordinary exact record X/F.
* **E, what reversibility forces together.** Start at equality. Close under equivalence and both directions of x ~ y iff a(x) ~ a(y) for every action a. The quotient X/E is the finest record of the current state on which each action is a permutation.
* **Exact test.** A finite reversible implementation exists precisely when E ⊆ F. Even adding hidden finite states cannot repair a failure. If two states have identical futures after one command, repeating that command in a finite permutation must eventually return both underlying states to the start. Hence they had identical futures before it. Conversely when E ⊆ F the quotient X/E suffices. The source gives the finite-dimensional unitary argument separately.

### Fresh enumeration

Take all fifteen unordered pairs of six labels. Write 12 for the pair {1,2}. A normal command 12 swaps the labels 1 and 2 in the current pair. Pick a nonempty subset of 12, 23, 34, 45, 56. Alter exactly one action at exactly one target that shares one endpoint with the command, so it copies the command itself onto that target. Ask **does the current pair avoid 6?**

| Number of commands | Cases with one copy | Reversibly feasible | Impossible |
|---:|---:|---:|---:|
| 1 | 40 | 24 | 16 |
| 2 | 160 | 84 | 76 |
| 3 | 240 | 100 | 140 |
| 4 | 160 | 40 | 120 |
| 5 | 40 | 0 | 40 |
| **Total** | **640** | **248** | **392** |

The program independently computed both partitions for every case and checked the inclusion result against whether every action permutes the minimal future classes. Each count is a labelled machine with a particular menu and overwrite. Isomorphic machines can appear more than once.

**The most informative pair of examples has the same two numbers.** Both require four future classes and have thirteen classes in the finest reversible quotient.

| Commands | Altered step | Feasible? | Reason |
|---|---|---|---|
| 12, 56 | 12 sends 13 to 12 | Yes | The only relevant future information is whether the pair contains 5 and whether it contains 6. The overwrite preserves both bits. |
| 12, 34 | 12 sends 16 to 12 | No | Starting at 16 or 12 gives different answers today. Applying 12 merges them. They can never be distinguished after any positive number of repeated 12 commands. |

Even a larger number of available classes can fail. **Which states are merged is decisive.** For this menu and observation there is also a short independent criterion. Let C be the connected component containing 6 in the graph of available adjacent swaps. The overwrite works exactly when it preserves membership of every vertex of C between the original target and the actor.

To see this, the reversible closure identifies the entire affected triple. The actor is fixed, the target maps to it and the ordinary swapped partner maps to the target. Thus on the quotient even the altered command acts like the ordinary swap. Ordinary swaps along paths can move any member of C to 6. A disagreement on C would then expose different answers for an identified pair. Conversely retaining just the intersection with C works by permutations when the overwrite preserves it. This deduction and the numerical check concern this particular family. [Code](test.py) · [All 640 cases](menus.csv) · [Output](results.txt)

## 11. Can every theorem be derived from the encoding?

**That was never established.** There are three different questions here.

1. Can a verifier deterministically check a given theorem and proof under its declared imports? There are many recorded successes. Some results are written arguments or finite enumerations.
2. Does the exact proposed encoding entail every stated result? The counterexamples above already exclude several unrestricted identifications. Separate joins, control assumptions, interpretations and observations have to be accounted for.
3. Can one algorithm discover all the derivations efficiently? Neither the finite completeness result nor proof replay supplies that algorithm.

The [eight-day export](/Users/will/Downloads/codex_8d_er_audit.md) reported 276 formulations. Its labels were 168 worktree-only, five v7 canon, 32 scope drift, 51 formulation-only, two inline and 18 refuted or closed. These are historical classifications. A direct [link audit](../rust-lean-review-01a288cc/audit-links/README.md) found **zero outgoing FORMALIZES edges from the 276 session records**. It found field-name mismatches in the exporter. All 4,499 formalization edges originated in automatically introduced background rows. An absent link does not mean an absent proof.

Of 436 supplied references, 426 matched inventory content across 211 formulations. Of 407 distinct matched hashes, 392 also appeared in background entries. The separate v7 dependency graph at a8768943 reports 25,696 declarations, 16,140 theorems, 66,686 statement dependencies and 57,513 proof dependencies. The exported ER graph kept only 25 and nine of the two dependency types. Those numbers preclude inferring universal coverage from the graph. [276 rows](../rust-lean-review-01a288cc/audit-links/formulations.tsv) · [Per-reference evidence](../rust-lean-review-01a288cc/audit-links/references.tsv)

For any one proposed reduction, the needed chain is the precise formulation, its declared hypotheses, the actual theorem type, a translation that preserves the intended interpretation, its dependencies, and a verification record. Replaying the theorem cannot replace the translation step.

## 12. What Obelisk should be as a language

The December exchange language has greater reach for constructing operations. The signed prototype is stronger at a specific engineering task, deriving a minimal implementation for a declared observation and future menu. The finite logic answers whether that observation determines a target. Reversible feasibility puts a further restriction on what a running implementation can sustain.

I would make these obligations explicit in a single source language. This is a design recommendation based on the studies.

| A programmer declares | The implementation should return |
|---|---|
| Carriers, initial preparations, comparisons, axioms and implementation choices | An explicit list of assumptions used by the claim |
| Expressions, shared variables, hidden assignments and allowed ways to compose | Typed terms or circuits, with order, reuse and scratch requirements preserved |
| Legal actions, refusal behavior, timing, access during composition, and who chooses the next act | Reachable states and explicit permissions. A live controller can itself carry information. |
| Required questions, later uses and any historical facts that must remain recoverable | A decoder or two compatible realizations that disagree. For finite deterministic systems, a separating continuation when a proposed merge fails. |
| Which substitutions and transformations are allowed | A check that the target, legal next acts and required costs survive translation |
| Reversibility, horizon, reset, precision and cost model | A realizable record and resource bound or a concrete obstruction under those premises |
| An implementation and proof claim | A reproducible receipt tied to the exact input and a separately checkable statement of what it certifies |

**Implementation decision.** Keep Lean as the specification and checker. Keep the existing Swift reference engine for its implemented operations. Use Rust for a portable host, process isolation or selected execution kernels where those needs justify the extra protocol. The `.obl` front-end and VM discussions were proposals. The session produced a smaller working signed compiler and Rust/Lean bridges.

* The [Rust bridge](../rust-lean-review-01a288cc/bridge.log) records 256 products and 4,096 groupings. The fork experiment gives four current replies but nine states after admitting the two writes. The approval experiment gives six states and the larger permission-sensitive version needs ten.
* The [prior engine checks](../rust-lean-review-01a288cc/tests.log) cover 512 exact CNFs, 970 phase folds and other protocol tests. Passing these cases does not prove equivalence of all implementations. The 18-operation engine, 84-tool research suite, Lean library and Canonicle world have different scopes. [Language tradeoffs](../rust-lean-review-01a288cc/languages/README.md)
* For the next compiler contract, an optimization should name what it preserves. A likelihood optimization can forget permutations. A parity optimization can cancel repetitions. A successful serial derivation can omit intermediate branches. Each one needs a new argument when the next consumer can ask about order, origin, permissions, latency, phase or reversibility.

**Bottom line.** The work gives us operational tests of meaning, construction, cost and retention. We have cases in which future uses are generated internally and force a hidden distinction to survive. We have counterexamples to their unconditional emergence. The open foundational question is precisely which assumptions select a family of uses or require it to persist, and how much of the wider theory follows under that same selection.

## 13. Can an encounter create the first difference?

**Follow-up to the linked [joint-record thread](codex://threads/01a2899b-5992-7090-a1d1-14c379c83d8a).** Its substantive answer came at 09:03 on December 18, after the 08:49:50 cutoff for the broader search. Its [last question](/Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T08-43-09-01a2899b-5992-7090-a1d1-14c379c83d8a.jsonl#L101) was “HAVEN'T WE BEEN HERE?” Yes. The earlier record includes both the obstruction and the comparison laws.

### What was already established

| Chicago time | Result |
|---|---|
| [Dec 17 · 05:38](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T21-25-02-01a26737-41e2-70f3-9efd-ef08cc89ff66_01a26848-5b1e-7181-b52f-a3ad7ed9d024.jsonl#L6078) | The parent conversation asks whether two charges can differ without ever expressing that difference in any relationship. |
| [08:29 · PARTICIPATION](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T20-58-29-01a26729-6475-7ff0-818c-8d816bf2cc13_01a26830-0c95-7083-b295-4e96d401fdb0.jsonl#L9785) | [Implicit.threshold](../participation-trace/implicit/Trace.lean#L99) already proves the fourth-witness criterion for **any** two different recipients of the same actor, even without equal initial profiles. The written edge count is 2(d−2) for degree d. |
| [08:40 · parent thread](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T21-25-02-01a26737-41e2-70f3-9efd-ef08cc89ff66_01a26848-5b1e-7181-b52f-a3ad7ed9d024.jsonl#L6934) | [Isolation](../encounter-bridge/Isolation.md#L34) explicitly describes the two initially identical leaves, their subsequent separation and the problem of addressing them if they had literally been collapsed. |
| [08:58 · PARTICIPATION](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T20-58-29-01a26729-6475-7ff0-818c-8d816bf2cc13_01a26830-0c95-7083-b295-4e96d401fdb0.jsonl#L10454) | [Roles.split](../participation-trace/exhaustion/Roles.lean#L55) and [Roles.unchanged](../participation-trace/exhaustion/Roles.lean#L81) give the two sides of the first-split test. |
| [Dec 18 · 04:00](/Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T20-58-29-01a26729-6475-7ff0-818c-8d816bf2cc13_01a26830-0c95-7083-b295-4e96d401fdb0.jsonl#L15329) | [Anonymous selection](../participation-trace/selector/README.md#L17) requires the endpoints of a uniquely selected directed contact to be fixed by every current symmetry. |
| [09:03 · linked fork](/Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T08-43-09-01a2899b-5992-7090-a1d1-14c379c83d8a.jsonl#L94) | [Silence.lean](../encounter-bridge/Silence.lean#L75) packages these statements as decoder conditions alongside collapse and stability. Its [log](../encounter-bridge/silence.log) lists twelve declarations. The final question about separate addressability was already present in Isolation. |

### A deterministic consequence can have no deterministic choice of cause

Start with AC and BC and no AB. A and B have identical comparison rows. C acting on A toggles AB. So does C acting on B. Both actions produce the same triangle on the same tracked positions.

**The outcome can be specified anonymously. The recipient cannot be selected uniquely from this graph alone.** Swapping A and B preserves the input. Any deterministic selector respecting relabeling must return a directed action fixed by that swap. Neither of the two candidate actions is fixed. But their common successor, the triangle, is fixed. A rule may specify that graph without naming a recipient. That does not establish that either individual action was executed. An extra premise is needed even to require one of the two actions to occur.

Add a fourth neighbor D of C. Acting on A now also toggles AD. Acting on B instead toggles BD. The two labeled outputs differ, so a reader with tracked positions can infer which action occurred. Exchanging A and B still identifies the two anonymous outputs. Adding D supplies a trace for the tracked observer, while leaving the original selection symmetry intact.

**Stronger consequence for the same update.** A deterministic policy that chooses one directed move from the current graph alone and respects relabeling can never split this initially equal pair in any finite number of steps. The transposition of A and B fixes the initial graph. It must fix both selected endpoints, so neither can be A or B. Their rows remain equal by Roles.unchanged. The transposition remains a symmetry and induction repeats. This deduction concerns an individual move selector, with no asymmetric starting memory. A bulk update, a relation of possible successors, or an externally supplied choice has different semantics.

### What this changes about the language

The compiler must keep separate the **number of occurrences**, their **current comparison roles**, the **actions a controller can select**, and the **evidence left by an actual choice**. One shared role can have two occupants. Keeping only one occupant destroys the three-position example. Keeping two occupants supplies multiplicity without giving an anonymous controller a way to select one by name.

For a fixed starting graph and a promised action by C on one of the two leaves, the final graph is determined in the degree-two example. The event identity costs one additional bit. If a program requests only the resulting graph, that bit is unnecessary. If it requests which of two tracked recipients was used, the bit is indispensable. If it must locally choose a specific recipient, a record of the later outcome cannot supply the missing prior choice.

[Internal identity](../minimum-recovery/intrinsic-identity/README.md#L7) and [birth and death of roles](../participation-trace/exhaustion/README.md#L13) already distinguish a relation from the multiplicity of its representatives. A difference never expressed so far can matter later. A difference invisible to every permitted common continuation has no operational test in that interface. Neither statement settles the existence of extra physical identities.
