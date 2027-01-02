# How to navigate this archive

Read this, then open one turn. Do not load a raw share to answer a question about what was said.

## Order

1. `nav/routes.json` names every stable path.
2. `python3 nav/query.py turn 58` prints that turn. `search` looks through the turn files. `search --nodes` also looks through hidden records. `node` takes a full id or a unique prefix.
3. `record/turns/turn_NNN.md` is the record of turn N. The user text is the share text. “Shown in the chat” is what the transcript displayed. “In the record, not shown” is the hidden, system, and thought nodes that sit on that same stretch of the branch.
4. `record/transcript_verbatim.md` is those shown sections in order, for a linear read. Line spans for each turn are in `nav/turns.json`.
5. `reading/` is interpretation written after the record. It is not a source. `reading/WHICH_FILE.md` says which reading answers which question. `reading/MAP.md` lists every reading file.
6. `provenance/seams.md` holds the only wording the canonical snapshot deleted: two closing menus that offered more prompts. Those lines stay in the seam file. They are not written back into the turns.
7. `record/shares/share_6af8ea08.json` is the canonical payload. The two earlier files are the snapshots from which the menus can be checked. `nav/node_text.jsonl` is one JSON object per node, with the text, when a turn file is the wrong granularity.

## Rules for using it

- A user message is verified when its body is a substring of its turn file and of the verbatim transcript. All 62 are.
- A formula in `reading/` is a report of what the chat said. It is not a proof this package re-ran.
- File citations inside assistant replies (`turn11file0` and the rest) are quotations. The cited file bytes are not here. Turn 58 contains the user’s paste of Investigation VII.
- Redacted tool rows are the sentence “The output of this plugin was redacted.” Do not invent the missing body.
- The branch is a single parent chain of 1288 nodes, ending at `4917f8c3-f0a7-42ca-bd4f-e54772003058`.

## Layout

```
AGENT.md
nav/            indexes and query.py
record/turns/   one file per turn
record/shares/  raw snapshots
record/images/  36 rendered images
record/code/    code blocks copied out of assistant messages
reading/        interpretation, by span
provenance/     seams, completeness, what is absent
```
