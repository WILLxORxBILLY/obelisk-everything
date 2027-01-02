# Audit of my own Dec 23 to 24 additions (Dec 24)

Agent-written, 2026-12-24. Billy asked me to read everything back and find what else I had wrong. Three independent checkers read the sections I added on Dec 23 and 24 against their sources, without my conclusions (`BRIEF.md`). They found 77 problems: 24 high, 33 medium, 20 low (counts corrected Dec 31 from the files' own labels; it said 27, 32 and 18).

- `A.jsonl`: "Following the math" (26).
- `B.jsonl`: "One premise", the searched items, and `open-questions/` (27).
- `C.jsonl`: the walkthroughs, the Drive syntheses of Dec 23, `recovery-check/` and `walkthrough-quote-check/` (24).

I re-checked the main high findings myself by script or by reading the source line (B-05, B-12, B-13, A-12, C-04, C-12). All were fixed in write-up version 35, `open-questions/README.md`, `open-questions/ONE-PREMISE.md` (rewritten), `recovery-check/README.md` and the check scripts. New source lines for the fixes are Q258 to Q272, all exact.

## The kinds of error, in order of harm

1. **Relabeling.** I gave a source's premise my own name, then said other studies used "the same" premise. The one-premise chain (versions 31 to 34) rested on this and is withdrawn.
2. **Supplied structure written as forced.** Record size, pair reader, phase, measure (equal weight per case), sign encoding, carrier, guard.
3. **Joins written as one result.** The Beal turn and the operator turn; the cone's apex and F17's all-zero case; three uses of "orthogonal".
4. **Not new.** Things I called new were already in the sources (the eight four-cycles, Fork's angle = residual = variance, Core's four-state cycle, Beal's round-1 rule).
5. **Wrong math.** "exactly when blind"; "XZ" for the matrix ZX; "the record holds about log₂ m bits".
6. **Quotes cut or misread.** Lines that qualify a quote were left out (the spine's "carrier and measure must be specified"; the weight theorem's "strictly positive" and "stated origin"); the Beal record is cut off, not stopped.
7. **Overstated checks.** "No misquote was found" (the check tested existence only); "all 6,234 files" (distinct contents).

The counts in `recovery-check/` held on re-run.
