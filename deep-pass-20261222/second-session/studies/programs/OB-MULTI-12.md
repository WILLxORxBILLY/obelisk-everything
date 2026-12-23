# OB-MULTI-12 card

General finding for the whole list: there is no `.obl` file here. All 21 files are Lean 4 (checked by the files' own claim under Lean 4.36.0). Every file imports `Obelisk` only, or `Obelisk` plus a sibling module (`Supply`, which is the namespace defined in `self-supply/Probe.lean`; `Endogenous`, which is not in the list). `sorry` 0, `axiom` 0 in all 21 files. `native_decide` 0 in all but `Interference.lean` (12 lines). Most finite checks use `decide +kernel`. Every file ends with `#print axioms` lines, which are a claim of the file, not a rebuilt result. Duplicates by md5: the three `order-gate/Probe.lean` copies; the four `control/exclusion/Probe.lean` copies (three here); the three `witnesses/Probe.lean` copies; `Capacity.lean` = `replay/capacity/Probe.lean`; `origin/Probe.lean` = `generation/replay/origin/Probe.lean`; the two `dec18-synthesis/Probe.lean` copies. So 21 paths hold 12 distinct texts.

All files use the same world: eight positions with charges 1,2,4,8,16,32,64,128, the alternating comparison rows 102,121,193,130,34,211,167,108, and the write "add actor to target by XOR" when the comparison is positive. In the language of the work this is `turn` (a free step: the transvection x + B(a,x)a), with comparison B; the programs never use `change`, `force`, `covers` by name. The recovery test (`Obelisk.recovery_iff_constant_on_fibres`) is the Lean form of `covers`: a record recovers a target exactly when the target is constant on records that agree.

## 3-studies/exchange-and-witnesses/admissible-operations/generation
- **What the programs are:** 9 Lean files, 7 distinct texts. `compiled/Capacity.lean` and `replay/capacity/Probe.lean` are one text (451 lines). The other replay files are copies of sibling studies: `compulsory` (264), `dec18-synthesis` (135), `order-gate` (262), `order-gate/control/exclusion` (325), `.../witnesses` (325), `origin` (236), and `supply/Interference.lean` (129, imports `Endogenous`). The study's own `generation/Probe.lean` is not on the list.
- **What is declared:** four-row, six-edge tables (`live`: five distinct rows including zero); the eight-position frame with 8 comparison rows; frames A, E; edges r=(1,6), u=(6,2), v=(6,7), c=(1,2).
- **What is built:** `turn`-like writes `change/step`; guarded attempts; paid steps: none. `shear`/`both` (row and column addition) and `Made` (span of rows).
- **What is judged:** Capacity: `characterization` (a pass equals the shape x+kq) [001]; `capacity` (span preserved by the two-sided change) [003]; `collision` (read afterLoss cannot recover) [005]. Compulsory: `fork` (two legal orders, different ends) [007]; `orderCost` [008]; `stalls` [009]. Dec18: `conflict` [010], `examplePath` [012]. Order-gate [014-016], origin [041-043], exclusion [023-025], witnesses [032-034], Interference [047-049] (`split`, `cancellation` by `native_decide`). About 60 theorems in all.
- **In Lean:** statements as above; hypotheses are symmetry, zero diagonal, a positive edge, a "room" of other scenes.
- **What result of the study this carries:** `generation/RESULT.md` says copying satisfies all the favorable conditions and never generates, and gives a sharp bound of at most two copies among eight targets. The listed files carry only the preceding capacity results (`copyMoves`, `copyFails`, `characterization`) and replays. The report's own theorems (`onlyPartners`, `sixOfEight`, `twoAndSix`, `triangleForces`) are not in these files.
- **What the programs show that the report does not say:** the replay folder is a copy of five sibling studies, not new work. `Interference.lean` is the only file that relies on `native_decide` (12 lines), against the reports' kernel claims.
- **Not read:** `generation/Probe.lean`, `check.log`, scripts, html.

## 3-studies/exchange-and-witnesses/admissible-operations/identity
- **What the programs are:** 2 files: `Dual.lean` (82 lines, imports `Obelisk`), `Probe.lean` (107, imports `Supply`).
- **What is declared:** linear functionals over any vector type; 8 profiles `[98,29,218,134,38,209,165,108]`; a 28-step block built from the lap plus detour (2,3),(6,3),(0,3),(1,3), repeated 6 times = 168 steps.
- **What is built:** `exchange` (target becomes target plus actor), `mix f g`; walk counts.
- **What is judged:** `update`: actor functional becomes f+g, target keeps g [050]; `persists` [051]; `noInternal` (no mask isolates slot 2, 256 cases) [052]; `full` (168 legal steps) [053]; `repeatActor` (same reading, different next edge) [054]; `allDifferent` (walk count changes at all 28 steps) [055]; `repairAtReturn`: one extra record separates the two returns.
- **In Lean:** as above; 0 `sorry`, 0 `axiom`, 0 `native_decide`.
- **What result of the study this carries:** `identity/RESULT.md`: a legal exchange need not change both charges; the actor's coordinate test changes; a 168-step run changes the unlabeled graph every step. The programs state the same, less the table of walk counts and the "mask 4 vs 12" figures (not in Lean).
- **What the programs show that the report does not say:** nothing.
- **Not read:** replay scripts, json.

## 3-studies/exchange-and-witnesses/admissible-operations/order-gate
- **What the programs are:** 3 files, same text as the generation replay copies: `Probe.lean` (262), `control/exclusion/Probe.lean` (325), `control/exclusion/control/witnesses/Probe.lean` (325). All import `Supply`.
- **What is declared:** frames A, B, C; edges P=(6,0), Q=(0,5), R=(0,3), S=(3,5); eight positions.
- **What is built:** guarded attempts `step`, six-write scripts, 14 rows (two inputs, 7 phases), `covers`-style matchings count.
- **What is judged:** `scripts` (four words work, one fails) [017]; `threeSuffice` (marks 0,1,2) [018]; `silentOnly` [019]; exclusion `criterion` [026], `collision` [027], `controlled` [028]; witnesses `excluded` [035], `exactKernel` (kernel {0,69,187,254}) [036], `forcesAllPairs` (28 pairs from 31 equations) [037].
- **In Lean:** 0 `sorry`/`axiom`/`native_decide`.
- **What result of the study this carries:** `order-gate/RESULT.md`: no autonomous next command; three extra values or two bits recover the order; one bit suffices on a replacement; a twin rule gives a unique end. The programs state `threeRequired`, `bitSuffices`, diamond `uniqueEnd` and the region certificate induction. The counts 180, 92, 11,520, 10,488 are Python, not here.
- **What the programs show that the report does not say:** nothing.
- **Not read:** Python and json.

## 3-studies/exchange-and-witnesses/admissible-operations/orders
- **What the programs are:** 1 file, `Probe.lean` (152 lines, imports `Obelisk` and `ObeliskSearch`).
- **What is declared:** two decks of 72 triples from list `xs` and rearranged `ys`; initial eight.
- **What is built:** inductive `Obtain` (closure by triples).
- **What is judged:** `certificate` [056], `barrier` [057], `noOrder` (triple {15,64,79}), `original` (three laps replay) [058], `ambiguity`, `separates`, `repair`.
- **In Lean:** 0 `sorry`/`axiom`/`native_decide`; a 72-digit-long constant mask.
- **What result of the study this carries:** `orders/RESULT.md`: only the first collection runs. States the same for the closure; the path counts (5,615,400,773) are Python.
- **Not read:** replay.py.

## 3-studies/exchange-and-witnesses/admissible-operations/origin
- **What the programs are:** 5 files: `Probe.lean` (236), and copies of dec18-synthesis (135), order-gate (262), exclusion (325), witnesses (325).
- **What is declared:** p=(1,3), q=(2,6), r=(1,6); A, E, X; 35 sources.
- **What is built:** `turn`-like writes; loops L (6 writes) and R (8 writes); `encode` of bit lists into 14-write blocks.
- **What is judged:** `indirect` [044]; `balanced` [045]; `rawTwo` [046]; `anyHistory`, `noHistory`, `fullCost`, `oneWrite`.
- **In Lean:** 0 `sorry`/`axiom`/`native_decide`.
- **What result of the study this carries:** `origin/RESULT.md`: E needs no unfinished encounter; 2^n histories, two raw probes. The programs state the same.
- **Not read:** logs.

## 3-studies/exchange-and-witnesses/admissible-operations/self-supply
- **What the programs are:** 1 file, `Probe.lean` (145 lines): namespace `Supply`.
- **What is built:** `opening`, `Used`, `audit`, six-detour run of 162 steps.
- **What is judged:** `handoff` [059]; `counting` [060]; `allEight` [061]; `collision`, `cost`.
- **In Lean:** 0 `sorry`/`axiom`/`native_decide`.
- **What result of the study this carries:** `self-supply/RESULT.md`: no forward-handoff forced; 18 empty, 126 single, 18 double intervals (the counts are from Python replay, not Lean). Same or less.
