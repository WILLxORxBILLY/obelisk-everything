# Brief for researchers: `polarized`, and how the twelve tags relate to each other

Date 2026-11-27. You are one of four researchers working in parallel, each in a different field.
Read this whole file first. It is the only context you have.

## The design (the founder's words are quoted; the rest is the head agent's summary)

A research repository is being redesigned. The unit is an **expression**: one unit of work by a
human and a language model together. An expression carries **tags**. A tag is a fundamental
property of the expression, never a status ("tags are not a timely status. they are
fundamental"). Every tag describes ONE expression alone. Single expressions live in four folders,
in order: `germs/`, `conceptual/`, `formal/`, `foundational/`. After those come `system/`, which
the founder calls "the basis", and `works/`, "where the constructions live": a construction is
made of one or more expressions coupled together, and is itself the same kind of thing at a
larger scale.

Twelve tags, three per folder. The row names are the head agent's reading, not the founder's.

| | germs | conceptual | formal | foundational |
|---|---|---|---|---|
| Inward: how it is built | irreducible | coherent | parameterizable | renormalizable |
| Exposed to error | heritable | falsifiable | corrigible | coaxial |
| Facing a system | teleonomic | indexable | localizable | polarized |

Meaning of each, as it was put to the founder when he accepted the word:

1. `heritable`: something from the session persists as state a later session can load, with an
   identity it can point at. (From biology's germ line against the body.)
2. `irreducible`: nothing can be cut from it without losing its internal truth; holds only within
   the reach of the expression's own agent.
3. `teleonomic`: the apparent goal-directedness of a thing, named without claiming that anyone
   holds a goal. He has not said whether he means Pittendrigh's broad sense or Mayr's narrow one.
4. `coherent`: the parts of the expression fit each other; implies nothing bigger than itself.
5. `falsifiable`: "what theoretically makes it a candidate for facing any system. it says nothing
   of which system".
6. `indexable`: it can be tied by a real link to something in a system (Deacon's sense of an
   index). A system, not a particular one.
7. `parameterizable`: it can be given parameters that separate what in it is fixed from what may
   vary. "a formalism kind of means a model, and a robust model allows for parameters."
8. `corrigible`: when it is wrong, the error can be located in it and repaired, and it survives as
   itself; corrected by evidence within its own reach.
9. `localizable`: the plausibility that the single expression can be located. It names no system.
10. `renormalizable`: taken up into something larger, it is still described by the same form; only
    the values of the parameters it already declared change, and no new ones are needed.
11. `coaxial`: at every scale, its corrections and generations share one axis. His image: "its
    corrections and generations should have a sort of center of gravity about them."
12. `polarized`: having one definite direction, or one handedness, about an axis, so that how far
    a given system takes it up depends on how it is aligned with that system.

How `polarized` was reached. Tags 1 to 11 face "a system", any system. Tag 12 is where the
particular system enters. His words: "how do we say it has a fitness-orientation towards THIS
system, or something more specific than A system, while still keeping it in generalizable
language?"; "i'm actually wondering if this is where we invoke something resembling non
invertible symmetries in math"; "projective is really compelling"; "think along the lines of non
invertible symmetries and projective and chiral and like something being amenable to a specific
system, more so than just any system". Then: "yeah i think polarized is it."

The mathematical model the repository is about already contains these objects (you do not need
its details): a map `B` from exterior cells to interior modes with polar decomposition
`B = Q √G`; a swap operator `R` with `R² = Π` (a projector), `R³ = R`, whose kernel is the "dark"
part; fusion rule `N² = I + η` (the Ising / Kramers-Wannier case); and a theorem that the overlap
matrix `G` is blind to a winding number that lives only in the polar factor `Q` ("chiral
polarity"). Its geometry is a cone with an apex, a centerline, a scale coordinate along it, and
contraction about the apex.

Lines of thought the founder wants this grounded in: Levin, Deacon, Hoffman; computational and
theoretical biologists; Wolfram; Plato and Aristotle; von Neumann and Shannon.

## The two questions

**Q1. `polarized`.** In your field, what exactly does "polarized" (and "polarization",
"polarity", "polar") mean? Give the exact definitions, who introduced them, and the edges: where
the notion breaks, what it is confused with, what it presupposes. Then: how does each exact sense
bear on the meaning given above? Where does your field's sense SUPPORT that meaning, and where
does it CUT AGAINST it?

**Q2. Cross-relations.** For each of the twelve tag words, find its closest exact counterpart in
your field. Then report every formal relation your field knows BETWEEN those counterparts:
one implies another; one presupposes another; two are independent (with a concrete example of
each without the other); two are in tension; two are the same thing under different names. Pay
particular attention to:
- each ROW read left to right (does each rung really add something the previous lacks?);
- each COLUMN (are the three tags of a folder really independent of each other?);
- any tag in an EARLIER folder that turns out to presuppose one in a LATER folder (that would be
  a fault in the ordering);
- relations of `polarized` to each of the other eleven.

## What to return (the contract)

The founder treats "this is what you should do, but here are some caveats" as the failure mode.
He wants exact definitions, edges, and findings. Do NOT recommend changing any word. Do NOT rank.
Do NOT soften. If your field contradicts a tag's stated meaning, say so plainly and show the
source.

Write your notes to the file named in your task, in this folder. Structure:
1. `## Polarized in this field`: the exact senses, each with source, edges, and how it bears.
2. `## Counterparts`: a table, one row per tag: the tag, your field's counterpart, its exact
   definition, source.
3. `## Relations`: one entry per relation found: the two (or more) tags, the relation, the
   evidence, a concrete example.
4. `## Against`: everything you found that cuts against the grid, the ordering, or a meaning.
5. `## Not read`: what you wanted and could not read, and every claim you are making from memory.
Then reply with a summary of at most 400 words: the five most consequential findings, and the
strongest thing you found against.

## Rules

- Sources: read the primary or a solid secondary source. Mark every claim `[read]`,
  `[abstract]`, `[summary]` or `[memory]`. Give the URL. Never present `[memory]` as fact.
  Quote at most a few words at a time; paraphrase the rest.
- Tools that work today: `curl` from the shell. These all answer:
  `https://en.wikipedia.org/w/api.php?action=query&prop=extracts&explaintext=1&redirects=1&format=json&titles=<Title>`
  (plain text of an article); `https://plato.stanford.edu/entries/<slug>/`; `https://arxiv.org/abs/<id>`
  and `https://arxiv.org/pdf/<id>` ; `https://www.perseus.tufts.edu/hopper/text?doc=...`;
  `https://classics.mit.edu/...`; `https://www.ncbi.nlm.nih.gov/pmc/articles/<id>/`;
  `https://www.frontiersin.org/articles/<doi>/full`; `https://api.openalex.org/works?search=...`.
  Send a plain `-A "research-reader/1.0"` and pause about a second between requests to one host.
  Save pages under your scratch directory and read them with a short script; do not paste whole
  pages into your notes. Web search is fine if you have it. Firecrawl is out of credits; do not
  use it.
- Privacy: never put the project's name, the founder's name or email, or any local path into a
  web query or URL. Describe things generically.
- Files: write only your own notes file. Do not edit anything else. Do not commit. No long jobs.
- Plain words. Short sentences. Define any term a general reader would not know.
