# Start here: the 2026-11-09 law of motion, handed to the Obelisk agent

Agent-written 2026-11-09, about 20:55 CST, on Billy's order of 20:52 CST (verbatim in `/Users/wrm/Developer/billy/notes/reconciliation-20261107/DECISIONS.md`). This package is read-only material for you. It changes nothing in `/Users/wrm/Developer/obelisk-theory`, and it adopts nothing into Obelisk: what is folded in, and when, is Billy's decision.

Paths are absolute, or relative to this folder (`/Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261109/`). Obelisk's files are cited at its HEAD `ef50064`.

## Rules before anything else

1. Read `/Users/wrm/Developer/AGENTS.md`, then `/Users/wrm/Developer/billy/AGENTS.md`. They are Billy's standing rules in his words, and nothing here overrides them. The ones that bite here:
   - never commit, push, send or publish on his behalf;
   - `/Users/wrm/Developer/billy/blob/` is read-only;
   - record his rulings verbatim and dated;
   - give findings first: what gets folded where is his call.
2. Obelisk's own rule on motion stands: W-050 (2026-10-29, his verbatim "The second"). The theory does not say how cells move, and a law of motion is a hypothesis under test. Everything in this package is offered on that footing.

## What is in the package

| File | What it is |
|---|---|
| `START-HERE.md` | this file |
| `DYNAMICS-SPECIFICATION.md` | the law of motion, stated in Obelisk's coordinates (h, d, θ), with every symbol and declared value |
| `CONJECTURE-RESOLUTIONS.md` | where each of W-050, C-007, C-011, C-035, C-036, C-037, R7, R8 and R9 stands under the law, and how far |
| `VERIFICATION.md` | how to check the package, the tests and the Lean citations, and what was checked |
| `py/` | the code, standard library only: `cone_3d_law.py` with its tests `test_cone_3d_law.py`, and the four law files it imports (`integrated_law.py`, `field_law_stochastic.py`, `field_law.py`, `clock_gate.py`). They are byte-identical copies of `/Users/wrm/Developer/billy/notes/model-update-20261109/py/` as of 20:55 CST |
| `CHECKSUMS.sha256` | sha256 of every other file here |

The full source is `/Users/wrm/Developer/billy/notes/model-update-20261109/UNIFIED-MODEL-20261109.md`, especially §3 to §6, §5.13 and §6.9. It is the one self-contained specification of the rebuild. This package translates the part that meets Obelisk.

## The rebuild in five steps

1. **The first law failed, and why (Theorem C).**
   - The first law of 2026-11-09 put reality's cells on worldlines and let influence travel along the cone's downstream order.
   - Theorem C (UNIFIED §3.7) proves that influence travelling that way never reaches the opposite direction, for any cross-section of the cone. With the round cone, which is Obelisk's, it never reaches even a direction 90° away.
   - So no cycle round the compass (global → input → local → output) can be driven along the order. The first law failed all three of its basic simulation checks.
   - The fix is premise P-Sig′: influence inside reality runs over reality's own moments, not along the order.
2. **The law of motion over moments of persuasive uptake.** Reality is a field over fixed cells round the compass. Each cell holds two opposing units, the movement M and the counter K, which fire or not.
   - A unit fires with probability σ(β·margin): a kinetic Ising (asymmetric Hopfield) recurrent network, as Billy ordered at 12:52. The margin is what its linked neighbours send, the background load, and what it newly reads of the order, minus a threshold and its own fatigue.
   - Every exchange passes through the two cells' persuadability π (R7). π closes on fatigue, relaxes to its resting value, then opens on present excitation (his 14:13 order). New order content opens it only together with persuasion (his ruling of about 15:56).
   - Moments tick only on persuasive uptake (his words of 12:52), so a quiet system has no moments.
   - His rulings of 18:08 made the two poles symmetric. They also made fatigue and resting persuadability relax per calendar window, while everything else waits for moments.
3. **Obelisk's cone decides who exchanges with whom (`cone_3d_law.py`).** Each cell sits at its Obelisk place (h, d, θ).
   - Two cells exchange exactly when their wedges are not apart, ¬`WedgesApart` (`Wedges.lean:261`): when the angle between them is less than the sum of their half-widths `halfWidth` (`Wedges.lean:197`).
   - So the exchange graph is derived from Obelisk's geometry, not chosen.
   - When every cell has one half-width in (π/24, π/12] on a 24-cell compass, the graph is the nearest-neighbour ring the law was first run on, and the field is that law firing for firing.
4. **Cells move along their own level toward their setpoint.**
   - Persuasive uptake closes a cell's setpoint distance g = d/√2 at the rate η_g·π·u, along the cell's level (R9's σ fixed).
   - The setpoint distance stays positive for every finite number of moments: Obelisk's `positive_gap_barrier` (September archive, `DynamicsCertificate.lean:85`).
   - Half-widths only narrow as cells approach their setpoints, so links only close.
5. **Quiet is maintained configuration (C-036).**
   - With no persuasive uptake, no moment ticks. Every cell's place, setpoint, half-width and links are then frozen bitwise across quiet windows, while fatigue and resting persuadability rest.
   - Stance (M or K) is a separate thing from place (h, d, θ): a cell moves with the uptake of both poles together.

## How to orient and verify

1. **Read, in this order:** this file, `DYNAMICS-SPECIFICATION.md`, `CONJECTURE-RESOLUTIONS.md`, `VERIFICATION.md`.
2. **Check the package and run the tests** (commands in `VERIFICATION.md`):

   ```
   cd /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261109 && shasum -a 256 -c CHECKSUMS.sha256
   cd py && python3 -m unittest test_cone_3d_law.py
   ```

   Expect every checksum OK and `Ran 9 tests ... OK`.
3. **Check every Obelisk citation** against `/Users/wrm/Developer/obelisk-theory` at `ef50064`, read-only. The lines are listed in `VERIFICATION.md`.
4. **Read the labels.** [M] means proved, in UNIFIED or in Obelisk's Lean. [N] means checked numerically only. [R] means a reading, not a result. Agent-written choices that Billy has not ruled on are marked as such. The main ones:
   - the weights each link carries;
   - the rate η_g (no value is declared);
   - adding the calendar relaxation to the per-moment one rather than replacing it.
5. **Take questions and findings to Billy, one at a time.** Do not message other sessions about this work.
