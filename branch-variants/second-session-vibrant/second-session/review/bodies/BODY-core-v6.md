# Body report: core-v6

Agent-written, 2026-12-23. Statuses are the sources' own. Nothing was built or run.

## What this body is

One folder: `2-core-and-proofs/20261222-repo-obelisk-v6`, the v6 proof repository. 1,714 indexed passages, read in two chunks. The live files carry no dates; the last commit is 15 December 2026. Engine certificates are dated 8 to 10 December. An archive of v1 and v3 Lean sits inside (10 to 15 November 2026: grain of salt). `WALL.md` is the generated list of guarded statements: 12,204 theorems, of which 77 take a cited hypothesis, 4 an outside conjecture, 5 an outside certificate.

## What it holds, in the order of its logic

1. **One form.** The invariants are one symmetric 2x2 form. It does not give the nappe, the unit, or (over the rationals) the order [J-extra-018-001, J-extra-018-002]. A port exists exactly when a square class is a square [D-core-004-005].
2. **Port geometry.** Shared ports are commutators; cross ratios; harmonic quadruples [D-core-003-022, D-core-003-026].
3. **Selection.** Positivity on four cells picks the Ising value [D-core-007-024].
4. **The sandwich side.** Twists that commuting probes miss, exact counts, closed routes [D-core-005-031, J-extra-018-032, J-extra-018-030].
5. **Memory.** Holonomy of ports, exact counts of states, forgetting, interfaces [D-core-006-018, D-core-010-001, J-extra-017-014].
6. **Reading the cone.** Pooled readings, controls [D-core-002-032, D-core-021-045].
7. **Cost and limits.** One-wire programs; the limits on its own physics lines [D-core-012-021, J-extra-011-038].

## What the thread lacks from it

1. **Memory of two ports is a loop (3.9, joins 3.13).** Let the state be a port vector and the actions two involutions A and B. Each alone returns in two steps: one bit. If they commute, four vectors are reached. If they share exactly one port, then "together no finite memory suffices" [J-extra-018-019], from every start off that port. The memory invariant is 2 plus the trace of the loop AB [D-core-006-018, D-core-005-003]. A triangle of cells has holonomy H with H² = −1 for every choice of ports and link scales; a star is flat [J-extra-018-021, J-extra-018-023].
2. **Replacements compose only with a delay (3.9; section 4, step 6).** A component must remember exactly its interchange classes: states that every action word leads to the same view, permissions included. Faithful local replacements then compose on any network with a delay on every cycle. Without the delay it fails [J-extra-017-014, J-extra-017-015].
3. **Exact counts of states (3.9).** Two damped reflections, dampings a and b, a quarter-turn loop: four hidden states always work, three exactly when 4 ≤ 1/a² + 1/b², two never [D-core-010-001]. For a loop of one sixth of a turn at contrast 1/2: four exactly when 3a² ≤ 2, three exactly when 3a² ≤ 1 [D-core-012-010, D-core-012-012]. A regular k-gon carries a loop of 2π/m up to cos(π/k)/cos(max(π/m, π/k − π/m)). Beyond m = 2k the Jones index is not the count: at m = 7 three states reach 1.189 [D-core-000-030, D-core-000-031]. Necessity is proved only at k = 3, m = 4.
4. **The cone's pooled reading keeps memory (3.9).** For n ≥ 2 no rule gives the cone's next pooled reading from the current one; the flat model has one [D-core-002-032, D-core-002-033]. A reading closes exactly when its obstruction vanishes; for pooling this is lumpability [D-core-020-026]. Yet pooled reading plus time fixes the state: Lean at n = 2, 3, 4, certificates to n = 10; beyond that it waits on a two-sheet condition, checked to n = 25 [D-core-021-025, D-core-000-050].
5. **Experiments do not single out the cone (3.5; gap 5).** Two flat sheets reproduce the cone's hidden ranks. A flat half-space gives the same two-cell port readings at every time. A ten-address table matches its two-port response [D-core-021-035, D-core-021-045, D-core-021-040]. The cone's own forecast failed: "The four-bin sign split was an artifact of the surface-cell convention in this fixed-aperture experiment." [D-core-022-013].
6. **Ising with no cited fact (3.4).** For a loop value d with 1 < d < the golden ratio, the four-cell loop form is positive exactly when d² = 2. The value 3/2 passes two and three cells and fails four [D-core-007-024, J-extra-018-034]. The loop-counting form is a stated choice.
7. **Round needs symmetry (3.5).** A square-pyramid law agrees with the round law on each meridian plane, and no bilinear product gives it [J-extra-011-004]. The round law follows only if a compact group moves any boundary ray to any other [J-extra-011-009].
8. **Ports, exactly (3.5, 3.13).** Two outside elements share exactly one port exactly when their commutator is not zero and squares to zero [D-core-003-022]. The sign of that square is the sign of the cross ratio of the two port pairs; negative means the pairs interleave [D-core-004-015, D-core-004-016]. Which pairs share a port does not fix the line; keeping harmonic quadruples does [D-core-003-027, D-core-003-026].
9. **The index (3.7, 3.9).** For nested spaces of sign words S inside T, the cost of recovering the larger algebra from the smaller is exactly 2^(dim T − dim S) [D-core-013-022]. In a fusion ring every object costs 1 exactly when every object is invertible [D-core-013-030]. A pair with commutator −1 exists exactly when the flux index is at least 4 [D-core-013-031].
10. **Forgetting (3.9).** Keep one sign word whole and erase all higher words: the best retention is exactly 1/d. Erase only the top word: 1 − 1/d [D-core-011-024, D-core-011-025]. A braid step cannot be done by any measure-and-prepare channel [D-core-011-030].
11. **Two more counts (3.9).** Holding n sign axes at full strength takes n + 1 states exactly when a Hadamard matrix of that order exists; nine axes need 11 [D-core-009-025, D-core-010-008]. With a probe that says only compatible or not, n bits need 2^n − 1 probes; reading coordinates needs n [J-extra-012-040].
12. **The ladder (3.6).** A cocycle on (Z/2)^n that vanishes on every proper subgroup and is not a coboundary has degree at least 2^n − 2, and that degree occurs for n ≥ 2 [D-core-011-007, D-core-011-009]. On Q8 x Z/2 the degree-3 classes that all commuting subgroups miss are exactly eight [J-extra-018-032].
13. **Merge and fusion in v6 (3.7).** On the four states no commutative merge respects both exchanges [D-core-005-019]. Join of *is* with *is* gives *is*; fusion gives *neither* [D-core-005-020]. Signs on a network cost exactly one bit for each independent loop [J-extra-017-018].
14. **Routes closed (3.6, 3.9).** A fusion rule alone forces no memory: "the indivisible shadow of the defect came from its signs, not from its fusion rule" [D-core-020-029]. The invariants give order only, no group law, so a Lagrangian reading of how the fields meet has no support [J-extra-017-038]. Two subgroups of order 4 always meet, so no Tambara-Yamagami defect [J-extra-018-030].
15. **Limits on the physics lines (3.15).** The match S = A/4 fixes the area of a crossing; it predicts nothing [J-extra-011-038]. Holonomy fixes a temperature and no area [J-extra-011-046]. Local tomography does not pick 3+1 dimensions for every n: the classical bit passes too [J-extra-017-048]. The CHSH equality theorem was empty over the rationals [J-extra-017-047].

## Where the thread is wrong against this body

- **3.6, "computes no AND of three bits".** A condition is dropped. That holds when the output must be one of two fixed values. With any readout a 6-step program computes AND of four bits, and none computes five (`NonSolvableHolonomyCut.lean`, lines 36 to 43 and 995) [J-extra-011-018, D-core-012-021]. And holonomy on a surface is easy for every finite group; coupled equations are hard for Q8 too [D-core-023-032, D-core-023-033].
- **Section 5, the 45 degree cone: "written only".** The guard list has it: arms are equal on all cells exactly at slope 1 [D-core-001-017]; a saturated signed cycle of ports gives π/4 [J-extra-018-018].
- **3.1, the Godel row.** "Inside the cone" holds over the real numbers. On unordered pairs of directions the block is gone [J-extra-018-013, J-extra-018-014].

## Names that section 5 lacks

Memory invariant; shared-port memory; port transport; memory ladder; record cutoffs; Hadamard states; query budget; Clifford retention; complete index; flux index; ladder 2^n − 2; Sha³ of Q8 x Z/2; mirror theory (14 gapped boundaries); pooled reading; fold memory; lumpability; two-sheet condition (S2); arena controls; interchange relation; consolidation (13 and 9 states); signed cycle; von Staudt; port cross ratio; square class; Lawvere fixed point; l1 planewise square; spin factors; harmonic response; holonomy cut; targets T1 to T8; rulings W-090 to W-097; slide law, departure.

## What later work replaced

- The ladder first took two cited facts [D-core-011-002]; the later form takes none [D-core-011-007].
- Sha³: a lower bound [J-extra-018-033], then exact [J-extra-018-032].
- The complete index: a target in `OPEN.md` on 15 December (12,016 theorems) [L01-core-v6-043]; proved in `WALL.md` (12,204) [D-core-013-022].
- The four-bin sign split: withdrawn [D-core-022-013].
- The archive (6,751 theorems of v1 and v3) is outside the totals. Its rulings of 10 to 13 November dropped the angle test and the cylinder [J-extra-012-007, J-extra-012-013].

## How this body orders the whole

The centre is two fields and the boundary where they meet [D-core-000-002]. Four distinctions and two exchanges give one sign; one form gives the regions, and the same pair gives the data of the sandwich [D-core-000-005]. Memory, information and games are readings built on that, each with its stated choice; it has no statement on an outside with dynamics of its own [D-core-000-012].

## Not read

Lean proof bodies. Most of `WALL.md` beyond the indexed lines. PDFs, engine code, certificate files, the archive Lean. About 250 records were printed; 25 source files were opened at the cited lines.
