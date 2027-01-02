# Generators for the Common_*.obl files

Agent-written, 2026-12-31. Each script writes its `.obl` file into the folder it is run from. Every value in the files is computed by applying the turns, not copied from a formula.

| Script | Writes | Section of turok-ghost-parity.md |
|---|---|---|
| gen.py | Common_1_Source.obl (and rows.json) | 7ay |
| gen4.py | Common_2_Dim4.obl | 7az |
| gen5.py | Common_3_Both.obl | 7ba |
| gen6.py | Common_4_Repair.obl | 7bb |
| gen7.py | Common_5_Next.obl | 7bc |
| gen8.py | Common_6_Shared.obl | 7bd |
| gen9.py | Common_7_Order.obl (reads no file; rebuilds Common_1's 16 cases itself) | 7be |
| gen10.py | Common_8_Phase.obl (and replay.json); report in ../../joint-phase/REPORT.md | 7bf |
| gen11.py | Common_9_Cycle.obl (and replay.json); one model | 7bg |
| gen12.py | Common_10_Names.obl (and replay.json); one model | 7bh |
| gen13.py | Common_11_PairFold.obl (and replay.json); one model; reads the two handoff fixtures C | 7bi |
| gen14.py | Common_12_Rounds.obl (and replay.json); one model; the bare frame to round end 3 | 7bj |
| gen15.py | Common_13_Past.obl (and replay.json); one model; round-3 things of the bare frame and their pasts | 7bm |
| gen16.py | Common_14_Linked.obl (and replay.json); one model; round-3 things of two linked pairs, each with reads of its past | 7bn |
| gen17.py | Common_15_Kept.obl (and replay.json); one model; the 5,504 three-bit links whose end depends on the order, with kept ends and completion under four sets of symmetries | 7bp |
| gen18.py | Common_16_Forced.obl (and replay.json); one model; every run of productive sends on the runtime and on small three-bit pairs, with the Lean Disagree model | 7bq |
| gen19.py | Common_17_Ring.obl (and replay.json); one model; every ring of 3 to 8 places and every assignment of signs in Z2 and Z3, with orbits under name changes | 7br |
| gen20.py | Common_18_Bend.obl (and replay.json); one model; rings round a middle in 2 to 5 directions, exact count of the readings that tell something other than positions, with controls | 7bs |
| gen21.py | Common_19_Weigh.obl (and replay.json); one model; weights and acts of 2 to 4 things, weight x way under every antisymmetric exchange, with a symmetric control | 7bt |
| gen22.py | Common_20_Clocks.obl (and replay.json); one model; every ordered pair of the bare frame things of depth <= 4 and size <= 6, with three counts | 7bu |
| gen23.py | Common_21_Balance.obl (and replay.json); one model; weights and general parts of 2 or 3 things, weight x way under every antisymmetric exchange | 7bv |
| gen24.py | Common_22_Runs.obl (and replay.json); one model; every ordered pair of the bare frame things to depth 2, over all 145,152 full runs | 7bw |
| gen25.py | Common_23_Bill.obl (and replay.json); one model; the two comparings step 276 left open, each with a circuit within its turns | 7bx |
