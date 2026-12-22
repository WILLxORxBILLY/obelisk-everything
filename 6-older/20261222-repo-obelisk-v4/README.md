# Obelisk v4 — Context, Invariants & Research Workspace

**Current State (December 9, 2026) — Start in [`context/`](context/README.md).** Parked on this date while `obelisk-v6` work proceeds; what is checked, what is hypothesis and what is open is in [`context/04-ledger/status-and-open-horizon.md`](context/04-ledger/status-and-open-horizon.md#parked-2026-12-09).

## 1. Repository Split & Role (Dec 8–9, 2026)

- **Non-Code Context & Meaning Repository (`obelisk-v4`):** This repository holds the architectural, theoretical, and primary-source research context for Obelisk v4 — stratifying the locked pre-cutoff mathematical floor, toolchain-agnostic software translation principles, literature syntheses, empirical audits, post-cutoff architectural hypotheses, and the open horizon ledger under [`context/`](context/README.md).
- **Operational Code Lives Separately:** Product and engine source code will live in a **separate future pure-code repository** (not yet created; unversioned name open). [`context/01-invariants/verification/CoreInvariants.lean`](context/01-invariants/verification/CoreInvariants.lean), [`core_invariants_verify.py`](context/01-invariants/verification/core_invariants_verify.py), and [`SHA256SUMS`](context/01-invariants/verification/SHA256SUMS) reside here strictly as a **temporary hash-locked verification exception (`A1`)** until that operational code repository exists.
- **Lane Boundary:** `obelisk-v4` is **not a theory of everything**; `obelisk-v5` and `obelisk-v6` remain separate lanes.

## 2. Methodological Standard (The Antirule & Vocabulary Hygiene)

- **The Antirule:** No claim carries standing by quote provenance, operator attribution, or narrative momentum. Every active statement in [`context/`](context/README.md) stands strictly on Lean `4.36.0` kernel checks, exact rational verification against matched rival controls, or verified primary-source evidence. Historical quotes record design intent and open questions, not mathematical or engineering fact.
- **Retired Vocabulary & Claim Tiers:** Active documentation retires `"proved"` and `"rulings"` as positive explanatory labels in favor of **`kernel-checked`** (with explicit axiom footprints) and non-destructive **`obstruction`** records. External literature and thinker mappings keep established source claims (`EST`), formal candidate bridges (`FCB`), and software analogies (`ANA`) strictly separated.

## 3. Directory & Reading Order

| Order | Path | Epistemic Standing | Contents |
|---|---|---|---|
| **0** | [`context/README.md`](context/README.md) | **Active Entrypoint** | Full 4-tier map, pre-cutoff vs. post-cutoff boundary, complete file index, and external archive pointers. |
| **1** | [`context/01-invariants/`](context/01-invariants/00-checkpoint-overview.md) | **Locked Mathematical Floor** | Polycausal premises, preserved pre-cutoff v1 snapshot (`CoreInvariants.lean`, `35` `#print axioms` checks + `9` exact-rational rival controls), and the **active v2 number-free floor** ([`verification/number-free/lean/ObeliskCore_NumberFree.lean`](context/01-invariants/verification/number-free/lean/ObeliskCore_NumberFree.lean): `144` theorem declarations (`258` kernel theorem constants, counting compiler-generated lemmas), kernel-checked on Lean `4.36.0` core only, `[propext]`-only, `0` `Classical.choice`/`Quot.sound`/`sorry`, zero `Nat`/`Int` before `§8. Readout`, closing `W1–W10`, `R1–R3`, and Moore-guarded cyclic feedback `Tr_K` / `TracedDiagram`), [`05-upstream-pointers.md`](context/01-invariants/05-upstream-pointers.md) (`obelisk-v6` through `2adb782`), and [`SHA256SUMS`](context/01-invariants/verification/number-free/SHA256SUMS). |
| **2** | [`context/02-software-architecture/`](context/02-software-architecture/operational-principles.md) | **Locked Translation Principles** | Five toolchain-agnostic software principles preserving Tier 1 invariants ([`operational-principles.md`](context/02-software-architecture/operational-principles.md)), stopping strictly prior to Forks 1–4. |
| **3** | [`context/03-research/`](context/03-research/cycles-blankets-babbling.md) | **Syntheses, Audits & Hypotheses** | Primary-source weaves, substrate/numerical/blinding/landscape audits, [`grounding-thinkers.md`](context/03-research/grounding-thinkers.md), [`selection-dynamics.md`](context/03-research/selection-dynamics.md), [`llm-nondeterminism-and-replay.md`](context/03-research/llm-nondeterminism-and-replay.md), [`post-cut-probes.md`](context/03-research/post-cut-probes.md), [`product-and-outreach.md`](context/03-research/product-and-outreach.md), [`non-git-architecture-hypothesis.md`](context/03-research/non-git-architecture-hypothesis.md), and [`operadic-symtft-capsule-hypothesis.md`](context/03-research/operadic-symtft-capsule-hypothesis.md) + [`verification/`](context/03-research/verification/VERIFY.sh) (`87` zero-number theorem declarations, `185` kernel theorem constants, across `OperadicSymTFT_Tests.lean` and `CapsuleRuntime_Consolidation.lean`; the four-state cell against `obelisk-v6` in [`v6-link/`](context/03-research/verification/v6-link/); and every cited source that used to live only in agent scratch or Downloads, captured in [`sources/`](context/03-research/sources/README.md); recorded strictly as **post-cutoff hypotheses, not decisions**). |
| **4** | [`context/04-ledger/`](context/04-ledger/status-and-open-horizon.md) | **Epistemic Ledger & Errata** | [`status-and-open-horizon.md`](context/04-ledger/status-and-open-horizon.md) (Locked Floor, Killed/Retired Items, Un-Specced Ideas, and **Open Forks 1–4**: `Git+jj` retired; `Pijul CLI` and the native two-scope store both open for Fork 1; `FormalGen` strictly a test project), [`errata-root-files.md`](context/04-ledger/errata-root-files.md), and [`words-not-yet-held.md`](context/04-ledger/words-not-yet-held.md). |
| **5** | [`TAGS.md`](TAGS.md) & Root Houses ([`germs/`](germs/README.md) → [`foundational/`](foundational/README.md), [`system/`](system/README.md), [`works/`](works/README.md)) | **Un-Specced Conceptual Framing** | Preserved untouched in their Nov–Dec 2026 state (`A3`/`A4`). The 12 tags, the One Rule, and folder placement rules remain **un-specced candidate ideas** (zero tags enter the future pure-code repository until formally specified), and **Forks 1–4 stay open**. |

---

## Historical Origin Notes (Nov 25 – Dec 6, 2026 — Pre-Cutoff Verbatim Scaffolding)

> **Historical Note:** The verbatim Nov 25 – Dec 6 notes below are preserved intact as pre-cutoff conceptual scaffolding.
> Every divergence superseded by the Dec 8–9 locked floor, repository split, and Antirule is cataloged in [`context/04-ledger/errata-root-files.md`](context/04-ledger/errata-root-files.md).

# The design so far

This file states what Will has settled, in his words, as of 2026-11-26. Where this file and his
words disagree, his words win.

Each quote gives where it comes from. `T13` is a turn of the session of 2026-11-26; "turn 27" is
a turn of the session of 2026-11-25. Both are kept verbatim in obelisk-v3
(`inbox/handoff-20261126/TURNS.md` and `inbox/handoff-20261125/CAPSULE.md`). "Report" means a
statement of his that survives only as quoted in obelisk-v3's
`reports/expression-architecture.md`, because that part of the transcript was lost.

## Why this exists

"we have never taken a real hard look at our own system and architecture. i think it's been a
huge reason for failure modes … some realllly good math is achieved and/or some really sharp
conceptual reasoning/framing. it gets 'pushed'. to where? idk canon or something … however
invariably the next agent i talk to doesn't even know it exists. it makes me think that we should
really define the process for something having it's place in the program sorted and
dispositioned. many things i think can get 'pushed' muchhhh sooner than they have been."
(turn 27)

## The unit

The unit is an **expression**. "let's consider each 'idea' actually an expression. expression is
the unit of activation in the system … expression is the word for the unit that generalizes."

- "there is one agent per expression … the expression's agent is the dyadic evolution of the
  expression. the dyad is human-LLM. so effectively each expression starts out with a new
  session. every session started gets this treatment." Later, on who the agent is: "not to say
  that an expression is sealed and then the fate solely of evolution. no, that was the whole
  point of 'one agent per expression' and 'agent' meaning LLM, human, or both, or neither
  (deterministic process)." (2026-12-03 UTC)
- "there is only one type of expression. expressions don't impose their adjudication on other
  expressions." (T01)
- Expressions "die out or evolve". (Report)
- "there is no superseding there is no ruling. there are only expressions and attributive tags.
  rules do not exist." (2026-11-27 UTC)
- Simulation happens at two levels. "the simulation happens between expressions. as far as the
  system is concerned, this is the evolutionary mechanism.. within units there is also simulation
  but that stays confined to to boundaries of that unit's competencies. subagent would be this,
  the latter, the within unit simulation." (Report) So a sub-session is part of its expression
  and is never an expression of its own.
- Two expressions that meet stay two. Asked whether after meeting they stay two, become one, or
  either: "Yes I would say that they always stay two. Which is not to say that each individual
  expression doesn't mutate and evolve" (2026-11-27 UTC).
- What crosses between two expressions carries no mark of where it came from; the one that
  receives it holds it as its own. Put to him from Levin (a signal crossing carries "no metadata
  ... marking its origin", so the receiver holds it as its own): "this is crucial. yes."
  (2026-11-27 UTC)
- "importantly i want this to be treated like a markov process" (2026-11-27 UTC).
- On state: "'state' to my mind only applies when there is a substrate and activation. if the
  unit is expression then state is confined to literally what that expression expresses. if the
  unit is a kernel where the two expressions meet and compete, the state is that juxtaposition so
  to speak. if the unit is a work, the state is such as well." (2026-11-27 UTC)
- The step of that process is the kernel. Asked whether one meeting of two expressions is one
  step, with what each expresses afterward depending only on that juxtaposition: "yes"
  (2026-11-27 UTC).
- On what an earlier session called cases, "a list of times where conflict resolved or
  reconciled" (turn 43): "as i think about it these are just instances of [expression] v
  [expression] simulations. there is no conflict. there is no 'resolution'. there is only
  evolutionary game theoretical simulations." (2026-11-27 UTC)
- "these simulations are very much a hands off approach, letting the nature of the varying
  expressions and their states contend with one another autonomously, as evolution of cells does
  in a biological system … where the expressions are germed and developed and then
  systematically exposed to different probes and forced to contend with other forces.... i.e.
  quantum babbling." (2026-12-03 UTC) And: "people launch new sessions left and right with
  different questions and lines of inquiry with varying degrees of depth and breadth, etc. then
  the expressions must survive one another. this is a game theoretical process." (2026-12-04 UTC)

## Tags

An expression carries tags.

Tags decide which expressions meet: two expressions meet when they share at least one tag
("yes, share at least one", 2026-11-27 UTC). See `TAGS.md`.

"nothing in the folders should say anything about the tags. there should be one repo-wide
directory for what the tags are and what they mean and what certain assortments of tags permit
for an expression folder's placement. this need not exist in any of the actual folders where the
expressions are being placed." (2026-11-27 UTC)

That directory is `TAGS.md`, at the root. Its name, and its being one file at the root, are the
head agent's choice; he has not ruled on either.

## The one rule

"few starter ideas on this. super easy one is that there's a tag schema for PRs and issues. no
issue happens or PR event without a tag changing. that's the only rule. … just a really simple
system like that with only one rule (we presuppose the notion we're trying to sort things cleanly
as poss): the rule is that nothing moves without at least one change in tag configuration so to
speak. … spitballing here." (turn 27)

## Also settled

These are things he has decided. They are not rules; there is one rule.

- **Where an expression sits is decided by its tags**, and it can move. "the idea itself can
  move between conceptual formal and foundational. an idea that is merely a concept need not
  remain a concept forever" (turn 54). Which assortments of tags permit which placement is not
  settled; it belongs in `TAGS.md`.
- **Status is read from tags, never from a folder.** "do away with live and archive. the status
  can be deduced from the tagging schema" (turn 45).
- **Flat below the top folders.** "we're gonna go mostly flat architecture below this initial
  folder layer … besides 3-5 files at each of 4 roots, they will be many folders, one for each
  'thing' -- 'thing' being something that is tagged, definitionally … just starts as a germ and
  goes through each house and process." (turn 37)
- **An expression has a permanent ID that is not its path, and shared code does not live inside
  an expression.** Both agreed at turn 55.
- **No one person gates what becomes established.** On a rule that only he could set canon:
  "no. this must go." (turn 29)
- **In the eventual state there are no quotes anywhere.** "in the eventual state of the repo it
  would be … to have any quotes anywhere. like zero quotes anywhere. it's fine for now while
  we're building" (2026-11-27 UTC). So the quotes in these files are scaffolding for the build.
- **Two words are retired as labels.** "i want to do away with 'proved' as a known explanatory
  label. it explains nothing and shows nothing other than the numbers follow their own rules."
  And "rulings": "i think it connotes a lack of counterfactuality." (turn 28)

## Folders

`germs/`, `conceptual/`, `formal/`, `foundational/`, then `system/` and `works/`. Each has a
README. No README in a folder says anything about the tags.

- Between `formal/` and `foundational/` sits a fork he placed on purpose, about practical use.
  See `formal/README.md`.
- `foundational/` is open.
- "system/ the folder is the basis. works/ the folder is where the constructions live. the
  expressions as singular units never live anywhere besides the folders from germs to foundational.
  this is good and right. there's a lot more to settle on these last two folders, but our current
  understanding is right." (2026-11-27 UTC)
- Earlier, on the same two folders: "'system' and 'works' are entangled right now. indeed this is
  probably a decision fork" (T49). The forks from that time are laid out in obelisk-v3 at
  `research_notes/expression-architecture/system-works-fork/SYNTHESIS.md`.
- There are no underscore folders here and no folders inside `system/`. What those would be is
  not settled. There are ideas about them, not a configuration.

## Open

- What `foundational/` is, beyond its three tags.
- What more there is to settle about `system/` and `works/`, including whether binding an
  expression to a context comes before or after it is configured into a work.
- What a meeting between two expressions is, and what it changes in each.
- What the whole is for. "what purpose does this whole system even have, or at least intend to
  have?" (T49) Later, in a session on Obelisk as a startup: "i'd want it to help ordinary people
  and ordinary teams perhaps, systematically legitimize and contextualize and formalize their
  ideas and expressions. plainly, i am envisioning a product that can democratize the
  formalization of research and idea evolution. the obelisk v4 push is very much in this vein."
  (2026-12-03 UTC)
- How tags are earned, kept and adjudicated. Of the game theoretical simulations: "this is how
  tags will be earned, kept, adjudicated, etc." (2026-11-27 UTC)
- Which assortments of tags permit which placement.
- The name and form of the tag directory.
- What underscore folders are, and whether there are any.
- What folders, if any, sit inside `system/` and `works/`.
- The ID scheme for expressions.
- Replacement words for "proved" and "rulings".
- Whether the sessions may know. "i'm starting to think that under no circumstances should the
  LLMs ever even remotely understand that they are being game theorie'd" (2026-12-06 UTC). Not
  settled; "starting to think" is his wording.
- Three words he has named as missing: "plasticity is a word we've been missing"; "ingress and
  egress too" (2026-12-06 UTC). What each names here is not settled. Said while reading Hartl,
  Zhang, Hazan and Levin, "Heuristically Adaptive Diffusion-Model Evolutionary Strategy"
  (doi:10.1002/advs.202511537), and the Levin lab page
  `drmichaellevin.org/research/spatial.html`.

## Parked

Who or what judges between expressions. "it's a question of, in the toy world we build, what is
evolutionarily adaptive? i am not prepared to answer this just yet … in many respects this is
obelisk's Big Question. we do not have enough to answer this yet." (T01)

His later words on this (2026-11-27 UTC), not yet a configuration. On each meeting: "I really love
the idea being prediction of something else, something that is unbeknownst to either expression,
and both expressions must predict the thing on their own terms. This makes each simulation
gradable so to speak". On where the standard comes from: "Well this is where the human operator
comes in I believe. That is the arbiter of determinism. There ought to be a 'thing' or goal the
whole system is directed by, this being the form of direction meaning the standard of grading".

Then: "Just presume that there is a source of determinism that sits in a superposition in and
outside the system. In via the new LLM sessions which introduce new expressions. Out in the sense
that the system itself evolves naturally. In via a targeted type of product or something that the
owner of the repo wants the repo to ultimately produce. There are just different levels and forms
of this depending on how you're observing it" (2026-11-27 UTC).
