# Where everything stands, 2026-11-10

> **Overtaken 2026-11-11** (banner agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132). This page describes the state of 2026-11-10 and is kept as written; it is no longer the current view. It was overtaken by Will's rulings W-089 to W-093 (`theory/APPROVALS.jsonl`: nothing-inside-the-cone withdrawn, a cell is a fixed place, the angle test from A out, no cylinder, a cell is one fixed spot like a pixel or voxel) and the change records TC-034 to TC-038 (`theory/changes/`), and by the Lean work since (25 modules now sit outside the build root). For where things stand now, read `records/runs/20261111-seal/HANDOFF.md`.

Agent-written by the Claude Code head session `346801cb`, on Will's order of 2026-11-10: "Okay go ahead with 1-3." (steps 1 to 3 of the plan: take the seat, build the map, connect the three threads). This is an inventory. It adopts nothing, changes no theory text and decides nothing. Nothing here was committed.

**How to read the basis marks.**
- **[mine]**: I read the file or ran the command myself.
- **[reader]**: one of four read-only subagents read it (two Opus 5.5, two Sonnet 5.5); I checked the citations I lean on. Their full reports are in `readers/` beside this file.
- **[bundle]**: from the MacBook session's handoff bundle (`~/Downloads/obelisk-lead-handoff-20261109.zip`, not in this repository). Its four survey strands were read at `ef50064`.

**Three kinds of words sit under Will's name**, kept apart here as in the bundle:
- **[his]** words he typed;
- **[answered]** words an agent drafted that he answered with a short yes, number or button;
- agent-written text, unmarked.

Companion: `CONNECTIONS.md` (the three threads laid side by side).

---

## 1. The theory of record

The approved text is `theory/CURRENT-POSITION.md` (293 lines, "Approved sections and adopted interior result. Not ratified as a whole."). His rulings are `theory/APPROVALS.jsonl` (130 rows; the `verbatim` field is his, the `binding` and `scope` fields are the recorder's). [mine]

**What the approved text says, in one paragraph.** A fixed axiom A defines a local space and sits at the apex of a fixed 45° cone. Cells are the one unit; each sits outside the cone at a height (material to constitutive), a direction (local/global, input/output) and a departure from the surface, one position per moment, and height and direction may change. L1 is whether A is operative. L2 is activation, a degree in [0, 1], received from outside and never computed by the theory. L3 is the normalized signed change in the gap between two records. V = L2 × L3 exists only under the State Law's four conditions. [mine, lines 13–183]

**Where the approved text lags his own words.**

| Topic | His words | What the approved text does | Basis |
|---|---|---|---|
| What activation means | W-082, 2026-10-30 [his]: "how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system … low activation = something like apathy towards the A" | Carried since 2026-11-09 as a dated note appended to line 110. The section still opens with the older lines (108, 110). | [mine] |
| Shared project, goal-directedness | 2026-11-04 [his], surviving as a fragment: "shared project and goal directedness are some of the most fundamental things across all systems" | Not in the approved text anywhere. It carries only the stigmergy conjecture (line 259). The direction lives in `theory/current.md`, `theory/decisions.md`, `AGENTS.md` and `research/operating-state.json`, all agent wording. | [mine]; [reader R1] |
| A law that drives change | S27, 2026-10-11 [his]: "The governing dynamics are a separate object: the law that drives that change." S29 [his edit]: "A relation between L2 and L3". 2026-11-09 23:05 [his, relayed]: "a law of motion can most fucking certainly be part of obelisk." | Line 126 carries S27 in bold. Line 187 carries S29. Line 269 lists "governing dynamics and work/energy laws" as open work. Line 275 then leads with the head's sentence "The theory itself does not say how cells move", whose only word of his is "The second" (W-050). | [mine] |
| The agent | 2026-10-15 [his]: "an agent is what works on content such that to some varying degree that content is expressed. yes the reference state is an attractor." | Line 35 carries the head's cell-era wording, which he chose with "3" (W-054) [answered]. | [mine]; [bundle] |

**Nothing he said from 2026-11-07 to 2026-11-09 is recorded in the repository.** `APPROVALS.jsonl` ends at W-084 (2026-10-30). `records/WILLS-WORDS.md` ends 2026-10-30. The history ledger's last quote of his is 2026-11-06. His words on the MacBook on 11-07 to 11-09 are in a log on that machine. [reader R4] Seven rows were added to the ledger on 2026-11-10 by this session, and the MacBook handoff bundle was copied into `research/handoffs/obelisk-lead-handoff-20261109/` (section 7).

**The claims register is out of step with the text it indexes.** A rebuild would differ from the stored `theory/CLAIMS.jsonl` in 58 places, none a change of wording; 71 rows have locators that do not land on their sentence; W-038 and W-050 have sentences in the text and no row. [mine, from `research/proposals/reconciliation-end-to-end-2026-11-10.md`, which I read in full; I did not rerun its command]

---

## 2. The mathematics

Lean, build root `theory/proofs/lean/Obelisk.lean`. [mine: built 2026-11-09 23:44, "Build completed successfully (8952 jobs)", from cache]

**Proved, in the 26 modules of record** [bundle, strand S1; I read `Geometry`, the State Law summary and the definitions it quotes, not all 12,087 lines]:
- the State Law's four verdicts are exclusive and exhaustive;
- the 45° cone is the only self-dual round cone;
- the interior residual is zero exactly when every cell is on the surface;
- one cell's interior share has a closed form in its relative departure, with a sharp Lipschitz bound;
- the interior share is monotone and has diminishing returns as cells are added;
- for cells whose wedges are apart, gaps add;
- two cells never push apart in angle under the three built drawings.

**Named and empty** [bundle S1; I confirmed the `SIGNATURE.md` rows]:
- `Dynamics` (a predicate on state histories; `SIGNATURE.md` Σ-S16) and `drives` (Σ-F25): the place for the governing dynamics. No law, no theorem uses them.
- `Agents`, `GoalDirected`, `Capacity`, `SuppliedWork`, `RequiredWork`, `Density`: types with no laws.
- `H1_SurfaceAsymptoticLimit`: defined, never asserted.
- No theorem anywhere relates L2 to L3, to the gap, or to any geometric quantity, beyond V = L2 × L3.
- A does not appear in the geometry; the cone is one global constant.

**The new module, `Obelisk/ConeDynamics.lean`** (untracked, 1,038 lines, imported by the build root in an uncommitted edit). [mine: read every line; axiom report on all 70 theorems clean]
- Its own `Cell` (depth, lean, direction), apart from `Place` and `Cells`. No L2, no windows.
- Real, elementary: the half-width identities; the interior share equals `iotaE` inside the slab; under the step the half-width never widens, so links only close; the ring link counts.
- True by definition of the step: the gap is multiplied by `exp(−η·r)`; quiet windows change nothing; zero uptake freezes the cell; the direction never changes.
- It contains none of the candidate law's firing, gate, clock or exchange. The rate `r` is handed in.
- The step drives height below 0, out of the slab.

---

## 3. The four commits the survey never saw

| Commit | What it is | Finding | Basis |
|---|---|---|---|
| `260eebb` | `research/compiler-contract.md`: a four-tier design (capture, statement, formal, kernel-checked) with Markdown as source, typed JSON plus Lean as the middle form, and disposable views. Written by a Letta agent. | Its own line 3: "design output, not adopted architecture". Its lines 6–8 and 418–421 say verifying the gate against it is a separate, separately authorized step. The same commit set the gate `semantic-compiler-contract` to `verified`. The "two independent review passes" were two subagents spawned and briefed by the author; no review record is in the repository. It quotes none of Will's words. It does not map the ruled `Dynamics` object; it lists governing dynamics only among "candidates" (line 405). | [reader R1]; lines 3, 6–8, 405, 418–421 and the commit message [mine] |
| `b296db0` | TC-031: appended the W-082 and W-083 verbatims to `CURRENT-POSITION.md` line 110 and `SIGNATURE.md`, and W-073 notes to ten register rows. | Old sentences were kept on purpose. The reader found no word of Will's authorizing the application; W-082's own binding says applying it awaits his word. TC-031 still says "Nothing was committed" and the committed draft still says "Draft only … No commit was made." | [reader R1]; the two self-descriptions [mine] |
| `ca8f29b` | `research/proposals/reconciliation-2026-11-09.md`: a reconciliation of the claim ledgers taken at `260eebb`. | 285 register rows = 203 represented + 11 unresolved + 71 incomplete; 51 "See the source" pointers, none resolve. It reconciles claims, not sessions. | [reader R4] |
| `da48e2a`, `5b95917` | 446 files under `research/experiments/`: the Federal Reserve run slice (21 files), an enterprise-AI folder where nothing was run (4), and the system-cycles packet (420). `5b95917` fixed 16 links and is not pushed. | The three `STATUS.md` files were written by the fold-in commit, not by the original authors. Only about 1.1 MB of a roughly 23 GB Fed export was folded; several files it cites are absent. 42 paths point at `/Users/founder/.hermes`. | [reader R2] |

---

## 4. The system-cycles packet

`research/experiments/system-cycles-20261031/`. [mine: all seven stories, the framing files, the Minneapolis map; reader R2: the Minneapolis, FBI and kibbutz reports and the checker files]

- Made 2026-10-31 by 14 paired `gpt-6.1-terra` agents and four checkers of the same family. No Claude review, no review by Will is named in it.
- His only words in it are quoted inside the agent-written `COMMON.md` and exist nowhere else in the repository: "please don't just completely overlook what the actual coordinates mean, the axes themselves, that we're not just talking about abstract shapes wobbling this is platonic representation in high dimensions. think about the vertical axis and how the activity up there maps to real social systems. those are the elites, they live in 'ought' territory and sometimes societies overproduce them and they get eaten..... etc etc but my point is that the shape rotations have MEANING." [his, as quoted by an agent]
- Seven dossiers, 88 moments. Each has a candidate A (never a person, none approved by him), 12 to 24 cells, and a height, direction and departure for every cell at every moment.
- A cell there is a practice, claim or position, not a count of events.
- Every coordinate is a stipulated number with a prose reason. No rule maps evidence to a number. Between keyframes two cases interpolate and one holds, and the common gap table does not flag the difference. [reader R2]
- L1, L2, L3 and V are unknown for every historical window. No law of motion is used. Gap figures are illustrative under the tent drawing only.
- It says protests, votes and attention are not activation, and that elite overproduction "is not established as a cause in these dossiers".
- Its own open list includes "a governing dynamics law". [reader R2]

---

## 5. The MacBook work

In this repository: the staged, uncommitted dossier `research/handoffs/cone-dynamics-20261109/` (16 files, identical to branch `eval/cone-dynamics` and to GitHub branch `research/cone-3d-dynamics-20261109`). [mine]

**The candidate law** [reader R3; citations at UNIFIED lines 29, 195, 1296, 1507 and the `ConeField` class checked by me]:
- 24 cells fixed on a ring. Each has two units, M (the movement) and K (the counter). A unit fires with a probability set by gated exchange with linked cells, outside input, a threshold and its own fatigue; then it rests for 3 moments.
- Persuadability π in [0, 1] gates what a cell takes up: it closes on fatigue, relaxes, opens on excitation. Links carry π_i·π_j.
- The clock ticks in proportion to uptake. With no uptake nothing moves.
- Optional "level motion": a cell's gap shrinks by `exp(−η·π·u)` per moment. η has no declared value and defaults to 0. In code the cone model is a subclass of the ring model; at the defaults it is the ring, firing for firing.
- His, as the dossier quotes a log that is not in this repository: reality is the outside; the kinetic Ising network; persuadability as a gate; close-then-open; moments as uptake; four rulings of 18:08 on 2026-11-09. **Correction, 2026-11-10 (agent-written, session 62d1a55c):** the transcript shows these were written by the Gemini agent and forwarded by him, not typed by him (`research/handoffs/gemini-thread-20261109/TRANSCRIPT.md` lines 2108, 3005-3025, 4318-4360; `research/proposals/standing-2026-11-10/TRANSCRIPT-FINDINGS.md`); they are not his rulings.
- Agent choices, by the dossier's own list (UNIFIED line 1507): "the fixed population of cells, binary firing with refractoriness, the form of fatigue, the retarded read at one cell per moment, the product gate, and every declared value."

**What it does not contain.** A plays no part in the dynamics. There is no L1, no L3, nothing for work or energy. Cells never appear or leave. Direction is fixed. Departure only shrinks. Its "gap" is one cell's distance to the surface, not the volume the theory's L3 is built on. It calls activation "the units' firing" (UNIFIED line 1296). [reader R3]

**What its tests showed** [bundle, FOLD-IN-FINDINGS and AUDIT-REPORT; reader R3]:
- Nine tests touched real data over 11-07 to 11-09. In none did any version of the law beat "tomorrow looks like today". The MacBook session's own correction, on his word: the results are valid for what they tested.
- Each test scored a different agent construction. The law as simulated on 11-09 has not been scored against any record.
- No support for a loop direction; the sign depends on which channel is called input.
- Its simulations show the code agrees with itself.

**What the audit kept as sound** [bundle]: three short geometric results. The wedge-apart test equals a Lorentz inner product ≤ −1. Half-width, departure and one determinant are one relation. If the 45° cone is read as a light cone, its own order cannot carry a turn round the axis.

---

## 6. What has been shown on anything real

[bundle, strand S4; reader R2 for the Fed slice]
- Federal Reserve run: 501 paragraph units; every window Unsigned; height had no finite scale.
- Ratification essays: 60 steps, 19 moved, 13 "the other way"; the second reader failed its entry check. He closed that line (W-049) and put real text on hold (W-058).
- Never shown: a qualified placement of a real system as cells, a measured L2, a numeric V on real material, any dynamics, any drawing selected, any prediction confirmed.

---

## 7. The working state of the repository

[mine unless marked]

| Item | State |
|---|---|
| Branch | `main` at `5b95917`, one commit ahead of GitHub `main` (`da48e2a`). |
| Uncommitted, from 2026-11-09 | Staged dossier (16 files). `ConeDynamics.lean` and its axiom check. Its import in `Obelisk.lean` and its lines in `reproduce.sh`. The link exemption for `research/handoffs/` in the verifier and in `program_scope.json`. `reconciliation-end-to-end-2026-11-10.md`. |
| Uncommitted, by this session | Verifier skips `.lake`. Axiom check lists all 70 theorems. Corrections to `AGENTS.md`, `CLAUDE.md`, `STATUS.md`, `README.md`, TC-031 and its draft. Directions register and `CURRENT.md` (owner; gate `semantic-compiler-contract` reset to open). Seven ledger rows. The handoff bundle copy. This folder. All sorted into groups in `COMMIT-GROUPS.md`. |
| Checks | `make check` exit 0 (101 + 241 tests, verifier 0 errors). `tools/research.py check` passed. Lean build and axiom report clean. |
| Branches with no accounting | `eval/cone-dynamics`, `fold/cone-dynamics`, `reconcile/cone-dynamics`, `claude/suite-runnable-20261107`, `preserve/gitlab-scaffold`. Now listed in one ledger row; no disposition. [reader R4] |
| Other agents | Deacon (Letta) is under a freeze Will relayed at about 23:27 on 11-09; lifting it is his. Its memory file is built from agent-written text. Cursor applied TC-031. Neither appears in the history ledger. [bundle; reader R1, R4] |
| Stale statements | Found by [reader R4] and corrected on 2026-11-10 with dated notices, old text left below them: `STATUS.md` named `main` as `b40d4d6`; `CURRENT.md` named the owner as optimus; `CLAUDE.md` described pytest and a live tracker (the export stops at 2026-10-29). |
| History ledger | `complete: false`. It covers arkenOS sessions through 2026-11-06 and nothing from Claude Code, Letta or Cursor. [reader R4] |

---

## 8. What is his to decide

Listed, not asked. Findings are above; each comes to him one at a time.

1. What becomes of `ConeDynamics.lean`: in the build root, in the repository outside the root, or out.
2. Whether the dossier stays in the repository, and whether the link exemption stays as wide as the whole `research/handoffs/` folder.
3. What gets committed and pushed, and in what groups. `5b95917` is unpushed.
4. The gate word `verified` on `semantic-compiler-contract`.
5. Whether TC-031 stands as applied, given no recorded word of his authorized it.
6. Whether the approved text should carry the 2026-11-04 direction, lead with W-082, and keep line 275's opening sentence. All three are theory text.
7. Deacon's freeze and what replaces its memory file.
8. Where his words of 11-07 to 11-09 get recorded, since they sit only on the MacBook.
9. Which mechanical register repairs go ahead (locators, missing rows for W-038 and W-050).
10. The unaccounted branches.

---

## 9. What this map does not cover

- The 12,087 lines of Lean in the 26 modules were not reread; that section rests on the bundle's strand S1.
- Four of the seven system-cycle case folders were read only through `STORIES.md`.
- `research/proposals/reconciliation-2026-11-09.md` was read by a reader in headings, prose and spot checks, not row by row.
- The MacBook's own files (its decisions log, the practice evaluation, the sealed movements) are not on this machine.
- Cursor's records and the `.arkenos/` primary evidence were not read.
- The live tracker artifact was not opened.
