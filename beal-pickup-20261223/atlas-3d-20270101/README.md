# 3D atlas of the joint work (lane `claude/charming-lamport-jwhw0a`, 1 January 2027)

Open `index.html` in a browser (works offline; three.js r170 is embedded, MIT licence in `THREE-LICENSE.txt`).
Every object is computed and checked from the actual data by `build_atlas.py` before it is drawn:

| scene | what it shows | exact content behind it |
|---|---|---|
| 1 | the selected square as K5: the five axes H = 36, 67, 96, 99, 100 are the vertices of a 4-simplex (rotating in 4D), the ten S grades its edges; the nine slots move through the five-turn install and the five-turn undo | S = positive closure of 3, 35, 4, 68; H = its nonzero complement in W; h_i + h_j = S edge (bijection); every step a positive comparison; signs under both conventions |
| 2 | the nine-slot bank with its live comparison graph | b between every pair of slots at every turn; at the hold point the five axis slots form a complete K5 |
| 3 | the 16 cross matrices as the vertices of a 4-cube | all zero: UV = VU; all one: UV = −VU (one retained sign); 14 mixed: signed actions differ (kernel-checked, `../lean/ReplacementRetrieval.lean`) |
| 4 | B16 partners on the normalized moment curve (t, t², t³) | A (7 points) and B (m points) have the same centroid in all six coordinates, checked in exact fractions, for the eight Lean-checked partners (31, 37, 39, 40, 41, 47, 54, 71) |
| 5 | record-cost landscape | bits needed to say which excursion occurred (4 to 13) against the most a fixed sign convention can carry (at most 4) |
| 6 | B16 symmetric short lists: the 4,960 residue triples mod 30 as a voxel tetrahedron, by which class law fails, for m = 26, 33, 34, 39, 71 | NEW-RESULTS section 45: no symmetric partner at 26 or 33 (cube-root law, then a descent by 3); 39 and 71 controls pass |
| 7 | the 16 silent shifts of the source as a 4-cube: 8 refused by the guard (one linear read), 7 blind (a 3-dim subspace) with the paid reads that catch each | theorems E5, E6 (`../joint-excursion-20270101/`) |

Also here:
- `plates/` (matplotlib, PNG 220 dpi and SVG): P1 record cost, P2 history fibres, P3 guard law, P4 B16 order of agreement,
  P5 cross matrices, P6 anatomy of one excursion, P7 the source price (E5, E6), P8 symmetric short lists and the class laws (section 45), P9 cancellation order against forced depth (section 46), P10 the F18 level-0 mass near the budget (section 47, drawn by `../f18_level0_plate.py`).
- `cad/` (trimesh): `selected-square-K5`, `cross-matrix-tesseract`, `b16-moment-curve-m47`, `bank-graph-E96-hold`,
  `b16-symmetric-m33-voxels`, `source-shift-tesseract`, each as
  `.glb` (with colours; opens in any glTF or CAD viewer) and `.stl`.
- `renders/`: high-resolution renders of each scene (headless Chromium, WebGL).
- Rebuild: `python3 build_atlas.py && python3 build_plates_cad.py && python3 build_html.py` (needs numpy, matplotlib, trimesh,
  and `three.module.min.js` in this folder).

The geometry is exact combinatorics on the stated data; projections from 4D and the moment-curve normalization are views,
not claims. No physical reference, scheduler or probability is drawn or implied.
