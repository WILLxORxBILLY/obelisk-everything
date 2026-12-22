# D5. v4 end to end, grounded in philosophical science

Design lane D5 of the end-to-end pass, written 2026-12-01 UTC. The request behind the pass: «this
is still insufficient. take it end to end. read literally every single thing i've written about my
vision for the v4 repo. launch swarms of dozens of agents. spare zero tokens. take it end to end
and figure out how it will all work together» (C57). This lane's angle is the grounding he named:
«you need to actually get back to philosophical science here that's the best grounding. the
Levin's and Deacons and Hoffmans of the world. the computational biologists. the Wolframs. and
then the plato and aristotlean understandings. as well as the von neumann and shannon
interpretations of this. like we should always kind of be thinking along these lines» (C10; the
hedge «always kind of» is his). He also said, of the design of a meeting, «THIS IS FUCKING
COMPUTERSCIENCE» (C55). So every mechanism below is stated as computer science (objects, state,
inputs, outputs, transition, executor, timing, cost, log), and the philosophical science says
what each mechanism means, what bears on it, and what it forces.

This is one lane's design. Nothing in it is settled unless marked (W). Nothing here is in
obelisk-v4.

## How to read this

- **(W)** his settled words, with ref. When he said yes to an agent's wording it is written
  "put to him: “…”; Will: «…»", and the wording is the agent's.
- **(L)** his lean, hedges kept.
- **(R)** a source, with where it says it, and one of three grades:
  **S** structural: the mathematics or the logic carries over, and its hypotheses hold or plausibly
  hold here; **P** partly structural: it carries, but a named hypothesis fails or is unchecked here;
  **A** analogy: the shape only.
- **(M)** mine. Every design choice not his is (M).
- Refs. T01–T52: his turns in session 536517ec (2026-11-26). C01–C57: his turns in session
  032cd83c (2026-11-27 to 2026-12-01). "turn N": a capsule turn of 2026-11-25. W####: ids in the
  archive of his words. "report": obelisk-v3 `reports/expression-architecture.md`, the only
  surviving copy of words from the lost stretch of 2026-11-25. "05:28": his queued message of
  2026-11-27 05:28:29 UTC.
- Lane notes are cited by file and section: under `research_notes/expression-architecture/`,
  `game-simulations/` (RS, G2, G4, G5, H2, M2, P3, Q2, S2, C4, SPEC) and `tags-cross-relation/`
  (F, B, M, SYNTHESIS). Quotations taken from lane notes were machine-checked by those lanes; I
  did not re-read those primaries. Quotations from my own new reading are marked "read this pass".
- His words are in «», agents' and sources' words in “”.
- No meaning from the v3 model is used. Where a source uses a word v3 also uses (field, cell,
  agent, state), the source's sense is meant.

---

## 0. What was read, and what was done

**His words.** Read in full: the grounding ledger. Read in full the v4-era sections (2026-11-25
onward) of the meetings and unit ledgers, the 2026-11-27 section of the system-works ledger, and
the turn-27 to C07 entries of the purpose ledger. The other twenty ledgers I read through the
digests supplied with the task (settled, leans, rejected, open, tensions); where I cite one of
their entries I cite the digest. obelisk-v4 as on disk: README.md, TAGS.md, and the six folder
READMEs (README.md and TAGS.md have uncommitted edits recording C43–C53).

**Research already done.** Read in full: RS-what-the-research-suggests, game-simulations
SYNTHESIS, SPEC-meeting-kernel, system-works-fork SYNTHESIS, tags-cross-relation SYNTHESIS, G5,
V2. Read by section: H2 (I.0–I.4, I.6, I.7, Part II), S2 (§1, §2.6–2.8, §5.6–5.7, §6.1–6.4),
M2 (§A, §B), Q2 (§4, §5b–5f, Part II), F (Counterparts, Relations, Against), B (Senses 6–7,
Counterparts, Relations, Against), G2 (M4–M6, the four senses of "deterministic", Over time,
Edges), P3 (§B the Fermi process, §E distillation and mutual learning), C4 (§1–6, formal pieces
F1–F13), germs.md (Round 2), and the heads of conceptual, formal, foundational, system and
works.md.

**New reading this pass**, for mechanisms the lanes had not read (only author names and generic
terms went to outside services; the paid scraping service was out of credits, so the built-in
fetcher was used):
- Aristotle, *Physics* II.3 (the four senses of cause), II.8 (nature acts for an end) and III.1
  (the kinds of change), Hardie and Gaye translation, MIT Classics Archive.
- Shannon, "Prediction and Entropy of Printed English", *Bell System Technical Journal* 30 (1951)
  50–64: abstract, §1, §3 (the prediction experiment, the identical twin), §4 (the ideal
  predictor). Copy at a UC Irvine course page; text extracted locally.
- Wolfram Physics Project, technical introduction §6.3 "Causal Invariance"; Wolfram,
  "Multicomputation: A Fourth Paradigm for Theoretical Science" (2021), sections named where cited.

---

## 1. The whole in one page

How it works together, as one life of one expression and one run of the whole. Each step names
its main grounding; §3 gives each step precisely.

1. **Birth.** A human writes a prompt and a session starts. That is an expression coming into
   being (W2823). The session is the body: its context dies when it ends. What it writes into the
   expression's folder is the germ line, what a later session can load (put to him at T08–T09;
   Weismann; von Neumann's description). The folder gets a permanent ID that is not its path
   (turn 55) and sits in `germs/` with no tags.
2. **Before any meeting.** With no tags it can meet no one: two expressions meet only when they
   share a tag (C45). It changes only by its own within-unit simulation (Fork 1, T02), which is
   where its first tags are tested (T13: «right now we are talking about within-expression
   simulation»). A capacity is known only by being exercised, and a capacity is not an activity
   (Aristotle, *Metaphysics* Θ 9 and Θ 3). So a tag records a capacity, not a status (T13).
3. **Who meets whom.** Once it holds a tag it may meet any expression that shares one. Meetings
   run in rounds. A round starts when a batch of new target items arrives from the operator's
   product domain (C53's «In via a targeted type of product»), and pairs expressions by a random
   maximal matching of the meeting graph. Meetings on disjoint pairs commute, so a round is well
   defined; meetings that share an expression would not (Schneider; Shapiro; Wolfram §6.3).
4. **The meeting.** Both expressions predict the same batch, which neither has seen, each on its
   own terms: a pinned scoring model conditioned on each one's own content gives a code length in
   bits. This is Shannon's 1951 prediction experiment, with his "identical twin" as the pinned
   model. Neither sees the other's content and nothing scores one against the other (T01). Since
   both are graded against the outcome and not against each other, both can do well: the meeting
   has a common aim (Aristotle, *Topics* VIII.11) and is not zero-sum, which is what «there is no
   conflict» (C08) can mean exactly.
5. **What crosses.** Where one predicted a chunk better by a margin, its prediction (not its text)
   may cross to the other. The chance of crossing is a Fermi function of the bit margin at an
   inverse temperature β (Traulsen, Nowak, Pacheco). The receiver's own agent rewrites the
   receiver's own content to hold what crossed in its own terms (C47; Levin's signal with no mark
   of origin; Deacon's constraint moving between substrates; Hinton's soft targets). A budget caps
   how much crosses, and a floor keeps the two distinct (Levin's "homogenous soup"; Fields'
   separability; mutual learning; Hoffman's fusion). They always stay two (C46).
6. **Tags change.** A meeting is an occasion on which capacities are exercised: “when the agent and
   the patient meet in the way appropriate to the potency in question, the one must act and the
   other be acted on” (Aristotle, Θ 5). The basis runs the tests for the capacities the step
   exercised and records each result with a pointer to the logged step. Tags change only through
   such tests (T13; 05:28 «earned, kept, adjudicated»), never by another expression's verdict (T01)
   and never by one person's say (turn 29).
7. **Placement.** Where an expression sits is a function of its tags (turn 55). When a tag change
   completes a folder's three-tag set, the folder is moved and its ID stays. So a folder move never
   happens without a tag change: read as folder moves, the one rule follows from placement by tags.
8. **Constructions.** A work is a configuration of expressions written by a session as an assembly
   description that refers to its constituents by ID (von Neumann's description; Hoffman's join,
   which keeps its parts). Single expressions never move into `works/` (C12). A work is graded as a
   whole on the product's targets, and binding to a use, his «colorization», happens there.
9. **The basis.** `system/` holds what every expression is read through and none can change: the
   step procedure, the copier, the controller (von Neumann's A, B, C), the pinned instrument
   (Shannon's twin), the target protocol, the tag directory and tests, the schedule, the log.
   Changes to it are operator events, versioned, never made per outcome.
10. **The operator.** He is the efficient cause of every expression (he writes the prompts), the
    final cause of the whole (the product the targets come from), and the author of the basis; he
    is never a gate on a tag or a meeting (Aristotle *Physics* II.3; turn 29; C52–C53).
11. **Over time.** The whole is a Markov chain on contents, driven from outside by births and target
    batches; its clock is the meeting counter. Without inflow, copying from the better ends in
    sameness (voter, Moran and Fermi processes have absorbing states); births and new targets are
    the inflow.
12. **What it is for.** Two Shannon measures on two streams: the bits a next session still lacks
    about what earlier sessions achieved (his reason for the redesign, turn 27 and item 11;
    Shannon's equivocation), and the bits the population saves on the product's stream (the
    product; Kelly's growth rate equals information rate, under Kelly's conditions).

---

## 2. The thinkers, and what of their work is used

| Thinker | Work used, where read | Used for | Grade |
|---|---|---|---|
| Levin | L22 "TAME" and L19 (M2 §A1–A2): gap-junction signals with "no metadata ... marking its origin", "false memory", gating, "homogenous soup", restricting flow; cognitive light cone (S2 §2.6); competency masking, Shreesha and Levin 2023 (G5 §5; X2-25); hidden variation (G5 §5); Platonic space 2025 (S2 §6.4) | what crosses; distinctness; gating; order of grade and repair; dormancy | A for biology; P for masking (simulation logic) |
| Deacon | constraint and regulation, 2014; information as constraint moving between substrates, 2021 (G5 §6); absential and constraint "what is not there but could have been", and "Natural selection could not have produced the conditions that made natural selection possible" (S2 §2.7–2.8); index on "correlational affordance", sign type set by the interpreter (B) | what a grade measures; what crosses; why the basis is supplied; tags as indices; works as reciprocal constraint | P (Shannon's own word "constraint" makes the bridge); A elsewhere |
| Hoffman, Prakash, Fields | conscious agents as Markovian kernels; combination and fusion (H2 I.1–I.3); fitness-beats-truth and its exception (H2 I.2, I.4); Fields and Glazebrook 2024, each side scores its own prediction error on a boundary that belongs to neither (H2 I.6); separability needs a weak interaction (F-comp) | the kernel's formal type; who carries a meeting; why the grade must be proper; why crossing must be bounded | S for Markov kernels; P for FBT and FEP games |
| Wolfram | evolution model, accept if "longer or equal", neutral steps (G5 §7); ruliad, observers, equivalencing (S2 §6.1); multiway systems and causal invariance (read this pass) | schedules and order; neutral change and the one rule; irreducibility (must run to know) | S for commutation of disjoint steps; P elsewhere |
| Plato | *Theaetetus* 150b–c, 210b; *Republic* 534b–c, 352e; *Sophist* 247d–e (G5 §4; S2 §5.7; F) | germs as possible wind-eggs; testing by reality; function of a work; being as power to affect | A |
| Aristotle | *Metaphysics* Θ 1, 3, 5, 8, 9 (S2 §5.6); *Categories* 5, *Poetics* 8, *Met.* V.26, *Post. An.* I.2, II.19 (F, G5); *Topics* VIII.5, VIII.11 (G5); *Physics* II.3, II.8 (read this pass) | tags as capacities, not statuses; meetings as occasions of exercise; test of a part; identity through change; the operator's place among the four causes; non-zero-sum meetings | S in logic for potency and actuality; A for the causes |
| von Neumann | 1928 games paper; *Theory of Games* §6.1; 1927 footnote on memory; *Self-Reproducing Automata* (V2 §1–2, §4, §7) | description and constructor; what the basis holds; independence of predictions; chance entering by itself | S in logic for description and constructor; P for games |
| Shannon | 1948 (meaning set aside; H; equivocation, V2 §4); 1949 secrecy (V2 §5); 1951 prediction (read this pass); with Kelly 1956, Szilard, Landauer, Bennett (G2 M4–M6; V2 §6) | the grade; the identical twin; redundancy as constraint; item 11 as equivocation; the bit and thermodynamics | S for code length and the twin; P for Kelly; A for heat |
| Philosophers of science and biology (in the lanes) | Campbell's vicarious selection, Popper, Peirce (S2 §1.1–1.2; G5 §3); Lloyd's four questions, Hull, Lewontin (G5 §2) | within-unit simulation; target independence; "unit of war" | S in logic for Lloyd's split; A elsewhere |

---

## 3. The components

Each component gives: his words; the definition; the grounding; what the grounding forces; forks
(full list in §6) and conflicts (full list in §5).

**Global notation (M).**
- Θ: the twelve tags. Columns: G = {irreducible, heritable, teleonomic}; C = {coherent,
  falsifiable, indexable}; Fo = {parameterizable, corrigible, localizable}; Fd = {covariant,
  coaxial, chiral} (TAGS.md lines 31–35, W for the words).
- E_k: the expressions after step k. For e in E_k: id(e) a permanent ID; c_e a git tree hash of
  its folder (its content); τ_e ⊆ Θ its tags; π(e) its folder.
- ℳ: a pinned scoring model (open weights, recorded by weights hash, tokenizer and runtime). For
  text y and context c, L(y | c) = −Σ_t log₂ P_ℳ(y_t | c, y_<t), in bits; L(y) the same with an
  empty context. Scoring uses forward passes only, never sampling.
- B: the basis, the contents of `system/` (§3.15).
- S = (x_1, x_2, …): the target stream; x_r is the batch that starts round r.
- Λ: the append-only log, one entry per event; R_k: the register, a view of Λ (id ↦ path, τ,
  evidence pointers).
- d(c, c′): an information distance between contents, for example
  d = [L(c | c′) + L(c′ | c)] / [L(c) + L(c′)], computed with ℳ.

### 3.1 The unit: description, capacities, activity

**His words.** (W) «expression is the unit of activation in the system … expression is the word for
the unit that generalizes» (W2822). (W) «there is only one type of expression» (T01). (W) «there
are only expressions and attributive tags» (C09). (W) «"state" to my mind only applies when there
is a substrate and activation. if the unit is expression then state is confined to literally what
that expression expresses» (C48). (W) «tags are not a timely status. they are fundamental» (T13).

**Definition (M).** An expression has three aspects, kept apart:
1. its **description**, c_e, the files in its folder, quiescent between sessions;
2. its **capacities**, τ_e, the tags it has earned;
3. its **activity**, a running session or sub-session that reads c_e and acts.
"State", in his sense, exists only during activity: an active expression's state is what it
expresses, c_e as read in that session. Between activities an expression has a description and
capacities, and no state.

**Grounding.**
- (R, S in logic) Aristotle, *Metaphysics* Θ 3: against the Megarians, who say “a thing 'can' act
  only when it is acting”, Aristotle concludes “evidently potency and actuality are different”: a
  thing “may be capable of walking and yet not walk” (1047a20–24; S2 §5.6). A tag is a capacity
  (dunamis); activation is its exercise (energeia). Reading a capacity as an activity is the
  Megarian error, and it is exactly what he refused in `activated`: «"activated" is thus fake»
  (T13). His W2822 «unit of activation» and his T13 refusal then do not conflict: the expression
  is what gets activated; its tags are what it can do whether or not it is active.
- (R, S in logic) von Neumann: the description is “quasi-quiescent” while the original is, in the
  lane's words, live and reactive (*Self-Reproducing Automata* Part II §1.6.3.1, V2 §7). The folder is the description;
  the session is the constructor reading it.
- (R, S) Hoffman, Prakash, Prentner 2023: a conscious agent is a 6-tuple with Markovian kernels
  P, D, A (perception, decision, action) (H2 I.1). The formal type of "unit with a state that
  changes by a kernel" is a Markov kernel on a state space; here the state space is the space of
  contents.

**What it forces.** Aristotle forces the three-way split above; without it, "activation", "state"
and "tags are not a timely status" read as contradictions (see the unit ledger's tension on
activation). von Neumann forces that the thing kept is a description, so what is heritable is
only what is written down (§3.2).

### 3.2 Birth: a session becomes an expression

**His words.** (W) «there is one agent per expression … the expression's agent is the dyadic
evolution of the expression. the dyad is human-LLM. so effectively each expression starts out with
a new session. every session started gets this treatment. the presupposition is that fundamentally
it will always start with a human writing a prompt for an LLM call and then everything snowballs
from there» (W2823). (W) a subagent is «the within unit simulation» (report, Fork 1; T02 «fork 1 is
right.»). (W) put to him at T08: “In computation the body is the running session: its context dies
when it ends. The germ line is what a later session can load.” and “Is the first tag the mark that
something from the session became heritable?”; Will: «yes, now we're talkin. the first tag is a
sense of computational heritability.» (T09). (W) a permanent ID that is not the path (turn 55,
«agree with 1 and 2»).

**Definition (M).**
- *Trigger:* a session begun by a human prompt in the repository. A session whose prompt an LLM
  wrote (a subagent, a delegated run) is not a birth; it is within-unit simulation of the
  expression that launched it (Fork 1).
- *Executor:* the session itself (the dyad), then a birth procedure in the basis.
- *Transition:* create folder `germs/<slug>/`; assign id(e) (scheme open, §6 F15); write the
  session's heritable content into the folder before the session ends; τ_e := ∅; π(e) := germs.
- *Output:* a new expression with c_e and no tags.
- *Log:* Λ ← (birth, k, id(e), c_e, the prompt's hash, the session's transcript reference, model
  id). The transcript is the body's record and stays outside the folder.
- *Cost:* one ordinary session; the birth procedure is a commit.

**Grounding.**
- (R, A for the biology; S for the computing fact) Weismann's germ-line doctrine, as the biology lane
  states it: “Hereditary information passes from germ cells to body cells only; what happens to the
  body is not passed on” (B, Counterparts, from encyclopedia entries). The computing fact under it is exact: a session's context dies unless
  written to the folder. This is the route he set: «interrogate the biological meaning of germ and
  bridge it to computation» (T08).
- (R, S in logic) von Neumann's construction: a constructor A builds X from a description φ(X); a
  copier B copies descriptions; a controller C runs them; “it is simpler to build from a
  description than to copy an object” (V2 §7). A later session does not copy the earlier session;
  it reads the folder and constructs.
- (R, A) Aristotle Θ 8: “from the potentially existing the actually existing is always produced by
  an actually existing thing” (1049b24–25; S2 §5.6). Every expression has an actual efficient
  cause: the human prompt. There is no spontaneous birth, which matches W2823's last sentence and
  Fork 1.
- (R, A) Plato, *Theaetetus* 150b–c, in the lane's paraphrase: Socrates' midwifery can test whether a
  young mind is bearing a mere image or a genuine offspring, and he himself bears nothing (G5 §4); at
  210b every offspring is a wind-egg and the gain is not thinking one knows what one does not. His T06: «no there are
  sessions that don't reach an idea ever. more fundamental». A birth may be a wind-egg; nothing is
  deleted for being one.

**What it forces.** Weismann and von Neumann together force the point the whole design
rests on: *only what is written into the folder exists for the system*. His founding complaint was
that good work is done and «invariably the next agent i talk to doesn't even know it exists» (turn
27); in this grounding that is soma dying without germ-line transmission, and the cure is a test at
the end of every session (heritable, §3.4). Aristotle forces that births have a human efficient
cause, which settles which sessions count.

**Fork:** whether every session that writes nothing heritable still leaves a germ (it does, with no
tags, as a wind-egg) or leaves only its transcript (§6 F16). **Conflict:** §5 item 19.

### 3.3 What an expression is on disk

**His words.** (W) «one for each "thing"» and a flat layout (turn 37). (W) «nothing in the folders
should say anything about the tags. there should be one repo-wide directory for what the tags are
and what they mean and what certain assortments of tags permit for an expression folder's
placement» (C04). (W) a ledger, put to him: “One ledger file in the repo, with one line per thing:
its tags and where it lives”; Will: «absolutely yes 100%. i want this to also be git ignored or
whatever and be treated the same as wills words.» (turn 29). (W) «tags get a folder»: «absolutely
not» (W2895).

**Definition (M).**
- The expression's folder holds only its content: what it expresses. No tag names, no evidence, no
  origin notes, nothing about other expressions.
- Its tags live in the register R, one line per expression: id, current path, τ, and for each tag a
  pointer to the log entries whose tests earned it. R is a view computed from the log Λ, so it can
  be gitignored and rebuilt (his «git ignored or whatever»), and the log is append-only (his
  «treated the same as wills words», which he said should «never ever be edited», turn 40).
- The log Λ is the system of record: every birth, within-unit test, meeting, crossing, retag, move,
  work event and basis change, in order. It lives on its own ref (for example `refs/log`), outside
  the folders and outside the shared tree, so that appending to it is not a change to any
  expression (§3.13).
- Content identity: c_e is a git tree hash, a function of the files' names, modes and bytes only,
  with no author, time or parent (C4 §1.1–1.2 and its local demonstration §1.6).

**Grounding.**
- (R, P) Peirce's index: a sign that works through an “existential or physical connection” with its
  object (F, Counterparts); Deacon's index rests on “correlational affordance” (B). Penn and
  Számadó: index signals are reliable “not because of their cost” but by a causal tie between mark
  and property (G4). A tag is an index of a capacity only if it is tied by a pointer to the test
  that showed the capacity. A tag written by hand with no such tie is a bare label that can drift
  from the content.
- (R, S) Fowler, event sourcing: “all changes to application state are stored as a sequence of
  events”, with “Complete Rebuild” from the log; version control as the common example (C4 §2).
  The register as a rebuildable view of an append-only log is this pattern.
- (R, S) git content addressing (C4 §1): the tree carries no origin; the commit does.

**What it forces.** Deacon and Peirce force evidence pointers: a tag that cannot point to its test
is not an index. Event sourcing forces the split between record (log, never edited) and view
(register, rebuildable), which lets turn 29's gitignored ledger and turn 40's never-edited words
both stand.

**Forks:** where the log lives (§6 F11); whether the register is committed (§6 F10). **Conflicts:**
§5 items 14–15.

### 3.4 Tags: what they are, how they are earned, kept and adjudicated

**His words.** (W) «tags are not a timely status. they are fundamental. the changing nature of them
within a system only has to do with simulating them against the system itself, that is simulation
on both levels» (T13). (W) «this is how tags will be earned, kept, adjudicated, etc.» through game
theoretical simulations (05:28). (W) «expressions don't impose their adjudication on other
expressions» (T01). (W) «we're still describing attributes of a singular expression, not a
configuration of multiple» (T45). (W) two or three tags per folder, and one tag alone moves nothing
(T04, T11). (W) «can always come back to the tags and make change» (C34). (L) «the winner should
maybe get a tag, or maybe be able to acquire certain constituent parts of the loser, idk. Maybe
both/neither. Idk» (C36). Open: «Every tag's criterion and test» (v4 README).

**Definition (M).** A tag is a recorded capacity. It changes only through an **actualization
test**: a procedure in the basis that puts the expression in a situation where the capacity is
exercised and checks the result. Three kinds of occasion:
- *within-unit* (the expression's own simulation: ablation and perturbation of its own content);
- *meeting* (a scored prediction, a loss, a repair);
- *history* (a property of a run of its revisions, read from the log).

Each test returns pass or fail with an evidence pointer into Λ. On pass the tag is added. Whether a
later failure removes a tag is a fork (§6 F8). No expression runs a test on another, and no person
sets a tag.

**The twelve tests (M, each a candidate; his criteria are not given).** Each uses only L under ℳ
and the content's parts. parts(c) is a fixed sectioning of c (files or headings). θ, ε are
thresholds in bits, held in the basis.

| Tag | Occasion | Test (pass if) | Grounding | Grade |
|---|---|---|---|---|
| heritable | end of birth session; any later load | the folder lets a later reader recover what the session concluded: L(o \| c_e) ≤ L(o) − θ_H, with o the conclusions in the session's transcript | Weismann (B); Shannon 1951 §3: the identical twin recovers the original from the reduced text, so recoverability is what transmission means; T08–T09 put to him | S |
| irreducible | within-unit | every part carries bits the rest lacks: for every s in parts(c_e), L(s \| c_e∖s) ≥ ε_I | Aristotle: if a part is “displaced or removed” the whole is disjointed, and what makes no difference by presence or absence is not a part (*Poetics* 8; *Met.* V.26; F); his Fork 1 «traversing counterfactuals ... where an internal truth may/may not be preserved» | S in logic |
| teleonomic | within-unit, under perturbation | the content states an end a; after a perturbation of a part, its own agent's revision restores it: L(a \| c_revised) ≤ L(a \| c_perturbed) − ε_T | Pittendrigh's teleonomy, end-directed with no final causes; the cybernetic definition, purpose as behaviour “controlled by feed-back” (F) | A; sense open (Pittendrigh or Mayr) |
| coherent | within-unit | every part is partly predictable from the rest: for every s, L(s \| c_e∖s) ≤ L(s) − ε_C | Ewing and Bradley, coherence as mutual support (F) | S in logic |
| falsifiable | meeting | on some scored batch its content made a difference the outcome checked: \|L(x \| c_e) − L(x)\| ≥ θ_F | Popper: a theory is falsifiable by the basic statements it forbids (F; G5 §3); T22 «it says nothing of which system» | S in logic |
| indexable | meeting | on some batch from some stream it carries real information: L(x \| c_e) ≤ L(x) − θ_X | Peirce's index by correlation, contiguity, containment or causation, one of which (correlation) code length measures (F; B); T38 «"this" should be "a"» | P |
| parameterizable | within-unit | it declares a fixed core k and slots v with ranges; two settings of v inside range change its predictions on a probe set while the core's own statements score the same | Lakatos, hard core and adjustable belt; Kaplan, fixed character and varying content (F) | S in logic |
| corrigible | loss, repair, later meeting | after a loss of at least θ on a batch, its own agent locates and revises the part whose removal most changed the loss; on a later batch the loss is gone; and it stays itself: d(c_after, c_before) ≤ δ_id | Aristotle, *Categories* 5: substance stays “numerically one and the same” while taking contraries, and a statement cannot (F); Lakatos; Duhem: a failed test does not say where the error is, so locating it is the hard part (F) | P (locating by ablation has no source: RS step 6) |
| localizable | within-unit and meeting | it predicts the same alone as beside its neighbours: \|L(x \| c_e) − L(x \| c_e, neighbours)\| ≤ ε_L | embryology's "specified": makes its normal fate when isolated in a neutral setting (B R19, a summary and memory source) | A |
| covariant | within-unit | under each change of frame g in a declared set (paraphrase, change of notation, change of units or scale), its predictions are unchanged: \|L(x \| g·c_e) − L(x \| c_e)\| ≤ ε_V | Goguen and Burstall, “truth is invariant under change of notation”, put to him at T38; Will: «it aligns with every intuition obelisk embodies», with «not saying this changes anything» | S in logic for a declared set of frames |
| coaxial | history | over its run of revisions, the gains on a fixed probe set never reverse and shrink toward a limit, at part level and whole level alike | identification in the limit, where “no bell tolls” (F relation 9); Lakatos's research programme with one core; Aristotle: some capacities “we must acquire by previous exercise” (Θ 5, 1047b33–34) | P (can never be known final at a finite stage) |
| chiral | against the basis | there is a declared mirror μ on contents such that tests 1–11 cannot tell c from μc, and THIS system's stream takes up one: L(x \| c_e) ≤ L(x \| μc_e) − θ_Ch | Kant: which hand can only be shown against a sample (F test (a)); biology: an unhanded receiver cannot tell the hands apart (B Against 6) | P; μ may not exist for text (tags SYNTHESIS seam 19) |

**How each verb of his maps (M).**
- *earned*: a test passes on an occasion.
- *kept*: the tag stays while its evidence stands. Since each expression may «mutate and evolve»
  (C46), a tag earned on content c may not hold for c′; which parts its evidence used is in the log, so a
  later change to those parts triggers a re-test.
- *adjudicated*: when two occasions disagree, more occasions are run. The tests adjudicate; no
  expression does (T01), and no person does (turn 29).
- *lost* is not his word. The tags-logic digest: “Whether a tag can be lost: his verbs are "earned,
  kept, adjudicated, etc."”; “lost” was the agents' word. Whether failure removes a tag is a fork.

**Grounding of the scheme.**
- (R, S in logic) Aristotle Θ 9: “the potentially existing constructions are discovered by being
  brought to actuality” (1051a21–33; S2 §5.6). A capacity is known only through its exercise, so a
  tag can only be earned through a test, which is his «simulating them against the system itself».
- (R, S in logic) Aristotle Θ 1: a passive potency is “in the thing acted on”: “that which is oily
  can be burnt” (1046a). Seven of the eight "-able" tags are passive potencies, each defined by an
  act something outside the expression does to it (inherit, falsify, index, parameterize, correct,
  locate) (F, Capacity words). Their tests therefore need a partner or a world: a meeting or a
  stream. `irreducible` is a power of resisting, `teleonomic` a nature, `coherent` a state of
  wholeness, `coaxial` a capacity got by exercise (F).
- (R, S in logic) Aristotle Θ 5 on acquired capacities, and Θ 3 on capacities not being
  activities: «earned» and «kept» (05:28) and «not a timely status» (T13) all hold of an acquired
  capacity, which is got through exercise and then persists unexercised.
- (R, S in logic) Popper: corroboration is a report of tests passed so far and predicts nothing
  about the next (G5 Against 3). So a test record is a record, and the tag is the capacity the
  record is evidence for.

**What it forces.** Aristotle forces three things the other groundings miss: a tag must be earned
by an actual exercise; the passive tags need a partner, so most tags can only be earned in
meetings, which ties the tag scheme to the meeting scheme; and «earned, kept» and «not a timely
status» are compatible once a tag is read as an acquired capacity. Shannon and Aristotle together
expose a real tension: in bits, `irreducible` asks each part to carry information the rest lacks,
and `coherent` asks each part to be predictable from the rest. Both hold only inside a band,
ε_I ≤ L(s | c∖s) ≤ L(s) − ε_C (F relation 1 sets Aristotle's unity against Ewing's coherence).

**Forks:** keeping and losing (§6 F8); Pittendrigh or Mayr (§6 F12). **Conflicts:** §5 items 2,
3, 12, 13, 20.

### 3.5 Within-unit simulation

**His words.** (W) «within units there is also simulation but that stays confined to to boundaries
of that unit's competencies. subagent would be this, the latter, the within unit simulation. think
of it as derivative logic in the formal sense. traversing counterfactuals with the internal goal of
fleshing out where an internal truth may/may not be preserved» (report, Fork 1; T02 «fork 1 is
right.»). (W) «simulation on both levels» (T13).

**Definition (M).**
- *Executor:* the expression's own agent, in a sub-session whose input is c_e and fixed
  instructions from the basis, and nothing else: no other folder, no log, no register.
- *Transition:* the agent may revise c_e (content change) and may request the basis's within-unit
  tests (irreducible, coherent, parameterizable, covariant, teleonomic). The tests are run by the
  basis, not by the agent, so the agent cannot alter its own grading.
- *When:* at birth; when the operator or the expression's human half opens a session on it; after
  every integration (§3.11).
- *Cost:* a sub-session for revision; S+1 forward passes for an ablation test over S parts.
- *Log:* the sub-session's input hash, output tree hash, model id, and each test's inputs and result.

**Grounding.**
- (R, S in logic) Campbell: shortcut processes “contain in their own operation a
  blind-variation-and-selective-retention process at some level”, “substituting for overt locomotor
  exploration or the life-and-death winnowing of organic evolution”; vicarious selectors “employ
  presumptive vicars for 'the environment', not the environment 'directly'” (S2 §1.1). This is two
  levels of selection, with the inner standing in for the outer.
- (R, A) Popper: inner controls make it possible “for our hypotheses to die in our stead” (S2 §1.2).
  A counterfactual removal inside the unit lets a part fail without the expression failing.
- (R, P) Shreesha and Levin: when cells can rearrange themselves before scoring, fitness gains go
  mostly to that competency, “not the structural genome”, which “settles at a sub-optimal level”
  (X2-25; G5 §5).
- (R, S in logic) Aristotle Θ 1: a potency is a source of change “in another thing or in the thing
  itself qua other” (1046a). The within-unit agent acts on its own expression as if from outside.
  He said «that agent can have self-duality» (W2823) once and did not define it; this is the
  nearest exact text I found (M).

**What it forces.** Levin's masking result forces an order inside every meeting: *grade first,
repair after*. If an expression's own agent revises it before it is scored on a batch, the score
measures the repair, not the content, and selection between expressions stops seeing what the
content is. Campbell forces that the inner level answers to the outer: the within-unit tests are
proxies, and a tag earned only within the unit (irreducible, coherent) says nothing yet about the
world.

### 3.6 Placement, and movement between the four folders

**His words.** (W) «the idea itself can move between conceptual formal and foundational. an idea
that is merely a concept need not remain a concept forever» (turn 54). (W) what decides the area:
«THE TAGS» (turn 55). (W) «the expressions as singular units never live anywhere besides the
folders from germs to foundational» (C12). (L) «so maybe this is the logic for each folder: 3 tags,
orthogonal, one of them having to do with sort of congruence or compatibility with the system»
(T17). (L) «ultimately the game is to collect all of the tags. in whatever order.» (turn 39; TAGS.md
notes it predates three tags per folder). (L) the matrix question: «if not overtly designed to be a
"one is a prerequisite for the next" ... each 3-tag permissions of folders are permissions unto
themselves» (C28, asked as a question). Earlier: «just starts as a germ and goes through each house
and process» (turn 37).

**Definition (M).**
- A placement function π: subsets of Θ → {germs, conceptual, formal, foundational}, held in the
  basis. Candidate P1 (his C28 question read literally): a folder's three tags are a permission;
  π(τ) is the rightmost folder whose column is wholly in τ; if none, `germs/`.
- *Transition:* after every change of τ_e, compute π(τ_e). If it differs from the current folder,
  `git mv` the folder; id(e) is unchanged.
- *Executor:* the basis, in the same step as the retag.
- *Cost:* nil. *Log:* (move, k, id, from, to, τ before, τ after).

**Grounding.**
- (R, S in logic) Aristotle, *Posterior Analytics* I.2: what is prior for us is nearer to sense,
  what is prior without qualification is further from it (F test (d), Agreement 3). Two orders: the
  order of work (germ, then concept, then formal, then foundational: turn 37) and the order of
  permission (each folder's set stands on its own: C28). This reads turn 37, turn 39 and C28 as
  statements about different orders, not as a contradiction (M).
- (R, A) Embryology: competence, then specified (has a fate, still reversible), then determined (own
  fixed direction); and a second, autonomous route where inherited material fixes fate from the
  first divisions, skipping the middle (B R19). Biology has both a ladder and a skip.
- (R, P) Lakatos and learning theory give the error row as a recognized ladder: refutable, then
  repairable, then settling in the limit, with each rung a looser kind of contact with error (F test
  (b)).

**What it forces.** With placement a function of tags, no folder move happens without a tag change,
so the one rule, read as folder moves, is automatic (§3.13). Embryology forces that "goes through
each house" is one route among two, so the placement function need not be a ladder.

**Fork:** P1 permissions, P2 two of three, P3 strict ladder (§6 F9). **Conflict:** §5 item 11.

### 3.7 The gate and the schedule: who meets whom, and when

**His words.** (W) put to him, from the tag literature: “a tag decides who interacts with whom; it is
not what is fought over”; Will: «ok yeah i can get behind this. tell me more» (C43), «… i just said
i could get behind the alternative» (C44). (W) «yes, share at least one» (C45). (L) «i think each
simulation should just (in the counterfactual sense) hold up the set of tags between the two and
make them each be a battlefront in a sense..» (C42; not withdrawn, backed away from at C43–C44).
(L) «i think we need a milieu or environment for this warfare to take place in no? what if we had a
new folder called milieu/ ?» (C41).

**Definition (M).**
- Meeting graph G_k: vertices E_k; an edge e–f iff τ_e ∩ τ_f ≠ ∅. An expression with no tags has no
  edges.
- *Trigger:* a target batch x_r arrives (§3.9).
- *Schedule:* draw a random maximal matching M_r of G_k with a seeded generator (seed = basis seed
  and r, logged). Each pair in M_r meets on x_r. Unmatched expressions sit out the round.
- *Executor:* the basis.
- *Cost:* a greedy maximal matching is linear in the number of edges (C4 F10, standard).
- *Log:* (round, r, the batch's hash, the seed, M_r).
- *Concurrency:* all meetings in M_r start from the same commit and write disjoint folders, so they
  commute and may run in parallel; a round is applied as one transaction (C4 F9–F11; git
  compare-and-swap).

**Grounding.**
- (R, S) Riolo, Cohen and Axelrod: a tag decides who interacts (G4, read in primary). The botryllid
  sea squirt: two colonies fuse if they share one allele at the gate (M2 §D, as put to him at C45).
  The graph is an intersection graph by definition (Frieze and Karoński §10.1, C3).
- (R, S) With twelve tags and random tag sets of size k, two expressions share one with probability
  0.08, 0.32, 0.62, 0.86, 0.97 for k = 1 to 5, and always for k ≥ 7 (C3; I rechecked the arithmetic,
  1 − C(12−k, k)/C(12, k)). As expressions «collect all of the tags», the gate stops selecting.
- (R, P) Crozier's paradox: recognition by marks needs many mark variants, and use for access erodes
  them: “The use of the mark destroys the mark” (G4); Riolo's tag groups are transient (X2).
- (R, A) Levin: gap junctions are gated, “transistors (voltage-gated current conductances)” (M2 §A1).
  A tag is a gate on a channel.
- (R, S for disjoint steps; P beyond) Wolfram: “whenever there's a system where a single state can
  be updated in multiple ways, one's led to a multiway system” (Multicomputation, "Multiway Systems
  and the Concept of the Multicomputation", read this pass). Causal invariance, “every pair of paths
  that diverge must reconverge”, holds only for some rules and “is fairly rare”, “perhaps 5%” of
  the simple rules counted (Wolfram Physics technical introduction §6.3, read this pass). Disjoint
  meetings commute by locality, which is Schneider's commuting-requests relaxation and Shapiro's
  Definition 2.6 (C4 §3, §5). Overlapping meetings do not commute in general; Hindersin and
  Traulsen show that swapping the order of birth and death in an update turns an amplifier of
  selection into a suppressor (X2-5).

**What it forces.** Wolfram forces the schedule to be a first-class, logged parameter: the multiway
graph of all possible schedules branches, and almost nothing guarantees the branches reconverge, so
"who met whom in what order" changes the result. Levin's gating, the sea squirt and the tag model
agree on the gate's job and say nothing about what happens across it; that is §3.8–3.11. Crozier
forces a measured warning: tag variety will erode under a share-one gate, and the gate's
selectivity should be watched (fraction of pairs eligible per round).

On **milieu/** (C41): in this design the place where two expressions meet is the board (§3.8), a
procedure in the basis with the juxtaposition as its transient state. A folder could hold the
board's working files for a step; it cannot hold the expressions (C12; the agent made this point at
C42 and he did not answer). Fork §6 F17.

On **"what is the unit of war?"** (C41): Lloyd showed that "the unit of selection" is four questions
(what interacts, what replicates, what benefits in the long run, what shows the adaptation), and
that debates went wrong where they were run together (G5 §2, S in logic). In this design (M): the
expression interacts; the prediction that crosses replicates (the giver keeps its copy, so it gains
a copy); works benefit, since the product uses them; tags show the adaptation.

**Forks:** schedule (§6 F18). **Conflicts:** §5 item 16.

### 3.8 The meeting: the kernel

**His words.** (W) put to him: “Is "this" the kernel: one meeting of two expressions is one step, and
what each expresses afterward depends only on that juxtaposition?”; Will: «yes» (C49), with
«importantly i want this to be treated like a markov process» (C47). (W) «if the unit is a kernel
where the two expressions meet and compete, the state is that juxtaposition so to speak» (C48). (W)
«Yes I would say that they always stay two. Which is not to say that each individual expression
doesn't mutate and evolve» (C46). (L) «as i think about it these are just instances of [expression]
v [expression] simulations. there is no conflict. there is no "resolution". there is only
evolutionary game theoretical simulations.» (C08). (L) «I really love the idea being prediction of
something else, something that is unbeknownst to either expression, and both expressions must
predict the thing on their own terms. This makes each simulation gradable so to speak» (C51). Open:
who carries it out, «i really am not sure» (C50).

**Definition (M).** For a pair (e, f) in M_r and batch x = x_r split into chunks x_1 … x_m:
1. *Board.* The basis opens a board for the pair: the juxtaposition (c_e, c_f, x), fixed at the
   start of the step.
2. *Predict, each on its own terms.* ℓ_{e,j} = L(x_j | c_e, x_<j) and ℓ_{f,j} = L(x_j | c_f, x_<j),
   forward passes of ℳ. Neither content sees the other; neither sees anything but its own folder
   and the batch so far.
3. *Grade* each against the outcome (§3.10).
4. *Compare* on the same batch only: per chunk, Δ_j = ℓ_{f,j} − ℓ_{e,j}.
5. *Cross* as §3.11 sets out.
6. *Integrate.* Each receiver's own agent rewrites its own content (§3.11).
7. *Test.* The basis runs the tests the step exercised (§3.4) and retags.
8. *Place* (§3.6).
9. *Commit and log* (§3.13).

Order matters: 2–4 happen before 5–6 (grade first, repair after; §3.5).

*Executor:* the board (a basis procedure) does 1–5 and 7–9; each expression's own agent does its own
6. *Markov statement:* the law of (c′_e, c′_f) given everything before depends only on
(c_e, c_f, x) and the fixed basis B. The batch x is the third thing of C51; with x drawn from outside,
the whole is a Markov chain driven by an outside input sequence (RS "other"). *Cost per meeting:*
scoring is 2 forward passes over (|c| + |x|) tokens per side, plus one baseline pass per batch shared
by the round; integration is up to two agentic sub-sessions, anchored at $1.59–$6 each for
agent-on-repository tasks (C4 F13), unmeasured here.

**Grounding.**
- (R, S) Hoffman and Prakash 2014: two joined agents evolve by one kernel on the joint state; “the
  perceptions of one conscious agent are identical to the actions of the other” (H2 I.2). The C49
  kernel has exactly this type: a Markovian kernel on the juxtaposition.
- (R, P) Fields and Glazebrook 2024: any physical interaction can be read as a game: “The boundary
  B is the 'board' (or 'media', or 'channel') on or through which the game is played”; each side
  computes its own variational free energy, its own prediction error, “as an inverse payoff
  measure”; “The objective of the game is maintaining a distinct existence with self-evidencing”;
  “It is the most basic game any system plays, and all systems play it all the time” (H2 I.6). And:
  “The screen B is, as is any holographic screen, an ancillary construct, not 'part of' either A or
  B” (Fields, Friston, Glazebrook, Levin 2022; H2 I.6). The board belongs to neither expression,
  and each is scored on its own side. His 2026-11-15 line «simulations are on loop everywhere all
  the time» (W0766, before v4, not tied to v4 by him) has its nearest formal statement here.
- (R, S for the information condition) His C51 turns Fields's two-sided prediction into a game of
  two players against Nature, like a Bell test, which Fields and Glazebrook call “a two-player,
  limited-cooperation game against Nature” (H2 I.6). In nonlocal games the referee's questions are
  chosen “purely at random, independently from one another” (Brassard, Broadbent, Tapp §1.3), and
  the players “are not permitted to communicate after receiving” them (Cleve, Høyer, Toner, Watrous
  §2) (Q2 §3). Those two conditions, not the quantum part, carry over: the target must be
  independent of both, and the two must not communicate while predicting.
- (R, S) von Neumann 1928: a strategy is chosen “in absoluter Unkenntnis der Wahlen der übrigen
  Spieler” (in absolute ignorance of the others' choices) (p. 300; V2 §1). The gap between maximin
  and minimax is the advantage of “seeing through” the other (p. 304). If one expression could read
  the other before predicting, the game would change; step 2's isolation is the normal form.
- (R, S in logic for the payoff structure) Aristotle, *Topics* VIII.11: in argument there is a common
  aim, except among mere contestants, who cannot both reach the same goal, since only one can win
  (G5 §4, paraphrase). Because each expression is graded against the outcome and not against the
  other, both can score well in the same meeting; the game is not zero-sum. Plato draws the same line
  between dialectic and eristic (*Republic* 454a, 539b–c; G5 §4).

**What it forces.** Fields forces the carrier question's answer: the board is outside both and
judges neither, and each side's grade is computed from its own side only. The nonlocal-game sources
force two conditions on the third thing: independent of both, and no talking during prediction.
Aristotle and Plato force the reading of «there is no conflict» that keeps «compete» and «warfare»:
the meeting has a common aim, both can win, and nothing one gains is taken from the other. That is
the difference between a contest that tracks truth and one that tracks winning.

**Forks:** who carries out a meeting (§6 F1). **Conflicts:** §5 items 6, 8, 18.

### 3.9 The target: the third thing both predict

**His words.** (L) C51 above. (L) «Well this is where the human operator comes in I believe. That is
the arbiter of determinism. There ought to be a "thing" or goal the whole system is directed by, this
being the form of direction meaning the standard of grading» (C52). (L) «Just presume that there is a
source of determinism that sits in a superposition in and outside the system. In via the new LLM
sessions which introduce new expressions. Out in the sense that the system itself evolves naturally.
In via a targeted type of product or something that the owner of the repo wants the repo to
ultimately produce. There are just different levels and forms of this depending on how you're
observing it» (C53). Put to him at C57: “Should the thing both expressions predict come from your
side as owner, outside every expression, rather than be the next arriving expression?”; unanswered.

**Definition (M).** A TargetSource is an interface in the basis that yields batches x_r with four
properties, checked and logged per batch:
1. *not yet existing, or not knowable*, when the round's contents are fixed (the batch's timestamp
   or resolution date is after the round's start commit);
2. *not made by any session that read the repository* (provenance recorded);
3. *drawn from the product's domain*, the operator's choice of what the system is for (C53);
4. *used once* for grading, then public as past data.
Candidates: new outside documents in the product's domain published after the round starts (T1);
operator-posed questions that resolve later (T2). Not: the next arriving expression (fails 2);
held-out prior art (fails 1, since pinned models were trained on published text).

**Grounding.**
- (R, S in logic) Peirce: science alone fixes belief by something outside us, “some external
  permanency”, on which thinking has no effect (G5 §3). C51's «unbeknownst to either expression» is
  this condition.
- (R, S in logic) Campbell: a selection account counts toward a belief only if “the way the world is”
  “has participated as one of the systematic selectors of that belief” (S2 §1.1). And: “Keeping the
  vehicle intact becomes a requirement in rivalry with the requirement of validly mapping the
  referent” (same). Expressions will also be selected for staying intact.
- (R, S) Dwork et al.: a predictor independent of a freshly drawn holdout gives “a valid estimate of
  the true prediction accuracy”, and adaptive reuse “can easily lead to overfitting to the holdout
  set itself”; Perdomo et al.: “When predictions support decisions they may influence the outcome
  they aim to predict” (RS "target", S2 grade). Grünwald: “each outcome is predicted exactly once”
  (RS).
- (R, A) Plato, *Republic* 534b–c: one who cannot come through every test, “as it were in battle,
  running the gauntlet of all tests”, testing by reality and not by opinion, has opinion only (G5 §4;
  X2-24 wording). The grade is against the outcome, not against the other's opinion.

**What it forces.** Peirce and Campbell force the target outside the repository: what grades the
expressions must not be made by anything that read them. That cuts against «In via the new LLM
sessions» as the target's source (§5 item 6). C53's three sources then sort cleanly (M): sessions are
how expressions come in; the product is where targets come from; natural evolution is what happens
between.

**Fork:** the target source (§6 F2). **Conflict:** §5 item 6.

### 3.10 Grading

**His words.** (L) «This makes each simulation gradable so to speak» (C51); «the standard of grading»
(C52). (W) «expressions don't impose their adjudication on other expressions» (T01). (W, before v4,
about the model) «if information were infinitely cheap, obelisk would have no potential value. but it
has a cost, and entropy» (W0670); about the Big Question in v4, «i do know that it is both
deterministic and thermodynamic. it is information-theoretical, the way a bit is causally related to
thermodynamics» (T01).

**Definition (M).**
- *Grade of e on batch x:* ℓ_e = Σ_j ℓ_{e,j} = L(x | c_e) bits; lower is better. It depends only on
  (c_e, x) and the basis.
- *Comparison:* only on the same batch. Δ_{ef} = ℓ_f − ℓ_e is the log₂ likelihood ratio between the
  model informed by c_e and the model informed by c_f on x: by how many bits e beat f.
- *Not used:* a normalized gain (L(x) − ℓ)/L(x); win counts; any grade of one by the other.
- *Executor:* the basis (forward passes). *Cost:* as §3.8. *Log:* every ℓ_{e,j}, ℓ_{f,j}, L(x_j).

**Grounding.**
- (R, S) Shannon 1951, read this pass. §3: a subject guesses the next letter of an unfamiliar passage,
  is told whether the guess was right, and goes on; the record of guesses, the “reduced text”, “can be
  considered to be an encoded form of the original, the result of passing the original text through a
  reversible transducer”, recoverable only with “an identical twin of the individual who produced the
  sequence. The twin (who must be mathematically, not just biologically identical) will respond in the
  same way when faced with the same problem.” The grade is this experiment with ℳ as the subject.
  The twin is the pinned model: the same apparatus for both expressions, so that the only difference
  between their predictions is their content. That is «on their own terms» and «gradable» at once.
- (R, S) Code length equals accumulated log loss (Delétang et al.; Grünwald; RS "grading"). The log
  score is strictly proper, and under Bernardo's conditions every proper local scoring rule is
  equivalent to it (Gneiting and Raftery §4.1; RS, verified V2). The log Bayes factor is the
  difference of total log scores (GR §7.1; RS). The normalized gain has GR's skill-score form, which
  they call “generally improper” (RS V1).
- (R, S) Kelly 1956: the logarithm is used not for the gambler's taste but because “it is the
  logarithm which is additive in repeated bets and to which the law of large numbers applies”; with
  fair odds “the maximum exponential rate of growth of the gambler's capital is equal to the rate of
  transmission of information over the channel” (G2 M4). Bits saved add across meetings, and long
  runs of them obey the law of large numbers.
- (R, P) Shannon 1951 §1, read this pass: redundancy “measures the amount of constraint imposed on a
  text in the language due to its statistical structure”. Deacon: “Constraints are what is not there
  but could have been” (*Incomplete Nature* glossary; S2 §2.7). Bits saved on x by c_e measure how much
  c_e constrains x: how many of the ways x could have gone the content ruled out. Deacon's own hedge:
  “I cannot pretend to have fashioned a precise calculus” (S2 §2.7); Shannon's word "constraint" is
  what makes the bridge more than a pun.
- (R, P) Hoffman, Prakash 2014: natural selection favours fitness-tuned over truth-tuned perception
  generically; “Only if the fitness function happens to be a monotonic function of some structure in
  W, i.e., so that truth and fitness happen to coincide, will natural selection allow a truth strategy
  to survive” (H2 I.2). The 2015 paper: “Natural selection tunes perception to payoffs, not to truth”
  (H2 I.4). The theorem's hypotheses (a fixed fitness function, prior and perceptual map; payoff
  generic and non-monotonic) are a model of whatever grade is used here.
- (R, S in logic) Popper: corroboration reports tests passed so far (G5 Against 3). A grade is a
  record of one occasion, not standing.

**What it forces.** Hoffman forces the strongest constraint of this angle (M): *whatever the grade
measures, the population will become tuned to it, not to truth*. The theorem's own exception is a
payoff monotone in the true structure. A strictly proper score on outcomes that actually occur is
such a payoff: it is maximized in expectation by predicting what is true. So the operator's «standard
of grading» (C52) can direct the whole without turning it away from truth only if it is a proper
score on real outcomes from the product's domain. A grade like "the owner liked it" or "it matches a
template" is non-monotone in truth, and FBT then says what will happen. Shannon forces the identical
apparatus. Kelly forces why bits, not ranks: they add, and their long-run rate is fixed with
probability one.

**Fork:** the grade (§6 F3). **Conflict:** §5 item 17.

### 3.11 What crosses, and how the receiver holds it

**His words.** (W) put to him: “One's signal becomes the other's memory. Levin: what crosses carries
"no metadata ... marking its origin", so the receiver holds it as its own.”; Will: «this is crucial.
yes.» (C47). (W) «they always stay two» (C46). (L) C36's «acquire certain constituent parts of the
loser». Open: what one meeting changes in each (v4 README).

**Definition (M).**
- *What crosses (option X2):* predictions, not text. For each chunk j where f beat e by at least θ_c
  bits (Δ_j ≤ −θ_c, from e's side), the material for e is f's predictive distribution on x_j (its top
  tokens and their probabilities), with the resolved x_j. Symmetrically for f. Nothing of the giver's
  text, ID, path, name, date or tags is in it.
- *Whether it crosses:* with probability p = 1/(1 + 2^{−β(D − θ)}), where D is the total margin in
  bits over the chunks that qualify and β is an inverse temperature held in the basis. As β → ∞ the
  crossing is deterministic (cross iff D > θ); as β → 0 it is a coin toss.
- *Budget:* at most b chunks (or b bits) cross per direction per meeting.
- *Integration:* the receiver's own agent, in a sub-session whose input is the receiver's content,
  the crossing material and fixed instructions, rewrites the receiver's content in its own terms so
  that it would carry what made those predictions possible. Output c′.
- *Two floors,* checked by the basis before commit: distinctness, d(c′_e, c′_f) ≥ δ_min (the two stay
  two in content, not only in folders); identity, d(c′_e, c_e) ≤ δ_id (each stays itself). An
  integration that breaks a floor is rejected, and the receiver keeps c.
- *Log:* the crossing decision, its random draw, the material's hash, the sub-session's input hash,
  output hash and model id, and both floor values. The receiver's sub-session never reads the log, so
  the receiver cannot learn where what it got came from.
- *Cost:* up to two agentic sub-sessions per meeting, plus forward passes for d.

**Grounding.**
- (R, A) Levin 2022: gap-junction signals “give each cell immediate access to the internal milieu of
  other cells”, and “there are no metadata on that signal marking its origin; the recipient cell only
  knows that a calcium transient occurred, and cannot tell that this information does not belong to
  it”; the effect is “a kind of false memory for the recipient cell, but a true memory for the
  collective network” (M2 §A1). What crosses is a signal, not structure. In this design the log is the
  collective's true memory, and the receiver's content holds what came in as its own.
- (R, P) Deacon 2021, as G5 reports it: information is “constraint that can move from one substrate to
  another” (G5 §6). A prediction is the constraint a content puts on the target, and it can move into
  another content and be re-expressed there. From the secondary account of *Incomplete Nature*:
  form-to-form work passes only when forms match, as a flute moves a string only at the string's own
  frequency (B Sense 7). Crossing happens between expressions that share a tag, and only along what
  they predicted in common.
- (R, S) Hinton, Vinyals and Dean 2015: only the teacher's output distribution crosses, never its
  parameters, and “The relative probabilities of incorrect answers tell us a lot about how the
  cumbersome model tends to generalize”; more than 80% of an ensemble's gain transferred (P3 E1).
  Zhang et al. 2018, deep mutual learning: two students exchange only probability vectors, both end
  better than alone, and “Each student is primarily directed by a conventional supervised learning
  loss, which means that their performance generally increases and they cannot drift arbitrarily into
  groupthink as a cohort”; yet “all students become somewhat more similar by learning to mimic each
  other”, and one-way distillation between equals once made the student worse (P3 E2).
- (R, P) Traulsen, Nowak and Pacheco 2006: the pairwise-comparison process with the Fermi function
  p = 1/(1 + e^{−β(π_C − π_D)}); “The inverse temperature β ≥ 0 controls here the intensity of
  selection”; “for any finite β, the reverse process may actually take place with a non-vanishing
  probability given by 1 − p”; and without mutation the states where all share one trait are absorbing
  (P3 §B). Hypotheses that differ here: a finite population of types with payoffs from a matrix.
- (R, P) Levin 2019: “Each inner agent maintains its own local Self only to the extent that it
  regulates (restricts) information flow from neighbors”; “Too much sharing results in a homogenous
  soup with insufficient differentiation of modules and abstraction of information across distinct
  layers” (M2 §A2). Fields: “Separability requires a 'weak' or low-dimensional ... interaction”, and
  too strong an interaction is “a 'death' outcome in which the organism becomes indistinguishable from
  its environment” (F-comp; H2 I.6).
- (R, P) Hoffman, Prakash, Prentner 2023: iterating a joint kernel drops its rank until “the combined
  agents fuse to single agents with just one quale”; the powers of any kernel other than the identity
  and the periodic one converge to the fusion complex (H2 I.1, Appendix A.2).
- (R, A) Sperber, as reported: learning is reconstruction biased by shared habits toward “attractors”,
  so likeness spreads without copying (G5 Edges 6). «holds it as its own» is reconstruction, which
  drifts toward the receiver's attractors.
- (R, S against) Producers' marks survive without labels: LLMs distinguish their own text from others'
  with “non-trivial accuracy” (Panickssery et al.; RS "crossing").

**What it forces.** Levin, Fields, Hoffman and mutual learning agree on the point no other grounding
gives: *staying two is not secured by having two folders*. Unbounded crossing makes contents converge
(soup, entanglement, fusion, groupthink). Three things keep them apart, each from a source: a budget
on what crosses per step (Levin; Fields); each side anchored by its own loss against the outside
outcome, which is what C51's third thing provides (mutual learning's “primarily directed by” its own
loss); and a floor on distinctness, measured. Hinton and Levin force what crosses to be behaviour,
not structure: this sidesteps the problem no source solves, which part of a better unit caused its
grade (RS "crossing": “nothing”), and it carries fewer marks of the giver than text does. On C36's
direction (the winner takes from the loser): the sources move material from the better to the worse,
never the reverse (RS "crossing"); his C36 is hedged throughout.

**Forks:** what crosses (§6 F4); the crossing function (§6 F5); budget and floors (§6 F6). **Conflicts:** §5 items
5, 7, 23.

### 3.12 The operator, and the source of determinism

**His words.** (L) C52 and C53 above. (W) to a limit by which only he could set the top standing,
«no. this must go.» (turn 29). (W) «there is no superseding there is no ruling … rules do not exist»
(C09). (W) «there are no solutions, only tradeoffs. and the best design choices are made with humility
in this plus conviction on purpose» (T49). (W) about the Big Question: «i do know that it is both
deterministic and thermodynamic. it is information-theoretical, the way a bit is causally related to
thermodynamics» (T01).

**Definition (M).** The operator has four roles and no fifth:
1. *Efficient cause of every expression:* he writes the prompts that begin sessions (W2823).
2. *Final cause of the whole:* he names the product, and so the domain the TargetSource draws from
   (C53's «In via a targeted type of product»). This is «the standard of grading» (C52): the choice of
   what is predicted, scored by a proper score.
3. *Author of the basis:* he changes `system/` (the procedures, β, θ, the pinned model, the tests).
   Every such change is a versioned basis event in the log, applied to all expressions alike, never in
   response to one meeting's outcome.
4. *Human half of each expression's dyad* (W2823), inside each expression.
He never sets a tag, decides a meeting, moves an expression, or edits an expression's content outside
a session of that expression. Where determinism is imposed, and where chance is allowed, is his to
set in the basis (C52 «arbiter of determinism»): scoring is deterministic (pinned ℳ, no sampling);
replay is deterministic (logged draws); integration samples (LLM temperature); crossing samples
(β); scheduling samples (seed).

**Grounding.**
- (R, A) Aristotle, *Physics* II.3, read this pass: a cause is “(1) that out of which a thing comes to
  be and which persists”; “(2) the form or the archetype, i.e. the statement of the essence”; “(3) the
  primary source of the change or coming to rest”; “(4) in the sense of end or 'that for the sake of
  which' a thing is done”. II.8: “It is plain then that nature is a cause, a cause that operates for a
  purpose.” His C53 sorts onto the four causes (M): «In via the new LLM sessions» is the efficient
  cause; «In via a targeted type of product» is the final cause; «Out in the sense that the system
  itself evolves naturally» is nature in Aristotle's sense, an inner principle that acts for an end
  without deliberating; the tags, folders and configurations are the form; the contents are the
  matter. «There are just different levels and forms of this depending on how you're observing it»
  matches Aristotle's point that one thing is explained by different causes.
- (R, S in logic) von Neumann and Morgenstern §6.1: the game is the totality of its rules; strategies
  are the players' own; if the rules are broken it is by definition no longer that game (V2 §2). The
  operator authors the game; expressions play it. Setting the game once, for all, differs in kind from
  deciding outcomes one by one, which is what turn 29 removed.
- (R, P) Hayek, as the encyclopedia reports him: spontaneous order needs “a stable and known framework”
  from outside, which itself evolves unplanned (X2-27; G5 §8). His C09 «rules do not exist» rules out
  calling the basis rules; "the basis" is his word (C12).
- (R, S for the senses) Three senses of "deterministic" in the sources (G2, Deterministic): (a) the
  update has no chance term; (b) single events are random but a long-run rate is fixed with probability
  one (Kelly; Rivoire and Leibler); (c) fixed in principle but not computable in practice (Shannon's
  chess). Here (a) holds of scoring and of replay, (b) of the long-run bit rates of expressions and of
  the population, (c) of the whole run (Wolfram, §3.16).
- (R, S in the mathematics; A in the physics) A language model samples from p_i = exp(z_i/T)/Σ_j
  exp(z_j/T) (Hinton's eq. 1, P3 E1), which is the Boltzmann distribution with energies −z_i at
  temperature T; the Fermi crossing function has the same form in the bit margin. «both deterministic and
  thermodynamic» then has an exact reading in this design: a temperature dial between a deterministic
  limit and a random limit, at every point where chance enters. The bit-to-heat link itself is a
  theorem only for measurement and erasure (Szilard; Landauer: about kT ln 2 per logically irreversible
  bit, a minimum not shown reachable; Bennett: the cost attaches to erasure) (V2 §6; G2 M6), and is
  physical, not a property of these text expressions.
- (R, A) von Neumann 1928: chance “lies so deep in the nature of the game (if not in the nature of the
  world) that it is not necessary at all to introduce it artificially through the rules: even when
  there is no trace of it in the formal rules, it breaks its own way through” (p. 306, V2 §1, the
  lane's rendering of the German). An arbiter of determinism chooses where chance is admitted, not whether it exists.

**What it forces.** Aristotle gives the place of the operator that reconciles C52 with turn 29: an
end directs a whole without gating any part of it, and the efficient cause of each expression is
inside the system while the end is outside, which is one way to read «a superposition in and outside
the system» (M). Hoffman's theorem (§3.10) adds the cost of getting the end wrong. G2's senses of
"deterministic" give «both deterministic and thermodynamic» a reading in which the two are not
opposite limits, as one research lane told him (C36 agent text): random in each step, fixed in the
long run.

**Forks:** whether the operator also poses each batch (§6 F2). **Conflicts:** §5 items 4, 9.

### 3.13 The one rule, and how it is enforced

**His words.** (W) «no issue happens or PR event without a tag changing. that's the only rule.» and
«the rule is that nothing moves without at least one change in tag configuration so to speak.»
(turn 27, said among «few starter ideas» and «spitballing here»). (W) put to him as item 6, “No PR,
issue or commit happens without a tag configuration changing”; Will: «unequivocally true» (turn 56).
(W) «i only remember ever saying there is one rule.» (W2902). (W) «rules do not exist» (C09). (W)
«many things i think can get "pushed" muchhhh sooner than they have been» (turn 27). Open: whether it
covers every content change (put to him at C56, unanswered).

**Definition (M).** Three readings of "moves", each enforceable:
- *(i) Folder moves only.* Enforced by construction: placement is π(τ), so a folder changes only when
  τ changes. A check in the basis rejects any commit whose moves are not π of the new tags.
- *(ii) Every content change.* Every commit that changes any expression's content must also change
  some tag. Enforced by a pre-commit check comparing the register before and after.
- *(iii) Every commit to the shared record, with content free to evolve elsewhere.* Each expression's
  content evolves on its own working ref (for example `refs/expressions/<id>`); the shared tree on
  `main` advances only in commits that change some tag configuration, which bring along every content
  change since the expression's last such commit. Meetings read each expression's working ref, its
  current content, so the Markov chain runs on current contents. The log is on its own ref, so appending
  to it is not a commit to the shared record.
In every reading: the check runs in the basis, out of every expression's reach; a step that changes no
tag is still a step of the chain (a self-loop on tags), and its record is in the log.

**Grounding.**
- (R, S in logic) Aristotle, *Physics* III.1, read this pass: “It is always with respect to substance or
  to quantity or to quality or to place that what changes changes.”; “Hence there are as many types of
  motion or change as there are meanings of the word 'is'.”; and motion is “The fulfilment of what
  exists potentially, in so far as it exists potentially”. "moves" can mean change of place only
  (reading (i), a folder move) or change of quality too (reading (ii), a content change). The fork is
  exactly which kinds of change his "moves" covers. Aristotle's definition also ties motion to
  potency: a move is a capacity being fulfilled, which fits his one rule, since it ties moves to
  tags, and tags here are read as capacities.
- (R, P) Wolfram's evolution model: a mutation is accepted if the lifetime is “longer or equal”;
  neutral changes are essential, and demanding strict improvement at every step stalls at once (G5 §7;
  X2-26). Soros, Cheney and Stanley: outcomes lie “between complete stagnation (both with extreme
  strictness or complete relaxation) and orderly divergence” (RS "rule").
- (R, A) Levin 2023: where parts are competent, many mutations become neutral and pile up as hidden
  variation (G5 §5). Content changes that change no tag are hidden variation: they still change what
  the expression predicts, and so its future meetings.
- (R, S) Population protocols: “there is a null transition (q1, q2) → (q1, q2) if no others are
  specified” (Aspnes and Ruppert §1.2; RS "rule"). A step that changes nothing is an ordinary step.

**What it forces.** Wolfram and Soros force the cost of reading (ii): with twelve coarse tags that
rarely flip, most content steps would be refused and the system would stall, against «"pushed"
muchhhh sooner». Levin shows what reading (iii) keeps: hidden variation, carried on working refs and
seen by meetings, made public in the shared record when a tag changes. Aristotle shows that reading
(i) is not a weaker reading of the one rule but a reading about a different kind of change.

**Fork:** §6 F7. **Conflicts:** §5 items 1, 10, 15.

### 3.14 works/: the constructions

**His words.** (W) «works/ the folder is where the constructions live» (C12). (W) put to him:
“Foundational bridges to `works/`. That bridge is "becomes part of". A foundational expression is one
that can be coupled with others, and a work is that coupling.” and “`system/` stands apart as a shared
basis. The relation to it is "is read against", and no expression moves into it.”; Will: «this is good
and right ... our current understanding is right» (C12). (L) «for works/ these will be, in other words,
expressions of expressions. they will be congifurations of an expression or multiple or whatever. find
better language for this» (C09). (L) the agent's account “a work is what forms when whole expressions
are coupled so that each constrains the others. The result is one expression at a larger scale, and it
is the same kind of thing as its parts.”; Will: «this is good conceptualization though» (C11). (W) «if
the unit is a work, the state is such as well» (C48). (L) «actual configurations of expressions plural,
applied» (T48). (W) a single expression is «not any sort of package of operational utility» (T45). (L)
«does the colorization of the expression happen before the expression is configured into a work? or
after?» (T49).

**Definition (M).**
- A work w is a folder `works/<slug>/` with id(w) and a configuration κ_w: the list of constituent
  expression IDs (by C12's account, foundational expressions), how they are coupled (what each supplies
  the others), and the declared use: the context the work is bound to (colorization).
- κ_w is an assembly description. The constituents are not copied into it; they stay in their folders
  (C12).
- *Formation:* a session (human prompt) whose purpose is to configure. *Executor:* that session; the
  basis checks that the constituents exist and records the work.
- *Grading:* a work's realized assembly is scored on the product's batches like an expression:
  L(x | assemble(κ_w)).
- *Tests (M):* function, the work does what none of its constituents does as well:
  L(x | assemble(κ_w)) ≤ min_i L(x | c_i) − θ_W; unity, each constituent is needed:
  L(x | assemble(κ_w ∖ i)) − L(x | assemble(κ_w)) ≥ ε_W for every i.
- *State:* the configuration in use (C48).
- *Log:* formation, each revision of κ_w, grades and tests.

**Grounding.**
- (R, P) Hoffman and Prakash 2014: “Theorem 1. (Undirected Join Theorem.) An undirected join of two
  conscious agents creates a new conscious agent.”; “The original agents, the original subjects, are
  not destroyed in the creation of the new agent, the new subject.”; and the joined decision kernel
  “cannot, in general, be written as a product” (H2 I.2). 2023: “Any collection of agents is itself an
  agent” (H2 I.1). A work is a new unit whose parts persist, exactly C12 and C48.
- (R, S in logic) von Neumann: build from descriptions, not by copying objects (V2 §7). κ_w is a
  description; the session or tool that realizes it is the constructor.
- (R, A) Deacon 2014: regulation appears when two self-organizing processes each make the boundary
  conditions the other needs, giving a higher-order constraint that rebuilds itself (G5 §6). Deacon puts
  end-directedness only at this coupled level (B Against 7). That is why utility belongs to works and not
  to single expressions (T45).
- (R, S in logic) Aristotle: the parts of a whole are those whose removal disjoints it (*Poetics* 8;
  *Met.* V.26; F), which gives the unity test. Plato, *Republic* 352e–353a: the work of a thing is what
  cannot be done, or not so well done, “by any other thing” (F), which gives the function test.
- (R, A) Szathmáry: in fraternal transitions like units join; in egalitarian ones “unlike units come
  together, complementing their functions in a higher unit” (M2 §B1). Tarnita, Taubes and Nowak:
  “Coming together can be creative by combining units with different properties” (abstract; M2 §B4).
  Meetings gather like (a shared tag); works may gather unlike.
- (R, S in logic) On colorization: Kaplan separates a fixed character from a content set by the context
  of use; Shoemaker's key keeps its disposition toward locks of a type when the lock is changed and loses
  its disposition toward one door (F test (c)). Tags 1–11 are character-like; binding to a use is
  content-like and happens in the work. Tag 12, chiral, is shown only against a receiver with a hand of
  its own (Kant; B Against 6). By C12's account the receiver is the basis: “tag 12 is where an expression
  gets located against the basis, and `works/` is where it then goes” (put to him at C12; Will: «this is
  good and right»).

**What it forces.** Hoffman forces that works reference rather than contain, which is what C12 says.
Deacon forces where utility and end-directedness live: in works, which is why T45 can say a single
expression is not a package of operational utility. Kaplan and Kant give his T49 question an answer
with two parts (M): binding to THIS system happens before works, at tag 12, against the basis; binding
to a particular use happens at configuration.

**Forks:** colorization (§6 F13); constituents, tags for works, whether a work is an expression (§6
F14). **Conflicts:** §5 items 13, 22.

### 3.15 system/: the basis

**His words.** (W) «system/ the folder is the basis» and the C12 account above. (W) put to him: “Prior
art is a benchmark, not just a library.”; Will: «unequivocally true» (turn 56), from his «a library of
research mostly. it's published already and is a test/comparison/benchmark as much as it is knowledge»
(turn 40). (W) «WE HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION.» (W2900, about folders inside
`system/`). (W) «nothing in the folders should say anything about the tags» (C04). (W) «zero quotes
anywhere» in the eventual repo, «fine for now while we're building» (C05).

**Definition (M).** The basis holds, as files with no expression folders inside:
1. *The controller:* the step procedure (§3.8), the schedule (§3.7), the crossing function and floors
   (§3.11), the placement function (§3.6), the one-rule check (§3.13).
2. *The instrument:* the pinned scoring model's reference (weights hash, tokenizer, runtime), chunking,
   thresholds θ, ε, β, budget b, floors δ.
3. *The board protocol:* the TargetSource interface and its four checks (§3.9).
4. *The tag directory:* what the tags are, what they mean, what assortments permit (C04), and the twelve
   tests (§3.4). C04 asks for one repo-wide directory outside the folders where expressions sit; the
   basis is such a place.
5. *The record:* the log format and its ref; the register's definition.
6. *Prior art,* used as a test of difference (is this expression new?) and of rank, not as a hidden
   target (§3.9).
7. *Agent instructions,* a few lines (W1462, before v4: an agents file is «supposed to be a few lines»).
Every change to the basis is an operator event (§3.12). No expression's session can write here.

**Grounding.**
- (R, S in logic) von Neumann: a general constructor A, a copier B, a controller C, and a by-product D;
  “a random change in A, B or C is usually lethal; a change in the description of A, B or C gives a
  sterile offspring; a change in the description of D gives an offspring that reproduces” (V2 §7, the
  note's paraphrase). Variation is safe only in D, the expressions' contents.
- (R, S) Darwin Gödel Machine: the archive and parent selection are “not modifiable by the agents”, and an
  agent that could reach a checker removed the logging it relied on (RS "carrier"; X2).
- (R, S in logic) Deacon: “Natural selection could not have produced the conditions that made natural
  selection possible” (S2 §2.8). The meetings cannot make the basis that makes meetings possible; it must
  be supplied, which is the operator's third role.
- (R, S) Shannon 1951: two identical prediction devices at the two ends of the channel (§3, Fig. 2). The
  pinned model is part of the basis because both grades depend on it.
- (R, A) Wolfram: the ruliad is fixed and “the description of it is not” unique; “we're the ones who are
  implicitly picking the rule by virtue of how we sample and perceive the ruliad” (S2 §6.1). The basis is
  the chosen way of sampling.
- (R, S for the test kinds) Prior art can test by difference and by rank, but a hidden-answer test fails
  when candidates can read it (system-works-fork SYNTHESIS Fork 5), and pinned models were trained on
  published text (RS "target": LiveBench, LLMZip).

**What it forces.** von Neumann and the Darwin Gödel Machine force the one wall in the design: nothing
an expression does can change the basis. Deacon forces who supplies it.

**Forks:** where his words and prior art live (§6 F15). **Conflicts:** §5 item 14.

### 3.16 The whole over time

**His words.** (W) C47 and C49. (W) «die out or evolve» (report). (L) «Out in the sense that the system
itself evolves naturally» (C53). (W, 05:28) expressions to «naturally evolve in the system's
environment, subjected to many natural probes and tests through essentially ongoing warfare».

**Definition (M).**
- *Clock:* k, the count of meetings; r, the count of rounds. Wall-clock time is not part of the process.
- *Process:* a Markov chain on contents and tags, driven from outside by two input sequences: births
  (sessions) and target batches (the product). Each round applies a matching's kernels in parallel.
- *Inflow:* births add expressions; batches add new targets. Nothing is deleted.
- *Watched quantities, per round:* the fraction of pairs eligible (gate selectivity); the mean
  distinctness d over pairs that met (absorption); bits saved per batch by the population (direction);
  the number of expressions with no tags (wind-eggs and dormancy).

**Grounding.**
- (R, S) Aspnes and Ruppert: “a population protocol can be modelled as a Markov chain in a straightforward
  way” (RS "other"). With arrivals the chain is time-inhomogeneous and driven from outside; no convergence
  theorem covers an unbounded stream of arrivals (RS).
- (R, S) Voter, Moran and Fermi processes without mutation have absorbing states where all share one type
  (the Markov-chain textbook of D. Levin, Peres and Wilmer, Example 22.3, not Michael Levin; Traulsen,
  Claussen and Hauert 2005; P3 §B). Schaefer et al. Theorem 1: if all mixing operators are
  strictly positive the chain is regular (RS "change"). Inflow is what prevents absorption; whether births
  act as such inflow no source shows (RS).
- (R, P) Shalizi 2009: Bayesian updating “has the same form” as the discrete replicator equation when
  population share is read as posterior and fitness as likelihood, with fitness not depending on frequency;
  selection then goes to “the peaks of the long-run fitness function, at the cost of reducing the
  diversity” (G2 M5). If crossing weight tracks likelihood on targets, what spreads through the population
  is something like inference about the target stream.
- (R, S in logic; P as a claim about LLM steps) Wolfram: “there may be no faster way to find out what a
  system will do than just to trace each of its computational steps” (Multicomputation, "The Path to a New
  Paradigm", read this pass). What the population becomes cannot be computed ahead; it has to be run.
- (R, A) Hoffman's agents have a counter t that ticks with each decision (H2 I.3); Fields and coauthors
  treat time as the agent's recursion counter (EIG; H2 I.3). Wheeler: “We must derive time ... out of it.”
  (Q2 §5b). His own line before v4: «think of the universe and the obelisk toy world as pixely bits of
  information that are mediated by much much more than time» (W0730, about the model).

**What it forces.** The absorption results force the inflow and the distinctness floor to be measured,
not assumed. Wolfram forces that the only way to know what the whole does is to run it, which decides
what is built first (§7).

### 3.17 Dying out, and dormancy

**His words.** (W) «die out or evolve» (report, secondhand). Nothing else; what dying is for an expression
has not been said (C36 agent text).

**Definition (M).** Expressions are never deleted and always stay two. Three things can still die out:
- a *part* of an expression, rewritten away by its own agent after losses (its share of the population's
  predictions falls toward zero);
- an *expression's activity*: an expression that is never matched (no shared tag, or never drawn) goes
  dormant; it keeps its content and tags;
- a *tag*, if the keeping fork allows loss (§6 F8).
Dormant expressions are excluded from nothing; the gate and the draw decide.

**Grounding.**
- (R, S in logic) Lewontin's conditions do not mention struggle; differential persistence is argued by some
  to be enough (G5 §1, Edges 2). In this design what persists differentially is parts and predictions, not
  expressions.
- (R, A) Deacon 2010: under relaxed selection a function no longer tested degrades at its seat and spreads
  over others (G5 §6). Dormancy without re-testing is where tags would decay, if they decay.
- (R, A) The sources list more fates than dying or evolving: stability, neutral drift, degradation, hidden
  variation, merging, splitting, surviving refutation behind auxiliary assumptions, being rebuilt by each
  receiver (G5 Against 5).

### 3.18 What the whole is for

**His words.** (W) «it makes me think that we should really define the process for something having it's
place in the program sorted and dispositioned. many things i think can get "pushed" muchhhh sooner than
they have been» and «invariably the next agent i talk to doesn't even know it exists» (turn 27); put to him
as item 11, “Good work should get dispositioned much sooner, and the next agent should know it exists.”;
Will: «unequivocally true» (turn 56). (W) «what purpose does this whole system even have, or at least
intend to have?» (T49) and «idk» (C07). (L) «obelisk is meant to have practical use ... we must build a
bridge back to "reality" as defined by worldly application», under «internal messy thought not certain
language» (T42). (L) C52, C53.

**Definition (M).** Two measures, both in bits, both computed with the same instrument:
- *Item 11, the repository's purpose:* the equivocation of the session-to-session channel. For the sessions
  s of a window, with o_s what session s concluded (from its transcript), E = Σ_s L(o_s | the record),
  reported beside Σ_s L(o_s): E is how many bits of what the sessions concluded a later reader still
  lacks given the record, and the difference is how much the record carries. Lower E is better. Per
  expression it is the heritable test (§3.4).
- *The product's purpose:* bits saved on the product's stream, per batch, by the population and by each
  work.
Neither measure decides any tag or meeting; they tell the operator whether the whole does what it is for.

**Grounding.**
- (R, S) Shannon 1948 §12: the conditional entropy of what was sent given what was received is the
  *equivocation*, and Theorem 10 reads it as the capacity an outside observer would need to send
  corrections (V2 §4). «the next agent i talk to doesn't even know it exists» is a statement about this
  quantity. It is computable only as an estimate through ℳ (P for the estimate).
- (R, P) Kelly: growth rate equals information rate under fair odds, reinvestment and fixed proportions
  (G2 M4). If the product rewards prediction, the bits the population saves are its rate of gain.
- (R, A) Aristotle *Physics* II.3–II.8: the end is a cause, “that for the sake of which”; nature acts for an
  end without deliberating, craft deliberates. His «conviction on purpose» (T49) asks for the end to be
  chosen; the product is that choice.

**What it forces.** Shannon gives the reason for the redesign a number: the same instrument that grades
meetings measures whether the next agent knows what was done. That measure needs no answer to any open
question (target, crossing, judge), which is why it comes first (§7).

---

## 4. What each grounding forces that the others would miss

**Levin.** (1) Staying two needs a limit on what crosses; two folders are not two selves (“homogenous
soup”). (2) What crosses is a signal without origin, which is a false memory for the receiver and a true
memory for the collective: the log is that collective memory. (3) Grade before repair: competency masks
content from selection (Shreesha and Levin). (4) Neutral content changes are hidden variation, kept and not
discarded, which bears directly on the one rule. (5) The gate is gated access, a channel, not a prize.

**Deacon.** (1) A grade in bits saved measures constraint, what the content rules out, which is Shannon's
own word for redundancy. (2) Tags are indices only if tied to evidence; a label without a test is a bare
symbol. (3) What crosses is constraint, re-expressed in the receiver's substrate, and only along a shared
form. (4) End-directedness and utility live at the coupled level: in works, not single expressions; this
pulls against `teleonomic` in the first folder. (5) Selection cannot produce its own conditions, so the
basis is supplied from outside the meetings. (6) Materiality: simulated evolution assumes its assembly
machinery (S2 §2.8); here that machinery is compute and money, and cost is part of the design.

**Hoffman, Prakash, Fields.** (1) The precise type of a kernel: a Markovian kernel on a joint state, with
fixed kernels and changing states. (2) Fitness beats truth: any grade not monotone in the truth turns the
population away from truth, so the operator's standard must be a proper score on real outcomes. (3) The
board belongs to neither, and each side scores itself: this answers who carries a meeting without a judge.
(4) Joins keep their parts (works reference constituents); iterated joint kernels fuse (repeated crossing
between the same pair converges). (5) No player can report its own strategy (Fields and Glazebrook §3):
an expression cannot be asked to grade itself honestly; the basis must score it.

**Wolfram.** (1) The space of all schedules branches and seldom reconverges: the schedule is a parameter
with effects, logged. (2) Disjoint meetings commute; overlapping ones need an order. (3) Irreducibility:
what the population becomes, and whether a tag will be earned, can only be found by running; this is why
tags change only by simulation. (4) Neutral steps are essential; a strict filter stalls. (5) Placement and
tagging are an observer's equivalencing of contents (“the conflation of "identical" ... states is in a sense
the "lowest-level act" of an observer”, Multicomputation): the twelve tags are one coarse-graining among
many possible.

**Plato.** (1) Sessions may bear wind-eggs, and finding one is a gain, not a failure to delete (*Theaetetus*).
(2) Testing is by reality, not opinion (*Republic* 534): the grade is against the outcome. (3) Dialectic and
eristic look alike and differ in aim (*Republic* 454a; *Sophist*): «warfare» can slide into contests for
appearance; the common target keeps it dialectic. (4) Being as power to affect and be affected (*Sophist*
247d–e: “I set up as a definition which defines being, that it is nothing else but power”, S2 §5.7): an
expression with no tags, which can affect nothing, exists for the system only as a description. (5) The
function of a work: what only it does, or does best.

**Aristotle.** (1) Tags are capacities and activation is activity: the Megarian error is the `activated`
error. (2) Capacities are known by exercise, and passive ones by meeting their agent (Θ 5): tags and
meetings are one scheme. (3) Acquired capacities (Θ 5) make «earned, kept» compatible with «not a timely
status». (4) The four causes place the operator: efficient and final, not formal-by-fiat. (5) Identity
through change (*Categories* 5) sets the identity floor; a statement cannot be corrected and stay itself,
so an expression must be treated as a persisting individual. (6) The test of a part (*Poetics* 8) is
ablation, which is his «traversing counterfactuals». (7) Two orders (*Post. An.* I.2): the course of work
and the order of permission. (8) The common aim (*Topics* VIII.11): non-zero-sum meetings, which is «no
conflict» with competition kept.

**von Neumann.** (1) Description and constructor: the folder is read, not copied, and only what is written
is inherited. (2) A, B, C must not vary; only D may: the wall around the basis. (3) Normal form: predictions
are made in ignorance of the other's. (4) Chance enters by itself: the arbiter chooses where, not whether.
(5) Memory is what gives Maxwell's demon its power: “Es kommt ... hauptsächlich auf die Gabe des
„Erinnerns" an” (1927 footnote 18, V2 §4). The log is the system's memory, and keeping it, never erasing, is
a design decision with a cost (Bennett: the cost attaches to erasure). (6) The complication threshold:
below some size construction degenerates and above it may become explosive (V2 §7). Nobody knows the size
for this system.

**Shannon (with Kelly, Szilard, Landauer).** (1) The grade's procedure (1951 §3) and its identical twin.
(2) Meaning is set aside on purpose: the message's meaning is “irrelevant to the engineering problem” (1948,
V2 §4). The grade is meaning-free, so meaning has to live in the tags and works. (3) Item 11 is equivocation.
(4) Secrecy (1949): assume the opponent knows the system (V2 §5): the basis can be public, since grades come
from outcomes nobody had. And perfect secrecy, where interception leaves the receiver's probabilities
unchanged, is the measurable form of “no mark of origin”: an origin classifier on crossed material should do
no better than chance. (5) The bit's ties to growth (Kelly) and to heat (Szilard, Landauer) are theorems only
under their conditions; between growth and heat it is analogy (G2).

**Philosophers of science in the lanes.** Campbell: two levels of selection, the inner a proxy for the outer.
Popper: a record is not standing. Peirce: an outside permanency is what makes a test a test. Lloyd: "the unit
of war" is four questions.

---

## 5. Where his words pull apart, or a requirement cannot be met as stated

1. **One rule against «rules do not exist».** «that's the only rule» (turn 27; W2902) against «rules do not
   exist» (C09). The sources separate "no ruler" from "no rules": Lewis shows regularities arising with no
   ruling (G5 §8). Read as «there is no ruling», C09 leaves the one rule standing; he has not said so.
2. **«not a timely status» against «earned, kept».** T13 against 05:28. Aristotle's acquired capacity holds
   both (§3.4). But each expression may «mutate and evolve» (C46): a tag earned on one content may not hold of the
   next. Keeping it unconditionally makes it a record of the past; re-testing makes it timely. Both cannot
   be had in full.
3. **No adjudication by expressions, against winners and «adjudicated».** T01 against C36 and 05:28. In this
   design tests in the basis adjudicate. Whether a procedure in the basis is acceptable where a person
   (turn 29) and an expression (T01) are not, he has not said.
4. **The arbiter against the gate.** C52 «the arbiter of determinism» against turn 29 «no. this must go.».
   The Aristotle reading (an end that directs without gating) is mine.
5. **«always stay two» with crossing.** C46 and C47 together cannot hold in content without a limit on
   crossing: the sources show convergence under unbounded sharing (Levin, Fields, Hoffman, mutual learning,
   Fermi absorption). His words name no limit.
6. **«unbeknownst to either expression» against new sessions as the source.** If the target is the next
   arriving expression, its session can read the repository, so the target is partly made by what it grades
   (Perdomo; Campbell §4.3; Brassard's independence). C51 can be met only with targets from outside the
   repository.
7. **«no mark of origin» in full.** Stripping identifiers does not remove a producer's marks from text
   (Panickssery; Cilibrasi and Vitányi), and replay needs a log that records origin (Fowler; C4 F12). The
   requirement can be met for the receiver's inputs and for metadata, not for every layer. If he means no
   origin anywhere, replay and rollback go.
8. **Markov against telling luck from merit.** One meeting cannot separate luck from merit (Schlag §6;
   Brassard: a single run shows nothing). Pooling evidence across meetings needs state beyond contents,
   which C49 excludes. This design pools inside one step, over a batch of chunks.
9. **«both deterministic and thermodynamic».** A research lane told him these are opposite limits (C36 agent
   text). In Kelly's sense, random steps with a fixed long-run rate, and with a temperature dial (§3.12), they
   are not. The README cuts this sentence from T01 (grounding ledger tension 8); on this angle it is the most
   load-bearing sentence he has said about who judges.
10. **The one rule read literally against «mutate and evolve» and «"pushed" muchhhh sooner».** If every content
    change needs a tag change, most steps are refused (Wolfram; Soros). C56's question is unanswered.
11. **Course against permission.** «goes through each house and process» (turn 37) against «in whatever
    order» (turn 39) and the C28 question. Aristotle's two orders separate them; that reading is mine.
12. **THIS system against "any system".** Tag 12 faces THIS system (T38, T45, C22) while TAGS.md says “In the
    bottom row "a system" means any system, not this one.” (agent's wording). Kant and the biology make tag 12
    testable only against a receiver with its own hand.
13. **`teleonomic` first, end-directedness last.** Deacon puts end-directedness at the coupled level (B
    Against 7), and Mayr's sense makes `teleonomic` lean on `heritable` (F relation 11). The germs column
    holds it first.
14. **Words never edited against zero quotes.** «should never ever be edited» (turn 40) and a ledger «treated
    the same as wills words» (turn 29) against «zero quotes anywhere» (C05).
15. **A gitignored ledger against the one rule on commits.** Turn 29's «git ignored or whatever» against turn 27 and
    item 6 on PR and commit events: a gitignored register cannot show tag changes in commits. This design keeps
    the log on its own ref and makes the register the rebuildable view.
16. **Collecting all tags against the gate.** «the game is to collect all of the tags» (turn 39) against
    «share at least one» (C45): at five tags each, two random expressions share one 97% of the time, and use
    of a mark erodes its variety (Crozier).
17. **Practical use against truth.** If the product's grade is not a proper score on real outcomes, Hoffman's
    theorem says the population evolves to the grade, not to the truth that `falsifiable` and `corrigible` are
    about. Both can be served only by a proper score on outcomes the product actually meets.
18. **«no conflict» against «warfare».** C08 against 05:28, C41–C42, C48. With both graded against a common
    outside outcome the meeting is not zero-sum: no conflict in payoff, competition on the same target. That
    reading is mine.
19. **«every session started» against sub-sessions.** W2823 against Fork 1: the criterion that separates them
    is W2823's own last sentence, a human writing the prompt.
20. **`coherent` against `irreducible`.** In bits one asks each part to be predictable from the rest and the
    other asks each part to carry what the rest lacks (F relation 1). Both hold only in a band.
21. **Philosophical science against computer science.** C10 against C55. They were said of different things
    (works/, a meeting). This design uses computer science for every mechanism and philosophical science for
    what each forces.
22. **milieu/ against C12.** A milieu folder cannot hold the expressions that meet (C12). Here the milieu is the
    board.
23. **C36's direction against the sources.** «acquire certain constituent parts of the loser» against every
    source read: material moves from the better to the worse (RS "crossing"). C36 is hedged throughout.

---

## 6. Forks

Each fork: the options, what each buys and costs, what is unknown, and a pick marked (M) where this angle
gives one.

**F1. Who carries out a meeting** (C50 open). (a) The board in the basis computes and logs; each expression's
own agent does only its own change. Buys: no judge, one agent per expression, the instrument out of reach.
Costs: a basis procedure that runs meetings, which he might count as a gate. (b) Each expression's own agent
does everything, its own scoring included. Buys: nothing outside the two. Costs: no identical apparatus, and
an agent that can reach its own grade (Darwin Gödel Machine). (c) One side's agent takes in the other (a
directed join). Costs: asymmetric; one side adjudicates. (d) The operator by hand. Costs: the gate turn 29
removed. Unknown: whether he counts (a)'s procedure as a party. Pick (M): (a), from Fields' board and
Hoffman's agents.

**F2. Where the target comes from** (C51–C57). T1 outside documents in the product's domain published after
the round starts; T2 operator-posed questions that resolve later; T3 the next arriving expression; T4 held-out
prior art. T1 is cheap and continuous but its relevance depends on the product; T2 is precise but slow (a
forecasting tournament averaged 102 days to resolve; RS) and makes the operator pose each batch; T3 fails
independence; T4 fails novelty. Unknown: the product (C53 names none). Pick (M): T1, with T2 where the
product has questions that resolve.

**F3. The grade.** Raw code length on the same batch (proper, local, additive); normalized gain (comparable
across batches, improper); wins or ranks (can reverse rankings: Rapoport, Seale, Colman, ρ = −0.103; RS).
Pick (M): raw code length, compared only within a batch.

**F4. What crosses.** X1 a part of the giver's text, stripped (no source says which part; producer marks
survive); X2 the giver's predictions where it did better (behaviour, not structure; Hinton, mutual learning;
fewer marks); X3 only the loss signal (the receiver re-studies the target; little crosses from the other);
X4 nothing (grading only; no change from meetings). Pick (M): X2.

**F5. The crossing function.** Fermi at inverse temperature β on the batch margin (one dial from deterministic to
random); a hard threshold (deterministic); proportional and upward only (Schlag's optimum, under bandit
hypotheses that fail here). Pick (M): Fermi, β in the basis.

**F6. Budget and floors.** With a budget and floors: stay two in content, at the price of slower spread and
three more parameters. Without: faster spread and convergence toward sameness. Unknown: values; Levin calls
“the search for optimal binding policies between subunits” open (M2 §A1). Pick (M): with.

**F7. What "moves" covers** (C56 unanswered). (i) Folder moves: automatic, keeps all content change free. (ii)
Every content change: stalls. (iii) Commits to the shared record, with working refs: keeps hidden variation,
publishes on tag change, two refs to manage. Pick: his (item 6 says commits; turn 27 says PR and issue
events, which v4 does not have, having no remote).

**F8. Keeping and losing tags.** K1 never removed (capacities persist; «collect all of the tags»); K2
re-tested when the parts its evidence used change, removed on a decisive failure (Popper); K3 decays without
exercise (Deacon's relaxed selection). Unknown: whether «lost» is meant (not his word).

**F9. Placement.** P1 a folder's full three-tag set is a permission, rightmost wins; P2 two of three; P3 a
strict ladder. P1 fits C28's question; P3 fits turn 37; P2 fits T04's «2-3». Unknown: his answer to C28.

**F10. The register.** A rebuildable view, gitignored (turn 29); committed in the basis (reviewable, every tag
change visible in a diff). Pick (M): committed, if the one rule is read as commits (F7).

**F11. Where the log lives.** Its own ref in the repository (replay, rollback, origin kept out of the shared
tree); files in the basis on `main` (every step becomes a commit to the shared record, which collides with the
one rule); outside the repository (simplest, unversioned). Pick (M): its own ref.

**F12. Which teleonomy.** Pittendrigh's (any end-directed system) or Mayr's (only systems run by a program,
which makes `teleonomic` lean on `heritable`). Unknown: his sense (TAGS.md records it as unsaid).

**F13. Colorization** (T49). Before works, at tag 12 against the basis, plus binding to a use at
configuration; or all at configuration. The first follows C12's account; the second keeps tag 12 free of the
basis. Unknown: whether tag 12 can be tested at all for text (no mirror may exist).

**F14. Works.** Constituents foundational only (C12's account) or any; works carry the twelve tags or none
(T45: tags describe single expressions); a work is an expression of a larger scale (Hoffman's join; C11's
account) or a separate kind (C12's «singular units»). Unknown: C10's question, put to him and unanswered.

**F15. His words and prior art.** In the basis, never edited (turn 40), or outside the repository, retrieved
when invoked (W0097, before v4) with zero quotes in the repository (C05). Unknown: which wins in the eventual
state.

**F16. Wind-eggs.** A session that writes nothing heritable leaves a germ with no tags, or leaves only its
transcript.

**F17. milieu/.** No folder (the board is the milieu) or a folder for the board's working files, never
expressions.

**F18. The schedule.** A random maximal matching per batch (parallel, every eligible expression may meet);
one random pair per batch (sequential, simplest); pairs weighted by the number of shared tags (TAGS.md: not
settled «whether sharing more tags makes any difference»). Unknown: all three change outcomes (Hindersin and
Traulsen); none is shown best (EGTA survey, RS "pairing").

**F19. The human in integration.** The LLM half alone, as within-unit simulation (Fork 1), or the human half
each time (W2823's dyad). The first is cheap and fast; the second costs his time per meeting.

---

## 7. What to build first

On this angle the order is set by three groundings. Aristotle: what is potential is known by being made actual
(Θ 9). Wolfram: what the whole does can only be found by running it. von Neumann and Deacon: the machinery
exists before anything varies inside it, and the variation cannot make it. So, in order (M):

1. **The basis core.** A pinned local open-weight scoring model with the code-length function L (forward
   passes only; checked to give identical numbers on reruns on the same machine; hosted interfaces do not
   return log-probabilities of supplied text, RS "carrier"); the append-only log on its own ref; the register
   as its view; the ID scheme. Everything else is defined through L and the log.
2. **Births and the heritable test, on real sessions.** Turn the next sessions into expressions and measure,
   for each, how many bits of what the session concluded its folder lets a later reader recover. This is item
   11, his settled reason for the redesign, measured directly, and it needs no answer to any open question.
3. **The within-unit tests** (irreducible, coherent; ablation), run on those germs.
4. **One round of meetings, grading only.** No crossing. A target stream that meets the four checks of §3.9
   (which stream is his choice; C53 names the product as the source and no product is named). Measure gate
   selectivity, the spread of grades, and how many chunks a batch needs before a margin is more than luck.
5. **Crossing, with budget and floors,** only after 4. Measure distinctness round by round (the absorption
   check) and bits saved per batch.

---

## 8. Sources

**Read this pass (new):**
- Aristotle, *Physics* II.3 and II.8, Hardie and Gaye translation: https://classics.mit.edu/Aristotle/physics.2.ii.html
- Aristotle, *Physics* III.1 (the kinds of change; motion as the fulfilment of what exists potentially):
  https://classics.mit.edu/Aristotle/physics.3.iii.html
- C. E. Shannon, "Prediction and Entropy of Printed English", *Bell System Technical Journal* 30 (1951) 50–64:
  abstract, §1, §3, §4. Copy: https://sites.socsci.uci.edu/~rfutrell/teaching/itl-davis/readings/shannon1951prediction.pdf
  (Bell Labs listing: https://www.nokia.com/bell-labs/publications-and-media/publications/prediction-and-entropy-of-printed-english/)
- Wolfram Physics Project, technical introduction §6.3 "Causal Invariance":
  https://www.wolframphysics.org/technical-introduction/the-updating-process-in-our-models/causal-invariance
- S. Wolfram, "Multicomputation: A Fourth Paradigm for Theoretical Science" (2021), first 100,000 characters:
  https://writings.stephenwolfram.com/2021/09/multicomputation-a-fourth-paradigm-for-theoretical-science/
  (the page never uses the term "causal invariance" in the part read).
- Background on the definition of causal invariance, from a search: MathWorld's entry
  (https://mathworld.wolfram.com/CausalInvariance.html) and arXiv 2004.14810, not read beyond the search summary.

**Lane notes used** (each reads its primaries and marks its depth): RS; G2 (Kelly, Shalizi, Harper, Landauer,
Szilard, Bennett, the senses of "deterministic"); G4 (Riolo, Crozier, Penn and Számadó); G5 (Lewontin, Hull,
Lloyd, Popper, Campbell, Peirce, Plato, Aristotle, Levin, Deacon, Wolfram); H2 (Hoffman, Prakash, Prentner,
Fields, Glazebrook, Friston, Levin); M2 (Levin 2019, 2022; Szathmáry; Tarnita et al.); P3 (Traulsen et al.;
Hinton et al.; Zhang et al.); Q2 (Brassard et al.; Cleve et al.; Zurek; Wheeler); S2 (Campbell 1997; Popper;
Aristotle Θ; Plato *Sophist*; Deacon 2011; Levin 2022, 2025; Wolfram's ruliad; niche construction); V2 (von
Neumann 1927, 1928, 1944, 1966; Shannon 1948, 1949; Szilard; Landauer; Bennett); C4 (git, Fowler, Schneider,
Shapiro); tags-cross-relation F and B; SPEC-meeting-kernel and its banner.

**Not read, and wanted:** Deacon, *Incomplete Nature*, in full (only sections, via S2, and a secondary account);
Levin's papers end to end; Hoffman, *The Case Against Reality*; von Neumann 1932, Ch. V; Shannon's 1953
mind-reading memorandum; Aristotle *Physics* V (the finer division of change); Wald on sequential tests
(not used); Kauffman beyond S2 §6.2. The quotations from the four pages read this pass came through a
fetching tool that extracts passages on request; the Shannon text was extracted locally from the PDF and
checked line by line.
