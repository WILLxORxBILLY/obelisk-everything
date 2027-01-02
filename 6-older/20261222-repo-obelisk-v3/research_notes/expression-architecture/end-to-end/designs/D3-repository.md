# D3. Repository and software: how v4 runs end to end, on disk and in code

Angle: the repository and its software. One design of the end-to-end pass, 2026-12-01. It designs
the whole system from this angle: what is on disk, in what format, what code runs, when, on what
inputs, what it writes, what it logs, and what checks the one rule. Nothing in obelisk-v4 was
changed, and nothing was committed.

## How to read this

- **(W ref)**: his settled words. Where he answered "yes" to a proposal, it is written "put to him:
  …; Will: yes", and the proposal's words are the agent's, not his.
- **(L ref)**: his lean, hedges kept.
- **(R source)**: research, with whether the source's hypotheses hold here. "RS S1/S2/S3" is the
  strength grade in `game-simulations/RS-what-the-research-suggests.md`.
- **[mine]**: my own design, reasoning or arithmetic.
- **[run]**: something I ran on 2026-12-01 in a throwaway repository in the scratchpad (git 2.50.1).
  Appendix B has the transcript.
- Refs: `W####` is an id in `all-will-words.jsonl`; "turn N" is the 2026-11-25 capsule; `T##` the
  2026-11-26 session; `C##` the 2026-11-26 to 2026-12-01 session; "Report" marks words that survive
  only in obelisk-v3's report.
- Inside his quotes, "…" marks a cut of mine (text on another topic, or words aimed at an agent),
  following the ledgers' cuts. His own dots are kept as he typed them. Spelling, lower case and
  hedges are his.
- Words. "The one rule" is his. Nothing else here is called a rule: the procedures below are
  functions, procedures and checks. "Proved" and "rulings" are not used as labels. v3's technical
  meanings are not used: "expression", "state", "kernel", "system" mean only what he has said in
  the v4 sessions.

**What I read.** In full: obelisk-v4 `README.md` (with its uncommitted edits), `TAGS.md`, the six
folder READMEs and its git log; `RS-what-the-research-suggests.md`; `SPEC-meeting-kernel.md`;
`game-simulations/SYNTHESIS.md`; `system-works-fork/SYNTHESIS.md`;
`tags-cross-relation/SYNTHESIS.md`; `C4-repository-substrate.md`; `R2-repository-and-his-words.md`;
P4 §2 and §6. Of the ledgers: `tooling.md` from 2026-11-25 to the end, including its summary,
tensions and refusals; `one-rule.md`, the v4 sessions; `provenance-part2.md`, his words;
`unit.md`, 2026-11-25 evening to 2026-11-27; `meetings.md`, C45 to C57; `process-part3.md`,
2026-11-25 and 2026-11-26; `purpose.md`, T37 to C57; `tags-logic.md`, the 2026-11-25 capsule.
For the other ledger parts I worked from the verified summaries handed to this pass and from
targeted searches of the ledger files for exact quotes. I read only the heads and headings of
`germs.md`, `conceptual.md`, `formal.md`, `foundational.md` and `works.md`, plus `system.md` §1
to F4. They are the first pass of 2026-11-25, and several of their picks were later refused
("idea" as the first tag; sub-sessions as germs of their own; cases as holdings).

**Sources I fetched or read myself on 2026-12-01.** The installed git 2.50.1 manual:
githooks(5), gitfaq(7) "HOOKS", git-notes(1), git-interpret-trailers(1), git-diff(1) `-M`. The
Claude Code hooks reference (code.claude.com/docs/en/hooks.md). Anthropic's API migration guide
2026-10-21, "Sampling parameters are removed". He et al. (Thinking Machines, 10 Sep 2025),
"Defeating Nondeterminism in LLM Inference". RFC 9562 §5.4 and §5.7. GitHub Docs, "About
protected branches" and "Events that trigger workflows". The paid page-fetch service was out of
credits, so these came by plain download into a fresh scratch folder. Everything else on software
is as lane C4 and lane P4 read it, with their marks.

---

## 0. Findings first

1. **Placement as a function of tags turns the one rule, for moves, into one invariant.** Let
   `P` map a tag configuration to a folder, and check at every commit that every expression sits
   in `P(its tags)`. If an expression's folder changes between two commits, `P` returned
   different values, so its tags differ. Folder moves therefore happen only with a tag change,
   with no separate gate. [mine; argued in §4.2; [run] demo steps 4, 5 and 7]
2. **Where each expression's tags are written is the hinge of the software.** A tag file inside
   the expression folder goes against "nothing in the folders should say anything about the tags"
   (W C04), and it lets the meeting agent read or copy tags as if they were content. If the tags
   live only in a gitignored ledger (W turn 29), no commit can show the tag change the one rule
   names. One arrangement meets all three: tag changes written as structured lines in the step's
   commit message (git trailers), and the ledger as a local, regenerated projection of them. [mine;
   §3.4]
3. **The one rule read at full width cannot be met.** If every commit, PR event and issue event
   had to change a tag: all ten v4 commits so far changed none (no expression exists); GitHub's PR
   and issue events include `edited`, `assigned` and `synchronize`, which carry no label change;
   and every step in which an expression changes ("mutate and evolve", W C46) without a tag flip
   would be refused. §5 gives five exact readings and what each blocks. Which one he means is his question
   to answer; it was put to him at C56 and is unanswered.
4. **Birth needs a filter, not an assumption.** Claude Code exposes the events a birth needs:
   `SessionStart` with `source` = `startup`, `resume`, `clear`, `compact` or `fork`;
   `UserPromptSubmit`; `SubagentStart`. But `UserPromptSubmit` also fires on scheduled tasks,
   background subagent reports and messages from other sessions (R hooks reference). So "a human
   writing a prompt for an LLM call" (W W2823) has to be recognised by the tool, not inferred from
   the event alone. [§6]
5. **Determinism lives in the record, not in the model.** On the current Anthropic API, a request
   that sends `temperature` returns a 400 error and sampling runs at the default 1.0 (R migration
   guide 2026-10-21). The vendors say identical inputs can give different outputs. A hosted model
   call is therefore an outside query, so its full output is stored, and replay reads it from the
   store and never calls the model again (R Fowler 2005; Schneider 1990; RS carrier, S2). Local
   scoring repeats bit for bit only with batch-invariant kernels: without them, 1,000 temperature-0
   completions gave 80 distinct texts; with them, all 1,000 were identical (R He et al. 2025).
   [§9]
6. **Grade in bits, raw.** If each side's grade is the log score of the same outcome, the
   difference of the two grades is a log Bayes factor in bits. Do not normalise it: the
   normalised gain of the earlier draft spec has Gneiting–Raftery's skill-score form, which they
   call "generally improper" (RS grading, S1, checked against the journal). [§8.5]
7. **The redesign's purpose and an unshaped target pull against each other.** The purpose is that
   the next agent knows good work exists (W turn 27; turn 56 item 11). The sources require that the
   thing predicted not be shaped by the predictors (RS target, S2). If the target is the next
   arriving expression, the session that writes it has read the ledger and the expressions, which
   is the shaping the sources warn of. An owner-posed target sealed by commit–reveal is unknown to
   both sides, fixed before the meeting, and used once. [§8.3]
8. **Markov at two scales.** The kernel: one meeting is one step, a function of the two contents
   and the target (W C49). The repository: a time-inhomogeneous Markov chain driven from outside
   by births, operator targets and changes to the basis. Meetings on disjoint pairs commute, so a
   matching of pairs can run in parallel and give the same tree (R Schneider §3; Shapiro Def. 2.6;
   C4 F9). Drawing a whole matching at once changes the pair-draw law, not the kernel. [§10]
9. **Nothing can run until at least one tag can change.** No tag has a criterion or test (W, v4
   README Open). An expression with no tags shares a tag with nobody, so it never meets, and with
   no tags it never leaves `germs/`. The first thing that can move is a within-expression test of
   a `germs/` tag, which matches where he put those tags: "right now we are talking about
   within-expression simulation" (W T13). [§7]
10. **Three tiers of record.** A log ref holds every step, including meetings that change nothing.
    `main` holds every change of state. The ledger's event view (and PRs, if a remote is added)
    holds only tag changes. This gives "the status can be deduced from the tagging schema" (W turn
    45) a precise reading, and keeps content-only evolution on record without letting it register.
    [mine; §5.5]
11. **What to build first** is the substrate tool, run against fixtures, with no model calls and no
    change to v4's tracked tree: IDs, birth, the tag record, placement, the checks, and a replay
    that verifies. That is about 600 lines of stdlib Python and one working session. A real
    meeting is the second build. [§15]

---

## 1. What his words fix: the requirements the software must meet

Only these constrain the software. Everything else in this document is a fork or mine.

| # | Requirement | His words | Grade |
|---|---|---|---|
| Q1 | The unit is an expression; there is one type of expression. | "let's consider each "idea" actually an expression. expression is the unit of activation in the system" (W2822); "there is only one type of expression." (T01) | W |
| Q2 | One folder per expression, flat below the area folders. | "one for each "thing" -- "thing" being something that is tagged, definitionally" (turn 37); "an expression folder's placement" (C04) | W |
| Q3 | Single expressions live only in `germs/` to `foundational/`. | "the expressions as singular units never live anywhere besides the folders from germs to foundational. this is good and right." (C12) | W |
| Q4 | A permanent ID that is not the path; no shared code inside an expression. | Put to him: "An idea needs a permanent ID that isn't its path." and "Shared code must not live inside ideas."; Will: "agree with 1 and 2" (turn 55) | W |
| Q5 | Tags decide placement, and an expression can move. | "the idea itself can move between conceptual formal and foundational" (turn 54); "THE TAGS" (turn 55); item 4 "unequivocally true" (turn 56) | W |
| Q6 | Two or three tags per folder; one tag alone moves nothing. | "what do you propose the tags are? 2-3 for each folder" (T04); "i said there are 2-3 tags per folder. why would you then say that one tag alone moves an expression into a folder?" (T11) | W |
| Q7 | Nothing in the folders says anything about tags; one repo-wide directory says what tags are, mean and permit. | C04 (W2915) | W |
| Q8 | Tags get no folders. | "absolutely not. i do not believe anywhere that we settled that tags get a folder." (W2895) | W |
| Q9 | Tags are not a timely status, and change only through simulation, at two levels. | "tags are not a timely status. they are fundamental. the changing nature of them within a system only has to do with simulating them against the system itself, that is simulation on both levels." (T13) | W |
| Q10 | Status is computed from tags; no live/archive folders. | "do away with live and archive. the status can be deduced from the tagging schema" (turn 45) | W |
| Q11 | The one rule. | "there's a tag schema for PRs and issues. no issue happens or PR event without a tag changing. that's the only rule." and "the rule is that nothing moves without at least one change in tag configuration so to speak" (turn 27, "spitballing"); put to him: "No PR, issue or commit happens without a tag configuration changing."; Will: "unequivocally true" (turn 56) | W, scope open |
| Q12 | Each expression starts with a new session, begun by a human prompt; one agent per expression; the dyad is human-LLM. | W2823 | W ("then consider" framing kept) |
| Q13 | A subagent is simulation within one expression, never an expression. | "subagent would be this, the latter, the within unit simulation" (Report, Fork 1); "fork 1 is right." (T02) | W (secondhand) |
| Q14 | Two expressions meet when they share at least one tag; tags decide who meets, not what is fought over. | "yes, share at least one" (C45); "ok yeah i can get behind this" (C43) | W |
| Q15 | They stay two; each may change. | "Yes I would say that they always stay two. Which is not to say that each individual expression doesn't mutate and evolve" (C46) | W |
| Q16 | What crosses carries no mark of origin; the receiver holds it as its own. | Put to him: Levin's "no metadata ... marking its origin"; Will: "this is crucial. yes." (C47) | W (his yes was to the bullet) |
| Q17 | Markov; one meeting is one step, depending only on the juxtaposition. | "importantly i want this to be treated like a markov process" (C47); put to him: "one meeting of two expressions is one step, and what each expresses afterward depends only on that juxtaposition"; Will: "yes" (C49) | W |
| Q18 | State goes with the unit. | "if the unit is expression then state is confined to literally what that expression expresses. if the unit is a kernel where the two expressions meet and compete, the state is that juxtaposition so to speak. if the unit is a work, the state is such as well." (C48, "to my mind") | W |
| Q19 | No expression adjudicates another. | "expressions don't impose their adjudication on other expressions." (T01) | W |
| Q20 | No single person gates. | "no. this must go." (turn 29, to a canon tag only he could set) | W |
| Q21 | `system/` is the basis; `works/` holds the constructions. | C12 | W |
| Q22 | A ledger: one line per thing, its tags and where it lives; gitignored "or whatever". | Put to him: "One ledger file in the repo, with one line per thing: its tags and where it lives."; Will: "absolutely yes 100%. i want this to also be git ignored or whatever and be treated the same as wills words." (turn 29) | W; folder not settled (W2900) |
| Q23 | v4 on disk holds what is settled, no more and no less. | "MAKE V4 FOLDER COMPATIBLE WITH WHAT WE SETTLED. NO MORE NO LESS." (W2899); "WE HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION." (W2900) | W |
| Q24 | No quotes in the eventual repository. | "in the eventual state of the repo it would be … to have any quotes anywhere. like zero quotes anywhere. it's fine for now while we're building" (C05) | W |
| Q25 | The architecture is not shaped around Lean. | "we shouldn't optimize the architecture around the demands and constraints and meaning of a Lean proof" (T44) | W |
| Q26 | Why: the next agent knows good work exists. | "invariably the next agent i talk to doesn't even know it exists" (turn 27); item 11 "unequivocally true" (turn 56) | W |
| Q27 | A clean deterministic map of folders. | "i just think there needs to be a clean deterministic way to map these folders" (turn 45) | L ("i just think") |
| Q28 | A third thing both predict, each on its own terms; gradable. | C51 | L |
| Q29 | The operator as "the arbiter of determinism"; a goal as the standard of grading. | C52 ("I believe") | L |
| Q30 | A source of determinism "in and outside the system". | C53 ("Just presume") | L |
| Q31 | Simulations are how tags are "earned, kept, adjudicated, etc."; expressions "naturally evolve". | queued message, 2026-11-27 05:28:29 | W, as the premise of a research pass |
| Q32 | It is computer science, end to end. | "THIS IS FUCKING COMPUTERSCIENCE" (C55); "take it end to end and figure out how it will all work together" (C57) | W |

Open in his words, and so open here: who judges (T01, parked); what a meeting changes; who
carries out a meeting ("i really am not sure", C50); what is predicted and where it comes from
(C54, C57); every tag's criterion; which assortments permit which placement (C28, a question);
what `system/` and `works/` hold; whether a work is an expression (C10, unanswered); the ID
scheme; what the whole is for (T49; "idk", C07); milieu/ (C41); "what is the unit of war?" (C41).

---

## 2. Where his words conflict, or cannot be met as stated

Stated plainly. The later word governs where he has given one; where he has not, the conflict
stays open and the software has to carry it as a switch.

- **K1. The one rule at full width cannot be met.** Every commit, PR event and issue event
  changing a tag would forbid commits to `README.md`, `TAGS.md` or any tool. All ten v4 commits
  changed no tag. On a forge it would forbid edits, assignments and pushes to an open PR, since
  GitHub emits `edited`, `assigned`, `synchronize` and more as PR events, and `edited`,
  `assigned`, `milestoned` and more as issue events, none carrying a label change (R GitHub Docs,
  "Events that trigger workflows"). §5 gives readings that can be met.
- **K2. The one rule against "mutate and evolve".** Read on content, a step that changes what an
  expression expresses but flips no tag cannot be committed. That contradicts C46 unless such steps
  are recorded below the registered tier. Put to him at C56; unanswered.
- **K3. A gitignored ledger against checking the one rule.** If the only record of tags is a file git
  ignores (turn 29), no commit or PR can show the tag change the one rule names (turns 27, 56).
  This was never put to him (tooling ledger, Tension 5).
- **K4. "Nothing in the folders should say anything about the tags" (C04) against a tag file
  inside the expression folder.** The simplest git design, a `tags` file in each folder (C4 F1,
  [mine] there), breaks C04 as worded.
- **K5. "zero quotes anywhere" (C05) against keeping his words "never ever be edited" at the
  system level (turn 40, an idea since W2900).** If his words live in the tracked repository,
  quotes are there.
- **K6. "No mark of origin" (C47) against git, and against the purpose.** Git commits record
  author, time and parents (R Pro Git, via C4 §1.3). Retrieval and handoff need lineage ("index
  both to the context that existed prior to you", T50). Separating the layers resolves it: content
  carries no origin; history does (§9.5). Whether "no mark of origin" reaches history is open
  (provenance ledger, Open).
- **K7. "every session started gets this treatment" (W2823) against Fork 1's record.** The report
  records the decision as "A session the LLM half opens by itself is never a new expression, and a
  branch of an expression never becomes its own expression" (agent's wording, secondhand). Sessions
  he starts from agent-written boot prompts, resumed sessions, forked sessions and `/clear` are each
  a case the software must classify (§6.2).
- **K8. Determinism words against the vendors.** "on some level there needs to be a lot more
  determinism" (turn 27) and agents as "a vessel of information and deterministic execution"
  (05:28:29), against "Even with temperature set to 0, the results will not be fully
  deterministic" (R Anthropic glossary, via P4 §6) and sampling fixed at temperature 1.0 on the
  2026-10-21 API (R migration guide). The model cannot be made deterministic; the record can (§9).
- **K9. "rules do not exist" (C09) against the one rule.** The agent read C09 as about things that
  rule (C10 agent text); he never confirmed it. The software needs the one rule, so it is kept here
  as his, with this flag.
- **K10. No gate (turn 29) against the operator as arbiter (C52).** In software the operator can
  set the basis and the targets (direction) without approving any step (gate). Whether that is what
  he means is unanswered; the agent put the distinction at C53 and he answered "Just presume …".
- **K11. `works/` as shared code against `works/` as constructions.** "so for shared code and
  scripts and runtimes etc, i do agree that should be own folder" (turn 46), named "works" (turn
  48), and "That's already handled by `works/`" accepted at turn 55; against "works/ the folder is
  where the constructions live" (C12). Code that runs the process, and code that constructions use,
  need a home; §11 proposes one split, and it is mine.
- **K12. Any software needs a home, and `system/` has no folders.** "WHY DOES SYSTEM/ HAVE FOLDERS?
  … WE DO NOT HAVE A SETTLE CONFIGURATION." (W2900). Everything in §3 that names a path inside
  `system/` or `works/` is a proposal for his word, not something to put on disk.
- **K13. Tags change only through simulation (T13) against a slash command that makes a thing
  "tag-worthy" (turn 27; item 5, turn 56).** A command cannot set a tag directly. It can start a
  within-expression simulation that tests one (§7.3). The first tag is now `heritable`, not
  "tag-worthy" (T09, T10).
- **K14. The human in every expression against meetings that run on their own.** "the dyad is
  human-LLM" (W2823), against "the system itself evolves naturally" (C53). In a meeting run without
  him, each expression's agent can only be its LLM half, acting in a sub-session, which Fork 1
  places inside the expression (§8.9).
- **K15. `germs/` as "the pre-tag folder" (W2822) against `germs/` having three tags (TAGS.md, from
  T09 to T40).** Under every placement function in §4, `germs/` is the default for an expression
  that holds no complete set, so it is also where the untagged sit.
- **K16. The purpose against an unshaped target.** Finding 7. Every new session is meant to know
  what exists (turn 27), and the sources need targets the predictors did not shape (RS target).

---

## 3. Objects, formats and the tree on disk

### 3.1 Notation

- `T` a git tree (a snapshot of the whole repository); `O` the object store. A tree's hash depends
  only on the names, modes and contents beneath it (R Pro Git "Git Objects", via C4 §1.2; [run]
  C4 §1.6 and Appendix B step 6).
- Tags, in his numbering (T38, T42, C28 number them): 1 `heritable`, 2 `irreducible`, 3
  `teleonomic`, 4 `coherent`, 5 `falsifiable`, 6 `indexable`, 7 `parameterizable`, 8
  `corrigible`, 9 `localizable`, 10 `covariant`, 11 `coaxial`, 12 `chiral` (W, TAGS.md).
- A **tag configuration** of one expression is a 12-bit mask `τ`, with bit `k−1` set when it
  holds tag `k`. It is written as three lower-case hex digits: `000` (none) to `fff` (all).
  [mine] The order follows his numbering, not the TAGS.md grid rows, which put `irreducible` above
  `heritable` (tags-names ledger, Tension "Number vs row in germs/").
- Folder sets: `S_germs = {1,2,3}` = `007`; `S_conceptual = {4,5,6}` = `038`; `S_formal = {7,8,9}`
  = `1c0`; `S_foundational = {10,11,12}` = `e00` (W, TAGS.md columns).
- The **areas**, in order: `germs < conceptual < formal < foundational`. "it is just conceptual to
  formal to foundational" (turn 38); `germs/` first (W2822; C12).
- The **repository tag configuration** is the map from expression ID to mask. "A change in tag
  configuration" (Q11) is then [mine]: some expression's mask differs, or an ID is added.

### 3.2 The tree

```
obelisk-v4/
  README.md          the design (quotes are scaffolding: C05)
  TAGS.md            the one repo-wide tag directory (C04); name and form are the agent's choice
  germs/README.md    (W) every area root keeps a README that says nothing about tags
  germs/<id>/        one folder per expression (W turn 37, C04); nothing else under an area
  conceptual/<id>/
  formal/<id>/
  foundational/<id>/
  system/README.md   the basis (W C12); contents not settled (W2900)
  works/README.md    the constructions (W C12); contents not settled
```

That is all that is settled. Everything below in this section is a proposal: the formats each
mechanism needs, with forks. None of it should go on disk before he settles it (Q23).

Outside the tracked tree, so not "in the folders" (Q7) and not a configuration of v4 (Q23):

```
.git/v4/ledger.tsv           the ledger: a regenerated projection (§3.4); git never tracks .git/
.git/v4/sessions/<session-id> -> <expression-id>, the runtime binding (§6)
.git/v4/locks/<expression-id> present while a session or meeting holds the expression (§8.2)
.git/hooks/reference-transaction  the local check (§5.4)
refs/v4/log                  the step log: an append-only commit chain outside main (§9.2)
```

[mine] Git keeps hooks and its own data under `$GIT_DIR`, and stores refs other than branches
without checking them out (R githooks(5) SYNOPSIS: "$GIT_DIR/hooks/* (or `git config
core.hooksPath`/*)"; Pro Git "Git References", via C4 §1.4). With worktrees, the shared directory
is `git rev-parse --git-common-dir`. Putting the ledger there makes it local and untracked without
a `.gitignore` line. It is "git ignored or whatever" (turn 29) by construction.

### 3.3 One expression folder

**Definition.** An expression folder is a directory `A/<id>/` with `A` one of the four areas and
`<id>` the expression's permanent ID. Its content `c_e` is the git tree at that path: the files the
expression's agent wrote (W2823: "the dyadic evolution of the expression"). Its state is that
content: "state is confined to literally what that expression expresses" (W C48).

**What is inside** [mine]: any files the dyad writes (text, code, data, proofs). Nothing is
required inside. A germ may be empty or nearly so: "there are sessions that don't reach an idea
ever" (W T06). One convention is needed for citing it to him: the first `#` heading of the first
Markdown file, in path order, is its **title**. It is the semantic label tools use when they name
the expression to him ("when you cite them to me ever, for each one to go by a semantic label not a
number", W0089). The title is content: it can change, and it is never the ID.

**What is never inside**, with grounds:

| Never inside | Why | Grade |
|---|---|---|
| Its tags, or any tag word as a status | C04; T13 | W |
| Its own ID or area as data | the path carries them; the ID is not content [mine]; area is a function of tags (Q5) | mine on W |
| Another expression's ID or path | "no mark of origin" (C47), at the identifier level | mine on W |
| Shared code imported by anything outside it | turn 55 | W |
| Subfolders prescribed by the system | "the same 8-10 folders" was dropped at turn 45; label folders were removed as unsettled (W2900) | W |
| The session transcript | it holds his raw words, and "zero quotes anywhere" (C05) [mine] | mine on W |

**What cannot be enforced.** "No mark of origin" can be checked only for identifiers: the other
side's ID, its path, an explicit "from expression …". Stripping identifiers does not remove a
producer's marks from text: language models tell their own text from others' with "non-trivial
accuracy" (Panickssery et al. 2024), and in compression distance "the translator superimposes his
characteristics on the texts" (Cilibrasi–Vitányi 2005 §5.3) (RS crossing, S2). So the receiver can hold the material as its
own in the sense that nothing labels it, not in the sense that it carries no trace.

### 3.4 Where each expression's tags are recorded (fork F1)

Requirements: the one rule must be checkable on events (Q11); nothing in the folders about tags
(Q7); the ledger gitignored "or whatever" (Q22); tags change only through simulation (Q9); the
meeting kernel reads content, not attributes (Q17, Q18).

| Option | What it is | For | Against |
|---|---|---|---|
| **A. A file in the folder** | `A/<id>/tags` holding the mask (C4 F1) | a tag change changes the folder's tree hash; diffs show it | breaks C04 as worded (K4); the change agent can read and rewrite it unless fenced; tags become part of what the kernel reads |
| **B. Commit trailers, ledger as projection** | each step commit ends with `V4-Tags: <id>=<hhh>` lines; the present masks are the fold of these lines along `main`; `.git/v4/ledger.tsv` is regenerated from them | nothing in any folder (C04); the ledger is local and regenerated (turn 29); every tag change is in history and checkable (turns 27, 56); no expression's agent can touch tags, since only the executor writes commit messages | reading present tags needs a fold over history (cached in the ledger); rewriting history (rebase, squash) rewrites the record, though every hash after it changes, so it shows |
| **C. A tracked root ledger file** | e.g. `LEDGER.tsv` at the root | visible; one diff shows the change | against turn 29's "git ignored"; a new root file (Q23); every step writes the same file, so disjoint meetings no longer touch disjoint paths, and parallel steps conflict (against C4 F9) |
| **D. Git notes** | masks as notes on step commits | not in the tree or the message; notes are added "without touching the objects themselves" (R git-notes(1)) | a note can be rewritten after the fact; notes live on their own ref (`refs/notes/commits` by default), which ordinary clones and pushes do not carry unless configured [mine, from the manual's default ref] |

**Pick [mine]: B.** It is the only option that meets Q7, Q11 and Q22 together, and it keeps tags
out of everything the meeting agent reads.

**Format** [mine]. Trailers are "trailer lines that look similar to RFC 822 e-mail headers, at the
end of the otherwise free-form part of a commit message", parsed by `git interpret-trailers
--parse` (R git-interpret-trailers(1); [run] Appendix B step 10). One line per expression whose
mask the step sets, birth included:

```
V4-Tags: e3m8kq0vx7tda=039
```

**Fold.** `τ(e, c)` = the value in the last `V4-Tags` line for `e` on the first-parent chain from
the root to commit `c`; `000` if none. Only commits of kind `birth`, `within` or `meet` may carry
`V4-Tags` (§5.4 check C4).

**Ledger line** (`.git/v4/ledger.tsv`, sorted by ID, tab-separated):

```
id  mask  tags  area  title  last-step  last-tag-step
e3m8kq0vx7tda  039  heritable,coherent,falsifiable,indexable  conceptual  <title>  9  9
```

"area" in the ledger is computed, never read from a stored status (Q10). The ledger is what
`SessionStart` gives each new session (§6.4). That is the turn-27 purpose in mechanism: the next
agent is told what exists.

### 3.5 IDs (fork F4)

Requirements: permanent; not the path (Q4); unchanged when content changes (Q15, "mutate and
evolve"), so not a hash of current content; made without coordination (several sessions start at
once). His remarks bear on readability: he objected to hash ids he could not place (W1849, W1851)
and wants semantic labels when things are cited to him (W0089).

| Option | Form | For | Against |
|---|---|---|---|
| I1 random | `e` + 12 Crockford base32 characters, 60 random bits; RFC 9562's version 4 is the standard form of a random ID ("generating UUIDs from truly random or pseudorandom numbers", §5.4) | carries nothing: no time, no session, no author | unreadable, so a title is needed beside it |
| I2 time-ordered | UUIDv7 or ULID: "a time-ordered value field derived from … the Unix Epoch timestamp" (RFC 9562 §5.7) | sorts by birth | carries the birth time inside the ID, a mark of origin |
| I3 session id | the id of the session that started it | one-to-one with W2823's "each expression starts out with a new session" | carries origin; ID formats differ by tool; transcripts it points to have been wiped before |
| I4 slug plus suffix | e.g. `heritable-memory-k3f9` | readable | the slug goes stale as content changes, and it is content in the path |
| I5 sequential | `E0001` | short | needs a central counter, so concurrent births collide; it is "a number" to cite (W0089) |

**Pick [mine]: I1**, with the folder name equal to the ID and the title as the label tools show
him. Collisions: with `n` expressions, the chance of any collision is at most `n²/2⁶¹`, about
4×10⁻⁷ at a million expressions (birthday bound) [mine]. The session that started an expression is
recorded once, in its birth commit's history (§6.3), not in the ID.

Why an explicit ID is needed at all: git does not record that a folder moved. It infers renames by
similarity: `-M90%` "means Git should consider a delete/add pair to be a rename if more than 90% of
the file hasn't changed" (R git-diff(1)). A move with heavy edits would read as a deletion plus a
birth. With the ID as the folder name, a move changes only the parent folder, and identity is
exact. [run] Appendix B step 6: the expression's subtree hash was identical before and after its
move, `bc753e8…`. Content identity survives moves but not edits, so it cannot be the ID.

### 3.6 `TAGS.md`: what software needs from it

C04 makes it the one place for "what the tags are and what they mean and what certain assortments
of tags permit for an expression folder's placement". Software needs three exact items from it,
whatever its prose says [mine]:

1. The twelve names in his order (§3.1).
2. The four folder sets.
3. The placement function `P` (§4), as one named choice. Today it is "Open. No assortment is
   settled."

And, once he gives them, each tag's criterion and the procedure that tests it (§7). C05's "zero
quotes anywhere" means the eventual `TAGS.md` states these without his words. The quotes stay only
while the design is being built.

### 3.7 What else must exist, and where (forks F13, F14, F18)

| Thing | Options | Pick [mine] |
|---|---|---|
| The tool and executor code | `system/` (the basis: turn 32 put "tools" there); `works/` (turn 46 to 48: "shared code and scripts and runtimes"); outside the repository | **Outside, for now.** Build 0 runs against v4 and fixtures without adding a file to v4's tracked tree, so it satisfies Q23 until he places it. Later, §11.2 |
| The step log | in `main`'s tree (needs a folder: W2900); in commit messages only (too large); on its own ref `refs/v4/log` | **Its own ref**: content-addressed objects, no folder in any tracked tree |
| The ledger | tracked file; `system/ledger/` (approved at turn 52, removed by W2900); `.git/v4/` | **`.git/v4/`** (§3.2) |
| His words | `system/` (turn 32, turn 40; ideas); an archive outside the tracked tree, like v3's ignored `inbox/` with its lookup tool (turn 2: "i want it to be retrievable when there is agent ambiguity"); nowhere | **Outside the tracked tree**, which is the one place that satisfies both "never ever be edited" (turn 40) and "zero quotes anywhere" (C05) |
| Session transcripts | in the expression; outside, keyed by session id | **Outside**, keyed by the session id in the birth commit |

---

## 4. Placement: how tags decide where an expression sits

### 4.1 The function (fork F2)

`P : {0,1}¹² → {germs, conceptual, formal, foundational}`. Requirements: a function, so the map is
deterministic (L turn 45); one tag alone moves nothing (W T11); it can move both ways (W turn 54);
`germs/` is where expressions start (W2822, W2823). His question on the matrix is unanswered:
"how specifically should we treat the matrix? if not overtly designed to be a "one is a
prerequisite for the next", like where an expression could just have tag 8 and 5, only those, …
each 3-tag permissions of folders are permissions unto themselves" (C28). A probe of the agent's on
placement was refused: "i didnt ask for your system design probes. i'm asking about the tags."
(C29). So these are options for him, defined exactly.

| Option | Definition | Fits | Strains |
|---|---|---|---|
| **P1 highest complete set** | `P1(τ)` = the last area `A` in order with `S_A ⊆ τ`; `germs` if none | C28 ("permissions unto themselves", no prerequisites); T11 (a full set, never one tag); turn 39 ("collect all of the tags. in whatever order") | the `germs/` set never changes placement; it only gates meetings |
| **P2 ladder** | the last `A` such that `S_B ⊆ τ` for every `B ≤ A` | turn 37 ("just starts as a germ and goes through each house and process") | C28's lean against prerequisites |
| **P3 two of three** | the last `A` such that `τ` holds at least two of the three tags in `S_A`; `germs` if none | reads "2-3 tags per folder" (T04) as a threshold; T11 (never one tag) | "each 3-tag permissions" (C28) names the full set |

Tie-breaks: none are needed, since each option picks the last area in order. An option that let an
expression with two complete sets choose would not be a function, so it would not be "a clean
deterministic way to map these folders" (turn 45). C28's "tag 8 and 5, only those" sits in
`germs/` under all three options.

**Pick [mine]: P1.** It is the only one that keeps both C28's lean and T11. It is a function of the
mask alone, so placement is Markov in the expression's own tags.

### 4.2 The consequence: moves need no separate gate

**Claim** [mine]. Suppose that at every commit `c` on `main`, every expression `e` satisfies
`area_c(e) = P(τ(e, c))`. Then for consecutive commits `c → c′`, if `area_c(e) ≠ area_c′(e)` then
`P(τ(e,c)) ≠ P(τ(e,c′))`, hence `τ(e,c) ≠ τ(e,c′)`. Every folder move happens in a commit that
changes that expression's tag configuration. This is the one rule for moves, and it needs no gate.

What the invariant leaves to other checks: deletion of a folder (§5.4 C1); placement outside the
four areas (C1); a tag change written outside a simulation step (C4).

[run] Appendix B: a move to `conceptual/` with no tag change was refused (step 4). The same move
with `V4-Tags: a1=038` passed (step 5). A move to `formal/` was refused even under `git commit
--no-verify` (step 7).

### 4.3 Moving mechanics

When a step's new mask gives `P(τ′) ≠ P(τ)`, the executor runs `git mv A/<id> A′/<id>` in the same
commit as the `V4-Tags` line. Losing a set moves the expression back the same way. The idea that "an
idea that loses a tag moves back the same way" was the agent's at turn 55; he answered only "THE
TAGS". Under P1 an expression can return to `germs/`; C12 counts `germs/` among the folders where
expressions live; turn 54 named only the other three.

---

## 5. The one rule in software

### 5.1 Five exact readings (fork F3)

| Reading | Exact statement on `main` | What it refuses | Grounds |
|---|---|---|---|
| **S1 every event** | every commit, PR event and issue event changes the repository tag configuration | design and tool commits; content-only steps; most forge events (K1) | literal turn 27 plus item 6 |
| **S2 moves** | no expression changes folder unless its mask changes (§4.2) | moves without tag change only | "nothing moves without at least one change in tag configuration" (turn 27) |
| **S3 content** | no commit changes an expression's content unless that expression's mask changes | all evolution without a tag flip: every session that writes but earns nothing leaves no committed trace | turn 27 read on content; K2 |
| **S4 registration** | content steps are committed; only tag-changing steps register: the ledger's event view, and PRs or issues if a remote exists | nothing on `main`; refuses events in the registered tier | "you just have to cross tag change worthy threshold of "thing" before it can be said to have been "handled"" (turn 27) |
| **S5 propagation** | each expression's content evolves on its own branch; its branch merges into `main` only in a commit that changes its mask; a PR is exactly such a merge | nothing is lost; the shared present moves only on tag changes | turn 27's "no issue happens or PR event without a tag changing", in forge terms |

[run] Appendix B: under S3 a content-only edit was refused (step 3); under S2 it passed (step 2).

What the sources say on a filter of this kind (RS, the section on the one rule, S2; no source
tests the one rule as such):
acceptance gates that are too strict stall change, and keeping changes neutral to the measured
property matters. Wolfram (2024) accepts a mutation when the lifetime is "longer or equal"; Soros,
Cheney and Stanley (2016) find outcomes "between complete stagnation (both with extreme strictness
or complete relaxation) and orderly divergence". In Markov-chain sources a step that changes
nothing is an ordinary step, a self-loop: "there is a null transition (q1, q2) → (q1, q2) if no
others are specified" (Aspnes–Ruppert 2009, via C2). The hypotheses hold only in part: those are
search processes with a fitness measure, and he has none yet.

**Pick [mine]: S2 as the invariant on `main`, plus S4 for registration.** S1 cannot be met (K1).
S3 discards the work of every session that earns no tag. S5 is the most literal reading of the
forge sentence, but the system's state then lives on many branches. Under S2+S4 the trajectory is
one linear history (§9). **His answer to C56 decides this; nothing here should be built as settled
before it.**

### 5.2 What counts as a change

[mine] `Δ(c) = {e : τ(e,c) ≠ τ(e, parent(c))} ∪ {e : e born in c}`. A commit "changes the tag
configuration" when `Δ(c) ≠ ∅`. Births count, since the map gains an entry with mask `000`. Under
S2+S4 a step registers when `Δ ≠ ∅`.

### 5.3 Events, PRs, issues

v4 has no remote, so it has no PRs or issues (tooling ledger, Open 1). Whether it gets GitHub and
GitLab is undecided; he wanted v3 on both (turn 4) and does not want GitHub "to be a loadbearing
part of the workflow" (W0093). If a remote is added [mine]:

- **PR**: one session's step commits proposed to `main`. Under S4, a PR is opened only for a batch
  that registers (`Δ ≠ ∅`); content-only steps travel without PR events. Under S5, a PR is the
  expression branch's merge.
- **Labels**: twelve labels, one per tag, mirroring the masks of the expressions the PR touches.
  GitHub emits `labeled` and `unlabeled` activity on PRs and issues (R "Events that trigger
  workflows"), so a mirror can be audited.
- **Required check**: "After enabling required status checks, all required status checks must
  pass before collaborators can merge changes into the protected branch" (R GitHub, "About
  protected branches"). The check is `v4 check` (§5.4).
- **Issues**: no clean mapping. One option [mine]: an operator target (§8.3) is an issue, opened
  when posted and closed when graded. Under S1 that would need a tag change at posting, which
  nothing supplies. A second option is no issues at all.

### 5.4 The checks, and where they run

`v4 check <commit>` verifies [mine]:

| Check | Statement | Serves |
|---|---|---|
| C1 layout | every directory directly under the four areas is an expression folder named by an ID; nothing named like an ID exists elsewhere; no expression folder disappears from `main` | Q2, Q3 |
| C2 unique | no ID appears in two areas | Q4 |
| C3 placement | every expression sits in `P(τ)` | Q5, Q11 (S2) |
| C4 provenance of tags | `V4-Tags` lines appear only in commits of kind `birth`, `within` or `meet`, each with a `V4-Log` entry recording the simulation that produced them | Q9 |
| C5 birth | adds exactly one folder, in `germs/`, mask `000`, with a session id recorded | Q12 |
| C6 meet | changes at most the two folders named in `V4-Pair`, creates and deletes none; the two shared a tag at the parent; neither new content contains the other's ID or path | Q14, Q15, Q16 |
| C7 log | the `V4-Log` entry matches the trailers; replaying its deterministic parts (§9.3) reproduces them | Q17 |
| C8 scope switch | optional: S1 or S3 (off by default) | Q11, readings |

Where it runs, and what each place can and cannot stop:

1. **Local `reference-transaction` hook.** It "is invoked by any Git command that performs
   reference updates", and "In the "prepared" state, a non-zero exit status will cause the
   transaction to be aborted" (R githooks(5)). [run] It refused bad updates of `main` from `git
   commit` and from `git commit --no-verify` (Appendix B, steps 3, 4 and 7). It did not run when
   hooks were turned off with `-c core.hooksPath=/dev/null` (step 8). The git FAQ says local hooks
   are not policy: "a user can bypass these hooks with --no-verify without being noticed (among
   various other ways)" (R gitfaq(7), HOOKS).
2. **The executor as the only writer of `main`.** It checks, then advances `main` with a
   compare-and-swap: `git update-ref` "after verifying that the current value of the <ref> matches
   <old-oid>" (R git-update-ref, via C4 §1.4). If `main` moved meanwhile, it re-checks.
3. **A full audit.** `v4 check --all` runs C1 to C7 on every commit of `main`. It is the only
   backstop that catches a bypass after the fact. [run] Step 9: the audit flagged the commit made
   with hooks off.
4. **Server side, if a remote is added.** "The only safe place to make these changes is on the
   remote repository (i.e., the Git server), usually in the pre-receive hook or in a continuous
   integration (CI) system" (R gitfaq(7)). For a self-hosted remote, `pre-receive`: "If the hook
   exits with non-zero status, none of the refs will be updated" (R githooks(5)). On GitHub or
   GitLab, a required status check.

None of these is a person gating (Q20): every check is mechanical, and nobody approves a step.

### 5.5 Three tiers of record

[mine] Every step goes to `refs/v4/log`, including meetings that change nothing (self-loops). A
step that changes the tree also goes to `main`. A step with `Δ ≠ ∅` also goes to the ledger's
event view, and to PRs and labels if a remote exists. So "status" (Q10) is always computed from
masks, never stored. The step index counts every step, which a Markov reading needs: a step that
changes nothing is still a step (RS, the section on the one rule; Aspnes–Ruppert).

---

## 6. How an expression comes into being

### 6.1 The birth procedure (fork F5)

**Trigger** [mine on W2823]. The first human-typed prompt of a new top-level session.

Claude Code gives, per session, `session_id`, `transcript_path`, `cwd`, and on `SessionStart` a
`source` of `"startup"`, `"resume"`, `"clear"`, `"compact"` or `"fork"` (R hooks reference,
"SessionStart input"). `UserPromptSubmit` carries the `prompt`. But it also fires on "A
session-scoped scheduled task firing, including a `/loop` iteration", on "A background subagent
reporting back to the session that started it" and on "A message another session sends to your
main conversation" (R hooks reference, "UserPromptSubmit"). The birth hook therefore fires on the
first `UserPromptSubmit` of a session whose `SessionStart` source was `startup` or `clear`, and
excludes those three non-human sources. A session that is opened and closed with no prompt makes
nothing: "it will always start with a human writing a prompt for an LLM call" (W2823).

**Classification of sessions**:

| Session | Expression | Grounds |
|---|---|---|
| new top-level session, first human prompt | **new** expression | W2823 "every session started gets this treatment" |
| `resume`, `compact` | same expression | not a new start |
| `fork` (`--fork-session`, `/fork`, `/branch`) | same expression | Report, Fork 1 record: "a branch of an expression never becomes its own expression" (agent's wording) |
| `clear` | new expression (pick [mine]) | a new session the human starts; open |
| subagent (`SubagentStart`) | none; inside its parent's | W Fork 1 "subagent would be this, the latter, the within unit simulation"; T02 |
| executor's headless runs (`claude -p`) | none; inside the expression it serves | Fork 1 record: "A session the LLM half opens by itself is never a new expression" |
| session he starts by pasting an agent-written boot prompt | new expression, since a human sent it (pick [mine]) | K7; open |
| sessions in other tools (Codex, Cursor) | the same, if the tool has equivalent hooks; otherwise births are made by hand with `v4 birth` [mine] | open |

**Write** (executor, one commit on `main`):

```
birth

V4-Step: <n>
V4-Kind: birth
V4-Tags: <id>=000
V4-Session: <session-id>
V4-Log: <log-commit>
```

The folder is `germs/<id>/`, empty until the session writes, with `P1(000) = germs`. The session id
is in history, not in content (§9.5). The runtime binding goes to `.git/v4/sessions/<session-id>`.

### 6.2 Can a new session work on an existing expression? (fork F6)

Read literally, W2823 says every new session is a new expression, so a new session is never the
agent of an older one. Then the only ways an existing expression changes are its own session line
(resume, fork, compact), sub-sessions it opens, and meetings. New sessions are new variants, and
they reach existing ones by meeting them.

- **Literal** [pick, mine]: a `PreToolUse` hook denies `Write` and `Edit` outside the session's own
  folder ("`"deny"` prevents the tool call", R hooks reference, PreToolUse decision control). For:
  one agent per expression holds mechanically; arrivals are the steady inflow of variety that the
  sources need against sameness (RS change, S2: "What prevents absorption in the sources is a
  continual, strictly positive inflow of new variation"). Against: he cannot sit down and edit an
  older expression in a new session; he must resume its session.
- **Attach**: a session may name an existing expression to work on. For: ordinary editing. Against:
  "every session started gets this treatment" no longer holds, and two sessions can be one
  expression's agent at once.

### 6.3 The session's working copy

[mine] Each session works in its own worktree on branch `x/<id>` ("A git repository can support
multiple working trees", R git-worktree, via C4 §1.8). Its folder is locked
(`.git/v4/locks/<id>`) while it runs, so no meeting draws it (§8.2). At checkpoints and at
`SessionEnd` the session's changes become `within` steps on `main` (§7.2). `SessionEnd` "can't
block session termination but can perform cleanup tasks" (R hooks reference), so the final commit
must also be retried at the next `SessionStart` of any session, in case the end hook did not run.

### 6.4 The next agent knows it exists

At every `SessionStart`, a hook returns the ledger (ID, title, tags, area for every expression) as
added context (R hooks reference, "Add context for Claude"). This is the mechanism for Q26: work
that registers is known to the next session. Agent instruction files stay "a few lines" (W1462).
Whether v4 has an `AGENTS.md` at all is not settled (Q23). The cost: every session reads the
population, which is exactly the shaping K16 names, if those sessions are later used as targets.

### 6.5 The slash command

"maybe there should be a / command that is quick and easy where it's like this has risen to the
level of "tag-worthy" which itself is a tag and thus makes it enter into the tag system" (L turn
27); item 5 put to him, "unequivocally true" (turn 56). Since T09 the first tag is `heritable`, and
since T13 tags change only by simulation. [mine] A command such as `/v4-test heritable` can start a
within-expression simulation of that tag's test (§7.3). It cannot set the tag.

---

## 7. How tags change

### 7.1 Only simulation steps write tags

The only code path that writes `V4-Tags` is the step executor: `=000` at a birth, and otherwise only
for steps of kind `within` or `meet`, each with the logged simulation that produced the line (check
C4). There is no "set tag" command. This is T13 in code: "the changing nature of them within
a system only has to do with simulating them against the system itself, that is simulation on both
levels."

### 7.2 Within-expression steps

`Within(e)`: input `c_e` (and, in a dyad session, the human's prompts); output `c′_e` and possibly
`τ′_e`. Executed by `e`'s own agent: a session of its line, or a sub-session it or the executor
opens, confined to its folder. Confinement is mechanical: a temporary directory holding only `c_e`
and the tag's test, a `PreToolUse` deny on any path outside it, and a headless run, where `--bare`
skips "auto-discovery of your hooks, skills, custom commands, subagents, installed plugins, MCP
servers, auto memory, and CLAUDE.md" (R Claude Code headless, via C4 §7). "within units there is
also simulation but that stays confined to to boundaries of that unit's competencies" (W Report,
Fork 1).

### 7.3 Who decides that a tag holds (fork F11)

No tag has a criterion or test (W, v4 README Open). Who judges is parked (W T01). So:

| Option | Procedure | For | Against |
|---|---|---|---|
| R0 none | masks never change | honest until criteria exist | nothing ever meets or moves (finding 9) |
| R1 own test | `e`'s own agent, confined, applies the criterion written in `TAGS.md` to `c_e` and writes held or not held; logged | no expression judges another (T01); matches the meaning lines "found by simulation within the expression" (`irreducible`) and "corrected by evidence, within its own reach" (`corrigible`), which are the agent's wording | an author grading itself; units that could reach their checker altered it (RS carrier, S2: Darwin Gödel Machine "objective hacking") |
| R2 carrier's test | a fixed procedure in the basis, out of the units' reach, applies the criterion | out of reach of the units (RS carrier) | a judge outside the expressions: the parked question |
| R3 from grades | a meeting's grade gap changes a tag, e.g. the higher side gains a tag the lower holds | "the winner should maybe get a tag" (L C36, "idk") | C08 "there is no conflict. there is no "resolution""; T01 |
| R4 operator | he sets masks | simple | the gate refused at turn 29 |

**Pick [mine]: R1 for the `germs/` tags, once he writes their criteria**, because T13 placed them in
within-expression simulation. The test procedure sits in the basis, out of the agent's write reach,
and its full transcript is logged. Until criteria exist, builds use fixture expressions with
hand-set masks marked as fixtures (§15), never as v4 expressions.

Whether a tag, once held, can be lost: his verbs are "earned, kept, adjudicated, etc." (05:28:29);
"lost" is the agents' word. The mechanism allows a bit to go from 1 to 0 by the same path; whether
he wants that is open.

---

## 8. Meetings: the kernel in software

Settled inputs: share a tag (Q14); stay two, each may change (Q15); no mark of origin (Q16); one
meeting is one step, a function of the juxtaposition (Q17); no expression adjudicates another
(Q19). Leans: a third thing both predict, on their own terms, gradable (Q28); the standard from the
operator's goal (Q29). Open: who carries it out (C50), what is predicted (C54 to C57), what it
changes (C36), the unit of war (C41), milieu/ (C41).

### 8.1 Eligibility

`E(X) = {{e,f} : e ≠ f, τ_e ∧ τ_f ≠ 000}` over expressions in the four areas, excluding locked ones.
A mask of `000` never meets. Under P1 two expressions in the same area above `germs/` always share
that area's three tags. If tags were random sets of `k` of the twelve, two would share one with
probability `1 − C(12−k,k)/C(12,k)`: 0.08, 0.32, 0.62, 0.86, 0.97 for `k` = 1 to 5, and certainly for
`k ≥ 7` [mine, checked against C3]. The gate separates less as tags are collected (turn 39).

### 8.2 Scheduling and the pair draw (fork F12)

**Trigger** (who starts a meeting; unknown in his words): τ1 the operator's command `v4 round`;
τ2 each new target; τ3 each birth; τ4 a background loop with a budget, which is the "Out in the
sense that the system itself evolves naturally" form (C53).

**Draw σ**, a function of the masks and a seed: σ1 uniform over `E(X)`; σ2 a uniform expression,
then a uniform eligible partner; σ3 weighted by overlap `|τ_e ∧ τ_f|`; σ4 only pairs that both
hold a forecast on the target (§8.4). The sources say only that the draw is not neutral: "seemingly
minor details" of the update decide outcomes on structured populations, and no source says which
draw is best (RS pairing, S2: Hindersin–Traulsen 2015; Traulsen et al. 2005).

**Seed** [mine]: `seed_k = SHA-256(parent commit id ‖ "pair")`, into a stated pseudo-random
generator. The draw is then a function of the state, and replay reproduces it.

**Rounds.** A round is a matching `M ⊆ E(X)`: no expression in two pairs. Steps on disjoint pairs
write disjoint folders, so they commute: "Two requests r and r' commute in a state machine sm if
the sequence of outputs and final state of sm that would result from processing r followed by r'
is the same as would result from processing r' followed by r" (R Schneider 1990 §3, via C4; also
Shapiro et al. Def. 2.6). Each result depends only on its own pair's contents at `X`, so applying
the round's results in any order gives the same tree. [run] by C4 §1.6: edits in disjoint folders
merge with `git merge-tree --write-tree`, exit 0; edits to the same file conflict, exit 1. A
round is not identical to drawing pairs one at a time: after the first meeting retags, later
eligibility could differ. Rounds change the draw law, not the kernel.

**Locks.** An expression in an active session or meeting is excluded from draws. A lock is runtime
state under `.git/v4/`, never a tag or a status in the tree (Q9).

### 8.3 The target (fork F8)

The sources' conditions (RS target, S2): the answer does not exist, or is not known, when the
predictors are fixed; each target is graded once ("each outcome is predicted exactly once",
Grünwald §2.9.3); reuse with feedback leaks it (Dwork et al. 2015, "can easily lead to overfitting
to the holdout set itself"); and it is not shaped by the predictors ("When predictions support
decisions they may influence the outcome they aim to predict", Perdomo et al. 2020). No source
says what the target should be for text units, and none says it should be an arriving expression.

| Option | Exact form | Unknown to both | Shaped by them? | Atomic step? |
|---|---|---|---|---|
| X1 next arrival | the content of the next born expression when its first session ends | yes, if both contents predate it | **yes**: the new session read the ledger at start (§6.4), the RS target warning | yes |
| X2a operator, commit–reveal | he posts `(question, outcome space Ω, H(salt‖ω))`; the executor gets `(salt, ω)` at the meeting and checks the hash | yes, if he does not leak it | weakly: he has read the expressions | **yes**, ω is fixed when posted |
| X2b operator, future event | he posts a question whose answer will come from the world later | yes | weakest | no, it needs forecasts held as content (§8.4) |
| X3 outside stream | questions from an outside feed with resolution dates | yes | no | no, as X2b |
| X4 the system's own future | e.g. which tags change next | yes | **by construction** | no |

X2a fits "this is where the human operator comes in I believe" (L C52) and "In via a targeted type
of product or something that the owner of the repo wants the repo to ultimately produce" (L C53).
X1 is the "In via the new LLM sessions" form; X4 is "Out". He said: "There are just different
levels and forms of this depending on how you're observing it" (C53). So the software takes targets
from typed sources in one registry, and the forms can coexist.

**Pick [mine]: X2a for the first graded meeting.** It is atomic, it is used once, and its answer is
fixed before either side predicts. The agent at C57 put "from your side as owner" to him with its
pick; he answered "this is still insufficient." That answer was to the whole reply; nothing here
assumes his yes.

**Posting** writes a `target` step to `refs/v4/log` only, not to `main`, so no operator text enters
the tracked tree (Q24):

```
{"target": "t-<random>", "question": "...", "outcomes": ["...", "..."], "commit": "<sha256 hex>",
 "posted_at_step": n, "source": "X2a", "resolves": "on reveal"}
```

### 8.4 Predict (fork F9)

**M-stated** (the side's own agent states its forecast): `e`'s agent, confined to `c_e` plus the
question and `Ω`, writes a probability vector `π_e` over `Ω`, each component at least `ε` (stated,
e.g. 0.001). This is "on their own terms" (C51) as literally as software allows: the expression's
own agent, reading only its own content. One hosted call per side, a random draw, logged.

For X2b and X3 the forecast must be part of the expression's content, written by a `within` step
before the outcome exists. Then at resolution the meeting reads `(c_e, c_f, ω)` and nothing else,
which keeps the step a function of the juxtaposition (Q17). Holding forecasts in a log outside the
content would make the step depend on past contents, which is history. The check then verifies,
from history, that each forecast file's bytes were committed before the outcome existed and are
unchanged since; a forecast edited after the outcome is public is void [mine].

**M-code** (a pinned scoring model reads the content): `L(x | c_e) = Σ_t −log₂ P_ℳ(x_t | c_e, x_<t)`
over the tokens of the outcome `x`, one forward pass over `[c_e ; x]` with the context masked from
the loss. "we can simply pass the `input_ids` as the `labels` to our model", masking targets with
`-100` "so that they are ignored" (R Hugging Face perplexity guide, via P4 §2). The model must be
local and open-weight: hosted APIs return log-probabilities of generated tokens, not of supplied
text (RS carrier; P4 §2: Anthropic's Messages reference has no log-probability field; OpenAI's
`logprobs` covers "output tokens"). The arrangement of conditioning on one document to score
another is P4's own; "no source I read runs it on document pairs" (P4).

**Input serialisation** [mine], identical for both modes: the expression's files in byte order of
relative path, each as `<<<file: relative/path>>>` then its UTF-8 text; binary files as path plus
SHA-256. Paths are relative to the expression folder, so neither its ID, its area nor its tags
appear. Identical trees give identical bytes. If `|c| + |x|` exceeds the model's window, the cut is
a stated parameter, and long expressions are partly invisible to an M-code grader. M-stated agents
can read their own folder file by file.

**Pick [mine]: M-stated first** (no local model needed; it is the literal "own terms"). **M-code
second**, when Build 2 has measured the local model's speed and repeatability.

### 8.5 Grade

Each side against the outcome, never against the other (RS grading: "Grade each against the
outcome alone, never against the other", S2; GR §2.1; Freund–Schapire §3; Vovk's prequential
principle; Watson–Pollack, checked).

- M-stated: `g_e = log₂ π_e(ω)` bits.
- M-code: `g_e = −L(x | c_e)` bits.
- The comparison is `Δ = g_e − g_f`. For M-code, `Δ = log₂[P_ℳ(x|c_e) / P_ℳ(x|c_f)]`, a log Bayes
  factor: GR §7.1 has the log Bayes factor as the difference of total log scores (RS comparison).
  The grade is literally information in bits, which is the one theorem-backed way the grade is
  "information-theoretical" (T01's word): "the expected message length in bits of an optimal
  entropy encoder is equal to the negative log2-likelihood of the statistical model" (Delétang et
  al., via RS grading). Whether that is what T01 means, he has not said.
- Do not normalise. `(L(x) − ℓ)/L(x)` has GR's skill-score form (8), and "skill scores of the form
  (8) are generally improper, even if the underlying scoring rule S is proper" (GR §2.3; RS V1
  checked against the journal). The log score itself is strictly proper, and with Bernardo's
  locality it is the only proper local family (RS V2: the family is `c·log p + h(ω)`, `c > 0`).
- One meeting gives one outcome, which cannot separate luck from merit: "if the players … win for a
  single run, we cannot conclude anything" (Brassard–Broadbent–Tapp; RS comparison, S2). Software
  records `Δ` and acts on it only through a stated threshold or a stated probability (§8.6).
- Against: code-length and likelihood grades of text track wording, shared style, length and
  memorised text, not correctness (RS grading against, S2: Cilibrasi–Vitányi; LLMZip; Lambert et
  al.; Gao–Schulman–Hilton).

### 8.6 What a meeting changes (fork F10)

Constraints that hold under every option: only the two folders change (C6); each side's content
is rewritten only by its own agent (one agent per expression, W2823; no side adjudicates the other,
T01); the giver keeps its copy (RS crossing: "the source population is not changed", Schaefer et
al.; consistent with "they always stay two"); identifiers are scrubbed both ways (C47).

| Option | Exact procedure | Sources |
|---|---|---|
| U0 nothing | `c′ = c`; grades logged; a self-loop | a no-change step is an ordinary Markov step (RS, the section on the one rule) |
| U1 a number | each side keeps a weight updated by its grade | the prediction and contest sources change "a number per unit … not content" (RS change); but a weight is state beyond content, which C48 confines to "literally what that expression expresses" |
| U2 one way, outputs only | if `Δ ≥ δ` bits, the lower side's agent receives the higher side's forecast and the outcome, scrubbed, and may rewrite its own content | outputs, not internals (RS crossing: Hinton–Vinyals–Dean; DML); direction better to worse (RS crossing) |
| U3 two ways, outputs only | both receive the other's forecast and the outcome; each may rewrite | DML: both improved; but "one-way distillation between equals hurt" (RS crossing) |
| U4 content crosses | the receiver's agent reads the other's whole content, scrubbed, and integrates what it chooses, "in its own terms" | "the winner should maybe get a tag, or maybe be able to acquire certain constituent parts of the loser, idk" (L C36); against: no source finds which part caused a grade; "Too much sharing results in a homogenous soup" (Levin 2019, RS crossing) |
| U5 ungraded exchange | no target; each reads the other and may rewrite | "there is no conflict. there is no "resolution"" (L C08) |

What the sources say about all of them (RS change, S2): copying from the better unit with nothing new
coming in ends absorbed in one type ("all final agents are descendants of the same, single initial
agent", PBT §4.4); only a strictly positive inflow of variation prevents it. Births are that inflow
here (§6.2), but no source shows that arrivals act as the positive inflow, and no theorem covers an
unbounded stream of arrivals (RS other, S3).

**Pick [mine]: U0 for the first graded meeting**, so that the substrate, the grading and the record
are tested before a change procedure is chosen. A meeting that changes nothing goes to the log
tier only (§5.5). After that, his choice, with Build 1's grade data in hand.

### 8.7 Retag, place, commit

Retag by §7.3 (no retag until criteria exist). Place by `P`. Commit one step:

```
meet: <title of e> / <title of f>

V4-Step: <n>
V4-Kind: meet
V4-Pair: <id_e> <id_f>
V4-Target: <target id>
V4-Grade: <id_e>=-0.737 <id_f>=-1.858
V4-Tags: <id_e>=<hhh>
V4-Tags: <id_f>=<hhh>
V4-Basis: <tree hash of the basis at the parent>
V4-Log: <log commit>
```

If the tree is unchanged (U0), only the log entry is written. Otherwise the executor builds the new
tree by replacing the two folders, writes the commit with `commit-tree`, and advances `main` by
compare-and-swap. If `main` moved and the pair's folders are untouched, it rebases onto the new
head (a clean `merge-tree`). If either folder changed, the step is aborted, logged as aborted, and
the pair can be redrawn.

### 8.8 The milieu

"i think we need a milieu or environment for this warfare to take place in no? what if we had a new
folder called milieu/ ?" (L C41, a question). In this design the environment of a meeting is the
executor's sandbox: one temporary directory per side, holding only that side's serialised content,
the target's question and, after reveal, the outcome. It is created, used and deleted. Nothing of
it is tracked. If he wants milieu/ as a folder, its software content would be the target registry
and the pending meetings, which today live on `refs/v4/log` [mine].

### 8.9 Who carries out a meeting (fork F7)

"i really am not sure. how is this treated in computational biology and bioelectricity and quantum
theory?" (C50).

| Option | Means | For | Against |
|---|---|---|---|
| E1 each side's own agent only | the two agents run the whole meeting between them | "the only one of the three with no party outside the two" (the agent's C50 pick) | no source has a meeting carried out by agents confined to one unit's materials (RS carrier) |
| E2 a neutral carrier | fixed code holds both and does everything | "It must be out of the units' reach, because LLM agents that could reach the checker altered it" (RS carrier, S2, DGM) | anything that writes a side's content would be an outside writer |
| E3 one side's agent | one takes in the other | simple | adjudication of one by the other (T01) |

**Pick [mine]: a split.** The carrier is deterministic code in the basis: it draws, builds inputs,
checks the reveal, computes grades, scrubs, commits and logs. Each side's own agent (its LLM half,
in a sub-session confined to its folder) writes that side's forecast and any change to that side's
content. Neither agent sees the other's identity, the carrier's code, the grades of others, or
history. Grounds: "Whatever carries the meeting is itself the standard … It must be out of the
units' reach" (RS carrier, S2); one agent per expression (W2823); Fork 1 puts LLM-opened
sub-sessions inside the expression (W Report). The human half is absent from automated meetings
(K14).

### 8.10 Cost of one meeting

`C_meet = Σ_{calls} (I·p_in + O·p_out + I_cache·p_cache) + C_score`, with token prices per million
fetched by C4 on 2026-11-30: Opus 5.5 $4 in / $20 out; Sonnet 5.5 $2 / $10; Haiku 5.5 $0.10 / $0.50;
cache hits 0.05× input; Batch API −50% (R Anthropic pricing, via C4 §7). [mine] arithmetic, for
contents of about 15,000 tokens and forecasts of about 500 tokens:

- M-stated, U0: two calls. Sonnet about $0.07 per meeting; Opus about $0.14.
- With U2, U3 or U4 (one or two content rewrites of about 15,000 tokens out): Sonnet about $0.40;
  Opus about $0.85.
- Agentic sub-sessions with tool use cost more: published anchors are $1.59 to $2.59 per resolved
  SWE-bench task (SWE-agent), "$3 per instance" (OpenHands), about $5.8 per task (DGM) (R via C4
  §7).
- M-code on a local model: no API cost; time on the owner's 24 GB M4 is unmeasured (P4).
- A round on `N` expressions has at most `N/2` meetings: about $3.50 to $300 per round at N = 100,
  depending on mode and model.

---

## 9. Logging, replay and determinism

### 9.1 What the log holds

Each step is one commit on `refs/v4/log`, whose tree is [mine]:

```
step.json      the step record: n, kind, pair, target, basis hash, parent main commit, seeds,
               masks before and after, grades, abort flag
calls/k/in     the exact bytes sent to model call k (prompt, files, parameters, model id, API version)
calls/k/out    the exact bytes returned
scores.json    per-token log-probabilities (M-code)
reveal.json    salt and outcome (X2a)
```

Blobs are content-addressed, so repeated contents are stored once (R Pro Git, via C4 §1.1). The log
is append-only by convention, and it can be checked: rewriting any entry changes every later commit
hash.

### 9.2 Replay

`v4 replay` walks `refs/v4/log` from the first entry. For each step it recomputes the eligibility
at the parent, the seeded draw, the reveal check, the grades from logged forecasts or scores, the
retag from logged test outputs, the placement, and the result tree (the parent's tree with the two
folders replaced by the logged outputs). It compares each with `main`. It never calls a model.

Grounds. "Outputs of a state machine are completely determined by the sequence of requests it
processes, independent of time and any other activity in a system", given that "Each command is
implemented by a deterministic program" (R Schneider 1990 §1, via C4). A model call is not a
deterministic program, so it is an outside query: "the response to every external query needs to be
remembered" (R Fowler 2005, "External Queries", via C4). With outputs read from the log, every
remaining command is deterministic, and replicas agree under Schneider's Agreement and Order
hypotheses (C4 F7). What replay checks is the record, not the model: re-running a model will not
reproduce `main`.

### 9.3 Which parts are deterministic

| Part | Deterministic? | Grounds |
|---|---|---|
| tree surgery, placement, eligibility, grade arithmetic, scrubbing, seeded draws | yes | pure functions of logged inputs [mine] |
| hosted model calls | no | "Even with temperature set to 0, the results will not be fully deterministic, and identical inputs might produce different outputs across API calls" (R Anthropic glossary, via P4 §6); "In `2026-10-21`, a request that sends `temperature`, `top_p`, or `top_k` returns a 400 error"; "a request samples with their defaults, including a `temperature` of 1.0" (R migration guide, read 2026-12-01); OpenAI: "Determinism is not guaranteed" (via C4) |
| what a model id denotes | fixed for its lifetime | "Anthropic does not update the weights or configuration of an existing model ID"; "at least 60 days' notice before retirement" (via P4 §6) |
| local scoring | only under fixed engine, weights, batch size and kernels | llama.cpp: logits "not guaranteed to be bit-for-bit identical for different batch sizes" (via P4 §6); He et al. 2025: 1,000 temperature-0 completions gave "80 unique completions"; with batch-invariant kernels "all of our 1000 completions are identical"; the cause, "the load (and thus batch-size) nondeterministically varies" |

So [mine]: "a lot more determinism" (turn 27) and "deterministic execution" (05:28:29) are met by
the record: given the log of outside inputs and model outputs, the whole history is a
deterministic function of it. The model is the one random draw per call, and it is stored.

### 9.4 Changing the basis

The basis (kernel code, prompts, model ids, `P`, the draw, the tests) is the transition law.
Changing it makes the chain time-inhomogeneous. Each step records `V4-Basis`, the tree hash of the
basis it ran under, so replay uses the code of its time. Fowler's warning applies: "this discussion
has made the assumption that the application processing the events stays the same. Clearly that's
not going to be the case" (R Fowler, "Code Changes", via C4). Pin the executor's dependencies with a lockfile;
he approved that practice for v3 ("1 is good", turn 19), and for v4 it is open.

### 9.5 Origin, by layer

[mine, on C4 F12]. (a) Content: no origin text in an expression; check C6 at the identifier level.
(b) Objects: trees and blobs carry no author, time or parent ([run] C4 §1.6: identical tree hash
under two authors). (c) History: commits carry parents, author and time; the log carries pair IDs.
The kernel never reads (c): its inputs are built only from (a). So no expression can condition on
where its material came from (Q16, Q17), while the operator and new sessions can trace lineage (Q26,
T50). Whether (c) should be stripped too (fixed author and time, squashed parents) is fork F17. What
is lost if it is: rebuild, temporal query and replay (Fowler); "rollback and post-hoc analysis"
(DGM); `blame` (C4 F12).

---

## 10. The whole as a Markov process over time

**State** [mine, on Q18]. At step `k`: the set of IDs `𝓔_k`; for each `e`, its content `c_e^k` and
mask `τ_e^k`; areas follow as `P(τ)`; the basis `B_k`. His word is per unit: an expression's state is
its content; a kernel's is the juxtaposition; a work's "is such as well" (C48). The repository
tuple is my construction for software; he did not take "the whole set" as the state (C48).

**Steps.** `birth(x)`: `𝓔 ∪ {x}`, `c_x = ∅`, `τ_x = 000`. `within(e)`: `(c_e, τ_e) ↦ (c′_e,
τ′_e)`. `meet(e,f; t)`: `(c_e, c_f, τ_e, τ_f) ↦ (c′_e, c′_f, τ′_e, τ′_f) ~ K(· | c_e, c_f, t; B)`,
with all else unchanged. `target(t)`: registry grows. `basis(B′)`: the law changes.

**The Markov property at two scales.**
- The kernel `K` depends only on the two contents, the target and the fixed law: his C49, extended
  by the target, which is an input from outside. It holds if the kernel's inputs are built only
  from `c_e`, `c_f`, `t` and `B` (§8.4), and each model call is a fresh draw. Vendors give no seed,
  so each draw is fresh.
- The repository: pairwise meetings under a random scheduler are a population protocol in form, and
  "a population protocol can be modelled as a Markov chain in a straightforward way" (R
  Aspnes–Ruppert 2009 §1.10, via C2; the form is my mapping). With births, operator targets and
  basis changes it is a time-inhomogeneous chain driven from outside:
  `P(X_{k+1} | X_0..X_k, U) = P(X_{k+1} | X_k, U_{k+1})`, where `U` is the sequence of outside
  inputs (RS other, S3). The human in a dyad session is an outside input: he remembers everything,
  so within-steps from his sessions are Markov only conditional on what he types.

**Time.** A step's time is its index `k`, the order of the log. Wall-clock enters only through
targets that resolve later (X2b, X3). Tags are "not a timely status" (T13), so nothing in the
state is a clock.

**What the sources say about the long run** (RS change and other). With copying and no inflow the
population absorbs into one type (voter and Moran models; the replicator equation is
"non-innovative"). A strictly positive inflow of variation prevents absorption (Schaefer et al.
Thm 1). Every absorption and convergence theorem assumes a finite, fixed space: "No convergence
theorem covers a continual unbounded stream of arriving units" (RS other). So nothing known says
where this chain goes. Contents can carry their own history, so dependence on history through
content is not ruled out (RS other).

**"die out or evolve"** (W Report, fragment). [mine] options: D0 nothing is ever deleted; an
expression that never meets (mask `000`) is simply inert, and that is computed, not stored. D1
deletion by some criterion, which he has not given. **Pick D0.** It also keeps stepping stones; RS
cites the DGM, which made "very little progress" without its archive.

---

## 11. `works/` and `system/` in operation

### 11.1 Constructions (forks F15, F16)

"for works/ these will be, in other words, expressions of expressions. they will be congifurations
of an expression or multiple or whatever. find better language for this" (W C09); "actual
configurations of expressions plural, applied" (L T48); "the expressions as singular units never
live anywhere besides the folders from germs to foundational" (W C12).

[mine] A construction is `works/<wid>/`: its own content (the configuration and application:
glue, code, an application) plus a manifest naming its members by ID, never by copy. Copies would
put singular expressions in `works/` (C12). Each member is either:

- **pinned**: `member <id> pin <tree hash>`, bound to one version of the member's content when it
  is configured; or
- **followed**: `member <id> follow`, which reads the member's current content when it is used.

This is T49's question in software terms [mine]: "does the colorization of the expression happen
before the expression is configured into a work? or after?" Pinned is bound before; followed is
bound after. The fork's tradeoffs are those of `system-works-fork` Fork 6: inputs first means
"change the context and everything downstream is remade"; at the moment of use means no record of
what was joined.

Open, and only his to say:
- Members limited to `foundational/`? The C12 account he called "good and right" had foundational
  bridging to `works/`, in the agent's words.
- Is a construction an expression, with tags, an agent, meetings? (C10, unanswered; C11 "good
  conceptualization" to "one expression at a larger scale"; C12.) The software can carry an
  optional mask on a construction without changing anything else.
- Meetings never create constructions: "they always stay two" (C46).

Shared code: "Shared code must not live inside ideas" (W turn 55). [mine] Code that constructions
or expressions use is itself a construction in `works/`, followed by ID. That reconciles turn 46 with
C12 only partly (K11).

### 11.2 The basis

"system/ the folder is the basis" (W C12); in the C12 account he accepted, `system/` "stands apart as
a shared basis", "is read against", and "no expression moves into it" (agent's words). [mine] In
software, the basis is what every step is read against: the transition law (kernel code, prompts,
model pins, `P`, the draw, the tag tests, and the target registry's procedure, though not its
secrets). That fits the sources' point that "Whatever carries the meeting is itself the standard"
(RS carrier). It also gives "THIS system" (T45; C22) one concrete object: the basis at a version. A
`chiral` test would then run against a basis version, and changing the basis could change it. That
sits uneasily with "tags are not a timely status" (T13) [mine].

`P` never returns `system`, so no expression can be placed there (check C1). His other ideas for it
(his words, prior art as "test/comparison/benchmark", the ledger, tools, ".agents", the tag
taxonomy: turns 32, 40, 52) are ideas, not a configuration (W2900). Prior art as a benchmark is the
one with a software reading: a sealed holdout, to be used once (§8.3).

---

## 12. The human operator and the source of determinism

[mine] One person, two write paths:

- **Inside**, as the human half of an expression's dyad: sessions bound to one expression,
  writing only to its folder (§6). "the dyad is human-LLM" (W2823).
- **Outside**, as operator: `v4 target post`, `v4 basis` (a design commit to the basis), `v4 round`
  and the loop's budget. He never approves a step (Q20).

C53's three forms map onto three inputs:

- "In via the new LLM sessions which introduce new expressions": births (§6).
- "In via a targeted type of product or something that the owner of the repo wants the repo to
  ultimately produce": targets and the goal, posted by him (§8.3).
- "Out in the sense that the system itself evolves naturally": the loop running meetings without
  him (§8.2, τ4).

"Arbiter of determinism" (C52) then means he sets the law and the targets: what is graded, by what
standard. Whether that is a gate is K10. He named no product (C53); until he does, the X2a stream
is the only operator form with software behind it.

---

## 13. Git, branches, PRs and issues: summary of the mapping

| Git or forge object | Meaning here | Grade |
|---|---|---|
| `main` | the present: the last state of the chain | mine (C4 F2) |
| a commit on `main` | one step that changed the tree | mine |
| trailers | the step record and the tag record | mine (F1 = B) |
| `refs/v4/log` | every step, model outputs, targets, reveals | mine |
| `x/<id>` branch and worktree | one session's working copy | mine |
| `git mv` | a placement change, only with a tag change | W turn 54 + mine |
| compare-and-swap on `main` | step atomicity | R git-update-ref |
| `reference-transaction` hook | local check, advisory | R githooks; gitfaq |
| PR (if a remote) | a registered batch (S4) or an expression's merge (S5) | mine on W turn 27 |
| labels (if a remote) | the twelve tags, mirrored | mine |
| issues (if a remote) | no clean mapping; option: one per operator target | mine |
| git tags (the refs) | **not used**: a name clash with his tags | mine |

The ten existing v4 commits are design commits. Under S2 they are untouched by the one rule; under
S1 every one would fail (K1).

---

## 14. What the whole is for, from this angle

He asked it and has not answered: "what purpose does this whole system even have, or at least intend
to have?" (T49); "idk. read the research pass." (C07). The one purpose settled for the redesign is
"the next agent … doesn't even know it exists" (turn 27, affirmed as item 11 at turn 56). The
software serves that directly: every session starts with the ledger (§6.4), every registered change
is in history, every step is replayable. What it is ultimately for enters the software in one place
only, the operator's targets: "a targeted type of product or something that the owner of the repo
wants the repo to ultimately produce" (L C53). No product is named, so the grading stream has no
content until he poses targets. The software does not supply a purpose and should not.

---

## 15. What to build first, and its cost

Four forks should get his word first, because code would otherwise encode my picks: **F1** where
tags are recorded, **F2** the placement function, **F3** the one rule's scope (C56), **F4** the ID
scheme. Build 0 runs with each as a single configuration value, set to my pick and marked as such.

**Build 0. The substrate, no model calls, no change to v4's tracked tree.**
- `v4 birth` (and the `SessionStart` / `UserPromptSubmit` hooks with the §6.1 filter); `v4 ledger`
  (the fold and the projection); `v4 place`; `v4 check` (C1 to C8) with the `reference-transaction`
  hook; `v4 check --all`; `v4 step within --fixture` (a scripted, deterministic stand-in for a tag
  test); `v4 meet --stub` (a deterministic stand-in kernel); `v4 replay`.
- Runs on a scratch clone with fixture expressions whose masks are set by hand and marked as
  fixtures.
- About 600 lines of stdlib Python plus tests. One Claude Code working session; the vendor's average
  is "around $13 per developer per active day" (R Claude Code costs, via C4 §7).
- It shows: placement and the one rule (S2) as an invariant; births from real session events; the
  ledger that a new session receives; replay reproducing `main` from the log; disjoint stub meetings
  run in parallel giving the tree a serial run gives.
- It cannot show: anything about grading, change, or whether the system goes anywhere.
- [run] The core of C3 and the hook already behave as specified: Appendix B, about 60 lines.

**Build 1. One graded meeting, end to end.** Two fixture expressions sharing a tag; one X2a target
he posts (a question with a few outcomes, its answer committed by hash); M-stated forecasts from each
side's own confined agent (two hosted calls, logged); reveal; raw log-score grades; U0 (no change);
the log tier gets the step; `v4 replay` checks it. About $0.07 to $0.14 of model calls at Sonnet or
Opus prices [mine, §8.10], plus a short session to wire it.

**Build 2. Local scoring, measured.** The M-code grader on the owner's M4 with a small open-weight
model: time per scoring pass, and whether repeated passes are bit-identical (P4 left this
untested). Then decide whether M-code is usable, and with what pin (§9.3).

**Then** his choice of change procedure (F10) and tag tests (F11), with Build 1's grades in hand.

---

## 16. Forks for him

Each fork: the options, the tradeoffs and the unknowns, then my pick, marked as mine. "alas there
are no solutions, only tradeoffs." (T49)

- **F1. Where an expression's tags are recorded.** A in-folder file / B commit trailers plus a local
  ledger / C tracked root ledger / D git notes. Tradeoffs §3.4. [mine] B.
- **F2. Placement function.** P1 highest complete set / P2 ladder / P3 two of three. Unknown: his
  answer to C28. [mine] P1.
- **F3. Scope of the one rule.** S1 every event / S2 moves / S3 content / S4 registration / S5
  propagation by branch. Unknown: his answer to C56. [mine] S2 plus S4.
- **F4. ID scheme.** I1 random / I2 time-ordered / I3 session id / I4 slug / I5 sequential. [mine] I1
  with the title as label.
- **F5. Which sessions start an expression.** Startup at the first human prompt; `clear`; agent-written
  boot prompts; other tools. [mine] startup and clear, filtered for a human prompt; resume, compact
  and fork continue.
- **F6. Can a new session work on an older expression?** Literal (no) / attach. [mine] literal.
- **F7. Who carries out a meeting.** E1 / E2 / E3. [mine] the split in §8.9.
- **F8. The target.** X1 / X2a / X2b / X3 / X4, coexisting in one registry. [mine] X2a first.
- **F9. Prediction mode.** M-stated / M-code. [mine] M-stated, then M-code after Build 2.
- **F10. What a meeting changes.** U0 to U5. [mine] U0 until there are data.
- **F11. Who decides a tag holds.** R0 to R4. [mine] R1 for `germs/` tags once he writes criteria.
- **F12. Trigger and draw.** τ1 to τ4; σ1 to σ4. [mine] τ1 and σ2 for the builds.
- **F13. Where the tool lives.** `system/` / `works/` / outside. [mine] outside until he places it.
- **F14. Where the ledger lives.** `.git/v4/` / tracked / `system/`. [mine] `.git/v4/`.
- **F15. Construction members.** Pinned / followed (T49's before or after). [mine] support both;
  default pinned.
- **F16. Is a construction an expression?** [mine] not until he says; the format leaves room.
- **F17. Origin in history.** Real author and time / neutralised. [mine] real, with origin never in
  content.
- **F18. His words.** Outside the tracked tree / in `system/` / nowhere. [mine] outside.
- **F19. A remote.** None / GitHub and GitLab with a required check and twelve labels. [mine] none
  until he says.
- **F20. "die out".** Nothing deleted / deletion by a criterion. [mine] nothing deleted.

---

## Appendix A. Grammar of the step record

```
trailer-block  = 1*( trailer LF )
trailer        = "V4-Step: " 1*DIGIT
               / "V4-Kind: " ( "birth" / "within" / "meet" / "target" / "basis" / "design" )
               / "V4-Tags: " id "=" 3HEXDIG-lower
               / "V4-Pair: " id SP id
               / "V4-Target: " target-id
               / "V4-Grade: " id "=" signed-decimal *( SP id "=" signed-decimal )
               / "V4-Session: " session-id
               / "V4-Basis: " 40HEXDIG-lower
               / "V4-Log: " 40HEXDIG-lower
id             = "e" 12( DIGIT / "a" / "b" / "c" / "d" / "e" / "f" / "g" / "h" / "j" / "k" / "m"
                       / "n" / "p" / "q" / "r" / "s" / "t" / "v" / "w" / "x" / "y" / "z" )
target-id      = "t-" 12( same alphabet )
```

Kinds `target` and `basis` never carry `V4-Tags`; `design` commits carry no trailers except
`V4-Kind: design`. [mine]

## Appendix B. [run] transcript summary (git 2.50.1, throwaway repository)

Set-up: the six top folders, each with a README; a `reference-transaction` hook calling a 60-line
checker that folds `V4-Tags` trailers and applies P1; scope S2 unless stated.

1. Birth of `a1` in `germs/` with `V4-Tags: a1=000`: accepted.
2. Content-only edit of `a1`, scope S2: accepted.
3. The same kind of edit, scope S3: refused, "content changed with no change in its tag configuration
   (scope S3)"; git: "fatal: ref updates aborted by hook".
4. `git mv germs/a1 conceptual/a1` with no tag change: refused, "in conceptual/ but P1(mask=000) =
   germs/".
5. The same move with `V4-Tags: a1=038` (tags 4, 5, 6): accepted.
6. Subtree hash of `a1` before and after the move: `bc753e8dba9570a69d64937d67b59af9c29f66d4` both
   times.
7. `git commit --no-verify` of a move to `formal/` with no tag change: refused. The hook ran.
8. The same with `-c core.hooksPath=/dev/null`: accepted. Hooks off, no check.
9. `v4check HEAD` afterwards: "in formal/ but P1(mask=038) = conceptual/". The audit catches it.
10. `git interpret-trailers --parse` on step 5's message: `V4-Kind: within`, `V4-Tags: a1=038`.

## Appendix C. Software sources, and whether their hypotheses hold here

| Source | What it gives | Hypotheses here |
|---|---|---|
| Pro Git, Git Internals (via C4 §1) | content-addressed blobs and trees; commits record parents, author, time | hold |
| git-update-ref (via C4 §1.4) | compare-and-swap on refs; transactions are all or nothing | hold |
| githooks(5), git 2.50.1 | `reference-transaction` aborts on non-zero in "prepared"; `pre-commit` and `commit-msg` "can be bypassed with the --no-verify option"; `pre-receive` refuses all refs on non-zero | hold |
| gitfaq(7) HOOKS | local hooks are not policy; enforce on the server or in CI | hold |
| git-notes(1), git-interpret-trailers(1), git-diff(1) `-M` | notes without touching objects; trailer format; renames inferred by similarity | hold |
| Fowler 2005, Event Sourcing (via C4 §2) | rebuild from the log; remember every outside query; code changes break naive replay | hold; it is a draft with no theorem |
| Schneider 1990 (via C4 §3) | deterministic commands, agreement and order give agreeing replicas; commuting requests may be reordered | hold once model outputs are read from the log; read through a damaged extraction |
| Shapiro et al. 2011 (via C4 §5) | commutativity definition | replicas of one object; two expressions are not replicas of one object, so only the commutation part is used |
| Claude Code hooks reference, read 2026-12-01 | session events, sources, the non-human sources of `UserPromptSubmit`, deny decisions, `SessionEnd` cannot block | hold for Claude Code; other tools differ |
| Anthropic migration guide 2026-10-21; glossary; model versioning (P4 §6) | no sampling control; not deterministic; fixed weights per model id; retirement notice | hold |
| He et al. 2025 | batch size drives inference nondeterminism; batch-invariant kernels give identical outputs | shown with Qwen3 models on GPU inference servers; untested on Apple-silicon local scoring |
| RFC 9562 | random and time-ordered ID versions | hold |
| GitHub Docs | PR and issue activity types; required status checks | hold, if a remote is added |
| RS grading, target, change, crossing, carrier, pairing, rule, other | as cited in §§5, 8, 10 | grades as RS gives them: grading S1, others S2 or S3, each with hypotheses that hold only in part |

Not done: the paid page-fetch service was out of credits, so the pages above were fetched by plain
download. No source was found for any system that runs model sessions as a Markov kernel on pairs of
folders in one repository with content-only history (C4, "Looked for and not found").

## Appendix D. A worked trace under my picks

Fixtures only, with my picks: F1 = B, F2 = P1, F3 = S2 plus S4, F4 = I1, F8 = X2a, F9 =
M-stated, F10 = U0, F11 = R1 with a stand-in criterion. Every name below is invented for the trace.
`L` marks a step that goes to `refs/v4/log` only; `M` a step that also advances `main`; `R` a step
that registers (`Δ ≠ ∅`).

| k | What happens | Record | Tiers |
|---|---|---|---|
| 1 | He opens a new session and types a first prompt. `SessionStart` source `startup`; the first `UserPromptSubmit` passes the human filter. The executor mints `e3m8kq0vx7tda` and makes `germs/e3m8kq0vx7tda/`. | `V4-Kind: birth`, `V4-Tags: e3m8kq0vx7tda=000`, `V4-Session: …` | L M R |
| 2 | The session writes `notes.md`; at `SessionEnd` it is committed. | `V4-Kind: within`, no `V4-Tags` | L M |
| 3, 4 | The same for a second session: `e9p2hw4zc1rnb` is born, then writes. | as 1 and 2 | L M R; L M |
| 5 | In `e3m8…`'s session line, `/v4-test heritable` opens a confined sub-session that applies the stand-in criterion to its content: held. `P1(001) = germs`, so no move. | `V4-Kind: within`, `V4-Tags: e3m8kq0vx7tda=001` | L M R |
| 6 | The same for `e9p2…`: held. | `V4-Tags: e9p2hw4zc1rnb=001` | L M R |
| 7 | He posts a target: a question with outcomes `a`, `b`, `c` and the hash of `salt ‖ a`. | target record on the log | L |
| 8 | `v4 round`: `E(X) = {{e3m8…, e9p2…}}` (they share tag 1). Draw σ2 with the seed from `main`'s head. Each side's own agent, confined to its folder, gives a forecast: `(0.600, 0.200, 0.200)` and `(0.276, 0.362, 0.362)`. Reveal: `a`, hash checked. Grades: −0.737 and −1.858 bits; Δ = 1.121 bits. U0: no content change, so the tree is unchanged. | step record with forecasts, reveal and grades | L |
| 9 | `e3m8…` tests `coherent`, `falsifiable` and `indexable`: all held. Mask `039`; `P1(039) = conceptual`; `git mv germs/e3m8kq0vx7tda conceptual/e3m8kq0vx7tda` in the same commit. | `V4-Kind: within`, `V4-Tags: e3m8kq0vx7tda=039` | L M R |

Ledger after step 9 (`.git/v4/ledger.tsv`):

```
e3m8kq0vx7tda  039  heritable,coherent,falsifiable,indexable  conceptual  <title>  9  9
e9p2hw4zc1rnb  001  heritable                                 germs       <title>  6  6
```

`main` holds steps 1 to 6 and 9; the log holds 1 to 9. `v4 replay` walks the log, recomputes the
eligibility at step 8, the seeded draw, the reveal hash, both grades from the logged forecasts and the
placement at step 9, and compares every resulting tree with `main`. It calls no model. The next new
session receives these two lines at `SessionStart`.
