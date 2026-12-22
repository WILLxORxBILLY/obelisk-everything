# Brief for researchers: the system / works fork

Date 2026-11-26. You are one of several researchers working in parallel, each on a different
field. Read this whole file first. It is the only context you have.

## The design so far (the founder's words are quoted; everything else is the head agent's summary)

A research repository is being redesigned. The unit is an **expression**: one unit of work by a
human and a language model together. Expressions carry **tags**. A tag is a fundamental property
of the expression, never a status ("tags are not a timely status. they are fundamental"). An
expression sits in a folder according to which tags it has. The folders, in order:

`germs/` -> `conceptual/` -> `formal/` -> `foundational/` -> `system/` -> `works/`

Nine tags are settled, three per folder. Each row asks one question at every stage.

| | germs | conceptual | formal |
|---|---|---|---|
| Inward: how it is built | irreducible (nothing can be cut) | coherent (its parts fit) | parameterizable (fixed and varying parts are separated) |
| Exposed to error | heritable (it persists so a later session can load it) | falsifiable (it can be shown wrong) | corrigible (when wrong, the error can be located and repaired) |
| Facing a system | teleonomic (it aims at an end; no claim anyone holds a goal) | indexable (it can be tied to a system) | localizable (it can be given a location in a system) |

"A system" in that bottom row means any system. The founder's rule: only at the very end does
"system" come to mean THIS system. `foundational/` is not settled. The head agent's current
reading, derived from the arc: it is the last thing true of ONE expression alone, namely that it
can bear weight (others can be put with it, and it can be used). `robust` is on offer for its
inward tag and is undecided.

All tags describe a single expression. The founder: "we're still describing attributes of a
singular expression, not a configuration of multiple. that's essentially what will go in 'works'".

## The two folders in question

**`system/`** (name provisional; he also tried "precedence" and "systems"). His words, 2026-11-25:
- "things that you can considered finalized but not un-overturnable... the exact things that
  aren't edited anymore. they are either superseded or they rule. e.g. wills words the words
  themselves should never ever be edited, but they can be demoted... same goes for a library of
  research mostly. it's published already and is a test/comparison/benchmark as much as it is
  knowledge"
- It holds: his own verbatim words, a ledger, prior art, and cases ("a list of times where
  conflict resolved or reconciled"). He does not want the word "finalized". He rejected "canon"
  as a name.
- Earlier he also put the tag taxonomy and tools there.

**`works/`**. Earlier (2026-11-25) it was "shared code and scripts and runtimes". Now
(2026-11-26) it is "actual configurations of expressions plural, applied". He also said works is
"literally in the system's current state, what works".

## What he just said (2026-11-26, verbatim, his own hedges included)

"now there is a new consideration ... the folder between foundational and works..... 'system' or
whatever the latest was. remember i am totally unsure on this folder name and many other things
about it. another thing i'm unsure of is whether it naturally follows from foundational. in a
sense, given that it so far has been described as where unedited language and prior art and
things like that exist.... in a sense it is what will 'colorize' the..... idk (here's where i get
fuzzy).... does the colorization of the expression happen before the expression is configured
into a work? or after? in one sense, an installable codebase is uncolorized. it needs inputs
before it can really 'do' anything. in another sense, that same codebase will probably fail
operationally if not designed with some color and context and end use cases in mind. so in more
ways than one, to my mind, 'system' and 'works' are entangled right now.

indeed this is probably a decision fork. it is probably where a tradeoff must be conceded, which
is to say, like, what purpose does this whole system even have, or at least intend to have?"

Related, earlier the same day: "obelisk is meant to have practical use. one example of this is
that the model is in hilbert space, while 'practical use' means fundamentally like having utility
in 3+1 ... we must build a bridge back to 'reality' as defined by worldly application."

And a question he has deliberately left open and does not want answered now: who or what judges
between expressions. "expressions don't impose their adjudication on other expressions."

## The research questions

1. **Order.** Does binding a general unit to a particular context (a fixed record, prior art,
   cases, inputs, an end use; his word is "colorize") happen BEFORE units are configured into an
   applied whole, AFTER, or in some third arrangement? What exactly are the alternatives, who has
   adopted each, and what did each cost them?
2. **Stage or axis.** Is a fixed, unedited record a later STAGE that follows from mature units,
   or is it a separate AXIS that every stage reads from? What distinguishes those in practice?
3. **Purpose.** Which commitments about what the whole thing is FOR force which choice?

## What to return (this is the contract; anything else is a failed pass)

He said: treat "this is what you should do, but here are some caveats" as the utter failure
mode. "there are no solutions, only tradeoffs." He wants "precise seams of uncertainty, forks of
design choice".

So write up **forks**, as many as your field really has (three good ones beat ten thin ones).
For each fork:
- **Name** it in plain words.
- **The poles**, each stated so a person holding it would agree with the statement.
- **What each pole buys and what it gives up**, concretely. Name the thing lost.
- **Who chose which, when, and what happened.** Real, dated, sourced cases, including cases
  where the choice was later reversed and why.
- **How you can tell which pole a design is on.** An observable test.
- **Is it a true either/or?** If a hybrid exists, say exactly what the hybrid is and what the
  hybrid costs that neither pole costs.
Then a section **Seams**: things your field does not know or disagrees about, stated precisely
enough that one could say what evidence would settle each.

Do NOT recommend. Do NOT rank the poles. Do NOT soften with generic caveats. If your field has a
standard answer, report it as one pole and find who disagrees and why.

## Rules

- Sources: read the primary or a solid secondary source and mark every claim `[read]`,
  `[abstract]`, `[summary]` (search-result summary) or `[memory]`. Give the URL. Do not present
  `[memory]` as fact; go and read it. Quote at most a few words at a time; paraphrase the rest.
- Tools: WebSearch and WebFetch work. Use ToolSearch to load scholarly tools if you want them
  (OpenAlex `search_works`, alphaXiv `discover_papers` / `get_paper_content`, Consensus `search`).
  Firecrawl and the Lune paper search are out of quota today; do not use them. Long pages: the
  fetch tool reads the first 100000 characters; call again with `offset` to read on.
- Privacy: never put the project's name, the founder's name or email, or any local path into a
  web query or URL. Describe things generically.
- Files: do not edit anything in the repository except your own notes file, named in your task.
  Do not commit. Do not run long jobs.
- Plain words. Short sentences. Define any term a general reader would not know.
