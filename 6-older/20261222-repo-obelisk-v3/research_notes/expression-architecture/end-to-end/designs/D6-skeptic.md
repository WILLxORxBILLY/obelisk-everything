# D6 (skeptic): the smallest system his settled words allow, and where they cannot all hold

One design of the end-to-end pass of 2026-12-01, written from one angle: minimal and adversarial.
It does three things, in this order.

1. It derives the smallest system that satisfies every statement Will has settled for obelisk-v4,
   and nothing more (section 2), and states what that system does over time, step by step.
2. It lists every place where his statements conflict, leave a choice open, or cannot all hold
   at once, with the readings available and what each reading forces downstream (sections 3
   and 4).
3. It orders every open decision by what depends on what, so they can be put to him one at a
   time (section 7), and says what to build first (section 6).

The headline finding, stated plainly. **The smallest system that satisfies everything he has
settled is the repository as it stands today: it holds no expression, and could hold none that
ever changes.** No tag has a test, and he settled that tags change "only" through simulation, so
no tag can change. With no tag, no two expressions can meet ("share at least one"), and under the
one rule nothing can move. Every open decision is a decision about how to leave that fixed point.
The first ones that matter are not about meetings at all: they are whether the one rule still
stands after "rules do not exist", what the rule registers, where tag changes are kept, and what
the first tag's test is.

---

## 0. How to read this

**Marks.** Every component and claim carries one or more marks.

- **(W)** his settled words: he said it, or he answered yes to a stated proposal. The ref follows.
  When he answered yes to an agent's wording, it is written as "put to him: …; Will: …", because
  the wording is the agent's.
- **(L)** his lean: said with a hedge ("maybe", "i think", "idk", "I believe", "Just presume"),
  as a question, or never taken further. The hedge is kept.
- **(R)** research: a source, and whether its hypotheses hold here. "(R, analog)" means the
  hypotheses do not hold and the source is used only to show what such a mechanism has done
  elsewhere.
- **(M)** mine. Every sentence of my own design that is not marked otherwise is (M). Picks among
  options are always marked **[mine]**.

**Refs.** `W####` is his message id in `inbox/v4-vision-corpus/all-will-words.jsonl` (obelisk-v3).
"turn N" is a turn of the 2026-11-25 session (`sealed/CAPSULE-20261125-0N.md`). `T##` is a turn of
the 2026-11-26 session (`sealed/TURNS-536517ec-0N.md`). `C##` is a turn of session 032cd83c
(`turns-current/turns-0N.md`). "05:28" is his queued message of 2026-11-27 05:28:29 UTC (session
transcript only). "Report" is `reports/expression-architecture.md`, the only surviving record of a
stretch of 2026-11-25 whose transcript is lost (marked secondhand). "README", "TAGS" are
obelisk-v4's root files as on disk on 2026-12-01 (some lines uncommitted).

**Quotes.** His words are in double quotes, verbatim: his spelling, lower case, hedges, dots.
"…" marks a cut of mine (another topic, or a word aimed at an agent). Insults and slurs are never
quoted.

**Words I keep to.** He has stated one rule. Nothing else here is called a rule: the other
constraints are "conditions", "statements" or "the placement map", "the gate", "the step". The
retired labels "proved" and "rulings" are not used. No word carries its obelisk-v3 meaning: in
v4, "expression", "state", "kernel", "system" mean only what he has said about them for v4.

**What I read.** In full: the ledgers `purpose`, `unit`, `tags-logic`, `one-rule`,
`process-part3`, `judging-part2`; obelisk-v4's `README.md` (with its uncommitted diff), `TAGS.md`
and the six folder READMEs; `game-simulations/RS-what-the-research-suggests.md`,
`game-simulations/SYNTHESIS.md`, `game-simulations/SPEC-meeting-kernel.md`,
`system-works-fork/SYNTHESIS.md`, `tags-cross-relation/SYNTHESIS.md`, `germs.md`. In part:
`meetings` (its v4 entries and summary sections), `system-works` (its entries, Open and Tensions),
`provenance-part2` (its entries), `folders-part2` (its entries), `other` (its v4 entries),
`process-part2` (its first v4 entries), `tooling` (its last session's entries and summary),
`agents-part4` and `grounding` (their summary sections). The answer sections of `conceptual.md`,
`formal.md`, `foundational.md`, `system.md`, `works.md`. Lane notes
`C2-pairwise-markov.md` §11–14, `C3-tag-graph.md` §I.5–I.7, `C4-repository-substrate.md` Part I.
For `agents-part1`–`part3`, `process-part1`, `provenance-part1`, `judging-part1`, `folders-part1`,
`tags-names-part1`/`part2`, `v3-relation` I relied on the verified summaries in my brief, checked
against the passages the other ledgers quote from the same messages; most of their bulk is
pre-v4 material. New research: two searches (population-protocol definitions; a secondary
account of minimal-criterion selection). Both search services then ran out of quota, so no
further sources were fetched. I am one agent of the pass; I had no tool to start other agents.

---

## 1. The constraint set

### 1.1 Settled (K): what the smallest system must satisfy

Each line: id, his words (exact, short), ref. These are the only inputs to section 2.

**Why**

- **K1.** "however invariably the next agent i talk to doesn't even know it exists. it makes me
  think that we should really define the process for something having it's place in the program
  sorted and dispositioned. many things i think can get "pushed" muchhhh sooner than they have
  been." (turn 27). Put to him as item 11: "Good work should get dispositioned much sooner, and the
  next agent should know it exists."; Will: "from your 11: 6 8 9 10 11 4 5 are unequivocally true"
  (turn 56).

**The unit**

- **K2.** "expression is the unit of activation in the system … expression is the word for the
  unit that generalizes." (W2822)
- **K3.** "there is only one type of expression." (T01)
- **K4.** "expressions don't impose their adjudication on other expressions." (T01)
- **K5.** "there is one agent per expression … the expression's agent is the dyadic evolution of
  the expression. the dyad is human-LLM. so effectively each expression starts out with a new
  session. every session started gets this treatment. the presupposition is that fundamentally it
  will always start with a human writing a prompt for an LLM call and then everything snowballs
  from there" (W2823, opened with "then consider").
- **K6.** "the simulation happens between expressions. as far as the system is concerned, this is
  the evolutionary mechanism.. within units there is also simulation but that stays confined to
  to boundaries of that unit's competencies. subagent would be this, the latter, the within unit
  simulation." (Report, Fork 1, secondhand); "fork 1 is right." (T02)
- **K7.** One folder per expression, flat below the top folders: "they will be many folders, one
  for each "thing"" (turn 37); "an expression folder's placement" (C04).
- **K8.** Put to him: "An idea needs a permanent ID that isn't its path" and "Shared code must not
  live inside ideas"; Will: "agree with 1 and 2" (turn 55).
- **K9.** "the expressions as singular units never live anywhere besides the folders from germs to
  foundational." (C12)
- **K10.** "there are only expressions and attributive tags." (C09)

**Tags**

- **K11.** "we're still describing attributes of a singular expression, not a configuration of
  multiple." (T45; note "still")
- **K12.** "tags are not a timely status. they are fundamental. the changing nature of them within
  a system only has to do with simulating them against the system itself, that is simulation on
  both levels. right now we are talking about within-expression simulation." (T13)
- **K13.** The twelve, three per folder, committed (put to him: commit; Will: "yeah", C35), and
  open to change: "can always come back to the tags and make change" (C34).
- **K14.** "2-3 for each folder" (T04); "why would you then say that one tag alone moves an
  expression into a folder?" (T11)
- **K15.** "i do not believe anywhere that we settled that tags get a folder." (W2895); "nothing in
  the folders should say anything about the tags. there should be one repo-wide directory for what
  the tags are and what they mean and what certain assortments of tags permit for an expression
  folder's placement." (C04)
- **K16.** "the idea itself can move between conceptual formal and foundational. an idea that is
  merely a concept need not remain a concept forever" (turn 54); what decides: "THE TAGS" (turn
  55); item 4 put to him, "The tags decide where an idea sits", "unequivocally true" (turn 56).
- **K17.** "do away with live and archive. the status can be deduced from the tagging schema"
  (turn 45).
- **K18.** Put to him (from Riolo, Cohen, Axelrod): "a tag decides who interacts with whom; it is
  not what is fought over."; Will: "ok yeah i can get behind this" (C43), "… i just said i could
  get behind the alternative" (C44); "yes, share at least one" (C45).
- **K19.** "this is how tags will be earned, kept, adjudicated, etc." and "we are trying to have
  expressions naturally evolve in the system's environment, subjected to many natural probes and
  tests through essentially ongoing warfare." (05:28, said as the premise of a research pass)
- **K20.** To "The canon tag can only be set by a ruling from you, as it is now. Everything below
  that, agents can move themselves.": "… no. this must go." (turn 29)
- **K21.** Tag 12 faces this system: "the bridge from foundational to "system" (which should be
  finally taken as "this" system)..... is not only the plausibility of locality, but the locality
  with respect to THIS system." (T45); after his T48 mute: "how do we say it has a
  fitness-orientation towards THIS system, or something more specific than A system, while still
  keeping it in generalizable language?" (C22). Whether the T48 mute reached T38/T45 was asked and
  not answered.
- **K22.** The earlier system-facing tags name no particular system: `falsifiable` "says nothing of
  which system" (T22); for `indexable`, "this" should be "a" (T38); tag 9 is locatability of "a
  single unit of expression" (T45).

**The one rule**

- **K23.** "no issue happens or PR event without a tag changing. that's the only rule." and "the
  rule is that nothing moves without at least one change in tag configuration so to speak." (turn
  27, offered as "few starter ideas", "spitballing here"). Put to him as item 6: "No PR, issue or
  commit happens without a tag configuration changing."; Will: "unequivocally true" (turn 56).
  "i only remember ever saying there is one rule." (W2902)
- **K24.** "there is no superseding there is no ruling. there are only expressions and attributive
  tags. rules do not exist." (C09); "who decided that would ever be a "layer"?" (C08)
- **K25.** "proved" and "rulings" retired as labels (turn 28).

**Folders**

- **K26.** The folders and their order: germs/, conceptual/, formal/, foundational/, then system/
  and works/ ("conceptual to formal to foundational", turn 38; "from germs to foundational", C12).
- **K27.** "system/ the folder is the basis. works/ the folder is where the constructions live."
  (C12). Put to him: "Foundational bridges to `works/`. That bridge is "becomes part of"." and
  "`system/` stands apart as a shared basis. The relation to it is "is read against", and no
  expression moves into it."; Will: "this is good and right … our current understanding is right"
  (C12).
- **K28.** "i wasn't interested in changing the name of the folder." (C11, of works/)
- **K29.** "MAKE V4 FOLDER COMPATIBLE WITH WHAT WE SETTLED. NO MORE NO LESS." (W2899); "WE HAVE
  IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION." (W2900, of the underscore folders and the folders
  inside system/); nothing in obelisk-v3 deleted: "DONT." (W2899)
- **K30.** "we shouldn't optimize the architecture around the demands and constraints and meaning
  of a Lean proof" (T44)
- **K31.** "this is a clear-eyed choice to make this fork be right here, between formal/ and
  foundational/." (T42, in a message he labelled "internal messy thought not certain language")

**Meetings and the process**

- **K32.** "as i think about it these are just instances of [expression] v [expression]
  simulations. there is no conflict. there is no "resolution". there is only evolutionary game
  theoretical simulations." (C08)
- **K33.** "Yes I would say that they always stay two. Which is not to say that each individual
  expression doesn't mutate and evolve" (C46)
- **K34.** Put to him: "One's signal becomes the other's memory. Levin: what crosses carries "no
  metadata ... marking its origin", so the receiver holds it as its own."; Will: "this is crucial.
  yes." (C47)
- **K35.** "importantly i want this to be treated like a markov process" (C47)
- **K36.** Put to him: "Is "this" the kernel: one meeting of two expressions is one step, and what
  each expresses afterward depends only on that juxtaposition?"; Will: "yes" (C49)
- **K37.** ""state" to my mind only applies when there is a substrate and activation. if the unit
  is expression then state is confined to literally what that expression expresses. if the unit is
  a kernel where the two expressions meet and compete, the state is that juxtaposition so to
  speak. if the unit is a work, the state is such as well." (C48)
- **K38.** Expressions "die out or evolve" (Report, secondhand; the sentence around it is lost).

**Judging**

- **K39.** "who is the judge? … in the toy world we build, what is evolutionarily adaptive? i am not
  prepared to answer this just yet. i do know that it is both deterministic and thermodynamic. it
  is information-theoretical, the way a bit is causally related to thermodynamics. … we do not
  have enough to answer this yet. … worry about the mechanics of the system for now, and the
  architecture." (T01)

**Records**

- **K40.** "in the eventual state of the repo it would be … to have any quotes anywhere. like zero
  quotes anywhere. it's fine for now while we're building" (C05)
- **K41.** Put to him: "One ledger file in the repo, with one line per thing: its tags and where it
  lives. check.py generates a short "what's established" page from it. Agents read that page at
  session start, the same way they read AGENTS.md."; Will: "glossed over this but absolutely yes
  100%. i want this to also be git ignored or whatever and be treated the same as wills words."
  (turn 29). Where it lives is not settled (W2900).
- **K42.** "wills words the words themselves should never ever be edited" (turn 40; never withdrawn).
- **K43.** Prior art "is a test/comparison/benchmark as much as it is knowledge" (turn 40); put to
  him "Prior art is a benchmark, not just a library."; "unequivocally true" (turn 56). Its place is
  not settled.
- **K44.** The fifth folder he left open ("idk something for novel interpretations or primary
  sources idk", turn 43) stays open: put to him "I closed a folder you left open."; "unequivocally
  true" (turn 56).

**How the design work is done** (binding on agents, not on the repository's mechanism)

- **K45.** Forks and seams, not caveated advice (T49); research before questions (C54, C56); "so one
  thing at a time." (C56) and "take it end to end" (C57); computer science (C55); no v3 meanings
  (C40); no rules written in his voice (W2902); "you are a vessel of information and deterministic
  execution, and semantic weaving, not opinion." (05:28)

### 1.2 Leans (L): candidates to add, not constraints

- **L1.** "so maybe this is the logic for each folder: 3 tags, orthogonal, one of them having to do
  with sort of congruence or compatibility with the system." and "goal directed is the one i think
  that, if indeed unlocking a new folder event, is the one that should be in reference to the
  system itself." (T17)
- **L2.** Asked, not stated: "if not overtly designed to be a "one is a prerequisite for the next",
  like where an expression could just have tag 8 and 5, only those, what i've kind of referred to
  as orthogonality, but also each 3-tag permissions of folders are permissions unto themselves, how
  should we treat it" (C28)
- **L3.** "ultimately the game is to collect all of the tags. in whatever order." (turn 39, said
  before the twelve existed; TAGS notes it was not revisited)
- **L4.** "i just think there needs to be a clean deterministic way to map these folders" (turn 45)
- **L5.** "i think there needs to be another folder. this folder is the pre-tag folder. call it
  on-ramp/" (W2822; it became germs/)
- **L6.** "just starts as a germ and goes through each house and process." (turn 37)
- **L7.** "Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire
  certain constituent parts of the loser, idk. Maybe both/neither. Idk" (C36)
- **L8.** "i think we need a milieu or environment for this warfare to take place in no? what if we
  had a new folder called milieu/ ?" and "what is the unit of war?" (C41); "i think each simulation
  should just (in the counterfactual sense) hold up the set of tags between the two and make them
  each be a battlefront in a sense.." (C42, set aside at C43–C44, never withdrawn)
- **L9.** "I really love the idea being prediction of something else, something that is
  unbeknownst to either expression, and both expressions must predict the thing on their own
  terms. This makes each simulation gradable so to speak" (C51)
- **L10.** "Well this is where the human operator comes in I believe. That is the arbiter of
  determinism. There ought to be a "thing" or goal the whole system is directed by, this being the
  form of direction meaning the standard of grading" (C52)
- **L11.** "Just presume that there is a source of determinism that sits in a superposition in and
  outside the system. In via the new LLM sessions which introduce new expressions. Out in the sense
  that the system itself evolves naturally. In via a targeted type of product or something that the
  owner of the repo wants the repo to ultimately produce. There are just different levels and forms
  of this depending on how you're observing it" (C53)
- **L12.** "for works/ these will be, in other words, expressions of expressions. they will be
  congifurations of an expression or multiple or whatever. find better language for this" (C09);
  to the agent's "The result is one expression at a larger scale, and it is the same kind of thing
  as its parts.": "this is good conceptualization though" (C11); "actual configurations of
  expressions plural, applied" (T48)
- **L13.** "obelisk is meant to have practical use" (T42, "internal messy thought"); "if this were
  to be a generalized architecture" (T44, conditional)
- **L14.** For the system level, ideas only since W2900: "this is where the ledger should live, it
  is where wills words, tools, .agents, and other systematic things go. importantly it will also be
  where the taxonomy will go for the tags." (turn 32); "the spinal cord of context and other stuff"
  (turn 38)
- **L15.** The ledger "git ignored or whatever" (turn 29): the mechanism is hedged; "treated the
  same as wills words" is not.
- **L16.** "maybe there should be a / command that is quick and easy where it's like this has
  risen to the level of "tag-worthy" which itself is a tag" (turn 27); item 5 put to him
  ("A thing exists by being tagged. "Tag-worthy" is itself the first tag, set by a quick slash
  command, and that's how a germ enters."), "unequivocally true" (turn 56); then "the first tag is
  a sense of computational heritability." (T09)
- **L17.** "does the colorization of the expression happen before the expression is configured
  into a work? or after?" (T49)
- **L18.** "telemetry is an important thing too, especially when talking about applying all this to
  a LLM system or a system of agents generally." (T39)

### 1.3 Overtaken by his later word (not constraints)

"they are either superseded or they rule" (turn 40) by K24; cases as "a list of times where
conflict resolved or reconciled" (turn 43) and item 10 by K32 and W2900; label folders at the roots
(turns 57–58, item 1) by W2900 and C04; `ledger/` and `words/` inside system/ (turn 52) by W2900;
"precedence" (turn 41) by turn 45; live/ and archive/ (turn 43) by turn 45; "finalized" (turn 40)
by turn 51; canon/ by turn 51; "the same set of 8-10 folders" (turn 39) by "a SET of 8-10 to
choose from" (turn 45) and then by twelve tags; "tag-worthy" as the first tag (turn 27, item 5) by
T09; tags as battlefronts (C42) by C43–C45; merging into one (C36's question) by K33.

---

## 2. M0: the smallest system that satisfies K, and nothing more

I write the system twice. **M0** is the skeleton: only what K forces, with every choice K leaves
open named as a parameter (P1 to P13) and not filled. **M0\*** is one runnable instance: M0 with each
parameter filled by a pick of mine, marked [mine], so that the whole can be traced end to end
(section 5). Nothing in M0\* is his unless marked (W).

The parameters, each with the decision of section 7 that would fill it: P1 what the one rule
registers (D2); P2 where tag changes are kept (D3); P3 when an expression registers (D4); P4 the
id scheme (D5); P5 whether a tag can be lost (D6); P6 the placement map (D7); P7 what "the system"
is that tests read (D8); P8 the tests (D9); P9 what crosses in a meeting (D10); P10 who carries out
a meeting (D11); P11 when meetings happen and how pairs are drawn (D12); P12 how a work forms
(D14); P13 where the machinery lives (D15).

### 2.0 M0 is a fixed point, and that is the first finding

Derivation (M, from W):

1. A tag changes "only" through simulation (K12). A simulation that decides a tag needs a test for
   that tag. No tag has a criterion or a test: README "Open: Every tag's criterion and test"; TAGS
   "No criterion or test is written for any tag." So in M0 no tag can change.
2. An expression with no tags shares no tag with anything, so it meets no one (K18).
3. Nothing moves without a change in tag configuration (K23). With no tag change possible, nothing
   moves.
4. Placement is decided by tags (K16). With no tags, every expression sits wherever the empty tag
   set places it.

So M0, run forward from any start, never leaves its start. From the empty repository it stays
empty; that is obelisk-v4 today, which has six folders, READMEs, `TAGS.md`, and no expression.
This is not a defect of the reading: it is what "NO MORE NO LESS" (K29) plus "only has to do with
simulating them" (K12) plus "share at least one" (K18) jointly imply. **Every open decision below is
a decision about how to leave this fixed point, and the order in which they unfreeze it is the
order in which they must be answered** (section 7).

### 2.1 Objects

- **Tags.** Θ, the twelve names in TAGS (W, K13). Θ_g = {irreducible, heritable, teleonomic},
  Θ_c = {coherent, falsifiable, indexable}, Θ_f = {parameterizable, corrigible, localizable},
  Θ_d = {covariant, coaxial, chiral} (W, the committed grid). A tag set is a subset of Θ; in code, a
  12-bit mask (R: C3 §I.7; arithmetic, no hypotheses).
- **Areas.** A = (germs, conceptual, formal, foundational), in that order (W, K26).
- **Expression** e (W, K2, K7, K8, K10):
  - `id(e)`: permanent, unique, not the path (K8). Scheme open (P4).
  - `area(e)` ∈ A; its folder is `area(e)/<name(e)>/`, flat (K7). Single expressions never sit in
    system/ or works/ (K9).
  - `c(e)`: the content, meaning the files in its folder. By K37 this is its state ("literally what
    that expression expresses").
  - `τ(e)` ⊆ Θ: its tags, attributes of it alone (K10, K11).
- **Configuration** X = the set of registered expressions with their (id, area, c, τ).
- **Tag directory** D: what the tags are, what they mean, and the placement map (K15). One
  repo-wide place, outside the folders where expressions sit. Today: `TAGS.md` at the root (name
  and one-file form are an agent's choice; README marks both as not decided by him).
- **Record** R: the ordered list of registered events. K41 settles that a per-thing ledger exists;
  where, and in what form, is P2.
- **Basis** B = system/ (W, K27). In M0 it holds nothing beyond its README: no content is settled
  (K29).
- **Works**: works/ (W, K27). In M0 it holds nothing: how a construction forms is open (P12).

### 2.2 State, at two levels

K6 gives two levels of simulation; K37 gives state per unit. M0 needs both (M):

- **Registered state** of e: `c(e)`, `τ(e)` as they stand in the record. This is what other
  expressions can meet, what placement reads, and what the next agent sees (K1).
- **Private state** of e: whatever e's own session (the dyad, or its subagents) is working on
  inside e's boundaries and has not registered. This is the state of within-unit simulation
  ("confined to to boundaries of that unit's competencies", K6). Whether private state may exist
  and persist is decided by P1.

Activation (K2, K37), read [mine]: an expression is activated when a session loads its content
(the "substrate" is that session's context); "state" in his sense exists during such a load. This
keeps K2 ("unit of activation") apart from the refused tag `activated` (T13: "tags are not a timely
status"), which was a status, not an event.

### 2.3 The steps

Four kinds of step. A **step** is one event in the record or one null event (nothing registered).
For each: trigger, inputs, outputs, executor, registration, log, cost, grounding.

**S0. Arrival.** (W, K5; L11 "In via the new LLM sessions which introduce new expressions")
- Trigger: a human writes a prompt that starts an LLM session working in obelisk-v4.
- Effect: a new expression is opened: an id is drawn (P4); the session works in a new folder
  `germs/<name>/` in its working tree; `τ = ∅`.
- Executor: the dyad (K5).
- Registration: P3 decides. Reading (a): the new id with `τ = ∅` is a change in tag configuration,
  so the arrival registers at once. Reading (b): it registers only when it first earns a tag (via
  S1). Under (b), "there are sessions that don't reach an idea ever" (T06) leave nothing in v4.
- Log: the link session ↔ id is kept outside the expression's folder (P2), because what an
  expression holds carries no mark of origin (K34) and the eventual repo holds no quotes (K40), and
  his opening prompt is a quote.
- Cost: one session.

**S1. Solo step: simulation within one expression.** (W, K6, K12: "right now we are talking about
within-expression simulation")
- Trigger: e's own session works on e.
- Inputs: `c(e)` (or its private draft); the tests for those tags that can be decided inside the
  unit.
- Outputs: a new content `c'(e)`; a new tag set `τ'(e)`, decided by tests (P8).
- Executor: e's own agent for content (K5; subagents are this level, K6). The test is run by
  something outside that agent's reach (R: RS "carrier", S2: an agent that could reach the checker
  altered it, Darwin Gödel Machine App. H, checked in X2; OMNI-EPIC §3.6: a separate success check
  "is less susceptible to reward hacking").
- Registration: P1. Under the literal reading of the one rule, only if `τ' ≠ τ`.
- Log: inputs' content hashes, the test runs and results, the tag delta.
- Grounding for a single-unit step inside a Markov chain: (R) "instead of pairwise interactions, a
  step in the process can be either the birth or death of an agent (in some particular state), or
  the spontaneous change of an agent from one state to another" (Aspnes–Ruppert 2009 §1.10, via
  C2 §11). Hypothesis: finite state space; does not hold for text, so the reference shows only that
  single-unit steps sit inside such chains as ordinary steps.

**S2. Meeting: the kernel.** (W, K18, K32, K33, K34, K35, K36, K37)
- Eligibility: the eligible pairs are E(X) = { {e, f} : τ(e) ∩ τ(f) ≠ ∅ } (W, K18).
- Draw: one pair from E(X) by a memoryless draw σ (P11). (R) The draw is not neutral: Hindersin
  and Traulsen 2015, the order of birth and death in the update turns an amplifier of selection
  into a suppressor (X2-5, checked); Riolo, Cohen, Axelrod 2001: donation rate 73.6% with 3 pairings
  against 2.1% with 1 (G4); no source says which draw is best (RS "pairing").
- The juxtaposition: J = (c(e), c(f)) (W, K36, K37). In Markov-chain language the meeting applies a
  transition kernel K to J; his word "kernel" (C48) and the textbook word coincide here (M).
- What crosses: each side receives the other's content with marks of origin removed (W, K34): no
  id, no path, no author, no time. Which part the receiver keeps: P9. (R) No source offers a way
  to find which part of the other caused anything (RS "crossing", S2: P3 gloss over 16 sources;
  Laland 2004 on hitchhiking traits; Mitchell, Holland, Forrest 1993). Stripping identifiers does
  not remove a text's marks of its producer (Panickssery et al. 2024, via P4).
- Update: `c'(e)` is written by e's own agent from (`c(e)`, stripped `c(f)`); `c'(f)` likewise by f's
  own agent. Each changes only itself (derived as F5 from K4 and K5). Each may "mutate and evolve"
  (K33).
- Tags: `τ'(e)`, `τ'(f)` re-decided by the tests on the new contents (K12: "simulation on both
  levels").
- Stay two: the step writes two folders and creates or removes none (W, K33).
- Registration: P1. Literal reading per event: the step registers iff (τ'(e), τ'(f)) ≠ (τ(e),
  τ(f)); per expression: each side's new content registers iff its own tags changed (X2).
  Otherwise it is a null step and nothing is committed. (R) A step that changes nothing is an
  ordinary step in a pairwise Markov chain: "there is an implicit null transition r1, r2 → r1, r2 in
  which the agents interact but do not change state" (Doty et al., FOCS 2021, population
  protocols; finite states, so the analogy holds for the form of the chain, not for text).
- Executor: P10. K4 and K5 together exclude one side's agent rewriting the other (F5). M0 needs a
  neutral party for the draw, the stripping, the tests and the record, and each side's own agent
  for its own rewrite.
- Markov property (W, K35, K36): the law of (`c'(e)`, `c'(f)`) depends only on J, given the fixed
  tests and basis. LLM calls are not deterministic ("Even with temperature set to 0, the results
  will not be fully deterministic", vendor glossary, via C4 §4), so a step is reproducible only if
  every model output is logged and replay reads the log (R: Fowler 2005, "the response to every
  external query needs to be remembered"; Schneider 1990, replicas agree only if "each command is
  implemented by a deterministic program", via C4 §2–3).
- Log: the pair and their shared tags; content hashes before and after; model ids; every model
  output (text kept outside the tracked repo, its hash in the record); test runs and results; tag
  deltas; area changes.
- Cost: two agent sessions plus up to 24 test runs. Published anchors for one agentic repository
  task: $1.59 to $2.59 averaged over resolved tasks (SWE-agent), about $3 per instance (OpenHands),
  via C4 §7. So one meeting is on the order of $3 to $15 [mine: arithmetic, unmeasured].

**S3. Configuration into a work.** (W, K27, K9, K33; L12)
- M0 fixes only constraints: no single expression is moved or copied into works/ (K9); two that
  meet do not become a work (K33: the agent's option "They become one. A construction of the two,
  which is what `works/` is for" was not taken); foundational/ "bridges to" works/ (K27, agent's
  wording accepted). Everything else is P12. Under the literal one rule, a work registers only if
  some tag configuration changes (F15).

### 2.4 Placement

- `area(e) = π(τ(e))` (W, K16: "THE TAGS"; K15: the directory says "what certain assortments of
  tags permit"). π is P6.
- Constraints π must meet (W): it uses 2–3 tags per folder, here three (K14); no single tag moves an
  expression into a folder (K14, T11); an expression can move between conceptual, formal and
  foundational (K16); singular expressions stay in germs to foundational (K9).
- A move is `git mv area/name other-area/name`; the id stays, the path changes (K8). Because π is a
  function of τ, an area changes only when τ changes (F3).

### 2.5 Tag tests: the slot every tag needs

For each tag t, M0 needs a test `test_t(c, S) → holds | does not hold`, where c is a content and S
is "the system itself" (K12), whatever P7 makes it. Precise requirements (M, from W and R):

- It is a simulation, within the unit or between units (K12), not a person's say (K20) and not
  another expression's verdict (K4).
- It is out of reach of the agents whose content it tests (R: carrier, S2, above).
- Its runs are logged so that the decision can be replayed (R: C4 §2–3).
- It decides an attribute of one expression (K11), though it may read S (K12; tag 12 must, K21).

The criteria themselves are his to set (README "Every tag's criterion and test"), by his naming
route (T08: "interrogate the biological meaning of germ and bridge it to computation"). M0 holds
the slot, not the content.

Which tags a step re-tests [mine]: only those of the expressions in the step. K36 makes a step
local to its pair, and K12 lets a tag change only through a simulation the expression takes part
in. A consequence: a tag that reads the rest of the system (tag 12 above all) can go stale for an
expression that has not taken part in a step since the system around it changed. It is brought up
to date at that expression's next step. Since tags are "not a timely status" (K12), staleness of
this kind is what his words allow, not a fault to be removed by re-testing everyone at every step.

### 2.6 The one rule, as a condition on registering

Definition (M): the **tag configuration** of the repository is the map id → τ over registered
expressions. An event **changes the tag configuration** iff the map after it differs from the map
before it (P3 decides whether a new id with τ = ∅ counts). The one rule (W, K23) then reads:

> an event is admissible on the record iff it changes the tag configuration.

"Event" covers commits (item 6, put to him and affirmed), PRs and issues (his turn-27 wording).
obelisk-v4 has no remote, so today only commits exist (P2, D24).

Enforcement in M0\* [mine]: a check that runs on every commit to the record. Read per event (his
words: "at least one change"), it refuses a commit whose tag delta is empty. Read per expression
(my pick, X2), it refuses a commit that changes any expression's folder without changing that
expression's tags. Its form depends on P2 (section 7, D3). What "moves" covers is P1 (D2).

### 2.7 The record, and the next agent knowing

K1 is the one purpose he has settled, and K41 is the one mechanism he has accepted for it: a ledger
with "one line per thing: its tags and where it lives", a short page generated from it, read by
agents at session start (agent's wording; Will: "absolutely yes 100%"). In M0:

- the **ledger view** L(X): one line per registered expression: id, a short plain label, τ, area.
  Generated from the record, never edited by hand; "git ignored or whatever" (L15).
- the **session-start page**: generated from L(X), short, read by every new session before it
  starts work. The agent's word "what's established" sits uneasily with K24 ("there is no
  superseding there is no ruling"); in M0 the page states tags and places only, not standing.
- This is the whole of M0's answer to "the next agent i talk to doesn't even know it exists". It
  works before any meeting exists, as soon as one expression has registered.

### 2.8 The whole over time: the Markov statement

Let k index registered events, X_k the configuration after event k, and a_k the exogenous input at
k: a new session, or none.

- One step: draw a step kind (arrival, solo, meeting); for a meeting draw a pair from E(X_k) by σ;
  apply the step; re-run the tests on what changed; register iff the tag configuration changed.
- Law: X_{k+1} ~ P(· | X_k, a_k), with σ memoryless and model outputs logged.
- Then (X_k) is a time-inhomogeneous Markov chain on configurations, driven from outside by the
  arrival stream (R: "a population protocol can be modelled as a Markov chain in a
  straightforward way", Aspnes–Ruppert 2009 §1.10 via C2; a random scheduler matching agents in
  pairs, Berenbrink et al., STOC 2020; with arrivals, "time-inhomogeneous and driven from outside",
  RS "other"). His three levels of state (K37) are the three levels of such a chain: the agent's
  state (expression), the interaction's state (kernel: the juxtaposition), and the configuration.
  He refused "the whole set" as an answer to "which state" (C48); in this reading the whole set is
  not "the state" of anything he named, it is only what the chain moves through (M).
- Time: there is no clock. One step is one event; order is the order of the record (R: Schneider
  1990, replicas agree only if they process requests "in the same relative order", via C4 §3).
  M0\* runs one step at a time [mine].
- What no theorem covers: convergence for a chain whose population grows without bound under
  arrivals (RS "other": "No convergence theorem covers a continual unbounded stream of arriving
  units"; AADFP 2006 §8 lists interactions that "increase or decrease the population" as open).

### 2.9 system/ and works/ in M0

- **system/** holds nothing settled. Three things in M0 would be read against by every step and
  are fixed while steps run: the tag directory, the tests, and the placement map. If "THIS system"
  (K21) or "the system itself" (K12) is the basis, those are what it would hold (P7, D8, D16).
  Placing them there now would put an unsettled configuration on disk (K29).
- **works/** holds nothing until P12 says how a construction forms.

### 2.10 The human, and the source of determinism

- Settled (W): a human starts every expression (K5); no tag is reserved to one person's say (K20).
- Not in M0: the operator's goal as "the standard of grading" (L10). It is a lean, and its form
  decides whether it is the gate K20 removed (X7).
- His three forms of the source of determinism (L11) map onto the chain without strain [mine]:
  "In via the new LLM sessions" is the input stream a_k; "Out in the sense that the system itself
  evolves naturally" is the chain's own law; "In via a targeted type of product" would be a fixed
  parameter of the tests or of a grade, set from outside. "different levels and forms … depending
  on how you're observing it" then names inputs, dynamics and parameters.
- What "deterministic" can mean in M0 (L, K39; T01 "both deterministic and thermodynamic"): the
  chain is deterministic given its record (every model output logged, so replay is exact) and
  stochastic given only its inputs. Placement is deterministic (π is a function), which is one
  reading of "a clean deterministic way to map these folders" (L4). The thermodynamic half has no
  counterpart in M0 (M).

### 2.11 What M0 is for

M0 serves K1 and nothing else. It is purpose-neutral except at three points, and those are exactly
where his purpose question (T49) bites [mine]:

1. what the tag tests reward (their criteria);
2. whether there is a grade, and against what (L9, L10);
3. what works/ produces (L12, L11's "product").

Everything else in M0 (records, placement, the gate, the step, the Markov form, enforcement) can be
built before he answers what the whole is for.

### 2.12 What M0 leaves out, and why

| Left out | Why it is not in M0 | Decision that would add it |
|---|---|---|
| A grade for each meeting, a third thing to predict | Lean (L9, L10); who judges is parked (K39) | D19 to D21 |
| The operator's goal | Lean (L10); risk of being the gate K20 removed | D20 |
| A winner who gets a tag or parts of the loser | Lean, hedged throughout (L7) | D10, D21 |
| Merging two into one | Refused by K33 | none |
| milieu/ | A question (L8); not settled (K29) | D18 |
| Label (underscore) folders | "WE DECIDED THEY ARE PROXIES" (W2900); not settled | none yet |
| Folders inside system/ (ledger/, words/, prior-art/, cases/) | Ideas, not a configuration (K29, W2900) | D16, D17 |
| His words, prior art, transcripts in the tracked repo | Not settled where; K40 points them out of the eventual repo | D17 |
| A slash command "tag-worthy" | First tag replaced by heritable (T09); command never revisited (L16) | D4 |
| A set of 8 to 10 folders inside each expression | Overtaken by twelve tags (section 1.3); not in v4 | none |
| Telemetry | An aside (L18) | none yet |
| Scoring with a pinned language model | Research only (RS "grading"); belongs to a grade | D21 |

### 2.13 Check: each settled statement against M0

| K | Where M0 meets it | Depends on a reading? |
|---|---|---|
| K1 next agent knows | Ledger view and session-start page (2.7) | No |
| K2 unit of activation | Expression as unit; activation as being loaded (2.2) | Yes, of "activation" (X23) |
| K3 one type | Only one kind of folder-holding unit in the four areas | Yes, if works are expressions (X22) |
| K4 no adjudication between expressions | Tests outside both; each side rewrites only itself (S2) | Yes (X5) |
| K5 one agent; dyad; session starts it | S0; S1 by its own agent | Yes, of who acts in meetings (X24, F16) |
| K6 two levels | S1 (within), S2 (between) | No |
| K7 folder per expression, flat | 2.1 | No |
| K8 permanent id, no shared code inside | id ≠ path; code lives elsewhere (P13) | No |
| K9 singular ones only in four areas | π maps into A only; S3 never moves one | No |
| K10 only expressions and attributive tags | Units are expressions; tags attach to them | Yes, for anything else on disk (F11) |
| K11 tags of one expression | τ(e) per expression | Yes, for tags that read S (X19) |
| K12 change only by simulation | Tests inside S1 and S2 only | No |
| K13 twelve, revisable | Θ from D | No |
| K14 2–3 per folder; not one alone | π reads full three-tag sets (P6) | No |
| K15 no tag folders; one repo-wide directory | D outside the area folders; nothing about tags inside them | Yes, where assignments live (P2) |
| K16 tags decide place; can move | area = π(τ) | No |
| K17 status from tags | "status" read as area (X12) | Yes |
| K18 share at least one | E(X) | No |
| K19 earned, kept, adjudicated | Tests in steps gain and drop tags | Yes, whether tags can be lost (P5) |
| K20 no one person's gate | No test is a person's say | Yes, against L10 (X7) |
| K21 tag 12 this system | test_chiral reads S | Needs P7 |
| K22 others name no system | Their tests may not read a particular system | No |
| K23 one rule | 2.6 | Yes (X1, X2, X3) |
| K24 no superseding, no ruling | No standing recorded anywhere; ledger shows tags and places only | Yes (X1) |
| K25 retired labels | Not used | No |
| K26–K28 folders, order, names | 2.1 | No |
| K29 no more no less | system/ and works/ empty; nothing unsettled on disk | No |
| K30 not shaped around Lean | Nothing in M0 assumes any proof tool | No |
| K31 fork formal/foundational | No mechanism; open (X34) | Yes |
| K32 simulations, no conflict | S2 has no "resolution" record, no standing | Yes (X6) |
| K33 stay two, mutate | S2 writes two folders, makes none | No |
| K34 no mark of origin | Stripping in S2; origin kept only in the record | Yes (X25) |
| K35, K36 Markov, one meeting one step | 2.8 | Yes, against L9–L11 (X8) |
| K37 state per unit | 2.2, 2.8 | No |
| K38 die out or evolve | An expression with no tags meets no one (F2); nothing deleted | Yes (D13) |
| K39 judge parked; mechanics first | M0 has no judge | No |
| K40 zero quotes eventually | Nothing in M0's tracked content quotes anyone | No |
| K41 ledger | 2.7 | Yes, where (P2) |
| K42 his words never edited | Kept outside the tracked repo, append-only | Yes (X26) |
| K43 prior art a benchmark | Not used by M0 (no grade) | Becomes live with D21 |
| K44 fifth folder open | Not created | No |

---

## 3. Forced consequences: what follows from his settled words taken together

None of these is something he said. Each follows from two or more settled statements, and each
changes what can be designed. Marked (M) for the derivation; sources (R) where a known result
bears on it.

**F1. Frozen start.** (K12 + K18 + K23 + no tests exist) Section 2.0. Nothing can change until at
least one tag test exists.

**F2. The first tag of any expression must come from simulation within it.** (K18 + K12 + K6) An
expression with no tags shares nothing, so it meets no one; tags change only through simulation;
the only simulation open to it is within its own unit. So every expression's first tag is decided
by within-unit simulation. This agrees with his own word at the naming of the second germs/ tag:
"right now we are talking about within-expression simulation" (T13). Consequence: the germs/
tests (at least one of them) must be decidable inside one unit, with no other expression present.
An expression that never earns a tag can never meet anyone: that is one available reading of "die
out" (K38; D13).

**F3. Under computed placement, the one rule read as "no folder move without a tag change" says
nothing.** (K16 + K23) If area = π(τ), an area changes only when τ changes. The rule, read about
folder moves, is then true by construction and constrains nothing. It constrains only if read
about events and commits, as item 6 states it (K23). This bears on the question put to him at C56
and unanswered (D2): the reading the agent picked there ("only to moves and events at the folder
level") leaves the rule with no work to do, unless "events at the folder level" means something
other than placement.

**F4. "treated like a markov process" presupposes a fixed law of the step.** (K35 + K36) A Markov
chain is given by its transition kernel: one fixed law that says, from each state, what the next
state may be and with what weight (R: the definition; population protocols name it "the
transition function" δ, Doty et al., FOCS 2021). That law is a law of motion in the ordinary
sense. He asked for the Markov process at 2026-11-27 23:04 (C47), after "rules do not exist" at
01:44 the same day (C09). Under "his latest word governs", "rules do not exist" cannot mean "there
is no fixed law of the step" without undoing C47. So it must mean something narrower (X1).

**F5. In a meeting, each expression's content is changed only by its own agent.** (K4 + K5) One
agent per expression; no expression imposes its adjudication on another. If one side's agent wrote
the other's new content, the other's content would be one side's verdict on it. So of the three
options put to him at C50 ("each expression's own agent, something neutral holding both, or one
side's agent taking in the other"), the third is excluded for rewriting. A neutral party may still
draw pairs, strip marks, run tests and record; it must not write either content. (R) The sources'
carriers of a meeting are "'Reality', a center, a referee, an organizer or a master algorithm"; no
source has a meeting carried out by an agent confined to one unit's materials (RS "carrier").

**F6. "share at least one" separates very little, and less as tags accumulate.** (K18 + K13 + any
placement meeting K14) Exact facts about the gate (R: C3 §I.5, deterministic, true for every
number of expressions):
- The meeting graph is a union of at most 12 cliques, one per tag: every holder of tag t can meet
  every other holder of t.
- Any set of tagged expressions no two of which can meet has at most 12 members.
- Under the placement maps of X29 that need a full three-tag set, residents of an area above germs/
  share that set and always meet: in every such area under P-seq and P-hold; under P-unlock in
  conceptual/ and formal/, while foundational/ holds two groups (those whose latest full set is
  formal/'s, and those holding foundational/'s), each a clique, which need share nothing with
  each other.
- If tag sets were random (they are not; arithmetic only): with 3 tags each, 62% of pairs may meet
  (34/55); with 5, 97%; with 7 or more, 100%. "the game is to collect all of the tags" (L3) drives
  the graph toward complete.
In practice the gate isolates only expressions with no tags, and keeps apart only small groups with
disjoint tag sets (never more than 12 groups at once; for instance early germs/ residents holding
different single tags, or the two cliques of foundational/ under P-unlock). Everything else is
decided by the draw σ, which nothing he has said fixes.

**F7. If the first tag is the same for everyone, the gate admits every pair.** (F2 + T09) If
`heritable` is the entry tag ("the first tag is a sense of computational heritability", T09, after
the agent's "Is the first tag the mark that something from the session became heritable?"), and
every registered expression holds it, then every two registered expressions share it, and "tags
decide who meets" (K18) holds only in the empty sense. For the gate to decide anything, either the
entry tag differs between expressions, or `heritable` can be lost, or the gate must be other than
"share at least one". This is a forced choice (X15).

**F8. Under the literal one rule, registered change is punctuated, and may stall.** (K23 item 6 +
K33 + K13) If only tag-changing events register, a meeting that rewrites content but flips no tag
registers nothing. Twelve coarse tags, meant to be "fundamental" and not "a timely status" (K12),
should flip rarely. So most steps would be null at the registered level, and registered evolution
would come in jumps at tag flips. (R) No source tests a filter that admits only tag-changing
steps (RS "rule"). Nearest: outcomes lie "between complete stagnation (both with extreme strictness
or complete relaxation) and orderly divergence" (Soros, Cheney, Stanley 2016, via C5 and RS);
keeping fitness-neutral mutations matters (Wolfram 2024, acceptance "longer or equal", X2-checked);
neutral changes "pile up as hidden variation" (Levin 2023, via G5). The literal rule discards
exactly the neutral changes these sources keep. Whether a content change with no tag change is
"neutral" in their sense is unknown.

**F9. Crossing plus the gate, with no inflow, ends in sameness or frozen groups.** (K18 + K33 +
K34) Meetings need a shared tag, and in each meeting each side takes something from the other. That
is the shape of Axelrod's culture model: a pair interacts only if it shares a feature, and
interacting makes the two more alike. (R, analog) On any finite system that model "leads
unavoidably to one of the many absorbing states": one culture everywhere, or frozen regions that
share no trait and so can no longer interact; spontaneous change at any positive rate removes
absorption (Castellano, Fortunato, Loreto, via C2 §12). More generally, copying from another with
nothing new coming in ends absorbed in one type (voter model, Moran process, replicator; RS
"change", S2); only a strictly positive inflow prevents it (Schaefer et al. 2012 Thm 1, via P3).
Hypotheses: finite feature spaces and copying of discrete traits, which do not hold for text. The
inflow here can only be new sessions (L11 "In via the new LLM sessions"); no source shows that
arrivals act as that inflow (RS "change": "No source shows that arrivals act as the positive
inflow").

**F10. An outside standard and "depends only on that juxtaposition" cannot both bear on content.**
(K36 + L9/L10/L11) If a grade against a third thing (L9), or a goal set by the operator (L10), or a
product (L11) were to change what an expression expresses, then what it expresses afterward would
depend on more than the juxtaposition, against K36. So a grade can (a) change nothing (then it
registers nothing, K23), (b) change tags only (tags are attributes, not "what it expresses", so
K36 holds on content; the gate and placement then depend on the outside standard), or (c) count
as part of the juxtaposition (a three-way kernel; K36's wording was "that juxtaposition" of the
two). Section 4, X8.

**F11. "there are only expressions and attributive tags" bounds what system/ and works/ can hold.**
(K10 + K9 + K27) Anything on disk is an expression, a tag, or outside what K10 speaks of. No single
expression lives in system/ or works/ (K9). So: works/ holds expressions that are not single
("expressions of expressions", L12), which by K3 are of the one type; and system/ holds either
non-single expressions, or matters about tags, or things K10 does not count. The ideas voiced for
system/ (his words, prior art, the ledger, tools, `.agents`, the tag taxonomy; L14, K43) are mostly
none of the first two. So either K10 speaks only of the units in play and not of every file
(reading (a)), or those ideas cannot go in system/ (reading (b)). Under (a), the tag directory, the
tests and the placement map are "about tags" and fit in system/. (X22)

**F12. The operator is inside every expression's dyad.** (K5 + L10 + L9) The human who would set
the standard of grading (L10) is the same human who is half of every expression's agent (K5:
"the dyad is human-LLM"; one owner). So a target he sets is never "unbeknownst" to the human half
of any expression; it can be "unbeknownst to either expression" only in the sense of K37: not in
what either expresses. (R) A target shaped by those it grades loses its value as a test: "When
predictions support decisions they may influence the outcome they aim to predict" (Perdomo et al.
2020, via P1 and RS); here the influence runs from the target-setter into the predictors.

**F13. Origin must be kept somewhere, and that place cannot be inside expressions.** (K34 + K35 +
K1 + LLM non-determinism) Replay of a step needs its logged model outputs (S2); the next agent
needs the record (K1); the handoff standard asks that what a session surfaced be "indexed" to the
context before it (T50). All three need to know which content came from which step. What crosses
carries no mark of origin (K34). So origin can live only outside the expressions' contents: in the
record, the commit graph, the run logs. (R) A git tree is origin-free and a commit is not: "Two
throwaway repositories made the same two-folder content under different author names and times.
Result: identical top-level tree hash … different commit hashes" (C4 §1.6, run locally). This
gives K34 a clean home: contents are trees, origin is in commits.

**F14. `coaxial` is a property of a history.** (TAGS meaning, agent's wording accepted: "At every
scale, the expression's corrections and generations share one axis"; C16: "its corrections and
generations should have a sort of center of gravity about them" + K37) Its test must read the
expression's past versions. Under K37 an expression's state is what it expresses now. So either
the expression carries its own history inside its content, or `test_coaxial` reads the record and
the tag depends on more than the state. In the second case the gate and placement depend on
history, and the chain is Markov only on content plus record (M). (R) "His Markov condition is on
present contents, and contents can carry their own history, so history dependence is not ruled
out" (RS "other").

**F15. Under the literal one rule, a work can register only by changing some tag
configuration.** (K23 + K9 + K27) Creating a work moves no single expression. So it registers only
if (a) works carry tags of their own, so a new work is a new entry in the tag configuration, (b)
configuring an expression into a work changes one of its tags (for instance tag 12, if "THIS
system" is tested there), or (c) the rule does not reach works/. One of the three must be chosen
before any work can exist (D14).

**F16. If every rewrite must be the dyad's, meetings run at the speed of one human.** (K5 + K6 +
K19) If an expression's content may be changed only by its dyad, human included, each meeting
needs the human twice, and "ongoing warfare" (K19) runs only as fast as he types. If the LLM half
alone may act for the expression (the subagent level, K6), meetings can run unattended. He has not
said which (C50: "i really am not sure").

---

## 4. The adversarial register: where his words conflict, leave a choice, or cannot all hold

Each entry: the statements; the kind of problem; the readings; what each reading forces; the
decision it feeds (section 7). Kinds:

- **conflict**: read in one sense, the statements cannot all hold;
- **conditional**: they hold together under some readings and not others;
- **open**: they hold together but leave a choice no word of his makes;
- **file**: obelisk-v4's own text says something his words do not.

### A. The one rule

**X1. "that's the only rule" against "rules do not exist".** Conflict, if "rules" has one sense.
- Statements: K23 (turn 27; item 6 at turn 56; W2902, 2026-11-26: "i only remember ever saying there
  is one rule.") against K24 (C09, 2026-11-27: "rules do not exist."). C09 answered the agent's "My
  reading is that "superseded or they rule" is the same thing, an outcome of those simulations and
  nothing anyone records." The agent then wrote: "I read "rules do not exist" as being about things
  that rule, so I left "The one rule" section in place." He did not answer that.
- Readings:
  (a) C09 is about things that rule (standing, precedence, which item governs). The one rule stands.
  (b) C09 is general and later, so it removes the one rule.
  (c) C09 is about fixed laws of motion in general.
- Downstream: (a) the one rule must be enforced, and D2 and D3 follow. (b) Any commit may land; the
  threshold of turn 27 ("you just have to cross tag change worthy threshold of "thing" before it
  can be said to have been "handled"") disappears; placement is still computed. (c) Undoes K35
  (F4), which he asked for later the same day.
- Pick [mine]: (a). C09 answered a question about standing, and (c) is overtaken by C47.
- Feeds D1.

**X2. The one rule on events against "mutate and evolve".** Conditional.
- Statements: K23 with item 6 ("No PR, issue or commit happens without a tag configuration
  changing.") against K33 ("each individual expression … mutate and evolve"), K36 (a step after
  which "what each expresses" is new) and K37 (state is "literally what that expression
  expresses").
- Readings:
  (a) Literal, discarding: a step that changes content and no tag is a null step; its content is
  thrown away. Registered evolution happens only at tag flips (F8). State = registered content.
  (b) Literal on the record, with private drafts: an expression's own session may keep working on a
  draft across steps (within-unit simulation, K6); only a tag change lets the draft into the
  record. Two levels of simulation get two levels of state (2.2). Meetings read registered content.
  (c) Folder-level: only moves between folders need a tag change; content commits freely. Under
  computed placement this says nothing (F3).
- Downstream: (a) the record is complete and small, the chain is Markov on registered state, and
  stall is likely (F8). (b) Work below the threshold is kept but unseen by others and by the next
  agent until a tag flips; K1 is served for registered work only; the expression's full state
  includes its draft, which sits outside the record. (c) The rule has no work to do; the record
  grows with every rewrite; K1 is served best; the threshold of turn 27 is gone.
- Pick [mine]: (b). It is the only reading that keeps item 6 as affirmed, keeps "mutate and evolve",
  and matches turn 27's "threshold … before it can be said to have been "handled"". Measure stall
  first (section 6.2).
- A second split inside (a) and (b): **per event or per expression.** His words are "at least one
  change in tag configuration" per event. Read per event, one tag flip anywhere in a commit licenses
  every other change in the same commit: a meeting in which only e's tags change could carry f's
  rewritten content with it, and a batch of many rewrites passes on one flip. Read per expression,
  e's content registers only with a change in e's own tags. The per-event reading makes the rule
  easy to satisfy by batching; the per-expression reading is stricter than his words. Pick [mine]:
  per expression, because the per-event reading lets the rule be met without the expression that
  moved having changed at all.
- Feeds D2 (the question put to him at C56 and unanswered).

**X3. What is "a change in tag configuration"?** Open.
- Statements: K23 ("at least one change in tag configuration so to speak"); K5 (every session starts
  an expression); T06 ("there are sessions that don't reach an idea ever").
- Readings: (a) any change in the map id → τ, a new id with τ = ∅ included; (b) a change in some τ.
- Downstream: (a) every session registers at birth; germs/ fills with expressions that hold no tag
  and so meet no one (F2): with an estimated 2,000 to 4,000 sessions a year from one tool (germs.md
  R2.3, file counts) most of germs/ would be inert. (b) Only sessions that earn a tag register;
  the rest leave nothing in v4, which matches T06.
- Pick [mine]: (b).
- Feeds D4.

**X4. The rule names PR and issue events; obelisk-v4 has no remote.** Open.
- Statements: K23 (turn 27: "a tag schema for PRs and issues. no issue happens or PR event without
  a tag changing"); item 6 added commits. v4 has no remote (tooling ledger, Open 1).
- Readings: (a) commits are the events until a remote exists; (b) a remote is needed for the rule
  to mean what it says.
- Pick [mine]: (a).
- Feeds D24.

### B. Judging

**X5. "expressions don't impose their adjudication on other expressions" against tags
"adjudicated", a "winner", and "gradable".** Conditional.
- Statements: K4 (T01) against K19 ("earned, kept, adjudicated", 05:28), L7 ("the winner should
  maybe get a tag … the loser"), L9 ("This makes each simulation gradable so to speak").
- Readings: (a) adjudication is done by tests that neither expression runs or controls; (b) a
  winner is named by comparing the two against a third thing, by neither of them; (c) one
  expression's verdict on the other.
- Downstream: (c) is excluded by K4. (a) and (b) both need a neutral executor and tests out of the
  agents' reach (F5; RS "carrier"). (b) also needs a grade (D21).
- Feeds D9, D11, D21.

**X6. "there is no conflict. there is no "resolution"" against warfare, battlefronts, competing,
winners.** Conditional.
- Statements: K32 (C08, "as i think about it") against "essentially ongoing warfare" (05:28), "this
  warfare" and "unit of war" (C41), "battlefront" (C42), "where the two expressions meet and
  compete" (K37), "the winner", "the loser" (L7).
- Readings: (a) K32 answered "Cases, your "times where conflict resolved"" and removes only cases
  as a record of settled disputes; contest-like meetings remain. (b) No meeting ever settles
  anything: every outcome is provisional. (c) The war words are images, not mechanism.
- Downstream: under (a) and (b) together M0 is unaffected: no step writes a final outcome, every tag
  can change again, nothing records a resolution. Under (c), the meeting need not be a contest at
  all (R: "Levin gives cooperation and merger equal standing with competition", via G5; Lewontin's
  conditions for selection do not mention struggle, via G5).
- Pick [mine]: (a) with (b): no step is final.
- Feeds D10.

**X7. The operator as "the arbiter of determinism" against "no. this must go."** Conditional.
- Statements: L10 (C52: "the human operator … That is the arbiter of determinism. There ought to be
  a "thing" or goal the whole system is directed by, this being the form of direction meaning the
  standard of grading") against K20 (turn 29, refusing "The canon tag can only be set by a ruling
  from you"). README heads K20 "No one person gates what becomes established": that heading is the
  agent's wording, wider than what he refused.
- Readings:
  (a) K20 is narrow: no tag is set by his say. The operator sets one standard, once or rarely; tests
  and grades apply it mechanically. Both hold.
  (b) The operator grades items or meetings by hand. Conflicts with K20 under any reading.
  (c) K20 is broad (README's heading): any standard he sets that decides what becomes established
  is a gate. Conflicts with L10.
- Downstream: (a) the standard is a fixed parameter in the basis (D16), changed only rarely, each
  change itself recorded. (b) The system runs at his speed (F16) and is the canon gate again. (c)
  No outside direction at all; L11's "In via a targeted type of product" has no channel.
- Pick [mine]: (a). The agent set the two side by side at C53; his answer was "Just presume …"
  (L11) and chose neither.
- Feeds D20.

**X8. "depends only on that juxtaposition" against a third thing, a goal, a product.** Conflict, if
the grade changes content.
- Statements: K36 against L9, L10, L11; F10.
- Readings: (a) the grade changes nothing; (b) it changes tags only; (c) the target is part of the
  juxtaposition; (d) K36's "only" yields.
- Downstream: (a) registers nothing (K23), so grading does nothing. (b) Gate and placement come to
  depend on the outside standard; the chain is driven by it; K36 holds on content. (c) The kernel
  is three-way; "unbeknownst to either expression" (L9) must then hold of a thing inside the kernel.
  (d) Against a settled yes.
- Pick [mine]: (b), if he adds a grade at all.
- The minimal form of (b) adds no mechanism [mine]: a grade becomes the test of a tag. Tags are the
  only thing that registers (K23) and the only channel to placement (K16) and to who meets (K18),
  so a grade that bears on anything must end in a tag. One tag's words already ask for it: tag 12,
  "a fitness-orientation towards THIS system" (C22). If the operator's standard (L10) is what "THIS
  system" is oriented toward, then `test_chiral` is the place where an expression's prediction is
  graded against that standard, and L9, L10, K4, K21 and K36 are met at once: in a meeting both
  sides' tags are re-tested, so both predict the same outside thing, each from its own content
  ("both expressions must predict the thing on their own terms", L9), and the meeting is gradable
  with neither judging the other (K4); the standard is set once from outside (L10, X7 (a)); it
  bears on tag 12 (K21); and the content update stays a function of the pair (K36). How "a
  fitness-orientation towards THIS system" (C22) relates to "a "thing" or goal the whole system is
  directed by" (C52) he has not said; this is one reading of it, not his.
- Feeds D21.

**X9. "on their own terms" against "gradable".** Conditional; both in one sentence (L9).
- The agent raised this at C52 ("something has to bring the two predictions and the thing itself
  onto one footing to grade them"); he did not answer.
- Readings: (a) each predicts in its own terms but is graded on one outcome scale; (b) the terms
  are incommensurable, so no grade.
- (R) for (a): if each expression's "prediction" is a pinned language model conditioned on that
  expression's content alone, its code length for the outcome is exactly its log score, and the log
  score is strictly proper (Gneiting–Raftery 2007 §3, §4.1; Delétang et al. 2023: "the expected
  message length in bits of an optimal entropy encoder is equal to the negative log2-likelihood";
  RS "grading", S1). Each predicts from its own content (own terms); both are scored in bits on the
  same outcome (gradable). Two cautions from the same research: no source runs this on pairs of
  documents (P4), and the normalised gain an earlier draft used has Gneiting–Raftery's skill-score
  form, which they call "generally improper, even if the underlying scoring rule S is proper" (RS,
  verified V1). Code length also tracks wording, style and memorised text (Cilibrasi–Vitányi §5.3;
  LLMZip §IV; via P4).
- Feeds D21.

**X10. "unbeknownst to either expression" against where a target could come from.** Conditional.
- Statements: L9 against L11 ("In via the new LLM sessions") and F12. The agent's C57 point (a new
  session "can read the expressions, so what it brings in is partly made by the ones it would
  grade") was not answered.
- Readings: (a) a future event outside the repository, resolved later; (b) the next arriving
  expression; (c) a target the operator poses.
- Downstream: (a) a delay before any grade (R: tournament questions resolved after a mean of 102 days,
  Mellers, via P2); clean on independence (R: ForecastBench, "questions about future events that
  have no known answer at the time of submission", via P4). (b) Immediate, but performative: the
  expressions being graded shape the target (R: Perdomo et al. 2020). (c) Known to the human half
  of every expression (F12).
- (R) Grade each target once: reusing a hidden target with feedback leaks it (Dwork et al. 2015;
  Blum–Hardt 2015, via P2; RS "target", S2).
- Feeds D21.

**X11. Who judges is parked, yet tests are needed now.** Conditional.
- Statements: K39 (T01: "worry about the mechanics of the system for now, and the architecture.")
  against F1 (nothing moves without tests).
- Readings: (a) a tag test decides an attribute, not "what is evolutionarily adaptive"; tests can
  be written while the Big Question stays parked. (b) Every test is a judge, so the parked
  question blocks everything.
- (R, secondary only) Selection by a fixed pass-or-fail criterion, with no ranking of one unit
  against another, is a known family of methods: minimal criterion novelty search (Lehman and
  Stanley 2010) and minimal criterion coevolution (Brant and Stanley 2017, 2020), which define
  "filters or MCs for both agents and environments to satisfy". I know them here only through the
  related-work section of an ICLR 2026 paper; the primaries were not read. They show that tests
  which only pass or fail, applied by no unit to another, can carry an evolutionary search, which
  is what reading (a) needs.
- Pick [mine]: (a). It is his own order: mechanics first.
- Feeds D9.

### C. Tags

**X12. Tags "fundamental", "not a timely status", yet "earned, kept, adjudicated", and "status can
be deduced from the tagging schema".** Conditional.
- Statements: K12, K19, K17.
- Readings: (a) tags are attributes that only simulation can change; "status" now means placement,
  read from tags; (b) tags once earned are never lost, so "kept" is trivial; (c) tags are marks won
  and lost in time (excluded by T13).
- Downstream: (a) tags can be lost; an expression can move back; "die out" is possible (D13). (b)
  Placement only advances; F7 becomes permanent (an entry tag held forever by all).
- Turn 45's "status" was "in force" against "superseded" (the report's point he answered); K24
  removes those. So "status" has no content left except placement (M).
- Pick [mine]: (a).
- Feeds D6.

**X13. Tags decide who meets, and tags are what meetings change.** Open (not a conflict).
- Statements: K18 ("it is not what is fought over") against K12 and K19 (tags change through these
  very simulations), and L7.
- The agent told him at C44: "Both jobs could be true of the same twelve; nothing read has one set
  of tags doing both." (R) Axelrod's culture model has one set of features doing both: overlap
  decides whether two interact, and interacting changes the features (via C2 §12). So both jobs on
  one set is known, and its known outcome is F9.
- Downstream: the gate is endogenous; who can meet changes as meetings change tags.
- Feeds D10, D12.

**X14. "the game is to collect all of the tags" against the gate.** Conditional.
- Statements: L3 (turn 39) against K18; F6.
- Readings: (a) L3 is overtaken (said before twelve tags, three per folder; TAGS: "has not been
  revisited"); (b) L3 holds, so the gate is a filter only early on and the endgame is a complete
  meeting graph.
- Feeds D7, D12.

**X15. A universal entry tag empties the gate.** Conditional (F7).
- Statements: T09 (the first tag is heritability) with F2 and K18.
- Readings: (a) the first tag an expression earns varies (any germs/ tag); (b) `heritable` comes
  first for all but can be lost; (c) accept that the gate admits every registered pair; (d) revisit
  "share at least one" (put to him against "like meets like" and "fit").
- Downstream: (a) the gate separates early expressions by which germ tag they hold. (b) Separation
  only through loss. (c) Who meets whom is set by the draw σ alone. (d) Reopens a settled yes.
- Feeds D4, D9, D12.

**X16. "the pre-tag folder" and "a thing … tagged, definitionally" against germs/ having three
tags.** Conditional.
- Statements: L5 (W2822: "this folder is the pre-tag folder"), turn 37 (""thing" being something
  that is tagged, definitionally"), item 5 ("A thing exists by being tagged", affirmed at turn 56)
  against the germs/ column (T09 to T40).
- Readings: (a) germs/ is the default area: it holds every registered expression that holds no
  folder-moving set yet, whatever tags it has; "pre-tag" then means before the first full set. (b)
  germs/ holds only expressions with no tags; then its three tags are earned somewhere else, which
  the grid does not show.
- Pick [mine]: (a).
- Feeds D7, D4.

**X17. "Tag-worthy … is itself the first tag, set by a quick slash command" against "the first tag
is a sense of computational heritability".** Conditional.
- Statements: item 5 (affirmed, turn 56; built on his "maybe" at turn 27) against T09. Between them,
  T08: put to him "Is `idea` just "there is a thing here"?"; Will: "no."
- Readings: (a) `heritable` replaced `tag-worthy` as the entry tag; whether a quick command remains
  as the way to run the first test is open; (b) `tag-worthy` survives as a thirteenth mark outside
  the twelve.
- Pick [mine]: (a), with no command until he asks for one.
- Feeds D4.

**X18. Tag 12 is about "THIS system"; TAGS.md says the bottom row means any system.** File, and
conditional on the T48 mute.
- Statements: K21 (T45 unhedged; C22 and C26 after the mute) against TAGS.md: "In the bottom row "a
  system" means any system, not this one." with `chiral` in that row. His words win over the file.
  Separately: whether "give exactly zero consideration towards any description of foundational that
  i previously gave" (T48) covered T38 and T45 was asked at T49 and C12 and not answered; his C22
  and C26, after the mute, ask again for "THIS system".
- Downstream: `test_chiral` must read a particular system (D8). The meaning line for `chiral` in
  TAGS ("a system with a hand of its own takes up one form and not the other") then needs "this
  system" to have a hand of its own, meaning some fixed orientation in the basis (M).
- Feeds D8, and a correction to TAGS.md that only he can order.

**X19. Tags are attributes of one expression; their tests run "against the system itself".**
Conditional.
- Statements: K11 ("attributes of a singular expression"; "still") against K12 ("simulating them
  against the system itself") and K21.
- Readings: (a) relational attributes are still attributes of the one expression (as `indexable`,
  "it can be tied by a real link to something in a system"); (b) only intrinsic attributes count,
  so tag 12 cannot be a tag.
- Downstream of (a): a tag can change because the rest of the system changed while the expression
  did not. That is allowed by K12 ("the changing nature of them within a system only has to do with
  simulating them against the system itself") and it means the gate and placement of one
  expression move with everyone else.
- Pick [mine]: (a).
- Feeds D8, D9.

**X20. Tags "orthogonal" against `coaxial`'s wording.** Open.
- Statements: L1 ("3 tags, orthogonal"), C33 (asking "a full pass test for independence") against
  C16 ("its corrections and generations should have a sort of center of gravity about them"), which
  ties `coaxial` to `corrigible` (corrections) and `heritable` (generations). The agents' first
  independence count was withdrawn after a hostile check found seven ties.
- Downstream: if tests are written per tag (D9), dependent tags will flip together; the gate and
  placement then see fewer independent attributes than twelve.
- Feeds D9.

### D. Units

**X21. Every session starts an expression; subagents do not; sessions that continue another.**
Conditional.
- Statements: K5 ("every session started gets this treatment"; "it will always start with a human
  writing a prompt"); L11 ("the new LLM sessions which introduce new expressions") against K6
  ("subagent would be this, the latter, the within unit simulation") and the report's record of
  Fork 1, "A session the LLM half opens by itself is never a new expression" (the report's words).
  Not covered by either: a session he starts by pasting an agent-written boot prompt to continue
  another session's work (C01, the opening of session 032cd83c).
- Readings: (a) the test is who wrote the first prompt: a human-started session is a new
  expression, an LLM-started one is within its parent; (b) a session that continues another's work
  belongs to the earlier expression.
- Downstream: (a) every handoff session, and every session that only runs meetings or builds a
  work, is a new expression; under X3 (b) it leaves nothing unless it earns a tag. (b) Conflicts
  with "every session started".
- Pick [mine]: (a).
- Feeds D4.

**X22. One unit, three units with state, one type, works as "expressions of expressions", only
expressions and tags.** Conditional.
- Statements: K2 ("the unit that generalizes"); K37 (expression, kernel, work, each with a state);
  K3 ("only one type of expression"); L12 (C09 "expressions of expressions"; C11 "good
  conceptualization" to "one expression at a larger scale … the same kind of thing as its parts");
  K9 (singular expressions only in the four areas); K10 ("there are only expressions and
  attributive tags"). The direct question "is a work itself an expression, with its own session
  and its own tags?" was put at C10 and not answered.
- Readings: (a) a work is an expression of the one type that is not single, and lives in works/; a
  kernel is an event, not a lasting unit; (b) a work is another kind of thing.
- Downstream: (a) works can carry tags, can meet, can be configured into larger works; K11's
  "still" was said while the ninth tag was chosen, so it does not bar tags on works. (b) Conflicts
  with K10 and K3 as stated. F11 follows either way for system/.
- Pick [mine]: (a).
- Feeds D14, D16.

**X23. "the unit of activation" against "activated" refused.** Open.
- Statements: K2 against T13 (""activated" is thus fake … on every level", said of a tag read as a
  status) and K37 ("state … only applies when there is a substrate and activation").
- Reading [mine]: activation is an event, being loaded into a session; it is not a tag and not a
  status. State exists during activation. This reconciles all three; nothing downstream depends on
  it except the wording of 2.2.

**X24. The human inside every expression, the operator outside all of them.** Conditional.
- Statements: K5 ("the dyad is human-LLM") against L10 ("the human operator … the arbiter of
  determinism") and L11 ("a superposition in and outside the system"). The agent raised it at C53;
  his answer was the presumption, with no word on how the two roles relate.
- Readings: (a) one person in two roles, kept apart by what each does: as half of a dyad he writes
  prompts; as operator he sets a standard, rarely, never per item; (b) the operator is someone else
  (a later owner, a team; "i and others", W2663, pre-v4).
- Downstream: (a) F12 and F16 apply. (b) Removes F12; adds a second human whose relation to the
  dyads is unstated.
- Feeds D11, D20.

### E. History and provenance

**X25. Markov, state as what it expresses, no mark of origin, against IDs, a ledger, lineage,
replay.** Conditional.
- Statements: K35, K36, K37, K34 against K8 (permanent id), K41 (ledger, one line per thing), T50
  (what a session surfaced "needs to index both to the context that existed prior to you and the
  current state of context"), the TAGS meaning of `heritable` ("with an identity it can point at",
  agent's wording accepted at T10), and F14 (`coaxial` needs history).
- Readings: (a) K34 and K37 are about expressions' contents; the record holds identity, order and
  origin outside them (F13); (b) they are about everything in the repository.
- Downstream: (a) the chain is Markov on contents, and fully replayable from the record; an id is a
  label, not part of what an expression expresses. (b) No ledger lineage, no replay, no handoff
  index: K1 fails, and `heritable` loses the identity it points at.
- Pick [mine]: (a).
- Feeds D3, D9 (for `coaxial`).

**X26. Zero quotes eventually, his words never edited, the ledger "treated the same as wills
words", agents told to quote him exactly.** Conditional.
- Statements: K40, K42, K41, and his instruction to agents (the repo's own `AGENTS.md`; memory
  "quote-will-exactly").
- Readings: (a) his words live outside the tracked repository (as now: obelisk-v3's `inbox/` is
  ignored by git), never edited; the repository, in its eventual state, states the design in its own
  plain words with no quotes. That is the repository-level form of K34: what crosses into the repo
  carries no mark of who said it [mine]. (b) His words sit in a store inside system/: against "zero
  quotes anywhere".
- Downstream: (a) the step from quoted scaffold to unquoted statements is where words can be put in
  his mouth (W2902's "four rules" happened exactly there); each unquoted statement then needs a
  check against the kept words, outside the repository. "treated the same as wills words" (K41)
  reads, under (a), as: kept outside git, never edited. A ledger that changes every step can still
  be "never edited" if it is append-only and its view is regenerated.
- Pick [mine]: (a).
- Feeds D17, D3.

**X27. The ledger "git ignored or whatever" against the one rule on events.** Conditional.
- Statements: K41 / L15 against K23 (PR events, commits).
- Readings: (a) tag deltas are tracked in git (in the commit itself or a tracked log); the ledger is
  an ignored view built from them; (b) only an ignored ledger, so the check runs on one machine and
  no one can verify a past event; (c) the ledger file is tracked, against "git ignored".
- Downstream: (a) the record is the git history; the view can be rebuilt anywhere ("Since an
  application state is purely derivable from the event log, you can cache it anywhere you like",
  Fowler 2005; version control is Fowler's own example of event sourcing; via C4 §2). (b) The rule
  is unverifiable after the fact; a lost cache loses the tag history (as half his archived words
  once rested on one cache file, T52 agent report). (c) Against his "git ignored".
- Pick [mine]: (a), with the delta in the commit message itself, so no new tracked file is added
  and nothing about tags sits in any folder (K15).
- Feeds D3.

**X28. "can be demoted".** Open.
- Statements: turn 40 ("never ever be edited, but they can be demoted") against K24 (no superseding,
  no ruling). Demotion was never addressed after C09.
- Readings: (a) demotion went with standing; (b) it survives as an order of retrieval, not a
  standing.
- Feeds D17.

### F. Folders

**X29. The order of the folders, and what a folder's three tags permit.** Open; the central choice
of placement.
- Statements: L6 ("just starts as a germ and goes through each house and process", turn 37); turn
  38 ("it is just conceptual to formal to foundational"); L3 ("in whatever order"); L1 ("if indeed
  unlocking a new folder event"); L2 (not "one is a prerequisite for the next"; "each 3-tag
  permissions of folders are permissions unto themselves"; an expression "could just have tag 8 and
  5, only those"); K14 (not one tag alone); K16 (can move).
- Three placement maps that meet K14 and K16. Write Θ_0..Θ_3 for the germs/, conceptual/, formal/,
  foundational/ sets.
  - **P-seq** (each house in turn): area = the first set not yet complete, counting from germs/;
    foundational/ if Θ_0..Θ_2 are all complete. Fits L6 and turn 38. Against L2: earlier sets are
    prerequisites.
  - **P-unlock** (a set unlocks the next folder): area = the folder after the latest complete set,
    capped at foundational/; germs/ if no set is complete. Holding Θ_3 makes an expression eligible
    for works/ while it stays in foundational/. Fits L1 ("unlocking a new folder event"), L2
    (each set works alone), and K27's bridge (completing foundational/ is what lets it "become part
    of" a work). Every one of the twelve tags bears on placement.
  - **P-hold** (a set places one in its own folder): area = the folder of the latest complete set
    among Θ_1..Θ_3; germs/ if none. Fits a plain reading of "3-tag permissions of folders". But
    germs/ is the default anyway, so the germs/ set permits nothing; its three tags never bear on
    placement.
- Worked cases:

  | τ | P-seq | P-unlock | P-hold |
  |---|---|---|---|
  | ∅ | germs | germs | germs |
  | {falsifiable, corrigible} ("tag 8 and 5, only those", C28) | germs | germs | germs |
  | Θ_0 | conceptual | conceptual | germs |
  | Θ_1 only | germs | formal | conceptual |
  | Θ_0 ∪ Θ_1 | formal | formal | conceptual |
  | Θ_0 ∪ Θ_1, then `irreducible` lost | germs | formal | conceptual |
  | Θ_2 ∪ Θ_3 | germs | foundational, works-eligible | foundational |

- Downstream: residents of an area above germs/ share a full set and always meet, with the one
  exception of foundational/ under P-unlock, which holds two cliques (F6). P-seq makes loss of one
  early tag send an expression back to germs/, which is the largest churn. P-hold makes the germs/
  column inert for placement.
- Pick [mine]: P-unlock. It is the only map under which every set does something, it reads his
  "unlocking a new folder event" literally, and it puts the bridge to works/ exactly where K27
  puts it.
- Feeds D7.

**X30. The bridge from foundational/ to "system", or to works/.** Conditional.
- Statements: T45 ("the bridge from foundational to "system" (which should be finally taken as
  "this" system)") against K27 (C12, "Foundational bridges to `works/`", agent's wording accepted).
  The agent's C12 text joined them: "tag 12 is where an expression gets located against the basis,
  and `works/` is where it then goes"; he answered "this is good and right".
- Reading [mine]: tag 12 is tested against this system, and holding foundational/'s set is what
  makes an expression available to works/. Under P-unlock this is one mechanism.
- Feeds D8, D14.

**X31. works/ was named for shared code; it is now where constructions live.** Conditional.
- Statements: turn 46 ("so for shared code and scripts and runtimes etc, i do agree that should be
  own folder"), turn 48 ("works"), K8 (put to him: shared code "already handled by `works/`";
  "agree with 1 and 2") against K27 (C12, "where the constructions live") and K9. The question
  whether "configurations of expressions plural, applied" replaces, contains or sits beside "shared
  code and runtimes" was put to him after T49 and not answered.
- Readings: (a) works/ holds both machinery and constructions; (b) machinery is itself a
  construction; (c) machinery lives outside obelisk-v4 and acts on it; (d) machinery sits in system/
  (turn 32 put "tools" at the system level, an idea since W2900).
- Downstream: (a) two kinds of thing in one folder, against K10's "only expressions and attributive
  tags". (b) Needs code to be configured expressions, which nothing he said supports. (c) Keeps v4
  to expressions and tags; the machinery's own changes then fall outside the one rule; agrees with
  "we shouldn't optimize the architecture around the demands and constraints" of one tool (K30, said
  of Lean). (d) Makes system/ hold code that changes, while "is read against" suggests what is fixed.
- Pick [mine]: (c) until he places it.
- Feeds D15.

**X32. milieu/.** Open.
- Statements: L8 (C41, two questions) against K9 and K29. The agent's two replies (a milieu/ folder
  "can't hold expressions"; a milieu "is whichever expressions the tags bring together") went
  unanswered.
- Readings: (a) no folder: the milieu is the meeting graph E(X); (b) a folder for run records and
  logs, holding no expressions; (c) system/ as "the system's environment" (05:28).
- Pick [mine]: (a).
- Feeds D18.

**X33. Can an expression go back to germs/?** Open.
- Statements: turn 54 names "conceptual formal and foundational"; K9 says "from germs to
  foundational".
- Downstream: under any map, if tags can be lost (D6), yes (P-seq most often, P-unlock rarely).
- Feeds D6, D7.

**X34. The fork between formal/ and foundational/, and the fork at system/ and works/.** Open.
- Statements: K31 (T42, "internal messy thought not certain language") against T49 ("indeed this is
  probably a decision fork"). Whether they are one fork was put to him at T49 and not answered (T50:
  "not taking questions just yet"). T42 placed the fork while tag 9 was `realizable` ("some system
  could carry out all of it"); at T45 he recast tag 9 as the locatability of "a single unit of
  expression", and moved "THIS system" to tag 12.
- Readings: (a) one fork, which moved with the recast of tag 9 to the step that tag 12 and works/
  now carry; (b) two forks.
- In M0 neither fork has a mechanism; both bear only on what the tests reward and what works/
  produces.
- Feeds D23.

### G. Purpose and direction

**X35. The purpose stated, and the purpose asked.** Conditional.
- Statements: K1 (accepted, turn 56) against T49 ("what purpose does this whole system even have,
  or at least intend to have?"), C07 ("idk", to whether "this whole system" meant the
  architecture or the model) and L11 ("a targeted type of product or something that the owner of
  the repo wants the repo to ultimately produce").
- Readings: (a) K1 is the purpose of the repository's organisation; T49 asks the purpose of
  everything the organisation is for; (b) T49 reopens K1.
- Downstream: M0 needs only K1 (2.11). T49 bites at three places: test criteria, grading, works.
- Feeds D19.

**X36. A general architecture, and one owner's product.** Conditional.
- Statements: L13 (T44, "if this were to be a generalized architecture") against L10 and L11.
- Readings: (a) the architecture is general; the owner's goal is a parameter of one instance; (b)
  the architecture is this owner's.
- Pick [mine]: (a). Nothing in M0 names a subject matter.
- Feeds D19.

**X37. "the system itself evolves naturally".** Conditional.
- Statements: L11 against F9 (absorption without inflow), and, before v4, "the system is entropic
  without my oversight to make sure that it is aligned with the vision" (W0099, said of the research
  platform).
- Readings: (a) natural evolution needs a steady inflow of new sessions; (b) it needs the operator.
- Feeds D12, D20.

**X38. Determinism, and a Markov process.** Conditional.
- Statements: "on some level there needs to be a lot more determinism" (turn 27); "both
  deterministic and thermodynamic" (T01); "a clean deterministic way to map these folders" (turn
  45); "deterministic execution" (05:28, said of the agent); "the arbiter of determinism" (C52); "a
  source of determinism" (C53); against K35 (a Markov process is in general a chance process) and
  LLM outputs that are not deterministic.
- Readings: (a) deterministic given the record (replay exact); (b) deterministic placement (π a
  function); (c) direction set from outside; (d) no chance anywhere in a step, which LLM rewrites
  rule out unless their outputs are fixed by the log, i.e. (a).
- M0 realizes (a) and (b). He has not said these are one notion.
- Feeds D19, D20.

### H. The design work itself

**X39. "so one thing at a time." and "take it end to end".** Conditional.
- Statements: T05 (one tag at a time), C56 ("so one thing at a time."), against C57 ("take it end to
  end"); at T04 he refused being asked for an end-to-end thesis in one turn.
- Reading taken here: the design is end to end (this document); the questions go to him one at a
  time, in the order of section 7.

**X40. Forks, not caveated advice; and "what should be suggested".** Conditional.
- Statements: T49 ("treat "this is what you should do, but here are some caveats" as the utter
  failure mode of the research pass") against C54 ("determine what should be suggested here"), C56
  ("what does the research actually suggest?"), C57 ("figure out how it will all work together").
- Reading taken here: forks with tradeoffs, each with my pick marked [mine], and the research sorted
  by strength (RS's S1 to S4).

**X41. "NO MORE NO LESS" against what obelisk-v4 now holds.** File.
- Statements: W2899, W2902 against these lines in v4, which are agents' words or choices:
  `TAGS.md`'s name and one-file form (README marks it); the grid's row names and the meaning lines
  (TAGS marks them); README's heading "No one person gates what becomes established." (wider than
  turn 29); "Status is read from tags, never from a folder." ("never from a folder" is not his);
  TAGS "Settled 2026-11-27 UTC. Tags decide which expressions meet." (the agent had called it
  "your current lean … not settled" one turn before, C45); README "Two expressions that meet stay
  two." (drops "I would say"); README's statement that something crosses (his yes was to the Levin
  bullet, not to the question "can something pass", C47). Several are uncommitted.
- Feeds a correction pass only he can order (K29).

**X42. "mute my prior descriptions … around foundational" and "read literally every single
thing".** Conditional.
- Statements: T48 against C57.
- Reading taken here: I read the muted descriptions and used none of them for what foundational/
  is; K21 rests on T45 and on C22 and C26, which came after the mute.

### I. obelisk-v4's files against his words (for a correction pass he would order)

1. README "Why this exists" cuts "on some level there needs to be a lot more determinism.
   specifically on the level where" from turn 27, and prints his double quotes as single.
2. README "Parked" cuts T01's "i do know that it is both deterministic and thermodynamic. it is
   information-theoretical, the way a bit is causally related to thermodynamics."
3. README's W2822 quote drops "same with obelisk proper" and ""idea" is a semantic appendage, and a
   good one probably in some contexts"; its W2823 quote drops "and that that agent can have
   self-duality" and "the presupposition is that fundamentally it will always start with a human
   writing a prompt for an LLM call and then everything snowballs from there".
4. README's one-rule quote reverses his two sentences and drops "so to speak", "few starter ideas"
   and "spitballing here".
5. TAGS: "In the bottom row "a system" means any system, not this one." against K21 (X18).
6. `system/README.md` quotes "there are only expressions and attributive tags": a folder README that
   mentions tags, against C04; README says "No README in a folder says anything about the tags."
7. README does not record the C12 bridge he called "good and right" (foundational/ to works/;
   system/ apart, no expression moves into it).
8. TAGS: "The same route was used for every folder's word." He set other routes for formal/ (T28)
   and foundational/ (T48; tag 12 by C23 to C32).
9. TAGS `corrigible` ("not by another expression or an overseer") and `teleonomic` ("named without
   claiming that anyone holds a goal") are agents' wording that pull against L10 at the scale of
   the whole system.

---

## 5. How it all works together: one trace through M0\*

M0\* is M0 with every parameter filled by my pick (section 7). Every pick below is [mine]; every
structural step is (W) as marked in section 2. The tests are written as `test_t`, because their
criteria are his to set; where a step needs a test to hold, the trace says "suppose".

Picks in force: D1 the one rule stands; D2 registration per expression, only with a change in that
expression's own tags, drafts and non-flipping outcomes kept outside the record; D3 the tag delta
in the commit message, the ledger an ignored view; D4 an expression registers at its first tag; D5
opaque ids, plain labels in the view; D6 tags can be lost; D7 P-unlock; D8 "THIS system" is the
basis plus every registered expression, the basis holding the fixed parts; D10 each side rewrites
itself from the other's stripped content; D11 a neutral harness plus each side's LLM half; D12
meetings on invocation, one at a time, uniform over eligible pairs; D13 no tags means no meetings,
nothing deleted; D14 a work is a non-single expression that carries its own tags; D15 the
machinery outside obelisk-v4.

**t0.** obelisk-v4 has no expression. Fixed point (2.0).

**t1. A session starts.** Will writes a prompt (K5). The harness draws an id, say `e7f3k`, and the
session works in a draft folder `germs/e7f3k/` in its working tree. τ = ∅. Nothing is registered
(D4). The session's subagents try variants of the content inside the folder: "traversing
counterfactuals with the internal goal of fleshing out where an internal truth may/may not be
preserved" (K6) is the within-unit level.

**t2. The first test.** The harness runs the germs/ tests on the draft. Suppose `test_heritable`
holds and the other two do not. τ' = {heritable}. (F2: this is the only way a first tag can come.)

**t3. Registration.** One commit on the record: it adds `germs/e7f3k/` (content only; nothing in the
folder mentions tags, K15) and carries in its message:

```
Tag-Delta: e7f3k +heritable
Area: e7f3k germs
Run: <hash of the run log kept outside the tracked repo>
```

The check reads the deltas: configuration before {}, after {e7f3k: {heritable}}: changed, so
admitted (K23). The run log (model outputs, test runs) stays outside git, its hash in the commit
(S2 log; F13).

**t4. The next agent knows.** The ignored ledger view is rebuilt from the commit history:

```
e7f3k  germs/  heritable  <its own one-line label>
```

The session-start page is generated from it. The next session reads it before it starts (K41), so
it knows `e7f3k` exists (K1). This works with no meeting ever having run.

**t5. A second expression.** Session s2 starts (a new expression `e2q9m`, K5); its draft earns
{heritable, irreducible}; it registers the same way.

**t6. Eligibility.** τ(e7f3k) ∩ τ(e2q9m) = {heritable}: the pair may meet (K18). Under D4 and T09
every registered expression holds `heritable` at first, so every pair may meet (F7, X15).

**t7. A meeting.** A session invokes the harness to run one meeting (D12; that session is itself a
new expression and leaves nothing unless it earns a tag, X21). The harness strips each content of
ids, paths and author lines (K34); `e7f3k`'s LLM half rewrites `e7f3k` with the stripped content of
`e2q9m` as input, and `e2q9m`'s does the same with `e7f3k`'s (F5). The harness re-runs all tests on
both new contents. Suppose `e7f3k` now holds Θ_0 = {irreducible, heritable, teleonomic}, and
`e2q9m`'s tags did not change.

**t8. What registers.** Under D2 (per expression): `e7f3k`'s new content and its move register;
`e2q9m`'s rewrite does not, and is kept as its draft outside the record, where a later session of
its own may take it up. Under P-unlock, Θ_0 complete moves `e7f3k` to conceptual/:

```
Tag-Delta: e7f3k +irreducible +teleonomic
Area: e7f3k germs -> conceptual
Meeting: e7f3k e2q9m (shared: heritable)
Run: <hash>
```

with `git mv germs/e7f3k conceptual/e7f3k`; the id is unchanged (K8).

**t9. Onward.** In conceptual/, `e7f3k` meets others (it shares `heritable` with all of them).
Suppose later tests give it Θ_1: P-unlock moves it to formal/. Then Θ_2: foundational/. Then Θ_3,
with `test_chiral` read against this system (D8): it stays in foundational/ and becomes available
to works/ (K27, X30).

**t10. A loss.** A later meeting's rewrite makes `test_irreducible` fail. τ loses `irreducible`;
Θ_0 is no longer complete, but its latest complete set is unchanged, so under P-unlock it does not
move (under P-seq it would drop to germs/; X29). If an expression loses every tag, it meets no one
again: it stays in germs/, inert, nothing deleted (D13).

**t11. A work.** A session configures `e7f3k` and another expression holding Θ_3 into
`works/<w-id>/`: the work holds references (ids, each with the content hash it was configured at)
and the configuration itself ("congifurations of an expression or multiple", L12). No single
expression is copied in (K9). The work registers when its own first tag holds (D14, F15 (a)).

**t12. Over time.** Each registered event is one step of the chain (2.8). Sessions arriving are the
input stream; meetings and solo steps are the chain's own motion. Without new sessions, crossing
drives contents toward sameness or frozen groups (F9). What the tests reward is the only direction
the chain has until he adds a standard (D20, D21).

**Cost of the trace.** Each session: one session's cost. Each meeting: two LLM rewrites plus up to 24
test runs, order $3 to $15 [mine, unmeasured]. The commit check and the ledger view: negligible
(local computation over commit messages; C3 §I.7 gives the mask operations as O(1) each).

**What the trace does not contain.** A grade, a third thing to predict, the operator's goal, a
winner, milieu/, anything in system/. Each waits on a decision of his (2.12).

---

## 6. What to build first

### 6.1 In obelisk-v4: nothing yet

"NO MORE NO LESS" (K29) and section 2.0 together mean that every piece of machinery would put an
unsettled choice on disk: where tag changes are kept (D3), when an expression registers (D4), its
id (D5), where the machinery lives (D15). Building in v4 before D1 to D5 and D15 are answered
would repeat what he refused at W2888 to W2900. The README and TAGS corrections listed in 4.I are
also his to order.

### 6.2 Outside obelisk-v4, now: three measurements, before the questions they bear on

His standard is research before questions (C54, C56; before v4, "only ask after you have run the
math or some sort of formal reasoning", W1735). Three of the decisions turn on numbers no source
gives for this system. A small simulator, with no language model in it, gives them. It is computer
science in the sense of C55, and it is throwaway: it goes wherever he says (not into v4).

The model [mine]:
- n expressions; each content an abstract vector of F features with q values (Axelrod's culture
  model is the analog: CFL via C2 §12); each tag holds iff a fixed condition on features holds
  (standing in for `test_t`); Θ partitioned 3/3/3/3 as in TAGS.
- Meeting: gate "share at least one"; draw σ ∈ {uniform eligible pair, uniform expression then
  neighbour, uniform tag then two holders}; crossing = each side copies k differing features from
  the other (both directions); tests re-run on the two in the step only (2.5).
- Registration: D2 (a), (b), (c), per event and per expression.
- Placement: P-seq, P-unlock, P-hold; loss allowed.
- Arrivals: new expressions with random content at rate λ per step (λ = 0 included).

What it measures, and for which decision:
- **For D2:** the fraction of steps that register, against the tag-flip probability per step; how
  far content can drift before registration under (b). If almost nothing registers under (a), the
  literal reading stalls, as F8 predicts from Soros, Cheney and Stanley.
- **For D7:** how often each placement map moves an expression back, and how many end in each area.
- **For D12:** the number of distinct contents over time with and without arrivals, for each draw;
  whether arrivals at rate λ keep variety, which no source settles (RS "change"); the meeting-graph
  density as tags accumulate (exact values already known for random sets, C3 §I.5).

What it cannot measure: anything about real contents, real tests or real language-model rewrites.
Its numbers are conditional on the stand-in tests; they show how the forks behave, not what the
real system will do.

### 6.3 The first build in obelisk-v4, once D1 to D5 and D15 are answered

Only the pieces that serve K1, the one purpose he has settled, and that every later decision
needs:

1. **The commit check** that enforces the one rule as D2 reads it, reading the tag deltas where D3
   puts them.
2. **The ledger view and the session-start page**, generated from the record, never edited, ignored
   by git (K41). This is the piece that answers "the next agent i talk to doesn't even know it
   exists".
3. **Expression creation** as D4 says, with ids as D5 says.
4. **The first test**, `heritable`'s, once he has set it (D9, first sub-question), run on one real
   session end to end: session, draft, test, commit with its delta, ledger line, the next session
   reading it. This is the smallest worked case that leaves the fixed point of 2.0.

Then, in the order of 7.3: placement (D6, D7), the other germs/ tests, meetings (D10 to D12), works
(D14), and a grade only if he unparks who judges (D19 to D21).

---

## 7. The open decisions, and the order they depend on

This is the last main section on purpose (section 8 only lists sources): it is what goes to him,
one question at a time.

### 7.1 The decisions

Each: the question in plain words; why it is open (refs); the options; my pick [mine]; what can
answer it (only he; a measurement first; a worked case); what it waits on.

**D1. Does the one rule still stand after "rules do not exist"?** (X1) Open since C09; the agent's
narrow reading at C10 was never confirmed. Options: stands; gone; (C09 as no fixed law at all,
which F4 rules out). Pick [mine]: stands. Only he. Waits on: nothing.

**D2. What does the one rule register?** (X2, X3; asked at C56, unanswered) Options: (a) literal,
discarding non-flipping steps; (b) literal on the record, with drafts outside it; (c) folder moves
only; and, inside (a) and (b), per event or per expression. Pick [mine]: (b), per expression.
Measurement first: the share of steps that would register as a function of how often a tag flips
(section 6.2). Waits on D1.

**D3. Where are tag changes kept, and is that tracked?** (X26, X27) Options: (a) the delta in each
commit message, the ledger an ignored view built from history; (b) a tracked append-only log file;
(c) an ignored ledger only; (d) tags written inside each expression's folder (against C04 if
"nothing in the folders" covers expression folders). Pick [mine]: (a). Only he (it touches "git
ignored or whatever" and "treated the same as wills words"). Waits on D2.

**D4. When does an expression register, and is there an entry command?** (X3, X17, X21) Options:
at birth with no tags; at its first tag; with or without a quick command. Also: are sessions that
continue another's work new expressions? Pick [mine]: at its first tag, no command, every
human-started session is a new expression. Only he. Waits on D2, D3.

**D5. The id scheme.** (README Open) Options: opaque random id; an id derived from the first session
(marks origin); a readable name. His earlier asks to be cited "by a semantic label not a number"
(W0089, pre-v4) and his trouble with hashes he cannot place (W1849, W1851) bear on readability.
Pick [mine]: opaque id, with a plain one-line label in the ledger view. Only he. Waits on nothing;
needed before the first build.

**D6. Can a tag be lost?** (X12, X33) Options: yes, by a later simulation; no, once earned. Pick
[mine]: yes ("earned, kept, adjudicated", K19; "die out", K38). Only he. Waits on nothing.

**D7. The placement map.** (X29, X14, X16) Options: P-seq, P-unlock, P-hold (with the worked cases
in X29). Pick [mine]: P-unlock. Measurement first: how often each map moves expressions back,
given a loss rate (section 6.2). Waits on D6.

**D8. What is "THIS system", and "the system itself" that tags are simulated against?** (X18, X19,
X30; asked at C12, unanswered) Options: the basis (system/) alone; the basis plus every registered
expression. Pick [mine]: the basis plus every registered expression, with the basis holding what
stays fixed while steps run. Only he. Waits on nothing; needed before any system-facing test.

**D9. Each tag's test, one tag at a time.** (X11, X19, X20; F2, F14; README Open) Twelve questions,
asked in this order: the germs/ tags first, because F2 says first tags can only come from
simulation within one unit (`heritable` first, as "the first tag"; then `irreducible`, whose TAGS
meaning already says "It is found by simulation within the expression"; then `teleonomic`, with
his choice between Pittendrigh's and Mayr's sense, still unsaid); then the conceptual/, formal/
and foundational/ tags, `coaxial` with the history question of F14, `chiral` after D8. For each:
what simulation decides it, at which level, against what, and whether two tags may be decided
together. No pick on criteria: they are his, by his naming route. Worked case first: one real
session run against the proposed test. Waits on D4, D6, D8.

**D10. What one meeting changes.** (X5, X6, X13, X25; README Open) Options for content: each side
rewrites itself from the other's stripped content; nothing passes, each only re-reads itself; a
named part passes. Options for which part: the receiver chooses; a fixed procedure picks it (no
source offers one, RS "crossing"). Pick [mine]: each rewrites itself, the receiver chooses, tags
re-tested on both, no step final. Only he. Waits on D2, D9.

**D11. Who carries out a meeting, and is the human in it?** (X5, X24; F5, F16; asked at C50: "i
really am not sure") Options: each side's own agent; something neutral; one side's agent (excluded
for rewriting by F5); with each rewrite by the full dyad or by its LLM half. Pick [mine]: a neutral
harness for draw, stripping, tests and record; each side's LLM half for its own rewrite; the human
at session starts only. Only he. Waits on D10.

**D12. When meetings happen, and who meets whom.** (X13, X14, X15, X37; F6, F7, F9) Options for when:
on each arrival; on invocation; continuously. For the draw: uniform over eligible pairs; a uniform
expression then a neighbour; a uniform tag then two of its holders; weighted by overlap. One at a
time or several. Pick [mine]: on invocation, uniform over eligible pairs, one at a time. Measurement
first: how fast contents converge with and without arrivals, for each draw (section 6.2). Waits on
D11.

**D13. What "die out" is.** (K38) Options: an expression holding no tags meets no one and stays on
disk; it is removed; something else he meant in the lost stretch. Pick [mine]: the first. Only he.
Waits on D6.

**D14. What a work is and how it forms.** (X22, X30, X31; F11, F15; asked at C10, unanswered)
Sub-questions: is a work an expression; who configures one, when, from which expressions; does it
hold references (pinned to a content hash, or following the expression as it changes); does it
carry tags; how does it register under the one rule. Pick [mine]: a non-single expression of the one
type, made by a session from expressions holding foundational/'s set, holding pinned references
and the configuration, carrying tags of its own and registering at its first tag. Only he. Waits on
D2, D7, D8.

**D15. Where the machinery lives.** (X31) Options: works/; system/; outside obelisk-v4. Pick
[mine]: outside, until he places it. Only he. Waits on D14. Needed before the first build in v4.

**D16. What system/ holds.** (F11; K27: "there's a lot more to settle on these last two folders")
Options: nothing yet; the fixed things every step is read against (the tag directory, the tests,
the placement map, any standard of his); the ideas he voiced (his words, prior art, the ledger,
tools, `.agents`). Pick [mine]: the fixed things only. Only he. Waits on D3, D8, D14, D15.

**D17. His words, prior art, the open fifth folder, run logs.** (X26, X28; K42, K43, K44) Options:
outside the tracked repository; inside system/. Pick [mine]: outside, never edited; prior art
becomes live only if a grade uses it (D21). Only he. Waits on D16.

**D18. milieu/.** (X32) Options: no folder, the milieu is the meeting graph; a folder for run
records; system/. Pick [mine]: no folder. Only he. Waits on D11.

**D19. What the whole is for.** (X35, X36, X38; T49; C53's "product") He deferred it ("idk", C07;
"not taking questions just yet", T50) and set mechanics first (T01). No pick: his. It decides what
the tests reward, whether there is a grade, and what works/ produces (2.11). Waits on nothing; asked
here because the mechanics before it do not need it.

**D20. The operator.** (X7, X24, X37; L10) Options: one standard for the whole system, fixed in the
basis, changed rarely and on the record; a target posed at each meeting; none. Pick [mine]: one
standard or none, never per item, because per item is the gate he removed (K20). Only he. Waits on
D19.

**D21. A grade for each meeting.** (X8, X9, X10; L9) Sub-questions: is there one; what is predicted;
from where; when it comes due; how scored; what a grade changes. Pick [mine]: none until he unparks
who judges (K39); if added, no new mechanism: the grade is `test_chiral` (X8), reading a pinned
model conditioned on the expression's own content, scored by raw log score against an outcome
neither expression contains, each target used once (X10), against a standard set once from outside
(D20). Waits on D10, D9, D19, D20.

**D22. Colorization: before or after configuring into a work?** (L17) Options: before; after; both
(T49 states both senses). No pick. Waits on D14, D16, D19.

**D23. One fork or two** (formal/ to foundational/, and system/ to works/). (X34) No pick. Waits on
D19.

**D24. Remotes, and PR and issue events.** (X4) Options: none for now, commits are the events; a
remote, with the same check on every PR and issue event. Pick [mine]: none for now. Only he. Waits
on D2; can be asked any time after.

### 7.2 The dependency graph

Edges read "must be answered before".

```
D1 -> D2
D2 -> D3, D4, D10, D14, D24
D3 -> D4, D16
D4 -> D9
D6 -> D7, D9, D13
D7 -> D14
D8 -> D9, D14, D16
D9 -> D10, D21
D10 -> D11, D21
D11 -> D12, D18
D14 -> D15, D16, D22
D15 -> D16
D16 -> D17, D22
D19 -> D20, D21, D22, D23
D20 -> D21
D5  (no edges; needed before the first build)
Roots: D1, D5, D6, D8, D19
```

```mermaid
graph TD
  D1[D1 rule stands?] --> D2[D2 what registers]
  D2 --> D3[D3 where tag changes are kept]
  D2 --> D4[D4 when an expression registers]
  D2 --> D10[D10 what a meeting changes]
  D2 --> D14[D14 what a work is]
  D2 --> D24[D24 remotes]
  D3 --> D4
  D3 --> D16[D16 what system/ holds]
  D4 --> D9[D9 each tag's test]
  D6[D6 can a tag be lost] --> D7[D7 placement map]
  D6 --> D9
  D6 --> D13[D13 die out]
  D7 --> D14
  D8[D8 THIS system] --> D9
  D8 --> D14
  D8 --> D16
  D9 --> D10
  D9 --> D21[D21 grading]
  D10 --> D11[D11 who carries out a meeting]
  D10 --> D21
  D11 --> D12[D12 when and who meets whom]
  D11 --> D18[D18 milieu]
  D14 --> D15[D15 where machinery lives]
  D14 --> D16
  D14 --> D22[D22 colorization]
  D15 --> D16
  D16 --> D17[D17 his words, prior art]
  D16 --> D22
  D19[D19 what the whole is for] --> D20[D20 operator]
  D19 --> D21
  D19 --> D22
  D19 --> D23[D23 one fork or two]
  D20 --> D21
  D5[D5 ids]
```

What unfreezes M0 (2.0): D1, D2, D3, D4 make a first registration possible; D9's first sub-question
(`heritable`'s test) makes a first tag possible. Nothing about meetings, works, grading or purpose is
needed before an expression can exist and the next agent can know it exists (K1).

### 7.3 The order to put them, one at a time

1. D1, 2. D2 (after the stall measurement), 3. D3, 4. D4, 5. D5, 6. D6, 7. D7 (after the churn
measurement), 8. D8, 9. D9 (twelve questions, germs/ first, `heritable` first), 10. D10, 11. D11,
12. D12 (after the convergence measurement), 13. D13, 14. D14, 15. D15, 16. D16, 17. D17, 18. D18,
19. D19, 20. D20, 21. D21, 22. D22, 23. D23; D24 whenever he wants after D2.

The first question, as it would be put to him:

> "rules do not exist" (C09) and "that's the only rule" (turn 27; "i only remember ever saying
> there is one rule", W2902) are both in obelisk-v4's README. Does "rules do not exist" leave the
> one rule standing? My pick is yes: C09 answered whether items rule or are superseded, and the
> Markov process you asked for later the same day needs one fixed law of the step, so a reading of
> C09 that removes all rules would also remove that.

---

## 8. Sources behind the (R) marks

Each with what it was used for and whether its hypotheses hold here. Most were read by the research
lanes of this pass; their notes are cited, and RS sorts them by strength.

- **Population protocols.** Aspnes and Ruppert 2009, §1.10 ("a population protocol can be modelled
  as a Markov chain in a straightforward way"; single-agent steps in Markov population processes);
  Angluin, Aspnes, Diamadi, Fischer, Peralta 2006, §8 (interactions that change the population size,
  open); via `C2-pairwise-markov.md`. Doty et al., FOCS 2021 (protocol P = (Λ, δ); "an implicit null
  transition r1, r2 → r1, r2 in which the agents interact but do not change state"); Berenbrink,
  Giakkoupis, Kling, STOC 2020 (a random scheduler matching agents in pairs); both read in this pass
  through a paper search. Hypotheses: finite state sets, a fixed population. They hold for the form
  of the chain (pairs, steps, null steps), not for text contents or a growing population.
- **The tag gate as a graph.** Random intersection graphs (Frieze and Karoński §10.1: vertices
  adjacent iff their sets meet) and the exact arithmetic for twelve tags, `C3-tag-graph.md` §I.5 to
  §I.7. The clique and independence facts hold for any tag assignment; the probabilities assume
  random sets, which real tags are not.
- **Tags in the literature.** Riolo, Cohen, Axelrod 2001 (tags decide who interacts), via G4 and C43;
  Axelrod's culture model and drift, via Castellano, Fortunato, Loreto (`C2` §12): interaction needs a
  shared feature, interaction makes the pair alike, finite systems absorb, drift prevents it. Analog
  only: discrete features, copying of traits.
- **Absorption and inflow.** Voter model (Levin, Peres, Wilmer Ex. 22.3), Moran process, replicator
  ("non-innovative"), Schlag 1996 §9, Schaefer et al. 2012 Thm 1 (strictly positive mixing), via RS
  "change". Fixed populations, finite types: analog.
- **Strict acceptance.** Soros, Cheney, Stanley 2016 (stagnation at both extremes of strictness), via
  C5 and RS; Wolfram 2024 (accept "longer or equal"; neutral mutations matter), X2-checked; Levin 2023
  (hidden variation), via G5. None tests a filter on tag changes (RS "rule").
- **Minimal criteria.** Lehman and Stanley 2010; Brant and Stanley 2017 and 2020 (minimal criterion
  coevolution): selection by passing a fixed criterion rather than by ranking. Known to me here only
  through a secondary account (the related-work section of an ICLR 2026 paper found in this pass);
  the primary papers were not read. Bears on X11: tests that decide attributes without ranking one
  unit against another.
- **Carrier of a meeting.** Darwin Gödel Machine App. H (objective hacking when checks were within
  reach; X2-checked); OMNI-EPIC §3.6; via RS "carrier".
- **Replay and order.** Fowler 2005 (event sourcing; version control as its example; external
  responses must be remembered); Schneider 1990 (replicas agree under deterministic commands and one
  order); vendor statements that model outputs are not deterministic; git's object model (trees carry
  no origin, commits do; run locally); all via `C4-repository-substrate.md` Part I.
- **Scoring, if a grade is ever added.** Gneiting and Raftery 2007 (§3, §4.1 log score strictly
  proper; §2.3 skill scores "generally improper"), Bernardo 1979, Delétang et al. 2023, Grünwald 2004;
  via P1, P4 and RS "grading" (verified V1, V2). Treating an expression as a forecaster has no source
  (P4).
- **Targets.** Dwork et al. 2015, Blum and Hardt 2015 (reuse leaks), ForecastBench, Lazaridou et al.
  2021, Perdomo et al. 2020 (performative prediction), Mellers et al. 2015; via P1, P2, P4 and RS
  "target".
- **Costs.** SWE-agent (Yang et al. 2024), OpenHands (Wang et al. 2025), via C4 §7.
