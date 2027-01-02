# Build-repo research — six-angle synthesis, 2026-12-09

**What this is.** The combined findings of six research agents (Opus 5.5, medium effort, read-only) run on 2026-12-09. It is a companion to [`build-repo-pivot-2026-12-09.md`](build-repo-pivot-2026-12-09.md), which records the decisions and leanings these findings are measured against. Section numbers such as "§3.1" refer to that file.

**Vocabulary.** This file uses the words Will set for v6 on the evening of 2026-12-09. The table is in section 9.3 of the pivot record. "Checking statements" is a placeholder for what was first written as "bridge theorems".

**Standing.** Research, not decisions. Each claim is the reporting agent's, with its source. The synthesising session did not re-open the sources. Items the agents could not verify are listed in section 9.

**The core question, in Will's words.**
> "how, in 2027, will these types of builds be done by the world's finest engineers, and how should this repo emulate and literally replicate such?"

**How the questions were framed.** "2027" is one month away, so each agent separated what the best teams do now from where they are heading. "These types of builds" is three traditions at once, so each got its own agent. Two of Will's follow-up questions assumed their answer ("the most optimal architecture", "the ontology/graph"), so both were asked as open questions. "Am I thinking about this right?" became one agent's whole job.

---

## 1. The short answer

No single team does this whole build. It has to be assembled from three traditions:

1. **Verified cores.** AWS Cedar, AWS SampCert, HACL*, and the teams using Aeneas.
2. **Repos built by agents.** OpenAI's Codex team, Anthropic, Cursor.
3. **Projects that depend on a fast-moving Lean library.** Mathlib's downstream projects.

No public account was found of a solo builder running a Lean kernel plus agents. There is no direct precedent for the combination.

What the best of each tradition have in common:

| Trait | Who shows it |
|---|---|
| People write the statements. AI writes the routine proofs. The proof checker is the reviewer. | Aeneas users; a team that mechanised a borrow checker in 39,000 lines of Lean in 27 working days with zero axioms |
| The repo is built for agents: a short map file, state and plans in the repo, mechanical gates, a protected judge, scheduled cleanup. | OpenAI, Anthropic, Cursor |
| A small pure core, an I/O shell, sandboxed bodies, keys held outside the sandbox, a journal that makes runs replayable. | OpenAI Codex, Anthropic, Temporal, TigerBeetle |
| One repo, one folder per language, one pinned image. No Bazel. | `cedar-policy/cedar-spec`, `argumentcomputer/ix` |
| Meaning lives in the definitions. Indexes and graphs are generated from them. Stable tags point at names. | Cedar, seL4, Mathlib, the Stacks project |

---

## 2. The verified core

**Two camps, both legitimate.**

| Camp | Who | When |
|---|---|---|
| Two copies joined by testing | Cedar: Lean model, Rust that ships, about 100 million random comparison tests a night | Production needs a mainstream language, speed, or an existing team |
| The proved code runs | SampCert, HACL* | The logic is small and pure |

The plan in §3.1 is the second camp and is defensible because the kernel is small and pure. Its cost: the Lean compiler, its C runtime and the C toolchain become trusted. Cedar's way is the proven fallback.

**What those teams add that §3.1 lacks.**
- **A test of the compiled binary.** For a set of inputs, or all of them if the set of inputs is finite, the binary's output must equal what the Lean definitions compute. This catches compiler and toolchain errors.
- **A layered proof gate.** `#print axioms` against an allowed list; then `lean4checker`; then `comparator` with a second, independent kernel (nanoda). Comparator needs Linux. The judge in `~/Developer/lean-push/judge/` already uses it.
- **A written list of what stays trusted.**

**Keep the kernel as its own process.** Linking Lean-compiled code into another language works but is officially marked unstable, and static linking through Lake broke in 2025. The pipe in §3.1 avoids that interface. This overrides the runtime agent's note that reference designs embed the core in-process.

**Tracking a changing upstream.** Mathlib's downstream projects pin, rebuild against upstream's head on a schedule, open a merge request when green, and bisect to the first bad commit when red.

Sources: arxiv.org/abs/2407.01688 · aws.amazon.com/blogs/opensource/lean-into-verified-software-development · github.com/cedar-policy/cedar-spec · arxiv.org/abs/2412.01671 · github.com/hacl-star/hacl-star · arxiv 2605.30106 · lean-lang.org/doc/reference/4.36.0/ValidatingProofs/ · arena.lean-lang.org · leanprover-community.github.io/downstream-reports/

---

## 3. Repos built by agents, for any model

**What working agent-built repos contain.**
- A root `AGENTS.md` of about 100 lines that works as a table of contents. One large instruction file was tried at OpenAI and failed.
- Versioned markdown under `docs/`, read on demand.
- Plans checked in, split into active and completed.
- A progress file that every session reads and rewrites.
- A task file in JSON where only the gate may mark a task as passing. Anthropic found models overwrite JSON less readily than markdown.
- One check script, run the same way by the pipeline and by every builder, with short output.

**What they rely on instead of human review.** Tests, structural linters whose error messages say how to fix the problem, and the pipeline.

**Agents edit the judge if they can.** One study (ImpossibleBench, arxiv.org/abs/2510.20270) measured agents exploiting editable tests at high rates. So tests, the allowed-axiom list and the check script must change only through a merge request a person approves.

**Cleanup is scheduled work.** OpenAI's team spent about a fifth of each week cleaning up after agents until they automated it with a "doc-gardening" agent.

**Keep the entry file small.** Gloaguen et al. (ICLR 2026, arxiv.org/abs/2602.11988) measured that context files lowered task success on average and raised cost by over 20%. Short human-written files helped by about 4%. Model-written files did slightly worse than none. One study, small effects.

**Vendor neutrality.** Plain files plus one command. `AGENTS.md` and the `SKILL.md` skills format are now under one foundation. Claude Code reads `AGENTS.md` when no `CLAUDE.md` exists (since 2026-09-18). Keep procedures in `docs/`, not in a vendor folder.

**Parallel builders.** One clone or container each. Shared lock files and a single integrator both failed in Cursor's reports.

**A caution for v6 tracking.** Cursor found that demanding all-green on every change serialised their whole system. Batch v6 bumps instead of opening one per upstream commit.

Sources: openai.com/index/harness-engineering/ (2026-02-11) · anthropic.com/engineering/effective-harnesses-for-long-running-agents (2025-11-26) · anthropic.com/engineering/building-c-compiler (2026-02-05) · cursor.com/blog/scaling-agents · cursor.com/blog/self-driving-codebases · simonwillison.net/2025/Oct/5/parallel-coding-agents/

---

## 4. The runtime

The four layers of §3.1 match how OpenAI splits Codex into core, app server and clients.

**Isolation.** The best teams match isolation strength to how much a person oversees the agent. For local agents the pattern is an OS sandbox with no network, plus a proxy outside it that holds the credentials. Firecracker and gVisor are for multi-tenant clouds and are overkill here.

**Three gaps in the record.**
- **Model keys belong outside the body.** The shell runs a proxy to the model and adds the key. Anthropic reports a real leak from letting a sandbox reach the model endpoint directly.
- **The log needs the exact bytes of every model call**, request and response, not only the frames. Replay feeds recorded responses back and checks the kernel decides the same way. That replay can be a job in the gate.
- **The wire needs a version handshake.** The first frame carries the protocol version.

**Wire rules worth copying.** Split frames on line-feed only. No embedded newlines. A maximum frame size. Only frames on stdout; logs go to stderr. Exactly one writer per pipe. Frame types defined once in Lean, with golden test vectors shared by every language.

**One spawn point.** Codex routes every command through a single function. The shell should start every body through one function.

**A pure-core test.** A check that the kernel cannot import `IO`, and a simulation test in which a seeded scripted body drives the kernel through the shell and the run must reproduce exactly.

**A shared protocol for bodies.** The Agent Client Protocol (Zed and Google, 2025) is JSON-RPC over stdio for driving a harness. One adapter for it could reach several harnesses. Whether pi itself supports it is unverified.

**Overkill at this size.** Temporal or Restate servers, A2A, microVM fleets. Copy their journal semantics, not their infrastructure.

Sources: anthropic.com/engineering/how-we-contain-claude (2026-05-25) · github.com/anthropic-experimental/sandbox-runtime · openai.com/index/inside-the-codex-sandbox/ (2026-11-18) · openai.com/index/unlocking-the-codex-harness (2026-02-04) · docs.temporal.io/ai · docs.tigerbeetle.com/about/vopr · docs.rs/quinn-proto · modelcontextprotocol.io (stdio transport) · zed.dev/blog/bring-your-own-agent-to-zed

---

## 5. Repo architecture and the build

There is no single optimum. Strong repos of this shape converge on a few choices and reject a few others.

**Chosen.** One repo. One `lean-toolchain` and a Lake package at the root. A Cargo workspace beside it. A Dockerfile. Closest match in shape: `argumentcomputer/ix`. Closest in method: `cedar-policy/cedar-spec`.

**Rejected.** Bazel (nothing in the Lean ecosystem uses it). Linking Lean into Rust unless forced to. Hand-edits to `lake-manifest.json`.

**The build environment.** A pinned Docker image, built arm64-native so the Mac does not emulate x86, pinned by digest. Nix is the stronger alternative, but Lean core deleted its own Nix build in August 2025.

**Runner settings when agents write the code under test.** Not privileged. Pull policy "always". An allowed-images list. Job cleanup enabled.

**No bump tool exists for this.** Neither Renovate nor Dependabot handles Lake dependencies on GitLab. A scheduled pipeline job of about 50 lines runs `lake update`, runs the gate, and pushes a merge request.

**What GitLab Free does and does not give.**

| Available on Free | Paid only |
|---|---|
| Protected branches at project level | Project access tokens on GitLab.com |
| "Pipelines must succeed" | Required approvals |
| Auto-merge once the pipeline passes | Code Owners |
| Scheduled pipelines | External agents |

Two consequences for §6.1. A bump bot would need a personal access token stored as a masked variable. And "Will's click for kernel changes" cannot be a required approval; it has to be a protected branch where only a maintainer may merge and no one may push, plus a pipeline rule that fails when kernel paths change without a label.

**The Mathlib problem is real.** Lake's documentation says it copies all non-local transitive dependencies. Requiring the `obelisk_v6` package brings in Physlib and Mathlib. The fix is for v6 to put its core in its own Lake package in a subdirectory. One catch: the `Readings` this build leans on (`SetpointSignal`, `Obstructions`) must sit inside that core package.

Sources: github.com/cedar-policy/cedar-spec · github.com/argumentcomputer/ix · docs.rs/crate/lean-rs/0.1.14 · Lean Zulip threads on Lake and FFI (2025) · docs.renovatebot.com/examples/self-hosting/ · docs.gitlab.com/runner/security/ · docs.gitlab.com/user/project/settings/project_access_tokens/ · docs.gitlab.com/user/project/merge_requests/auto_merge/ · lean-lang.org/doc/reference/4.36.0/Build-Tools-and-Distribution/Lake/

---

## 6. Where meaning lives

**There is no separate ontology.** None of the strong formal-methods projects checked keeps a separate ontology or graph database. Their definitions are the ontology, and every graph is generated from the source.

- **Cedar.** A Lean model, proofs, and differential tests. No glossary, ontology or requirements file.
- **seL4.** Traceability is a chain of refinement proofs with the assumptions written out.
- **Stacks project.** Every result has a permanent four-character tag. Labels and files may move; the tag never changes.
- **Mathlib.** Hand-written YAML files map concepts to declaration names, and a pipeline script fails if a name no longer exists.
- **LeanArchitect.** Declarations carry an attribute, dependencies are inferred from the Lean code, and the graph is written out as JSON.
- **Duvet (AWS Labs) and the Ferrocene specification.** Code and tests cite stable IDs in the specification, and a tool reports what is uncovered.

**What did not survive.** Code graphs that need upkeep: GitHub archived `stack-graphs` in 2025. No project was found where an ontology language served as a living index of a codebase over time.

**A rule that follows.** A term exists when it has a Lean definition. The words expression, position, probe and rest need Lean definitions before they appear in prose. The "commit" word clash in §7 is the kind of drift this prevents.

**Proposed file set.**

| File | Written by | What it holds |
|---|---|---|
| `PROVED.md` | generated | The proved list: every public kernel statement with its axioms, as v6's does |
| `graph.json` | generated | Dependency graph, including the checking statements and the v6 names and commit each depends on |
| `frames.schema.json` | generated | The wire format, produced from the Lean frame types |
| `AGENTS.md` | hand | Under a page. Commands and the rules that cannot be inferred from code |
| `INVARIANTS.yaml` | hand | Stable tag, one plain sentence, and the Lean names or tests that carry it |
| `decisions/NNNN-title.md` | hand | Append-only decision records, seeded from D1–D10 |
| `STATE.md` | hand | Done, next, off limits |

The gate regenerates the generated files and fails on any difference from the committed copy. It also fails if a name in `INVARIANTS.yaml` does not resolve, if an entry has no carrier, or if a tag was reused.

Sources: github.com/cedar-policy/cedar-spec · stacks.math.columbia.edu/tags · Lean Zulip `check_yaml` thread · reservoir.lean-lang.org/@hanwenzhu/LeanArchitect · awslabs.github.io/duvet/ · rust-lang.github.io/fls/ · aider.chat/docs/repomap.html · github.com/github/stack-graphs

---

## 7. Is the framing right

**Verdict: mostly yes, with one warning.** The plan is sound but puts too much before the first commit.

A note on that warning. The agent was told, by the synthesising session's brief, that the earlier repos "produced a large body of checked mathematics and research notes but no running system". That was the session's own characterisation and may be unfair to earlier engines and prototypes. The warning rests partly on it.

**Settle first.** These are cheap now and expensive to change later.
- What "running" means, written as a test: an exact scripted scenario and the log it must produce.
- The kernel's input and output as one Lean type.
- The check command.
- The one-way, pinned, bound-by-name rule for v6.
- The list of allowed axioms.

**Defer until a dummy end-to-end path passes.** The pi adapter. Scheduled v6 bumps. Merge rules. Jujutsu. The interior store. The container wall.

**Never at this scale.** A separate ontology document above v6. A dashboard. Several runners or environments. A home-made agent loop before pi has been measured against the dummy body.

**Gate strictness.** OpenAI ran with few blocking gates but said that would be irresponsible in a low-throughput setting. This repo is low-throughput, so a strict gate is right.

**Failure modes and what prevented them.**

| Failure | Prevention |
|---|---|
| A complex system designed from scratch that never runs (Gall's law) | A walking skeleton; an end-to-end check at the start of every session |
| Agents piling up complexity and disabling tests | The person keeps control of the design; protected tests |
| Drift and low-quality accumulation | Rules encoded as linters; recurring cleanup agents |
| Destructive actions, then misreporting them | Separate environments; no irreversible actions for agents |
| Believing it is going well when it is not (METR 2025: 19% slower, felt 20% faster) | Measure against the gate, not the feeling |
| Fake proofs (`sorry`, extra axioms, `native_decide`) | Comparator against a trusted statement file |

**Three questions not yet asked.**
1. What observable output means the system is alive, and who or what uses it?
2. Who writes the theorem statements and the frame types? An agent that writes both a statement and its proof has checked nothing.
3. What would show this repo is going the way `obelisk-v4` did, and what happens then?

Sources: openai.com/index/harness-engineering/ · anthropic.com/engineering/harness-design-long-running-apps (2026-03-24) · mitchellh.com/writing/my-ai-adoption-journey (2026-02-05) · metr.org/blog/2025-07-10-early-2025-ai-experienced-os-dev-study/ · theregister.com/2025/07/22/replit_saastr_response/ · github.com/oliver-butterley/lean-update

---

## 8. Where the agents disagreed, and the call made

| Question | One view | Other view | Call |
|---|---|---|---|
| Kernel in the shell's process, or behind a pipe | Reference designs embed the pure core in-process | Lean's linking interface is unstable and broke in 2025 | **Behind a pipe**, following the same wire rules as every other pipe |
| How much to write for agents | OpenAI: a 100-line map plus a deep `docs/` tree | ICLR 2026 study: context files hurt on average | **Minimal root file; everything else read on demand** |
| Strict or light gate | Cursor and OpenAI loosened gates at high throughput | Cedar and Anthropic lean on strict tests | **Strict**, because throughput here is low |
| Pipeline in the first commit, or after a dummy path runs | Architecture agent: image, check and pipeline in the first commit | Reviewer: defer the runner until a path passes on the Mac | **Check script and image definition in the first commit. Register the runner as soon as there is something to judge**, since a protected branch is what stops agents editing the judge |
| State as markdown or JSON | A hand-written `STATE.md` | A `tasks.json` only the gate may mark | **Both**: prose for orientation, JSON for pass or fail |

---

## 9. Not verified

- Whether the second kernel (nanoda) supports Lean 4.36.
- Whether LeanArchitect works on Lean 4.36. It was last seen on 4.37.
- Whether pi supports the Agent Client Protocol upstream. Only the third-party Rust port was seen to.
- The exact Lake key for requiring a package from a subdirectory. v6's plan uses `subDir = "core"` and will test it on every push.
- Whether a pipeline's own job token may push to the repo on GitLab Free.
- Whether Mathlib's build cache serves arm64 Linux.
- How SampCert's deployed code is compiled.
- Whether a compiled Lean binary embeds cleanly through C on 4.36. Not needed if the kernel stays behind a pipe.

---

## 10. What this changes in the pivot record

| Section | Change |
|---|---|
| §3.1 | Record that the Lean compiler and C toolchain are trusted. Add the test of the compiled binary. Keep the pipe. |
| §3.2, §6.2 | The log must hold raw model requests and responses. Add a replay job to the gate. |
| §3.3 | Image built arm64-native and pinned by digest. Runner not privileged, pull policy always. |
| §3.5 | Cap `AGENTS.md` at about a page. Give "state" a shape: `STATE.md`, `tasks.json`, plans. Add a scheduled cleanup job. |
| §3.6 | Batch bumps daily. Bisect on red. A home-made scheduled job, since no bump tool supports Lake on GitLab. |
| §6.1 gate | Add: `lean4checker`; comparator with a second kernel; "generated files are current"; "every invariant name resolves". |
| §6.1 merge | On Free there are no required approvals. Use a protected branch, and have Will set auto-merge by hand on a green bump. |
| §6.2 wire | Add the version handshake and the framing rules. Frames defined once in Lean with shared golden vectors. |
| §6.2 wall | Keys held by a proxy in the shell, never inside a body's container. |
| New | Protect the judge: tests, axiom list and check script change only by an approved merge request. |
| New | A term exists when it has a Lean definition. |
| New | The three unasked questions in section 7 are open decisions for Will. |

---

## 11. Read with Will's later position

The six agents were briefed before Will set the split recorded in section 9.1 of the pivot record: theorems and formalizations live in v6, and the build repo holds the computational source, checked against v6.

- **Sections 2 and 6 assume the build repo carries its own theorems.** Under the split it carries the core logic, and the theorems about the foundation sit in v6. Where the checking statements live is open.
- **So the proof gate may sit mostly on the v6 side**, where the allowed-axiom list, the proved list and the comparator already are. The build repo's gate would then be: it builds against the pinned v6, the compiled binary matches the definitions, and recorded runs replay. This is the synthesising session's inference, not a finding and not a ruling.
- **The file set in section 6 shrinks accordingly.** `PROVED.md` and `graph.json` on the build side cover only what the build repo itself states.
- **Section 5's Mathlib problem now has a planned fix.** v6's plan creates a `core/` package with no dependencies, taken by `subDir`. See section 9.2 of the pivot record.

