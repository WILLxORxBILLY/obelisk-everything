# Obelisk semantic-compiler contract — concrete design (unadopted)

> **Note 2026-11-14 (agent-written, tracker #228): history for the model.** This design was written on 2026-11-09 against the
> October picture: cells carried by `Cells.placesAt` (TC-020), whose positions could change between moments, and drawing rules
> for the envelope as candidates. Both are superseded: a cell is the same point at every moment (W-090, W-093, W-105), and the
> tent and envelope drawing rules are archived (W-085 to W-087). The current model is stated in plain words at the top of
> [theory/current.md](../theory/current.md), restating [theory/CURRENT-POSITION.md](../theory/CURRENT-POSITION.md), which governs.
> The design below is not rewritten.

**Status: design output, not adopted architecture.** This file chooses concrete
formalisms and justifies them against [system-spec.md](system-spec.md)'s
compiler/programme obligations. It adopts no theory, toolchain, backend,
dependency or scientific calendar. It is a specification that
`semantic-compiler-contract` can be *verified against*; verification and
implementation are separate, separately-authorized gates. Nothing here is a
ruling on Obelisk's mathematics.

## 0. What "the compiler" is, and is not

Obelisk is not a programming language with a runtime. The "compiling problem"
(direction-compiling-scope) is: turn Will's intuitive, geometric and prose
statements into a **deterministically parseable surface language with explicit
denotation**, so that meaning is inspectable and preserved across sessions
without Will restating it. "Compiler" names that denotation pipeline, not a code
generator.

Three disciplines from system-spec.md §Non-negotiable scope govern everything
below:

1. **Deterministic denotation ≠ truth-decidability.** *Parsed, well-denoted,
   type-consistent, proved, scientifically supported, author-confirmed* are six
   different judgments. A well-denoted statement may be false. Omitted meaning is
   not necessarily a parse error.
2. **No fragment pass stands for completeness.** A provisional fragment must not
   silently redefine the scope "everything in Obelisk."
3. **Will supplies meaning; agents own translation.** Consequential ambiguities
   go back to Will as a concrete contrast, not as a demand to design machinery.

## 1. Grounding: what is already proven, and what it is proven for

The contract composes three existing things, with their limits stated exactly.

### 1.1 The formal signature/rules/ontology (embedded in Lean)

`theory/formalization/` already fixes a many-sorted typed language whose sorts,
constants, functions and predicates embed into Lean 4 + Mathlib. Its status is
precise: the encoding is **APPROVED by Will in five items (2026-10-11), not
ratified** — the five items are enumerated in
`theory/formalization/REVIEW.md` §"Review of the formal encoding" (item 1: A,
space, windows; item 2: State Law; item 3: geometry; item 4: states and gap;
item 5: omissions and encoding choices). Some items were later reopened by the
cell rulings (TC-020) and are marked in place; approval ≠ ratification, and
reopened items are not re-approved by that historical approval.

The proof sources exist as **26** `.lean` files under
`theory/proofs/lean/Obelisk/` plus the root module `theory/proofs/lean/Obelisk.lean`,
pinned to Lean/Mathlib **v4.34.0** with manifest
`5ed2965256430c3649e86755f9576b54eca72435`; the allowed kernel axioms are
`propext`, `Classical.choice`, `Quot.sound`. **The build is not reproduced in
this tree**: there are no `.olean` artifacts and no `.lake/` directory, Lean is
not installed locally, and the formal-track study lists "new Lean build" under
*not established*. The last on-record build receipt is historical
(2026-10-14). Any claim that a checked result "passes" must come from a fresh
build under the pinned toolchain, not from this contract.

Proven for: stating the ruled theory and recording conditional results that a
*past* build checked. **Not** proven here: a current build, authorial meaning,
empirical validity, or whole-theory adequacy.

### 1.2 The 2026-11-05 design study (input, not adopted)

`research/run-reports/20261105-research-system-design/` contains the comparative
work this contract converges. The parts the contract *adopts as discipline*:

- **The six-judgment separation**: author-confirmed meaning, candidate
  representation, mathematical validity, correspondence to established theory,
  software behavior, measurement/empirical support. One green checkbox conflates
  them; the contract forbids the conflation.
- **The translation protocol**: capture → competing candidate statements →
  revision-bound correspondence card → attack before proof → freeze a proof
  request → verify and back-translate.
- **The kernel/axiom receipt discipline**: transitive `sorryAx` means incomplete
  regardless of local source appearance; a clean build is not a receipt;
  `leanchecker` reuses Lean's kernel, so it is not an independent verifier;
  hashes bind bytes, not truth.
- **The plural-warrant axes**: meaning, lifecycle, mathematical, software,
  measurement, empirical, current-use.
- **The records-vs-graph fixture**: for one six-revision case, versioned JSON
  records are smaller (2,678 vs 3,823 bytes) and scan fewer items than an
  equivalent property graph. This is a **toy encoding**, not a general cost
  claim; the study's own switch-to-graph condition is a *measured* maintenance
  failure, which has not occurred.

### 1.3 Standards, borrowed narrowly

- **PROV-O**: provenance only — Entity/Activity/Agent responsibility,
  `wasDerivedFrom`, `wasRevisionOf`, quotation, qualified influence. A derivation
  is not endorsement; attribution is not author-confirmed meaning.
- **SKOS**: `preferredLabel`/`altLabel` for retrieval. `exactMatch` must never
  express the geometry bridge or "activation = compliance."
- **SHACL / LinkML**: structural validation of record shape only. Conformance
  checks structure, never intent, truth, or theorem correctness.

## 2. The concrete surface language and IR

The denotation pipeline has four **tiers**, each with its own well-formedness and
its own diagnostic. No tier is skipped, and no tier silently implies a later one.

| Tier | Name | What it is | Well-formed means | Diagnostic |
| --- | --- | --- | --- | --- |
| 0 | Capture | verbatim source span + locator + author/speaker segment | bytes pinned, attribution recorded | attribution / integrity |
| 1 | Statement | deterministic structured form (§2.1) | every slot present or explicitly `unresolved` | parsing / coverage |
| 2 | Formal | the typed term/formula layer of `SIGNATURE.md`/`SYNTAX.md` | sorts/arity/type rules hold (the T-* rules) | typing / denotation |
| 3 | Checked | elaborated Lean terms + kernel receipt | build/replay pass, transitive axioms within policy, statement+environment pinned | proof / kernel |

### 2.1 Tier-1 surface syntax (the deliverable, specified)

A Tier-1 statement is a deterministic record with fixed slots. It is the
readable, checkable form an agent produces from Will's capture; it is not the
Lean formula (that is Tier 2).

```
statement :=
  id : <logical-id>@<revision>
  subject : <sort or candidate-object name>
  quantifiers : [ { var : <name>, sort : <sort>, kind : ∀ | ∃ | named } ]
  domain     : <predicate constraining the quantified variables>
  relation   : <asserted predicate or equation>
  boundary   : <what is included / excluded, exact spans>
  observables : [ <function symbol, e.g. L1, L2, L3, V, place, ι> ]
  equivalence : <when two statements count as the same meaning>
  unresolved  : [ <slot: <reason>> ]
```

**Binding and reference rules** (the rules that make surface meaning
deterministic):

1. **Two name scopes only.** A name is either (a) bound by a quantifier of the
   statement itself, or (b) a name in the fixed global signature
   (`SIGNATURE.md` sorts/constants/functions/predicates). There is no third,
   implicit scope.
2. **No silent capture.** A name that appears in `subject`, `domain`, `relation`
   or `observables` but is neither locally bound nor in the global signature is
   an **unresolved reference**: it is flagged at Tier 1 and recorded in the
   coverage inventory, never silently dropped or guessed.
3. **Cross-statement reference is `id@revision`, never prose label alone.** A
   display label ("L2", "activation") is a retrieval alias, not a binding.
4. **Each observable names exactly one signature function symbol.** "Activation"
   as an observable must resolve to `L2 : Window → Option (Set.Icc 0 1)`, or be
   marked `unresolved`; it may not bind to an implementation variable.

**Denotation map (Tier 1 → Tier 2)** is a typed function from slots to signature
constructs, declared per statement and partial:

| Tier-1 slot | Tier-2 target |
| --- | --- |
| `subject` | a `SIGNATURE.md` sort (Σ-S1…Σ-S18) or a named candidate object |
| `quantifiers` | binders `∀ (x : τ)` / `∃ (x : τ)` in the Lean term |
| `domain` | the subtype/predicate guarding the binders (`{x : τ // φ x}`) |
| `relation` | a `SIGNATURE.md` predicate (Σ-P1…Σ-P16) or an equation |
| `observables` | the named function symbols (Σ-F1…Σ-F34) |
| `unresolved` | no Tier-2 target; the slot is a deferred/unresolved entry |

The map is **partial and explicit**: a slot with no faithful Tier-2 target is
classified, never coerced into a wrong sort. A statement may be fully Tier 1
without any Tier 2 form (an unformalized conjecture is legitimate; see §3.6).

### 2.2 The unresolved-coverage inventory

A first-class artifact, not an afterthought. Three statuses for any span of
meaning: *represented* (has a Tier ≥1 form), *deferred* (a named candidate exists
but no faithful form yet), *unresolved* (no candidate). Completeness of the
"everything in Obelisk" scope is judged against the inventory. A missing span is
a named coverage gap, never an assumed non-meaning. **Adequacy** is defined in
§3.9 and is the property the inventory is the instrument for; coverage (are all
spans listed) and adequacy (does the language express each without loss) are
distinct and tested separately.

## 3. The eight contracts, concretely

### 3.1 Language and denotation

**Choice.** The four-tier surface language of §2, with the Tier-1 slot schema,
the two-scope binding rules, and the explicit partial denotation map of §2.1.
Conceptual, geometric, project, activation and composition statements are all in
scope at Tier 1; formalizability at Tier 2 is a per-span property.

**Justification.** The formal track's translation protocol already separates
capture from candidate statement from formal form; §2.1 makes that separation a
concrete schema with binding rules, so meaning is deterministic without forcing
everything into Lean.

**Acceptance boundary (operationalized).** For a fixed set of captured spans:
(a) each span has a Tier-1 form or an explicit `deferred`/`unresolved` entry;
(b) no name resolves outside the two scopes without being flagged; (c) each
observable resolves to exactly one signature function symbol or is flagged;
(d) a reviewer can reconstruct the intended meaning from the Tier-1 form and its
source span without the original conversation. Faithfulness is *reviewed*, not
inferred from parse success.

### 3.2 Source / IR / views

**Choice.** **Authoritative source** is versioned Markdown bodies at a pinned
span/revision. **IR** is (a) typed JSON records (`topic`, `statement`, `bridge`,
`receipt`, `assessment`, `question`) and (b) the Lean signature as the formal
layer. **Views** (generated index, graph render, site) are disposable projections
with an input-manifest digest. One writable owner per field; extracts are labeled
secondary, never independently editable.

**Justification.** This is the study's convergence, and it keeps meaning
inspectable without a graph database, with Lean as an optional island so a broken
formal build never blocks conceptual/lab work.

**Acceptance boundary (operationalized).** (a) No field has two writable owners;
(b) a view edited inconsistently with its input manifest is detected and
regenerated, not imported as theory; (c) meaning remains readable with the Lean
toolchain absent. Each is a checkable condition, not a restatement of the
requirement.

### 3.3 Mathematical objects — specified, with an explicit coverage gap

**Choice.** Adopt the ruled signature as the object/relation carrier and **name
the actual mapping**, rather than asserting coverage:

| Required object (system-spec) | Signature carrier | Status |
| --- | --- | --- |
| cellspace | `Cell`, `Label`, `Cells.present`, `Cells.placesAt` (TC-020) | **represented** |
| reference/axiom/surface | `Axiom`, `LocalSpace`, `cone`, `apexPt`, `baseDisk`, `refSurface`, `exterior`, `place` | **represented** |
| system constitution | `LocalSpace`, `State`, `config`, `stateAt` | **represented (partial)** — `State` is predictively sufficient, not minimal; constitution beyond the configuration projection is not fixed |
| engagement/work/change | `L1`, `L2` (engagement), `Work`/`Capacity`/`Energy` (work, no laws), `rawChange`/`L3` (change) | **represented (partial)** — the work/capacity/energy quantities are distinct types with no governing laws; "engagement" maps to activation only by declared correspondence |
| composition | *none* — `project-composition-question` is an open investigation | **deferred** |
| shared project | *none* — `GoalDirected` is primitive and agent-scoped; no project sort/relation is ruled | **unresolved** |

**Marking candidates.** Drawing rule (shadow/sector/Minkowski/fin), normalization
formula, compatibility formula, and dynamics are carried as candidates exactly as
the theory already does (GAPS.md); the contract does not select them.

**Justification.** Re-specifying what the ruled encoding already fixes risks
drift; but "adopt the signature" alone does not discharge "specify objects/
relations." The table above is the actual specification — including the two rows
that are *not* represented, which is the honest answer and feeds the coverage
inventory.

**Acceptance boundary (operationalized).** (a) The mapping table is reviewed
against `SIGNATURE.md`/`RULES.md` by an independent reader, who confirms each
"represented" row names a real sort/relation and each non-represented row is a
genuine gap, not an overlooked symbol; (b) source correspondence and assumptions
are reviewed distinctly from internal consistency or proof; (c) geometry does not
substitute for the whole theory; (d) rank comparisons fix normalization in advance
or report their rank-invariant range.

### 3.4 Diagnostics and warrant — all seven kinds

**Choice.** One diagnostic per tier (§2 table) plus a diagnostic for every kind
system-spec names:

| Kind | Diagnostic (concrete) |
| --- | --- |
| parsing | Tier-1 slot completeness: every slot present or `unresolved` |
| unresolved references | the two-scope check: a name outside both scopes is flagged with its location |
| typing | the T-* rules of `SYNTAX.md` hold for the Tier-2 term |
| denotation | the Tier-1→Tier-2 map is total on all non-`unresolved` slots and lands in the declared sort |
| conjecture/proof | kernel receipt: build/replay pass, transitive axioms within policy, statement+environment pinned |
| correspondence | a `bridge` record with domain, direction, preserved/lost quantities, inverse conditions — reviewed, not a `sameAs` edge |
| empirical support | a measurement/empirical warrant with acquisition/protocol/data chain and stated limits — never supplied by a proof |

**Warrant axes** remain separate and are never folded into one verdict:
attribution/meaning, lifecycle, mathematical, software/execution, measurement,
empirical, current-use compatibility. A kernel receipt changes only the
*mathematical* axis; no compiler result promotes meaning, measurement, or
adoption.

**Justification.** This encodes "parsed / well-denoted / true are different" and
adds the two kinds — correspondence and empirical support — that a tier table
alone omits.

**Acceptance boundary (operationalized).** For each of the seven kinds, there is
a diagnostic that produces a distinct, inspectable output; no missing-coverage or
truth guarantee is inferred from a successful lower-tier check; a failure names
its tier and axis and what is unresolved.

### 3.5 Change and dependency

**Choice.** Revision-pinned definitions/statements (`id@revision`); typed change
relations (`semantic_premise`, `mathematical_assumption`, `measurement_bridge`,
`quotes`, `alias`); use-site discovery via reverse `depends_on` traversal **plus**
a bounded independent corpus/coverage receipt that reads prose uses, not only
declared edges.

**Justification.** The study demonstrated a coherently omitted prose use escapes
graph traversal; the bounded coverage receipt is the measured fix. Only revision
ancestry must be acyclic; semantic cycles stay representable.

**Acceptance boundary (operationalized).** (a) An omitted dependency remains
possible: the independent bounded sweep and explicit coverage limits are required,
not just digest checks; (b) a missing edge is recorded as unknown impact, never
proof of no effect; (c) a meaning change that leaves all Lean identifiers and
code unchanged is still detected via the `semantic_premise` relation and the
coverage receipt — this is the study's most discriminating event.

### 3.6 Concurrent research modes

**Choice.** Shared `topic`/`statement` records usable from conceptual,
mathematical and lab work; local dependency gates per artifact; retained
unformalized conjectures kept as Tier 1 with no Tier 2 requirement. No global
stage order.

**Justification.** Three *silos* misrepresent the work — a meaning correction
touches activation, formal variables, and causal models at once. Three *modes
over shared objects* is the adopted form.

**Acceptance boundary (operationalized).** (a) No mandatory
prose→Lean→experiment sequence; (b) a failed formal build or an unformalized
idea does not block lab or conceptual work; (c) no particular proof backend is
inferred from the premise. Each is a checkable independence property.

### 3.7 Execution and recovery — including no-load-bearing-GitHub

**Choice.** Reproducible execution records keyed to exact command/input/code/
environment (`receipt` with digests, exit codes, log refs). Recovery is a
clean-copy specification over selected evidence and live state with an explicit
privacy boundary.

**Obligations carried from system-spec §Non-negotiable scope:**
- **GitHub is not load-bearing.** Local source, evidence and execution must
  remain usable independent of any hosting provider; this contract makes that a
  stated obligation, not an assumption.
- **The external ecosystem (notes/voice/transcript/Zotero) remains external by
  default.** No corpus clone, migration, reorganization or deletion is authorized
  by this contract; retrieval is scoped and provenance-bearing.

**Justification.** The study's portability failure and "Git clone ≠ app
recovery" finding are measured; the contract keeps execution and recovery as
specifications to be verified, not already-passed.

**Acceptance boundary (operationalized).** (a) Current local tests are not full
portability or restore evidence; (b) recovery is demonstrated in a fresh
recipient with no app session and no hosting-provider requirement, or is labeled
unknown; (c) privacy boundaries remain explicit.

### 3.8 Human operating model

**Choice.** Agents integrate decisions into shared authority, maintain the typed
records and the coverage inventory, and present *actual consequential choices* as
short contrastive packets — one at a time, in Will's terms. Will confirms meaning
and adoption; agents close reviewed work without re-requesting settled rulings
(W-077/082/083 and the cell rulings are not reopened).

**Justification.** This is system-spec's operating model plus the formal track's
H1/H2/H3 confirmation points (representation choice, substantive repair,
adoption).

**Acceptance boundary (operationalized).** No invented burden target; success is
observed in real use, not a synthetic convenience score. `operating-burden`
remains unverified until then.

### 3.9 Adequacy — a positive criterion, not only a negation

**Definition.** The surface language and denotation map are **adequate** when, for
every meaning-bearing span in the current ruled theory and every recorded
candidate (the corpus of `theory/`, `theory/formalization/`, `theory/conjectures/`,
and `research/threads/`), one of these holds:

1. the span has a faithful Tier ≥1 form whose denotation map is total on all
   non-`unresolved` slots; or
2. the span is explicitly inventoried as `deferred` (named candidate, no faithful
   form) or `unresolved` (no candidate), with a reason.

Adequacy **fails** when a meaning-bearing span is silently unrepresented, or when
a span's Tier-1 form cannot express the meaning without loss but is still marked
`represented`.

**Adequacy check (operationalized).** A bounded independent sweep over the corpus
maps each meaning-bearing span to its Tier status; a span with no entry is a named
gap. The sweep is *bounded and corpus-declared*, not an unbounded crawl. Adequacy
is **not** truth, and it is **not** future-completeness: Will can always add
meaning not yet expressible, which creates a new `deferred`/`unresolved` entry,
not a retroactive adequacy failure.

**Why this and not "completeness" alone.** Completeness asks "are all spans
listed?"; adequacy asks "does the language express each listed span without loss?"
The inventory answers the first; the per-span denotation map answers the second.
Both are required, and they are tested separately.

## 4. Discriminating choices, provisionally made

These are the points where "pick a tool without a discriminating design" is
forbidden. Each is made here with its discriminating test; the ones resting on
unmeasured evidence are labeled *provisional*, not settled.

1. **Records, not a graph database — provisional.** The six-revision toy fixture
   favored versioned records, but it is not a general cost claim. The switch
   condition is *measured* cross-cutting maintenance dominance, which has not
   occurred. Until then, records + generated views.
2. **Lean is a formal island, not the programme root.** A well-typed definition
   can denote nothing; `sorry` can inhabit any proposition. Lean stays the proof
   backend, optional for conceptual/lab work.
3. **No formal-exposition tool by default.** Classic Blueprint's `checkdecls`
   checks declaration *existence*, not fidelity; Verso Blueprint is stronger but
   couples the document to elaboration. Neither is selected; the trigger is
   *measured* recurring proof-status drift, not aesthetic preference.
4. **`exactMatch`/`owl:sameAs` never express the geometry bridge.** The bridge is
   a first-class `bridge` record with domain, direction, preserved/lost
   quantities, and inverse conditions.

## 5. What remains open, and who opens it

These are *not* compiler gaps and no design closes them:

- **Theory gaps already recorded** (GAPS.md): drawing rule (shadow/sector/
  Minkowski/fin), normalization formula, compatibility formula, meaning of the
  45° angle, H1, governing dynamics. Carried as *candidates*.
- **Mathematical-object gaps** (§3.3 table): composition (deferred) and shared
  project (unresolved) have no ruled signature representation. Specifying them
  requires Will's meaning, not more machinery.
- **New authorial meaning / adoption**: Will's authority, not a schema.
- **Render/reading surface**: requires Will's observed feedback; no automated
  preference score is invented.
- **`operating-burden`, `recovery-and-portability`, `compiler-implementation`**:
  separate gates, verified only by real use and by an implemented/verified
  pipeline, not by this document.

## 6. What this does not do

No install, no Git metadata change, no publication, no external write, no new
theory adoption, no dependency change. This is one design file in the working
tree. Verification against it, and any implementation, are separate,
separately-authorized steps.
