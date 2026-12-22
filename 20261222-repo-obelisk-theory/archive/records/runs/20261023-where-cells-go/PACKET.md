# Packet: where the cells go under the fastest shrinking of the drawn region

```text
owner: researcher (Fable research session, worktree cranky-ritchie-6f2cda)   reviewer: starscream
tracker: #20     branch: claude/research-packet-905ad9     base: main 1a773e1
question (Will, 2026-10-23): "Find out where the cells go. Remember that there are exams and
  coordinate in addition to the dynamics and drawing." ("exams" read as axes: the three axes and a
  cell's coordinates on them, height and direction around the axis, not only its distance.)
law under test (a proposal, not adopted): each cell moves in the direction that reduces the
  drawn region's volume fastest. Cells stay outside the cone and in the slab. Speed is taken as
  one unit per unit of path for the trajectories, and as the gradient's own size for the
  question of how the surface is approached. Activation is not included; how activation would
  enter a law of motion is unspecified (standing fact: neither an effect nor independence is
  assumed).
status: evidence for Will. Flows under the tent (shadow), sector and sweep (Minkowski) drawings,
  one and two cells. Every number by two methods (flow.py, flow2.py, outputs). Nothing adopted.
```

## 1. The answer in two paragraphs

A lone cell goes to the surface of the cone, never toward the apex, under all three drawings. It sets off almost at right angles to the surface (between 2° and 31° off the perpendicular; between 44° and 89° off the direction to the apex), and always with a downward component, because under every drawing a cell's region shrinks when the cell is lowered at a fixed distance out (proved for the tent, computed for the other two). The downward bend accumulates along the path, so where a cell lands depends on how far out it started: a cell near the apex lands on the surface just below its own height (start at height 0.875 a quarter of the way out, land at 0.80), while cells that start far out or low reach the floor first and slide along it to the rim, at the material end (tent map: from r ≥ 1.5 at start heights ≤ 0.5, from r ≥ 2 at height 0.9; e.g. start at (2, 0.6) or (3, 0.5), land at height 0); the floor is enforced as a boundary of the motion. The sector drawing lands cells a little higher than the tent and the sweep a little lower, but the map is the same shape under all three. Near the surface the pull is proportional to the square root of the departure (proved for the tent from the closed form, computed to three digits for all three), so if a cell's speed is the pull itself, it reaches the surface in finite time. H1 ("the surface is an asymptotic limit") is incompatible with this candidate law under gradient speed; this is a property of the candidate, and H1 itself is unchanged. An asymptotic approach would need a speed that dies out at the surface (proportional to the departure, say) rather than the gradient.

Two cells whose regions overlap attract each other around the axis, but weakly. The union of their regions grows with the angle between them until the regions separate (near 150° at the same height and distance), so coming together shrinks the region, and the sideways pull at 60° apart is about a quarter of the inward-and-down pull (tent 0.069 against 0.30 and 0.39; sector 0.106 against 0.62 and 1.02). Over a whole descent from 60° apart, the two cells close to 53° (tent) or 55° (sector) and then land on the floor's rim, still far apart. In the one two-cell start tested (height 0.6, distance 2, 60° apart, tent and sector) the cells landed before meeting; whether clusters can form under this law was not tested beyond that. A cell tucked under another cell's region feels nothing at all (its gradient is exactly zero under both drawings tested) and stays where it is until the cell covering it moves off. In Will's axes this reads: approaching the reference costs height, so the motion turns cells from the constitutive end toward the material end, and far cells end up entirely at the material end; a cell's direction around the axis, its local/global and input/output mix, drifts a little toward its neighbours' and no more; and a shadowed member is motionless.

## 2. Findings

### W1. A lone cell goes to the surface, bending toward the floor. [direction: proved for the tent, computed for all; landing map: computed]

**Picture.** Put one cell anywhere outside the cone. Under the fastest shrinking it heads for the surface along a path that starts perpendicular to the surface and bends downward as it goes. Short trips end near the cell's own height. Long trips end at the floor's rim.

**Statement.** Tent, one cell, closed form g = t·E(R)/3 with t = 1 − h and R = r/t: ∂g/∂r = √(R² − 1)/(3R) > 0 and ∂g/∂h = arccos(1/R)/3 > 0 (the latter is the #17 derivative). So the velocity −∇g points inward and downward for every position. Writing x = arccos(1/R), the downward component exceeds the inward one by the factor x / sin x > 1 for every R > 1: the velocity is never parallel to the inward normal and always leans downward from it, by an angle that vanishes as the cell nears the surface. Sector and sweep: the same signs by the #17 grid (sector, no rise in 570 lowering moves) and by finite differences on the sweep's closed form at every tested point.

**Checks (flow.py A, flow2.py E).** Start, then the angle of the velocity off "toward the surface" / off "toward the apex", then the landing height:

| start (r, h) | s | tent | sector | sweep |
|---|---:|---|---|---|
| (0.25, 0.875) | 0.28 | 5° / 77°, lands 0.801 | 15° / 57°, 0.817 | 8° / 79°, 0.799 |
| (0.8, 0.8) | 0.82 | 9° / 68°, 0.465 | 15° / 44°, 0.564 | 18° / 77°, 0.441 |
| (2.0, 0.6) | 2.04 | 9° / 66°, floor rim | 14° / 70°, floor rim | 27° / 83°, floor rim |
| (0.9, 0.3) | 1.14 | 2° / 85°, 0.185 | 7° / 76°, 0.194 | 6° / 89°, 0.181 |
| (3.0, 0.5) | 3.04 | 10° / 64°, floor rim | 27° / 82°, floor rim | 31° / 86°, floor rim |

Landing map (rows start height, columns start distance out 0.3, 0.6, 1.0, 1.5, 2.0, 3.0), tent: h = 0.9 → 0.78, 0.62, 0.39, 0.12, rim, rim; h = 0.5 → in, 0.44, 0.23, rim, rim, rim; h = 0.1 → in, in, 0.04, rim, rim, rim. Sector lands higher (h = 0.9 row: 0.81, 0.70, 0.55, 0.35, rim, rim); sweep lower (0.78, 0.61, 0.34, rim, rim, rim). Gradient check at two points: tent closed form (0.323, 0.439) against sections (0.322, 0.435); sector closed form (0.291, 0.166) against quadrature (0.291, 0.166).

### W2. The surface is reached in finite time under gradient speed. [proved for the tent; computed for all three]

**Statement.** Near the surface, with R = 1 + ε and departure d = tε, the tent's gradient has size √((R² − 1)/R² + arccos(1/R)²)/3 ≈ (2/3)√(d/t). A motion d′ = −c√d reaches d = 0 at time 2√d₀/c. So under "speed equals the pull" a cell lands in finite time, and H1 (CURRENT-POSITION §2: "the surface is an asymptotic limit") is incompatible with this candidate law under gradient speed; this is a property of the candidate, and H1 itself is unchanged. A law with speed proportional to the pull times the departure (or any speed vanishing at least linearly in d) would make the approach asymptotic; that is a choice, not a consequence.

**Check (flow2.py F).** Gradient size at departures 0.1, 0.01, 0.001, 0.0001 at height 0.5: ratios per tenfold of departure 2.88, 3.13, 3.16 (tent), 3.56, 3.19, 3.17 (sector), 2.99, 3.14, 3.16 (sweep), against √10 = 3.16; the tent asymptote (2/3)√(d/t) gives 0.0298 at d = 0.001, matching the computed 0.0298.

### W3. Neighbours attract around the axis, weakly; in the one two-cell start tested they land before they meet. [computed; the sign by two views]

**Picture.** Two cells at the same height and distance, some angle apart. While their regions overlap, each shrinks the drawing by turning toward the other. Once the regions no longer overlap there is no pull. The turn is slow next to the descent.

**Checks (flow.py B, D; flow2.py G).** Union volume by angle (tent / sector): 10° 0.588 / 0.940; 30° 0.745 / 1.211; 60° 0.864 / 1.409; 90° 0.915 / 1.478; 120° 0.933 / 1.499; 150° and 180° 0.937 / 1.503, where the regions have separated (the closed-form tent sum of the two alone is 0.941; the 48-gon setting reads slightly low). Rising with angle means coming together shrinks the region. Azimuthal velocity of the second cell toward the first: 60° apart, tent −0.069, sector −0.106; 120° apart, −0.008 and −0.009. Full descent from 60° apart until both land: separation 60 → 56.8 → 54.5 → 53.4 → 53.4 (tent), 60 → 58.1 → 56.6 → 55.3 → 55.2 (sector); both land on the floor's rim at departure 0.000.

### W4. A tucked cell is frozen. [follows from the law: p lies in the interior of W(o) under both drawings, so the drawn region does not depend on p's position nearby; computed check]

For o = (3, 0, 0.9) covering p = (2, 0, 0.6) (the #17 example), the gradient on p is (0, 0, 0) under the tent and under the sector, to the last digit; the gradient on o is (0.33, 0, 0.52) and (0.94, 0, 2.55). A member whose region is inside another's contributes nothing and is moved by nothing.

### W5. In Will's axes. [reading of W1–W4]

- Height (material to constitutive): the motion always lowers a cell. Reaching the reference costs constitutiveness; a cell far from the reference ends at the material end.
- Direction around the axis (the local/global and input/output mix): changes only through neighbours, and little; a lone cell keeps its mix exactly (by rotational symmetry of the one-cell gap).
- Departure: falls monotonically to zero, in finite time under gradient speed.

## 3. What this packet does not do

- Does not adopt the law. It is one simple candidate law; the metric that defines 'steepest', the speed law, the drawing and the handling of the floor and the cone are all choices. It is written down so that its consequences can be judged.
- Does not include activation; if activation entered as a speed factor common to all cells, paths would be unchanged and only timing would change; with cells of different activation the paths would change too.
- Does not run three or more cells, or two cells under the sweep (no deterministic two-cell sweep volume is available; the reach integral is too coarse for gradients).
- Does not prove the downward component for the sector and the sweep (computed only), nor the attraction's sign in general (computed at one height and distance).
- Does not say whether cells should go to the floor's rim. That is the picture for Will.

## 4. The picture for Will

A cell starts well outside the cone, halfway up. Under the fastest shrinking of the drawn region it slides to the surface and finishes on the rim of the floor, at the material end, not at its own height; and it gets there in finite time. A cell that starts close to the apex finishes just below where it started. Two neighbours turn slightly toward each other on the way down and land apart; a cell hidden under another does not move.

## Reproduce

```bash
python3 -u records/runs/20261023-where-cells-go/flow.py
python3 -u records/runs/20261023-where-cells-go/flow2.py
```

About 2 and 4 minutes; no third-party packages. Uses `section_gap` and the polygon helpers from the #17 run folder with 48-gon discs and 80 slices (about 1% on two-cell tent volumes).

## Review

Reviewed by starscream 2026-10-23 (pass with changes); required errata applied by the lead on the owner's behalf; see records/runs/20261023-research-packet-review/.

Later results (2026-10-26, tracker #31 and #30): W5's downward lean is proved for the sector within √2 of the apex (`records/runs/20261026-lean-proofs/PACKET.md` T1) and for the sweep (T2); beyond √2 the sector's stays computed. W3's attraction is proved for any two cells under all three drawings: the drawn volume is non-decreasing in their angular separation (`records/runs/20261026-attraction-map/PACKET.md` T1), so two cells never push apart. With two cells, #30 also finds (computed, height 0.6, distance 2.0) that pairs starting 30° or less apart under the sector, 25° or less under the tent and the sweep, meet before landing, so this packet's picture sentence 'Two neighbours … land apart' holds for its 60° start only; with three or more cells nothing is proved (three-cell runs there). Under the slowing speed law the departure decays like 1/t² (lean-proofs T4).

Later result (2026-10-26, tracker #38): §1 and W2 say H1 "is incompatible with this candidate law under gradient speed". That wording predates W-030. On 2026-10-24 Will agreed ("okay agreed") to the motion as a declared synthetic law for test worlds only, and W-030's recorded scope says the law "says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law)". The review of #31 removed the same phrasing from that packet's T4 for this reason (`records/runs/20261026-research-packet-review/review.md` F6; flagged for this packet in `records/runs/20261026-pictures-for-will/EVIDENCE.md` flag D1). Read §1 and W2 as follows. Under gradient speed a cell reaches the surface in finite time (proved for the tent, computed for all three; W2's tag), so in test worlds run with that speed the surface is reached, not approached as a limit. This is a property of the declared law. It is not a judgement on H1, which stays as written in CURRENT-POSITION §2. W2's computation and its slowing alternative stand. The sentences above are left as written.
