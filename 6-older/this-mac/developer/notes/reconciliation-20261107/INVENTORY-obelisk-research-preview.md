# Inventory: obelisk-research-preview (read-only, 2026-11-07)

Agent-written, 2026-11-07, in the reconciliation session. Clone at `/Users/wrm/Developer/obelisk-research-preview` (sibling of `billy/`, as the protocol expects; Billy named no folder). Nothing in the clone was changed.

## 0. How the repository arrived, in Billy's words

- 2026-11-07, first: "https://github.com/WILLxORxBILLY/Obelisk_real". The clone failed: the repository is private (GitHub answers 404 to an anonymous request), there is no `gh`, the https clone asks for a username, and GitHub refuses this Mac's SSH key (`wrm@macbook`). Nothing was cloned.
- 2026-11-07, second: "https://github.com/WILLxORxBILLY/obelisk-research-preview". Public; cloned over https.

## 1. What it is

A public, curated research preview of Obelisk, snapshot 30 October 2026, built from the private repository at source revision `e03099a9459e64b903823caa6eaff831fd954474`. It says so itself: "Curated summaries and displayed data, not the full raw research archive" (`evidence-notes.txt`, Scope). The theory documents, the Lean development, the run records and the code it summarises are not in it; it names them by path and SHA-256 (§5).

Git: one branch `preview`, one commit, 2026-10-30 15:11:28 −0500, author WILLxORxBILLY, message "Publish reviewed Obelisk preview; technical production credited to AI agents". 8 files, 244 KB with `.git`. The months of history Billy described are in the private repository, not here.

## 2. File table

| File | Bytes | What it is |
|---|---|---|
| `index.html` | 28,552 | The preview page: Overview, Theory, Experiments, Formal proofs, Open questions. Interactive cell diagram and error chart. |
| `portfolio.js` | 13,068 | Page logic: tabs, the cell placement readout (r = 1 − h + d, distance √(r² + (1 − h)²)), chart drawing, proof tabs. No model computation beyond that readout. |
| `data.json` | 10,795 | Every displayed number, the three Lean excerpts, the ten source identifiers with hashes, the credit line. |
| `data.js` | 9,144 | The same object as `data.json` for offline loading (checked identical after parsing). |
| `evidence-notes.txt` | 9,468 | Plain-text version of the evidence: contribution, scope, both studies, real-text line, formal results, source hashes, rights. |
| `base.css`, `portfolio.css` | 3,636, 8,329 | Styles. |
| `MIT.txt` | 1,088 | MIT licence, "Copyright (c) 2026 canonicledaddy and contributors". Covers the software excerpts only; the preview says no licence over the unpublished theory is asserted. |

## 3. The model as the preview states it

Quoted from `index.html` (visible text) unless marked.

- **Research question.** "How can a system's change be measured relative to a fixed reference—and what does the measurement assume?"
- **Status.** "Approved sections and an adopted interior result; not ratified as a whole. These are Will's project decisions." "The drawing rule, activation measurement and dynamics remain open."
- **The reference.** "The reference, called the axiom A, defines the local space being represented. It is not a parameter fitted to preserve a convenient answer."
- **The cone.** "A sits at the apex of a normalized right cone. The cone has unit height, unit base radius and 45° sides. Its interior is accounted geometry, not a place occupied by cells." Height is "measured upward from the base"; at height h the cone's radius is 1 − h. So the apex is at the top (h = 1) and the cone widens downward to the base (h = 0).
- **Cells.** "Cells are the fundamental units placed within that representation." "Cells lie outside or on the cone, at nonnegative height and below the apex level. Their height and direction may change between moments; identity is retained by a label."
- **Placement.** A cell at height h with horizontal departure d from the surface has radius r = 1 − h + d and distance from A √(r² + (1 − h)²). "All lengths are in cone-height units." Euclidean.
- **Axes.** "The primitive axes are material/constitutive, local/global and input/output. Assigning observations to coordinates requires a declared application mapping and evidence; geometry alone does not supply them."
- **Outside the cone: drawings.** "A rule turns a configuration into a surrounding region. Its volume outside the cone can be compared between moments. Tent, sector and sweep constructions are implemented; a fourth candidate, the fin, remains listed but unbuilt. No candidate is selected by these studies." "The tent is a working default, not an empirically established winner. Whether every cell must be contained in the final region remains unsettled."
- **Inside the cone: the interior construction.** "A separate construction accounts for interior points whose directions from A make an obtuse angle with a cell's direction. This yields conditional geometric results without choosing the outside drawing rule." "The resulting interior share is not the full Obelisk reading, not an activation measure and not a compatibility score."
- **Activation.** "Activation is a degree supplied by an application, not inferred from the cells by the general theory. No universal measurement instrument or formula is selected; its relation to shape is not settled."
- **Dynamics.** "The general framework does not specify how cells move. The shrink-fastest rule used in synthetic worlds is a test hypothesis. No universal governing dynamics, work/energy law or target-update law is established."

## 4. Formal claims, tagged as in the handoff (S stipulated, M proved, E empirical, I interpretation)

| Claim | Tag | Where | Notes |
|---|---|---|---|
| Normalized right cone, unit height and radius, 45°, apex A, interior unoccupied | S | Theory | Billy's project decision ("approved sections"). |
| Cells outside or on the cone, 0 ≤ h < 1, labelled identity over moments | S | Theory | |
| Primitive axes material/constitutive, local/global, input/output | S | Theory | Meaning of local/global and input/output not given in the preview. |
| `Cells.irv_eq_zero_iff`: removed interior volume is zero iff every present cell has departure 0 (lies on the surface) | M (Lean) | `theory/proofs/lean/Obelisk/Cells.lean` 154–164 | Proof omitted in the preview; statement only. |
| `Cells.share_single_le_half`: one cell removes at most half the cone's volume | M (Lean) | same, 181–183 | |
| `Cells.iotaE_mem`: removed interior share lies in [0, 1] | M (Lean) | same, 150–152 | |
| A root importing 26 Lean modules built on 29 October | E (record) | `records/runs/20261029-organization/HANDOVER.md` §3 | Not rerun by the preview. Some older motion results "now explicitly require a fixed-ray hypothesis". Review records "overbroad wording about agents and missing checksum protection for some updated theorem statements". |
| Identification study: three drawings told apart from a lone cell's motion under the shrink-fastest test rule; error vs Gaussian noise (table in `data.json`); timed one window 1.9% at noise 0.01 vs route-only 19.7%; wrong speed law 24.8% with no noise; 1,956 jobs complete | E (synthetic) | `records/runs/20261025-ident-test-v4/` | Plug-in rule; rates are upper estimates of the optimal rule's error. Reviewer reaggregated 616 cells. |
| Rival-dynamics study: sector vs sweep read the same noise-free trajectories with opposite shrink/grow answers 32% of the time; at noise 0.01 excess disagreement 0.187, 95% interval [0.143, 0.230] | E (synthetic) | `records/runs/20261029-rival-dynamics/` | Overall outcome INCOMPLETE (one start hit a CPU limit; 158 incomplete primary cells). |
| Real-text line on "the historical ratification debate": one language-model reader, 13 of 19 clear moves against the expected direction | E (adverse), closed | `records/runs/20261029-real-text-close/LESSON.md` | Programme attributes it to instrument and mapping; "further real-text work requires Will's decision". |

## 5. Source records it names (not present here)

`theory/CURRENT-POSITION.md` (sections 1–2a and 12), `theory/proofs/lean/Obelisk/Cells.lean`, `records/runs/20261025-ident-test-v4/{RESULTS.md, review.md}`, `records/runs/20261029-rival-dynamics/{RESULTS.md, review.md, PROTOCOL.md}`, `records/runs/20261029-organization/HANDOVER.md`, `records/runs/20261029-lean-cell-era/review.md`, `records/runs/20261029-real-text-close/LESSON.md`. Hashes in `data.json`.

## 6. Where the fuller Obelisk material is, as searched on 2026-11-07

Searched `~/INDEX/files.tsv` and `~/INDEX/archive-members.tsv` for `obelisk`, `CURRENT-POSITION`, `Cells.lean`, `ident-test`, `rival-dynamics`, `real-text-close`, `lean-cell-era`, `arkenOS`.

- `theory/CURRENT-POSITION.md` appears only in a file listing, `seagate-raw/exported-trees.list` in an old session scratchpad (`/private/tmp/claude-501/-Users-wrm--claude-spares-spare-H8HdAi/.../scratchpad/`), under paths such as `publication-001/repo/oversight/obelisk/theory/CURRENT-POSITION.md`. That listing is of the external Seagate drive (the Mini's Time Machine, per `~/INDEX/INDEX.md`), which is mounted only when plugged in. The files themselves are not on this Mac's disk as far as the index shows.
- On this Mac, readable: `billy/blob/raw-billy/Obelisk 3D Model.html` (2026-10-30, read-only), `job-hunt-system/analysis/anthropic-fellowship-20261027-obelisk.md`, and profile notes inside `job-hunt-system/handoffs/resume-cv-20261028.zip`. A subagent is reading these for model content.
- The private repository `WILLxORxBILLY/Obelisk_real` is the authority the preview points to.

## 7. What the preview cannot settle

Everything below `theory/` and `records/` is summarised, not present: the full definitions of the three axes, what "local/global" and "input/output" mean, the drawing constructions, the Lean statements beyond three, the run protocols. A crosswalk built from the preview alone is a crosswalk against a summary.
