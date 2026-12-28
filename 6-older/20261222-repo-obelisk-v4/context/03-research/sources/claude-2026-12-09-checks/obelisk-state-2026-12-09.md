# Obelisk: state of the project, 2026-12-09

Source: all 95 Antigravity conversations in `~/.gemini/antigravity` (read only), their `brain/` artifacts, and the git state of `~/Developer/obelisk*`. Main source for v4: conversation `03db73f9` ("Gemini Sessions V4 Planning", Dec 8, ended 05:16 UTC Dec 9) and its first half `8fc7aef0`.

The Gemini chat "Non-Git Architecture Design" is not on this disk. The Gemini Mac app keeps chats in the cloud. Its four forks below come from Billy's screenshot. They match the open items that `03db73f9` left at its cut point.

## 1. Where v4 stands now

1. On Dec 8 Billy rejected the v4 gameplan and its "resolved spec" (`RIP UP THE WHOLE GAMEPLAN`). Work restarted from first principles.
2. The core invariants were derived and checkpointed in Lean. This is the locked floor.
3. Billy split the project in two:
   - `obelisk-v4` becomes the context repo: research, meaning, decisions. No code.
   - A new repo holds code only. Its name and place are not chosen.
4. Billy said: treat everything after the "pre-/plan screenshot" as open. The screenshot ends at the five software principles (section 3).
5. The context plan ran: commit `9001b9e` (Dec 3–6 README/TAGS edits) then `2c07a4e` (Dec 8, 23:24 local): `context/` with 12 files in 4 tiers. Tree clean. See `v4-triage-ledger.md` for corrections.

## 2. Locked: the core invariants

File: `brain/03db73f9…/scratch/core_checkpoint/CoreInvariants.lean` (1,143 lines, SHA-256 `10a649d7…`). A copy is in `8fc7aef0`. It is in Antigravity scratch only. It is in no git repo.

I compiled it today: 0 errors, 35 theorems, no `sorry`, no `Classical.choice`. Axioms used: at most `propext`, `Quot.sound`. Note: the local default Lean is 4.34.0. The checkpoint says 4.36.0.

Three pillars:

- **Combinatorial.** A screen is a pair (forward writes A, backward replies R). An expression is a stateful lens with opaque state S and two functions: `act(S, A_in) -> A_out` and `upd(S, A_in, R_out) -> (R_in, S')`. Serial and parallel composition obey category and interchange laws. Composite state is a product: "two stay two". Exterior lenses that agree on the screen give identical interior traces (Markov-blanket factorization).
- **Logical (resource).** Each sector q has Mismatch M, Flux J, Constraint C, Slack S, all ≥ 0. First law: total changes only by external input and declared transfer. Second law: S never drops. Results: no motion at zero drive; constraint growth needs external input; one sector cannot buy constraint in another without a declared transducer. Traces classify as contractive, coherent (conserved, no fixed point) or divergent. Out-of-setpoint probes unmask plastic masking (Shreesha–Levin).
- **Geometric.** Two setpoints (x, y): exterior 0 < x ≤ y, boundary Γ0 at x = y, interior y < x. The apex A is in neither field. The exterior has no non-trivial cycle. Any closed multi-scale feedback loop must cross Γ0. Discrete 2-cell cohomology: signed holonomy is additive; non-zero holonomy forbids a potential; shared (H0) bias is invisible to comparison, so an outside (Γ0) probe is necessary.

## 3. Locked: the five software principles (up to the screenshot)

1. An expression is an isolated process with private state and the two-function lens ABI. No shared imports or shared memory between expressions.
2. The core is a compiler over a 2-complex, not a round loop. Screens are content-addressed schemas. A work is a declarative wiring manifest; its hash depends only on topology. Trace and plaquette failures persist as obstruction records. Both sides stay.
3. `system/` (the Γ0 interior) sits behind a hard read boundary. Expressions cannot read its probes. Probes are burn-on-use and out-of-setpoint.
4. Scheduling follows mismatch: M > 0 gives flux; M = 0 gives zero compute (quiescence, never deletion). A promotion to shared state requires a discrete step of Constraint.
5. Two-scope persistence: a permanent clock-free lineage ID, separate from a timeless state hash. Plastic work inside a blanket can branch and roll back. The substrate sits behind a pluggable adapter, so a real evolutionary arc can test Pijul against Git/jj.

## 4. Open forks

Billy marks 1 and 2 as fundamental.

| # | Fork | What the evidence says now |
|---|---|---|
| 1 | Inner-blanket substrate: Pijul or a bespoke store | Not decided. Billy: no one can know without running the full evolutionary arc. Measured on this Mac: shared-worktree `git commit` failed 7 of 8 concurrent writers (`index.lock`). Index-free Git plumbing (`refs/cells/<uuid4>`) and Pijul channel forks passed 8 of 8. Pijul state hashes are order-independent; Git commit hashes are not. Pijul costs: source build, headless ssh-agent failure on `record`, change hashes depend on time. No VCS checks semantic domain preservation; that must be our code either way. |
| 2 | How hard the OS wall is between expressions and `system/` | Not decided. Principle 3 requires that expressions cannot read `system/`. Measured: macOS `sandbox-exec` blocked reads of `interior/` and network, with no installs. Linux needs `bwrap`; Wasmtime/WIT is the later path for untrusted cloud work. Open: is the wall an OS sandbox, a process plus permissions, or a convention for now. |
| 3 | Host language and wire/manifest format | Not decided. Options put forward: (A) Lean spec + typed Python 3.12, std-lib only; (B) Lean spec + Rust std-only; (C) native Lean binary as the engine. Guardrails measured: `import Lean.*` makes a 99 MB, 1.18 s binary; core-only Lean makes 2.3 MB, 5 ms. Use the Lean spec as a test oracle against the host (differential testing). Exact rationals at the screen boundary, no floats in core. Separate law hash (code + contract) from state hash. Wire: stdin/stdout JSON frames, WIT-shaped. |
| 4 | First vertical slice | Not decided. Two candidates from the screenshot turn: (a) minimal kernel from `CoreInvariants.lean` (screens, lens ABI, plaquette and trace compiler, sealed interior, mismatch queue, substrate adapter), then a first multi-step arc seeded from FormalGen's mechanisms; (b) map the 12 tags to Constraint sectors first. Billy ruled that tags are ideas, not invariants, so (b) is out of the code repo for now. |

In the Gemini chat, Billy asked for forks 1 and 2 to be researched through a seven-thinker lens (Levin, Fields, Friston, Deacon, Hoffman, Bach, Wolfram). Gemini drafted a Deep Research plan, "Obelisk V4 Substrate and Blankets". The screenshot shows it not started yet ("Start research" not pressed).

Other open items: new repo name and location (proposed: `~/Developer/obelisk-core` or `setpoint`; do not use a version number); whether `CoreInvariants.lean` goes into `obelisk-v4/context/` as an appendix; the 12 tags, placement rules, meetings, product framing.

## 5. Killed (do not revive)

- The Dec 8 "v4 master gameplan" and its decrees (Pijul killed by `pijul_simplicial_audit.py`; Day-1 SQLite store).
- Numbers retired by audit: AUC 0.738, OOD MAE 0.953→0, R0 = 0, 38×–96× sweep, +20.9%/+27.2% Bellman (a continuous Wald SPRT beats it 1.13×–1.64×), Timoshenko +62%, 1.3–2× vs BoTorch.
- Raw `|ln(PA/PB)|` meeting score (crashes at zero, drops sign).
- "Hide the test from the LLM" as a security goal (models detect evals). Keep the read firewall; drop the secrecy.
- The "resolved spec" (`obelisk_v4_resolved_spec.md`: Git + jj + tags.tsv + One-Rule hooks + 3-stage build plan). This is the plan Billy ripped up, after he asked how anyone can pick Pijul or Git without running the arc. Its audits stay useful as research; its decisions do not stand.

Numbers that survived: Krylov blowup κ ~ 9.14^n; 1-bit Fisher loss 1 − 2/π = 36.3%; K100 = 4,950; zero H1 power against common-mode omissions.

## 6. Status by repo

| Repo | Role | Last commit | State |
|---|---|---|---|
| `obelisk` (v1) | Cold archive | 2026-11-15 | Many untracked dumps. Read only. |
| `obelisk-v2` | Cold archive | 2026-11-21 | Uncommitted edits. |
| `obelisk-v3` | Earlier rebuild (canon / theory / lean / engine / lab) | 2026-11-25 | Uncommitted edits in `engine/coherent_bridge`. Holds the Nov 25–27 v4 provenance in `inbox/` and `research_notes/expression-architecture/`. |
| `obelisk-v4` | Expression architecture; becoming the context repo | 2026-11-26 (`156e33f`) | 10 commits. Uncommitted Dec 3–6 edits to README/TAGS. `context/` plan not executed. No code. |
| `obelisk-v5` | Cone geometry, four primitives, Lean; `arena/` | 2026-12-04 | Uncommitted Lean edits. |
| `obelisk-v6` | Lean theorem vault (Wall, ~8.5k theorems) + engine tracks T and H | 2026-12-08 (`e788845`) | Most active. Primitives hash-locked. Separate lane from v4. |
| `obelisk-target` | Scratch for v6 (observability, PBH proofs) | not a git repo | — |
| new code repo | Operational codebase | — | Does not exist. |

## 7. Next concrete build step

1. Approve and run the `obelisk-v4/context/` commit. It saves the Lean checkpoint and the decisions out of Antigravity scratch, where they can be lost. Two commits: the pending README/TAGS diff as-is, then `context/`. Include `CoreInvariants.lean` as an appendix until the code repo exists. Cost: about one hour, $0.
2. Then decide forks 1 and 2 by building, not arguing: create the code repo with only the lens ABI, the screen check, the resource ledger, and a `Substrate` interface with two backends (index-free Git plumbing and Pijul channels). Run one small multi-step arc (FormalGen mechanisms) on both backends, with expressions in a `sandbox-exec` wall. The arc result answers fork 1. The sandbox cost answers fork 2.

## 8. Other v4 context on this Mac (outside Antigravity)

Searched: `~/.claude/projects`, `~/.codex`, Cursor, `~/.letta`, `~/.grok`, Downloads, Desktop, Documents, and the git history of `obelisk-v4`. Read only.

**Git.** `obelisk-v4` has one branch (`main`), no stash, no remote, 11 commits. The reflog shows nothing lost.

**Largest body: `obelisk-v3/research_notes/expression-architecture/`.** It is not in the Antigravity work, and `context/` does not draw on it yet.
- `end-to-end/END-TO-END.md` (Dec 1, addendum Dec 4): one integrated account of how v4 works, built from 25 ledgers of Billy's words (`ledger/`: unit, tags, meetings, one-rule, judging, grounding, system-works, purpose, tooling…) and six designs (`designs/D1–D6`: formal, lifecycle, repository, dynamics, grounding, skeptic). It marks itself as not settled.
- `game-simulations/`: ~22 research notes on how meetings and selection could run (evolutionary game theory, pairwise Markov, tag graph, repository substrate, scoring predictions, unknown target, Hoffman/Fields).
- `tags-cross-relation/`: how the 12 tags relate (physics, maths, biology, philosophy lanes; `INDEPENDENCE-66.md`).
- `system-works-fork/SYNTHESIS.md`: the open `system/` vs `works/` fork.
- Per-folder notes: `germs.md`, `conceptual.md`, `formal.md`, `foundational.md`, `system.md`, `works.md`, `probes.md`, `referee.md`.

**Billy's own words, archived.** `obelisk-v3/inbox/will-said/*.jsonl`: 3,853 messages, Nov 4 to Dec 5, with a search tool (`tools/will_said.py`). `obelisk-v3/inbox/v4-vision-corpus/` holds `all-will-words.jsonl` and the v4 turns. `inbox/handoff-20261125/` and `handoff-20261126/` are the Nov 25–26 v4 origin turns.

**Codex, Dec 3–4 (`~/.codex/sessions/2026/12/03/rollout-…15-30-03…`).** Source of the product framing: "democratize the formalization of research and idea evolution", Robinhood-style, gamified. Billy rejected "one person, one expression": many sessions make many expressions, and the expressions must survive each other. That session dispatched a second Codex session to build an outreach shortlist, starting with Michael Levin.

**Claude Code, Dec 6 (`~/.claude/projects/-Users-will-Developer-obelisk-v4/80213138…`).** The only Claude session run in v4. Its content (plasticity, ingress/egress, blind sessions, Hartl/Levin paper) is already in the v4 README.

**Downloads, Dec 8.** `pijul_hott_patch_theory_and_formalgen_session_transcript.md`: a Gemini chat on Pijul's theory (Meunier, Mimram–Di Giusto, aTAM), HoTT patch theory and FormalGen. `formalgen-main.zip`: the FormalGen source used as the proof of concept. Both fed the Antigravity v4 work.

**Not found.** No v4 material in Cursor, `.letta`, `.grok`, Desktop or Documents. The Gemini app chats ("Non-Git Architecture Design", "Pijul Patch Theory") are in the cloud only.
