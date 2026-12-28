# K-older-extra-019

## What this pack is

One file, part 2 of 2 of a subagent transcript from the 2026-11-12 measurement pass (before Nov 26, so take it with a huge grain of salt). Everything in it is AI or published text. There is nothing typed or pasted by Billy.

Most of it is outside papers and page summaries the subagent fetched: LLM annotation reliability, software package networks, Gene Ontology pitfalls, trophic levels, SpringRank, abstraction in software, a multi-agent failure taxonomy, and Wikidata ranks and constraints. The Obelisk content is the subagent's short running notes, mainly the last block (L257).

## What it says about the algorithm

It does not state the Obelisk algorithm, its loop, its words or its language. It is a design for how to place statements in a record using only the record's structure.

- **Height.** Solve trophic levels from the record's own links (017). First check the record is layered at all, against a shuffled-direction null. If it is not, drop height (018). Latest wording: normalized level measured against the basal set and the A node (019).
- **Input/output** as one signed net-flow number, not a pole on a circle (024). **Local/global** as reach, possibly with height removed (025). Whether the two pairs are independent is to be tested (026, 028).
- **In force.** Departures get corrected, and practice complies with the stated text. Both are required (001, 002). Keep this apart from salience (003). No corrections proves nothing unless something first violated the rule (004). A voided statement suggests a constitutive rule; a mere penalty suggests a regulative one (005).
- **Cone.** A fifth test asks whether the 45° boundary of the "survival region" is special in real data. It now uses structural coordinates instead of an earlier embedding version (014).
- **Core norm.** Three ways to score compatibility with it are all weak near the middle (029).

## What it changes or corrects

The changes are proposals inside one session, not adopted rules.

- In force moves from a formal reading (rank not deprecated, status mandatory; 007) to a behaviour test (001, 002). The disturbance idea first appears as a control-theory test (006).
- Embedding coordinates give way to structural ones (014).
- The link between Martin's software "main sequence" (A + I = 1) and the theory's cone is judged a match of shape only (015, 016). Martin's metrics came from memory, not the fetched paper (013).

## Contradictions and weak spots

- Height is rescaled into a bounded range (020), then suspected to be unbounded because the structure implies "up one per edge" (021).
- The top node is pinned as reference (020), yet one test asks whether A ends up on top without being forced (028).
- The note says trophic level gives a "unique" height per component (017). The fetched paper says it is unique only up to an added constant per component (033). The difference matters if heights are compared across components.
- The note says SpringRank is essentially the same system. I agree from the equations, but its arrow runs the other way (035). Orientation must be fixed before "top" means anything.
- My own reading of the fetched paper: where each node's in and out weights balance, there is no height at all (034). Records full of mutual links would fail the layering check.
- Formal status versus practice: the fetched page calls Wikidata constraints advisory (010), while the note reads them as possibly constitutive (009).

## Pointers and missing pieces

- The subagent wrote its result to `PLACE.md` (032). It is not in this pack. Files of that name exist at `6-older/20261222-repo-obelisk-theory/research/handoffs/measurement-pass-20261112/PLACE.md`, in its `scratch-copy/notes/`, and in a 2026-11-11 snapshot under `records/runs/`. I found them by name and did not open them.
- The "theory's cone", "A", "survival region" and the earlier embedding version are referred to but not defined here.
- No test was run in this text. No result is claimed as proved for Obelisk.

## What I did not read, or could not settle

I read all 6,117 lines. Paper pages, reference lists, tables and number matrices were read quickly, not checked. I did not check any paper claim against the original. Part 1 of this transcript is not in this pack.
