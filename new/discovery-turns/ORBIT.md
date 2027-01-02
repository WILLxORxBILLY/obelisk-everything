# A 55-turn upper bound

[Earlier cost model](../discovery-37/REPEAT.md) · [New panel](native/panel.json) · [Native verification](native/TurnCost.receipt.json) · [Search](orbit.cpp) · [Histogram](orbit.log)

Start each scalar read from one of the ten original local readers and pay one for every use of one of the eight original grade turns. Correct the known reference sign on readout. Use shortest paths separately and sum their lengths. The 38 locations are fixed before observing the state. Preparation, resets, flips and reads themselves are distinct costs.

Starting with the [74-turn panel](../discovery-37/native/deployment.json), close under all eight native grade turns. Each preserves the support bank and the rank test. A breadth-first traversal with exact 135-bit visited keys reaches 5,806,080 distinct panels. Six attain the least cost within this orbit, 55. All six are accessible within three turns per location. [Verification](verify_panel.py) checks signed routes, every support span, all 4,320 transcripts, native covers and each of 38 single deletions on one minimizer. Route fields are grade, initial reader, actors in pullback order, sign correction.

This computation alone gives no lower bound outside the orbit. It supplies the seed panel and the choice to search its orbit. The ledger includes the compiled search and verification.
