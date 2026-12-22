# C4. The repository as substrate: state, step, log, concurrency, origin, cost

Lane C4 of BRIEF-4 (2026-11-30). Contract and output rules of BRIEF-2. All web pages fetched
2026-11-30 with `curl -A research-reader/1.0`; vendor pages are date-stamped to that day. A small
local git demonstration (git 2.50.1, in a scratch directory, throwaway repositories) is reported in
Part I §1.6 and marked `[run]`.

## Read in full

| Source | URL | What was read |
|---|---|---|
| Pro Git, "Git Internals – Git Objects" | https://git-scm.com/book/en/v2/Git-Internals-Git-Objects | Whole chapter. |
| Pro Git, "Git Internals – Git References" | https://git-scm.com/book/en/v2/Git-Internals-Git-References | Whole chapter (refs, HEAD, update-ref). |
| Pro Git, "Git Tools – Rewriting History" | https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History | Whole chapter (rebase, squash, filter-branch). |
| git-commit-tree(1) | https://git-scm.com/docs/git-commit-tree | Whole page. |
| git-update-ref(1) | https://git-scm.com/docs/git-update-ref | Description, `--stdin` transaction commands. |
| git-merge-tree(1) | https://git-scm.com/docs/git-merge-tree | Description and output format (modern `--write-tree` mode). |
| git-merge(1) | https://git-scm.com/docs/git-merge | "How conflicts are presented"; `ort` strategy. Other sections skimmed. |
| git-worktree(1), git-blame(1) | https://git-scm.com/docs/git-worktree , https://git-scm.com/docs/git-blame | Description sections only `[partial]`. |
| Fowler, "Event Sourcing" (12 Dec 2005, draft) | https://martinfowler.com/eaaDev/EventSourcing.html | Whole article. |
| Schneider 1990, "Implementing fault-tolerant services using the state machine approach: a tutorial", ACM Comput. Surv. 22(4) | https://www.cs.cornell.edu/fbs/publications/SMSurvey.pdf | §1–3 read; the PDF is two-column and the text extraction interleaves columns, so quotations below are re-assembled from interleaved fragments `[extraction-damaged]`. §4–8 not read. |
| Shapiro, Preguiça, Baquero, Zawirski 2011, "Conflict-free Replicated Data Types", INRIA RR-7687 | https://inria.hal.science/inria-00609399/document | Whole report (18 pp.). |
| W3C PROV-Overview (2013) | https://www.w3.org/TR/prov-overview/ | Whole. |
| W3C PROV-DM (2013) | https://www.w3.org/TR/prov-dm/ | §1–2 (overview, core structures) read; §5 component definitions located by search `[partial]`. |
| Anthropic, Glossary, "Temperature" | https://platform.claude.com/docs/en/about-claude/glossary | Entry. |
| Anthropic, API migration 2026-10-21, "Sampling parameters are removed" | https://platform.claude.com/docs/en/api/migration-2026-10-21 | That section. |
| Anthropic, Pricing | https://platform.claude.com/docs/en/about-claude/pricing.md | Model price table, cache multipliers, Batch API. |
| OpenAI API, Advanced usage, "Reproducible outputs" | https://developers.openai.com/api/docs/guides/advanced-usage | That section. |
| OpenAI Cookbook, "How to make your completions outputs consistent with the new seed parameter" | https://cookbook.openai.com/examples/reproducible_outputs_with_the_seed_parameter | Whole. |
| Claude Code docs: "Run Claude Code programmatically" | https://code.claude.com/docs/en/headless.md | Whole. |
| Claude Code docs: "Subagents" | https://code.claude.com/docs/en/sub-agents.md | Read by sections relevant to context, isolation, cost (long page) `[partial]`. |
| Claude Code docs: "Manage costs effectively" | https://code.claude.com/docs/en/costs.md | Whole. |
| Yang et al. 2024, "SWE-agent: Agent-Computer Interfaces Enable Automated Software Engineering" (NeurIPS 2024) | https://arxiv.org/abs/2405.15793 | §1–5 and Appendix A (architecture, logging) and B.3 read; other appendices searched. |
| Wang et al. 2024/25, "OpenHands: An Open Platform for AI Software Developers as Generalist Agents" (ICLR 2025) | https://arxiv.org/abs/2407.16741 | §2 (architecture) and §4.2; Table 4 extracted badly (numbers not attributable to rows except where stated). |
| Novikov et al. 2025, "AlphaEvolve: A coding agent for scientific and algorithmic discovery" | https://arxiv.org/abs/2506.13131 | §1–2 (method, database, distributed pipeline); results sections skimmed. |
| Zhang et al. 2025, "Darwin Gödel Machine: Open-Ended Evolution of Self-Improving Agents" (ICLR 2026 version) | https://arxiv.org/abs/2505.22954 | §1–4, Appendix C.2 (parent selection), E.1 (cost). |

## Part I. What the sources say

### 1. Git's object model: state as a Merkle tree, history as a DAG

**1.1 Content addressing.** "Git is a content-addressable filesystem. … at the core of Git is a
simple key-value data store" (Pro Git, Git Objects). The key is a hash of a header plus content:
"Git first constructs a header which starts by identifying the type of object … adds a space
followed by the size in bytes of the content, and adding a final null byte"; then "calculates
the SHA-1 checksum of that new content" (ibid., "Object Storage"). So for a blob,
`id(blob) = SHA1("blob " ‖ len(c) ‖ "\0" ‖ c)`. A blob stores no file name: "you aren't storing
the filename in your system — just the content. This object type is called a blob" (ibid.).

**1.2 Trees.** "A single tree object contains one or more entries, each of which is the SHA-1
hash of a blob or subtree with its associated mode, type, and filename" (ibid., "Tree Objects").
Hence a tree hash is a function of the names, modes and (recursively) contents beneath it, and of
nothing else. A sub-directory is itself a tree with its own hash ("the lib subdirectory isn't a
blob but a pointer to another tree"). This is a Merkle tree (the book does not use that word).

**1.3 Commits record origin.** "The format for a commit object is simple: it specifies the
top-level tree for the snapshot … the parent commits if any … the author/committer information
(which uses your user.name and user.email configuration settings and a timestamp); a blank line,
and then the commit message" (ibid., "Commit Objects"). The man page: "A commit encapsulates: all
parent object ids; author name, email and date; committer name and email and the commit time"
(git-commit-tree, "Commit Information"). And: "While a tree represents a particular directory
state of a working directory, a commit represents that state in 'time', and explains how to get
there" (ibid., Description). Parents: "With exactly one parent, it is an ordinary commit. Having
more than one parent makes the commit a merge … Initial (root) commits have no parents" (ibid.).

**1.4 Refs: the name of "the present".** Refs are "simple names" for hashes, files under
`.git/refs` (Pro Git, Git References). "Usually the HEAD file is a symbolic reference to the
branch you're currently on" (ibid.). `git update-ref` with three arguments is a compare-and-swap:
it stores the new id "after verifying that the current value of the <ref> matches <old-oid>"
(git-update-ref, Description). In a `--stdin` transaction, "If all <ref>s can be locked with
matching <old-oid>s simultaneously, all modifications are performed. Otherwise, no modifications
are performed", with the caveat "a concurrent reader may still see a subset of the
modifications" (ibid.).

**1.5 Rewriting history (how origin is removed after the fact).** Squash: "take a series of
commits and squash them down into a single commit with the interactive rebasing tool"; "fixup …
like 'squash', but discard this commit's log message" (Pro Git, Rewriting History). Rewriting
author fields with `filter-branch`: "Because commits contain the SHA-1 values of their parents,
this command changes every commit SHA-1 in your history, not just those that have the matching
email address" (ibid.). The book notes "git filter-branch has many pitfalls, and is no longer the
recommended way to rewrite history" and points to `git-filter-repo` (ibid.). Per-line origin is
recoverable while history exists: `git blame` "Annotates each line in the given file with
information from the revision which last modified the line" (git-blame, Description).

**1.6 `[run]` Local demonstration (git 2.50.1).**
- Two throwaway repositories made the same two-folder content under different author names and
  times. Result: identical top-level tree hash (`5e2c6b4…`) and identical sub-tree hash for one
  folder (`65a5b97…`); different commit hashes (`6e8436c…` vs `9f6bf62…`). The tree is
  origin-free; the commit is not.
- `git commit-tree` run twice on the same tree with author/committer name, e-mail and date fixed
  by environment variables (`GIT_AUTHOR_DATE="@0 +0000"` etc.) and the same message gave the same
  commit hash both times (`da795bc…`). With identity and time held constant, the commit hash is a
  function of (tree, parents, message) only.
- From one base, branch m1 and m2 each edited the same file of folder e1: `git merge-tree
  --write-tree m1 m2` reported `CONFLICT (content)`, exit status 1. Branch m1 (edit in e1) and m3
  (edit in folder e2): clean, exit status 0, one result tree. merge-tree "does not make any new
  commits and does not read from or write to either the working tree or index"
  (git-merge-tree, Description).

**1.7 Three-way merge semantics.** "Among the changes made to the common ancestor's version,
non-overlapping ones … are incorporated in the final result verbatim. When both sides made
changes to the same area, however, Git cannot randomly pick one side over the other, and asks you
to resolve it" (git-merge, "How conflicts are presented"). The default strategy `ort` "can only
resolve two heads using a 3-way merge algorithm" (ibid., Merge strategies).

**1.8 Many checkouts of one repository.** "A git repository can support multiple working trees,
allowing you to check out more than one branch at a time" (git-worktree, Description) `[partial]`.

Failure modes stated in these sources: concurrent readers may see partial ref transactions
(update-ref); rewriting changes every downstream commit hash (Rewriting History); filter-branch
"has many pitfalls" (ibid.). SHA-1 collision resistance is not discussed in the chapters read.

### 2. Event sourcing (Fowler 2005)

Status: "this material is very much in draft form" (author's note at top).

- Definition: "Event Sourcing ensures that all changes to application state are stored as a
  sequence of events" (intro). "The key to Event Sourcing is that we guarantee that all changes to
  the domain objects are initiated by the event objects" ("How it Works").
- What it gives: "Complete Rebuild: We can discard the application state completely and rebuild
  it by re-running the events from the event log on an empty application"; "Temporal Query";
  "Event Replay" (ibid.).
- Version control as instance: "A common example of an application that uses Event Sourcing is a
  version control system" (ibid.).
- Snapshots: "Since an application state is purely derivable from the event log, you can cache it
  anywhere you like" ("Application State Storage"). "The official system of record can either be
  the event logs or the current application state" (ibid.).
- External queries break naive replay: "If I ask for an exchange rate on December 5th and replay
  that event on December 20th, I will need the exchange rate on Dec 5 not the later one"
  ("External Queries"). Remedy offered: "design the gateway to the external system so that it
  remembers the responses to its queries and uses them during replay. To be complete this means
  that the response to every external query needs to be remembered" (ibid.).
- Code changes: "this discussion has made the assumption that the application processing the
  events stays the same. Clearly that's not going to be the case" ("Code Changes"); bug fixes vs
  temporal logic may lead to "bi-temporal behavior … don't go down this path unless you really
  need to" (ibid.).

No theorem; no measurement. Failure modes named: replay against external systems, changing code,
bi-temporal complexity.

### 3. State-machine replication (Schneider 1990) `[extraction-damaged]`

- State machine: "A state machine consists of state variables, which encode its state, and
  commands, which transform its state. Each command is implemented by a deterministic program;
  execution of the command is atomic with respect to other commands" (§1).
- "Semantic Characterization of a State Machine. Outputs of a state machine are completely
  determined by the sequence of requests it processes, independent of time and any other activity
  in a system" (§1).
- Replica Coordination is split into "Agreement. Every nonfaulty state machine replica receives
  every request" and "Order. Every nonfaulty state machine replica processes the requests it
  receives in the same relative order" (§3).
- Fault bounds: with Byzantine failures "a t fault-tolerant state machine must have at least
  2t + 1 replicas, and the output of the ensemble is the output produced by the majority"; with
  fail-stop processors "t + 1 replicas suffices" (§2).
- Commutativity relaxes Order: "Order can be relaxed for requests that commute. Two requests r and
  r' commute in a state machine sm if the sequence of outputs and final state of sm that would
  result from processing r followed by r' is the same as would result from processing r' followed
  by r" (§3).
- Order via logical clocks (Lamport): a request is "stable" at a replica once no request with a
  lower identifier can later be delivered; the replica "processes the stable request with
  smallest unique identifier" (§3.2).

Hypotheses for "replicas agree": every command deterministic; Agreement; Order (or commutation of
the reordered pairs); failure model as stated. Measured results: none (tutorial).

### 4. Vendor statements on LLM determinism (fetched 2026-11-30)

Anthropic:
- "Even with temperature set to 0, the results will not be fully deterministic, and identical
  inputs might produce different outputs across API calls. This applies both to Anthropic's
  first-party inference service and to inference through third-party cloud providers" (Glossary,
  "Temperature").
- API version 2026-10-21: "a request that sends `temperature`, `top_p`, or `top_k` returns a 400
  error, even at the parameter's default value"; "a request samples with their defaults,
  including a temperature of 1.0"; "a request that lowered temperature for more consistent output
  loses that effect. No other setting replaces it" (migration guide, "Sampling parameters are
  removed"). The P4 note found no `seed` parameter; not re-checked here.

OpenAI:
- "Chat Completions are non-deterministic by default (which means model outputs may differ from
  request to request)"; one may "Set the seed parameter … and use the same value across requests"
  to "receive (mostly) deterministic outputs" (Advanced usage, "Reproducible outputs").
- Cookbook: "Determinism is not guaranteed"; "There is a small chance that responses differ even
  when request parameters and system_fingerprint match, due to the inherent non-determinism of our
  models" (cookbook, "seed" and body). `system_fingerprint` "changes whenever you change request
  parameters, or OpenAI updates numerical configuration of the infrastructure serving our models
  (which may happen a few times a year)" (ibid.).

Consequence stated in the sources' own terms: the LLM call is, in Fowler's vocabulary, an
external query whose response must be remembered for replay (§2); it does not meet Schneider's
hypothesis "implemented by a deterministic program" (§3).

### 5. Concurrency: CRDTs and commutation (Shapiro et al. 2011)

- Aim: "a simple, theoretically-sound approach to eventual consistency. Our system model, Strong
  Eventual Consistency or SEC, avoids the complexity of conflict resolution and of roll-back" (§1).
- Definition 2.3 (SEC): eventual delivery, termination, and "Strong Convergence: Correct replicas
  that have delivered the same updates have equivalent state."
- Definition 2.4 (monotonic semilattice object): payload set forms a join-semilattice;
  merge computes the least upper bound `s ⊔ s'`; "State is monotonically non-decreasing across
  updates, i.e., s ≤ s • u."
- Theorem 2.1 (CvRDT): "Assuming eventual delivery and termination, any state-based object that
  satisfies the monotonic semilattice property is SEC."
- Definition 2.6 (Commutativity): updates commute iff for any reachable state where both are
  enabled, each stays enabled after the other and "s • u • u' ≡ s • u' • u."
- Theorem 2.2 (CmRDT): "Assuming causal delivery of updates and method termination, any op-based
  object that satisfies the commutativity property for all concurrent updates, and whose delivery
  precondition is satisfied by causal delivery, is SEC."
- Text: "we previously published Treedoc, a sequence CRDT for co-operative text editing" (§1);
  Logoot is "another Sequence CRDT" (§6). On Operational Transformation: "Oster et al. show that
  most of them are incorrect" (§6). Last-writer-wins "ensures a total order of operations, at the
  cost of losing concurrent updates" (§6).
- What a CRDT aims at, in its own terms: replicas of one object converging to "a common, correct
  state, without requiring any synchronisation" (§7).

No measurements in this report.

### 6. Provenance: W3C PROV

- "Provenance is information about entities, activities, and people involved in producing a piece
  of data or thing, which can be used to form assessments about its quality, reliability or
  trustworthiness" (PROV-Overview, abstract).
- Core types: entity ("a physical, digital, conceptual, or other kind of thing with some fixed
  aspects"), activity, agent ("something that bears some form of responsibility for an activity
  taking place, for the existence of an entity, or for another agent's activity") (PROV-DM §2.1).
- Relations: `wasGeneratedBy`, `wasDerivedFrom`, `wasAttributedTo`; "Attribution is the ascribing
  of an entity to an agent" (§2.1.3). Revision and Quotation are subtypes of derivation (§5.2).
- Derivation is not mechanical: "PROV does not attempt to specify the conditions under which
  derivations exist; rather, derivation is considered to have been determined by unspecified
  means" and "while a chain of usage and generation is necessary for a derivation to hold between
  entities, it is not sufficient" (§2.1.2).
- Optionality: in PROV-N "optional arguments need not be specified"; "The syntactic marker '-' is
  used" when a term "is not available" (§2.3) `[partial]`. Attribution is a relation one may or
  may not assert; the model does not require every entity to carry one (inferred from the
  relation being separate and optional; no sentence read states it directly).

Mapping in the sources' terms: a git commit records generation (tree from parent by a commit),
derivation (parent links) and attribution (author/committer). A tree records none of these.

### 7. Built systems that run many LLM sessions against a repository

**SWE-agent (Yang et al. 2024).**
- Set-up: an LM drives an "agent-computer interface" (ACI) inside a Docker container; "SWE-agent
  also uses Docker containers to ensure reproducible and safe execution" (App. A.2).
- Output capture: "For each task episode, the main artifacts produced are the trajectory, which
  contains a history of the interactions between the agent and environment, and the final patch
  generation" (App. A.2). Trajectories saved as `*.traj` files.
- Context management: observations "preceding the last 5 are each collapsed into a single line"
  (§3).
- Results (Table 1): full SWE-bench (2,294 tasks): GPT-4 Turbo 12.47% resolved, average cost
  $1.59; Claude 3 Opus 10.46%, $2.59. RAG baselines 1.31% ($0.13) and 3.79% ($0.25). Lite (300):
  18.00% ($1.67) and 13.00% ($2.18); shell-only with GPT-4 Turbo 11.00% ($1.46). "Due to budget
  constraints, we set the per-instance budget to $4" (§4). Cost is "averaged over all successfully
  resolved instances" (§4).
- "compared to RAG on Lite, SWE-agent is 8-13x more costly but yields a 6.7-fold improved %
  Resolved rate" (§5).
- "Agents succeed quickly and fail slowly": resolved runs "median cost of $1.21 and 12 steps
  compared to a mean of $2.52 and 21 steps for unsuccessful ones" (§5.2). Failure modes (Fig. 8):
  about half of unresolved Lite runs "Incorrect Implementation" or overly specific; "Cascading
  failed edits make up another 23.4% of failures" (§5.2).

**OpenHands (Wang et al., ICLR 2025).**
- State: "the state is a data structure that encapsulates all relevant information for the
  agent's execution. A key component of this state is the event stream, which is a chronological
  collection of past actions and observations"; the state also holds "the accumulative cost of
  LLM calls, metadata to track multi-agent delegation" (§2.1).
- Runtime: "For each task session, OpenHands spins up a securely isolated docker container
  sandbox, where all the actions from the event stream are executed" (§2.2).
- Delegation: `AgentDelegateAction` "enables an agent to delegate a specific subtask to another"
  agent (§2.4).
- Result: CodeActAgent v1.8 with claude-3.5-sonnet "achieves a competitive resolve rate of 26%"
  on SWE-bench Lite (§4.2). Cost: "Running the complete set of 2294 instances costs $6.9k, using a
  conservative estimate of $3 per instance" (footnote 2).

**AlphaEvolve (Novikov et al. 2025).**
- Controller loop (Fig. 1 pseudocode): `parent_program, inspirations = database.sample()`;
  `prompt = prompt_sampler.build(parent_program, inspirations)`; `diff = llm.generate(prompt)`;
  `child_program = apply_diff(parent_program, diff)`; `results = evaluator.execute(child_program)`;
  `database.add(child_program, results)`.
- Edits are SEARCH/REPLACE diff blocks: "the code between <<<<<<< SEARCH and ======= is the exact
  segment to match in the current program version" (§2.3).
- "AlphaEvolve is implemented as an asynchronous computational pipeline (using the asyncio Python
  library) … comprises a controller, LLM samplers, and evaluation nodes. The entire pipeline is
  optimized for throughput" (§2.6). Database: "inspired by a combination of the MAP elites
  algorithm and island-based population models" (§2.5). Models: Gemini 2.0 Flash and Pro (§2.3).
- Scale: Table 1 contrasts FunSearch "millions of LLM samples used" with AlphaEvolve "thousands of
  LLM samples suffice"; evaluation may take "on the order of 100 compute-hours" per solution
  (§2.4). Dollar or token cost: not reported in the sections read.

**Darwin Gödel Machine (Zhang et al. 2025).**
- Archive: "Starting from a single initial coding agent, the DGM builds an archive of all
  discovered agents" (§3). Each agent is "a code repository" around frozen models.
- Parent selection (App. C.2, exact): eligible set `E_t = {a_i : α_i < 1}`;
  `s_i = 1/(1+exp(−λ(α_i − α_0)))`, `h_i = 1/(1+n_i)` with `n_i` the number of functioning
  children, `w_i = s_i h_i`, `p_i = w_i / Σ_j w_j`, draw k parents with replacement; λ = 10,
  α_0 = 0.5, k = 2 (SWE-bench), k = 4 (Polyglot).
- "Only agents that compile successfully and retain the ability to edit a given codebase are
  added to the DGM archive" (§3).
- Results: "After 80 iterations … performance increases from 20.0% to 50.0%" on SWE-bench (§4).
- Cost: "A single run of the DGM on SWE-bench … takes about 2 weeks" (§6); "about USD 22,000. In
  comparison … either baseline … is about USD 10,000" (App. E.1). Per-evaluation table: 60
  SWE-bench tasks with Claude 3.5 Sonnet (New) $350; 60 Polyglot tasks with o3-mini $5 (E.1).
- Lineage is kept on purpose: "auditable lineage (archive) of code changes and evaluations,
  enabling rollback and post-hoc analysis" (safety statement).

**Claude Code (vendor documentation, fetched 2026-11-30).**
- Headless: "To run Claude Code in non-interactive mode, pass `-p` with your prompt"; `--bare`
  skips "auto-discovery of your hooks, skills, custom commands, subagents, installed plugins, MCP
  servers, auto memory, and CLAUDE.md" (headless). Output: "With `--output-format json`, the
  response payload includes `total_cost_usd` and a per-model cost breakdown"; "Both figures are
  client-side estimates" (ibid.). `--resume` with a session id continues a specific conversation
  (ibid.).
- Subagents: "Each subagent runs in its own context window with a custom system prompt, specific
  tool access, and independent permissions" (sub-agents). Repository isolation: `isolation:
  worktree` runs "the subagent in a temporary git worktree, giving it an isolated copy of the
  repository. By default, the copy branches from your default branch rather than the parent
  session's HEAD" (ibid., frontmatter table). Depth: subagents may nest "up to three layers below
  the main conversation" (ibid.).
- Cost: "the average cost is around $13 per developer per active day and $150-250 per developer
  per month, with costs remaining below $30 per active day for 90% of users" (costs). "Agent teams
  use approximately 7x more tokens than standard sessions when teammates run in plan mode" (ibid.).
- Prices (Pricing page, per million tokens): e.g. Claude Opus 5.5 input $4, output $20, cache hits
  $0.20 ("0.05x the base input price"); Claude Sonnet 5.5 $2 / $10, cache hits $0.10; Claude
  Haiku 5.5 (prompts up to 100,000 tokens) $0.10 / $0.50. "The Batch API allows asynchronous
  processing of large volumes of requests with a 50 percent discount on both input and output
  tokens."

## Part II. Beside his words

**"there is one agent per expression … the dyad is human-LLM"**
- `[mine]` In git terms one expression is one folder, i.e. one sub-tree; its content has a hash
  that depends only on what is inside it (§1.2, demonstrated §1.6).
- `[mine]` Claude Code's subagent and `isolation: worktree` mechanisms give a session its own
  context window and its own checkout (§7); SWE-agent and OpenHands give each task session its own
  container (§7).

**"nothing moves without at least one change in tag configuration"**
- `[mine]` If tags are stored as a file inside the expression's folder, any tag change changes
  that folder's tree hash (§1.2). Whether a commit changed the tags is then a comparison of one
  blob hash before and after.

**"they always stay two" / each may "mutate and evolve"**
- `[mine]` CRDT theory is built for replicas of one object that converge to "equivalent state"
  (§5, Def. 2.3). Two expressions that stay two are not replicas of one object in Shapiro's
  sense.
- `[mine]` A two-parent git merge produces one tree from two lines (§1.3, §1.7). A step that
  writes two folders in one commit has one parent and leaves two folders.

**"no mark of origin"; the receiver holds it as its own**
- `[mine]` Git's tree and blob objects carry no author, time or parent (§1.1–1.2); the commit
  carries "all parent object ids; author name, email and date" (§1.3). The demonstration in §1.6
  found the same tree hash under two different authors.
- `[mine]` With author, committer, date and message fixed, commit hashes in the demonstration
  depended only on tree and parents (§1.6). The parent link still records which earlier state a
  state came from.
- `[mine]` Squash and filter-branch remove or rewrite origin after the fact; `blame` recovers
  per-line origin while history exists (§1.5).
- `[mine]` PROV's stated purpose for origin records is assessment of "quality, reliability or
  trustworthiness" (§6). DGM keeps its lineage for "rollback and post-hoc analysis" (§7).

**"importantly i want this to be treated like a markov process"**
- `[mine]` Schneider's characterisation: outputs "completely determined by the sequence of
  requests it processes" (§3); Fowler: state "purely derivable from the event log" (§2).
- `[mine]` Vendors state LLM calls are not deterministic, and on the 2026-10-21 Anthropic API
  temperature cannot be lowered (§4). Fowler's remedy for non-repeatable external queries is to
  remember "the response to every external query" (§2).

**"expressions don't impose their adjudication on other expressions"**
- `[mine]` git-merge: where both sides changed the same area, "Git cannot randomly pick one side
  over the other, and asks you to resolve it" (§1.7). Last-writer-wins imposes an order "at the
  cost of losing concurrent updates" (§5).

**"Within one expression there is also simulation (sub-sessions), confined to that expression."**
- `[mine]` Claude Code subagents run in their own context and return "only the summary";
  nesting is limited to three layers (§7). OpenHands' `AgentDelegateAction` delegates a subtask
  within one session's event stream (§7).

## Formal pieces for the specification `[mine]`

Each item states its hypotheses and the source it rests on. Notation: `H` a collision-resistant
hash (git: SHA-1 with type header, §1.1).

**F1. State.** A state is a git tree hash `T`. The object store `O` maps hashes to objects
(blob = bytes; tree = finite map name ↦ (mode, hash)). The set of expressions is the set of
top-level paths `E(T) = {p : T[p] is a tree}` (or under a fixed prefix). The content of expression
`e` is `c_e = T[p_e]`, itself a tree hash. Tags of `e`: `τ(e) = parse(O[T[p_e/tags]])`, a subset of
the twelve names. Source: §1.1–1.2. Hypothesis: no hash collisions.

**F2. Present state.** `present = tree(O[ref])` where `ref` is one named ref (e.g.
`refs/heads/main`). Source: §1.4.

**F3. Content-only identity.** For any two states, `T[p_e] = T'[p_e]` iff the expression's files
are byte-identical with the same names and modes. Author, time and parent do not enter. Source:
§1.1–1.2; demonstrated §1.6. Hypothesis: no hash collisions.

**F4. Meeting relation.** `meet(e, f) ⇔ e ≠ f ∧ τ(e) ∩ τ(f) ≠ ∅`. The meeting graph
`G(T) = (E(T), {{e,f} : meet(e,f)})`. Source: BRIEF-4 (his words).

**F5. Step.** A step is `δ : (T, ℓ) ↦ T'` where `ℓ = (e, f, r)` names a meeting and `r` is the
recorded result `r = (c'_e, c'_f)` (two tree hashes). Rule: `T' = T[p_e := c'_e][p_f := c'_f]`,
all other paths unchanged. `δ` is a pure function of `(T, ℓ)` (tree surgery is deterministic).
Locality: `T'` restricted to `E \ {e,f}` equals `T` there. Source: tree structure §1.2; Fowler
"Complete Rebuild" §2.

**F6. Kernel.** The LLM step is a draw `r ~ K(· | c_e, c_f)`. Markov hypothesis in content form:
the law of `r` depends on `(T, history)` only through `(c_e, c_f)`. Making it hold in practice
requires the session's input to be built from `O[c_e]`, `O[c_f]` and fixed instructions only (no
reads of other paths, logs or commit metadata). Not guaranteed by any source; it is an
input-construction constraint. The vendor pages (§4) say the draw is not repeatable.

**F7. Log entry for replay.** `ℓ_k = (k, T_{k−1}, e, f, H(input bytes), model id, c'_e, c'_f)`
with the objects of `c'_e, c'_f` stored in `O`. Replay theorem (Schneider §3 + Fowler §2):
given `T_0` and the ordered entries `ℓ_1..ℓ_n`, `T_n = δ(…δ(δ(T_0, ℓ_1), ℓ_2)…, ℓ_n)` is the same
on every replica. Hypotheses: `δ` deterministic (F5 holds; the LLM is not re-called, its output is
read from the log); every replica has every entry (Agreement); same order (Order) or commuting
reorders (F9). Re-running the LLM instead does not reproduce `T_n` (§4).

**F8. Git encoding of a step.** One commit per step:
`commit_k = commit-tree(T_k, -p commit_{k−1}, -m ℓ_k)` then
`update-ref refs/heads/main commit_k commit_{k−1}` (compare-and-swap, §1.4). If author/committer
name, e-mail and dates are set to constants, `commit_k` is a function of `(T_k, commit_{k−1}, ℓ_k)`
(demonstrated §1.6). The commit chain is then the event log. Origin of the content itself lives
only in commit objects and the message, never in trees (F3).

**F9. Commutation of meetings.** Steps `ℓ = (e,f,·)` and `ℓ' = (g,h,·)` with
`{e,f} ∩ {g,h} = ∅` commute: `δ(δ(T,ℓ),ℓ') = δ(δ(T,ℓ'),ℓ)` (F5 locality, both write disjoint
paths). This is Schneider's commuting-requests relaxation (§3) and Shapiro's Def. 2.6 (§5).
Hypothesis: recorded results `r, r'` were drawn from `T`'s contents for their own pairs (F6), so
neither result depends on the other's write.

**F10. Parallel round as a matching.** A round is a set `M` of meetings that is a matching in
`G(T)` (no expression in two meetings). By F9 all of `M` may run in parallel from the same `T`
and be applied in any order with the same `T'`. Under F6, the step for each pair is still a
function of only that pair's present contents. Source for "matching": standard graph theory, no
source read in this lane. A maximal matching can be found greedily in `O(|E(G)|)` time (standard;
not from a source read here).

**F11. Detecting overlap mechanically.** Two parallel results based on the same commit and
editing disjoint folders produce a clean `git merge-tree --write-tree` (exit 0); edits to the same
file produce a conflict (exit 1) (§1.6–1.7). With F10 matchings, disjoint folders hold by
construction. Optimistic alternative: run without a matching and reject (compare-and-swap fails,
§1.4) or conflict-detect (merge-tree) on overlap.

**F12. What "no mark of origin" can mean in git, as separable layers.** (a) Content layer: no
origin text inside blobs of the receiving expression. (b) Object layer: trees hold no origin
(F3). (c) History layer: commits hold parents, author, time; holding these constant (F8) removes
author/time; squash or orphan commits remove parents (§1.5). What is lost at (c), from the
sources: Fowler's rebuild, temporal query and replay (§2) and DGM's "rollback and post-hoc
analysis" (§7); `blame` (§1.5). Each layer is independent of the others.

**F13. Cost model.** Total cost
`C = Σ_rounds Σ_{m ∈ M_round} Σ_{s ∈ sessions(m)} (I_s · p_in + O_s · p_out + Ic_s · p_cache)`
with `I_s, O_s, Ic_s` input, output and cache-hit tokens of session `s`, prices from the vendor
table (§7; e.g. Opus 5.5: $4, $20, $0.20 per MTok; Batch API −50%). Sub-sessions inside an
expression add sessions to `sessions(m)`. Reported anchors per agentic session on a repository
task: SWE-agent $1.59–$2.59 average per resolved task with a $4 cap; OpenHands "$3 per instance"
conservative; DGM $350 per 60 SWE-bench tasks (≈ $5.8 each) and ≈ $22,000 for an 80-iteration run;
Claude Code ≈ $13 per developer active day; agent teams ≈ 7x tokens (§7). Wall-clock: DGM "about
2 weeks" per run; SWE-agent median 12 steps for resolved runs (§7). Per-round wall-clock under
F10 is the slowest meeting in the round, if all meetings of a round run concurrently.

## Looked for and not found

- A published system that runs LLM sessions as a Markov kernel on pairs of folders in one
  repository with content-only history: not found.
- AlphaEvolve's dollar or token cost: not reported in the sections read.
- A sentence in PROV-DM stating outright that attribution is optional for an entity: not found in
  the parts read (see §6 note).
- A `seed` parameter on the current Anthropic Messages API: not re-checked (P4 reports none).
- SHA-1 collision handling and git's SHA-256 transition: not read.
- A text-file CRDT result that preserves two distinct documents (rather than converging
  replicas): not found; Treedoc and Logoot are cited by Shapiro et al. but not read.

## Not read

- Schneider 1990 §4–8 (tolerating faulty output devices, reconfiguration); §1–3 read through a
  damaged two-column extraction.
- Shapiro et al. full-length technical report (RR-7506) and the Treedoc paper.
- PROV-DM §3–6 in full; PROV-O; PROV-CONSTRAINTS.
- SWE-agent appendices beyond A, B.3; OpenHands Table 4 rows (badly extracted).
- AlphaEvolve results sections in detail; DGM appendices other than C.2 and E.1.
- Claude Code "agent teams", "worktrees", Agent SDK cost-tracking pages.
- Lamport 1978 (logical clocks), cited by Schneider.
