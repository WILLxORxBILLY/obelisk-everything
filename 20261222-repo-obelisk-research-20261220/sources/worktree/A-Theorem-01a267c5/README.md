# A Theorem

[Open the offline reader](A-Theorem.html) · [Read the synthesis as Markdown](A-Theorem.md) · [Read the complete dialogue](Dialogue.txt) · [See the checks](checks.log)

The reader starts with the question. **54 states** jumps to the phase and shape calculation. **84 turns** opens the chronological guide and literal search. Choose a turn or expand all. Chapter references in the guide take you back to the synthesis. The **Evidence** index links to the original local files and needs those paths. The book, three rotatable vector diagrams, formulas, screenshot and all dialogue text work offline without those files.

## Scope

One session, 01a267c5-5c63-7a83-9d43-d949105ef3ca, from the title request through the request for this synthesis. The unit of a turn is a recorded task start. The source has three segments with 14, 114 and 358 public message events respectively. The count includes 86 user messages, 317 progress messages and 83 event entries marked as replies, including a choice prompt in the first turn. Turn 78 was interrupted and continued as 79. Turn 84 is the request at the cutoff. Its answer and progress reports are outside the archive.

Each message text is preserved as recorded in the user-facing completed-message events, including annotation wrappers, spelling, formatting, original links and corrections. Dialogue.txt adds turn headings and speaker and time labels. Opening.png is the attached screenshot. Tool traffic, machine context, internal processing and duplicated streams are outside the dialogue. The archive is private working material with original local paths.

[Turn guide](Turns.tsv) · [Exact records and source hashes](record.json) · [Word counts by turn](Concordance.json) · [Local evidence hashes](Evidence.tsv)

## Verification

[basin.py](basin.py) independently constructs the inverse closure of the nine-cycle. [basin.json](basin.json) contains the spacing rows, updates, phase indices and shape types. The phase field in the data is the cycle entry index. Subtract the depth 0, 1 or 2 modulo nine to obtain the advancing phase used in the theorem. All multiplicities are for the indicated fixed labelled basin. The counts 54 and 108 distinguish a silent diagonal from arbitrary initial diagonal entries. The latter are forced by symmetry to be constant within any state reaching this cycle.

The Python and Node checks are finite computations. The general proofs are written arguments. The original study logs remain separate from those checks. No code in the original studies or frozen workspaces was rebuilt. No earlier fixture or Lean verification was silently counted as a new run.

To regenerate in this folder with the existing local dependencies, use the following commands. The reader build uses the already installed KaTeX, Marked and Resvg packages at the paths in build.cjs. A fresh source extraction also requires the original session segments.

```sh
python3.12 -B extract.py
python3.12 -B compile.py
python3.12 -B basin.py > basin.log
node build.cjs > build.log
node verify.cjs > view.log
python3.12 -B audit.py > checks.log
```
