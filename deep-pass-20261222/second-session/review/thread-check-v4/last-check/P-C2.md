# Check 5, key P-C2: the 29 changes of the last round in part C2

Part file: `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v4/C2.md`. List: `/tmp/claude-0/s/359679107335/scratchpad/bw/t/v4/applied-C2.md`. All 29 entries were read at the record and at the source file. 10 have a fault (2 medium, 8 low). 19 hold. No fault is in the mathematics; the faults are in scope, status and wording.

## Faults, worst first

**1. Entry 8, medium, wider than the source.** "Only the message of 12:39 holds the order on the bounded seed [c14-061]." This is false as it stands. The order went to at least six other sessions between 12:35:05 and 12:37:39 UTC, and once more at 12:48 (records 01-codex-00545, -00621, -00602, -00383, -00823, 03-observatory-00922, -00925). It is true only among the four messages that carry the closing words with the lattice and the 56. Those four, 12:39:52 to 12:42:12, are right.
New: "Of these four messages, only the one of 12:39 holds the order on the bounded seed [c14-061]. The order itself is older: it went to other sessions from 12:35 UTC, before the lattice and the 56 were named [01-codex-00545]."

**2. Entry 29, medium, wrong status.** "An earlier text, of 16 November" gives a date and no status. The cited file is an index entry of 20 December. It describes a v3 file, marked candidate-model, that reports two texts of 16 November; the entry itself says "Verify the scope in the document". I opened the v3 file (`6-older/20261222-repo-obelisk-v3/theory/dynamics/mediated-relations-and-reflection-memory.md`): its front matter says the two reports are not in the repository. The count is its Theorem R1, with a written proof, so the mathematics of the sentence is right.
New: "An earlier text counts the same thing from the other side. It is a v3 file, marked candidate-model, on two reports of 16 November [RS-C2-04]. Its count:"

**3. Entry 1, low, a condition dropped.** The quote ends "under that initial law" and the row never names the law. The file says the start is uniform and adds that the result "is about this initial law and this four-cycle". The file is also a draft outside the kept Lean project.

**4. Entry 2, low, unclear.** "drops the rank condition, the angle and the weights" has nothing to refer to: no route in the row has a rank condition. In the source it is the answer of 9:55 AM that still supplied "a real linear rank condition and a common weighted record".

**5. Entry 3, low, wrong status.** "Checked for rings of 2 to 6 sites" reads as a fact; it is the source's own report of a finite check. "The full sandwich construction" is not the source's word and is not explained in this part.

**6. Entries 4 and 5 together, low, unclear.** The two changes were made on the same old sentence. The row now gives the one-entry-per-row condition twice, and "An exact form" follows the v5 counter-case, so it no longer says what it is a form of. "such a process" is loose: the file's step to divisibility needs every step to be of that kind.

**7. Entry 11, low, wider than the source.** "it is not Shannon's bit". The file proves the statement in collision entropy and lists the von Neumann form under "Not yet here". It does not say the two differ.

**8. Entries 12 and 14, low, wrong status (two faults).** "the v6 core" is used for two files under `ObeliskV6/Analysis/`. The v6 README keeps `core/` ("Lean core only, no Mathlib") apart from the analysis layer on Mathlib. Both files are on the repository's list of kernel-checked statements, so the status "kernel-checked by the source's account" holds.

**9. Entry 22, low, unclear.** "words of three letters, over three yes-or-no questions" hides that the alphabet has six letters (each question with its answer). Without that, neither 216 nor 56 can be followed.

## What holds

- Entry 2: the counter-model with chance, the three demands, the single rule (a, b) to (b, not a), "Reported Lean-checked", the entropy form of bridge 11, and "the turn of row 3 done twice gives the start" (F18 is the turn of row 3). The three Lean-checked statements belong to the least-memory answer, as the row says.
- Entry 3: the ring relations, the complement, the translation on both branches.
- Entry 4: the v5 quotes are exact; the review marks the case "computed".
- Entry 5: the lemma and the quote match `ShadowLemma.lean`, which says "Proved".
- Entries 10 and 12: the Lean theorem `signs` states the result for weighted columns of signs; the stored log lists it.
- Entries 14, 15, 17, 18, 19, 20, 21, 23, 24, 26, 28: each matches its file. Entry 19 is the narrower Lean claim, rightly.
- Entries 6, 7, 9, 13, 16, 25, 27: the pointers match rows 7 and bridges 1, 7 and 11 of `A1.md`.
- Every quote in the changed text stands exactly inside the stored quote of an id on its line.
- No contradiction inside the part. The row on indivisible stochastics now holds two sides (the sign is needed; a case with no sign); it shows both and scopes the first.

## Not checked

- No Lean file was rebuilt. Each status is the source's own.
- Line L595 of the session file behind J-extra-021-027 and -028 was not opened; I read the Lean file that states the same.
- The session file of the Observatory for the times 12:32:09 and 12:32:44 was not opened.
- "No file states the link" (entries 26 and 29) cannot be tested; both are marked as readings.
- That "the divider criterion" of the note in entry 19 is the same criterion as the one quoted from the final answer: likely, not shown by the file.
- The applying agent's own scripts were not rerun.
- Sentences of the rows that the last round did not change.
