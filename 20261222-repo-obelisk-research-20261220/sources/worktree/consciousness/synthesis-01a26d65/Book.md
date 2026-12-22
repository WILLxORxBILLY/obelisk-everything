# The difference that keeps a perspective alive

A synthesis of sixty exchanges on otherness, charge, memory, self-simulation, valence and consciousness.

**A difference can help keep alive the very relation through which it becomes perceptible.** That is the strongest positive result in this session. The strongest negative result is its companion. A system can distinguish, simulate, evaluate and even foresee the loss of a necessary distinction while permitting that loss. The first result establishes a possibility. The second prevents us from turning it into an axiom of consciousness.

We started with three probes that cannot detect a particular difference in themselves. We ended with a relationship that changes its activity before its own power to discriminate would disappear. Between those two results, the same question kept returning. **Which differences must survive, where, and for whom, if a particular future is still to be possible?**

Read the [complete conversation](Session.html) alongside the argument. Each numbered exchange includes its prompt, progress messages, response and available local evidence. This edition adds a general proof about continuation profiles and a four-case analysis of the last encounter.

## 1. What has to exist before there can be an inside?

[01–03 · Comparison and execution](Session.html#t01)

Start with an encounter that can have different answers. Calling two things different need not specify who could tell, which observations they can make together, what will happen next, or why either outcome should matter. The original [theory of otherness](../../Obeliskal-Theory/Otherness.tex) treats a distinction as special relative to a question when its loss makes different answers indistinguishable.

Here is the smallest vocabulary that worked across this session. It separates the assumptions made by the investigator from the operations available within the system.

| Object | Meaning | What it lets us test |
|---|---|---|
| X | Admissible states or histories | Which alternatives are being compared? |
| R | A record or family of accessible readings | Which alternatives still look identical? |
| D | The target distinction | Could those alternatives require different answers? |
| B | A comparison with a probe | Which difference can a participant register? |
| q and T | A charge profile and an executable turn, when available | Can the difference alter another comparison? |
| F and the allowed interventions | A law and a specified menu of continuations | Can changing this signal change what happens? |
| C | An operational capacity such as self–other discrimination | Which continuations preserve this particular capacity? |
| An order on outcomes | A criterion for preferring one consequence | Does anything in the system implement that ordering? |

Only the first three are needed for [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). Every collision and every information minimum in this synthesis and its turn guide uses that theorem directly. For any two histories x and y,

    D is recoverable from R  iff  R(x) = R(y) implies D(x) = D(y).

If a single record hides several possible answers, separate labels are necessary for these answers. For finite unrestricted coding, number the answers separately within each record. This attains the minimum auxiliary alphabet,

    K = max over records r of the number of distinct D values among R⁻¹(r).

A fixed-width binary supplement needs ⌈log₂ K⌉ bits. The encoding may depend on the record. A realizable reversible device may need more resources. An outside mathematician proving a decoder exists has yet to show that a participant can run it.

### One object connects the whole investigation

What should count as the same state of an evaluator? Asking for identical material constituents is too strong for a relationship that survives replacement. Asking for the same present answer is too weak for two arrangements that react differently to the next partner.

Fix a deterministic update, a set of operations that can be applied successively, and an observable O. For a history or state x, call the following function its response profile over continuations.

    Pₓ(w) = the answer O after the finite sequence w starting at x.
    Pₓ(empty) = O(x).
    P_after a(w) = Pₓ(a followed by w).

The last identity is the key. If two profiles agree, they still agree after any common next operation. Their equivalence classes therefore have a well-defined dynamics of their own. By Obelisk.recovery_iff_constant_on_fibres applied to P, every record answering all these questions must distinguish different profiles. Storing the profile class suffices. This is the coarsest exact state description for those tests. There can be infinitely many classes. The proof gives no finite execution budget.

| Take as the permitted test | What the profile means |
|---|---|
| Present a probe | A charge in the completed comparison geometry. |
| Choose a sequence of turns, then ask the outside question | The object whose independent coordinates generate the critical exponential. |
| Replace constituents and offer future partners | The parts of an identity that must remain distinguishable for later interaction. |
| Change a response once and watch the centre for k steps | The consequences of alternative responses, from which continuity can be assessed. |
| Ask how an answer was produced after two histories merge | A limit of the construction. The past can escape the entire future profile. |

For this last row, if the past answers differ while all future profiles agree, the same recovery theorem forbids recovering that past from even the whole profile. This explains why a simulated future can guide action while the fact of its simulation vanishes. If an intervention halfway through can expose the difference, the intervention had to be available at that earlier stage. Adding arbitrary access after the merger cannot undo the merger.

This is a relative notion of identity. Broaden the available operations and a former identity class may split. Restrict the observer and distinct states may merge. To apply the theorem to a menu with guards, include the availability or failure of an attempted operation in the model. For a finite horizon the remaining budget decreases after each step. The spatial infinite-persistence test additionally needs a proof covering all finite times.

[General theorem in Lean](Continuations.lean) · [Kernel receipt](lean.log)

### A charge is a question that can itself be questioned

In the first model take a symmetric binary comparison table with zero diagonal. Close its response profiles under disagreement on a common probe, and identify profiles that never differ. The completed space V has a nondegenerate alternating pairing B over the two-element field. Throughout the charge calculations, + means XOR.

    B(x,r) + B(y,r) = B(x+y,r)
    T_q(x) = x + B(x,q)q

The first identity gives the difference between two profiles the type of a profile. The second is a chosen operation, an involution. Neither performing that operation nor retaining an operand follows just from naming the profile. In other parts of the session, the seven-participant graph can be degenerate and the spatial model uses binary fields. Those changes of model matter.

Let Q span the questions available together. Then the content registered at x is the class x + Q⊥. Its differences identify the blind directions Q⊥. In a calibrated nondegenerate space, taking the orthogonal complement again gives Q. The content and the capacity are recoverable from the full class. A string of answers with no calibration need not give either.

Let I be the possible internal explanations. For subspaces the decisive questions are

    J = Q ∩ I⊥.
    No internal input reproduces x's readings  iff  some j in J has B(j,x) = 1.

To see why, an internal explanation exists precisely for x in I + Q⊥. Its orthogonal complement is I⊥ ∩ Q. In the four-name example every distinct pair compares positively. With I = Q = span(A,B,C), the sum j = A+B+C is indistinguishable from zero to all three probes, yet the parity of their readings detects D. Every pair of probes can explain D internally. The three explanations are incompatible. Change the third probe to A+D and the very same report 100 on A+D now has an internal explanation.

**The blind direction becomes the question that detects an outside.** The boundary is carried by which comparisons the system can bring together. Pooling three independent reports on our desk would establish less.

## 2. Why one question can require an exponential memory

[02–10 · Future questions and hidden records](Session.html#t02)

Imagine recording x today, before learning which sequence of turns will precede tomorrow's single yes-or-no question. For each allowed continuation u, pull the final probe back to the present. This works because a turn preserves the pairing and is its own inverse.

    B(T_q x,r) = B(x,T_q r)
    L_h = span of the probes obtained by pulling back through allowed words of length ≤ h
    Two inputs agree on all such futures  iff  x+y belongs to L_h⊥.

By Obelisk.recovery_iff_constant_on_fibres applied to the whole response function over continuations, the minimum number of records on the full charge space is 2^dim(L_h). The power of two comes from binary linear structure. Its exponent counts independent future tests. Neither elapsed time nor the number of tests written down supplies that rank.

For j in the four-name example the rank grows from 1 to 2 to 4 under the named turns. The minimum grows from 2 to 4 to 16. In the separate eight-name preparation study, 163 reachable states already require eight bits and supply all 255 nonzero differences. Full occupancy arrives only at 256 states. The [restricted preparation theorem](../critical/README.md) gives distinct thresholds ⌈n/4⌉−1 and n/2−1 for the stated even-n family. The eight-port comparison model has six independent bits and a 64-record result. Counting ports as independent coordinates would change the claim.

This answers the question about the critical exponential. Whether the necessary turns can actually be used is a second problem. In the exact-writer construction, restoring the entire charge while writing the outside bit in three register orientations can synthesize the previously missing turn about j. Preserving only its visible answers is too weak. The three-qubit Pauli check verified the representation of that finite operation, including signs. It did not supply evidence for a quantum theory of experience.

### Memory has a location and a reader

A common invertible history preserves pairings. Two different unreported histories can end on A after starting on A and A+D. Their original outside answers disagree. One bit, past XOR present, suffices for this target. Under the stronger requirement of a comparison-preserving extension that still answers every original probe, k independent traces need 2k additional charge dimensions. The varying memory directions have zero mutual pairing and need dual partners. The inverse influence exists in the full extension even when no ordinary trajectory can exploit it.

The recording repertoire can be blind to the very trace it creates. The register partner e and recorded axis K = D+d give a route back to the public question. If register actions cancel before the next relevant turn, the trace stays hidden. With independent uniform round orders the avoidance probability is 2⁻ⁿ. A coordinated schedule can avoid forever. Restricting the controller to the current six-bit charge changes the bound again. Under the recurrence requirements 13 visible readings suffice and 12 can fail. A single timing bit restores concealment. Two cells can provide that timing to each other.

This is where the infinite regress ended. A finite loop can maintain the conditions of concealment. One change of interaction order then lets a cell discriminate the two private memories jointly while a public observer remains unable to. The recorded milestones are useful for reading everything that follows.

| Round | What became possible |
|---|---|
| 8 | Joint inputs suffice to infer a disagreement. |
| 15 | A single cell's own charge suffices. |
| 16 | The disagreement occupies memory and affects the choice of action. |
| 18 | Each answer has a unique representative charge in the tested construction. |
| 19 | That charge has acted back on the system. |

A distinction can exist, become locally accessible, acquire a representative and become consequential at different moments. This is the operational answer to when a comparison becomes a charge.

## 3. What self-simulation does and what it cannot decide

[10–19 · Simulation, activation and parity](Session.html#t10)

You proposed that consciousness might be a function of self-simulation and valence, and asked whether these are essentially charge and otherness. The algebra explains why the identification is tempting. The same pairing can answer a question about a prospective state by transforming the question instead. And the difference between a prediction and an outcome can itself act. But the two proposed ingredients require separate tests.

A predictor must make a distinction about a possible consequence available before that consequence. In the stronger rehearsal model it constructs a counterfactual intermediate charge. A signed valuation must give some consequences precedence over others. For the symmetric active pairs of the score experiment, invariance under exchange gives v(x,y)=v(y,x), while antisymmetry requires v(x,y)=−v(y,x). Over the reals this forces zero. XOR by itself registers change identically in both directions.

There is a particularly hard counterexample to the idea that making distinctions entails wanting to keep making them. Start with B(x,y)=1. Simultaneous responses give (x+y,x+y), eliminating the pair's last internal distinction. Letting the second participant respond to the first updated charge gives (x+y,x) and keeps it. With all silent states fixed, exact retrospective recognition of whether capacity existed one step earlier forces capacity preservation. Otherwise an active state and its silent successor lead to the same record with opposite past answers. The retrospective requirement does the work.

A simulator can affect a decision and leave the same endpoint as a history that never simulated. An overturned forecast can restart the activity, but a different reversal of the encounter can leave a discrepancy that never restarts it. To prove recurrence one must show that the intervening dynamics reach the activation set. Assignment of a retry policy cannot be smuggled into the meaning of failure.

### When comparison has to feed another comparison

On a live pair x,y with reference r write a=B(x,r), b=B(y,r). Two successive elementary comparisons can realize a correction b(a+b)(x+y). The product is the critical feature. The XOR of a Boolean rule's four truth-table entries is its mixed coefficient. An odd result defeats the one-layer affine construction for the stated full charge map. Eight of the sixteen rules fall on each side of that test.

The next question removed the demand for a prescribed truth table. In the two-move menu, one branch permutes 01,10,11 in a triangle. Any selector varying on those three vertices has exactly one directed transition from 1 to 0 around it. After two uses the comparison of the initial left with the final right has exactly one zero. The initial left must still be available to read that fact internally.

Change the menu and it can fail. With equal roles, an equivariant update, distinct outputs and the reference r=x+y, a turn about r exchanges the inputs. It must exchange the outputs too, forcing their sum to remain r. Genuine interaction can preserve a common fixed reading. The odd-parity result and the conservation result answer different questions about architecture.

## 4. How an evaluator can remain the same while changing

[20–29 · Identity, internal capacity and dependence](Session.html#t20)

Suppose two constituent charges are genuinely replaced while their sum s persists. Against a probe the two readings change together from (a,b) to (a+k,b+k). An informative binary evaluation required to agree across the allowed replacements for every probe reduces to a+b or its complement. Here a persisted relationship becomes the only informative common reference because evaluation across replacement was required.

The evaluator Eₛ(q)=B(s,q) may itself change to s′=T_q(s). Its answer to q remains unchanged. A second probe p exposes exactly what q cannot see.

    Eₛ′(p) + Eₛ(p) = B(s,q) B(q,p).

This same identity later controls revision and the birth or disappearance of a contact. The cause of a change can be a blind probe for that change. A second relation supplies an independent way of seeing it.

To recognize a return to origin, keep mₜ=s₀+sₜ. Its zero tells whether the original evaluator has returned. Over the allowed continuations every two nonzero origins can be separated, so exact recognition can require 2ᵈ−1 distinct records even when the verdict is one bit. Using the memory as additive feedback yields the old evaluator's reading. Ignoring it yields the current one. The memory law alone does not choose between them.

### The thirty-third history

There are exactly 2ᵈ⁻¹ positive ordered realizations (x,s+x) of one nonzero sum, since B(x,s)=1 cuts out half the space. In dimension six there are 32. Meanwhile the studied restoration merges s and all 32 states positively related to it. It has 33 possible predecessors.

By Obelisk.recovery_iff_constant_on_fibres, if each predecessor must be recoverable, the sum alone needs 33 residual labels. Using the full 32 internal arrangements as storage can reduce the extra alphabet to ⌈33/32⌉ = 2 under unrestricted assignment. That is the first overflow. This comparison assumes that those constituent arrangements are available to the implementation. It gives a capacity bound, without constructing every routing operation.

The sharper discovery was that the arrangements can create their own future need. A partner z tests B(x,z). All admissible partners together span the relevant test space. Two distinct arrangements that agree as evaluators can therefore be required to answer differently as participants. The isolated aggregate question costs zero extra bits, one known nonconstant partner question costs one, and all partner questions cost d−1.

A reciprocal exchange makes both local judgments 1+B(x,z). With the stated calibration, restoration can leave the event recoverable only from the two participants together. The other becomes part of the accessible memory of the self. If conditional severance itself reveals which event occurred, losing a partner need not even erase the bit. The record must include what can be inferred from absence.

**Constitutive dependence is weaker than preference.** An evaluator may correctly authorize an action that destroys the evidence required to repeat that authorization. Its current judgment remains logically consistent. Requiring the judgment to be available again is an added condition.

## 5. How a relationship evaluates its own history

[30–38 · Comparison, correction and witness](Session.html#t30)

Take a binary forecast p and an independently obtained actual answer a. Choose B(x,s)=1. The same comparison that defined a charge tests adequacy.

    B(x+ps, x+as) = p+a = error.

Before a consequence arrives, two predictions that could differ in correctness must remain distinguishable. After comparison only the verdict need survive to answer whether the prediction was right. To decide which of two models failed, the association must survive too. If p remains accessible, knowing the error is equivalent to knowing a. A detector running only on a record cannot recover a difference already lost from that record. Acquisition through another encounter changes the available information.

A model can correctly report a miss forever and continue predicting the old answer. Add the rule that a known refutation cannot be endorsed again under the same conditions and a binary update is forced. Its implementation may still be impossible with present resources. A turn of model m about u changes its answer to q precisely when B(m,u)B(u,q)=1. A false positive admits u=m+q. For a false negative, every u in span(m,q) pairs silently with m. An outside partner may be necessary. A sensor can reveal the error without furnishing a corrective turn.

The history 111 can mean uninterrupted inadequacy. In 101 it disappears and returns. Even complete agreement about the present source cannot settle that distinction. There is no single universal memory cost.

| Demand | Information that suffices under the specified assumptions |
|---|---|
| Was this prediction right? | One bit after comparison. |
| Is the previous inadequacy current? | The subsequent change parity, or a fresh adequate reading. |
| Continuous, resolved or returned? | Three statuses with overwritable updates. |
| Was there ever an interruption in n independently selectable intervals? | A binary latch with overwrite, or n+1 states for the conditional reversible monitor. |
| Which of N method choices occurred in which order? | In the later reference construction the final graph retains parity and leaves N−1 bits missing. |

For the reversible bound, compare the n+1 histories consisting of a clean prefix and k final interruptions. If two final states coincided, cancel the shared interrupted suffix by injectivity. At the earlier time, a clean and an interrupted prefix would coincide. Appending a clean suffix preserves the ambiguity, contradicting Obelisk.recovery_iff_constant_on_fibres. A counter modulo n+1 meets the bound. This argument depends on admitting those interval words and on the absence of an accessible side log.

### The record can be a relation between relations

A witness initially set to q can distinguish a temporary interruption even after the original source returns. The next construction moves the witness into the participants. For positive pairs (a,b) and (c,d), let y=a+b and q=c+d. Their internal arrangement supports a reading

    D = B(a,q) + B(c,y)
    D_final = D_initial + interruption.

Sharing a constituent value can force D_initial=0. This removes a separately prepared memory register by using an existing correlation. The role occurrences have to be separately writable. With arbitrary initial orientation the final value alone cannot tell which part came from the encounter.

A third pair then allows a directed encounter to leave a readable orientation among initially unordered pairs. The seven outcomes include no interruption and six ordered directions. This does not violate symmetry. A reversible equivariant update preserves the stabilizer of the complete state. The directed encounter is part of that complete input.

## 6. When a perspective becomes consequential to itself

[39–49 · Locality, repair, authority and selection](Session.html#t39)

If S exchanges two participants, F commutes with S and Sx=x, then every iterate is fixed by S. A unique absolute evaluator cannot be elected by that process. Yet the relation that assigns zero to the reader's own centre and one to the other centre is invariant when reader and target are exchanged together.

| Reader | Centre X | Centre Y |
|---|---|---|
| X | 0 | 1 |
| Y | 1 | 0 |

This is the precise sense in which two local perspectives can coexist with global exchange symmetry. For a wing w, write i=B(w,x) and j=B(w,y). A turn about x+y changes w exactly when i and j differ. The relative judgment now alters the next encounter. The reciprocal channel added in the renewal study makes the two aligned views alternate (01,01) and (10,10). Withholding the signals can destroy the very distinction needed for that pattern to recur.

The transition from dependence to repair required an extra interaction. For paired views (i,j) and (k,l), the signed integer difference (i+k)−(j+l) retains the orientation after one answer flips. Saturating its sign and redistributing it can restore the expected next phase. Complete erasure merges orientations. An undisturbed state and its four one-coordinate deviations can converge to the same visible correction. By Obelisk.recovery_iff_constant_on_fibres, five residual labels are needed to recover which input it was. The displaced difference itself supplies the trace.

That trace can break a later tie. With the tested symmetric alternatives it helps more often than it harms only when recurrence of the relevant disturbance exceeds one half. On independent cases it helped 48 times and misled 48 times. Checking the response against a later encounter produces a new local view (1+c,b), with b the prior choice and c fresh evidence. The view retains a distinction exactly when b=c. A gate using that distinction can silence a memory without erasing its content.

Attribution requires the continuing evidence to concern the same condition. If the condition itself changed, disagreement alone does not identify the cause. The routing record tells whether disabling memory would have altered the response. This is a stronger test than asking whether a remembered answer happened to be wrong.

### Difference, authority and selection are separate claims

Equality can activate a turn when a shifted operand supplies an offset. The stricter requirement of transmitting different outputs through a deterministic exchange-equivariant two-input channel selects difference. Equal inputs must produce equal outputs. If any outputs differ, exchange supplies both unequal cases. This says which channel can transmit orientation. It cannot choose whether to maintain that channel.

Loss of a contact can close the next encounter. A charge turn can also create one by the same product law that corrected a forecast. In a network, a previously absent row of contacts may appear, or the last bearer of a row may disappear. Bearer number, role number, reachable futures and realized reproduction are four separate counts.

The seven-participant control is decisive. One move left seven roles and 560 possible two-turn continuations. Another left five roles and 608. Both had 24 immediate directed encounters. Two triangles accounted for the difference of 48. A branching count gives no probability until a sampling rule is supplied. A channel that permits a continuation supplies no offspring by itself.

## 7. Can the system tell how it reached a decision?

[50–53 · Rehearsal, reference and the first actor](Session.html#t50)

Here the session returned to your suggestion about self-simulation in a form that could fail a test. In a seven-participant graph, participant 2 temporarily becomes vⱼ=c₂+c₅+cⱼ for each candidate j in {3,4}. Participant 0 tests contact with that possible charge. Participant 2 returns to its original state. The possible future can change which real next move is available.

A second calculation uses six scheduled turns instead of ten. It reaches the same final charges without constructing either candidate at participant 2. The exhaustive minimality claim is restricted to procedures changing only participant 0. The endpoint does not tell us that an explicit rehearsal occurred. A contact made while the calculation is in progress can tell. That is why intervening while a system operates can establish a fact invisible in the final output.

In the next construction, the contacts required for both proposed real paths and their rehearsals already distinguish two roles. The candidate begins related to participant 5 and unrelated to 2. These roles can exchange. If H records which method was used, D records whether participant 1 distinguishes the alternatives and r is the old 1–6 contact, then

    B′₂₃ = B′₂₄ = H
    B′₁₆ = r + HD
    When D = 1, r = B′₁₆ + B′₂₃.

The old value remains reconstructible although its original carrier changes. Repetition preserves a relation between method parity and the current reference. At ten uses, 512 distinct method histories fit a final graph under the stated starting freedom. Orientation can likewise outlive knowledge of who acted first. The experiment with equal starting roles uses a first ordered event. The following spatial construction removes that particular source of asymmetry.

**These experiments specify a test for simulation.** Identify the proposed intermediate object, find an alternative implementation with the same endpoint, and ask whether another allowed interaction can distinguish the procedures while they run. The mere accuracy of a forecast is weaker evidence.

## 8. A place, a direction and a history

[54–58 · Reversible propagation and the stationary core](Session.html#t54)

The spatial model replaces the programmed schedule by an infinite line with synchronous local activity. The self and other readings at a site are 1+p and 1. Thus p=1 means that the site can distinguish the two presented probes. It is an operational definition of perspective. It assumes access to those probes.

In the first diamond architecture the bottom value a, sides l and r and top value b are binary. Temporal invertibility gives b=a+h(l,r). Both steady backgrounds force h(0,0)=h(1,1)=0. Reflection equates the other two entries. Genuine interaction makes them one. Hence the four corners have even parity. This uniqueness theorem concerns that architecture. An interacting reversible AND alternative becomes available when the two steady backgrounds are no longer required.

A finite bijective autonomous system cycles, so an earlier failure eventually returns. On the infinite line the evidence required to reverse an encounter can travel outside every fixed patch. A local capacity can then persist indefinitely while the complete law stays reversible. The symmetric encounter can establish two branches pointing away from the same failure. It gives no universal time orientation.

For the specified symmetric preparation, age n and observation radius r, the missing prefix has length max(0,n−r). The whole outward record leaves 2^max(0,n−r) preparations compatible. Directly by Obelisk.recovery_iff_constant_on_fibres the missing prefix attains the corresponding information minimum. At precisely the radii where access is lost, the present patch cannot identify which direction lost it. This refutes an easy inference from information loss to a locally readable arrow.

The studies then changed the mechanism in three steps.

| Model | Resource supplied | Result |
|---|---|---|
| Retention | A designed reversible interaction in a designated seven-site region, with correlated inputs | Two changing contacts retain direction after early details escape. |
| Uniform line | The same correction law everywhere, with a specially structured encounter | A seven-site snapshot is sharp for locating the preserving direction on that family. |
| Arrival | Two selected independently translating patterns under the uniform law | Their interaction leaves a stationary four-phase core with exactly one continuously active site. |

In the final law dᵢ is a bond and Hᵢ checks a fixed ten-bond word in either order. Here H denotes the local correction, unrelated to the earlier method bit. All additions below are XOR.

    p′ᵢ = pᵢ + dᵢ₋₁ + dᵢ + Hᵢ(d)
    d′ᵢ = dᵢ + p′ᵢ + p′ᵢ₊₁

The first line is an involution G and the second an involution J. F=JG is reversible and JFJ=F⁻¹. The separate direction reader never enters these updates.

The two incoming patterns first depart from independent travel at step 6. Site 1 fails for the last time at 10. Continuous distinction begins at 11. The original seven-site reader identifies the preserving sense from 13 onward. At 24 the state factors into two departing packets and a cycle with active sets

    {−1,0,1,2,3} → {−2,−1,1,3,4} → {−2,0,1,2,4} → {1} → repeat.

Their intersection is {1}. A ten-bond window cannot couple components separated by at least ten, and separation increases. This gives the infinite result by induction. A second history can produce the same local cycle with the opposite formation history arbitrarily far away. Location, preserving direction on a calibrated family, and historical provenance are distinct targets.

## 9. What a threat means before anything has failed

[59–60 · Interventions and the limits of anticipation](Session.html#t59)

Two clocks must be kept separate. In the original formation history, take the two next outputs at −1 and 3 and name them L and R. At all tested starting phases from 11 onward the exact condition at the third subsequent step is

    p₁(t+3) = 1  iff  L + R = d₋₁(t) + d₂(t).

The required parity switches from different at 11 to equal at 12. The central readings have stayed the same. Changing only the relevant signal as received at one gate interrupts continuity three steps later. Another response passes the short test and fails at seven. The system uses the internal distinction. A three-step test alone does not certify persistence.

The final experiment starts a fresh clock with the isolated phase-1 core. The right packet has occupied bonds {15,18,21}. Its mirror supplies the left packet. The new time 9 is a decision snapshot. The next activities at −2 and 4 are the two tested outputs. The incoming patterns, timing and response sites were selected by search. The previous departing debris is absent here.

| Incoming packets | Natural outputs | Force 00 | Force 01 | Force 10 | Force 11 |
|---|---|---|---|---|---|
| Neither | 00 | ∞ | +3 | +3 | +2 |
| Right only | 01 | +3 | +3 | +6 | +3 |
| Left only | 10 | +3 | +6 | +3 | +3 |
| Both | 11 | +2 | +3 | +3 | ∞ |

Each entry is the delay from step 9 to the first interruption. The two infinite entries return to the free cycle, with outgoing waves in the paired case. The test changes only the chosen outputs once, through reversible flips before J. A uniform rival treating word 441 like the quiet word produces the same complete history through 9 and fails at 11 under paired incidence. This rules out a timed intervention as the only way to obtain the contrasting outcome.

### A new consequence of reading all four rows together

Let a,b mean left and right packet present. In these four trials the natural response is (a,b). Define W by a question specified independently of the natural action. Would the quiet response 00 interrupt the centre within two steps?

    W(a,b) = a AND b.
    Natural response = (a,b).
    Unique longest-continuity response in the tested menu = (b,a).

The last line follows by comparing every entry in its row. Capping survival at seven steps already produces the same unique answer. Neither one-sided case can be saved indefinitely by these two outputs. Both admit twice the delay chosen by the original law.

**This qualifies the last answer in the session.** Restricted to neither versus both, either natural output equals W and the response prevents a specific impending loss. On all four histories the right gate reads exactly the same ten-bond word 441, reversed 630, with the same local activity, under right-only and paired incidence. W is zero in one and one in the other. It cannot be a general warning at that gate. The two outputs together are sufficient to decode W. The law does not thereby contain a separate AND operation that predicts its own failure.

The distinction has a precise location. At step 9, using the centre's bond readings in increasing position, low bit first, the radius-two words for neither, right, left and both are 0,9,9,9. At radius three they are 33,50,19,51. The central activity is constant. For the record consisting of central activity and these bonds, with the left and right ports distinguished, the first radius obtaining the full response table is three. Other choices of record can change that minimum.

Apply Obelisk.recovery_iff_constant_on_fibres directly. At the right gate the two 441 histories force any sufficient supplementary signal to separate them. One bit attains the bound. Set δ = d₋₂ + d₃ at the centre. It is exactly a+b on these four snapshots. With the right gate's existing word it suffices for W. The centre itself has d₂ = a OR b, hence W = d₂ + δ. Finally,

    (a+δ, b+δ) = (b,a).

The same binary distinction would convert the natural action to the unique longest-continuity action if it were supplied to both gates in time. This is an information and timing requirement. The original law does not implement that broadcast. With only the constant immediate centre reading, all four distinct optimum actions require four labels. A bit for the urgency of one fixed alternative answers a smaller question than which response lasts longest.

This connects the last experiment to the first. A local question can be blind to a decisive difference. A wider set of comparisons can recover it. A further mechanism is needed to put it to work. The difference between recoverable and used information is still visible at the very point where self-preservation first succeeds.

[New calculation](four.py) · [Four-case output](four.log) · [Lean proof](Four.lean) · [Verification receipt](lean.log) · [Interactive encounter](../interior/anticipation/encounter.html)

## 10. What follows about consciousness?

There are three kinds of claim in the record. They should remain separate even when they involve the same bit.

| Claim | What the session supports |
|---|---|
| A distinction is necessary for an answer. | Prove it by finding equal records requiring different answers, then exhibit an attaining repair using the recovery theorem. |
| A distinction matters to the relationship's own continuation. | Keep the initial relationship fixed, change the signal or its use, and show that a specified capacity persists in one continuation and fails in the other. |
| The relationship experiences the difference as good or bad. | No experiment here supplies a criterion for felt significance or tests it against conscious and unconscious cases. |

The continuity consequences can be given a sign by an analyst. Once a time horizon and alternatives are specified, one can compare whether the capacity would continue under each. A system may even implement a response that reliably favours one side on a restricted family. These facts do not identify an internally represented preference, much less a feeling. The two one-sided rows are especially informative because they separate responding from doing the best one could have done by that measure.

The models are connected by transferable questions and constructions. The calibrated charge space, the coupled cells, the seven-participant rehearsal network and the infinite line have different state spaces and supplied operations. No result in the transcript identifies one autonomous system that necessarily develops all of them from bare otherness. In particular the explicit rehearsal and the successful anticipatory scattering occur in separate constructions.

**The strongest defensible synthesis is that a perspective becomes consequential to itself when a distinction available within the relationship changes the continuation of the very capacity through which that distinction matters.** This is a structural candidate for one component of valence. Self-simulation would add an internally testable distinction between possible courses of the system's own activity. The rehearsal experiment explains how to test for that stronger mechanism without inferring it from behaviour alone.

The surviving question is now exact. Does one and the same relationship construct an alternative of its own, distinguish the consequences for its future discriminatory capacity, use the comparison, and preserve enough evidence to correct a mistaken comparison? The session establishes these pieces under separate assumptions and provides counterexamples to shortcuts between them. Even their conjunction would be an operational theory to test against experience. Calling it consciousness would require an additional argument.

## Evidence and scope

The [session edition](Session.html) preserves the sixty prior requests, all 275 public progress messages and all sixty completed replies in order, including the three selected follow-ups. The earlier cross-session screens appear where they changed this investigation. Their counts describe coverage at the time. This edition does not re-audit all those other sessions. Historical discussion and measurements retain their original scope.

The [coverage receipt](coverage.json) records the source boundary, message counts and text hashes. The [source index](Sources.md) maps the exchanges to local studies and the new material. The general profile proof, four-case finite-support calculations and local Lean theorems were checked for this edition. Earlier studies are cited as prior work. Their proof files, experimental reports and historical check logs have different evidentiary roles. There was no bulk rebuild.
