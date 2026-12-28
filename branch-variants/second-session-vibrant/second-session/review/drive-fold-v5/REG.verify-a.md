# REG, check A: seven corrections, twelve additions, the bearing statement

Agent-written, 2026-12-24. Result file: `/tmp/claude-0/s/359679107335/scratchpad/bw/dr/out/REG.verify-a.json`. The whole register was read first.

## The worst fault (high): point 5 of the bearing statement

It says that a sentence of the register "stands against" the standard of 20 December, and that the short form does not say that the register "fails the standard". The sources do not show that.

- D7 line 22 puts the judgment outside the grammar of queries. D4 line 13 keeps it inside the language: "The language now has two layers".
- The first sentence of the standard runs one way: what occurs in an expression is .obl. The judgment does not occur in one.
- The blueprint of 20 December reads the standard as "a closure requirement" on host operations (line 39) and keeps "judge recovery externally" (line 13).
- The later program does not make the test a query either. `Formula` has four builders (ForceDictionary.lean line 357); `covers` and `force` return values of their own types and stand in a program as `prove` and `refute` lines. By the writer's test the dictionary would fail too.

Followed, it would put an unsupported sentence into section 1. The result file has the corrected statement.

## Medium

- **Bearing, point 6.** Row 4 is not accounted for. A1 and A2 do not match rows 11 and 12 one to one: A1 is the law of what may happen (rows 16 and 9); the register's open claim on row 11 is that of F22. The entries lay down what rows 1 and 2 add; they do not hold those rows. The oracle reading that D2 calls exact is left out.
- **Replacement 4** (3.12). It rightly takes `compare` and `branch` off the list. But the sentence before it still says that no file derives division III, and the new text says that `turn` and `braid`, two words of that division, are entries F18 and F19. It keeps `bit` and `read` with no word that the later program puts the constant into the grammar, where the register calls it an added assumption (open item O5.1, answered the other way).
- **Replacement 12** (3.10). Replacement 9 defines *probe* as the thing that a query is put to. This addition copies the older use of D5 ("where every probe says no"), where a probe is a supplied leaf. The register marks the change itself (foundation preamble, line 5). The addition also joins a study and the register as "the same point", with no source.

## Low

- 2: one clause too wide; only the note of F8 is marked as background.
- 5: cites the dictionary side only.
- 9: no note on the two uses of *probe*.
- 11: the entry's two short proofs are not named.
- 13: "the reference semantics" reads like the reference program.
- 16: "how far apart" overstates: an upper bound for one derivation, no lower bound.
- 15: "holds" for "is stated"; no status for one consequence. 15 and 20: *undetermined*, *infeasible* for the thread's *free*, *impossible*.
- Bearing: point 3 drops "Everything begins with otherness."; the status paragraph omits the prior-evidence lines.

## What stands

Replacements 0, 1, 3, 6, 10, 14, 17, 18 and 19 stand as written. The mechanical checks pass for all 19 (old text once, ids print, quotes exact). Every number is right against the register. Each "verified" is the entry's own word for a session cell; nobody reran one. The folder has 68 files: no cell, no Lean file, no test.

## Missed by the writer

1. Fifteen of the 29 status files name prior evidence outside the folder: theorem names, and for F7 a census.
2. The opening paragraph of the foundation, and its line that changes the meaning of *probe*.
3. The oracle reading that D2 calls exact.
4. The column of known counterparts in D4, which goes with "known mathematics" in section 1.
5. In the archive: the rolled-back F24 says that a formulation must say whether a record is frozen.

## Verdict

Sound in its facts, with repairs. 20 entries checked. 11 faults: 1 high, 2 medium, 8 low. Nothing to drop.
