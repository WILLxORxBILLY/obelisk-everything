# Dependency graph and theorem ledger

[Remote observations](pins/09.tsv) give full commit IDs for the source keys below. Earlier observations preserve changed heads. Local proof files are relative to this ledger's own commit. An edge is a mathematical dependence unless labelled historical or conditional. A source location is not a claim of independent replay.

```mermaid
graph TD
  E["G01210 two kernels"] -. historical .-> A["Record and target"]
  F["F12, F13, F18–22"] --> A
  F --> S["Positive closure and Orbit"]
  S --> K["K simultaneous kernel"]
  K --> R["R invariant readouts"]
  S --> P["Envelope positive presentation"]
  P --> R
  R --> J["J closed-target bit"]
  L["Relations plus two-coset cover"] --> J
  K --> O["O reversal rank bound"]
  O -->|independent and order three| T["Slot triangularity"]
  K --> M["M answer table"]
  A --> M
  M -->|affine plus products| C["Price specialization"]
  M -->|specified law| Q["Q joint ranks and marginal obstruction"]
  D["G00580 signed defect"] --> Q
  A --> B["Boundary universal peers"]
  K --> Z["Swap gaps"]
  ER["Entropy response"] --> Z
  Z --> LS["Listening: odd membership class"]
  LS --> TR["Triangle: three separate histories"]
  S --> TR
  LF["Four: local obstructions"] --> TR
  A --> H["Half reciprocal histories"]
  H --> N["N no later activation"]
  F --> N
```

## New results

| ID | Test and exact conclusion | Evidence |
|---|---|---|
| K | Connected spanning seeds, finite covering list, all words and all targets. Kernel = Hom(P,H). | [Kernel](Kernel.md), Lean kernel_iff. Splitting written. |
| R | With a positive edge, binary additive firing sums factor through total profile action iff the readout kills H. With every positive triangle tested, crossing conservation has the same criterion. | [Readout](Readout.lean), [crossings](Crossings.md). General abelian weights written. |
| J | Return at one target, extra marking, two-coset cover. The common bit is zero iff the displacement lies in H. Every attained return has zero bit. | [Loops](Loops.lean). Stabilizer and even-cycle criterion written. |
| O | Use each named seed once. Reversed positive edges have rank at most dim R + dim H for equal actions. | [Order](Order.md), general proof and [finite controls](logs/order.txt). |
| M, C | On a fixed action fibre a requested t by k table needs tk bits. Certifying one table costs tk−1 products for one output when tk positive. | Written deduction from K and the independently compiled Price theorem. |
| Q | Full target and dual output menus. Joint laws first determine all frequencies at order min(t,k). Centered product span counts nonzero matrices through that rank. | [General proof](Questions.md), [native finite test](Matrix.obl), [counts](logs/census.txt). |
| N | One nonzero row displacement in a reciprocal binary history view forbids reactivation after silence. An active plane violates this identification. | [Lean](NoActivation.lean), [interpretation](Interfaces.md), [native control](Activation.obl). |

[Final Lean reports](logs/lean-all.txt) cover the four new modules plus their imports. [Fifteen independent builds](logs/sources.txt) cover selected upstream modules. [Replay guide](Replay.md) separates written deductions, emitted certificates and failed drafts. These results are new here relative to the reviewed source claims. No external priority claim is made.

## Evidence spine

Base d92abba. Under `1-obl-language/20261222-repo-obelisk-obl-foundations/`, read `conversation/main.md` request 7158 at line 1790 for the single launch, and `sources/spec/{D2,D4,D6,F8,F12,F13,F18,F19,F20,F21,F22}/text.md` for the semantic boundaries. D6 line 27 explicitly distinguishes authorizing and selecting. F13 requires textual order, F19 preserves a transformation, F20 leaves extensions open. `deep-pass-20261222/open-questions/WHY-A-STEP.md` §7 records adoption of witnessed positivity. The premise ledger lines 29–35 record reading I and present-state selection and qualify P2. These are decision records, not recovered verbatim copies of every original chat.

December 21 locations below are under `recovery-20261228/reports/`. Use `Codex-verbatim-load-bearing-excerpts.md` for G labels and `Codex-15-minute-checked-excerpts.md` for screen labels. These are transcriptions from displayed material, not native session bytes. The midnight chain, operational spine and breakthrough reading map are retrospective. Original images and all missing native turns were not reconstructed here.

| Evidence | Constraint carried forward |
|---|---|
| G01212, G01210, G01205 and G01224 | Incidence duality separates hidden inputs from interchangeable constructions. Force requires an inhabited fibre. K asks which construction differences can occur simultaneously. |
| Atlas S10-F0017 as reported in the midnight chain | Explicit import of Reductions. No inference of direct exchange merely from parallel terminology. |
| G00580–579 at 6:48, G00575–573 | Projection residual, variance and counted crossing under a declared experiment. Equal averages need not identify force or support. Q keeps the entire family of signs. |
| S08-F0180 and G00308, G00306/305 | Correction uses fibre recovery. Shared cost counts the actual queried columns. The 8:18 reopening of Fork is reported by the recovery chain, with view attribution qualified. |
| G00219/217/216 and G00203 | Recurrence and stability need calibration and stationarity hypotheses. The chain continues to arithmetic tests and an unfinished 10:47 step. No transfer of those arithmetic assertions into K. |

## Four research lanes

Paths use the indicated prefix at each pin. Proof status refers only to this checkout.

* **Shared a633699**, `new/`. execution-selection/Pair.lean supplies the fresh construction argument. preservation/README.md separates preservation targets, two-ends/Ends.lean separates projections, shared-boundary/Interface.lean (rebuilt) gives peers_iff and stable_iff. These agree with the answer-row test under arbitrary reply words. The five published study directories also include first-principles. No package for the reported fourteen further local studies was found on this head. In particular Participation, Five Assumptions and Accessibility from that session are not treated as imported. The entropy study of the same name is separate.
* **Report 29b914c**, `new/report-parity/`. before/Orbit.lean and Envelope.lean (rebuilt) supply orbit and marking tests. GEOMETRY.md has a written finite index bound. The proofs here requiring Covers state it explicitly. before/HISTORY.md uses a specified trace reading, crossed/README.md gives the parity control. access/ACTORS.md and native/WORD.md distinguish probes from reuse of the unknown as an actor. PORT.md hides a marking forever with a restricted interface. Local.lean and Collision.lean (rebuilt) bound internal tests. native/RELATION.md gives equal internal tables. Relations.lean (rebuilt) identifies the common relation bit. Its written geometry classification is separate.
* **Entropy cb8b6d6**, `new/entropy-geometric-frontier-20261228/`. history/README.md and proofs.md distinguish direct evidence and derivation. Geometry.md, Realization.md and Transfer.md separate conditional entropy, carrier and acquisition. crossing and intrinsic test the 294-context construction against the packet. weight, sweep and execution add explicit swap and counting rules. persistence tests cyclic reuse and obligation tests whether the demands themselves follow. necessity/README.md and sources/README.md distinguish the minimum-memory test forcing the 512-to-one ratio from the changed observation problem that defeats it. participation/reach/Reach.lean and slot/{Slot,Return}.lean (rebuilt) supply path detection, triangularity and pattern capacity. The four crossing classes for three pairs, the five-line frame constraint and the real charge result are source results, not a universal frequency law. An invariant real commanded-slot charge, real fired charge and binary fired charge solve different equations.
* **Open fa8a0e8**, `new/open-exploration-20261228/`. origin/{Frontier,Switch}.lean and existence/First.lean (rebuilt) separate determined contacts from calls and conditional activity from storage. dependence/Context.md tests cancellation of a prefix, unlike ordinary right congruence. invariant/{Price,Path}.lean (rebuilt) measure separation from all returns. Reciprocal.md separates real words from linear reachability. Motion.md and Dual.md assume the whole XOR-closed history algebra for their finite classification. N imports only the weaker word theorem Half.lean (rebuilt).

## Claude sources and scope

| Head | Exact location | Use or boundary |
|---|---|---|
| 0b49eb6 | START-HERE.md | Relocation and archive identity only. |
| a05821e | deep-pass-20261222/second-session/THE-THREAD.md, version 5 preamble | Withdrawal of the assumption that contracts form a single run. |
| 7ceaebe | deep-pass-20261222/audit-20261228/README.md N2, open-questions/CURIE.md | Reading N withdrawn. Equivariance on a finite record constrains a deterministic rule. It does not select one. |
| 9ea0203 | algorithm-20261223/ALGORITHM.md and checks/lean/Chain.lean | Distinguish realizable transfer and four-wire reports from arbitrary latent cells. |
| 9899f5f | obl-20261223/DERIVATION.md, checks/Next.lean, f22_exact | Canonical future state given the view. The view and next-action problem remain parameters. |
| ce8b86e | framework-20261223/CHAIN.md steps 83, 85, 87, 93, 122 and checks/{OnlyThoseTwo,OneOpposite,EllisBranch}.lean | Keeping and deduplication premises matter. Order confluence assumes pair-local permission. The two-or-four result uses a two-sided signed view. copies_do_not_help tests a particular incidence configuration. |
| 0af9f15 | framework-20261223/checks/turok/obl/{Ten_1_Cells,Block_1_Tests}.obl | Supplied exact and likelihood columns differ. A chance estimate cannot exclude a pair. |
| f90f0c7 | beal-pickup-20261223/NEW-RESULTS.md | Pickup after a visible unfinished step, not evidence that the overnight argument was complete. |

These branch references are scoped readings and source comparisons. The full archive, every transcript, every entropy continuation artifact and all independent proof suites have not been audited. No older verification claim is upgraded by inclusion here.

## Subsequent advance

[Snapshot 10](pins/10.tsv) adds 1588fe8, report-parity/access/COMPILE.md and Compile.lean. The stated compiler ranges over fixed-size connected internal tables of rank at least four. It uses labelled positions as actors and a repeated position-zero endpoint comparison. Conditional on that theorem, any threshold on **the size of the formal kernel calculated from that very table** can be tested by one such word, since formal closure, its H and the rank of D are functions of the table alone. The same statement need not hold for a hidden ambient realization with further identifications. This compiler cannot identify which of two equal-action histories occurred from their common final profile. The four-name star has rank two and lies outside the positive class.

## Two ways to hide a difference

In the signed trace setting (entropy participation/trace/Center.lean, internal_iff), under the stated algebra assumptions a cyclic linear reading can have support only on the silent part of the allowed span. Enlarging that span can remove support. In our binary lift setting it is instead the translation subgroup H that invariant firing bits must kill. For the three-name path H equals the radical, while for the seven-name path H is zero and the radical is not. The two tests even have different codomains. Identifying them because they both mention silence would erase the obstruction in the seven-name example.

The same caution applies to syntax. The report lane's before/HISTORY.md separates two ordered trees by a chosen finite compositional reading. AB and BA have identical formal parity whenever both are positive. No further linear probe of that common parity tells them apart. The order theorem instead compares lists acting on one target. On a positive pair, starting at A, AB ends at A+B whereas BA ends at B. A profile comparison can see this order because the second command acts on the output of the first.

[Observation 11](pins/11.tsv) adds d1782f1, access/native/FIVE.md and FiveTables.lean. A closed-target word whose **fired occurrences** form a connected five-position roster satisfies the global silence promise by summing its displacements. Under the source's finite connected extra-dimension hypotheses, the reported twenty-turn test on those five retained actors therefore reads J. This conditional deduction needs the fired roster as input, including copies and access to the original first value. A profile-only endpoint does not supply it. The five-role certificate was not rerun here.

## Observation 12 — what changing the order can expose

[Verified tips](pins/12.tsv). [Swap theorem](Swap.md) combines K and J with the response matrix of 21a08a8, new/entropy-geometric-frontier-20261228/reduction/{README,Sources}.md. The distinction between old parity, one arbitrary probe and two arbitrary probes changes the order problem. The new fixed-action criterion uses no probability or classification. The claim about the entire exterior square across actions additionally uses the connected-start classification. [Lean](Swap.lean) covers the operator and observation identities. The set equality and rank bounds are written proofs.

The other changes limit what can be inferred about execution.

* 454bf33, framework-20261223/CHAIN.md, steps 90, 93 and 130. Pair-local accumulating availability preserves makeability. Generating functions count constructions with specified weights. A count need not specify which history occurs.
* b935172, new/report-parity/access/{FIRING,POSITIVE}.md and Realize.lean. In the stated retaining model a final positive comparison is equivalent to makeability of a product. A connected internal table can itself be recognized by a fixed positive expression. Neither supplies arbitrary new columns or turns indefinite postponement into a negative answer.
* 5d2321a, new/open-exploration-20261228/sparse/{Boundary,Completion}.md. Separate the formal span of reciprocal rows from executable representatives. Its cost for extending the reciprocal algebra is not a probe cost in the alternating space here.
* a633699 remains the shared-boundary head. No additional local studies were assumed.

[Observation 13](pins/13.tsv) adds report-parity 9f3354c. The two positive shapes in access/native/FIRE.md test the stipulated connected five-role relation by ranging over assignments. This suggests looking for a retained connected set of actual actors in the swap problem. It does not supply such a set or a test for arbitrary histories.

## Observations [14](pins/14.tsv), [15](pins/15.tsv) and [16](pins/16.tsv)

* 9ea0203 algorithm-20261223/ALGORITHM.md §4 → [Listening](Listening.md), [native receipt](logs/listening.json). Apply the ordered collision, joint force and repair protocol to the six cases. The suffix question is asked separately for streaming state.
* 21a08a8 reduction + Swap → alternating radical difference → token membership reading → [Lean deletion criterion](Listening.lean) → odd class sufficiency. Matched doublets give necessity. These last two applications and [length bounds](Cost.md) are written proofs. The finite 16-state lower certificate is checked in Python.
* 8ac122a and b8ff79b, open-exploration generation/{README,Profile}.md. A response program on old coordinates can be available even when the operation never occurs. The membership calculation here uses occurrence data absent from old profiles. Cases 4 and 5 exclude a reduction to those profiles alone. Different domains preclude transferring the completion theorem directly.
* 47652d2 report-parity operation/{FAIR,TOGETHER}.md. Shared positive syntax at different starting assignments can continue indefinitely. Here the starting table is fixed and the history varies. Even if an exhaustive future follows both cases 4 and 5, a common future cannot undo the original loss of the name distinction from profiles. Exhaustiveness supplies positive trees without specifying which past acts were shared.
* 4b1d269 sparse/Observations.md uses cumulative suffixes for reversible tests. The suffixes here are required to be observable at every letter on both runs. The language and framework updates at 14 are contextual. The shared head remains a633699. No unpublished local work is used.

## Observations [17](pins/17.tsv) and [18](pins/18.tsv)

[Triangle](Triangle.md) removes the need for shared occurrence labels from Listening by using one extra positive target. [Triangle.lean](Triangle.lean) proves uniqueness under local overlap and checks the XOR specialization. [Four.lean](Four.lean) proves the three finite obstructions. The lifting to all duplicated trees, separate lower bound and unconditional bounds are written proofs.

* e8ab650 algorithm-20261223/checks/lean/Chain.lean, turn_forced and production_forced. The forcing arguments use hypotheses including separation. Our formal space deliberately has a radical. The triangle decoder requires the stated linear turn and the sum law on the three current values. It does not invoke uniqueness of operations on nonseparating spaces.
* 2f94afc and 8de10ac open-exploration generation/{Actors,Local}.md. Promotion of an arbitrary query and actual local realization are different tests. The triangle needs only an already positive product. This removes the preparation obstruction for this third target, leaving application of a common word and retention of named trees explicit.
* [Updated four-lane inventory](pins/inventory-18.txt) from python3 inventory.py 18 includes these source revisions. The fourteen reported shared-boundary studies are still unverified.

## Observations [19](pins/19.tsv) and [20](pins/20.tsv)

[Inventory](pins/inventory-20.txt). Triangle → [Six](Six.md) drops the one-probe premise. The signed-permutation formula is a written proof. [Six.lean](Six.lean) checks 17 actual failures, with the graph census and lift checks separate. No inference from bounded survival.

* 8d2371f operation/COST.md gives the exact cost to separate two assignments by positive acts. 7f38e3b operation/{LAST,READY}.md isolates one remaining comparison choice despite recurrent availability. Here assignments coincide and the words vary. Distinct quantities are the number of supplied projections and the number of positive products executed.
* 47d139c sign/README.md gives an entropy minimum for a distribution of responses with four specified signs. Token signs in Six are deterministic F parities. A law on words is unnecessary.
* 0516db6 continuation/{End,Monitor}.md distinguishes a function of a finite table from a word reading it inside the system. The signed response is an external equivalence calculation. A specified monitor would require its own access analysis.
* 326fc2a algorithm-20261223/ALGORITHM.md row 69 gives braid forcing with separation. The passage identity alone does not prove completeness of local rewrites of histories. 12d4219 open-questions/CURIE.md withdraws the earlier unrestricted symmetry reading. Relabelling the bank in Six is implemented by a common prefix. No symmetry of sampling or choice is assumed.

[Observation 21](pins/21.tsv). Six → [Runs](Runs.md) adds two collisions, the common reduction exclusion and a matching-component criterion. The Lean list now checks 19 shapes. The exclusion uses a Python fixed point. The other heads include f2b93c5 on double orthogonality and 68e2c37 continuation/Feedback.md on consistent self-testing in the history monoid. Neither provides the missing event order for free here.

[Observation 22](pins/22.tsv) · [updated inventory](pins/inventory-22.txt). [Horizon](Horizon.md) uses the signed-permutation reduction for a finite two-word search, with a known failing bank as a control. Sign.lean checks the marked transfer and accumulator identities, with no axioms in their dependency report. The complete search is C++.

45d3b56 events/Start.md separates an actual performed event from an occurrence while checking a model. The six records are conditional on performance. At 4d1e506 algorithm-20261223/checks/produce_count.log, terminal tests and fixed readers yield different counts. Here too a fixed set of six lists is a specific interface. Extending it by a terminal comparison would change the question.

Six.fails273 → common prefix ABCDGEHD → [Six.seed_failure](SeedBank.lean). This stronger collision eliminates every bank using only starting names, with both duplicates retained. The two surviving shapes require at least two and three preparatory products respectively for the two stars and the single star.

[Observation 23](pins/23.tsv) · [24](pins/24.tsv) · [inventory](pins/inventory-24.txt). Six + Runs → [Star](Star.md) removes shape 270, leaving only 11. The collision and both original response masks are Lean verified. The pendant-path identity is a written proof used to find the construction. The sign search alone would not certify the ordered lists.

* c860375 events/{Counts,Birth,Marks}.md separates directed counts and occurrence information. The new construction balances ordered lists through two distinct endpoint exchanges. 5cd8fea presence/{Origins.md,Seeds.lean} proves recovery of readings by induction on actual product supply. Agreement on supplied probes propagates under that hypothesis. Our readings vary over histories and the same supplied targets leave the extension response open.
* cbce668 flexibility/README.md varies the probe construction. Here the additional comparison column and listener are fixed across both words and used only for separation.
* c2fb94a and 2e17776 algorithm-20261223/ALGORITHM.md distinguish cost, cases and joint forcing. At 2e17776 checks/lean/Chain.lean proves XOR for compositional silent-zero comparison under the stated addition laws. That result concerns combination of comparisons. It supplies no alignment of two positive event lists.

[Observations 25](pins/25.tsv) and [26](pins/26.tsv) · [inventory](pins/inventory-26.txt). Runs → [Stages](Stages.md) extends the exclusion on shape 11 to unequal local words. C++ verifies the transition by linear elimination and enumeration. Lean checks the endpoints and induction separately. Terminal.obl checks an auxiliary finite implication. Star → [Clock](Clock.md) proves the fixed-length ambiguity theorem, exact binary repair and asymptotic uniformity by written arguments. Lean checks the fixed-length star collision. [Star publication verification](logs/star-publication.txt).

* 145e19a operation/{SUPPORT,EQUAL,BALANCE}.md and {Support,LocalCounts}.lean recover information about candidate tables from role parity support or outgoing counts. In Stages the equations instead constrain marked occurrences of a pair of schedules with a fixed table. Matching ordinary ordinals is necessary to justify the equations. Unordered support alone gives no such correspondence.
* b0c0f46 operation/{CENSUS,OPPOSITE,UNIFORM}.md. The 232 bound in OPPOSITE concerns ten role parities on the six-site geometry with the stated contact coverage. It does not bound the length of equal lists on eight sites. The almost-sure identification theorem in UNIFORM prompted the fixed-block mixture in Clock. Ready pairs of fresh trees and independently scheduled turn names are different sampling spaces.
* f75e0e2 presence/{Space,Witness}.md and a313fb3 presence/Duration.md distinguish temporary construction space, witnessing a distinction and counting performed acts. The rank threshold for counting new permanent positions uses irredundant supply. Here the two 52-turn cases are given the exact schedule length and still differ in response.
* e9f9636 algorithm-20261223/checks/lean/Chain.lean counts the equivariant production rules under its separating-space assumptions. Production of chosen targets and their ability to distinguish subsequent words are different tests. No extra production permission was used.

[27](pins/27.tsv) · [28](pins/28.tsv) · [29](pins/29.tsv) · [inventory](pins/inventory-29.txt). Six → Clock → [Directed](Directed.md). For two stars the signed count gives a one-dimensional integer kernel and eliminates reversal of one star alone. Hence the space in Clock has dimension at most one. Lean checks the local transfer, elimination and parity. The restriction on four marked occurrences and sharpness under splitting one list are written arguments with [checks](logs/timing.txt). Interleave.lean confirms the ordering defect. The length 32 exclusion uses oriented-search.cpp. The all-sign distance 24 proves optimality of the timing example for the weakened interface.

* 0311fc3 operation/{NORMAL,CONTACTS}.md separates the existence of a shared realization of meaning contacts from recovery from a sampled individual history. bedf8ac operation/WAITING.md gives expected wait at most 28/11 under a specified law after 44 acts. Directed asks for existence of a pair with the same six individual lists on a fixed table, without a measure. Under the separate iid law of Clock the new alternatives for limiting optimal response success are 1 and 1/2.
* f8884ba lineage/{Interface,Supply}.md gives a blocked-set test for unknown initial supply, 38e1f1d lineage/{Masks,Rigid}.md gives complete reversal of origin even for rigid endpoints. Identifying all the tokens in Directed also leaves a possible hidden difference. Its coordinates are F parities, not supply choices. The weaker timing case realizes reversal. The full timing case remains open.
* b745827 threshold/README.md separates recovery under a record-dependent extra turn even at equal weights and equal conditional bias. Here the explicit repair using a directed leaf-pair sum is a fixed additional statistic. It grants no right to perform an extra turn or observe its output.
* 8c8c844 algorithm-20261223/ALGORITHM.md row 72 concerns comparison over the binary field. The integer calculation is made on the reported events, leaving comparison unchanged. 1005104 checks/Pairing.lean treats fullness under an asking law on charges. The signed crossing counts use a different action. fd7c5a0 checks/{OneOpposite,TwoIsForced}.lean concerns readings lasting through production. 768e4a0 Swap_1_Rule.obl uses its stated stage and finite menu. None supplies a clock or an ordering of coincident reports.

## December 21 portfolio

[Stateful reversible capacity](capacity/Ledger.md) now leads the integration. The earlier results above remain independently indexed. Only their attained response library is used in the new noisy-menu example.
