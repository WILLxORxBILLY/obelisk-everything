# Brief: methods that place observed things from data (spectral, geodesic, learned geometry)

> **Tracker #162** (filed afterwards by the bookkeeping session `e13cf057`, 2026-11-11; note agent-written). Where this file says the tracker is pending or that no issue exists, read #162.

Agent-written 2026-11-11 by the worker Claude Code session on branch `claude/activation-l2-answer-0de6a4`. This session is not lead and adopts nothing. **Tracker: no issue yet**; the lead is asked to file it. Agents: write "tracker: pending" and do not stop on it.

## Whose word started it

Will pasted a block of outside-tool text on spectral eigenvectors, geodesic mapping and neural networks for placing cells and finding clusters, and asked "have we pursued these research paths?" After this session answered that the specific methods had not been pursued, he answered its question "Run a source sweep on these methods for placing things in the cone?" by the reply button "Yes, sweep it" (a click), and typed: "make sure as always you are using emergent mind api". None of this is in the ledger; this session may not write it.

## The question

What is established about methods that assign coordinates to observed things from data, and what would each need, give and fail to give, if an application used one to place things in Obelisk's cone? The cone's coordinates come from the theory (a height from the material end to A, a direction round the axis, a departure from the surface). A learned geometry is a proposal by an application and means nothing until tested.

1. **Spectral coordinates.** Embedding by eigenvectors of a similarity graph or a diffusion operator (Laplacian eigenmaps, diffusion maps, diffusion wavelets, multi-scale forms). What the coordinates are, what is and is not preserved (distances, angles, scale, a privileged point), what determines the number of meaningful coordinates, known failure modes.
2. **Learned geometry.** Networks that learn a continuous field or a metric over coordinates, or predict distances along a curved surface. What they assume and what they can recover.
3. **Hierarchy and cones.** Methods and tests for whether data has a hierarchy, a root, a level structure or a cone-like shape, including hyperbolic and Lorentzian embeddings (already read in `records/runs/20261111-order-and-watch/snapshots/physics-tie-back-20261111T1923Z/threadC.md`, another session's unreviewed notes: do not repeat, extend).
4. **The bridge to what is already proved.** Whether the eigenvector coordinates of item 1 are the slow patterns of a relaxing law on linked places (compare C-046, expression on fixed places, and C-044, the leading pattern of the round trip), and what follows if so: for instance whether clusters found spectrally are the slowest-relaxing groupings, and what a multi-scale decomposition corresponds to.
5. **What cannot be recovered.** Identifiability: what readings at a finite set of places can and cannot determine (compare C-047), sign and rotation ambiguity of eigenvectors, dependence on the choice of similarity.
6. **Tests.** For each method, a prediction that could fail on real records, stated so that an application could run it.

## Limits (binding on every agent)

- **"Activation" in the pasted text means cells or units firing. It is not Will's activation.** Nothing is to be read as activation or given as its measure. L2's measurement is not part of this work.
- No meaning for the items he holds: the third reading L3, its product with activation, the room around the cone, the density line, the "approached but never reached" hypothesis.
- No law of change is put to him as a choice. Recommend no method. Report what each does and what would test it.
- The approved text: "Reliable extraction alone does not establish coordinates. A constructed geometric example does not validate a method for assigning coordinates to observations." and "Geometric meaning comes before domain-specific language." (`theory/CURRENT-POSITION.md`, section 8).
- His ruling: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Build nothing on a pairing or angle between points taken from A. A distance between two places is a quantity only; it means nothing until tested.
- A cell is "a fixed place" (W-090). Nothing moves; methods that track moving units are restated as changes of intensity at fixed places, or marked as resting on motion.
- Nothing in the theory requires a human domain (W-083).
- **Sources read, not recalled**, each with a locator and the depth of reading. Search with the Emergent Mind API through `em_search.py` in this folder (arXiv only; each query is one request against Will's monthly allowance; keep within the cap given in your brief). Queries are generic scientific phrases: nothing about this project, its owner, its vocabulary or its files goes into any query, URL or request. The key is read from a file outside the repository; never print it, copy it, or put it in any file.
- Reading the papers found: follow `.claude/agents/skyfire.md` on web conduct (read a site's robots file first; arXiv asks for 15 seconds between requests; a refusal is final). No downloads of corpora, no sign-ins, no spending, no installs. No experiments on data.
- No commits. Write only where your brief says. No edits to theory text, approvals, the claims list, `CLAUDE.md`, `.claude/agents/`, the ledger, `STATUS.md` or the tracker.
- Subagents on Opus 5.5 or Sonnet 5.5 only.

## Deliverables (in `records/runs/20261111-placement-methods/`)

| File | Owner | What |
|---|---|---|
| `brief.md` | this session | this file |
| `em_search.py` | this session | the search script |
| `sweep-spectral.md` | `skyfire` | items 1, 4, 5 |
| `sweep-geometry.md` | `skyfire` | items 2, 3, 5 |
| `FINDINGS.md` | this session | what the sweeps establish, per item, with item 6's tests |
| `review.md` | `starscream` | independent review of `FINDINGS.md` |

Records read at commit `49b1d6c8` of `claude/session-e13cf057-20261111` (the branch has since moved; say which commit you read).
