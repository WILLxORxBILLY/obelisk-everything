# Inventory: notes/ontology-cube/ (read-only, 2026-11-07)

28 files, 3 folders (root, research/, layouts/), no hidden files. A handover note lives outside the folder: ~/Library/Application Support/Claude/side-session-notes/local_3ec03a7f-3c14-40cc-800f-dd1485f22dc5/ontology-cube-built.md (plus rigorous-spec-handover.md, a .js block, a .py patch). Nothing named like it exists under billy/notes/. I did not open cube.html in a browser.

## 1. File table
| path | bytes | what it is / decides / links |
|---|---|---|
| README.md | 8443 | Seven paragraphs, one per build stage; indexes everything below. |
| cube.html | 89474 | three.js 0.152.2 playground; reads the layouts (section 5). |
| BLM-DYNAMICS-RESEARCH.md | 33168 | Pass 1: formal core, three measures, constraints C1-C14, facts F1-F8, coordinate table, 12 open problems. Fed by research/01-04; feeds layouts/. |
| FORMAL-FOUNDATIONS-PASS-2.md | 34928 | Pass 2: x metrics, z measures, y proof. Fed by research/05-07. Supersedes pass 1 on x and z. |
| RULINGS-cone-20261107.md | 1374 | Billy's verbatim cone rulings (apex A maximally constitutive, centred on the other axes, points down, thin at apex and exponentially wider at the material level, surface is a representation, hyperbolic cone for the firmness-bearer plane). Belongs to notes/cone-model; nothing here cites it. |
| research/01 to 07 | 17-26k each | Strand reports: 01 axis measures, 02 dynamics models, 03 BLM evidence and sources, 04 movement and norm theory, 05 x on worlds, 06 z beyond head counts, 07 goal-directed systems and y. Each has read-status and open problems. |
| layouts/DENSITY-MODEL.md | 4791 | Why facts are densities; rules R1-R6. |
| layouts/make_density.py, make_layouts.py | 8399, 3285 | Generators; rules on [0,1], output centred. |
| layouts/blm-coordinates.csv | 3001 | 47 rows fact,label,colour,time,x,y,z on [0,1]. |
| layouts/blm-2013 ... 2025 .json (9) | 0.5-1.5k | One point layout per slice. |
| layouts/blm-trajectories.json | 12602 | 40 segments, 7 end points. |
| layouts/blm-series.json | 3838 | Point series; superseded. |
| layouts/blm-density.json | 14135 | 7 facts, 12 components, 9 slices; the main BLM file. |

Coordinate convention: every layout JSON declares range [-1,1] (v' = 2v-1). The CSV, DENSITY-MODEL, BLM-DYNAMICS and research/ are phrased on [0,1].

## 2. Formal claims
- x is theorem-grade relative to a declared centred preorder; necessity measure, Spohn ranks, spheres, entrenchment are one structure (PASS-2 1.2): argued from cited theorems, several read as abstracts only.
- Probability is a different structure and fails System P (1.3): argued.
- Scale of x is conventional (1.4): argued.
- No unique non-negative PID for three or more sources (2.2): cited theorem, abstract only.
- z_G = (1 - Omega/((n-1)log|X|))/2 in [0,1] (2.2): argued from Rosas 2019 bounds.
- z_S = (m-1)/(n-1) from coalition logic (2.3): cited result plus agent definition.
- Lemmas 1-4 and the saturation theorem for y (3.3, 3.4): proved from Definitions 1-3.
- Corollaries on status functions and cube corners (3.4): argued.
- Independence of x, y, z (BLM 2.4, 6.2): argued only.
- Dynamics are constraints C1-C14 (BLM 4.3): literature-based, empirical.
- No BLM trajectory violates a constraint (BLM 6.1): empirical but self-described as a coherence check.
- Facts are densities (DENSITY-MODEL): design choice, argued.
- Clean axes; cone shape and hyperbolic geometry (RULINGS): ruling.

## 3. Measures
- x: pass 1 weighted share of interventions survived; pass 2 N = 1 - sup pi, with Pearl PN and the Fainekos-Pappas robustness degree as cross-checks. Adopted by agent. No pi built for any BLM fact.
- y: share of truth-conditions failing if no bearer treats f as holding. Unchanged. Content-decomposition rule missing.
- z: pass 1 PID synergy ratio; pass 2 z_G (O-information or BROJA) plus z_S (coalition logic or Gilbert markers); common p-belief reported separately. None computed. Layouts use head-count x publicity.

## 4. BLM case study
- Facts: F1 systemic injustice claim, F2 speech norm, F3 support (not drawn), F4 state use-of-force statutes, F5 Juneteenth, F6 BLM as plural subject, F7 police to be defended, F8 defund.
- Slices: 2013, 2014, 2016, 2018, 2020-06, 2020-09, 2021, 2023, 2025 (gaps from 3 months to 2 years).
- Rules: z = support share x publicity (0.3, 0.6, 0.95, 0.9, 0.8, 0.7, 0.65); y by role (claim 0.15, statutes 1, norm up to 0.85 then decays, demand 0.55); x by what would undo the fact (Juneteenth 0.70 to 0.82, state statutes about 0.6). Bearer z is irreducibility. Density version: two partisan halves at weight 0.5 from Pew party shares; bearer split founders/crowd.
- Confirmed from sources (mostly secondary): Pew 67/55/55/56/51/52 and party splits; Juneteenth P.L. 117-17 (17 Jun 2021); NY 50-a repeal (12 Jun 2020); EO 14074 rescinded (Jan 2025); decrees dropped (May 2025); Civiqs 42/41 to 2 Nov 2026. The handover note says only Juneteenth was verified in-session.
- Not confirmed: every coordinate; Finnemore-Sikkink one-third; a Kuran reading of 2020; protest counts after Apr 2021; Civiqs 2022-25; conflicting pledge, removal and anti-DEI counts (03 Gaps).

## 5. Page capabilities and formats
- CONFIG: ink, hull, trace, anchor colours; anchorSize; sigmaLevels [1,2]; shellOpacity [0.95,0.4]; weightOpacityFloor 0.35; eigenOpacityFloor 0.3; ellipseSegments 72; playIntervalMs 1200; maxStates 8; coordinatePlanes. Panel sections: Add, View, Timeline, Operator, Layout, Objects, Axes.
- Features: point, segment, plane (3 points or axis value), box, two diagonals, presets; orbit/zoom/pan, orthographic, caption, Present mode; click-twice confirms. Timeline: discrete slider, Play, 2 sigma shell, floor marginal, mean path. Operator: load, estimate from series (8 octants, projected gradient descent), example, eigen table.
- Reads: objects layout {v, range, settings.caption, objects[type point|segment|plane3|planeAxis|box]} or bare array; series {series:{times, facts[{label,colour,components[{name,w,m,s}]}] or points}}, per-time arrays or dicts; operator {states[{label,pos}], P, x0, steps, observed, fit}. Files lacking range [-1,1] get 2v-1 and doubled spreads.
- Writes: Export JSON = {v:2, range, exported, axes, settings, objects} only. Operator goes to its text box. localStorage keys: ontology-cube-v2, -settings-v1, -series-v3, -operator-v1. Needs network for three.js and fonts.

## 6. Open problems the files list
- PASS-2 5: scale of x; centring; modal vs epistemic; redundancy for n>=3; bearer probability model; y content decomposition; intervention vs destruction; Quine; ten primary sources unread; Gilbert at adult scale.
- BLM 7: no metric on worlds; z unmeasured; y circularity; overlapping intervention families; firmness vs stability; thresholds not constants; hidden preferences; memory term; naturalness; data gaps; coordinates are estimates.
- Handover note: operator P and Lyapunov V were blank in Billy's spec (later replaced by estimation). Each research file lists more.

## 7. Contradictions
1. README paragraph 1 says presets sit at z = 0.5 and the page is [0,1]; code is centred (z = 0).
2. README "Coordinates" says planes are faint grids; the Timeline paragraph and code say grids are gone, boundaries only.
3. Handover note: two ownership entries name opposite sessions as owner and use local_09d6a57c for both builder and "other". Heading times (19:10, 19:20) precede 18:05 and exceed the file's mtime (18:13).
4. BLM-DYNAMICS 2.1, 2.3 and section 8 are superseded by pass 2 and README, with no banner.
5. C3 (y high implies z high, "consistent") conflicts with PASS-2 section 4 (that coupling dissolved).
6. PASS-2 2.4 predicts statute z_S near 0.5; layouts give F4 0.70-0.78 and F5 0.90-0.92.
7. PASS-2 says z for F1 and F2 is publicity; DENSITY-MODEL R1 and layouts still call it z.
8. R4 gives bearer spread (0.05,0.03,0.10); code also uses (0.06,0.05,0.14) for the crowd and (0.03,0.05,0.05) for F8 Republicans.
9. research/04 numbers facts F1-F5; the synthesis uses F1-F8.
10. BLM 5.2 stops publicity at 0.7 from 2023; code uses 0.65 in 2025.
11. RULINGS (clean axes, cone) sits here unmentioned; pass 1 and 2 say independence is only argued.

## 8. Wrong or unverified
- Pass-2 theorem is near-circular: Definition 3 and Lemma 1 give y = 1 for reference facts. "Exactly" (the converse) is not shown by Lemmas 1-3. The doc itself says "by definition".
- Nagel, Sommerhoff and Powers (book) came from secondary texts; many other sources are abstract or memory only. 2026 citations are not checkable here.
- z_G applies the (n-1)log|X| bound to Y as if it shared the alphabet size.
- Pre-2017 support shares in make_density.py (0.12/0.08, 0.40/0.25, 0.70/0.30, 0.75/0.25) have no poll behind them; 03 says none exists. Republican 2021 share 0.22 is derived from "78 oppose".
- Estimated operator: 40 pooled transitions from estimated inputs; unequal slice gaps counted as one step; octant cut at 0 is arbitrary; RMS 8.08e-2 vs 9.75e-2 for identity is a small gain; unidentified rows held at identity make several absorbing states, so a unique pi is not guaranteed (page handling not checked). The "absorbing octant" result mostly mirrors the input rules.
- F8 Republican half ends after 2021, so later F8 weights sum to 0.5.
- Export omits series and operator.
- Handover claims of "no console errors" were not rerun.
