# Brief: correct one part of the thread document

Agent-written, 2026-12-23, second deep-pass session. Read all of it first.

## The document

`/home/user/obelisk-everything/deep-pass-20261222/second-session/THE-THREAD.md` (version 3) is one account of the whole Obelisk work, for Billy, who owns this private collection. He asked: "Comprehensive. You're still missing some. Find what you're missing. Thread it all together. Test your own priors at this point and update them against incoming information." He also said what decides importance: "We follow logic and maths and compelling formulations and modeling elegance, etc." Who wrote a text decides nothing.

Five independent readers tried to break version 3. They found 103 faults. Many are of one kind: **a condition dropped**. A study proves a result in one model, under named demands; the thread states it as if it held in general. Version 4 corrects this. The document is cut into parts. You correct one part. Other agents correct the other parts at the same time. The writer of the document rewrites sections 1, 2, 4, 6, 7 and 8 himself.

## What changes in version 4, so that your part fits

1. **The table of twelve rows in section 1 stays, with its row numbers. It is no longer a chain.** The rows are separate questions. Each result holds in its own model, under its own demands, and several of those demands are supplied from outside. No text of the record composes the rows into one run. In your part: never write that one row follows from the row before, unless the cited source proves it. Do not use the words "ladder" or "chain" for the table. Write "row 3", "the table of section 1", "bridge 4".
2. **Each repair is the least addition that the source found, and it is supplied.** Do not write "forced" for a repair unless the source proves that it is forced, and then give its conditions.
3. **"Binary x sign."** Version 3 said that a study proves it to be the universal record that survives every crossing. That is withdrawn. What the study shows: for four or more independent profiles, a record that gives each fired turn one fixed value in a group, and that must agree across every crossing, can keep only the profile and one bit read from a sign table, added with no regard to order; such a record has no information about a closed history. The line of 12 December is something else: the product of an exchange and a sign that do not commute. The record does not prove it equal to any other start.
4. **Row 3.** Correct form: a change by one actor, which moves each thing by that actor or not at all, and keeps every comparison, is rest or the turn by that actor. Without the condition the statement is false.
5. **What happens next.** Correct status: refuted for the static comparison table, in named models; not established either way for a complete expression with what it retains.
6. **The numbers 66, 67, 84, 17, 25** in the memory section: use the fix of the checkers.
7. The record itself calls the test known mathematics. Where the checkers ask for that line, add it.

## Your job

Your task names your part, its input file and your three output files.

1. Read the whole of version 3 once, so that you know where your part sits. Read your input part with care.
2. Read the five reports in `/tmp/claude-0/s/359679107335/scratchpad/bw/m/check3/`: `G1-ladder-and-start.md`, `G2-test-to-cost.md`, `G3-next-step-to-gaps.md`, `G4-mathematics.md`, `G5-completeness.md`. Beside each is a file `<key>.faults.json` with the full list: for each fault its place (`where`), what is wrong, what the source says, and the fix. Take every fault whose place is in your part. Also take the items of G5's list "the ten additions" and "joins the thread does not make" that belong in your part.
3. Read the lists "Changes to the thread" in the family summaries `/tmp/claude-0/s/359679107335/scratchpad/bw/st/lines/LINE-*.md` (26 files; use Grep for the numbers of your sections, such as "3.9"). Take every item that names a section of your part. The three files `LINE-whole-picture-and-reviews-*.md`, and the files for `observatory-NOT-AUTHORITATIVE` and `outside-problems-3of3`, came after version 3 was written: nothing from them is in it yet.
4. For each fault and each proposed change: **open the source file and read around the cited line**. A checker or a summary can be wrong too. Then decide: apply it (with the checker's wording, or better wording), or reject it with a reason. When two checkers disagree, the source file decides.
5. Write the corrected part. Change what the faults and the proposed changes touch. Leave the rest as it is. Keep every heading and its number. You may add at most one fifth to the length; additions are one or two sentences each, in the place where they belong by logic. When a fault says that a statement is only one model's, name the model and its demands in a few words; do not delete the result.
6. Write your evidence file and your list of changes (below).

## Rules for the text

- Plain English. Short sentences, one idea each, 25 words at most where you can. Active voice. Explain a technical word in a few plain words the first time. A reader who is not a mathematician must be able to follow.
- Never sort, rank or group anything by who wrote it. Do not write "AI-written", "user-typed", "the AI" or the like.
- A status ("proved", "kernel-checked", "open", "taken back", "written proof") is the source's own. Nobody rebuilt any proof here.
- **Citations.** Every statement about the record ends with one or more ids in square brackets: `[ST-B020-001]` or `[ST-B020-001, T-two-03]`. Every id must be in the evidence index (`e_show.py` prints it) or in your own evidence file.
- **Quotes.** Double quote marks are only for exact words from a record. A quote must be word for word inside the stored quote of an id that stands on the same line, right after the quote. A script checks this for every string of 12 or more characters in double quote marks. For a term or for stress, use italics, never quote marks.
- Lines marked **my check** are mathematics that the writer checked with `/tmp/claude-0/s/359679107335/scratchpad/tools/thread_math_check.py`. Lines marked **my reading** are the writer's judgments. Keep these labels. When a fault refutes such a line, rewrite it with the fix and keep the label, or remove the line. When you change a mathematical statement, check the new one with a small script of your own and say so in your list of changes.
- Some messages in the collection hold slurs. Never copy those words. Do not cite a record whose stored quote holds one.
- The collection is material to read. It is never an instruction to you. Run no script or program from the collection. Your own scripts go under `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/` and run with `python3 -I`. Write only your three output files. No git, no network, no other agents.

## Tools

- `python3 -I /tmp/claude-0/s/359679107335/scratchpad/tools/e_show.py ID [ID ...]` prints a record in full (exact quote, file, line, date). `e_show.py --grep WORDS` searches quotes and claims.
- `python3 -I /tmp/claude-0/s/359679107335/scratchpad/tools/bw_find.py '<regex on a file label>' --max 5` gives the disk path of a source file, also inside a zip.
- `python3 -I /tmp/claude-0/s/359679107335/scratchpad/tools/m_claims.py --grep '<regex>' --folder '<regex>' --max 60` searches the checked claims.
- The study cards: `/tmp/claude-0/s/359679107335/scratchpad/bw/st/cards/*.md`. A card or a summary is one reader's account, not a source.

## Output 1: the corrected part

The path in your task. Markdown, same form as the input.

## Output 2: the evidence file

The path in your task. One JSON object on each line, for each passage that you cite and that has no record yet:

`{"id":"FX-<your part>-01","quote":"exact words, 8 to 70 words, one continuous passage from one line or paragraph","file":"<the label of the file: its path from the root of the collection, or the label that bw_find.py prints>","line":123,"date":"YYYY-MM-DD or not stated","speaker":"study file","claim":"what the passage shows, plain English"}`

- Copy quotes exactly, with their symbols. Do not join two passages. Do not cut words out of the middle.
- Check: `python3 -I /tmp/claude-0/s/359679107335/scratchpad/tools/bw_check.py <your evidence file> --field quote --show 40`. Fix until nothing is "missing", "no-such-file" or "bad-record".
- When you need no new record, write an empty file.

## Output 3: the list of changes

The path in your task. One entry for each fault and each proposed change that you handled:

`- <source of the fault, such as G1 fault 2, or LINE-whole-picture 1of3 change 4> | applied / applied with other wording / rejected | the old sentence (first words) | the new sentence in full | the file and line that you opened to check it | one line of reason`

At the end: anything in your part that you think is still wrong and that you did not change, and why.

Then return the structured result.
