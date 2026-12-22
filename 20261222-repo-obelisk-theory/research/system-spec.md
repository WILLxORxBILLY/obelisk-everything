# Current research-system requirements

This is the current requirements baseline for organizing and specifying Obelisk's research system. It integrates owner directions; it does **not** adopt a compiler architecture, new theory, toolchain or scientific calendar. The [operating state](operating-state.json) owns direction disposition and readiness; [CURRENT](../CURRENT.md) is its generated entry point.

## Purpose and authority

The system must let Will develop Obelisk in intuitive conceptual and geometric terms while agents carry faithful translation, proof, investigation and maintenance. It must preserve meaning across sessions without making Will repeatedly restate it or administer receipts.

Authority is separated by question:

| Question | Current owner/source |
| --- | --- |
| What did Will mean or instruct? | His statements and explicit confirmations, with primary locators; operational integration in the direction register. Agent interpretation is not confirmation. |
| What is the current conceptual account? | [Theory guide](../theory/current.md) and [meaning decisions](../theory/decisions.md), bounded by their sources. |
| What must the research system support? | This specification, interpreted under the confirmed directions in [operating-state.json](operating-state.json). |
| What is adopted about the compiler's internal architecture? | No specific source/IR/view authority or backend has been adopted. The table below is an implementation-design brief, not a claim that an IR already exists. |
| What is being investigated and assigned? | [Investigation registry](registry.json) for scientific questions; workspace issues for assignments. Neither is a theory authority. |
| What actually ran or was reviewed? | Immutable run artifacts, exact code/configuration and scoped review evidence; never a narrative status alone. |
| Is it production-ready? | The separate gates in the operating state, with evidence and unknowns. A software pass does not establish compiler adequacy or recovery. |

Explicit directions take effect as directions without a second blanket ratification. Proposals become adopted only within the scope of an actual owner decision. This session's authorization to fix organization permits reversible repository repair; it does not retrospectively approve an old scientific programme.

## Non-negotiable scope

- Shared project and goal-directedness are fundamental across systems. The conceptual account must retain constitution, engagement/work/change, composition, observation and geometric correspondence, including conjectures with no runnable study. The four registered investigations do not exhaust Obelisk.
- Activation concerns A's consequential/existential salience in within-system engagement, not agreement, compliance or performance. Highly activated opposition is possible; there is no adopted universal maximal-opposition law. Externally supplied L2 and justified measurement priority both remain.
- Conceptual theory, mathematical translation/proof and lab investigation are **concurrent modes**. Dependencies can block a particular artifact; they do not impose a universal prose-to-Lean-to-experiment sequence.
- Scope the programme under Will's instructed premise of deterministic meaningful language for **everything in Obelisk**, including cone surface, triangulated reference point, axiom and agentic cellspace. Surface-language parsability is being made systematic; this is a compiling problem. A provisional fragment cannot silently redefine that scope.
- Deterministic denotation is not truth-decidability. Parsed, well-denoted, type-consistent, proved, scientifically supported and author-confirmed are different judgments. A well-denoted statement may be false. Omitted meaning is not necessarily a parse error.
- Will supplies intuitive mathematics and concepts, not a handwritten-proof service. Agents own formal translation, literature correspondence, implementation and checks. Consequential ambiguities go back to Will with a concrete contrast, not a demand to design the machinery.
- GitHub must not be load-bearing in the research workflow. Local source, evidence and execution must remain usable independently of a hosting provider; tested recovery/export is still an open gate, not established by that requirement.
- The wider notes/voice/transcript/Zotero ecosystem remains external by default. Retrieve selected relevant context and distinguish Will's statements, consumed sources and agent inference. Canonicle is product-only. Oversight's sources/catalog/analysis seed Knowledge and survive as material, not an inherited Obelisk authority architecture. No corpus clone, migration, reorganization or deletion is authorized.

## Concrete compiler/programme design obligations

These are agent-owned design outputs still needed before implementation can be represented as ready. They replace the obsolete demand that Will first choose between old folder/ledger proposals.

| Contract | Required design output | Acceptance boundary |
| --- | --- | --- |
| Language and denotation | Explicit surface syntax, binding/reference rules, semantic domains and denotation maps; treatment of incomplete and ambiguous statements. Include conceptual as well as geometric/project/activation/composition statements. | Faithful source-linked meanings; an explicit coverage inventory of represented, deferred and unresolved material. No fragment pass stands for completeness. |
| Source / IR / views | A concrete authority model for authored source, structured representation and explanatory views; round-trip, conflict and revision behavior. | No two owners for the same field; meaning remains inspectable; no unapproved claim that prose or graph must universally own meaning. |
| Mathematical objects | Specify objects/relations for system constitution, shared project, engagement/work/change, cellspace, reference/axiom/surface relations and composition; mark candidate realizations. | Source correspondence and assumptions independently reviewed, distinct from internal consistency or proof. Geometry does not substitute for the whole theory. Rank comparisons fix the normalization in advance or report their rank-invariant range; a ranking-shift counterexample is not evidence otherwise. |
| Diagnostics and warrant | Distinct diagnostics for parsing, unresolved references, typing, denotation, conjecture/proof, correspondence and empirical support. | No missing-coverage or truth guarantee inferred merely from successful compilation; failures retain informative scope. |
| Change and dependency | Stable references, revision-pinned definitions/statements, use-site discovery and semantic impact review; preserve old warrant separately from current-use acceptance. | An omitted dependency remains possible; an independent bounded use-site sweep and explicit coverage limits are required, not just digest checks. |
| Concurrent research modes | Shared questions/definitions usable in conceptual, mathematical and lab work, with local dependency gates and retained unformalized conjectures. | No mandatory global stage order, geometry-first schedule or particular proof backend inferred from the premise. |
| Execution and recovery | Reproducible execution records and a clean-copy recovery specification covering selected evidence and live state. | Current local tests are not full portability or restore evidence; privacy boundaries remain explicit. |
| Human operating model | Agents integrate decisions, maintain state, present actual consequential choices and close reviewed work. | No invented twenty-minute burden target or demonstrated benefit; success must be observed in real use. |

An implementable contract must choose concrete formalisms and justify them against these requirements. This baseline deliberately does not pretend those design choices were settled in earlier sessions. The existing atlas and compiler drafts remain input material, not hidden adopted architecture.

## Current physical organization

Keep the meaningful existing areas rather than perform a cosmetic migration that breaks provenance:

- Root: [README](../README.md), generated [CURRENT](../CURRENT.md), and [AGENTS](../AGENTS.md) provide discovery and mandatory startup behavior.
- `theory/`: conceptual meaning, commitments, open bridges and attribution.
- `research/`: requirements, operating rules, direction/readiness register, scientific questions and scoped instrument coverage.
- `formal/`, `models/`, `papers/`: formal statements/baselines, reused candidate realizations and accumulated arguments.
- `sources/`: selected immutable source material and provenance catalog; not the entire personal knowledge corpus.
- `studies/`, `tools/`, `tests/`: bounded executable instruments, runner and regression checks.
- `.arkenos/runs/`: immutable execution/review evidence. `.arkenos/research/` holds historical analyses and drafts, not a competing current entry point. Private agent memory is an index, never the sole home of a binding project direction.

The [2026-11-05 architecture](architecture.md) and [ninety-day programme](programme.md) are historical unadopted proposals. Their approval questions and dates are not current blockers or assignments. Original evidence is preserved; current instructions supersede stale navigation without rewriting the historical argument.

## Known limits on the retained record

These limit what provenance and recovery claims may assert. They record unresolved work; they are not adopted conclusions.

- **Source trees moved without an attributable mover.** On 2026-11-04 several source trees vanished mid-audit after being read: the experiment root (twice), the this-mac formalization tree, the Desktop prompt folder, the workspace Obelisk tree, and later four `~/Developer/out` roots. Content was later found relocated and hash-matched where checked, but no command or actor is recorded for the moves; offload records explain only the Nov 3 removal of `/Users/founder/exports`. Critical gaps remain from the vanishing: activation screenshot hash divergence, 4 reproof images, 1 HTML file and 5 empty notes. A hash match establishes content survived, not that the move was authorised.
- **The experiment export is content-intact, not move-documented.** The ISS-1 export was reprefixed to `obelisk/experiments/obelisk-experiments-20261012/`. All 22 cited files are byte-identical to archive copies, but 55 interior symlinks in the export are broken, so the export as a whole carries no completeness guarantee.
- **Source fidelity is not live-tree readiness.** An acceptance that covers source fidelity does not establish that the live tree is ready; that needs its own integration check.
- **`Model.lean` is not a predictive-state model.** The cited 107-line `Model.lean` (nine byte-identical copies) holds verdict witnesses, cone facts and normalization/window helpers. The historical proof guide attributes richer state and trace results to it. Until the guide is diffed against the file, no current text may cite `Model.lean` for predictive-state results.

## Change control

Follow [operations](operations.md). Installs, Git initialization/metadata changes, publication, external writes, irreversible operations and new theory adoption still need separate authorization. No new scientific experiment follows from this organizational repair or the earlier scoping-only direction.

Primary lineage: [platform/programme seal](../.arkenos/runs/20261106-platform-programme-lineage-seal/SEAL.md), [selected primary conversation locators](../.arkenos/runs/20261106-platform-programme-lineage-seal/lineage.json), and [current direction audit](../.arkenos/runs/20261106-repository-continuity/prowl-audit.md).
