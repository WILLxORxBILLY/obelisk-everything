# Shared brief for the measurement-literature readers (agent-written, 2026-11-11)

Read this whole file first. It is written by the orchestrating session, not by the owner of the
theory. You are one of eight readers. Each reader has one cluster; this file is common to all.

## 0. Hard rules

1. **The repository `/Users/will/Developer/obelisk` is READ-ONLY.** Create, edit, stage, commit,
   stash or check out nothing in it. No `make`, no `lake`. Another session is working there.
2. **Write only** inside
   `/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/notes/`
   in the one file named in your task (plus a query file under `../em/` if you run more searches).
3. **Privacy.** Nothing you send to any outside service (search query, URL, tool call) may contain
   the owner's name, email, the project's name, or any sentence of the owner's. Phrase every query
   in generic scientific terms.
4. **No datasets.** Do not download or collect any dataset (no Reddit pulls, Wikipedia dumps,
   market data, poll archives, on-chain data). Reading published papers, documentation pages,
   terms-of-service pages and pricing pages is fine. Do not save PDFs to disk; read through tools.
   Spend nothing. Sign up for nothing. Accept no terms.
5. **No sub-agents.** Do the reading yourself.
6. **Read depth is recorded for every source.** Mark each paper `[FULL]` (you read the whole
   text), `[PART: which sections]`, or `[ABSTRACT]`. Never describe a result you only saw in an
   abstract as if you had checked it. If you recall something but did not open it, mark `[MEMORY]`.
   Web pages: `[PAGE]` with the URL and the date fetched (today is 2026-11-11).
7. **Attitude: research partner.** The owner wants constructions, not a list of doubts. For each
   stand-in you find, say what it is good for and how it could fail, in that order. Where nothing
   credible exists, say so in one plain sentence and move on. Do not invent subjects: the model is
   system-general; do not write as if it were about people. Use they/them for any person whose
   pronouns are not stated.
8. **Do not touch** these held items: the model's third reading (signed change of a "residual"
   volume), the product of that with activation, the residual space, a "density" line, and the
   hypothesis that the surface is approached but never reached. Propose nothing about them.
9. **Activation's meaning is settled (section 1). Do not redefine it.** You are looking for ways it
   could be *obtained from outside*, not for a new definition.

## 1. The model, in its own terms (state it this way before mapping to any domain)

- **A.** One fixed reference statement. It sits at the top point (apex) of a fixed cone: height 1,
  base radius 1, sides at 45 degrees. The same cone for every A. The model never chooses or fits A.
  Separately there is the question of whether A is *in force* (operative) for the system at a
  time; if not, the model is switched off for that stretch rather than bent to fit.
- **Places.** Around the cone is a canvas of fixed places (like pixels or voxels). A place does not
  move. Coordinates of a place:
  - **height** in [0,1): the material end at the base (0), the constitutive end toward A (1);
  - **direction around the axis**: two crossed pairs, global (0 degrees) / local (180) and
    output (90) / input (270);
  - **distance beyond the cone's surface** at that height (zero on the surface = fully compatible
    with A; larger = less compatible). Things may also sit inside the cone (the interior; its
    theory is young).
- **Expression.** What sits at a place: an intensity that can rise and fall from one moment to the
  next. The canvas says nothing about matter and contains no objects. How expression changes is
  open; candidates below.
- **Activation.** One degree per time window for the whole system, in [0,1], *given to the model
  from outside*. Meaning (settled): how strongly the actors across the system recognise A as
  existential and consequential to the system, a guiding reference for co-actors. **Its opposite is
  apathy, not opposition**: friction against A and contribution toward A are both high activation;
  zero is A not figuring in an actor's within-system engagement at all. Mentions, endorsement,
  compliance or rule use, effort, resources, success and capacity are *not* activation by
  themselves. Nothing requires a human domain. No measurement method, unit of actor, way of
  combining, or formula is approved; finding a justified way to obtain it is a declared research
  priority. Its relation to the geometry is unspecified: assume neither effect nor independence.
- **The bar for anything entering the model:** a measure or rule enters only with geometric
  meaning or a testable hypothesis behind it.
- **Three gaps this literature pass serves:** there is no rule yet for (i) which statement is A in
  a real system and whether it is in force, (ii) which observed thing sits at which place,
  (iii) how activation is obtained.

### Candidate dynamics (all candidates; none adopted; each needs a test on real series)

- **Surface exchange.** The inside and the outside of the cone are two fields that meet only at
  the surface. Each outside place casts onto the surface and gets something back. At each patch of
  surface: *what arrives = what is sent back + what is taken in*; what is taken in is work that
  changes the interior's structure. Consequences proposed: a ceiling on what a patch can send
  back; soft patches (little supporting structure beneath) take in most and get reworked first,
  then harden; a slow maintained balance versus a threshold past which the interior "burns"
  (stored structure released suddenly as a surge of expression, leaving a weaker field); the whole
  held far from equilibrium, where equilibrium is sameness.
- **The medium between a place and the surface: removal versus smearing.** Either the amount
  arriving falls with distance (removal), or the total arrives but is spread out, losing sharpness
  (smearing). They differ testably: under removal the total drops with distance; under smearing the
  total holds and only the sharpness drops.
- **Three ways a field could change expression on a lattice of linked fixed places:**
  (a) expression passes between neighbouring places and the field sets *where it collects*: the
  total is conserved, and the settled amounts follow exp(strength x field);
  (b) expression passes between places and the field sets only *how easily*: total conserved, and
  the settled state is even whatever the field;
  (c) nothing passes: each place rises or falls where it is; total not conserved; settled level at
  each place set by the field there, no place affects another.
  All three only relax to a settled state (no waves). A real series that could tell (a), (b), (c)
  apart, or show that none fits (for instance sustained circulation, waves, broken balance), is
  what is wanted.

## 2. What the owner asked for (paraphrase; do not send his words anywhere)

Variables with measurable stand-ins across domains and real scenarios. Source families the owner
named: Reddit and other social media that can be captured faithfully; Wikipedia, especially edit
histories and Wikidata changes; authoritative dictionaries tracked over time; enacted laws and
statutes; all financial markets (equities, indexes, futures, commodities, FX, alternatives);
surveys and polls, with care about stated versus revealed preferences; prediction markets. Add any
family the literature shows is better. Favour stand-ins that also work in non-human systems.

What was tried before and its lessons (do not repeat): a language-model reader placing essay
paragraphs as cells told us about the reader, not the theory (that line is on hold; do not propose
restarting it as is); hand-stipulated placements of real cases with every number stipulated; a
candidate law scored on event-count channels that did not beat "tomorrow looks like today".
Reopening real text would need a mapping that is computable and deterministic (two passes give
the same answer), precise, with enough independent trajectories.

## 3. Tools

- **Emergent Mind (arXiv search), use it:** results of the first battery are already saved in
  `../raw/` (`em_papers_<cluster>.json` full records with abstracts; `em_<cluster>.out` compact
  listing; `em_problems_all.json` open problems). Read the ones named in your task first. To run
  more queries, write one query per line into `../em/q_<yourid>.txt` and run
  `python3 /private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/em/em.py papers <yourid> <path to your query file> 15`
  (`problems` instead of `papers` searches open research problems). The script reads the API key
  from a private file. **Never open, print or copy that key file.** Budget: up to 40 further
  queries. Use them; the owner asked for heavy use.
- **Other literature tools (most are deferred: load with ToolSearch, e.g. query "search papers" or
  "paper fulltext"):** Consensus search (`mcp__plugin_consensus_Consensus__search`, at most 3
  calls at a time), OpenAlex (`search_works`, `get_work`, `list_citations`), Lune
  (`mcp__80d45904-...__search_papers`, `search_papers_many`, `get_paper_fulltext`), alphaXiv
  (`discover_papers`, `get_paper_content`, `answer_pdf_queries`), PubMed (`search_articles`,
  `get_full_text_article`), the other paper MCP servers (`search_papers`, `read_pdfs`), WebSearch,
  WebFetch. Firecrawl is out of credits today: do not use it. arXiv full text is usually readable
  at `https://arxiv.org/html/<id>` or through alphaXiv `get_paper_content`.
- EM covers arXiv only. Much of this literature (political science, sociology, economics,
  psychology, neuroscience, law) is not on arXiv: use the other tools for it.

## 4. Deliverable (one notes file; path in your task)

Sections, in this order:

1. `## Findings` : the 5 to 10 things most worth knowing, each two to four sentences, plain words.
2. `## Stand-ins` : a table, one row per candidate stand-in:
   model variable | source family | the observable | method that extracts it | evidence it
   measures what it claims (cite; read depth) | main distortion | time grain and history depth |
   works outside human systems? | what test it makes possible.
3. `## Candidate tests` : each as hypothesis, prediction, rival prediction, data needed, why it
   has geometric meaning or is testable. Flag any that needs no hand placement of things into the
   cone, and any outside human society.
4. `## What should change how the theory is built` : constructive, only if the literature gives a
   reason.
5. `## Sources` : every source with its read-depth mark and one line on what it contributed.
6. `## Not done` : what you did not reach.

Your final message back: a compact summary (under 500 words) of sections 1 and 3, plus the three
sources you would most want a second reader to check.
