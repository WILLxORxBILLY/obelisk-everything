# p10-meridian

## 1. What I read

**VERIFIED:** I read `inputs/WD-LIST-20261008.md` first, all **46 Will turns** in `packets/10-meridian-orienting-board/transcript.md`, the architecture and content-drafting exchanges, seal instructions, and `v1/draft.md`, `v1/seal.md`, `v1/primer.md`. I also read the delegate verdict, reconciliation, lineage references and manifest. This staged packet has no `sorting.md` or `rulings.json`.

**VERIFIED:** I read the governing model, migration rulings receipt, aspirational tree, current Hermes contract, and the two required founder turns in packet 01. Repository inspection covered the root instructions, operating authority, historical Meridian synthesis, oversight index, advisor imperative record, current Ideate contract, seal/appendix code, relevant test wiring and CI. I inspected supplied GitHub and host-layout records. No network, agents, repository changes or tests were run.

**REPORTED:** The snapshot is post-migration commit `43c27a7361759088dcc05452ed19915cd23fe5c5` (`REPO-HEAD.txt:1`). Host installation and the archived external oversight repository are receipt claims, not independently observed live state.

## 2. Findings

**VERIFIED — Meridian’s settled structure is complete; its operational implementation is deliberately incomplete.** Will ruled:

> “i'm just going to override you here. there is a heirarchy. top is a guiding principle statement. next are three imperatives - one short run, one medium run, one long run. from there it trees into 3 categories of guidance: os, product, oversight.”

Message **1556577765929648169**, `packets/10-meridian-orienting-board/transcript.md:1608`.

He corrected the count:

> “thirteen is right. top one should be "guiding principle statement".”

Message **1556579079304511569**, same file:1657.

Thus the thirteen objects are one guiding principle statement, three imperatives, and nine guidance objects. The name is anchored by “Meridian,” message **1556591795666812931**, same file:1968. The current repository accurately preserves that hierarchy at `repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:108`.

**VERIFIED — Its purpose is discretionary orientation.** Will described a board that:

> “orients and helps determine what to even first consider when faced with an open ended decision tree”

Message **1556523594119512115**, packet transcript:493. His later instruction explicitly says:

> “Do not create an OS-first ruling or turn Meridian into a permission system.”

Message **1556814879409709107**, packet transcript:2179. These instructions do not select a priority, authorize work or establish a dispatcher.

**VERIFIED — The closure is exceptionally explicit.**

> “Object contents, storage, loading, revision, implementation and propagation remain parked.”

Message **1556886407342063747**, packet transcript:2256. The draft consequently assigns **no downstream pen**, proposes no operational `MERIDIAN.md`, pointers or issue convention, and finds no formal Obelisk change (`packets/10-meridian-orienting-board/v1/draft.md:9`, :21, :25).

**VERIFIED — Later discussion advances location and authorship, but does not supply an implementation go.** In packet 01 Will supplied:

> “this file will be human written only”

Message **1557693921058881597**, `packets/01-agentic-os-obelisk/transcript.md:21`. That turn includes supplied historical wording and pasted assistant explanation; its entire contents must not be presented as original founder prose. His direct location statement is:

> “Yes the MERIDIAN.md file is also at the folder root”

Message **1557698670957301831**, same file:134.

**INFERENCE — Both skeleton readings are defensible, but the parked reading should govern execution.**

| Reading | Evidence and consequence |
|---|---|
| **Legitimate NEW candidate** | Root location now has a founder anchor; the thirteen labels already come from Will. A labels-only skeleton could record settled structure without inventing meanings. Hermes explicitly proposed that smallest version in `inputs/session/aspirational-tree-20261008.md:68`. |
| **Must remain parked** | Creating a board file implements storage and creates an operational-looking artifact. Will parked both. “Human written only” also leaves agent creation of even the structural file questionable. The later session explores application design; it does not issue a file-level implementation order. Its appendix distinguishes proposed outcomes from implementation authority (`packets/01-agentic-os-obelisk/transcript.md:548`). |

**Reader recommendation:** Record **NEW-10-2 as a parked candidate**, not W10. The work list correctly lists no active Meridian order, but fails to give its explicit deferrals durable identifiers (`inputs/WD-LIST-20261008.md:58`).

**VERIFIED — Current repository contradictions concern the record and operating contracts, not a wrongly implemented board.**

- The historical Meridian primer lists horizon lengths as open, despite recording their withdrawal earlier in the same document (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:57`, :89). The newer seal explicitly corrects this (`packets/10-meridian-orienting-board/v1/seal.md:152`).
- Its location question is historically accurate but now incomplete against packet 01’s later root-location statement (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:87`).
- The oversight index still describes blind corner readers, authored packets and a Doriot delegate (`repo/oversight/README.md:11`), whereas the current Ideate contract describes report and post-cut appendix duties (`repo/os/contracts/ideate/SKILL.md:9`). Existing PR **#682**, for issue **#681**, already addresses the stale description (`inputs/github/open-prs.txt:3`).
- Operating authority retains OS-first and one-shot Doriot roles (`repo/os/OPERATING.md:25`, :29, :83). The binding guards-down receipt and current Hermes contract instead place the pen with Hermes on order and remove Doriot as a gate (`inputs/RULINGS-RECEIPT-20261007.md:120`; `inputs/SOUL-current.md:3`). This is broader contract drift; Meridian did not cause or resolve it.

## 3. Map to the work list

All prospective problems, tradeoffs, ease estimates, checks and recommendations below are **INFERENCE**. “NEW” identifies something the index omitted; it does **not** confer authority. Related proposals are grouped explicitly so the packet’s vocabulary does not become dozens of artificial implementation orders.

**NEW-10-1 — Preserve the corrected Meridian record**

- **What:** Preserve name, purpose, hierarchy, count correction, withdrawn durations, exclusions and founder provenance.
- **Will anchor:** “Preserve the count correction and withdrawal of numeric horizon lengths.” **1556886407342063747**, packet transcript:2254.
- **Status:** **Partial, VERIFIED.** Historical repository record exists and contains the hierarchy, but its open-duration entry remains stale (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:89`, :108). Corrected staged seal exists; a newer repository Meridian review was **not found**.
- **Lands:** Existing historical record in `repo/oversight/ideate/`; any separately approved current-status pointer belongs in `repo/oversight/README.md`. Preserve the historical file.
- **Solves / creates:** Reduces repeated reconstruction; can create competing “current” summaries.
- **Tradeoffs:** Discoverability versus duplication; historical fidelity versus present-day clarity.
- **Ease:** **S** for an index pointer; no runtime dependency.
- **Integration/check:** Reads historical record, corrected seal and cited founder turns; reports contradictions and missing provenance. CI has no semantic Meridian assertion.
- **Dependencies/order:** Use the corrected packet; coordinate any index change with #681/#682.
- **Reader recommendation:** **Do now in this report/index accounting**; repository publication remains separate authorized work.

**NEW-10-2 — Root `MERIDIAN.md` skeleton**

- **What:** Thirteen structural headings, with no governing content.
- **Will anchors:** “thirteen is right.” **1556579079304511569**; “Yes the MERIDIAN.md file is also at the folder root” **1557698670957301831**.
- **Status:** **Not started; not found** in the staged repository. Historical evidence mentions a cache-only blank sample (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:166`).
- **Lands:** `repo/MERIDIAN.md`, a cross-domain root object; neither product theory nor an OS runtime module.
- **Solves / creates:** Makes settled shape discoverable; an empty file can be mistaken for active guidance.
- **Tradeoffs:** Visibility versus premature activation; structural transcription versus exclusive human authorship.
- **Ease:** **S**, one Markdown file, no package dependency.
- **Integration/check:** Reads headings and body; reports exactly 1/3/9 objects, correct nesting and any non-placeholder content. Existing CI does not prove this.
- **Dependencies/order:** Requires an explicit reopening that resolves agent creation versus human-only writing. No board-specific open PR found.
- **Reader recommendation:** **Do later**; retain as a parked candidate.

**NEW-10-3 — Author the thirteen objects’ contents**

- **What:** Will supplies the guiding statement, three imperatives and nine guidance meanings.
- **Will anchor:** “we are not establishing the state of the objects in here.” **1556595555126218795**, packet transcript:2118.
- **Status:** **Not started; not found** as governing repository content. The agent’s filled draft is recorded as an error, not adopted content (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:140`).
- **Lands:** Future `repo/MERIDIAN.md`; human authorship.
- **Solves / creates:** Supplies actual orientation; vague text can increase interpretation disputes.
- **Tradeoffs:** Specificity versus durability; shared direction versus research independence.
- **Ease:** **M**, semantic work dominates; no required code.
- **Integration/check:** Reads each supplied object and provenance; reports absent meanings and assistant-origin wording. No existing test establishes founder adoption.
- **Dependencies/order:** Will reopens content; resolve file status first. Do not duplicate W9’s theoretical reconciliation.
- **Reader recommendation:** **Do later**; recover no content from the rejected agent draft.

**NEW-10-4 — Loading and propagation**

- **What:** Agent pointers and decision-time reading of the canonical board.
- **Will anchor:** “we will figure out implementation and propagation later. keep that on the backburner.” **1556592277999063071**, packet transcript:1988.
- **Status:** **Not started; not found.** The historical proposal names four pointers (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:128`).
- **Lands:** `repo/AGENTS.md`, `repo/os/contracts/ideate/SKILL.md`, `repo/os/contracts/packet-review/SKILL.md`, and the Hermes host contract or skill.
- **Solves / creates:** Brings guidance to actual decisions; may bias blinded experiments or inflate prompts.
- **Tradeoffs:** Context availability versus token cost; organizational alignment versus experimental independence.
- **Ease:** **S** for pointers, **M** for proving actual consumption.
- **Integration/check:** Reads assembled prompts and a bounded decision trace; reports board revision supplied and how it affected consideration. CI cannot prove agent judgment.
- **Dependencies/order:** Meaningful human content first. Coordinate launch changes with #690; do not absorb #675’s unruled object map.
- **Reader recommendation:** **Do later**, beginning with one decision point.

**NEW-10-5 — Work linkage and issue selection**

- **What:** Optional issue explanation referencing Meridian; possible later priority-aware selection.
- **Will anchor:** “tilt and properly bias adjudication of open items and gh issues and implementation” **1556523594119512115**, packet transcript:495.
- **Status:** **Not started; not found.** Optional `Meridian: <slot> — <why>` notation is an agent proposal; it explicitly changes no selector (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:128`).
- **Lands:** PR/issue bodies; selector changes, if separately ordered, in `repo/mini/run.py`.
- **Solves / creates:** Exposes why work matters; mandatory labels can become paperwork or concealed authorization.
- **Tradeoffs:** Traceability versus latency; priority responsiveness versus scheduling stability.
- **Ease:** **S** for prose, **M/L** for scheduling semantics and tests.
- **Integration/check:** Reads issue/PR explanations and selector inputs; reports referenced objects and whether ordering changed. Existing CI tests mechanics, not strategic relevance.
- **Dependencies/order:** Human content and loading first. #220 already concerns issue-number-based selection; do not create another scheduler project.
- **Reader recommendation:** **Do later** for optional explanation; defer selector work independently.

**NEW-10-6 — Revision and interpretation separation**

- **What:** Keep human object changes distinct from Hermes interpretations and proposals.
- **Will anchor:** “Object contents, storage, loading, revision, implementation and propagation remain parked.” **1556886407342063747**.
- **Status:** **Partial.** Intent is binding in the supplied governing model and current Hermes contract; an operative board/revision mechanism was **not found** (`inputs/GOVERNING-MODEL-20261008.md:18`; `inputs/SOUL-current.md:5`).
- **Lands:** Future root board; interpretations in work records or host conversation.
- **Solves / creates:** Prevents silent replacement of Will’s meanings; duplicated interpretations can become competing authority.
- **Tradeoffs:** Human control versus revision speed; auditability versus record volume.
- **Ease:** **S** for separation conventions; stronger enforcement would be additional work.
- **Integration/check:** Reads proposed board diff and provenance; reports changed human objects and separately marked interpretations. CI currently does not prove human authorship.
- **Dependencies/order:** Reopened content/revision work first; no new permission service.
- **Reader recommendation:** **Do later**, using existing diffs and citations.

**NEW-10-7 — Alternative substrates and duplicated prompts**

- **What:** Hermes kanban, thirteen standing GitHub issues, or replicated board content.
- **Will anchor:** “Do not … turn Meridian into a permission system.” **1556814879409709107**, packet transcript:2179.
- **Status:** **Not started; not found** as a Meridian implementation. Alternatives are expressly rejected in the historical synthesis (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:154`).
- **Lands:** Host kanban or GitHub, not a new repository module.
- **Solves / creates:** Familiar views; risks treating containment as prerequisite or guidance as executable work.
- **Tradeoffs:** Familiar tooling versus semantic fit; replicated availability versus drift.
- **Ease:** **M/L** if adaptation or fork changes are needed.
- **Integration/check:** Reads substrate configuration and links; reports dispatch behavior, author attribution and duplicated governing text. No applicable repository board test.
- **Dependencies/order:** Would require reopened architecture. Fork issue #593 is separate.
- **Reader recommendation:** **Drop these candidates**; historical kanban behavior remains REPORTED, not freshly verified.

**NEW-10-8 — OS-first overlap**

- **What:** Reconcile a future board with the standing OS-first clause.
- **Will anchor:** “Do not … invent an OS-first ruling” **1556886407342063747**, packet transcript:2256.
- **Status:** **Not started. VERIFIED:** OS-first remains at `repo/os/OPERATING.md:29`.
- **Lands:** `repo/os/OPERATING.md`; future board only by Will’s authorship.
- **Solves / creates:** Removes conflicting priority sources; premature removal invents strategic direction.
- **Tradeoffs:** Explicit precedence versus flexible judgment; contract consistency versus change scope.
- **Ease:** **S** textually, **M** semantically.
- **Integration/check:** Reads current priority clauses and actual orders; reports contradictions without choosing a winner for Will. No current semantic priority test.
- **Dependencies/order:** Relevant founder priority decision first. Broader guards-down contract alignment should not be disguised as Meridian rollout.
- **Reader recommendation:** **Do later**; Meridian neither renews nor repeals OS-first.

**NEW-10-9 — Original eight-decision agenda**

- **What:** Historical agenda: layers, principles, imperative set/order, initiative breakout, substrate/state store, research pen, selector timing and #580 amendment.
- **Will anchor:** “Do not revive the original eight-decision agenda” **1556886407342063747**, packet transcript:2256.
- **Status:** **Partial/superseded.** Hierarchy and name settled; content and architecture parked. Research pen, initiative breakout and scheduling were not completed by this packet (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:142`).
- **Lands:** Evidence in `repo/oversight/ideate/`; potential future work spans `os/`, `mini/`, and `oversight/advisors/`.
- **Solves / creates:** Historically sought coherent direction; reopening bundles unrelated decisions.
- **Tradeoffs:** Comprehensive coherence versus bounded delivery; shared imperative vocabulary versus conflated ownership.
- **Ease:** **L** as a bundle.
- **Integration/check:** Reads eight agenda entries against founder turns; reports settled, superseded and parked entries separately. No CI adoption test.
- **Dependencies/order:** W1 already accounts for advisor release. Advisor imperatives remain open and empty (`repo/oversight/advisors/map/imperatives.json:2`).
- **Reader recommendation:** **Drop the bundled agenda**, not separately authorized advisor work.

**NEW-10-10 — Semantic map, principle screening and worked examples**

- **What:** Historical definitions, orthogonality sharpening, statement classification, extraction walkthrough and principle screening.
- **Will anchors:** “do a quick sharpening pass … then we will test” **1556556070640422919**; “screen” **1556573739548938261**.
- **Status:** **Done as reported exploration**, not an implemented taxonomy. Repository provenance names the cached artifacts; detailed results were **not found** (`repo/oversight/ideate/2026-10-05-meridian-orienting-board.md:166`).
- **Lands:** Outside repo research/cache; retained evidence in `repo/oversight/ideate/`.
- **Solves / creates:** Clarifies meanings; classifications may harden into unauthorized objects.
- **Tradeoffs:** Conceptual precision versus terminology burden; illustrations versus behavioral evidence.
- **Ease:** **S** to preserve summaries; **M** for fresh behavioral evaluation.
- **Integration/check:** Reads example conclusions and founder confirmations; reports illustration versus measured result. No CI covers organizational effectiveness.
- **Dependencies/order:** Later hierarchy supersedes the four-view proposal.
- **Reader recommendation:** **Drop further implementation of this taxonomy**; retain evidence.

**NEW-10-11 — Seal wiring and historical reader requirements**

- **What:** The old proposal to make “seal” launch readers and Doriot.
- **Will anchor:** “Call request_seal and follow the contracted readers, writing, Doriot delegate, one reconciliation and publication.” **1556886407342063747**, packet transcript:2258.
- **Status:** **Partial, with superseded design. VERIFIED:** Current code copies transcript packets and supplies appendices (`repo/mini/dialogue_lane/seal.py:149`; `repo/mini/dialogue_lane/appendix.py:106`). The old blanket wiring task is stale.
- **Lands:** `repo/mini/dialogue_lane/`, `repo/os/contracts/`, host profile configuration.
- **Solves / creates:** Reliable closure; restoring old machinery adds latency and contradicts later pipeline intent.
- **Tradeoffs:** Review depth versus delivery time; automated continuity versus configuration dependencies.
- **Ease:** **M** for actual missing behavior; no basis for rebuilding the old pipeline.
- **Integration/check:** Reads sealed bytes, manifest, appendix input and receipt; reports fixity, cutoff and failures. Existing `test_mini_local.py` includes seal checks (`repo/oversight/tests/test_mini_local.py:64`, :96).
- **Dependencies/order:** Respect #690 and #681/#682 ownership; packet-01 missing seal pass is D3.
- **Reader recommendation:** **Drop the obsolete task; address demonstrated failures only.**

**NEW-10-12 — Repackage evidence and reconcile once**

- **What:** Externalize two evidence values unchanged, then resume delegate/reconciliation/publication.
- **Will anchor:** “Repackage only, no content change” **1556896529753575497**, packet transcript:2445; “continue” **1556900792009494541**, :2494.
- **Status:** **Done, REPORTED; verification partial.** Lineage contains references and hashes; delegate and reconciliation documents exist. Referenced evidence files are absent from staging (`packets/10-meridian-orienting-board/v1/lineage.json:323`).
- **Lands:** Host packet catalogue; no product or runtime change.
- **Solves / creates:** Avoids oversized inline delivery without discarding evidence; detached files create broken-reference risk.
- **Tradeoffs:** Bounded request size versus self-containment; unchanged content versus additional packaging complexity.
- **Ease:** **S**, two evidence files and two reference replacements.
- **Integration/check:** Reads referenced bytes; reports length, SHA-256 and canonical encoding. No repository CI proves these particular host artifacts.
- **Dependencies/order:** Repackage before delegate; reconcile after verdict. Do not rerun historical sealing automatically.
- **Reader recommendation:** **Do now as an integrity finding**, not a fresh implementation order.

## 4. Tradeoffs and problems created

**INFERENCE:** Meridian’s likely value is reducing the time spent rediscovering Will’s intent at discretionary branches. A blank skeleton alone supplies little such value. Human meanings and one demonstrated decision use matter more than widespread prompt pointers.

**VERIFIED:** The seal preserves significant process objections: inherited instructions, inadequate product/OS corner reading and missing snapshot-integrity evidence (`packets/10-meridian-orienting-board/v1/seal.md:180`). **REPORTED:** Publication completed according to agent/DL transcript receipts, while the reconciliation file still says pending DL (`packets/10-meridian-orienting-board/transcript.md:2575`; `v1/reconcile.json:38`). Publication is therefore distinguishable from complete verification.

**INFERENCE:** The main integration hazard is conflating three objects: Meridian guides consideration; an authorized order starts work; Obelisk describes a research formalization. One should not silently replace another.

**VERIFIED — Theory/model implication:** Will’s immutability suggestion ends with “thoughts?” rather than a formal amendment:

> “the constitutive (apex end) is approaching immutable while material mutable... thoughts?”

Message **1556540603200700457**, packet transcript:651. The draft finds no theoretical change. Current Obelisk `MODEL.md` separately defines one fixed axiom per invocation and distinguishes theoretical existence from tenet observance (`repo/oversight/research/obelisk/MODEL.md:7`). **INFERENCE:** Thirteen organizational objects are not thirteen operative axioms, and Meridian’s three organizational layers are not L1/L2/L3.

**VERIFIED — Circled but unsettled:** Contents, activation, revision, loading, interpretation conflicts and rollout remain unsettled. Numeric durations are **withdrawn**, not awaiting selection. Packet 01’s one-active-statement design has no demonstrated mapping onto Meridian’s thirteen-object hierarchy.

## 5. Ease of implementation and integration

**INFERENCE:** Structural transcription is S; useful operational integration is M. Scheduling, kanban adaptation or fork work can become L and should not be prerequisites.

Proposed runnable checks should report evidence, not become admission rules:

| Check | Reads X, reports Y | Existing coverage |
|---|---|---|
| Structure | Python reads future `MERIDIAN.md`; reports ordered headings, 1/3/9 counts and non-placeholder text | None specific |
| Provenance | Python reads founder IDs and quoted spans; reports absent IDs, mismatches and assistant-origin text | No adoption proof |
| Consumption | Reads assembled prompt and decision trace; reports supplied board revision and observable use | No behavioral proof |
| Packet fixity | Python hashes manifest-bound prefixes and referenced evidence; reports missing files/digest mismatches | Seal tests cover related mechanics |
| Drift | `rg -n 'Meridian\|OS.first\|sole authorization\|Doriot'` over current contracts and records; reports conflicting clauses with paths | No semantic resolution |

**VERIFIED:** CI runs pytest, Ruff, contract constants and mypy (`repo/.github/workflows/ci.yml:29`, :42, :44, :57`). Green CI alone does not establish founder authorship or improved judgment.

**REPORTED — External integration:** Oversight moved into the single build repository and the old oversight repository was archived (`inputs/RULINGS-RECEIPT-20261007.md:114`). Future Meridian work should not land there. The Hermes fork is 23 ahead/3132 behind upstream (`inputs/github/fork-vs-upstream.json:1`); the later #547 ruling permits maintained downstream work pending #593’s decision (`inputs/github/issue-547-body.md:48`). **INFERENCE:** A Markdown Meridian needs no fork change, upstream submission or new synchronization obligation.

## 6. What should not happen

**INFERENCE — Reader recommendations:**

- Do not create or populate the root board from this packet’s seal.
- Do not promote the skeleton proposal to an active order without reopening the parked scope.
- Do not recover governing content from the rejected filled draft.
- Do not restore numeric horizons or add taxonomy objects beyond thirteen.
- Do not treat relevance to Meridian as work authorization.
- Do not introduce mandatory slot annotations, strategic merge review or a second board.
- Do not rewrite historical evidence to imply later checks occurred.
- Do not rebuild the old blind-reader/Doriot seal pipeline from its historical recommendation.
- Do not amend Obelisk mathematics through organizational analogy.

## 7. Open questions and unverified claims

**UNVERIFIED/REPORTED:** I could not inspect the referenced historical/audit evidence files, raw reader streams, host catalogue, cache-only architecture/sample artifacts or live configuration. Their staging absence does not prove loss on the host.

**INFERENCE — Remaining decisions:** Whether agent transcription satisfies “human written only”; whether skeleton creation is expressly reopened; how thirteen objects relate to one active statement; how interpretations are revised without replacing human meanings; and which single decision use would demonstrate reduced intent-to-outcome time.

**Reader recommendation:** Preserve the corrected disposition now. Keep operational Meridian work parked. When Will reopens it, begin with human-authored meanings and one bounded use, measure the decision’s elapsed time and correction burden, and expand only from demonstrated value.

## 8. Sources read

- `inputs/WD-LIST-20261008.md`; `REPO-HEAD.txt`.
- `packets/10-meridian-orienting-board/transcript.md`, `manifest.json`, and `v1/{draft,seal,primer,delegate-seal}.md`, `lineage.json`, `reconcile.json`.
- `packets/01-agentic-os-obelisk/transcript.md`, required founder turns and relevant appendix.
- `inputs/GOVERNING-MODEL-20261008.md`, `RULINGS-RECEIPT-20261007.md`, `SOUL-current.md`, `session/aspirational-tree-20261008.md`.
- `repo/AGENTS.md`, `README.md`, `pyproject.toml`, `.github/workflows/ci.yml`, `os/OPERATING.md`, identities and Ideate contract.
- `repo/oversight/README.md`, `ideate/README.md`, historical Meridian synthesis, advisor imperative map, Obelisk model excerpts.
- `repo/mini/dialogue_lane/{seal,appendix}.py`; relevant seal/record tests and `oversight/tests/test_mini_local.py`.
- Supplied GitHub issue/PR/fork records, especially #547, #593, #675, #690 and PR #682; `host/HOST-LAYOUT.md`.