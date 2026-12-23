# Check 6, share K1-main-page

Agent-written, 2026-12-23. 20 changes by hand, read against their sources. 23 faults: 11 medium, 12 low, none high. Each old text occurs once in its part (`bw/scripts/k1_faults.py`).

## What holds

- **The status table of 18 December** (C1) and the open question in four parts (A1): right, word for word, against `Grand150/src/20` lines 7412 to 7473.
- **The finite model.** Rebuilt from the two reports by my own script (`bw/scripts/k1_model.py`), in both wirings: 97 preparations, 119 sends, 29 classes, 24 fixed and five of two, 32 policies, inclusion strict in all five, 31 of 32, 30 classes, twelve policies when only selected sends count, two under the late comparison, 33 classes for every request. The 32 certificate columns that I computed equal the typed columns of `Selection0.obl` and `Selection1.obl`. No program in the collection compiles to 29.
- **N33 to N38** compute what their own lines say, from the definitions of the reports. 76 lines pass. Nothing in the text holds in one wiring only.
- **Section 8.** 52 items, 37 small files, twelve notes, four custody notes, seventeen archives, four receipts: right as of 20:08 UTC. 35 lists, 1,172 quotes, 558 programs, 202 Lean files, 2,849 other programs: right. I hashed every file and every archive member of the repository (62,516 distinct checksums): all 18,343 members of version 10 are here; all 6,524 unmatched checksums are here (one as the content of a `.gz` file); 8,458 of 8,486; 28 not here; 210 rows with no checksum, 113 of them `.jsonl`. The 51 members of version 11 and the sizes 6.83, 0.88 and 0.35 GB are right.
- **Section 4.** 113 rows, 58, 30, 19, 3, 3, and 34 rows with a program read: right. Seven `sorry`, all in one challenge file; no `axiom`, no `native_decide`.
- **The table of 3.17** has 36 rows; 25, 13, 11, 4, 2: right.

## Faults, the worst first

1. **A1, the reading of the model: "the least record for each declared requirement".** Too strong. With the path length given, two policies need 33 classes and neither contains the other (reciprocal report, line 141). The source demand is met on 30 classes, not on 29.
2. **A1, the same reading leaves out one supplied thing.** That the record is the coarsest one is not derived (necessity report, lines 58 and 144; the Drive note says the same). The five choices exist only on that record.
3. **A1: the added demand is not met on the 29 classes.** The best policy misses one preparation; the least record that meets it has 30 classes. The text says only that the demand settles all five.
4. **A1: three studies, not two.** The least-extension result is from `gamma-joint`, a third study. "The report of the first" then points at the wrong study: the quote is from `gamma-reciprocal`, line 151.
5. **A1, how to read: the `DN-` ids.** 653 of 1,254 point at files of the repository, not at Drive notes.
6. **A1, the newest notes: "Seven more notes ... Each takes studies of 19 and 20 December".** Six notes on the work came from 18:19 to 19:52; the seventh is a custody note of 11:20. One id from one note carries "each". One note names a study of 18 December.
7. **A1, section 2: "Version 4 had one line from one of them".** It had four lines, from both, in 3.11.
8. **A1 header and C4: "in full".** The session's own tables list two more notes (20:24 and 20:52 UTC) with archives. Version 5 does not name them. C4 also says that the other Lean files are in no reading list; 18 lists for those two notes exist.
9. Low, A1: N33 to N38 do not build or read the columns, and do not compute the other notions of source, the third study or the 33 classes.
10. Low, A1: 25 + 13 + 11 is more than 36; "a row can name two" is dropped.
11. Low, A1: the heading of the new point suggests more than one model; the match of the question of 18 December with "the open point" is a judgment not marked; "the text of 18 December" is now unclear; two sentences of section 2 are too wide.
12. Low, C1: a join not marked; "in none of them" covers one row with no report; "for no NP language" drops "in this file"; one note, not "the newest notes", carries the answer of 18 December.

## Section 1 as one text

No sentence now contradicts another. Three places rub: the count of studies (fault 4), "the least record" against "the answer changes" two sentences before (fault 1), and the two texts of 18 December in one bullet (fault 11).

## One thing to build on

The first demand of the model is the choice test of row 17, closed under successors. The necessity report states the three-menu pattern itself (line 48: three preparations with {i,j}, {j,k}, {k,i}). So the model joins rows 8 and 17: row 17 gives the 29 classes; row 8, with the source as the query, settles the five choices and adds the thirtieth class. Section 1 does not say this yet.

## Not checked

The time 20:08 UTC of the second listing. The 3,281 quotes of the `PG` cards. Whether each of the six notes says what is supplied (3.17 is another share).
