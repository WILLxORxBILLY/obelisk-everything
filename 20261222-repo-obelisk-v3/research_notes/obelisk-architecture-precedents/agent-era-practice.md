# Agent-era practice: making a research repo legible and durable for many AI agents (2024 to Nov 2026)

Reading conventions for these notes:

- **[M]** = measured finding (paper or benchmark with numbers). **[V]** = vendor guidance or vendor self-report. **[O]** = opinion or commentary.
- Every cited line was retrieved in this session (25 Nov 2026). Anything I could not retrieve is in a Gaps list, not in Cited Findings.
- Tooling note: the primary search service ran out of credits partway through, so several sub-topics (listed in Gaps) got search-snippet depth only, or none.

## 1. Agent instruction and context files (AGENTS.md, CLAUDE.md, rules, nesting, size, and whether they help)

### Takeaway
The only controlled study found shows repository context files do not raise task success on average and cost over 20% more inference; what does work is short, non-obvious, repo-specific instructions, which agents follow well. Repository overviews, the most commonly recommended content, were the part found not to help.

### Cited Findings

Convention and mechanics
- [V] AGENTS.md is a plain Markdown "README for agents" with no required fields; the site claims use by over 60k open-source projects and stewardship by the Agentic AI Foundation under the Linux Foundation. — [agents.md](https://agents.md/)
- [V] Nesting rule: one AGENTS.md per subproject is allowed, the file closest to the edited file wins, and explicit user chat instructions override all files. The site says the OpenAI main repo had 88 AGENTS.md files. It gives no size limit. — [agents.md](https://agents.md/)
- [V] Claude Code loads CLAUDE.md files from the working directory and every directory above it at launch; files in subdirectories load only once the agent reads or edits a file in that subdirectory. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)
- [V] Size budget: target under 200 lines per CLAUDE.md; the docs state longer files "consume more context and reduce adherence". `@path` imports (max depth four hops) organise a file but do not reduce its context cost because imports load with it. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)
- [V] Path-scoped rules: `.claude/rules/*.md` with a `paths:` glob in YAML frontmatter load only when matching files are touched; rules without `paths` load every session. Skills are recommended for task-specific instructions that need not always be in context. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)
- [V] Conflicts: if two instructions contradict, the model "may pick one arbitrarily"; user rules and project rules do not override one another. An audit command (`/doctor prompt-audit`) looks for outdated instructions, references to files that no longer exist, and files that contradict each other. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)
- [V] These files are context, not enforcement; to block an action regardless of the model's choice a hook is required. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)
- [V] AGENTS.md interop in Claude Code: AGENTS.md is read only when no CLAUDE.md exists at or above the working directory; otherwise CLAUDE.md wins unless it imports AGENTS.md. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)
- [V] Auto memory: the agent writes its own notes; only the first 200 lines or 25KB of the index file `MEMORY.md` load per session. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)

Empirical studies
- [M] Gloaguen et al. (ETH Zurich / LogicStar), "Evaluating AGENTS.md" (arXiv 2602.11988, v1 Feb 2026, v3 Sep 2026): across several agents and LLMs, context files do "not generally improve task success rates" while raising inference cost by over 20% on average; holds for both LLM-generated and developer-committed files. — [arXiv abstract v3](https://arxiv.org/abs/2602.11988)
- [M] Same paper: instructions in context files "are well followed"; repository overviews "are not helpful". Following the files leads to more exploration, testing and reasoning, which is where the extra cost comes from. — [arXiv abstract v3](https://arxiv.org/abs/2602.11988); [arXiv PDF](https://arxiv.org/pdf/2602.11988)
- [M] Same paper: developer-committed files outperform LLM-generated ones by about 7% on average; authors advise omitting LLM-generated context files and limiting human-written ones to instructions not already in the README (specific conventions, non-functional requirements). — [arXiv PDF](https://arxiv.org/pdf/2602.11988)
- [M] Same paper, benchmark: a new set of 138 instances across 12 recent, niche Python repositories that all have developer-committed context files, complementing SWE-bench (used for the LLM-generated-file condition). — [arXiv PDF](https://arxiv.org/pdf/2602.11988)
- [M] Version conflict to note: the OpenReview version says context files "tend to *reduce* task success rates"; the latest arXiv abstract softens this to "does not generally improve". — [OpenReview](https://openreview.net/forum?id=0DyJeJ3iia); contradicted in strength by [arXiv v3](https://arxiv.org/abs/2602.11988)
- [O] Secondary summary of the same paper: when all documentation files were removed from the repositories, LLM-generated context files became useful, read as "redundant information becomes noise". I did not verify this ablation in the primary text. — [HackerNoon summary](https://hackernoon.com/evaluating-agentsmd-are-repository-level-context-files-helpful-for-coding-agents)
- [O] Practitioner counter-claim: in large repositories a specific AGENTS.md stops the agent spending much of its window finding commands and layout. Anecdote, not measured. — [Hacker News thread](https://news.ycombinator.com/item?id=47034087)
- [M] Chatlatanagulchai et al., "Agent READMEs" (arXiv 2511.12884): 2,303 context files from 1,925 repositories; files are "complex, difficult to read" and evolve like configuration code through frequent small additions; 16 instruction types. Content share: test procedures 75.9%, implementation details 70.8%, architecture 68.1%, security 14.8%, performance 14.5%. — [arXiv](https://arxiv.org/abs/2511.12884)
- [M] Mohsenimofidi et al., "Context Engineering for AI Agents in Open-Source Software" (arXiv 2510.21413): 466 open-source projects; "no established content structure yet"; five instruction styles (descriptive, prescriptive, prohibitive, explanatory, conditional). — [arXiv](https://arxiv.org/abs/2510.21413)
- [M] OctoBench (ACL 2026) treats CLAUDE.md and AGENTS.md as persistent repository constraints and scores whether agents obey binary-checkable rules from them (naming, imports, commit conventions). I have the benchmark design only, not its results or a URL. See Gaps.

### Inferences
- The measured result and the vendor size guidance point the same way: an always-loaded file earns its place only for what the agent cannot cheaply discover (non-standard commands, hard rules, where the authoritative record lives). A prose tour of the repo is the content most likely to cost tokens without helping.
- Because agents follow these files faithfully, a stale or wrong line is worse than a missing one: it will be obeyed. That raises the value of a mechanical staleness check (the vendor audit command, or a repo checker that verifies every path and command named in the file).
- The 7% gap between human-written and generated files suggests curation matters more than coverage.
- The studies measure single-task bug-fix and feature success on software repos. None measures the thing a research repo needs most: whether the next agent knows a result is already settled. That transfer is an extrapolation.

### Gaps
- No study found that measures context files on multi-session or research-style tasks, or on "avoid redoing settled work".
- OctoBench results and URL not retrieved (title and design only, via a paper index with no link).
- Cursor rules (`.cursor/rules`, `.mdc` frontmatter), GitHub Copilot instruction files, and the GitHub blog analysis of 2,500 AGENTS.md files were not retrieved this session.
- A paper titled "Codified Context: Infrastructure for AI Agents in a Complex Codebase" (arXiv 2602.20478) surfaced by title only; unread. — [alphaXiv listing](https://alphaxiv.org/abs/2602.20478)
- The documentation-removal ablation in 2602.11988 is cited from a secondary summary only.

## 2. Context engineering: just-in-time retrieval, compaction, notes, skills, repo maps, code graphs

### Takeaway
Published guidance converges on a small always-loaded layer of pointers plus on-demand loading, with state written to files outside the context window. The measured backing is that model reliability falls as input grows, and that lightweight in-band structure that plain text search can find competes well with external graph indexes.

### Cited Findings
- [V] Anthropic, "Effective context engineering for AI agents": "just in time" agents keep lightweight identifiers (file paths, stored queries, links) and load data at runtime with tools, instead of pre-loading everything. — [Anthropic](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents)
- [V] Same post names three techniques for long-horizon work: compaction, structured note-taking, and multi-agent architectures. Structured note-taking means the agent regularly writes notes persisted outside the window (a to-do list, a NOTES.md) and reads them back after a context reset. — [Anthropic](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents)
- [V] Anthropic cookbook frames three API-level tools the same way: memory (persistent external notes across sessions), compaction, and tool-result clearing. — [Claude cookbook](https://platform.claude.com/cookbook/tool-use-context-engineering-context-engineering-tools)
- [V] Agent Skills progressive disclosure, with stated costs: Level 1 metadata (name + description) always loaded, about 100 tokens per skill; Level 2 SKILL.md body loaded only when triggered, under 5k tokens; Level 3 bundled files cost nothing until read, and scripts run with only their output entering context. — [Agent Skills overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
- [V] Same doc: the description field (max 1,024 characters) is what the model matches against, so it must say both what the skill does and when to use it. — [Agent Skills overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
- [V] Aider repo map: a generated list of files with their key symbols and signatures, ranked by a graph algorithm over file dependencies, sent with each request under a token budget that defaults to 1k tokens (`--map-tokens`). — [Aider docs](https://aider.chat/docs/repomap.html)
- [M] Chroma "Context Rot" report (July 2025): 18 models tested; performance grows less reliable as input length grows even on simple tasks, and distractors topically close to the target hurt more. Vendor-authored research with a public replication toolkit. — [Chroma research](https://research.trychroma.com/context-rot); [toolkit](https://github.com/chroma-core/context-rot)
- [M] Lin et al., "How Much Static Structure Do Code Agents Need?" (ISSTA 2026, arXiv 2606.26979): encoding call, inheritance and data-flow facts as comment tags inside source files, found by ordinary grep, mainly makes agents more consistent and reproducible across runs ("deterministic anchoring"); authors position in-band tags as complementary to external graph indexes that need custom query operators. Effect sizes not retrieved. — [arXiv](https://arxiv.org/abs/2606.26979)
- [M] Cheng et al., "Escaping Whack-a-Mole" (ICML 2026): treats documentation as an executable specification for agents; finds that refining one entity's documentation can invalidate its callers (output coupling), and searches documentation in reverse dependency order with test feedback. Numbers not retrieved. — [PMLR](https://proceedings.mlr.press/v306/cheng26c.html)
- [M] MemoryAgentBench (see section 3) found long-context models beat RAG and commercial memory agents on test-time learning and long-range understanding, attributed to retrieval returning only partial information. — [arXiv 2507.05257](https://arxiv.org/html/2507.05257)

### Inferences
- The recommended shape for a long-lived repo is three tiers: a tiny always-loaded layer (rules plus pointers), a generated index that is cheap to scan, and full records fetched on demand. Skills and path-scoped rules are two vendor implementations of the same idea.
- "Retrieve on demand" has a known failure: the agent does not know what it does not know. Retrieval returns partial information, and an agent that never thinks to look for a settled result will not find it. So the always-loaded layer should carry the triggers ("before claiming X, check file Y"), not the content.
- The anchoring study suggests putting status and typed links inside the files themselves, in a form plain grep finds, is a robust choice for current agents; a separate graph database is optional.
- Generated maps (Aider) are a precedent for a machine-built index under a fixed token budget, rebuilt from source of truth, never hand-edited.

### Gaps
- llms.txt: not retrieved this session (only observed that Claude Code docs expose an `llms.txt` index at the top of each page — [Claude Code memory docs](https://code.claude.com/docs/en/memory)). No adoption or effectiveness evidence gathered.
- Code knowledge-graph systems (RepoGraph, LocAgent, RANGER, CodePlan) appear only as related-work mentions in the anchoring paper; I did not retrieve their own results.
- No measured comparison found of compaction versus note-taking versus sub-agents on multi-session work.
- OpenAI, Cursor and Sourcegraph guidance on context engineering not retrieved.

## 3. Agent memory and shared state: ledgers, temporal graphs, stale and conflicting memory

### Takeaway
Handling updated or contradicted facts is the weakest measured capability of every memory approach tested. The clearest published mechanism for "supersede, do not overwrite" is the bi-temporal edge: keep the old fact, stamp when it stopped being true, and record separately when the system learned that.

### Cited Findings
- [M] MemoryAgentBench (Hu, Wang, McAuley; arXiv 2507.05257) tests four competencies: accurate retrieval, test-time learning, long-range understanding, selective forgetting. Abstract conclusion: current methods "fall short of mastering all four competencies". — [arXiv abstract](https://arxiv.org/abs/2507.05257)
- [M] Same benchmark, selective forgetting (facts that are later contradicted): best single-hop score 78.0 and best multi-hop 28.0, both from a long-context model (GPT-5-mini); GPT-4o 60.0 / 5.0; HippoRAG-v2 54.0 / 5.0; BM25 RAG 48.0 / 3.0; MemGPT 28.0 / 3.0. Authors: "all methods fail on the multi-hop situation". — [arXiv HTML](https://arxiv.org/html/2507.05257)
- [M] Same benchmark, length effect: o4-mini scored 100 / 80 on a 6K-token version of the forgetting task and 61 / 14 at 32K tokens, so the task is solvable in short context and breaks with length. — [arXiv HTML](https://arxiv.org/html/2507.05257)
- [M/V] Zep / Graphiti (arXiv 2501.13956, vendor-authored): a temporal knowledge graph for agent memory. Each fact edge carries four timestamps: `t_valid` and `t_invalid` for when the fact held in the world, and created/expired for when the system recorded or invalidated it (bi-temporal). — [arXiv HTML](https://arxiv.org/html/2501.13956v1)
- [M/V] Zep supersession rule: on a temporally overlapping contradiction, the old edge is invalidated by setting its `t_invalid` to the new edge's `t_valid`; the old edge is kept, not deleted. — [arXiv PDF](https://arxiv.org/pdf/2501.13956)
- [V] Zep self-reported result: 94.8% versus 93.4% for MemGPT on the Deep Memory Retrieval benchmark. — [arXiv abstract](https://arxiv.org/abs/2501.13956)
- [V] Claude Code auto memory is an index file plus topic files, with only the first 200 lines / 25KB of the index loaded each session. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)
- [V] Anthropic research system: the lead agent saves its plan to external memory because context past 200,000 tokens is truncated; agents summarise finished phases and store essentials externally before spawning fresh sub-agents. — [Anthropic engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- [M] Google AI co-scientist keeps a shared "context memory" that a Supervisor agent periodically writes statistics to (hypotheses generated, awaiting review, tournament progress) and uses to schedule other agents. — [arXiv 2502.18864v1](https://arxiv.org/html/2502.18864v1)
- [M] Kosmos uses a "structured world model" as the shared state between a data-analysis agent and a literature agent, credited with keeping about 200 agent rollouts coherent over a 12-hour run. — [arXiv 2511.02824](https://arxiv.org/abs/2511.02824)

### Inferences
- An append-only record with explicit "superseded by" links is the file-based equivalent of the bi-temporal edge: nothing is rewritten, each entry has a validity status, and the two clocks (when it was true, when it was recorded) stay separate. A verbatim rulings log plus a status field already has this shape.
- The multi-hop failure is the practical warning: an agent can retrieve "A was replaced by B" and still reason from A when A is reached through another fact. Resolving supersession at write time into a current-state view (a generated index that shows only live entries, each linking to its history) is safer than asking each reader to reconcile at read time.
- The length effect says the reconciled view should be short. A long log read in full is exactly the 32K condition where accuracy collapsed.
- Shared blackboard state appears in both leading research systems (context memory, world model), in each case written by a designated component, not freely by every agent.

### Gaps
- MemGPT/Letta, Mem0, A-MEM, generative-agents memory, and classical blackboard architectures: primary sources not retrieved this session. Only MemGPT's benchmark score above is sourced.
- No controlled comparison found of append-only logs versus editable memory for agents.
- No retrieved study of memory poisoning or of how often agent-written memory goes stale in real repositories.
- LongMemEval details (knowledge-update category) not retrieved.

## 4. Multi-agent coordination on a shared codebase

### Takeaway
Measured multi-agent failures are dominated by specification and coordination problems, with weak or missing verification as a distinct third class. What vendors report working in 2026 is single-threaded writing with extra agents used for reading, reviewing and advising; parallel writers work when tasks are claimed through a simple git-visible lock and a strong test oracle exists.

### Cited Findings
- [M] Cemri et al., "Why Do Multi-Agent LLM Systems Fail?" (NeurIPS 2025, arXiv 2503.13657): MAST taxonomy of 14 failure modes in 3 categories from 7 frameworks; inter-annotator agreement kappa 0.88; failure rates of 41% to 86.7% across 7 open-source systems. — [arXiv PDF](https://arxiv.org/pdf/2503.13657); [NeurIPS page](https://neurips.cc/virtual/2025/poster/121528)
- [M] MAST category shares (arXiv version retrieved): system design / specification 44.2%, inter-agent misalignment 32.3%, task verification 23.5%. Largest single modes: step repetition 15.7%, reasoning-action mismatch 13.2%, unaware of termination conditions 12.4%, disobey task specification 11.8%. Verification modes: no or incomplete verification 8.2%, incorrect verification 9.1%, premature termination 6.2%. — [arXiv PDF](https://arxiv.org/pdf/2503.13657)
- [M] Numbers differ by paper version: a secondary write-up reports 41.77 / 36.94 / 21.3 for the three categories and 17.14% for step repetition. Use the primary version being cited. — [secondary blog](https://agentswarms.fyi/blog/why-do-multi-agent-llm-systems-fail); differs from [arXiv PDF](https://arxiv.org/pdf/2503.13657)
- [M] MAST interventions: improved role specification alone gave +9.4% task success for ChatDev; a further architectural change gave +15.6%. — [arXiv PDF](https://arxiv.org/pdf/2503.13657)
- [V] Anthropic C-compiler project (Feb 2026): 16 parallel agents, each in its own container with its own clone, pushing to a shared upstream. Task claim = writing a text file into `current_tasks/`; if two agents claim the same task, git's synchronisation forces the second to pick another. After work: pull, merge, push, remove the lock. Merge conflicts were frequent. — [Anthropic](https://www.anthropic.com/research/building-c-compiler); [Ars Technica](https://arstechnica.com/ai/2026/02/sixteen-claude-ai-agents-working-together-created-a-new-c-compiler/)
- [V] Anthropic multi-agent research system: multi-agent beat single-agent by 90.2% on an internal research eval; agents use about 4x the tokens of chat and multi-agent systems about 15x; on BrowseComp, token usage alone explained 80% of performance variance. — [Anthropic engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- [V] Same post: multi-agent is a poor fit where all agents need the same context or have many dependencies, and for most coding tasks. Sub-agents should write results to external storage and return lightweight references to avoid loss through relaying. — [Anthropic engineering](https://www.anthropic.com/engineering/multi-agent-research-system)
- [O/V] Cognition, "Don't Build Multi-Agents" (June 2025): share full context and traces, since actions carry implicit decisions that conflict when agents work apart. — [Cognition](https://cognition.ai/blog/dont-build-multi-agents)
- [V] Cognition follow-up (22 Apr 2026): works now — read-only sub-agents for search, a generator-reviewer loop, escalation to a stronger model, manager/child delegation. Does not work yet — parallel writers and unstructured swarms. Reported: review agent finds about 2 bugs per PR, about 58% severe. Observed manager/child problems: over-prescriptive managers, agents assuming shared state that does not exist, children not reporting back. — [Cognition](https://cognition.com/blog/multi-agents-working)
- [V] Same post: reviewers do better with clean context (reading only the diff) so they catch issues independently. — [Cognition](https://cognition.com/blog/multi-agents-working)
- [M] Mathlib's queueboard is a generated review and triage dashboard over PR labels (for example awaiting-author, merge-conflict, awaiting-zulip), with separate views such as PRs that need only a merge and PRs with contradictory labels. — [queueboard](https://leanprover-community.github.io/queueboard); [repository](https://github.com/kmill/queueboard)

### Inferences
- Two of the three MAST categories are addressed by repo structure, not smarter agents: step repetition by a visible record of what is done or claimed, and verification failures by a checker independent of the agent that did the work.
- The lock-file pattern works because the claim is in the same medium as the work (git), needs no extra service, and conflicts resolve by the ordinary push race. It depends on tasks being separable and on a test oracle; the compiler had a large test suite.
- "Clean-context reviewer" and "share everything for generation" are compatible: builders share context, checkers deliberately do not. An adversarial referee that sees the artifact but not the author's reasoning matches this.
- The queueboard's "contradictory labels" view is a precedent for linting status metadata itself.
- Token cost is the price of multi-agent work (15x chat by one vendor's count), so the shared record must be cheap to read or the cost multiplies per agent.

### Gaps
- SWE-agent, OpenHands and Devin operational practice for shared checkouts and worktrees: no primary source retrieved beyond the Cognition posts.
- bors and Mergify state machines, and mathlib's `maintainer-merge` / `ready-to-merge` label meanings: not retrieved.
- No measured study found of git-worktree-per-agent versus shared-checkout workflows.
- No measured data on how often agent task claims go stale (claimed and abandoned).

## 5. AI-for-mathematics pipelines and how they separate "statement accepted" from "proof accepted"

### Takeaway
Every serious pipeline keeps statement fidelity and proof validity as two separate questions with two separate records. The proof side is settled mechanically by the Lean kernel; the statement side is settled by human review or expert formalisation, and is where the trust actually sits.

### Cited Findings
- [M] AlphaProof (Nature 2025): about 1 million natural-language problems auto-formalised into about 80 million Lean problems for training. The paper states each auto-formalised statement is a valid training problem "regardless of its fidelity" to the original, since it can be proved or disproved. — [Nature](https://www.nature.com/articles/s41586-025-09833-y)
- [M] AlphaProof: actors are randomly assigned to prove or disprove each statement. For evaluation the benchmark problems were manually formalised; the IMO 2024 non-geometry problems were manually formalised by experts; the system solved three of the five non-geometry problems. — [Nature](https://www.nature.com/articles/s41586-025-09833-y)
- [M] AlphaProof: test-time RL generates and learns from many variants of a hard problem at inference; auto-formalisation cost about 100,000 TPU-days. — [Nature](https://www.nature.com/articles/s41586-025-09833-y)
- [M] Formal Conjectures (Google DeepMind; paper arXiv 2605.13171): every statement carries a `@[category]` attribute, one of research open, research solved, textbook, API, test, plus AMS subject tags. — [arXiv](https://arxiv.org/html/2605.13171v1); [attribute source](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjecturesUtil/Attributes/Basic.lean)
- [M] Formal Conjectures: "research solved" includes problems with only an informal solution accepted by experts; the statement is still written with `sorry`. A separate `@[formal_proof using <kind> at "<url>"]` attribute records that a formal proof exists and where. Putting it on a research-open problem triggers a linter warning. — [CONTRIBUTING.md](https://github.com/google-deepmind/formal-conjectures/blob/main/CONTRIBUTING.md); [arXiv](https://arxiv.org/html/2605.13171v1)
- [M] Formal Conjectures counts: 1,029 open and 836 solved research problems; of the 836 solved, 44 (5.3%) proved in the repo, 101 (12.1%) with a linked proof, 145 (17.3%) with any formal proof. — [arXiv](https://arxiv.org/pdf/2605.13171)
- [M] Formal Conjectures status change is an in-place tag edit: when an open problem is solved, change the tag to research solved and add the `formal_proof` attribute pointing to the proof. — [CONTRIBUTING.md](https://github.com/google-deepmind/formal-conjectures/blob/main/CONTRIBUTING.md)
- [M] Equational Theories Project (arXiv 2512.07087): all 22,028,942 implications among 4,694 magma laws settled by human and automated proofs, "all validated" in Lean. — [arXiv](https://arxiv.org/abs/2512.07087)
- [M] ETP kept two explicit tiers: "proven" (verified in Lean) and "conjectured" (any human or computer claim not yet verified in Lean), with current status on a generated dashboard. — [project page](https://teorth.github.io/equational_theories/)
- [M] ETP status mechanics: every project-goal theorem was tagged `@[equational_result]` in Lean, and that attribute was used to collect the status of all goals. ATP output (Vampire, Prover9, Mace4, Z3, egg-based tools) was not trusted; proofs were reconstructed in Lean from proof certificates. — [arXiv HTML](https://arxiv.org/html/2512.07087v1)
- [M] ETP on the blueprint tool: with no known proof in advance, the dependency graph "did not play its traditional role"; the blueprint served instead as the comprehensive record of techniques used, and the team built its own visual tools to track remaining open implications. — [arXiv HTML](https://arxiv.org/html/2512.07087v1)
- [M] Lean blueprint (Massot): links each natural-language item to its Lean encoding, tracks dependencies and progress, and renders a colour-coded dependency graph. As described in the ETP paper. — [arXiv HTML](https://arxiv.org/html/2512.07087v1); [leanblueprint](https://github.com/PatrickMassot/leanblueprint)
- [M] Numina-Lean-Agent (ICML 2026): uses a blueprint as an explicit planning layer of definitions, intermediate lemmas and final theorem with dependencies recorded via `\uses{...}` forming a DAG; the blueprint is revised recursively when Lean feedback shows an informal step is wrong or badly split. Source retrieved as an index excerpt without URL; see Gaps.
- [M] Seed-Prover (ByteDance, arXiv 2507.23726): "lemma-style" whole-proof model that generates intermediate lemmas before the main statement; reports 78.1% of formalised past IMO problems and 5 of 6 IMO 2025 problems. Snippet-level only. — [arXiv](https://www.arxiv.org/abs/2507.23726)
- [M] Aristotle (Harmonic, arXiv 2510.01346): generates an informal proof, splits it into lemmas, formalises each into Lean, iterates on formal feedback. Snippet-level only. — [arXiv](https://arxiv.org/pdf/2510.01346)
- [M] RLMEval (EMNLP Findings 2025) builds a research-level benchmark from existing Lean blueprint projects because they give expert-curated alignment between informal and formal statements. Index excerpt without URL; see Gaps.

### Inferences
- Formal Conjectures is the cleanest precedent for status as an in-file attribute plus a separate proof-pointer attribute, checked by a linter, with files organised by source and topic, not by status. Status changes are a one-line edit, not a file move.
- ETP is the precedent for a two-tier ledger (claimed versus machine-verified) with a generated dashboard, and for refusing to trust a strong external tool's output until it is re-checked in the system of record.
- AlphaProof shows the asymmetry plainly: a low-fidelity statement is fine as training fuel and useless as a result. Whether the formal statement says what was meant needs its own acceptance record, separate from "the proof compiles".
- The blueprint's role shift in ETP matters for open research: a dependency graph planned in advance fits formalising known mathematics; for exploration, the durable artifact is the record of techniques and settled items.

### Gaps
- AlphaGeometry, AlphaEvolve, LeanDojo, Lean Copilot, LeanAgent, Kimina, DeepSeek-Prover, Goedel-Prover: not retrieved this session.
- DARPA expMath and Epoch FrontierMath: not retrieved.
- Numina-Lean-Agent and RLMEval URLs not captured (found through a paper index that returned no links); Seed-Prover and Aristotle are from search snippets, not full text.
- The Formal Conjectures CONTRIBUTING excerpt mentions an external proof registry for linked proofs; I did not verify what it is or how entries are accepted. — [CONTRIBUTING.md](https://github.com/google-deepmind/formal-conjectures/blob/main/CONTRIBUTING.md)
- No measured data found on autoformalisation statement-fidelity error rates in these pipelines.

## 6. AI co-scientist and autonomous research systems: hypotheses, status, evidence, provenance

### Takeaway
The two best-documented systems both centre on an explicit shared state object and attach provenance to every output claim. The one independent accuracy audit found claims tied directly to code or a paper were mostly right, while claims that combine several findings were right little more than half the time.

### Cited Findings
- [M] Google AI co-scientist (arXiv 2502.18864): specialised agents — Generation, Reflection (review), Ranking, Evolution, Proximity, Meta-review — coordinated by a Supervisor over an asynchronous task queue. — [arXiv v1](https://arxiv.org/html/2502.18864v1)
- [M] Co-scientist hypothesis status is a rating: an Elo tournament with new hypotheses starting at 1200; top-ranked pairs are compared in multi-turn debates, lower-ranked in single-turn comparisons. A Proximity agent builds a similarity graph used to pair similar hypotheses. — [arXiv v1](https://arxiv.org/html/2502.18864v1)
- [M] Co-scientist learning without retraining: the Meta-review agent synthesises recurring patterns from reviews and debates into feedback that is "simply appended" to other agents' prompts in the next iteration. — [arXiv v1](https://arxiv.org/html/2502.18864v1)
- [M] Co-scientist validation of the rating: higher Elo is concordant with higher accuracy on GPQA diamond questions; picking the top-rated answer gives 78.4% top-1 accuracy. — [arXiv v1](https://arxiv.org/html/2502.18864v1)
- [M] Kosmos (FutureHouse / Edison, arXiv 2511.02824): runs up to 12 hours; a structured world model shares information between data-analysis and literature agents across about 200 rollouts, averaging 42,000 lines of code executed and 1,500 papers read per run. — [arXiv](https://arxiv.org/abs/2511.02824)
- [M] Kosmos provenance: every statement in a report is cited to a piece of code or a primary-literature source. — [arXiv HTML](https://arxiv.org/html/2511.02824v2)
- [M] Kosmos audit by independent scientists: 79.4% of statements accurate overall; 85.5% of data-analysis statements reproducible; 82.1% of literature statements validated; 57.9% of synthesis statements accurate. — [arXiv HTML](https://arxiv.org/html/2511.02824v2)
- [M] AI Scientist-v2 (Sakana, arXiv 2504.08066): agentic tree search run by an experiment-manager agent; three fully autonomous manuscripts submitted to an ICLR workshop, one accepted. — [arXiv](https://arxiv.org/abs/2504.08066); [ICLR listing](https://iclr.cc/virtual/2025/37267)
- [M] AgentRxiv (arXiv 2503.18102): a shared preprint server that agent laboratories upload reports to and retrieve from, so later runs build on earlier ones. — [arXiv](https://arxiv.org/html/2503.18102v1)

### Inferences
- The Kosmos split (about 85% for directly grounded claims, about 58% for synthesis) is the strongest evidence here for tagging each claim by how it was established. A repo record that distinguishes "machine-checked", "computed with this script", "from this source" and "agent's synthesis" lets a reader apply the right level of trust.
- The co-scientist tournament is a ranking of candidate ideas, not a truth status. Its rating was validated only against multiple-choice ground truth. It is a triage device.
- Appending meta-review feedback to every prompt is an always-loaded lessons file; it works there over a bounded run with a large context window. Nothing retrieved shows how it behaves when the file grows across months.
- AgentRxiv is the "next agent knows the result" problem solved by publishing a write-up into a searchable store; it relies on retrieval, with the weaknesses noted in sections 2 and 3.

### Gaps
- Robin (FutureHouse), PaperQA, Agent Laboratory, Denario, DeepScientist, AI Scientist v1: only snippet-level or title-level this session; no artifact-structure details verified.
- OpenAI and Anthropic research-agent write-ups beyond those cited above: not retrieved.
- No retrieved description of the internal schema of Kosmos's world model or the co-scientist's context memory (fields, status values, links).
- No independent replication of co-scientist or Kosmos accuracy figures found.

## 7. Claim-level and knowledge-graph representations of science

### Takeaway
The established models (nanopublications, micropublications, discourse graphs) all make the claim the unit, keep provenance in a separate layer from the assertion, and connect items with a small typed vocabulary of support and opposition links. I found no measurement of whether typed status edges help AI agents.

### Cited Findings
- [Background, 2010] A nanopublication is three named graphs: the Assertion (the claim), Provenance (how the assertion came about), and PublicationInfo (attribution of the nanopublication itself). — [The anatomy of a nanopublication](https://www.doi.org/10.3233/ISU-2010-0613)
- [Background, 2013 to 2014] Micropublications model a statement with its full supporting argument: evidence, interpretations, discussion and challenges brought "in support of or opposition to it". — [arXiv 1305.3506](https://arxiv.org/pdf/1305.3506); [J. Biomedical Semantics](https://link.springer.com/doi/10.1186/2041-1480-5-28)
- [M, 2024] Chan et al., "Steps Towards an Infrastructure for Scholarly Synthesis": discourse graphs take discourse moves (questions, claims, evidence) and relations (support, opposition) as the main units instead of papers. — [arXiv 2407.20666](https://arxiv.org/html/2407.20666v2)
- [V] Discourse graph tooling (Roam extension, with an Obsidian plugin) defines node types and relations such as support / oppose / inform through a configurable grammar. — [extension grammar docs](https://oasis-lab.gitbook.io/roamresearch-discourse-graph-extension/fundamentals/the-discourse-graph-extension-grammar); [what is a discourse graph](https://oasis-lab.gitbook.io/roamresearch-discourse-graph-extension/fundamentals/what-is-a-discourse-graph)
- [Background, 2021] "Living Literature Reviews" uses nanopublications to link studies to the claims they give evidence or counter-evidence for. Search-snippet level only. — [arXiv 2111.00824](https://arxiv.org/pdf/2111.00824)
- [Background, 2023] "Semantic Units" proposes organising knowledge graphs into semantically meaningful units of representation. Title-level only. — [arXiv 2301.01227](https://arxiv.org/pdf/2301.01227)
- [M] Zep's temporal edges (section 3) are the one retrieved, agent-facing implementation of validity-stamped typed edges. — [arXiv 2501.13956](https://arxiv.org/html/2501.13956v1)
- [M] Formal Conjectures and ETP (section 5) implement typed status as in-file attributes collected by tooling, not as a separate graph store. — [Formal Conjectures paper](https://arxiv.org/html/2605.13171v1); [ETP paper](https://arxiv.org/html/2512.07087v1)

### Inferences
- The three-layer nanopublication split maps directly onto a repo record: the statement, how it was established (proof, script, source), and who recorded it when. Keeping the layers apart lets the statement stay fixed while its status changes.
- A small closed relation vocabulary (supports, opposes, supersedes, depends on, informs) is the common denominator across these models and is small enough to lint.
- On "related along a tagged versus not-yet-tagged line": the closest precedent retrieved is ETP's proven versus conjectured tiers, where an untyped or unverified relation is an explicit state of its own. I found no evidence that it has been studied as a design variable.

### Gaps
- How nanopublications handle retraction and supersession (they are immutable; newer ones point back at older ones) is my background understanding and was not confirmed by a retrieved source this session.
- Open Research Knowledge Graph, Semantic Scholar / OpenAlex claim extraction, Argdown: not retrieved.
- No study found, positive or negative, on whether typed status edges improve AI agent accuracy or navigation.

## 8. Explicit answers: paths versus metadata, always-loaded summary versus retrieval, fixed templates

### Takeaway
No study tests these three choices directly. The indirect evidence favours status in in-file metadata with a generated index, a very short always-loaded layer of rules and pointers with detail fetched on demand, and no pre-built empty template structure.

### Cited Findings

(i) Status in directory paths versus metadata plus a generated index
- [M] The two large formal-mathematics projects with changing status both keep it as an in-file attribute collected by tooling: `@[category research open|solved]` plus `@[formal_proof ...]` in Formal Conjectures, `@[equational_result]` in ETP. Status changes are tag edits; a linter flags inconsistent combinations. — [CONTRIBUTING.md](https://github.com/google-deepmind/formal-conjectures/blob/main/CONTRIBUTING.md); [ETP paper](https://arxiv.org/html/2512.07087v1)
- [M] Both expose status through generated views (ETP dashboard; Formal Conjectures status table), as does mathlib's label-driven queueboard. — [ETP project page](https://teorth.github.io/equational_theories/); [Formal Conjectures paper](https://arxiv.org/pdf/2605.13171); [queueboard](https://leanprover-community.github.io/queueboard)
- [M] In-band structural tags that plain grep can find made code agents more consistent across runs. — [arXiv 2606.26979](https://arxiv.org/abs/2606.26979)
- [V] Vendor mechanisms assume stable paths: path-scoped rules match glob patterns, and the vendor audit flags instructions that reference files that no longer exist. — [Claude Code memory docs](https://code.claude.com/docs/en/memory)

(ii) One always-loaded "what is established" summary versus on-demand retrieval
- [M] Context files did not improve success on average and cost over 20% more; overviews specifically did not help; specific instructions were followed. — [arXiv 2602.11988](https://arxiv.org/abs/2602.11988)
- [M] Reliability falls as input grows, and near-topic distractors hurt most. — [Chroma research](https://research.trychroma.com/context-rot)
- [M] Handling of updated facts fell from 100 / 80 at 6K tokens to 61 / 14 at 32K for the same model. — [arXiv 2507.05257](https://arxiv.org/html/2507.05257)
- [M] Against pure retrieval: long-context models beat RAG and memory agents on long-range understanding because retrieval returned partial information. — [arXiv 2507.05257](https://arxiv.org/html/2507.05257)
- [V] Vendor budgets: under 200 lines per instruction file; memory index capped at 200 lines / 25KB; about 100 tokens per skill description always loaded and the body only on trigger; Aider's map defaults to 1k tokens. — [Claude Code memory docs](https://code.claude.com/docs/en/memory); [Agent Skills overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview); [Aider docs](https://aider.chat/docs/repomap.html)
- [V] Vendor guidance is to hold lightweight identifiers in context and load content at runtime. — [Anthropic](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents)

(iii) Fixed per-item templates with many empty subfolders
- [M] Open-source context files show "no established content structure yet", and real files grow by frequent small additions. — [arXiv 2510.21413](https://arxiv.org/abs/2510.21413); [arXiv 2511.12884](https://arxiv.org/abs/2511.12884)
- [M] ETP found a pre-planned structure (the blueprint dependency graph) did not fit open exploration and built status tooling around what actually existed. — [arXiv HTML](https://arxiv.org/html/2512.07087v1)
- [M] Context files that prompt broader exploration raise cost without raising success. — [arXiv PDF](https://arxiv.org/pdf/2602.11988)
- [V] Progressive disclosure costs nothing for bundled files until they are read, which presumes the files hold content worth reading. — [Agent Skills overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)

### Inferences
- (i) Prefer status in frontmatter or an in-file attribute, with a generated index and a linter. Reasons: a status change becomes a one-line edit instead of a move that breaks every inbound link and path-scoped rule; the history stays on one file; a file can carry more than one status dimension (statement accepted, proof accepted) which a single directory cannot; and a generated view cannot drift from the source the way a hand-maintained one does. Directory paths are best kept for things that do not change: kind of artifact and topic. The one real advantage of status-in-path is that an agent sees it in a file listing without opening anything; a generated index gives the same glance at the cost of one read. This is a reasoned reading of precedent, not a measured result.
- (ii) Use both, sized differently. Always load a short layer: hard rules, the two or three "check here before claiming" pointers, and a pointer to the generated index. Do not always load the full list of established results once it passes a few hundred lines: the evidence says cost rises, adherence falls, and stale-fact handling degrades with length. But do not rely on retrieval alone either, since an agent that does not know a result exists will not search for it. A compact generated index of one line per established item (identifier, one-sentence statement, status, link) is the middle path, read at the start of relevant work and not on every turn. Where exactly the size threshold sits is not established by any study found.
- (iii) Avoid pre-creating empty folders and unfilled template sections. Nothing found shows a benefit, and the nearest evidence points the other way: agents explore what exists, exploration costs tokens, and empty structure is exploration with no payoff. Empty slots also misstate status, since "folder exists" reads as "work exists". A required minimal frontmatter block (enforced by a checker) with optional sections added when there is content gives uniformity without the empty tree. Direct evidence on token cost of empty directories for agents: none found.
- One caution cuts across all three: every positive result above comes from software tasks or from human-run mathematics projects. Whether they hold for many AI agents on a long-lived research repo has not been tested by anyone I could find.

### Gaps
- No controlled experiment found comparing directory-encoded status with metadata-encoded status for AI agent navigation or accuracy.
- No measurement found of the token or accuracy cost of empty template directories.
- No study found locating the size at which an always-loaded established-results summary starts to hurt in a research setting; the 200-line figure is vendor guidance for instruction files.
- No evidence found on how these choices interact with several different agent products reading the same repo.
