# Folders, part 2 of 2: ledger of his words

## Scope (mine)

This ledger covers the second of two parts of what Will has said about the folders of obelisk-v4:
what `germs/`, `conceptual/`, `formal/` and `foundational/` are, what bridges them, the flat
layout, movement between them, label folders and underscore folders, and `system/` and `works/`
where they bear on these. After checking and merging it holds ten statements. Seven are from
2026-11-27 (C04, C07, C11, C12, C28, C29, C41). Three are from 2026-11-25 (capsule turns 39, 45
and 54). Those three reached this part without timestamps; they are placed below by their real
times, so they come first. Every quote, his or an agent's, was matched by script against
`inbox/v4-vision-corpus/` (`all-will-words.jsonl`, `turns-current/`, `sealed/`), and quotes of
`README.md` or `TAGS.md` against obelisk-v4. Times are UTC and come from those files. Several clock times that
`reports/expression-architecture.md` gives for 2026-11-27 differ from them by minutes to hours, so
they are not used. His words from part 1's time range appear only where they frame or change a
statement here, always with their refs. No meaning from the v3 theory is carried in.

## His words, in time order

[mine] Each bullet gives the ref, the time, where the text was checked, what he was answering, and
then his words as a blockquote. Text after "Put to him" or "He was answering" is the agent's,
quoted. Pieces of agent text are joined by "…"; "[…]" marks a cut I made.

- **Capsule turn 39 = W2780. 2026-11-25 10:09:03 UTC.** Checked in `all-will-words.jsonl` and
  `sealed/CAPSULE-20261125-02.md`.

  He was answering (agent, turn 38): "Three houses, one direction. A thing starts in
  `conceptual/` as an idea or a framing. It moves to `formal/` once it is stated exactly and
  worked out. It moves to `foundational/` once other things build on it."

  > well the few folders at each folder root are going to map on to the discrete set of labels. and those things will be processes, standards, thresholds, etc. for example for conceptual i could see it being like "thought-experiment" or "reasoning" and also like "examples" etc.
  >
  > ultimately the game is to collect all of the tags. in whatever order. e.g. in foundational/ one of the folders in there would be "invariants" for which to pass, each idea's own invariants must not conflict or must be reconciled. so formal/ will have Lean/ and lab/ maybe. and each idea starts with the same set of 8-10 folders below it, all worked on until the tag is earned and then so on and so forth. but importantly this clean mapping ties different levels of context together and then the only question is whether those two nodes are related along a tagged line or a not yet tagged line. all the way up and down.

  [mine] The statement extracted for this part is the "invariants" sentence, said of a folder in
  `foundational/`. Two agent texts repeat it word for word: the report (§2, N1) and the agent's
  T28 text (2026-11-26 04:11), which calls it "your `_invariants` folder under `foundational/`".
  "idea" was his word for the unit until W2822 (2026-11-25 20:26): "let's consider each "idea"
  actually an expression".

- **Capsule turn 45. 2026-11-25 18:26 UTC.** Checked in `sealed/CAPSULE-20261125-02.md`;
  `all-will-words.jsonl` has no copy of this message.

  Put to him (agent's research report, turn 44, under "Where it disagrees"): "`live/` versus
  `archive/` as folders. Being in force is a status." … "The same 8–10 empty folders for every
  idea. Nothing found shows a benefit. With agents doing the work, an empty folder invites
  filler." … "Dissolving the importable model code into idea folders. In Lean and Python a file's
  import name is its path, so shared code needs one stable location."

  [mine] He quoted the second point and answered it inline, then answered the third and the first.

  > what if instead of empty folders there is just a SET of 8-10 to choose from? i take your point here. i just think there needs to be a clean deterministic way to map these folders
  >
  > agreed that shared code needs a stable location. this was the notion behind systems/ folder
  > so i do think it should just be systems/ not precedence. and yes do away with live and archive. the status can be deduced from the tagging schema

  [mine] Two extracted statements come from this message: "a SET of 8-10 to choose from" and
  "needs a stable location". The first also reached this part through the agent's T03 text
  (2026-11-26 00:07). Agents took it two ways: at T03 in the v3 theory's terms, which are not
  carried here, and at T04 (00:10) as a count "for labels inside an expression". In his own words
  the 8-10 are folders under each idea (turn 39). "systems/" became `system/` at turn 51 (W2798:
  "just call it system/ for now").

- **Capsule turn 54. 2026-11-25 18:50 UTC.** Checked in `sealed/CAPSULE-20261125-02.md` only.

  Put to him (agent, turn 53, in its list of what had been reached so far): "An idea has one
  permanent home and never moves."

  > what? no the idea itself can move between conceptual formal and foundational. an idea that is merely a concept need not remain a concept forever

  [mine] The agent replied that it had carried that line over "from the research report, not from
  you". It then said moving is safe if "An idea needs a permanent ID that isn't its path" and
  "Shared code must not live inside ideas. A moved folder breaks every import from it. That's
  already handled by `works/`", and asked "what decides which area an idea is in?" His next
  message (turn 55, W2804, 18:51:49): "agree with 1 and 2. and on your one question: THE TAGS […]".
  The rest of that line is not design content.

- **W2915 = C04. 2026-11-27 01:09:48 UTC.** Checked in `all-will-words.jsonl` and
  `turns-current/turns-01.md`.

  Put to him (agent, C04): "My pick is two edits to the root README, both in your exact words: add
  the proxies sentence, and replace "Tags are not folders." with your sentence. Do I make them?"

  [mine] The proxies sentence is W2900 (2026-11-26 09:05): "WE DECIDED THEY ARE PROXIES." "your
  sentence" is W2895 (2026-11-26 08:57): "i do not believe anywhere that we settled that tags get a
  folder."

  > nothing in the folders should say anything about the tags. there should be one repo-wide directory for what the tags are and what they mean and what certain assortments of tags permit for an expression folder's placement. this need not exist in any of the actual folders where the expressions are being placed.

  [mine] He did not answer the two edits. The agent then wrote one file at the root, `TAGS.md`,
  and told him (C05): "Name and form. You said "directory"; I made it one file at the root called
  `TAGS.md`. Both are marked in the README as not ruled on." It added: "I did not touch the proxies
  sentence." He replied "okayyyy yes commit." (W2916, C05, 01:32:19). "an expression folder's
  placement" speaks of each expression as a folder.

- **W2918 = C07. 2026-11-27 01:35:05 UTC.** Checked in `all-will-words.jsonl` and
  `turns-current/turns-01.md`.

  Put to him (agent, C07): "You have given two purposes so far, for two different things" … "Did
  you mean the architecture, the model, or both?"

  [mine] The two purposes the agent listed were the repository's (turn 27) and the model's (T42).

  > idk. read the research pass. what did its findings suggest we have over and above foundational/ ?

  [mine] "idk" answers which purpose he meant. His question about what lies over and above
  `foundational/` runs through C08 to C12 and ends in W2924 below. On the way he refused a "layer"
  for "which item rules" (W2920, C08), and said "for works/ these will be, in other words,
  expressions of expressions. they will be congifurations of an expression or multiple or
  whatever." (W2921, C09).

- **W2923 = C11. 2026-11-27 02:05:13 UTC.** Checked in `all-will-words.jsonl` and
  `turns-current/turns-01.md`.

  Put to him (agent, C11): "a work is what forms when whole expressions are coupled so that each
  constrains the others. The result is one expression at a larger scale, and it is the same kind of
  thing as its parts." … "My pick is "coupling", because it is the one that makes "works" mean
  work. Does coupling carry what you mean, or is combination closer?"

  > i wasn't interested in changing the name of the folder. this is good conceptualization though. so tell me what does foundational bridge to? is the bridge to works/? and then system/ is sort of a separate thing unto itself like a shared basis?

  [mine] At C09 he had asked the agent to "find better language for this" and "what is the works/
  folder?". He took the offered word as a new folder name and declined it, and called the rest
  "good conceptualization". The bridge comes as two questions.

- **W2924 = C12. 2026-11-27 02:20:29 UTC.** Checked in `all-will-words.jsonl` and
  `turns-current/turns-01.md`.

  Put to him (agent, C12): "Understood, the folder stays `works/`. Yes to both, on what the record
  and the research show, with one distinction between two kinds of relation." … "Foundational
  bridges to `works/`. That bridge is "becomes part of". A foundational expression is one that can
  be coupled with others, and a work is that coupling." … "`system/` stands apart as a shared
  basis. The relation to it is "is read against", and no expression moves into it." … "My reading
  is that "THIS system" means the whole thing, the basis plus every expression running on it, and
  that the folder `system/` holds only the basis. […] Is that right, or is "THIS system" the basis
  alone?"

  > system/ the folder is the basis. works/ the folder is where the constructions live. the expressions as singular units never live anywhere besides the folders from germs to foundational. this is good and right. there's a lot more to settle on these last two folders, but our current understanding is right. but before we get there we need to finish off the final three tags

  [mine] "this is good and right" and "our current understanding is right" answer what was put to
  him; "becomes part of" and "is read against" are the agent's words. He speaks of the folder
  `system/`; whether "THIS system" is the basis alone he does not say in so many words. The same
  agent text listed as not known: "Whether works write anything back into the basis", "Whether a
  work, being an expression, starts again at `germs/`", and whether his tag-12 thought "still
  stands after you muted your descriptions of foundational at T48".

- **W2948 = C28. 2026-11-27 04:36:53 UTC.** Checked in `all-will-words.jsonl` and
  `turns-current/turns-01.md`.

  He was answering (agent, C28): "Here is where the draft stands. Treat it as unchecked until those
  two come back." … "Three places an earlier folder leans on a later one" … "`renormalizable`
  presupposes `parameterizable` exactly." … "The draft lists twelve seams and recommends nothing."

  > so how specifically should we treat the matrix? if not overtly designed to be a "one is a prerequisite for the next", like where an expression could just have tag 8 and 5, only those, what i've kind of referred to as orthogonality, but also each 3-tag permissions of folders are permissions unto themselves, how should we treat it, vs what we've settled on to this point?

  [mine] "the matrix" is the grid of twelve tags, three under each of the four folders. In the
  numbering he and the agents used, tag 5 is `falsifiable` and tag 8 is `corrigible`. "what i've
  kind of referred to as orthogonality" points back to T17 (W2842, 2026-11-26 00:33): "so maybe
  this is the logic for each folder: 3 tags, orthogonal, one of them having to do with sort of
  congruence or compatibility with the system." `TAGS.md` quotes this message from "how" on, with
  the inner quotes made single.

- **W2949 = C29. 2026-11-27 04:45:46 UTC.** Checked in `all-will-words.jsonl` and
  `turns-current/turns-02.md`.

  Put to him (agent, C29): "1. Any tag can hold with or without any other. No tag is a
  prerequisite for another." … "2. A folder's three tags, held together, are that folder's
  permission, and it does not depend on any other folder's." … "Where an expression sits when it
  holds no complete set." … "Where it sits when it holds two complete sets, say `conceptual/` and
  `foundational/` without `formal/`." … "What the `germs/` set permits, given that every session
  starts there." … "My reading of the first open point is that an expression with no complete set
  sits in `germs/`, from your "this folder is the pre-tag folder". Is that right?" … "Is tag 12 a
  hand, or a direction?"

  [mine] The first two items restate his own two points from W2948. The middle three are what the
  agent said the second point leaves open.

  > i didnt ask for your system design probes. i'm asking about the tags.

  [mine] None of the placement points was answered later in this part. The agent's next answer
  (C30) began "How to treat the matrix: as twelve separate attributes, each judged alone. The rows
  are not prerequisites."; he moved on: "alright given this give me 3 potential final matrices that
  OPTIMALLY correct for the issues you flagged." (W2950, 04:47:29).

- **W2965 = C41. 2026-11-27 20:26:41 UTC.** Checked in `all-will-words.jsonl` and
  `turns-current/turns-03.md`.

  Put to him (agent, C41): "So in v4 terms the whole question reduces to one sentence: when
  expression X is simulated against expression Y, what happens such that a tag on X or Y is
  different afterward?" … "My pick is yes, and that it comes before anything about merging or
  `works/`."

  > i think we need a milieu or environment for this warfare to take place in no? what if we had a new folder called milieu/ ?
  > what is the unit of war?

  [mine] Both are questions, with "i think" and "no?". "this warfare" is his word for one
  expression simulated against another. The agent replied (C42) that a `milieu/` folder "can't
  hold expressions", "isn't `system/`" and "isn't `works/`", and later (C45): "A milieu then isn't
  a place you put things. It is whichever expressions the tags bring together. That bears on
  whether `milieu/` is a folder at all or something read off the tags, the way you said status
  is." He answered neither. His reply to C42 (W2966) was about how each simulation should treat
  the tags; his reply to C45 was on the gate: "yes, share at least one" (W2969, 20:53:42).
  `milieu/` does not come up again through the last message in the record (W2987, 2026-12-01).
  The agent's C42 and C45 replies also set his word beside "milieus of competency", from a
  2026-11-14 message about the v3 model (W0598); that older use belongs to v3 and is not carried
  here. "what is the unit of war?" belongs to the meetings topic.

## Where it stands now (mine)

His latest word governs. Where a later word changes an earlier one, both refs are given.

### Settled

- **The folders say nothing about the tags. One repo-wide directory says what the tags are, what
  they mean, and what assortments of tags permit for an expression folder's placement.** W2915
  (C04). The directory's name and its form as one root file, `TAGS.md`, are the agent's (C05). He
  answered "okayyyy yes commit." to that commit (W2916, C05). `README.md` marks name and form as
  not ruled on.
- **The folder keeps the name `works/`.** "i wasn't interested in changing the name of the
  folder." (W2923, C11).
- **`system/` the folder is the basis. `works/` the folder is where the constructions live.
  Expressions as singular units live only in the folders from `germs/` to `foundational/`.** W2924
  (C12).
- **`foundational/` bridges to `works/`; `system/` stands apart as a shared basis that no
  expression moves into.** First his own question (W2923, C11). Then put to him in the agent's
  words ("becomes part of", "is read against", "no expression moves into it"); Will: "this is good
  and right. there's a lot more to settle on these last two folders, but our current understanding
  is right." (W2924, C12). At T45 (W2871, 2026-11-26 06:33) he had spoken of "the bridge from
  foundational to "system" (which should be finally taken as "this" system)". The agent's C12 text
  said the two fit: tag 12 is "where an expression gets located against the basis, and `works/`
  is where it then goes". That fit is the agent's wording; his answer to the whole was "this is
  good and right".
- **An expression can move between `conceptual/`, `formal/` and `foundational/`.** Capsule turn
  54, against the agent's "An idea has one permanent home and never moves." What decides where it
  sits: "THE TAGS" (turn 55, W2804), answering the agent's question.
- **Status is not a folder.** "do away with live and archive. the status can be deduced from the
  tagging schema" (capsule turn 45).
- **Shared code needs a stable location.** "agreed that shared code needs a stable location"
  (capsule turn 45), to the agent's "shared code needs one stable location". Where that location
  is now is open (below).

### Leans (his hedges kept)

- **No tag a prerequisite for another, and each folder's three tags a permission of its own.**
  "what i've kind of referred to as orthogonality"; "each 3-tag permissions of folders are
  permissions unto themselves". Both sit inside a question (W2948, C28). Earlier, with "maybe":
  T17 (W2842).
- **A set of 8-10 folders to choose from, in place of empty folders.** "what if instead of empty
  folders there is just a SET of 8-10 to choose from? i take your point here. i just think there
  needs to be a clean deterministic way to map these folders" (capsule turn 45). Nothing later in
  the record takes up the folders inside an expression.
- **A new folder, `milieu/`.** "i think we need a milieu or environment for this warfare to take
  place in no? what if we had a new folder called milieu/ ?" (W2965, C41). Not taken further.

### Rejected

Details are in "Rejected or refused" below.

- The agent's "An idea has one permanent home and never moves." (turn 53): "what? no" (capsule
  turn 54).
- A new name for `works/`: W2923 (C11).
- The agent's placement probes: "i didnt ask for your system design probes." (W2949, C29).
- "precedence" as a folder name: capsule turn 45.
- `live/` and `archive/` as folders: capsule turn 45.
- A "layer" for "which item rules": W2920 (C08).

### Changed by his later word

- **Label folders at each root, and a folder "invariants" in `foundational/` (turn 39, W2780).**
  At turn 57 (W2808): "yes i totally agree. README and then these label folders at the roots. do
  you agree?"; at turn 58 (W2810), to the agent's plan to make them: "yes this is right. do it".
  Later: "if this were to be a generalized architecture, the
  notion is that any of the _.../ folders are variable" (T44, W2870, 2026-11-26 06:28); "i do not
  believe anywhere that we settled that tags get a folder." (W2895, 08:57); "DID WE SETTLE WHAT THE
  UNDERSCORED FOLDERS ARE? NO. WE DECIDED THEY ARE PROXIES. WHY ARE THEY STILL THERE?" (W2900,
  09:05). On `foundational/` as a whole, asking for a new research pass: "give exactly zero
  consideration towards any description of foundational that i previously gave" and "again, mute
  my prior descriptions and language around foundational" (T48, W2876, 2026-11-26 07:00).
  `README.md` now: no underscore folders, and what they would be is open.
- **Where shared code goes.** Turn 45: "this was the notion behind systems/ folder". Then turn 46
  (W2788): "so for shared code and scripts and runtimes etc, i do agree that should be own folder.
  env/ ?"; turn 48 (W2792): "works". Then W2924 (2026-11-27): "works/ the folder is where the
  constructions live" and "system/ the folder is the basis". His latest words do not say where
  shared code lives.
- **The folder's name.** Turn 45: "systems/ not precedence". Turn 51 (W2798): "just call it
  system/ for now". W2924 uses `system/`.

### Open

- **How to treat the matrix against what is settled** (W2948). He gave no answer of his own. After
  it: the agent's C30 answer, which he did not affirm ("alright given this give me 3 potential
  final matrices that OPTIMALLY correct for the issues you flagged.", W2950); new words for tags 10
  and 12; "do a full pass test for independence of each tag again across whole matrix" (W2953);
  "can always come back to the tags and make change" (W2954). `TAGS.md`: "No assortment is
  settled."
- **The placement points he set aside at C29:** where an expression with no complete set sits;
  where one with two complete sets sits; what the `germs/` set permits; whether an expression with
  no complete set sits in `germs/`.
- **`milieu/`:** whether there is such a folder, and what it would hold (W2965). The agent's
  replies at C42 and C45 were not answered.
- **What more `system/` and `works/` are:** "there's a lot more to settle on these last two
  folders" (W2924).
- **What `foundational/` itself is.** He asked that his earlier descriptions be muted (T48, W2876).
  In this part he asks only what it bridges to (W2923).
- **What the whole is for:** "idk" (W2918).
- **Whether "THIS system" is the basis alone or the basis plus every expression on it** (the
  agent's question at C12, not answered in so many words).
- **Whether a construction in `works/` is itself an expression.** The agent offered "a work is
  itself an expression" (C10) and "one expression at a larger scale" (C11). His words: "expressions
  of expressions" (W2921) and "the expressions as singular units never live anywhere besides the
  folders from germs to foundational" (W2924).
- **Where shared code lives now** (turn 45; turn 46, W2788; turn 48, W2792; turn 55, W2804;
  W2924). `works/README.md` lists "shared code and scripts and runtimes etc" as an idea voiced.
- **Underscore folders:** whether there are any, what they are, and proxies for what (W2900). The
  agent at C03: "I have not written it in, because I cannot say proxies for what."
- **Folders inside an expression:** the 8-10 set (turn 39, W2780; capsule turn 45), and whether
  they would carry tag names, given W2895.
- **The tag directory's name and form:** he said "directory" (W2915); one file, `TAGS.md`, is the
  agent's choice (C05).
- **Raised by me, not by him: whether an expression can move into or out of `germs/`.** Turn 54 names `conceptual/`,
  `formal/` and `foundational/` only; W2924 counts `germs/` among the folders where expressions
  live.

## Tensions (mine)

Listed, not resolved.

1. **A path through the folders, against no prerequisites.** Turn 37 (W2778): "just starts as a
   germ and goes through each house and process". Turn 38 (W2779): "it is just conceptual to
   formal to foundational". W2948 asks for no "one is a prerequisite for the next" and for each
   folder's three tags to be "permissions unto themselves". The agent named the turn-37 line at
   C29 ("That reads as a sequence through every folder"); he did not take it up. `README.md` and
   `germs/README.md` still quote turn 37.
2. **`foundational/`'s three tags, as worded in `TAGS.md`, lean on other folders' tags.**
   `TAGS.md` gives `coaxial` as "At every scale, the expression's corrections and generations share
   one axis." The agent's 66-pair test (C34) found "The two ties are both `coaxial`'s": on
   `heritable` ("generations") and on `corrigible` ("corrections"). That sits against "permissions
   unto themselves" (W2948). The agent called it "a choice, not a fix" (C35); he moved on with "can
   always come back to the tags and make change" (W2954).
3. **`germs/` as the pre-tag folder, against `germs/` having three tags.** W2822 (2026-11-25
   20:26): "this folder is the pre-tag folder. call it on-ramp/". `TAGS.md` gives `germs/` three
   tags (`irreducible`, `heritable`, `teleonomic`), and W2948 makes each folder's three tags a
   permission. What the `germs/` set permits "given that every session starts there" is a point he
   set aside (C29).
4. **Is a construction an expression?** He called the agent's C11 text "good conceptualization"
   (W2923); its first claim is "The result is one expression at a larger scale, and it is the same
   kind of thing as its parts." W2921: "for works/ these will be, in other words, expressions of
   expressions." W2924: "the expressions as singular units never live anywhere besides the folders
   from germs to foundational."
5. **`works/` as constructions, against `works/` as the home of shared code.** Turns 46 and 48
   (W2788, W2792) gave shared code, scripts and runtimes their own folder, named works. Turn 55
   (W2804) agreed with the agent's point that keeping shared code out of ideas is "already handled
   by `works/`". W2924: "works/ the folder is where the constructions live." `works/README.md`
   still lists "shared code and scripts and runtimes etc"; `README.md` says shared code "does not
   live inside an expression" and not where it does live.
6. **Conflict and reconciliation, against no conflict.** Turn 39: "each idea's own invariants must
   not conflict or must be reconciled". W2920 (C08), said of cases: "there is no conflict. there is
   no "resolution". there is only evolutionary game theoretical simulations."
7. **Label folders at the roots, agreed and then unsettled.** Turn 39 (W2780) and turns 57 and 58
   (W2808, W2810) put label folders at the roots. W2900: "DID WE SETTLE WHAT THE UNDERSCORED
   FOLDERS ARE? NO." `README.md`: "There are no underscore folders here".
8. **"WE DECIDED THEY ARE PROXIES." (W2900) is not in `README.md`.** `README.md` says only that
   what those folders would be "is not settled" and "There are ideas about them, not a
   configuration." The agent offered to add the sentence (C04); his answer, W2915, was about
   something else.
9. **"one repo-wide directory" (W2915), against `README.md`.** `README.md` also states things about
   the tags: its "Tags" section ("two expressions meet when they share at least one tag") and its
   first "Also settled" item ("Where an expression sits is decided by its tags"). So statements
   about the tags sit in two root files. He also said "directory"; it is one file.
10. **"nothing in the folders should say anything about the tags" (W2915), against
    `system/README.md`.** That README quotes his "there are only expressions and attributive
    tags." `README.md` says "No README in a folder says anything about the tags."
11. **"Two or three tags per folder" in `TAGS.md`, against three.** `TAGS.md` cites T04 and T11
    for it ("2-3 for each folder"; "i said there are 2-3 tags per folder"). W2948 speaks of "each
    3-tag permissions of folders", and the grid has three per folder.
12. **`milieu/` (W2965), against W2924.** If expressions live only from `germs/` to
    `foundational/`, a `milieu/` folder could not hold the expressions that meet (the agent's
    point at C42). `README.md`'s "Open" list does not carry `milieu/`.
13. **"3-5 files at each of 4 roots" (turn 37, W2778), quoted in `README.md`, against six top
    folders now.** Which four roots is not said.
14. **`README.md` does not record the bridge he accepted at C12** (`foundational/` to `works/`;
    `system/` apart, with no expression moving into it). It records only his own sentences from
    that turn.

## Rejected or refused (mine)

- **"An idea has one permanent home and never moves."** The agent's line at turn 53, which it
  later said it had carried over "from the research report, not from you". Will: "what? no the
  idea itself can move between conceptual formal and foundational. an idea that is merely a
  concept need not remain a concept forever" (capsule turn 54).
- **A new name for `works/`.** The agent's pick of "coupling" (C11), offered as the "better
  language" he had asked for at C09. Will: "i wasn't interested in changing the name of the
  folder." (W2923, C11). He kept the idea: "this is good conceptualization though."
- **The agent's placement probes.** At C29 the agent turned his matrix question into placement
  questions (no complete set, two complete sets, what `germs/` permits) and proposed `germs/` as
  where an expression with no complete set sits. Will: "i didnt ask for your system design probes.
  i'm asking about the tags." (W2949).
- **"precedence" as the folder's name.** It was his own word at turn 41 (W2782: "yeah.... in a
  word: "precedence""). Will: "so i do think it should just be systems/ not precedence." (capsule
  turn 45).
- **`live/` and `archive/` folders.** His own idea at turn 43 (W2786: "honestly we could treat it
  just like that: live/ archive/ cases/ ..."); the agent's report argued against them. Will: "and
  yes do away with live and archive. the status can be deduced from the tagging schema" (capsule
  turn 45).
- **The same 8-10 empty folders under every idea.** His own picture at turn 39 ("each idea starts
  with the same set of 8-10 folders below it"). The agent's report: "Nothing found shows a
  benefit." He dropped it by taking the point, not by a no: "what if instead of empty folders
  there is just a SET of 8-10 to choose from? i take your point here." (capsule turn 45).
- **A "layer" for "which item rules",** in the agent's answer (C08) to his W2918 question: "Which
  item rules is a separate, movable layer." Will: "who decided that would ever be a "layer"?"
  (W2920, C08).
- **Not taken up, and not refused:** the two `README.md` edits proposed at C04 (W2915 answered
  something else); the agent's C42 and C45 replies on `milieu/`.

## Left out, and why (mine)

- **"Expressions traverse the structure like wave functions."** This line appears in quotation
  marks in the report (§4), with no turn. It is not in any message of his in
  `all-will-words.jsonl`, the capsule, or the sealed or current turns. Three agent texts word the
  idea three ways: T03 has "wave functions that traverse"; `research_notes/expression-architecture/BRIEF.md`
  has it unquoted, in a longer sentence; `crosscut-model-notions.md` has "Expressions traverse
  folders like wave functions". So its wording cannot be confirmed as his. It may come from a
  stretch of the record that was lost. The report's answer to it also draws on the v3 theory.
- **Merged, not dropped.** W2915, C04 and the landed-state copy are one statement. So are W2918 and
  C07; W2923 and its two C11 pieces; W2924, its two C12 entries and the landed-state copy; W2948,
  its two C28 pieces and the landed-state copy; and W2965 and C41. The report's two turn-45 items
  and the agent's T03 relay are the capsule turn 45 entry. The report's turn-39 item and the
  agent's T28 relay are the turn 39 entry.
- **Corrected.** The landed-state copy of W2948 lacked its first word "so" and had single inner
  quotes; the landed-state copy of W2924 lacked its last sentence. Both are given above in full,
  as typed.
