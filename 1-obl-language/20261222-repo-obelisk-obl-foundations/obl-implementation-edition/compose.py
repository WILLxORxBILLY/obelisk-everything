from pathlib import Path as P
import re,json,csv
A,B,C,D=[P('../obl-'+s+'-20261220') for s in ['blueprint','settlement','reconciliation','final']]
def read(p,body=None):
 s=p.read_text() if body==None else body
 def rep(m):
  path=m[2]
  return m[0] if path.startswith(('/','#','http','codex:','mailto:')) else ']('+m[1]+str(p.parent/path)+m[3]+')'
 return re.sub(r'\]\((<?)([^)\n>]+)(>?)\)',rep,s)
def split(p):return ['']+[z.split('\n',1)[1].strip() for z in re.split(r'(?m)^## \d+  ',read(p))[1:]]
b=split(B/'Settlement.md')
a,c,d=map(split,[A/'Blueprint.md',C/'Blueprint.md',D/'Report.md'])
def load(n):return json.loads(P(n+'.json').read_bytes())
s=load('snapshot');th=load('thread');dec=load('decisions')
def cut(x,start='',end=''):return x[x.index(start) if start else 0:x.index(end) if end else None].strip()
def write(path,s):P(path+'.md').write_text(s.strip()+'\n')
report=['''# Obelisk · The .obl implementation blueprint

**20 December 2026 · Private design review · Implementation edition**

[Interactive reader](index.html) · [Decisions and acceptance tests](Decisions.md) · [Implementation audit](Implementation.md) · [Research graph](evidence.sqlite) · [Coverage](Coverage.md)

**Start the bounded private implementation. Keep production activation, autonomous external effects and public release closed.** The first deliverable is a calculation whose source, question, answer, limits, proof, permitted disclosure and next use can all be checked by a different process. An answer alone is too small a unit of delivery.

The immediate design choice is to make a promised future part of the input to every optimization. The same promise decides which expressions may be merged, which interaction to perform, which information must survive and what a successor must be able to do. Record the permission to make that promise separately. This distinction resolves the apparent conflict between a sovereign expression and deterministic execution.

**One sentence for implementers.** Compute in `.obl` over what the participant can actually know, check the exact claim under explicit premises, admit only actions whose every possible reply leaves a way to finish, then commit the evidence and the rights-limited continuation together.

| If you own | Start here | First reason to block |
|---|---|---|
| Language and compiler | `` 3–5, 11 | Unbound edition, implicit unit, reordered input or unpriced sharing |
| Interaction and inquiry | `` 6–9 | An action selected with hidden information or no winning continuation |
| State and provenance | `` 9–10, 12–13 | An erased distinction needed by a permitted future or a reader learning too much |
| Verification | `` 11, 13 | A statement, assumption or polarity changed between source and proof |
| Product and release | `` 1, 14–16 | Missing authority, unverified transfer or an open production gate |

The historical evidence remains versioned. Where the early specification, experiments and final argument differ, the decisions and limits in this edition govern the **proposal**. No recommendation is recorded as an owner’s signature.
'''.replace('``','Sections')]
def add(title,*texts):
 report.append('## %02d  '%len(report)+title+'\n\n'+'\n\n'.join(t.strip() for t in texts if t.strip()))
add('What has to survive',d[1],'''### The implementation consequence found in this review

Now give the custodian only seven additional private requests, with the device still available, and require exact software resumption at the public checkpoint. Of the two shortest orders only **21** fits. If the customer was promised the left checkpoint, **neither** fits. Under that deadline an implementation that always picks the published 12 example, or always picks the cheaper 21, is wrong for at least one contract. Section 10 gives both witnesses and the lower bound.

The whole design can be tested on this example. Two equal current answers can have different futures. Two equally private releases can impose different acquisition costs. A successful mathematical procedure may be forbidden to its operator. A transfer may preserve the ability to respond without conferring the right to reveal the response.''')
add('How the language got here',a[2],cut(d[2],'','### The calculus'),'''### What changed through the main conversation

| Main-thread message rows | What changed | Consequence for a build |
|---|---|---|
| 13 → 1356 | Initial architecture, 20 decisions, historical parser, proof audit, source graph | Preserve the full surface and the implementation discrepancies as migration evidence. |
| 1363 → 2860 | Resolve objections and test the proposals. The finite proof bridge, explicit growth simulation, contact law and finite inquiry supply new evidence. | Retire the claim that no exact bridge exists. Keep its scope bound to one registry. |
| 2867 → 2889 | Challenge to the assertion of complete provider coverage | Preserve inaccessible, metadata-only and mirrored histories. A repeated role label cannot confer authorship. |
| 2896 → 4442 | Reconcile sources, repair eight readings, distinguish a pair update from choosing among offers and test selective delivery. | Disclosure and restoration become separate checks. The larger menu experiment tests a conditional objective. |
| 4449 → 4512 | Derive A1 and A2 without extra premises. | Preserve the [first boundary proof](../obl-a1-a2-derivation/Findings.md). Identify admission, nontriviality, orientation, urgency and authority explicitly. |
| 4519 → 5828 | Generalize the symmetry proof, derive strict inquiry structure and connect information, custody and continuation. | Replace information gain as the general rule. Test the entire future at the point of choice. |
| 5835 onward | The reader needs a usable phone edition. | Preserve the underlying ledger. Deliver readable pages and an offline interactive view as separate projections. |

Rows identify conversational messages, including the answer at 5828 absent from the earlier ledger. [Main-thread locators](thread.tsv) contain digests and timestamps. [Authority reconstruction](../obl-settlement-20261220/authority/Authority.md) distinguishes direct author wording, amendments, proposals, copied text and withdrawal. D1–D7 and F1–F22 are the supplied register. Keep F23–F24 withdrawn. An available seed or deterministic tie convention in an earlier proposal supplies no universal rule.''')
add('The core and the boundary of a claim',cut(d[2],'### The calculus'),cut(a[3],'**Execution ingredients.**'),'''### A discipline for new primitives

Require a candidate to name the cases it can distinguish or the capability it supplies. First try to express it using existing operations under exactly the same access and cost. If that succeeds, keep it as a definition with a derivation. If it fails, give a pair, a resource bound or two models agreeing on the old premises and disagreeing on the candidate. New access to an instrument, storage, an order, a live obligation or a grant belongs in the formulation. Adding syntax cannot provide it.''')
add('Logic, cost and computational completeness',cut(a[4],'','If universal computation'),cut(d[8],'### Completeness','### What “100%'),cut(a[4],'**Cost.**'),'''### What a growing implementation would have to expose

A finite program describes the controller. A configuration carries the two sides of the tape, the current symbol and the control state. The transition table is supplied, encoded consistently and implemented with unital Boolean control. The move exposes a stored symbol or a fresh blank. The simulation relates the two encodings before and after every authorized step, so induction covers every finite prefix. The [machine proof](../obl-settlement-20261220/machine/Uniform.lean) bounds growth by one cell per successful step and relates the halt tests. A computation requesting another cell on a capped host has exhausted its service. Treating this as the simulated machine halting would change the theorem. No finite evidence establishes unlimited physical storage.''')
add('Surface language, types and toolchain',cut(d[8],'','There are several'),a[5],cut(d[8],'Preserve this vocabulary','### What the compiler'),'''### Freeze the first executable boundary

Use an outer manifest for the dialect, exact implementation and proof environment. The following profile names are proposed configuration values. They add no keywords. The parser can recognize a legacy term and still refuse to admit it to a narrower target.

| Profile | Allowed contract | Admission test |
|---|---|---|
| finite-1 | One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force. | Type, source and budget checks plus an attained witness or collision. Reject opaque generated reads as derived facts. |
| legacy-32 | Preserve the candidate grammar, implementation digest, feature set and historical result. | Isolated reader. Require per-command validation before importing any result into finite-1. |
| guard-1 | A declared guarded crossing on oriented sites, finite menu, tracked original question, grants and request budgets. Finite strategies lower to core circuits when justified. | Replay every legal branch against the contract. Absent a checked lowering, identify the strategy generator as external. |
| growth, signed or physical | Separate store and iteration, signed lift or device access. | Outside the first release. Each requires its own evidence and resource accounting. |

For finite-1 require an exact case key for every supplied value. Reject mismatched domains even when their lengths agree. Reject empty input domains, negative prices, unsupported mandatory extensions, unbound references and circular definitions before evaluation. Keep an empty *fibre* as an explicit result on an inhabited domain. Require a declared coercion and witness to turn a multibit record into a bit. Keep effects outside evaluation of the pure DAG. A caller cannot manufacture a right by writing a port name.''')
add('A1 and A2 · Interaction, cause and choice',d[3],d[4].replace('My answer to the previous turn’s question about **cause** is to distinguish','Distinguish'),'''### Tie handling in the presence of an obligation

The set of winning actions is computed over the participant’s permitted view. It can be a singleton, several representatives of one proved interchange class, several genuinely different futures, or empty. Keep the set in the receipt. Permit a stable representative of an equivalence class only if the contract authorizes it and E hides the differences. If a promised deadline demands one of several distinct futures, specify arbitration *when the obligation is accepted*. If no lawful arbitration exists, report the missing right before accepting that service. Indefinite abstention after promising progress fails the service. A hidden ID ordering and an unrecorded host scheduler both change the specification.

Use an explicit rank for a bounded duty. If the participant follows a winning witness, each actual reply decreases its remaining rank and the base case discharges the obligation. A failure of delivery, missing reply or unavailable resource is covered only if it appeared in the branch model. The environment must actually grant the promised opportunities to step. Queue fairness and remote completion require a separate implementation argument.''')
add('Contact, autonomy and the evidence against split-first',cut(a[6],'### Contact'),'''### Additional laws can force local decisions

An event log can preserve a timestamp without admitting a clock into the theory. A causal order can have several minimal differing events. A minimal event relative to two histories requires the histories, a difference and a suitable ancestry condition. The empty history is still compatible with the comparison equations. [First crossing argument](../01a2820c-untracked-v7/first-event/Causality.md#L36)''',cut(b[5],'In the Palomar','For an equivariant'),cut(read(B/'authority/Authority.md'),'- On the supplied eight-contact','- For any fi'),cut(c[5],'### A small counterexample','### What could force').replace('I generated','The reconciliation study generated'),'''The larger run covers 127,384 cases across these three families. It validates the declared split objective on those inputs. Keep it as a regression test for that objective. Its selection circuit cannot be used as the general A2 law. An uninformative positive move may prepare the only lawful next split. A cheap, informative move can disclose an unauthorized distinction. A pair-local update may be well defined even when a third participant changes which pair is approached.

The original [two-offer simulator](../obl-blueprint-20261220/index.html) is historical. The current decision tool in this edition prices acquisition and checks postconditions. The [larger reconciliation reader](../obl-reconciliation-20261220/index.html) preserves the evidence behind the change.''')
add('Inquiry under locality and disclosure constraints',d[5],cut(b[6],'Take four slots'),'''### The five-request benchmark and its scope

Under the [bounded protocol](../obl-settlement-20261220/inquiry/Protocol.md), an adaptive receiver can answer 57 of 96 tasks in at most five calls versus 54 for fixed words. The difference consists of 63, 65 and 66. An independent receiver answered 456 of 456 in-scope cases. The same policies achieved 2,424 of 3,192 on the additional worlds, with 20 of the 57 policies perfect on their entire wider test class. Keep this result separate from the unbounded request and public disclosure experiments below.''',cut(b[7],'### Follow task 63').replace('[New source]','[Earlier finite source]'),'''### Remove the depth cap, then constrain the audience''',d[6])
add('Memory, release and recovery under loss',cut(a[6],'','### Contact'),cut(a[7],'','### What a total selector'),d[7].replace('Adaptive acquisition is a different optimization.','Section 10 solves the adaptive acquisition problem for the specified shortest public words.'))

add('A new bound · Buying the right to resume', '''The prior handoff proved that two private bits plus the answer suffice for task 85 and supplied a fixed eight-request acquisition. A storage bound leaves a second question unanswered. **Can the custodian obtain the bits by the deadline, using only permitted requests?** This matters before the public order is chosen. The following calculation is new to this edition.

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

The [first search](custody.py) refines all 1,024 comparison tables into 788 behavioral classes and searches reply trees. The [second](frames.py) stores the original preparations and symbolic frames, checks equality by following pairs of tables under all four actions, and checks the obtained depth and the preceding depth independently. It uses the first solver’s proposed bounds as challenges. Both use the same public menus and action convention. The second checks the fixed schedules against the preparations and computes 64 next transitions. These are finite Python checks. The prior 30 Lean claims concern the earlier 12 packet only. This menu-label variant has no source-bound Lean proof. The raw-reply variant below receives separate checks.

Across the 26 strictly answerable menus the study checks all 73 previously enumerated shortest strict words and 146 answer branches. The distribution of worst additional private requests is 12 words at depth 3, 25 at 4, 22 at 5, six at 6, one at 7, one at 8 and six at 9. **Only task 85 changes the worst depth among alternative shortest words in this set.** Task 49 has four behavioral classes across eight preparations. Its answer-one branch needs zero private requests. Demanding the preparation index there would overstate the obligation.

[All strategies](custody.json) · [Two orders and 64 successors](successors.json) · [Independent checks](frames.log)

### Transfer across a clean process

A [new profile](Handoff.json) binds the order, schedule, bit positions, access assumptions, decoder image and input conventions. A fresh Python interpreter running only the [successor](resume.py) received the fixed edition identifier and records, without the world list, private histories or source evaluator as inputs. It returned the right checkpoint, reply and successor in all 32 cases. The guarded update separately matched the transition table at all 1,024 possible states and four requests per state. The host test pre-provisions the expected identifier and simulates permission. It is a software handoff test, without a real trust service or isolated hardware boundary.

The [fault tests](handoff.log) reject eight different contract mutations under the old pin, absent permission, four malformed requests and five malformed records. If a caller falsely labels the menu-order records as raw replies, **five of eight** rows silently restore the wrong checkpoint. All **24 of 24** single-bit flips of the unprotected three-bit data also select a valid but wrong checkpoint. Bind the actual data and the edition together. A profile check alone does not protect the stored bits. Exact storage minima measure semantic distinctions under reliable storage. Redundancy, integrity evidence, recovery copies and rights cost extra.

### One rule for a multistage service

Use the private winning set as the terminal test of the public search. A public leaf is acceptable only if it has a correct decoder, meets its public postcondition, satisfies the audience ceiling through that prefix and admits a private plan into the promised storage and restoration budget. Admit a public move only when every attainable reply can reach such a leaf. Necessity follows by restricting any joint policy to each public leaf. Sufficiency follows by attaching its private policy at each leaf where the custodian knows the authorized branch. If several leaves look identical to that custodian they must share a feasible policy using its view. Extra public metadata can couple the private subproblems too. Carry the joint constraints instead of solving them independently.

This reduction explains how to implement continuation without an invented utility score. Work backward from the next use. The private bit limit, the acquisition limit and the public disclosure ceiling enter the same acceptance test at different stages.''')
add('Deterministic execution and the interface to freeze',cut(d[8],'### What “100%'),cut(a[7],'**Concurrency.**','### A tested'),'''### Proposed normative interface for the first build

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

**Operational defects that must be impossible by construction.** A refutation with an empty fibre never supplies a live sender bit. Unknown is distinct from false. A choice computed from the actual hidden row is rejected even if it wins on each row separately. A canonical tie order never resolves an unapproved substantive conflict. A timeout yields unfinished search. A digest match cannot override expiry. A stale reply may be recorded as received without applying it to the new head.''')
add('The research graph from first occurrence to renewed custody',cut(d[9],'','**One data model.**'),a[8],cut(d[9],'A small grounding','### The actual graph'),cut(d[9],'### Durable continuation'),'''### A test for carrying a result between two formulations

For source X and proposed target Y name the direction of transport. To reuse a universal statement on X for all y in Y, provide a map h from admissible Y cases into X. Check its premises at h(y), translate ordered inputs and outputs and prove agreement with the target observation at y. This pulls the theorem back along h. A single source counterexample transfers only with an inhabited preimage or another certified counterexample construction. To claim equivalence in both directions supply the return transport and the required round trips under E. A stage that forgets a bit may validate an output and still break a later experiment.

For a transition claim also require that every admitted target action is simulated by the mapped source action or a specified word. Compare permission, result, termination, exposed fields, transformed cost, and successor relation at every step. Induction gives preservation for finite traces. Reverse simulation or a separate reflection theorem is needed for a two-way claim about capability. Re-evaluate authority at the destination even for a mathematically lossless transport.

A contradiction needs the same typed assertion, compatible scope, polarity and inhabited premises. Two reported answers under different calibration, source versions or probe banks first create a comparison obligation. One successful refutation of a universal proposition does not refute every restricted case. A change of rights can block access while leaving truth untouched. The user interface should say precisely which event caused which kind of review.''')

def bits(a):return ''.join(map(str,a))
taps='''### A smaller interface for 21, implemented and tested

There is a further simplification. Change the answer-one diagnostic from 3210321 to **3233210**. Leave the answer-zero word at **2210132**. Store the **fifth and seventh replies** in that order. The other five replies can be discarded when no audit or other future requires them. They need never enter the successor’s decoder. The seven requests still have to run. This is an alternate encoding with its own edition, called TwoTap in the example.

| Original table | Answer | Seven replies | Stored private bits | Checkpoint |
|---|---:|---|---|---:|
'''+'\n'.join('| %s | %s | `%s` | `%s` | %s |'%(e['world'],e['answer'],bits(e['replies']),bits(e['record'][1:]),e['checkpoint']) for e in load('taps'))+'''

The three retained bits run through all eight codes exactly once. The two private bits are minimal because each answer still has four different futures. The two positions are also special. Searching every seven-request word over four edges, the viable pairs of **one-based** reply positions are (4,7), (5,7), (6,7) when the answer is zero, and (1,7), (5,7) when it is one. The intersection is exactly (5,7). This uniqueness concerns taking two unmodified replies at common positions in fixed schedules chosen by answer. It makes no assertion about arbitrary Boolean recoding. The [search log](twotap.log) numbers positions from zero.

**Versioning trap.** Under the menu-order convention 726 stores answer 1 and label 00. In the new schedule it stores 1 and 11. Feeding the old bits to the new decoder silently returns 665, the checkpoint for 924. Every three-bit pattern is valid. There is no spare invalid code to catch that error. Pin the schedule, decoder, bit order and target checkpoint in the authenticated envelope, and reject a mismatched envelope before decoding.

**Worked implementation.** [TwoTap.obl](TwoTap.obl) takes a supplied unit, answer, fifth and seventh bits, and two bits of a fresh request (low first). It uses equality indicators to decode all ten comparisons. For each possible request it computes the guard and the actual transformed comparisons by XOR and product, then selects the requested result. It checks ten pre-state bits, ten successor bits and one reply across 32 rows. The expected columns occur only in the assertion suffix. Coverage of the checkpoint by three bits succeeds. Each two-bit truncation fails. The [pinned Rust run](TwoTap.receipt.json) satisfied all 25 commands. The program declares 88 products under the named-node convention. This count excludes compilation, measurement, storage and checking. No gate-minimality claim is made.

The [separate reader](check_taps.py) recomputes 241 named values, tests dependency restrictions on all 21 outputs, checks all 672 output cells and regroups the four coverage questions. [Lean](TwoTap.lean) checks 86 distinct concrete local transitions using an explicit guarded update and 193 closed bit-plane operations. The source reader connects these checks, the eight preparations and the Rust result. Its parsing, assembly of the traces and finite search are still trusted Python work. The Lean checks do not prove the compiler, the minimax lower bound, or a live capture of any device. This is executable finite evidence for a proposal. [Schedule rows](taps.json) · [Proof log](proofs.log)'''
report[10]=report[10].replace('### Transfer across',taps+'\n\n### Transfer across')
add('Grounding actual work and inspecting the new graph',f'''The [current private database](evidence.sqlite) has **{s["objects"]:,} objects and {s["slots"]:,} ordered operand slots**. It preserves the 66,650 objects and 133,890 slots from the previous ledger. It adds the complete conversational locator set through row {th["records"]:,}, versioned decisions, release gates, explicit interpretation scopes, program bundles, acquisition bounds, the schedule variants for task 85 and the new circuit evidence. The snapshot is a research projection, without production access control. A row’s presence gives no permission to distribute the file.

Start from `current_decision`, `release_gate` or `claim_scope`. The historical `decision04` still describes worst remaining support followed by price. `current.04` binds the viability rule, its evidence and the conditions that can falsify an implementation. The old object is retained through a nonpropagating history link. `message.5828` now addresses the missing final research reply. It answers `message.4519`. The provider’s adjacent completion events use different row numbers. An occurrence, a completion and a claim derived from either have distinct IDs.

The original ordinary research graph, formal index, interpretation register, program bundle and historical decision ledger answer different questions. Never sum their row counts to estimate independent evidence.''',
'''### What the original audit found at its own cutoff

The table below describes the original archive. Its zero cross-index join is historically correct. The separate later check immediately below it supersedes that limitation for one frozen edition.''',cut(a[9],'| Level','The ordinary rule').replace('I matched','The first audit matched'),
'''### The later proof bridge and what remains open

The [separate bridge](../obl-settlement-20261220/bridge/README.md) generated a new checkable bank for the exact sources. The 224 programs contain 3,936 checks. Of these, 2,380 are coverage, 1,542 force, eight build, three derive and three reuse. The bridge checks all 23 Lean modules, records the actual axiom reports and independently validates 7,670 translated planes. Its second reader detects mutations of polarity, operands, budget, identity and source. This edition rechecks the exact files, command order, text, mode, projection, goal, declaration, recorded dependencies, module location and witness links. The numerical tests may still be weaker than their motivating sentence. No global parser correctness theorem follows.

The later group of 5,211 recorded Lean judgments concerns 77 new programs with 289 claims and 290 projected programs with 4,922 claims. Some results are reused. Keep the 163 additional timeline calculations on a separate evidence axis. The 25 new TwoTap commands have their own native and finite-check status. The [coverage appendix](Coverage.md) separates current work from earlier runs.''',cut(a[9],'**Keep successful negative evidence.**','The [two-chain file]').replace('I recomputed','The original audit recomputed'),cut(d[9],'[Historical bridge]','### Durable continuation'),
'''### Two traversals an implementer should be able to reproduce

* **Derivability.** From `scope.c34` follow `c34` to `s34` and its source, and follow `bundle.p222` to six ordered judgments. `p222#0` is the first coverage question. Its L suffix records the goal, K the kernel binding and V the separate witness. Read `work34` for the remaining interpretation obligation. On a changed K record, reverse reachability flags c9, c23, c26, c30, c31, c34 and c37 because they share a program. That is conservative review at program granularity. It does not logically refute seven statements.
* **Continuation.** From `current.20` follow `pass.tapvalidation` through the 25 `tap.command.*` objects to the source, Rust response and acquisition plan. Follow `pass.tapplan` to `diagnosis.85.21` and the menu in `trial.85`. The historical `Handoff.Resume85.review` is evidence for another encoding. It cannot supply the proof of the new one. A change of menu now reopens the choice, admission and continuation recommendations. The older projection had a narrower impact because it lacked the new transfer dependency.

The object that depends on something is `application`. Its prerequisite is `target`. The ordered position distinguishes repeated slots. Propagation means “review on change.” The database does not implement automatic truth maintenance or operate the actual journal. [Queries](queries.sql) · [Builder](register.py) · [Consistency and impact results](register.log) · [Historical graph explorer](../obl-blueprint-20261220/index.html#proofs)''')
add('How the research programs connect',a[10],d[10],'''### What to demand from a claimed discovery

Preserve the hypothesis before looking at holdout outcomes. Identify the earlier definitions, transport assumptions and actual resource parity. Keep the winning calculation, negative controls and exposure trace for every attempted case. A held-out challenge must survive changes of labels, plausible leakage channels and a competent cheap baseline. A new owner must be able to use the result for an unannounced next problem. Report a mathematical separation, simulation, measured advantage and physical realization on different axes. A private service can be useful on the first two while declining claims about the others.''')
add('Proof admission, release gates and implementation order',a[11],'''### Recommended build sequence

| Stage | Deliverable | Exit criterion |
|---|---|---|
| 0 · Contract | Edition registry, byte rules, grant model, resource units, source map and typed failures | An independent reviewer can reconstruct the exact question, including E, before seeing a result. |
| 1 · Pure core | Rust finite-1 parser, checker, evaluator and an independently specified reference | Match canonical success, refusal, exhaustion, force support and least collision on two environments. Exclude the broken legacy paths. |
| 2 · Evidence | Capture a fresh claim, formalization, rejected rival, exact source, generated goal, proof and scoped review in one journal | Rebuild both graphs. Mutating a premise reopens the right users. A new grant cannot silently change an earlier release. |
| 3 · Choice | Compile the 30, 63 and 85 obligations with the permitted observer and budgets | Preserve necessary preparation, expose the impossible strict menu and select or refuse by future and acquisition deadline. No hidden row in decision logic. |
| 4 · Transfer | Run 21 with the two raw replies in a clean recipient. Repeat 12 under its own version. | Match all transitions after deleting origin access. Reject swapped decoders and unauthorized routes. Test crashes, conflicts and ambiguous sends. |
| 5 · Pilot | An unseen private research task with a second custodian and an approved contract | Independently check the packet, recover and do new work. Report all failures. Keep physical, public and unbounded services separately gated. |

**Hard release blockers.** Freeze the wire tags and ceilings. Prove or bound arithmetic safety. Resolve or disable incorrect legacy proof paths. Validate the independent reference against every enabled lowering. Require evidence for authority, recovery, observation of side effects and conflict handling on the actual service. The finite demonstration supplies a target for these tests. No real owner has authorized the sample transfer.

**Implementation boundary.** Start with one local writer per authority domain and versioned outbox recipients. Keep content-addressed evidence separate from rebuildable indexes. A source body can be subject to retention constraints, including removal. A digest or locator can itself be sensitive. Preserve only permitted evidence of the loss. A sanitized public view must be freshly derived and tested against the audience rule. Never publish the private SQLite file, provider paths or internal proof packet by default.''')
add('Disposition and the decisions still requiring authority', '''There is enough to implement a bounded, exact core. Choose the smallest independently testable service with a genuine next use. Require every future extension to supply the access, operation, resource and correspondence evidence it needs.

| Decision still owed | Recommended disposition for the private pilot | What would change it |
|---|---|---|
| Who obligates whom to act? | Explicit accepted duties with budget, expiry and arbitration, including preauthorized standing duties. | A new adopted enactment law with a progress argument. |
| What may each observer learn? | Whole-transcript ceiling per audience and coalition, private diagnostics only under a grant. | An approved weaker ceiling or a more restrictive real channel. |
| Who can continue the same participant? | Lineage plus preserved capabilities and authority. Otherwise make a descendant or record a gap. | A tested succession and revocation protocol under the intended failure model. |
| What constitutes conformance? | finite-1 only, bytes and semantic witnesses compared independently. | Passing cross-host tests for an explicitly enlarged profile. |
| Who may promote historical claims? | Keep scoped evidence and original speakers. Route all 99 limited interpretations through review. | A source-specific interpretation witness and the relevant authority. |
| What discovery or physical claim will ship? | First prove reusable finite inquiry in a prospective trial. Keep controlled phase separate. | Preregistered, independently reproduced performance or physical evidence. |

The [decision register](Decisions.md) gives all twenty defaults, a test for each, the six authority and evidence boundaries and the 33 original questions. The [implementation audit](Implementation.md) preserves the 32-word compatibility reference. The [coverage appendix](Coverage.md) explains how each source and proof was treated.

**Final recommendation.** Make a successful first build answer one question, justify the legal path to that answer, deny an excessive release, survive the loss of the original process and answer a new question. At each point another person should be able to identify the assumptions, inspect the evidence and say exactly what would break the claim. That is the smallest end-to-end implementation that tests the architecture.''')
write('Blueprint','\n\n'.join(report).replace('5835 onward','5835 → 6046'))

def norm(t):
 import os
 def fix(m):
  x=m[2];return m[0] if x.startswith(('http','codex:','#')) else ']('+m[1]+os.path.normpath(x)+m[3]+')'
 return re.sub(r'\]\((<?)([^)\n>]+)(>?)\)',fix,t).replace('transcript.txt:239)','transcript.txt#L239)').replace('I rederived it, checked the programs, and','The preceding study rederived it, checked the programs, and').replace('I checked','The prior study checked')
write('Blueprint',norm(P('Blueprint.md').read_text()))
base=read(D/'Decisions.md')
decisions='''# Decision register · implementation edition

[Blueprint](Blueprint.md) · [Query the register](queries.sql) · [Acceptance matrix](tests.tsv)

**Decision 04 is the controlling correction.** Filter by the whole obligation before ranking. Require every remaining branch to discharge the question on time, respect the audience and leave the promised future. Price only viable plans. Decision 20 now includes a concrete before-loss acquisition bound. Decisions 11 and 12 require a binding between the stored bits and the exact decoder. None of these recommendations asserts fresh owner ratification.

'''+cut(base,'## Six','## Twenty')+'''

## Twenty decisions and falsifiable acceptance tests

These are test specifications. The coverage record identifies executed checks. The corresponding database view is `current_decision`.

'''
for r in dec:
 decisions+=f'''### {r['id']} · {r['topic']}

{r['text']}

**Basis and limit.** {r['basis']}

**Acceptance.** {r['acceptance']}

'''
decisions+=cut(base,'## All 33','## Frozen')+'''

## How to record a ruling

Append an event identifying the actor, scope, exact decision version, chosen alternative, effective causal cut, expiry, dissent, and any superseded authority. Bind the supporting evidence and conditions for reconsideration. Re-evaluate the dependent grants and claims. A signature activates only its named scope. A checked theorem continues to depend on its own assumptions. A later choice changes which theorem is useful without changing its proof.

[Original decision questions](../obl-blueprint-20261220/Decisions.md) · [Historical grounds](../obl-reconciliation-20261220/grounds.tsv) · [Previous synthesis](../obl-final-20261220/Decisions.md)
'''
matrix=['## One disposition per original question','','The question text here is a short paraphrase. The linked register item preserves its wording. Each rule is the recommended interpretation for this edition. The database maps each proposal to its source and decision group.','','| Register item | Question | Disposition |','|---|---|---|']
for r in csv.DictReader(open('dispositions.tsv'),delimiter='\t'):
 path=P.home()/'ArkenOS/qntm-oblsk/obelisk/spec'/r['item']/'text.md'
 line=next(i for i,l in enumerate(path.read_text().splitlines(),1) if '**'+r['label'] in l)
 matrix.append(f"| [{r['label']}]({path}#L{line}) · {r['item']} | {r['question']} | {r['rule']} |")
decisions=decisions.replace('## How to record a ruling','\n'.join(matrix)+'\n\n## How to record a ruling')
write('Decisions',norm(decisions))
write('Implementation',norm('''# Implementation audit · what the first build can trust

[Blueprint](Blueprint.md) · [Release decisions](Decisions.md) · [Proof log](proofs.log)

## Current disposition

Treat Rust as the host for the first compiler and exact evaluator. Lean checks the independently stated core and submitted finite evidence. Use the Python and JavaScript tools to construct, challenge and inspect evidence. The semantic result of a live choice must be supplied by an admitted term or be recorded as a distinct external input. Retain frozen Swift on the shared test domain. Do not make the research browser or graph a source of mathematical truth.

The full token inventory below covers compatibility. The trusted pilot admits only the finite-1 subset in section 5 of the blueprint. Guarded inquiry requires a declared extension. A live owner exists by an authorized event. The model declaration has file scope.

| Item | Evidence now | Limit to preserve |
|---|---|---|
| D7 input, other, change and recovery | Construction on finite attained patterns with explicit access, constants and costs | The access and cost model are supplied. |
| 224-program bridge | 3,936 exact scoped checks bound to 23 banks | One finite edition. Host projection and prose correspondence remain separate. |
| Later programs | Static binding check against records of 5,211 Lean judgments across 367 program entries | No claim of 5,211 independent inventions. |
| New TwoTap example | 25 Rust judgments, 86 transition and 193 Boolean gate equalities in Lean | The reader binds the tests. A proof of arbitrary source elaboration is open. |
| Live service | Earlier controlled local commits, restore and new inquiry | No remotely durable succession or exactly-once guarantee. |

### Dependency and failure policy

Keep unimplemented terms parseable under their declared legacy dialect. Reject their execution in the pilot before side effects. For each supported target require a feature manifest, a total preflight of bounds, canonical failure semantics, independent source-to-goal checks, authorized axiom policy, mutation controls and byte comparisons. No generic fallback to an approximate or more permissive implementation. Preserve negative results in the same index as successes.

### The exact new case

[TwoTap source](TwoTap.obl) · [Rust result](TwoTap.receipt.json) · [Transition and gate checks](TwoTap.lean) · [Separate reader](check_taps.py) · [Eight acquisitions](taps.json)

The first six supplied columns are the unit, answer, two selected private replies and two request bits. All computed outputs precede the expected-answer suffix. Decoding the state does not use the request. Guarded transition uses that decoded state and one decoded request. The suffix is test evidence, restricted to the harness. The finite batch is a truth table. A production participant would receive its own permitted readings and a revised packet with a licensed decoder, never a public dump of the table.

## Historical parser and backend audit

The following source survey is retained at the original inspection cutoff. Later results in the table above qualify its release assessment. File anchors refer to the versions then inspected.

'''+read(A/'implementation/Source-Audit.md').split('\n',2)[2]))
e=read(D/'Evidence.md')
coverage=f'''# Search coverage and verification

[Blueprint](Blueprint.md) · [Thread locators](thread.tsv) · [Ranges](ranges.tsv) · [Verification log](register.log) · [Checksums](SHA256SUMS)

## Main thread and cutoff

The matching [main thread](codex://threads/01a294a0-bbcb-7770-878c-b70ac3780903) is identified by the original wording and screenshot, the report’s dimensions, the linked folders, the subsequent challenges and the final delivery. This edition follows it through {th['records']:,} physical rows, {th['counts']['request']} user requests, {th['counts']['final_answer']} final answers and {th['counts']['commentary']} public progress messages. The extra context item contains workspace instructions. The final exchange requested an iPhone reader. The research answer immediately before it is the substantive endpoint for the architecture. [Source fingerprint](thread.json).

The source log has response messages and completion events. The [locator list](thread.tsv) uses response-message rows and text digests. The previous graph’s 11 main-turn markers used adjacent event rows and stopped at 4520. Both sets remain identifiable. The report accounts for every user request and public answer through this cut. The check does not interpret every tool payload or repeat every prior experiment.

## Fresh checks in the implementation edition

| Material | Verification performed | Remaining limitation |
|---|---|---|
| Direct register | Rehashed the 29 current ArkenOS texts against both saved columns and located [all 33 question labels](dispositions.tsv). | The dispositions are recommendations. |\n| Four editions | Rehashed all 51 + 169 + 336 + 209 manifest entries. All 765 matched. | Integrity against the saved manifests. No independent redating or source recovery. |
| Broader source sample | Recomputed all 169 physical prefix hashes for 150 histories and 1,146,943 rows, including compressed segments. [Result](ranges.log) | Same earlier cut, not a fresh reading of every provider. |
| Historical program bridge | Rejoined 224 byte digests and receipts, all 3,936 ordered checks, their statements, goals, projections, bank locations, recorded axiom dependencies and witnesses. The 407 interpretations retain their own scope. | Source and earlier proof-record check. No replay of old native fixtures. |
| Later finite projections | Verified 367 program entries and 5,211 command lines, projection values, source hashes and matching logged declarations. [Machine totals](snapshot.json) | This compares existing evidence. A proof of the whole compiler is still open. |
| General proofs | Checked Uniform, Release, Repairs, Boundary, Rigidity, First and Conservation directly with Lean 4.36.0, one worker, warnings as errors. [Dependencies](proofs.log) | The premises, formal statement and real-world interpretation remain separate. |
| New acquisition work | Searched 73 shortest orders, cross-checked 146 branch optima by an independent frame representation and calculated 64 fresh transitions. Tested every seven-letter schedule for common raw reply positions on 85. | Exhaustive under this menu and protocol only. Search lower bounds are computational. |
| New program | Ran only the new TwoTap circuit with the pinned Rust binary. Independently matched all 241 named values and 25 commands. Lean accepted 279 closed transition and bit-plane checks. | The independent source reader and construction of finite witnesses are host code. |
| Transfer | [Clean successor test](handoff.log) across 32 inputs. The pure step agrees at 4,096 table and action pairs. Faults expose the cost of a mislabeled or corrupted record. | Fixed decoder, simulated grant, no live external service or intact-record guarantee. |
| Current graph | {s['objects']:,} objects and {s['slots']:,} slots, integrity and foreign-key checks plus change-impact tests. [Queries](queries.sql) | A rebuildable private projection. No production policy engine or ongoing background capture. |

## Earlier provider investigations and proof scope

The following is the scope record carried forward from the last research report. References to a pass or a new study in this historical record refer to that report. The newly repeated checks are listed above. This is the distinction between locating data, screening it, reading it for meaning, checking the translation and proving a result.

'''+cut(e,'## What the successive','## Verify and trace')+'''

## Reproducibility and privacy

Preserve this folder and the sibling source editions for full path resolution. The HTML embeds its reading text, lookup tables, command explorer and local simulation. The PDF contains the report, decision register, implementation audit, coverage, the 99 review dispositions and a tappable handoff demonstration. The historical readers remain available as evidence of earlier recommendations. Treat all files here as private. Neither the HTML nor the database is an audience-filtered export.

1. Verify the delivered manifest with `shasum -a 256 -c SHA256SUMS` from this directory. Use a separate scratch copy for regeneration. Compare logical SQLite rows if SQLite page layout changes.
2. `trace.py` indexes the specified main log. `ranges.py` checks the prior prefix set and requires zstd for compressed histories. The main log can grow. Use the recorded row cut for a historical comparison.
3. `custody.py` computes the minimax trees. `frames.py` challenges the resulting depths and writes the menu-order decoder tables. `twotap.py` creates the separate raw-reply encoding and runs only the new source after checking the binary digest. `check_taps.py` validates this packet and emits the closed Lean tests. `handoff.py` tests the new packet and successor. `proofs.sh` invokes direct Lean checks. No project build is needed.
4. `register.py` validates the four prior manifests, reconstructs the SQLite projection from the preserved ledger and emits the browser data tables. `compose.py` integrates the source chapters, decisions and original audit with the current findings. `render.mjs` builds the offline reader. `qa.mjs` tests it and prints the intermediate PDF. `phone.py` adds persistent navigation and verifies every destination. The paths in these scripts reflect the local workspace.
5. The [earliest reader](../obl-blueprint-20261220/index.html), [settlement](../obl-settlement-20261220/index.html), [reconciliation](../obl-reconciliation-20261220/index.html), [boundary note](../obl-a1-a2-derivation/Findings.md) and [final research reader](../obl-final-20261220/index.html) preserve the original arguments and interactive studies. Use the decision register of this edition when defaults differ.

**Limits.** A prior archive may now be disconnected. A sealed or metadata-only conversation supplies no missing text. No independent custodian, external deployment, new physical measurement or public dissemination was attempted. The original role and attribution limits continue to apply. Unknown private context can require a new formulation, never an invented source.
'''
write('Coverage',norm(coverage))
