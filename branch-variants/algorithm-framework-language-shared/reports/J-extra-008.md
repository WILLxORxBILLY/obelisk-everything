# J-extra-008

## What this pack is, and its dates
Leftover passages from `3-studies/outside-problems` and one Grand Synthesis review folder. All of it is AI-written. There are no typed messages from Billy.

- Lean doc comments from four "breakthrough lanes", paper packages, and later closure files.
- Two papers (PDF text) and two draft "findings" with a verifier script.
- Five study tables (C, D, K, P, R, T under `Grand-Synthesis-01a28995`).

Dates are mostly missing. The paper packages say 19 December 2026. One file cites a 18 December result.

## What it says the algorithm is
There is no single definitive statement. The wordings vary.

- "Compulsory distinction and fiber constancy", also "fiber quotient" or "witness collision". Each is tied to one theorem: a target can be recovered from a reading only if it is constant on the reading's fibres (003, 004, 005, 027).
- "Core Obelisk Algorithm": collision search, minimum-probe repair search, and quotient closure (001).
- A four-step method: strip assumptions, find a collision, find the minimum repair, show a real example (002). CANON.md has an "assumption stripping and collision loop". A premise is needed if dropping it gives two cases that look the same but differ (006, 007).
- The engine side is named as obelisk-core (18 operations, 30 locked steps) and obelisk-local receipts (012). The v7 Lean canon is imported read-only (026).

In short, within these files the loop is: take a reading, find two states it cannot tell apart, add the smallest extra reading that separates them, and check whether each premise was needed.

## What it adds, changes or corrects
- A general repair law: extra alphabet Y suffices iff every fibre has at most |Y| members (008). Post-processing never lowers the need (009).
- Minimum probe repair encodes CNF satisfiability (011). If right, minimum repair is hard in general. That reading is mine.
- Memory: two probe choices share futures iff they hit the same conflict edges (017).
- Adaptivity buys nothing in two settings (018, 019).
- Otherness: terms reduce to bit masks with symmetric, self-zero reading (021). On a triangle one nested term is silent (022). Grid recovery needs both sides odd (023). Derived profiles are not participants (024).
- Exchange and force: One.Law is claimed to hold iff two port pairs line up (014, 015). The signed selector is exactly if-then-else (013).
- Study tables on what forces XOR (035 to 040). The rival cases matter most: reversible rivals survive some premise sets (037, 039). So XOR is forced only under stated extra conditions.
- Corrections: a proposed forcing of one group was refuted as stated (041); a converse was refuted (042); a general claim was withdrawn (043); novelty was corrected (044).
- The latest open target in the R table: classify reversible realizations and test which of sign, parity, roles and extension are independent (050).
- Lane 4 refutes its own commuting stationary conjectures at larger sizes (028), but not the stationary-point statement itself (029).
- Records of Billy's views, secondhand: he rejected imported time (047), rejected replacing the primitive (046), and gave the is/isn't by neither/both square (048).

## Table rows that point to files to check
These rows summarise studies. I did not check whether those studies are in the collection. For the algorithm, the useful ones are D rows 2 to 10, 44, 48 to 50; R rows 8 to 13, 19, 21, 32, 47; K rows 6, 9, 25, 36; T rows 4, 5, 9; P rows 3, 19, 57, 58.

The P12 verifier reads certificates from a local v6 worktree that is not in this pack (034).

## Contradictions
I found no direct clash. Two things could look like one:

- A "refuted" linear anchor formula (020) was only claimed for a limited range of r. The refutation is of extending it.
- Calibrated and uncalibrated self-calibration have different bounds. They are different settings.

## What I did not read, or could not settle
I read all 7541 lines, in order. Long lists of similar theorem comments and table rows, the paper proofs and the P12 script were read but not analysed one by one. Most of the mathematics is on outside problems and gets no claim. PDF formulas are garbled by extraction. Some PDF pages are missing from the pack (paper 09 page 10), likely removed as duplicates. Table row numbers have gaps for the same reason or because rows were elsewhere.

Nothing was compiled or run. "Kernel-checked" and "proved" are the files' own labels.
