# Multiscale Geometry and Learning · X

**Three live grades, three ordinary turns, sixteen laps.** Keep the same positions A, B, C. Turn B through A, C through the new B, then A through the new C. Feed the result straight back. Starting with the historical ports p0, p1, p3 gives the longest possible cycle of any fixed word on three positions without outside actors. Three turns are necessary to achieve it.

[Theorem](THEOREM.md) · [Offline atlas](atlas.html) · [Print plate](Plate.pdf) · [Native triple](Ring.obl) · [Lean](Feedback.lean) · [Build](BUILD.md) · [Assembly](mechanism/X.step) · [Source ledger](SOURCE.md) · [Handoff](HANDOFF.md) · [Complete ZIP](Obelisk-Scale-X.zip)

![The four-phase quotient, witness recovery, angular response and two carry faults](Plate.png)

## What the material observer would see

| Laps | A, B, C in decimal grade coordinates | AB, AC, BC | p4 against A, B, C |
|---|---|---|---|
| 0 | 1, 2, 8 | 101 | 100 |
| 4 | 10, 11, 3 | 101 | 011 |
| 8 | 8, 2, 1 | 101 | 001 |
| 12 | 3, 11, 10 | 101 | 110 |
| 16 | 1, 2, 8 | 101 | 100 |

Internal comparisons cannot resolve the four rows above the same visible phase under any internal continuation. The relation AB XOR BC reverses each lap. The full grade changes persist across visible returns. Exactly six consecutive samples from p4 against A suffice to synchronize from unknown phase. A witness missing the initial direction A+C can never synchronize. The witness has no role in the update.

A separate turn-only compiler yields arbitrary finite binary counters with commuting lower scales. At four bits, 103 turns implement a directly readable binary increment. This costs more than the three-turn orbit and supports a different encoding and extension contract. Both are exact constructions. Neither proves learning improvement.

![Mechanical design at the initial port](X.png)

**Physical status.** Two marked intermittent wheels and a three-pin driver implement a proposed encoding of one closed orbit under explicit contact and holding premises. Each port realizes one turn in the next-actor frame. An entire revolution restores lab orientation. A steady work source is required. The device has no electronic gates, volatile latches, pulse generator or operator-selected branch. The feedback is in the carry pin. This is an unbuilt, unqualified machine. It does not directly transform arbitrary metal representations of grades. Loading the eight-lap dependent triple into this sixteen-state encoding would give the wrong answer. The delayed-input service and reader redundancy of IX are separate tasks.

## Reproduce

Extract Obelisk-Scale-X.zip and enter Obelisk-Scale-X. The Rust interpreter, its stand-in dependency and locked dependency sources are included. Install the versions in SOURCE.md with Lean and Cargo on PATH.

~~~sh
sha256sum --check --quiet SHA256SUMS
python -m pip install -r requirements.txt
sh replay.sh
~~~

Open atlas.html locally without a server. Set CHECK_BROWSER=1 for Playwright and Chromium testing. Set CHROMIUM if the binary is elsewhere. CHECK_CAD=0 skips regeneration while keeping the supplied STEP and DXF checks. REPLAY_PARENT selects a writable scratch directory. The output directory is printed and preserved. To reproduce the optional image use `python mesh.py body.json` then `blender -b -P render.py -- body.json`. Repackage from the branch with `python package.py` and the pinned Git objects and Cargo cache. The archive manifest covers every file except itself.
