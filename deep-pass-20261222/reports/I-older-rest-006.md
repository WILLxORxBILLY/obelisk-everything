# Report: pack I-older-rest-006

## What this pack is

Run records from the `obelisk-theory` repo, 2026-10-24 to 2026-10-27. All of it is before Nov 26, so take it with a huge grain of salt. It holds: a motion-law test and its rerun, an identifiability study, some Lean facts, a prior-art search, two research packets (activation as speed; two cells attracting), a register clean-up, and a handover note. Claim ids below are `I-older-rest-006-NNN`, shortened to the number.

## What it says the algorithm is

There is no agent loop or question procedure here. The "algorithm" is a geometry with one motion rule for made-up test worlds.

- A cone with top point A. Cells are points outside it. Each cell draws a region: tent, sector or sweep (004, 005).
- Each cell moves the way that shrinks its drawn region fastest. Will agreed to this for test worlds only, not as a claim about reality (001, 044).
- In code: move against the slope of the volume, stop at the floor, stop when the cell reaches the cone (002, 003).
- A fully covered cell stays put. After two cells merge, this is a software choice, not the law (017, 018, 023).
- Near the surface a cell lands in finite time (048).

## What it adds, changes or corrects

**Force between cells.** Two cells never push apart, under all three drawings. This is claimed as a written proof for two cells only, not in Lean (012, 013). Pairs within about 30 degrees meet before landing; this is computed at one height and distance (014, 015). That withdraws the general reading of an earlier "they land apart" picture (016). This looks like an early root of a force idea. That link is my inference.

**Reading the drawing from motion.** This asks whether someone watching cells move could tell which drawing is in force (025). With exact positions, one look suffices (026). With blur 0.01 the one-look error is about 1.9%, and 48% at 0.1 (030). Without timing, or with the wrong speed rule, it is much worse (031). It says nothing about real data. Will set the blur bar at 0.01 and allowed speed (032, 033). The first run stopped because its own statistic was faulty (029).

**Activation.** If activation sets speed and is also L2, the product counts it twice (035, 036). Unequal activations change paths (037). Will deferred the question (034).

**Core and candidates.** Cells are the fundamental units (038). The hull was dropped (039). Will had offered a cylinder boundary for measuring the room (041).

**Proved in Lean (as reported).** Regions are star-shaped about A (006). One direction of "lowering a cell never enlarges the sweep" (007). Both pairings give the same interior share (008).

**Readings.** Tests keep missing, inoperative and zero apart (049).

**Next step proposed.** A protocol to put real text into the geometry had never been finished (045).

## Corrections and retractions

- The rerun's starts were not unseen (021). One check passes only under reworded criteria (022).
- The simple likelihood test is not optimal (027). Leak routes could reveal the drawing without motion (028).
- "Mirror image" is really a half-turn (009).
- The fin was first described to Will backwards (042).
- Rebuilding the claims register would bring back reversed sentences as "approved" (043).

## Contradictions

- Candidate drawings differ between records: shadow and reach, versus shadow, sector, Minkowski and fin. No ruling in Will's words settles it (040). "Shadow" appears to be the tent.
- The first flow test said "no", the rerun said "yes" after fixes (019). The pass shows software fidelity only (020).
- The two-cell proof says the pull is never apart. Simulated separations still wobble up by a degree or two after contact. The packet puts this down to the software.

## Missing here

- The completed identifiability run (v4) is cited only through the handover (030, 031).
- The proofs packet #31 (047), the research-packet reviews, `APPROVALS.jsonl`, and the package source are not in this pack.
- Otherness, charge, the 32 words, the language and memory do not appear.

## What I did not read, or could not settle

I read all 3,694 pack lines. I skimmed the long runs of test "ok" lines and the numeric tables (landing maps, scan and timing outputs). I did not rerun or check any number, proof or Lean build. All quotes were checked by script against the source files.
