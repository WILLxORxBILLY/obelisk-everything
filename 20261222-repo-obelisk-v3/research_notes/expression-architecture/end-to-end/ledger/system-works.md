# system/ and works/: ledger of his words

## Scope (mine)

This ledger covers what Will has said about the last two folders of obelisk-v4: `system/`, which
he now calls "the basis", and `works/`, "where the constructions live". It covers what each folder
holds, configurations of expressions, colour and context ("colorize"), and the fork he saw between
the two folders. It runs from 2026-11-25, when the folder that became `system/` was first named
`systematic`, to 2026-11-27, his last words that bear on either folder; nothing he typed from then
through 2026-12-01 touches them. After checking and merging it holds 52 statements. All but one
were checked word for word in `inbox/v4-vision-corpus/`: the words archive
(`all-will-words.jsonl`), the 2026-11-25 capsule (`sealed/CAPSULE-20261125-0N.md`), the
2026-11-26 turns (`sealed/TURNS-536517ec-0N.md`) and the current session's turns
(`turns-current/turns-0N.md`). The exception is two short fragments from a stretch of 2026-11-25
whose transcript is lost; they survive only as quoted in `reports/expression-architecture.md` and
are marked. Statements mainly about tags, meetings or who judges are kept only where they bear on
these two folders, and are marked "adjacent". "Expression", "system", "basis" and "work" mean here
only what he has said in this design; nothing from the v3 theory is carried in. Times are UTC and
come from the corpus files. The report's clock times for 2026-11-26 and 2026-11-27 are off by up to
two hours and are not used.

## His words, in time order

[mine] Each bullet gives the ref (capsule turn of 2026-11-25, T-turn of 2026-11-26, C-turn of the
current session, and the W-number in `all-will-words.jsonl` where there is one), the time, and
where the text was checked when that is not the archive. "Put to him" or "He was answering"
introduces agent text, quoted; pieces of agent text are joined by "…", and bold marks in agent
text are dropped. His words follow as a blockquote, exactly as he typed them; "[…]" marks a cut I
made, either of text on another topic or of an insult. Notes after a quote are mine.

### 2026-11-25, the capsule session

- **Capsule turn 29. 2026-11-25 08:42 UTC.** [mine] Checked in `sealed/CAPSULE-20261125-02.md`;
  not in `all-will-words.jsonl`, which skips messages that open with a quoted block.

  Put to him (agent, turn 27; he quoted it inline): "One ledger file in the repo, with one line
  per thing: its tags and where it lives. check.py generates a short "what's established" page
  from it. Agents read that page at session start, the same way they read AGENTS.md."

  > glossed over this but absolutely yes 100%. i want this to also be git ignored or whatever and be treated the same as wills words.
  >
  > also on your "One limit I'd keep. The canon tag can only be set by a ruling from you, as it is now. Everything below that, agents can move themselves." ... no. this must go.

  [mine] This was a ledger for the v3 repo, before any v4 folder existed. Three turns later he put
  "the ledger" in the folder that became `system/` (turn 32). The second paragraph is about who
  may move things and belongs to another topic.

- **Capsule turn 30 = W2766. 2026-11-25 08:50:28 UTC.**

  He was answering (agent, turn 29): "The ledger is built and treated like your words: generated,
  gitignored, local. It's committed on a branch, but my safety check blocked the merge into main,
  so it needs your go-ahead." … "Should I merge the ledger branch into main and push to both
  remotes?"

  > no you have no idea where my head is at. i'll just keep axing stuff till i tell you it's time to organize what's left. […]

  [mine] The ledger stayed unmerged on a v3 branch. The rest of the message asks for a word cloud.

- **Capsule turn 31 = W2767. 2026-11-25 08:59:36 UTC.**

  > Just follow along unless i ask q.
  >
  > […]
  >
  > secondly there are only 4 folders.
  > developmental
  > experimental
  > formal
  > systematic
  >
  > make those changes and then which folders should be wrapped into each of those four?

  [mine] The first appearance of the folder that became `system/`. The cut line is about v3's
  `engine/`.

- **Capsule turn 32 = W2768. 2026-11-25 09:08:36 UTC.**

  He was answering (agent, turn 31): "| `systematic/` | `engine/` | The running implementation of
  the model: the code every experiment calls. |" … "`engine/` could go under `formal/` if you read
  "systematic" as process (checks, sealing, tooling). Then `tools/` and `.agents/` would be
  `systematic/`".

  > now, systematic is in its own category of sorts. this is where the ledger should live, it is where wills words, tools, .agents, and other systematic things go. importantly it will also be where the taxonomy will go for the tags.
  >
  > also replace developmental with "conceptual"
  >
  > now show me what this looks like

- **Capsule turn 34 = W2772. 2026-11-25 09:23:06 UTC.**

  He was answering (agent, turn 33): "| `systematic/` | the ledger, your words, the tag taxonomy,
  `tools/`, `.agents/` |".

  > now we will consider each folder not under systematic in a radically different way than we are today. and actually do away with experimental/ as a folder. […]

- **Capsule turn 38 = W2779. 2026-11-25 09:49:51 UTC.**

  He was answering (agent, turn 37): "`systematic/` is separate: the ledger, your words, the tag
  taxonomy, tools and agent skills live there." … "You said "4 roots". That fits `notional`,
  `conceptual`, `formal` and `constitutive` as the houses a thing passes through, with
  `systematic/` standing apart."

  > change "constitutive" to "foundational"
  > and here is is:
  > conceptual to formal to foundational
  > tags aren't any of these yet
  > and actually yeah, do away with "notional"
  >
  > it is just conceptual to formal to foundational
  >
  > and they there's the system. "systematic" prob not the word well use but essentially this is where the spinal cord of context and other stuff will be.
  >
  > think hard: is this intelligible to you?

  [mine] The agent's reply read it as "The system stands apart. It isn't a house a thing passes
  through. It carries the context every agent starts with, your words and the tooling, and it is
  what knows where every thing is." He did not answer that reading; his next message (turn 39)
  was about label folders.

- **Capsule turn 40 = W2781. 2026-11-25 10:16:25 UTC.**

  > and then at the systematic level it is just things that you can considered finalized but not un-overturnable. interestingly this should also be where will words and like a research library should be too. because importantly its not about necessarily things that are true or right forever, but the exact things that aren't edited anymore. they are either superseded or they rule. e.g. wills words the words themselves should never ever be edited, but they can be demoted. the words the same either way. same goes for a library of research mostly. it's published already and is a test/comparison/benchmark as much as it is knowledge

  [mine] "they rule" is his word for standing here, not a rule. Two later words change this: "i
  dont want "finalized"." (turn 51) and "there is no superseding there is no ruling" (W2921,
  2026-11-27). The agent's reply put it as "things that are no longer edited"; that phrase is the
  agent's, though later agent texts and the report repeat it as his.

- **Capsule turns 41 and 42 = W2782 and W2783. 2026-11-25 10:17:08 and 10:17:14 UTC.**

  He was answering (agent, turn 40): "So the split between the levels is editable against fixed.
  … At the system level nothing is changed; things are only ranked against each other." … "An idea
  that has collected its tags would land here the same way: frozen as it stands, and open to being
  superseded later by something else."

  > yeah.... in a word: "precedence"

  > for system

  [mine] The two messages are six seconds apart, so the second was most likely typed before he saw
  the agent's reply to the first ("Say the word and I'll rename it to `precedence/`."). The agent
  renamed `systematic/` to `precedence/`.

- **Capsule turn 43 = W2786. 2026-11-25 10:22:35 UTC.**

  He was answering (agent, turn 42): "Renamed. The four folders at the repo root are now
  `conceptual/`, `formal/`, `foundational/` and `precedence/`."

  > honestly we could treat it just like that: live/ archive/ cases/ ... with cases being a list of times where conflict resolved or reconciled.
  >
  >
  > and then the other two folders prior-art/ and idk something for novel interpretations or primary sources idk

  [mine] "like that" follows his word "precedence"; the agent then read `cases/` as "the record of
  each time a conflict was resolved or reconciled, the way case law works." The fifth folder he
  leaves unnamed, with two "idk"s.

- **Capsule turn 44 = W2787. 2026-11-25 10:26:41 UTC.**

  > i think maybe there needs to be another folder. with all the scripts tests runtimes whatever else. idk.
  >
  > […]

  [mine] The cut paragraph asks for a research pass on how leading programs lay out their work.
  The folder asked for here became `works/` (turns 46 and 48).

- **Capsule turn 45. 2026-11-25 18:26 UTC.** [mine] Checked in `sealed/CAPSULE-20261125-02.md`;
  not in `all-will-words.jsonl` (it opens with a quoted block).

  Put to him (agent's research report, turn 44): "Where it disagrees:" … "`live/` versus `archive/`
  as folders. Being in force is a status. Every institution checked leaves the record where it is
  and computes "in force" from the supersession links." … "Dissolving the importable model code
  into idea folders. In Lean and Python a file's import name is its path, so shared code needs one
  stable location." … "Your question about another folder: yes, and it's two things. One is a
  top-level tooling area, with the environment files at the root. The other is one stable home for
  the importable model code and Lean source, with unit tests alongside."

  > […]
  >
  > agreed that shared code needs a stable location. this was the notion behind systems/ folder
  > so i do think it should just be systems/ not precedence. and yes do away with live and archive. the status can be deduced from the tagging schema

  [mine] The cut paragraph answers the report's point on empty folders (folders topic).

- **Capsule turn 46 = W2788. 2026-11-25 18:35:44 UTC.**

  He was answering (agent, turn 45): "One thing to keep in mind for `systems/`: it now holds two
  kinds of thing, the shared importable code and the finalized records. They can sit side by side,
  but the code gets edited and the records don't, so they need separate subfolders with different
  rules."

  > so for shared code and scripts and runtimes etc, i do agree that should be own folder. env/ ?

  [mine] The agent advised against `env/` on code grounds (tools skip a folder of that name by
  default, and the import name would read as environment variables).

- **Capsule turn 47 = W2790. 2026-11-25 18:40:17 UTC.**

  He was answering (agent, turn 46): "I'd avoid `env/`; my pick is `runtime/`." … "| `machinery/` |
  same contents, less technical |" … "| `shared/` | emphasizes that ideas import from it |"

  > meh don't love any of those tbh

- **Capsule turn 48 = W2792. 2026-11-25 18:40:52 UTC.**

  Put to him (agent, turn 47): "Fair. A different batch, my pick first:" … "`apparatus/`: the lab
  sense, the equipment the ideas are run on." … "`works/`: as in "the works", the moving parts."

  > works

  [mine] Put to him: six names for the folder of shared code, scripts and runtimes (`apparatus/`,
  `operational/`, `instruments/`, `stack/`, `rig/`, `works/`); Will: "works". The gloss, "as in
  "the works", the moving parts", is the agent's.

- **Capsule turn 49 = W2794. 2026-11-25 18:41:20 UTC.**

  > let's think about the systems name

- **Capsule turn 50 = W2796. 2026-11-25 18:42:36 UTC.**

  He was answering (agent, turn 49): "With the shared code now in `works/`, what's left in that
  folder is back to what you described before: things that are no longer edited and either rule or
  are superseded, your words, the research library, the cases, plus the tag list and the ledger.
  "Systems" no longer describes that. My pick is `record/`, as in "on the record"."

  > why not canon/ ?
  > also remember back to what was described for this folder. list off what will be in it

  [mine] The agent had also offered `precedent/`, `standing/`, `register/`, `docket/` and
  `corpus/`.

- **Capsule turn 51 = W2798. 2026-11-25 18:45:35 UTC.**

  He was answering (agent, turn 50): "Why not `canon/`: because of what else goes in the folder.
  "Canon" means "this rules". But the folder also holds things that have been superseded, other
  people's published work, and your raw words" … "What you described for this folder, in order of
  when you said it:" … "1. The ledger" … "2. Your words" … "3. The tag taxonomy" … "4. `.agents`
  and other agent context: the "spinal cord of context"." … "5. Tools: said early on. These now
  belong in `works/`." … "6. Finalized things" … "7. A research library." … "8. `cases/`" … "9.
  `prior-art/`" … "10. Something for primary sources or novel interpretations".

  > okay organize it. prior-art and cases/ are in for sure. ledger/ ?
  > i dont want "finalized".
  > also agreed canon sucks. just call it system/ for now

  [mine] He drops his own word "finalized" from turn 40. The name `system/` is "for now".

- **Capsule turn 52 = W2800. 2026-11-25 18:46:26 UTC.**

  Put to him (agent, turn 51): "| `ledger/` | Generated view of what's established | Gitignored |"
  … "| `words/` | Your words, verbatim | Gitignored as now. This also covers "primary sources":
  yours are the primary source |" … "| `TAGS.md` (a file) | The tag list and what earns each |" …
  "The "finalized" things need no folder at all." … "Agent context can't move here. `AGENTS.md`,
  `CLAUDE.md` and `.agents/` are found by the tools only at the repo root." … "Should I create
  `ledger/` and `words/`?"

  > yes

  [mine] Put to him: create `ledger/` and `words/` inside `system/`; Will: yes. Folding "primary
  sources" into `words/` and the `TAGS.md` file were the agent's; it withdrew both itself at turn
  55 (its items 8 and 1).

- **Capsule turn 55 = W2804. 2026-11-25 18:51:49 UTC.**

  Put to him (agent, turn 54): "1. An idea needs a permanent ID that isn't its path." … "2. Shared
  code must not live inside ideas. A moved folder breaks every import from it. That's already
  handled by `works/`." … "One question this opens: what decides which area an idea is in?"

  > agree with 1 and 2. and on your one question: THE TAGS […]

  [mine] Put to him: shared code must not live inside an idea, and that is "already handled by
  `works/`"; Will: agree. An insult is cut.

- **Capsule turn 56 = W2806. 2026-11-25 18:57:14 UTC.**

  Put to him (agent, turn 55, eleven things it had missed; those on this topic): "7. Tags apply
  inside `system/` too. Your words are never edited but can be demoted; things there rule or are
  superseded. That standing has to come from tags as well, not just for ideas." … "8. I closed a
  folder you left open. You said "something for novel interpretations or primary sources idk". I
  folded it into `words/` on my own." … "9. Prior art is a benchmark, not just a library. You said
  it's "a test/comparison/benchmark as much as it is knowledge". I filed it as reading material." …
  "10. The invariants tag is a cross-idea check. An idea's invariants "must not conflict or must be
  reconciled" against every other idea's, and the reconciliations are what `cases/` records."

  > from your 11: 6 8 9 10 11 4 5 are unequivocally true. let's deliberate the rest now

  [mine] Put to him: items 8, 9 and 10 (among seven); Will: unequivocally true. Item 7 was left for
  deliberation and never taken up: at turn 58 the agent still listed "7 (tags inside `system/`)"
  as open, and his next words went to item 1 and then to tags.

- **Capsule turn 59 = W2811. 2026-11-25 19:04:25 UTC.**

  He was answering (agent, turn 58): "Done. Each of the three roots now has a README and its label
  folders" … "Still to deliberate from the list: 2 (the line carrying the tag's name), 3 (one idea
  folder with slots from all three areas), and 7 (tags inside `system/`)."

  > yes this is right. do it. matter of fact let's take this to obelisk-v4 new repo altogether.

  [mine] obelisk-v4's first commit (`c9d6ffc`, after "Yes, commit" at turn 60) had an empty
  `works/` and a `system/` holding `prior-art/`, `cases/`, `ledger/` and `words/`, the last two
  ignored by git.

### 2026-11-25, evening: the lost stretch (report only)

- **`reports/expression-architecture.md` §2, items W1 and W2, marked "today".** [mine] 2026-11-25,
  evening; the transcript is lost. LINEAGE §4 (agent text) places these words between 20:30 and
  21:03 UTC.

  > is where the model will live

  > literally in the system's current state, what works

  [mine] The report writes them as: works "is where the model will live", and works is "literally
  in the system's current state, what works". That the subject is `works/` is the report's framing;
  only the quoted words are his, and they cannot be checked against a transcript. The report does
  not say what "the model" is, and I do not supply it.

### 2026-11-26, session 536517ec (T-turns)

- **T02 = W2827. 2026-11-26 00:06:47 UTC.** [mine] Also in `sealed/TURNS-536517ec-01.md`.

  He was answering (agent, T01): "What's left is mechanics: where tag changes are recorded (4), the
  label set and area rule (5), where the code store sits (6), how a principle becomes shared code
  (7). Next I'd take 4, because every other mechanic writes to that record. My pick there: each tag
  change is a small tracked file, and the git-ignored ledger you described is a view built from
  them."

  > […] this is not a good way to disposition. fork 1 is right. fork 2 you found a paradox and expected a clean answer. the rest of them you're just being […] reductionist. rewind. […]

  [mine] "the rest of them" are forks 3 to 7 of the first research report. Fork 6 was "Where the
  code store sits", with the pick "the store is inside `works/`"; fork 7 was "How a principle
  becomes shared code"; fork 4 was whether the record of tag changes is tracked, with the ledger as
  a view of it. Insults cut.

- **T05 = W2830. 2026-11-26 00:11:08 UTC.**

  He was answering (agent, T04), among thirteen proposed tags: "| `works/` | `runs`, `current`,
  `relied-on` | It executes and its checks pass today; it is the one in use now; other expressions
  import it. |" … "| `system/` | `in-force`, `superseded` | Your "superseded or they rule". |" …
  "Do the three `works/` tags match what you mean by "what works"?"

  > FUCKING ONE TAG AT A TIME

  [mine] He refused the batch, not these tags by name. No tag for `works/` or `system/` was
  proposed again.

- **T13 = W2838. 2026-11-26 00:26:09 UTC.** Adjacent.

  He was answering (agent, T12): "Is the second `germs/` tag `activated`…?"

  > […] tags are not a timely status. they are fundamental. the changing nature of them within a system only has to do with simulating them against the system itself, that is simulation on both levels. […]

  [mine] The agent took this to strike "every status-shaped tag I proposed earlier (`current`,
  `in-force`, `superseded`)", and called it "Your rule"; that word is the agent's. An insult is
  cut.

- **T17 = W2842. 2026-11-26 00:33:55 UTC.** Adjacent.

  He was answering (agent, T16): "Is the third `germs/` tag `goal-directed`…?"

  > goal directed is the one i think that, if indeed unlocking a new folder event, is the one that should be in reference to the system itself. so maybe this is the logic for each folder: 3 tags, orthogonal, one of them having to do with sort of congruence or compatibility with the system.
  >
  > at any rate, "goal-directed" it is

  [mine] He does not tie "the system" here to the `system/` folder.

- **T19 = W2845. 2026-11-26 00:41:12 UTC.** Adjacent.

  He was answering (agent, T18): "Tag one for `conceptual/`: `unifying`" … "What it says: the
  expression brings two or more distinct things under one."

  > i'm with you here i think in spirit. idk about"unifying" being a self referential tag though. i think at the level of conception there may be a more fundamental label that doesn't imply yet the existence of a system bigger than the expression itself

- **T22 = W2848. 2026-11-26 00:48:10 UTC.** Adjacent.

  He was answering (agent, T21): "Is `falsifiable` the `conceptual/` tag that faces the system?"

  > no, falsifiable/ is what theoretically makes it a candidate for facing any system. it says nothing of which system, just that theoretically it is plausibly system-facing

- **T28 = W2854. 2026-11-26 04:09:15 UTC.** Adjacent.

  He was answering (agent, T27): "Tag one for `formal/`: `substrate-independent`".

  > […] then think about what is most fundamental to formal yet distinct to conceptual, and still not a reference to any system. […]

- **T38 = W2864. 2026-11-26 05:41:42 UTC.**

  Put to him (agent, T37, a grid line he quoted inline): "indexable: it can be tied to this
  system".

  > hallucination. "this" should be "a". correct me if i'm wrong here
  >
  > […]
  >
  > just another thought: i think there is a level at which we start taking "system" to mean not just any system but THIS system. and precisely i think that is what tag 12 of foundational should be, attribution-wise.
  >
  > again i should emphasize my instinct here. that something can be formally whole still without saying which system it does or does not correspond to.

  [mine] Tag 12 is the third `foundational/` tag. Said as "just another thought", with two "i
  think"s.

- **T42 = W2868. 2026-11-26 06:21:25 UTC.**

  He was answering (agent, T41): "Is the third `formal/` tag `realizable`?"

  > yeah, realizable it is. internal messy thought not certain language: zooming out its like yes, there are design choices. alas there are no solutions only tradeoffs if you want to claim the mantle of determinism or like practicality or whatever. obelisk is meant to have practical use. one example of this is that the model is in hilbert space, while "practical use" means fundamentally like having utility in 3+1. in the back of my head this whole time my intuition has been yes sure lets traverse dimensions using math and formalisms and everything.... but we must build a bridge back to "reality" as defined by worldly application. all to say that yes, this is a clear-eyed choice to make this fork be right here, between formal/ and foundational/.
  >
  > […]

  [mine] A fork placed between `formal/` and `foundational/`, an hour before he raised the
  `system/`-`works/` fork (T49). Whether the two are one fork was put to him at T49 and is
  unanswered.

- **T45 = W2871. 2026-11-26 06:33:19 UTC.**

  He was answering (agent, T43 and T44): "`instantiable`: at least one located case of it could
  exist." … "`realizable`: some system could carry out all of it." … "I still lean to the whole,
  because your point was practical use." … "Must tag 9 guarantee a system that carries the whole
  expression, or one located case of it? Buttons: The whole system, One located case".

  > i mean remember we are still talking about a single unit of expression, not any sort of package of operational utility. so still yes i believe the bridge on 9 is locatability like you're describing. then the bridge from foundational to "system" (which should be finally taken as "this" system)..... is not only the plausibility of locality, but the locality with respect to THIS system.
  >
  > anyway, yeah, we're still describing attributes of a singular expression, not a configuration of multiple. that's essentially what will go in "works" but we're far from being able to define that cleanly yet

  [mine] He chose the located case over the agent's lean. Whether "system" in quotes means the
  folder or the system in general he does not say.

- **T48 = W2876. 2026-11-26 07:00:00 UTC.**

  He was answering (agent, T47): "My offer is `compositional`." … "It prepares `works/`. You said a
  configuration of several expressions belongs there. Only expressions whose meaning is built from
  parts can be parts themselves without their meaning shifting." … set aside: "`canonical` | It
  would read as "in canon", which is about this system".

  > okay there's some really good stuff here. two things: it is not "canonical" and i want you to redo the research pass but this time give exactly zero consideration towards any description of foundational that i previously gave. you're reasoning should come from the arc of the settled architecture and tags thus far, the understanding of what the "works" folder will contain (actual configurations of expressions plural, applied), and basically just use this and see what you come up with. again, mute my prior descriptions and language around foundational

- **T49 = W2877. 2026-11-26 07:20:08 UTC.**

  He was answering (agent, T48): "After the fourth column comes `works/`, where several expressions
  are configured and applied." … "So the fourth column is the last thing true of one expression
  alone: it can bear weight. Others can be put with it and it can be used." … "Is the first
  `foundational/` tag `robust`?"

  > okay we're getting warmer here. there's still more to consider however. your derivations are quite sound by my reading, based on what you were reasoning from. now there is a new consideration, which i am glad you forgot but can now consider. that is the folder between foundational and works..... "system" or whatever the latest was. remember i am totally unsure on this folder name and many other things about it. another thing i'm unsure of is whether it naturally follows from foundational. in a sense, given that it so far has been described as where unedited language and prior art and things like that exist.... in a sense it is what will "colorize" the..... idk (here's where i get fuzzy).... does the colorization of the expression happen before the expression is configured into a work? or after? in one sense, an installable codebase is uncolorized. it needs inputs before it can really "do" anything. in another sense, that same codebase will probably fail operationally if not designed with some color and context and end use cases in mind. so in more ways than one, to my mind, "system" and "works" are entangled right now.
  >
  > indeed this is probably a decision fork. it is probably where a tradeoff must be conceded, which is to say, like, what purpose does this whole system even have, or at least intend to have?
  >
  > i'm going to leave the rest open ended for now. this is more than sufficiently complex, still after the above being stated, to warrant an insanely deep research pass. so that is what you must do now. you must do, probably, the deepest research pass of this entire session. you must use subagents as needed and as you choose. you have no time or token budget. you must not settle for approximations. you must, instead of approximations and caveats, not stop the whole research process until you have located and identified precise seams of uncertainty, forks of design choice. treat "this is what you should do, but here are some caveats" as the utter failure mode of the research pass - optimize for what i am instead getting at here, knowing that alas there are no solutions, only tradeoffs. and the best design choices are made with humility in this plus conviction on purpose. that's the formula for actually being able to stick to a choice in perpetuity.
  >
  > […]

  [mine] "colorize" has no object; the sentence breaks off at "the.....". "expression" and "work"
  are his v4 words here.

- **T50 = W2881. 2026-11-26 08:10:00 UTC.**

  Put to him (agent, T49 at 07:48): "The pass found twelve forks and twenty-three open seams, and no
  answer." … "The twelve forks" … (1) "Items enter by passing a gate, or by having happened"; (2) "One
  store or several"; (3) "Standing sits on the item, beside it, is computed, or shows only in use";
  (4) "A work consults the record, or the record governs the work"; (5) "The record is read freely,
  or is a test"; (6) "When the particular is bound, and who supplies it"; (7) "A unit is kept
  ignorant of its use, or fitted to it"; (8) "What makes it work is written beforehand, or settled
  when applied"; (9) ""It works" belongs to a unit, or only to a configured whole"; (10) "Mature the
  units first, or build a thin whole first"; (11) "Inside a work, expressions keep their standing or
  give it up"; (12) "What it is for". … "The ones everything else waits on:" … "Is this fork the
  same one you placed "right here, between formal/ and foundational/" an hour earlier, or a second
  one?" … "Did your instruction to mute your descriptions of foundational also cover "tag 12 is
  THIS system"?" … "Does "configurations of expressions, applied" replace "shared code and
  runtimes", contain it, or sit beside it?" … "Is a work itself an expression?" … "Question: When
  you asked what this whole system is for, did you mean the repository's architecture? Buttons: The
  architecture, The model".

  > good research pass here. really great work. i recognize your forks after a cursory scan as valid and legitimate. not taking questions just yet. […]

  [mine] Put to him: the twelve forks; Will: "valid and legitimate", "after a cursory scan". He
  picked no side and answered no seam. The cut part asks for a checkpoint and handoff and ends in
  an insult. The same synthesis said "The middle of Fork 7 breaks on your own rule", meaning his
  turn-40 words about things that "aren't edited anymore"; he has stated one rule, and that is not
  it.

### 2026-11-26 09:05, end of that session

- **W2900. 2026-11-26 09:05:41 UTC.** [mine] Also in the paste at C03
  (`turns-current/turns-01.md`). The report dates it "about 10:25 UTC"; the archive time is used.

  He was answering (agent, end of the 2026-11-26 session, as pasted at C03): "obelisk-v4, as it
  stands (commit aff0430)" … "Two things in there are my reading and not your word".

  > […] DID WE SETTLE WHAT THE UNDERSCORED FOLDERS ARE? NO. WE DECIDED THEY ARE PROXIES. WHY ARE THEY STILL THERE? WHY DOES SYSTEM/ HAVE FOLDERS? DID WE SETTLE WHAT THOSE FOLDERS ARE? NO. WE HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION. […]

  [mine] That listing still showed `cases/`, `prior-art/`, `ledger/` and `words/` inside `system/`.
  The agent then removed those four folders and their two .gitignore lines, and rewrote the
  `system/` README to give his statements as ideas, not contents (`756894f`); the `works/` README
  followed (`053f92f`).

### 2026-11-27, session 032cd83c (C-turns)

- **C04 = W2915. 2026-11-27 01:09:48 UTC.** Adjacent.

  He was answering (agent, C04): "My pick is two edits to the root README, both in your exact
  words: add the proxies sentence, and replace "Tags are not folders." with your sentence. Do I make
  them?"

  > nothing in the folders should say anything about the tags. there should be one repo-wide directory for what the tags are and what they mean and what certain assortments of tags permit for an expression folder's placement. this need not exist in any of the actual folders where the expressions are being placed.

  [mine] Kept here because turn 32 said the folder that became `system/` is where "the taxonomy
  will go for the tags". This asks for "one repo-wide directory" outside "the actual folders where the
  expressions are being placed"; it does not say where.

- **C05 = W2916. 2026-11-27 01:32:19 UTC.** Adjacent.

  Put to him (agent, C05): "Name and form. You said "directory"; I made it one file at the root
  called `TAGS.md`. Both are marked in the README as not ruled on." … "My pick is to commit this to
  obelisk-v4's `main` as one commit. Commit?"

  > okayyyy yes commit. but like, in the eventual state of the repo it would be […] to have any quotes anywhere. like zero quotes anywhere. it's fine for now while we're building

  [mine] Put to him: commit the tag directory as one file at the root; Will: yes. Kept here for its
  bearing on "wills words" in the system folder (turns 32, 40). A slur is cut.

- **C07 = W2918. 2026-11-27 01:35:05 UTC.**

  Put to him (agent, C07): "You have given two purposes so far, for two different things:" … "The
  repository: good work gets "sorted and dispositioned" sooner, and "the next agent" knows it exists
  (turn 27)." … "The model: "obelisk is meant to have practical use" (T42)." … "Did you mean the
  architecture, the model, or both?"

  > idk. read the research pass. what did its findings suggest we have over and above foundational/ ?

- **C08 = W2920. 2026-11-27 01:40:09 UTC.** Two inline replies.

  Put to him (agent, C08, the first line he quoted): ""Never edited" and "rules" are two separate
  things. Every item is unedited from the moment it exists. Which item rules is a separate, movable
  layer. Where the two were kept in one place, the ruling layer is the part that decayed."

  > what the fuck are you even talking about "which item rules" ? who decided that would ever be a "layer"?

  Put to him (agent, C08, the second line he quoted): "Use writes back. Cases, your "times where
  conflict resolved", are written by applied wholes. So the record sits downstream of works/ as well
  as upstream, and the line becomes a loop."

  > as i think about it these are just instances of [expression] v [expression] simulations. there is no conflict. there is no "resolution". there is only evolutionary game theoretical simulations.

  [mine] The brackets are his. The report and `README.md` print "resolution" and "layer" in single
  quotes; he typed double quotes. The agent's C08 text had also asked: "does an expression that
  holds every tag ever move into that record, or does the record only hold things about
  expressions?" He answered that in effect at C12.

- **C09 = W2921. 2026-11-27 01:44:06 UTC.**

  Put to him (agent, C09): "Item 4 goes. There is no record of "what use decided", because nothing
  is decided. What you once called cases are runs of one expression against another." … "My reading
  is that "superseded or they rule" is the same thing, an outcome of those simulations and nothing
  anyone records. Is that right?"

  > there is no superseding there is no ruling. there are only expressions and attributive tags. rules do not exist. for works/ these will be, in other words, expressions of expressions. they will be congifurations of an expression or multiple or whatever. find better language for this, and get at the meaning of what i'm trying to say. what is the works/ folder?

  [mine] The spelling "congifurations" is his. He turns down even the agent's softer reading ("an
  outcome of those simulations"). The agent then read "rules do not exist" "as being about things
  that rule" and left "The one rule" section in the README (C10); he has not confirmed that
  reading.

- **C10 = W2922. 2026-11-27 01:50:14 UTC.**

  Put to him (agent, C10): "Here is what I take you to mean: a work is itself an expression. Its
  material is other expressions, one or several, configured and put to work. So `works/` holds no
  second kind of thing." … "My reading is yes to this, from "there are only expressions and
  attributive tags": is a work itself an expression, with its own session and its own tags?"

  > you need to actually get back to philosophical science here that's the best grounding. the Levin's and Deacons and Hoffmans of the world. the computational biologists. the Wolframs. and then the plato and aristotlean understandings. as well as the von neumann and shannon interpretations of this. like we should always kind of be thinking along these lines

  [mine] He did not answer yes or no.

- **C11 = W2923. 2026-11-27 02:05:13 UTC.**

  Put to him (agent, C11): "Across these lines the same structure keeps appearing, and it gives
  `works/` a meaning: a work is what forms when whole expressions are coupled so that each
  constrains the others. The result is one expression at a larger scale, and it is the same kind of
  thing as its parts." … "My pick is "coupling", because it is the one that makes "works" mean work.
  Does coupling carry what you mean, or is combination closer?"

  > i wasn't interested in changing the name of the folder. this is good conceptualization though. so tell me what does foundational bridge to? is the bridge to works/? and then system/ is sort of a separate thing unto itself like a shared basis?

  [mine] He took "coupling" as a new folder name and declined it. "this is good conceptualization"
  answers the agent's account, which is in the agent's words, drawn from Levin, Hoffman, Deacon,
  Maynard Smith and Szathmáry, Wolfram, von Neumann, Aristotle and Plato.

- **C12 = W2924. 2026-11-27 02:20:29 UTC.**

  Put to him (agent, C12): "Foundational bridges to `works/`. That bridge is "becomes part of". A
  foundational expression is one that can be coupled with others, and a work is that coupling." …
  "`system/` stands apart as a shared basis. The relation to it is "is read against", and no
  expression moves into it." … "On this reading, tag 12 is where an expression gets located against
  the basis, and `works/` is where it then goes." … "Not known" … "Whether works write anything back
  into the basis." … "Whether a work, being an expression, starts again at `germs/`." … "Whether
  your tag 12 thought still stands after you muted your descriptions of foundational at T48." … "My
  reading is that "THIS system" means the whole thing, the basis plus every expression running on
  it, and that the folder `system/` holds only the basis." … "Is that right, or is "THIS system" the
  basis alone?"

  > system/ the folder is the basis. works/ the folder is where the constructions live. the expressions as singular units never live anywhere besides the folders from germs to foundational. this is good and right. there's a lot more to settle on these last two folders, but our current understanding is right. but before we get there we need to finish off the final three tags

  [mine] Put to him: the two relations above; Will: "this is good and right" and "our current
  understanding is right". "becomes part of" and "is read against" are the agent's words. He speaks
  of "the folder"; whether "THIS system" is the basis alone he does not say in so many words.

- **C22 = W2938. 2026-11-27 03:35:49 UTC.** Adjacent.

  Put to him (agent, C22): "Tag 12, the `foundational/` tag that faces a system. I am working from
  your earlier thought, "locality with respect to THIS system" (T45), and from today's "system/ the
  folder is the basis"." … "So being located in THIS system means being measurable in its units." …
  "Is tag 12 `commensurable`?"

  > no. this is a tough one. how do we say it has a fitness-orientation towards THIS system, or something more specific than A system, while still keeping it in generalizable language?

  [mine] After the T48 muting, he again asks for tag 12 to face THIS system.

- **C26 = W2943. 2026-11-27 03:54:33 UTC.** Adjacent.

  Put to him (agent, C26): "Here are five in the same territory, each with an exact definition." …
  "`embedded`" … "It says "inside", and you settled that single expressions never live in
  `system/`." … "My pick among the five is
  `reciprocal`, and I still rank `projective` above all of them."

  > […] these are awful options. think along the lines of non invertible symmetries and projective and chiral and like something being amenable to a specific system, more so than just any system

  [mine] An insult is cut at the start. Tag 12 became `chiral` ("i'm sold on chiral.", W2952).

- **C35 = W2955. 2026-11-27 05:08:18 UTC.**

  Put to him (agent, C35): "One housekeeping item is not about the tags. obelisk-v4 holds all of
  today's decisions uncommitted: `covariant`, `coaxial`, `chiral`, the basis and constructions
  statements, and your words on each." … "My pick is to commit that now as one commit, so the tag
  set as it stands is saved before we move on. Commit?"

  > yeah

  [mine] Committed as `156e33f` (C36), which put "system/ the folder is the basis" and `works/` as
  "where the constructions live" into the root, `system/` and `works/` READMEs.

- **C40 = W2964. 2026-11-27 20:23:33 UTC.**

  He was answering (agent, C40): "A. Shared ground, each scored on itself. This is your 2026-11-21
  run." … "What the shared ground is. In your run, sharing the interior was the whole effect. In v4
  the nearest thing is `system/`, and you have not said expressions meet there." … "My pick is A,
  because it is the only one already run in your own model and it has no party ruling on another."

  > i did not ask you to fucking impose your understanding of "expression" in the v3 repo onto how we're using expressions here in v4

  [mine] The agent then said its option A "carried the v3 model's meaning over" and that its
  "shared ground" unknown "came from the same place" (C41). So the idea of `system/` as the ground
  where expressions meet came from v3, not from him.

- **C46 = W2970. 2026-11-27 20:56:44 UTC.** Adjacent.

  Put to him (agent, C46): "They stay two. Each comes away as it was or with a tag configuration
  changed. Nothing is joined." … "They become one. A construction of the two, which is what `works/`
  is for." … "Either, depending on the meeting." … "After two expressions meet, do they stay two,
  become one, or either? My pick is stay two, because you've said single expressions never leave
  `germs/` to `foundational/`, and joining is already what a work is."

  > Yes I would say that they always stay two. Which is not to say that each individual expression doesn't mutate and evolve

  [mine] So a meeting does not make a construction. How a construction does form he has not said.

- **C48 = W2972. 2026-11-27 23:10:26 UTC.**

  Put to him (agent, C48): "Is the state one expression, the meeting pair, or the whole set of
  expressions? My pick is the whole set, because whom an expression can meet depends on which others
  share a tag with it at that moment."

  > what state? "state" to my mind only applies when there is a substrate and activation. if the unit is expression then state is confined to literally what that expression expresses. if the unit is a kernel where the two expressions meet and compete, the state is that juxtaposition so to speak. if the unit is a work, the state is such as well. […]

  [mine] He names a work as one of three units, each with its own state. The report prints this
  without "what state?", with 'state' in single quotes, and dates it "about 21:20 UTC"; the archive
  time is 23:10:26.

- **C52 = W2976. 2026-11-27 23:36:37 UTC.**

  Put to him (agent, C52): "Where does the thing to be predicted come from: `system/`, another
  expression, or something in the world not yet known to anyone? My pick is `system/`, because it
  is "the basis", and you once said of a library held there that it "is a test/comparison/benchmark
  as much as it is knowledge"."

  > Well this is where the human operator comes in I believe. That is the arbiter of determinism. There ought to be a "thing" or goal the whole system is directed by, this being the form of direction meaning the standard of grading

  [mine] He did not take `system/` as the source. This and the next bullet belong mainly to the
  question of who judges; they are kept for what they say about purpose, T49's question.

- **C53 = W2977. 2026-11-27 23:44:31 UTC.**

  Put to him (agent, C53): "Does the operator set one goal for the whole system, from which the
  things to be predicted follow, or pose the thing to be predicted at each meeting? My pick is one
  goal for the whole system" …

  > Just presume that there is a source of determinism that sits in a superposition in and outside the system. In via the new LLM sessions which introduce new expressions. Out in the sense that the system itself evolves naturally. In via a targeted type of product or something that the owner of the repo wants the repo to ultimately produce. There are just different levels and forms of this depending on how you're observing it

  [mine] "the system" here is the whole, not the folder. These are his latest words that bear on
  "what purpose does this whole system even have" (T49).

## Where it stands now (mine)

His latest word governs. Where a later word changes an earlier one, both refs are given.

### Settled

- **`system/` the folder is the basis.** W2924 (C12). He first asked it: "and then system/ is sort
  of a separate thing unto itself like a shared basis?" (W2923, C11). He said "yeah" to committing
  it into v4 (W2955, C35).
- **`works/` the folder is where the constructions live.** W2924.
- **Single expressions live only in the folders from `germs/` to `foundational/`, so never in
  `system/` or `works/`.** "the expressions as singular units never live anywhere besides the
  folders from germs to foundational" (W2924). This answers, in effect, the agent's C08 question
  whether an expression that holds every tag ever moves into "that record".
- **`foundational/` bridges to `works/`; `system/` stands apart as a shared basis that no
  expression moves into.** First his two questions (W2923). Then put to him in the agent's words
  ("becomes part of"; "is read against", "no expression moves into it"); Will: "this is good and
  right. there's a lot more to settle on these last two folders, but our current understanding is
  right." (W2924).
- **The folder is `works/`, and it is not to be renamed.** "works" (turn 48, W2792), chosen from
  the agent's list; "i wasn't interested in changing the name of the folder." (W2923).
- **Tags describe one expression, not a configuration of several.** "we're still describing
  attributes of a singular expression, not a configuration of multiple." (T45, W2871).
- **There is no superseding and no ruling.** "there is no superseding there is no ruling. there are
  only expressions and attributive tags. rules do not exist." (W2921, C09). This changes turn 40
  (W2781): "they are either superseded or they rule".
- **Standing is not a folder.** "and yes do away with live and archive. the status can be deduced
  from the tagging schema" (capsule turn 45). After W2921 he has not said what status is left to
  deduce.
- **Shared code needs one stable place of its own and does not live inside an expression.**
  "agreed that shared code needs a stable location" (turn 45); "for shared code and scripts and
  runtimes etc, i do agree that should be own folder" (turn 46, W2788); "agree with 1 and 2" (turn
  55, W2804) to the agent's "Shared code must not live inside ideas … That's already handled by
  `works/`." Where it lives now is open (below).
- **Nothing inside `system/` is a settled configuration.** "WHY DOES SYSTEM/ HAVE FOLDERS? DID WE
  SETTLE WHAT THOSE FOLDERS ARE? NO. WE HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION." (W2900).
  This turns "prior-art and cases/ are in for sure" (turn 51) and the "yes" to creating `ledger/`
  and `words/` (turn 52) into ideas.
- **Prior art is "a test/comparison/benchmark as much as it is knowledge".** His words (turn 40,
  W2781); put to him as item 9, "Prior art is a benchmark, not just a library"; Will:
  "unequivocally true" (turn 56, W2806). Whether `system/` holds prior art is an idea only (W2900).
- **The folder "for novel interpretations or primary sources" was left open, and the agent was
  wrong to close it.** Item 8, "unequivocally true" (turn 56). It is still unnamed.

### Leans (his hedges kept)

- **The system as context.** "and they there's the system. "systematic" prob not the word well use
  but essentially this is where the spinal cord of context and other stuff will be." (turn 38,
  W2779). Not repeated since.
- **What a construction is.** "that's essentially what will go in "works" but we're far from being
  able to define that cleanly yet" (T45); "the understanding of what the "works" folder will contain
  (actual configurations of expressions plural, applied)" (T48); latest: "for works/ these will be,
  in other words, expressions of expressions. they will be congifurations of an expression or
  multiple or whatever. find better language for this" (W2921). The agent's account ("a work is
  what forms when whole expressions are coupled so that each constrains the others. The result is
  one expression at a larger scale") got "this is good conceptualization though" (W2923); no wording
  is settled.
- **Colorize, and the fork.** "in a sense it is what will "colorize" the..... idk (here's where i
  get fuzzy)"; ""system" and "works" are entangled right now"; "indeed this is probably a decision
  fork. it is probably where a tradeoff must be conceded" (T49, W2877).
- **How to choose at the fork.** "knowing that alas there are no solutions, only tradeoffs. and the
  best design choices are made with humility in this plus conviction on purpose. that's the formula
  for actually being able to stick to a choice in perpetuity." (T49).
- **Cases are simulations.** "as i think about it these are just instances of [expression] v
  [expression] simulations. there is no conflict. there is no "resolution". there is only
  evolutionary game theoretical simulations." (W2920, C08).
- **Tag 12 faces THIS system.** "i think there is a level at which we start taking "system" to mean
  not just any system but THIS system. and precisely i think that is what tag 12 of foundational
  should be" (T38, W2864, "just another thought"); "the bridge from foundational to "system" (which
  should be finally taken as "this" system)..... is not only the plausibility of locality, but the
  locality with respect to THIS system" (T45). After the T48 muting: "how do we say it has a
  fitness-orientation towards THIS system, or something more specific than A system" (W2938, C22)
  and "something being amenable to a specific system, more so than just any system" (W2943, C26).
- **A work is a unit with its own state.** ""state" to my mind only applies when there is a
  substrate and activation. … if the unit is a work, the state is such as well." (W2972, C48).
- **Purpose and direction.** "obelisk is meant to have practical use" (T42, under "internal messy
  thought not certain language"); "idk" (W2918, C07); "Well this is where the human operator comes
  in I believe. That is the arbiter of determinism. There ought to be a "thing" or goal the whole
  system is directed by" (W2976, C52); "Just presume that there is a source of determinism that sits
  in a superposition in and outside the system. … In via a targeted type of product or something
  that the owner of the repo wants the repo to ultimately produce." (W2977, C53).
- **Two earlier glosses of `works/`, report only.** "is where the model will live"; "literally in
  the system's current state, what works" (2026-11-25, lost stretch). Never repeated, never
  withdrawn.

### Rejected

Details and refs are in "Rejected or refused" below.

- `precedence` as the folder's name (turn 45).
- `live/` and `archive/` (turn 45).
- `canon/` as the name (turn 51).
- The word "finalized" (turn 51).
- The agent's names for the code folder (`runtime/`, `machinery/`, `shared/`; then five more) and
  for the system folder (`record/` and five more) (turns 47, 48, 50, 51).
- A new name for `works/` (W2923).
- Folders inside `system/` presented as settled (W2900).
- A "layer" for which item rules (W2920); superseding and ruling altogether (W2921).
- Carrying v3's meanings in, including `system/` as the ground where expressions meet (W2964).
- Forks 3 to 7 of the first research report, including where the code store sits and how a
  principle becomes shared code (T02).

### Changed by his later word

- **The name.** "systematic" (turn 31, W2767) → ""systematic" prob not the word well use" (turn 38)
  → "precedence" "for system" (turns 41 and 42) → "systems/ not precedence" (turn 45) → "why not
  canon/ ?", then "also agreed canon sucks. just call it system/ for now" (turns 50 and 51) → "i am
  totally unsure on this folder name" (T49) → "system/ the folder is the basis" (W2924). The name
  has not been confirmed past "for now".
- **Where the folder sits.** "systematic is in its own category of sorts" (turn 32); "and they
  there's the system" (turn 38) → "the folder between foundational and works" and "whether it
  naturally follows from foundational" (T49) → "a separate thing unto itself like a shared basis?"
  (W2923) → "system/ the folder is the basis", with `foundational/` bridging to `works/` (W2924).
- **What it holds.** Turn 32: the ledger, "wills words, tools, .agents, and other systematic
  things", and "the taxonomy will go for the tags". Turn 38: "the spinal cord of context and other
  stuff". Turn 40: "the exact things that aren't edited anymore. they are either superseded or they
  rule", his words, "a research library". Turn 43: `live/`, `archive/`, `cases/`, `prior-art/` and
  an unnamed fifth. Turn 45: `live/` and `archive/` out, and shared code "was the notion behind
  systems/ folder". Turns 46 to 48: shared code to its own folder, `works`. Turn 51: `prior-art`
  and `cases/` "in for sure", "ledger/ ?", no "finalized". Turn 52: yes to `ledger/` and `words/`.
  Then W2900: ideas, not a configuration. W2920 and W2921: no conflict, no resolution, no
  superseding, no ruling. W2924: the basis. His latest words do not say what the basis holds.
- **Tools and scripts.** In the system folder (turn 32) → "another folder. with all the scripts
  tests runtimes whatever else. idk." (turn 44) → "own folder" (turn 46) → "works" (turn 48) →
  `works/` as "where the constructions live" (W2924). Whether tools and shared code still go in
  `works/` he has not said.
- **The tag taxonomy.** In the system folder (turn 32) → "one repo-wide directory", outside "the
  actual folders where the expressions are being placed" (W2915) → one file at the root, `TAGS.md`,
  the agent's choice, committed on "okayyyy yes commit." (W2916).
- **Cases.** "a list of times where conflict resolved or reconciled" (turn 43); "in for sure" (turn
  51); item 10, the reconciliations recorded in `cases/`, "unequivocally true" (turn 56) → an idea
  (W2900) → "these are just instances of [expression] v [expression] simulations. there is no
  conflict. there is no "resolution"." (W2920).
- **His words in the system folder.** The ledger "treated the same as wills words" (turn 29);
  "wills words" there (turn 32); "should never ever be edited, but they can be demoted" (turn 40);
  yes to `words/` (turn 52) → an idea (W2900); "in the eventual state of the repo it would be […]
  to have any quotes anywhere. like zero quotes anywhere. it's fine for now while we're building"
  (W2916); no superseding or ruling, so no demotion by standing (W2921). Whether and where his words
  are kept in v4 he has not said.
- **What goes in `works/`.** "scripts tests runtimes whatever else" (turn 44) → "shared code and
  scripts and runtimes etc" (turn 46) → report only: "is where the model will live", "literally in
  the system's current state, what works" → configurations of several (T45, T48) → "congifurations
  of an expression or multiple or whatever" (W2921) → "where the constructions live" (W2924). The
  latest governs: constructions, of one expression or several.

### Open

- **What `system/` holds,** now that superseding, ruling and cases are gone (W2920, W2921) and its
  folders are ideas (W2900): "there's a lot more to settle on these last two folders" (W2924).
- **Whether "THIS system" is the basis alone, or the basis plus every expression on it.** The
  agent's question at C12; his answer speaks of "the folder" only.
- **Whether a construction is itself an expression.** The agent asked at C10; his answer sent it to
  "philosophical science" (W2922). Against: "the expressions as singular units never live anywhere
  besides the folders from germs to foundational" (W2924). For: "expressions of expressions"
  (W2921); "this is good conceptualization though" (W2923) to "one expression at a larger scale";
  a work as a unit with its own state (W2972).
- **How a construction forms,** given that two expressions that meet "always stay two" (W2970).
- **Whether a construction starts in `germs/`, and whether it writes anything back into the
  basis.** The agent's "Not known" (C12).
- **Colorize: before or after an expression is configured into a work** (T49). `README.md` and
  `works/README.md` list it as open.
- **What the whole is for** (T49). "idk" (W2918); later leans at C52 and C53.
- **Whether the `system/`-`works/` fork is the fork "between formal/ and foundational/"** (T42) or
  a second one. Put to him at T49; "not taking questions just yet" (T50).
- **Whether "configurations of expressions, applied" replaces, contains or sits beside "shared code
  and runtimes",** and so where shared code, scripts and runtimes live now. Put to him at T49;
  unanswered.
- **The twelve forks.** "valid and legitimate", "after a cursory scan" (T50); none answered.
- **Whether tags apply inside `system/`** (item 7, turn 55; never deliberated). Tags describe one
  expression (T45) and none lives there (W2924), but he has not drawn that line himself.
- **The name `system/`** ("for now", turn 51; "totally unsure on this folder name", T49).
- **The ledger, his words, prior art, the fifth folder, tools and `.agents`:** whether any of them
  sits in `system/` (all ideas since W2900). The agent said `.agents` "can't move here" (turn 51);
  he did not answer that.
- **Where the tag directory sits:** in the system folder (turn 32) or at the root, where the agent
  put `TAGS.md` (C05).
- **Whether anything in `system/` grades anything.** Prior art as "a test/comparison/benchmark"
  (turn 40, turn 56) sits beside the parked question of who judges. When the agent proposed
  `system/` as the source of what two expressions predict (C52), he answered with "the human
  operator" (W2976).
- **How "rules do not exist" (W2921) sits with "that's the only rule" (turn 27).** The agent's
  reading (C10) is unconfirmed.
- **What "the model" is in "is where the model will live"** (report only).

## Tensions (mine)

Listed, not resolved.

1. **Apart, or in a row?** Turn 32 (W2768): "systematic is in its own category of sorts"; turn 34
   (W2772): "each folder not under systematic"; turn 38 (W2779): "and they there's the system".
   Against: T49 (W2877): "the folder between foundational and works..... "system" or whatever the
   latest was" and "another thing i'm unsure of is whether it naturally follows from foundational";
   T45 (W2871): "the bridge from foundational to "system"". His latest (W2923, W2924) puts it apart,
   as a shared basis. `README.md` lists the folders as "`germs/`, `conceptual/`, `formal/`,
   `foundational/`, then `system/` and `works/`", which reads as a row.
2. **Where `foundational/` bridges to.** T45: "the bridge from foundational to "system" (which
   should be finally taken as "this" system)". W2923: "so tell me what does foundational bridge to?
   is the bridge to works/?"; W2924 accepts the agent's "Foundational bridges to `works/`". The
   agent joined the two at C12 ("tag 12 is where an expression gets located against the basis, and
   `works/` is where it then goes"); that joining is the agent's wording, and his answer covered the
   whole text: "this is good and right".
3. **Standing in the system folder.** Turn 40: things there "are either superseded or they rule",
   and his words "can be demoted"; turn 45: "the status can be deduced from the tagging schema".
   Against: T13 (W2838): "tags are not a timely status. they are fundamental."; W2921: "there is no
   superseding there is no ruling … rules do not exist." `system/README.md` still lists the turn-40
   ideas, followed by the later line.
4. **His words kept for good, against zero quotes.** Turn 40: "wills words the words themselves
   should never ever be edited, but they can be demoted. the words the same either way."; turn 32
   and turn 52 (`words/`) put them in the system folder. W2916: "in the eventual state of the repo
   it would be […] to have any quotes anywhere. like zero quotes anywhere." "quotes" may mean
   quotations inside the repo's files rather than a store of his words; he has not said.
5. **`works/` as the home of shared code, against `works/` as constructions.** Turns 44, 46 and 48
   (W2787, W2788, W2792) made the folder for "scripts tests runtimes" and "shared code and scripts
   and runtimes etc"; turn 55 (W2804) agreed that shared code is "already handled by `works/`".
   W2924: "works/ the folder is where the constructions live", and single expressions never live
   there. `README.md` says shared code "does not live inside an expression" and names no home;
   `works/README.md` lists "shared code and scripts and runtimes etc" as an idea.
6. **Is a construction an expression?** He called the agent's C11 account "good conceptualization"
   (W2923); its first claim is "The result is one expression at a larger scale, and it is the same
   kind of thing as its parts." W2921: "expressions of expressions". W2924: "the expressions as
   singular units never live anywhere besides the folders from germs to foundational." W2972 counts
   a work as a unit beside the expression and the kernel.
7. **Several, or one.** T45: "not a configuration of multiple. that's essentially what will go in
   "works""; T48: "actual configurations of expressions plural, applied". W2921: "congifurations of
   an expression or multiple or whatever". The later word allows a construction of one expression.
8. **Colorize, both ways, in one message.** T49: "an installable codebase is uncolorized. it needs
   inputs before it can really "do" anything", against "that same codebase will probably fail
   operationally if not designed with some color and context and end use cases in mind". He named
   the pull himself: "entangled".
9. **"THIS system" against `TAGS.md`.** T38, T45, C22 and C26 point tag 12 at "THIS system", "a
   specific system, more so than just any system". `TAGS.md` says of the whole bottom row, which
   holds tag 12 (`chiral`): "In the bottom row "a system" means any system, not this one." Its own
   `chiral` entry then quotes the T38 and T45 lines. Whether the T48 muting covered T38 was put to
   him (T49, C12) and not answered; C22 and C26 came after the muting.
10. **Cases.** Turn 43: "a list of times where conflict resolved or reconciled"; turn 51:
    "prior-art and cases/ are in for sure"; turn 56: item 10, "unequivocally true". Against: W2920:
    "there is no conflict. there is no "resolution"."
11. **"in for sure" and "yes", against "WE HAVE IDEAS".** Turn 51 (W2798): "prior-art and cases/
    are in for sure"; turn 52 (W2800): "yes" to `ledger/` and `words/`. W2900: "DID WE SETTLE WHAT
    THOSE FOLDERS ARE? NO. WE HAVE IDEAS."
12. **One rule, against "rules do not exist".** Turn 27: "that's the only rule"; "the rule is that
    nothing moves without at least one change in tag configuration". W2921: "rules do not exist."
    `README.md` quotes both. The agent read the second as about things that rule (C10); he has not
    said.
13. **`README.md` leaves out the bridge he accepted.** At C12 he answered "this is good and right"
    to "Foundational bridges to `works/`" and to "`system/` stands apart as a shared basis … no
    expression moves into it". `README.md` quotes his own C12 sentences only; neither relation is
    recorded.
14. **The folder READMEs carry only part of what he voiced.** `system/README.md` lists his turn-40
    ideas only. It leaves out turn 32 (the ledger, his words, tools, `.agents`, the tag taxonomy),
    turn 38 ("the spinal cord of context"), the prior-art and cases ideas (turns 43 and 51) and the
    open fifth folder (turn 43). `works/README.md` lists turn 46, T45, T48 and W2921, but not turn
    44 or the two report-only glosses.

## Rejected or refused (mine)

- **Building and merging the ledger in v3.** At turn 29 the agent built it on a branch and asked to
  merge. Will: "no you have no idea where my head is at. i'll just keep axing stuff till i tell you
  it's time to organize what's left." (turn 30, W2766). He had said yes to the idea one turn
  earlier.
- **"precedence" as the name.** His own word (turns 41 and 42, W2782, W2783). Will: "so i do think
  it should just be systems/ not precedence." (turn 45).
- **`live/` and `archive/`.** His own idea (turn 43, W2786); the agent's report argued against
  them. Will: "and yes do away with live and archive. the status can be deduced from the tagging
  schema" (turn 45).
- **`env/`.** His own suggestion ("env/ ?", turn 46). The agent argued against it on code grounds;
  he did not press it and chose "works" (turn 48). Dropped, not refused.
- **`runtime/`, `machinery/`, `shared/`.** "meh don't love any of those tbh" (turn 47, W2790). The
  second batch (`apparatus/`, `operational/`, `instruments/`, `stack/`, `rig/`) lost to "works"
  (turn 48).
- **`record/`, and `precedent/`, `standing/`, `register/`, `docket/`, `corpus/`.** Not taken. He
  asked "why not canon/ ?" (turn 50), then said "just call it system/ for now" (turn 51).
- **`canon/` as the name.** His own question (turn 50). After the agent's case against it: "also
  agreed canon sucks." (turn 51).
- **"finalized".** His own word (turn 40). "i dont want "finalized"." (turn 51).
- **The agent closing the fifth folder.** It folded "something for novel interpretations or primary
  sources idk" into `words/` (turn 51). Will affirmed item 8, "I closed a folder you left open", as
  "unequivocally true" (turn 56).
- **Forks 3 to 7 of the first research report,** including fork 4 (the tag-change record, with the
  ledger as a view of it), fork 6 (the code store inside `works/`) and fork 7 (how a principle
  becomes shared code): "the rest of them you're just being […] reductionist. rewind." (T02,
  W2827).
- **Tags for `works/` and `system/`.** The agent's `runs`, `current`, `relied-on` and `in-force`,
  `superseded` (T04). Will: "FUCKING ONE TAG AT A TIME" (T05, W2830). After "tags are not a timely
  status. they are fundamental." (T13, W2838) the agent struck the status-shaped ones itself. Not
  taken up, rather than refused by name.
- **Folders inside `system/` kept as if settled.** "WHY DOES SYSTEM/ HAVE FOLDERS? DID WE SETTLE
  WHAT THOSE FOLDERS ARE? NO. WE HAVE IDEAS. WE DO NOT HAVE A SETTLE CONFIGURATION." (W2900).
- **A "layer" for which item rules.** The agent's "Which item rules is a separate, movable layer"
  (C08). Will: "who decided that would ever be a "layer"?" (W2920).
- **Conflict and resolution as what cases record.** The agent's "Use writes back. Cases … are
  written by applied wholes" (C08). Will: "there is no conflict. there is no "resolution". there is
  only evolutionary game theoretical simulations." (W2920).
- **Superseding and ruling, even as an outcome of simulations.** The agent's reading (C09). Will:
  "there is no superseding there is no ruling. there are only expressions and attributive tags.
  rules do not exist." (W2921).
- **A new name for `works/`.** The agent's "coupling" (or "combination"), offered as the better
  language he had asked for. Will: "i wasn't interested in changing the name of the folder."
  (W2923). He kept the account: "this is good conceptualization though."
- **v3's meanings carried in.** The agent's option A, with `system/` as "the nearest thing" to a
  shared ground from the v3 model (C40). Will: "i did not ask you to fucking impose your
  understanding of "expression" in the v3 repo onto how we're using expressions here in v4"
  (W2964).
- **Not taken:** the agent's pick of `system/` as the source of what two expressions predict (C52),
  answered with "the human operator" (W2976); the option that two expressions that meet "become one.
  A construction of the two, which is what `works/` is for" (C46), answered "they always stay two"
  (W2970); the agent's pick that "this whole system" meant the architecture (C07), answered "idk"
  (W2918); the agent's question whether a work is itself an expression (C10), answered with a
  pointer to "philosophical science" (W2922); the agent's pick `robust` for tag 10 (T48), answered
  by raising the system folder instead (T49).

## Left out, and why (mine)

- **Verified, but not about these folders.** W0197 (2026-11-10 18:45): "your job is to figure out
  what works and what doesn't and connect all the dots." W1691 (2026-11-22 18:45): "find a test to
  run to show obelisk works." Both use "works" as a verb, about the v3 research, long before the
  folder existed. Capsule turn 16 = W2738 (2026-11-25 06:22): "and what about the mannnnyyy
  modeling and ml and cad tools i had it install etc? where are those? can i just make those
  available at the repo level?" This is about v3's installed tools, before the folder design began;
  he never tied it to `works/`.
- **"works is what works".** Not his words in any source checked. It appears only in agent text:
  the founder's-words subagent report and the head agent at T49 (07:36 and 07:48), both saying it
  survives in the report. The report has only an unquoted paraphrase: "You said `works/` is what
  works now." (§3, fork 6).
- **"units of simulation".** His words, but only inside a longer passage the report quotes (§3,
  fork 1): "this is why i described them as units of simulation. the simulation happens between
  expressions. …". It is about expressions and sub-sessions, not `works/`; a reader had joined it
  to the two `works/` fragments.
- **"the live model, the runtimes, shared code" and "a popular software product and the ten
  commandments are both shared code".** No verbatim source. The report writes, unquoted, "You said
  the ten commandments are shared code (today)"; LINEAGE §2 says "Vault", "Vatican archive" and
  "ten commandments" have no verbatim source.
- **"no longer edited".** The agent's phrase (its turn-40 reply in the capsule; T37), later
  repeated by the report as his. His words are "the exact things that aren't edited anymore".
- **His gloss of "color" in another session.** W2910 and W2911 (2026-11-27 00:56, ArkenOS): "I
  meant "color" in a metaphorical sense" / "like analysts on wall st ask a ceo for additional
  "color"". That was said about a visualization of the v3 model, not about v4, so it is not carried
  into this ledger.
- **Merged, not dropped.** The capsule's Part A copies (§A3, §A4), the earlier compilations, the
  landed-state copies, the report copies and the subagent quotes of turns 29, 32, 38, 40, 43, 44,
  45, 46, 51, 52 and 56 are the capsule entries above. The report's and the compilations' copies of
  T38, T45, T48, T49, T50 and W2900 are those entries. "THIS system" on its own is T38 and T45; "a
  clear-eyed choice to make this fork be right here, between formal/ and foundational/" is T42. The
  C03 paste of W2900 is W2900. The archive, landed-state and report copies of C07, C08, C09, C11,
  C12 and C48 are those entries; "system/ the folder is the basis" on its own is C12. The agent's
  T04 relay of "superseded or they rule" is turn 40.
- **Corrected.** His double quotes restored where copies made them single: "layer" and "resolution"
  (W2920), "canonical" and "works" (W2876), "system", "works" and "colorize" (W2877), "state"
  (W2972). "what state?" restored at the start of W2972. "test/comparison/ benchmark" (a line break
  in Part A) rejoined as "test/comparison/benchmark". The "..." cuts in the Part A and subagent
  copies of turns 38 and 40 replaced with the full text. The report's clock times replaced with the
  archive's: W2900 09:05:41 (report: about 10:25), W2920 01:40:09 (about 01:50), W2921 01:44:06
  (about 02:20), W2922 01:50:14 (about 02:50), W2924 02:20:29 (about 03:20), W2972 23:10:26 (about
  21:20). "agreed canon sucks" sits inside "also agreed canon sucks. just call it system/ for now"
  (turn 51). The turn-29 words are from turn 29, not turn 28.
