# The Meridian: Canonicle's orienting board

## Topic

Canonicle / athens / **Strategy & Operations — Decide** (Discord thread 1556502201751310377), 2026-10-04 to 2026-10-05 CDT. Will opened it to settle the layers and principles from the priorities session's `STATUS.md`. It became a session about the shape of one board that orients judgment across the whole organization. It ended with that board's structure and name settled, and its content and rollout explicitly left for later.

Lineage marks: "Will's words, ID …" means his own message in this thread, with its Discord message ID. "Pasted from a Hermes suggestion" means agent text he pasted; the seal quotes his own words instead. Everything not quoted is Hermes's synthesis and is marked so.

## Founder rulings, verbatim

Will did not say "let me rule." The decisions below are his explicit words, each with the question it answered. They are recorded as his decisions, not as formal rulings.

**What the board is for.** Will's words, ID 1556523594119512115:

> i was more thinking in terms of this just being a way to tilt and properly bias adjudication of open items and gh issues and implementation and all kinds of things that require discretion. the "board" should serve the purpose of being a north star of sorts that orients and helps determine what to even first consider when faced with an open ended decision tree

**The session's focus.** Will's words, ID 1556524492568928289:

> lets just focus on the actual specifications of the board/map, the structure/taxonomy/heirarchy/orthogonality of the constituent parts. that's what we'll angle towards for the duration of this session. let's get the layout right in such a way that it works well across conditions and time.

**What counts as a principle.** Will's words, ID 1556571031752155268, then "correct" (ID 1556572293163917403) to Hermes's read-back that principles are organization-wide while their applications can be local:

> i would rather have principles that can be 100% phrased such that they are guiding and orienting across the entire org. or else it isn't an actual principle.

**The structure.** Will's words, ID 1556577765929648169, overriding Hermes's proposed structure:

> i'm just going to override you here. there is a heirarchy. top is a guiding principle statement. next are three imperatives - one short run, one medium run, one long run. from there it trees into 3 categories of guidance: os, product, oversight.
>
> three layers, twelve objects.

Then, after Hermes pointed out the count, Will's words, ID 1556579079304511569:

> thirteen is right. top one should be "guiding principle statement".

**What this session is about.** Will's words, ID 1556580955429281793:

> no we are working on the board and the structure and the way it is informative to work. this is an architectural question, a skills file question, a repo structure question, a file structure question, a codebase question, etc. so we need to define how it informs work, and we need to figure out what the actual thing is and where it sits. kanban via hermes, something else, etc.

The goal text Will then pasted (record 30009) is pasted from a Hermes suggestion; the words above are his own.

**The name.** Will's word, ID 1556591795666812931, choosing from names Hermes offered:

> Meridian

**What is parked.** Will's words, ID 1556592277999063071:

> we will figure out implementation and propagation later. keep that on the backburner.

**Content is not settled here.** Will's words, ID 1556595555126218795:

> you are not listening to me. i told you repeatedly that we are not establishing the state of the objects in here. this has run its course. seal and produce a review packet.

**How earlier reports count.** Will's words, ID 1556503101450747986 (the opening message):

> Treat the reports as evidence, not my rulings; do not implement anything.

Superseded along the way, kept for the record. "let's just call them evergreen imperatives" (ID 1556514436519436330) was replaced by "let's just ditch the evergreen" (ID 1556538413656842291). His horizon bands "near term is 3-6 months; mid term is 6-24 months; long run 2-5 years" (ID 1556515090776195113) were withdrawn with "yeah nvm ... we don't have to define them explicitly, just imply it" (ID 1556515987321389058). The structure override then named a short-run, medium-run and long-run imperative, without durations.

## Primer

**The arc**

- Will asked to settle the layers and principles from the priorities session.
- He said the board is a north star: it helps decide what to consider first, not who may act.
- We explored kinds of entries and how they relate. Will then set the structure himself.
- The structure is one guiding principle statement, three imperatives (short, medium, long run), and os, product and oversight guidance under each. Thirteen parts.
- Hermes looked at where the board should live and how it reaches agents. Will named it the Meridian and put building it on hold.
- The content of the thirteen parts was left open on purpose.

**Already decided before this session**

- GitHub issues are what authorize work. Nothing here changes that.
- Earlier reports are evidence, not Will's decisions.
- "Initiatives" means the push behind work, not the projects themselves. (Will, experts and advisors session, record 81906.)

**New or changed in this session**

- The board orients judgment. It does not grant permission.
- The structure: three layers, thirteen parts, top part named "guiding principle statement".
- A principle must apply to the whole organization.
- The board's name is the Meridian.
- Building it and rolling it out are on hold.

**Still open**

- What the thirteen parts say.
- Where the Meridian lives and how agents read it. Hermes proposed a file; Will has not decided.
- Whether the "OS first" line in `DECISIONS.md` changes once the Meridian exists.
- How long short, medium and long run are.
- Whether the seal-time readers and the Doriot check should have run (they did not; see below).

**What this review is for**

- Goal: confirm the packet says what Will decided, and nothing more.
- Success: Will confirms the structure, the name, the purpose and what is on hold, and nothing in the packet claims a decision he did not make.
- Failure: the packet presents Hermes's proposals (where it lives, the drafted content, extra vocabulary) as Will's decisions, or the review asks Will to write the content.

## Draft

**Does this session warrant a change? No.** (Synthesis.) Will put implementation and propagation on hold (ID 1556592277999063071) and said the content is not being established here (ID 1556595555126218795). With no content and no rollout, there is nothing to change in any repository yet. The structure and the name are recorded in this seal. When Will reopens implementation, the starting point is the architecture recommendation recorded under "Worth doing".

**Does this session warrant an update to the theory, model, conjecture or framework? No.** (Synthesis.) The session concerns how Canonicle orients its own work, not Obelisk's model. Hermes borrowed the constitutive-to-material idea to discuss ordering inside the board. That was exploration, and Will's fixed structure replaced it. Nothing in MODEL.md, the axes or the geometry seals changes.

## What was decided

(Synthesis, built only from the quoted words above.) The Meridian is Canonicle's orienting board. Its purpose is to tilt discretionary judgment across open items, issues and implementation. It is not an approval system. Its shape is fixed at three layers and thirteen parts:

```text
guiding principle statement
├── short-run imperative
│   ├── os guidance
│   ├── product guidance
│   └── oversight guidance
├── medium-run imperative
│   ├── os guidance
│   ├── product guidance
│   └── oversight guidance
└── long-run imperative
    ├── os guidance
    ├── product guidance
    └── oversight guidance
```

A principle, wherever one appears, must hold across the whole organization. Local rules belong to the work they govern. The content of the thirteen parts, how the Meridian is built and how it reaches agents are not decided.

## What is open, and why

**Where the Meridian lives and how agents read it.** (Synthesis.) Hermes investigated this read-only and recommended a single file owned by Will at the root of canonicle-build, `MERIDIAN.md`. Each heading level would be one layer, with stable slot names (`gps`; `short`, `medium`, `long`; `short/os` and so on). GitHub would show it, and git would keep its history. One-line pointers would sit in `AGENTS.md`, the Hermes operator's issue-filing skill, and the Ideate and packet-review contracts. An optional issue line, `Meridian: <slot> — <why>`, would link work to the Meridian; no code would read that line. Will has not adopted this, and he parked implementation.

VERIFIED facts behind the recommendation, at canonicle-build `b6fd1b2`, canonicle-oversight `3b81384` and Hermes core `5616564`:
- Hermes kanban treats a parent card as a prerequisite. A child waits until its parent is done (`hermes_cli/kanban_db.py` lines 1632–1680), so it cannot hold a standing hierarchy.
- Its event log has no author field.
- Listing cards recomputes their status.
- Setting one config key (`kanban.default_assignee`) would start handing unassigned cards out as work.
- The Codex sessions that Noyce and Groves run already load the build's root `AGENTS.md`; their session logs show it. The priorities report's statement that no governing text reaches the pens is therefore wrong for `AGENTS.md`.
- "The board" already means GitHub issues in `AGENTS.md` and `DECISIONS.md`. Calling this "the Meridian" avoids the clash.

**`DECISIONS.md` line 29**, "The agent OS is the priority until the founder says otherwise," overlaps the Meridian once it exists. This is parked with propagation.

**The content of the thirteen parts.** Not established, on Will's direction. Hermes drafted content from Will's recorded words against that direction. The draft is listed under provenance as a correction, not as a proposal for review.

**The other `STATUS.md` decisions** (research ownership, when issue selection follows the board, the advisory seat amendment to canonicle-build #580) were not taken up. Will narrowed the session to structure (ID 1556524492568928289).

**Seal-time readers and the Doriot check did not run.** VERIFIED: the installed dialogue-lane plugin offers only `catalogue_dropdown`, `launch_ideate`, `start_curator_pass`, `close_review` and `finish_review`. It has no seal step, and DL listens only in `#dialogue`. The Doriot seal-directory delegate is "ordered for #589" and not implemented (`mini/WORKER.md`). This packet therefore carries no blind reader reports and no delegate verdict. That is an objection to its completeness, recorded here rather than resolved by wording.

## Worth doing

(Opinion, not a work order.)
- **When Will reopens implementation**, start from the file-based recommendation above. Cost: one new file, four one-line pointers, no code. It depends on Will's content and his decision on the overlap at `DECISIONS.md:29`.
- **Wire the seal step into DL** so a founder "seal" in Athens launches the readers and the delegate the contract describes. That belongs to `#hermes`, not this room.

## Not worth doing, and why

- **Hermes kanban as the Meridian's home.** Its links are prerequisites, not containment. It logs no author. It is one setting away from dispatching work.
- **Thirteen standing GitHub issues.** They would mix guidance with authorization on the one board that authorizes work.
- **Copying the content into each agent's prompt or skill.** Five copies drift, and `AGENTS.md` itself calls a duplicated fact a defect.
- **Doriot judging work against the Meridian.** Its contract blocks only for concrete breakage; strategy objections do not belong in merge review.
- **Explicit horizon bands now.** Will withdrew them; the structure names the horizons without durations.

## Corrections of Hermes in this session

Hermes read "authority" as permission until Will said the board is a north star (ID 1556523594119512115). Hermes used "higher" loosely (ID 1556540603200700457). Hermes treated a local extraction rule as a principle (ID 1556571031752155268). Hermes proposed its own four-view, no-fixed-hierarchy structure until Will overrode it (ID 1556577765929648169). Hermes twice moved toward writing the thirteen parts' content: first proposing to draft them (answered at ID 1556580955429281793), then drafting them anyway (answered at ID 1556595555126218795). Hermes did not warn that a pasted goal loses its field structure when line breaks are lost.

## Record

Discord thread 1556502201751310377, first founder message 1556503101450747986 (2026-10-04), last 1556595555126218795 (2026-10-05). The turn-by-turn record is in the Hermes ideate profile's session store, session `20261004_220739_bb93ea69`. Sources read during the session: priorities export `~/exports/priorities-session-2026-10-04/` (`STATUS.md`, `REPORT-LAYERS.md`, `REPORT-PRIORITIES.md`); the experts and advisors session; canonicle-build `AGENTS.md`, `DECISIONS.md`, `mini/run.py`, `mini/doriot.py`, `mini/WORKER.md`, `mini/dialogue_lane/`; canonicle-oversight contracts; Hermes kanban and goal code. Cache artifacts (evidence, not authority): `board-architecture/ARCHITECTURE.md` and `MERIDIAN.sample.md` (blank skeleton), `meridian-draft/MERIDIAN.draft.md` (content drafted against direction), and `board-statement-test/` and `principle-screen/` (superseded exploration).
