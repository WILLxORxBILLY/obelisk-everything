# OB-MULTI-2 card: hc4-mod16-and-hc5/s4-compose (Lean files only)

The list has one study folder, `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5`. Its 18 listed files sit in four sub-studies, each with its own report. I give one part for each. There are no `.obl` programs in this list. All files are Lean 4 over the Obelisk library. Every theorem in every file is closed with `decide +kernel` or a short tactic proof. Counted as text in all 18 files: `sorry` 0, `native_decide` 0, `axiom` declarations 0. Each theorem is followed by `#print axioms`. The status ("standard axioms only") is the reports' claim; nobody rebuilt a proof. Paths below are under `.../hc4-mod16-and-hc5/s4-compose/`.

## joint48/exploratory/compare (Duals.lean, Minors.lean)
- **What the programs are:** 2 Lean files, import `Obelisk` only. No dependence on each other. Each is byte-identical to the file of the same name in `joint48/` (I compared bytes only; the report says `exploratory` is outside its manifest).
- **What is declared:** Minors: 52 saved lists of 28 numbers (p16, p17, p18, p29, p951, p952, p1384, and 15 each of p28, p190, p950). Duals: no data lists; the masks sit inside the theorems.
- **What is built:** Only XOR and AND on bit masks. No `change` as a word of the language; the paid product is hidden in the external search that made the lists.
- **What is judged:** Minors: 322 theorems of one shape, "the XOR of chosen rows, cut by a mask, is exactly one wanted bit" [004, 005]. Duals: 124 theorems, 61 `linear` (about 19,500 characters each, step 96 from 0 to 5760) [003], 45 `eliminate` [001], 18 `branch` [002]; each says an XOR of masks equals 0x1 (the "identically one" word).
- **In Lean:** no theory, only literal identities. Sorry 0, native_decide 0, axiom 0.
- **What result this carries:** `joint48/REPORT48.md`, "Verification boundary": Minors "checks 322 masked pivot combinations"; Duals checks "all 5,766 distinct linear, 45 projected and 18 final shared contradiction lists". The program states the counts 322, 45, 18 exactly. 61 packed theorems stand for 5,766 lists. The program states less than the report: it does not say which rank or which pattern each list belongs to.
- **Shows beyond the report:** the Lean statement is only "this XOR equals 0x1". That the lists really are contradictions of the 48 patterns is a claim of the external search, as the report itself says.
- **Not read:** Duals lines 6-216 only in outline (shape, counts, first and last lines); Minors 52 list definitions and most theorems in outline.

## joint54 (Cycles, Flat, General, Probe, First, Lift, Packed, Ranks)
- **What the programs are:** 8 Lean files. Cycles, First, Lift, Packed, Ranks import `Obelisk`; Flat, General, Probe also import `ObeliskV6.Analysis.Substrate.RadicalFlags`. Independent of each other.
- **What is declared:** Cycles: functions `match2`, `match3`, `good`, `count`. Ranks: 8 arrays of 32 numbers (S41, S42, S43, perturb1-3, w6511, seed47731). Lift: column lists `cols4030`, `cols4075`.
- **What is built:** Boolean XOR/AND only. The crossing is used as AND (Probe: `crossing_eq_and`).
- **What is judged:** Cycles: no pair and no triangle [006], 64 bucket counts [007] summing to 289 [008]. First: 109 packed equalities [016, 017]. Packed: 80 all-ones identities (79 of width 32,768, one of 10,976) [019] and 335 `mix` theorems that all read `0x0 ^^^ 0x0 = 0` [018]. Ranks: 94 kernel and 162 pivot identities, 256 in all [020-022]. Lift: 66 packed column identities for codes 4030 and 4075 [023, 024].
- **In Lean:** Flat: 32-divisibility of a sum that is constant or sign-flipped [009]; binary recovery obstruction [010]. General: common fixed vector for commuting involutions [011, 012]. Probe: trace unchanged under conjugation [013]; quadratic block cancellation [014]; one-bit repair [015].
- **What result this carries:** `joint54/REPORT54.md`, "Verification boundary" table. Counts agree: 109, 415, 256, 289, 66. The program states the same, in packed form.
- **Shows beyond the report:** the 335 `mix` theorems are vacuous as statements (both sides the literal 0), though the report says they cover 10,952,896 mixed equalities. I checked as text that all 80 `aff` and all 109 `First` equalities hold between their two literals.
- **Not read:** hex bodies of First, Packed, Lift (one line is 16,000 to 29,000 characters); Ranks array values.

## joint54/allblocks (Arithmetic, Gates, Probe, Sparse)
- **What the programs are:** 4 Lean files; Probe imports Mathlib modules (ZMod, dimension).
- **What is declared:** orbit labels in theorem names (case124 ... case552, sparse 4668, 10008).
- **What is judged:** Arithmetic: 172 `case` and 8 `products` packed identities; 56 of the `case` ones have right side 0x0 [025, 026]. Sparse: 18 identities [032].
- **In Lean:** Probe: `allSizes`, rank of a t-by-t block map at most t*d - t*c, for every t [029]; `tight` [030]; four-bit collision [031]. Gates: monochrome four-point lemma [027]; `pairBound` 2v <= b+6 [028].
- **What result this carries:** `allblocks/REPORT.md`, "Block rank at every positive block size". Program states the same inequality, in general form.
- **Shows beyond the report:** nothing contradicts it. The report itself says the census is not kernel-certified.
- **Not read:** hex bodies; Sparse lines of 95,000 characters.

## joint54/compression86 (Arithmetic, Blocks, Joint, Probe)
- **What the programs are:** 4 Lean files (Witness.lean also exists, 17 theorems, not on my list). Blocks.lean is present (8,039,554 bytes), although the Drive note says it "could not be fetched".
- **What is judged:** Arithmetic 37 theorems (12 upper, 12 indep, 12 words with right side 0x0, 1 lower) [033, 034]; Blocks 53 (50 block, zeroFirst, independent, targetSix) [035, 036].
- **In Lean:** Joint: shared-lift rank inequality [037], stack of 15 [038]. Probe: `shared` [039], `completions` over 64 tables times 8 [040].
- **What result this carries:** `compression86/REPORT.md`, "Verification boundary": same files and counts (116 axiom checks = 5+4+37+53+17).
- **Not read:** hex bodies (up to 213,000 characters a line).
