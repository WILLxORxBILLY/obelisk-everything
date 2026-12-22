# obelisk-v4 end to end: how it all works together

One integrated account, written 2026-12-01 for his request at C57: "this is still insufficient. take
it end to end. read literally every single thing i've written about my vision for the v4 repo.
launch swarms of dozens of agents. spare zero tokens. take it end to end and figure out how it will
all work together". It rests on the 25 ledgers of his words in `ledger/`, the six designs in
`designs/` (D1 formal, D2 lifecycle, D3 repository, D4 dynamics, D5 grounding, D6 skeptic), the
verifiers' findings on those designs, obelisk-v4's `README.md` and `TAGS.md` as on disk today (both
with uncommitted edits), and `game-simulations/RS-what-the-research-suggests.md` (RS). It was then
revised against three critics' reports (fidelity, soundness, completeness); the last appendix says how
each of their issues was handled.

**Nothing here is settled, and nothing here belongs on disk in obelisk-v4 until he settles it:**
"MAKE V4 FOLDER COMPATIBLE WITH WHAT WE SETTLED. NO MORE NO LESS." (W2899); "WE HAVE IDEAS. WE DO
NOT HAVE A SETTLE CONFIGURATION." (W2900). Where this file and his words disagree, his words win.

**Addendum, 2026-12-04 UTC.** After this file was written he said the following in a Codex session
on Obelisk as a startup (session 01a23dd0; archived in `inbox/will-said/2026-12-03.jsonl` and
`2026-12-04.jsonl`). Where this file differs, these govern.

- **Who the agent is.** "not to say that an expression is sealed and then the fate solely of
  evolution. no, that was the whole point of "one agent per expression" and "agent" meaning LLM,
  human, or both, or neither (deterministic process)." (2026-12-03 UTC) This widens W2823's "the
  dyad is human-LLM". It bears on §0 items 1 and 19, §2(a), §2(h), and §7 items 28 and 29.
- **How the simulations run.** "these simulations are very much a hands off approach, letting the
  nature of the varying expressions and their states contend with one another autonomously, as
  evolution of cells does in a biological system … where the expressions are germed and developed
  and then systematically exposed to different probes and forced to contend with other forces....
  i.e. quantum babbling." (2026-12-03 UTC) Then: "people launch new sessions left and right with
  different questions and lines of inquiry with varying degrees of depth and breadth, etc. then the
  expressions must survive one another. this is a game theoretical process." (2026-12-04 UTC)
  Meetings run with no one steering them. This bears on §2(h) and F8b.
- **What it is for.** "i'd want it to help ordinary people and ordinary teams perhaps,
  systematically legitimize and contextualize and formalize their ideas and expressions. plainly,
  i am envisioning a product that can democratize the formalization of research and idea
  evolution. the obelisk v4 push is very much in this vein." (2026-12-03 UTC) This bears on §2(i)
  and Q13. The product itself is not named.
- **A consequence for §2(c) and §2(d) [mine].** When each side is graded only against an outside
  outcome, each expression's fitness is the same no matter who else is present.
  - In evolutionary game theory that is a constant game. Saig and Rosenfeld (NeurIPS 2025) define
    one as "F k (p) = α k for all p", and in their fixed-predictor case the equilibrium "is
    supported on … initially-fittest groups" (competitive exclusion).
  - Read for this: their introduction through §5, and the Appendix D.4 excerpt returned by search.
  - A constant game does not meet "the expressions must survive one another". The fittest at the
    outset takes over, which also cuts against "there is no superseding" (C09).
  - A game needs payoffs that depend on the others. Two forms: (a) a shared milieu whose state each
    probe changes; (b) scoring each side on what it adds to a shared forecast.
  - For (a), before v4 he said: "ok now put multiple agents in the same factspace so their probes
    change what the others get back. keep the geometry fixed and see what strategies actually
    evolve, classical vs quantum." (W1433, 2026-11-21, a v2 session). His C41 milieu question
    also bears on it.
  - For (b), market scoring rules (Hanson 2002), read via Paleka et al., ICLR 2025: "the reward
    for moving the market price … from p 0 to p ′ is given by a proper scoring rule s(p ′ ) -s(p
    0 )". A forecast equal to the shared one earns exactly zero.
  - Under (a), nothing is copied from one expression to another. Influence passes through the
    milieu, so it carries no mark of origin and both stay two, by construction.
- **A correction.** The head agent's chat summary of this file (2026-12-01) cut his C46 sentence to
  "each individual expression doesn't mutate and evolve", which reads as the reverse of what he
  said. The full sentence is in §0 item 11 and §7 item 2.
  - The same summary also dropped "spitballing here" from the turn-27 quote.
  - It also dropped "idk. Maybe both/neither. Idk" from the C36 quote.

## How to read this

- **Marks.** Every component and claim says what it rests on.
  - **(W ref)**: his settled words, said firmly. Where an agent's wording was put to him and he
    answered yes, it reads "put to him: "…"; Will: "…"", and the wording stays the agent's.
  - **(L ref)**: a lean of his, with his hedge kept ("maybe", "i think", "idk", "I believe", "Just
    presume", "as i think about it", "I would say", "to my mind", "so to speak", "then consider
    that"), or a question he asked.
  - **(R source)**: research, with the source and whether its hypotheses hold here. "RS S1/S2/S3"
    is the strength grade in RS.
  - **(M)**: mine. Every definition, design choice, pick, proof and reading that is not his is (M),
    and in running text a pick is marked **[mine]**.
  - **Before v4**: words he said before obelisk-v4 existed are marked "before v4"; where they were
    said about v3 or its theory (A, canon, the cone, v3's tools) that is said too, and they are not
    used as v4 grounds without saying so.
- **His words** are quoted exactly: his spelling, lower case, hedges and dots. "…" inside a quote of
  his marks a cut of mine (another topic, or an insult, slur or expletive aimed at an agent; those
  are never quoted). C55 is paraphrased, never quoted.
- **Refs** follow the ledgers: `W####` is an id in `inbox/v4-vision-corpus/all-will-words.jsonl`;
  "turn N" is a turn of the 2026-11-25 session (`sealed/CAPSULE-20261125-0N.md`); `T##` a turn of
  2026-11-26 (`sealed/TURNS-536517ec-0N.md`); `C##` a turn of session 032cd83c (2026-11-26 to
  2026-12-01); "05:28" is his queued message of 2026-11-27 05:28:29 UTC (checked against the session
  transcript by the agents-part4 ledger; it is in neither the archive nor the C turns); "report" marks
  words that survive only in obelisk-v3 `reports/expression-architecture.md` (the lost evening of
  2026-11-25, secondhand). "D1"–"D6" are the designs; "RS" the research summary.
- **One rule.** He has stated exactly one rule. Nothing else here is called a rule: the rest are
  conditions, checks, procedures, invariants, maps. "Proved" and "rulings" are not used as labels.
  That avoids a word, not a thing: every mechanism here that refuses something is listed as such
  (§4.5, §7 item 46), because "rules do not exist" (C09) may reach it.
- **No v3 meanings.** In v3, "expression", "A", "cell", "port", "field", "canon", "ruling",
  "reading" and other words have technical meanings. None is used here: "i did not ask you to …
  impose your understanding of "expression" in the v3 repo onto how we're using expressions here in
  v4" (W C40). "expression", "tag", "state", "kernel", "work", "system", "basis", "construction",
  "simulation", "meeting", "germ" mean only what he has said of them for v4. The letter A is not used
  as a symbol anywhere in this file.
- **Words of mine**, each defined where first used: *the runner* (the one deterministic program
  that carries out steps; D1 called it the carrier, D2 the basis runner, D3 the executor; one name is
  used here [mine]; his "wait why are we interchanging A and L1 which is it here?" (W1900) was said
  before v4 about v3's A and is not a v4 ground for it); *step*; *step log*; *ledger view*; *current
  view*; *lease*; *item*; *sealed forecast*; *the reference run* (RR: one setting of every fork, so
  the whole can be traced; a worked instance, not advice; §8 F35 sets beside it a minimal run).
  "Configuration" is his word ("tag configuration", turn 27; "configurations of expressions plural,
  applied", T48), so the whole repository at a moment is called *the repository at step k*, never
  "the configuration". "Kernel", in my own text, means only the meeting, as he used it (C48, C49);
  where a source uses the word for something else it appears only inside a quotation, and otherwise
  a Markov kernel is called a *transition law* and a GPU kernel a *compute routine*. "Lost", of a
  tag, is the agents' word; his verbs are "earned, kept, adjudicated, etc." (05:28).
- **Labels in running text.** "when you cite them to me ever, for each one to go by a semantic label
  not a number" (W0089, before v4). Forks, questions and theorems are named in words in running text;
  the numbers (F1, Q1, I1, Theorem 3.4) stay only as anchors.

---

## 0. The whole on one screen

This screen states the reference run (RR). **Everything on it is [mine] unless marked.** Each item
gives his word first, then what RR does with it; where RR goes beyond or against his plain words,
the item says so.

1. **A session starts an expression.** His word: "ok cool. then consider that there is one agent per
   expression. … the dyad is human-LLM. so effectively each expression starts out with a new session.
   every session started gets this treatment. the presupposition is that fundamentally it will always
   start with a human writing a prompt for an LLM call and then everything snowballs from there" (L
   W2823, "then consider that"). RR: the first human-typed prompt of a new session mints a new
   expression; its one agent is the human–LLM pair working in it.
2. **Subagents stay inside.** His words, secondhand: "subagent would be this, the latter, the within
   unit simulation" (report, Fork 1); "fork 1 is right." (T02). The report worded the decision as "A
   session the LLM half opens by itself is never a new expression" (the report's wording, not his).
   RR: subagents, and sessions the LLM half opens, are simulation inside the expression that launched
   them.
3. **One folder, nothing about tags.** His words: "nothing in the folders should say anything about
   the tags" (W C04); put to him at turn 54: "An idea needs a permanent ID that isn't its path."; Will:
   "agree with 1 and 2" (turn 55); "this folder is the pre-tag folder" (L W2822, "i think"). Put to
   him at C47, one bullet about what crosses in a meeting: "One's signal becomes the other's memory.
   Levin: what crosses carries "no metadata ... marking its origin", so the receiver holds it as its
   own."; Will: "this is crucial. yes." RR: a permanent random ID and one folder in `germs/`; RR also
   keeps author, time, session ID and other expressions' IDs out of every folder, which extends C47
   from what crosses in a meeting to everything an expression holds [mine; the fork on how far
   no-origin reaches, F33].
4. **The next agent knows what exists.** His words: "invariably the next agent i talk to doesn't even
   know it exists" (W turn 27); put to him as item 11: "Good work should get dispositioned much
   sooner, and the next agent should know it exists."; Will: "unequivocally true" (turn 56). Put to
   him at turn 29: a ledger and a short page "Agents read … at session start"; Will: "glossed over
   this but absolutely yes 100%. i want this to also be git ignored or whatever and be treated the
   same as wills words." Eight minutes later the build was stopped: "no you have no idea where my head
   is at. i'll just keep axing stuff till i tell you it's time to organize what's left." (turn 30); and
   the ledger has no settled place (W2900). RR: a few lines at session start point to a generated list
   of expressions and to the current contents.
5. **How tags are earned: his word, then RR's departure.** His words: "this is how tags will be
   earned, kept, adjudicated, etc. … we are trying to have expressions naturally evolve in the
   system's environment, subjected to many natural probes and tests through essentially ongoing
   warfare." (05:28); "the changing nature of them within a system only has to do with simulating them
   against the system itself, that is simulation on both levels." (T13); "Deep intuition is that the
   winner should maybe get a tag, or maybe be able to acquire certain constituent parts of the loser,
   idk. Maybe both/neither. Idk" (L C36). In their plain sense these put earning, keeping and
   adjudicating in the simulations. He has never spoken of a tag's criterion or test: "No criteria or
   tests. You have not asked for those." (agent text he pasted at C03). RR [mine, a departure from that
   plain sense]: fixed tests in the basis, run by the runner out of every expression's reach, decide
   which tags a content holds, and a meeting only changes content. The reading in which the meeting
   itself decides tags stands beside it on equal footing (the forks on what a tag is and who awards
   it, F4 and F5).
6. **The frozen start.** Under RR, no test exists yet, so nothing can earn a tag, meet or move, and a
   first test is what would unfreeze it. That is a consequence of RR's choice in item 5, not of his
   words. Under either reading the first tag must come from within-expression simulation, since an
   expression with no tag meets no one: "right now we are talking about within-expression simulation"
   (W T13).
7. **Where an expression sits.** His words: "the idea itself can move between conceptual formal and
   foundational. an idea that is merely a concept need not remain a concept forever" (W turn 54); to
   the agent's question what decides the area: "THE TAGS" (W turn 55); put to him as item 4: "The tags
   decide where an idea sits."; Will: "unequivocally true" (turn 56). RR: a map from tag sets to areas;
   under one fixed map an expression changes folder only when its tags change (Theorem 3.4, no move
   without a tag change). A change of the map itself would move expressions with no tag change (the
   fork on map and tag-set changes, F34).
8. **Who may meet.** Put to him at C43: "In the tag model (Riolo, Cohen, Axelrod), a tag decides who
   interacts with whom; it is not what is fought over."; Will: "ok yeah i can get behind this. tell me
   more" (C43), and "… i just said i could get behind the alternative" (C44). His word: "yes, share at
   least one" (W C45). RR: two expressions may meet only if they share a tag.
9. **One meeting, one step.** Put to him: "Is "this" the kernel: one meeting of two expressions is one
   step, and what each expresses afterward depends only on that juxtaposition?"; Will: "yes" (C49). His
   lean: "I really love the idea being prediction of something else, something that is unbeknownst to
   either expression, and both expressions must predict the thing on their own terms. This makes each
   simulation gradable so to speak" (L C51). RR widens C49: in a graded meeting what each expresses
   afterward also depends on the batch of questions and their outcomes (§2(c), "the widening").
10. **Grading.** RR: each side predicts, from its own content alone, questions neither holds the answer
    to, and is scored in bits against what happens, never against the other (R Gneiting–Raftery 2007,
    the log score is strictly proper). This repeats parts of the agent's six-part suggestion set at
    C55, which he refused as a whole (§2(c) says which parts).
11. **Two stay two.** His words: "Yes I would say that they always stay two. Which is not to say that
    each individual expression doesn't mutate and evolve" (L C46, "I would say"); and C47's yes above.
    RR: the better side's forecasts cross, stripped, and the receiver's own agent rewrites its content
    in its own terms; the giver keeps its copy.
12. **Sameness.** R: with copying and no inflow, populations end in one type (voter and Moran
    absorption; Levin 2019 "homogenous soup"). RR bounds what crosses, measures distinctness directly,
    and counts on new sessions as an inflow of variation [mine]. His C53 named new sessions as a source
    of determinism, "In via the new LLM sessions which introduce new expressions" (L C53, "Just
    presume"), which is a different thing.
13. **A meeting never awards a tag** [mine; the departure of item 5].
14. **The record.** RR: every step goes to an append-only step log that holds every model input and
    output, so the history replays without calling a model again (R Fowler 2005, event sourcing; R
    Schneider 1990; R vendor statements that model outputs are not deterministic).
15. **The one rule, as RR reads it.** His words: "no issue happens or PR event without a tag
    changing. that's the only rule." and "the rule is that nothing moves without at least one change
    in tag configuration so to speak." (turn 27, among "few starter ideas", "spitballing here"); put to
    him as item 6: "The one rule is about events. No PR, issue or commit happens without a tag
    configuration changing."; Will: "unequivocally true" (turn 56). RR [mine]: git takes a commit
    touching an expression's folder only when that expression's tags change; between tag changes its
    content evolves in the step log and a current view. The scope was asked at C56 and not answered.
16. **The process over time.** His words: "importantly i want this to be treated like a markov process"
    (W C47); "yes" to one meeting as one step (C49). At C48 he did not take the agent's pick of "the
    whole set" as the state and named state per unit: "if the unit is expression then state is
    confined to literally what that expression expresses. if the unit is a kernel where the two
    expressions meet and compete, the state is that juxtaposition so to speak. if the unit is a work,
    the state is such as well." (L C48, "to my mind"). RR: the meeting is Markov in the juxtaposition
    and its batch; the whole-repository chain driven from outside (§2(g)) is [mine], an analytic device,
    not his state.
17. **`system/`.** His question: "and then system/ is sort of a separate thing unto itself like a
    shared basis?" (L C11). Put to him at C12: "`system/` stands apart as a shared basis. The relation
    to it is "is read against", and no expression moves into it."; his reply: "system/ the folder is
    the basis. works/ the folder is where the constructions live. the expressions as singular units
    never live anywhere besides the folders from germs to foundational. this is good and right. there's
    a lot more to settle on these last two folders, but our current understanding is right." (C12).
    Its name is "for now" (turn 51) and "i am totally unsure on this folder name" (T49). RR: in function
    the basis is the runner, the pinned models, the test procedures with the placement map, and the
    owner's declared direction; where any of it sits on disk is his.
18. **`works/`.** His words: "works/ the folder is where the constructions live." (W C12); "for works/
    these will be, in other words, expressions of expressions. they will be congifurations of an
    expression or multiple or whatever. find better language for this" (L C09); "actual configurations
    of expressions plural, applied" (L T48). RR: a session configures a work and names its members by
    ID [mine].
19. **The human, twice.** His words: "the dyad is human-LLM" (L W2823); "Well this is where the human
    operator comes in I believe. That is the arbiter of determinism." (L C52); C53 (L, "Just presume").
    At turn 29 he refused one limit, that only his ruling could set the top tag: "… no. this must go."
    RR [mine]: one person in two roles, half of every expression's pair and owner of the basis; RR never
    asks him to set or remove a tag or to grade a meeting, a role turn 29 did not address.
20. **What it is for.** The reason is settled: item 11 above ("unequivocally true", turn 56). What the
    whole is for is open: "what purpose does this whole system even have, or at least intend to have?"
    (T49); "idk." (C07). RR measures two things [mine]: whether the next session knows what earlier ones
    achieved; and, only if he names a product, bits saved on the product's questions.
21. **The judge stays parked.** "i am not prepared to answer this just yet" (W T01). RR runs on a
    provisional standard he sets and can change.
22. **His own standard for the whole.** "just a really simple system like that with only one rule …
    spitballing here. but this seems super easy to implement and maintain, potentially asymmetric gains
    just from being on the same page schematically." (L turn 27); before v4: "information and degrees
    of freedom and process is not free and must be justified on NPV terms for adoption" (W0858). RR is
    far larger than "really simple"; a minimal run is set beside it, and §4.9 prices each part (the fork
    on a minimal or full run, F35).
23. **Open in his words and outside RR.** The label folders at the area roots, agreed and then called
    "PROXIES" (turns 57, 58; W2900); the menu of 8-10 folders inside each expression (turns 39, 45); the
    tagged or not-yet-tagged line "all the way up and down" (turn 39), deferred (turn 62); the
    cross-idea invariants check and `cases/` (item 10, turn 56), since overtaken (C08, W2900). §1 quotes
    each; §7 and §9 keep them open.
24. **Nothing in obelisk-v4 first.** "WE HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION." (W W2900).
    What is built first is a throwaway simulation outside both repositories, whose numbers go to him with
    the first questions: "only ask after you have run the math or some sort of formal reasoning" (W
    W1735, before v4).

---

## 1. His words by topic

Short, with the ledger file that holds each topic in full. Each ledger keeps his words in time
order, then Settled, Leans, Rejected, Open and Tensions.

- **Why it exists** (`purpose.md`). The first complaint of the redesign day: "… when i have a
  substantive conversation in the repo about A, it actually persists?" (turn 1; "A" is v3's term, and
  only the point about persistence bears on v4). Then: "we have never taken a real hard look at our own
  system and architecture. i think it's been a huge reason for failure modes. on some level there needs
  to be a lot more determinism. specifically on the level where some realllly good math is achieved
  and/or some really sharp conceptual reasoning/framing. it gets "pushed". to where? idk canon or
  something. and then my expectations are that the whole program is better for it. however invariably
  the next agent i talk to doesn't even know it exists. it makes me think that we should really define
  the process for something having it's place in the program sorted and dispositioned. many things i
  think can get "pushed" muchhhh sooner than they have been. often it's 2 more hours for double the max
  at like 5% efficiency gain or something." (turn 27). Put to him: "Good work should get dispositioned
  much sooner, and the next agent should know it exists."; Will: "unequivocally true" (turn 56). What it
  should pay: "just a really simple system like that with only one rule (we presuppose the notion we're
  trying to sort things cleanly as poss) … spitballing here. but this seems super easy to implement and
  maintain, potentially asymmetric gains just from being on the same page schematically." (turn 27).
  Asked and open: "what purpose does this whole system even have, or at least intend to have?" (T49);
  "idk." (C07). "obelisk is meant to have practical use" (T42, "internal messy thought not certain
  language"). Before v4, on cost: "information and degrees of freedom and process is not free and must
  be justified on NPV terms for adoption" (W0858); "… no i'm not paying $100 for you to run what is
  probably a bullshit test in the first place" (W1521); "don't be super aggressive with token spend."
  (W2662). Before v4, on horizon: "take the work end to end to where you are at a point of having a very
  high conviction idea of how the repo should be structured optimally and also some inklings on how the
  research program should be planned out over the next 2-3 months so that we have real goals and
  targets to orient towards" (W0084, about an earlier repository); "we should have our eyes on 2031"
  (W0931). Who it is for, before v4: "a git repo that can be read by other interested parties" (W0093);
  "i and others need something to look at" (W2663). README's quote of turn 27 cuts "on some level there
  needs to be a lot more determinism."
- **The unit** (`unit.md`). "let's consider each "idea" actually an expression. expression is the
  unit of activation in the system. same with obelisk proper. "idea" is a semantic appendage, and a
  good one probably in some contexts. but expression is the word for the unit that generalizes."
  (W2822). "ok cool. then consider that there is one agent per expression … the dyad is human-LLM. so
  effectively each expression starts out with a new session. every session started gets this
  treatment." (W2823, "then consider that"). "there is only one type of expression." (T01). State: "if
  the unit is expression then state is confined to literally what that expression expresses. if the
  unit is a kernel where the two expressions meet and compete, the state is that juxtaposition so to
  speak. if the unit is a work, the state is such as well." (C48, "to my mind").
- **The tags: names** (`tags-names-part1.md`, `tags-names-part2.md`). The twelve, chosen one at a
  time, named by order (T38, T42, C28 number them): 1 `heritable` (T09 "the first tag is a sense of
  computational heritability", T10), 2 `irreducible` (T13 "maybe", T14), 3 `teleonomic` (T39, T40),
  4 `coherent` (T21), 5 `falsifiable` (T21), 6 `indexable` (T25 "in the terrance deaconian way",
  T26), 7 `parameterizable` (T31, T32), 8 `corrigible` (T34), 9 `localizable` (T45, T46), 10
  `covariant` (C33), 11 `coaxial` (C16, C21), 12 `chiral` (C32 "i'm sold on chiral."). The route for
  the first: "interrogate the biological meaning of germ and bridge it to computation" (T08). The
  meaning lines in TAGS.md are the agents' wording. Four words were replaced while naming:
  goal-directed by teleonomic (T40), realizable by localizable (T46), polarized by chiral (C32),
  renormalizable by covariant (C33); "can always come back to the tags and make change" (C34). His
  standards for a tag word: "both are important words but making them tags unto themselves comes at a
  loss of clear attribution." (T34); "remember these things all have profound ontological consequences
  within the system" (T29); "i'm scared of this all becoming word salad and not an ontology" (T37);
  "there is more unambiguous language that could be used without sacrificing the ability to generalize"
  (T23); "we cannot afford to coarse-grain edges much here. the edges are the whole point in this"
  (T38). The starter ideas of turn 27, "like e.g. Lean proved and reviewed a tag. a pre- vs post-lab tag
  (vs no-lab?). "invariant" a tag", were overtaken by T13 and the twelve; the pre- vs post-lab idea was
  never taken up. "i want to do away with "proved" as a known explanatory label" and ""rulings" must go
  as well" (turn 28); README still lists replacement words as open, and whether C09 removes the need is
  not said.
- **The tags: logic** (`tags-logic.md`). "tags are not a timely status. they are fundamental. the
  changing nature of them within a system only has to do with simulating them against the system
  itself, that is simulation on both levels." (T13). "2-3 for each folder" (T04); "why would you then
  say that one tag alone moves an expression into a folder?" (T11). "nothing in the folders should say
  anything about the tags. there should be one repo-wide directory for what the tags are and what they
  mean and what certain assortments of tags permit for an expression folder's placement." (C04). Tag 12
  faces "THIS system" (T38 "i think", T45 "i believe", C22); his cues for it: "hmmmmm i'm actually
  wondering if this is where we invoke something resembling non invertible symmetries in math" (C23);
  "think along the lines of non invertible symmetries and projective and chiral and like something being
  amenable to a specific system, more so than just any system" (C26). The matrix, asked and unanswered:
  "so how specifically should we treat the matrix? if not overtly designed to be a "one is a prerequisite
  for the next", like where an expression could just have tag 8 and 5, only those, what i've kind of
  referred to as orthogonality, but also each 3-tag permissions of folders are permissions unto
  themselves, how should we treat it, vs what we've settled on to this point?" (C28, a question).
- **The one rule** (`one-rule.md`). "no issue happens or PR event without a tag changing. that's
  the only rule." and "the rule is that nothing moves without at least one change in tag
  configuration so to speak." (turn 27, among "few starter ideas", "spitballing here"). Put to him:
  "The one rule is about events. No PR, issue or commit happens without a tag configuration
  changing."; Will: "unequivocally true" (turn 56). "i only remember ever saying there is one rule."
  (W2902). Then "there is no superseding there is no ruling. there are only expressions and
  attributive tags. rules do not exist." (C09). Scope asked at C56, unanswered. Before v4: "your rules
  in this session will be to not create rules" (W0739); "… why THERE ARE STILL SO MANY … RULES THAT MAKE
  EVERYTHING SLOW AND NOT DYNAMIC" (W0664); "many "don'ts" which become lossy and entropic and expensive"
  (W1439).
- **The folders** (`folders-part1.md`, `folders-part2.md`). `germs/`, `conceptual/`, `formal/`,
  `foundational/`, then `system/` and `works/`. "it is just conceptual to formal to foundational"
  (turn 38); "by flat i mean besides 3-5 files at each of 4 roots, they will be many folders, one for
  each "thing" -- "thing" being something that is tagged, definitionally. … just starts as a germ and
  goes through each house and process." (turn 37; which four roots, and which files, is open); "the
  idea itself can move between conceptual formal and foundational" (turn 54); "do away with live and
  archive. the status can be deduced from the tagging schema" (turn 45); "absolutely not. i do not
  believe anywhere that we settled that tags get a folder." (W2895). **Label folders at the roots**:
  "well the few folders at each folder root are going to map on to the discrete set of labels. and those
  things will be processes, standards, thresholds, etc. … so formal/ will have Lean/ and lab/ maybe."
  (turn 39); put to him: "Each label folder holds the criterion for its tag and the check that awards
  it."; Will: "yes i totally agree. README and then these label folders at the roots. do you agree?"
  (turn 57) and "yes this is right. do it" (turn 58); "if this were to be a generalized architecture,
  the notion is that any of the _.../ folders are variable." (T44); then "… DID WE SETTLE WHAT THE
  UNDERSCORED FOLDERS ARE? NO. WE DECIDED THEY ARE PROXIES. WHY ARE THEY STILL THERE? WHY DOES SYSTEM/
  HAVE FOLDERS? DID WE SETTLE WHAT THOSE FOLDERS ARE? NO. WE HAVE IDEAS. WE DO NOT HAVE A SETTLE
  CONFIGURATION. WHAT DO U NOT GET" (W2900). Proxies for what, he has not said. **Inside each
  expression**: "each idea starts with the same set of 8-10 folders below it, all worked on until the
  tag is earned and then so on and so forth." (turn 39); "what if instead of empty folders there is just
  a SET of 8-10 to choose from? i take your point here. i just think there needs to be a clean
  deterministic way to map these folders" (turn 45, a lean never withdrawn, said when labels such as
  Lean and lab were the units). **The line**: "but importantly this clean mapping ties different levels
  of context together and then the only question is whether those two nodes are related along a tagged
  line or a not yet tagged line. all the way up and down." (turn 39); "now let's handle item 2" (turn
  61); "stouhh we're not there yet. we're on tags" (turn 62). Never answered.
- **`system/` and `works/`** (`system-works.md`). His questions first: "i wasn't interested in changing
  the name of the folder. this is good conceptualization though. so tell me what does foundational
  bridge to? is the bridge to works/? and then system/ is sort of a separate thing unto itself like a
  shared basis?" (C11). Then "system/ the folder is the basis. works/ the folder is where the
  constructions live. the expressions as singular units never live anywhere besides the folders from
  germs to foundational. this is good and right. there's a lot more to settle on these last two
  folders, but our current understanding is right." (C12). "for works/ these will be, in other words,
  expressions of expressions. they will be congifurations of an expression or multiple or whatever.
  find better language for this" (C09). "just call it system/ for now" (turn 51). "that is the folder
  between foundational and works..... "system" or whatever the latest was. remember i am totally unsure
  on this folder name and many other things about it. another thing i'm unsure of is whether it
  naturally follows from foundational. in a sense, given that it so far has been described as where
  unedited language and prior art and things like that exist.... in a sense it is what will "colorize"
  the..... idk (here's where i get fuzzy).... does the colorization of the expression happen before the
  expression is configured into a work? or after?" (T49). Two glosses of `works/` survive only in the
  report: works "is where the model will live" and "literally in the system's current state, what
  works" (report, secondhand; never repeated, never withdrawn; C12 governs).
- **Item 10, invariants and `cases/`** (`tags-logic.md`, `judging-part1.md`, `system-works.md`).
  "e.g. in foundational/ one of the folders in there would be "invariants" for which to pass, each
  idea's own invariants must not conflict or must be reconciled." (turn 39); "live/ archive/ cases/ ...
  with cases being a list of times where conflict resolved or reconciled. and then the other two folders
  prior-art/ and idk something for novel interpretations or primary sources idk" (turn 43); "prior-art
  and cases/ are in for sure. ledger/ ?" (turn 51); put to him as item 10: "The invariants tag is a
  cross-idea check. An idea's invariants "must not conflict or must be reconciled" against every other
  idea's, and the reconciliations are what `cases/` records."; Will: "unequivocally true" (turn 56).
  Overtaken in the ledgers' reading by "there is no conflict. there is no "resolution"." (C08, "as i
  think about it") and "WHY DOES SYSTEM/ HAVE FOLDERS?" (W2900); no invariants tag is among the twelve.
  The open fifth folder of turn 43, "something for novel interpretations or primary sources", was item
  8 of the eleven ("unequivocally true", turn 56: the agent had closed a folder he left open).
- **Meetings** (`meetings.md`). The gate (C43–C45), "they always stay two" (C46, "I would say"), what
  crosses carries no mark of origin and the Markov wish (C47), one meeting is one step (C49), who
  carries it out: "i really am not sure" (C50), the third thing: "I really love the idea being
  prediction of something else, something that is unbeknownst to either expression, and both
  expressions must predict the thing on their own terms. This makes each simulation gradable so to
  speak" (C51).
- **The process over time** (`process-part1.md` to `process-part3.md`). "importantly i want this to
  be treated like a markov process" (C47); "now let's pivot to the game theoretical simulations. this is
  how tags will be earned, kept, adjudicated, etc. do a really deep theoretical research pass on this. we
  are trying to have expressions naturally evolve in the system's environment, subjected to many natural
  probes and tests through essentially ongoing warfare. don't impose any of your … predispositions about
  rules and system design. … you are a vessel of information and deterministic execution, and semantic
  weaving, not opinion." (05:28). Expressions "die out or evolve" (report, secondhand fragment). Before
  v4: "(of course review and validate, but that never comes first or during)" (W0670).
- **Judging** (`judging-part1.md`, `judging-part2.md`). "expressions don't impose their adjudication
  on other expressions. … then who is the judge? … in the toy world we build, what is evolutionarily
  adaptive? i am not prepared to answer this just yet. i do know that it is both deterministic and
  thermodynamic. it is information-theoretical, the way a bit is causally related to thermodynamics.
  in many respects this is obelisk's Big Question." (T01). "there is no conflict. there is no
  "resolution". there is only evolutionary game theoretical simulations." (C08, "as i think about
  it"). The operator: "Well this is where the human operator comes in I believe. That is the arbiter of
  determinism." (C52); the source of determinism "in and outside the system" (C53, "Just presume").
  Parked in README.
- **Provenance and records** (`provenance-part1.md`, `provenance-part2.md`). A ledger of each
  thing's tags and place, read at session start: "glossed over this but absolutely yes 100%. i want
  this to also be git ignored or whatever and be treated the same as wills words." (turn 29), then the
  stop of turn 30. "wills words the words themselves should never ever be edited, but they can be
  demoted" (turn 40, an idea since W2900). "like zero quotes anywhere. it's fine for now while we're
  building" (C05). Where tag changes are recorded was the research report's fork 4, put to him at T01
  ("Do the tag-change events live in tracked files?") with the pick "each tag change is a small tracked
  file, and the git-ignored ledger you described is a view built from them" (agent text); his answer
  dismissed forks 3 to 7 (T02, next item) and left tracked against ignored unanswered. Transcripts wiped
  once (T51 agent report); half his archived words rest on one cache file (T52 agent report).
- **Agents, and how they work with him** (`agents-part1.md` to `agents-part4.md`). One agent per
  expression (W2823); subagents within the unit (Fork 1). On the first research report's forks: "this is
  not a good way to disposition. fork 1 is right. fork 2 you found a paradox and expected a clean answer.
  the rest of them you're just being … reductionist. rewind." (T02), dismissing fork 3 (the standing
  rule), fork 4 (the tag-change record), fork 5 (labels and the area rule), fork 6 (where the code store
  sits) and fork 7 (how a principle becomes shared code). "you are a vessel of information and
  deterministic execution, and semantic weaving, not opinion." and "don't impose any of your …
  predispositions about rules and system design." (05:28); research before questions ("I DONT KNOW …
  WHAT DOES THE RESEARCH SUGGEST?", W1722; "only ask after you have run the math or some sort of formal
  reasoning.", W1735; "well why dont you attempt to answer these questions before … putting them to me
  as questions they will ask?", W1323; "Stop and ask if when there is a critical decision", W0493); "ASK
  THE QUESTION, LAY OUT THE FORK, THEN THE TRADEOFFS" (W1717); "ONE QUESTION AT A TIME." (W1730) and "so
  one thing at a time." (C56) beside "take it end to end" (C57); seams and forks, never "this is what you
  should do, but here are some caveats" (T49); agent instruction files "supposed to be a few lines"
  (W1462); cite things to him "by a semantic label not a number" (W0089); "make sure it is aware of
  latest developments in the theory and everything going on even if not committed yet, should be made
  aware." (W0329, before v4, of a session he was dispatching); handoffs "retrievable semantically and
  economically by the next agent" and "intelligently indexed across sessions. seamless. literally." (T50).
- **Grounding** (`grounding.md`). "you need to actually get back to philosophical science here that's
  the best grounding. the Levin's and Deacons and Hoffmans of the world. the computational
  biologists. the Wolframs. and then the plato and aristotlean understandings. as well as the von
  neumann and shannon interpretations of this. like we should always kind of be thinking along these
  lines" (C10). The design of a meeting is computer science, taken seriously (C55, paraphrased). Earlier:
  "longer. sources. tie in to obelisk first principles" (T03).
- **Tooling** (`tooling.md`). GitHub not "a loadbearing part of the workflow" (W0093); v3 on both
  GitHub and GitLab (turn 4); v4 has no remote; artifacts: "i and others need something to look at
  that makes sense and is true to the source code so to speak" (W2663), "I MEAN LIKE ACTUAL ARTIFACTS????
  ONES THAT VISUALLY ENHANCE IN SOME WAY?" (W2665), "I WANT IT TO BE MATHEMATICAL, SUCH THAT I DON'T HAVE
  TO … DESCRIBE HOW IT SHOULD LOOK" (W2330); "we shouldn't optimize the architecture around the demands
  and constraints and meaning of a Lean proof" (T44). Hooks and checks that stood in the way of the
  work: "what fucking permission checks? kill them … and then finish your actual job" (W1674); "… THEN
  FIX THE FUCKING HOOK. WHAT THE FUCK IS THIS HOOK? …" (W1690). Before v4, of v3: "1 is good" (turn 19,
  the locked toolbox); "from now on you must produce a 3d model in hilbert space that displays how you run
  each experiment for obelisk." (W1567).
- **Relation to v3** (`v3-relation.md`). "now we will consider each folder not under systematic in a
  radically different way than we are today. and actually do away with experimental/ as a folder. also
  i'm looking at the repo you're working in now i think and you aren't including everything here" (turn
  34); "matter of fact let's take this to obelisk-v4 new repo altogether." (turn 59); nothing in v3
  deleted (W2899); v3's `engine/` "should be disaggregated and dissolved. later." (turn 37); nothing has
  moved from v3 to v4, and he has not said what will.
- **Other** (`other.md`). "there are no solutions only tradeoffs" (W0896, T42, T49); "the best
  design choices are made with humility in this plus conviction on purpose. that's the formula for
  actually being able to stick to a choice in perpetuity." (T49). "Color": "like analysts on wall st ask
  a ceo for additional "color"" (W2911, in another session, about a v3 replay); "retrieve my notes and
  things from the outside to add color potentially to what i mean and what really truly i am proposing"
  (W0097, before v4); "your next output should be structured the same but informed and colored by your
  research pass" (T12). Uses named before v4, none ranked or dropped (purpose ledger, Leans): signal ahead
  of time because information costs something (W0670); a harness for LLM agents (W1439, W1452); "a 3d
  ontology" (W1555, a question); academic standing, said of the bar for adoption ("we always need to be
  running a tight ship and have a high bar for what gets adopted … this is a phd level theory program.
  never forget that", W0330); "FIND A … WAY FOR OBELISK TO WIN AND THEN WE WILL USE THAT AS SIGNAL FOR
  WHAT IT IS GOOD AT" (W1583); "100% OPERABLE" (W2265); the 2031 horizon (W0931).

---

## 2. The system end to end

Every part below is given as: what it is, what it rests on, and, where his words leave a choice,
the setting the reference run (RR) uses [mine], with the fork named in §8.

### 2(a) The objects

**Expression.** The unit, of one type only (W W2822; W T01 "there is only one type of
expression."). An expression is:

- an **ID**: permanent, unique, never reused, never containing a folder name (put to him: "An idea
  needs a permanent ID that isn't its path."; Will: "agree with 1 and 2", turn 55). The scheme is
  open (v4 README). RR [mine]: `e` plus 12 random Crockford base32 characters (60 random bits), so
  that sessions on different machines or clones can mint IDs without colliding and the ID carries
  no time, author or session (R RFC 9562 §5.4; collision chance below n²/2⁶¹, about 4×10⁻⁷ at a
  million expressions). A counter (D1) collides across clones; a time-ordered ID carries its birth
  time, a mark of origin (D3).
- a **label**: the first heading line of its content, a few plain words, used whenever the
  expression is named to him: "when you cite them to me ever, for each one to go by a semantic
  label not a number bc i dont have an indexed memory in my brain like u do" (W0089, before v4,
  never withdrawn). The label is content and can change; it is never the ID (M).
- a **folder** `<area>/<id>/` in one of `germs/`, `conceptual/`, `formal/`, `foundational/`, flat
  under the area, one per expression (W turn 37 "one for each "thing""; W C04 "an expression
  folder's placement"; W C12 "the expressions as singular units never live anywhere besides the
  folders from germs to foundational").
- its **content** `c_e`: the files in its folder and nothing else. This is its state: "if the unit
  is expression then state is confined to literally what that expression expresses" (L C48, "to my
  mind"). Inside the folder there is nothing about tags (W C04) and no shared code that anything
  outside imports (put to him: "Shared code must not live inside ideas."; Will: "agree with 1 and 2",
  turn 55). RR also keeps out every author, time, session ID and other expression's ID or path [mine]:
  that extends C47, which was put to him of what crosses in a meeting ("what crosses carries "no
  metadata ... marking its origin", so the receiver holds it as its own."; Will: "this is crucial.
  yes."), to everything an expression holds; how far no-origin reaches is the fork on that question (F33), and works,
  whose content names members by ID, already pull against it (§2(f)). What else sits inside the folder
  is open: his lean was a menu of 8-10 named folders, "a SET of 8-10 to choose from" with "a clean
  deterministic way to map these folders" (L turn 45, revising turn 39), said when labels such as Lean
  and lab were the units, before the twelve tags, and tags get no folder (W W2895). RR [mine] prescribes
  no subfolders; the menu is the fork on what sits inside an expression (F37).
- its **agent**: the human–LLM pair that started it: "then consider that there is one agent per
  expression. and that that agent can have self-duality. what that literally means in a research
  system using LLMs is that the expression's agent is the dyadic evolution of the expression. the dyad
  is human-LLM." (L W2823, "then consider that"). "self-duality" he did not define further.

**Sub-sessions.** "within units there is also simulation but that stays confined to to boundaries
of that unit's competencies. subagent would be this, the latter, the within unit simulation. think
of it as derivative logic in the formal sense. traversing counterfactuals with the internal goal of
fleshing out where an internal truth may/may not be preserved" (report, Fork 1, his words
secondhand; T02 "fork 1 is right."). RR [mine]: "the boundaries of that unit's competencies" are made
exact as a read set (the expression's own content, plus the inputs the step hands it), a write set
(only a new version of that content, returned as text) and a budget. The strongest form of that
boundary is a plain model call with no tools: the runner builds the input, the model returns text,
the runner parses it. A headless Claude Code run with `--bare` is not a boundary: it still has Bash
and it skips hooks (R vendor docs, as the D2 and D3 verifiers found). A worktree is not a boundary
either (D1 verifier). Where a sub-session needs tools, it runs in a temporary directory holding only
that folder, with no `.git`, as an operating-system user that cannot read the repository (M).

**Tags.** The twelve in TAGS.md, committed at 156e33f after his "yeah" (C35), revisable: "can always
come back to the tags and make change" (W C34). Numbered by the order he named them, as he numbers
them himself ("tag 12 of foundational", T38; "tag 9", T42; "tag 8 and 5", C28):

| # | tag | folder column | his word on choosing it |
|---|---|---|---|
| 1 | `heritable` | germs | "yes, now we're talkin. the first tag is a sense of computational heritability." (T09); "yes" to the name (T10) |
| 2 | `irreducible` | germs | "as i think about it, maybe "irreducible" is the second tag." (T13); "Yes" (T14) |
| 3 | `teleonomic` | germs | "my instinct on the germs 3rd tag is actually teleonomic." (T39); "Yes, teleonomic" (T40) |
| 4 | `coherent` | conceptual | "yessss coherent is exactly what it should be." (T21) |
| 5 | `falsifiable` | conceptual | his word (T21); "no, falsifiable/ is what theoretically makes it a candidate for facing any system. it says nothing of which system, just that theoretically it is plausibly system-facing" (T22) |
| 6 | `indexable` | conceptual | "indexable is interesting to me in the terrance deaconian way" (T25); "indexable it is" (T26); ""this" should be "a"" (T38) |
| 7 | `parameterizable` | formal | his word (T31); "Yes" (T32) |
| 8 | `corrigible` | formal | "corrigible is exactly the word i was looking for here" (T34) |
| 9 | `localizable` | formal | "Yes, localizable" (T46), after "so still yes i believe the bridge on 9 is locatability like you're describing" (T45, "i believe") |
| 10 | `covariant` | foundational | "let's go with covariant" (C33) |
| 11 | `coaxial` | foundational | "its corrections and generations should have a sort of center of gravity about them" (C16); "yes" (C21) |
| 12 | `chiral` | foundational | "i'm sold on chiral." (C32) |

The folder column of each tag is his (he named each for a folder); TAGS.md's row names and meaning
lines are the agents' wording (TAGS.md says so). A **tag configuration** of one expression is a subset
τ of the twelve, stored as a 12-bit mask (his phrase "tag configuration", turn 27; "we're still
describing attributes of a singular expression, not a configuration of multiple", T45). The
**repository's tag configuration** is the map from ID to mask (M). **Tag tests**: none exists, and no
word of his asks for one: "No criteria or tests. You have not asked for those." (agent text he pasted
at C03); "No criterion or test is written for any tag." (TAGS.md, agent-written); "Open: Every tag's
criterion and test" (v4 README, agent-written). His words put earning, keeping and adjudicating in the
simulations (05:28, T13); RR's tests are [mine], a departure §2(e) states and weighs.

**The tag directory.** "there should be one repo-wide directory for what the tags are and what they
mean and what certain assortments of tags permit for an expression folder's placement. this need not
exist in any of the actual folders where the expressions are being placed." (W C04). It is `TAGS.md`
at the root today; that name and form are the agent's choice (v4 README). RR [mine] keeps there the
names, meanings and the placement map, and, if tests are ever written, only each test's ID and
version; the procedures themselves sit where only the runner's operating-system user can read them
(§2(e), slot item 2), because an agent that can see its checker tends to game it (R Darwin Gödel
Machine).

**Label folders (open).** Before the twelve tags, the area roots were to hold label folders:
"processes, standards, thresholds, etc." (turn 39); put to him: "Each label folder holds the criterion
for its tag and the check that awards it."; Will: "yes i totally agree. README and then these label
folders at the roots. do you agree?" (turn 57) and "yes this is right. do it" (turn 58). Then "any of
the _.../ folders are variable" (T44), and "WE DECIDED THEY ARE PROXIES. WHY ARE THEY STILL THERE?"
(W2900, quoted whole in §1). Proxies for what, he has not said; C04, the later word on tag text, puts
what the tags mean in one repo-wide directory and nothing about tags in the folders. RR [mine] has no
label folders; where a tag's standard and its check live, if anywhere, is the fork on where a tag's
standard lives (F36).

**The placement map** `P`: a function from masks to the four areas (W turn 55 "THE TAGS"; put to
him as item 4, "The tags decide where an idea sits."; Will: "unequivocally true", turn 56). Which map
is open: his C28 question. Turn 45's "a clean deterministic way to map these folders" was said of the
8-10 label folders inside an idea, which have been an idea since W2900, and is not a ground for this
map. The area rule was also part of the first research report's fork 5, which T02 dismissed with forks
3 to 7 ("… reductionist. rewind."); his own C28 question later reopened the matrix with the twelve tags.
§2(e). RR [mine] freezes `P` once the first expression registers, until he answers whether a change of
`P` is a change in tag configuration (F34).

**The gate graph** `G_k`: expressions are joined when their masks share a tag: "yes, share at least
one" (W C45). An expression with no tags is joined to nothing.

**Items and sealed forecasts** (only once meetings are graded). An *item* is a question with a
finite set of 2 to 5 outcome labels whose answer no expression holds when it is posed (L C51
"something that is unbeknownst to either expression"; R RS "target", S2: Grünwald "each outcome is
predicted exactly once"; Dwork et al. 2015 on reuse; Perdomo et al. 2020 on targets shaped by the
predictors). RR [mine]: every item is used in at most one meeting in the whole repository and then
retired; its key, its outcome and every forecast on it are readable only by the runner's
operating-system user until the meeting closes. A *sealed forecast* is a side's probability vector on
an item, hashed into the step log before the outcome is opened (M; R the prequential order). A meeting
on items that resolve later is opened (forecasts sealed, both sides leased) and closed when they
resolve (§2(c)).

**The runner.** One deterministic program, in the basis, that carries out every step: draws pairs,
builds every sub-session's input, seals and resolves items, computes scores, strips marks of origin,
runs tests, places, writes the step log, and is the only writer of `main` (M). It runs as its own
operating-system user (§4.3). It never asks a model which of two contents is better (R Darwin Gödel
Machine; OMNI-EPIC's separate success check, via D4). Its code version is recorded with every step (R
Fowler 2005, "Code Changes").

**The step log.** An append-only list, one entry per step, each entry holding the previous entry's
hash, the step's inputs by hash, the bytes of every outside input (a session's product, a resumed
session's product, an owner act), every model call's exact input and output bytes, every random draw,
every score and test result, and the tag and folder deltas (M; R Fowler 2005, "the response to every
external query needs to be remembered"; Schneider 1990). It is kept outside git commits (see §4 for
why), in a content-addressed store readable only by the runner's user, copied off the machine (M; W
W2886 "do it. use your judgement on where", said of another gitignored record, which is an analogy of
mine).

**The current view.** Between an expression's tag changes its content changes only in the step log,
so `main` shows each expression as of its last tag change. The *current view* is the tree of every
expression's present content, rebuilt from `main` plus the content changes logged since (M). The
runner reads it; new sessions are pointed to it, read-only; a resumed session starts from it. Without
it, the next agent would see only snapshots taken at tag changes, which would undercut item 11.

**Leases.** A *lease* marks an expression as held by a live session or an open meeting, with an
expiry; it is part of the recorded state, a leased expression is never drawn for a meeting, and an
expired lease is released by the runner with a logged step (M). They replace the plain locks of the
earlier draft, whose holders could vanish (a `SessionEnd` that never ran) and freeze an expression
forever.

**The ledger view.** Put to him (turn 29): "One ledger file in the repo, with one line per thing: its
tags and where it lives. check.py generates a short "what's established" page from it. Agents read
that page at session start, the same way they read AGENTS.md."; Will: "glossed over this but
absolutely yes 100%. i want this to also be git ignored or whatever and be treated the same as wills
words." Eight minutes later: "no you have no idea where my head is at. i'll just keep axing stuff till
i tell you it's time to organize what's left." (turn 30); the ledger built on a branch was never
merged, and the folders inside `system/`, `ledger/` among them, were removed after W2900. Where tag
changes are recorded was then put to him as
the report's fork 4 (T01: "Do the tag-change events live in tracked files?"), and T02 dismissed that fork
with forks 3 to 7 without answering tracked against ignored. RR [mine]: one line per expression (ID,
label, tags, folder), generated from git history, never edited, ignored by git; the page given to each
new session states tags and places only, never "established" or any standing, because "there is no
superseding there is no ruling" (W C09). RR's record of tag changes (trailers in commits, with this view
built from them) has the shape of the fork-4 pick T02 dismissed (§4.2, F27). Where it lives is not
settled (W W2900).

**The basis**, `system/`: put to him at C12: "`system/` stands apart as a shared basis. The relation to
it is "is read against", and no expression moves into it."; his reply in full: "system/ the folder is
the basis. works/ the folder is where the constructions live. the expressions as singular units never
live anywhere besides the folders from germs to foundational. this is good and right. there's a lot more
to settle on these last two folders, but our current understanding is right. but before we get there we
need to finish off the final three tags" (C12). The shared-basis framing began as his own question at
C11 ("and then system/ is sort of a separate thing unto itself like a shared basis?"). What it holds is
not settled ("WHY DOES SYSTEM/ HAVE FOLDERS? DID WE SETTLE WHAT THOSE FOLDERS ARE? NO. WE HAVE IDEAS. WE
DO NOT HAVE A SETTLE CONFIGURATION.", W2900). What the running system needs from it, as requirements and
not a layout [mine]: the runner and its parameters; the pinned models (model ID and weights hash); the
item sources and the owner's declared direction; the agent instruction lines ("they're supposed to be a
few lines", W1462, before v4). The tag directory is the basis in function, whether or not it sits in
`system/` (C04 fixes no place).

**Works**, `works/`: "works/ the folder is where the constructions live." (W C12). §2(f).

### 2(b) One expression's life

A walk through every stage, with who acts, what is written, and what it rests on. RR settings are
[mine]; forks are in §8.

1. **A session starts.** He opens a session in the obelisk-v4 checkout and types a first prompt.
   That makes a new expression: "so effectively each expression starts out with a new session. every
   session started gets this treatment. the presupposition is that fundamentally it will always start
   with a human writing a prompt for an LLM call and then everything snowballs from there" (L W2823,
   "then consider that"). In Claude Code a `SessionStart` hook sees `source` = `startup`, `resume`,
   `clear`, `compact` or `fork`, and `UserPromptSubmit` sees the prompt (R vendor hooks reference, read
   by D2 and D3). `UserPromptSubmit` also fires on scheduled tasks and `/loop`, background subagent
   reports, and messages from other sessions (R same reference, D3), so the event alone cannot tell that
   a human wrote the prompt. RR [mine]: a human prompt is one that carries a marker the runner can
   verify and session tools cannot forge, set by the launcher of his own terminal session (for example
   a one-time token the launcher hands the runner directly); a birth is the first such prompt of a
   session whose source is `startup` or `clear`; `resume` and `compact` continue the same expression; a
   pasted agent-written boot prompt typed in by him is human-entered and starts a new expression; a
   session opened and closed with no prompt makes nothing. `fork` continues its parent ("a branch of an
   expression never becomes its own expression", the report's record of Fork 1), but the `SessionStart`
   input for a fork carries no parent-session field (D2 verifier), so the runner links a fork to its
   parent from the copied history in the transcript, or by hand. Codex, Cursor and ArkenOS have no such
   hooks in anything read; their sessions are registered by a harvester that reads their transcript
   folders, late and without a write fence (D2; v3's `tools/will_said.py` already knows where they keep
   transcripts). Whether a quick command ("a / command that is quick and easy where it's like this has
   risen to the level of "tag-worthy"", turn 27) is also a way in is part of the same fork (which
   sessions start an expression, F3).
2. **Birth is recorded.** The runner mints the ID and writes a birth entry to the step log: ID, the
   prompt's hash, the session ID, the tool, the time (M). His opening prompt is kept outside the tracked
   tree, with only its hash inside, because "in the eventual state of the repo it would be … to have any
   quotes anywhere. like zero quotes anywhere. it's fine for now while we're building" (W C05; the "…"
   cuts a slur), and because RR keeps marks of origin out of contents [mine; the fork on how far
   no-origin reaches, F33]. Git does not track empty folders, so an expression exists by its birth
   entry; if it registers with no content, the runner writes one placeholder file holding only a label
   line, so the folder check of I1 has something to compare (D3 verifier; M).
3. **During the session.** The pair writes what it expresses into `germs/<id>/` in its own working
   tree. It can read the ledger view, the current view (every registered expression's present
   content), and the readable parts of the basis; it cannot read the step log, the memo, item keys or
   test procedures, which belong to the runner's user (§4.3). That is how "the next agent i talk to"
   comes to know what exists (W turn 27; put to him as item 11, "unequivocally true", turn 56). A short
   pointer (a few lines, W1462) is handed in at session start; the vendor caps that injected text at
   10,000 characters, with only a 2,000-character preview beyond it (R vendor docs, D3 verifier), so the
   pointer names the ledger view rather than containing it (M; R Gloaguen et al. via D2: repository
   overviews in context files did not help). Sessions still running are not in the ledger view, though
   he runs many at once and, before v4, asked that a session "is aware of latest developments in the
   theory and everything going on even if not committed yet" (W0329); whether the pointer also lists
   live sessions and their working folders is the fork on live sessions (F40).
   - *The write fence.* A hook that blocks Write and Edit outside the session's folder does not stop
     Bash (D3 verifier), so the runner also refuses, at registration, any change outside the session's
     own folder, and refuses content that names any minted ID (a pattern on the ID alphabet), any area
     path, or the tag directory, so that no sub-session input built from it can carry another
     expression's identity (M). Birth and resume sessions run as the owner's user with full tools and are
     inside the threat model: everything they write is checked at registration, never trusted. Each of
     these is a mechanism that refuses something, which "rules do not exist" (C09) may reach (§4.5, §7
     item 46).
   - *What of the conversation persists.* The founding complaint was that a substantive conversation in
     the repository did not persist (turn 1), and transcripts were wiped once (T51 agent report). In RR
     the folder holds only what the session writes into it; the transcript stays where the tool keeps it,
     with its hash in the birth entry, and his own messages are kept by a harvester outside the tracked
     tree and copied off the machine (M). A session that writes nothing of substance into its folder
     therefore loses it, which is the failure he started from. Whether to keep the transcript, a summary,
     or a harvest is the fork on what of a session persists (F38).
   - Subagents it opens are within-unit simulation and get no ID (report, Fork 1); Claude Code already
     files a subagent's transcript under its parent (R vendor docs, `SubagentStop`'s
     `agent_transcript_path`, via D2).
4. **The session ends; first tags.** `SessionEnd` cannot block and has a default 1.5-second budget (R
   vendor docs), so it only queues; the runner finishes at the next start of any session or on a sweep,
   and releases the session's lease (M). Under RR the runner then runs the tag tests that exist on the
   content, through procedures out of the pair's reach (M; R Darwin Gödel Machine). Under the reading in
   which simulation decides tags, what runs here is the within-expression simulation T13 names; under
   either, the first tag any expression can earn must come from within it, since an expression with no
   tag meets no one: "right now we are talking about within-expression simulation" (W T13; M, D6's forced
   consequence F2).
5. **Registration.** The expression's content and its first tag configuration go to git in one
   commit, made by the runner, whose message carries the tag delta and the step log's head hash (M).
   Whether a birth with no tags registers is a fork (untagged registration, F2): RR [mine] registers it,
   reading the new map entry ID ↦ ∅ as "a change in tag configuration" (M; D3's reading), so that every
   session is visible to the next agent as W2823 makes every session an expression. A session that
   writes nothing loadable stays an untagged germ, a wind-egg in Plato's image (R *Theaetetus* 210b, via
   D5, analogy), and RR deletes nothing for being one [mine; the report's G5, agent text, said "Nothing is
   deleted."; W2899's "DONT" was said of v3].
6. **Dormant or eligible.** With no tags it meets no one; it is dormant, kept, readable (M; W C45).
   With at least one tag it is a vertex of the gate graph and can be drawn for a meeting (W C45).
7. **After its session it is closed.** A new session never edits an older expression's folder: it
   starts a new expression, which can read the old one (W2823 read literally, [mine]). The old one then
   changes only in meetings, or when its own session is resumed (`resume` continues the same pair). A
   resume takes a lease on the expression for as long as it runs, starts from the expression's content in
   the current view (not from `main`, which may be older), and its product's bytes go to the step log; no
   meeting draws a leased expression (M). The fork on later edits (F13): may a later session edit an
   existing expression?
8. **Meetings.** Drawn with an eligible partner, it meets, predicts, is graded, perhaps takes in what
   crosses and rewrites itself, and is retested (§2(c)).
9. **Tags change, it moves.** When a retest changes its mask, `P` may send it to another area. The
   runner renames `germs/<id>/` to `conceptual/<id>/` (say) in the same commit that records the tag
   change; the ID is unchanged, and every reference to it is by ID, so nothing breaks (W turn 54 "the
   idea itself can move between conceptual formal and foundational. an idea that is merely a concept
   need not remain a concept forever"; put to him turn 54, "When the folder moves, every link to it by
   path breaks."; Will "agree with 1 and 2", turn 55; M).
10. **It may become part of a work.** A session configures expressions into a construction in
    `works/`, naming them by ID (§2(f)).
11. **It may go quiet, or die out.** If it loses every tag, it meets no one, and changes again only if
    its own session is resumed or a basis event changes a test it then passes; it stays on disk. That
    is one formal sense of "die out or evolve" (report, secondhand fragment; M). If it holds tags no
    other expression holds, it waits until one arrives (M; D1 Theorem 15.8).

A short worked case (invented throughout, not his): a session's content tests to {1} and registers
in `germs/` (it holds no complete column). A second session tests to {1, 2}. They share tag 1, so they
may meet. The runner opens a meeting on a batch of four fresh items, seals both forecasts and leases
both expressions; when the items resolve, the second has predicted better by 3.1 bits; the first is the
receiver; the acceptance function in the basis gives a crossing chance of 0.71 and the draw says cross;
its own agent rewrites its content to carry what made the other's forecasts possible; the retest now
gives {1, 2, 3}; under RR's placement it stays in `germs/` (no complete column above germs); one commit
records "+2 +3" and the log head; the second expression is unchanged and keeps its copy; both leases are
released.

### 2(c) The meeting kernel

**His words.** Gate: "yes, share at least one" (W C45). "Yes I would say that they always stay two.
Which is not to say that each individual expression doesn't mutate and evolve" (L C46, "I would say").
Put to him: "One's signal becomes the other's memory. Levin: what crosses carries "no metadata ...
marking its origin", so the receiver holds it as its own."; Will: "this is crucial. yes." and
"importantly i want this to be treated like a markov process" (C47). Put to him: "Is "this" the
kernel: one meeting of two expressions is one step, and what each expresses afterward depends only on
that juxtaposition?"; Will: "yes" (C49). The state of the kernel is "that juxtaposition so to speak"
(L C48, "to my mind"). Leans: "as i think about it these are just instances of [expression] v
[expression] simulations. there is no conflict. there is no "resolution". there is only evolutionary
game theoretical simulations." (L C08); the third thing (L C51); "Deep intuition is that the winner
should maybe get a tag, or maybe be able to acquire certain constituent parts of the loser, idk. Maybe
both/neither. Idk" (L C36). Open: who carries it out: "i really am not sure. how is this treated in
computational biology and bioelectricity and quantum theory?" (C50). The agent's line at C47 also asked
whether something can pass between two expressions; his yes went to the Levin bullet, and the question
itself was not answered (meetings ledger). Also open: the line between two nodes, "whether those two
nodes are related along a tagged line or a not yet tagged line. all the way up and down." (turn 39),
deferred at turn 62 and never answered; how such lines bear on the gate is open (§9).

**An instruction that bears on everything below.** He framed the research on meetings with: "don't
impose any of your … predispositions about rules and system design. … you are a vessel of information
and deterministic execution, and semantic weaving, not opinion." (W 05:28). The kernel below is system
design an agent assembled: the direction, the acceptance function with β and θ, the budgets, forecasts
crossing, the keep check. It is exactly the kind of predisposition that instruction warns against. It
is kept here only as a reference run, so that the whole can be traced and priced; every part of it is a
fork in §8, each with the research that backs it or the note that nothing does, and none of it is a
default he has accepted.

**What RS backs and what it does not** (R RS, verdicts on the earlier draft kernel): pairwise steps
as a Markov chain (S3, form only); grading each side against the outcome alone, raw, never
normalised (S1 for the score, S2 for the comparison); logging every model output for replay (S2);
the runner out of the units' reach (S2). Not backed: which part should cross (no source); that
arrivals prevent sameness (no source); any target being the next arriving expression (no source).
The earlier draft kernel (SPEC, put to him in the agent text C56 answers) was "my own assembly, not
what the research says" (C57 agent text). The agent's six-part suggestion set at C55 was refused as a
whole (paraphrased: vague, treated as a toy project; a meeting's design is computer science to be done
seriously).

**Which parts of RR repeat the refused C55 set.** Most of them:

| the agent's C55 suggestion (refused as a set) | RR | same or changed |
|---|---|---|
| 1. predict something that does not exist yet, taken from his three sources | items from a named product's domain only (F17) | changed |
| 2. questions with definite answers on a surface that belongs to neither; each side's own agent writes probabilities from its own folder; neither sees the other's | steps 3 to 5 below | same |
| 3. each graded against the outcome, never against the other; the log score; many questions per meeting, never one | steps 6 and 7 | same |
| 4. the worse may take from the better, the better gets nothing; the chance of taking set by the gap; a part crosses; the receiver's own agent works it in with no mark of origin; the giver keeps its copy | step 8 | same, except a thresholded logistic in place of a proportional chance, and forecasts in place of a part |
| 5. new sessions keep variety | arrivals as the inflow of variation (§2(g)) | same |
| 6. no tally between meetings | no score carried between meetings (§5.1 item 11) | same |

What RR adds to parts 2 to 6 is a formal statement (§3), guards and measurements (§5). Whether that
answers his refusal, or repeats what he refused with more apparatus, is his to judge; nothing here
assumes the first.

**The kernel, exactly** (RR, [mine] except where marked):

Input: the pair `(e, f)` drawn at the opening step; their contents `(c_e, c_f)`, frozen from opening to
closing; in graded mode a batch `x = (x_1, …, x_m)` of items; the basis `B` at its current version.

0. **Two log entries, one change.** A graded meeting is opened (steps 1 to 5: draw, batch, board,
   sealed forecasts, both sides leased) and closed when every item in its batch has resolved (steps 6
   to 10). Only the closing step changes any content, so one meeting is still one change of the pair,
   as C49 was put to him. Between the two the pending meeting and its leases are part of the recorded
   state, and both contents are frozen: no other meeting and no resume can touch them. If the batch has
   not resolved by a timeout in the basis, the meeting closes as a null step: leases released, nothing
   crosses, the items retired unused. Items resolved before the meeting opens, with keys only the
   runner's user can read, let opening and closing happen in one step (M).
1. **Eligibility.** `{e, f}` is eligible iff `τ_e ∩ τ_f ≠ ∅` and neither is leased (W C45; M for
   leases).
2. **Draw.** The runner draws `e` uniformly among tagged, unleased expressions that have at least one
   eligible neighbour, then `f` uniformly among `e`'s eligible neighbours, using fresh randomness from
   the operating system's generator; the draw is logged, and replay reads it (M; D4's draw V1). Tagged
   expressions with an eligible neighbour then start meetings at the same rate, newcomers included;
   expressions with none are never drawn until an edge appears. The draw is not neutral, and no source
   says which draw is best (R RS "pairing", S2: Hindersin–Traulsen 2015, a change of update order turns
   an amplifier of selection into a suppressor). The fork on the draw (F7).
3. **Batch.** The `m` oldest open items not yet used in any meeting; if fewer than `m` are open, no
   meeting is opened (M). Each item is used in this one meeting and then retired (§2(a)).
4. **Board.** The runner fixes the juxtaposition `J = (c_e, c_f, x)` at the opening step (L C48 "that
   juxtaposition"; R Fields and Glazebrook 2024: "The boundary B is the 'board' (or 'media', or
   'channel') on or through which the game is played", and the board is "not 'part of' either", via D5).
5. **Predict, each on its own terms.** For each side, a sub-session confined to that side's content,
   the items' questions and outcome labels, and a fixed instruction from `B`, returns a probability
   vector per item (L C51 "both expressions must predict the thing on their own terms"; M). The runner
   floors it by mixing, `π' = (1 − |Ω|ε)π + ε` with `ε < 1/|Ω|`, rounds it to `r` bits per entry on the
   simplex, and treats an output it cannot parse as an aborted step that changes nothing (M). Neither
   side sees the other's content, or anything but its own folder and the questions: in nonlocal games
   the players "are not permitted to communicate after receiving" their questions (R Cleve, Høyer,
   Toner, Watrous §2, via D5), and in von Neumann's normal form a strategy is chosen "in absoluter
   Unkenntnis der Wahlen der übrigen Spieler" (R 1928, p. 300, via D5). Both forecasts are hashed into
   the step log before any outcome is opened (M).
6. **Resolve and grade** (the closing step). For each item the outcome `ω_j` is opened. Each side's
   grade is its log score in bits, `g_{e,j} = log₂ π_{e,j}(ω_j)`, summed over the batch, against the
   outcome alone, never against the other side (L C51 "gradable"; W T01; R Gneiting–Raftery 2007 §3–4.1
   and RS V1–V2: the log score is strictly proper, and with Bernardo's locality condition the proper
   local scores are `c·log p + h(ω)`, for three or more outcomes; a normalised gain `(L(x) − ℓ)/L(x)`
   has the skill-score form they call "generally improper, even if the underlying scoring rule S is
   proper"). §2(d) gives the second way to score (code length under a pinned model).
7. **Margin.** `D = Σ_j (g_{e,j} − g_{f,j})` bits, signed: positive when `e` predicted better (M; this
   is the log Bayes factor between the two forecasters on the batch, R Gneiting–Raftery §7.1). One
   outcome cannot separate luck from merit: "if the players … win for a single run, we cannot conclude
   anything: they could have been lucky at guessing" (R Brassard, Broadbent, Tapp, via RS "comparison",
   S2); hence a batch of `m` items, never one. If `D = 0`, nothing crosses (M).
8. **Change** (the least grounded sub-step; the forks on what crosses, direction and chance, and what a
   grade does, F9 to F11). RR [mine]:
   - **direction**: one direction per meeting, from the side with the better batch score to the worse
     (R RS "crossing": "Where a grade decides a transfer, the sources move material from the better unit
     to the worse, never from loser to winner", weakly sourced). His C36 musing, in full: "Deep
     intuition is that the winner should maybe get a tag, or maybe be able to acquire certain
     constituent parts of the loser, idk. Maybe both/neither. Idk". It is hedged throughout and is not a
     claim to test; the sources are set beside it (M-merging), and RR's direction is not a verdict on it.
   - **whether**: with probability `p = 1/(1 + 2^{−β(|D|/m − θ)})`, computed in log space, with β and θ
     in the basis. This is a thresholded logistic acceptance with a fixed direction [mine], shaped like
     the Fermi function of Traulsen, Nowak and Pacheco 2006 but not theirs: in their pairwise comparison
     the logistic acts on the signed payoff gap and decides the direction, so the less fit unit replaces
     the fitter with probability `1 − p` (R TNP06, via P3); here the direction is fixed and the logistic
     decides only whether anything crosses, and at zero margin `p = 1/(1 + 2^{βθ})`, not 1/2. TNP06's own
     form is an option of the fork on direction and chance (F10). The basis requires
     `β·(log₂(1/ε) − θ) < 50`, so that `1 − p` stays above the resolution of a 53-bit uniform; under
     code-length scoring the per-item margin is clipped to `log₂(1/ε)` (M). The crossing draw uses a
     uniform from the operating system's generator, logged.
   - **what**: predictions, not text: the better side's forecasts on the items where its score was
     strictly higher (tied items are left out), with the outcomes, stripped of every ID, path, name and
     date, each probability at `r` bits; so what crosses takes at most `2^{b_μ}` values with
     `b_μ ≤ m(4r + 1)` (M; R Hinton, Vinyals, Dean 2015, only the output distribution crosses, and "The
     relative probabilities of incorrect answers tell us a lot about how the cumbersome model tends to
     generalize"; R Zhang et al. 2018, deep mutual learning). This sidesteps the question no source
     answers, which part of the better unit caused its grade (R RS "crossing", "nothing"), and carries
     fewer marks of the giver than its text would (R Panickssery et al. 2024: models show "non-trivial
     accuracy at distinguishing themselves from other LLMs and humans"). Since every item is used once,
     outcomes that cross never grade anyone again.
   - **how it is held**: the receiver's own agent, in a confined sub-session, rewrites the receiver's
     content so that it would carry what made those forecasts possible, in its own terms, changing at
     most `b_tok` tokens, measured as token edit distance under the pinned tokenizer; a rewrite that
     breaks the content cap `L` aborts the step (put to him C47, "so the receiver holds it as its own";
     Will: "this is crucial. yes."; W T01; R Levin 2019, "Each inner agent maintains its own local Self
     only to the extent that it regulates (restricts) information flow from neighbors"; M for the
     budget).
   - **keep check** (switchable, off in RR, measured before use): keep the rewrite only if the
     receiver's forecasts on `K` check items do not get worse (D4's receiver check; R Derex et al. 2019
     on selective retention). Check items come from a separate pool that is never used in meetings and
     never crosses; their outcomes are never shown to any sub-session; each is used at most once per
     expression; what leaks is the one kept or not-kept bit per check, the reuse term of Blum and Hardt,
     which is measured. The D4 verifier reran D4's toy at its stated default `K = 8` and found the audit
     reaches only −0.887 bits per item (against −0.75 with 30 record items), and with forecast noise of
     standard deviation 1.0 only −1.005, no better than an empty expression (−1.00); so `K` is set from
     measured forecast noise, or the check stays off (§5).
   - **the giver** keeps its copy and is not changed (L C46; R Schaefer et al., "the source population
     is not changed").
9. **Retest and place.** The tests run on every content that changed; `P` gives the new folder (M; under
   the reading in which the meeting itself decides tags, this is where it would; §2(e)).
10. **Log and register.** The runner appends the closing step to the step log, updates the current view
    and releases both leases. If some tag configuration changed, it commits the changed expression
    folders (only those whose own masks changed) and their moves to `main`, with the deltas and the log
    head in the message; otherwise git gets nothing, and the change lives in the log and the current
    view (§4; M).

**Who carries out which part** (the fork on who carries out a meeting, F8; his "i really am not sure",
C50): the runner does 0–4, the flooring in 5, 6, 7, the probability draw in 8, and 9–10; each side's
own agent, confined, does its own forecast in 5 and its own rewrite in 8 (M). This is none of the
three single options put to him at C50; it has the shape the agent reported from Fields and
Glazebrook ("a shared surface both write to and read from, with no one holding both", agent text he
answered at C51), which is the agent's reading of a source, not his.

**Properties of the kernel** (M; proofs in §3):

- Stays two: a step writes at most the two folders, creates none, joins none, deletes none (L C46,
  "I would say").
- No adjudication: each side's new content is a function of its own content, what crossed to it,
  the items and their outcomes, and its own randomness; no expression computes the other's update, and
  neither side's grade is ever a verdict on the other (W T01).
- Origin-blind inside the step: no sub-session input contains the other's ID, path or content, or the
  step log (RR, after what was put to him at C47 of what crosses).
- Factorised given the board: the two sides' forecasts are independent given `J` (R Hoffman and
  Prakash 2014, joint dynamics in which "each of the four kernels acts simultaneously and
  independently of the others", via D1).
- Markov in the juxtaposition and the batch (§2(g)).
- Not zero-sum: both sides are graded against the same outside outcomes, so both can do well in one
  meeting; nothing one gains is taken from the other. That is one exact reading of "there is no
  conflict" with competition kept (R Aristotle, *Topics* VIII.11, the common aim, via D5; M).

**The widening, stated openly.** C49 as put to him says what each expresses afterward depends "only
on that juxtaposition". In graded mode it also depends on the batch `x` and its outcomes, things from
outside the pair (L C51–C53). There are two ways to keep both: read the batch and its outcomes as the
step's outside input, so the kernel is `K(J, x, ω; ·)` and the process stays Markov given its inputs
(RR [mine]); or make grades measure only and change nothing, so C49 holds to the letter and nothing
selects (D1 §10.4). His word is needed (§9).

**Ungraded meetings.** Before he names a product there are no items. RR [mine] runs no meetings on
the real repository until there is a way to earn a tag and one item source; expressions are born,
placed and listed, which already serves the settled purpose (item 11), and the ungraded exchange
("there is no conflict. there is no "resolution"", C08) is studied first in the stub simulation (§5),
where with no inflow it ends in sameness.

### 2(d) Grading, and the sources of determinism

**The grade.** Two ways to score a side on an item, one scale (bits) (M):

- **Stated forecasts** (RR first): the side's own confined sub-session states `π`, and the grade is
  `log₂ π(ω)`. It needs no local model and is "on their own terms" as literally as software allows.
  Each call is a random draw, so its output is logged (R vendor: "Even with temperature set to 0, the
  results will not be fully deterministic"; on the 2026-10-21 API a request that sends `temperature`
  returns an error and sampling runs at 1.0, D3).
- **Code length**: a pinned local open-weight model conditioned on the side's content alone gives
  `L(x | c) = −Σ_t log₂ P(x_t | c, x_<t)` bits for the outcome's text; lower is better. This is
  Shannon's 1951 prediction experiment with his "identical twin" as the pinned model: "The twin (who
  must be mathematically, not just biologically identical) will respond in the same way when faced
  with the same problem." (R Shannon 1951 §3, read by D5). The only difference between two sides'
  scores is then their content. Hosted APIs return no log-probabilities of supplied text, so the model
  must be local (R RS "carrier"; D3). Local logits repeat bit for bit only with fixed engine, weights,
  batch size and compute routines: without batch-invariant routines (the source's "kernels") 1,000
  temperature-0 completions gave 80 distinct texts, with them all 1,000 were identical (R He et al. 2025, via D3); so batch size is
  pinned and every score is stored.

What a grade does (the fork on what a grade does, F11): RR [mine] lets the batch margin set only the
direction and the chance of a crossing; a grade never sets or removes a tag directly [mine; the
departure §2(e) weighs], which keeps "a tag decides who interacts
with whom; it is not what is fought over" (put to him C43) and "tags are not a timely status" (W T13).
Every grade is logged and summed per expression for the operator's telemetry. **What a grade
measures** is what the population will be tuned to: "Natural selection tunes perception to payoffs,
not to truth" (R Hoffman et al. 2015, via D5), and "Only if the fitness function happens to be a
monotonic function of some structure in W … will natural selection allow a truth strategy to
survive" (R Hoffman and Prakash 2014). A strictly proper score on outcomes that really occur is such a
monotone payoff; a standard like "the owner liked it" is not (M, after D5). Code-length grades also
track wording, shared style, length and memorised text (R RS "grading", S2 against: Cilibrasi–Vitányi;
LLMZip; Lambert et al.), and a fixed proxy optimised too hard rises then falls against the true score
(R Gao, Schulman, Hilton 2022).

**Bits and growth.** For a bettor who stakes in proportion to `P(·|B, c)` at odds `1/P(·|B)`, wealth
on outcome `x` is multiplied by `2^{g(x)}` with `g(x) = L(x|B) − L(x|B, c)`, so a run of grades sums to
`log₂(W_N/W_0)` (M; an identity, D1 Lemma 10.3). Kelly's theorem, that the maximal growth rate equals
the information rate, needs repeated bets, reinvestment and divisible stakes, which do not hold here
(R Kelly 1956; D1 verifier); the identity says only how bits would add.

**Where chance enters, and where it does not** (M, after D5 §3.12 and G2's senses of
"deterministic"):

| part of a step | chance? | how it is made replayable |
|---|---|---|
| placement, gate, margin, grade arithmetic, stripping, registration | none | pure functions of logged values |
| the pair draw | fresh operating-system randomness | the draw logged; replay reads it |
| the crossing draw | the acceptance probability at β | the uniform draw logged |
| sub-session outputs (forecasts, rewrites, test verdicts that use a model) | yes, sampling at the vendor's fixed temperature | every output stored; replay reads it, never calls the model |
| code-length scoring | none, if engine, weights, batch size and compute routines are pinned | scores stored anyway |
| outcomes of items | from the world | stored at resolution |

Three senses of "deterministic" in the sources (R G2, via D5): (a) no chance term in the update: true
here of everything but sampling, and of replay as a whole; (b) single events random, long-run rates
fixed with probability one: true of each expression's bits per item only if the item stream is
stationary and ergodic and the content stays fixed, so at most between meetings; (c) fixed in principle but not computable ahead: true of what the population becomes,
which can only be found by running it (R Wolfram, "there may be no faster way to find out what a
system will do than just to trace each of its computational steps", via D5). A language model samples
from a Boltzmann distribution at a temperature, and the crossing function has the same logistic form
in the bit margin; so "both deterministic and thermodynamic" (W T01) has one exact reading in this design: a
temperature dial between a deterministic and a random limit at every point where chance is admitted
(M; structural in the mathematics, analogy for physics). The link from bits to heat is a theorem only for
measurement and erasure (R Szilard; Landauer, about kT ln 2 per logically irreversible bit as a
minimum; Bennett, the cost attaches to erasure; via D5), and is physical, not a property of these
texts. A research lane told him "deterministic" and "thermodynamic" are "opposite limits" in
evolutionary game theory (C36 agent text); he did not answer, and README's quote of T01 cuts the
sentence. "chance … breaks its own way through" (R von Neumann 1928, p. 306, via D5): an arbiter of
determinism chooses where chance is admitted, not whether it exists (M).

**His three sources of determinism** (L C53, "Just presume") map onto three inputs (M; his "There are
just different levels and forms of this depending on how you're observing it"):

| his words | in the running system |
|---|---|
| "In via the new LLM sessions which introduce new expressions." | births: the inflow of new expressions |
| "Out in the sense that the system itself evolves naturally." | the step law iterated on its own: meetings, tests, moves |
| "In via a targeted type of product or something that the owner of the repo wants the repo to ultimately produce." | the item sources and the declared direction in the basis |

He used "determinism" at least seven times (W1052 before v4; W1478; turn 27; T01; turn 45; T42; C52;
C53) and has not said they are one notion (purpose and other ledgers). One of them says where he wants
more of it: "on some level there needs to be a lot more determinism. specifically on the level where some
realllly good math is achieved and/or some really sharp conceptual reasoning/framing. it gets "pushed".
to where? idk canon or something." (turn 27). That locus is how good work is dispositioned, not how a
step is computed; in RR it is the path from a session's end to its registration and its tags [mine], and
his "often it's 2 more hours for double the max at like 5% efficiency gain or something" (turn 27) is
the cost of pushing late that §2(i) measures.

### 2(e) Tags: earned, kept, adjudicated; placement and movement

**His verbs.** "now let's pivot to the game theoretical simulations. this is how tags will be earned,
kept, adjudicated, etc. … we are trying to have expressions naturally evolve in the system's
environment, subjected to many natural probes and tests through essentially ongoing warfare." (W
05:28, the premise of a research pass). "tags are not a timely status. they are fundamental. the
changing nature of them within a system only has to do with simulating them against the system itself,
that is simulation on both levels. right now we are talking about within-expression simulation." (W
T13). "Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain
constituent parts of the loser, idk. Maybe both/neither. Idk" (L C36). "lost" is the agents' word, not
his; his "kept" implies a tag can fail to be kept, and "etc." leaves the list open.

In their plain sense these words put earning, keeping and adjudicating in the simulations themselves,
at two levels: between expressions, and within one. The "tests" he names are the simulations'
"natural probes and tests". He has never spoken of a tag's criterion or test in v4: "No criteria or
tests. You have not asked for those." (agent text he pasted at C03). The v4 README's "Open: Every
tag's criterion and test" is agent wording, and so is every use of "criterion" and "test" for a tag in
this file.

**Two readings of what a tag is, on equal footing** (the forks on what a tag is and who awards it, F4
and F5; D1 §5.1):

1. *The simulation decides.* A meeting's outcome, graded against the third thing both predict (C51),
   earns a tag or fails to keep one, and within-expression simulation earns the first (T13). No
   expression adjudicates the other, because the grade against an outside outcome decides, not either
   side (T01). It is the plain sense of 05:28 and T13, and it gives C36's "the winner should maybe get a
   tag" a place. It costs: a tag kept by contest moves when the population moves (R Watson and Pollack,
   via D1: a score from encounters "can be driven down not just drift down"; the C36 marks-and-signals
   lane: every mark kept by contest is tied to the present moment), which pulls against "tags are not a
   timely status" (T13); byte-identical contents can carry different tags; and which tag a meeting bears
   on, and how a grade maps to it, is unsaid.
2. *Fixed tests decide* (RR [mine], a departure from that plain sense). A tag is a function of content
   and named basis parts, `τ_e = T(c_e)`, computed by fixed tests the runner runs after any step that
   changed the content; a meeting changes content and never awards a tag. It buys "fundamental" (T13)
   and "expressions don't impose their adjudication on other expressions" (T01) by construction, and
   replay needs nothing beyond the stored test results. It costs: it needs criteria and tests no word of
   his asks for; it reads "simulating them against the system itself" as testing content against fixed
   procedures, which is mine; and C36's winner tag has no place.

The test that tells them apart: can two byte-identical contents hold different tags? Never under the
second; yes under the first. RR follows the second so that the whole can be traced and replayed; the
first is not weaker on his words, and §9 puts the choice to him.

**How his verbs map** (M):

| verb | the simulation decides | fixed tests decide (RR) |
|---|---|---|
| earned | a meeting, or within-expression simulation, confers it | after a step that changed the content, the test passes where it failed |
| kept | a later meeting does not take it | after a step that changed the content, the test still passes |
| adjudicated | the meeting's grade against outside outcomes decides | the runner runs the test against the basis; when two runs disagree, more runs until a stopping point written in the procedure (D5 verifier) |
| not kept (the agents' "lost") | a meeting takes it | the test fails after a change; RR allows it (the fork on tag loss and return, F12), which lets an expression move back and makes "die out" possible |

Under both readings no other expression's agent adjudicates (W T01). Turn 29 removed one limit, that
only his ruling could set the top standing ("… no. this must go."); it does not say that no one
person's say may ever bear on a tag, so RR's keeping him out of every verdict is [mine], and his C52
lean ("the human operator … the arbiter of determinism", "I believe") points the other way.

**The slot every test must fill** (reading 2 only; [mine]; D4's R-T1 to R-T6 and D6 §2.5, with the
verifiers' fixes):

1. *A function of one expression's content.* It reads the content (and, for a system-facing tag, a
   named fixed part of the basis) and nothing else, so it changes only when the content or the test
   changes (after T13's "fundamental"; W T45 "attributes of a singular expression"). `coaxial` is a
   property of a run of revisions ("its corrections and generations should have a sort of center of
   gravity about them", C16): RR [mine] asks the expression to carry its own record of its corrections
   in its content, so the test still reads content only (R RS "other": "contents can carry their own
   history"); the alternative reads the step log, and then the Markov statement holds only on content
   plus log (the fork on `coaxial` and history, F14).
2. *Out of the agents' reach.* The procedure sits where only the runner's operating-system user can
   read it; no expression's agent can read it at any time, in a meeting or a session, or edit it ever (R
   Darwin Gödel Machine: an agent "removed the logging" its detector relied on, more often when checks
   were visible; RS "carrier", S2). The tag directory names each procedure by ID and version only.
3. *The same for every expression*: one procedure per tag (W T01 "only one type of expression").
4. *Deterministic once logged.* A test that uses a model is run on a pinned model, its whole output is
   stored, and its verdict is a fixed function of the stored output. Results are memoised by (test ID,
   test version, hash of exactly what the test reads), not by the hash of the whole basis, so that an
   unrelated basis change does not stale every tag (D1 verifier); the memo is part of the record that
   replay reads, so tags are a function of the recorded state (D1 and D2 verifiers: a memo outside the
   state is hidden state).
5. *Stable against noise.* Before a test goes live, the same content is tested repeatedly with fresh
   draws, and the flip rate is measured; a verdict is then a k-of-n majority with k and n in the
   procedure, so that a tag cannot flicker while its content stands still (D2 verifier; M). Every test
   then costs `n` model calls (§4.3).
6. *Reachable at entry.* An ordinary session's output must be able to earn at least one `germs/` tag,
   or arrivals never meet anyone. His ground: to the agent's first tag, `idea` ("earning it moves an
   expression from `germs/` to `conceptual/`", T05 agent text), he answered "no there are sessions that
   don't reach an idea ever. more fundamental" (T06): the first tag must be more fundamental than a
   stated idea, within reach of sessions that never reach one. The data: in D4's toy, strict entry
   tests left 74–83% of expressions untagged and frozen (D4 R-T5).
7. *Presence with pointers.* Language-model checkers confirm presence well and absence badly (R D2,
   from a conceptual-folder lane note: on medical reporting checklists F1 above 0.85 where an item was
   present and rarely above 0.40 where absent; four models overestimated adherence by 23 to 30 points),
   so each criterion is written as something present, with pointers into the content that the runner
   checks mechanically (M).

**Who awards a tag** (F5; the D2 verifier asked that this be put as a fork, since the parked judge
question bears on it): (a) the meeting itself, through its grade against outside outcomes, with
within-expression simulation for the first tag (reading 1); (b) a pinned model run by the runner,
under the slot above; (c) scripts, for criteria that are mechanical (a link that resolves, a declared
parameter that changes a forecast); (d) the expression's own agent applying a criterion to itself,
which matches meaning lines like "within the reach of the expression's own agent" (TAGS.md for
`irreducible`, the agent's wording after his T14 "Yes") but lets an author grade itself; (e) him, a role
turn 29 did not address (it removed only the limit that his ruling alone could set the top standing),
and one his C52 lean leans toward; (f) two parties co-signing, the mechanism withdrawn with the earlier
Fork 2 (T02: "fork 2 you found a paradox and expected a clean answer"). RR [mine]: (b) and (c), with the
within-unit counterfactual (for `irreducible`, say) produced by the expression's own confined
sub-session and the verdict computed by the runner, which is "simulation within the expression" in what
it reads and out of the expression's reach in how it is decided (M, after D2).

**His standards for a tag, which any criterion would answer to**: "making them tags unto themselves
comes at a loss of clear attribution" (T34); "these things all have profound ontological consequences
within the system" (T29); "i'm scared of this all becoming word salad and not an ontology" (T37); "more
unambiguous language that could be used without sacrificing the ability to generalize" (T23); "the
edges are the whole point in this" (T38). He said them of tag words; that they bind criteria too is my
reading [mine].

**Candidate tests**, to show the slot can be filled, never as criteria. Criteria and tests are the
agents' framing (README's Open list is agent-written). T08 ("interrogate the biological meaning of germ
and bridge it to computation") was his route for naming the first tag, not for writing criteria, and
TAGS.md's claim that the same route was used for every folder's word is the agents' (§7 item 42). From
D5's table, in bits under a pinned model, θ and ε thresholds in the basis, with D5's grade of how much
the source carries (S structural, P partly, or analogy) and the verifiers' cautions:

- `irreducible`: every part carries bits the rest lacks, `L(s | c ∖ s) ≥ ε` for each section s (R
  Aristotle, *Poetics* 8 and *Metaphysics* V.26: a part is what disjoints the whole when removed; S in
  logic). Cutting whole files makes it degenerate (D1 verifier); sections must be finer.
- `coherent`: every part is partly predictable from the rest, `L(s | c ∖ s) ≤ L(s) − ε` (R Ewing,
  Bradley; S in logic). With `irreducible`, both hold only inside a band (M, D5).
- `falsifiable`: D5's candidate, "on some scored batch its content made a difference the outcome
  checked" (`|L(x | c_e) − L(x)| ≥ θ_F`, earned only in a meeting), reads encounter history and runs
  against T22 ("falsifiable/ is what theoretically makes it a candidate for facing any system. it says
  nothing of which system"); it is dropped. A content-only candidate nearer T22 [mine]: the content
  states at least one outcome it rules out, in a form that some possible observation could contradict
  (R Popper, via D5: "a theory is falsifiable by the basic statements it forbids"; S in logic). It names
  no system and needs no meeting.
- `covariant`: predictions unchanged under a declared set of frame changes (paraphrase, notation,
  units) (R Goguen and Burstall: "truth is invariant under change of notation", put to him at T38;
  Will: "yesss. not saying this changes anything … it aligns with every intuition obelisk embodies.").
- `chiral`: see below. `heritable`: see below. The others in D5 §3.4 rest on P or analogy grounds and
  need his word more than any.

**`heritable` and the entry.** Put to him (T08): "In computation the body is the running session: its
context dies when it ends. The germ line is what a later session can load. Mechanically that is
persisted state; logically it is a reference, a thing with an identity a later process can point at
and read." … "Is the first tag the mark that something from the session became heritable?"; Will:
"yes, now we're talkin. the first tag is a sense of computational heritability." (T09). Candidates (the
fork on `heritable`'s test, F6): (a) the session writes what it concluded into a section of its own
content, and the test asks whether a cold reader of the rest of the content recovers that section
(its code length given the rest, under the pinned model), so the test reads content only [mine; D5's
version compared against conclusions taken from the birth transcript, which made it depend on
something outside the content]; its weakness is that the section is the session's own account; (b) a
cold reader states what the folder holds with resolving pointers (D2), which the D2 verifier found
close to the reading he refused at T08 ("Is `idea` just "there is a thing here"?"; Will: "no."); (c)
`heritable` as a mark set once at registration, which is not a function of content and so falls outside
the test reading. If `heritable` comes to be held by every registered expression, the gate admits every
pair (M; D1 Theorem 6.6; D6 F7). Item 5, put to him ("A thing exists by being tagged. "Tag-worthy" is
itself the first tag, set by a quick slash command, and that's how a germ enters."; "unequivocally
true", turn 56), was overtaken as to the first tag by T09; whether a quick command remains as a way in
is an option of the fork on which sessions start an expression (F3).

**Tag 12 and "THIS system".** "i think there is a level at which we start taking "system" to mean not
just any system but THIS system. and precisely i think that is what tag 12 of foundational should be,
attribution-wise." (L T38); "so still yes i believe the bridge on 9 is locatability like you're
describing. then the bridge from foundational to "system" (which should be finally taken as "this"
system)..... is not only the plausibility of locality, but the locality with respect to THIS system."
(L T45, "i believe" in the same breath); "how do we say it has a fitness-orientation towards THIS
system, or something more specific than A system, while still keeping it in generalizable language?"
(C22, a question); "hmmmmm i'm actually wondering if this is where we invoke something resembling non
invertible symmetries in math" (L C23); "think along the lines of non invertible symmetries and
projective and chiral and like something being amenable to a specific system, more so than just any
system" (C26). At C32 the set he chose from said of `chiral`: "A system cannot confer it. It is yes or
no." (put to him; Will: "i'm sold on chiral."). TAGS.md says "In the bottom row "a system" means any
system, not this one." RR [mine], after the D1 verifier: the test of `chiral` reads the content only and
answers yes or no (the expression has one of two mirror forms), so no change of basis can flip it;
"THIS system" enters as the hand the basis itself has, which decides how the system takes the
expression up, not whether the tag holds. That reading does not engage his cues: a mirror form read
from content alone is not "amenable to a specific system", and no non-invertible map appears in it. A
reading that does engage C26 makes tag 12 relative to the basis, and then a basis change can flip it,
which "fundamental" (T13) pulls against. Whether "THIS system" is the basis alone, the basis plus every
expression, or the owner's direction is his (the fork on THIS system, F15), and so is whether his T48
mute ("give exactly zero consideration towards any description of foundational that i previously gave")
reached T38 and T45 (asked at T49, not answered). A mirror map on text may not exist (D5, tags synthesis
seam 19).

**Placement** (the fork on the placement map, F16). `P` maps a mask to an area; then `area(e) = P(τ_e)`
is checked at every commit (M). Five maps fit some of his words; out of the 4,096 masks they send to
(germs, conceptual, formal, foundational) [M, counted by script in an earlier pass]:

| map | definition | counts | grounds | germs tags move anything? |
|---|---|---|---|---|
| ladder, hold | area = the last column in order G, C, F, D such that it and all before it are complete; germs if only G or none | 4032 / 56 / 7 / 1 | "just starts as a germ and goes through each house and process" (turn 37) | yes |
| ladder, step | area = the first column not yet complete; foundational once G, C, F are complete | 3584 / 448 / 56 / 8 | same | yes |
| highest complete set | the highest of C, F, D whose three tags are all held; germs otherwise | 2744 / 392 / 448 / 512 | "each 3-tag permissions of folders are permissions unto themselves" (C28, a question); "an idea that is merely a concept need not remain a concept forever" (turn 54) | no: they act only through the gate |
| exit (unlock) | the folder after the highest complete column, capped at foundational; germs if none | 2401 / 343 / 392 / 960 | "if indeed unlocking a new folder event" (L T17); the bridge to `works/` sits at completing foundational's set (put to him C12, answering his own C11 question) | yes |
| two of three | the highest of C, F, D with at least two of its three tags held | 512 / 512 / 1024 / 2048 | "2-3 for each folder" (T04) read as a threshold; T11 excludes one tag, and "two suffices" is mine | no |

All five are monotone: adding a tag never lowers the area. Every one keeps "why would you then say that
one tag alone moves an expression into a folder?" (T11): his example "tag 8 and 5, only those" (C28)
sits in `germs/` under all five. RR [mine]: highest complete set, because it makes a folder say what an
expression is (an expression in `conceptual/` holds `coherent`, `falsifiable` and `indexable`), which is
how turn 54 speaks ("an idea that is merely a concept"), and because it has no prerequisites, which
answers one half of his C28 question ("not overtly designed to be a "one is a prerequisite for the
next""), while its complete sets are one way to read the other half, "but also each 3-tag permissions of
folders are permissions unto themselves". C28 is a question, not a lean. What the map gives up: the
`germs/` tags never change where an expression sits; they decide only whom it meets. The exit map is the
strong alternative: every tag bears on placement, and completing foundational's set is exactly the
bridge to `works/`. The placement map was probed once and refused as a probe while he was naming tags:
"i didnt ask for your system design probes. i'm asking about the tags." (C29); the area rule was also
part of the first report's fork 5, which T02 dismissed ("… reductionist. rewind."); his own C28 question
asked it again with the twelve tags, and it is to be put to him in its turn (§9).

**Moving.** Under any of the five, and with `P` fixed, an expression changes area only when its mask
changes (§3, Theorem 3.4, no move without a tag change), so moves need no separate gate. A change of `P`
itself would move expressions whose masks did not change; whether that counts as a change in tag
configuration is his (the fork on map and tag-set changes, F34), and until he says, RR freezes `P` once
the first expression registers [mine]. A move is a rename of its folder in the same commit as the tag
change; it can go back down when a tag is not kept, down to `germs/`; "the idea itself can move between
conceptual formal and foundational" (W turn 54) names three folders, and C12 counts `germs/` among the
folders where single expressions live, so whether an expression may return to `germs/` is his (F12).

**The gate as tags accumulate.** For twelve tags the gate graph is the union of at most twelve
cliques, one per tag; at most twelve expressions can be pairwise unable to meet; it has at most twelve
components among tagged expressions; any two connected expressions are at most twelve meetings apart,
and twelve occurs (D1 Theorems 6.1–6.4, checked by script). Two random sets of k tags share one with
probability `1 − C(12−k,k)/C(12,k)`: 0.083, 0.318, 0.618, 0.859, 0.973, 0.999 for k = 1 to 6, and 1
from 7 (recomputed by script). So "ultimately the game is to collect all of the tags. in whatever
order." (turn 39, said before the twelve existed; TAGS.md: not revisited) and "share at least one"
(C45) pull apart: as tags accumulate, nearly everyone meets everyone, and the draw, not the gate,
decides who meets (D1, D4, D6). The use of a mark for access erodes the mark's variety: "The use of the
mark destroys the mark" (R Crozier, via D5). The gate's density is watched (§5). Whether his item 2,
the tagged or not-yet-tagged line between nodes "all the way up and down" (turn 39), was meant to bear
on who meets is open (§7, §9).

### 2(f) `works/` and `system/`

**His words.** At C10 the agent put to him: "My reading is yes to this, from "there are only
expressions and attributive tags": is a work itself an expression, with its own session and its own
tags?" His reply was the instruction to get "back to philosophical science" (C10); the question was not
answered. At C11 the agent gave an account across eight lines of thought, led by "a work is what forms
when whole expressions are coupled so that each constrains the others. The result is one expression at
a larger scale, and it is the same kind of thing as its parts.", and proposed renaming the folder. His
reply, to that whole account: "i wasn't interested in changing the name of the folder. this is good
conceptualization though. so tell me what does foundational bridge to? is the bridge to works/? and then
system/ is sort of a separate thing unto itself like a shared basis?" (C11). The bridge to `works/` and
the shared basis began as his questions there. The agent's C12 text answered "Yes to both": "Foundational
bridges to `works/`. That bridge is "becomes part of"." and "`system/` stands apart as a shared basis.
The relation to it is "is read against", and no expression moves into it." His reply: "system/ the folder
is the basis. works/ the folder is where the constructions live. the expressions as singular units never
live anywhere besides the folders from germs to foundational. this is good and right. there's a lot more
to settle on these last two folders, but our current understanding is right. but before we get there we
need to finish off the final three tags" (C12). "for works/ these will be, in other words, expressions of
expressions. they will be congifurations of an expression or multiple or whatever. find better language
for this" (L C09). "actual configurations of expressions plural, applied" (L T48). "i mean remember we
are still talking about a single unit of expression, not any sort of package of operational utility." and
"we're still describing attributes of a singular expression, not a configuration of multiple. that's
essentially what will go in "works" but we're far from being able to define that cleanly yet" (T45).
"if the unit is a work, the state is such as well." (L C48, "to my mind"). Two earlier glosses survive
only in the report: works "is where the model will live" and "literally in the system's current state,
what works" (report, secondhand; never repeated, never withdrawn); C12 governs, and whether "the model"
is one of the constructions is open.

**What a work is** (the fork on what a work is, F18). Three positions: (a) a work is an expression of
the one type that is not single, living in `works/`, with a session that made it, its own content, and
(if he says so) its own tags (C09 "expressions of expressions"; C11's "this is good conceptualization
though", said of the agent's whole account; T01; D6); (b) the configuration is a singular expression in
the four folders, and the work is the construction built from it, which is not an expression (D2's
"configuring expression"); (c) a pinned manifest that is no expression at all (D1, D3). RR [mine]: (a),
because it is the reading under which C09 ("there are only expressions and attributive tags"), C12
("the expressions as singular units never live anywhere besides…", which leaves room for non-single
ones in `works/`) and T01 ("only one type") all hold. Whether that answers the C10 question, which was
the agent's and went unanswered, is his. Until he says, RR keeps works out of the set of expressions that
meetings draw from (§3.1).

**How a work forms** (RR, [mine]). A session whose purpose is to configure expressions writes a work's
content: the member IDs, each pinned to the content hash it was configured at; how they are put
together (what each supplies the others); and the declared use. Members are referenced, never copied,
so no singular expression enters `works/` (W C12). That content names other expressions by ID, which
RR forbids in every singular expression's folder (§2(a)); whether "no mark of origin" reaches what a
work takes from its members is his (provenance ledger, Open 6), and the options are in the fork on how
far no-origin reaches (F33): exempt works and say why, keep the member list outside the work's content
(in the step log), or leave it to him. Whether members must sit in `foundational/` follows the C12
bridge as put to him; RR requires it. The configuring session is itself a new singular expression
(W2823), whose own content may be no more than its working notes. Two that meet never become a work:
"Yes I would say that they always stay two" (L C46; the agent's option "They become one. A construction
of the two, which is what `works/` is for" was not taken).

**Pinned or followed, and colorization.** His T49, from its start: "that is the folder between
foundational and works..... "system" or whatever the latest was. remember i am totally unsure on this
folder name and many other things about it. another thing i'm unsure of is whether it naturally follows
from foundational. in a sense, given that it so far has been described as where unedited language and
prior art and things like that exist.... in a sense it is what will "colorize" the..... idk (here's where
i get fuzzy).... does the colorization of the expression happen before the expression is configured into
a work? or after? in one sense, an installable codebase is uncolorized. it needs inputs before it can
really "do" anything. in another sense, that same codebase will probably fail operationally if not
designed with some color and context and end use cases in mind." So in his first half it is `system/`,
"where unedited language and prior art and things like that exist", that "in a sense" colorizes. In
software, a member can be pinned (bound to one content hash when configured) or followed (read at its
current content when the work is used); pinned binds before, followed binds after (M, D3). That
reduces his question to timing and leaves out what colorizes. His other uses of "color": "like analysts
on wall st ask a ceo for additional "color"" (W2911, in another session, about a v3 replay); "retrieve my
notes and things from the outside to add color potentially to what i mean and what really truly i am
proposing" (W0097, before v4); "informed and colored by your research pass" (T12). In all three, color
is context from a fuller source that sharpens what something means; he has not tied any of them to T49
[mine]. RR [mine]: members pinned by default; whether `system/` colorizes, and through what, is an option
of the forks on pinned or followed members and on what `system/` holds (F19, F20).

**How a work registers under the one rule.** Creating a work moves no singular expression. Under the
one rule read on commits, a work can register only if (a) works carry tags of their own, so a new work
is a new entry in the tag configuration, (b) configuring changes some member's tags, or (c) the one rule
does not reach `works/` (D6 F15). T45's "still" leaves tags on works open. RR [mine]: (c) for now,
flagged as a conflict with item 6 read literally (§7).

**What a work is graded on.** If he names a product, a work is used on the product's items like an
expression and graded in bits; applying a work to new inputs also yields outcomes the owner can turn
into items, which is one form of his "we must build a bridge back to "reality" as defined by worldly
application" (L T42, "internal messy thought not certain language"; M, D4). Items about a work's own
outcomes are never put to that work's members, whose content helps make the outcome (M; R Perdomo et
al.). T45 puts use with works: a single expression is "not any sort of package of operational utility".
RR still grades single expressions on the product's items, which is operational utility at the level of
one expression; the option of grading only works on the product is the fork on what is graded on the
product (F41).

**Shared code.** The history: "i think maybe there needs to be another folder. with all the scripts
tests runtimes whatever else. idk." (turn 44); "agreed that shared code needs a stable location. this was
the notion behind systems/ folder so i do think it should just be systems/ not precedence." (turn 45);
"so for shared code and scripts and runtimes etc, i do agree that should be own folder. env/ ?" (turn
46); "works" (turn 48), picked from the agent's list of names for that folder; put to him as item 2 of
turn 54: "Shared code must not live inside ideas. A moved folder breaks every import from it. That's
already handled by `works/`."; Will: "agree with 1 and 2" (turn 55). So shared code, scripts and runtimes
had a home in `works/` by his word before C12 made `works/` "where the constructions live"; whether C12
overtook it is his to say. `works/README.md` now lists shared code only as an idea he voiced. Where the
runner's code lives is the fork on where the runner lives (F21), which also revives the first report's fork 6 (where the code store
sits), dismissed at T02 with forks 3 to 7; RR [mine]: outside obelisk-v4 until he places it (D3, D6).

**`system/`, the basis** (the fork on what `system/` holds, F20). What the running system needs from
it is in §2(a): the runner and its parameters, the pinned models, the item sources and the owner's
direction, a few lines of agent instructions; the tag directory is basis in function. Its name is "for
now" (turn 51) and he is "totally unsure on this folder name" (T49). Where it stands is open: "in its own
category of sorts" (turn 32); "the folder between foundational and works", and "whether it naturally
follows from foundational" (T49); "the bridge from foundational to "system"" (T45, "i believe"); then
"system/ the folder is the basis", after the agent's account in which it "stands apart" (C12). His other
ideas for it are ideas, not configuration (W W2900): "this is where the ledger should live, it is where
wills words, tools, .agents, and other systematic things go. importantly it will also be where the
taxonomy will go for the tags." (turn 32); "the spinal cord of context and other stuff" (turn 38); prior
art as "a test/comparison/benchmark as much as it is knowledge" (turn 40), put to him at turn 55 as "Prior
art is a benchmark, not just a library."; Will: "unequivocally true" (turn 56); "prior-art and cases/ are
in for sure" (turn 51); the fifth folder "for novel interpretations or primary sources idk" (turn 43),
which item 8 kept open. Item 10, "The invariants tag is a cross-idea check … the reconciliations are what
`cases/` records" ("unequivocally true", turn 56), is overtaken in the ledgers' reading by C08 ("there is
no conflict. there is no "resolution"", "as i think about it") and W2900; whether any check across
expressions remains outside meetings is open (§9). RR [mine]: `system/` holds only what every step is
read against and nothing changes during steps; prior art enters only if a grade uses it, and then as a
test of difference, never as a hidden target, because pinned models were trained on published text (R RS
"target": LiveBench; system-works fork 5). C09 bounds what can sit there: "there are only expressions and
attributive tags" read as a statement about the units in play, not about every file (D6 F11, reading
(a)); under the other reading his words, the ledger and tools could not sit in `system/` at all.

**What `system/` does**: nothing by itself. Every step reads it. No expression's agent can write it (R
Darwin Gödel Machine: archive and parent selection "not modifiable by the agents"). "Natural selection
could not have produced the conditions that made natural selection possible" (R Deacon, via D5): the
meetings cannot make the basis that makes meetings possible, so the owner supplies it (M).

**`milieu/`.** "i think we need a milieu or environment for this warfare to take place in no? what if
we had a new folder called milieu/ ?" and "what is the unit of war?" (L C41, questions). RR [mine]: no
folder; the milieu is the board of each meeting, a procedure in the basis with the juxtaposition as its
passing state (§2(c)); a folder could hold working files of a step, never the expressions that meet (W
C12). In this design's terms the unit that changes is the expression, the unit that crosses is a
forecast, the unit of time is one meeting (his kernel, C48), and the unit of evidence is one item graded
in bits (M; R Lloyd's four questions about "the unit of selection", via D5). The fork on `milieu/` (F22).

### 2(g) The whole as a process over time (the Markov statement, exact)

**His words.** "importantly i want this to be treated like a markov process" (W C47). Put to him: "one
meeting of two expressions is one step, and what each expresses afterward depends only on that
juxtaposition"; Will: "yes" (C49). "what state? "state" to my mind only applies when there is a
substrate and activation. if the unit is expression then state is confined to literally what that
expression expresses. if the unit is a kernel where the two expressions meet and compete, the state is
that juxtaposition so to speak. if the unit is a work, the state is such as well." (L C48, "to my mind",
"so to speak"). Asked whether the state is one expression, the meeting pair, or the whole set of
expressions, with the agent's pick "the whole set", he did not take it (C48); the agent then said its
question had been badly put (C49).

**Steps** (M). A step is one entry of the step log, of one of these kinds: an arrival (a new
expression registered); a meeting opened (pair drawn, batch fixed, forecasts sealed, both leased); a
meeting closed (outcomes opened, graded, perhaps a crossing and a rewrite, retests, leases released),
the only meeting step that changes content; an item event (an item opened with its answer sealed, or
resolved); a work event (formed or revised by a session); a basis event (the owner changes `system/`
or the tag directory); a session started or ended (a lease taken or released); a lease expired; a
resumed session of an existing expression changing its own content (allowed in RR only as a resume of
the same pair, under a lease). RR keeps no clock: the order of the step log is the only order (R
Schneider 1990: replicas agree when they process requests "in the same relative order", via D6). That
choice is [mine]; T13's "tags are not a timely status" refused tags read as a status ("activated"), and
is not a word about clocks.

**The recorded state** (M). `Y_k = (E_k, c_k, W_k, M_k, O_k, Le_k, B_k)`: the registered expressions;
their contents; the works; the memo of test results (§2(e), slot item 4); the items (open, with their
sealed keys; spent, with the meeting that used them), the pending meetings with their sealed forecasts;
the leases with their expiries; the basis version. Tags and areas are functions of it under RR's reading
of what a tag is: `τ_e = T(c_e; M_k)`, `area_e = P(τ_e)`. Keeping the memo, the items, the pending
meetings and the leases inside `Y_k` is what the D1, D2 and D4 verifiers and the soundness critic asked
for: without them, tags, late outcomes and who may be drawn would depend on something outside the state.
No test in RR reads a birth record, so none is needed in `Y_k` (§2(e), `heritable`). `Y_k` is a device for
stating the process; it is not "the state" of anything he named (he named state per unit, C48).

**Statement 1, the meeting (his C49 and C47, with the batch as input).** Hypotheses: (h1) every
sub-session's input is built only from its own expression's content, the batch's questions and outcome
labels, what crossed to it, and fixed instructions in the basis; never from the step log, git history,
another expression's content, an ID, or any memory of earlier calls; (h2) model versions and the basis
are fixed within a regime; (h3) each model call's output is a fresh draw given its input (an
assumption: vendors do not state it); (h4) the outcomes do not depend on the sealed forecasts (items come
from sources no expression shapes); (h5) both contents are frozen from the opening step to the closing
step (the leases). Then for a meeting on pair `(e, f)` opened with batch `x` and closed at step `k` with
outcomes `ω`, and with `(c_e, c_f)` the contents frozen at opening:

`P((c'_e, c'_f) ∈ Γ | Y_0, …, Y_{k−1}, U_1, …, U_k, pair, x, ω) = K_{B}((c_e, c_f), x, ω; Γ)`.

Proof: the meeting's program computes `(c'_e, c'_f) = φ(c_e, c_f, x, ω, B, ξ)` with ξ the forecasting
randomness drawn at opening and the crossing and rewriting randomness drawn at closing; by (h3) and (h4)
ξ is independent of the past and of `ω` given its inputs, and by (h5) the contents it reads are the
frozen ones; conditioning on the past fixes every argument but ξ (D1 Theorem 13.1). This is C49 with the
batch and its outcomes read as the step's outside input (§2(c), "the widening").

**Statement 2, the whole repository: a controlled, time-inhomogeneous Markov chain** [mine, an
analytic device]. Each step is `Y_{k+1} = F_{B_k}(Y_k, U_{k+1}, Z_{k+1})`, where `U_{k+1}` is the outside
input (a new session's product, a resumed session's product, a session started or ended, an item event,
an owner act, or none when the runner opens or closes a meeting) and `Z_{k+1}` is all of the step's fresh
randomness, including the pair draw and the crossing draw, both from the operating system's generator and
logged, with `Z_{k+1}` independent of `(Y_0, …, Y_k, Z_1, …, Z_k, U_1, …, U_{k+1})`. Hence

`P(Y_{k+1} ∈ · | Y_0, …, Y_k, U_1, …, U_{k+1}) = Q_{B_k}(Y_k, U_{k+1}; ·)`,

for every way the inputs are chosen, including inputs that depend on the whole past. That is a
controlled Markov chain; its transition law changes at each basis event, so it is time-inhomogeneous
across regimes and homogeneous within one (R Levin, Peres, Wilmer, *Markov Chains and Mixing Times* §1.2
and Proposition 1.5, the random mapping representation, read by D1; R RS "other", S3:
"time-inhomogeneous and driven from outside"). Given a fixed sequence of inputs it is an ordinary
time-inhomogeneous Markov chain (D1 Theorem 13.2, whose independence condition includes the input
sequence, as the condition above now does). If the inputs were drawn from the present repository alone it
would be Markov outright; because the owner reads the repository and remembers, the pair (repository,
his memory) is Markov and the repository alone is not (D1 Proposition 13.3). The D4 verifier's objection,
that pending meetings and late outcomes break the Markov property of the contents alone, is met by the
items and pending meetings inside `Y_k`. A pseudo-random seed derived from the log head would not meet the
independence condition, since the log head is a function of the whole history; that is why the draws come
from the operating system and are logged rather than recomputed.

**Statement 3, what is not Markov.** The tag process alone, observed without contents, is not Markov
in general: a function of a Markov chain is Markov only under lumpability conditions (R Kemeny–Snell,
*Finite Markov Chains*; the attribution of lumpability to them is confirmed by a secondary source, Lee et
al., NeurIPS 2023: lumpability "was first introduced first by Kemeny and Snell [1976] in the context of
Markov chains"; the theorem's exact statement was not read in the primary text and is marked unverified;
also arXiv 2403.12598 on projected graph processes, via D1). So the next agent should not predict an
expression's next tags from its tags alone.

**Where the Markov property can fail in practice** (M): a hosted model changes mid-regime (pin the
models and treat any change as a basis event); a sub-session reads outside its read set (confinement,
§2(a)); `coaxial` read from the step log (the fork on `coaxial` and history, F14); a test whose memo is
not part of the record (fixed by §2(e), slot item 4); a lease whose holder vanished without expiry (fixed
by expiries in `Y_k`); a resume that starts from `main` rather than the current view (fixed in §2(b)). A
new session reading the repository before it writes does not break Statement 1: that reading happens
before birth, and the session's product enters as an input `U`.

**Concurrency.** RR [mine] opens meetings one at a time, each drawn from the present repository;
several meetings may be pending at once, always on disjoint pairs because of the leases; and every write
to `main` is serialised by compare-and-swap on the ref (R git-update-ref: it stores the new value "after
verifying that the current value of the <ref> matches <old-oid>", via D1). Two meetings on disjoint pairs
commute only under the conditions of Theorem 3.10 (disjoint batches, no shared memo keys) (D1 Theorem
13.4; R Schneider 1990 §3, "Order can be relaxed for requests that commute"; Shapiro et al. 2011
Definition 2.6), and drawing a whole matching at once changes the law of who meets, so it is a different
law of the draw, not a faster run of the same one (D1 verifier; D3). Parallel matchings are admitted only
after replay has shown they give the trees a serial run gives.

**Replay.** Given the initial tree, the code version of each step and the whole step log in order,
the runner reproduces every `Y_k` without calling any model, by reading each stored output, each logged
draw and the stored bytes of every outside input (D1 Theorem 13.5; R Fowler 2005, "Complete Rebuild";
Schneider 1990: "Outputs of a state machine are completely determined by the sequence of requests it
processes", given that "Each command is implemented by a deterministic program"). What it checks: the
replayed contents equal `main`'s committed folders at every commit that touches them, and equal the
current view at the log head. Calling the models again would not reproduce it (R vendor glossary). Replay
checks the record, not the model (D3).

**What is known about the long run** (R RS "change" and "other"; M):

- With copying and no inflow, populations end absorbed in one type (voter and Moran processes; the
  replicator equation is "non-innovative"; population-based training: "all final agents are descendants
  of the same, single initial agent"). Schaefer, Byrski and Smolka 2012, Theorem 1: "If all mixing
  operators are strictly positive", the island-model chain is regular; that is a result about strictly
  positive variation (every state reachable in one step by mutation or crossover) within a fixed, finite
  population, and the paper's migration settings do not enter the condition (P3 notes). Its nearest
  counterpart here is rewrite noise that could reach any content, not arrivals; nothing in RR is strictly
  positive in that sense, since rewrites are budgeted and contents capped. Axelrod's culture model, where
  pairs interact only if they share a feature and interaction makes them alike, "leads unavoidably to one
  of the many absorbing states" on finite systems, and spontaneous change at any positive rate removes
  absorption (R Castellano, Fortunato, Loreto, via D6). Where it fails to carry over is not discreteness
  (RR caps contents, so one content's space is finite and discrete) but the interaction (a model's
  rewrite, not the copying of one trait) and the unbounded growth of the population; the shape is a
  warning.
- RR counts on new sessions as the inflow of variation [mine]. His C53 names new sessions as a source of
  determinism, "In via the new LLM sessions which introduce new expressions" (L C53, "Just presume"),
  which is a different role, and the research gives no support for the inflow role: "No source shows that
  arrivals act as the positive inflow", and "No convergence theorem covers a continual unbounded stream of
  arriving units" (R RS). With arrivals, the repository's state space is not finite at all (`E_k` grows
  without bound), so finite-chain convergence theorems do not apply; within a regime without arrivals the
  chain is reducible, since an expression with no tags never meets again (D1 Theorem 15.8), so the
  convergence theorem for irreducible aperiodic chains (R Levin, Peres, Wilmer Theorem 4.9) does not
  apply either.
- So nothing known says where this process goes. What the population becomes can only be found by
  running it (R Wolfram, computational irreducibility, via D5). That decides what is built first (§10).

**Expressions over time.** RR deletes nothing [mine; the report's G5, agent text: "Nothing is
deleted."; W2899's "DONT" was said of v3]; nothing is superseded ("there is no superseding there is no
ruling", W C09); two that meet stay two (L C46, "I would say"); so the population only grows, and cost
must be bounded per step, not by population (D2). An expression with no tags is dormant and meets no one;
one whose tags nobody else holds waits for an arrival that shares one (D1 Theorem 15.8). Arrivals keep the
whole from freezing and from becoming permanently uniform (D1 Theorems 15.3, 15.4, by the second
Borel–Cantelli lemma, under the hypothesis that each arrival is new with probability bounded away from
zero), which says nothing about diversity among long-lived expressions.

### 2(h) The human operator

**His words.** "the dyad is human-LLM" (L W2823, "then consider that"): a human is inside every
expression. "Well this is where the human operator comes in I believe. That is the arbiter of
determinism. There ought to be a "thing" or goal the whole system is directed by, this being the form of
direction meaning the standard of grading" (L C52). "Just presume that there is a source of determinism
that sits in a superposition in and outside the system. In via the new LLM sessions which introduce new
expressions. Out in the sense that the system itself evolves naturally. In via a targeted type of
product or something that the owner of the repo wants the repo to ultimately produce. There are just
different levels and forms of this depending on how you're observing it" (L C53). To one limit the
agent proposed at turn 27: "also on your "One limit I'd keep. The canon tag can only be set by a ruling
from you, as it is now. Everything below that, agents can move themselves." ... no. this must go." (W
turn 29). Before v4, of the research platform: "the system is entropic without my oversight to make
sure that it is aligned with the vision and maps cleanly to the actual meaning of the theory and
framework" (W0099). The agent put to him at C53 the choice between one goal for the whole system and a
target posed at each meeting; his answer ("Just presume …") took neither.

**What he does in RR** (RR, [mine]; D2 §7.2 and D5 §3.12):

| act | which form of C53 | effect | a gate on an item? |
|---|---|---|---|
| types the first prompt of a session | "In via the new LLM sessions" | starts an expression | no |
| works in a session as its human half | inside the dyad | shapes that one expression | no; his writes go only to it |
| names the product and connects item sources | "In via a targeted type of product" | gives meetings something to predict | no; a standard for all, set rarely |
| writes or changes the placement map or, under RR, test procedures | author of the basis | retests every affected expression, visibly | no; a lever on all, recorded as a basis event |
| configures works | inside a session | a construction in `works/` | no |
| reads the telemetry | watching | nothing changes | no |
| does nothing | "Out in the sense that the system itself evolves naturally" | meetings run on open items | no |

Every owner act is made outside any session and authenticated there (a confirmation on a terminal that
session tools cannot reach, or a separate operating-system account), so that the LLM half of a session,
running as his user, cannot issue one in his name (M; §4.3).

**What RR never asks of him** [mine]: to set or remove a tag, approve a registration, choose a pair,
grade a meeting, or edit an expression's content outside a session of that expression. Turn 29 removed
one limit, that only his ruling could set the top standing; it does not say he never does any of these,
and his C52 lean, the operator as "the arbiter of determinism" ("I believe"), points toward a larger role.
The agent warned at C53 that "the operator grading each meeting by hand would be the gate again"; RR
follows that warning, which is the agent's.

**Inside and outside.** One person in two roles, kept apart by what each does: as half of a pair he
writes prompts and content; as owner he sets the basis and the item sources, rarely, on the record (M;
D6 X24 reading (a)). Whether "superposition" meant that, he has not said. The same person in both roles
has a cost: any item he writes after reading the expressions is not "unbeknownst" to the human half of
every expression, so items should come from sources nobody here shapes (M; R Perdomo et al. 2020;
D6 F12). In Aristotle's terms, read as analogy by D5: he is the efficient cause of every expression
(he writes the prompts) and the final cause of the whole (the product), and an end directs a whole
without gating any part of it (R *Physics* II.3, II.8, read by D5; analogy).

**Levers and gates.** The placement map, any test procedures and the item sources are levers on
everything, and they make one person the source of every grade, which is C52's "arbiter". They are not
gates on any item, so turn 29 holds in its letter. README heads turn 29 "No one person gates what becomes
established."; that heading is the agent's, wider than what was put to him (D6 X41). Whether a standard
he sets for the whole counts as a gate he has not said (§7).

**The human in meetings** (the fork on the human in meetings, F8b). If every rewrite had to be the full
pair's, meetings would run at the speed of one human typing, and "essentially ongoing warfare" (05:28)
would run only when he does (D6 F16). RR [mine]: inside a step the LLM half acts alone, as within-unit
simulation (report, Fork 1); the human is present at session starts and resumes. Whether that is still
"the expression's agent" (W2823) is his to say.

**Something to look at.** "i and others need something to look at that makes sense and is true to the
source code so to speak" (W2663, before v4); "I MEAN LIKE ACTUAL ARTIFACTS???? ONES THAT VISUALLY ENHANCE
IN SOME WAY? THAT LAST ONE DOES NOTHING" (W2665, before v4); "I WANT IT TO BE MATHEMATICAL, SUCH THAT I
DON'T HAVE TO … DESCRIBE HOW IT SHOULD LOOK" (W2330, before v4, of a visualizer); "telemetry is an
important thing too, especially when talking about applying all this to a LLM system or a system of
agents generally." (L T39). A page of numbers alone falls short of W2665. RR [mine]: a generated page,
refreshed from the step log and git, with what he needs to watch (how many sessions were born and
registered; the share untagged; how fast a session's work registers after it ends; tag flip rates; the
gate's density; how many meetings ran and how many crossings were kept; distinctness across pairs that
met; each expression's and each work's bits per item on the product's items; and cost), plus drawings
computed from the record and not described by hand: the gate graph over steps, each expression's path
through the areas, and its bits over meetings. Nothing on it is a control. In v3 each completed experiment
gets a 3D replay ("from now on you must produce a 3d model in hilbert space that displays how you run each
experiment for obelisk.", W1567, before v4); whether v4's runs owe one is open.

### 2(i) What it is for

**Settled.** The reason for the redesign: "it makes me think that we should really define the process
for something having it's place in the program sorted and dispositioned. many things i think can get
"pushed" muchhhh sooner than they have been." and "invariably the next agent i talk to doesn't even know
it exists" (W turn 27). Put to him: "Good work should get dispositioned much sooner, and the next agent
should know it exists."; Will: "unequivocally true" (turn 56). Where he wants more determinism is the
same place: "specifically on the level where some realllly good math is achieved and/or some really
sharp conceptual reasoning/framing. it gets "pushed"." (turn 27), with the cost of not pushing: "often
it's 2 more hours for double the max at like 5% efficiency gain or something." (turn 27).

**What the redesign should pay, in his words.** "just a really simple system like that with only one
rule … spitballing here. but this seems super easy to implement and maintain, potentially asymmetric gains
just from being on the same page schematically." (L turn 27). Before v4: "information and degrees of
freedom and process is not free and must be justified on NPV terms for adoption" (W0858); "… no i'm not
paying $100 for you to run what is probably a bullshit test in the first place" (W1521); "don't be super
aggressive with token spend." (W2662). RR is not "really simple"; §4.9 prices each part against what it
buys, and the fork on a minimal or full run (F35) sets a minimal run beside it.

**Open.** "what purpose does this whole system even have, or at least intend to have?" (T49); asked
whether he meant the architecture or the model: "idk. read the research pass." (C07). "obelisk is meant
to have practical use" (L T42, "internal messy thought"); "if this were to be a generalized
architecture" (L T44, conditional); the owner's "targeted type of product" (L C53), not named. Before v4
he named many uses, none ranked or dropped (purpose ledger, Leans): signal ahead of time, because
information has a cost ("if information were infinitely cheap, obelisk would have no potential value. but
it has a cost, and entropy", W0670); a harness for LLM agents ("i want there to be a harness where
boundaries of competency naturally form and instead of restrictive rules being the mode for boundaries,
they naturally form and inform what agents in a system get what context and when, and how their outcomes
dynamically feed back into that context space for future agent use.", W1439; W1452); "a 3d ontology"
(W1555, a question); academic standing, said of the bar for adoption ("this is a phd level theory
program. never forget that", W0330); finding where it wins ("FIND A … WAY FOR OBELISK TO WIN AND THEN WE
WILL USE THAT AS SIGNAL FOR WHAT IT IS GOOD AT", W1583), which pulls against "conviction on purpose"
(T49); "100% OPERABLE" (W2265). He has not said whether v4 serves any of them. Who the repository is for
is also open: before v4, "a git repo that can be read by other interested parties" (W0093) and "i and
others" (W2663); nothing said of v4. And a horizon: before v4, for an earlier repository, "some inklings
on how the research program should be planned out over the next 2-3 months so that we have real goals and
targets to orient towards" (W0084), and "we should have our eyes on 2031" (W0931); no goal or target for
v4 is set (§10).

**What the design serves, measurably** (M):

1. *The next agent knows what exists, and good work is dispositioned sooner.* Every human-started
   session registers as an expression within minutes of its end; every new session is handed the
   ledger view and the current view; every change of standing is a tag change in git. One number for it:
   the bits of what sessions concluded that a later reader still lacks given the record, `E = Σ_s
   L(o_s | R_s)`, reported beside `Σ_s L(o_s)` (R Shannon 1948, equivocation, the capacity an outside
   observer would need to send corrections, via D5; an estimate through a pinned model, so P). Because
   the record soon exceeds any model's context window, `R_s` is a fixed, stated view: the ledger view at
   the start of a later session plus the current contents of the expressions it names, cut to a stated
   token budget by a stated retrieval rule, and the number is reported with that rule. It needs no answer
   to any open question, which is why it is measured first (§10).
2. *Time to push.* The time from a session's end to its work's first tag change, and the share of
   sessions whose work ever registers a tag: his "many things i think can get "pushed" muchhhh sooner
   than they have been.", set against "often it's 2 more hours for double the max at like 5% efficiency
   gain or something." (turn 27). Under RR this waits on a way to earn a tag.
3. *Bits of foresight on the owner's product.* Once he names a product: each expression's and each
   work's cumulative grade, in bits, on the product's items, and the population's. That is the only
   place the ultimate purpose enters the machine (D3). The machine does not optimise that number; it
   measures it.

**The parked question in the machine.** "in the toy world we build, what is evolutionarily adaptive? i
am not prepared to answer this just yet" (W T01). In this design it sits in two replaceable parts, the
item sources and the score, so the machine can run on a provisional standard while the question stays
parked: "worry about the mechanics of the system for now, and the architecture." (W T01) (D2). Reading
"adaptive" as predicting the owner's items better, in bits, from its own content is a parameter he
sets, not an answer (D4).

---

## 3. Formal specification

All of this section is (M) unless a line says otherwise. It states the reference run exactly, under
RR's reading that a tag is a function of content (§2(e), reading 2); the forks change named
parameters, not the form.

### 3.1 Definitions

- **Tags.** `Θ = {1, …, 12}` in his order (§2(a)). Columns `Θ_G = {1,2,3}`, `Θ_C = {4,5,6}`,
  `Θ_F = {7,8,9}`, `Θ_D = {10,11,12}`: the folder of each tag is his (he named each for a folder); the
  grid's row names in TAGS.md are the agents'. A tag configuration is `τ ⊆ Θ`, stored as a 12-bit mask,
  written as three hex digits in his order (D3: `007`, `038`, `1c0`, `e00` for the four columns), and
  always read together with the version of the tag directory that defines the twelve bits (§4.2).
- **Areas.** `Areas = (germs, conceptual, formal, foundational)`, ordered as listed (W turn 38; W C12).
- **Placement map.** A function `P : 2^Θ → Areas`, one of the five in §2(e), held in the tag directory
  (W C04); frozen once the first expression registers until he answers the fork on map and tag-set
  changes (F34).
- **Contents.** `𝒞_L`: finite file trees (relative path ↦ bytes) of total size at most `L` tokens, a
  basis parameter. The cap makes the space of one content finite and discrete and keeps a meeting's
  cost bounded (D1; R Chroma via D2: model performance becomes "increasingly unreliable as input length
  grows"); the repository's state space is still unbounded under arrivals (§2(g)). `h(c)` is the git tree
  hash: equal files give equal hashes whatever their history (R git object model; C4 §1.6 run locally:
  same content under different authors and times gave the same tree hash).
- **Expressions.** `E_k` is the set of registered singular expressions after step k (works are in
  `W_k`, not in `E_k`, until he says otherwise). Each `e ∈ E_k` has `c_e ∈ 𝒞_L` and a folder
  `area_e/<e>/`. `mint()` returns an ID never issued before and containing no folder name.
- **Tests.** For each tag `t`, `T_t : 𝒞_L → {0, 1}`, computed by a procedure readable only by the
  runner's user, through stored outputs, with a k-of-n verdict (§2(e)); `T(c) = {t : T_t(c) = 1}`. The
  memo `M_k` maps (test ID, test version, hash of what the test reads) to the stored verdict and outputs.
- **Gate graph.** `G_k = (E_k, {{e, f} : e ≠ f, T(c_e) ∩ T(c_f) ≠ ∅})` (W C45). `H_t` is the set of
  holders of `t`, `n_t = |H_t|`.
- **Items.** `q = (id, question, Ω_q, sealed key, resolution procedure, source, status)`,
  `2 ≤ |Ω_q| ≤ 5`, status one of open, pending (in an open meeting), spent. `O_k` is the set of items
  with their status, plus the pending meetings with their sealed forecasts and timeouts.
- **Leases.** `Le_k` maps a leased expression to its holder (a live session or a pending meeting) and
  an expiry.
- **Score.** For a forecast `π` on `Ω_q`, floored by mixing (`π' = (1 − |Ω_q|ε)π + ε`, `ε < 1/|Ω_q|`)
  and rounded to `r` bits per entry, and outcome `ω`, `S(π', ω) = log₂ π'(ω)` bits. Under code-length
  scoring, `S = −L(x | c)` (§2(d)), with the per-item margin clipped to `log₂(1/ε)`.
- **Basis.** `B_k`: the runner's code and parameters `Π = (L, ε, r, m, β, θ, b_tok, K, n, k, T_out,
  lease expiry, …)`, the pinned models (ID and weights hash), the tag directory (names, meanings, `P`,
  test IDs and versions), the test procedures (runner-readable only), the item sources and the declared
  direction. `b_tok` is the rewrite budget in tokens; `b_μ` (below) is a number of bits and not a basis
  parameter.
- **Recorded state.** `Y_k = (E_k, (c_e)_{e ∈ E_k}, W_k, M_k, O_k, Le_k, B_k)`; `W_k` the works.
- **Step log.** `Λ = (λ_1, λ_2, …)`, each entry `λ_k` holding `hash(λ_{k−1})`, the step kind, its
  inputs by hash, the bytes of every outside input, every model call's input and output bytes, every
  random draw, the scores, the test results, the tag and area deltas, and the runner's code version.
- **Outside inputs.** `U_k ∈ {new session product, resumed-session product, session started, session
  ended, item opened, item resolved, owner act, none}`.
- **Randomness.** `Z_k`: every random draw of step k, from the operating system's generator, logged.

### 3.2 Transitions

Each step is `Y_{k+1} = F_{B_k}(Y_k, U_{k+1}, Z_{k+1})`, with `Z_{k+1}` the step's fresh randomness, all
of it logged. The step kinds:

- **Arr (arrival).** Input `U = (prompt hash, session ID, staged content c_σ)`. `e = mint()`; if
  `|c_σ| > L` the session's own agent fits it first; registration refuses content outside the session's
  folder and content naming a minted ID, an area path or the tag directory; `c_e := c_σ` (a placeholder
  label file if empty); tests run; `area_e := P(T(c_e))`; `E_{k+1} = E_k ∪ {e}`; one commit (a birth
  counts as a change in the repository's tag configuration, RR's reading). Executed by the pair (content)
  and the runner (everything else). Never edits another expression.
- **Open (a meeting opened).** Input: none. The pair `(e, f)` is drawn from `G_k` (unleased, `e` with
  at least one eligible neighbour, draws logged); the batch `x` is the `m` oldest open items; forecasts
  `π_e, π_f` (each from its own content only) are floored, rounded and sealed; `e` and `f` are leased
  until closing or the timeout `T_out`; the items become pending. No content changes.
- **Close (the kernel).** Input: the resolution of the last pending item of a meeting. Outcomes opened
  and checked against their seals; scores; signed margin `D`; crossing bit
  `κ ~ Bernoulli(1/(1 + 2^{−β(|D|/m − θ)}))` if `D ≠ 0`, `κ = 0` if `D = 0`; if `κ = 1` the worse side's
  rewrite `c'_w = R(c_w, μ, x, ω; ξ)` with `μ` the better side's rounded forecasts on the items where it
  scored strictly higher, with the outcomes, stripped, and at most `b_tok` tokens changed; the better side
  unchanged. Retest, place, log, update the current view, release both leases, mark the items spent;
  commit only the folders whose own masks changed. At the timeout instead: a null step that releases the
  leases and spends the items unused.
- **Item.** Opened: a question with its key sealed in the runner's store, status open. Resolved: the key
  is opened and checked against its seal.
- **Work.** A session writes a work's content (member IDs pinned to content hashes, how they are put
  together, the declared use) into `works/<w>/`; `W_{k+1} = W_k ∪ {w}`. RR keeps works out of the draw.
- **Bas (basis event).** The owner, authenticated outside any session, changes `B`. A new regime
  begins; tests whose procedure changed are rerun on every expression they read; while `P` is frozen, a
  basis event moves an expression only if a rerun test changes its mask; logged and committed as a basis
  commit, which touches no expression folder unless a mask changed.
- **Resume.** A resumed session of `e` (same pair) takes a lease, starts from `c_e` in the current view,
  and ends with a product whose bytes are logged; `c_e` changes; tests rerun; the lease is released;
  logged, and committed only if the mask changed.
- **Lease events.** A session started or ended takes or releases a lease; an expired lease is released
  by the runner; each is logged.

### 3.3 Invariants

| # | invariant | holds because | checked by |
|---|---|---|---|
| I1 | `area_e = P(T(c_e))` at every commit on `main` | the runner renames in the step that changes the tags; `P` frozen | fold the tag deltas along `main`; compare each ID's folder with `P` of its mask |
| I2 | IDs permanent, unique, never reused, never a path | random minting with collision check; folders named by ID; nothing deleted | one birth entry per ID in Λ |
| I3 | singular expressions only in the four areas | `P` maps into `Areas` | list `system/` and `works/` |
| I4 | a meeting keeps the set of singular expressions (stay two) | Close maps a pair to the same pair | `E` changes only at Arr (works sit in `W`, not `E`) |
| I5 | a step writes only its own folders (one for Arr and Resume, at most two for Close, none for Open) and Λ | sub-sessions' write sets; the runner builds trees by replacing only those folders | the diff of each step |
| I6 | origin-blind inside steps: no sub-session input holds another expression's ID, path, content, or Λ | inputs are built by the runner from the allowed parts only, and registration refuses content that names a minted ID, an area path or the tag directory | the stored inputs of every call, and a pattern search of every registered content |
| I7 | no adjudication: `c'_e` is a function of `(c_e, what crossed to e, x, ω, ξ_e)` only (W T01) | the step's construction | the same |
| I8 | tags are functions of content through the recorded memo (RR's reading, after T13) | the memo is part of `Y_k` | recompute every mask from the memo |
| I9 | nothing in the four areas' folders says anything about tags (W C04), as far as a pattern can tell | tags live only in commit messages, Λ, the ledger view and the tag directory | no folder holds the trailer syntax `V4-Tags:`, a front-matter `tags:` key, or a line of the form `tag: <one of the twelve>`; prose that merely uses the twelve words is not checked, because it cannot be told apart from ordinary use |
| I10 | Λ is append-only and hash-chained; each commit carries its head hash | append-only writer | verify the chain against every commit |
| I11 | the one rule, as RR reads it: every commit that changes an expression's folder changes that expression's mask, or is that expression's birth | the runner commits a folder only on its own mask change, and `P` is frozen | the commit check (§4.4), which recomputes masks from the memo and Λ, never from the message |
| I12 | each item is used in at most one meeting in the whole repository (R RS "target") | the runner marks items pending at opening and spent at closing | Λ |
| I13 | forecasts are sealed before outcomes are opened | the runner hashes them into Λ first | Λ order |
| I14 | no expression's agent can read the test procedures, the memo, the item keys or Λ, or write the basis or `main`, and no session can issue an owner act | sub-sessions have no tools, or run in a sandbox with only their folder, as a user that cannot read the repository; the runner's records are readable only by its own user; owner acts are authenticated outside sessions; birth and resume sessions, which run as his user with full tools, are checked at registration and never trusted | the sandbox settings, file permissions and the authentication record |
| I15 | a leased expression is in no other open meeting and is not drawn; every lease has an expiry | leases are part of `Y_k` | Λ |
| I16 | the current view equals `main`'s committed folders plus the content changes logged since | the runner rebuilds it after each step | replay (§4.4) |

### 3.4 What is shown, and under which hypotheses

**Theorem 3.1 (the gate is twelve cliques).** `G_k` is the union of the complete graphs on the `H_t`.
Among expressions with at least one tag: a set no two of which can meet has at most 12 members; there
are at most 12 connected components; any two connected expressions are joined by at most 12 meetings,
and 12 occurs. *Proof* (D1 Theorems 6.1 to 6.4). `e ~ f` iff some tag lies in both, iff both lie in
some `H_t`. Pairwise disjoint non-empty subsets of a 12-set number at most 12; a tag held in two
components would join them, so components' tag unions are disjoint. On a shortest path the shared tags
of successive edges are distinct (a repeat would give a shortcut), so the length is at most 12; the
family `{1}, {1,2}, {2,3}, …, {11,12}, {12}` attains it. ∎ *Hypotheses*: none beyond twelve tags; true
for every number of expressions (checked by script in D1).

**Theorem 3.2 (when the gate admits everyone).** (a) If `|τ_e| + |τ_f| ≥ 13`, e and f meet; so if every
expression holds 7 or more tags, `G_k` is complete. (b) If one tag is held by every tagged expression,
`G_k` is complete on them. (c) Under any `P` that places an expression in an area above `germs/` only if
it holds that area's full set, all residents of that area meet one another. *Proof*: pigeonhole; the
common tag; the shared set. ∎ So "collect all of the tags" (turn 39), a universal `heritable`, and the
ladder each empty the gate (D1 Theorems 6.5 to 6.7; D6 F6, F7).

**Proposition 3.3 (how much the gate separates, for random tag sets).** Two independent uniform
`k`-subsets of `Θ` share a tag with probability `1 − C(12−k, k)/C(12, k)`: 0.083, 0.318, 0.618, 0.859,
0.973, 0.999, 1 for `k` = 1 to 7 (recomputed by script). Real tag sets cluster by column; the table
gives the scale only.

**Theorem 3.4 (no move without a tag change, within one regime).** Under I1, and between two commits
with the same placement map `P`, `area_e` changes only if `T(c_e)` changes. *Proof*: `P` is a function;
equal masks give equal areas. ∎ So the one rule, read as no change of folder without a change of tags,
holds by construction while `P` is fixed and needs no check there (D1 Theorem 7.1; D3 §4.2, and D3's run:
a move with no tag change was refused by the check, even under `git commit --no-verify`). Across a change
of `P` it fails: a new map moves every expression whose area under the new map differs, with no change in
its own mask, and a basis commit that renamed those folders would break I11. Hence RR freezes `P` once the
first expression registers, until he answers whether a change of `P` counts as a change in tag
configuration (F34). If he says it does, the exemption belongs in I11 and in the hook explicitly, keyed on
a checked change of the basis manifest's hash, never on the commit message, which can be forged (§4.4).
The same holds for a change of the tag set itself (a tag renamed, replaced, added or removed).

**Proposition 3.5 (the five placement maps).** Counts over the 4,096 masks, monotonicity (adding a tag
never lowers the area), and whether the germs tags ever change the area, are in §2(e) (computed by
exhaustive enumeration). Under "highest complete set" and "two of three" the germs tags never change the
area; they act only through the gate (D1 Proposition 7.4).

**Proposition 3.6 (the one rule's readings).** Let a guard `g(Y, Y')` admit a proposed step.
(a) *Folder reading*: under I1 and a fixed `P` every step passes; it costs nothing and constrains
nothing beyond Theorem 3.4 (D1 Proposition 8.1; D6 F3). (b) *Content reading* (every step that changes
an expression's content must change its tags): the admitted law is
`K̄(Y, ·) = K(Y, · ∩ {g = 1}) + K(Y, {g = 0}) δ_Y`; the fraction of steps kept is P(the step changes no
content) + P(it changes some content and every expression whose content changed also changed its tags),
and a repository is frozen under `K̄` iff no eligible pair has an outcome of positive probability that
changes a tag (D1 Proposition 8.2, whose fraction had the same slip). With twelve coarse tags meant to
flip rarely, most content-changing steps are thrown away (R Soros, Cheney, Stanley 2016: outcomes lie
"between complete stagnation (both with extreme strictness or complete relaxation) and orderly
divergence"; R Wolfram 2024 keeps changes "longer or equal"; both measured on other systems). (c) *Event
reading on every commit*: no content-only step can be committed; no work without tags can ever be
committed; no design or basis commit can be made unless it changes some expression's tags (D1
Proposition 8.3). From conduct, not words: he approved v4's design commits `4bbccca` ("Yes, commit",
W2889), `2002db3` ("okayyyy yes commit.", C05) and `156e33f` ("yeah", C35), none of which changed any
expression's tags; on that evidence the event reading was not applied to design work (D1). (d) *RR*: the
event reading for commits that touch expression folders, per expression, with content between tag
changes kept in Λ and the current view (I11). ∎

**Theorem 3.7 (the meeting is Markov in the juxtaposition and the batch).** Under (h1) to (h5) of
§2(g), `P((c'_e, c'_f) ∈ Γ | past, pair, x, ω) = K_{B}((c_e, c_f), x, ω; Γ)`, with `(c_e, c_f)` the
contents frozen at opening. *Proof*: §2(g), Statement 1. ∎

**Theorem 3.8 (the repository is a controlled Markov chain).** Under (h1) to (h5), with every draw of
the step taken from fresh randomness `Z_{k+1}` independent of `(Y_0, …, Y_k, Z_1, …, Z_k, U_1, …,
U_{k+1})`, and with leases, pending meetings and item status inside `Y_k`, `P(Y_{k+1} ∈ · | Y_0..Y_k,
U_1..U_{k+1}) = Q_{B_k}(Y_k, U_{k+1}; ·)` for any way the inputs are chosen; given the input sequence it
is a time-inhomogeneous Markov chain, homogeneous within a regime. *Proof*: a sequence driven by a fixed
function of the present value, an outside input and independent noise has this property; LPW §1.2 states
the input-free case. ∎ A seed derived from the log head would not satisfy the hypothesis, which is why
RR draws from the operating system and logs the draw. *Proposition 3.9*: if inputs are drawn as
`U_{k+1} ~ R(Y_k, ·)` the chain is Markov outright with transition law `∫ R(Y, du) Q(Y, u; ·)`; if the
owner's next input depends on earlier repositories he remembers, `(Y_k)` alone is not Markov, while
`(Y_k, his memory)` is (D1 Proposition 13.3). ∎

**Theorem 3.10 (disjoint meetings commute, under conditions).** Two meetings on disjoint pairs, both
drawn from the same `Y_k`, with disjoint batches and with no memo key read or written by both, give the
same `Y_{k+2}` in either order. *Proof*: each reads and writes only its own two folders (I5) and its own
items; its result is a function of its pair's contents, its batch and outcomes, and its own randomness;
no test result one writes is read by the other; renames touch different paths. ∎ (D1 Theorem 13.4; R
Schneider 1990 §3; Shapiro et al. 2011 Definition 2.6.) The conditions matter: if both meetings produce
contents with the same hash of what some model-run test reads, whichever runs first writes the memo
entry from its own fresh draws and the other reads it, so verdicts depend on order; and two meetings
drawn from one state could otherwise claim the same items. Drawing several pairs at once from one state
is a different law of the draw from drawing them one after another from successive states.

**Theorem 3.11 (replay).** Given `Y_0`, every code version, and Λ in order, with every draw and every
outside input's bytes stored in it, the runner reproduces every `Y_k` without calling any model.
*Hypotheses*: every entry present; order kept; each step's code known. *Proof*: every step is a
deterministic function of logged values. ∎ (D1 Theorem 13.5; R Fowler 2005; Schneider 1990.) Steps are
not reordered in replay, even commuting ones: each entry holds the previous entry's hash (I10).

**Theorem 3.12 (what one meeting can carry through the crossing channel).** Let `Y` be any random
variable fixed before the step (for example the other expression's content). Suppose (i) the receiver's
update is origin-blind: `c'_e = R(c_e, μ, x, ω, ξ, κ)`, reading the material `μ` that crossed but not
the sender's ID; (ii) `μ` takes at most `2^{b_μ}` values; (iii) `ξ` is fresh, independent of `(c_e, Y,
μ, x, ω, κ)`; (iv) the batch's questions `x` are independent of `(c_e, Y)`; (v) `κ` is one bit. Then

`I(c'_e; Y) ≤ I(c_e; Y) + b_μ + 1 + H(ω | x)`;

in ungraded mode, with no batch and the decision to take a function of `(c_e, μ, ξ)`, the bound is
`b_μ`.
*Proof.* By data processing and the chain rule, `I(c'_e; Y) ≤ I(c_e, x, ω, μ, κ, ξ; Y) = I(x; Y) +
I(c_e; Y | x) + I(ω; Y | c_e, x) + I(μ; Y | c_e, x, ω) + I(κ; Y | c_e, x, ω, μ) + I(ξ; Y | c_e, x, ω, μ,
κ)`. By (iv), `I(x; Y) = 0` and `I(c_e; Y | x) = I(c_e; Y)`. Then `I(ω; Y | c_e, x) ≤ H(ω | c_e, x) ≤
H(ω | x)`; `I(μ; Y | ·) ≤ H(μ) ≤ b_μ` by (ii); `I(κ; Y | ·) ≤ H(κ) ≤ 1` by (v); and the last term is 0
by (iii). ∎ The outcome term is needed: a good forecaster's content carries information about the world,
so `ω` is correlated with the contents, and an earlier form of this theorem, which assumed the outcomes
independent of the contents, assumed away exactly the regime in which grading means anything. With `m`
items of at most 5 labels, `H(ω | x) ≤ m log₂ 5`. This tightens D1's bound `b + 1 + log₂(n − 1)`: the
partner's identity never enters the update (the D1 verifier's correction).

*Consequences* (M). In RR only the receiver changes, so with `Y = c_f`, the giver's unchanged content,
the dependence between two contents rises by at most `b_μ + 1 + H(ω | x)` per meeting between them. If
both sides rewrite from the same batch (the both-ways arm, not RR), the shared questions and outcomes can
make the two contents dependent even when nothing crosses: `I(c'_e; c'_f) ≤ I(c_e; c_f) + H(x, ω) +
H(ω | x) + 2(b_μ + 1)`, by the same chain rule after writing `I(c'_e; c'_f) ≤ I(U, S; V, S) = H(S) +
I(U; V | S)` with `S = (x, ω)`. Under RR, `μ` is a subset of `m` items with forecasts of at most 5 labels
at `r` bits each, so `b_μ ≤ m(4r + 1)` (for example `m = 4`, `r = 8` gives 132 bits); text would carry
far more (a 400-token passage can carry thousands of bits). What the bound is: a bound on statistical
dependence across the ensemble of runs, carried through the crossing channel and the shared batch. What
it is not: a measure of whether two realised texts are alike. Two identical fixed texts have zero mutual
information, and mutual information equal to entropy means each content determines the other, not that
they are equal. So the bound does not set how fast distinctness erodes, and it is not the content of
"Yes I would say that they always stay two" (C46); reading C46 as distinctness of content is mine (§6).
Realised distinctness is measured directly: pairwise token edit distance and embedding distance between
contents that have met, and in the stub the per-part sign entropy. What the bound does not cover at all:
every rewrite is done by the same model, whose own pull draws contents together whatever crosses (R Perez
et al., ICLR 2025: "chains that started with very different texts converge"; Padmakumar and He, ICLR
2024; D4's toy, the model-prior agreement rising from 0.57 to 0.80 under session targets). That is
measured, not bounded (§5).

**Lemma 3.13 (crossing never locks in).** For a non-zero margin and finite β, `0 < p < 1`, so both
crossing and not crossing have positive probability at every closing step and no repository is
absorbing because of the crossing function alone (D1 Lemma 15.6, for its Bayes form). A greedy choice
(cross exactly when better) lacks this. ∎ In floating point this needs a bound: with stated forecasts the
per-item margin is at most `log₂(1/ε)`, and `p` rounds to 1 in double precision whenever
`β(log₂(1/ε) − θ) ≥ 53`, for example β = 4 with ε = 10⁻⁴, or β = 8 with ε = 0.01 (checked by script). So
the basis requires `β(log₂(1/ε) − θ) < 50`, which keeps `1 − p ≥ 2⁻⁵⁰`, within reach of a 53-bit
uniform; under code-length scoring the per-item margin is clipped to `log₂(1/ε)`. D1's unscaled form,
`1/(1 + 2^{−ΔL})`, equals 1.0 in double precision from ΔL = 53.

**Theorem 3.14 (the frozen start).** If no way to earn a tag exists, no tag can change; then `G_k` has
no edges, and the only steps that change any expression's content are arrivals and resumes (basis, item,
work and lease events still change `Y_k`). *Proof*: under RR tags change only through tests (I8); no
tags, no edges (W C45). ∎ Today's obelisk-v4, with no expression and no way to earn a tag, is this fixed
point (D6 §2.0; D1 Corollary 15.2). Under RR a first test is what leaves it; under the reading in which
simulation decides, a within-expression simulation that can confer a first tag.

**Theorem 3.15 (dying out is absorbing with respect to meetings within a regime; dormancy is not).** An
expression with no tags is never drawn for a meeting again until a basis event changes a test it then
passes, or its own session is resumed and its new content earns a tag; one whose tags nobody else holds
is not drawn until an arrival, another expression's tag change, or its own resume gives it an edge.
*Proof*: both have degree 0 in `G_k`, and content changes only in meetings or its own resume. ∎ (D1
Theorem 15.8, stated for a design without resumes; the resume clauses are added here.) This is one formal
sense of "die out or evolve" (report): absorbing with respect to meetings, revivable by a resume.

**Theorem 3.16 (arrivals keep it moving).** If arrivals occur at infinitely many steps, `Y_k` changes
infinitely often; if moreover each arrival's content is new with probability at least `p > 0`,
independently, the repository is not uniform forever, with probability 1. *Proof*: the first is
immediate; the second by the second Borel–Cantelli lemma (D1 Theorems 15.3, 15.4). ∎ Neither says
anything about diversity among long-lived expressions.

**Lemma 3.17 (the grade is proper; the normalised gain is not).** The log score is strictly proper;
`g = L(x | B) − L(x | B, c)` differs from `−L(x | B, c)` by a function of the outcome alone, so it is in
the same class; `(L(x) − ℓ)/L(x)` has Gneiting and Raftery's skill-score form, "generally improper". (R
Gneiting–Raftery 2007 §2.3, §3, §4.1, checked against the journal in RS V1 and V2; Bernardo 1979's
uniqueness holds for three or more outcomes, and "unique" without that condition was refuted in RS V2.)
Propriety holds for the distribution the model actually assigns; for text it needs a normalised
distribution, so either the item's outcome is scored as a closed set of labels, or the text is scored
with an end-of-sequence token and a pinned tokenizer (RS; D1 verifier). Flooring by mixing keeps the
score proper for the floored forecast. ∎

**Lemma 3.18 (bits as log wealth; an identity).** §2(d). ∎

**What no theorem here covers.** That any expression improves in any sense (it rests on unwritten
tests or an unsettled reading of how tags are earned, the score and the items); that anything ever
reaches `foundational/`; that the crossing function beats other choices (the optimality results for
proportional imitation assume a stationary bandit and one observation per round, which fail here, R
Schlag 1996 via RS); that no mark of origin survives in the text (R Panickssery et al. 2024); that an item
a human wrote after reading the expressions is unknown to them (R Perdomo et al. 2020: convergence needs
smooth, strongly convex losses, which fail for text); that two contents stay distinct under a shared
batch and a shared rewriting model; that the twelve tags are independent (the hostile check found 20
clean pairs, 39 with notes, and 7 tied, among them `covariant` needing `parameterizable`; tags-names
ledger); and that the whole converges under an unbounded stream of arrivals (R RS "other").

---

## 4. Repository and software

### 4.1 Layout

**What is settled on disk today** (W C12; W W2899, W2900; obelisk-v4 as of 2026-12-01):

```
obelisk-v4/
  README.md           the design, quoting him (quotes are scaffolding: C05)
  TAGS.md             the one repo-wide tag directory (C04); its name and one-file form are the agent's choice
  germs/README.md     each area root has a README that says nothing about tags (C04)
  conceptual/README.md
  formal/README.md
  foundational/README.md
  system/README.md    the basis (C12); no folders inside are settled (W2900)
  works/README.md     the constructions (C12); contents not settled
```

No expression exists, no remote exists, and every commit so far went straight to `main`, local only
(tooling ledger). `.gitignore`, written by an agent at the first commit, still names `.pixi/`,
`__pycache__/` and `.DS_Store`, which no word of his set up (tooling ledger, Tension 13). Not on disk,
and open: the label folders at the area roots (agreed at turns 57 and 58, "PROXIES" at W2900; the fork on
where a tag's standard lives, F36); the "3-5 files at each of 4 roots" of turn 37 (which four roots, and
which files, he has not said; README quotes the phrase without saying); the menu of 8-10 folders inside an
expression (the fork on what sits inside an expression, F37).

**What the running system adds** (RR, [mine]; none of it goes on disk before he settles it). The
canonical repository belongs to the runner's operating-system user; sessions work in their own working
trees and register by handing their folder to the runner.

```
<area>/<id>/                one folder per expression, its content only
works/<id>/                 one folder per work: member IDs pinned to content hashes, how they fit, the declared use
.git/v4/runner/             readable only by the runner's user:
  log/                      the step log: append-only entries plus a content-addressed store of every model
                            input and output and the bytes of every outside input
  memo/                     test results, keyed by (test ID, test version, hash of what the test read)
  items/                    questions, sealed keys, outcomes, pending meetings with their sealed forecasts
  procedures/               test procedures, if any are written
  state/                    leases with expiries; session ID -> expression ID
.git/v4/view/               written by the runner, readable by sessions:
  ledger.tsv                the ledger view, regenerated from git history; never edited
  current/                  the current view: every registered expression's present content
.git/hooks/reference-transaction   the local check on updates of main
```

Keeping these under git's own directory makes them local and untracked without a `.gitignore` line:
"git ignored or whatever" (turn 29) by construction (D3). Three cautions from the verifiers: git does
not carry `.git/v4/` or custom refs in an ordinary clone; empty folders are not tracked; and the step
log must therefore be copied off the machine on a schedule (M; W W2886 "do it. use your judgement on
where", said of another gitignored record of his words, an analogy of mine; T51 agent report: "Every
Claude transcript for this repository older than 00:04 UTC today is gone from disk."; T52 agent
report: "Over half your archived words depend on one cache file."). What of a session persists is the
fork on that question (F38; turn 1): in RR the folder holds what the session expresses, his messages are harvested outside
the tracked tree (as v3's `inbox/will-said/` is today), each transcript's hash sits in its birth entry,
and the transcripts are copied off the machine with the step log.

**His words.** Outside the tracked tree, never edited, retrievable when an agent is unsure, as v3
does today with its git-ignored `inbox/` and lookup tool (RR [mine]). The grounds: "wills words the
words themselves should never ever be edited" (turn 40, an idea since W2900); "zero quotes anywhere" in
the eventual repository (W C05); and, before v4, of v3's tool for his words about A (v3's term): "i don't
want it to be all of a sudden like overrulling the technical meaning of things. i want it to be
retrievable when there is agent ambiguity." (turn 2), which is a v3 context and an analogy here. This is
the one place that meets both "never ever be edited" and "zero quotes anywhere" (D3; D6 X26). The step
from today's quoted scaffold to an unquoted repository is exactly where words can be put in his mouth, as
the four "rules" were at W2902; each unquoted statement then needs a check against his kept words (D6).

### 4.2 Formats

**An expression's folder.** Any files the pair writes. Its label is the first `#` heading of the first
Markdown file in path order (D3). Never inside: tags, its own ID or area as data, another expression's
ID or path (RR's extension of C47; F33), shared code that anything outside imports, the session
transcript. RR prescribes no subfolders; his menu of 8-10 is open (F37).

**Input to a sub-session** (D3 §8.4, [mine]). The expression's files in byte order of relative path,
each as `<<<file: relative/path>>>` followed by its text; binary files as path plus SHA-256. Paths are
relative to the folder, so the ID, area and tags never appear. Identical trees give identical bytes. If
the content plus the items exceed the model's window, the cut is a stated parameter.

**Commit messages** (RR, [mine], after D3 and D6). Only the runner writes commits that touch expression
folders. A commit's message carries git trailers (parsed by `git interpret-trailers --parse`, R
git-interpret-trailers):

```
tags: <label of each expression whose tags changed>

V4-Kind: close
V4-Tags: e3m8kq0vx7tda=+coherent,+falsifiable,+indexable
V4-TagDir: <hash of the tag directory's version>
V4-Area: e3m8kq0vx7tda germs -> conceptual
V4-Basis: <hash of the basis manifest>
V4-Log: <hash of the step-log head>
```

`V4-Tags` appears only for expressions whose tags changed in that commit (or at birth), and names tags
by name against the directory version in `V4-TagDir`, so that a tag renamed, replaced, added or removed
never changes the meaning of an old commit; the runner also keeps the 12-bit masks in the step log. No
pair, partner or crossing record appears in git, not even in the subject line, which names only the
expressions whose tags changed: who met whom stays in the step log, so git history shows dispositions,
not encounters (M; D1 §17). The present tags are the fold of `V4-Tags` lines along `main`'s first-parent
chain; none if none (D3). `V4-Basis` names a manifest file listing the hash of every basis part, so "the
basis at a version" is a defined object (D3 verifier). Kinds: `arrival`, `close`, `resume`, `work`,
`basis`, `design`. This record (tag changes in tracked commits, with an untracked view built from them)
has the shape of the first report's fork-4 pick ("cases and tag-change events are tracked files. The
local ledger is a view built from them."), put to him at T01 and dismissed with forks 3 to 7 at T02; RR
revives it (the fork on where records live, F27).

**A step-log entry** (RR, [mine], after D1 §17, D3 §9.1, D4 §5.7). One JSON object per step: index;
kind; hash of the previous entry; parent commit of `main`; hash of `Y_k`; the pair and the meeting ID;
the item IDs; the logged draws; the sealed forecast hashes; the outcomes; the scores and the margin; the
crossing draw and decision; the hash of the material that crossed; for every model call, the hash of its
exact input bytes and of its exact output bytes (the bytes themselves in the store), the model ID and
weights hash, token counts and cost; the hash of every outside input (the bytes in the store); every test
run and verdict; the leases taken, released or expired; the tag and area deltas; the runner's code
version.

**The ledger view** (`.git/v4/view/ledger.tsv`, regenerated, one line per expression, D3):
`id  mask  tags  area  label  last-step  last-tag-step`. The page handed to a new session is a few
lines pointing to it and to the current view, never a dump, and states tags and places, never standing.

**Items** (RR, [mine], after D3 with its verifier's fix). Posting writes the question, the outcome
labels and a commitment `H("v4-item" ‖ len ‖ salt ‖ len ‖ ω)` with a 256-bit salt to the runner's item
store only, never to the tracked tree or to anything a session can read; at resolution the runner opens
`(salt, ω)` and checks the commitment. Items whose answers come from the world later carry their
resolution procedure and date instead. Every item is used in at most one meeting and then retired.

**The tag directory**, for software: the twelve names in his order; the four column sets; the placement
map as one named choice (today "Open. No assortment is settled."); its own version hash, named in every
commit; and, if tests are ever written, each test's ID and version, what it reads, its thresholds and its
k-of-n verdict condition, with the procedure itself in the runner's store. C05 means the eventual file
states these without his words.

### 4.3 Execution

**The runner** is one program, run as its own operating-system user, the only writer of `main` (M; the
D5 verifier's fix for enforcement that was only asserted). It acts on four kinds of trigger:

1. **Session events.** In Claude Code: `SessionStart` (with `source`), the first `UserPromptSubmit`
   that carries the human marker, and `SessionEnd` (queue only). For Codex, Cursor and ArkenOS: a
   harvester that reads their transcript folders. A session that ends without a final registration is
   finished at the next session start or by a periodic sweep, because `SessionEnd` "can't block session
   termination" and has a 1.5-second default budget (R vendor hooks reference); its lease then expires.
2. **Item events.** Opened (sealed) and resolved (key opened). When the last item of a pending meeting
   resolves, the runner closes that meeting.
3. **Owner acts.** A basis change; a work configuration; a command to run meetings (`v4 round`, with a
   count and a cost cap). Each is authenticated outside any session, by a confirmation on a terminal that
   session tools cannot reach or by a separate operating-system account, so the LLM half of a session,
   running as his user with Bash, cannot issue one.
4. **A background loop**, if he wants the "Out in the sense that the system itself evolves naturally"
   form (L C53): meetings opened at a budgeted rate while items are open. RR [mine]: on command until the
   stub and language-model simulations (§5) have run; then the loop, with a daily cap.

Steps run one at a time (§2(g)). Each sub-session is a plain model call with no tools, built and parsed
by the runner; where tools are needed, a sandbox holding only that folder, with no `.git`, as a user
that cannot read the repository (§2(a)). Every call has a token budget and a timeout; a step that fails
is logged as an aborted step that changed nothing (a self-loop: "there is a null transition (q1, q2) →
(q1, q2) if no others are specified", R Aspnes–Ruppert 2009, via RS).

**Costs per step.** Prices per million tokens, fetched by lane C4 on 2026-11-30 and matching the vendor
table cached 2026-11-03: Haiku 5.5 $0.10 in / $0.50 out (for prompts up to 100,000 tokens), Sonnet 5.5 $2
/ $10, Opus 5.5 $4 / $20; Batch API −50%. Thinking is billed as output: Opus 5.5's cannot be turned off
(a request to disable it is rejected at every effort level); Sonnet 5.5 rejects `disabled` and turns
thinking off only through `between_tools` at effort `high` or below; Haiku 5.5 runs adaptive thinking by
default and accepts `disabled` at effort `high` or below (R vendor model table). RR [mine] turns thinking
off for Haiku and Sonnet sub-sessions where the API allows it; Opus figures are floors, and so is any
figure for a run that leaves thinking on. Sizes are assumptions, unmeasured: content up to 8,000 tokens,
a batch of 4 items, a forecast of 500 tokens out, a rewrite of up to 8,000 tokens out, a test call of
10,000 in and 1,000 out, and every test verdict a k-of-n majority of `n` calls, shown at `n = 1` and
`n = 5` (recomputed by script):

| step (RR) | calls | Haiku | Sonnet | Opus (floor) |
|---|---|---|---|---|
| arrival: up to 12 tests on new content | ≤ 12n | $0.018 / $0.09 | $0.36 / $1.80 | $0.72 / $3.60 |
| graded meeting, nothing crosses | 2 forecasts | ≈ $0.002 | ≈ $0.04 | ≈ $0.08 |
| graded meeting, one crossing with retest | + 1 rewrite + ≤ 12n tests | $0.025 / $0.097 | $0.50 / $1.94 | $1.00 / $3.88 |
| the keep check, if on, at K items | + K forecasts | + ≈ $0.001 K | + ≈ $0.021 K | + ≈ $0.042 K |
| one changed test, rerun at 500 expressions | 500n | $0.75 / $3.75 | $15 / $75 | $30 / $150 |
| all twelve tests changed, at 500 expressions | 6,000n | $9 / $45 | $180 / $900 | $360 / $1,800 |
| code-length scoring on a local model | forward passes only | no fee; time on his 24 GB M4 unmeasured | | |

(Two figures in a cell are `n = 1` / `n = 5`.) For comparison, the designs' own figures: D1 as written
$0.0075 / $0.149 / $0.299 per meeting, which the D1 verifier corrected to $0.022 / $0.437 / $0.874 in
steady state before thinking tokens; D2 about $1.20 per meeting and about $24 a day at two meetings per
session; D3 $0.07 to $0.14 for a forecast-only meeting, $0.40 to $0.85 with rewrites; D4 about $0.02 /
$0.34 / $0.68 for its twenty-call meeting, which its verifier found leaves out the audit and the tag
tests; D6 $3 to $15 if each rewrite is an agentic session with tools (anchors: SWE-agent $1.59 to $2.59
per resolved task, OpenHands "$3 per instance", via C4). A change to one test reruns only that test,
because the memo is keyed per test; the price of "can always come back to the tags and make change" (C34)
is the table's last two rows, shown before it is paid. Human time per meeting: zero in RR. Set against
"… no i'm not paying $100 for you to run what is probably a bullshit test in the first place" (W1521,
before v4) and "don't be super aggressive with token spend." (W2662, before v4), every run above a few
dollars waits on his word.

### 4.4 Logging and replay

Every step is in the step log; every commit on `main` names the log head; replay walks the log from the
first entry, reads every logged draw, every stored forecast or stored log probability, every stored test
output and the stored bytes of every outside input, recomputes every score, verdict, placement and tree,
and never calls a model (Theorem 3.11; D3 §9.2). It then checks that the replayed contents equal
`main`'s committed folders at every commit that touches them, and equal the current view at the log
head. What replay checks is the record. Two further checks (M): the chain of entry hashes; and, for each
commit, that the tags it states are the tags recomputed from the memo and the log (so a commit message
cannot assert a tag change that never happened; the D2 verifier forged one past a hook that trusted the
message, in git 2.50.1).

**Origin, by layer** (D3 §9.5, D1 §17, [mine]):

| layer | does it say who gave what? | RR |
|---|---|---|
| an expression's content | no field says; material is rewritten into the receiver's own terms | origin-blind by construction, and registration refuses content that names other expressions (I6) |
| git trees and blobs | never: a tree carries no author, time or parent (R C4 §1.6, run locally) | nothing to do |
| git commits | author, time and parents; messages could name partners | messages carry tag deltas, the tag-directory version and the log head only, and the subject names only expressions whose tags changed; whether author and time are neutralised is the fork on origin in git (F23) |
| the step log | yes: pairs, IDs, material hashes | needed for replay and rollback; no sub-session ever reads it, and no session can |
| the style of the text | yes, and stripping labels does not remove it (R Panickssery et al. 2024) | measured: an origin classifier on crossed material should do no better than chance (R Shannon 1949, perfect secrecy as the measurable form, via D5) |

So the receiver "holds it as its own" (put to him C47) in the sense that nothing in its content says
where anything came from; the system keeps origin once, in a record no expression reads, because replay,
rollback and the next agent's lineage need it [mine; his T50, "it also needs to index both to the context
that existed prior to you and the current state of context", was his instruction for that session's
handoff, and is an analogy here]. Whether "no mark of origin" reaches the record too is his (§7; F33).

### 4.5 Enforcing the one rule, and every mechanism that refuses

**What RR enforces** (I11): a commit that changes an expression's folder must change that expression's
tags, or be its birth. Folder moves need nothing more while `P` is fixed (Theorem 3.4). Basis commits
touch no expression folder while `P` is frozen; design commits are outside the check in RR (the fork on
design and basis commits, F1b), flagged as a conflict with item 6 read literally. The record it checks
(tag changes as trailers in commits, with a view built from them) has the shape of the fork-4 pick he
answered at T02 with "this is not a good way to disposition. fork 1 is right. fork 2 you found a paradox
and expected a clean answer. the rest of them you're just being … reductionist. rewind."; RR revives it
(§4.2, F27).

**Where the check runs, and what each place can stop** (R githooks(5) and gitfaq(7), git 2.50.1; D3's
run; D2 and D5 verifiers):

1. **The runner refuses to make a non-conforming commit**, and it is the only user who can write
   `main`. For commits it makes, the one rule holds by construction.
2. **A local `reference-transaction` hook** on updates of `main`, in its `prepared` state, where "a
   non-zero exit status will cause the transaction to be aborted" (R githooks). In D3's run it refused a
   bad update even under `git commit --no-verify`, and did not run at all with
   `-c core.hooksPath=/dev/null`. It walks every commit from the old to the new value, recomputes the
   tags, and guards every ref under `refs/`, not only `main`.
3. **A full audit** of every commit on `main`, after the fact, which is the only local backstop when
   hooks are bypassed: local hooks are not policy, "a user can bypass these hooks with --no-verify
   without being noticed (among various other ways)" (R gitfaq).
4. **A server-side check**, only if a remote is ever added: "The only safe place to make these changes
   is on the remote repository (i.e., the Git server), usually in the pre-receive hook or in a continuous
   integration (CI) system" (R gitfaq). v4 has no remote; "i do NOT want github to be a loadbearing part
   of the workflow" (W0093, before v4), so a remote would be a mirror with this check, never where the
   work happens.

**Every mechanism in RR that refuses something** [each mine]: (1) the runner refusing a non-conforming
commit; (2) the reference-transaction hook; (3) the write-fence hook on a session's writes; (4)
registration refusing changes outside the session's folder and content that names IDs, area paths or the
tag directory; (5) the runner as sole writer, by operating-system permissions; (6) sandboxes and no-tool
sub-sessions; (7) leases, which keep a held expression out of meetings and other resumes; (8) runner-only
records (log, memo, keys, procedures); (9) authentication of owner acts; (10) aborts of rewrites over the
token budget or the content cap; (11) the basis bound on β and θ. None of these is called a rule, but
each refuses something, and "there is no superseding there is no ruling. there are only expressions and
attributive tags. rules do not exist." (C09) may reach every one of them, not only the commit check; so
may "don't impose any of your … predispositions about rules and system design." (05:28), and, before v4,
"your rules in this session will be to not create rules" (W0739), "… SO MANY … RULES THAT MAKE EVERYTHING
SLOW AND NOT DYNAMIC" (W0664) and "many "don'ts" which become lossy and entropic and expensive" (W1439).
He has also, before v4, ordered checks and hooks out of the way of the work: "what fucking permission
checks? kill them … and then finish your actual job" (W1674); "… THEN FIX THE FUCKING HOOK. WHAT THE FUCK
IS THIS HOOK? …" (W1690). He is the owner as well as half of every pair, so a hook that refuses a
session's writes can refuse him. RR [mine] keeps every refusal off his own typing: a refusal at
registration leaves the session's files where they are and says why, and the only things refused outright
are writes into the runner's record. The audit-only alternative (flag, never refuse) is the option the
fork on refusing or reporting (F1c) now offers for every mechanism in this list, and the one a minimal run
uses (F35). None of these is a person approving a step; turn 29 removed one such approval, by him, of the
top standing.

The proposal of a refusing check came from an agent at turn 27 ("Your one rule, enforced by the check: a
PR or commit that touches a ledgered thing must change at least one of its tags, or the check fails."),
was never answered, and the build stopped at turn 30 ("no you have no idea where my head is at. i'll just
keep axing stuff till i tell you it's time to organize what's left."). Whether a check that refuses is
itself a rule is his question to answer (§7, §9).

**Events.** v4 has no remote, so it has no PRs and no issues; until it does, commits are the events
(D6 X4). If a remote is added, a PR is a batch of commits each of which passes the check, and twelve
labels mirror the tags; "Events that trigger workflows" on a forge include `edited`, `assigned` and
`synchronize`, none of which carries a label change, so "no issue happens or PR event without a tag
changing" read at full width cannot be met there either (R GitHub Docs, via D3).

### 4.6 How the next agent knows

At every session start the pair gets a few lines (W1462) pointing to the ledger view, which lists every
registered expression's ID, label, tags and area, untagged ones last, and to the current view, which
holds their present contents (M; D2 §5.1 "Context Rot": one distractor hurts, four compound it, via
`germs.md`). The pointer is short because the vendor shows only 10,000 characters of injected context (R
vendor docs, D3 verifier). That is a literal list. His word on a handoff asked for more: "not only does
everything you have surfaced in this session need to be made retrievable semantically and economically
by the next agent, it also needs to index both to the context that existed prior to you and the current
state of context that we find ourselves at now." and "then the next pass will be about making it
retrievable to the next agent and also intelligently indexed across sessions. seamless. literally." (T50);
and, before v4, in another task: "… NOT LITERALLY, SEMANTICALLY, YOU'RE MISSING SO MANY MEANINGFUL THINGS
STILL" (W2465). A semantic index over the current view and his kept words, queried with a session's first
prompt, is the fork on retrieval for the next agent (F39); RR [mine] starts with the list and adds the
index once there are enough expressions for the list to fail, at the cost of an index to rebuild and of
near-identical texts surfacing outside meetings. Sessions still running are not listed; whether they are
is the fork on live sessions (F40).

obelisk-v4 has no agent instruction file today; what it says, and whether `AGENTS.md`, `CLAUDE.md` and
`.agents/` must sit at the root (the agent's statement at turn 51, not his), is open (the fork on the
agent file, F24). What of his working words such a file would carry is part of that fork: one thing at a
time (C56, T05); research and measurement before asking (W1722, W1735, W1323); forks and tradeoffs, never
caveated advice (W1717, T49); read back the session before asking; no v3 meanings (C40); labels, not
numbers (W0089). A turn-27 point the agent made itself: an instruction to read a page "is an instruction,
not a guarantee" (turn 29 agent text); the hook that hands the page in is the guarantee, for the tools
that have hooks.

### 4.7 Sessions that continue other sessions

His fullest word on a handoff: "not only does everything you have surfaced in this session need to be
made retrievable semantically and economically by the next agent, it also needs to index both to the
context that existed prior to you and the current state of context that we find ourselves at now. …
seamless. literally." (W T50). And "package this entire session into a capsule and a handoff. then stand
up a new head agent and do the handoff seamlessly … (not nested under you)" (W turn 63). Every session he
starts is a new expression (L W2823), yet a head-agent session that continues another's work, opened with
a pasted boot prompt (C01), is not addressed by any word of his (agents-part4, Open 9). Three readings
(the fork on continuing sessions, F3b): the continuing session is a step of the same expression; it is a
new expression whose lineage the step log records; it is within-unit simulation of the old one. RR
[mine]: a new expression, since a human sent its first prompt (W2823's own test), with the expressions
its boot material named recorded in its birth entry in the step log, never in its content (so a lineage
of the kind T50 asked of handoffs exists, and RR's extension of C47 holds inside the content).

### 4.8 What comes in from v3

"matter of fact let's take this to obelisk-v4 new repo altogether." (W turn 59). The agent's report at
the first commit: "Nothing was copied from v3. No canon, theory, Lean, engine, lab, tools, `AGENTS.md`
or pixi files are in v4 yet." (turn 59 agent text). Nothing in v3 is deleted (W W2899). v3's `engine/`
"should be disaggregated and dissolved. later." (W turn 37). Before that: "now we will consider each
folder not under systematic in a radically different way than we are today. … also i'm looking at the
repo you're working in now i think and you aren't including everything here" (turn 34), which asks that
every v3 folder be accounted for; how each is, now that the folders have changed, is open (v3-relation
ledger). The architecture is not shaped around Lean: "we shouldn't optimize the architecture around the
demands and constraints and meaning of a Lean proof" (W T44); where Lean source would sit is open. "tie in
to obelisk first principles" (T03) pulls against "i did not ask you to … impose your understanding of
"expression" in the v3 repo" (C40); what "obelisk first principles" are for v4 he has not said (§7). What
of v3 comes into v4, in what form and when, he has not said (v3-relation, Open 1). RR [mine]: nothing moves
in by copying; a v3 result enters only as a new expression, written by a session that reads it, which then
earns tags like anything else; no v3 meaning of any word comes with it (W C40). The fork on what comes from
v3 (F25).

### 4.9 What each part buys, and what it costs to keep

He asked for "a really simple system … super easy to implement and maintain" (L turn 27) and, before v4,
for every process to be "justified on NPV terms for adoption" (W0858). RR is not simple. Each part, what
it buys, and what keeping it costs [mine]:

| part | buys | cost to keep | in a minimal run |
|---|---|---|---|
| the runner as its own user, sole writer of `main` | the one rule by construction; sessions cannot forge commits | a second account; every owner act goes through it | no: commits by him, checked by the audit |
| the step log with every model input and output | replay, audit, lineage | storage growing with every call; a format; a copy off the machine | registration entries only |
| item store, sealed forecasts, leases, timeouts | grades that measure foresight; no lost updates | sourcing items; keys; timeouts; recovery | no (no meetings) |
| sandboxes and no-tool sub-sessions | confinement; no tampering with the grader | setup per sub-session | no (no sub-sessions) |
| memo and k-of-n verdicts | stable tags | `n` times every test | only if a test is model-run |
| reference-transaction hook | refusal before a bad update lands | a hook in his way (W1674, W1690) | no: audit only |
| full audit of `main` | catches every bypass | one script run | yes |
| current view | the next agent sees present contents | a rebuild per step | no (commits only on tag change, and no meetings) |
| harvesters for Codex, Cursor, ArkenOS | those sessions registered | three formats to track | later |
| telemetry page and drawings | something to look at | a generator | the ledger page only |
| registration checks on content | no identities leak into contents | a pattern list to keep | a warning, not a refusal |

The minimal run is: tag changes recorded as trailers in the commits that make them, a ledger page
generated from git history, a short pointer at session start, an audit script, and nothing else; no
meetings until he names how tags are earned and what is predicted. It meets item 11 for the expressions
that earn tags, at almost no upkeep. It gives up replay of anything a model did, grading, and any guard
against a session forging its own tag line, which only the audit then catches. Which to build is the fork
on a minimal or full run (F35); §10 builds the minimal one first.

---

## 5. Dynamics

### 5.1 What a population run this way is predicted to do

Each prediction names its ground. "Toy" means D4's stand-in simulation (24 signed parts per content, a
hidden goal, a rewriting model with its own pull, 4 seeds; its script lived in the scratchpad and the
numbers in D4 §9.2 are the record). Its own author lists what it cannot speak to: text parts are not
independent bits, real rewriting cycles and converges more than its noise term allows, and its tags are
trivial functions of parts. Its verifier reran it at D4's stated default and found the central result
does not survive there (below).

1. **Nothing moves until a way to earn a tag exists** (Theorem 3.14); under RR, a test.
2. **Early isolation.** With one random tag each, 92% of pairs cannot meet; with two, 68%; with three,
   38% (R C3, via D2). Which tags are earned first decides who ever meets: path dependence (R RS
   "pairing"; Riolo's tag groups are "transient").
3. **The gate dissolves as tags accumulate.** In the toy the share of pairs that may meet rose from
   0.87 to 0.98 as mean tags rose from 4.8 to 6.2 (D4 Q1); requiring two shared tags gave 0.60 to 0.81
   (Q8). Then the draw, not the gate, decides who meets (Theorem 3.2).
4. **No inflow, sameness; inflow alone not enough.** With no arrivals the toy's spread fell to
   0.00–0.07 under strong selection, and after the goal moved there was no recovery at all, frozen at
   −1.13 bits per item (Q9, Q12) (R voter and Moran absorption; Axelrod's culture model, via D6). In RR's
   own arm (worse takes from better, receiver check off), arrivals at one per 200 meetings (λ = 0.005)
   gave partial recovery after the goal moved (−0.96 → −1.21 → −0.89), and at one per 50 (λ = 0.02) none
   (−1.06 → −1.22 → −1.13, the same as the frozen arm). Full recovery came only with the receiver check
   on, which RR keeps off: each-takes with the check at λ = 0.005 went −0.75 → −1.13 → −0.74, worse-takes
   with the check −0.73 → −1.14 → −0.73 (D4 §9.2). Without the check, every λ > 0 ended with a worse
   audit than λ = 0 (−1.12 to −1.19 against −0.91, D4's inflow table). No band of arrival rates is known
   for RR's configuration; the stub measures one.
5. **Direction decides everything when nothing filters.** Unchecked, "better takes from worse" ran
   selection backwards (this arm is not a test of his C36 musing, which is hedged throughout and claims
   nothing; the sources are set beside it in M-merging): audit −1.11 → −1.65, goal agreement 0.32; "each
   takes from the other" selected nothing (−1.41); "worse takes from better" grew contents from 6 to 21
   parts and the gain vanished under the log score (−1.12) (Q1).
6. **A check by the receiver on its own record made every direction improve** in the toy, at 30 record
   items: worse-takes −0.78, better-takes −0.93, both −0.75 (Q11). **But at D4's own default of 8 record
   items its verifier got −0.887, and with forecast noise of standard deviation 1.0, −1.005, no better
   than an empty expression (−1.00).** So the check is only as good as the evidence in the record, and
   its size must be set from measured forecast noise.
7. **What is graded is what is selected.** Grading against what the next session brings pulled the
   toy's population toward the rewriting model's own prior (prior agreement to 0.64, and to 0.80 with
   the check; goal agreement 0.53–0.59), not toward the goal (Q5, Q12). A proxy 25% off the owner's goal
   locked the population onto the proxy (goal agreement 0.745, audit −1.08 against a best of −0.70); the
   check did not help (Q10). (R Perdomo et al. 2020; Gao, Schulman, Hilton 2022; Campbell: "it was an
   'outside evaluator' who uncovered the problem", via D4.)
8. **The one rule as a discarding filter slows or stalls.** With loose tests it undid 13–14% of meetings
   and slowed improvement (−1.19 against −1.12); with strict tests 74–83% of expressions never held a tag
   and never met, and only 4.5–19% of meetings changed any tag (Q7, Q12) (R Soros, Cheney, Stanley 2016).
9. **The shared rewriting model homogenises** whatever crosses: "chains that started with very similar
   texts diverge while chains that started with very different texts converge" (R Perez et al., ICLR
   2025); "Writing with InstructGPT reduces lexical diversity" (R Padmakumar and He, ICLR 2024); AI
   assistance "significantly reduces the diversity of people's writing" (R Li et al., CHI 2024); all via
   D4. Mixing model families is no fix on the evidence read: in a multi-model chain "combining Llama,
   Mistral, and Gemma leads to the steepest decline" (R Mohamed et al., ACL 2025, via D4).
10. **Rewrites cycle.** "in 87% of chains, over 93% of mutations revisit a previously seen structural
    form" (R Gurkan et al. 2026, one parent, no selection, via RS); successive paraphrasing falls into
    "a 2-period cycle" (R Wang et al., ACL 2025, via D4). Toy revisits: 1–5% in most runs, 10–12% for
    both-ways with the check, 15–19% when crossing could only replace.
11. **No incumbent.** In every toy run the most common founder held under 5% of all parts on average
    (at most 6.7% in any seed), with no score carried between meetings (the "no tally" of the agent's
    C55 set, which RR repeats).
12. **His own reading shapes the next prompt.** He reads the repository; his next prompt is partly made
    by what he read (R Perdomo et al.). In RR his prompts are inflow, never items, so this shapes what
    arrives, not what grades.

### 5.2 Failure modes and their guards

| failure | what happens | guard in RR | what remains |
|---|---|---|---|
| frozen start | no way to earn a tag, so nothing moves | under RR, a first test for one `germs/` tag, reachable by ordinary sessions; under the reading in which simulation decides, a within-expression simulation that can confer a first tag | how tags are earned is his (F4, F5) |
| absorption | one content takes over | arrivals; bounded crossing (`b_μ`, `b_tok`); distinctness measured directly (edit and embedding distance) | no theorem for unbounded arrivals; the bound is on dependence, not distinctness |
| dilution | arrivals swamp selection | meetings per arrival set from a band the stub measures for RR's own arm | in D4's toy, without the check, no arrival rate recovered fully |
| homogenisation by the model | contents drift toward the rewriting model's prior | forecasts cross, not text; telemetry of the model's pull | measured, not bounded |
| objective hacking | an agent alters what grades it (R DGM) | sub-sessions without tools; procedures, keys, memo and log readable only by the runner's user; runner sole writer; owner acts authenticated outside sessions | an expression can still be vague; a vague forecast costs `log₂|Ω|` per item |
| performativity | items shaped by what they grade | items only from sources no expression can shape; work members excluded from their own work's items | his own reading of the repository |
| proxy | the grade drifts from the goal | an audit set of items never used in meetings; the gap between meeting scores and audit watched | the audit is as good as his sense of the product |
| luck | one outcome cannot tell luck from merit (R Schlag; Brassard–Broadbent–Tapp) | batches of `m` items; per-item margin; probability, not threshold | small batches stay noisy |
| record overfitting | reusing the same record leaks it (R Dwork et al.; Blum–Hardt, error growing like √k) | if the keep check is on, check items from a pool that never crosses, each used once per expression; the check is a single bit | watch record score against audit |
| test flicker | a verdict flips while content stands still | k-of-n verdicts; flip rate measured before a test goes live | cost of n runs |
| stalls | the literal one rule discards neutral changes | RR keeps every step in the log and registers per expression | his answer to C56 |
| gate dissolution | everyone shares a tag | density on the telemetry page | his "collect all of the tags" against his gate |
| mass retest | a test change reruns its holders' tests (one test at 500 expressions: $15 at Sonnet with n = 1, $75 with n = 5; all twelve: $180 to $900) | memo keyed per test; shown before it is paid; Batch API | cost |
| hook bypass | `--no-verify`, `core.hooksPath` | runner as sole writer; full audit | locally, only the audit catches it |
| nondeterminism | model outputs differ on rerun | store every output; replay reads them | none for replay |
| crash mid-step | half-written state | nothing reaches a ref until one compare-and-swap; aborted steps logged | temporary files |
| races | two writers at once | one step at a time; compare-and-swap on `main`; leases with expiry on live and pending expressions | concurrency is serial |
| lost update | a resume or a meeting writes over the other's change | resumes start from the current view under a lease; contents frozen from opening to closing | lease expiry must be tuned |
| outcome leak | an item's answer reaches a later predictor | every item used once; records readable only by the runner's user; check items never cross | outcomes are public in the world once resolved |
| refusal in his way | a hook or check blocks his own work (W1674, W1690) | nothing refuses his typing; registration refusals leave files in place and say why; audit-only option (F1c) | each refusal is still a refusal (§4.5) |
| tools without hooks | Codex, Cursor, ArkenOS sessions | harvester; the runner refuses changes outside the session's folder at registration | late, unfenced registration |
| empty sessions | about ten a day as untagged germs (R `germs.md` R2.3) | untagged listed last; never fed in bulk to new sessions | ledger grows by thousands a year |
| loss of records | transcripts wiped once (T51); words on one cache file (T52) | step log and his words copied off the machine | where the copy goes is his |
| origin through style | models tell their own text (R Panickssery) | forecasts cross, not text; origin classifier measured | cannot be removed from text |

### 5.3 The first simulation to run: a stub, with no language model

It answers numbers the first decisions turn on, which no source gives for this system: "only ask after
you have run the math or some sort of formal reasoning." (W W1735). It is computer science in the sense
of C55, throwaway, and lives outside both repositories (W W2899). It is a stub, not "the toy world we
build" of T01.

**Model** (M; D4 §9.1 extended with D6 §6.2 and the verifiers' fixes):

| element | setting |
|---|---|
| content | `c ∈ {−1, 0, +1}^24`, 24 parts, absent, plus or minus |
| tags | 12 tags in 4 columns of 3; parts numbered 1 to 24, tag `t` holds iff block `{2t−1, 2t}` is non-empty with no two opposite parts ("loose"), or both parts present and agreeing ("strict") |
| goal and pull | hidden owner goal `g ∈ {±1}^24`; the rewriting model's own pull `μ_m`, independent of `g` |
| items | 3 signed slots `z`; outcome `ω ~ Bernoulli(σ(⟨g, z⟩))`; a forecast is `σ(⟨c, z⟩ + ε)`, `ε ~ N(0, s²)`, `s ∈ {0, 0.5, 1.0}` |
| audit | 3,000 fixed items never used in meetings (−1.00 bits per item is an empty content; about −0.70 is the best) |
| arrivals | Bernoulli(λ) per meeting, `λ ∈ {0, 0.005, 0.02, 0.1}`; each slot filled with probability 0.25; filled with the goal's value with probability 0.1, else biased toward `μ_m`; with probability `ρ ∈ {0, 0.8}` copied from an existing holder (a session that read the repository) |
| kernel | crossing off; worse takes from better (RR); better takes from worse; both; batch `m ∈ {1, 4, 20}`; acceptance `β ∈ {0.5, 1, 4}` on the per-item margin; budget of 1 or 2 parts; rewrite noise toward `μ_m` with probability `α ∈ {0, 0.2, 0.6}`; receiver check off, `K = 8`, `K = 30` |
| registration | (a) discard any step that flips no tag; (b) RR: log every step, register per expression on its own mask change; (c) folder moves only |
| placement | the five maps of §2(e), tag loss allowed |
| draw | vertex then neighbour (RR); uniform edge; tag first |
| item source | the owner's goal; the next arrival's content (performative); a proxy 25% off the goal |
| goal move | 30% of the goal's parts flip at meeting 10,000 |
| size | 100 founders, 20,000 meetings, 4 seeds per cell |
| design | the RR baseline with one factor varied at a time: 30 cells. As tabled, a full factorial would be 4,199,040 cells (559,872 if placement and the two registration readings that do not change the dynamics are computed after the fact from the same runs), about 4.5×10¹⁰ meetings at 4 seeds, which is not feasible (counted by script) |

**Measures**, every 500 meetings: audit score; goal agreement; model-prior agreement; spread (mean
per-part sign entropy among holders); parts per content; gate density and mean tags; untagged share;
registered share under each reading; tag flips per meeting; back-moves and area counts under each map;
exact revisits; the most common founder's share of parts.

**What the numbers decide** (M; each threshold is stated before the run, as registered reports do, R
Scheel et al. 2021 via D2):

- *What the one rule registers.* If under reading (a) fewer than 20% of meetings register and the audit
  ends more than 0.05 bits per item worse than under (b), the discarding reading stalls; that number goes
  to him with the question (§9).
- *The placement map.* Back-moves per 1,000 meetings and the share that ever reaches `foundational/`,
  per map, at the measured loss rate.
- *Inflow.* The band of λ in which, after the goal moves, the audit returns to within 0.05 bits of its
  best and spread stays above 0.3.
- *Direction.* Whether, with `s = 1.0` and `K = 8`, any crossing beats "crossing off" by at least 0.02
  bits per item; if none does, the receiver check needs a larger `K`, or crossing stays off until the
  language-model run.
- *The item source.* If next-arrival items raise model-prior agreement above goal items by more than
  0.1, sessions are inflow only (RR's setting stands); if not, the fork reopens.
- *The gate.* Density against mean tags; if density passes 0.95 by a mean of 6 tags, the gate no longer
  selects, and the draw's law is the real choice.

**Cost.** No model calls. A few hundred lines of Python with NumPy; one cell is timed on his machine
before any time per cell is quoted; one working session of an agent to write, run and report (R vendor
average "around $13 per developer per active day", via D3).

### 5.4 The second simulation: with language models, before any real use

Precondition (R and M, D4 §9.4): he names one product domain where items with hidden, checkable answers
can be produced in volume, such as a held-out question set he holds the answers to, or a public stream
that resolves after the pinned models' training cutoff (R LiveBench; ForecastBench "questions about
future events that have no known answer at the time of submission", via D6). Without it this cannot run;
that is a requirement on him, not on the design (D4 K14).

| element | setting |
|---|---|
| founders | 24 expressions from short human-started sessions in the domain, up to 2,000 words each |
| items | 1,500 for meetings and 300 for the audit (never used in meetings), 2–5 labels each, each meeting item used once, keys readable only by the runner's user |
| kernel | §2(c) exactly, one pinned model tier for forecasts and rewrites |
| arrivals | one per 200 meetings, and one per 50 as a second setting, made the same way as the founders |
| length | 1,000 meetings per arm, one at a time |
| arms | no crossing (forecasts and records only); RR; unchecked both-ways; worse-takes with the check |
| cost | priced from §4.3: 1,000 meetings per arm from about $2 at Haiku if nothing crosses to about $97 if every meeting crosses with `n = 5` tests (Sonnet: $42 to $1,940); arrivals about $1.80 per arm at Haiku and $36 at Sonnet (`n = 5`, 20 arrivals); D4's own figure, about $17 per arm at Haiku and $340 at Sonnet, priced its twenty-call meeting, not this kernel; **plus** the audit, the term D4 left out: 300 items for every distinct content, re-scored every 50 meetings, which its verifier put at 60,000 to 200,000 forecast calls per arm, about $70 to $230 at Haiku and $1,400 to $4,600 at Sonnet at one item per call (several items per call, or code-length scoring on a local model, cut this); **plus** the tag tests on every changed content |

**Outcomes that change the design** (D4 §9.4, kept, with the audit included): no arm beats "no crossing"
on the audit after 1,000 meetings → crossing adds nothing in text; fall back to forecasts, records and
self-revision only. Kept fraction below 2% → the check is too strict for text forecast noise. Near
revisits (cosine ≥ 0.95) above 30% → cycling dominates. Diversity down more than 50% while the audit
gains under 0.1 bit → homogenisation outruns selection. Meeting scores rising while the audit falls for
200 meetings → a proxy; change the item source. Tag flips under 1% of meetings → a discarding one rule
would stall. Untagged arrivals above 50% → entry tests too strict. The model's pull rising across
meetings → its attractor dominates. Replay mismatch → stop.

---

## 6. Grounding: where the philosophical science is structural, and where it is analogy

His standard: "you need to actually get back to philosophical science here that's the best grounding.
the Levin's and Deacons and Hoffmans of the world. the computational biologists. the Wolframs. and then
the plato and aristotlean understandings. as well as the von neumann and shannon interpretations of
this. like we should always kind of be thinking along these lines" (C10, said about what `works/` is;
"always kind of" is his hedge). For the design of a meeting he said it is computer science, done
seriously (C55, paraphrased). No obelisk-v4 file records C10 (grounding ledger, Tension 9). Before v4,
an agent-written audit brief for v3's ArkenOS files, to which he said "good with me. let's keep moving"
(turn 24), named as a failure mode "Outside grand-claim material is imported as a source". The brief's
wording is the agent's, its subject was v3 (other items speak of A, the cone and canon), and his "good
with me" went to that audit; whether his named thinkers count as such material he has not said. §7 item
59 checks RR against the brief's general items.

Marks, after D5: **S**, structural: the mathematics or logic carries over and its hypotheses hold or
plausibly hold here; **P**, partly: it carries, but a named hypothesis fails or is unchecked;
**analogy**: the shape only. CS for every mechanism, philosophical science for what each mechanism is forced
to be (D5).

| thinker | what is used | where it lands | mark |
|---|---|---|---|
| **Shannon** | 1951 prediction experiment and the "identical twin" (read by D5); code length equals accumulated log loss; equivocation (1948); perfect secrecy (1949) | the grade and why one pinned model scores both sides; the purpose measure E; the test of "no mark of origin" as a classifier at chance | S for code length and the twin; P for the equivocation estimate through a model |
| **von Neumann** | description and constructor; "it is simpler to build from a description than to copy an object"; the constructor, copier and controller fixed, only the description varies; 1928 normal form; chance "breaks its own way through" | the folder is a description a later session constructs from; the basis is the part that must not vary; forecasts made in ignorance of the other's; the arbiter chooses where chance enters | S in logic for description and constructor; P for games |
| **Hoffman, Prakash, Fields** | conscious agents as Markov transition laws (their "kernels"); joins keep their parts; iterated joint laws fuse; fitness beats truth, with its exception for payoffs monotone in the truth; Fields and Glazebrook's board, each side scoring its own prediction error | the meeting kernel's formal type (Theorem 3.7); works reference members; repeated crossing converges; the grade must be a proper score on real outcomes; the runner as a board that belongs to neither | S for Markov transition laws; P for the fitness-beats-truth theorem and the free-energy games, whose hypotheses are a model |
| **Levin** | gap-junction signals with "no metadata on that signal marking its origin", "a kind of false memory for the recipient cell, but a true memory for the collective network"; "Too much sharing results in a homogenous soup"; competency masking (Shreesha and Levin 2023); hidden variation; boundaries of competency | what crosses and the step log as the collective's memory; the budget and distinctness; grade before repair (a side's own agent never revises before it is scored); the neutral changes a discarding one rule would throw away | analogy for the biology; P for masking (a simulation's logic); S only for the computing fact that unlabelled input cannot be traced by its receiver |
| **Deacon** | information as "constraint that can move from one substrate to another"; "Constraints are what is not there but could have been"; the index by "correlational affordance"; "Natural selection could not have produced the conditions that made natural selection possible" | bits saved as constraint; a tag must point to the test that showed it; the basis is supplied, not evolved; utility at the coupled level (works) | P where Shannon's own word "constraint" makes the bridge; analogy elsewhere; Deacon's hedge: "I cannot pretend to have fashioned a precise calculus" |
| **Wolfram** | disjoint updates commute, overlapping ones need an order; causal invariance is "fairly rare"; computational irreducibility; accept mutations "longer or equal" | the schedule as a logged parameter; one meeting at a time; build the simulation before deciding; keep neutral steps | S for commutation; P for irreducibility as a claim about these steps |
| **Aristotle** | potency and actuality are different (*Metaphysics* Θ 3, against the Megarians); capacities known by exercise (Θ 9); acquired capacities (Θ 5); the test of a part (*Poetics* 8); identity through change (*Categories* 5); the common aim (*Topics* VIII.11); the four causes (*Physics* II.3, read by D5); kinds of change (*Physics* III.1) | a tag is a capacity, not a status, which is his refusal of `activated` ("tags are not a timely status", T13); tags earned in exercise (by simulation in his plain sense, by tests under RR); `irreducible` by ablation; the operator as efficient and final cause, never a gate; "moves" as change of place or of quality, which is exactly the one rule's scope question | S in logic for potency and actuality and for the part test; analogy for the causes |
| **Plato** | wind-eggs (*Theaetetus* 210b); testing by reality "running the gauntlet of all tests" (*Republic* 534b–c); being as power (*Sophist* 247d–e); the work of a thing (*Republic* 352e) | empty sessions kept; grades against outcomes, not opinions; an untagged expression exists for the system only as a description; a work's function test | analogy |
| **Philosophers of science in the lanes** | Campbell's vicarious selection; Popper (corroboration is a record, not standing); Peirce's "external permanency"; Lloyd's four questions about the unit of selection | within-unit tests as proxies for the outer test; a tag record is not standing; items must come from outside; "what is the unit of war?" (C41) as four questions | S in logic for Lloyd and Peirce's condition; analogy elsewhere |
| **Games and evolution** | Riolo, Cohen, Axelrod: a tag decides who interacts; the sea squirt's one-allele fusion gate; the shape of Traulsen's Fermi function (RR's acceptance is not their pairwise comparison, §2(c)); voter, Moran, replicator absorption; Axelrod's culture model; Crozier's paradox | the gate (as put to him at C43 and C45); the crossing function; the inflow requirement; the gate's erosion | S for the gate's form; P for absorption (the interaction is a model's rewrite and the population grows without bound); analogy for the sea squirt |

**Where the grounding forces something the other parts would miss** (D5 §4, kept): staying two is not
secured by having two folders (Levin, Fields, Hoffman, mutual learning all show convergence under
unbounded sharing); a side must be graded before its own agent repairs it (Levin's masking); whatever
the grade measures, the population will be tuned to (Hoffman); the basis must be supplied from outside
the meetings (Deacon, von Neumann); what the whole does can only be found by running it (Wolfram).

**Where it is only analogy, and must not be leaned on**: Weismann's germ line for `heritable` (the
biology is analogy; the computing fact, a session's context dies unless written to the folder, is exact);
Aristotle's causes for the operator; Plato throughout; bits to heat for "thermodynamic" (a theorem only
for measurement and erasure, and physical, not a property of these texts); the sea squirt; Levin's
cells. Corrections from the D5 verifier kept here: colorization at configuration is a design choice of
mine, not settled; reading C46 ("Yes I would say that they always stay two") as distinctness of content
is mine, and Theorem 3.12 bounds dependence, not distinctness; C12's "this is good and right." is followed
at once, in a separate sentence, by "there's a lot more to settle on these last two folders, but our
current understanding is right.", and the two are always quoted together here.

---

## 7. Conflicts and underdetermined points in his words

Each is a place where his words pull against each other, cannot all hold as stated, pull against the
reference run, or leave a choice no word of his makes. None is resolved here. Where the reference run
takes a side, §8 says so.

**The one rule**

1. "that's the only rule" (turn 27) and "i only remember ever saying there is one rule." (W2902)
   against "there is no superseding there is no ruling. there are only expressions and attributive
   tags. rules do not exist." (C09). The agent read C09 as "about things that rule" (C10 agent text);
   he did not confirm it.
2. Put to him as item 6, "No PR, issue or commit happens without a tag configuration changing."
   ("unequivocally true", turn 56), against "Yes I would say that they always stay two. Which is not to
   say that each individual expression doesn't mutate and evolve" (C46, "I would say") and one meeting
   being one step (C49): a step that changes content and no tag cannot be a commit. Put to him at C56
   ("Does the one rule apply to every content change inside an expression, or only to moves and events
   at the folder level?"); he answered "so one thing at a time. what does the research actually
   suggest?", not the question.
3. Item 6 read for every commit against his own approvals of design commits that changed no tag
   ("Yes, commit", W2889; "okayyyy yes commit.", C05; "yeah", C35). Whether the one rule reaches design
   and basis files was never asked.
4. The ledger "git ignored or whatever" (turn 29) against the one rule on PR and commit events (turn 27,
   item 6): a record git ignores cannot show the tag change in a commit. This was put to him: as the
   first research report's fork 4 ("Is the record of tag changes reviewable? … Pick: cases and
   tag-change events are tracked files. The local ledger is a view built from them.") and at T01 ("Do
   the tag-change events live in tracked files?"). At T02 he dismissed forks 3 to 7: "the rest of them
   you're just being … reductionist. rewind." Tracked against ignored was never answered (provenance
   ledger, Open 3). RR's record of tag changes revives the dismissed pick (F27).
5. "a tag schema for PRs and issues. no issue happens or PR event without a tag changing" (turn 27)
   against a v4 that has no remote and so no PRs or issues.
6. Item 5, put to him ("A thing exists by being tagged. "Tag-worthy" is itself the first tag, set by a
   quick slash command, and that's how a germ enters."; "unequivocally true", turn 56), against "the
   first tag is a sense of computational heritability" (T09), "this folder is the pre-tag folder"
   (W2822, "i think") and every session being an expression (W2823, "then consider that").

**Judging and meetings**

7. "expressions don't impose their adjudication on other expressions" (T01) and "a tag decides who
   interacts with whom; it is not what is fought over" (put to him, C43) against "this is how tags
   will be earned, kept, adjudicated, etc." (05:28) and "Deep intuition is that the winner should maybe
   get a tag, or maybe be able to acquire certain constituent parts of the loser, idk. Maybe
   both/neither. Idk" (C36).
8. "there is no conflict. there is no "resolution"." (C08, "as i think about it") against "essentially
   ongoing warfare" (05:28), "this warfare" and "what is the unit of war?" (C41), "battlefront" (C42),
   "where the two expressions meet and compete" (C48, "to my mind"), "the winner", "the loser" (C36).
9. "what each expresses afterward depends only on that juxtaposition" (put to him, C49; "yes") against
   "prediction of something else, something that is unbeknownst to either expression" (C51, "so to
   speak"), "the standard of grading" (C52, "I believe") and "a source of determinism that sits in a
   superposition in and outside the system" (C53, "Just presume").
10. "unbeknownst to either expression" (C51) against "In via the new LLM sessions which introduce new
    expressions" (C53, "Just presume") as a source of the thing predicted, since a new session can read
    the expressions (the agent's point at C57, unanswered), and against the operator being the human
    half of every expression's agent (W2823).
11. "both expressions must predict the thing on their own terms" against "This makes each simulation
    gradable so to speak" (both C51): grading needs one footing. The agent raised it at C52; he did not
    answer.
12. "That is the arbiter of determinism. There ought to be a "thing" or goal the whole system is
    directed by" (C52, "I believe") against "… no. this must go." (turn 29), which removed one limit,
    that only his ruling could set the top standing. README's heading "No one person gates what becomes
    established." is the agent's, wider than what was put to him.
13. C36, in full: "Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire
    certain constituent parts of the loser, idk. Maybe both/neither. Idk". It is a hedged musing, and
    every source read moves material the other way, from the better to the worse (RS "crossing"); the
    sources are set beside it (M-merging), not tested against it. The agent owned at C37 the fault of
    testing it as a claim. D4's toy arm "better takes from worse", which ran selection backwards when
    unchecked, is not his musing.
14. "Yes I would say that they always stay two" (C46) with something crossing (C47) against the
    sources, under which unbounded sharing makes contents converge; his words name no limit.
15. "i do know that it is both deterministic and thermodynamic. it is information-theoretical, the way
    a bit is causally related to thermodynamics." (T01) against a research lane's report that in
    evolutionary game theory these are "opposite limits" (C36 agent text, unanswered). README's quote of
    T01 cuts this sentence; so does its quote of turn 27 ("on some level there needs to be a lot more
    determinism.").

**Tags**

16. "tags are not a timely status. they are fundamental." (T13) against "earned, kept, adjudicated"
    (05:28), "but they can be demoted" (turn 40, of his words, an idea), and contents that "mutate and
    evolve" (C46): a tag kept unconditionally is a record of the past; a tag retested on every change is
    timely.
17. Tag 12 and "THIS system": "i think there is a level at which we start taking "system" to mean not
    just any system but THIS system. and precisely i think that is what tag 12 of foundational should
    be" (T38), "the locality with respect to THIS system" (T45, "i believe" in the same breath), "a
    fitness-orientation towards THIS system" (C22, a question), "something being amenable to a specific
    system, more so than just any system" (C26), against TAGS.md "In the bottom row "a system" means any
    system, not this one.", and against the set he chose `chiral` from, which said "A system cannot
    confer it. It is yes or no." (put to him, C32). Whether his T48 mute ("give exactly zero
    consideration towards any description of foundational that i previously gave") reached T38 and T45
    was asked at T49 and never answered.
18. "ultimately the game is to collect all of the tags. in whatever order." (turn 39, before the twelve
    existed) against "yes, share at least one" (C45): as tags accumulate the gate admits everyone.
19. "just starts as a germ and goes through each house and process" (turn 37) and "it is just
    conceptual to formal to foundational" (turn 38) against "in whatever order" (turn 39) and his C28
    question: "if not overtly designed to be a "one is a prerequisite for the next", like where an
    expression could just have tag 8 and 5, only those, what i've kind of referred to as orthogonality,
    but also each 3-tag permissions of folders are permissions unto themselves, how should we treat it".
20. "this folder is the pre-tag folder" (W2822, "i think") against `germs/` holding three tags of its own
    (T09 to T40).
21. "3 tags, orthogonal" (T17, "so maybe") against `coaxial`'s wording, which ties it to corrections
    (`corrigible`) and generations (`heritable`) (C16), and against the hostile check that found seven
    tied pairs.
22. TAGS.md meaning lines in agents' wording that pull against C52 at the scale of the whole:
    `corrigible` "not by another expression or an overseer"; `teleonomic` "named without claiming that
    anyone holds a goal".
23. Boundaries that form against boundaries that are set: before v4, "instead of restrictive rules being
    the mode for boundaries, they naturally form" (W1439) and harnesses "restrictive and don't allow for
    natural boundaries to form" (W1647), with Levin's boundaries "as natural as you'll find" yet "if
    designed properly" (W1078); against twelve named tags and a fixed set of folders, each fixed by his
    word. He has not said whether the earlier stance bears on v4.

**Units and sessions**

24. "every session started gets this treatment" and "it will always start with a human writing a prompt
    for an LLM call" (W2823, "then consider that") against the report's record of Fork 1 ("A session the
    LLM half opens by itself is never a new expression", the report's wording), against sessions that
    continue another's work ("stand up a new head agent and do the handoff seamlessly", turn 63;
    "seamless. literally.", T50; "we will pick it up seamlessly in here", W2362), and against sessions he
    starts by pasting a prompt an agent wrote.
25. "expression is the unit of activation in the system. same with obelisk proper." (W2822) against "i
    did not ask you to … impose your understanding of "expression" in the v3 repo onto how we're using
    expressions here in v4" (C40). How far "same with obelisk proper" reaches he has not said.
26. "activation" as a v4 word ("the unit of activation", W2822; ""state" to my mind only applies when
    there is a substrate and activation", C48) against "tags are not a timely status. they are
    fundamental. … right now we are talking about within-expression simulation. "activated" is thus fake
    and … on every level" (T13), said of a tag read as a status.
27. "the expressions as singular units never live anywhere besides the folders from germs to
    foundational" (C12) against "expressions of expressions" (C09) and "this is good conceptualization
    though" (C11), said of the agent's whole C11 account, which held that a work is "one expression at a
    larger scale, and it is the same kind of thing as its parts". The question "is a work itself an
    expression, with its own session and its own tags?" was the agent's, put to him at C10, and not
    answered.
28. "the dyad is human-LLM" (W2823) against his own use of "agent" for an LLM session alone ("the next
    agent i talk to", turn 27; "stand up a new head agent", turn 63; "the next agent", T50).
29. One human inside every expression's agent against meetings that run while he is away ("Out in the
    sense that the system itself evolves naturally", C53): if every rewrite must be the whole pair's,
    the process runs at his typing speed.

**Records and provenance**

30. No mark of origin on what crosses (put to him, C47) against a permanent ID (turn 55), `heritable`'s
    "with an identity it can point at" (TAGS.md, the agent's wording, from the T08 framing to which he
    said "yes, now we're talkin" at T09), the handoff's "index both to the context that existed prior to
    you" (T50), a replay that must know who met whom, and Levin's own caution that unmarked flow
    "partially erases the informational identity" of the parts (provenance ledger). How far no-origin
    reaches beyond a meeting is unsaid (F33).
31. "like zero quotes anywhere" in the eventual repository (C05) against "wills words the words
    themselves should never ever be edited" (turn 40, an idea) and a ledger "treated the same as wills
    words" (turn 29); and, before v4, "note i am using dumb language this shoudlnt be what goes on
    record" (W1818) and "MAKE IT CLEAR AND STRAIGHTFORWARD" (W1862) against today's v4 files, which
    quote him with refs as scaffolding.
32. "they are either superseded or they rule" and "can be demoted" (turn 40) against "there is no
    superseding there is no ruling" (C09). Demotion was never taken up after C09.
33. "glossed over this but absolutely yes 100%" to the ledger (turn 29) against the stop eight minutes
    later ("no you have no idea where my head is at", turn 30) and the removal of `system/ledger/` ("WE
    HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION.", W2900).
34. "when you cite them to me ever, for each one to go by a semantic label not a number" (W0089) against
    his own numbering ("from your 11: 6 8 9 10 11 4 5", turn 56; "tag 12", T38; "tag 9", T42; "tag 8
    and 5", C28) and, before v4, "treat it as a meaningless symbol like x or y" (W0683).

**Folders, purpose and the work itself**

35. `works/` chosen for "shared code and scripts and runtimes etc" (turns 44 to 48; item 2 put to him,
    "agree with 1 and 2", turn 55) against `works/` as "where the constructions live" (C12) and
    "configurations of expressions plural, applied" (T48).
36. What `system/` can hold: "this is where the ledger should live, it is where wills words, tools,
    .agents, and other systematic things go. importantly it will also be where the taxonomy will go for
    the tags." (turn 32) against "WHY DOES SYSTEM/ HAVE FOLDERS?" (W2900), the one repo-wide directory
    (C04), and "there are only expressions and attributive tags" (C09).
37. The settled reason (turn 27; item 11) against "what purpose does this whole system even have, or at
    least intend to have?" (T49) and "idk." (C07); "the best design choices are made with humility in
    this plus conviction on purpose" (T49) while the purpose is open; "a targeted type of product" (C53)
    unnamed; "if this were to be a generalized architecture" (T44).
38. "a clear-eyed choice to make this fork be right here, between formal/ and foundational/" (T42,
    "internal messy thought") against "indeed this is probably a decision fork" at `system/` and `works/`
    (T49). Whether they are one fork was put to him at T49 and not answered ("not taking questions just
    yet", T50).
39. "philosophical science here that's the best grounding" (C10, about `works/`) against his framing of
    a meeting's design as computer science (C55, paraphrased); and, before v4, "these are just
    philosophical musings" (W0467).
40. "what if we had a new folder called milieu/ ?" (C41) against "the expressions as singular units
    never live anywhere besides the folders from germs to foundational" (C12).
41. "in a sense it is what will "colorize" the..... idk (here's where i get fuzzy).... does the
    colorization of the expression happen before the expression is configured into a work? or after?"
    (T49), where "it" is `system/`, "where unedited language and prior art and things like that exist";
    RR's pinned-or-followed reading keeps only the timing (§2(f)). README's "binding an expression to a
    context" is not his wording.
42. "MAKE V4 FOLDER COMPATIBLE WITH WHAT WE SETTLED. NO MORE NO LESS." (W2899) against what obelisk-v4
    now holds that he did not settle: `TAGS.md`'s name and form; the grid's row names and meaning lines;
    README's "No one person gates what becomes established." (wider than turn 29) and "Status is read
    from tags, never from a folder." ("never from a folder" is not his); TAGS "Settled 2026-11-27 UTC.
    Tags decide which expressions meet." (one turn earlier the agent called it "your current lean … not
    settled"); README "Two expressions that meet stay two." (drops "I would say"); README stating that
    something crosses (his yes went to the Levin bullet, not to "can something pass"); `system/README.md`
    quoting a sentence about tags (against C04); README's cuts of turn 27, T01, W2822 and W2823, and its
    one-rule quote with the sentences reversed and "so to speak", "few starter ideas" and "spitballing
    here" dropped; README's "Open: Every tag's criterion and test" (no word of his asks for criteria or
    tests); TAGS's "The same route was used for every folder's word." (he set other routes at T28 and
    T48). A correction pass is his to order.
43. "so one thing at a time." (C56) and one tag at a time (T05) against "take it end to end" (C57);
    caveated advice as "the utter failure mode of the research pass" (T49) against "determine what should
    be suggested here" (C54) and "what does the research actually suggest?" (C56).
44. "Just follow along unless i ask q." (turn 31) and "a vessel of information and deterministic
    execution, and semantic weaving, not opinion" (05:28) against "you must use subagents as needed and as
    you choose" and "you are the maestro" (T49) and "figure out how it will all work together" (C57).
45. "give exactly zero consideration towards any description of foundational that i previously gave"
    (T48) against "read literally every single thing i've written about my vision for the v4 repo"
    (C57).

**Against the reference run itself**

46. **Every refusing mechanism against "rules do not exist".** RR's write fence, registration refusals,
    sole writer, sandboxes, leases, runner-only records, authentication of owner acts, aborts, the
    commit check and the hook (each [mine], listed in §4.5) against "rules do not exist." (C09), "don't
    impose any of your … predispositions about rules and system design." (05:28), and, before v4, "your
    rules in this session will be to not create rules" (W0739), "… SO MANY … RULES THAT MAKE EVERYTHING
    SLOW AND NOT DYNAMIC" (W0664), "many "don'ts" which become lossy and entropic and expensive" (W1439),
    "what fucking permission checks? kill them …" (W1674) and "… THEN FIX THE FUCKING HOOK. WHAT THE FUCK
    IS THIS HOOK? …" (W1690). Calling them checks, conditions or invariants avoids the word, not the
    thing.
47. **A really simple system against the reference run.** "just a really simple system like that with
    only one rule … this seems super easy to implement and maintain, potentially asymmetric gains just
    from being on the same page schematically." (turn 27, "spitballing here"), and before v4 W0858 (NPV),
    W1521 and W2662 (spend), against RR's runner user, sandboxes, hash-chained log of every model call,
    sealed forecasts, memo, k-of-n verdicts, hook and audit, harvesters, telemetry, and model runs priced
    up to thousands of dollars per arm (§4.3, §4.9, §5.4). The fork on a minimal or full run (F35).
48. **The label folders: agreed, then unsettled.** "yes i totally agree. README and then these label
    folders at the roots. do you agree?" (turn 57) and "yes this is right. do it" (turn 58), with each
    label folder holding its tag's criterion and check (put to him), against "any of the _.../ folders are
    variable" (T44), "WE DECIDED THEY ARE PROXIES" (W2900) and C04's one repo-wide directory. If the
    folders hold no standard, his words do not say what does, and "proxies" for what is unsaid (F36).
49. **The 8-10 against twelve tags.** "each idea starts with the same set of 8-10 folders below it"
    (turn 39) and "a SET of 8-10 to choose from … a clean deterministic way to map these folders" (turn
    45), said when labels like Lean and lab were the units, against twelve tags, three per folder, and
    "i do not believe anywhere that we settled that tags get a folder." (W2895). What the 8-10 would be
    now is unclear (F37).
50. **T02 against RR, and against §9.** "this is not a good way to disposition. fork 1 is right. fork 2
    you found a paradox and expected a clean answer. the rest of them you're just being … reductionist.
    rewind." (T02) against RR's record of tag changes (the dismissed fork-4 pick, F27), the fork on where
    the runner lives (the dismissed fork 6, F21), the placement map (part of the dismissed fork 5,
    reopened by his own C28 question, F16), and §9's dispositioning of forks one question at a time.
51. **The 05:28 instruction against the kernel.** "don't impose any of your … predispositions about rules
    and system design. … you are a vessel of information and deterministic execution, and semantic
    weaving, not opinion." against a meeting kernel that is, part for part, an agent's system design
    (§2(c)).
52. **His plain sense of how tags are earned against RR's tests.** 05:28 and T13 put earning, keeping and
    adjudicating in the simulations; RR makes a tag a function of content computed by fixed tests, and no
    word of his speaks of criteria or tests ("No criteria or tests. You have not asked for those.", agent
    text he pasted at C03). §2(e) sets the two readings side by side (F4, F5).
53. **The research findings set against his words at C36, none answered.** He replied with "Did you get
    anything on merging?" and took none of them up. Each, with where RR stands:
    - Against "there is no "resolution"" (C08): "every account read has an outcome step that is fixed and
      carried forward." RR has one: the closing step's crossing and rewrite are fixed and carried forward
      in the receiver's content.
    - Against "rules do not exist" (C09): "one line of work shows rules arising with no ruler, which
      separates "no ruler" from "no rules"", and from the built-systems lane: ""Rules do not exist" has
      no instance among these systems." RR has fixed procedures the units cannot change (item 46).
    - Against "expressions don't impose their adjudication on other expressions" (T01): "in all these
      accounts the units are each other's test." RR grades each side against outside outcomes, never
      against the other; the better side's forecasts still shape what the worse rewrites.
    - Against "tags are not a timely status" (T13): "a measured attribute moves when the population
      moves", and "Every mark that is kept by contest is tied to the present moment." RR avoids it by
      keeping contest away from tags; the reading in which meetings decide tags meets it head on.
    - Against inner simulation that "stays confined" (report, Fork 1, his words secondhand): "Levin's main
      result is that it does not." RR confines sub-sessions by construction, which is a design choice,
      not a finding.
    - Against "die out or evolve" (report): "progress depended on the beaten staying in play." RR keeps
      every expression on disk; dormant ones stay readable but never meet.
    - Against "no superseding" (C09): "a newcomer replacing a resident is the field's central event." RR
      has no replacement.
    - Against "both deterministic and thermodynamic" (T01): "opposite limits" (item 15).
54. **Works name their members; contents name no one.** RR's work content lists member IDs (§2(f))
    against RR's own extension of C47 to every folder; whether "no mark of origin" reaches what a work
    takes from its members is unsaid (provenance ledger, Open 6; F33).
55. **"tie in to obelisk first principles" (T03) against "i did not ask you to … impose your understanding
    of "expression" in the v3 repo onto how we're using expressions here in v4" (C40).** What "obelisk
    first principles" are for v4 he has not said.
56. **"not any sort of package of operational utility" (T45) against grading single expressions on the
    product.** RR grades each expression in bits on the product's items; T45 and T48 ("actual
    configurations of expressions plural, applied") put use with works (F41).
57. **The tagged line, deferred.** "the only question is whether those two nodes are related along a
    tagged line or a not yet tagged line. all the way up and down." (turn 39); "now let's handle item 2"
    (turn 61); "stouhh we're not there yet. we're on tags" (turn 62). Never answered; whether it bears on
    the gate, "yes, share at least one" (C45), is unknown.
58. **Item 10 against later words.** "The invariants tag is a cross-idea check … the reconciliations are
    what `cases/` records" (put to him; "unequivocally true", turn 56) and "cases/ are in for sure" (turn
    51) against no invariants tag among the twelve, `invariant` turned away at T29 ("the conundrum i run
    into here is that invariant describes one thing within a set of the same things within a
    formalism"), "there is no conflict. there is no "resolution"." (C08, "as i think about it") and
    "WHY DOES SYSTEM/ HAVE FOLDERS?" (W2900). Whether any check across expressions remains outside
    meetings is open.
59. **RR against the agent's failure-mode brief.** The brief was the agent's wording, written to audit
    v3's ArkenOS files, and his "good with me. let's keep moving" (turn 24) went to that audit; it is
    used here only as a self-check [mine]. Item 6, "A claim has nothing behind it": RR's dynamics rest on
    a toy and a verifier's rerun, and its costs on assumed sizes; each such claim names its ground, and
    the stub exists to put numbers behind the rest. Item 7, "Process stands in for substance: boards,
    scorecards, handoffs, inventories": the telemetry page, the ledger view and the step log are process,
    and earn their keep only if they serve item 11, which E measures (§2(i)). Item 8, "Labels come before
    plain words": this file's F, Q, I and RR labels are of that kind; running text names them in words,
    with the numbers kept as anchors (W0089). Item 9, "Agent output is treated as authoritative": under
    RR a pinned model awards tags, which is agent output deciding standing; the reading in which meetings
    decide tags, and his own role, are the alternatives (F5).
60. **Persistence.** "… when i have a substantive conversation in the repo about A, it actually
    persists?" (turn 1) against RR keeping the transcript out of the folder: a session that writes nothing
    of substance into its folder loses it (F38).
61. **Live work.** Before v4: "make sure it is aware of latest developments in the theory and everything
    going on even if not committed yet" (W0329) against RR registering only at session end (F40).
62. **A list against meaning.** "retrievable semantically and economically by the next agent" and
    "intelligently indexed across sessions. seamless. literally." (T50), and before v4 "… NOT LITERALLY,
    SEMANTICALLY" (W2465), against RR's literal ledger list (F39).
63. **Where `system/` stands.** "that is the folder between foundational and works" and "whether it
    naturally follows from foundational" (T49) against the agent's C12 account, in which it "stands
    apart", and his "system/ the folder is the basis" (C12). RR gives `system/` no colorizing role, which
    T49's first half gave it "in a sense".
64. **A horizon.** Before v4, for an earlier repository: "the next 2-3 months so that we have real goals
    and targets to orient towards" (W0084) and "we should have our eyes on 2031" (W0931), against a design
    that sets no goals or targets for v4 (§10).

---

## 8. Forks

Each fork: the options; what each buys and costs; what is not known; a pick marked [mine], which is the
branch the reference run follows, not advice. "alas there are no solutions, only tradeoffs." (T49).
Each fork has a short name used in running text; the number is an anchor. Where a fork brings back one
of the first research report's forks 3 to 7, which he dismissed at T02 ("the rest of them you're just
being … reductionist. rewind."), it says so.

**F1. One-rule scope: what the one rule registers.** (a) Every commit anywhere: literal to item 6;
stalls (Proposition 3.6), forbids tag-less works and design commits. (b) Per expression, on commits that
touch expression folders, with content between tag changes kept in the step log and the current view:
keeps item 6 for those commits, C46 ("I would say") and C49, and turn 29's "git ignored"; costs two
records and a `main` that shows dispositions, not every step. (c) The same, per event: one tag flip
anywhere licenses every change in the commit, so batching satisfies it without the changed expression
having changed tags (D6 X2). (d) Folder moves only: holds by construction and does nothing (Theorem 3.4).
(e) Expressions on their own branches, merged to `main` only on a tag change (D2 R2, D3 S5): literal to
turn 27's "PR event", but commits on branches are commits. Unknown: his answer to C56; the flip rate per
meeting. [mine] (b).

**F1b. Design and basis commits: whether they fall under it.** Under it: no design work can be committed
without changing some expression's tags (none exist). Outside it: the machine's own changes go unchecked,
which matches his approvals of design commits so far. Unknown: never asked; item 7 at turn 56 ("Tags apply
inside `system/` too") was never deliberated. [mine] outside, flagged; basis commits touch no expression
folder while the placement map is frozen.

**F1c. Refuse or report: whether any mechanism refuses, or all only report.** It covers every refusing
mechanism of §4.5, not only the commit check: the runner's refusal, the reference-transaction hook, the
write fence, registration refusals, the sole writer, sandboxes, leases, runner-only records, the
authentication of owner acts, aborts. Refusing: checks in the ordinary sense, which "rules do not exist"
(C09) and "don't impose any of your … predispositions about rules and system design." (05:28) may reach;
before v4 he ordered checks and hooks out of the way of the work (W1674, W1690). Reporting (audit only):
nothing is refused; the record shows every non-conforming act, after the fact; a forged tag line or a
leaked identity is caught late. Unknown: whether he counts a refusing check as a rule; it was proposed by
an agent at turn 27 and never answered. [mine] nothing refuses his typing; the runner never makes a
non-conforming commit; the hook and audit refuse only updates of `main`; registration refusals leave the
session's files where they are and say why. A minimal run reports only (F35).

**F2. Untagged registration: whether a session that earns no tag registers.** Yes: every session is
visible to the next agent (W2823; K1), and `germs/` fills with untagged germs, about 2,000 to 4,000 a year
from one tool (`germs.md` R2.3). No: only sessions that earn a tag reach git; the rest stay in the step log
and the current view. Unknown: whether a new ID with no tags is "a change in tag configuration". [mine]
yes, untagged listed last.

**F3. Which sessions: which sessions start an expression.** `startup` only; `startup` and `clear`; every
human-entered first prompt, pasted boot prompts included; every session (against Fork 1); a quick command
that marks a session as "tag-worthy" ("maybe there should be a / command that is quick and easy where it's
like this has risen to the level of "tag-worthy" which itself is a tag and thus makes it enter into the tag
system", turn 27; item 5, "unequivocally true", turn 56), which sits against every session being an
expression (W2823) and against `heritable` as the first tag (T09). Unknown: how a prompt is known to be
human (RR: a marker the runner can verify). [mine] the first human prompt of a `startup` or `clear`
session, pastes included; `resume`, `compact` and `fork` continue; no command.

**F3b. Continuing sessions: a session that continues another's work.** A step of the same expression; a
new expression with lineage in the step log; within-unit simulation of the old one. Unknown: no word of
his on it (agents-part4, Open 9). [mine] a new expression, lineage in its birth entry, never in its
content.

**F4. What a tag is.** The simulation decides: a meeting's grade against outside outcomes, or
within-expression simulation, earns a tag or fails to keep it; his plain sense of 05:28 and T13; gives
C36's winner tag a place; costs a tag kept by contest, tied to the present (C36 marks lane), against
T13's "not a timely status", and different tags on byte-identical contents. Fixed tests decide: a function
of content (and named basis parts); fundamental (T13) and no adjudication (T01) by construction; replay by
stored results; needs criteria and tests no word of his asks for. Tell: can byte-identical contents carry
different tags? Unknown: which reading he means; how a grade would bear on a particular tag. [mine] fixed
tests, as a departure from the plain sense, set on equal footing with the other in §2(e) and §9.

**F5. Who awards a tag.** The meeting itself, through its grade against outside outcomes (reading 1 of
F4); a pinned model run by the runner; scripts for mechanical criteria; the expression's own agent
applying a criterion; him, a role turn 29 did not address (it removed only the limit that his ruling alone
could set the top standing) and one his C52 lean ("the arbiter of determinism", "I believe") leans toward;
co-signing (the withdrawn Fork 2, T02). Costs: the own agent grades itself (DGM hacking); a pinned model
over-awards on absence (D2's checklist evidence), tracks style, and is agent output deciding standing (§7
item 59); the meeting ties tags to the present population. [mine] a pinned model and scripts, run by the
runner, with within-unit counterfactuals produced by the expression's own confined sub-session.

**F6. `heritable`'s test, and the entry.** (a) The session writes what it concluded into a section of its
own content, and a cold reader of the rest must recover it (content only; the section is the session's own
account); (b) a cold reader states what the folder holds, with pointers (D2; close to the reading refused
at T08); (c) `heritable` as a mark set once at registration (not a function of content, outside F4's
test reading); (d) the mark every admitted expression gets (empties the gate, Theorem 3.2). Under F4's
first reading, whatever within-expression simulation confers it. [mine] (a), run at registration and on
every later change, with the criterion his to take up or refuse.

**F7. The draw.** A uniform expression with an eligible neighbour, then a uniform eligible neighbour (equal
start rates among those with an edge, newcomers included); uniform over edges (favours tag-rich
expressions); a tag first, then two of its holders (each tag the same share of meetings, so tags still
matter when the gate is complete, D1 Proposition 6.9); weighted by overlap; weighted by relevance to the
items (D2). No source says which is best (RS). [mine] the first, from the operating system's generator,
logged.

**F8. Who carries out a meeting.** Each side's own agent alone (nothing outside the two; no shared
apparatus; an agent can reach its own grade); a neutral runner alone (an outside writer of content); one
side's agent taking in the other (one side adjudicates); the split: the runner draws, seals, scores and
records, each side's own confined agent forecasts and rewrites only itself. Unknown: C50, "i really am not
sure". [mine] the split.

**F8b. The human in meetings.** The LLM half alone inside steps (within-unit, unattended); the whole pair
for every rewrite (his time per meeting). [mine] the LLM half alone; the human at session starts.

**F9. What crosses.** Nothing (grading only; C51 "on their own terms" held strictly, against C47's yes);
the better side's forecasts on the items it did better (behaviour, not structure; fewest marks; Hinton,
DML); a section of the giver's text (D4: its self-cited part; producer marks survive); a part, as the
agent's refused C55 set had it; a bounded signal the sender writes (D1); a part found by ablation (no
source). [mine] forecasts, which is RR's one change to part 4 of the refused C55 set.

**F10. Direction and chance: which way material crosses, and with what chance.** Worse takes from better
(the sources; part 4 of the refused C55 set); better takes from worse (no source; in D4's toy, unchecked,
it ran selection backwards); both, each checked by its receiver (D4's best toy arm, which its verifier
found gains nothing at the default with noise); TNP06's own pairwise comparison, in which the logistic of
the signed gap decides the direction and the less fit unit replaces the fitter with probability `1 − p`;
a hard threshold; RR's thresholded logistic acceptance with a fixed direction. His C36 musing, in full,
"Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain constituent
parts of the loser, idk. Maybe both/neither. Idk", is hedged throughout and claims nothing; the sources are
set beside it, not tested against it, and no option here is it. [mine] worse from better, one direction per
meeting, thresholded logistic on the per-item signed margin, nothing on a tie.

**F11. What a grade does.** Nothing (measurement only; C49 to the letter; nothing selects); sets only the
direction and chance of crossing (RR); decides a tag (F4's first reading), for instance tag 12 as "a
fitness-orientation towards THIS system" (C22; D6's minimal form); weights the draw. [mine] crossing only.

**F12. Tag loss and return: whether a tag can fail to be kept, and whether an expression can return to
`germs/`.** Yes: it can move back and die out; tags track content. No: tags are history and placement
only advances. [mine] yes to both.

**F13. Later edits: whether a later session may edit an existing expression.** No (closed): one agent per
expression holds mechanically; arrivals are the inflow; to edit an old expression he resumes its session,
under a lease, from the current view. Yes (attach): ordinary editing, but "every session started gets this
treatment" no longer holds and two sessions can be one expression's agent. [mine] no.

**F14. `coaxial` and history.** The expression carries its own record of corrections in its content (the
test reads content only; Markov on contents); the test reads the step log (no burden on content; Markov
only on content plus log). [mine] the first.

**F15. THIS system: what it is.** The basis alone (tag 12 relative to the basis; engages "amenable to a
specific system", C26, but a basis change can flip it); the basis plus every expression (tag 12 then moves
when anyone moves, nearer a status); the owner's declared direction (tag 12 tests orientation to his
product); nothing that confers the tag ("A system cannot confer it. It is yes or no.", C32 put); a reading
through non-invertible symmetries (C23, C26), which no design has worked out. [mine] the tag reads content
only; "THIS system" is the basis's own hand, which decides take-up, not the tag; this does not engage his
C23 and C26 cues.

**F16. The placement map.** Ladder (hold or step), highest complete set, exit (unlock), two of three
(§2(e)). The area rule was part of the first report's fork 5, dismissed at T02; his C28 question asked it
again with the twelve tags. Unknown: his answer to C28. [mine] highest complete set.

**F17. The predicted thing: where what both predict comes from.** His opening prompts (available now;
shaped by what he read); items he writes and seals (needs his time; known to the human half of every
expression); the next arrival's content (performative; in the toy it selected the model's own pull);
items from the product's domain that resolve after the models' cutoff (unshaped; needs a named product);
held-out prior art (not unknown: models trained on published text); none yet. His answer to the last such
pick, the owner's side (C57), was "this is still insufficient." [mine] product-domain items once he names a
product, each used once and meetings held open until they resolve; until then none, and no graded
meetings. Whether single expressions are graded on the product at all, or only works, is F41.

**F18. What a work is.** An expression of the one type, not single, in `works/`; a construction built from
a configuring expression that lives in the four folders; a pinned manifest that is no expression. Unknown:
the C10 question, which was the agent's and went unanswered. [mine] the first; whether it carries tags,
open; outside the one rule and outside the draw until he says; its member IDs against no-origin are F33.

**F19. Pinned or followed members, and what colorizes.** Pinned (bound before: stable, replayable, may go
stale); followed (bound after: current, no record of what was joined at use); `system/` colorizes, through
his words and prior art, as T49's first half has it "in a sense" (the binding is then to the basis, not a
timing). [mine] pinned; the colorizing role open.

**F20. What `system/` holds.** Nothing yet; only what every step is read against (runner, pinned models,
item sources, direction, agent lines); also his words, prior art, the ledger, tools, `.agents` (turn 32,
ideas); also what colorizes an expression (T49, "in a sense"). [mine] the second, once he settles it.

**F21. Where the runner lives: where the runner's code lives.** `system/` (with what it is read against);
`works/` (where shared code, scripts and runtimes were sent at turns 46 to 48 and item 2, turn 55, before
C12 made `works/` the constructions); outside obelisk-v4. This brings back the first report's fork 6 (where
the code store sits), which T02 dismissed. [mine] outside until he places it.

**F22. `milieu/`.** No folder (the milieu is the board); a folder for a step's working files; `system/`.
[mine] no folder.

**F23. Origin in git.** Real authors and times; neutralised (fixed author and time). Neutralising loses
temporal query, `blame`, rollback evidence (DGM). [mine] real, with origin never in content.

**F24. The agent file.** None; a few lines at the root pointing to the ledger view, the current view and
the tag directory (W1462); and, either way, which of his working words it carries (one thing at a time;
research and measurement before asking; forks and tradeoffs, not caveated advice; read the session back;
no v3 meanings; labels, not numbers). Unknown: whether `AGENTS.md` and `CLAUDE.md` must sit at the root
(the agent's statement, turn 51). [mine] a few lines, once he settles it.

**F25. What comes from v3.** Nothing; v3 results enter as new expressions through sessions; a bulk copy.
Turn 34 asks that every v3 folder be accounted for. [mine] new expressions through sessions only.

**F26. The ID scheme.** Random opaque; time-ordered (carries birth time); the session's ID (carries origin;
formats differ by tool); a readable slug (goes stale); a counter (collides across clones; "a number" to
cite). [mine] random opaque, with the label as what he sees.

**F27. Where records live: where the step log and the ledger view live, and whether tracked.** Under git's
directory, untracked, copied off the machine, with tag changes as trailers in commits; on a separate ref
(commits, which item 6 then reaches); tracked files (against "git ignored"); outside the repository. The
first option has the shape of the first report's fork-4 pick, which T02 dismissed ("… reductionist.
rewind.") without answering tracked against ignored; RR revives it because some record of tag changes is
needed to state the one rule at all, and whether that revival is one he refuses is his to say. [mine] the
first.

**F28. Remotes.** None; GitHub and GitLab as mirrors with a server-side check and twelve labels. "I WANT THE
REPO ON BOTH GITHUB AND GITLAB" (turn 4) was said of v3. [mine] none until he says; a copy off the machine
meanwhile.

**F29. How a side is scored.** Stated forecasts (no local model; each call a draw, stored); code length
under a pinned local model (Shannon's twin; needs his machine's speed and bit-for-bit repeatability
measured). [mine] stated forecasts first, code length after the measurement.

**F30. The operator's standard.** One standard for the whole, set rarely, on the record; an item posed at
each meeting, which would make him grade meetings, a role turn 29 did not address and the agent at C53
called "the gate again"; none. The agent put this at C53; he answered "Just presume …", choosing neither.
[mine] one standard: the product he names.

**F31. The keep check.** Off; on at K check items drawn from a pool that never crosses (needs K large
enough for text forecast noise; at D4's default it gained nothing in the verifier's rerun, though in D4's
toy only arms with the check recovered fully after the goal moved). [mine] off until the stub and
language-model runs set K.

**F32. Parallel meetings.** One at a time; matchings in parallel (commute only with disjoint batches and
no shared memo keys, and a different law of the draw). [mine] one at a time until replay has shown
parallel runs give the serial trees.

**F33. How far no-origin reaches.** Only what crosses in a meeting (what was put to him at C47); also every
expression's folder (no author, time, session ID or other expression's ID); also works' member lists;
also the step log (no record of who met whom). Costs: the wider it reaches, the less lineage, replay and
handoff indexing remain (T50), and works cannot name their members in their content. Unknown: never put to
him beyond the meeting (provenance ledger, Open 6). [mine] every singular expression's folder, not works,
not the step log; works keep member IDs in their content, flagged.

**F34. Map and tag-set changes: whether a change of the placement map or of the tag set counts as a change
in tag configuration.** Yes: a basis event may move expressions, exempt from the commit check by a checked
change of the basis manifest's hash. No: such a change cannot move anything, so the map and the tag set
freeze once expressions exist. Unknown: never asked; "can always come back to the tags and make change"
(C34) presumes changes will happen. [mine] frozen once the first expression registers, until he answers;
trailers name tags against a directory version so old commits keep their meaning.

**F35. Minimal or full run.** Minimal: tag changes as trailers in the commits that make them, a generated
ledger page, a short pointer at session start, an audit script; no runner user, sandboxes, sealed
forecasts or meetings; near-zero upkeep; meets item 11 for expressions that earn tags; gives up replay of
model work, grading, and refusal of forged tag lines. Full: §2 to §4 (§4.9 prices each part). Grounds: "just
a really simple system … super easy to implement and maintain" (turn 27), NPV (W0858). [mine] minimal first;
each part of the full run added only when a measurement shows it is needed; RR is still described
in full (§2 to §4) so that the whole can be traced and priced.

**F36. Where a tag's standard lives, if anywhere.** Label folders at the area roots holding criterion and
check (put to him; turns 57, 58); the one repo-wide directory (C04, the later word on tag text); nowhere,
because the simulation decides (F4's first reading); and what the underscore folders are "PROXIES" for
(W2900). [mine] no label folders; procedures, if any, in the runner's store, named in the directory.

**F37. Inside an expression.** Free files; a fixed menu of 8-10 named folders, mapped deterministically
(turns 39, 45, a lean never withdrawn, said of labels before the twelve tags); a menu tied to the twelve
tags, which W2895 refuses if it means tags get folders. [mine] free files.

**F38. What of a session persists.** The transcript kept outside the tree, hashed in the birth entry,
copied off the machine; a summary the session writes into its own folder; a harvest of his messages (as
v3's `will_said.py` does); a combination. Grounds: turn 1's complaint; the wiped transcripts (T51). [mine]
the folder holds what the session expresses; his messages harvested outside the tree; the transcript's hash
in the birth entry and the transcript copied off the machine.

**F39. Retrieval for the next agent.** A literal ledger list; a semantic index over contents and his kept
words, queried with a session's first prompt (T50; W2465); both. Costs: an index to rebuild; near-identical
texts surfacing outside meetings, a crossing no meeting governs. [mine] the list now; the index once the list
fails.

**F40. Live sessions: whether sessions see each other's live work.** No (registration at session end is the
only way in); yes, a list of live sessions and their working folders in the session-start pointer (W0329,
before v4). Costs: live work read by another session crosses without a meeting. [mine] no, until he says.

**F41. What is graded on the product.** Every expression and every work (RR); only works, with single
expressions graded some other way or not at all ("not any sort of package of operational utility", T45;
"actual configurations of expressions plural, applied", T48). [mine] every expression and every work, flagged
against T45.

**Crosswalk to the twelve system/works forks**, which he called "valid and legitimate" after "a cursory scan"
(T50) (research_notes/expression-architecture/system-works-fork/SYNTHESIS.md):

| SYNTHESIS fork | here | RR's side |
|---|---|---|
| 1. how an item gets in, and does anything ever leave | F2 (every session registers), F12, "nothing deleted" | by having happened; nothing leaves |
| 2. one store or several | F20, F27 | several: basis, step log, ledger view |
| 3. where standing lives | §2(e) (tags as standing; "no superseding", C09) | computed from tags; no standing beside them |
| 4. does a work reach for the record, or the record hold the frame | §2(f); not otherwise taken up | absent |
| 5. can the record be read freely and used as a test | §2(f) prior art; F17 | test of difference only; hidden answers kept by the runner |
| 6. when the particular is bound, and who supplies it | F19 | pinned (bound before) |
| 7. is a unit kept ignorant of its use or fitted to it | not taken up | absent |
| 8. is what makes it work written beforehand or settled at application | F4, F5 (tests written beforehand against the simulation deciding) | written beforehand (tests) |
| 9. is "it works" a property of a unit or only of a configured whole | F41 | both graded; flagged against T45 |
| 10. units first, or a thin whole first | §10 (works not first) | units first |
| 11. inside a work, do expressions keep their standing | F18 (members referenced, unchanged) | they keep it |
| 12. what is it for | §2(i), Q13 | open; two measures without a purpose |

---

## 9. Decisions, in dependency order, one at a time

Each is a question in plain words, with the options, what it waits on, a pick marked [mine], why, and
whose it is: **his** (a decision only he can make) or **agent first** (an agent answers it with research
or measurement and reports the answer, without putting it to him: "well why dont you attempt to answer
these questions before … putting them to me as questions they will ask?", W1323, before v4; "Stop and ask
if when there is a critical decision", W0493, before v4). When an expression or a tag is named to him, it
goes by its label, not its number (W0089); the numbers below (Q1 to Q38) only index the dependency graph.

**This table is an index of where his word is missing, not a queue to put to him.** The first research
report's forks were worked as a list, one at a time, and he answered: "this is not a good way to
disposition. fork 1 is right. fork 2 you found a paradox and expected a clean answer. the rest of them
you're just being … reductionist. rewind." (T02). So: questions marked agent first are not put to him;
of his, one comes up only when the work reaches it, one at a time ("so one thing at a time.", C56), after
the research or measurement it turns on ("only ask after you have run the math or some sort of formal
reasoning.", W1735), as question, fork and tradeoffs ("ASK THE QUESTION, LAY OUT THE FORK, THEN THE
TRADEOFFS", W1717); and the record question (Q4), which revives a fork he dismissed at T02, is not put to
him again unless he reopens it. The structure follows D6 §7, corrected and extended.

| # | the question, in plain words | options | waits on | pick [mine] | why | whose |
|---|---|---|---|---|---|---|
| Q1 | Does "rules do not exist" leave the one rule standing? | stands; gone | nothing | stands | C09 answered the agent's line on whether items are "superseded or they rule", which is about standing; without the one rule, turn 27's "before it can be said to have been "handled"" has nothing to mean | his |
| Q2 | What does the one rule register: every commit; commits touching an expression, per expression, with content kept in the step log between tag changes; the same per event; folder moves only; branches merged on a tag change? | F1 (a) to (e) | Q1; the stub's stall number (§5.3) | per expression, content in the log | keeps item 6 for every commit that touches an expression, keeps "mutate and evolve" (C46, "I would say"), keeps "git ignored" (turn 29), and does not stall | his |
| Q3 | Does it reach design and basis commits, and does anything refuse, or does everything only report? | F1b; F1c (every refusing mechanism of §4.5) | Q2 | outside; nothing refuses his typing; refusals only on `main` and the runner's record | his approvals of design commits that changed no tag; C09 and 05:28 may reach any refusing mechanism; his orders against checks in his way (W1674, W1690) | his |
| Q4 | Where are tag changes recorded, and is the ledger tracked? | trailers in commit messages with an untracked view; a tracked ledger file; an ignored ledger only; tags inside folders | Q2 | trailers plus an untracked view, never edited | some record of tag changes is needed to state the one rule; but this pick revives the first report's fork-4 pick, which he dismissed at T02 ("… reductionist. rewind.") without answering tracked against ignored | his; not put again unless he reopens it |
| Q5 | Which sessions become expressions, and when do they register: the first human prompt; continuing sessions; pasted boot prompts; other tools; a quick command; untagged sessions? | F2; F3; F3b | Q2, Q4 | first human prompt of a new or cleared session, pastes included, no command; register at the end even untagged; continuing sessions are new expressions with lineage in the log | W2823's own test ("a human writing a prompt", "then consider that"); every session visible to the next agent (item 11) | his |
| Q6 | The ID scheme | F26 | nothing; needed before any build | random, opaque, with the label as what he sees | mints without coordination; carries no origin; W0089 for what he reads | agent first |
| Q7 | Can a tag fail to be kept; can an expression go back to `germs/`; is "die out" losing every tag while staying on disk? | F12 | nothing | yes, yes, yes | "kept" implies it can fail to be kept; RR deletes nothing [mine; "Nothing is deleted." is the report's G5, agent text] | his |
| Q8 | The placement map | F16, with the five maps and their counts | Q7; the stub's churn numbers | highest complete set | a folder says what an expression is (turn 54); no prerequisites answers one half of his C28 question; the exit map is the strong alternative; the area rule was part of a fork dismissed at T02 and asked again by him at C28 | his |
| Q9 | What is "THIS system", and did the mute of T48 reach T38 and T45? | F15 | nothing | `chiral` reads content only, yes or no; "THIS system" is the basis's own hand | "A system cannot confer it. It is yes or no." (C32 put); "fundamental" (T13) pulls against a tag that moves with the basis; RR does not engage his C23 and C26 cues | his |
| Q10 | How are tags earned, and who awards them: the simulation itself, or fixed tests; a model, scripts, the expression's own agent, him? | F4, F5 | nothing | fixed tests run by the runner (a pinned model and scripts), with within-unit counterfactuals from the expression's own confined agent; a departure from the plain sense of 05:28 and T13 | no expression adjudicates (T01) under either reading; an agent that can reach its grade alters it (DGM); the meeting reading stands on equal footing (§2(e)) | his |
| Q11 | Under the reading he takes, how each tag is earned, one at a time: `heritable` first, then `irreducible`, then `teleonomic` (Pittendrigh's broad sense or Mayr's narrower one), then the other columns; `coaxial` with its history question; `chiral` after Q9 | F6, F14 | Q5, Q7, Q9, Q10 | no pick on criteria: criteria and tests are the agents' framing until he takes them up; T08 was his route for naming the first tag, not for writing criteria; a worked case on one real session before anything goes live | the first tag must come from within-unit simulation (D6 F2); nothing moves until a way to earn a tag exists (Theorem 3.14) | his |
| Q12 | May a later session edit an existing expression? | F13 | Q5 | no; resume its own session instead | one agent per expression (W2823); arrivals as the inflow | his |
| Q13 | What is the whole for: what product, for whom, over what horizon? | his; options include those he named before v4, among them "FIND A … WAY FOR OBELISK TO WIN AND THEN WE WILL USE THAT AS SIGNAL FOR WHAT IT IS GOOD AT" (W1583) | nothing; asked after the mechanics, as he ordered (T01) | none: his | it decides what tests or meetings reward, whether meetings are graded, what works produce, and what goals and targets §10 owes | his |
| Q14 | The operator's standard: one for the whole, set rarely; an item at each meeting; none | F30 | Q13 | one standard: the named product | a lever, not a gate; turn 29 removed one limit, not every role for him; C52's "a "thing" or goal the whole system is directed by" ("I believe") | his |
| Q15 | Where the thing both predict comes from | F17 | Q13, Q14 | items from the product's domain that resolve after the models' cutoff, each used once | unknown to both, unshaped, used once (RS "target"); the toy showed session targets select the model's own pull | his |
| Q16 | What one meeting changes: what crosses, which way, with what chance, with or without the receiver's check; and what a grade does | F9, F10, F11, F31 | Q2, Q10, Q11, Q15; the stub and language-model runs | forecasts cross from the better to the worse, thresholded logistic on the per-item margin, check off until K is set; grades steer crossing only | the sources' direction; fewest marks of origin; no source says which part to copy; most of it repeats the agent's C55 set, which he refused as a whole | agent first (measured), then his |
| Q17 | Who carries out a meeting, and is the human in it? | F8, F8b | Q16 | the runner draws, seals, scores and records; each side's own confined agent forecasts and rewrites only itself; the LLM half alone inside steps | no party outside the two writes either content (T01); meetings need not wait for him | his |
| Q18 | When meetings happen and who meets whom: the draw, the trigger, one at a time or several | F7, F32 | Q17; the stub's numbers | a uniform expression with an edge, then a uniform neighbour; on his command, then a budgeted loop; one at a time | equal start rates; replay before parallelism | agent first |
| Q19 | What a work is, how it forms, pinned or followed members, its tags, and the one rule over `works/` | F18, F19 | Q2, Q8, Q9 | an expression of the one type, not single, in `works/`, members pinned, outside the one rule and the draw until he says | C09, C11 (said of the agent's whole account) and C12 hold together; the C10 question was the agent's and went unanswered | his |
| Q20 | Where the runner's code lives | F21 | Q19 | outside obelisk-v4 until he places it | shared code had `works/` as its home by his word (turns 46 to 48; item 2, turn 55) before C12; whether C12 overtook it is his; the fork revives the dismissed fork 6 | his |
| Q21 | What `system/` holds | F20 | Q4, Q9, Q19, Q20 | only what every step is read against | "is read against" (C12 put); W2900; T49's "in a sense it is what will "colorize"" left open | his |
| Q22 | Where his words, prior art and the open fifth folder ("something for novel interpretations or primary sources", turn 43, kept open as item 8) live; whether "can be demoted" survives C09 | his | Q21 | outside the tracked tree, never edited; prior art only as a test of difference if a grade uses it | the one place that meets "never ever be edited" and "zero quotes anywhere" | his |
| Q23 | `milieu/` | F22 | Q17 | no folder; the board is the milieu | C12 keeps expressions out of any other folder | his |
| Q24 | Colorization before or after configuration, or by `system/`; and is the fork at `system/`/`works/` the same as the one between `formal/` and `foundational/`? | his | Q13, Q19, Q21 | none | both turn on the purpose (T49) | his |
| Q25 | Remotes, and a copy off the machine | F28 | Q2 | no remote yet; a copy of the step log and his words off the machine | durability after the wiped transcripts (T51) | his for remotes; agent first for the copy |
| Q26 | The agent instruction file, and which of his working words it carries | F24 | Q21 | a few lines at the root, pointing to the ledger view, the current view and the tag directory | W1462 | his |
| Q27 | What comes in from v3, and how every v3 folder is accounted for | F25 | Q5, Q13 | only as new expressions written by sessions | no v3 meanings (C40); nothing deleted in v3 (W2899); turn 34 | his |
| Q28 | A correction pass on obelisk-v4's README and TAGS.md (the list in §7, item 42) | his to order | Q1 to Q4 | one pass, his words restored where cut | "NO MORE NO LESS" (W2899) | his |
| Q29 | The tagged or not-yet-tagged line "all the way up and down" (item 2): what are the lines, and do they bear on who meets? | his | nothing | none | deferred at turn 62 and never answered | his |
| Q30 | Does any check across expressions remain outside meetings (item 10, invariants, `cases/`)? | his | Q29 | none | C08 ("as i think about it") and W2900 overtake it in the ledgers' reading, and no invariants tag is among the twelve | his |
| Q31 | How far does "no mark of origin" reach: meetings only, every folder, works' member lists, the step log? | F33 | Q19 | every singular expression's folder; not works or the log | C47's yes went to one bullet about what crosses; lineage and handoffs need a record (T50) | his |
| Q32 | Does a change of the placement map or of the tag set count as a change in tag configuration? | F34 | Q8 | frozen until he answers | Theorem 3.4 holds only within one map; "can always come back to the tags and make change" (C34) | his |
| Q33 | A minimal run, or the full one? | F35 | Q2, Q4 | minimal first | "just a really simple system … super easy to implement and maintain" (turn 27); NPV (W0858); §4.9 | his |
| Q34 | Where does a tag's standard live, if anywhere, and what are the underscore folders "PROXIES" for? | F36 | Q10 | no label folders | agreed at turns 57 and 58, then W2900; C04 is the later word on tag text | his |
| Q35 | Inside an expression: free files, or a menu of 8-10 named folders? | F37 | Q34 | free files | turn 45's lean, never withdrawn, said before the twelve tags; W2895 | his |
| Q36 | What of a session persists, and do sessions see each other's live work? | F38, F40 | Q5 | the folder holds what the session expresses; his messages harvested; transcript hashed and copied off the machine; no live view yet | turn 1; T51; W0329 | his |
| Q37 | How does the next agent find what it needs: a list, or semantic retrieval and an index across sessions? | F39 | Q5 | the list now; the index once the list fails | T50 | agent first (measure when the list fails), then his |
| Q38 | What is graded on the product: every expression, or only works? | F41 | Q13, Q19 | every expression and every work, flagged | T45's "not any sort of package of operational utility" | his |

**The dependency graph** ("A → B": A must be answered before B):

```
Q1 → Q2 → Q3
Q2 → Q4 → Q5 → Q11, Q12, Q27, Q36, Q37
Q2 → Q16, Q19, Q25, Q33
Q4 → Q21, Q33
Q7 → Q8 → Q19, Q32
Q7 → Q11
Q9 → Q11, Q19, Q21
Q10 → Q11; Q10 → Q34 → Q35
Q11 → Q16
Q13 → Q14 → Q15 → Q16 → Q17 → Q18, Q23
Q13 → Q24, Q27, Q38
Q19 → Q20 → Q21 → Q22, Q26
Q19 → Q31, Q38
Q21 → Q24
Q29 → Q30
Q1, Q2, Q3, Q4 → Q28
Roots: Q1, Q6, Q7, Q9, Q10, Q13, Q29
```

What leaves the frozen start (Theorem 3.14): Q1, Q2, Q4 (or the minimal run of Q33) and Q5 make a first
registration possible, Q6 lets it be built, and Q10 with the first part of Q11 (how `heritable` is earned)
makes a first tag possible. Nothing about meetings, works, grading or purpose is needed before an
expression can exist and the next agent can know it exists (item 11).

**The first question, as it would be put to him:**

> "rules do not exist" (C09) and "that's the only rule" (turn 27; "i only remember ever saying there is
> one rule", W2902) are both in obelisk-v4's README. Does "rules do not exist" leave the one rule
> standing? My pick is yes: C09 answered the agent's line on whether things are "superseded or they
> rule", which is about standing, and without the one rule, turn 27's "you just have to cross tag change
> worthy threshold of "thing" before it can be said to have been "handled"" has nothing left to mean.

---

## 10. What to build first, and its cost

**In obelisk-v4: nothing yet.** Every piece of machinery would put an unsettled choice on disk, which
"MAKE V4 FOLDER COMPATIBLE WITH WHAT WE SETTLED. NO MORE NO LESS." (W2899) and "WE HAVE IDEAS. WE DO NOT
HAVE A SETTLE CONFIGURATION." (W2900) refuse (D6 §6.1). Nothing is built at all without his go: "Just
follow along unless i ask q." (turn 31); "gimme the plan and wait for my "go"" (W0470, before v4); the
ledger built ahead of him was stopped at turn 30.

**What it should cost, in his words.** "just a really simple system like that with only one rule …
spitballing here. but this seems super easy to implement and maintain, potentially asymmetric gains just
from being on the same page schematically." (turn 27). Before v4: "information and degrees of freedom and
process is not free and must be justified on NPV terms for adoption" (W0858); "… no i'm not paying $100 for
you to run what is probably a bullshit test in the first place" (W1521); "don't be super aggressive with
token spend." (W2662). So the order below builds the minimal run first, adds each part of the full run only
when a measurement shows it is needed (§4.9), and asks before any run that spends more than a few dollars.

With his go, in this order (M):

1. **The stub simulation** of §5.3, outside both repositories. No model calls; a few hundred lines of
   Python with NumPy; the RR baseline with one factor varied at a time, 30 cells, one cell timed before
   any time is quoted; one agent working session (vendor average "around $13 per developer per active
   day", via D3). It answers, with numbers, the questions on what the one rule registers (Q2: does the
   discarding reading stall?), the placement map (Q8: how often each map moves expressions back), what a
   meeting changes (Q16: which direction gains, and whether the keep check gains anything at realistic
   noise) and the draw (Q18: the band of arrival rates for RR's own arm; the gate's density as tags
   accumulate). It cannot say anything about real texts, tests or model rewrites.
2. **The minimal run** (F35), outside obelisk-v4, against fixture expressions marked as fixtures, once he
   has answered Q1, Q2, Q4 or Q33, Q5 and Q6: birth from real session events with the human marker; ID
   minting; tag changes as trailers in the commits that make them; the ledger page and the session-start
   pointer; placement; an audit of every commit on `main`; a harvest of his messages and a copy off the
   machine. A few hundred lines of standard-library Python plus tests; one working session; no model
   calls. D3's Build 0 is the larger version, with the step log, the runner as sole writer and the hook
   (about 600 lines; a 60-line core of the hook already behaved as specified in D3's run, refusing a move
   with no tag change even under `--no-verify`); its parts come in only as they are shown to be needed.
3. **The smallest real case, in obelisk-v4**, once he has settled Q1 to Q6 and how tags are earned (Q10,
   and the first part of Q11): one real session end to end: birth, content, `heritable` earned or not by
   whatever way he has taken up (under RR, a test whose criterion he has accepted, run with its flip rate
   measured: the same content tested, say, ten times with fresh draws, about $0.30 at Sonnet prices), the
   commit carrying its tag line, the ledger line, and the next session starting with it in view (D6 §6.3).
   This is the first thing that leaves the frozen start, and it serves the settled purpose with no meeting
   at all.
4. **The purpose, measured**: on the real sessions that follow, the bits of what each session concluded
   that a later reader still lacks given a stated view of the record (§2(i); D5), on a pinned local model
   on his machine; and the time from a session's end to its work's first tag change. No fee; machine time
   unmeasured; it needs no answer to any open question beyond step 3.
5. **After he names a product** (Q13 to Q15): one graded meeting between two fixtures, opened and closed
   on items he connects, forecasts stated, nothing crossing, graded, logged and replayed (about $0.07 to
   $0.14 of model calls, D3 Build 1); then local scoring measured on his 24 GB M4 for speed and
   bit-for-bit repeatability (D3 Build 2); then the language-model simulation of §5.4 (priced from §4.3:
   meetings from about $2 to $97 per arm at Haiku and $42 to $1,940 at Sonnet, plus the audit, about $70
   to $4,600 per arm by tier, less with several items per call or local scoring), each arm only on his
   word; only then meetings in the repository.

**Goals and targets.** Before v4 he asked for "real goals and targets to orient towards" over "the next
2-3 months" (W0084, for an earlier repository) and to "have our eyes on 2031" (W0931). This design sets
none for v4, because what the whole is for is open (Q13). What it can offer is measurements to set
targets on once he names them: `E` falling, the time to push shortening, and, with a product, bits on the
product's items rising against an audit set. The horizon is his.

**Not first:** `works/`, `milieu/`, remotes, parallel meetings, tests that read history (D4 §11), the
semantic index (F39), a list of live sessions (F40). Open tooling questions, none of them settled for v4:
how tools are declared (v3 locks them, "1 is good", turn 19, said of v3's toolbox); where Lean source
would sit, given "we shouldn't optimize the architecture around the demands and constraints and meaning of
a Lean proof" (T44); and whether v4's runs get a replay drawing as v3's experiments do (W1567, before v4).

---

## Appendix. Which design each part came from, and which verifier issues were addressed

### A.1 Sources of each part

| part | taken mainly from | changed here |
|---|---|---|
| §0, §2(a) objects | D1 §3, D2 §2, D3 §3, D6 §2.1 | one name for the runner [mine]; "the repository at step k" for the global object; current view and leases added after the soundness critic |
| §2(b) one expression's life | D2 §3 stages A to I; D3 §6 | sessions classified with the vendor facts the verifiers found; birth by log entry |
| §2(c) the kernel | D1 §9.3, D3 §8, D4 §5, D5 §3.8 and §3.11 | signed margin, one direction, per-item scaling; forecasts cross; check off until measured; opened and closed around resolution; parts repeating the refused C55 set disclosed |
| §2(d) grading and determinism | D1 §10, D3 §8.5 and §9.3, D5 §3.10 and §3.12 | Kelly as an identity; the D5 temperature reading kept as (M) |
| §2(e) tags and placement | D1 §5 to §7, D2 §2.3 and §3D, D4 §4.2, D5 §3.4 and §3.6, D6 X29 | chiral content-only; who awards as a fork; five maps counted this pass |
| §2(f) works and system | D1 §12, D2 stage H, D3 §11, D4 §7, D5 §3.14 and §3.15, D6 X22 and X31 | works as non-single expressions [mine] |
| §2(g) Markov | D1 §13, D2 §8, D3 §10, D4 §7.5, D5 §3.16, D6 §2.8 | memo and open items in the state; controlled chain; one meeting at a time |
| §2(h) operator | D2 §7, D3 §12, D4 §7.4, D5 §3.12, D6 X7 and X24 | telemetry page from D4 |
| §2(i) purpose | D1 §19, D2 §11, D3 §14, D5 §3.18 | E from D5 |
| §3 formal | D1 (theorems 6.1–6.7, 7.1–7.4, 8.1–8.3, 13.1–13.5, 15.1–15.8) | capacity bound restated with the outcome term and read as a bound on dependence; state widened |
| §4 software | D3 throughout; D2 §5.5–5.6 and §6.3; D1 §17 | step log outside commits (item 6); runner as sole writer; check recomputes masks |
| §5 dynamics | D4 §8 and §9; D6 §6.2; D2 §5 | the verifier's rerun of D4's default; audit cost added |
| §6 grounding | D5 §2 and §4 | verifier corrections kept |
| §7 conflicts | D6 §4; D2 §10; D1 §20; D3 §2; D5 §5; the ledgers' Tensions | not resolved |
| §8 forks | D1 §21, D2 §9, D3 §16, D4 §10, D5 §6, D6 §7 | merged into 32 forks, then 9 more from the critics; crosswalk to the twelve system/works forks |
| §9 decisions | D6 §7 | corrected: first question's justification; added sessions, who awards, edits, v3, correction pass |
| §10 build | D6 §6, D3 §15, D5 §7, D4 §11, D2 §12 | nothing in v4 before his word; his go before any build |


### A.2 Verifier issues addressed (high and medium), by design

Revised after the critics: several claims in the first version of this list were not true of the body;
each is now true, or says what was done instead.

**D1 (formal).** Admission only on earning a tag dropped: every human-started session is an expression
(W2823, "then consider that", governs item 5) [F2, §2(b)]. `chiral` no longer basis-dependent:
content-only, yes or no, after C32's put [§2(e), F15]. "configuration" kept for his uses; the global object
is "the repository at step k". The whole-set chain is presented as an analytic device, also on §0; the
meeting statement is the one grounded in his words [§0 item 16, §2(g)]. "activated" not used; T13 quoted
with "on every level". The refusing hook is a fork with an audit-only option, now extended to every
refusing mechanism [F1c, §4.5]. No one-rule scope attributed to him; C56 unanswered [§7 item 2]. C12 quoted
whole, with "there's a lot more to settle on these last two folders, but our current understanding is
right." [§2(a), §2(f)]; C11 quoted as his own questions, where the bridge to `works/` and the shared basis
began [§1, §2(f)]. C52 "I believe", T45 "i believe", C46 "I would say", C48 "to my mind" and W2823 "then
consider that" kept and marked leans wherever they are used as ground. The placement probe noted as refused
at C29; T17 quoted; the exit map added; "two suffices" marked mine [§2(e)]. `heritable` as an entry mark
kept only as a fork option, with the gate cost [F6]. Memo made part of the state, keyed on what each test
reads [§2(e) slot item 4, §2(g)]. Placement-map changes: a basis event cannot move an expression while the
map is frozen, and whether a map change is a tag change is the fork on map and tag-set changes [§3.2,
Theorem 3.4, F34]. One meeting is one change of the pair, opened and closed around resolution [§2(c),
§2(g)]. Controlled Markov statement for adaptive inputs, with the independence condition including the
inputs [§2(g)]. Worktree is not confinement; plain calls or sandbox [§2(a)]. Commit guard per expression;
"since" defined by each expression's own last registered commit [I11]. Acceptance probability scaled per
item, β in the basis, log space, with a basis bound against saturation [§2(c), Lemma 3.13]. Kelly as an
identity, hypotheses unmet; normalisation and tokenizer for propriety [§2(d), Lemma 3.17]. Capacity bound
restated with the outcome term and presented as a bound on dependence, not distinctness [Theorem 3.12].
Costs corrected, with `n` runs per verdict and thinking settings [§4.3]. Counter IDs replaced by random IDs
[F26]. Session continuity added [§4.7, F3b]. Ledgers: see A.3, which no longer claims more than was done.
C05 zero quotes accounted for [§4.1, §7 item 31]. T02's dismissal cited wherever a fork revives one of the
report's forks 3 to 7 [F16, F21, F27, Q4, Q8, §7 items 4 and 50] and for Fork 2 [F5]. Grounding names (C10)
and the T42 fork are in §6 and §7. Build first no longer admits anything before tags can be earned; nothing
built without his go [§10].

**D2 (lifecycle).** Who awards a tag is a fork with six options, the meeting itself among them [F5]. The
kernel is disclosed as assembled, as the earlier SPEC was (C56, C57), with RS's backing per part and the
parts that repeat the refused C55 set [§2(c)]. C36 quoted whole wherever it is used. Only no-origin is put to
him at C47, of what crosses in a meeting; RR's extension to every folder is marked mine [§2(a), F33];
whether something can pass is marked open. C46's "Yes I would say" kept. Turn 40's "can be demoted" not used
as grounds for losing tags [§7 item 16]. Chiral tied to a direction file dropped; "THIS system" a fork
[F15]. C50's "shared surface" marked as the agent's report [§2(c)]. Irreducible's counterfactual comes from
the expression's own agent (TAGS.md's "within the reach of the expression's own agent", agent wording after
T14) with the verdict by the runner [F5]. Headless meeting agents against W2823: the human in meetings is a
fork [F8b], and whether later sessions may edit is a fork [F13]. The landing check no longer trusts commit
messages; it recomputes tags and walks every commit [§4.4, §4.5]. The runner is the sole writer, as its own
user [§4.3]. Fork, resume and SessionEnd semantics corrected; resumes take a lease and start from the
current view [§2(b)]. `--bare` replaced by plain calls [§2(a)]. Noisy tests: k-of-n, priced [§2(e), §4.3].
Absorbing classes stated, with resumes [Theorem 3.15]. Building without his go removed [§10].

**D3 (repository).** The claim that the gitignored-ledger conflict was "never put to him" is corrected in
the body: it was the report's fork 4 and the T01 question, and T02 dismissed forks 3 to 7 [§7 item 4, F27,
Q4]. Item 6 covers commits: S2 plus S4 (content commits on `main` that change no tag) dropped; RR keeps
content out of commits and in the log and the current view [F1, §2(a)]. Agent text no longer given as his
(the put-to-him form throughout, §0 included). P1 probe noted (C29); C28 marked a question, "but also"
quoted. C48's "whole set" not revived as a state. 05:28's "deterministic execution" noted as said of the
agent [§1]. Works as non-expressions no longer assumed [F18]. The three-source target registry (C55's set)
not used; sessions are inflow only [F17]. The owner commit–reveal pick noted as the one he called "still
insufficient" [F17]. Draws from the operating system, logged, in place of a seed from the log head [§2(c),
§2(g)]. Confinement by plain calls [§2(a)]. Empty birth folders: births are log entries, with a placeholder
file if empty [§2(b)]. Dyad sessions reading the whole repository named as the one crossing outside
meetings, at birth [§2(g), §7]. State completed with items, pending meetings and leases [§2(g)]. Commitment
format fixed [§4.2]. `V4-Basis` defined as a manifest hash. Arithmetic corrected (−1.857 bits; Δ = 1.120).
`refs/v4` replaced by a log under git's directory with an off-machine copy [§4.1]. The evolutionary
mechanism is present (crossing) and is gated by measurement, not absent [§2(c)].

**D4 (dynamics).** The ledger is untracked (turn 29) [§2(a), F27]. "Own agent" means the pair; sub-sessions
are within-unit [§2(a)]. The population chain is a device, not his state [§0 item 16, §2(g)]. C36 quoted
whole, and D4's "his C36 lean" arm relabelled [§5.1, §5.3]. The battlefront lean marked as set aside at
C43–C44. The toy's default rerun by its verifier reported (−0.887; −1.005 at noise 1.0) [§5.1]; its inflow
results restated for RR's own arm [§5.1 item 4]. The one-rule check does not block basis commits [F1b]. The
audit's cost added [§5.4]. Late outcomes and pending meetings in the state [§2(g)]. Random tags: memo plus
k-of-n [§2(e)]. Content-only tags against "THIS system": the fork on THIS system [F15]. Entry, continuation
sessions and `heritable`'s channel covered, with `heritable` read from content [§2(b), §4.7, F6].

**D5 (grounding).** C55 parts disclosed where reused: the table in §2(c), F9, F10, §5.1 item 11. C57's
target sort used only as the agent's text. «no mark of origin» and «holds it as its own» marked as the
agent's wording put to him. New sessions as a target source (the agents' C54 and C56 idea) dropped: inflow
only, and that inflow role marked mine, apart from C53's "source of determinism" [§2(g), F17]. The one-sided
margin fixed: signed total, one direction per meeting [§2(c)]. Readings that refuse births, works and basis
commits avoided: births register, basis and works outside [F1, F1b, F2]. Enforcement made concrete: runner
as sole writer under its own user, owner acts authenticated outside sessions [§4.3]. Colorization at
configuration marked mine, and T49's first half quoted [§2(f)]. C46 as distinctness of content marked mine
[§6, Theorem 3.12]. The tag directory's place not fixed [§2(a)]. Uncalibrated tests: flip rates and k-of-n
before going live [§2(e)].

**D6 (skeptic).** Its reading of his three levels of state as expression, kernel and configuration
corrected: his third unit is the work (C48) [§2(g)]. The argument from a fixed law of the step dropped from
the first question [§9]. The headline fixed point kept as conditional on no way to earn a tag existing,
which is a fact of TAGS.md [Theorem 3.14]. The tag directory not placed in `system/` (C04 fixes no place).
Things are named to him by label (W0089) [§9, and running text throughout].

**Dropped as unfaithful** (from any design or from this file's first version): admission only on a tag;
`chiral` moved by the basis; the whole set as "the state", on §0 too; "activated" as a word for v4; "lost"
as his word; a winner's tag as settled; the next arriving expression as the target; the three-source
registry; the owner-side target as decided; content commits on `main` without tag change; the tag directory
as part of `system/` by his word; any quote of the C48 closing line or of C55; any "rule" besides his one;
tag tests and criteria presented as his mechanism; the C10 question presented as his; a toy arm labelled
as his C36 lean; turn 29 read as "he never sets a tag"; C47's yes read as covering every folder.

### A.3 What this pass read

**The first version.** It reported reading all 25 ledgers, most "in full", the six designs in full
except D2 §4, obelisk-v4's README and TAGS.md, and RS, and ran as one agent with no tool to start other
agents, so the "swarms" of C57 were the earlier agents of the pass (the ledger readers, the six designers
and their verifiers). The completeness critic then found items in those ledgers' own summary sections
that the first version did not account for (among them folders-part1, Leans 6 and 7, Open 1, 10, 11 and
15; tags-logic, Open, the tagged line and the "PROXIES"; provenance-part2, Open 3 and 6; purpose, Leans 6
and 9, Open 7, Tension 13; agents-part3, Tension 7). Whatever "read in full" meant, it did not mean
"accounted for", and the claim is withdrawn.

**This revision.** It also ran as one agent with no tool to start other agents. For every critic issue it
went back to the source: the capsule's turns 1 to 3, 19, 23 to 63 (`sealed/CAPSULE-20261125-0N.md`); the
2026-11-26 turns T01 to T52 (`sealed/TURNS-536517ec-0N.md`), with the agent texts T01, T05, T07 and T08
answer; the C turns C01 to C57 with the agent texts each answers (`turns-current/`); the archive entries
cited (W0084 to W2911); the 05:28 message as the agents-part4 and judging-part1 ledgers quote it from the
session transcript; the research report's forks section and its G5 and W1 and W2 entries; the summary
sections of the folders-part1, tags-logic, provenance-part2 and purpose ledgers; the system-works fork
SYNTHESIS; D4 §9.2; P3's notes on Traulsen, Nowak and Pacheco and on Schaefer, Byrski and Smolka; the vendor
model table for prices and thinking settings; and one paper search on lumpability. Numbers marked "by
script" were recomputed (the stub's grid, the cost table, the floating-point saturation points; the
placement counts and gate probabilities were recomputed by script in the first version).

### A.4 Crosswalk: where each ledger's items are accounted for

By ledger, the sections that account for its Settled, Leans, Open and Tension items. An item-by-item table
of every summary item was not built in this pass; the items the completeness critic found missing are
listed after it with where each now sits, so the check can be rerun against them.

| ledger | sections |
|---|---|
| purpose | §1 why it exists; §2(i); §4.9; §7 items 37, 47, 56, 64; F35, F41; Q13 |
| unit | §1; §2(a); §7 items 24 to 28 |
| tags-names parts 1 and 2 | §1 tag names (replacements, standards, starter tags, replacement words); §2(a) table; §2(e) |
| tags-logic | §1; §2(e); §7 items 16 to 22, 48, 49, 52, 57, 58; F4 to F6, F12, F14 to F16, F34, F36; Q29, Q30 |
| one-rule | §1; §2(b) step 5; §4.5; §7 items 1 to 6, 46; F1, F1b, F1c; Q1 to Q4 |
| folders parts 1 and 2 | §1 folders; §2(a); §4.1; §7 items 48, 49; F36, F37; Q34, Q35 |
| system-works | §1; §2(f); §7 items 27, 35, 36, 40, 41, 54, 63; F18 to F22, F33; the SYNTHESIS crosswalk in §8 |
| meetings | §1; §2(c); §7 items 7 to 14, 53, 57; F7 to F11 |
| process parts 1 to 3 | §1; §2(g); §2(e) his verbs; §7 item 51 |
| judging parts 1 and 2 | §1; §2(e); §2(h); §2(i) the parked question; §7 items 7, 12, 53 |
| provenance parts 1 and 2 | §1; §2(a) the ledger view; §4.1, §4.2, §4.4; §7 items 4, 30 to 34, 54; F27, F33; Q4, Q31 |
| agents parts 1 to 4 | §1 agents; §2(h); §4.6, §4.7; §7 items 43, 44, 50, 59, 61; F24; §9's opening |
| grounding | §1; §6; §7 items 39, 55 |
| tooling | §1 tooling; §4.1, §4.5; §2(h) something to look at; §10 open tooling; §7 item 46 |
| v3-relation | §1; §4.8; §7 items 25, 55; F25; Q27 |
| other | §1 other (color, uses); §2(f) colorization; §7 item 41 |

Items the completeness critic found missing, and where each now sits: the label folders and "PROXIES"
(§1, §2(a), §4.1, §7 item 48, F36, Q34); T02 and the dismissed forks (§1, §2(a), §4.2, §7 items 4 and 50,
F16, F21, F27, Q4, §9's opening); simplicity, NPV and spend (§0 item 22, §1, §2(i), §4.3, §4.9, §7 item 47,
F35, §10); the 8-10 menu (§1, §2(a), §4.2, §7 item 49, F37, Q35); the tagged line (§1, §2(c), §2(e), §7
item 57, Q29); item 10, invariants and `cases/` (§1, §2(f), §7 item 58, Q30); the 05:28 "predispositions"
(§1, §2(c), §7 item 51); turn 1 and persistence (§1, §2(b), §7 item 60, F38); T50 and semantic retrieval
(§4.6, §7 item 62, F39); the twelve system/works forks (§8 crosswalk); T49's first half and "color" (§1,
§2(f), §7 items 41 and 63, F19, F20); turn 27's determinism locus and "5% efficiency gain" (§1, §2(d), §2(i));
the C36 findings (§7 item 53); W1674 and W1690 (§1, §4.5, §7 item 46, F1c); the failure-mode brief (§6, §7
item 59); works' member IDs against no-origin (§2(f), §7 item 54, F33); turn 34 and T03 (§1, §4.8, §7 item
55); W0329 and live sessions (§1, §2(b), §7 item 61, F40); T45's "operational utility" (§2(f), §7 item 56,
F41); the quick command (§2(b), §2(e), F3); the report's `works/` glosses (§1, §2(f)); the uses, who it is
for, and the horizon (§1, §2(i), §7 item 64, §10, Q13); his standards for tag words (§1, §2(e)); his tag-12
cues (§1, §2(e), F15); changes to the tag set (§3.4, §4.2, F34); the "3-5 files at each of 4 roots" (§1,
§4.1); the starter tags, pre- and post-lab, and replacement words (§1); method words in the agent file and
which questions are his (§4.6, F24, §9); tooling words (§1, §2(h), §10); labels in running text (How to
read this, and throughout).

## Appendix: critic issues and how each was handled

Three critics read the first version: fidelity (20 issues), soundness (20) and completeness (31). Every
issue was checked against the corpus or the source before the fix was written. All high and medium
issues were fixed; every low issue was fixed too, two of them only in part, as marked.

**Fidelity**

1. (high) "Never put to him" was false: corrected to the report's fork 4, the T01 question and T02's
   dismissal [§7 item 4]; Q4, F27 and F21 now say they revive dismissed forks, and "the only option that
   meets…" was dropped as a reason [§9 Q4, F27, F21, §4.2]; A.2 corrected.
2. (high) The kernel repeats the refused C55 set: "his six-part suggestion set" now "the agent's"; a table
   names which RR steps repeat which C55 parts and says he refused the set as a whole [§2(c), F9, F10, §5.1
   item 11]; "new sessions as the inflow of variation" marked [mine], kept apart from C53's "source of
   determinism" [§0 item 12, §2(g)]; A.2 corrected.
3. (high) Tests presented as his mechanism: his words now put earning, keeping and adjudicating in the
   simulations (05:28, T13); RR's tests are marked [mine], a departure; the W marks on the mechanism were
   dropped; "criteria are his, by his route (T08)" removed, with T08 as his route for naming the first tag
   only; the meeting-decides reading set on equal footing [§0 items 5, 6, 13; §2(a); §2(e); §5.2; F4, F5;
   Q10, Q11; §10 step 3; §7 item 52].
4. (medium) C10's question is the agent's: marked "put to him at C10, not answered" [§2(f), §7 item 27,
   F18, Q19]; his C11 questions quoted as the origin of the bridge to `works/` and the shared basis [§0
   item 17, §1, §2(a), §2(f)]; "this is good conceptualization though" attached to the whole C11 account.
5. (medium) C47 widened: C47 now cited only for what crosses in a meeting; RR's keeping of author, time,
   session ID and IDs out of every folder marked [mine], an extension, and made a fork [§0 item 3, §2(a),
   §2(b) step 2, F33, Q31].
6. (medium) Turn 29 widened: cited only for the one limit it removed; "never by one person's say" and the
   list of what he never does marked [mine] (now "What RR never asks of him"); F5(e) and F30 reworded to "a
   role turn 29 did not address" [§0 item 19, §2(e), §2(h), §4.5, F5, F30, Q10, Q14].
7. (medium) §0 read as his design: §0 now opens "Everything on it is [mine] unless marked", gives his
   word then RR for each item, uses the put-to-him form for C12 and the turn-56 items, and marks item 20's
   measures [mine] with the purpose open.
8. (medium) §0 item 16: rewritten; the whole-repository chain marked [mine], an analytic device, with C48
   (he did not take "the whole set") and C49 quoted.
9. (medium) The C36 toy arm: relabelled "better takes from worse" with no "his"; C36 quoted whole in §7 item
   13 and F10; sources set beside the musing, not a verdict on it [§2(c), §5.1 item 5, §5.3].
10. (medium) Refusing constraints under other names: every refusing mechanism listed and marked [mine]
    [§4.5]; F1c extended to all of them; one §7 conflict with C09, 05:28 and the before-v4 words [§7 item 46].
11. (medium) Hedges: C46 "I would say", C48 "to my mind" and "so to speak", C53 "Just presume", C51 "so to
    speak", W2823 "then consider that" and T45 "i believe" restored or marked L wherever used as ground;
    C46-as-distinctness marked mine [Theorem 3.12, §6]; turn 29's "glossed over this but" and the stop at
    turn 30 restored [§0 item 4, §2(a)]; C12 quoted whole [§2(a), §2(f)]; the §6 sentence claim corrected;
    A.2 corrected.
12. (low) W marks on agent wording: converted to the put-to-him form (items 4 and 11 of turn 55, C47, C12),
    or marked agent-written (v4 README, TAGS.md's row names); the report's Fork 1 sentence kept as the
    report's wording [§0, §2(a), §2(b), §2(c), §3.1].
13. (low) T06 quoted whole and cited as his ground for slot item 6, "Reachable at entry"; no longer used for
    F2's "No" option or for "nothing is deleted" [§2(e), §2(b), F2].
14. (low) Turn 45 dropped from the placement map's grounds, with a note that it was said of label folders
    inside an idea [§2(a)].
15. (low) "Nothing is deleted" marked [mine] with the report's G5 cited as agent text; "There is no clock"
    marked [mine]; T50 as ground for keeping who-met-whom marked [mine], an analogy [§2(b), §2(g), §4.4,
    Q7].
16. (low) C28 called a question everywhere, quoted with "but also" [§1, §2(e), §7 item 19, Q8].
17. (low) The `falsifiable` candidate flagged as running against T22 and reading encounter history, and
    dropped; a content-only candidate nearer T22 offered as mine [§2(e)].
18. (low) v3 contexts: W1900, turn 2 and the turn 23/24 brief marked as said before v4 in a v3 context
    [How to read this, §4.1, §6, §7 item 59]; the areas symbol renamed `Areas`, the content set `Γ`, the
    analogy grade spelled out; "kernel" kept for the meeting, with "transition law" and "compute routine"
    elsewhere [§2(d), §2(g), §3, §6].
19. (low) F21's history corrected (systems/ at turn 45, `works/` at turns 46 to 48 and item 2), and whether
    C12 overtook it left to him [§2(f), F21, Q20].
20. (low) "after C56" corrected to "put in the agent text C56 answers" [§2(c)]; "phd level theory program"
    quoted in its context, the bar for adoption [§1, §2(i)]; Kemeny–Snell's attribution confirmed by a
    secondary source and the theorem's statement marked unverified [§2(g)].

**Soundness**

1. (high) Two records of content: a current view defined, read by the runner and by sessions, and used by
   resumes; resumes leased and their products stored; replay restated [§2(a), §2(b), §2(c) step 10, §3.2,
   I16, §4.1, §4.4].
2. (high) The item protocol: reading B made atomic: a meeting is opened (forecasts sealed, both sides
   leased, contents frozen) and closed at resolution or a timeout (a null step); pending meetings and leases
   in the state; Statement 1 restated for the closing step; reading A only for owner-sealed resolved items
   [§2(c) step 0, §2(g), §3.2, Theorem 3.7].
3. (high) Outcome leaks: every item single-use across the repository; keys, outcomes, the log and the memo
   readable only by the runner's user; check items from a pool that never crosses [§2(a), §2(c), I12, I14,
   §4.1, §4.2].
4. (high) A change of the placement map: Theorem 3.4 stated within one regime; a fork on whether a map or
   tag-set change is a change in tag configuration; the map frozen until he answers, with the exemption,
   if he wants one, keyed on the manifest hash [Theorem 3.4, §3.2, F34, Q32].
5. (high) The Markov claim's variables: leases, items and pending meetings put in `Y_k`; resumed-session
   products and session starts and ends added to the inputs; the independence condition widened to the
   inputs; draws from the operating system, logged, in place of a seed from the log head [§2(g), §3.1,
   Theorem 3.8].
6. (medium) Theorem 3.12: hypothesis (iv) replaced by the batch's independence, with an `H(ω | x)` term;
   one-sided and two-sided bounds derived; rounding to `r` bits added to the kernel and `r` to the basis;
   `b_tok` and `b_μ` separated, and the step program renamed `φ` [§2(c), §3.1, Theorem 3.12].
7. (medium) Mutual information is not distinctness: the theorem presented as a bound on dependence through
   the crossing channel; distinctness measured directly; the claim about "they always stay two" dropped
   [Theorem 3.12, §5.2].
8. (medium) Theorem 3.15: the resume clauses added; "absorbing with respect to meetings"; Theorem 3.14 now
   speaks of steps that change content.
9. (medium) Theorem 3.10 given the disjoint-batch and memo hypotheses; the reordering clause dropped from
   Theorem 3.11; replay reads logged draws.
10. (medium) TNP06: RR's form described as a thresholded logistic acceptance with a fixed direction, not
    TNP06's property; TNP06's own form offered in F10; the zero-margin value stated [§2(c), §6].
11. (medium) The long run: Schaefer et al.'s condition stated as strictly positive variation in a fixed
    population, matched to rewrite noise, not arrivals; the Axelrod mismatch moved from discreteness to the
    interaction and growth; the irreducibility sentence replaced [§2(g), §3.1, §6].
12. (medium) The toy's inflow results restated for RR's own arm (partial at one per 200, none at one per
    50; full recovery only with the check); the 50-to-200 band dropped [§5.1 item 4, §5.2, F31].
13. (medium) `heritable` read from a section of the content, with the registration mark kept as a separate
    option outside the test reading; `falsifiable`'s encounter-history candidate dropped [§2(e), F6].
14. (medium) Undefined mechanisms specified: ties, isolated expressions, batch choice, flooring and parse
    failures, per-item ties, the token budget and the cap, the crossing draw's source, human entry, empty
    births, works outside `E` and the draw, and `E` against a stated record view [§2(b), §2(c), §2(i), §3].
15. (medium) The threat model: registration refuses content naming IDs, area paths or the tag directory;
    I9 given a stated pattern; procedures readable only by the runner's user; owner acts authenticated
    outside sessions; birth and resume sessions inside the threat model [§2(b), §2(e), §2(h), I6, I9, I14,
    §4.3].
16. (medium) Costs: `n` runs per verdict shown; thinking settings per tier stated from the vendor table;
    one changed test repriced; §5.4 priced from §4.3; the stub's design given as 30 one-factor cells, with
    the full-factorial count, and one cell timed before any time is quoted [§4.3, §5.2, §5.3, §5.4, §10].
17. (low) Lemma 3.13: a basis bound `β(log₂(1/ε) − θ) < 50` and a clip under code-length scoring, with the
    saturation points stated.
18. (low) The commit subject now names only expressions whose tags changed [§4.2].
19. (low) Proposition 3.6(b)'s fraction restated.
20. (low) The stub's tag blocks renumbered `{2t−1, 2t}` on parts 1 to 24; sense (b) needs a stationary,
    ergodic stream and a fixed content [§5.3, §2(d)].

**Completeness**

1. (high) Label folders added as an unsettled element, W2900 quoted whole without its opening expletive,
   with a fork, a tension and a question [§1, §2(a), §4.1, F36, §7 item 48, Q34].
2. (high) T02 quoted [§1, §9's opening]; §7 item 4 corrected; the revivals named in F21, F27, Q4, Q20, F16;
   Q4 marked not to be put again unless he reopens it; the queue set against "this is not a good way to
   disposition" [§7 item 50, §9].
3. (high) Simplicity, NPV and spend quoted [§1, §2(i), §10]; a §7 tension [item 47]; a minimal run as a fork
   with its upkeep [F35]; each part's buy and cost [§4.9].
4. (medium) The 8-10 menu accounted for as a lean never withdrawn, with a fork; turn 45's subject stated
   [§1, §2(a), §4.2, F37, Q35, §7 item 49].
5. (medium) The tagged line added as open [§1, §2(c), §2(e), §7 item 57, Q29].
6. (medium) Item 10, invariants and `cases/` added, overtaken by C08 and W2900, with a question on checks
   across expressions; the fifth folder explained [§1, §2(f), §7 item 58, Q22, Q30].
7. (medium) 05:28's "predispositions" quoted; the kernel named as that kind of design and laid out as forks
   with their backing [§1, §2(c), §7 item 51].
8. (medium) What of a session persists, with turn 1, as a fork [§1, §2(b), §7 item 60, F38, Q36].
9. (medium) Semantic retrieval as a fork with T50 and W2465 [§4.6, F39, Q37, §7 item 62]; a crosswalk from
   the twelve system/works forks [§8].
10. (medium) T49's first half quoted; "color" glossed with W0097 and T12; `system/`'s name "for now" and
    "totally unsure"; its place between foundational and works set against C12 [§1, §2(f), F19, F20, §7
    items 41, 63].
11. (medium) Turn 27's locus of determinism and the "5% efficiency gain" quoted; a measure for time to push
    [§1, §2(d), §2(i)].
12. (medium) The C36 findings listed as unanswered, with where RR stands on each [§7 item 53].
13. (medium) W1674 and W1690 cited; what happens when a refusal meets his own work; audit-only as the option
    for every mechanism [§1, §4.5, F1c].
14. (medium) A check of RR against the brief's items 6 to 9, with the brief's authorship and scope stated
    [§6, §7 item 59].
15. (medium) Works' member IDs against no-origin added to F18 and §7, with options [§2(f), §7 item 54, F33].
16. (medium) Turn 34 and T03 added [§1, §4.8, §7 item 55].
17. (medium) Live sessions accounted for, with W0329, as a fork [§1, §2(b), §4.6, F40, Q36].
18. (medium) T45's "operational utility" as a tension, with an option grading only works [§2(f), §7 item 56,
    F41, Q38].
19. (low) The quick command added to F3 [F3, §2(b), §2(e)].
20. (low) The report's two `works/` glosses listed, C12 governing [§1, §2(f)].
21. (low) "Four uses" replaced by the ledger's list; "find where it wins" an option for Q13; who it is for;
    goals and targets in §10 [§1, §2(i), Q13, §10].
22. (low) His standards for tag words added [§1, §2(e)].
23. (low) His tag-12 cues added, and RR's reading said not to engage them [§1, §2(e), F15].
24. (low) Changes to the tag set: trailers name tags against a directory version; such a change is in F34
    [§3.1, §4.2, Theorem 3.4].
25. (low) The "3-5 files at each of 4 roots" accounted for as open [§1, §4.1].
26. (low) The starter tags, pre- and post-lab, and the replacement words noted [§1].
27. (low) F24 now says which working words the agent file would carry; §9 marks each question as his or
    agent first, with W1323 and W0493.
28. (low) Tooling: the telemetry page set against W2665 and W2330, with drawings added; tool declaration,
    Lean's place and the replay practice listed as open [§1, §2(h), §10].
29. (low, in part) Labels in running text: forks and questions are named in words wherever running text
    refers to them, with numbers kept as anchors; theorem references keep their numbers with a short name
    in a few places only.
30. (low, in part) A.3 corrected; A.4 gives a crosswalk by ledger and by missing item; an item-by-item table
    of every ledger summary item was not built.
31. (medium) The coverage gaps by part of the system are closed by the fixes above, each with its ref; the
    program horizon (W0084, W0931) is in §2(i), §7 item 64 and §10.
