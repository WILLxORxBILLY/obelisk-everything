# A2a: check of the corrections (sections 3.1 and 3.2)

Agent-written, 2026-12-23. I did not write the corrected part. I printed all 35 ids and opened the source for every changed sentence.

Result: 9 changed sentences checked, 6 hold, 3 need a correction. One more fault was named by the fixer and left. Both rejections are sound. The four corrections together bring the part from 779 to 781 words, the limit.

## Faults, the worst first

**1. Row *Heat is truth*: "no link shown" is contradicted by the record now cited on the same row (medium).**
The fixer added [L11-notebook-and-images-044]. Around that line (`GrandRead/history/5`, 3640 to 3716) the answer gives exact relations between entropy production and information. It says: "The existing formal model itself gives a reason." So a later step exists in the record. Only the identification is declined.
- Old: `no link shown. A counter-model in one study: two-state memories at one temperature, alike in every allowed experiment, can use very different mean work [ST-B027-005] | open [L11-notebook-and-images-044]; joining the counter-model to the page is my reading |`
- New: `Not identified; a formal model exists [L11-notebook-and-images-044]. One study's counter-model: two-state memories at one temperature, alike in every allowed experiment, can use very different mean work [ST-B027-005] | open; the join to the counter-model is my reading |`

**2. Row *A pyramid on four axes*: a condition is still dropped (medium, mathematics).**
"Without the sign the boundary is a pyramid" is true only when the two readings commute. The v6 file says "In the commuting law the boundary is a square pyramid" (`THEORY.md` 246 to 247). My check: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/vf_A2a_check.py`. For UV + VU = 2k with k = 1/2 there is no sign, and the boundary is an ellipse: not round, and with no flat face.
- Old: `Without the sign the boundary is a pyramid [T-v6-13]. With it, and with positivity, v6's boundary is round [T-v6-22, FX-A2a-03] (3.5).`
- New: `Two readings that commute give a square pyramid [T-v6-13]. With the sign and positivity v6's boundary is round [T-v6-22, FX-A2a-03] (3.5).`

**3. Section 3.2: "In one built case" stands inside the list of the plan (low).**
The section is headed *The thing to be built*. A reader can take the sentence as part of the plan. It is a study of 12 December (`clock-free/README.md`). The content is right (lines 6, 12, 14).
- Old: `In one built case, with no time stamps, the pattern of failed identifications recovers a cycle of 33 tests. The cycle can be run either way`
- New: `In one study's construction, with no time stamps, the pattern of failed identifications recovers a cycle of 33 tests. The cycle runs either way`

**4. Section 3.2: "Memory has no global clock" is not what the message says (low; named by the fixer, not handled).**
The message speaks of the system: "it will not at any fundamental level “care” about a global clock of time or “version” or history like git" (`chat-A-combinatorial-foundations.md` lines 175 to 177). The word *memory* is not there.
- Old: `- Memory has no global clock [10-older-versions-10596].`
- New: `- The system will not care about a global clock [10-older-versions-10596].`
This adds 4 words. Apply it together with correction 3, which saves 2.

## Changes that hold

- **Intro to the table.** P1 to P4 are four stated choices, the line is P1, and the theorem is stated under them (`THEORY.md` 31 to 47, 121 to 131).
- **Row *The cone isn't real*.** The words about explicit assumptions are at line 2498. The quote marks were rightly removed.
- **Row *The singularity is Godel*.** `GodelBridge.lean` lines 8 to 11 say that the block alone is not the theorem.
- **Pyramid row, the rest.** The page has no pyramid. The message is at `DIALOGUE.md` line 27. The diamond is at `Result.md` line 62.
- **"most parts"**, **"Beside the mathematics of December"** (v6 files dated 5 to 8 December) and the **last paragraph** (`Map.md` line 75).
- **Evidence.** FX-A2a-01, 02 and 03 are exact. The fixer's script passes. Every quote of 12 or more characters is inside a record on its line.

## The rejections

- *Order is acyclicity* in 3.2: right to reject. It is not in that summary's list of changes, and 3.11 holds it.
- *State leaves the events free*: right to reject. It is about records of futures, not the plan.
- No other fault of the five reports names 3.1 or 3.2. I searched all five lists and the 26 summaries.

## Smaller points, no correction given

- "It is the only handwriting in the collection." No record says so. In the evidence index the only handwritten file is this page, in two copies. The collection itself was not searched.
- Pyramid row: the diamond's states are positive too. Roundness needs every positive form as a state (v6's P3). The row follows the file's words.
- Heat row: the study's point is that the two memories gain the same information at different work. The row leaves that out, for length.
- Last paragraph: the sentence on models rests on one map, which speaks of seven conditional solutions.

## Not checked

The four records from `Google_Gemini_4.pdf` against the PDF. `convergence-29203/Map.md`. The unchanged rows beyond their printed records. No proof was rebuilt.
