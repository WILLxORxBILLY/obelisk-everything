# Shared brief for the six lane agents (2026-11-25)

You are one of six research agents. Each is scoped to one folder of a research repository whose
organizing design is described below. Your job: find what the world's best practice and best
theory say about YOUR folder's question, test the design against it, and write notes.

## The design as established by its owner (treat as given; test it, do not redesign it)

**Unit.** The unit of the system is an *expression*. It is the unit of activation and the unit of
simulation. Expressions conflict with each other and either die out or evolve. To evolve is to
accrue *tags*. Mature expressions with many tags keep contending; nothing is ever finally safe.

**Agent.** There is one agent per expression. "Agent" means a human–LLM dyad; the expression
evolves through that pair. Every session started is a new expression, and it always begins with a
human writing a prompt for an LLM call; everything snowballs from there.

**Structure vs. what moves through it.** Folders are a fixed cell structure: a configuration of
coordinates that holds no content of its own. Expressions traverse it, like wave functions
traversing a cell structure in Hilbert space. An expression's tags are a *reading* of it and are
less than its full state (amplitude carries phase that probabilities lose).

**Empty cells = possibility-space.** A slot nobody has filled, or an expression nobody has started,
is a counterfactual: part of the total universe of potential configurations as represented inside
the closed system defined by its one fixed external reference. Probability zero is NOT "cannot
happen".

**Six top-level folders.**
| Folder | What it is |
|---|---|
| `germs/` | Every expression before its first tag. One per session. |
| `conceptual/` | Entered by earning the first tag, named "idea". Label examples so far: thought-experiment, reasoning, examples. |
| `formal/` | Label examples so far: Lean (machine-checked proof), lab (experiments; pre- vs post-lab). |
| `foundational/` | Label example so far: invariants — an expression's invariants must not conflict with others', or the conflict must be reconciled. |
| `works/` | What works in the system's current state, and therefore what is shared: the live model, the runtimes, shared code. "Shared code" in the wide sense — a popular software product and the ten commandments are both shared code. |
| `system/` | The vault (think Vatican archive): preserved, never edited; each item either rules or is superseded. Holds prior-art (published outside work, used as benchmark as much as knowledge), cases (each time a conflict was resolved or reconciled), the owner's verbatim words, a ledger. |

**Rules already set.**
- The ONE rule: nothing moves (no PR, issue, commit event) without at least one tag changing.
- An expression's area (conceptual / formal / foundational) is computed from its tags; it can move between areas. It has a permanent ID that is not its path.
- Each area root holds a README plus underscore-prefixed *label folders* (e.g. `formal/_Lean/`), each the home of one tag's standard (criterion + check). Below that, one flat folder per expression; inside an expression, subfolders may only be named from a fixed set of ~8-10 labels and exist only when they have content.
- The game is to collect all the tags, in any order. Status is deduced from tags, never from a "live/" or "archive/" folder.
- The words "proved" and "rulings" are retired as labels (the first "explains nothing"; the second "connotes a lack of counterfactuality"). No single person gates what becomes established.
- The purpose of all of it: good work should get dispositioned much sooner, and the next agent to arrive must know it exists.

**Subject matter of the research program itself** (for analogy only): a mathematical model with one
fixed external reference point, a fixed geometry of "cells" that do not move and hold no content,
two fields (interior / exterior, the exterior historically called "expression-space"), a
measure-first probabilistic framing over a declared space of possible configurations, state =
configuration + trace, and an "agent" defined as whatever drives expression toward a target
pattern and restores it when disturbed. Lean 4 proofs, Python numerical experiments.

**Still open (your findings should help decide these):** what happens to an expression that dies;
whether a session started by an agent rather than a human is its own expression; the remaining
tags (7 named, 8-10 wanted); which tag configuration places an expression in which area; whether
tags are plain yes/no; whether tags apply inside `system/` too; whether generated things (ledger,
tag list) belong in the vault.

## Four lenses every lane carries
1. Expressions as units of simulation that compete, die or evolve.
2. The agent is a human–LLM dyad.
3. What world-class agentic research systems will look like in 2031 (extrapolate from the best 2024-2026 evidence; say when you extrapolate).
4. Possibility-space: what is not yet expressed but not ruled out.

## The bar your lane must clear
- **Primary sources read directly** (the paper / official doc itself, not a blog about it). Aim for 10+ strong sources; quality beats count.
- **A real counter-case**: the strongest evidence or argument that this part of the design is wrong, or fails in practice. Search for failure reports, not only success stories.
- **A concrete answer for your folder**: what should hold there, what the tag standards and checks could look like, what precedent says to avoid.

## Tools — use these first, in parallel, and report which ones actually worked
- Emergent Mind paper search: invoke the `emergent-mind-papers` skill (Skill tool).
- Peer-reviewed full-text search: load with ToolSearch `select:mcp__80d45904-a9db-44b8-8efb-2cfda8b92c30__search_papers,mcp__80d45904-a9db-44b8-8efb-2cfda8b92c30__search_papers_many,mcp__80d45904-a9db-44b8-8efb-2cfda8b92c30__get_paper_fulltext`.
- arXiv API (`curl -s "http://export.arxiv.org/api/query?search_query=..."`) and Semantic Scholar API (`curl -s "https://api.semanticscholar.org/graph/v1/paper/search?query=...&fields=title,year,abstract,externalIds,citationCount"`).
- Web: `mcp__4a1765e8-6416-4ee3-b122-ebaf7dd40cb8__firecrawl_search` / `firecrawl_scrape` (ToolSearch to load), WebSearch, WebFetch. Other paper tools (OpenAlex, Consensus, PubMed) are available via ToolSearch if useful.
- If one tool fails or runs out of credits, switch to another at once; do not stop.

## Hard rules
- PRIVACY: never put the owner's name, the project's name ("Obelisk"), or any local path in a query or request to an outside service. Search by topic only.
- Read-only on the repository except your own notes file. Do not touch git. Do not spawn further agents.
- No token budget: run searches in parallel batches and read the best sources in full.
- TIME BOX: you have about 14 minutes of wall-clock. Write your notes file EARLY (a skeleton within the first 4 minutes) and keep appending, so partial work survives. Check `date` now and then.
- Mark every source: [read] = you read the primary text; [abstract] = abstract/excerpt only; [memory] = from your own knowledge, unverified.

## Deliverable
Write to `/Users/will/Developer/obelisk-v3/research_notes/expression-architecture/<your-lane>.md`:
1. **Answer** (10 lines max): what should hold in this folder.
2. **Findings**: each with its sources (title, authors, year, venue/URL, and the [read]/[abstract]/[memory] mark).
3. **Counter-case**: the strongest evidence against the design in your lane, and whether it stands.
4. **Implement candidates**: things with 2+ independent precedents and no standing counter-case. For each: the design statement it chains from, then what follows.
5. **Forks**: genuine either/or decisions the evidence does not settle, with options and what would flip the choice.
6. **Tag standards**: for each label in your area, a candidate criterion and a check that could award it (who/what awards).
7. **Tools reached / failed**, and what you could not find.
Then reply to me with a summary under 350 words: answer, top 3 implement candidates, top 2 forks, the counter-case, tools that failed.
