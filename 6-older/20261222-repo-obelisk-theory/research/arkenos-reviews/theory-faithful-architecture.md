# A theory-faithful architecture for Obelisk

This proposal makes the repository reflect what Obelisk is about and how its claims are investigated, without turning a repository schema into adopted theory. **Independently reviewed proposal; no migration or new scientific work is authorized by this document.**

## Recommendation

Use a **theory-led, relation-based research architecture**: a readable substantive account of Obelisk, connected to explicitly scoped representations, acquisition methods and evidence. Keep a small typed record index underneath it. Folders are storage boundaries and views, not the ontology.

The substantive organization has two inseparable concerns: **constitution and project-directed organization**, and **engagement, work and organized change**. Geometric representation and observation make aspects of these expressible and investigable; neither an executable mechanism nor a measurement apparatus defines them by convenience. Cross-system correspondence and generality remain visible questions, not presumed consequences of reusable geometry.

This interpretation follows the [current commitments](../../theory/current.md), the [primary position](../../sources/primary/later-current-position.md), especially §§1–8 and retained conjectures, and the [conceptual reconstruction](obelisk-conceptual-architecture-deep.md), §§2–5. Shared project and goal-directedness are fundamental across systems under the author's subsequent correction recorded in [decisions](../../theory/decisions.md); they are not reduced to a human cooperation application.

## Why this rather than the alternatives?

The relevant comparison is what each architecture makes easy to say—and what it quietly erases.

| Candidate | Useful property | Decisive weakness |
| --- | --- | --- |
| Artifact folders: theory, models, proofs, studies, papers | Familiar storage and tooling boundaries | A claim's meaning, formal statement and test become separate documents with no explicit correspondence. |
| Universal hypothesis–experiment ledger | Connects questions and evidence | Treats definitions, constitutive commitments and conditional mathematics as though all were empirical hypotheses; active studies can eclipse undeveloped theory. |
| Selected: substantive theory views over typed records and scoped bridges | Preserves meanings, identities, competing representations and distinct warrants | Requires explicit correspondence work; some relationships must remain unresolved rather than auto-linked. |

The existing folders can mostly remain. What must change first is authority, identity and relationships—not their names.

## 1. The substantive map

These are navigational concerns derived from the record, **not a declaration that the theory has six disjoint primitive classes**. A concept can belong to several views.

| Concern | Objects and relations to make visible | Prohibited shortcut |
| --- | --- | --- |
| Local constitution and shared project | A; the space it defines; system boundary; fundamental project/goal-directedness; identity, identification and operativity; relations between whole and constituent projects | A is not automatically a utility function, an agent target, a project specification or a measured policy document. No identity between these is installed without a justified bridge. |
| Constituents, agency and organization | Cells and label identity; presence and placement; agents, their reference configurations and possible nesting; component access/capability relations | An agent is not a cell or cell cluster. “Contains another agent” is not silently set inclusion. Theory agents are not workspace software agents. |
| Engagement, work and change | A-salience; available capacity; effort/work supplied and required; density/cost; maintenance, progress, renewal; feedback, trace and shared-object mediation | Activation is not compliance or performance. Maintenance is not the definition of goal-directedness. A product readout is not a governing law. |
| Geometric representation | Coordinates and domains; configurations; accounted interior and exterior summaries; opposition/incidence; transformations and quantities preserved/lost | Geometric compatibility is not logical entailment. Equal cone form does not identify different A-spaces. |
| Observation and reading | Instance versus state; direct observation/estimation/forecast; application mapping; scale and calibration; L1/L2/L3; windows, evidence and missingness | Unknown is not zero; a forecast is not an observed endpoint; agreement is not validity; finite fitting is not identified scale. |
| Correspondence and scope | Domain translations; nested/cross-A relations; physical/neural/thermodynamic roots; system-general ambitions and their restrictions | Neither an imported conservation law nor universal empirical transport follows from an analogy or mathematical correspondence. |

Source anchors: [primary position](../../sources/primary/later-current-position.md) §§1–2 (A, cells, agents, state), §§3–5 (readings/work), §§6–8 (proof and empirical boundaries); [latest activation clarification](../../theory/current.md) W-077/W-082/W-083. The primary carrier is section-approved, not ratified as a whole; its older activation wording must not override that clarification. The November 4 correction is recoverable in the project conversation *Restructuring Obelisk as Scientific Research*, 08:31:33: shared project and goal-directedness are fundamental across systems; configuration says almost nothing about state. Exact provenance is retained in the [source-binding note](../runs/20261104-theory-faithful-architecture/correction-provenance.md).

Keep configuration, trace and other relevant state roles distinct, potentially overlapping and incomplete; this is a representational discipline, not a novel research result. Likewise keep the *geometric enclosing region* distinct from the carrier of predictive states. Whether cell identity persists in an application requires declared evidence; a theory label is not an automatic document-matching algorithm.

### Minimum substantive relations

These are capabilities the representation must support, not a requirement to atomize the entire theory into triples:

- A **defines** a local space; identification and operativity are separate scoped assertions. A system's fundamental project is **related to**, not automatically identical with, A or a constituent target.
- A cell **occupies** a place at a moment under a declared identity rule. An agent **acts on** cells toward a reference configuration; its possible nesting can be recorded without supplying an unapproved containment semantics.
- An application **maps** phenomena and observations to theoretical roles, estimates and coordinates with uncertainty. Accounted interior follows the specified opposition geometry; exterior summaries additionally require a declared construction.
- A candidate mechanism **relates** relevant state, trace, resources, access, work and subsequent organization. The work/shared-object/subsequent-work connection can remain a conjecture without being forced into an equation.
- Endpoint records and a declared measurement/normalization **supply** L3; supplied L2 and the State Law's conditions **permit** a reading. Trace can affect endpoints through the transition law, not directly change a fixed-endpoint reading under fixed measurement, normalization, L2 and admissibility conditions.

A single referent can fill several roles if justified. Distinct roles are not necessarily distinct substances; an unresolved identity is not a claim of nonidentity. Substantive relations are expressed in attributed Statements or Bridges with their own scopes, not confused with index-management relations such as `generated_by`.

### What is deliberately not settled

No universal project-to-A map, cell-to-world referent map, agent aggregation law, actor population, nested-agent containment relation, activation acquisition rule or general dynamics is supplied by this architecture. A missing map must be expressible as an open question with candidate alternatives. It must not become a null field that a later script silently fills by a default.

## 2. The research record vocabulary

Use prose for meanings and arguments; JSON only for stable references, versions, relation types and checks. Create a standalone record when other work needs to cite or distinguish it. Do not turn every sentence or mention into a node.

The following ten administrative record kinds cover the inspected cases. They are **available distinctions, not ten mandatory files per claim, and not ten new Obelisk primitives**. Separate storage is earned by a real reference, reuse, distinct version history or a failure-preventing check; otherwise keep the material inline. The pilot must name that consumer or check, not merely fill a schema.

| Record | Identity and role |
| --- | --- |
| Concept | A meaning that must be discussed across documents: e.g. activation, A, cell. It has versioned definitions and unresolved boundaries, not a presumed worldly instance. |
| Statement | An attributable proposition: definition, commitment, conjecture, hypothesis, conditional result or scope restriction. Includes exact formulation, quantifiers where relevant, assumptions and subject concepts. |
| Question | A consequential uncertainty, with alternatives when available. Can exist without an investigation or precise conjecture. |
| Model | A declared mathematical representation, realization or mechanism, executable or not. Includes boundary, identities, assumptions and its intended explanatory role. A relational model is not necessarily a dynamical model. |
| Bridge | A scoped correspondence between meanings, models, formal statements or observations: interpretation, measurement, aggregation, domain translation or representation. Declares preserved/lost information and justification. |
| Procedure | A protocol, estimator, algorithm, proof-check recipe or instrument, with its exact coverage, inputs and outputs. A procedure's name is not evidence that it tests a similarly named statement. |
| Investigation | A bounded inquiry addressing questions/statements, with discriminators, prerequisites, expected artifacts and stop rules. It is not the unit of theoretical existence. |
| Evidence | A retained argument, counterexample, observation dossier, execution result or proof/check artifact. Identifies what was actually inspected, provenance and limits. Runs remain distinct immutable occurrences; a new check is not backfilled into an old run. |
| Source | An immutable source artifact or safely cataloged external reference, with custody, hash where available, locator and completeness limits. A source can contain evidence of authorial meaning without evidence of empirical truth. |
| Assessment | An attributable, dated judgment or decision about a particular version: adoption, proof status, measurement qualification, empirical support, software check or architectural approval. States its grounds and scope; does not overwrite them. |

An exact formal statement is a Statement with formal encoding and pinned dependency closure; its informal/formal correspondence is a Bridge. A manuscript is a readable synthesis citing these records, not a parallel authority class. A run is a concrete occurrence attached to Procedure and Evidence records; no need to duplicate the existing run manifests into a second execution database.

### Context and identity

Every dependent record binds exact versions of the meanings and assumptions it uses. An identified *basis* is a named bundle of these references, not a new substantive primitive. For example, a historical fixed-ray formal basis must remain separate from current free-cell meanings. An application context additionally declares A identification, system boundary, units, moment/window conventions, data access and measurement rules; this does not choose A on the theory's behalf.

Assign durable IDs independent of paths. Record `id`, `revision`, `kind`, `basis`, `body_path`, source locators and relations. Only applicable fields are required; distinguish unknown, not investigated, inapplicable, disputed and missing evidence. Rename/move changes a locator, not identity. Meaning-changing revisions trigger dependency review; a genuinely different concept receives a new ID and an explicit relation. Provenance keeps former paths and hashes.

When a meaning, domain or assumption changes, preserve all old records and assessments at their old basis. Mark affected **current-use** dependency paths unresolved until the changed correspondence is reviewed; do not inherit acceptance across that path, silently substitute the new version, or declare historical mathematics false. A view may display the historical result with its original warrant, but cannot present it as a result about the new meaning. Pure locator/formatting changes do not change semantic basis. This review gate must be visible during the stale interval, not only after someone completes the review.

## 3. Relations and warrant

Begin with a small, constrained relation vocabulary:

- Statement `about` Concept; Statement `assumes` Statement; Question `concerns` Concept/Statement/Model/Bridge.
- Model `represents` Concept; Bridge `maps` specified source and target records under declared context.
- Procedure `implements` Model or Bridge, or `checks` Statement; Investigation `addresses` Question/Statement and `uses` Model/Bridge/Procedure.
- Evidence `generated_by` Procedure where applicable; Evidence `bears_on` a particular Statement/Bridge/Procedure.
- Assessment `assesses` a version and `grounded_in` Source/Evidence; any record can cite a Source with a locator.
- `supersedes`, `narrows` and `incompatible_with` relate explicit versions with a stated reason. These are not global chronological precedence rules.

`bears_on` is not synonymous with `supports`: direction, evidential role and limitations must be stated. Purely interpretive arguments do not require a fictitious execution. Nulls, counterexamples, inconclusive results and rejected mappings are first-class retained findings.

Never use a single status ladder such as draft → tested → proved → adopted. Keep assessments separate: **authorial meaning/adoption, semantic correspondence, mathematical warrant, software verification, measurement qualification and empirical support**. “Not assessed” differs from “failed.” An author-retained conjecture can be mathematically unproved and empirically untested. A checked theorem can use an unaccepted interpretation. There is no automatic promotion between axes.

A contradiction record identifies the conflicting versions and scope. Later prose, a successful build or a majority of readers cannot silently decide it. For W-082 the relevant author-confirmed clarification explicitly governs activation meaning; for an unreconciled edition disagreement the proper result can remain disputed.

### Who can confer which authority?

Recording a judgment is different from accepting it, and acceptance for use is not a claim of truth. Keep the issuer, evidence, accepting actor, intended use and dissent explicit.

| Assessment | Competent authority and current-view rule |
| --- | --- |
| Intended meaning or theoretical adoption | Only an explicit author statement/confirmation at its stated scope warrants an author-confirmed label. A custodian or agent may record and interpret it, but cannot confer that label on its own interpretation. Preserve typed wording versus confirmed assistant wording. |
| Interpretation or correspondence | An agent may propose it. Independent semantic review and the investigator's stated acceptance can license a bounded working interpretation, never convert it into author-adopted theory. Unresolved conflict remains visible. |
| Mathematical warrant | A proof argument or exact counterexample earns its scoped warrant through inspection; a machine-checked label additionally requires the exact statement, dependencies, environment, checker result and axiom report. Neither confers application validity. |
| Software verification | The inspected code/configuration and successful check authorize only that recorded software result. A procedure name, author approval or manuscript cannot expand its coverage. |
| Measurement qualification or empirical support | Competent review of acquisition, independent anchors, design and observed evidence supports only a declared use/population/scale. Authorial definition, agreement and arithmetic cannot confer it; retain proposed, rejected and inconclusive judgments separately. |
| Repository architecture | I integrate and recommend the design. The user's acceptance authorizes implementation scope; it does not adopt substantive theory. This proposal alone authorizes neither migration nor installation. |

These are projection/acceptance policies, not security authentication supplied by a JSON field. A new record or assessment kind confers **no current-use authority by default** until its policy is reviewed; the migration pilot must negatively test unknown kinds/axes as well as unauthorized adoption, stale semantic transport and cross-axis promotions. No comprehensive permission service or graph engine is needed to make those rules explicit.

## 4. Representative mapping tests

These examples test architectural coverage, not scientific truth. Each must remain retrievable independently of the current four investigations.

| Existing material | Representation and required relationship | What the architecture must prevent |
| --- | --- | --- |
| Shared project is fundamental across systems | Concept/project plus attributable commitment; explicit open whole/constituent and A/project questions | Treating project as a task record, or successful preservation as proof of goal-directedness. |
| W-082/W-083 activation; W-077 acquisition | Activation Concept; separate meaning/scope Statements; external-input interface Statement; open acquisition Question and candidate measurement Bridges | Older carrier wording overriding the clarification; “given externally” erasing measurement research. |
| Stigmergy | Author-retained conjecture Statement about work, shared object and subsequent work; trace/mechanism correspondence remains open | Turning a verbal causal conjecture into a universal adopted transition equation. |
| H1: surface as asymptotic limit | Retained hypothesis Statement; Question about precise trajectory class and limit meaning | Treating never reaching zero as proof of asymptotic convergence. |
| Internal motion, directional circulation, endogenous cycles | Retained unproved implication Statements with unresolved representation Bridges | Losing them because they lack a runnable study or precise theorem. |
| A versus an agent's reference configuration | Distinct Concepts; explicit nonidentity restriction and proposed application Bridge if any | Substituting a controller target for constitutive A. |
| Pairwise project-interface consistency | Candidate conjunctive Model; separate mathematical extension Statement and whole-project interpretation Bridge; cyclic counterexample Evidence | Claiming the counterexample refutes fundamental shared project; treating join-tree mathematics as a validated ontology. |
| `project-composition` runner | Procedure checking conditional safety-kernel Statements | Equating its passing status with testing relational joins because of the shared name. |
| Klein/de Sitter translation | Representation Bridge and scoped sign/incidence Statement; separate volume Statement; diagnostic Evidence | Claiming the runner checks the volume argument or that a finite diagnostic is a universal proof. |
| Reader/coordinate qualification failures | Measurement Bridges; Procedure and Evidence; negative/inconclusive Assessments scoped by family and scale | Promoting pooled agreement, an optimizer result or software tests into qualified coordinates. |
| Renewal M1 | Rival mechanism Statements; prospective Investigation and specified contrasts | Reporting extension timing as an F-versus-C discriminator when both predict availability effects. |
| Historical Lean development | Version-bound formal Statements, proof artifacts, check Procedures and separately assessed current-meaning Bridge | Transferring old proof acceptance to changed meanings without rechecking the statement and correspondence. |

Sources: [retained theory statements](../../sources/primary/later-current-position.md) §2 H1 and retained conjectures; [composition](../../research/threads/composition.md); [mechanisms](../../research/threads/mechanisms.md); [measurement](../../research/threads/measurement.md); [geometry](../../research/threads/geometry.md); [coverage](../../research/instrument-coverage.md); [empirical audit](empirical-audit.md); [formal guide](../../formal/README.md). H1 and circulation were omitted from my initial conversational inventory; the mapping exposes why an active-investigation registry cannot substitute for a theory inventory.

The [worked record fixture](../runs/20261104-theory-faithful-architecture/worked-mappings.json) encodes activation acquisition, the two composition uses and geometric coverage as explicit versioned relations over existing bodies. Its [metadata checker](../runs/20261104-theory-faithful-architecture/check_mapping.py) tests identities, endpoint kinds, scoped bridges and deliberately false coverage promotions. This is an illustrative index fixture, **not** the canonical index, a production schema, a semantic oracle or a current-view permission engine. The twelve-case table and independent source-backed walkthroughs supply the semantic review; the JSON check alone cannot do so.

## 5. Repository authority and physical layout

**One authoritative body per record version; many generated or curated views.** A guide is a coherent argument, not an alternative copy of every record. The index locates and relates bodies; it does not duplicate their prose. Preserved sources establish provenance, not a blanket “latest file wins” rule.

Retain the root areas provisionally, assigning clear responsibilities:

- `theory/`: current substantive account, versioned concept/statement bodies and attribution/edition boundaries. Views follow §1, not the order in which studies were commissioned.
- `research/`: question and investigation bodies; one typed index locating all durable records across the repository; architectural contracts and relation/assessment definitions. The existing investigation registry becomes a view of this index, not a second editable source of identity/status.
- `models/`: reusable representations/mechanisms and their semantic bridges; a study-local model can remain with its investigation until reuse warrants a separate body.
- `formal/`: live formal statements/proofs and pinned basis/build manifests when admitted; current preserved formal history stays in its existing immutable location until copied with verified lineage.
- `studies/`: executable instruments and prospective protocols, each linked to exact claims and coverage. A study design may exist without runnable code.
- `sources/`: source custody, immutable curated snapshots and selected source catalog. No rewriting source text to normalize terminology or links.
- `papers/`: arguments and publication views citing exact records/results; not an independent hypothesis store.
- `tools/`, `tests/`: execution and integrity support, not scientific authority.
- `.arkenos/runs/`: immutable operational/evidence history; `.arkenos/research/`: proposals, audits and working syntheses. An indispensable current argument living here needs a reviewed canonical home, not silent adoption or deletion of its original.

Exact record file nesting and index filename are reversible implementation decisions. Resolve the semantic contract and validate the pilot before choosing them. Do not add Obsidian, Quarto, Lean Blueprint, a graph database or Git merely to make the architecture look complete; these can later read the same records if useful.

## 6. Migration and acceptance

Implementation is a separate decision. Proposed order:

1. Freeze the selected input set with hashes and versioned authority notes. Inventory substantive statements/questions, including uninvestigated retained conjectures. Mark historical formulations, conflicts and custody limits rather than resolving them by file recency.
2. Create the small index/record contract and an authorized migration pilot using the twelve cases above. Preserve old IDs as aliases and old paths as lineage. Record both a body custodian and the competent authority for its current use; assigning an owner is not approving its meaning. Existing files retain their prior roles until each record's body/basis and current-view selection are explicitly reviewed.
3. Curate indispensable current arguments from run-history prose into canonical bodies with citations and reviewed differences. Never move or edit a preserved source or sealed run. Retain old evidence links and a migration map.
4. Reconnect investigations, models, formal statements, procedures and manuscripts through exact claim/bridge IDs. Separate the safety fixture from relational composition. Update navigation and checker scope only after targets exist; avoid competing mutable registries.
5. Validate authority, reference integrity, edition dependencies and meaning-preservation; only then retire superseded working copies as current entry points. Retain history and a rollback manifest. Scientific work resumes after this gate, not halfway through cleanup.

Acceptance requires: every pilot object has a unique versioned identity and a resolvable authoritative body; all relations have legal endpoints and explicit scope; each scientific claim's basis and attribution are inspectable; each proof/test result names what it actually checks; unknown bridges and retained conjectures survive; sources and old runs retain hashes; no single field conflates adoption/proof/measurement/empirical status; current links and the repository checker pass. A structural validator cannot establish semantic fidelity: independent conceptual review is also required.

The pilot must also attempt and reject these invalid current-view promotions: assistant interpretation → authorial adoption; fixed-ray route proof → free-cell route claim without a valid bridge; performance/Shapley arithmetic → qualified activation; safety-kernel runner → relational-join coverage; incidence fixture → volume proof; never-zero gap → asymptotic convergence. A changed basis must leave the original result intact while withholding dependent current-use acceptance pending review. Retained H1, stigmergy and circulation must be discoverable when every Investigation/Procedure link is removed. These are required migration gates, not claims that a production implementation already passes them.

## 7. Decisions still open

The recommendation is to adopt the **architectural separation and pilot method**, not a newly formalized theory. Remaining theory questions stay open. Before implementation, decide whether this vocabulary and substantive map are an acceptable fit, and whether the migration pilot is small enough to inspect. No exhaustive archive ingestion or comprehensive hypothesis census is claimed.

## 8. Review and verification

Amalgamous's [conceptual requirements](../runs/20261104-theory-faithful-architecture/conceptual-requirements.md) support complementary constitution/project/activity and representation/access views, and explicitly preserve unsettled identities. Prowl's [authority contract](../runs/20261104-theory-faithful-architecture/authority-migration.md) separates source custody, current meaning, interpretations and execution. Megatron's [independent adversarial review](../runs/20261104-theory-faithful-architecture/adversarial-review.md) finds the direction ready **as a proposal, not migration approval**, with conditions on authority projection, negative tests and basis changes.

I integrated those conditions into §§1–3 and 6. The record kinds remain optional, reference-driven distinctions; the source-correction locator gap is closed for the two November 4 corrections. The historical proof-guide/source discrepancy remains unresolved. The [integration record](../runs/20261104-theory-faithful-architecture/integration.md) states what changed and what was deliberately deferred; the [verification record](../runs/20261104-theory-faithful-architecture/verification.json) gives the exact checked scope and limits.

The recommendation is relatively strong for these inspected cases, not a claim of optimality or archive-wide completeness. Please comment on any conflation or substantive omission beside the relevant passage. Implementation still requires the user's decision on this architecture and pilot scope.
