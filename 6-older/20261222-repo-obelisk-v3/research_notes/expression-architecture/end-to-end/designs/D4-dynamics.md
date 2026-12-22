# D4. Dynamics and selection: the whole v4 system, end to end, from the meeting outward

Design agent D4, 2026-12-01 UTC, one of the designs asked for at C57: "take it end to end … and
figure out how it will all work together".

**Status.** A proposal. Nothing in it is settled and nothing in it is in obelisk-v4. Where his
words decide a point they are quoted; where they leave a fork the fork is laid out with its
tradeoffs, and my pick, if I give one, is marked [mine]. His quotes are scaffolding: "like zero
quotes anywhere. it's fine for now while we're building" (C05).

**Marks.** (W) his settled words, with ref. (L) his lean, hedges kept. (R) research: the source,
and whether its hypotheses hold here. (M) mine. "Put to him: …; Will: …" means the wording is an
agent's and he answered as shown. Refs W####, turn N, T##, C## are those of the ledgers in
`end-to-end/ledger/`. "Report" is obelisk-v3 `reports/expression-architecture.md`, whose quotes of
the lost 2026-11-25 evening are secondhand. "Toy Qn" is a run of the simulation in §9, made in this
pass. Lane notes (`RS`, `C1`–`C5`, `P1`–`P4`, `G1`–`G5`, `M2`, `S2`, `X2`) are in
`research_notes/expression-architecture/game-simulations/`.

**Words.** "expression", "tag", "kernel", "state", "system", "works" mean only what he has said of
them for v4. Nothing from the v3 model is carried in. The only rule named anywhere below is his one
rule; nothing else here is called a rule.

---

## 0. The design on one page

v4 runs as one Markov process driven from outside (M; his "importantly i want this to be treated
like a markov process", C47, W). Its state is the content of every expression. An expression's
content is its body (what it expresses) and its record (each thing it has predicted and what
happened), kept in its own folder (M). Tags are not awarded by anyone. Fixed tests, the same for
every expression, compute them from content (M, from his "tags are not a timely status. they are
fundamental", T13, W). Placement is computed from tags (W, turns 54–56). Two expressions meet only
if they share a tag (W, C45). One meeting is one step (W, C49).

In a meeting the two face the same third thing, a probe from the owner's product stream whose
answer neither of them holds (L, C51–C53; M for the stream). Each predicts it from its own body
alone. Each is graded against the outcome alone, in bits (R: proper scores). Each offers the other
one passage of itself, stripped of any identifying mark. Each receiver rewrites itself to hold that
passage in its own terms, then keeps the rewrite only if its own record of resolved predictions
does not get worse. That last test is a counterfactual run by the receiver's own confined
sub-session (M; his within-unit simulation, report Fork 1, W).

The giver keeps its copy. Nothing inside the receiver says where the passage came from. No result
between the two is compared for any purpose, so the meeting has no winner, no loser and no
verdict. After the step the tags are tested again. A step that changed some expression's tags is
registered on the shared line (`main`); every other step stays in the step log and the working
state. This is my interpretation of his one rule (§6).

New variation enters through new sessions, each a new expression, and through rewriting. The toy
simulation (§9) shows six things:

- With no inflow the population converges to one content and cannot follow a goal that moves.
- His "the winner should maybe … acquire certain constituent parts of the loser" (C36, L), run with
  no filter, makes selection run backwards.
- The receiver's own check makes every direction of transfer improve the population.
- Grading against what new sessions bring selects for the rewriting model's own pull, not for the
  owner's goal.
- A proxy target locks the population onto the proxy.
- Strict entry tags leave most newcomers unable ever to meet.

The human enters twice: inside every expression, as the human half of the dyad that starts it, and
outside it, as the owner who names the product, supplies the probes and keeps the tests. That is my
interpretation of "a source of determinism that sits in a superposition in and outside the system"
(C53, L).

---

## 1. What the dynamics must satisfy

| # | What | His words (ref) | Mark |
|---|---|---|---|
| 1 | One type of unit; no unit judges another | "there is only one type of expression. expressions don't impose their adjudication on other expressions." (T01) | W |
| 2 | One agent per expression, a human–LLM dyad; every session starts one | "then consider that there is one agent per expression. and that that agent can have self-duality. … the dyad is human-LLM. so effectively each expression starts out with a new session. every session started gets this treatment. the presupposition is that fundamentally it will always start with a human writing a prompt for an LLM call and then everything snowballs from there" (W2823) | W |
| 3 | Two levels of simulation | "the simulation happens between expressions. as far as the system is concerned, this is the evolutionary mechanism.. within units there is also simulation but that stays confined to to boundaries of that unit's competencies. subagent would be this, the latter, the within unit simulation. think of it as derivative logic in the formal sense. traversing counterfactuals with the internal goal of fleshing out where an internal truth may/may not be preserved" (report, Fork 1); "fork 1 is right." (T02) | W, secondhand |
| 4 | Tags change only by simulation | "tags are not a timely status. they are fundamental. the changing nature of them within a system only has to do with simulating them against the system itself, that is simulation on both levels." (T13) | W |
| 5 | What the simulations are for | "this is how tags will be earned, kept, adjudicated, etc." … "we are trying to have expressions naturally evolve in the system's environment, subjected to many natural probes and tests through essentially ongoing warfare." (queued message, 2026-11-27 05:28:29, the premise of a research pass) | W |
| 6 | Tags decide who meets: share at least one | Put to him: "a tag decides who interacts with whom; it is not what is fought over."; Will: "ok yeah i can get behind this. tell me more" (C43). Then "yes, share at least one" (C45) | W |
| 7 | They stay two; each may change | "Yes I would say that they always stay two. Which is not to say that each individual expression doesn't mutate and evolve" (C46) | W |
| 8 | No mark of origin on what crosses | Put to him: "One's signal becomes the other's memory. Levin: what crosses carries "no metadata ... marking its origin", so the receiver holds it as its own."; Will: "this is crucial. yes." (C47). Whether something can pass was asked in the same text and not answered | W (to the bullet) |
| 9 | Markov; one meeting is one step | "importantly i want this to be treated like a markov process" (C47). Put to him: "one meeting of two expressions is one step, and what each expresses afterward depends only on that juxtaposition"; Will: "yes" (C49) | W |
| 10 | State goes with the unit | ""state" to my mind only applies when there is a substrate and activation. if the unit is expression then state is confined to literally what that expression expresses. if the unit is a kernel where the two expressions meet and compete, the state is that juxtaposition so to speak. if the unit is a work, the state is such as well." (C48) | W |
| 11 | No superseding, no ruling; no conflict, no resolution | "there is no superseding there is no ruling. there are only expressions and attributive tags. rules do not exist." (C09). "as i think about it these are just instances of [expression] v [expression] simulations. there is no conflict. there is no "resolution". there is only evolutionary game theoretical simulations." (C08) | W; C08 hedged |
| 12 | The one rule | "the rule is that nothing moves without at least one change in tag configuration so to speak." and "no issue happens or PR event without a tag changing. that's the only rule." (turn 27). Put to him (item 6): "No PR, issue or commit happens without a tag configuration changing."; Will: "from your 11: 6 8 9 10 11 4 5 are unequivocally true" (turn 56). "i only remember ever saying there is one rule." (W2902) | W |
| 13 | Tags decide placement; expressions move | "the idea itself can move between conceptual formal and foundational. an idea that is merely a concept need not remain a concept forever" (turn 54); "THE TAGS" (turn 55); "2-3 for each folder" (T04); "why would you then say that one tag alone moves an expression into a folder?" (T11) | W |
| 14 | Where things live | "system/ the folder is the basis. works/ the folder is where the constructions live. the expressions as singular units never live anywhere besides the folders from germs to foundational." (C12) | W |
| 15 | No single gate | "no. this must go." to the agent's limit that only he could set the canon tag (turn 29) | W |
| 16 | Permanent ID; no shared code inside an expression | Put to him: "An idea needs a permanent ID that isn't its path" and "Shared code must not live inside ideas"; Will: "agree with 1 and 2" (turn 55) | W |
| 17 | A ledger of each thing's tags | Put to him: "One ledger file in the repo, with one line per thing: its tags and where it lives"; Will: "glossed over this but absolutely yes 100%. i want this to also be git ignored or whatever and be treated the same as wills words." (turn 29). Its place is not settled (W2900) | W |
| 18 | Status from tags | "do away with live and archive. the status can be deduced from the tagging schema" (turn 45) | W |
| 19 | A third thing, own terms, gradable | "I really love the idea being prediction of something else, something that is unbeknownst to either expression, and both expressions must predict the thing on their own terms. This makes each simulation gradable so to speak" (C51) | L |
| 20 | The operator and the goal | "Well this is where the human operator comes in I believe. That is the arbiter of determinism. There ought to be a "thing" or goal the whole system is directed by, this being the form of direction meaning the standard of grading" (C52) | L |
| 21 | Where determinism comes from | "Just presume that there is a source of determinism that sits in a superposition in and outside the system. In via the new LLM sessions which introduce new expressions. Out in the sense that the system itself evolves naturally. In via a targeted type of product or something that the owner of the repo wants the repo to ultimately produce. There are just different levels and forms of this depending on how you're observing it" (C53) | L, "Just presume" |
| 22 | What he knows of the Big Question | "i do know that it is both deterministic and thermodynamic. it is information-theoretical, the way a bit is causally related to thermodynamics." The question itself is parked: "in the toy world we build, what is evolutionarily adaptive? i am not prepared to answer this just yet" (T01) | W; parked |
| 23 | Merging | "Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain constituent parts of the loser, idk. Maybe both/neither. Idk" (C36) | L |
| 24 | His questions | "i think we need a milieu or environment for this warfare to take place in no? what if we had a new folder called milieu/ ?" / "what is the unit of war?" (C41); "i really am not sure. how is this treated in computational biology and bioelectricity and quantum theory?" (C50, on who carries out a meeting) | questions |
| 25 | Battlefronts | "i think each simulation should just (in the counterfactual sense) hold up the set of tags between the two and make them each be a battlefront in a sense.." (C42). He backed the gate ten minutes later (C43, C44) and did not withdraw this | L |
| 26 | Why it exists | turn 27: "you just have to cross tag change worthy threshold of "thing" before it can be said to have been "handled"." Put to him (item 11): "Good work should get dispositioned much sooner, and the next agent should know it exists."; Will: "unequivocally true" (turn 56) | W |
| 27 | How it is to be done | "THIS IS FUCKING COMPUTERSCIENCE" (C55); "take it end to end" (C57) | W |
| 28 | Expressions end | "die out or evolve" (report §2 G5) | W, secondhand fragment |
| 29 | Collecting tags | "ultimately the game is to collect all of the tags. in whatever order." (turn 39), said before the twelve existed and not taken up again | earlier word |

---

## 2. Where his words pull apart, and what this design does with each

These are stated plainly, as asked. None is his to be held to; each is where a requirement cannot
be met exactly as stated, or where two of his statements cannot both be read literally.

- **K1. The one rule against "mutate and evolve".** If every commit needs a tag change (item 6,
  turn 56), a meeting that changes what an expression expresses (C46, C48, C49) and leaves its tags
  as they were cannot be committed. Both cannot hold if every step is a commit. He did not answer
  the question at C56. *This design:* two lines. The step log and the working state take every
  step; the shared line (`main`) takes only steps that changed a tag configuration (Option B, §6)
  (M). The choice is his.
- **K2. Gate against stake.** Tags decide who meets and are "not what is fought over" (C43, C45).
  Yet tags "will be earned, kept, adjudicated" through the simulations (05:28) and change only by
  simulation (T13). *This design:* a meeting never awards or removes a tag. It changes content.
  Tags are then computed from content by the basis's tests, so a tag is earned when a content
  change makes its test pass, kept when the test still passes after a change, and adjudicated by
  the test itself, never by the other expression (§4.2) (M). Grounding: index signals are reliable
  "not because of their cost" but through a causal tie between mark and property (R: Penn–Számadó
  via G4), and RS adds that "a tag computed from content can change only when content changes" (R:
  RS "rule"; weak, by analogy).
- **K3. "depends only on that juxtaposition" against a third thing from outside.** C49, as put to
  him, makes what each expresses afterward depend only on the two. C51–C53 add a thing neither
  knows and a standard from the operator. If either decides anything, the step depends on more than
  the two. *This design:* the step's input is stated as the two contents plus the probe and its
  outcome, and nothing else: no history beyond what each folder holds, no other expressions, no
  identities. This widens C49 as it was put to him. I say so rather than hide it (M).
- **K4. No adjudication and no resolution, against winners, grades and warfare.** T01 and C08
  against "the winner"/"the loser" (C36), "gradable" (C51) and "ongoing warfare" (05:28).
  *This design:* each expression is graded against the outcome only, and the two grades are never
  compared for any purpose. No step names a winner. The C36 lean is carried out in its "both"
  branch: each may take parts of the other, decided by the receiver alone (§5.6) (M).
- **K5. The operator as arbiter against no single gate.** C52 against turn 29. *This design:* the
  operator sets the standard for everyone (the probe stream, the score, the tests) and never decides
  an item, so no tag is set by a person (M). The agent offered this split at C53 ("direction, not a
  gate on each item"); his answer, "Just presume …", took neither of the options put with it. If he
  counts setting the standard as a gate, the standard must come from
  somewhere else, and nothing read supplies one without someone choosing it. "Human sets the
  objective" held in every system lane C1 read (R: C1 §11.4), and the observer's loss "must be fixed
  in advance" (R: Hughes et al., C5 I.1).
- **K6. "unbeknownst to either expression" against new sessions as a source.** If the thing
  predicted is what a new session brings (C53), and that session's human or LLM read the
  expressions, the expressions partly made it (R: Perdomo et al., performative prediction). The toy
  shows the cost: grading against the next arrival pulled the population toward the rewriting
  model's own prior and not toward the goal (Q5, Q12; §9). *This design:* new sessions enter as new
  expressions, the inflow. Probes come only from sources no expression can shape (M).
- **K7. "collect all of the tags" against "share at least one".** As tags accumulate, nearly every
  pair shares one. Two random 5-tag sets of the 12 share one 97% of the time (R: C3 I.5,
  arithmetic). In the toy the share of pairs that may meet went from 0.87 to 0.98 as mean tags rose
  from 4.8 to 6–7 (Q1). A meaningful gate and tag collection cannot both hold. *This design:* keeps
  his gate and reports its density. The fork is §10 F8.
- **K8. Fundamental tags against tags that change in meetings.** T13 grants change ("the changing
  nature of them") and says how ("simulating them against the system itself"). *This design:* tags
  are functions of content, so they change only when content does. Whether tests that read an
  expression's record count as "a timely status" is his to say (§4.2) (M).
- **K9. The pre-tag folder.** "this folder is the pre-tag folder. call it on-ramp/" (W2822) against
  `germs/` having three tags (T09–T40), against "every session started gets this treatment" (W2823),
  against "there are sessions that don't reach an idea ever" (T06). *This design:* every session is
  an expression. One that holds no tag sits in `germs/`, cannot meet anyone, and so never changes:
  dormant, kept, readable. That is "pre-tag" in the plain sense (§4.4) (M).
- **K10. "rules do not exist" against the one rule.** C09 against turn 27, W2902. The agent's
  interpretation (C10), that C09 concerns things that rule, is unconfirmed. *This design:* keeps the
  one rule.
- **K11. No mark of origin against replay and audit.** Rebuilding the state, and DGM's "auditable
  lineage (archive) of code changes and evaluations, enabling rollback and post-hoc analysis",
  need to know who met whom (R: C4 §7, F12). *This design:* origin appears only in the step log,
  which no expression's agent ever reads, and never inside any content (M). The fork is F10.
- **K12. "on their own terms" against "gradable".** If "own terms" means each in its own outcome
  vocabulary, the two predictions cannot be graded on one footing (R: GR 2007 §2.3, comparability
  needs the same forecast situations; §4.1, the form must match the outcome). *This design:* reads
  "own terms" as "from its own body alone", over one outcome space fixed by the probe (M). If he
  meant the other, this part changes.
- **K13. A memoryless step against selection that needs evidence.** One outcome cannot tell luck
  from merit (R: Schlag 1996 §6; PBT §4.1.2). *This design:* evidence accumulates in each
  expression's record, which is part of its content, so the Markov property on content still holds
  (R: RS "other": "contents can carry their own history"). Whether a record is "literally what that
  expression expresses" (C48) is his to say (M).
- **K14. "conviction on purpose" against purpose still open.** The dynamics need a direction, and
  here the only direction is the probe stream. Until the owner names a "targeted type of product",
  the only targets left are what sessions bring, which the toy shows rewards the rewriting model's
  pull (§9), and the system's own future, which the predictors shape (K6). The system cannot be
  pointed at anything until he names it. That is a requirement on him, not on the design (M).

---

## 3. The objects

All definitions (M) unless marked.

- **Tag alphabet.** The twelve tags of `TAGS.md`. A tag set is a subset, stored as a 12-bit mask
  (R: C3 I.7).
- **Expression** `e = (id_e, body_e, record_e)`.
  - `id_e`: permanent, not the path (W, turn 55). The scheme is open.
  - `body_e`: the files of its folder except the record, divided into sections. A section is the
    unit that can cross.
  - `record_e`: a window of its last `K_rec` resolved probe items, each
    `(probe item id, question, outcome labels, its own sealed forecast, outcome, score in bits)`.
  - The body is what its agent reads when it forecasts. The record is read only by the carrier and
    by the tag tests. No outcome is ever shown to a forecasting sub-session (§5.3).
  - Content: `c_e = (body_e, record_e)`. This is the state of the unit "expression" (W, C48), on the
    interpretation that the record is the expression's own memory of what it predicted and what
    happened (M).
- **Tag tests** `τ_t(c)`, one per tag: fixed functions of one expression's content, run by the
  carrier, the same for every expression. `τ(c) = {t : τ_t(c)}`. See §4.2 for the requirements.
- **Ledger.** One line per expression: `id`, current tag set, folder (W, turn 29, the idea; its
  place is open, W2900). It is generated from the working state, never hand-edited.
- **Placement** `π(τ) ∈ {germs, conceptual, formal, foundational}`, from the placement map in the
  tag directory (W: C04 assigns "what certain assortments of tags permit for an expression folder's
  placement" to that directory). My map is in §4.3.
- **Meeting graph** `G_k`: `e ~ f` iff `e ≠ f` and `τ(c_e) ∩ τ(c_f) ≠ ∅` (W, C45). It is the union
  of at most 12 cliques, one per tag (R: C3 I.5).
- **Probe item** `q = (id, question, Ω_q, key, resolution procedure, channel, opened, due)`.
  - `Ω_q` is a finite set of 2–5 outcome labels.
  - The key is the outcome, held by the carrier outside the tree until resolution.
  - Each item is graded once.
- **Score** `S(P, ω) = log2 max(P(ω), 2^-7)` bits. Before the floor this is the log score, strictly
  proper and the only local proper score up to `c·S + h(ω)` (R: Gneiting–Raftery 2007 §3, §4.1, and
  Bernardo 1979 via GR; checked in RS V2). The floor caps the loss at 7 bits per item and is a small
  departure from propriety near zero (M).
- **Carrier.** A deterministic program in `system/` that runs steps. It draws, seals, resolves,
  scores, strips, compares, retags, commits and logs. It never asks a language model which of two
  contents is better (R: DGM objective hacking, X2-16; OMNI-EPIC's separate success check, C5 I.3).
- **Confined sub-session.** A language-model session started by the carrier on behalf of one
  expression. It can read that expression's body and the inputs the carrier hands it, and write only
  a candidate body. It cannot read any other path, the record, the keys, the log or the tag tests.
  It is that expression's within-unit simulation (W, Fork 1, "subagent would be this").
- **Working state** `X_k`: all contents at step `k`, kept as git trees on a ref that is not `main`
  (R: C4 F1, F5; content-addressed trees carry no author, time or parent, C4 §1.6).
- **Step log** `L`. Append-only, one entry per step. It holds the inputs' hashes, the pair, the probe
  item, the sealed forecast hashes, the outcome, every language-model output (stored by hash), the
  candidates, the check results, the new tags and the model IDs. It is the only place origin
  exists (R: Fowler, "the response to every external query needs to be remembered", C4 §2;
  Schneider's deterministic replay, C4 §3).
- **Registered line**: `main`, advanced only by commits that change at least one tag assignment in
  the ledger (§6).
- **Basis** (`system/`): the carrier, the probe protocol, the score, the stripping procedure, the
  pinned model IDs, the parameters `Θ = (K_rec, K, δ, draw procedure, budget)` and the telemetry
  definitions (§7.1).

**On disk** (M; what sits inside an expression's folder is open, since his "a SET of 8-10 to choose
from", turn 45, was never taken up again):

```
germs/ | conceptual/ | formal/ | foundational/
  <folder>/            one folder per expression; the folder is not the ID (turn 55)
    id                 the permanent ID, one line
    <section files>    the body; a section is the unit that can cross
    record             the record; read only by the carrier and the tag tests
```

Nothing in an expression's folder names a tag, in keeping with "nothing in the folders should say
anything about the tags" (W, C04). Tag assignments live in the ledger, and the tag directory holds
what the tags are, what they mean, what assortments permit, and (M) the tests.

---

## 4. One expression, from session to dormancy

### 4.1 Arrival

- **Trigger.** A human writes a prompt and a session starts (W, W2823). A session-start hook in the
  basis mints `id_e`, creates `germs/<folder>/`, and writes the opening prompt verbatim as the first
  section of the body. Whatever the dyad produces in that session goes into the body as it works
  ("everything snowballs from there", W2823). Sub-sessions the LLM opens inside the session work
  only in this folder and never create an expression (W, Fork 1; the report's record: "A session
  the LLM half opens by itself is never a new expression").
- **Entry.** At the session's end, or at checkpoints, the carrier runs the tag tests. The record
  starts empty. A ledger row is added even if the tag set is empty (M; see F12).
- **Rate.** About 5 sessions a day on average and up to 23 a day, counting one tool only (R: local
  file counts, `germs.md` R2.3, 2026-11-25), so roughly 2,000–4,000 expressions a year.
- **What arrivals do for the dynamics.** They are the only strictly positive inflow of new variation
  apart from rewriting. The research says only such an inflow prevents absorption (R, S2: voter and
  Moran absorption, LPW Ex. 22.3 and C2 §6–7; Schaefer et al. Theorem 1, strictly positive mixing,
  P3:727-732). With the receiver's check of §5.6, the toy did well at about 50–200 meetings per
  arrival; more arrivals than that diluted what selection had gained (§9, Q11, Q12).

### 4.2 Tags: computed, not awarded

Requirements on the tag tests, which the dynamics need whatever the tests turn out to be (M):

- **R-T1, index.** A tag is a function of one expression's content, so it changes only when
  content changes (R: index signals, weak by analogy).
- **R-T2, outside reach.** The basis runs the tests. No expression's agent can read or edit them
  (R: DGM, where agents that could reach the checker altered it; S2).
- **R-T3, the same for all.** One test per tag, applied to every expression, so no expression
  adjudicates another (W, T01).
- **R-T4, replayable.** If a test uses a model, its output is logged and the verdict is a
  deterministic function of the logged output (R: Schneider, Fowler).
- **R-T5, entry is reachable.** An ordinary session's output must be able to pass at least one
  `germs/` test. Otherwise arrivals hold no tag, cannot pass the gate, and never meet. In the toy,
  strict tests left 74–83% of all expressions untagged and frozen (Q7, Q12 strict).
- **R-T6, granularity is measured.** Report how often each tag flips per changed content. It
  decides whether the one rule as a filter would stall (§6) and how far the gate restricts (§8,
  "The gate dissolves").

How his verbs map (M):

- **earned**: after a content change, the test passes.
- **kept**: after a content change, it still passes.
- **adjudicated**: the test's verdict, given by the basis.
- **lost**: not his word ("lost" is the agents'). In this design a tag stops holding when a content
  change makes its test fail; F11 asks whether he wants that.

Two kinds of test fit his "simulating them against the system itself, that is simulation on both
levels" (T13) (M):

- **Content tests** read the body, sometimes through a confined within-unit check. Example, for the
  agent's meaning line of `irreducible` ("Nothing can be cut from it without losing its internal
  truth", TAGS.md, agent wording): drop each section in turn and see whether the expression's
  forecasts on its own record change.
- **Record tests** read what the expression did in meetings. Example: a capacity shown only in
  exercise, such as "the error can be located in it and repaired, and the expression survives as
  itself" (TAGS.md's `corrigible` line, agent wording), read off the record as "after a loss, a
  change it kept improved its record".

These are illustrations of how a meeting can bear on a tag without awarding one. The criteria
themselves are open (README "Open") and are not this design's to set.

### 4.3 Placement

Placement is the highest folder whose full three-tag set the expression holds; otherwise `germs/`
(M). This is deterministic, as he leaned ("i just think there needs to be a clean deterministic way
to map these folders", turn 45, L). It makes each folder's set "permissions unto themselves" with
no ladder (his question at C28, L). An expression holding only tags 5 and 8, his example, sits in
`germs/`.

A move happens only when tags change, so moves always satisfy the one rule. Placement does not
affect who meets or what is predicted. It is where the next agent finds things: the purpose (W,
turn 27, item 11). Alternatives are in F13.

### 4.4 Dormancy, and what "die out" is here

An expression with no tag cannot pass the gate, so no meeting ever changes it. No new session
reopens it either, because every session starts a new expression (W2823). It is frozen, kept and
readable. That is "die out" in this design (M; W, "die out or evolve", secondhand fragment).

Nothing is ever deleted. The research is clear that an archive matters: without one DGM made
"very little progress" (R: X2-16). An expression that holds tags never dies, however it fares; its
passages spread or do not.

---

## 5. One meeting: the kernel

### 5.0 Trigger and pace

A step runs when a probe item is open with its key sealed and the budget allows (M). Steps are
ordered in the log. Arrivals, probe openings and resolutions, and changes to the basis are
exogenous inputs between steps. There is no clock: probe supply and budget set the pace.

A round of steps on disjoint pairs, each with its own item, can run in parallel and be applied in
any order with the same result (R: C4 F9–F10, Schneider's commuting requests; holds because each
step writes only its two folders). My pick is to run them one at a time until replay is shown to
work (F16).

### 5.1 Who meets whom

1. Eligible expressions are the tagged ones. The gate is "share at least one" (W, C45).
2. The draw, V1 (M): `e` uniform over tagged expressions, then `f` uniform over `e`'s neighbours in
   `G_k`, from a seeded generator whose seed is logged. Every tagged expression starts meetings at
   the same rate, so a newcomer with few tags is tested as often as an old expression with many.
3. The research: the draw is not neutral and no source says which is best (R, S2: Hindersin–Traulsen,
   X2-5; TCH05; Riolo's pairings per generation, G4; C3 I.6 gives the exact pair laws).
4. "Battlefronts" (his C42 lean) can be kept as *where* parts cross rather than *what is won*: a
   passage may cross only if it bears on a tag the two share. The toy result is in F8.

### 5.2 The third thing: probes

**Channels**, set against his three forms (C53, L). The in/out interpretation is mine.

| Form in his words | In this design | Why |
|---|---|---|
| "In via a targeted type of product or something that the owner of the repo wants the repo to ultimately produce" | **The probe stream.** The owner names the product and points at sources of items with hidden, checkable answers: held-out items from the product's domain, future events with written resolution procedures, outcomes of applying a work to new inputs | The only form whose answers no expression holds and none can shape (R, S2: ForecastBench, Lazaridou et al., Dwork et al. §5; Perdomo et al. against shaped targets) |
| "In via the new LLM sessions which introduce new expressions" | **Inflow, not targets.** Each session becomes an expression | As a target it is performative and pulls toward the model's prior (toy Q5, Q12); as inflow it is the variation that prevents absorption (R, S2) |
| "Out in the sense that the system itself evolves naturally" | **What the operator watches.** The population's evolution, shown as telemetry (§7.4) | A target shaped by the predictors is not a valid grade (R: Perdomo et al.; Campbell 1997 §4.3) |

**Conditions every item meets** (R, S2, RS "target"):

- Its answer does not exist, or is not known, when the forecasts are sealed.
- It is graded once.
- No expression's content or action can affect its outcome.
- Its answer cannot be had from the pinned model's own training: it resolves after that model's
  cutoff, or is fresh data the owner made (R: LiveBench §1 and §2.7; ForecastBench; Oren et al.,
  where leakage can be tested only weakly after the fact).
- It passes "the clairvoyance test (written clearly enough as to leave no room for ex post facto
  quarrels over what really happened—and who was right)" (R: Mellers et al., P2 §3).
- Items about a work's outcomes are never put to that work's members, whose content helps make the
  outcome (M; R: performativity).

**Sealing.** Both forecasts are hashed into the log before the carrier opens the key (M; R: the
prequential order, "the future is never used to predict the past", Grünwald §2.9.3).

**Late outcomes.** Items that resolve days later are sealed when opened, and their step runs at
resolution, on the contents as they stand then. The record keeps what the earlier body forecast
(M; R: Joulani et al., delay multiplies regret in adversarial problems, on the assumption that
delays do not depend on the prediction).

**Supply.** About 50–200 meetings per arrival at about 5 arrivals a day is 250–1,000 items a day.
No one writes that many by hand. The owner's part is to name the product and connect sources that
generate resolvable items, not to write items (M; numbers from §9 and §4.1).

### 5.3 Prediction on its own terms

For each of `e` and `f`, the carrier starts a confined sub-session with:

- **input:** its own body, the item's question and `Ω_q`, and a fixed instruction;
- **output:** a probability for each label in `Ω_q`, and the ID of the one section of its body it
  relied on most (its "signal").

It does not see its record, the other expression, or the outcome (M). This is "on their own terms"
in the interpretation of K12, and the receiver's within-unit simulation (W, Fork 1).

Fork F6, the forecaster:

- **(F1) a prompted sub-session.** It reasons, and costs a model call. Its output is a random draw:
  "Even with temperature set to 0, the results will not be fully deterministic" (R: vendor page,
  C4 §4), and the current Anthropic API no longer accepts a temperature parameter (C4 §4). So the
  output is logged.
- **(F2) a pinned local open-weight model**, taking the label probabilities conditioned on the
  body. It is cheap, and repeatable except that logits are "not guaranteed to be bit-for-bit
  identical for different batch sizes" (R: llama.cpp, P4). It tracks wording and style more than
  correctness (R: Cilibrasi–Vitányi §5.3; LLMZip §IV; P4). Hosted APIs return no log-probabilities
  of supplied text (R: P4).

My pick is F1, with every output logged, and the same forecaster for meetings and checks so that
scores can be compared (M).

### 5.4 Grading

`s_e = S(P_e, ω)` and `s_f = S(P_f, ω)`, each against the outcome only (R, S1/S2: GR §2.1, a score
takes only the quoted distribution and the outcome; Freund–Schapire §3; Vovk's prequential
principle; Watson–Pollack on grading by the other, X2-18). Each `(q, P, ω, s)` is appended to that
expression's record, so the record changes every meeting.

Not used (M):

- the difference `s_e − s_f`, for anything;
- any skill score, which GR call "generally improper, even if the underlying scoring rule S is
  proper" (R: GR §2.3; RS V1);
- any total carried across meetings outside the record (no rank, no rating).

On his "information-theoretical, the way a bit is causally related to thermodynamics" (T01): the
grade is surprisal in bits. The only established links from bits to growth and to heat hold under
their own conditions: Kelly 1956, where growth rate equals transmission rate with reinvestment and
divisible bets, and Landauer, where erasing one bit costs at least kT ln 2 in the slow limit (R:
X2-7, X2-10). That this is the sense he meant is not claimed.

### 5.5 What crosses

- **Each direction, every meeting** (M; his "Maybe both/neither", C36, L). `e` offers `f` its signal
  section and `f` offers `e` its. If the forecaster named none, a uniformly chosen section is
  offered.
- **The giver filters.** The giver offers what it relied on, which is the reason copying worked in
  the social-learning tournament: "other agents were rational in demonstrating the behavior in
  their repertoire with the highest payoff, thereby making adaptive information available for others
  to copy" (R: Rendell et al. 2010, P3 §G). A self-report can be unfaithful; relying on it is my
  choice (M).
- **Stripping.** Before handing a passage over, the carrier removes expression IDs, paths, session
  IDs, dates and names (W, C47, to the bullet). No mark is attached. Style can still betray the
  producer: models show "non-trivial accuracy at distinguishing themselves from other LLMs and
  humans" (R: Panickssery et al. 2024, P4). The guarantee covers attached marks only.
- **The giver keeps its copy** (W, C46: "they always stay two"; R: island-model migration, where
  "the source population is not changed", P3:718; conjugation, P3:834).

### 5.6 The receiver's own check

This is where selection happens (M).

1. **Integrate.** The receiver's confined sub-session gets its own body, the stripped passage, and
   the instruction "rewrite your own body so that it holds what this passage holds, in your own
   terms, changing as little as needed". Output: a candidate body `b'`.
2. **Counterfactual.** The same sub-session forecasts the last `K` items of the receiver's record
   (questions and labels only, handed over by the carrier; outcomes withheld) from `b'`. The
   carrier scores the forecasts against the record's outcomes, giving `S_rec(b')`. `S_rec(b)` for
   the current body needs no new calls: it is made of `b`'s cached forecasts on the older items
   plus its sealed forecast on this meeting's item.
3. **Keep or drop.** Keep `b'` iff `S_rec(b') ≥ S_rec(b) + δ`; otherwise the receiver stays as it
   was. Defaults: `K = 8`, `δ = 0`.

Why it is built this way:

- **His within-unit simulation** (W, Fork 1): "traversing counterfactuals with the internal goal of
  fleshing out where an internal truth may/may not be preserved". The receiver tests a
  counterfactual of itself against its own evidence. That mapping is mine.
- **No adjudication** (W, T01; K4). The decision is the receiver's, on its own evidence. The other
  expression's grade is never used.
- **"what crosses … the receiver holds it as its own"** (W, C47): kept material is the receiver's,
  unmarked.
- **What it rests on** (R, S3 to S2, hypotheses partly hold):
  - Selective retention without understanding: "the selective retention of improvements gives rise
    to highly optimized solutions in the absence of explicit understanding about how these solutions
    work" (Derex et al. 2019, P3 §G).
  - Accept-if-better insertion (MAP-Elites, C1 F6).
  - Copying gated on evidence (PBT's t-test variant and FIRE PBT's binomial gate, P3).
  - Its known hazard: the same record is reused adaptively. "Reusing a holdout set adaptively
    multiple times can easily lead to overfitting to the holdout set itself" (Dwork et al. 2015);
    the error grows like √k with the number of submissions (Blum–Hardt Theorem 5.1). The rolling
    window and the fresh item each meeting soften this, and the keep/drop answer is a single bit,
    which is the kind of answer Thresholdout limits itself to. No guarantee carries over (M).
- **The toy result** (§9). With this check, worse-takes, better-takes and both-ways transfer all
  improved the held-out score (Q11: −1.12 → −0.78, −1.65 → −0.93, −1.41 → −0.75 bits per item). The
  both-ways form, which compares nothing between the two, did best. It still improved with one
  probe item per meeting (Q12: −0.81), because the evidence is the record, not the meeting.

### 5.7 Retag, register, log

1. Run the tag tests on every expression whose content changed. The record always changes, the
   body maybe.
2. If any tag assignment changed (for `e` or `f`), make one commit on `main` with the changed
   expressions' current folders, their ledger rows and any placement moves. Otherwise the new
   contents stay in the working state only (Option B, §6).
3. Append the log entry: `k`, previous state hash, pair, seed, item ID, sealed forecast hashes,
   outcome, both scores, both signal-section IDs, stripped passages (by hash), candidates (by hash),
   both record scores, keep/drop, new tag sets, placement moves, model IDs, every model output (by
   hash), and cost.

### 5.8 Who carries out a meeting, and what it costs

His question is open: "i really am not sure" (C50). The three options the agent put to him become
roles in this design (M):

- **The carrier (code) is the neutral holder.** It draws, seals, strips, resolves, scores, compares
  each receiver's two record scores, retags, commits and logs. It holds no opinion about content.
  R: whatever carries the meeting is itself the standard (RS "carrier"), since every coevolutionary
  algorithm implements a "solution concept" (Ficici 2004 via G3); and it must be out of the units'
  reach (DGM, X2-16).
- **Each expression's own agent** (a confined sub-session) forecasts, rewrites and re-forecasts, for
  itself only.
- **"One side's agent taking in the other"** is reduced to taking in one stripped passage.

Calls per meeting: 2 forecasts, 2 rewrites, and `K` re-forecasts for each of the 2 candidates, plus
any model-based tag tests. That is about 20 calls at `K = 8`. Cost per meeting at about 6,000 input and 500 output
tokens a call (M, arithmetic; prices from C4 §7, vendor page fetched 2026-11-30, per million
tokens):

| Tier | Price in / out | Per call | Per meeting | Per day at 250–1,000 meetings |
|---|---|---|---|---|
| Haiku 5.5 | $0.10 / $0.50 | ≈ $0.0009 | ≈ $0.02 | ≈ $4–17 |
| Sonnet 5.5 | $2 / $10 | ≈ $0.017 | ≈ $0.34 | ≈ $85–340 |
| Opus 5.5 | $4 / $20 | ≈ $0.034 | ≈ $0.68 | ≈ $170–680 |

The Batch API halves these. The rate band in §9 is what makes cost a real fork: fewer meetings per
arrival means weaker selection (F5, F6).

### 5.9 What one meeting changes, and "the unit of war"

| Object | Changes? |
|---|---|
| `record_e`, `record_f` | always, one entry each |
| `body_e`, `body_f` | each only if its own check kept a candidate |
| tags, placement | only if a test result changed |
| ledger, `main` | only if a tag assignment changed |
| step log, working state | always |
| other expressions, the basis, the probe stream | never |

His question "what is the unit of war?" (C41), answered in this design's terms (M):

- the unit that changes is the expression;
- the unit that crosses is one section;
- the unit of time is one meeting, his kernel (C48);
- the unit of evidence is one probe item, graded in bits.

The kernel's state is "that juxtaposition" (C48, W): the two contents plus the item, for the
duration of the step.

---

## 6. The one rule

Three ways to read "nothing moves without at least one change in tag configuration" (W, turn 27)
together with item 6, "No PR, issue or commit happens without a tag configuration changing" (put to
him; "unequivocally true", turn 56):

- **Option A, a filter.** A step that changes no tag configuration is undone: a null step, which is
  an ordinary self-loop in a Markov chain (R: Aspnes–Ruppert's null transition, C2 D1).
  - For: the literal sense of item 6, and one line.
  - Against: it discards every content change that leaves tags as they were, neutral changes
    included. The research says neutral changes matter (R: Wolfram 2024, X2-26; Levin, "pile up as
    hidden variation", G5). It also says a gate's strictness decides "between complete stagnation
    (both with extreme strictness or complete relaxation) and orderly divergence": 1.34 colour
    components at the strictest threshold against 8.59 at the forgiving one (R: Soros et al., C5
    I.4).
  - Toy: A undid 13–14% of meetings with loose tests and slowed improvement (−1.19 against −1.12 for
    worse-takes; −0.80 against −0.75 with the check; Q7, Q12). With strict tests only 4.5–19% of
    meetings changed any tag at all (Q7_B_strict, Q12_bc_strict_B), so A would discard the rest.
- **Option B, two lines** (my pick, M). Every step is applied to the working state and logged.
  Only steps that change a tag configuration reach the shared line: commits to `main`, and PRs and
  issues if remotes are added.
  - For: it keeps item 6 for everything shared, and keeps "mutate and evolve" (C46) for content. It
    matches his turn 27: a thing has to "cross tag change worthy threshold of "thing" before it can
    be said to have been "handled"".
  - Against: two lines to keep; `main` lags behind content that improved without a tag change; and
    the interpretation that commits on the working-state ref are not "commits" in item 6's sense is
    mine.
- **Option C, folder moves only.** Since placement is computed from tags, no folder move can happen
  without a tag change. The rule is then always satisfied and does no work.

**Mechanics under B** (M):

- A server-side check on `main`, plus a local hook, rejects any commit whose ledger diff neither
  changes some expression's tag set nor adds a row.
- An arrival adds a row, and so changes the configuration. This is my interpretation; F12.
- If remotes are added, each PR and issue carries its tag delta as labels.
- The ledger is tracked on `main`, so the check is reviewable. His "git ignored or whatever" (turn
  29) is honoured by the step log and working state, which stay off `main`. F10 covers that split.

---

## 7. The rest of the system, seen from the meetings

### 7.1 `system/`, the basis

"system/ the folder is the basis" (W, C12). In this design it holds the fixed things every
expression is "read against" (put to him at C12; Will: "this is good and right"):

- the carrier;
- the probe protocol and the score;
- the stripping procedure;
- the pinned model IDs;
- the parameters Θ;
- the telemetry definitions.

It also gives "simulating them against the system itself" (T13) a concrete object: the tag tests
and the probe stream that the population is simulated against (M).

No expression moves in (W, C12). Only the operator changes the basis, and each change is a
versioned, logged event, not a step. A change alters the kernel, so the chain is time-inhomogeneous
at that point (M).

The tag tests sit with the tag directory, because C04 gives that directory "what the tags are and
what they mean and what certain assortments of tags permit" (W) (M on placing the tests there).

### 7.2 `works/`

"works/ the folder is where the constructions live" (W, C12); "actual configurations of
expressions plural, applied" (T48, L); "expressions of expressions" (C09, W, with better language
asked for).

In this design (M):

- **What a work is:** a manifest of member IDs, the glue that applies them, and its own record of
  outcomes when applied.
- **How it forms:** a session builds it. That session is itself an expression in `germs/`; the
  construction it builds lives in `works/`. Members are referenced by permanent ID, so they can move
  (W, turn 55).
- **Works do not meet.** Meetings are between single expressions, and "they always stay two"
  applies to them.
- **Where works touch the dynamics:** applying a work to new inputs produces outcomes the owner can
  use as probe keys. This is his "we must build a bridge back to "reality" as defined by worldly
  application" (T42, L, marked by him "internal messy thought not certain language"), and the place
  where the product stream can come from. Members are excluded from items about their own work
  (§5.2).

Whether a work is an expression was asked at C10 and not answered (open). The answer changes
nothing in the kernel above.

### 7.3 `milieu/`, his question

"i think we need a milieu or environment for this warfare to take place in no? what if we had a
new folder called milieu/ ?" (C41, a question). The fork (M):

- (a) No folder. The milieu is the basis plus whichever expressions the gate brings together.
- (b) `milieu/` holds the open-meeting state: open probe questions (keys elsewhere), sealed
  forecast hashes, pending candidates, and the step log. No expression ever lives there (W, C12).

My pick is (b), but only if he wants a folder. It answers his "environment for this warfare to take
place in" literally and keeps `system/` for fixed things.

### 7.4 The human operator and the source of determinism

My interpretation of "a superposition in and outside the system" (C53, L) is that **one human in two
roles** (M):

- **Inside:** the human half of the dyad that starts each expression (W2823). Every session he
  starts adds variation.
- **Outside:** the owner, "the arbiter of determinism" (C52, L). He names the product, connects the
  probe sources, holds the keys, changes the basis, and reads the telemetry. He never decides an
  item and never sets a tag (W, turn 29).

What is determined and what is chance:

- **Determined given the log:** the pair draw (by seed), the scores, the tag tests, keep/drop,
  placement and commits.
- **Chance:** model outputs (logged) and the world's outcomes (exogenous).

The operator sets the determined part. Sessions supply variation. The population's evolution is
the outbound form: what he watches, not what he grades.

Telemetry, computed each day from the log and the working state:

- held-out audit score (§8, "Proxy");
- the kept fraction of crossings;
- exact and near revisits;
- diversity of bodies (embedding remote-clique and Chamfer, the metrics of Li et al. 2024);
- the pull toward the model's no-content answer;
- gate density;
- tag flip rate;
- registered fraction;
- untagged fraction;
- lineage concentration (from the log only);
- cost.

He asked that "i and others need something to look at that makes sense and is true to the source
code so to speak" (W2663). This is what to look at (M).

### 7.5 The Markov process over time

`X_{k+1} ~ P_Θ(· | X_k, u_k)`, where:

- `X_k` is all contents;
- `u_k` is the exogenous input: arrivals, probe openings and resolutions, basis changes;
- the pair law depends on `X_k` through the tags;
- the part of the law that touches the pair depends only on `(c_e, c_f, q, ω)` and fresh randomness
  (K3).

This is a time-inhomogeneous chain driven by input. No convergence theorem covers a continual,
unbounded stream of arrivals; the standard ones need a finite, irreducible, aperiodic chain (R: RS
"other", LPW Theorem 4.9; C2 "looked for and not found").

Given the log, the chain replays exactly, because model outputs are read from the log and never
called again (R: Schneider §3 with Fowler's remembered external queries, C4 F7).

Within-unit simulation (forecast, rewrite, check) happens inside a step, as part of the kernel, not
as a step of its own. This is my answer to the open question of where it sits (M).

### 7.6 What the whole is for, from here

The reason for all of it, put to him as item 11: "Good work should get dispositioned much sooner,
and the next agent should know it exists"; Will: "unequivocally true" (turn 56). In this design
(M):

- The next agent reads `main` and the ledger, which hold what crossed a tag threshold and where it
  sits.
- Passages that help predict the owner's product spread, because receivers keep them.
- New sessions keep arriving; nothing is lost.

His parked question, "in the toy world we build, what is evolutionarily adaptive?" (T01), gets an
operational stand-in: predicting the owner's probes better, in bits, from one's own body, relative
to a stream he chooses. That does not answer the parked question. It makes it a parameter he sets,
which is all a design can do while he has it parked (M).

---

## 8. What a population run this way will do

| Risk | What research says (strength) | Toy (§9) | What answers it here | What remains |
|---|---|---|---|---|
| **Absorption**: one content takes over, variety ends | Copying from the better with no new variation ends in one type (S2: voter and Moran absorption; replicator "non-innovative"; Schlag §9; PBT "all final agents are descendants of the same, single initial agent"; Axelrod–Hamilton) | No inflow: spread fell to 0.00–0.07 under strong selection (Q9, Q12) and to 0.52 under weak (Q2); after the goal moved there was no recovery at all, frozen at −1.13 without rewrite noise (Q9) and −1.12 with the check (Q12) | Arrivals as strictly positive inflow (Schaefer Thm 1; noisy voter); rewriting noise; nothing deleted | No theorem for unbounded arrivals; inflow dilutes (next row) |
| **Dilution**: arrivals swamp selection | Mutation–selection balance; not checked in a source this pass | With the check, λ = 0.005 reached −0.75 and λ = 0.02 only −0.89 (Q11, Q12). After the goal moved, λ = 0.02 recovered to −1.13 against −0.89 at λ = 0.005 (Q9) | Rate band of ~50–200 meetings per arrival; telemetry | The band is a toy number |
| **Homogenization**, including the model's own pull | LLM transmission chains converge: "chains that started with very similar texts diverge while chains that started with very different texts converge" (Perez et al., ICLR 2025, new this pass); AI assistance "significantly reduces the diversity of people's writing" (Li et al., CHI 2024, new); "Writing with InstructGPT reduces lexical diversity" (Padmakumar & He, ICLR 2024, new); "all students become somewhat more similar" (DML); "Too much sharing results in a homogenous soup" (Levin); principle collapse (Ran et al.) | Session targets plus the check: agreement with the model's prior 0.57 → 0.80, spread 0.03 (Q12); a stronger rewrite pull lowers spread (Q6) | One passage per direction; receiver-side check; product targets only; telemetry of the model pull | Convergence toward the true target's optimum is selection working; it does harm only with a proxy or a moving goal |
| **Objective hacking** | An agent that could reach the checker removed its logging; the checks were hidden from it (X2-16); organisms recognized test inputs (G3); reward hacking in tool-using agents (Thaman, ICML 2026, new) | not modelled | Sub-sessions write only their own folder; keys outside the tree; forecasts sealed; scoring, tests and comparison in code (§3) | An expression can still be vague; the log score charges −log2\|Ω\| per item for that, and "not worse" can favour caution |
| **Performativity** | "When predictions support decisions they may influence the outcome they aim to predict"; refitting "can fail to converge at all" (Perdomo et al.; S2). A state-dependent extension converges only when its transition map is contractive (Brown, Hod, Kalemaj 2022, known through Jin et al., AAAI 2026, new) | Grading on what sessions bring selected for the model's prior, not the goal (Q5: goal agreement 0.53, prior 0.64) | Targets only from sources no expression can shape; members excluded from their own work's items | Whether sessions reading `main` shape the product stream is a fact of his practice |
| **Proxy (Goodhart)** | Gold rises then falls against a fixed learned proxy (Gao, Schulman, Hilton 2022); regressional Goodhart "cannot be avoided" (Manheim–Garrabrant); "it was an 'outside evaluator' who uncovered the problem" (Campbell's law paper, P2 §4) | Grading goal 25% off the owner's: the population locked onto the proxy (goal agreement 0.74, audit −1.08 against a best of −0.70); the check did not help (Q10, Q12) | Audit items from the owner, graded for every expression and never used in meetings; the proxy–audit gap is watched | The audit is only as good as his own sense of the product |
| **Cycling** | "in 87% of chains, over 93% of mutations revisit a previously seen structural form" (Gurkan et al.); successive paraphrasing falls into "a 2-period cycle" that alternating prompts and models "only subtly disrupts" (Wang et al., ACL 2025, new); history cut cycles by 77% (Digital Red Queen) | Exact revisits 1–5% in most runs, 10–12% for both-ways with the check, 15–19% with replace-only crossing | Every rewrite takes in new material (the passage); revisits counted by content hash and near-duplicate | With δ = 0, neutral round trips pass the check; δ > 0 forbids them and also forbids neutral drift (F5) |
| **Stalls** | Strict gates stall (Soros et al.); no gate stalls too | A undid 13–14%; strict entry tests left 74–83% untagged and frozen; fronts with strict tests froze completely (Q13) | Option B; reachable entry tests (R-T5); probe sources automated | Probe starvation if no product is named (K14) |
| **The gate dissolves** | 97% of 5-tag pairs share one (C3) | Gate density 0.87 → 0.98 as tags rose (Q1); share ≥ 2: 0.60 → 0.81 (Q8) | Keep his gate; report density; F8 | His "collect all of the tags" and his gate pull against each other (K7) |
| **Luck** | A realised payoff "can not distinguish between lucky payoffs and certain payoffs" (Schlag); lucky agents "are quickly propagated" (PBT); scaffolds "picked … mostly due to the evaluation's stochasticity" (Gideoni et al.) | Without the check one item per meeting made things worse (Q4: −1.23); with it, −0.81 (Q12) | No decision rests on one outcome; the record is the evidence | Record overfitting (next row) |
| **Overfitting one's own record** | Adaptive reuse leaks a holdout, with error growing like √k (Dwork; Blum–Hardt) | not separately measured | Rolling window, one fresh item each meeting, a one-bit keep/drop | Watch the gap between record score and audit score per expression |
| **Incumbency** | A win that feeds the next contest makes hierarchies rigid: "individuals rarely defeated higher-ranking players at all" (Dugatkin) | The most common origin held under 5% of all parts on average in every run, and at most 6.7% in any single seed | No score carried between meetings; equal start rates (V1) | none found |
| **Growth by addition** | GP bloat (not read this pass, M) | Worse-takes with no check grew bodies from 6 to 21 parts and the gain vanished under the log score (Q1) | The check refuses additions that make the record worse; F4 replace-only | Real text grows by other routes too |

---

## 9. The toy simulation (run in this pass) and the next one, with language models

### 9.1 The toy model

An abstract stand-in (M). Script: `…/scratchpad/d4sim/sim.py`, run with the obelisk-v3 virtualenv's
Python and numpy 2.5.5, seeds 11, 22, 33, 44. The scratchpad is temporary; the numbers below are
the record.

- **Content.** `c ∈ {−1, 0, +1}^24`: 24 parts, each absent, plus or minus.
- **Tags.** Tag `t` holds iff block `{2t, 2t+1}` is non-empty and holds no two opposite parts
  ("loose"). "Strict" requires both parts present and agreeing. The gate is share ≥ 1.
- **Goal and pull.** The owner's goal `g ∈ {±1}^24` is hidden. The rewriting model's pull `m` is
  independent of `g`.
- **Probes.** A probe item has 3 signed slots, with outcome `ω ~ Bernoulli(σ(⟨g,z⟩))`. An
  expression forecasts `σ(⟨c,z⟩)` and is scored in bits.
- **Audit.** The expected score on 3,000 fixed items never used in meetings:
  - −1.00 is an empty expression;
  - about −0.70 is the best possible;
  - random arrivals start near −1.11, because confident wrong parts cost more than right parts
    earn.
- **Arrivals.** Bernoulli(λ) per meeting. Each slot is filled with probability 0.25. A filled slot
  takes the goal value with probability 0.1 (the human's own aim); otherwise it is a random value
  biased toward `m`. With probability ρ the value is instead copied from an existing holder (a
  session that read the repository).
- **Crossing.** One part per transfer. Every integration rewrites one further part with probability
  0.3, toward `m`.
- **Check.** Re-score the last 30 record items with the candidate and keep it iff the score is not
  worse (the design's default is `K = 8`, because each re-score costs a model call there).
- **Defaults.** 100 founders, 20,000 meetings, 5 items per meeting, λ = 0.005, pull α = 0.2,
  Option B.

**Measures:**

- audit score;
- goal agreement (share of parts that match `g`);
- model-prior agreement;
- spread, the mean per-slot sign entropy among holders (1 = even split, 0 = everyone agrees);
- parts per expression;
- gate density;
- tags;
- untagged share;
- registered share of meetings;
- exact revisits per content change;
- the most common origin's share of parts.

### 9.2 Results (means over 4 seeds)

**Direction and the receiver's check** (λ = 0.005):

| Run | Audit, start → end | Goal agreement | Spread | Note |
|---|---|---|---|---|
| no meetings (Q1_null) | −1.11 → −1.11 | 0.55 → 0.54 | 0.93 → 0.96 | baseline |
| worse takes from better (Q1_down) | → −1.12 | 0.71 | 0.83 | parts 6 → 21: growth eats the gain |
| better takes from worse, his C36 lean, unchecked (Q1_up) | → **−1.65** | **0.32** | 0.86 | selection runs backwards |
| each takes from the other, unchecked (Q1_both) | → −1.41 | 0.50 | 0.95 | no selection |
| worse revises itself at random (Q1_wsls) | → −1.32 | 0.50 | 0.96 | no selection |
| worse takes, receiver check (Q11) | → −0.78 | 0.97 | 0.18 | |
| better takes, receiver check (Q11) | → −0.93 | 0.87 | 0.54 | his lean improves once checked; keeps more variety |
| **each takes, receiver check (Q11)** | → **−0.75** | 0.98 | 0.12 | nothing compared between the two |
| each takes, check, 1 item per meeting (Q12) | → −0.81 | 0.95 | 0.29 | the evidence is the record |
| worse takes the giver's most load-bearing part (Q3) | → −0.75 | 0.98 | 0.12 | works only because toy parts are additive |
| worse takes, 20 items per meeting (Q4) | → −0.73 | 0.99 | 0.07 | |
| worse takes, 1 item per meeting (Q4) | → −1.23 | 0.61 | 0.91 | |

**Inflow** (worse takes, unchecked):

| λ | 0 | 0.005 | 0.02 | 0.1 |
|---|---|---|---|---|
| audit | −0.91 | −1.12 | −1.19 | −1.15 |
| spread | 0.52 | 0.83 | 0.93 | 0.96 |

With the check, both ways: λ = 0.005 gives −0.75 (spread 0.12); λ = 0.02 gives −0.89 (spread 0.44).

**The goal moves** (30% of parts flip at meeting 10,000; 20 items per meeting):

| Run | Before (9,000) | Just after (10,000) | End (20,000) |
|---|---|---|---|
| worse takes, no inflow, no rewrite noise | −0.71 | −1.13 | **−1.13, frozen** |
| worse takes, no inflow, rewrite noise | −0.72 | −1.13 | −1.02 |
| worse takes, λ = 0.005 | −0.96 | −1.21 | −0.89 |
| worse takes, λ = 0.02 | −1.06 | −1.22 | −1.13 |
| each takes + check, no inflow | −0.70 | −1.12 | **−1.12, frozen** |
| **each takes + check, λ = 0.005** | −0.75 | −1.13 | **−0.74** |
| worse takes + check, λ = 0.005 | −0.73 | −1.14 | −0.73 |
| better takes + check, λ = 0.005 | −1.01 | −1.20 | −1.01 |

**What is predicted** (λ = 0.005):

| Run | Goal agreement | Model-prior agreement | Spread | Audit |
|---|---|---|---|---|
| product items (Q1_down) | 0.71 | 0.57 → 0.54 | 0.83 | −1.12 |
| next session's content, arrivals independent (Q5) | 0.53 | → 0.64 | 0.90 | −1.34 |
| next session's content, arrivals copy (ρ 0.8) (Q5) | 0.54 | → 0.67 | 0.79 | −1.33 |
| same, with the check (Q12) | 0.59 | → **0.80** | **0.03** | −1.29 |
| product items, arrivals copy (ρ 0.8) (Q5) | 0.77 | → 0.53 | 0.73 | −1.04 |

**A proxy** (grading goal off by 25%; 20 items per meeting): worse-takes reached goal agreement
0.745, spread 0.07, audit −1.08. With the check: 0.742, 0.12, −1.08. Locked onto the proxy.

**The one rule as a filter:**

- Loose tests: A undid 13% of meetings (−1.19 against −1.12 under B). With the check, A undid 14%
  (−0.80 against −0.75).
- Strict tests: 74–83% of expressions never held a tag and never met. The tagged quarter's top
  tenth reached −0.70. Only 4.5–19% of meetings changed any tag.

**The gate:**

- Loose: density 0.87 → 0.98, mean tags 4.8 → 6.2 of 12.
- Share ≥ 2: 0.60 → 0.81.
- Strict: 0.11 → 0.63–0.79.
- Crossing only along shared tags ("fronts", with the check): density fell to 0.55 and mean tags to
  2.3; audit −1.04; spread 0.71. With strict tests nothing changed at all.

**Rewriting pull:**

- α = 0: model-prior agreement 0.47 → 0.46, goal 0.73, spread 0.81.
- α = 0.6: model-prior agreement 0.75 → 0.67, goal 0.69, spread 0.70.

**Revisits and lineage:** exact revisits per content change were 1–5% in most runs (worse-takes
and better-takes with the check included), 10–12% for both-ways with the check, 15–19% replace-only,
and 30% strict + A + check. The most common origin held under 5% of parts on average in every run
and at most 6.7% in any single seed: no single founder took over.

### 9.3 What the toy says, and what it cannot

It says, within its model:

1. **Direction decides everything when nothing filters.** Unchecked "better takes from worse"
   reverses selection: what spreads is the worse one's parts. Unchecked exchange selects nothing.
2. **A receiver-side check on the receiver's own record makes every direction improving.** It makes
   the comparison between the two unnecessary. This is the piece that lets "no adjudication", "on
   their own terms", "stay two", "no mark of origin" and his "both" all hold at once.
3. **Without inflow every kernel absorbs** and cannot follow a moved goal. With inflow there is a
   band, here about one arrival per 50–200 meetings, inside which it adapts fully.
4. **What is graded is what is selected.** Next-session targets select for the rewriting model's
   pull. A proxy is locked in.
5. **Strict entry tests plus the gate leave most arrivals dormant forever.**
6. **The gate dissolves as tags accumulate.** Fronts restore it at a cost, and can freeze.
7. **Growth by addition** cancels the gain under the log score unless checked.

It cannot speak to these:

- Parts of text are not independent bits. Moved material can lose its value in a new host:
  "locally adaptive alleles may be specific to a genomic background and cause outbreeding
  depression" (R: Suarez-Gonzalez et al. via M2), and value measured in one host does not predict
  another (R: San Millan–MacLean via P3).
- Real rewriting is not a small noise term. Real chains cycle and converge far more than the toy's
  α allows (R: Gurkan et al.; Perez et al.; Wang et al.).
- Picking the load-bearing part worked only because toy parts add up.
- No costs were modelled, and tags here are trivial functions of parts.

### 9.4 The next simulation, with language models, before real use

**Precondition.** The owner names one product domain where items with hidden, checkable answers can
be produced in volume, for example a held-out question set he holds the answers to, or a public
stream that resolves after the pinned model's cutoff. Without it this simulation cannot run (K14).

**Set-up** (M):

| Element | Value |
|---|---|
| Founders | 24 expressions, each from a short human-started session on the domain, about 8 sections and up to 2,000 words |
| Items | 1,500 for meetings; 300 audit items never used; 2–5 labels each; keys outside the tree |
| Kernel | §5 exactly: V1 draw; both directions; self-cited section; check with `K = 8`, `δ = 0`; Option B; forecaster F1 at one pinned tier, rewrite at the same tier |
| Arrivals | 1 per 50 meetings, made the same way as the founders |
| Length | 1,000 meetings per arm, one at a time; cost cap from §5.8, about $17 per arm at the Haiku tier and about $340 per arm at the Sonnet tier |
| Controls | no crossing (forecast and record only); unchecked both-ways; worse-takes with the check |

**Measures, every 50 meetings:**

- audit score (per expression and mean);
- meeting score trend;
- kept fraction;
- exact revisits (content hash) and near revisits (cosine ≥ 0.95 to any earlier body of the same
  expression, under one fixed embedding model);
- diversity (remote-clique, Chamfer);
- model pull (similarity of each body to a body the same model writes from the same headings with
  no content);
- gate density;
- tag flips per meeting;
- registered fraction;
- untagged fraction;
- lineage concentration from the log;
- cost per meeting;
- a replay test: rebuild the working state from the log, and the hashes must match.

**Results that change the design** (M):

- **D1.** Audit not above the no-crossing control after 1,000 meetings: crossing adds nothing in
  text. Fall back to probes, records and self-revision only, and reopen F3.
- **D2.** Kept fraction below 2%: the check is too strict for the noise in text forecasts. Raise
  `K`, allow `δ < 0`, or move the check to F2.
- **D3.** Near revisits above 30%: cycling dominates. Set `δ > 0` or add a test against the
  expression's own earlier bodies.
- **D4.** Diversity down more than 50% while the audit gains under 0.1 bit: homogenization outruns
  selection. Lower crossing frequency or raise inflow.
- **D5.** Meeting scores rising while the audit falls for 200 meetings: a proxy. Change the probe
  source.
- **D6.** Tag flips under 1% of meetings: Option A would stall, which confirms B.
- **D7.** Untagged arrivals above 50%: entry tests too strict (R-T5).
- **D8.** Model pull rising across meetings: the model's attractor dominates. Mixing model families
  is no fix on the evidence read: alternating models "only subtly disrupts" cycles (Wang et al.),
  and in a multi-model chain "combining Llama, Mistral, and Gemma leads to the steepest decline" in
  textual relevance (Mohamed et al., ACL 2025, new this pass). That is a fork, not a fix.
- **D9.** Replay mismatch: the log is incomplete. Stop.

---

## 10. Forks

Each fork: options; tradeoffs and unknowns; pick, if any, marked [mine].

- **F1. Scope of the one rule.**
  - Options: A (filter), B (two lines), C (folder moves only), §6.
  - Tradeoffs: A is literal and stalls neutral change; B needs two lines and makes `main` lag; C
    does nothing.
  - Unknown: his answer to C56.
  - Pick [mine]: **B**.
- **F2. Where the third thing comes from.**
  - Options: (a) the product stream; (b) what the next session brings; (c) the system's own future.
  - Tradeoffs: (a) needs him to name a product and connect sources; (b) is frequent, free and
    performative, and selects for the model's pull (toy); (c) is shaped by the predictors.
  - Pick [mine]: **(a) for grades; (b) as inflow only; (c) as telemetry.**
- **F3. Direction of transfer.**
  - Options: none; worse takes; better takes (his C36 lean); both.
  - Tradeoffs: unchecked, only worse-takes selects, and better-takes runs backwards (toy). Checked,
    all improve; both-ways is fastest and compares nothing; better-takes is slowest and keeps the
    most variety. Text interactions are untested.
  - Pick [mine]: **both, each checked by its receiver.**
- **F4. Which part crosses.**
  - Options: uniform section; the giver's self-cited section; ablation-picked section; additions
    allowed or replace-only.
  - Tradeoffs: self-citing is the sender's filter (Rendell) but may be unfaithful. Ablation costs
    and has no source (RS step 6). Replace-only stops growth but cycled more (15–19%).
  - Pick [mine]: **self-cited, additions allowed, growth policed by the check.**
- **F5. The check's window and margin.**
  - Options: `K` (8 to 32); `δ` (< 0, 0, > 0).
  - Tradeoffs: larger `K` gives more evidence and cost. `δ > 0` stops neutral round trips and stops
    neutral drift. `δ < 0` tolerates forecast noise and admits harm.
  - Unknown: forecast noise in text.
  - Pick [mine]: **`K = 8`, `δ = 0`**, revised by D2/D3.
- **F6. Forecaster.**
  - Options: F1 prompted sub-session; F2 pinned local model's label probabilities (§5.3).
  - Tradeoffs: reasoning against cost and repeatability; style sensitivity in F2.
  - Pick [mine]: **F1**, one procedure for meetings and checks.
- **F7. Score.**
  - Options: log score with a floor; Brier.
  - Tradeoffs: the log score is local and in bits, with a harsh penalty for zero-probability
    outcomes (GR §8.2). Brier is bounded and not local.
  - Pick [mine]: **log, floor 2^-7.**
- **F8. Pair draw.**
  - Options: E1 uniform edge; V1 uniform vertex then neighbour; overlap-weighted (same support,
    different law: C3 I.5); fronts (cross only along shared tags, his C42 lean as *where*).
  - Tradeoffs: E1 favours tag-rich expressions. Fronts kept the gate meaningful (density 0.55) and
    variety higher (spread 0.71) but improved less (−1.04), and froze under strict tests.
  - Pick [mine]: **V1, no fronts.**
- **F9. Where the record lives.**
  - Options: inside the expression's folder (content); in the ledger or log (carrier data).
  - Tradeoffs: inside keeps the Markov property on content (K13) but adds a history-like file to
    every expression; outside makes the step depend on something other than content.
  - Unknown: whether he counts a record as "what that expression expresses".
  - Pick [mine]: **inside, read only by the carrier.**
- **F10. Origin in the log; the ledger tracked or ignored.**
  - Options: keep the pair in the log; hashes only; nothing. Ledger on `main` or gitignored.
  - Tradeoffs: replay and audit (C4 F12; DGM lineage) against the strictest interpretation of "no
    mark of origin". The one rule needs the tag change visible where commits are checked (tooling ledger,
    tension 5).
  - Pick [mine]: **keep the pair in the log, outside every input; ledger tracked; log and working
    state off `main`.**
- **F11. Can a tag be lost?**
  - Options: yes, when its test fails after a change; no, never lost once earned.
  - Tradeoffs: "kept" implies it can fail to be kept. "Never lost" makes tags history, nearer to
    status.
  - Unknown: his verbs stop at "etc.".
  - Pick [mine]: **yes.**
- **F12. Is an untagged arrival registered?**
  - Options: yes (a new row changes the configuration); no (it reaches `main` only when it earns a
    tag).
  - Tradeoffs: yes, and every session is visible to the next agent (W2823), with 2,000–4,000 rows a
    year. No, and dormant sessions stay off `main`.
  - Pick [mine]: **yes.**
- **F13. Placement map.**
  - Options: the highest full set held, else `germs/`; the most overlap; the lowest full set.
  - Tradeoffs: determinism and "permissions unto themselves" (C28) against a sense of progression
    (turn 37's bill).
  - Pick [mine]: **highest full set**, to be decided with the tags design.
- **F14. `milieu/`.**
  - Options: no folder; open-meeting state (§7.3).
  - Pick [mine]: **open-meeting state, only if he wants a folder.**
- **F15. Who carries out a meeting.**
  - Options: each side's agent; something neutral; one side taking in the other.
  - Pick [mine]: **split**: carrier code for everything comparative, each side's confined
    sub-session for its own forecast, rewrite and check (§5.8).
- **F16. Parallel rounds.**
  - Options: one at a time; matchings in parallel (they commute).
  - Pick [mine]: **one at a time until replay passes.**
- **F17. Works and probes.**
  - Options: works produce product keys; works are graded too; works stay outside the dynamics.
  - Pick [mine]: **works produce keys; members are excluded from their own work's items.**
  - Unknown: whether a work is an expression (C10).

---

## 11. What to build first

In order (M):

1. **The mechanics, with no language model.** Port the toy into a v4-shaped sandboxed copy: the
   ledger, the tag-test interface, the carrier, the step log, the working-state ref, the `main`
   check for the one rule (Option B), and a replay test that rebuilds the state from the log. This
   tests the Markov step, the rule's enforcement, origin-free content and replay, all at no model
   cost.
2. **The probe protocol and one product source**, which he names: keys held outside the tree,
   sealing, scoring, and the audit split.
3. **The confined sub-session runner** for forecast, rewrite and re-forecast: stripping, folder
   confinement, output logging and a budget cap.
4. **The language-model simulation of §9.4**, then decisions D1–D9.
5. **Entry tests for `germs/`** (at least `heritable`) and the placement map, from the tags design,
   checked against R-T5.
6. **The telemetry page**, something for him and others to look at (W2663).

Not first: `works/`, `milieu/`, remotes, parallel rounds, record-based tag tests.

---

## 12. Sources

**Lane notes used** (read this pass; the sources inside them are cited as the notes cite them):

- `RS-what-the-research-suggests.md`, the main sorting of strength;
- `SPEC-meeting-kernel.md`, an earlier draft he called insufficient: three of its ten steps rest on
  sources and two of its citations are wrong;
- `SYNTHESIS.md`;
- `C1`, `C2`, `C3`, `C4`, `C5`;
- `P1`, `P2`, `P3`;
- `system-works-fork/SYNTHESIS.md`;
- `tags-cross-relation/SYNTHESIS.md`;
- `germs.md` (R2.3 session rates; R2.4, R2.5);
- the 25 ledgers in `end-to-end/ledger/`.

**New this pass** (searched with generic queries only):

- Perez, Kovač, Léger, Colas, Molinaro, Derex, Oudeyer, Moulin-Frier. "When LLMs Play the Telephone
  Game: Cultural Attractors as Conceptual Tools to Evaluate LLMs in Multi-turn Settings." ICLR 2025.
- Wang, Li, Yan, Cheng, Zhang. "Unveiling Attractor Cycles in Large Language Models: A Dynamical
  Systems View of Successive Paraphrasing." ACL 2025.
- Mohamed, Geng, Vazirgiannis, Shang. "LLM as a Broken Telephone: Iterative Generation Distorts
  Information." ACL 2025.
- Li, Liang, Peng, Yin. "The Value, Benefits, and Concerns of Generative AI-Powered Assistance in
  Writing." CHI 2024.
- Padmakumar, He. "Does Writing with Language Models Reduce Content Diversity?" ICLR 2024.
- Thaman. "Reward Hacking Benchmark: Measuring Exploits in LLM Agents with Tool Use." ICML 2026.
- Brown, Hod, Kalemaj (2022), state-dependent performative prediction, known only through Jin et
  al., AAAI 2026.

**The toy simulation** of §9 was made this pass. Its script lives only in this session's
scratchpad. The model description in §9.1 and the numbers in §9.2 are the record.
