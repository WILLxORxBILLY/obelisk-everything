# Report: pack I-older-rest-010

## What this pack is

Files from the `obelisk-theory` repo, under `archive/records/runs/`. All are dated 2026-10-27 (some outputs run into 10-28 UTC). This is before Nov 26, so take it with a huge grain of salt.

It is almost all housekeeping:

- test logs for a checker that pins hashes of the theory files;
- three refreshes of that contract, with reviews;
- a claims register that is out of date;
- a count of how many ratification writers wrote several dated essays on one subject.

Everything here was written by AI. Will's words appear only as quotes inside it.

## What it says the algorithm is

It states no Obelisk algorithm, no loop and no steps. The nearest content is the October "cone" theory, printed by the register check as old and new lines side by side.

- A cell has a position relative to A. A itself holds no occupant (024). Nothing may be level with A (002).
- Departure is the distance beyond the cone surface at the cell's current height (005). Compatibility is full at zero departure and falls as departure grows (006).
- Height runs 0 to 1 toward A (007). Direction around the axis gives the local/global and input/output mix (008).
- A state is what the next moment depends on (013). The trace enters only the transition law (014).
- L2 is activation, a degree, received once per window and never computed by the theory (011, 012).
- A flow law ran in code, but only as a declared synthetic law for test worlds (028).

## What it changes or corrects (latest first)

- W-040, "The four", ruled on which drawings stay in play (026). The record itself is not here (027).
- On 2026-10-22, cells replaced content and expressions as the units (001, 003).
- Fixed height and azimuth were dropped (004). The old list of ways the interior can rise is then incomplete (021).
- The hull was dropped as a drawing candidate. The fan or conic rule was excluded. No rule was selected (018).
- T27 and T28 fail for cells under hull and shadow (019, 020). Tilt dominance replaces ray dominance (022).
- The older gloss of L2 ("how strongly the system takes A as its reference") was withdrawn (011).
- Cell identity is by label (023).

## Dropped or left open

- Agents: the definition lost its referent. Will said "Unsure" (009, 010).
- Containment of every cell was reopened: "Idk yet" (016, 017).
- Older content-state notions have no referent (025).
- The many-writer movement test: the essay supply was too small, and the drafted pick was not to run it (037 to 042).

## Ideas that survive into December

Seen here: the cone, A as apex and reference, departure, residual volume (015), trace, state, activation, an agent's attractor. Not seen in this pack: charge, otherness, the record test, recovery, force, the language. The words may occur in unrelated senses; I found no theory statement of them.

## Proof status and cautions

- The proof check does not compile Lean (029). Passing checks mean files match pinned hashes, not that anything is true (034).
- The register was stale throughout (030). Seventeen hypothesis rows point outside this repo, including one marked refuted (031, 032).
- The checks once allowed the theory's preamble to be changed to claim approval (033). Some pins are enforced only by hand (035).

## Contradictions

- The brief for one refresh is described two ways (run record versus saved brief) (036).
- The register still shows older approved lines beside newer carrier text.

## What I did not read, or could not settle

- All lines were displayed. I only skimmed the long repeated runs: test-pass listings, hash and token-index lists, repeated Python tracebacks, and the corpus count's stand tables (`count-output*.txt`, `review-probe-rerun-output.txt`).
- Lines in the pack marked as removed repeats were not seen.
- Sixteen package tests failed in one run, but it imported a different worktree of the repo. A later run against the right checkout had one known failure.
- The theory files, the TC-020 and TC-025 records and the ruling log are not in this pack.
