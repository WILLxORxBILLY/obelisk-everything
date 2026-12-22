# Verification

Agent-written 2026-11-09, about 21:10 CST, on Billy's order of 20:52 CST. Every command below only reads, except that running Python without `-B` writes a `__pycache__/` folder beside the code. Use `-B` to leave the package exactly as it is.

## 1. The package is intact

```
cd /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261109
shasum -a 256 -c CHECKSUMS.sha256
```

Expect `OK` for every file. `CHECKSUMS.sha256` lists every file in the package except itself. It was written last.

## 2. The tests pass inside the package

```
cd /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261109/py
python3 -m unittest test_cone_3d_law.py
```

or, writing no bytecode and ignoring the environment: `python3 -E -s -B -m unittest test_cone_3d_law.py -v`. Expect `Ran 9 tests` and `OK`.
- Standard library only; Python 3.9 or later.
- Every import resolves inside `py/`: `cone_3d_law.py` imports `integrated_law.py`, which imports `field_law_stochastic.py`, `field_law.py` and `clock_gate.py`.

What the nine tests check (labels as in `DYNAMICS-SPECIFICATION.md`):

| Test | Checks |
|---|---|
| CD1 | the dictionary of §1 for 500 random cells: σ two ways, 4·Area = σ², g·\|A s*\| = σ²/2, α = arccos(segA) = 2·arctan(√2g/σ), Obelisk's (h, d) round trip, the level (σ, g) giving the cell back, s* on A's cone, `interior_share_single` in Lean's form |
| CD2 | `WedgesApart` holds exactly when no direction lies strictly inside both wedges, and is symmetric (300 random pairs, 3,600 directions) |
| CD3 | the tent drawing's gap adds for three cells whose wedges are pairwise apart, exactly in grid points (`unionGap_union`), and not for two whose wedges overlap |
| C3D1 | 24 cells at one half-width in (π/24, π/12] with η_g = 0: the nearest-neighbour ring law, firing for firing, with gates and uptake equal, stepped and under the clock; no links just below π/24, second neighbours just above π/12 |
| C3D2 | at half-width π/4 − 0.01 each cell links to five on either side, and one trigger lights five cells in a single moment |
| C3D3 | level motion keeps σ and θ, closes the setpoint distance exactly as §7 states, deepens the setpoint, and only narrows half-widths and links |
| C3D4 | across 300 quiet windows: no moment, place and links bitwise unchanged, fatigue and resting persuadability relaxed by the declared factors (C-036) |
| C3D5 | the discrete `positive_gap_barrier`; no motion without uptake; an unpersuadable cell never moves |
| C3D6 | the clock before 18:08 freezes everything; a counter-led episode moves the cells exactly as a movement-led one (stance orthogonal to place) |

## 3. The code is the model's

The six files in `py/` are byte-identical to `/Users/wrm/Developer/billy/notes/model-update-20261109/py/` as of 20:55 CST:

```
cd /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261109/py
for f in *.py; do cmp "$f" "/Users/wrm/Developer/billy/notes/model-update-20261109/py/$f" && echo "same: $f"; done
```

A later change in the model folder would show here as a difference. Then the package describes the code as of 20:55.

## 4. The Obelisk citations

All in `/Users/wrm/Developer/obelisk-theory` at `ef50064`, read-only (`git -C /Users/wrm/Developer/obelisk-theory rev-parse --short HEAD` should print `ef50064`). Checked by this session at about 20:55 CST:

| Citation | File and line |
|---|---|
| `cone` | `theory/proofs/lean/Obelisk/Geometry.lean:179` |
| `slab` | `theory/proofs/lean/Obelisk/Interior.lean:189` |
| `shadowOf` (the tent) | `theory/proofs/lean/Obelisk/Interior.lean:1403` |
| `wedge` | `theory/proofs/lean/Obelisk/Wedges.lean:139` |
| `halfWidth` | `theory/proofs/lean/Obelisk/Wedges.lean:197` |
| `mem_wedge_iff_angle` (needs h ≤ 1 only) | `theory/proofs/lean/Obelisk/Wedges.lean:211` |
| `WedgesApart`, `wedgesApart_comm` | `theory/proofs/lean/Obelisk/Wedges.lean:261`, `263` |
| `wedge_inter_wedge_eq_empty`, `inter_subset_cone` | `theory/proofs/lean/Obelisk/Wedges.lean:268`, `280` |
| `unionGap`, `unionGap_union` | `theory/proofs/lean/Obelisk/Wedges.lean:420`, `442` |
| `segA`, `interior_share_single` | `theory/proofs/lean/Obelisk/CircleSegment.lean:28`, `632` |
| `positive_gap_barrier` | `origin/origin-2026-09/founding-downloads/Archive/obelisk-proof-2026-09-20_072235/workstreams/17-dynamics-certificate/DynamicsCertificate.lean:85` |
| C-036, Billy's words | `theory/conjectures/C-036-quiescence-is-maintained-configuration.md:20` |
| W-050 | `theory/APPROVALS.jsonl:85` |
| C-007 → E6 | `theory/conjectures/C-007-…md`; `origin/origin-2026-09/research-20261011-deep-passes/obelisk-research-20261011/EXTENSIONS.md:196` |
| C-011 | `theory/conjectures/C-011-…md`; `theory/CURRENT-POSITION.md:263` |
| C-035, C-037 | `theory/conjectures/C-035-…md`, `theory/conjectures/C-037-…md` |

C-007's pointer names `research-20261012/EXTENSIONS.md`, which is not in the repository. The text cited above is the 2026-10-11 copy that is.

## 5. What was run, and what was not

**Run by this session.**
- The nine tests above, inside `py/`, with Python 3.9.6: all pass.
- The same code in the model folder: 175 tests there and the bridge session's 65 in `/Users/wrm/Developer/billy/notes/bridge-20261109/py/`, all passing, 2026-11-09 20:20–20:28 CST, with one declared expected failure unrelated to this package (CE7b).

**Not done.**
- The law's own theorems (C3D1 to C3D6) are proved on paper in UNIFIED §6.9 and checked in Python. They are not in Lean.
- The Lean results cited are Obelisk's own; this session did not build or rerun Lean.
- No data: nothing was fitted or tested on any record.
- The likelihood and the quadrant filter do not yet cover the cone field's pairwise links or moving places.
