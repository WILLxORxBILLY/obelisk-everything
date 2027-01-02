# How to navigate this archive

Read this, then open one turn. Do not load the raw share to answer a question about what was said.

## Order

1. `nav/routes.json` names the stable paths.
2. `python3 nav/query.py turn 11` prints that turn. `search` looks through the turn files. `search --nodes` also looks through hidden records. `node` takes a full id or a unique prefix.
3. `record/turns/turn_NNN.md` is the record of turn N. The user text is the share text. “Shown in the chat” is what the transcript displayed. “In the record, not shown” is the hidden, system, and thought nodes on that stretch of the branch.
4. `record/transcript_verbatim.md` is the shown sections in order. Line spans are in `nav/turns.json`.
5. `reading/ARC.md` is one reading of the session. `reading/results_as_reported.md` lists the claims the way the chat stated them. Neither file is a proof this archive re-ran.
6. `record/shares/share_6af8f57f.json` is the payload. `nav/node_text.jsonl` is one JSON object per node when a turn file is the wrong granularity.

## Rules for using it

- A user message is verified when its body is a substring of its turn file and of the verbatim transcript. All 12 are.
- The long reports are the assistant messages in turns 1–11. They are in those turn files.
- Turn 12 says a Work chat was opened to save Investigations IV–XI into an Obelisk project, and that the save could not be confirmed. No project file is in this share.
- Redacted tool rows are the sentence “The output of this plugin was redacted.” Do not invent the missing body.
- The branch is one parent chain of 453 nodes, ending at `46f93bea-0474-42d3-9643-1d893a589f16`.

## Layout

```
AGENT.md
nav/            indexes and query.py
record/turns/   one file per turn
record/shares/  the raw snapshot
record/code/    code blocks copied out of assistant messages
reading/        interpretation, kept apart from the turns
provenance/     completeness, and what is absent
```
