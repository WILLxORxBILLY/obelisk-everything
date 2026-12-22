# Build-repo pivot — record of 2026-12-09

**What this is.** A record of one working session between Will and a Claude session, from the moment Will called the pivot. It captures what was decided, what was only leaned toward, what was weighed, and what is still open. Nothing in here is built. No repo, group, runner or file outside `obelisk-v4` was created.

**How to read the labels.**
- **Decided** — Will said it, or said yes to it.
- **Leaning** — the assistant gave a position and Will did not object, or said "sounds good" to the whole answer. Not yet a decision.
- **Open** — raised and not settled.
- **Checked** — looked up or run during the session. **From memory** — not looked up.

---

## 1. The pivot, in Will's words

> "this repo is entropic. it's good that we have all the information here. this can't be the build repo though. we will now be doing a hard pivot. we will build the actual repo."

So `obelisk-v4` becomes the archive and notebook. A new, separate repo is where the system gets built.

---

## 2. Decided

| # | Decision | Will's words |
|---|---|---|
| D1 | `obelisk-v4` is not the build repo. A new repo will be. | "this can't be the build repo" |
| D2 | The build repo is hosted on **GitLab**. | "i feel like gitlab would be more suitable" |
| D3 | It goes in a **fresh GitLab group that Will creates himself**, not an existing one. | "no i will create a fresh group in gitlab" |
| D4 | Git is acceptable as the storage for the build. | "i'm fine with BUILDING it using git i suppose. i mean id rather not" |
| D5 | The builder and orchestration side is **model agnostic**. Any model plugged into the repo must load, hydrate and start work. | "i want to be able to like plug model any where into the gitlab repo and it will immediately load up, hydrate, and get to work" |
| D6 | Infrastructure spend is capped at **$20 a month**, and free is preferred. | "i'm willing to do 20 bucks a month max"; "as long as it is free" |
| D7 | Will's **own Mac is the pipeline runner** to start. | "let's just use my own machine as a runner" |
| D8 | It must be a **proper build in a proper environment**. | "i want this to be a real proper build" |
| D9 | **`obelisk-v6` is the foundation.** The build repo applies it and brings it to life. v6 must be reflected in the build repo dynamically. | "v6 serves as the foundational work while this repo serves to apply and (quite literally) bring the model and framework to life" |
| D10 | The three needs of the build repo were **sent to the v6 layout session**, and are presumed to be met. | "Yes, send it"; "let's presume that will be in place" |
| D11 | The build repo is called **`canonicle`**. | "it is called canonicle" |
| D12 | It lives locally at **`/Users/will/Developer/canonicle`**. Created 2026-12-09 with two commits. Not on GitLab yet. | "if not and you see no issues with developer/ then i'm good with it" |

---

## 3. Leaning

These are the assistant's positions. Will heard them and did not push back, but has not ruled on them one by one.

### 3.1 The shape of the system: four layers

| Layer | What it is | Leaning |
|---|---|---|
| Kernel | The small pure logic that decides. Given positions, it returns the four-value reply. | **Lean, compiled to a native binary.** The proved code is the running code. This is the ledger's option C+. |
| Shell | Spawns expressions, carries frames, keeps the interior store and the log. | **Rust, standard library only**, after a one-day trial of doing it all in Lean. |
| Body | The thing that turns a model into one expression: the loop, the tools, the compaction. | **Pi first, behind our own adapter. Our own body later.** |
| Model | Any provider. A dummy model with canned replies for the first slice. | — |

**Why Lean as the decider and not only as a spec.** The ledger's options A+ and B+ keep Lean as a specification and write the logic a second time in Python or Rust. That second copy is the main risk. The core's definitions already run. Will's earlier rule, "we shouldn't optimize the architecture around the demands and constraints and meaning of a Lean proof" (T44), is respected because Lean is one small function behind a pipe.

**Why Rust for the shell.** Not for speed. The system mostly waits on models, and the ledger records about 10 sessions per active day with a peak of 23. The reason is that a strict compiler reviews agent-written code that Will does not read. Rust also keeps Wasmtime open for the sandbox fork.

### 3.2 The body: adopt pi now, replace later

Starting with pi is reversible if four things stay out of pi's hands:
1. **Our wire, not pi's.** The shell speaks only our own frames. A small adapter translates to pi's RPC.
2. **Our log, not pi's.** The shell records every probe and every compaction write itself.
3. **A thin membrane.** The TypeScript extension inside pi only narrows and forwards. Deciding stays in the kernel.
4. **None of pi's extras.** No built-in file tools, skills or prompt templates inside an expression.

The built-in test of reversibility: a scripted dummy body and pi both run behind the same pipe from the start. If the shell cannot tell them apart, a third body is a drop-in.

### 3.3 The proper build environment

Will said "ok sounds good" to this list as a whole.
- Every pipeline job runs in a clean Linux container, never loose on the Mac.
- One pinned image in the repo defines the exact Lean, Rust and Node versions. The gate, every builder and any local work use the same image.
- The main branch is protected. Changes arrive as merge requests and merge only when the pipeline passes.
- One check command. The pipeline runs the same script a builder runs before pushing.
- Model keys live in GitLab as masked variables, never in the repo.
- The runner is registered to the new group only.

### 3.4 Money

- Start on the Mac for $0.
- Keep the $20 in reserve for a small rented Linux server used as the runner.
- Move when the Mac being asleep gets in the way, when the runtime needs to stay up for days, or when disk space runs short.
- The pinned image makes that move a re-registration, not a rebuild.
- Model spending is a separate cost and needs its own cap.

### 3.5 What "model agnostic" takes

- One entry file at the root, `AGENTS.md`. `CLAUDE.md` is one line pointing at it.
- The state of the work lives in the repo: what is done, what is next, what is off limits.
- One command sets up and checks everything.
- The pipeline is the judge. Every model's work passes or fails the same test.
- Procedures are plain markdown files in the repo.
- Nothing important lives only in one vendor's memory, hooks, connectors or session history.

### 3.6 How the build repo tracks v6

- **One direction only.** The build repo reads v6. v6 never references the build repo.
- **A real dependency.** The build repo names v6 as a Lean package at one exact commit and imports its definitions.
- **Checking statements are the link.** Each says that the kernel's reply is what v6's definitions give. If v6 changes something relied on, they stop compiling and the gate goes red. `context/03-research/verification/v6-link/` in this repo is the seed.
- **Bind by name, never by path or file hash.** v6's files are about to move. Names and statements are what v6's proved list locks (`WALL.md` today, `PROVED.md` under v6's new plan).
- **An automatic bump.** A scheduled pipeline tries v6's newest commit on a branch and runs the gate. Green opens a merge request saying what is new. Red opens one naming the statement that changed.
- **Every run is stamped** with the v6 commit its kernel was built against.
- **In v6's own terms, the build repo is a Reading that runs.** It adds turns, expressions and an order of levels, and it must say that it adds them.

### 3.7 Jujutsu

Offered as a front end over git, because it keeps both sides of a conflict in history. Will did not answer. Plain git is fine to start and Jujutsu can be added later.

---

## 4. What was weighed, and how each came out

### 4.1 Where to host

| Option | Outcome |
|---|---|
| Git on GitHub | First recommended, because this app's cloud sessions and pull-request tools need GitHub. Dropped when D5 arrived: those are single-vendor features. |
| Git on GitLab | **Chosen (D2).** Private groups, built-in pipelines, planning beside the code, self-hosting possible later. |
| Pijul, Fossil, Darcs, Sapling | Not chosen. Each loses agent worktrees, merge-request flow and easy pipelines. |
| GitLab mirrored to GitHub | Rejected. Two homes for one repo. |

Git here is scaffolding for the build. It is not the persistence store of the running system. That stays open fork 1.

### 4.2 Cloud or disk

- Will asked to build entirely in the cloud. This app's cloud sessions clone from GitHub only.
- D5 ruled them out as a foundation.
- GitLab's hosted pipelines are free for 400 minutes a month. That covers the gate easily and builder agents only thinly.
- GitLab's own "external agents" feature is on paid tiers only.
- Outcome: D7. The Mac is the runner. All state lives in GitLab, so the local clone is throwaway.

### 4.3 Adopt a harness or write our own

- An expression needs very little: a loop, one tool (the probe), a private log, and a compaction step that is entirely ours.
- Writing our own gives one language, the smallest thing to trust, and a turn that is literally the core's `Lens`: `act`, then `upd`.
- Its costs are secure network calls to a model, edge cases pi has already met, and no ready-made way to watch a session.
- Outcome: 3.2. Start on pi, keep it replaceable.

### 4.4 Is Rust plus Lean optimal

- Lean: yes, and more than planned (3.1).
- Rust: sound for the shell, for the compiler-as-reviewer reason.
- The pair is not optimal if it means writing the core twice.
- Counterfactuals looked at: TypeScript (official kit for driving sessions, floats by default), Python (least code, weakest checking), Elixir (its runtime matches the theory, no static types), Lean for everything (one language, thin libraries).

---

## 5. Facts gathered

### 5.1 Checked during the session

**This Mac.** Apple M4, 10 cores, 24 GB memory, 61 GB free of 460 GB. Docker and Colima installed. `gitlab-runner` not installed. `cargo` not installed. Node 22. Python 3.9.6. Lean through `elan`. `gh` installed. No `jj`, `pijul`, `glab` or `elixir` found.

**This app.** Five cloud environments exist. No SSH connections are saved. The GitLab connector is live and shows one account, one existing private group, and an older `obelisk-v3` project.

**Lean 4.36.0, `Init` only.** `IO.Process.spawn`, `IO.getStdin`, `IO.FS.Stream.getLine`, `IO.asTask` and `IO.FS.writeFile` all exist. A plain Lean program can spawn processes and talk over pipes.

**Pi** (from its docs and repo, read that day).
- TypeScript, MIT licensed, at `earendil-works/pi`.
- Four modes: interactive, print/JSON, RPC (line-delimited JSON over stdin and stdout), and an embeddable SDK.
- Sessions are tree-shaped log files. Full history stays after compaction.
- Extension hooks: `tool_call` can block or rewrite a tool call; `context` can rewrite what the model sees before each call; `session_before_compact` can cancel compaction or supply the summary.
- No permission system by default. Its shell tool can reach the whole machine.
- A third-party Rust port exists, MIT with an added rider naming OpenAI and Anthropic. The rider was not read.

**GitLab.** Free-tier groups get 400 compute minutes a month. "External agents" are Premium and Ultimate only. Any plan may attach its own runner.

**`AGENTS.md`.** An open convention read by Codex, Cursor, Gemini CLI, Copilot and pi, among others.

**`obelisk-v6`.**
- Public on GitHub. One Lake package, `obelisk_v6`, on Lean 4.36.0.
- It requires `physlib`, which pins Mathlib.
- Library `Obelisk`: 87 files, the locked invariants (`Primitives.lean`) and theorems about them. It imports only itself and Lean core, and `scripts/layers.py` checks that.
- Library `ObeliskV6`: 207 files in layers. Only the `Analysis` layer may use Mathlib.
- The proved list (`WALL.md`), generated from `Guardrails/`: 9315 theorems and 3087 locked definitions. The build fails if any statement or axiom list changes.
- 19 commits past the commit this repo pins. `Primitives.lean` and `Geometry.lean` are unchanged since that pin.
- It already has `AGENTS.md` and `CLAUDE.md`.

**The live v6 sessions.**
- *Layout redesign.* Earlier in the day it proposed moving about 300 files with no statement, proof or namespace changes. Will asked for a deeper pass with a dozen agents. That pass produced a full plan, described in section 9. Nothing in v6 had changed when this was written.
- *New theorems.* Landing on `main` the same day, most recently about the two mirrors of a pairing space.
- *A judge for outside provers.* A script in `~/Developer/lean-push/judge/` accepts an outside prover's file only if Lean's comparator and five extra checkers agree. It cannot sandbox on a Mac and says to judge on Linux.
- *History lookups.*

**Messages sent to the v6 layout session.**
1. *Three needs* (delivered). A core package with no Mathlib; stable names, with any later rename treated as a breaking change; one root file to import. It named the v6 pieces the build leans on first: `Primitives`, `Geometry`, `ThreeOrders`, `SwapFields`, `Readings/SetpointSignal`, `Readings/Obstructions`.
2. *A fourth need* (delivered, then withdrawn). It asked for a home in v6 for the number-free core as an executable layer. That was the assistant's misreading of Will.
3. *The correction* (delivered). It withdrew the fourth need. The number-free core stays on the build side as its core logic.

### 5.2 From memory, not looked up

- Jujutsu's features: conflicts kept in history, an operation log, git storage underneath.
- Rented server prices of roughly $5 to $15 a month, and GitLab Premium at $29 a user.
- GitLab may ask a free account to verify identity before hosted runners start.
- Depending on the `obelisk_v6` package pulls Mathlib along even when only the core library is imported.
- Official kits for driving Claude sessions exist for TypeScript and Python.

---

## 6. Open decisions

### 6.1 Block the first commit

| Decision | Assistant's position |
|---|---|
| The repo's name | **Decided: `canonicle` (D11), at `/Users/will/Developer/canonicle` (D12).** The older ledger and `~/Developer/README.md` describe a frozen `canonicle/` checkout at that path. That material now sits in `~/Documents/Archives/canonicle`, and the path was empty. Both older notes are out of date on this point. |
| What crosses over from `obelisk-v4` | Only the number-free core, as the kernel's starting source, with a note of its origin. |
| The shell's language | Rust, after a one-day all-Lean trial. |
| What the first slice is | Kernel, shell, two scripted bodies on a dummy model, one checking statement against v6, a green gate. |
| What the gate checks | The Lean build; no unfinished proofs; an allowed-axiom list; the core-only import rule; the checking statements; the dummy slice running end to end. |
| Who can merge | Green gate plus Will's click for anything touching the kernel or the entry file. Green v6 bumps could merge alone. |
| Plain git or Jujutsu | Plain git to start. |

### 6.2 Needed before a real model runs

| Decision | Assistant's position |
|---|---|
| The frames on the wire | Three kinds: probe out, position back, the compaction write. Defined as Lean types. |
| The interior store | One append-only log and a table of who sits where, behind a pluggable interface. |
| The wall | One Linux container per expression, file and shell tools stripped. |
| The first real body | Pi behind our adapter. |
| Model spending | A cap separate from the $20. |

### 6.3 Chosen, not derived

- The shape of the order: what the levels are.
- How a probe is drawn.
- What counts as rest.

---

## 7. Loose ends

- **A word clash.** The compaction write has been called a "commit". Git owns that word in a build repo. It needs another name.
- **Uncommitted research.** `context/03-research/verification/positional/` holds the formalization session's Lean file. It reports 89 theorems. It is not committed.
- **`.enola/`.** An untracked folder at the root of both `obelisk-v4` and `obelisk-v6`. No session claims it.
- **This repo's v6 pin is stale** by 19 commits and pins by file hash, which the v6 layout move will break.

---

## 8. Background: the picture the build serves

This was worked out earlier the same day, before the pivot. It is ideation, not a decision, and a separate session is formalizing it.

- An expression is one model session with a private store. There is no shared repo between expressions.
- The shared basis is v6's interior field. The only signal an expression gets across the boundary is positional: the four-value reply.
- Every turn is one boundary probe. There are no laws of motion, only a resting condition.
- Context compaction is the internal merge. Only a position survives it.
- A meeting is two positions compared. One below the other composes. The same place competes. Not comparable never meets.

---

## 9. Later the same day

Added after the sections above were written. Sections 1 to 8 keep their content and now use the vocabulary below.

### 9.1 Will's split between the two repos

> "i wonder if the theorems and formalizations should all just live on the v6 side and the equivalent on this side is essentially some computational source code that checks out against that v6 foundational theory"

> "the number free core is literally just in this instance the core logic."

- **v6** holds the theorems and formalizations. It is the foundation.
- **The build repo** holds the computational source. The number-free core is that source: the core logic.
- **The link.** The build repo's core logic is checked against v6's theory.
- **Open.** Where the checking statements themselves live. Will has not settled it, and neither side should be assumed.

This is a leaning Will raised, not yet a ruling. It agrees with section 6.1, where the number-free core crosses to the build repo.

### 9.2 The v6 plan and what it gives the build repo

The v6 layout session wrote a full plan: `/Users/will/.claude/projects/-Users-will-Developer-obelisk-v6/architecture-plan-2026-12-09.md`. Its section 7b is the downstream contract. Nothing in v6 had changed when this was written. Checked against that document:

- **A package with no Mathlib.** A new `core/` package named `obelisk`. Everything that needs Mathlib goes in a separate `mathlib/` package.
- **How to depend on it.** `[[require]] name = "obelisk"`, the v6 git URL, a pinned `rev`, `subDir = "core"`, then `import Obelisk`. Lean 4.36.0. No dependencies of its own.
- **The two readings the build leans on are inside it.** `core/Obelisk/Readings/Transcripts/SetpointSignal.lean` and `core/Obelisk/Readings/Hosts/Obstructions.lean`, names unchanged.
- **Frozen names.** A hand-written `core/names/FROZEN.txt` lists the names the build repo and this repo bind. A renamed name keeps an alias for one contract version, and every change is written to `core/names/changes/`.
- **A consumer test.** v6 carries a `test/downstream/` project that proves the above on every push.
- **Still owed.** The file-by-file check of its move map against live `main`. The session says it will run it before any stage that moves files.

One disagreement stands. That plan keeps an `ontology/` folder. The research in [`build-repo-research-2026-12-09.md`](build-repo-research-2026-12-09.md) found that strong projects keep none. Most of the plan's graph is generated from Lean; the hand-written part is the vocabulary, the sourced terms, and one record per planned target.

### 9.3 Vocabulary

Will set v6's vocabulary that evening. The table is section 0.2 of the v6 plan. The parts that touch these records:

| Say | Not |
|---|---|
| the invariants | primitives, floor |
| the boundary, as the boundary of a SymTFT sandwich | interface, wall, seam, "the cone" |
| the interior field, the exterior field | domains, regions |
| the point A | apex |
| the four-value reply | cell value (`Cell4` keeps its Lean name) |
| the swap | mirror, when the swap is meant |
| join | bridge |
| reading | lens (`Lens` keeps its Lean name) |
| the proved list | wall, `WALL.md` |
| the emergent boundary | substrate, emergent cone |

Three notes on how these records apply it.
- **"Wall" stays this repo's word for sandbox hardness.** The v6 table says so. Section 6.2 uses it that way.
- **"Kernel" stays.** The v6 table retires it only where v6 meant the part that setpoint totals lose. The v6 plan itself speaks of "the build repo's native kernel".
- **"Checking statements" is a placeholder.** These records used "bridge theorems" for the statements that tie the build repo's logic to v6. "Bridge" is retired, and "join" already means something else in v6. Will has not named them.

