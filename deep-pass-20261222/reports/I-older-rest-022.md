# Report: pack I-older-rest-022

## What this pack is

Run records from the old `obelisk-theory` repo, all dated 2026-10-29. They are from before Nov 26, so take them with a huge grain of salt. They cover:

- applying two change records about agents and activation, with a review;
- a "clean edition" of the approved theory text, with a copy of the old text;
- corrections saying how some rulings arrived (button labels);
- four 15 October wordings finally put into the documents;
- long test and checker logs.

The documents are AI-written. They quote Billy (Will).

## What it says the algorithm is

It states no algorithm in the sense of a loop, steps, start condition or finish. The word "algorithm" is not where the content is. This is a static theory of what gets represented and read:

- State is what the next moment depends on. Configuration and trace are named parts (012).
- Cells sit outside a cone whose apex is A. Departure from the surface measures compatibility (003, 005, 007, 010, 011).
- An invocation is one use of the model on one A's space (025).
- L3 is read from two records (024). Activation (L2) is supplied from outside (021).
- At fixed endpoints the measurement depends only on configuration. Trace acts only through the transition law (022, 023).
- Readings of different stretches are never added (026).

Software "draws" three candidate shapes (048). Nothing here shows a working procedure running.

## What it adds, changes or corrects

Latest statements are those of 29 October.

- **Unit.** "Expression" and "content" were dropped. The cell is the one unit (001 to 003, 018).
- **Fixed ray withdrawn.** A cell's height and direction may both change (009, 010).
- **Agent.** The old attractor definition (014) became "moves cells toward a target pattern and back", and is not a cell (015). The wording was the AI's; Billy picked it with "3".
- **Activation.** The older glosses (019) gave way to "a degree" (020) and "given from outside" (021).
- **Cone and residual.** Residual space is state space minus cone. Whether the envelope must hold every cell was reopened: "Idk yet" (028, 029).
- **Force.** No motion law. "Cells move down the slope of the extra room" is only a hypothesis (027). This may be an early form of the December force idea; that link is my inference.
- **Drawing rules.** Fan/conic, convex hull and the straight-down reach are out. No test selects among the four left (034 to 037).
- **Results that broke for cells.** Old "necessary event" results fail. One cell moving inward is the counterexample (032, 033). Tilt dominance survives (031).
- **Dropped quantity.** "Energy" left one list, though density still uses it (046).

## Contradictions and corrections

- A question was about to go to Billy on a false premise: the text already said agent persistence is empirical. It was withdrawn (040, 013).
- The first clean edition kept a superseded "test on real motion" sentence (036). It was fixed.
- A 22 October note overstates the opposite-poles angle. It was flagged, not corrected (044).
- Some "Will's words" are button labels or AI-drafted button messages. Click versus typed is unverified (042, 043).
- The claims register was stale and could not be rebuilt (051). The wording check proves source of words, not meaning (052).
- The Lean still encodes the older picture (053).

## Proof status

The core results are claimed (030, 031). Lean was not rebuilt in these runs (050). "Cells never push apart" is listed as unapproved (049). Test lanes for core Python, worlds and viewer builds were unavailable.

## Origin of December ideas

Seen: the cone, the apex A, records and readings, a tentative slope hypothesis. Not seen in the prose I read: charge, otherness, recovery, a "record test", or a language.

## Missing files pointed to

`APPLICATIONS-AND-SOURCE-HISTORY.md`, `ideate-closeout-669/OBLIGATIONS.md` and `SECTION2-DRAFT.md` are said to be absent from that repo. So is the 15 October Hermes exchange. Seventeen register rows (H-001 to H-017) cite records outside it. The TC records and `APPROVALS.jsonl` are not in this pack.

## What I did not read

Read in full: the review, results, brief and table documents, the old theory text copy, the corrections, and the first register-check outputs.

Skimmed: the pytest, checker and statement-check logs from `outputs/01` to `outputs/56` (roughly pack lines 1133 to 3970). I read them through a de-duplicated view. It dropped hash and fingerprint lines, most traceback lines and repeats, and cut long lines. Some raw portions of that range I did not open.
