# Repository architecture: decision proposal

> Historical proposal; not current operating instructions. Preserved as an unadopted 2026-11-05 design input. Its owner-decision questions are not the current approval queue. See [CURRENT](../CURRENT.md), the [current requirements](system-spec.md) and the [later session correction](../.arkenos/runs/20261106-platform-programme-lineage-seal/SEAL.md). Original body follows unchanged.

Status: **proposal for the owner's decision, 2026-11-05.** No file has been moved, no registry rewritten, no checker rule changed. This document states the target structure, the record contract, what moves, the gates, and the rollback. It builds on the [theory-faithful architecture proposal](../.arkenos/research/theory-faithful-architecture.md) but is narrower: it decides the physical layout and the status contract, and leaves the substantive ontology where that proposal left it.

## 1. Why the present layout is not yet optimal

The canonical tree is not wrong in its areas. It is wrong in how one investigation is spread across five places, and in having no claim-level index. Concretely:

| What an investigation needs | Where it lives now | Who owns it |
| --- | --- | --- |
| question, stakes, rivals, design | `research/threads/<id>.md` | the prose |
| status, next artifact, dependencies | `research/registry.json` | the registry |
| runnable instrument | `studies/<id>/spec.json` (+ `sources/implementations/`) | the runner |
| diagnostics and results | `.arkenos/runs/<date>/…` | the run record |
| synthesis and method assessment | `.arkenos/research/…` | working history |

A status change therefore has to be made in up to four places, and nothing makes them agree. This is not hypothetical: the November 5 source audit found post-seal branch edits that the sealed status text did not reflect, and had to be reconciled by reading branch files as finals ([audit report](../.arkenos/runs/20261105-original-source-audit/report.md), [seal](../.arkenos/runs/20261105-original-source-audit/seal/SEAL.md)). The same structure invites the error it caught.

Three further symptoms:

1. **The canonical account depends on a non-canonical document.** `theory/current.md:37` sends the reader to `.arkenos/research/obelisk-method-integration.md`. The strongest method synthesis is outside the checked tree, so the authoritative account is incomplete without it.
2. **There is no claim ledger.** `theory/decisions.md` holds six interpretive boundaries; the source corpus holds 606 distinct user-role bodies (assistant turns only through a 347-entry selection), and four investigations carry conditional claims. Nothing indexes which of those is adopted, which is candidate, and on what warrant.
3. **The tree advertises maturity it does not have.** `formal/`, `models/` and `papers/` contain only a README each. That is honest in the text, but a newcomer reads ten areas as ten activities. The README's own rule — an unregistered draft is not a registered investigation (`README.md:16`) — applies to areas too.

The audit's central lesson is the design constraint: **author-confirmed meaning, conditional mathematical result, software check and empirical support must never collapse into one status.** A layout that stores them in one prose field will collapse them again.

## 2. Design rules

- **R1 — One authoritative body per version; views are generated.** A registry or index locates and relates bodies; it does not restate their content.
- **R2 — Warrant is plural and typed.** A claim carries a list of warrants (`source`, `proof`, `fixture`, `measurement`, `empirical`), never a single "verified" flag.
- **R3 — Status has one owner.** Each investigation's `status.json` is authoritative; `research/registry.json` is generated from it and from `theory/claims/ledger.jsonl`.
- **R4 — Evidence is cited, never copied.** `sources/` and `.arkenos/runs/` stay immutable. Canonical documents link to them.
- **R5 — A folder exists when a live artifact needs it.** No empty scaffolding, no directory per concept.
- **R6 — Stable IDs are the join key.** `W-nnn` for author-attributed statements, `C-nnn` for claims, `I-nnn` for investigations. Documents, evidence and papers cite IDs, not prose headings.

## 3. Target structure

The eight root areas stay. This is a deliberate low-churn choice: the checker, the links and the reader's mental map survive, and the change is confined to where duplication lives.

```
README.md                        front door: what Obelisk claims, current state, how to navigate
theory/
  current.md                     the substantive account (one narrative, versioned)
  decisions.md                   interpretive boundaries and attribution
  claims/
    ledger.jsonl                 one row per claim: id, statement, standing, support, scope, refs
    bodies/C-nnn.md              only where the claim needs an argument of its own
research/
  README.md                      generated portfolio view: investigations, gates, next artifact
  architecture.md                this decision
  investigations/
    geometry-correspondence/
      brief.md                   question, stakes, rivals, decisive test
      plan.md                    derivation, proof obligations, protocol
      status.json                gate state, last review, next artifact, blockers
      results.md                 index of receipts (links into .arkenos/runs, never copies)
    composition/
    activation/
    mechanisms/
  methods/
    test-discovery.md            how questions enter the frontier
    instrument-coverage.md       what the instruments do and do not establish
    method-integration.md        the supplied-method assessment (copied from .arkenos with lineage)
  registry.json                  generated from status.json + ledger; never hand-edited
sources/                         unchanged: catalog, primary corpus, intake, implementations
studies/                         executable instruments only: spec.json + code; no scientific prose
formal/                          live statements and proofs when admitted; README until then
models/                          reusable representations and semantic bridges when reused
papers/                          outputs citing claim IDs and evidence
archive/                         superseded canonical bodies + migration-map.json (not a checker target)
tools/  tests/                   execution and integrity support
```

Why this shape rather than a new ontology of theory folders: the two substantive concerns — constitution/shared project, and engagement/work/change — are **views**, not disjoint stores. A folder called `constitution/` would silently settle an open theoretical question by filing. The [architecture proposal §1](../.arkenos/research/theory-faithful-architecture.md) reaches the same conclusion; this document only fixes where the bytes go.

Why one folder per investigation: it gives the question, the plan, the status and the results index a single home and a single owner. `studies/` then means exactly one thing — runnable code — and the coverage table stops being the only place that says a fixture is not the investigation (`research/instrument-coverage.md:3`).

## 4. The claim ledger

`theory/claims/ledger.jsonl`, one JSON object per line:

```json
{"id":"C-005","statement":"For q strictly inside the forward cone and p strict exterior, E(q,p) and beta(H(z),n(p)) have the same sign, including zero.","standing":"proposal","proof_status":"open","support":["fixture:geometry-correspondence/verification.json"],"scope":"finite cells, rational coordinates, s>0, ||a||>b>0","body":null,"refs":["research/threads/geometry.md:13-19"],"owner":"optimus","updated":"2026-11-05"}
```

Rules:

- `standing` ∈ `author-confirmed | interpretation | proposal | superseded`. It records whose meaning it is, not whether it is true. `proof_status` ∈ `open | proved | refuted | n/a` is required whenever `support` contains a `proof:` entry; `fixture:` entries must name the `verification.json` they rest on.
- `support` is a list. `source:W-082` means author-attributed; `proof:C-011` means a proved statement, subject to that statement's `proof_status`; `fixture:<study>/verification.json` means a software check only; `measurement:` and `empirical:` are separate. An empty list is legitimate and visible.
- A canonical sentence that asserts a status must cite an ID or be deleted. Papers cite IDs.
- Standalone `bodies/` files are created only when another document needs to cite the argument; otherwise the statement stays one line.

Seed set for the pilot: W-055, W-077, W-082, W-083; the four investigation questions as `C-001`–`C-004`; the geometry sign and volume statements as `C-005`–`C-006`; the composition join-tree conditional; the activation "apathy, not opposition" clarification with its exact attribution (`theory/current.md:15`).

## 5. What moves

| From | To | Reason | Reversible by |
| --- | --- | --- | --- |
| `research/threads/<id>.md` | `research/investigations/<id>/brief.md` + `plan.md` | one home per investigation | copy back |
| `research/registry.json` entries | `research/investigations/<id>/status.json` | single status owner | regenerate |
| `research/registry.json` | generated `registry.json` | no double editing | keep old file |
| `.arkenos/research/obelisk-method-integration.md` | `research/methods/method-integration.md` | canonical account stops depending on working history | keep original |
| `research/instrument-coverage.md` | `research/methods/instrument-coverage.md` | method record, not a thread | copy back |
| `theory/current.md` links | updated targets | link integrity | copy back |

`studies/`, `sources/`, `tools/`, `tests/` do not move. `formal/`, `models/`, `papers/` stay README-only until a real artifact exists; that is a feature, not a gap to fill.

## 6. Gates and rollback

There is no Git checkout and none will be initialized without a separate decision (`README.md:37`). Migration is therefore copy → verify → switch links → only then remove, with a manifest at every step.

- **G0 — Freeze.** Inventory canonical files and hashes; hash every run under `.arkenos/runs/` with a script, since the checker cannot see that directory; record the current `research.py check` result and retain a copy of `verify_repository.py`. No moves.
- **G1 — Ledger pilot.** Schema plus the seed claims above. Check: every row parses; every `refs` target exists and every line-range ref resolves inside its file; every seed claim resolves to a source line or a thread line.
- **G2 — One investigation.** Convert geometry only: `brief.md`, `plan.md`, `status.json`, `results.md`; generate `registry.json` from it plus the untouched entries; add a `status.json` requirement to a copy of `verify_repository.py`, retaining the G0 copy, and promote the amended copy to `tools/verify_repository.py` only after it passes. Check: the live `python3 tools/research.py check` enforces the new rule and passes, the frozen G0 checker still passes, and the geometry package reproduces every claim the thread made.
- **G3 — Remaining three and methods.** Convert composition, activation, mechanisms; move the method documents with lineage headers; update `theory/current.md` links. Check: link integrity and registry equality with the old entries — every field of the current registry, `kind`, `methods`, `study_id`, `related_instrument_ids`, `instrument_coverage` and `requires_external_data` included; any field dropped is named with a reason in `migration-map.json`.
- **G4 — Retire.** Move superseded bodies to `archive/`, write `migration-map.json`, delete the old paths, run the checker and an independent review. Only this gate is irreversible; it waits for the owner.

Acceptance for the whole migration: every investigation has one status owner; every substantive claim has an ID and a typed support list; no canonical status sentence exists outside the ledger and `status.json`; every source is hashed by the checker and every run by the G0 script; `research.py check` exits 0; an independent reviewer who did none of the work confirms the mapping.

Rollback: each gate leaves the prior file in place until the next one passes; `archive/migration-map.json` maps old path → new path → hash. G4 is the only deletion, and G2's checker change lives in a copy while the G0 checker is retained, so a failure before G4 costs nothing but duplicate text.

## 7. Alternatives considered and rejected

- **New theory-led top-level folders** (`constitution/`, `engagement/`, `geometry/`). Encodes unsettled ontology into storage, splits one claim across views, and forces a migration before the theory is ready. Rejected.
- **Keep threads as prose and registry as truth.** Cheapest, and the status drift continues. Rejected.
- **A graph database, Obsidian, Quarto or Lean Blueprint.** No consumer yet; each adds a format that must be kept in sync with the bodies. Rejected until a concrete reuse exists.
- **Per-claim files for all claims.** Noise; most claims are one sentence. Standalone bodies only on citation. Rejected.
- **Big-bang restructure.** One-way door without version control. Rejected in favour of G0–G4.

## 8. Decisions this needs from the owner

1. Accept the record contract (§2, §4) and the target tree (§3)?
2. Authorize G1–G3 now — all additive, old paths retained — and G4 separately after inspection?
3. Initialize Git before G3? Recommended, but it is a separate authorized decision under the workspace rules.
4. Ledger scope: current commitments and live investigations only (an estimated 40 rows), or all substantive statements in the 606 distinct user-role bodies (assistant turns only through a 347-entry selection; a much larger curation)?

Until 1 and 2 are answered, nothing in this document has been executed.
