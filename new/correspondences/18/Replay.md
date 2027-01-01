# Replay · Correspondences 18

Unzip and enter Obelisk-18. Open atlas.html directly for the interactive plates. No runtime network dependency. After extraction use the simulator to step, omit a turn, cut the return path, inspect a sign prefix or rotate the contact card.

```sh
python3 -I replay.py
python3 -IB machine.py example.json
python3 -IB machine.py example.json /tmp/new-schedule.txt
```

Python 3.11+ with assertions enabled. The first command checks the manifest, embedded figure data, XML, original copied files, mesh topology, binary reconstruction, compiler and application outputs. It regenerates the native sources. The standard run reports which external tools are absent. The last command requires an unused output path.

## Compiler interface

Supply JSON with `bits` between 3 and 261, `x` an integer string such as "0x5", `roles` an optional cycle length of at least two, and `gates` a list of wire lists. A gate's last wire is the target. Zero, one or two preceding distinct controls select NOT, controlled NOT or Toffoli. Bit zero is least significant. The response gives output, issued turns, hits and live-role turns. The example returns `0x1f 438 258 7`. Each emitted line specifies a destination and either A followed by a raw actor number or R followed by a resident index. This instruction stream depends on the commands alone. The Python decoder checks it against an ordinary Boolean simulation. Resident preparations and ordering are defined in [Feedback](Feedback.md).

## External checks

Set any of the following before rerunning `python3 -I replay.py`.

| Variable | Check |
|---|---|
| REPO | Absolute clone with all commit and blob pins, including peer heads. Compare all 83 repository paths and SHA-256 hashes |
| OBELISK | Absolute interpreter path. Execute the four .obl files and four deliberate inversions, checking digests, outputs and receipts. For the pinned build run `bash native-build.sh /absolute/new/build /absolute/clone` with Cargo 1.90.0 and use printed B. This uses the d92abba4 stand-in core |
| LEAN | Absolute Lean 4.24.0 executable. Run Logic.lean with Std, trust zero and warnings fatal, and compare kernel.txt |
| CAD | Any nonempty value reimports Contacts.step under CadQuery 2.7.0. Compare validity, volume, and every through-hole center and radius. CAD export metadata can differ on rebuild |

Run `python3 browser.py` with Playwright and Chromium for the display audit. For regeneration in a disposable copy use `python3 display.py --write`, `python3 browser.py --write` and `python3 -IB card.py --write`. The printable PDF contains the four vector plates. The card is 152 by 140 by 3 mm, notch at upper left, columns 1–34 with extra gaps after 16 and 18. Rows from top to bottom are input integers 0–31, with leaf 0 low. Hole diameters of 3 mm and 2.1 mm distinguish moving and fixed actors. No hole means a miss. STL has no unit metadata. Use mm. The card is a record, without manufacturing tolerances or electromechanical functionality.

## Scope

* Logic.lean kernel checks the literal five-tooth program on every input, plus local sign, cut, Boolean and dependence facts. The unbounded compiler theorem, group bounds and cut optimality have written proofs. No source scripts are treated as a formal proof by themselves.
* core.py checks the full pinned comparison submatrix, all local bit patterns, every single deletion, lengths 2–25, exhaustive gate tests on 3–6 wires and selected 261-bit words. machine.py additionally runs the 87-block majority workload forward and backward. Its three operations per triple are b XOR a into b, c XOR a into c, then the product of the new b,c XOR into a. The new a is the majority. The long program runs in the integer simulator.
* Cycle2, Cycle3 and Cycle4 each replay all 32 local leaf inputs using a shared 42-port comparison table. Input ports duplicate the comparisons of known sums. Equality is checked by every coordinate against a nonsingular ten-profile basis, including the restored roles. The native routines read only at the boundary and the host checks every output, beyond the native covers judgments. Pulse checks the eight cases at the sign port. All deliberate reversals invert one false coverage statement and must fail exactly there. The Rust implementation is numerical evidence, with no hardware identity claim.
* sign.py reconstructs the 527-turn lap and its sign on all 512 phases. It checks all 528 cut ranks under each order, the entire cut identity numerically on five passes, pulse arithmetic on selected passes, and marker routes at every frame. The signed simulation covers the other addresses by proven orthogonality. `sign.json` stores physical masks as hexadecimal strings. The within-pass sign markers and the executable Boolean gate are separate constructions.
* pack.py builds the ZIP from the payload directory only. Its SHA256SUMS covers everything except itself and the release directory. Rebuild only in a clean directory. The verification record and external hash in release are outside the payload.
