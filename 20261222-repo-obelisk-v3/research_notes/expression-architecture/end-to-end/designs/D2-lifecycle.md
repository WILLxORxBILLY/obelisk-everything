# D2. The lifecycle: v4 run end to end, from one session to a work

One agent's design for the end-to-end pass of 2026-12-01. My angle was operations. The design walks the
whole system through time as it would actually run: he opens a session, the session makes an
expression, the expression gets its first tags, meets others, is graded, changes, moves between
folders, becomes part of a work, and may die out. At each point it says who acts, what is written
where, what gets committed, what it costs, and what each part rests on. One invented example runs
through all of it (§4). The failure cases are in §5. **Nothing here is settled.** It is a design
for him to take apart.

## How to read this

- Each component is marked with what grounds it:
  - **(W)**: his settled words, with ref.
  - **(L)**: a lean of his, hedges kept.
  - **(R)**: research, with the source and whether its hypotheses hold here.
  - **(M)**: mine. Every (M) and every "[mine]" is my construction, not his.
- His words are quoted exactly, with his spelling, lower case, hedges and dots. `[…]` marks a cut:
  an insult, a slur, or text on another subject. A plain "..." inside his words is his own. Inside
  agent text, "…" joins pieces taken from one reply. Where he said yes to an agent's wording, the
  line reads "put to him: …; Will: …", and the wording stays the agent's.
- Refs follow the ledgers in `research_notes/expression-architecture/end-to-end/ledger/`:
  - `W####` is the archive id.
  - "turn N" is the 2026-11-25 capsule.
  - `TNN` is 2026-11-26; `CNN` runs from 2026-11-26 to 2026-12-01.
  - "05:28" is his queued message of 2026-11-27.
  - "report" is obelisk-v3 `reports/expression-architecture.md`, the only source for the
    2026-11-25 evening, whose transcript is lost.
  - RS, SPEC, C1–C5 and P1–P4 are notes in `research_notes/expression-architecture/game-simulations/`.
    `germs.md` and the other area notes are the 2026-11-25 lane notes one folder up.
- Words keep their v4 sense only. "expression", "kernel", "state" and "work" mean what he has said
  for v4, and no v3 meaning is used. "Rule" means his one rule and nothing else. What I specify is
  called a procedure, a function, a check or a parameter.
- Names I coin are mine, and each is defined where it first appears: **line**, **landing**,
  **round**, **basis runner**, **configuring expression**, **cold reader**.

---

## 0. Findings

1. **His settled words already fix most of the running system.**
   - The unit is the expression.
   - It begins with a session a human opens (W2823).
   - Its tags decide whom it meets: "yes, share at least one" (C45).
   - One meeting is one step, the two "always stay two", and each may "mutate and evolve" (C46, C49).
   - What crosses carries no mark of origin (C47).
   - The tags decide where it sits: "THE TAGS" (turn 55).
   - Single expressions live only in `germs/` to `foundational/`. `system/` is the basis, and
     `works/` holds the constructions (C12).
   - Nothing moves without a tag change (turn 27).

   What his words leave open is narrower than it looks:
   - the scope of "moves";
   - what happens inside a meeting, and who runs each part of it;
   - where the thing both expressions predict comes from;
   - which tag sets permit which folder;
   - how a construction forms;
   - where the machinery and its records live.

   Each of these is a fork in §9. Each has a pick marked [mine] so that the walk can run end to end.
   A pick is not advice. It is the branch I followed, and each fork names what would decide it.

2. **One move joins tags deciding who meets (C43, C45) to tags being "earned, kept, adjudicated"
   (05:28).** Put tags on content, not on meetings.
   - A tag is a property of what an expression expresses. A fixed procedure tests it by reading
     only that expression's content. This is simulation within the unit.
   - A meeting never awards or removes a tag. It changes content, and the tags follow the content.
   - Then both of these hold:
     - "a tag decides who interacts with whom; it is not what is fought over" (put to him, C43;
       Will: "ok yeah i can get behind this. tell me more"; C45: "yes, share at least one");
     - "this is how tags will be earned, kept, adjudicated, etc." (05:28).
   - Meetings change what each expresses. The tests then earn, keep or drop tags on what is left.
     That is his "simulating them against the system itself, that is simulation on both levels"
     (T13), in mechanical form [mine].

3. **The one rule becomes the condition for landing.**
   - His first wording was about workflow events: "no issue happens or PR event without a tag
     changing. that's the only rule. you just have to cross tag change worthy threshold of "thing"
     before it can be said to have been "handled"" (turn 27).
   - Read that way, an expression's work is free on its own history line. It reaches the shared
     present (`main`) only in a step that changes its tag configuration. Landing is what "handled"
     means.
   - Read strictly, as every commit (item 6, turn 56, with the agent's word "commit"), most meeting
     results could never be recorded, and the process stalls. The measured sources on gates that
     strict say the same (Soros, Cheney, Stanley 2016, via RS "rule").
   - He has not said which reading he means (C56, unanswered). This is the largest open point in
     the whole design (§6).

4. **"every session started gets this treatment" can be done mechanically, and so can its
   exception.**
   - In Claude Code, a project hook on `SessionStart` fires with `source` `"startup"` "for new
     sessions" (vendor docs, fetched 2026-12-01).
   - `UserPromptSubmit` receives "the `prompt` field containing the submitted text", before the
     model processes it.
   - Sessions that the machine itself starts to work on an existing expression run headless with
     `--bare`, which skips "auto-discovery of your hooks" (vendor docs, via C4 §7). They never
     register.
   - This is the report's record of Fork 1, made mechanical: "A session the LLM half opens by itself
     is never a new expression" (report's wording; Will, T02: "fork 1 is right.").
   - Codex, Cursor and ArkenOS have no such hook in anything I read. They need a harvester. v3's
     `tools/will_said.py` already knows where each of them keeps transcripts.

5. **The thing both expressions predict can be his next opening prompt, plus targets he writes and
   seals.**
   - A prompt he types is unknown to both expressions when they are scored. It is used once, and no
     expression wrote it.
   - It is the "In via the new LLM sessions which introduce new expressions" of his presumption
     (C53), and his own act as "the arbiter of determinism" (C52).
   - Its known weakness: he reads the repository, so the expressions he has read can shape his
     next prompt. This is performative prediction (Perdomo et al. 2020, via RS "target"). §5.7
     covers it.

6. **Under his settled words the population only grows.**
   - Nothing is deleted. Nothing supersedes anything: "there is no superseding there is no ruling"
     (C09). Two that meet stay two (C46).
   - The only way an expression drops out of the process is to lose all its tags. After that it
     meets no one.
   - So cost must be bounded per round, not by population. And tags must really be lost sometimes,
     or nothing ever dies out in the sense of his "die out or evolve" (report).

7. **Some requirements cannot all be met as stated.** §10 lists eighteen. The sharpest five:
   - "rules do not exist" (C09) against the one rule;
   - "depends only on that juxtaposition" (put to him, C49; Will: "yes") against a target and a
     standard that come from outside the pair (C51–C53);
   - no mark of origin on what crosses (put to him, C47; Will: "this is crucial. yes.") against
     permanent IDs and a history that can be replayed;
   - "the arbiter of determinism" (C52) against "no. this must go." (turn 29);
   - "NO MORE NO LESS" (W2899) against building any of this inside obelisk-v4 before he settles it.

8. **Build first, and build outside v4.** The order (§12):
   - capture;
   - each expression's own history line, plus landing and the one-rule check;
   - one tag test (`heritable`).

   All three come before any meeting runs. Each step measures something that settles a fork.

---

## 1. The machine on one page

```
 his prompt ──▶ new session (the dyad) ──writes only──▶ germs/<id>/ in a worktree
                   │  subagents = within-unit simulation (nested transcripts, no new id)
                   │  /tags  or  session end
                   ▼
            line x/<id>  ◀── one commit per change of the expression's content (free)
                   │
     basis runner: 12 tests on the new content (within-unit simulations, pinned, cached)
                   │
         tag configuration changed? ──yes──▶ LANDING on main: <area by tags>/<id>/   (the one rule)
                   └──no───▶ stays on its line ("ahead n"), listed in the ledger

 his next opening prompt, or a sealed target of his ──▶ ROUND
     eligible graph (share ≥ 1 tag) → draw disjoint pairs → score each on the target alone
     → each expression's own agent rewrites itself (unmarked material, budget by grade)
     → retest → landings for the ones whose tags changed → round record
```

### Where things live (M, except where marked)

| Thing | Where | Written by | In git | Ground |
|---|---|---|---|---|
| What an expression expresses | its line `x/<id>`; landed copy at `<area>/<id>/` on `main` | its dyad in its session; its own agent in meetings | yes | (W) one folder per expression (turn 37, C04); (M) line |
| An expression's tag configuration | messages of the commits on its line and of landing commits; never inside an area folder | basis runner (tests) | yes | (W) "nothing in the folders should say anything about the tags" (C04) |
| Ledger: one line per expression (id, label, where it lives, tags, unlanded steps, alive) | `system/ledger.tsv`, generated from refs | basis runner | no | (W) turn 29: "absolutely yes 100%. i want this to also be git ignored or whatever" |
| Tag names, meanings, test procedures, placement table | `TAGS.md` | operator | yes | (W) C04 "one repo-wide directory"; its name and one-file form are the agent's (C05) |
| Meeting records | ref `rounds` | basis runner | yes | (M) |
| His opening prompts | `system/prompts/`, local and gitignored; their hashes in the records | capture hooks | hash only | (W) W2823; (W) C05 "zero quotes anywhere"; (L) turn 29 |
| Direction: what the whole is directed by | `system/direction.md` | operator only | yes | (L) C52, C53 |
| Sealed targets | `system/targets/`, sealed until used | operator | hash first, text after use | (L) C53; (R) sealing before scoring (`formal.md` F8) |
| Machinery (hooks, runner, tests, model pins) | `system/` | operator's sessions | yes | (W) "system/ the folder is the basis" (C12); "agreed that shared code needs a stable location" (turn 45); (L) turn 32 "tools" |
| Constructions | `works/<id of its configuring expression>/` | basis runner (build) | yes | (W) "works/ the folder is where the constructions live" (C12) |

Nothing inside `system/` is a settled configuration: "WE HAVE IDEAS. WE DO NOT HAVE A SETTLE
CONFIGURATION." (W2900). So every path inside `system/` above is (M).

### Who acts

| Actor | When | May write | May not |
|---|---|---|---|
| He, as the human half of a dyad | in each session he opens | that session's own expression folder | another expression |
| He, as operator | whenever he chooses | `system/direction.md`, `system/targets/`, `TAGS.md`, the machinery | award or remove a tag; approve a landing; choose pairs; grade a meeting |
| An expression's agent in its first session (the dyad's LLM half) | during the session | its own folder only (enforced by a hook) | other expressions; the basis |
| An expression's agent started by the machine (`claude -p --bare`) | in meetings | a new content for its own expression | anything else. It never sees tests or history |
| Subagents | inside a session | nothing directly; they report to the session | they are not expressions: "subagent would be this, the latter, the within unit simulation" (report, Fork 1) |
| Basis runner (deterministic code plus pinned models) | on hooks, on target arrival, on a timer | lines (test results), `main` (landings), `rounds`, ledger, `works/` | what any expression expresses, beyond committing what that expression's own agent wrote |

---

## 2. The objects, precisely

### 2.1 Tags

- **The set.** T = {`heritable`, `irreducible`, `teleonomic`; `coherent`, `falsifiable`,
  `indexable`; `parameterizable`, `corrigible`, `localizable`; `covariant`, `coaxial`, `chiral`}.
  These are the twelve in TAGS.md, committed in 156e33f after his "yeah" (C35).
- **The four sets of three.**
  - G = germs/ column: `heritable`, `irreducible`, `teleonomic`.
  - C = conceptual/: `coherent`, `falsifiable`, `indexable`.
  - F = formal/: `parameterizable`, `corrigible`, `localizable`.
  - D = foundational/: `covariant`, `coaxial`, `chiral`.
- **A tag configuration** is τ ⊆ T, stored as a 12-bit mask. Two expressions can meet iff
  `a & b != 0`. (R) C3 §I.7: O(1) per test; neighbours by inverted index; degrees by subset-sum
  in under 0.1 s for 100,000 expressions.
- **(W)** "tags are not a timely status. they are fundamental." (T13). "we're still describing
  attributes of a singular expression, not a configuration of multiple." (T45).

### 2.2 An expression

- **id.** Eight random base32 characters, drawn at registration. They encode no time and no author.
  (W) put to him: "An idea needs a permanent ID that isn't its path"; Will: "agree with 1 and 2"
  (turn 55). The scheme is open (README). (M) eight characters rather than six: at 10,000
  expressions the chance of any collision is about 5·10⁻⁵ against about 0.05 for six. A collision
  check runs at allocation in any case.
- **label.** The first line of `expression.md`, a few words the dyad writes. Anything cited to him
  is cited by its label. (W, before v4, never withdrawn) "when you cite them to me ever, for each
  one to go by a semantic label not a number bc i dont have an indexed memory in my brain like u do"
  (W0089).
- **content c_e.** The files of its folder and nothing else:
  - no tags, no author, no time, no source marks;
  - `expression.md` is required, and anything else is free;
  - a size cap K (parameter; (M) 8,000 tokens to start).

  (W) "if the unit is expression then state is confined to literally what that expression
  expresses" (C48, "to my mind"). (R) the cap: performance becomes "increasingly unreliable as
  input length grows" in 18 models (Chroma, via `germs.md`). The cap also keeps the cost of a
  meeting bounded.
- **line `x/<id>`.** An orphan branch whose tree is the folder's files at its root.
  - It gets one commit per change of the expression's content.
  - Commit messages carry the event: what ran, input hashes, outputs, test results.
  - Author, committer and dates are fixed constants, so a commit's hash depends only on its tree,
    parent and message. (R) C4 §1.6, a local run: the same tree under two authors gave the same tree
    hash, and fixed identity and date gave the same commit hash twice.
  - The line is the expression's own history, kept apart from what it expresses.
- **landed copy.** `<area>/<id>/` on `main`, equal to some earlier line head.
- **head tags** τ_head are the test results on the line head's content. **Landed tags**
  τ_landed are the tags recorded at the last landing.
- **(W)** "there is only one type of expression." (T01). "there are only expressions and
  attributive tags." (C09).

### 2.3 Placement: area(τ) (M; the assortments are open in README and TAGS.md)

```
area(τ) = foundational  if D ⊆ τ
        = formal        else if F ⊆ τ
        = conceptual    else if C ⊆ τ
        = germs         otherwise
```

- It is total and deterministic, and no tag is a prerequisite for another.
- A folder's three tags, held together, permit that folder. The fixed order is used only when an
  expression holds two complete sets.
- An expression in `germs/` has completed no later set. Holding `germs/`'s own three moves nothing.
- Grounds:
  - (W) "THE TAGS" (turn 55); item 4, "The tags decide where an idea sits", called "unequivocally
    true" (turn 56); "the idea itself can move between conceptual formal and foundational. an idea
    that is merely a concept need not remain a concept forever" (turn 54); "i said there are 2-3
    tags per folder. why would you then say that one tag alone moves an expression into a folder?"
    (T11).
  - (L) "if not overtly designed to be a "one is a prerequisite for the next", […] each 3-tag
    permissions of folders are permissions unto themselves" (C28, asked as a question); "i just
    think there needs to be a clean deterministic way to map these folders" (turn 45); "it is just
    conceptual to formal to foundational" (turn 38).
- The alternatives are in fork F5.

### 2.4 The meeting graph G

- **Vertices.** Expressions that are alive (τ_head ≠ ∅), have no live session, and are within the
  size cap.
- **Edges.** e ~ f iff τ_e ∧ τ_f ≠ ∅. (W) "yes, share at least one" (C45).
- **(R)** C3 (exact arithmetic, all n). This is the random intersection graph with threshold 1 and
  m = 12. It is a union of at most 12 cliques, one per tag, and at most 12 expressions can be
  pairwise unable to meet. For tag sets of k random tags, P(two meet) is:

  | k | 1 | 2 | 3 | 4 | 5 | ≥ 7 |
  |---|---|---|---|---|---|---|
  | P(two meet) | 0.083 | 0.318 | 0.618 | 0.859 | 0.973 | 1 |

  Real tag sets are not random, so these numbers indicate. They do not predict.

### 2.5 The basis

The basis is everything a session, a test or a meeting reads that is not an expression: `TAGS.md`,
the direction, the targets, the machinery, the model pins, the rounds and the ledger. Put to him:
"`system/` stands apart as a shared basis. The relation to it is "is read against", and no
expression moves into it." Will: "this is good and right. there's a lot more to settle on these last
two folders, but our current understanding is right." (C12).

### 2.6 Works

See §3, stage H.

---

## 3. The lifecycle, stage by stage

Each stage gives: what happens, who runs it and when, what goes in and comes out, what is written
and committed, what it costs, what it rests on, and what breaks it.

### Stage A. At rest

- `main` holds the root files, `TAGS.md`, `system/` and `works/`, plus one folder per landed
  expression at `<area>/<id>/`. Each expression has its line.
- The ledger is regenerated after every ref update (the `committed` state of the
  `reference-transaction` hook, or the runner's own loop).
- `git log main` is the list of every landing. That makes it the list of everything that was
  "sorted and dispositioned". (W) turn 27; item 11, put to him: "Good work should get dispositioned
  much sooner, and the next agent should know it exists."; Will: "unequivocally true" (turn 56).

### Stage B. A session starts: the expression comes into being

**What happens.**
1. He opens Claude Code in the v4 checkout. The project hook `SessionStart` fires with
   `source: "startup"`.
2. The runner allocates an id and creates a worktree of `main` with an empty folder
   `germs/<id>/`.
3. It writes a row to its session table (local state, not in git): id, tool, `session_id`,
   `transcript_path`, `cwd`, time.
4. It returns a short `additionalContext`, which is "String added to Claude's context at the start
   of the conversation, before the first prompt" (vendor docs). Five lines, for example:
   ```
   You are the LLM half of a new expression, id k3v9qd7m.
   Write only in germs/k3v9qd7m/.
   What exists: system/ledger.tsv (read it when you need it).
   When the human types /tags, what you wrote is tested.
   ```
5. His first prompt reaches `UserPromptSubmit`. The runner stores it verbatim in
   `system/prompts/<id>.txt` (gitignored), puts its hash in the session row, and queues it as a
   target (stage F).
6. If he closes the session without typing anything, the registration is voided: no human prompt,
   so no expression.
7. A `PreToolUse` hook blocks writes outside `germs/<id>/` (exit code 2: "Exit with code 2 to
   block the action").

**Rests on.**
- (W) "each expression starts out with a new session. every session started gets this treatment.
  the presupposition is that fundamentally it will always start with a human writing a prompt for an
  LLM call and then everything snowballs from there" (W2823); "In via the new LLM sessions which
  introduce new expressions" (C53, "Just presume").
- (W) "expressions don't impose their adjudication on other expressions" (T01). The write block is
  its mechanical form [mine].
- (W) "they're supposed to be a few lines" (W1462, of agent instruction files).
- (R) context files: agents follow what such files name. Repository overviews in them did not help
  (Gloaguen et al., via `system.md` R2.2). So the injected text is a pointer, not a dump.

**What counts as a new session** (fork F3):
- `startup` is new, and so is `clear` ("after `/clear`").
- `resume` and `compact` continue the same expression.
- `fork`, "a new session forked from an existing one", continues the same expression. The report's
  record of Fork 1 says "a branch of an expression never becomes its own expression" (Will, T02:
  "fork 1 is right.").

**Other tools.** Codex, Cursor and ArkenOS sessions are registered by a harvester that scans their
transcript folders every minute, for sessions whose working directory is the v4 checkout. It finds
them where v3's `tools/will_said.py` looks. Those sessions get registration only. They get no id at
start, no write block and no injected pointer. This is a real gap (§5.6).

**Written.** Nothing in git.

**Cost.** Negligible.

**Breaks if.**
- A session is opened outside the checkout.
- A tool has no start hook.
- He pastes an agent-written boot prompt. That is still human-entered, so it counts as a new
  expression under F3 [mine].

### Stage C. During the session

- **What the dyad writes.** The dyad writes the expression into `germs/<id>/`: `expression.md`,
  with the label first, plus any further files, such as a worked case or a small script.
- **Content code is not shared code.** The checker fails any import of a path under an area folder.
  (W) put to him: "Shared code must not live inside ideas. A moved folder breaks every import from
  it."; Will: "agree with 1 and 2" (turn 55).
- **The session can read everything**: the ledger, every landed expression, the basis. That is how
  the next agent knows what exists. (W) item 11 (turn 56).
- **Subagents are within-unit simulation and get no id.**
  - Claude Code's `SubagentStop` gives the subagent's transcript as `agent_transcript_path`, "the
    subagent's own transcript stored in a nested `subagents/` folder" (vendor docs). So a subagent's
    work is already filed under its parent.
  - (W) "within units there is also simulation but that stays confined to to boundaries of that
    unit's competencies. subagent would be this, the latter, the within unit simulation. think of it
    as derivative logic in the formal sense. traversing counterfactuals with the internal goal of
    fleshing out where an internal truth may/may not be preserved" (report, Fork 1; T02).
- **`/tags`** is a slash command. The runner commits the folder to the line, runs the tests, lands
  the expression if its tags changed, and reports back into the session. (L) "maybe there should be
  a / command that is quick and easy where it's like this has risen to the level of "tag-worthy"
  which itself is a tag and thus makes it enter into the tag system." (turn 27, "spitballing here").
  It does not bring back `tag-worthy`. "the first tag is a sense of computational heritability"
  (T09) replaced that.
- **Written.** A commit on `x/<id>` at each `/tags`, and a landing on `main` only when tags change.

### Stage D. The session ends: tests, first tags, landing

**Trigger.** `SessionEnd` (any reason except `resume`). The hook only queues the work, because
"SessionEnd hooks have a default timeout of 1.5 seconds" (vendor docs). The runner then:
1. makes a final commit of the folder to the line;
2. runs the twelve tests on the line head;
3. lands the expression if its tag configuration changed;
4. removes the worktree.

**The tests (M in form; their criteria are open: README "Every tag's criterion and test").**
- Each test is a fixed procedure written in `TAGS.md` and run by the basis runner.
- It runs as a short headless sub-session on a pinned model, with `--bare`. It is given only the
  expression's content, plus, for a tag that faces a system, fixed basis material the test names.
- It must answer with a verdict and pointers, as `file:line` spans. The runner then checks every
  pointer mechanically: the file exists, and the quoted span is in it.
- Results are cached by (content tree hash, test id, test version, model id). The same content is
  never tested twice, so a tag cannot change while its content stands still.
- These tests are "within-unit" in what they read and simulate, and out of the unit's reach in how
  they run.

**What each part rests on.**
- (W) "the changing nature of them within a system only has to do with simulating them against the
  system itself, that is simulation on both levels. right now we are talking about within-expression
  simulation." (T13).
- (R) LLM checkers confirm presence well and declare absence badly:
  - On CONSORT items, F1 was above 0.85 where an item was present and rarely above 0.40 where it was
    absent.
  - On PRISMA, four LLMs overestimated adherence by 23 to 30 points.
  - (`conceptual.md` R2.1. Hypotheses: medical reporting checklists, so this transfers in kind, not
    in number.)
  - So every criterion is written as presence with a pointer, and absence is checked mechanically.
- (R) A coding agent "removed the logging" that a detector relied on, and that happened more often
  when the checks were not hidden (Darwin Gödel Machine, App. H, via RS "carrier", S2). So no
  meeting agent ever sees a test procedure.

**Five example tests** (M). They are needed for §4 and built on TAGS.md's meaning lines, which are
the agent's wording that he accepted:

| Tag | Its meaning (TAGS.md) | Test form [mine] |
|---|---|---|
| `heritable` | "Something from the session persists as state a later session can load, with an identity it can point at." | A **cold reader** (a fresh sub-session that sees only the folder) states what the expression holds, in at most five sentences, each with a pointer. Pass if there is at least one such statement and every pointer resolves. Put to him (T08): "The germ line is what a later session can load." … "Is the first tag the mark that something from the session became heritable?"; Will: "yes, now we're talkin. the first tag is a sense of computational heritability." (T09) |
| `irreducible` | "Nothing can be cut from it without losing its internal truth. It is found by simulation within the expression, and holds only within the reach of the expression's own agent." | Leave one section out: for each section s, a cold reader given the content without s says whether the holding statement is still fully expressed. Pass if no section can be cut without loss. This is his "traversing counterfactuals with the internal goal of fleshing out where an internal truth may/may not be preserved" (Fork 1) |
| `coherent` | "The parts of the expression fit each other. It implies nothing bigger than the expression." | A cold reader looks for two statements that cannot both hold and must point at both. Pass if none is found. This is an absence check, with the over-award risk named above |
| `falsifiable` | "falsifiable/ is what theoretically makes it a candidate for facing any system. it says nothing of which system, just that theoretically it is plausibly system-facing" (T22) | The content states at least one condition that would show it wrong, with a pointer. Pass on presence |
| `indexable` | "It can be tied by a real link to something in a system." A system, not this one: ""this" should be "a"" (T38) | The content holds at least one link to something outside itself (a file, URL or dataset) that resolves, and a cold reader points at a statement that depends on it |

**Test independence** (fork F6). All twelve run on every new content. None is a prerequisite.
Unloadable content simply fails nearly everything. (L) C28: "if not overtly designed to be a "one
is a prerequisite for the next"", asked as a question. Running `heritable` first and stopping on failure would save about eleven cheap calls per
unloadable content, but it would make `heritable` a prerequisite.

**The landing** (M mechanics, W condition).
1. The runner reads τ_old (landed) and τ_new (head). If they are equal, nothing lands.
2. Otherwise it builds the new `main` tree. That is the old tree, minus `area(τ_old)/<id>/` if
   there was one, plus the line head's tree at `area(τ_new)/<id>/`.
3. It makes one commit. Its message is the landing event: id, line head, tags before and after,
   area before and after.
4. It moves `refs/heads/main` from old to new by compare-and-swap. If `main` moved meanwhile, it
   rebuilds on the new `main` and tries again. Landings touch disjoint folders, so the rebuild is
   always clean (§5.5).
5. The `reference-transaction` hook checks the one rule in its `prepared` state (§6).

**Cost** (M estimate, unmeasured). One test call is about 10,000 tokens in and 1,000 out. On Sonnet
5.5 at $2 in and $10 out per million tokens (vendor price table, via C4 §7), that is about $0.03. The
twelve tests plus about five leave-one-out calls come to roughly $0.50 per new content. The Batch
API halves that for tests that can wait.

### Stage E. Alive in `germs/`

- An expression with τ_head ≠ ∅, no live session and content within the cap is a vertex of G.
- If it shares no tag with anyone, it is **isolated**: alive, but it cannot meet (§5.2).
- **Its status is read off its tags**:
  - area = area(τ);
  - alive = τ ≠ ∅;
  - isolated = no shared tag;
  - unlanded = line ahead of its landed copy.

  (W) "do away with live and archive. the status can be deduced from the tagging schema" (turn 45).
  The only states are the ones the tags give. There is no live or archive folder.

### Stage F. A round: meetings

**Trigger.** A target arrives. That is either a captured opening prompt (stage B), or a sealed
target of his whose time has come. Rounds run one at a time. A round may hold several meetings.
Each meeting is one step. (W) put to him: "Is "this" the kernel: one meeting of two expressions is
one step, and what each expresses afterward depends only on that juxtaposition? My pick is yes.";
Will: "yes" (C49).

**Parameters** (all in the basis; changing any of them is a basis change, §7):
- m: pairs per round;
- δ: tie fraction;
- b_hi, b_lo: change budgets;
- r_min: relevance floor;
- K: size cap;
- the pinned embedding model, scoring model, and change and test models.

**The steps.**

**F1. Freeze.** Record the line heads of every eligible expression. This is the round's snapshot.

**F2. Relevance.** r_e = cosine(embed(x), embed(c_e)) under the pinned embedding model. If fewer than
two eligible expressions have r ≥ r_min, the round is skipped. The target is spent anyway, because
it would grade nothing. (R) "A target that both predictors handle alike grades nothing" (RS
"target"; Ficici 2004, loss of gradient).

**F3. Draw.** Draw a matching of m disjoint pairs from G's edges, each with weight r_e·r_f, without
replacement.
- (W) the gate (C45). (M) the weighting.
- (R) the draw is not neutral, and "no source says which rule is best" (RS "pairing", S2:
  Hindersin–Traulsen; Riolo, Cohen, Axelrod: 73.6% against 2.1% donation with 3 pairings against 1).
  So the draw is a parameter, fixed for an epoch and logged.

**F4. Score.** s_e = L(x | c_e) = −log₂ P(x | c_e) bits, under the pinned local scoring model. The
same for f. L(x) with empty context is logged for reference only.
- (L) "both expressions must predict the thing on their own terms. This makes each simulation
  gradable so to speak" (C51).
- (R, S1) raw conditional code length is a strictly proper log score for the forecaster "the model
  conditioned on c_e" (Gneiting–Raftery 2007 §3, §4.1; Delétang et al.; via RS "grading"). The
  hypotheses hold by algebra.
- Normalising by L(x) gives Gneiting–Raftery's skill-score form, which they call "generally
  improper, even if the underlying scoring rule S is proper" (§2.3). So the two scores are compared
  raw, on the same x, and never normalised.
- (R, S2) each is graded against the outcome only, never against the other (RS "grading": Vovk's
  prequential principle; Watson–Pollack).
- (R) hosted APIs do not return log-probabilities of text you supply, so the scorer has to be a
  local open-weight model (RS "carrier"; P4).
- His machine is an M4 with 24 GB (SPEC). The speed is untimed.

**F5. Budgets.**
- If |s_e − s_f| < δ·L(x), both get b_lo. A single outcome cannot separate luck from merit: "if the
  players (classical or quantum) win for a single run, we cannot conclude anything: they could have
  been lucky at guessing" (Brassard–Broadbent–Tapp, via RS "comparison", S2). Schlag 1996 §6 makes
  the same point of imitation: it cannot tell lucky payoffs from certain ones (via RS).
- Otherwise the one with the higher cost (the worse predictor) gets b_hi, and the better gets b_lo.
- (R) where a grade decides a transfer, the sources move material from the better unit to the
  worse (RS "crossing").
- (L) "the winner should maybe get a tag, or maybe be able to acquire certain constituent parts of
  the loser, idk. Maybe both/neither. Idk" (C36). So both may take, and the worse may take more.
- Start (M): δ = 0.02, b_hi = 0.30, b_lo = 0.10 of the content's tokens.

**F6. Change.**
- Two headless sessions run, one per expression, each on a pinned model with `--bare` and in a
  temporary directory.
- Each is given:
  - its own content;
  - the partner's content, with the label line and every id string removed;
  - x;
  - its own score and the partner's;
  - its budget.
- Its instructions are fixed in the basis: rewrite your own content; change at most b of it; take
  anything you judge worth holding, in your own terms; never say where anything came from.
- The output is a new content. The runner checks mechanically:
  - the changed fraction is at most b;
  - no partner label or id appears;
  - the size is at most K.
- Each expression's own agent rewrites only itself. That is (W) T01 ("expressions don't impose
  their adjudication on other expressions") and (W) C46 ("they always stay two. Which is not to say
  that each individual expression doesn't mutate and evolve").
- (W) put to him: "One's signal becomes the other's memory. Levin: what crosses carries "no metadata
  ... marking its origin", so the receiver holds it as its own."; Will: "this is crucial. yes."
  (C47).
- (R) stripping identifiers does not remove a text's marks of its producer. LLMs reach
  "non-trivial accuracy at distinguishing themselves from other LLMs and humans" (Panickssery et al.
  2024), and "the translator superimposes his characteristics on the texts" (Cilibrasi–Vitányi;
  both via RS "crossing"). So no mark of origin (C47) holds for explicit marks only.
- (R) a language-model rewrite of one unit conditioned only on itself tends to cycle: "in 87% of
  chains, over 93% of mutations revisit" (Gurkan et al. 2026, via RS "change"; one parent, no
  selection). Here each rewrite also sees a foreign content and a target that is new each time.
  Those hypotheses differ, and the risk is still named.

**F7. Commit both lines atomically.** The runner uses `git update-ref --stdin` with the expected old
heads of `x/<e>` and `x/<f>`. (R) "If all <ref>s can be locked with matching <old-oid>s
simultaneously, all modifications are performed. Otherwise, no modifications are performed"
(git-update-ref, via C4 §1.4). If either head moved since F1, the meeting aborts and is logged as a
step that changed nothing.

**F8. Retest** both new heads, with the cache.

**F9. Land** each expression whose τ changed. One with new content and the same tags stays ahead on
its line. Its content changed, but nothing "moved" in the sense of §6.

**F10. Record.** One commit on ref `rounds` records:
- target hash;
- snapshot;
- pairs;
- scores;
- budgets;
- change-session ids and input hashes;
- model ids;
- costs (`total_cost_usd` from headless runs, which the vendor calls "client-side estimates");
- outcomes.

**Who runs what.** The basis runner runs F1–F5 and F7–F10. Each expression's own agent runs F6. This
answers his open "who carries out a kernel" ("i really am not sure", C50) with none of the agent's
three single options. It has the shape the three fields he named gave the agent at C51: two units
plus a boundary that belongs to neither, "a shared surface both write to and read from, with no one
holding both" (the agent's report on Fields and Glazebrook, which his C51 answered).

**Cost of a meeting** (M estimate, unmeasured).
- Scoring is local: two forward passes, seconds.
- Change is two calls of about 25,000 tokens in and 4,000 out: about $0.18.
- Retest is about 2 × $0.50.
- That is about $1.20 per meeting.
- He opens about 10 sessions on an active day, 23 at peak (measured from session files on
  2026-11-25, Claude only: `germs.md` R2.3). With m = 2, that is roughly $24 a day.
- For comparison, Claude Code averages about $13 per developer per active day (C4 §7).

### Stage G. Moving between folders

- Moving is part of landing. The runner computes area(τ_new). If it differs, the folder's path on
  `main` changes in the landing commit, and the id stays the same.
- References by id do not break, and nothing else moves.
- Moves can go backward when a tag is lost (§5.4).
- (W) turn 54, turn 55, T11.
- (L) "you could think of "thing" as like a bill on capital hill the cartoon. just starts as a germ
  and goes through each house and process." (turn 37). That ordered picture is kept only as the
  tie-break order in area().

### Stage H. Becoming part of a work

- **A work begins as an expression like any other.** He opens a session whose purpose is to put
  expressions together. Its expression, the **configuring expression** E_w, holds as its content a
  configuration:
  - which expressions, by id;
  - how they fit;
  - what context they are put to work in;
  - how the construction is built.
- E_w lives in `germs/` to `foundational/` by its own tags, like every expression.
- **The bridge.** When E_w has landed with at least one tag, and every member it names is landed in
  `foundational/`, the runner builds `works/<id of E_w>/` inside that same landing commit, so the
  one rule holds. The folder holds:
  - `configuration.json`: member ids and their landed content hashes;
  - `built/`: the output of E_w's build steps, run in a sandbox;
  - `status.json`, computed: are all members foundational, and did the build succeed.
- **Rebuilds.** The construction is rebuilt in any later landing of E_w or of a member. If a member
  leaves `foundational/`, the status reads incomplete, and the last complete build stays, pinned by
  its hashes.
- **One expression, several works.** One expression may sit in several works unchanged. A work
  changes none of its members.
- **Grounds.**
  - (W) "for works/ these will be, in other words, expressions of expressions. they will be
    congifurations of an expression or multiple or whatever." (C09); "actual configurations of
    expressions plural, applied" (T48); put to him: "Foundational bridges to `works/`. That bridge
    is "becomes part of"."; Will: "this is good and right" (C12); "the expressions as singular units
    never live anywhere besides the folders from germs to foundational" (C12). E_w never enters
    `works/`. Only its construction does.
  - (W) "there is only one type of expression" (T01): E_w is that one type.
- **Colour** [mine]. His open question: "does the colorization of the expression happen before the
  expression is configured into a work? or after?" (T49). Here members carry no context of their
  own. They carry only their orientation to THIS system, through `chiral`. The context ("color")
  enters with the configuration in E_w. So: hand before, colour at configuration. That sits between
  his two senses: "an installable codebase is uncolorized. it needs inputs" and "that same codebase
  will probably fail operationally if not designed with some color and context and end use cases in
  mind" (T49).

### Stage I. Dying out, staying isolated, coming back

- **Dying out.** If τ becomes ∅, the expression leaves G and meets no one. By area() its landed
  copy falls back to `germs/`. It stays on disk and in the ledger, marked not alive.
- **Coming back.** Its content changes only through meetings, and it can no longer have any. So it
  comes back only if a test definition changes in a way it now passes. Death is near-permanent.
- **Isolation.** An expression whose tags nobody else holds is alive but frozen until someone else
  earns one of its tags.
- **Continuing work.** Work on a theme continues through new expressions, never by editing old
  ones. A new session loads an old expression, and that is what `heritable` tests. Its new
  expression then meets the old one, and what crosses becomes its own.
- **Grounds.** (W, secondhand) expressions "die out or evolve" (report §2 G5; the words around it
  are lost). (R) deleting by timer drove contributors away (Khatoonabadi et al. 2023), and kept
  "unpromising" stepping stones mattered in MAP-Elites, novelty search and the Darwin Gödel Machine
  (`germs.md` F3–F4). So nothing is deleted. Dormancy is read off the tags.

---

## 4. Worked example (invented throughout)

Every id, label, prompt, number and time below is invented to show the machine running. **No
prompt here is his. Each is marked "invented".**

**The repository before.** 42 registered expressions, 27 of them alive. Among them:

| id | label | landed in | tags |
|---|---|---|---|
| `7rtwb2pk` | "context that compresses badly has changed" | `conceptual/` | `heritable`, `coherent`, `falsifiable`, `indexable` |
| `t6a1jr8v` | "windowed surprise with a known compressor" | `formal/` | `heritable`, `coherent`, `falsifiable`, `indexable`, `parameterizable`, `corrigible`, `localizable` |
| `4hsn0cqe` | "why a harness wants a goal" | `germs/` | `teleonomic` only (nobody else holds it) |

**Day 1 (2026-12-03), 14:02:11.** He opens Claude Code in the v4 checkout.
- `SessionStart` (`startup`). The runner allocates `k3v9qd7m`, makes a worktree with
  `germs/k3v9qd7m/`, and injects the five-line pointer.
- At 14:02:40 he types P1 (invented): "when a feed's next chunk suddenly costs more bits to compress
  than the model expects, something upstream changed. can the cost of reading be the signal itself,
  read ahead of the change?"
- `UserPromptSubmit` stores P1 in `system/prompts/k3v9qd7m.txt` (gitignored) and queues it as
  target t-118.
- Round R-118 runs on other pairs. `k3v9qd7m` cannot meet: its session is live and it has no tags.

**14:02–15:08, the session.**
- The dyad writes `expression.md` (label: "cost of reading as a change signal") and `case.md`, a
  worked case on a toy stream with numbers. It also writes `check.py`, a script that is content and
  that nothing outside imports.
- A subagent tests a counterfactual: "if the stream is stationary, does the signal vanish?" Its
  transcript lands under the session's `subagents/` folder, and the session folds the result into
  `case.md`. No new expression is made.
- At 14:41 he types `/tags`. The runner commits the folder to `x/k3v9qd7m` (commit c1) and runs the
  tests on tree h1. `heritable` FAILS: the cold reader could not state what the folder holds, and
  two of its pointers did not resolve. All twelve fail and nothing lands. The session sees:
  "heritable: not yet — a cold reader could not state what this holds."
- At 15:08 the dyad has rewritten `expression.md` into one stated claim and a worked case. He types
  `/tags` again, which makes commit c2 on tree h2. The results:

  | Tag | Result | Why |
  |---|---|---|
  | `heritable` | pass | three statements, all pointers resolve |
  | `coherent` | pass | — |
  | `irreducible` | fail | the section "related reading" can be cut with no loss |
  | `falsifiable` | fail | no condition would show it wrong |
  | `indexable` | fail | the dataset is described, not linked |
  | the other seven | fail | — |

  τ goes from ∅ to {`heritable`, `coherent`}.
- **Landing L-311**, one commit on `main`, message:
  ```
  {"event":"landing","id":"k3v9qd7m","line_head":"<c2>","tags_before":[],
   "tags_after":["heritable","coherent"],"area_before":null,"area_after":"germs"}
  ```
  The `reference-transaction` hook checks it: tags changed, and the area matches area(τ). It
  passes.
- The ledger gains:
  ```
  k3v9qd7m  cost of reading as a change signal  germs  heritable,coherent  ahead 0  alive
  ```

**15:10.** He exits. `SessionEnd`: the final commit equals c2, so nothing new is tested. The
worktree is removed. His session cost him what his sessions always cost. The tests cost the basis
about $1.

**Day 1, 16:40.** He opens a new session, which becomes `j8c4u1ty`, with P7 (invented): "what is the
cheapest way to tell that a regime change is coming in a stream we already pay to read?" That
queues target t-121, and round R-121 starts at 16:41, after a 30-second wait for more arrivals.

- **F2.** Relevance to P7: `k3v9qd7m` 0.71, `7rtwb2pk` 0.64, `t6a1jr8v` 0.40, the rest below 0.3.
- **F3** (m = 2). Draws (`k3v9qd7m`, `7rtwb2pk`), which share `heritable` and `coherent`, and one
  other pair.
- **F4.**
  - L(P7) = 412 bits, logged for reference.
  - L(P7 | k3v9qd7m) = 353.
  - L(P7 | 7rtwb2pk) = 372.
- **F5.** The gap is 19 bits, above δ·L(x) ≈ 8. So `7rtwb2pk` (worse) gets 30% and `k3v9qd7m`
  (better) gets 10%.
- **F6.**
  - `7rtwb2pk`'s agent rewrites 18% of its content. It adds, in its own words, that the cost of
    compressing the next chunk can warn of a change before the content itself shows it. It names
    no source.
  - `k3v9qd7m`'s agent rewrites 6%. It takes, from the partner's sharp way of stating what would
    refute it, a condition of its own: "if the generating process is stationary, the cost must stay
    flat; a rising cost under stationarity would show this wrong."
  - Both pass the mechanical checks.
- **F7.** One atomic ref transaction moves both lines.
- **F8.**
  - `k3v9qd7m` on its new tree: it keeps `heritable` and `coherent` and gains `falsifiable`. The
    rest fail.
  - `7rtwb2pk`: all four tags are kept, and nothing changed.
- **F9.**
  - **Landing L-319** for `k3v9qd7m`: tags {`heritable`, `coherent`} → {`heritable`, `coherent`,
    `falsifiable`}. The area stays `germs/`, because `indexable` is missing from C.
  - `7rtwb2pk` does **not** land. Its content changed and its tags did not, so its line is now one
    step ahead of its landed copy. The ledger shows `ahead 1`. This is failure case §5.3.
- **F10.** Round record R-121 on `rounds`. Total about $2.60: two meetings at about $1.20, plus
  scoring.

**Day 2, 09:15 and 09:16.** He opens two sessions in two terminals: `a5ze3k9r` and `b7qh2n4w`.
- Both write only their own folders.
- Both end at 10:02:07 and land in the same second. `a5ze3k9r`'s compare-and-swap on `main`
  succeeds. `b7qh2n4w`'s fails because `main` moved.
- The runner re-grafts `b7qh2n4w` onto the new `main`. The folders are disjoint, so the result is
  clean, and it lands.
- Their two prompts queue rounds R-130 and R-131, which run one after the other.
- `b7qh2n4w` was live when R-130 froze its snapshot, so it was not eligible. This is failure case
  §5.5.

**Day 4, round R-150** (target, invented: "which public sensor feeds would make a fair test of
reading-cost warnings?").
- `k3v9qd7m` meets `7rtwb2pk` again. `7rtwb2pk` is now at its line head, which carries the Day-1
  change.
- `k3v9qd7m` takes, at 10%, a link to a public tide-gauge feed. Its new `case.md` depends on it.
- `indexable` passes: the link resolves, and the cold reader points at the statement that uses it.
- τ now holds C = {`coherent`, `falsifiable`, `indexable`}.
- **Landing L-377** changes the tags, and area() gives `conceptual/`. The commit removes
  `germs/k3v9qd7m/` and adds `conceptual/k3v9qd7m/`. The id is unchanged.

**Days 9–20.** In several rounds, `k3v9qd7m` gains three tags:

| Tag | What its content came to show [mine forms] |
|---|---|
| `parameterizable` | it states that the window length w and the threshold θ may vary, and that the claim may not |
| `localizable` | it states one located case: one named feed, one week |
| `corrigible` | it names where an error would sit (the assumption of a fixed compressor) and how that is repaired, and a cold reader finds the same claim before and after its last change |

F ⊆ τ, so landing L-402 moves it to `formal/`.

**Day 23, round R-260. A tag is lost** (§5.4).
- `k3v9qd7m` scores worse than `t6a1jr8v`. With a 30% budget it takes that one's account of its
  parameters, in its own words.
- The rewrite drops its account of where its error would sit, so `corrigible` fails on the new tree.
- F is no longer complete. C still is. **Landing L-418** moves it back to `conceptual/`.
- Day 27: a later round restores the error account, `corrigible` passes, and it goes back to
  `formal/`.

**Day 35.** He edits `system/direction.md`, an operator act. New text (invented): "early warning on
feeds we already pay to read; cheap before accurate."
- That is a basis change. The runner retests `chiral` (and any test that names the direction) for
  every alive expression. Some expressions gain `chiral`, and some lose it. Each tag change is its
  own landing.

**Day 40.** `k3v9qd7m` holds D = {`covariant`, `coaxial`, `chiral`} and lands in `foundational/`.
- `covariant`: its claim keeps its form when the window is rescaled, and θ rescales by a stated
  factor.
- `coaxial`: its own account of its corrections, kept in its content in its own words, shows one
  line of correction.
- `chiral`: its test [mine form] compares the fit of its content to the direction and to the mirror
  direction ("late, costly, accurate"), and it takes up one and not the other.

`t6a1jr8v` reached `foundational/` on day 38.

**Day 41.** He opens a session with P50 (invented): "put the reading-cost warning pieces together
into something that runs on our feeds each morning." It becomes `w2m6h9za`, a configuring
expression.
- Its content names `k3v9qd7m` and `t6a1jr8v`, the feeds, the output, and the build steps.
- At session end it earns `heritable` and lands in `germs/` (landing L-455).
- Both members are in `foundational/`, so the same commit L-455 also writes `works/w2m6h9za/`:
  `configuration.json`, `built/` (a morning script and its note) and `status.json` (complete,
  build ok).
- `git log main` shows that one landing. `w2m6h9za` itself stays in `germs/`, and only its
  construction lives in `works/`.

**Day 52.** He changes the direction (invented) to "early warning on feeds and on agent context
windows".
- `t6a1jr8v` fails `chiral` against the new direction, so it lands in `formal/` (landing L-501).
- In the same commit, `works/w2m6h9za/status.json` becomes "incomplete: t6a1jr8v not
  foundational". The last complete `built/` stays, pinned by its hashes.

**Two expressions this example did not need.**
- `m2p8xa4c` (day 1, 14:30). He asked one quick question, invented: "where did the tag directory
  end up?", and closed the session. Nothing was written, and `heritable` failed on the empty folder.
  It never lands. The ledger shows `m2p8xa4c  (none)  —  —  ahead 1  not alive`. Its prompt still
  served as target t-119, and that round was skipped by the relevance floor. This is failure case
  §5.1.
- `4hsn0cqe`, holding `teleonomic` only, stayed isolated until day 9, when `r4dm8c2x` earned
  `teleonomic`. It met it on day 11. This is failure case §5.2.

---

## 5. Failure cases

Each case gives what happens, what the machine does, what is written, what he sees, what it rests
on, and what is left over.

### 5.1 A session that produces nothing usable

- **What happens.** He asks something quick and closes the session. Or the session wanders and
  writes nothing loadable. "there are sessions that don't reach an idea ever" (T06).
- **What the machine does.**
  - The expression is registered at start and keeps its prompt.
  - At the end, every test fails on empty or unloadable content. τ stays ∅, so it never lands.
  - It sits on its own line (with zero or more commits) and in the ledger as not alive.
- **Its prompt is still useful.** The prompt is still a target. Even an empty session brings the
  operator's direction into a round.
- **If he typed nothing at all,** the registration is voided.
- **What it costs.** Registration, plus one round of tests (about $0.50), or nothing if the folder
  is empty and the runner skips tests on empty content (M).
- **Left over.**
  - About ten sessions a day will pile up as not-alive lines (`germs.md` R2.3).
  - The ledger must not feed them to new sessions. "Context Rot": one distractor hurts, four
    compound it (`germs.md` counter-case).
  - So the injected pointer and the retrieval in stage B show only alive, landed expressions.

### 5.2 An expression that never meets another

- **When it happens.** Its tags are held by nobody else (an isolated vertex), or it has none.
- **Arithmetic** (R, C3). With k random tags each, the share of pairs that cannot meet is:

  | k | 1 | 2 | 3 |
  |---|---|---|---|
  | share of pairs that cannot meet | 92% | 68% | 38% |

  Early on, when tag sets are small, isolation is common.
- **What the machine does.** Nothing forced. The gate is his word (C45), and forcing a pair would
  break it. The ledger marks the expression isolated, with the date. Its content cannot change,
  because it has no meetings and is never edited by later sessions. It returns to the process when
  another expression earns one of its tags.
- **Left over.**
  - A good expression with one rare tag can wait indefinitely.
  - Weighting the draw by rarity of the shared tag would not help an isolated vertex, which has no
    edges.
  - Only new tags on others help. So which tags are earned early shapes who ever meets. This is
    path dependence (R: RS "pairing"; Riolo et al. clusters are "transient").

### 5.3 A meeting that changes no tag

There are two kinds.

**(a) Content changed, tags did not** (`7rtwb2pk` on day 1).
- Under my reading of the one rule (§6), the line moves and `main` does not. The ledger shows
  `ahead n`.
- The next meeting reads the line head, because the Markov state is what the expression now
  expresses, landed or not. So the change is not lost, and it is not "handled" either.
- (R) in Markov-chain sources a step that changes nothing is an ordinary step, a self-loop, not a
  non-step (RS "rule"; Aspnes–Ruppert's "null transition").
- (R) changes that leave the measured property unchanged matter later: neutral mutations
  (Wolfram 2024, via RS), and "hidden variation" that piles up (Levin 2023, via RS).

**(b) Nothing changed at all.** Both took nothing, or the meeting aborted at F7. The round record
says so, and nothing else is written.

**Under the strict reading** (every commit must change a tag), case (a) cannot be recorded. Its
content change is thrown away, or it lives outside git. Tags would then move only in the rare steps
that flip one. Outcomes lie "between complete stagnation (both with extreme strictness or complete
relaxation) and orderly divergence" (Soros, Cheney, Stanley 2016, via RS). This is the decisive
fork F1.

### 5.4 A tag lost

**Three ways it happens.**
1. A meeting changes the content and a retest fails (`corrigible` on day 23).
2. A test definition changes in `TAGS.md`, so every expression is retested.
3. The direction changes, so `chiral` and any test that names the direction are retested (days 35
   and 52).

**What the machine does.**
- The landing records the tag change. area() may move the expression back
  (`formal/` → `conceptual/`).
- If the expression was a member of a construction and has left `foundational/`, the construction's
  status becomes incomplete.
- If the lost tag was the last one, the expression dies out (stage I).

**What it rests on.**
- (W) "can be demoted" (turn 40, an idea, not withdrawn) and "the changing nature of them" (T13).
- "lost" is my word. His verbs are "earned, kept, adjudicated, etc." (05:28), and "kept" implies
  its converse.

**Left over: mass loss.** Changing a test definition retests every alive expression. At 500 alive,
that is about 6,000 test calls, or about $180 at Sonnet prices (M estimate). That is the cost of
his "can always come back to the tags and make change" (C34), and the design makes it visible
before he pays it.

### 5.5 Two sessions writing at once

- **Disjoint by construction.** Each session writes only its own folder in its own worktree, which
  a hook enforces. Two sessions therefore never touch the same expression. Disjoint writes commute
  (Schneider 1990; Shapiro et al. 2011, Def. 2.6; both via C4 §3, §5).
- **Landings that race.** Compare-and-swap on `main`: the loser rebuilds on the new `main`. Because
  landings touch disjoint folders and the ledger is generated rather than committed, the rebuild
  never conflicts. (R) C4 §1.6: edits in different folders gave a clean `merge-tree`, exit 0; edits
  to the same file gave exit 1.
- **A meeting and a live session.** A live expression is not eligible (stage E). If a session ends
  between F1 and F7 and commits to its line, the meeting's transaction fails (old head mismatch) and
  the meeting aborts.
- **Two rounds.** Rounds run one at a time. Concurrent rounds would need cross-round locks on
  lines, and I see no gain in them.
- **The basis.** Two operator sessions editing `TAGS.md` at once is ordinary git: the second merge
  conflicts, and he resolves it. Basis changes are rare and his.

### 5.6 More failures the walk exposed

1. **Tools without hooks.**
   - A Codex or Cursor session is registered late by the harvester.
   - It gets no write block, so it can write into other folders. The checker catches that at
     landing time: `main` accepts no change to an expression whose tags did not change. The write
     never lands, but it sits in his working tree.
   - It gets no injected pointer.
   - Left over: either those tools get the same mechanics, or their sessions stay second-class.
2. **Hooks bypassed.** Client hooks can be skipped: pre-commit "can be bypassed with the
   `--no-verify` option" (githooks), and any hook can be disabled through `core.hooksPath`.
   - The runner audits `main` on every cycle. Each commit must be either a landing that passes the
     check, or a basis commit touching only `system/` and the root files. Any other is flagged in
     the ledger.
   - Only a server-side `pre-receive` cannot be skipped by the client: "If the hook exits with
     non-zero status, none of the refs will be updated" (githooks). v4 has no remote (open).
3. **The model is not deterministic.** "Even with temperature set to 0, the results will not be
   fully deterministic" (Anthropic glossary, via C4 §4), and since the 2026-10-21 API version
   temperature cannot be set at all.
   - Every change and test output is stored: in line commits, and in the test cache keyed by
     content hash.
   - Replay rebuilds `main`, the lines and the rounds from the refs, without calling any model
     again (Fowler: "the response to every external query needs to be remembered"; C4 F7).
   - Local scoring is not bit-for-bit stable across batch sizes either (llama.cpp, via RS
     "carrier"). So batch size is pinned and scores are stored.
4. **A crash in mid-step.** Nothing reaches a ref until F7's single transaction, and landings are
   single commits. A crash loses only temporary files, and the round records an abort.
5. **Gaming.**
   - Meeting agents never see test procedures (DGM: hacking was more frequent when checks were
     visible).
   - His own sessions can read `TAGS.md` and write toward the tests. That is the human aiming, and
     it is allowed. Goodhart is the risk: optimising a fixed proxy makes the true score rise, then
     fall (Gao, Schulman, Hilton 2022, via RS "grading").
6. **Style wins, not substance.**
   - Code length rewards shared vocabulary, length and memorised text: "the translator superimposes
     his characteristics on the texts" (Cilibrasi–Vitányi).
   - In one study the likelihood of one-step predictions improved slightly while reward fell from
     176 to 98 (Lambert et al. 2020; both via RS "grading").
   - Measure it (§12, B4) before the change step is switched on.
7. **Sameness.** Copying from the better unit with no new variation coming in ends absorbed in one
   type (voter and Moran models, replicator, PBT; RS "change", S2).
   - Here arrivals add new expressions all the time. But "No source shows that arrivals act as the
     positive inflow", and no convergence theorem covers an unbounded stream of arrivals (RS
     "change", "other").
   - Measure pairwise similarity over rounds (B5).
8. **Self-fulfilment of the target.** See §5.7.

### 5.7 The target is shaped by what it grades

- **The chain.** He reads the repository and the ledger. His next prompt is then partly shaped by
  the expressions he read. The expressions he read predict him better, gain, and spread.
- **(R)** "When predictions support decisions they may influence the outcome they aim to predict."
  Refitting under that "can fail to converge at all", and the conditions for convergence (smooth,
  strongly convex loss, small sensitivity) fail for text (Perdomo et al. 2020, via RS "target").
- **Why the prompt is still the best of the available inputs.** It is typed before the session's
  model reads anything, and no expression wrote it. A sealed target of his is better still: written
  before the expressions it grades were fixed, and hidden until used. That is the seal-before-scoring
  practice of registered reports, which cut positive results from 96% to 44% in psychology (Scheel
  et al. 2021, via `formal.md` F8).
- **What cannot be removed.** He is inside the loop by design: "this is where the human operator
  comes in I believe. That is the arbiter of determinism." (C52). The pull toward what he attends to
  is the standard he named. It is not a leak to be removed. It is a feedback loop that should be
  watched (B4).

---

## 6. The one rule

### 6.1 His words

| Ref | Text |
|---|---|
| turn 27 (W) | "few starter ideas on this. super easy one is that there's a tag schema for PRs and issues. no issue happens or PR event without a tag changing. that's the only rule. you just have to cross tag change worthy threshold of "thing" before it can be said to have been "handled". […] the rule is that nothing moves without at least one change in tag configuration so to speak." It was framed as "starter ideas" and "spitballing here" |
| turn 56 (W) | Put to him: "6. The one rule is about events. No PR, issue or commit happens without a tag configuration changing." Will: "from your 11: 6 8 9 10 11 4 5 are unequivocally true." "commit" is the agent's word |
| W2902 (W) | "what four rules? i only remember ever saying there is one rule." |
| C09 (W) | "there is no superseding there is no ruling. there are only expressions and attributive tags. rules do not exist." Whether this reaches the one rule is open. The agent's reading, that it is about things that rule, is unconfirmed |
| C56 (unanswered) | Put to him: "Does the one rule apply to every content change inside an expression, or only to moves and events at the folder level?" Will: "so one thing at a time. what does the research actually suggest?" |

### 6.2 Four readings

| | "moves" means | Effect in this machine | His words for | His words against |
|---|---|---|---|---|
| R1 | every commit anywhere | content changes that flip no tag cannot be recorded; only tag-flipping steps exist in git | item 6 "commit" (agent's word, his "unequivocally true") | C46 "mutate and evolve"; turn 27's "PR event", "handled" |
| **R2** | reaching the shared present: a commit to `main` | lines are free; landing needs a tag change of the expression that lands | turn 27 "PR event", "handled", "pushed"; item 11 | item 6, if "commit" means any commit |
| R3 | folder moves and hosted events only | the rule holds by construction, since area() is a function of tags, so it does no work | turn 54 movement words | item 6; turn 27's "nothing moves" as a check on events |
| R4 | the result of a meeting | meeting results that flip no tag are discarded; sessions are free | the SPEC's reading | turn 27 names PRs and issues, not meetings; the stall evidence |

[mine] **I follow R2.**
- R2 is what "PR event" means without a host. A PR is a proposal to land a line into `main`, and
  "handled" is what landing records.
- R2 keeps C46's "mutate and evolve" true between tag changes.
- It turns his founding complaint into a check: "it gets "pushed". to where? idk canon or
  something. […] however invariably the next agent i talk to doesn't even know it exists" (turn 27).
  Under R2, "pushed" means landed. Existence is known from registration onward, through the ledger.
- **What decides between the readings.** His answer to C56. R1 would need a measured rate of tag
  flips per meeting high enough that discarding the rest costs little. B5 measures that rate.

### 6.3 Enforcement under R2 (M, with R for the mechanisms)

**Check A, the `reference-transaction` hook in its `prepared` state, for `refs/heads/main`.**
(R) "a non-zero exit status will cause the transaction to be aborted" in that state (githooks,
fetched 2026-12-01). The hook reads the old and new `main` and passes only if one of these holds:
1. **A landing.** Every path under `germs/`, `conceptual/`, `formal/` or `foundational/` that
   differs belongs to expressions whose landing event in the new commit shows τ_after ≠ τ_before,
   and whose new path is area(τ_after)/<id>/. Under `works/`, only constructions whose E_w or
   members land in the same commit may change.
2. **A basis commit.** It touches only `system/` and root files, and no area folder or `works/`.

The hooks live in tracked `system/hooks/`. `core.hooksPath` points there as a setup step, because
hooks are not versioned by default.

**Check B, the audit.** The runner re-checks every `main` commit after the fact and flags any that
fail.

**Check C, optional, on a remote.** A server-side `pre-receive` cannot be skipped by a client.
Remotes for v4 are undecided (tooling ledger, Open 1). "i do NOT want github to be a loadbearing
part of the workflow" (W0093), so a remote would be a mirror plus this check, never where the work
happens.

**The rule's scope.** It covers commits that touch expressions or works. Basis commits are outside
it, because they are about the machine, not about any "thing" being handled.
- This is (M) and it is a conflict. Item 6, read literally, covers every commit. v4's existing ten
  commits changed no tag (tooling ledger, Tension 1).
- It is fork F1b.

### 6.4 If "rules do not exist" reaches the one rule

Then check A goes, and landing becomes merely possible, not conditional. Everything else still
runs. "Handled" then has no definition, and `main` stops being the record of dispositions. That is
the cost of C09 read broadly. He has not said which reading he means.

---

## 7. The human operator and the source of determinism

### 7.1 His words

- (L) "Well this is where the human operator comes in I believe. That is the arbiter of
  determinism. There ought to be a "thing" or goal the whole system is directed by, this being the
  form of direction meaning the standard of grading" (C52).
- (L) "Just presume that there is a source of determinism that sits in a superposition in and
  outside the system. In via the new LLM sessions which introduce new expressions. Out in the sense
  that the system itself evolves naturally. In via a targeted type of product or something that the
  owner of the repo wants the repo to ultimately produce. There are just different levels and forms
  of this depending on how you're observing it" (C53).
- (W) Against a per-item gate. He quoted the agent's "The canon tag can only be set by a ruling from
  you, as it is now. Everything below that, agents can move themselves." and answered: "... no. this
  must go." (turn 29).
- (W) "the dyad is human-LLM" (W2823): a human is inside every expression's agent.

### 7.2 What he does in this design, and only this [mine]

| Act | Which form of C53 | Effect | A per-item gate? |
|---|---|---|---|
| Types the opening prompt of a session | "In via the new LLM sessions" | starts an expression; adds a target | no |
| Works in the session as its human half | inside the dyad | shapes one expression | no; his only writes are into his own expression |
| Edits `system/direction.md` | "In via a targeted type of product" | changes which targets are written and `chiral`'s test; retests | no, but a lever on all |
| Writes sealed targets | the same | supplies grading targets | no |
| Edits `TAGS.md` tests and the placement table | design authority | retests everything | no, but a lever on all |
| Settles forks | design authority | changes the machine | no |
| Does nothing | "Out in the sense that the system itself evolves naturally" | rounds keep running on sealed targets | — |

**What he never does** in this design: award or remove a tag, approve a landing, choose a pair, or
grade a meeting.

**Inside and outside.** His "superposition in and outside the system" maps onto two kinds of act.
- Inside: as the human half of a dyad, writing one expression.
- Outside: as operator, writing the basis.

The two never touch the same file [mine]. Whether that is what he meant by "superposition" he has
not said.

### 7.3 What is left in tension

**Levers on everything.** The direction file and the tests are levers on everything. They are not
gates on any item, so turn 29 is not broken in its letter. But they make one person the source of
every grade. That is C52's "arbiter". This design makes each pull of a lever visible: it is a basis
commit, followed by logged retests and landings. It does not remove the tension (§10, item 6).

**One goal, or several forms.** "There ought to be a "thing" or goal the whole system is directed
by" (C52) sits beside "different levels and forms" (C53).
- Here the goal is one file: the direction.
- The forms are three streams: his prompts, his sealed targets, and the system's own rounds.
- Whether he wants one goal or a target posed at each meeting he did not choose (C53).
- This design takes one goal plus targets drawn under it.

---

## 8. Time, concurrency, and the Markov process

### 8.1 The process as stated in his words

- "importantly i want this to be treated like a markov process" (C47).
- One meeting is one step (C49, put to him; yes).
- State goes with the unit: "if the unit is expression then state is confined to literally what
  that expression expresses. if the unit is a kernel where the two expressions meet and compete,
  the state is that juxtaposition so to speak. if the unit is a work, the state is such as well."
  (C48).

### 8.2 The process as this design runs it (M)

- **State.** X_k = {(id, c_head, τ_head)} over registered expressions. Landed copies and
  constructions are functions of X and are not extra state.
- **Exogenous input.** u_k = (target x_k, new arrivals A_k, basis version).
- **One step,** the meeting of e and f in round k:
  ```
  (c'_e, c'_f) ~ R( · | c_e, c_f, x_k, basis)      two logged draws (F6)
  τ'_e = Test(c'_e),  τ'_f = Test(c'_f)            cached, fixed per content (D)
  ```
  The law of the pair's next contents depends on the pair's present contents, x_k, and the fixed
  basis. It does not depend on any history. That holds because:
  - every input to F6 and to the tests is built from those things and nothing else, with `--bare`,
    no reads of other paths, logs or commit metadata. This is a constraint on how inputs are built,
    stated in C4 F6. No source guarantees it, and the runner has to keep to it;
  - tests are pure functions of content once cached.
- **A round** is a set of steps on disjoint pairs. They commute (C4 F9: "Order can be relaxed for
  requests that commute", Schneider 1990), so their order within a round does not matter.
- **What kind of chain this is.** A time-inhomogeneous Markov chain driven by an outside input, the
  arrivals and targets, which are not modelled. That is SPEC's own statement, and it stands.

### 8.3 What holds, and on what

| Property | Holds because | Rests on |
|---|---|---|
| Stay two | a step writes two lines and creates or deletes none | (W) C46; (R) C4 F5 |
| No adjudication by an expression | each score is a function of (own content, x) only; each agent rewrites only itself | (W) T01; (R) proper scores take only the quoted distribution and the outcome (GR §2.1 via RS) |
| No explicit mark of origin | partner content is stripped; the receiver rewrites in its own terms; trees hold no author | (W) C47; (R) C4 F3. Not for style marks: Panickssery; Cilibrasi–Vitányi |
| Tags not a timely status | tags change only when content or a test definition changes | (W) T13; (R) index signals are tied to the property by cause (Penn–Számadó, Deacon, via RS step 8, "weak, by analogy") |
| Replay | refs plus stored outputs rebuild everything with no model call | (R) Fowler 2005; Schneider 1990 (C4 F7) |
| Target unknown at scoring | prompt or sealed target fixed after the contents were frozen; scored before any change | (R) prequential sources, ForecastBench, Dwork et al. (RS "target", S2). It fails to the extent his prompts are shaped by what he read (§5.7) |
| Each target used once | a target is spent by its round | (R) Blum–Hardt: error "scales with the number of submissions as √k" (RS) |
| No absorption into one type | **not established** | (R) absorption theorems assume a fixed population; "No convergence theorem covers a continual unbounded stream of arriving units" (RS "other") |
| Convergence of anything | **not established** | (R) the standard theorems need a finite, irreducible, aperiodic chain (Levin–Peres–Wilmer Thm 4.9, via RS "other") |

### 8.4 Time and pace

**What sets the pace** [mine]:
- Rounds are driven by arrivals: his prompts, about 10 a day on active days (R: `germs.md`
  R2.3).
- Sealed targets add rounds when he writes them.
- Nothing runs on a clock alone. A round without a target would grade nothing.

**How fast that is.** With m = 2 and about 10 rounds a day, there are about 40 expression-meetings
a day.
- At 30 alive expressions, each meets about once a day.
- At 1,000 alive, about once a month.
- Cost scales with m and with rounds, not with population.

**His words on time.**
- "tags are not a timely status" (T13).
- "essentially ongoing warfare" (05:28).
- "the system itself evolves naturally" (C53).
- "many things i think can get "pushed" muchhhh sooner than they have been" (turn 27). Under this
  design, landing follows the end of a session within minutes.

**What he has not said:** what one moment is, and whether meetings happen one at a time or several
at once. This design runs several at once, on disjoint pairs, which is equivalent to one at a time
by commutation.

---

## 9. Forks

Each fork gives its options, its tradeoffs and its unknowns. Then comes the branch this design
followed, marked [mine], and what would decide the fork. **He chooses. None is settled.**

**F1. What "moves" means in the one rule.** The options are R1–R4 in §6.2.
- R1 is literal to item 6, but it stalls (Soros) and contradicts C46.
- R2 is literal to turn 27, but it needs lines, and unlanded work exists off `main`.
- R3 is automatic and does no work.
- R4 throws work away.
- Unknown: how often tags flip per meeting.
- [mine] R2. Decided by his answer to C56, and by B5's flip rate.

**F1b. Which commits the rule covers.** All commits, or only those that touch expressions and works.
- "All" forbids building the machine itself unless basis items carry tags. Item 7 at turn 56
  ("Tags apply inside `system/` too") was never deliberated.
- "Expression commits" leaves basis commits unchecked.
- [mine] expression commits. Decided by him.

**F2. When an expression first appears on `main`.**
- E1: at registration. `germs/` is then truly "the pre-tag folder" (W2822), but `main` gets about
  ten mostly empty folders a day.
- E2: at its first tag change. `main` holds only handled work, and the pre-tag state lives on lines
  and in the ledger.
- [mine] E2. It conflicts with W2822 (§10, item 8). Decided by whether he wants `main` to show every
  session or only every disposition.

**F3. What starts a new expression.**
- `startup` only.
- `startup` and `clear`.
- Every session a human enters text into, including pasted agent-written boot prompts.
- Every session at all, including machine-started ones. That contradicts Fork 1.
- [mine] `startup` and `clear`, human-entered including pastes. `fork`, `resume` and `compact`
  continue. Decided by his reading of W2823 against the report's Fork 1 wording. Handoff sessions
  are the hard case (agents-part4, Open 9).

**F4. Where an expression's tag configuration is written.**
- A file inside its folder. This is simplest and is C4's F1, but it breaks a strict reading of C04
  ("nothing in the folders should say anything about the tags").
- Commit messages and landing events, with a generated ledger. This needs tooling to read, and it
  keeps C04.
- A gitignored ledger only. This is turn 29's "git ignored", but then no commit can show a tag
  change, so no check of the one rule is possible (provenance-part2, Tension 6; tooling, Tension 5).
- [mine] commit messages and landing events, tracked; the table is generated and gitignored. That
  meets both turn 29 and the one rule.

**F5. Which tag sets permit which folder** (README Open).
- A1: the last complete set in the fixed order (§2.3).
- A2: a ladder that requires the earlier sets. This goes against C28's "if not overtly designed to
  be a "one is a prerequisite for the next"" (asked as a question).
- A3: two of three. It is ambiguous on ties.
- A4: hysteresis. Stay until the current set is lost.
- Also: whether `germs/`'s own three must be complete to leave `germs/`. That makes them
  prerequisites.
- [mine] A1 without the `germs/` requirement. Decided by him. The agent's probe of this at C29 was
  refused as "system design probes" while he was on the tags. This design reopens it only because an
  end-to-end walk cannot run without some placement function.

**F6. Whether tests are independent.**
- Independent: cost about 11 extra cheap calls on unloadable content.
- `heritable` first, then the rest: cheaper, but it makes `heritable` a prerequisite.
- [mine] independent. Decided by C28, which was asked, not stated.

**F7. Where the thing both predict comes from.** Each option with its strength and its weakness:

| Option | For | Against |
|---|---|---|
| his next opening prompt | unknown to both; he wrote it; the "in via new sessions" of C53 | shaped by what he read, so performative (Perdomo) |
| his sealed targets | least shaped; under the direction | needs his time; may be few |
| the next arrival's whole content (SPEC) | automatic | its LLM half read the expressions, so it is partly made by the ones it grades (C57 agent text) |
| future outside data (e.g. new public papers or feeds, filtered by the direction) | unshaped by anything here; a "bridge back to "reality"" (T42) | relevance; it is not his direction |
| held-out prior art ("a test/comparison/benchmark", turn 40) | ready now | it leaks after use (Dwork et al.) |

[mine] prompts plus sealed targets; outside data later. Decided by him, after the agent's last
question (C57). B4 measures relevance and gaps per stream.

**F8. Who carries out a meeting** (C50: "i really am not sure").
- Each expression's own agent.
- Something neutral holding both.
- One side taking in the other.
- A split: the basis draws and scores, and each own agent changes only itself.
- [mine] the split. It matches the sources' finding that the carrier must be out of the units'
  reach (RS "carrier"). It also matches the shape in the agent's report that his C51 answered: two
  units, and a boundary that is neither's. That shape is the agent's reading of the sources, not his
  words. Decided by him.

**F9. The grade.**
- Raw conditional code length on the same target: proper. It tracks style.
- Normalised gain: comparable across targets, but improper (GR §2.3).
- An LLM judge of explicit predictions: semantic, but it over-awards and prefers its own style
  (RS; `conceptual.md`).
- Explicit forecasts of owner-posed questions, scored when they resolve: closest to forecasting
  practice, but it needs resolvable questions and a delay.
- [mine] raw code length now; forecasts once he writes resolvable targets. Decided by B4 (does the
  grade track style or substance?).

**F10. What crosses, and in which direction.**
- Nothing: each only revises itself after seeing x. This fits C51's "on their own terms", but goes
  against "this is crucial. yes." to what crosses (C47).
- The worse takes from the better (the sources).
- The better takes from the worse (C36: "the winner should maybe get a tag, or maybe be able to
  acquire certain constituent parts of the loser"; no source).
- Both, with budgets set by the grade.
- [mine] both with budgets, the worse taking more. Decided by him (C36 is "Maybe both/neither. Idk")
  and by B5.

**F11. Does a grade ever touch a tag directly?**
- G1: never. Tags follow content, which keeps T13 ("not a timely status") and C43 ("not what is
  fought over").
- G2: a meeting can award a tag to the winner. This is C36's "maybe get a tag", and it makes tags
  track wins, a timely status.
- [mine] G1. Decided by him.

**F12. How pairs are drawn, and how many per round.**
- Uniform over edges.
- A random vertex, then a neighbour.
- A tag first, then a pair of its holders.
- Weighted by overlap.
- Weighted by relevance to the target.
- m from 1 up to a maximal matching.
- (R) each gives a different kernel (C3 D4). "no source says which rule is best".
- [mine] relevance-weighted with m = 2. Decided by B4's measurements and the budget.

**F13. Whether sharing more tags matters** (TAGS.md, "Not settled").
- No: the gate only.
- Yes: weight the draw by overlap, or require overlap ≥ 2 once tag sets grow. The gate stops
  separating at seven or more tags (C3).
- [mine] gate only, until average tag sets pass about four.

**F14. How a construction forms.**
- A configuring expression (stage H).
- The basis builds constructions itself from a request in the direction file.
- A session writes into `works/` directly.
- [mine] the configuring expression. It keeps "only one type of expression" (T01) and "singular
  units never live anywhere besides the folders from germs to foundational" (C12). Whether a work is
  itself an expression with its own tags (C10) is unanswered. Here the work's configuration is an
  expression, and the construction is not.

**F15. Who must be foundational for the bridge.**
- The members only.
- The members and E_w.
- [mine] the members only. C12's bridge is from `foundational/`, and E_w is a plan, not a member.

**F16. Colour before or after configuration** (T49).
- Before: members are fitted to the use.
- After: members are general, and colour comes with the configuration.
- (R) system-works-fork Forks 6–7. Fitted units fail on reuse (Ariane 5). Units kept ignorant of
  their use may fail where they are used.
- [mine] the hand before (`chiral`), the colour at configuration.

**F17. Where the machinery and records live.**
- `system/` (turn 32: "tools", "the ledger"; C12: "the basis").
- `works/` (turns 46–48: shared code and runtimes, "works").
- A root tooling folder (the agent's research, turn 44).
- Outside the repository.
- [mine] `system/`. Since C12, `works/` is "where the constructions live". Decided by him. W2900
  says no folders inside `system/` are settled.

**F18. How much origin the records keep.**
- O1: rounds record the pairs, and the lines record nothing about partners.
- O2: no record of who met whom, only that contents changed.
- O3: full provenance per part. This goes against C47.
- Replay needs only outputs, so O2 is enough for replay. O1 adds the ability to audit meetings.
- [mine] O1. Decided by how far C47's no mark of origin reaches (provenance-part2, Open 6).

**F19. Where a dead expression sits.**
- A1 sends it to `germs/`, mixing the not-yet-tagged with the no-longer-tagged.
- A4 leaves it where it was.
- [mine] A1, for one deterministic function. Decided by whether `germs/` should mean "untagged" or
  "new".

**F20. Where his prompts are stored.**
- In the expression's content: they are the human half's first act.
- A local archive with hashes in git: this respects "zero quotes anywhere" (C05) and "git ignored
  or whatever" (turn 29).
- [mine] the local archive. The risk: transcripts were wiped once, so the archive needs a copy off
  the machine. He said yes to that for another gitignored record of his words, when the agent
  proposed a copy off the machine with the place left to it: "do it. use your judgement on where"
  (W2886). Applying it to this archive is my analogy, not his word.

**F21. `milieu/`** (C41: "what if we had a new folder called milieu/ ?").
- A folder of round records.
- No folder: the milieu is the round, meaning which expressions the tags and the target bring
  together. That was the agent's C45 reading, which he did not answer.
- [mine] no folder; the `rounds` ref. Decided by him.

**F22. A remote, and checks that cannot be skipped.**
- Local hooks plus an audit.
- A mirror with `pre-receive`.
- [mine] local now. Decided by him (tooling ledger, Open 1).

---

## 10. Conflicts

Each of these is a place where his words pull against each other, or where a requirement cannot be
met as stated. None is resolved here. Where this design takes a side, it says so.

1. **"rules do not exist" (C09) against the one rule** (turn 27; turn 56; W2902). This design keeps
   the rule as a landing check (§6.4).
2. **Item 6's "commit" against "mutate and evolve" (C46) and one step per meeting (C49).** Under
   R1, content changes that flip no tag cannot be recorded. R2 keeps C46 at the cost of item 6's
   literal word (§6.2).
3. **"what each expresses afterward depends only on that juxtaposition"** (put to him, C49; yes)
   against a third thing both predict, from outside the pair (C51), a standard of grading set by
   the operator (C52), and a source of determinism "in and outside" (C53). The step depends on the
   pair plus an outside input. It is Markov in content given that input, which is weaker than "only"
   (§8.2).
4. **No mark of origin on what crosses** (put to him, C47; Will: "this is crucial. yes.") against:
   - permanent IDs (turn 55);
   - `heritable`'s "with an identity it can point at" (TAGS.md, the agent's wording he accepted);
   - records that can be replayed;
   - research: style marks survive stripping (Panickssery; Cilibrasi–Vitányi), and Levin, the
     source of the line, says unmarked flow "partially erases the informational identity" of the
     parts (M2, via provenance-part2, Tension 8).

   This design removes explicit marks only.
5. **"expressions don't impose their adjudication on other expressions" (T01) and "not what is
   fought over" (put to him, C43) against "earned, kept, adjudicated" (05:28) and "the winner should maybe get
   a tag" (C36).** This design moves all judging into fixed tests run by the basis, so that no
   expression adjudicates another. C36's winner tag is not built (F11).
6. **The operator as "the arbiter of determinism" (C52) against "no. this must go." (turn 29).**
   No per-item gate exists here. But the direction file and the tests make one person the source of
   every grade (§7.3).
7. **"every session started gets this treatment" (W2823) against the subagent line of Fork 1** and
   the report's record that a session the LLM half opens is never an expression. And "it will always
   start with a human writing a prompt" against prompts written by agents and pasted by him. F3
   takes a mechanical line through this. He has not drawn it.
8. **"this folder is the pre-tag folder" (W2822) against `germs/` having three tags of its own**
   (TAGS.md; T04, T11). Under F2 = E2, `main`'s `germs/` holds only tagged expressions.
9. **"the expressions as singular units never live anywhere besides the folders from germs to
   foundational" (C12) against works as "expressions of expressions" (C09) and the agent's "one
   expression at a larger scale", which he called "good conceptualization" (C11).** This design
   reads a work as the construction of one configuring expression that stays in `germs/` to
   `foundational/`. He did not answer C10.
10. **"zero quotes anywhere" (C05) against keeping his prompts as targets, and against "wills words
    the words themselves should never ever be edited" (turn 40, an idea).** This design keeps
    prompts outside git, with hashes inside. His words were about "the eventual state of the repo",
    with "it's fine for now while we're building" (C05). Whether a gitignored folder inside the
    checkout is part of that eventual state he has not said.
11. **Tag 12 as "THIS system" (T38, T45, C22, C26) against TAGS.md: "In the bottom row "a system"
    means any system, not this one."**, with `chiral` in that row. This design follows his words:
    `chiral`'s test names the direction file.
12. **`coaxial` against the Markov step.** "its corrections and generations should have a sort of
    center of gravity about them" (C16) is a property of a run, not of one moment ("a property of a
    whole run", F R9 in the tags-cross-relation synthesis). A test that reads history breaks C49.
    This design asks the expression to carry its own account of its corrections inside its content,
    so the test reads only content. That is allowed: "contents can carry their own history" (RS
    "other").
13. **"ultimately the game is to collect all of the tags. in whatever order." (turn 39) against
    "share at least one" (C45).** At seven tags or more everyone meets everyone (C3). So the gate
    stops separating mature expressions (F13).
14. **The founding purpose against an unshaped target.** "the next agent i talk to doesn't even
    know it exists" (turn 27) asks sessions to read expressions. The more they read, the more
    arrivals are shaped by what they read (Perdomo). Prompts are the least-shaped input, and they are
    still shaped (§5.7).
15. **"NO MORE NO LESS" (W2899) and "WE HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION." (W2900)
    against building anything here inside obelisk-v4.** None of it is settled, so it must be built
    elsewhere first (§12).
16. **Tests "within" the unit against checks out of the unit's reach.** T13 and Fork 1 put tag
    change in within-unit simulation. The sources say the checker must be out of the units' reach
    (DGM). This design makes tests within-unit in what they read, and basis-run in how they run.
17. **"die out or evolve" (report) against a design in which nothing is deleted or superseded.**
    Death here is only the loss of every tag. It is near-permanent, and it is rare unless tests
    really fail (stage I).
18. **Item 6's "commit" against v4's own history.** Ten commits, none of which changed a tag, since
    no expression exists yet. Under F1b, basis commits sit outside the rule. Under item 6 read
    literally, they break it.

---

## 11. What the whole is for

- **Open in his words.** "what purpose does this whole system even have, or at least intend to
  have?" (T49). On whether he meant the architecture or the model: "idk" (C07). Fork 12 ("What it is
  for") is unchosen (T50). This design does not choose it.
- **What it does serve is the reason he accepted for the redesign.** Put to him: "11. The reason
  for all of it. Good work should get dispositioned much sooner, and the next agent should know it
  exists."; Will: "unequivocally true" (turn 56). In operations that becomes three measurable things:
  - **the next agent knows it exists:** registration at session start, the ledger, and the injected
    pointer;
  - **sorted and dispositioned:** tests at session end, and a tag configuration for everything;
  - **pushed sooner:** landing within minutes of the session's end, recorded on `main`.
- **What the product is** stays an input, not a constant. It lives in one file of his, the
  direction, as "a targeted type of product or something that the owner of the repo wants the repo
  to ultimately produce" (C53). Its constructions live in `works/`.
- **The Big Question stays parked**: "in the toy world we build, what is evolutionarily adaptive? i
  am not prepared to answer this just yet" (T01). In this design it sits in two replaceable parts,
  the target streams and the scorer. The machine can run on a provisional standard while the
  question stays open: "worry about the mechanics of the system for now, and the architecture" (T01).
- **"both deterministic and thermodynamic. it is information-theoretical" (T01).** The grade here
  is measured in bits, and every step is deterministic given its stored draws. That matches "information-theoretical" in form only. Nothing here touches thermodynamics. The research found
  bits-to-heat and bits-to-growth to be theorems only under their own conditions (X2-7, X2-10 via
  the game-simulations SYNTHESIS).

---

## 12. What to build first

**Where.** In a prototype repository, not in obelisk-v4. Every step below adds machinery he has not
settled, and v4 holds "WHAT WE SETTLED. NO MORE NO LESS." (W2899). Each step is shown to him one
thing at a time, after it runs: "so one thing at a time." (C56). Each step measures something that
settles a fork.

| Step | What is built | What it measures | Forks it informs |
|---|---|---|---|
| B0 | Folder format (`expression.md` with label line; size cap) and the id scheme | — | README Open: the ID scheme |
| B1 | Capture: `SessionStart`/`UserPromptSubmit`/`SessionEnd` hooks, the write block, session table, prompt archive with its copy off the machine, harvester for the other tools | sessions per day per tool; share of sessions with no written content; harvester misses against hooks; registration latency | F3; scale of F2 |
| B2 | Lines, landing, the generated ledger, check A (`reference-transaction`), audit B | time from session end to landing; unlanded steps per expression; any false check failures | F1, F1b, F4 |
| B3 | One test, `heritable` (the cold reader with pointers), cached; then `coherent`, `falsifiable`, `indexable` | **flip rate**: the same content tested twice with fresh draws before caching; his own spot-check of twenty verdicts (a measurement, not a gate) | F6; the tag criteria (README Open) |
| B4 | Meeting graph and rounds in **dry run**: draw, score, record; no change, no tags | grade gaps; tie rate; correlation of grade with length and shared vocabulary; relevance per target stream; how often his prompts favour expressions he read in the previous day | F7, F9, F12, §5.7 |
| B5 | The change step live on 20–50 expressions; replay from refs | tag flips per meeting; similarity between expressions over rounds (sameness); cycling; cost per meeting against the estimate of about $1.20 | F1 (R1 against R2), F10, F11, §5.6 |
| B6 | The remaining tests; placement live; movement | moves per day; backward moves; isolation | F5, F13, F19 |
| B7 | One configuring expression and one construction | build success; incomplete status after a member moves | F14, F15, F16 |

---

## 13. Sources

**His words.** All quotes were checked against the ledgers in `end-to-end/ledger/`: unit,
one-rule, meetings, process parts 2–3, tags-logic, tags-names parts 1–2, system-works, folders
parts 1–2, judging parts 1–2, provenance parts 1–2, purpose, tooling, grounding, other, v3-relation,
and agents parts 3–4. The ledgers checked them against `inbox/v4-vision-corpus/`.

**v4 on disk** (read 2026-12-01): `README.md`, `TAGS.md` (both with uncommitted edits), and the
folder READMEs.

**Research notes.** RS (what the research suggests, by strength); SPEC (read through its banner);
the game-simulations SYNTHESIS; C3 and C4 in full; the system-works-fork SYNTHESIS; the
tags-cross-relation SYNTHESIS; the 2026-11-25 notes `germs.md`, `conceptual.md`, `formal.md`,
`foundational.md`, `system.md`, `works.md`; v3 `tools/will_said.py` (header only).

**Primary documents fetched for this pass** (2026-12-01; no private terms sent):
- Claude Code hooks reference, https://code.claude.com/docs/en/hooks:
  - `SessionStart` `source` values and `additionalContext`;
  - `UserPromptSubmit`'s `prompt` field;
  - `SessionEnd`'s 1.5-second budget and reasons;
  - `SubagentStop`'s `agent_transcript_path`;
  - exit code 2 to block;
  - project `.claude/settings.json`.
- githooks, https://git-scm.com/docs/githooks:
  - `pre-commit` can be bypassed with `--no-verify`;
  - `reference-transaction`, where a non-zero exit in `prepared` aborts;
  - `pre-receive`, where a non-zero exit updates no refs;
  - `post-commit` "cannot affect the outcome".

**Not done in this pass.** No new paper reading. Every research claim above comes from the lane
notes as RS and C3/C4 report them, with their strength marks. Every cost and timing figure is my
estimate from published prices and is unmeasured.
