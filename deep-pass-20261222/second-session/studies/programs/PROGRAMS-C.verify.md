# Check of PROGRAMS-C.md (half C, cards OB-RECUR-1 to 7)

Agent-written, 2026-12-23. I did not write the table. I read all 7 cards and all 38 rows. Nothing from the collection was run. My scripts only read text. One slip: I ran a read-only `git status` once; it changed nothing.

## What holds

- All 246 ids exist in the evidence files, quote exact, each in a file of its own row.
- Every theorem count is right (my text count of all 53 Lean files named). sorry 0, axiom 0, native_decide 0 everywhere.
- Every judgment count is right: 99 (62 prove, 37 refute), 68, 873 of 890, 141 (137 force, 2 covers, 2 perp).
- Every "same bytes" claim is right.
- Every empty or typed-in claim that I opened is right: Neighborhood (4 files), Silent, Acquire, Both, Export, Trace, All2-6, Exchange `force`, Phases `now`, Circuit `trace`, erased target, the three Lean files with no theorem.
- Rule 24050: the session prose says 4; Color_37569a47 tests no three-symbol code. Phases: 2n−2 proved, 2n−3 refuted, n=2 to 8.

## Faults (13, none high)

Medium:
1. **addresses/Storage.lean (recursive-storage)**. Verdict "same" and "None" are wrong. The README calls its fair-bit sampler "a written construction". Its rank displays are Python checks. Verdict should be "less than the report".
2. **actual**. The folder has 2 Lean files, not 1. Native.lean (7 theorems) was on no list. The README's first part rests on it.
3. **physical** has no row. Probe.lean (5 theorems) is on no list and in no card.

Low:
4. **no-trace**. The README puts two more results outside Lean: the predecessor count B(a)B(b)−1 and the bound "fewer than five sites".
5. **synthesis**. Review.md has a second written proof: the full trajectory is recovered exactly when the recipient sequence is.
6. **higher-frontier/otherness**. Checks.md lists more written deductions: conservation examples, unrestricted trial obstruction, quaternion classification, query lower bounds.
7. **reference**. Geometry.md's ray reconstruction is written; the card stopped at line 31.
8. **endogenous**, typed-in column. "Columns that are not atoms are never judged" is wrong for c0, which stands in every `covers` list. Unjudged: 1, 4, 11, 26, 57 columns.
9. **endogenous**, report column. Dictionary.md does name `.obl` files, of another folder. None of the 18 models is named.
10. **audit-observation**. Sources.lean prints the axioms of four library theorems, not two, and names 13.
11. **twist**. "345 XOR operations" is wrong. Each write adds a function F of two other registers, a product on 0/1.
12. **twist**. The same three files are also under foundation/ and reference/.
13. **exchange-concordance**. TwoHands_8e79….obl has the same bytes as TwoHands.obl, which was read.

## Not checked

No proof was rebuilt. For the Lean rows I read theorem statements and the notes' own lines on what is written, not every proof body. Of the 7 "same" rows I opened Storage and imprint and searched the other five notes for written-only parts; none found.

## Verdict

Counts, ids and typed-in findings stand. Usable after the three medium fixes.
